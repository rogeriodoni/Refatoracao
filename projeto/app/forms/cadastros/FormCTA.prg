*==============================================================================
* FormCTA.prg - Cadastro de Contas (SigCdCli)
* Migrado de: SIGCDCTA.SCX (frmcadastro + container clsconta / classresp.vcx)
*
* Lista  : grade propria (CTABO) com o filtro Grupo + periodo do legado.
* Dados  : o MESMO container legado que o SCX usa (clsconta), via a subclasse
*          ContaCTA_4c (FormCTAConta.prg) com o mLeDados do SCX, mais:
*            - LayoutContaCTA_4c (FormCTALayoutConta.prg, GERADO do dump do
*              SCX): ~5.000 propriedades sobrepostas + 119 controles proprios
*            - barra fwselpagina (12 botoes em 2 linhas) do framework
*          Validacao (mValidaObj), codigo automatico, gravacao (mGravaDados)
*          e habilitacao das paginas pela configuracao do grupo sao os do
*          legado. Ate 18/11/2026 as 12 abas eram reescritas a mao e o Incluir
*          gravava conta vazia, sem codigo.
*
* Parametros (Init legado): par_cTpCadCli ('0' contas / '1' clientes),
*   par_cNomeFrm (nome de acesso, ex. 'SigCdMcl'), par_cIclis (abre direto em
*   Alterar/Consultar e fecha ao gravar), par_lModal, par_cCpf (inclusao
*   automatica pela operacao), par_cGrupo, par_lConsulta.
*==============================================================================

DEFINE CLASS FormCTA AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY)
    Height      = 600
    Width       = 1000
    Caption     = "Cadastro de Contas"
    AutoCenter  = .T.
    ShowWindow  = 1
    WindowType  = 1
    DataSession = 2
    ControlBox  = .F.
    TitleBar    = 0
    Themes      = .F.
    BorderStyle = 2
    KeyPreview  = .T.

    *-- Estado / objetos
    this_oBusinessObject = .NULL.     && CTABO - so a Lista
    this_oConta          = .NULL.     && ContaCTA_4c (clsconta)
    this_oNav            = .NULL.     && fwselpagina da pagina Dados
    this_oLayout         = .NULL.     && LayoutContaCTA_4c
    this_cModoAtual      = "LISTA"
    this_cMensagemErro   = ""
    this_lTel1Bloqueado  = .F.
    this_cErroAnterior   = ""

    *-- Parametros do Init legado
    this_cNomeAcesso     = "SIGCDCTA"
    this_cIclisInicial   = ""
    this_cCpfInicial     = ""
    this_cGrupoInicial   = ""
    this_lConsulta       = .F.

    *-- Propriedades de ThisForm que o legado (SCX + frmcadastro + clsconta)
    *-- le e grava. Nomes do LEGADO de proposito: o p-code do VCX acessa por
    *-- esses nomes (regra #32).
    poDataMgr       = .NULL.
    pcEscolha       = ""
    pcEscInicial    = ""
    pcTpCadCli      = "0"
    pcTpSaida       = "0"
    plCancelar      = .F.
    plAutoInclusao  = .F.
    pnRetGravacao   = 0
    pnRetorno       = 0
    BuscaPor        = 1
    CodClis         = ""
    Inicio          = 0
    ValidaIE        = .F.
    TipoPais        = .F.
    TipoCep         = "1"
    TipoCepTrab     = "1"
    AlteraEmpresa   = .F.
    mudavend        = .F.
    precadastro     = .F.
    PrimeiraEntrada = .F.
    CriouForm       = .F.
    ProcuraVazia    = .F.
    plAltCpf        = .F.
    plAltDdds       = .F.
    plAltTels       = .F.
    Ret2Pos         = .F.
    OldEmpresa      = ""
    OldCargo        = ""
    pcLstSemChk1    = ""
    pcLstSemChk2    = ""
    poWindowCli     = .NULL.
    MontouCampos    = .F.
    InsereAuto      = .F.
    FigName         = ""

    *===========================================================================
    * Init - parametros do Init legado (lcTpCadCli, lcNomeFrm1, lcIclis,
    * pModal, lcCpf, lcGru, lcConsulta)
    *===========================================================================
    PROCEDURE Init(par_cTpCadCli, par_cNomeFrm, par_cIclis, par_lModal, par_cCpf, par_cGrupo, par_lConsulta)
        THIS.pcTpCadCli         = IIF(VARTYPE(par_cTpCadCli) = "C", par_cTpCadCli, "0")
        THIS.this_cNomeAcesso   = IIF(VARTYPE(par_cNomeFrm) = "C" AND !EMPTY(par_cNomeFrm), par_cNomeFrm, "SIGCDCTA")
        THIS.this_cIclisInicial = PADR(IIF(VARTYPE(par_cIclis) = "C", par_cIclis, ""), 10)
        THIS.this_cCpfInicial   = IIF(VARTYPE(par_cCpf) = "C", par_cCpf, "")
        THIS.this_cGrupoInicial = IIF(VARTYPE(par_cGrupo) = "C", par_cGrupo, "")
        THIS.this_lConsulta     = IIF(VARTYPE(par_lConsulta) = "L", par_lConsulta, .F.)

        *-- O fChecaAcesso do legado (SCX e p-code do clsconta) usa ThisForm.Name
        THIS.Name = THIS.this_cNomeAcesso

        *-- Erro no p-code do clsconta (Valid/When/Click) nao tem quem trate:
        *-- registra em start\ErroLegado.log e CONTINUA (mesmo esquema do
        *-- FormCliente). So funciona com o Show() FORA de TRY (regra #29).
        THIS.this_cErroAnterior = ON("ERROR")
        PUBLIC gn_4c_ErrosLegado
        gn_4c_ErrosLegado = 0
        ON ERROR DO RegistrarErroLegado WITH ERROR(), MESSAGE(), PROGRAM(), LINENO()

        RETURN DODEFAULT()
    ENDPROC

    *===========================================================================
    * InicializarForm - estrutura + regras do Init legado
    *===========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_cMsg, loc_cErr
        loc_lSucesso = .F.
        loc_cMsg     = ""

        TRY
            THIS.CarregarBibliotecasLegado()
            THIS.this_oBusinessObject = CREATEOBJECT("CTABO")

            THIS.CriarConectorLegado()

            THIS.CriarCursoresStub()
            THIS.ConfigurarPageFrame()

            THIS.AlteraEmpresa = fChecaAcesso(THIS.Name, "EMPRESA")
            THIS.TipoCep  = "1"
            THIS.TipoPais = .F.
            THIS.BuscaPor = 1
            THIS.CodClis  = REPLICATE(CHR(254), 10)

            WITH THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros
                .txt_4c_Grupo.Value  = ""
                .txt_4c_DGrupo.Value = ""
            ENDWITH

            THIS.this_oConta.pgframeDados.pgframeDados1.chkInativa.Enabled = ;
                !fChecaAcesso(THIS.Name, "BLQINATIVA")

            *-- DLL do Sintegra para validar Inscricao Estadual (legado: ON ERROR
            *-- em volta do DECLARE; aqui um TRY proprio - dentro do TRY externo
            *-- o ON ERROR nem seria chamado, regra #29)
            THIS.ValidaIE = THIS.DeclararDllIE()

            THIS.this_oConta.mIniConta()

            loc_cMsg = THIS.RegrasInicioLegado()

            *-- legenda do titulo (frmcadastro tira o "Cadastro de")
            THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
            THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

            IF USED("crSigCdPac") AND TYPE("crSigCdPac.pafecfs") = "N" AND crSigCdPac.pafecfs = 1
                THIS.pgf_4c_Paginas.Page1.lbl_4c_SemMenu.Visible = .T.
            ENDIF

            THIS.this_oNav.selpage(THIS.this_oConta.pgframeDados)

            IF EMPTY(loc_cMsg)
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao inicializar FormCTA:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormCTA.InicializarForm")
        ENDTRY

        IF !EMPTY(loc_cMsg)
            MsgAviso(loc_cMsg, "Erro")
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * CriarConectorLegado - poDataMgr como no legado: CreateObject(
    * 'fSqlConector', ThisForm.Name) abre uma conexao PROPRIA pelo
    * goSistema.ObjectConn, em transacao manual (Transactions = 2). O
    * mGravaDados do clsconta grava as ~12 tabelas e so entao faz Commit (ou
    * RollBack) - na conexao global (modo automatico) o Commit do conector
    * devolveria erro depois de as tabelas ja estarem gravadas.
    * gc_4c_ClasseConectorTeste: so para os probes de teste (rollback no lugar
    * do commit); em producao nao existe.
    *===========================================================================
    PROTECTED PROCEDURE CriarConectorLegado()
        LOCAL loc_cClasse
        loc_cClasse = IIF(TYPE("gc_4c_ClasseConectorTeste") = "C", gc_4c_ClasseConectorTeste, "fSqlConector")
        THIS.poDataMgr = .NULL.
        IF TYPE("go_4c_Sistema.ObjectConn") = "O" AND !ISNULL(go_4c_Sistema.ObjectConn)
            THIS.poDataMgr = CREATEOBJECT(loc_cClasse, THIS.Name)
            IF VARTYPE(THIS.poDataMgr) = "O" AND THIS.poDataMgr.pnIdConn <= 0
                THIS.poDataMgr = .NULL.
            ENDIF
        ENDIF
        IF VARTYPE(THIS.poDataMgr) != "O"
            *-- sem o ObjectConn: conexao global (sem transacao manual)
            THIS.poDataMgr = CREATEOBJECT(loc_cClasse, gnConnHandle)
            IF VARTYPE(THIS.poDataMgr) = "O"
                THIS.poDataMgr.pOpnRelease = .T.   && nao derrubar a conexao do sistema
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * DeclararDllIE - .T. se a DLL do Sintegra (DllInscE32.Dll) carregou
    *===========================================================================
    PROTECTED FUNCTION DeclararDllIE()
        LOCAL loc_lOk
        loc_lOk = .F.
        TRY
            DECLARE INTEGER ConsisteInscricaoEstadual IN "DllInscE32.Dll" STRING @Insc, STRING @Uf
            loc_lOk = .T.
        CATCH
            loc_lOk = .F.   && sem a DLL o legado so pinta o R.G. de vermelho
        ENDTRY
        RETURN loc_lOk
    ENDFUNC

    *===========================================================================
    * RegrasInicioLegado - o DO CASE do Init do SIGCDCTA.SCX. Devolve a
    * mensagem de erro do legado ("" = abriu).
    *===========================================================================
    PROTECTED PROCEDURE RegrasInicioLegado()
        LOCAL loc_cMsg, loc_cGrupo, loc_oFil
        loc_cMsg = ""
        loc_oFil = THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros

        DO CASE
            CASE !(USED("crSigCdPam") AND RECCOUNT("crSigCdPam") > 0)
                loc_cMsg = "Configura" + CHR(231) + CHR(227) + "o de Parametros do Sistema N" + CHR(227) + "o Encontrado."

            CASE !(USED("crSigCdGcr") AND RECCOUNT("crSigCdGcr") > 0)
                loc_cMsg = "Nenhum Grupo de Conta Cadastrado."

            OTHERWISE
                THIS.this_oConta.Visible = .F.
                SELECT crSigCdPam
                LOCATE

                DO CASE
                    *-- inclusao automatica pela operacao com CPF
                    CASE !EMPTY(THIS.this_cCpfInicial)
                        THIS.Caption = "Cadastro de Clientes"
                        loc_cGrupo = IIF(!EMPTY(THIS.this_cGrupoInicial), THIS.this_cGrupoInicial, PADR(crSigCdPam.GrPadClis, 10))
                        loc_oFil.txt_4c_Grupo.Value = loc_cGrupo
                        SELECT crSigCdGcr
                        LOCATE FOR Codigos == PADR(loc_oFil.txt_4c_Grupo.Value, 10)
                        loc_oFil.txt_4c_DGrupo.Value = crSigCdGcr.Descrs
                        THIS.CarregarLista()
                        IF fChecaAcesso(THIS.Name, "INSERIR")
                            THIS.pcTpSaida = "1"
                            THIS.AcaoLista(1, THIS.this_cCpfInicial)
                        ENDIF

                    *-- aberto com o codigo da conta (Alterar / Consultar e fecha)
                    CASE !EMPTY(THIS.this_cIclisInicial)
                        IF THIS.poDataMgr.CursorQuery("SigCdCli", "crChkCli", "Iclis", THIS.this_cIclisInicial, "Iclis,Grupos", "Iclis")
                            SELECT crChkCli
                            LOCATE
                            IF !EMPTY(crChkCli.Grupos)
                                SELECT crSigCdGcr
                                LOCATE FOR Codigos == crChkCli.Grupos
                                IF !EOF("crSigCdGcr")
                                    THIS.Caption = "Cadastro de Clientes"
                                    loc_oFil.txt_4c_Grupo.Value  = crSigCdGcr.Codigos
                                    loc_oFil.txt_4c_DGrupo.Value = crSigCdGcr.Descrs
                                    THIS.pcTpSaida = "1"
                                    THIS.CarregarLista()
                                    THIS.PosicionarLista(THIS.this_cIclisInicial)
                                    IF fChecaAcesso(THIS.Name, "ALTERAR") AND !THIS.this_lConsulta
                                        THIS.AcaoLista(3)
                                    ELSE
                                        THIS.AcaoLista(2)
                                    ENDIF
                                ELSE
                                    loc_cMsg = "Grupo N" + CHR(227) + "o Cadastrado (" + ALLTRIM(crChkCli.Grupos) + ")."
                                ENDIF
                            ELSE
                                loc_cMsg = "Grupo Inv" + CHR(225) + "lido."
                            ENDIF
                        ELSE
                            loc_cMsg = "Cliente N" + CHR(227) + "o Cadastrado (" + ALLTRIM(THIS.this_cIclisInicial) + ")."
                        ENDIF

                    CASE THIS.pcTpCadCli == "0"
                        THIS.Caption = "Cadastro de Contas"
                        THIS.CarregarLista()

                    CASE THIS.pcTpCadCli == "1"
                        THIS.Caption = "Cadastro de Clientes"
                        loc_oFil.txt_4c_Grupo.Value = PADR(crSigCdPam.GrPadClis, 10)
                        SELECT crSigCdGcr
                        LOCATE FOR Codigos == PADR(loc_oFil.txt_4c_Grupo.Value, 10)
                        loc_oFil.txt_4c_DGrupo.Value = crSigCdGcr.Descrs
                        IF !EMPTY(loc_oFil.txt_4c_Grupo.Value) AND !EOF("crSigCdGcr")
                            THIS.CarregarLista()
                        ELSE
                            loc_cMsg = "Grupo Padr" + CHR(227) + "o N" + CHR(227) + "o Configurado."
                        ENDIF
                ENDCASE
        ENDCASE

        RETURN loc_cMsg
    ENDPROC

    *===========================================================================
    * CarregarBibliotecasLegado - framework.vcx / classobj.vcx / classresp.vcx
    *===========================================================================
    PROTECTED PROCEDURE CarregarBibliotecasLegado()
        IF !("\FRAMEWORK.VCX" $ UPPER(SET("CLASSLIB")))
            SET CLASSLIB TO (gc_4c_CaminhoFramework + "framework.vcx") ADDITIVE
        ENDIF
        IF !("CLASSOBJ" $ UPPER(SET("CLASSLIB")))
            SET CLASSLIB TO (gc_4c_CaminhoFramework + "classobj.vcx") ADDITIVE
        ENDIF
        IF !("CLASSRESP" $ UPPER(SET("CLASSLIB")))
            SET CLASSLIB TO (gc_4c_CaminhoFramework + "classresp.vcx") ADDITIVE
        ENDIF
        *-- O fweditdata.Init (campos de data do clsconta) faz
        *-- `Set Classlib To "\FrameWork\Calendario\Calendario.vcx"` - caminho
        *-- na RAIZ do drive, que nao existe aqui - a menos que "CALENDARIO" ja
        *-- esteja no SET("CLASSLIB"). Pre-carregar evita o erro, que dentro do
        *-- TRY do Init derrubaria a abertura da tela (regra #29).
        IF !("CALENDARIO" $ UPPER(SET("CLASSLIB"))) AND FILE(gc_4c_CaminhoFramework + "Calendario\calendario.vcx")
            SET CLASSLIB TO (gc_4c_CaminhoFramework + "Calendario\calendario.vcx") ADDITIVE
        ENDIF
        *-- ContaCTA_4c / TxtFiscalCTA_4c / LayoutContaCTA_4c
        *-- As classes acima sao criadas com nome LITERAL: o indice de carga sob
        *-- demanda do C:\4c (GerarIndiceClasses) ja traz o fecho de dependencias
        *-- deste arquivo, entao nao e preciso carregar explicitamente.
    ENDPROC

    *===========================================================================
    * CriarCursoresStub - o VFP valida o ControlSource no AddObject: os
    * cursores que os controles do clsconta usam tem de existir ANTES. Vazios
    * (WHERE 1=0) e gravaveis; o mIniConta troca pelos reais.
    *===========================================================================
    PROTECTED PROCEDURE CriarCursoresStub()
        LOCAL loc_nI, loc_cTab, loc_cCur, loc_cTmp
        LOCAL ARRAY loc_aTab[6]
        loc_aTab[1] = "SigCdCli,crSigCdCli"
        loc_aTab[2] = "SigCdCe,crSigCdCe"
        loc_aTab[3] = "SigCdCeb,crSigCdCeb"
        loc_aTab[4] = "SigClCrc,crSigClCrc"
        loc_aTab[5] = "SigClInf,crSigClInf"
        loc_aTab[6] = "SigCdCei,crSigCdCeI"
        FOR loc_nI = 1 TO 6
            loc_cTab = GETWORDNUM(loc_aTab[loc_nI], 1, ",")
            loc_cCur = GETWORDNUM(loc_aTab[loc_nI], 2, ",")
            loc_cTmp = "__stub_" + SYS(2015)
            IF USED(loc_cCur)
                USE IN (loc_cCur)
            ENDIF
            IF SQLEXEC(gnConnHandle, "SELECT * FROM " + loc_cTab + " WHERE 1=0", loc_cTmp) > 0
                SELECT * FROM (loc_cTmp) WHERE .F. INTO CURSOR (loc_cCur) READWRITE NOFILTER
                USE IN (loc_cTmp)
            ELSE
                CREATE CURSOR (loc_cCur) (dummy C(1))
            ENDIF
        ENDFOR
    ENDPROC

    *===========================================================================
    * ConfigurarPageFrame - Lista (Page1) + Dados (Page2), sem abas
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.AddObject("pgf_4c_Paginas", "PageFrame")

        WITH THIS.pgf_4c_Paginas
            .PageCount = 2
            .Top       = -29
            .Left      = 0
            .Width     = THIS.Width
            .Height    = THIS.Height + 29
            .Tabs      = .F.
            .Visible   = .T.

            .Page1.Caption   = "Lista"
            .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
            .Page1.BackColor = RGB(255, 255, 255)

            .Page2.Caption   = "Dados"
            .Page2.Picture   = gc_4c_CaminhoFramework + "imagens\new_background.jpg"
            .Page2.BackColor = RGB(255, 255, 255)
        ENDWITH

        THIS.ConfigurarPaginaLista()
        THIS.ConfigurarListaExtras()
        THIS.ConfigurarPaginaDados()
        THIS.pgf_4c_Paginas.ActivePage = 1
    ENDPROC

    *===========================================================================
    * ConfigurarListaExtras - pecas da Lista do SCX: legenda "Conta Inativa"
    * (quadrado vermelho), aviso "Aguarde!!! Selecionando Contas..." e o
    * rotulo de menu fiscal (PAF-ECF).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarListaExtras()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        loc_oPg.AddObject("shp_4c_Inativa", "Shape")
        WITH loc_oPg.shp_4c_Inativa
            .Top         = 85 + 29
            .Left        = 971
            .Width       = 22
            .Height      = 22
            .BackStyle   = 1
            .BackColor   = RGB(255, 0, 0)
            .BorderColor = RGB(100, 100, 100)
            .ToolTipText = "Conta Inativa"
            .Visible     = .T.
        ENDWITH

        loc_oPg.AddObject("lbl_4c_SemMenu", "Label")
        WITH loc_oPg.lbl_4c_SemMenu
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "MENU FISCAL INACESS" + CHR(205) + "VEL NESTA TELA"
            .Top       = 49 + 29
            .Left      = 23
            .Width     = 197
            .Height    = 15
            .ForeColor = RGB(255, 255, 255)
            .Visible   = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Mensagem", "Container")
        WITH loc_oPg.cnt_4c_Mensagem
            .Top           = 263 + 29
            .Left          = 273
            .Width         = 453
            .Height        = 78
            .BorderWidth   = 0
            .SpecialEffect = 2
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .F.
        ENDWITH
        loc_oPg.cnt_4c_Mensagem.AddObject("lbl_4c_Aguarde", "Label")
        WITH loc_oPg.cnt_4c_Mensagem.lbl_4c_Aguarde
            .AutoSize  = .F.
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 14
            .BackStyle = 0
            .Caption   = "Aguarde!!! Selecionando Contas..."
            .Top       = 26
            .Left      = 64
            .Width     = 325
            .Height    = 25
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - clsconta + barra fwselpagina + Confirmar/Cancelar
    * Posicoes do SCX (+29 porque o PageFrame esta em Top -29 sem abas).
    * Ordem de criacao = ZOrderSet do SCX (conta 0, botoes 1, barra 2).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPg, loc_nI
        loc_oPg = THIS.pgf_4c_Paginas.Page2

        *-- Area de trabalho VAZIA na construcao: as grades do clsconta vem com
        *-- RecordSource vazio e, no AddObject, se ligam sozinhas ao cursor que
        *-- estiver selecionado (era o ultimo stub, crSigCdCeI) - a Gradei
        *-- perdia as colunas e o mMontaGrade estourava no fwcombo1.
        SELECT 0
        loc_oPg.AddObject("cnt_4c_Conta", "ContaCTA_4c")
        THIS.this_oConta = loc_oPg.cnt_4c_Conta
        WITH THIS.this_oConta
            .Top       = -82 + 29
            .Left      = -2
            .Width     = 1003
            .Height    = 696
            .BackStyle = 0
        ENDWITH

        *-- Layout do SCX ANTES do mIniConta: no legado as propriedades do SCX
        *-- entram na construcao, e o mIniConta ja encontra as grades prontas.
        THIS.this_oLayout = CREATEOBJECT("LayoutContaCTA_4c")
        THIS.this_oLayout.Aplicar(THIS.this_oConta)
        THIS.FixarColunasGrades(THIS.this_oConta)

        loc_oPg.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPg.cnt_4c_BotoesAcao
            .Top         = -2 + 29         && SCX do N: (task388: -7)
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        loc_oPg.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH loc_oPg.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            .Top             = 8
            .Left            = 6
            .Width           = 75
            .Height          = 75
            .Caption         = "\<Confirmar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .PicturePosition = 13
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .WordWrap        = .T.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .ToolTipText     = "Confirma os Dados Informados na Tela"
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPg.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")

        loc_oPg.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
        WITH loc_oPg.cnt_4c_BotoesAcao.cmd_4c_Cancelar
            .Top             = 8
            .Left            = 81
            .Width           = 75
            .Height          = 75
            .Caption         = "Cancelar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
            .PicturePosition = 13
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .WordWrap        = .T.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .Cancel          = .T.
            .ToolTipText     = "[ESC] Retorna a Tela Anterior Sem Modificar os Dados"
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPg.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")

        loc_oPg.AddObject("obj_4c_SelPagina", "fwselpagina")
        THIS.this_oNav = loc_oPg.obj_4c_SelPagina
        THIS.this_oLayout.AplicarNav(THIS.this_oNav)
        WITH THIS.this_oNav
            .Top     = 5 + 29             && SCX do N: (task388: 3)
            .Left    = 1
            .Visible = .T.
        ENDWITH

        *-- eventos que o SCX sobrescreve em membros do clsconta
        FOR loc_nI = 1 TO THIS.this_oConta.pgframeDados.PageCount
            BINDEVENT(THIS.this_oConta.pgframeDados.Pages(loc_nI), "Activate", THIS, "PaginaContaActivate")
        ENDFOR
        WITH THIS.this_oConta.pgframeDados
            BINDEVENT(.pgframeDados1.cmd_4c_Alerta, "Click", THIS, "AlertaClick")
            BINDEVENT(.pgFrameDados9.cmd_4c_CopImpGrups, "Click", THIS, "CopiarImpostosGrupoClick")
            IF PEMSTATUS(.pgframeDados5, "Command1", 5)
                BINDEVENT(.pgframeDados5.Command1, "Click", THIS, "LimparSenhaClick")
            ENDIF
            IF PEMSTATUS(.pgframeDados1, "GetTel1", 5)
                BINDEVENT(.pgframeDados1.GetTel1, "GotFocus", THIS, "Tel1GotFocus")
            ENDIF
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaLista - Page1: grade + filtros + botoes CRUD
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Cabecalho cinza (cntSombra legado Top=1 -> +29 = 30)
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top         = 30
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
        WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
            .Caption   = THIS.Caption
            .Top       = 15
            .Left      = 10
            .Width     = 769
            .Height    = 40
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
        WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
            .Caption   = THIS.Caption
            .Top       = 18
            .Left      = 10
            .Width     = 769
            .Height    = 46
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(255, 255, 255)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- Botoes CRUD (Grupo_op Top=-1 -> +29 = 28; Left=543 canonico)
        loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
        WITH loc_oPagina.cnt_4c_Botoes
            .Top         = 28
            .Left        = 542
            .Width       = 385
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Incluir (Left=5)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Incluir", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir
            .Caption         = "Incluir"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")

        *-- Visualizar (Left=80)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
            .Caption         = "Visualizar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")

        *-- Alterar (Left=155)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
            .Caption         = "Alterar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 155
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")

        *-- Excluir (Left=230)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
            .Caption         = "Excluir"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 230
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")

        *-- Procurar/Buscar (Left=305)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
            .Caption         = "Buscar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 305
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")

        *-- Container Saida (canonico: Left=917, Width=90)
        loc_oPagina.AddObject("cnt_4c_Saida", "Container")
        WITH loc_oPagina.cnt_4c_Saida
            .Top         = 28
            .Left        = 917
            .Width       = 90
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")

        *-- Container de Filtros (cntFiltros: Top=85+29=114, Left=30, W=599, H=49)
        loc_oPagina.AddObject("cnt_4c_Filtros", "Container")
        WITH loc_oPagina.cnt_4c_Filtros
            .Top         = 114
            .Left        = 30
            .Width       = 599
            .Height      = 49
            .BackStyle   = 0
            .BorderWidth = 1
            .Visible     = .T.
        ENDWITH

        *-- Label Grupo de Contas
        loc_oPagina.cnt_4c_Filtros.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.cnt_4c_Filtros.lbl_4c_Label2
            .Caption   = "\<Grupo de Contas"
            .Top       = 4
            .Left      = 7
            .Width     = 95
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- Grupo (codigo) - txt_4c_Grupo: Top=19, Left=7, Width=81
        loc_oPagina.cnt_4c_Filtros.AddObject("txt_4c_Grupo", "TextBox")
        WITH loc_oPagina.cnt_4c_Filtros.txt_4c_Grupo
            .Top           = 19
            .Left          = 7
            .Width         = 81
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .Value         = ""
            .Format = "K!"
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Filtros.txt_4c_Grupo, "KeyPress", THIS, "TxtGrupoFiltroKeyPress")

        *-- Descricao Grupo - txt_4c_DGrupo: Top=19, Left=91, Width=290
        loc_oPagina.cnt_4c_Filtros.AddObject("txt_4c_DGrupo", "TextBox")
        WITH loc_oPagina.cnt_4c_Filtros.txt_4c_DGrupo
            .Top           = 19
            .Left          = 91
            .Width         = 290
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .Value         = ""
            .Format = "K!"
            .ReadOnly      = .T.
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Filtros.txt_4c_DGrupo, "KeyPress", THIS, "TxtDGrupoFiltroKeyPress")

        *-- Label Alterados entre
        loc_oPagina.cnt_4c_Filtros.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPagina.cnt_4c_Filtros.lbl_4c_Label3
            .Caption   = "Alterados entre"
            .Top       = 3
            .Left      = 402
            .Width     = 91
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- DtIni: Top=19, Left=402, Width=80
        loc_oPagina.cnt_4c_Filtros.AddObject("txt_4c_DtIni", "TextBox")
        WITH loc_oPagina.cnt_4c_Filtros.txt_4c_DtIni
            .Top           = 19
            .Left          = 402
            .Width         = 80
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .Value         = DATE() - 365
            .InputMask     = "99/99/9999"
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Filtros.txt_4c_DtIni, "KeyPress", THIS, "TxtDtIniKeyPress")

        *-- Label ate
        loc_oPagina.cnt_4c_Filtros.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPagina.cnt_4c_Filtros.lbl_4c_Label4
            .Caption   = "at" + CHR(233)
            .Top       = 23
            .Left      = 486
            .Width     = 21
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- DtFim: Top=19, Left=512, Width=80
        loc_oPagina.cnt_4c_Filtros.AddObject("txt_4c_DtFim", "TextBox")
        WITH loc_oPagina.cnt_4c_Filtros.txt_4c_DtFim
            .Top           = 19
            .Left          = 512
            .Width         = 80
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .Value         = DATE()
            .InputMask     = "99/99/9999"
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Filtros.txt_4c_DtFim, "KeyPress", THIS, "TxtDtFimKeyPress")

        *-- Grid de lista (Grade: Top=137+29=166, Left=30, Width=939, Height=454)
        *-- ColumnCount ANTES do WITH (VFP9 regra)
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        loc_oPagina.grd_4c_Lista.ColumnCount = 5
        WITH loc_oPagina.grd_4c_Lista
            .Top                = 166
            .Left               = 30
            .Width              = 939
            .Height             = 454
            .FontName           = "Courier New"
            .FontSize           = 9
            .ForeColor          = RGB(90, 90, 90)
            .BackColor          = RGB(255, 255, 255)
            .GridLineColor      = RGB(238, 238, 238)
            .HighlightBackColor = RGB(255, 255, 255)
            .HighlightForeColor = RGB(15, 41, 104)
            .HighlightStyle     = 2
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .RowHeight          = 16
            .ScrollBars         = 2
            .GridLines          = 3
            .Visible            = .T.

            *-- Coluna 1: Codigo (IClis) Width=100
            .Column1.Width      = 100
            .Column1.Movable    = .F.
            .Column1.Resizable  = .F.
            .Column1.ReadOnly   = .T.
            .Column1.Header1.Caption   = "C" + CHR(243) + "digo"
            .Column1.Header1.FontName  = "Tahoma"
            .Column1.Header1.FontSize  = 8
            .Column1.Header1.Alignment = 2

            *-- Coluna 2: Nome (Rclis) Width=514
            .Column2.Width      = 514
            .Column2.ColumnOrder = 2
            .Column2.Movable    = .F.
            .Column2.Resizable  = .F.
            .Column2.ReadOnly   = .T.
            .Column2.Header1.Caption   = "Nome"
            .Column2.Header1.FontName  = "Tahoma"
            .Column2.Header1.FontSize  = 8
            .Column2.Header1.Alignment = 2

            *-- Coluna 3: CPF/CNPJ (Cpfs) Width=150
            .Column3.Width      = 150
            .Column3.ColumnOrder = 3
            .Column3.Movable    = .F.
            .Column3.Resizable  = .F.
            .Column3.ReadOnly   = .T.
            .Column3.Header1.Caption   = "CPF / CNPJ"
            .Column3.Header1.FontName  = "Tahoma"
            .Column3.Header1.FontSize  = 8
            .Column3.Header1.Alignment = 2

            *-- Coluna 4: Ult.Compra (Ultcomps) Width=75
            .Column4.Width      = 75
            .Column4.Movable    = .F.
            .Column4.Resizable  = .F.
            .Column4.ReadOnly   = .T.
            .Column4.Header1.Caption   = CHR(218) + "lt.Compra"
            .Column4.Header1.FontName  = "Tahoma"
            .Column4.Header1.FontSize  = 8
            .Column4.Header1.Alignment = 2

            *-- Coluna 5: Alterado em (DtAlts) Width=75
            .Column5.Width      = 75
            .Column5.Movable    = .F.
            .Column5.Resizable  = .F.
            .Column5.ReadOnly   = .T.
            .Column5.Header1.Caption   = "Alterado em"
            .Column5.Header1.FontName  = "Tahoma"
            .Column5.Header1.FontSize  = 8
            .Column5.Header1.Alignment = 2
        ENDWITH
        BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * CarregarLista - Popula grid com contas do filtro atual
    *===========================================================================
    PROCEDURE CarregarLista()
        *-- Legado (SIGCDCTA.SqlDados): a consulta SEMPRE filtra pelo grupo,
        *-- inclusive VAZIO - sem grupo a Lista abre vazia, esperando o
        *-- usuario escolher (regra #35a). Periodo ate 23:59:59 do dia final.
        LOCAL loc_oPg1, loc_cGrupo, loc_dDtIni, loc_dDtFim, loc_cFiltro

        TRY
            loc_oPg1 = THIS.pgf_4c_Paginas.Page1
            loc_cGrupo = ""
            loc_dDtIni = DATE() - 365
            loc_dDtFim = DATE()

            IF PEMSTATUS(loc_oPg1, "cnt_4c_Filtros", 5)
                IF PEMSTATUS(loc_oPg1.cnt_4c_Filtros, "txt_4c_Grupo", 5)
                    loc_cGrupo = ALLTRIM(NVL(loc_oPg1.cnt_4c_Filtros.txt_4c_Grupo.Value, ""))
                ENDIF
                IF PEMSTATUS(loc_oPg1.cnt_4c_Filtros, "txt_4c_DtIni", 5)
                    IF INLIST(VARTYPE(loc_oPg1.cnt_4c_Filtros.txt_4c_DtIni.Value), "D", "T")
                        loc_dDtIni = ConverterParaData(loc_oPg1.cnt_4c_Filtros.txt_4c_DtIni.Value)
                    ENDIF
                ENDIF
                IF PEMSTATUS(loc_oPg1.cnt_4c_Filtros, "txt_4c_DtFim", 5)
                    IF INLIST(VARTYPE(loc_oPg1.cnt_4c_Filtros.txt_4c_DtFim.Value), "D", "T")
                        loc_dDtFim = ConverterParaData(loc_oPg1.cnt_4c_Filtros.txt_4c_DtFim.Value)
                    ENDIF
                ENDIF
            ENDIF

            loc_cFiltro = "a.Grupos = " + EscaparSQL(PADR(loc_cGrupo, 10)) + ;
                " AND a.DtAlts BETWEEN " + FormatarDataSQL(loc_dDtIni) + ;
                " AND " + FormatarDataSQL(DTOT(loc_dDtFim) + 86399)

            THIS.DesvincularGradeLista()
            THIS.this_oBusinessObject.Buscar(loc_cFiltro)
            *-- legado (SqlDados): datas NULL viram vazio, senao a grade mostra .NULL.
            IF USED("cursor_4c_Dados")
                UPDATE cursor_4c_Dados SET DtAlts = CTOT("") WHERE ISNULL(DtAlts)
                UPDATE cursor_4c_Dados SET Ultcomps = CTOT("") WHERE ISNULL(Ultcomps)
            ENDIF
            THIS.LimparJobs()
            THIS.VincularGradeLista()

        CATCH TO loException
            MsgErro("Erro ao carregar lista:" + CHR(13) + loException.Message, "Erro")
        ENDTRY
    ENDPROC

    *===========================================================================
    * DesvincularGradeLista - solta a grade ANTES de o BO fechar e recriar o
    * cursor_4c_Dados. Fechar o RecordSource com a grade ligada faz o VFP
    * refazer as colunas sozinho: a coluna Nome ficava vazia e as larguras
    * voltavam ao default depois de trocar o grupo.
    *===========================================================================
    PROCEDURE DesvincularGradeLista()
        IF PEMSTATUS(THIS.pgf_4c_Paginas.Page1, "grd_4c_Lista", 5)
            THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.RecordSource = ""
        ENDIF
    ENDPROC

    *===========================================================================
    * VincularGradeLista - colunas como o legado monta em runtime (medido no
    * SIGCDCTA.SCX: 9 colunas, Verdana 9, conta inativa em vermelho).
    * Width DEPOIS do RecordSource/ControlSource (regra #41).
    *===========================================================================
    PROCEDURE VincularGradeLista()
        LOCAL loc_oGrade, loc_nI
        LOCAL ARRAY loc_aCol[9, 3]
        IF !USED("cursor_4c_Dados") OR !PEMSTATUS(THIS.pgf_4c_Paginas.Page1, "grd_4c_Lista", 5)
            RETURN
        ENDIF
        loc_aCol[1, 1] = "IClis"    && campo
        loc_aCol[1, 2] = 80         && largura
        loc_aCol[1, 3] = "C" + CHR(243) + "digo"
        loc_aCol[2, 1] = "Rclis"
        loc_aCol[2, 2] = 290
        loc_aCol[2, 3] = "Descri" + CHR(231) + CHR(227) + "o"
        loc_aCol[3, 1] = "Cpfs"
        loc_aCol[3, 2] = 140
        loc_aCol[3, 3] = "CPF/CNPJ"
        loc_aCol[4, 1] = "Situas"
        loc_aCol[4, 2] = 31
        loc_aCol[4, 3] = "Sit"
        loc_aCol[5, 1] = "Ultcomps"
        loc_aCol[5, 2] = 75
        loc_aCol[5, 3] = CHR(218) + "lt.Compra"
        loc_aCol[6, 1] = "DtAlts"
        loc_aCol[6, 2] = 75
        loc_aCol[6, 3] = "Alterado em"
        loc_aCol[7, 1] = "Usualts"
        loc_aCol[7, 2] = 80
        loc_aCol[7, 3] = "Usuar.Alt"
        loc_aCol[8, 1] = "Ddds"
        loc_aCol[8, 2] = 31
        loc_aCol[8, 3] = "DDD"
        loc_aCol[9, 1] = "Tel1s"
        loc_aCol[9, 2] = 105
        loc_aCol[9, 3] = "Telefone"

        loc_oGrade = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
        loc_oGrade.ColumnCount  = 9
        loc_oGrade.RecordSource = "cursor_4c_Dados"
        FOR loc_nI = 1 TO 9
            WITH loc_oGrade.Columns(loc_nI)
                .ControlSource = "cursor_4c_Dados." + loc_aCol[loc_nI, 1]
                .Width         = loc_aCol[loc_nI, 2]
                .Alignment     = 0
                .Movable       = .F.
                .Resizable     = .F.
                .ReadOnly      = .T.
                .FontName      = "Verdana"
                .FontSize      = 8         && frmcadastro.Init: SetAll FontSize 8 nas colunas
                .DynamicForeColor = "IIF(cursor_4c_Dados.Inativas = 1, RGB(255,0,0), RGB(0,0,0))"
                .Header1.Caption   = loc_aCol[loc_nI, 3]
                .Header1.FontName  = "Verdana"
                .Header1.FontSize  = 8
                .Header1.Alignment = 2
            ENDWITH
        ENDFOR
        GO TOP IN cursor_4c_Dados
        loc_oGrade.Refresh()
        THIS.AjustarBotoesPorModo()
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Habilita/desabilita botoes conforme registros
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_lTemRegistro, loc_oBotoes
        loc_lTemRegistro = USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
        loc_oBotoes = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes

        IF PEMSTATUS(loc_oBotoes, "cmd_4c_Visualizar", 5)
            loc_oBotoes.cmd_4c_Visualizar.Enabled = loc_lTemRegistro
        ENDIF
        IF PEMSTATUS(loc_oBotoes, "cmd_4c_Alterar", 5)
            loc_oBotoes.cmd_4c_Alterar.Enabled = loc_lTemRegistro
        ENDIF
        IF PEMSTATUS(loc_oBotoes, "cmd_4c_Excluir", 5)
            loc_oBotoes.cmd_4c_Excluir.Enabled = loc_lTemRegistro
        ENDIF
    ENDPROC

    *---------------------------------------------------------------------------
    * ValidarGrupoFiltro - Canonico Fortyus (SIGCDCTA.selecionar:8586, comentario
    * Tiago 07/12/2011): se o filtro Grupo estiver vazio, apenas move o foco
    * para o textbox silenciosamente e retorna .F. - NAO exibe MsgAviso.
    *---------------------------------------------------------------------------
    PROTECTED FUNCTION ValidarGrupoFiltro()
        LOCAL loc_oFiltros
        IF !PEMSTATUS(THIS, "pgf_4c_Paginas", 5) OR ;
           !PEMSTATUS(THIS.pgf_4c_Paginas, "Page1", 5) OR ;
           !PEMSTATUS(THIS.pgf_4c_Paginas.Page1, "cnt_4c_Filtros", 5) OR ;
           !PEMSTATUS(THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros, "txt_4c_Grupo", 5)
            RETURN .T.
        ENDIF
        loc_oFiltros = THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros
        IF EMPTY(ALLTRIM(NVL(loc_oFiltros.txt_4c_Grupo.Value, "")))
            loc_oFiltros.txt_4c_Grupo.SetFocus()
            RETURN .F.
        ENDIF
        RETURN .T.
    ENDFUNC

    *===========================================================================
    * KeyPress handlers - Filtros
    *===========================================================================
    PROCEDURE TxtGrupoFiltroKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.AbrirLookupGrupoFiltro(.F.)
            RETURN
        ENDIF
        IF par_nKeyCode = 13 OR par_nKeyCode = 9
            THIS.CarregarLista()
        ENDIF
    ENDPROC

    PROCEDURE TxtDtIniKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        *-- legado: getDtIni.LostFocus nao recarrega (so a data final)
    ENDPROC

    PROCEDURE TxtDtFimKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        *-- legado: getDtFim.LostFocus -> ThisForm.Selecionar()
        IF par_nKeyCode = 13 OR par_nKeyCode = 9
            THIS.Selecionar()
        ENDIF
    ENDPROC

    *===========================================================================
    * TxtDGrupoFiltroKeyPress - KeyPress no campo descricao do grupo filtro
    *===========================================================================
    PROCEDURE TxtDGrupoFiltroKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.AbrirLookupGrupoFiltro(.T.)
            RETURN
        ENDIF
        IF par_nKeyCode = 13 OR par_nKeyCode = 9
            THIS.CarregarLista()
        ENDIF
    ENDPROC

    *===========================================================================
    * AbrirLookupGrupoFiltro - Abre picker SigCdGcr para filtros (codigo ou descr)
    *===========================================================================
    PROCEDURE AbrirLookupGrupoFiltro(par_lPorDescr)
        LOCAL loc_oFiltros, loc_oLookup, loc_cValorAtual
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            loc_oFiltros = THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros

            IF par_lPorDescr
                loc_cValorAtual = ALLTRIM(NVL(loc_oFiltros.txt_4c_DGrupo.Value, ""))
                loc_oLookup = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                    "SigCdGcr", "cursor_4c_GrupoFiltro", "Descrs", loc_cValorAtual, ;
                    "Grupo de Contas", .F., .T., "")
            ELSE
                loc_cValorAtual = ALLTRIM(NVL(loc_oFiltros.txt_4c_Grupo.Value, ""))
                loc_oLookup = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                    "SigCdGcr", "cursor_4c_GrupoFiltro", "Codigos", loc_cValorAtual, ;
                    "Grupo de Contas", .F., .T., "")
            ENDIF

            IF VARTYPE(loc_oLookup) = "O"
                *-- Codigo exato: o Init do FormBuscaAuxiliar ja resolveu (regra #37)
                IF !loc_oLookup.this_lAchouRegistro
                    loc_oLookup.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
                    loc_oLookup.mAddColuna("Descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oLookup.Show()
                ENDIF

                IF loc_oLookup.this_lSelecionou AND USED("cursor_4c_GrupoFiltro")
                    SELECT cursor_4c_GrupoFiltro
                    loc_oFiltros.txt_4c_Grupo.Value  = ALLTRIM(NVL(cursor_4c_GrupoFiltro.Codigos, ""))
                    loc_oFiltros.txt_4c_DGrupo.Value = ALLTRIM(NVL(cursor_4c_GrupoFiltro.Descrs, ""))
                    USE IN cursor_4c_GrupoFiltro
                    THIS.Selecionar()
                    loc_lResultado = .T.
                ELSE
                    IF USED("cursor_4c_GrupoFiltro")
                        USE IN cursor_4c_GrupoFiltro
                    ENDIF
                ENDIF
                loc_oLookup.Release()
                loc_oLookup = .NULL.
            ENDIF

        CATCH TO loErr
            IF USED("cursor_4c_GrupoFiltro")
                USE IN cursor_4c_GrupoFiltro
            ENDIF
            MsgErro("Erro no lookup de Grupo:" + CHR(13) + loErr.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * FixarColunasGrades - as grades do clsconta vem da classe com
    * ColumnCount = -1. O mMontaGrade zera e reatribui o RecordSource de 11
    * delas, e com -1 o VFP RECONSTROI as colunas a partir do cursor: some o
    * fwcombo1 da grade de Limite de Credito (mmontagrade estourava em
    * `.Column1.fwcombo1.AddItem`) e o layout do SCX aplicado nas colunas.
    * Fixar o ColumnCount no numero de colunas existente impede a reconstrucao
    * (mesmo achado do FormCliente.RepararGradeiColunas).
    *===========================================================================
    PROTECTED PROCEDURE FixarColunasGrades(par_oContainer)
        LOCAL loc_nI, loc_oCtl, loc_nCols, loc_nM
        LOCAL ARRAY loc_aMem[1]
        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oCtl = par_oContainer.Controls(loc_nI)
            DO CASE
                CASE UPPER(loc_oCtl.BaseClass) == "GRID"
                    IF loc_oCtl.ColumnCount < 1
                        loc_nCols = 0
                        FOR loc_nM = 1 TO AMEMBERS(loc_aMem, loc_oCtl, 2)
                            IF UPPER(LEFT(loc_aMem[loc_nM], 6)) == "COLUMN"
                                loc_nCols = loc_nCols + 1
                            ENDIF
                        ENDFOR
                        IF loc_nCols > 0
                            loc_oCtl.ColumnCount = loc_nCols
                        ENDIF
                    ENDIF
                CASE UPPER(loc_oCtl.BaseClass) == "PAGEFRAME"
                    FOR loc_nM = 1 TO loc_oCtl.PageCount
                        THIS.FixarColunasGrades(loc_oCtl.Pages(loc_nM))
                    ENDFOR
                CASE PEMSTATUS(loc_oCtl, "ControlCount", 5)
                    THIS.FixarColunasGrades(loc_oCtl)
            ENDCASE
        ENDFOR
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - AddObject cria invisivel
    *===========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_i, loc_oControl
        IF VARTYPE(par_oContainer) != "O"
            RETURN
        ENDIF
        FOR loc_i = 1 TO par_oContainer.ControlCount
            loc_oControl = par_oContainer.Controls(loc_i)
            loc_oControl.Visible = .T.
            IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND loc_oControl.ControlCount > 0
                THIS.TornarControlesVisiveis(loc_oControl)
            ENDIF
        ENDFOR
    ENDPROC

    *===========================================================================
    * Botoes da Lista -> AcaoLista (opcoes do Grupo_op do legado)
    *   1 Incluir  2 Visualizar  3 Alterar  4 Excluir  5 Buscar
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        THIS.AcaoLista(1)
    ENDPROC

    PROCEDURE BtnVisualizarClick()
        THIS.AcaoLista(2)
    ENDPROC

    PROCEDURE BtnAlterarClick()
        THIS.AcaoLista(3)
    ENDPROC

    PROCEDURE BtnExcluirClick()
        THIS.AcaoLista(4)
    ENDPROC

    PROCEDURE BtnBuscarClick()
        THIS.AcaoLista(5)
    ENDPROC

    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * AcaoLista - Pagina.Lista.Grupo_op.Click do SIGCDCTA.SCX + o DoDefault do
    * frmcadastro. Diferenca de estrutura: no legado a grade e o cadastro usam o
    * MESMO cursor crSigCdCli; aqui a grade usa cursor_4c_Dados (CTABO) e a
    * conta escolhida vai por codigo ao mLeDados, que faz o ReQuery.
    *===========================================================================
    PROCEDURE AcaoLista(par_nOpcao, par_cCpf)
        LOCAL loc_lRetorno1, loc_cBloqCar, loc_cMudaCpfCgc, loc_cCodigo, loc_lTemReg
        LOCAL loc_nOpcao, loc_oGrade, loc_oP1
        loc_nOpcao    = IIF(VARTYPE(par_nOpcao) = "N", par_nOpcao, 2)
        loc_lRetorno1 = .F.
        loc_oGrade    = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
        loc_oP1       = THIS.this_oConta.pgframeDados.pgframeDados1

        THIS.PreCadastro     = .F.
        THIS.PrimeiraEntrada = .T.
        THIS.MudaVend        = fChecaAcesso(THIS.Name, "VENDEDOR")

        IF THIS.PrimeiraEntrada AND !THIS.CriouForm
            THIS.this_oConta.Criarform()
        ENDIF

        THIS.pgf_4c_Paginas.Page2.Enabled = .T.
        THIS.LockScreen   = .T.
        THIS.ProcuraVazia = .F.
        THIS.BuscaPor     = IIF(INLIST(loc_oGrade.ActiveColumn, 1, 2, 3), loc_oGrade.ActiveColumn, 1)

        loc_lTemReg = USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0 AND !EOF("cursor_4c_Dados")
        IF !loc_lTemReg AND loc_nOpcao <> 5
            THIS.ProcuraVazia = .T.
        ENDIF
        loc_cCodigo = IIF(loc_lTemReg, cursor_4c_Dados.IClis, "")

        WITH THIS.this_oConta.pgframeDados.pgframeDados6
            .get_Dcontacob.Value = ""
            .get_DContaM.Value   = ""
            .get_Nome.Value      = ""
        ENDWITH

        IF INLIST(loc_nOpcao, 1, 5) OR loc_lTemReg
            *-- a conta de venda consumidor (SigCdPac.CtVendaCs) so eh alterada /
            *-- excluida por quem tem o acesso CONTACONS: vira CONSULTA
            IF INLIST(loc_nOpcao, 3, 4) AND USED("crSigCdPac") AND ;
               PADR(loc_cCodigo, 10) == PADR(crSigCdPac.CtVendaCs, 10) AND ;
               !fChecaAcesso(THIS.Name, "CONTACONS")
                loc_nOpcao = 2
            ENDIF

            IF THIS.pcTpCadCli == "0"
                loc_cBloqCar    = "0"
                loc_cMudaCpfCgc = "1"
            ELSE
                loc_cBloqCar    = "1"
                loc_cMudaCpfCgc = "0"
            ENDIF

            *-- frmcadastro.Grupo_Op.Click: a acao em curso
            THIS.pcEscolha = ICASE(loc_nOpcao = 1, "INSERIR", loc_nOpcao = 2, "CONSULTAR", ;
                                   loc_nOpcao = 3, "ALTERAR", loc_nOpcao = 4, "EXCLUIR", "PROCURAR")
            THIS.this_cModoAtual = THIS.pcEscolha
            THIS.AjustarCaptionConfirmar()
            THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = (THIS.pcEscolha <> "CONSULTAR")

            loc_lRetorno1 = THIS.this_oConta.mLeDados( ;
                PADR(THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros.txt_4c_Grupo.Value, 10), ;
                PADR(IIF(INLIST(loc_nOpcao, 1, 5), "", loc_cCodigo), 10), ;
                THIS.pcTpCadCli, loc_cBloqCar, loc_cMudaCpfCgc)
        ENDIF

        IF loc_lRetorno1
            IF loc_nOpcao = 5
                WITH THIS.this_oConta.pgframeDados
                    .pgFrameDados1.Enabled = .T.
                    .ActivePage = .pgFrameDados1.PageOrder
                ENDWITH
            ENDIF
            THIS.pgf_4c_Paginas.ActivePage = 2
            THIS.pgf_4c_Paginas.Page2.Refresh()
        ELSE
            THIS.MAtivaPagina1()
        ENDIF
        THIS.Refresh()

        IF loc_lRetorno1
            *-- codigos do IBGE
            loc_oP1.getCidasIBGE.Value = 0
            loc_oP1.getUFIBGE.Value    = 0
            IF !INLIST(THIS.pcEscolha, "EXCLUIR", "PROCURAR")
                THIS.ChecaIBGE(crSigCdCli.Cidas, crSigCdCli.Estas, loc_oP1.getCidasIBGE, loc_oP1.getUFIBGE)
            ENDIF

            THIS.this_oConta.pgframeDados.pgFrameDados9.cmd_4c_CopImpGrups.Visible = INLIST(THIS.pcEscolha, "INSERIR", "ALTERAR")
            loc_oP1.cmd_4c_Alerta.Visible = INLIST(crSigCdPac.Alertas, 1, 2) AND ;
                fChecaAcesso(THIS.Name, "ALERTA") AND INLIST(THIS.pcEscolha, "INSERIR", "ALTERAR")

            IF INLIST(THIS.pcEscolha, "CONSULTAR", "ALTERAR", "EXCLUIR")
                THIS.CarregaToolTip()
                IF !THIS.DadosFiscais("CARREGAR")
                    THIS.LockScreen = .F.
                    RETURN .F.
                ENDIF
            ENDIF

            IF THIS.pcEscolha = "ALTERAR" AND !fChecaAcesso("SIGCDCTA", "ALTDTNASC")
                IF !EMPTY(crSigCdCli.nascs)
                    loc_oP1.getDatNas.Enabled = .F.
                ENDIF
            ENDIF

            IF PEMSTATUS(loc_oP1, "lblSaldoCash", 5)
                loc_oP1.lblSaldoCash.Visible = .F.
            ENDIF
            IF INLIST(THIS.pcEscolha, "ALTERAR", "EXCLUIR", "CONSULTAR") AND PEMSTATUS(THIS.this_oConta, "OpenCash", 5)
                THIS.this_oConta.OpenCash(crSigCdCli.Iclis)
            ENDIF

            *-- CPF vindo da operacao (inclusao automatica)
            IF loc_nOpcao = 1
                loc_oP1.GETCPFCGC.Value = IIF(VARTYPE(par_cCpf) = "C", par_cCpf, "")
            ENDIF

            IF THIS.pcEscolha = "INSERIR"
                REPLACE Situas WITH SUBSTR(crSigCdGcr.CfgCdGcr, 9, 3) IN crSigCdCli
                loc_oP1.get_Situa.Refresh()
                *-- limite de credito automatico do grupo
                IF crSigCdGcr.limcres = 1
                    INSERT INTO crSigClLcr (Contas, Grupos, cIdChaves, GruContas, limcres, moedas) ;
                        VALUES (crSigCdCli.IClis, crSigCdCli.Grupos, fUniqueIds(), ;
                                crSigCdCli.Grupos + crSigCdCli.IClis, crSigCdGcr.vrlimcre, crSigCdGcr.molimcre)
                ENDIF
            ENDIF

            THIS.AjustarWhenLegado()
        ENDIF

        THIS.pcEscInicial = THIS.pcEscolha
        THIS.LockScreen   = .F.
        THIS.this_oNav.Enabled = .T.
        RETURN loc_lRetorno1
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Grupo_Salva.Salva.Click do SCX + frmcadastro
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_nRetorno1
        *-- loc_nRetorno1: -1 erro de validacao / 0 exclusao com pendencias /
        *-- 1 pode gravar (mValidaObj do clsconta)
        IF !THIS.DadosFiscais("GRAVAR")
            RETURN .F.
        ENDIF

        loc_nRetorno1 = THIS.this_oConta.mValidaObj()

        IF THIS.pcEscolha == "PROCURAR"
            REPLACE Grupos WITH PADR(THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros.txt_4c_Grupo.Value, 10) IN crSigCdCli
        ENDIF

        IF loc_nRetorno1 < 1
            THIS.poDataMgr.RollBack()
        ENDIF

        IF loc_nRetorno1 >= 0
            THIS.pnRetGravacao = IIF(INLIST(THIS.pcEscolha, "INSERIR", "ALTERAR", "EXCLUIR"), 0, 1)
            IF loc_nRetorno1 > 0
                THIS.ExecutarAcaoConfirmada()
                IF THIS.pcEscolha == "EXCLUIR" AND THIS.plCancelar
                    THIS.pnRetGravacao = 1
                ENDIF
            ENDIF

            IF THIS.pnRetGravacao > 0
                THIS.this_oConta.Ocultarform()
                THIS.this_oConta.Desmontafichatecnica()
                IF THIS.pcTpSaida == "0"
                    THIS.MAtivaPagina1()
                ELSE
                    THIS.Release()      && aberto com conta/CPF: fecha ao gravar
                ENDIF
            ELSE
                IF loc_nRetorno1 > 0
                    MsgAviso("Erro na Grava" + CHR(231) + CHR(227) + "o dos Dados, Favor Clicar no Bot" + CHR(227) + ;
                        "o [" + ALLTRIM(THIS.pcEscolha) + "] Novamente.", goSistema.TituloSistema)
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * ExecutarAcaoConfirmada - frmcadastro.Grupo_Salva.Salva.Click (msv_*)
    *===========================================================================
    PROCEDURE ExecutarAcaoConfirmada()
        THIS.plCancelar = .F.
        DO CASE
            CASE THIS.pcEscolha = "INSERIR" OR THIS.pcEscolha = "ALTERAR"
                *-- msv_inserir / msv_alterar do SCX: grava pelo clsconta
                THIS.this_oConta.mGravaDados()
            CASE THIS.pcEscolha = "EXCLUIR"
                IF MsgConfirma("Deseja Realmente Excluir Esses Dados?", ;
                               "Confirma" + CHR(231) + CHR(227) + "o de Exclus" + CHR(227) + "o")
                    THIS.MsvExcluir()
                ELSE
                    THIS.plCancelar = .T.
                ENDIF
            CASE THIS.pcEscolha = "PROCURAR"
                IF USED("crSigCdCli")
                    SELECT crSigCdCli
                    DELETE
                ENDIF
                THIS.MsvProcurar()
        ENDCASE
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Grupo_Salva.Cancelar.Click do SCX + frmcadastro
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        LOCAL loc_nCodigo
        loc_nCodigo = IIF(USED("crSigCdCli"), crSigCdCli.NClis, 0)

        THIS.plCancelar = !INLIST(THIS.pcEscolha, "INSERIR", "ALTERAR") OR ;
            MsgConfirma("Confirma o Cancelamento Dos Dados Informados?", ;
                        "Confirma" + CHR(231) + CHR(227) + "o de Cancelamento")

        IF THIS.plCancelar
            *-- devolve o numero do codigo automatico reservado no mLeDados
            IF THIS.pcEscolha = "INSERIR" AND crSigCdGcr.TpCods = 1
                DO CASE
                    CASE crSigCdGcr.TpEmps = 1
                        = fCanUniqueKey(loc_nCodigo, ALLTRIM(crSigCdGcr.Codigos) + go_4c_Sistema.cCodEmpresa)
                    CASE crSigCdGcr.TpEmps = 3
                        = fCanUniqueKey(loc_nCodigo, ALLTRIM(crSigCdGcr.Codigos) + "LED")
                    OTHERWISE
                        = fCanUniqueKey(loc_nCodigo, ALLTRIM(crSigCdGcr.Codigos))
                ENDCASE
            ENDIF
            THIS.this_oConta.Ocultarform()
            THIS.this_oConta.Desmontafichatecnica()
            IF THIS.pcTpSaida == "0"
                THIS.MAtivaPagina1()
            ELSE
                THIS.Release()
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * MAtivaPagina1 - mAtivaPagina1 do SCX: volta para a Lista, recarrega a
    * grade, acrescenta as contas achadas pelo Buscar (crProcurar) e posiciona
    * na ultima conta tratada (CodClis).
    *===========================================================================
    PROCEDURE MAtivaPagina1()
        LOCAL loc_cChv, loc_cSQL
        IF VARTYPE(THIS.poDataMgr) = "O"
            THIS.poDataMgr.RollBack()
        ENDIF
        THIS.LockScreen = .T.

        IF THIS.pcTpCadCli == "1" AND THIS.pcEscInicial == "INSERIR" AND !THIS.plCancelar
            *-- cadastro de clientes: auto-inclusao em sequencia
            THIS.LockScreen = .F.
            THIS.AcaoLista(1)
            RETURN
        ENDIF

        THIS.pcEscInicial = ""
        THIS.CarregarLista()

        IF THIS.BuscaPor = 4         && busca por caracteristica ignora o periodo
            IF USED("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                ZAP
            ENDIF
            THIS.BuscaPor = 1
        ENDIF

        IF USED("crProcurar") AND RECCOUNT("crProcurar") > 0 AND USED("cursor_4c_Dados")
            SELECT crProcurar
            SCAN
                loc_cChv = crProcurar.IClis
                SELECT cursor_4c_Dados
                LOCATE FOR IClis == loc_cChv
                IF EOF("cursor_4c_Dados")
                    loc_cSQL = "SELECT a.IClis, a.Grupos, a.Rclis, a.Cpfs, a.Rgs, a.Situas, a.DtAlts, a.Ultcomps," + ;
                        " a.Usualts, a.Inativas, a.Ddds, a.Tel1s FROM SigCdCli a WHERE a.IClis = " + EscaparSQL(loc_cChv)
                    IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TmpCli") > 0 AND RECCOUNT("cursor_4c_TmpCli") > 0
                        SELECT cursor_4c_TmpCli
                        SCATTER MEMVAR MEMO
                        INSERT INTO cursor_4c_Dados FROM MEMVAR
                    ENDIF
                ENDIF
                SELECT crProcurar
            ENDSCAN
            IF USED("cursor_4c_TmpCli")
                USE IN cursor_4c_TmpCli
            ENDIF
            ZAP IN crProcurar
            WAIT WINDOW "Atualizando a Grade..." TIMEOUT 2
        ENDIF

        THIS.PosicionarLista(THIS.CodClis)
        THIS.pcEscolha       = ""
        THIS.this_cModoAtual = "LISTA"
        THIS.AjustarCaptionConfirmar()
        THIS.pgf_4c_Paginas.Page2.Enabled = .F.
        THIS.this_oConta.Visible = .F.
        THIS.pgf_4c_Paginas.ActivePage = 1
        THIS.AjustarBotoesPorModo()
        THIS.LockScreen = .F.
        THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
    ENDPROC

    *===========================================================================
    * PosicionarLista - SET NEAR + SEEK do legado (posiciona na conta ou na
    * proxima em ordem de codigo)
    *===========================================================================
    PROCEDURE PosicionarLista(par_cIclis)
        IF !USED("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
            RETURN
        ENDIF
        SELECT cursor_4c_Dados
        LOCATE FOR IClis == PADR(NVL(par_cIclis, ""), 10)
        IF EOF("cursor_4c_Dados")
            GO TOP IN cursor_4c_Dados
        ENDIF
    ENDPROC

    *===========================================================================
    * AjustarCaptionConfirmar - em PROCURAR o botao nao grava: executa a busca
    *===========================================================================
    PROCEDURE AjustarCaptionConfirmar()
        WITH THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            .Caption = IIF(THIS.pcEscolha == "PROCURAR", "Procurar", "\<Confirmar")
        ENDWITH
    ENDPROC

    *===========================================================================
    * AjustarWhenLegado - When que o SCX sobrescreve em membros do clsconta.
    * When de membro herdado nao se sobrescreve por fora; o efeito (campo que
    * nao recebe foco) eh reproduzido por ReadOnly / Enabled conforme o modo.
    *===========================================================================
    PROCEDURE AjustarWhenLegado()
        LOCAL loc_lEdita, loc_oP1, loc_oP7
        loc_lEdita = INLIST(THIS.pcEscolha, "INSERIR", "ALTERAR")
        loc_oP1    = THIS.this_oConta.pgframeDados.pgframeDados1
        loc_oP7    = THIS.this_oConta.pgframeDados.pgframeDados7

        *-- getDataLead.When: Return .F.
        IF PEMSTATUS(loc_oP1, "getDataLead", 5)
            loc_oP1.getDataLead.ReadOnly = .T.
            loc_oP1.getDataLead.TabStop  = .F.
        ENDIF
        *-- op_vincula.When / AlteraSenha.When: so em INSERIR / ALTERAR
        IF PEMSTATUS(loc_oP7, "op_vincula", 5)
            loc_oP7.op_vincula.Enabled = loc_lEdita
        ENDIF
        IF PEMSTATUS(loc_oP7, "AlteraSenha", 5)
            loc_oP7.AlteraSenha.Enabled = loc_lEdita
        ENDIF
        *-- GetTel1.When: no maximo 5 logs de alteracao de telefone por conta
        THIS.this_lTel1Bloqueado = .F.
        IF loc_lEdita AND USED("crSigTelLg")
            SELECT COUNT(*) AS nTot FROM crSigTelLg ;
                WHERE Grupos = crSigCdCli.Grupos AND Contas = crSigCdCli.Iclis ;
                INTO CURSOR cursor_4c_TotTel
            THIS.this_lTel1Bloqueado = (cursor_4c_TotTel.nTot >= 5)
            USE IN cursor_4c_TotTel
        ENDIF
        IF PEMSTATUS(loc_oP1, "GetTel1", 5)
            loc_oP1.GetTel1.ReadOnly = (!loc_lEdita OR THIS.this_lTel1Bloqueado)
        ENDIF
        *-- Gradei (limite de credito): a coluna 1 eh refeita pelo mmontagrade
        IF PEMSTATUS(loc_oP7, "Gradei", 5) AND loc_oP7.Gradei.ColumnCount > 0 AND ;
           PEMSTATUS(loc_oP7.Gradei.Column1, "fwcombo1", 5)
            BINDEVENT(loc_oP7.Gradei.Column1.fwcombo1, "LostFocus", THIS, "LimiteGrupoLostFocus")
        ENDIF
    ENDPROC

    PROCEDURE Tel1GotFocus()
        IF THIS.this_lTel1Bloqueado
            MsgErro("Conta: " + ALLTRIM(crSigCdCli.Grupos) + "-" + ALLTRIM(crSigCdCli.Iclis) + ;
                " j" + CHR(225) + " ultrapassou o limite de 5 Logs de Altera" + CHR(231) + CHR(245) + ;
                "es de Telefone !!!!", "Aten" + CHR(231) + CHR(227) + "o")
        ENDIF
    ENDPROC

    *===========================================================================
    * PaginaContaActivate - pgframeDadosN.Activate do SCX: a barra acompanha
    *===========================================================================
    PROCEDURE PaginaContaActivate()
        LOCAL ARRAY loc_aEv[1]
        LOCAL loc_nPag
        IF AEVENTS(loc_aEv, 0) > 0 AND VARTYPE(loc_aEv[1]) = "O"
            loc_nPag = VAL(SUBSTR(loc_aEv[1].Name, 13))
            IF BETWEEN(loc_nPag, 1, 12)
                THIS.this_oNav.Value = loc_nPag
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * pgframeDados5.Command1.Click do SCX - limpa a senha da conta
    *===========================================================================
    PROCEDURE LimparSenhaClick()
        UPDATE crSigCdCli SET Senhas = ""
    ENDPROC

    *===========================================================================
    * Gradei.Column1.fwcombo1.LostFocus do SCX - grupo informado com valor
    * vazio: traz o limite de credito configurado no grupo (INSERIR)
    *===========================================================================
    PROCEDURE LimiteGrupoLostFocus()
        LOCAL loc_nSelect
        IF EMPTY(crSigClLcr.limcres) AND THIS.pcEscolha = "INSERIR"
            loc_nSelect = SELECT()
            SELECT vrlimcre, molimcre, limcres FROM crSigCdGcr WHERE codigos = crSigClLcr.grupos INTO CURSOR cursor_4c_Aux
            IF cursor_4c_Aux.limcres = 1
                REPLACE crSigClLcr.limcres WITH cursor_4c_Aux.vrlimcre
                REPLACE crSigClLcr.moedas  WITH cursor_4c_Aux.molimcre
                THIS.this_oConta.pgframeDados.pgframeDados7.Gradei.Refresh()
            ENDIF
            USE IN cursor_4c_Aux
            SELECT (loc_nSelect)
        ENDIF
    ENDPROC

    *===========================================================================
    * btnAlerta.Click do SCX - Do Form SigCdAle (migrado: Formale)
    *===========================================================================
    PROCEDURE AlertaClick()
        LOCAL loc_oFrm
        loc_oFrm = .NULL.
        TRY
            loc_oFrm = CREATEOBJECT("Formale", THIS, crSigCdCli.iclis, crSigCdCli.grupos)
        CATCH TO loException
            MsgErro("Erro ao abrir Alertas:" + CHR(13) + loException.Message, "Erro")
        ENDTRY
        IF VARTYPE(loc_oFrm) = "O"
            loc_oFrm.Show()      && fora do TRY (regra #29)
        ENDIF
    ENDPROC

    *===========================================================================
    * FiscalWhen / FiscalValid - When/Valid dos campos da grade fiscal da aba
    * Dados Contabeis (TxtFiscalCTA_4c). Identicos nos 9 impostos no legado.
    *===========================================================================
    PROCEDURE FiscalWhen(par_oTxt)
        LOCAL loc_oCnt, loc_lEdita
        loc_oCnt   = par_oTxt.Parent
        loc_lEdita = INLIST(THIS.pcEscolha, "INSERIR", "ALTERAR")
        DO CASE
            CASE par_oTxt.this_cPapel == "GRUPO"
                RETURN loc_lEdita
            CASE par_oTxt.this_cPapel == "CONTA"
                RETURN loc_lEdita AND !EMPTY(loc_oCnt.txt_4c_CdGrupos.Value)
            CASE par_oTxt.this_cPapel == "DESCR"
                RETURN loc_lEdita AND !EMPTY(loc_oCnt.txt_4c_CdGrupos.Value) AND EMPTY(loc_oCnt.txt_4c_CdContas.Value)
            CASE par_oTxt.this_cPapel == "PCT"
                RETURN loc_lEdita AND !EMPTY(loc_oCnt.txt_4c_CdGrupos.Value) AND !EMPTY(loc_oCnt.txt_4c_CdContas.Value)
            CASE par_oTxt.this_cPapel == "RECEITA"
                RETURN loc_lEdita AND !EMPTY(loc_oCnt.txt_4c_CdGrupos.Value) AND ;
                    !EMPTY(loc_oCnt.txt_4c_CdContas.Value) AND !EMPTY(loc_oCnt.txt_4c_PctAliqs.Value)
        ENDCASE
        RETURN .T.
    ENDPROC

    PROCEDURE FiscalValid(par_oTxt)
        LOCAL loc_oCnt, loc_cGru
        loc_oCnt = par_oTxt.Parent
        DO CASE
            CASE par_oTxt.this_cPapel == "GRUPO"
                IF !EMPTY(par_oTxt.Value)
                    = fAcessoContab(gc_4c_UsuarioLogado, "C", par_oTxt.Value, par_oTxt)
                ELSE
                    loc_oCnt.txt_4c_CdContas.Value = ""
                    loc_oCnt.txt_4c_DsContas.Value = ""
                    loc_oCnt.txt_4c_PctAliqs.Value = 0
                    loc_oCnt.txt_4c_Receitas.Value = ""
                ENDIF

            CASE par_oTxt.this_cPapel == "CONTA"
                IF !EMPTY(par_oTxt.Value)
                    loc_cGru = PADR(loc_oCnt.txt_4c_CdGrupos.Value, 10)
                    IF !fAcessoContas(gc_4c_UsuarioLogado, loc_cGru, "C", par_oTxt.Value, par_oTxt, loc_oCnt.txt_4c_DsContas)
                        MsgAviso("Acesso Negado " + CHR(224) + " Conta Informada!!!", "Checagem de Acesso")
                        loc_oCnt.txt_4c_CdContas.Value = ""
                    ENDIF
                ENDIF
                IF EMPTY(par_oTxt.Value)
                    loc_oCnt.txt_4c_DsContas.Value = ""
                    loc_oCnt.txt_4c_PctAliqs.Value = 0
                    loc_oCnt.txt_4c_Receitas.Value = ""
                ENDIF
                loc_oCnt.txt_4c_DsContas.Refresh()
                loc_oCnt.txt_4c_PctAliqs.Refresh()
                loc_oCnt.txt_4c_Receitas.Refresh()

            CASE par_oTxt.this_cPapel == "DESCR"
                IF !EMPTY(par_oTxt.Value)
                    loc_cGru = PADR(loc_oCnt.txt_4c_CdGrupos.Value, 10)
                    IF !fAcessoContas(gc_4c_UsuarioLogado, loc_cGru, "D", par_oTxt.Value, loc_oCnt.txt_4c_CdContas, par_oTxt)
                        MsgAviso("Acesso Negado " + CHR(224) + " Conta Informada!!!", "Checagem de Acesso")
                        loc_oCnt.txt_4c_CdContas.Value = ""
                        loc_oCnt.txt_4c_DsContas.Value = ""
                    ENDIF
                ENDIF
                IF EMPTY(par_oTxt.Value)
                    loc_oCnt.txt_4c_DsContas.Value = ""
                    loc_oCnt.txt_4c_PctAliqs.Value = 0
                    loc_oCnt.txt_4c_Receitas.Value = ""
                ENDIF
                loc_oCnt.txt_4c_CdContas.Refresh()
                loc_oCnt.txt_4c_PctAliqs.Refresh()
                loc_oCnt.txt_4c_Receitas.Refresh()
        ENDCASE
        RETURN .T.
    ENDPROC

    *===========================================================================
    * PerguntarModoProcura - Do Form SigOpCtd do legado (1 comeca com /
    * 2 termina com / 3 contem / 4 igual; 0 = desistiu)
    *===========================================================================
    PROCEDURE PerguntarModoProcura(par_cGrupo)
        LOCAL loc_oDlg, loc_cMsg, loc_nRet
        loc_nRet = 0
        loc_cMsg = IIF(EMPTY(ALLTRIM(NVL(par_cGrupo, ""))), ;
            "Procura Sem Grupo Definido", ;
            'Procura No Grupo "' + ALLTRIM(par_cGrupo) + '"')
        loc_oDlg = .NULL.
        TRY
            loc_oDlg = CREATEOBJECT("FormOpcaoBusca", loc_cMsg)
        CATCH TO loException
            MsgErro("Erro ao abrir a op" + CHR(231) + CHR(227) + "o de procura:" + CHR(13) + loException.Message, "Erro")
            loc_oDlg = .NULL.
        ENDTRY
        IF VARTYPE(loc_oDlg) = "O"
            loc_oDlg.Show()                 && fora do TRY (regra #29)
            loc_nRet = loc_oDlg.this_nRetorno
            loc_oDlg.Release()
        ENDIF
        RETURN loc_nRet
    ENDPROC

    *===========================================================================
    * KeyPress - atalhos do frmcadastro na Lista
    *===========================================================================
    PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF THIS.pgf_4c_Paginas.ActivePage <> 1
            RETURN
        ENDIF
        DO CASE
            CASE par_nKeyCode = 13 AND TYPE("THIS.ActiveControl.BaseClass") = "C" AND ;
                 UPPER(THIS.ActiveControl.BaseClass) = "GRID"
                NODEFAULT
                THIS.AcaoLista(2)
            CASE par_nKeyCode = -1 AND fChecaAcesso(THIS.Name, "INSERIR")
                NODEFAULT
                THIS.AcaoLista(1)
            CASE par_nKeyCode = -2 AND fChecaAcesso(THIS.Name, "ALTERAR")
                NODEFAULT
                THIS.AcaoLista(3)
            CASE par_nKeyCode = -3 AND fChecaAcesso(THIS.Name, "EXCLUIR")
                NODEFAULT
                THIS.AcaoLista(4)
            CASE par_nKeyCode = -4
                NODEFAULT
                THIS.AcaoLista(5)
            CASE par_nKeyCode = -7       && F8 - busca por LIKE no fwBuscaExt
                NODEFAULT
                goSistema.BuscaP = .T.
        ENDCASE
    ENDPROC

    *===========================================================================
    * Activate - legado: esconde a janela da ficha tecnica
    *===========================================================================
    PROCEDURE Activate()
        IF VARTYPE(THIS.this_oConta) = "O"
            THIS.this_oConta.Ocultarform()
        ENDIF
        DODEFAULT()
    ENDPROC

    *===========================================================================
    * Selecionar - Selecionar do SCX: valida o filtro e recarrega a Lista
    * (LostFocus do grupo e da data final)
    *===========================================================================
    PROCEDURE Selecionar()
        LOCAL loc_oFil, loc_dIni, loc_dFim
        IF INLIST(THIS.pcEscolha, "PROCURAR", "LISTAR", "GRADE")
            RETURN
        ENDIF
        loc_oFil = THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros
        loc_dIni = loc_oFil.txt_4c_DtIni.Value
        loc_dFim = loc_oFil.txt_4c_DtFim.Value
        IF EMPTY(loc_oFil.txt_4c_Grupo.Value)
            loc_oFil.txt_4c_Grupo.SetFocus()
            RETURN
        ENDIF
        IF EMPTY(loc_dIni)
            MsgInfo("Data Inicial Inv" + CHR(225) + "lida.", "Aten" + CHR(231) + CHR(227) + "o!!!")
            loc_oFil.txt_4c_Grupo.SetFocus()
            RETURN
        ENDIF
        IF !EMPTY(loc_dFim) AND loc_dFim < loc_dIni
            MsgInfo("Data Final Menor Do Que a Inicial!!!", "Aten" + CHR(231) + CHR(227) + "o!!!")
            loc_oFil.txt_4c_Grupo.SetFocus()
            RETURN
        ENDIF
        WITH THIS.pgf_4c_Paginas.Page1
            .cnt_4c_Mensagem.Visible = .T.
            .cnt_4c_Mensagem.Refresh()
            THIS.CarregarLista()
            .cnt_4c_Mensagem.Visible = .F.
            IF !USED("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") < 1
                MsgInfo("N" + CHR(227) + "o Existem Registros Para Este Grupo Neste Per" + CHR(237) + "odo!!!", ;
                    "Aten" + CHR(231) + CHR(227) + "o!!!")
                loc_oFil.txt_4c_Grupo.SetFocus()
            ENDIF
        ENDWITH
    ENDPROC

    *===========================================================================
    * LimparJobs - LimparJobs do SCX: grupo de JOBs (Coletors = 10) esconde da
    * Lista os JOBs de acesso restrito ao usuario
    *===========================================================================
    PROCEDURE LimparJobs()
        LOCAL loc_cGrupo
        IF !USED("crSigCdGcr") OR !USED("cursor_4c_Dados")
            RETURN
        ENDIF
        loc_cGrupo = PADR(THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros.txt_4c_Grupo.Value, 10)
        SELECT crSigCdGcr
        LOCATE FOR Codigos = loc_cGrupo
        IF !EOF("crSigCdGcr") AND crSigCdGcr.Coletors = 10
            SELECT cursor_4c_Dados
            SCAN
                IF !fChecaAcessoJOB(gc_4c_UsuarioLogado, cursor_4c_Dados.IClis, THIS.poDataMgr)
                    DELETE IN cursor_4c_Dados
                ENDIF
            ENDSCAN
            GO TOP IN cursor_4c_Dados
        ENDIF
    ENDPROC

    *===========================================================================
    * Unload / Destroy
    *===========================================================================
    PROCEDURE Unload()
        IF USED("Pais")
            USE IN Pais
        ENDIF
    ENDPROC

    PROCEDURE Destroy()
        LOCAL loc_cErro
        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF
        IF USED("cursor_4c_GrupoFiltro")
            USE IN cursor_4c_GrupoFiltro
        ENDIF
        IF VARTYPE(THIS.poDataMgr) = "O"
            THIS.poDataMgr.Release()
        ENDIF
        THIS.poDataMgr            = .NULL.
        THIS.this_oLayout         = .NULL.
        THIS.this_oNav            = .NULL.
        THIS.this_oConta          = .NULL.
        THIS.this_oBusinessObject = .NULL.
        loc_cErro = THIS.this_cErroAnterior
        IF EMPTY(loc_cErro)
            ON ERROR
        ELSE
            ON ERROR &loc_cErro
        ENDIF
        DODEFAULT()
    ENDPROC

    *===========================================================================
    * CarregaToolTip - CarregaToolTip do SCX: dicas com as descricoes de
    * segmento, classificacao e situacao + tabelas de desconto
    *===========================================================================
    PROCEDURE CarregaToolTip()
        LOCAL loc_cQuery
        If Not Empty(crSigCdCli.CodSegs)
            THISFORM.poDataMgr.CursorQuery([SigCdSct], [LocalSct], [Codigos], crSigCdCli.CodSegs, [Descs])
            If Not Used([LocalSct])
                MsgErro([Favor Reinicializar o Processo!!!], ([Falha na Conex] + CHR(227) + [o (CursorQuery - LocalSct)]))
                Return .f.
            EndIf
            Select LocalSct
            Go Top In LocalSct
            If Not Eof([LocalSct])
                THISFORM.this_oConta.pgframeDados.pgframeDados1.get_Seg.ToolTipText = Alltrim(LocalSct.Descs)
            EndIf
            Use In LocalSct
        EndIf

        If Not Empty(crSigCdCli.Codigos)
            loc_cQuery = [Select Descs ] + ;
                        [From SigCdClc ] + ;
                       [Where Grupos = '] + crSigCdCli.Grupos + [' And ] + ;
                                [Codigos = '] + crSigCdCli.Codigos + [']

            If (THISFORM.poDataMgr.SqlExecute(loc_cQuery, [LocalClc]) < 1)
                MsgErro([Favor Reinicializar o Processo!!!], ([Falha na Conex] + CHR(227) + [o (LocalClc)]))
                Return 0
            EndIf
            Select LocalClc
            Go Top In LocalClc
            If Not Eof([LocalClc])
                THISFORM.this_oConta.pgframeDados.pgframeDados1.getClacod.ToolTipText = Alltrim(LocalClc.Descs)
            EndIf
            Use In LocalClc
        EndIf

        If Not Empty(crSigCdCli.Situas)
            loc_cQuery = [Select Descrs ] + ;
                        [From SigCdCst ] + ;
                       [Where Codigos = '] + crSigCdCli.Situas + [']

            If (THISFORM.poDataMgr.SqlExecute(loc_cQuery, [LocalCst]) < 1)
                MsgErro([Favor Reinicializar o Processo!!!], ([Falha na Conex] + CHR(227) + [o (LocalCst)]))
                Return 0
            EndIf
            Select LocalCst
            Go Top In LocalCst
            If Not Eof([LocalCst])
                THISFORM.this_oConta.pgframeDados.pgframeDados1.get_Situa.ToolTipText = Alltrim(LocalCst.Descrs)
            EndIf
            Use In LocalCst
        EndIf

        With THISFORM.this_oConta.pgframeDados.pgframeDados2.cnt_Limite
            .get_Dtabp.Value = []
            If Not Empty(crSigCdCli.TabDs)
                If (THISFORM.poDataMgr.SqlExecute([Select Descrs From SigOpTdz Where Codigos ='] + crSigCdCli.TabDs + ['], [crTmp]) < 1)
                    MsgErro('Favor Reinicializar o Processo.', ('Falha na Conex' + CHR(227) + 'o'))
                    Return 0
                EndIf
                Go Top In crTmp
                .get_Dtabp.Value = Iif(Eof([crTmp]), [], crTmp.Descrs)
            EndIf
            .get_Dtabp.Refresh 

            .getDTabD2s.Value = []
            If Not Empty(crSigCdCli.TabD2s)
                If (THISFORM.poDataMgr.SqlExecute([Select Descrs From SigOpTdz Where Codigos ='] + crSigCdCli.TabD2s + ['], [crTmp]) < 1)
                    MsgErro('Favor Reinicializar o Processo.', ('Falha na Conex' + CHR(227) + 'o'))
                    Return 0
                EndIf
                Go Top In crTmp
                .getDTabD2s.Value = Iif(Eof([crTmp]), [], crTmp.Descrs)
            EndIf
            .getDTabD2s.Refresh 
        EndWith

    ENDPROC

    *===========================================================================
    * ChecaIBGE - codigos IBGE do municipio e da UF (vermelho se nao achou)
    *===========================================================================
    PROCEDURE ChecaIBGE(par_uMun, par_uUFs, par_uObC, par_uObU)
        LOCAL loc_nRtC, loc_nRtU, loc_cQuery

        loc_nRtC = 9999999

        loc_cQuery = [Select a.Codigos ] + ;
                    [From SigCdMun a, SigCdUfs b ] + ;
                   [Where a.Descs = '] + Padr(fLimpaTexto(Upper(par_uMun)), 40) + [' And ] + ;
                            [a.UFIBGEs = b.UFIBGEs And ] + ;
                            [b.Estados = '] + par_uUFs + [']

        If (THISFORM.poDataMgr.SqlExecute(loc_cQuery, [LocalMunic]) < 1)
            MsgErro([Favor Reinicializar o Processo!!!], ([Falha na Conex] + CHR(227) + [o (LocalMunic)]))
            Return 0
        EndIf

        Select LocalMunic
        Go Top In LocalMunic
        If Not Eof([LocalMunic])
            loc_nRtC = Int(Val(LocalMunic.Codigos))
        EndIf

        par_uObC.Value = loc_nRtC
        par_uObC.Refresh
        par_uObC.Forecolor = Rgb(0,0,0)
        If (loc_nRtC = 9999999)
            par_uObC.Forecolor = Rgb(255,0,0)
        EndIf

        loc_nRtU = 99

        loc_cQuery = [Select UFIBGEs ] + ;
                    [From SigCdUfs ] + ;
                   [Where Estados = '] + Padr(par_uUFs, 2) + [']

        If (THISFORM.poDataMgr.SqlExecute(loc_cQuery, [LocalUF]) < 1)
            MsgErro([Favor Reinicializar o Processo!!!], ([Falha na Conex] + CHR(227) + [o (LocalUF)]))
            Return 0
        EndIf

        Select LocalUF
        Go Top In LocalUF
        If Not Eof([LocalUF])
            loc_nRtU = LocalUF.UFIBGEs
        EndIf

        par_uObU.Value = loc_nRtU
        par_uObU.Refresh
        par_uObU.Forecolor = Rgb(0,0,0)
        If (loc_nRtU = 99)
            par_uObU.Forecolor = Rgb(255,0,0)
        EndIf
    ENDPROC

    *===========================================================================
    * DadosFiscais - DadosFiscais do SCX: grade fiscal da aba Dados
    * Contabeis <-> colunas CfgFis<imposto>s da SigCdCli ("GRAVAR"/"CARREGAR")
    *===========================================================================
    PROCEDURE DadosFiscais(par_uTip)
        LOCAL loc_nCnt, loc_cCpo, loc_oObj, loc_cSel, loc_cUpd, loc_cQuery
        LOCAL ARRAY loc_aArr(9, 1)

        loc_aArr(1,1) = [ICMS]
        loc_aArr(2,1) = [IPI]
        loc_aArr(3,1) = [II]
        loc_aArr(4,1) = [ISS]
        loc_aArr(5,1) = [IRRF]
        loc_aArr(6,1) = [INSS]
        loc_aArr(7,1) = [PIS]
        loc_aArr(8,1) = [CSSL]
        loc_aArr(9,1) = [COFINS]

        For loc_nCnt = 1 To 9
            loc_cCpo = Left(loc_aArr(loc_nCnt, 1), 2)
            loc_oObj = THISFORM.this_oConta.PgframeDados.PgFrameDados9.cnt_4c_&loc_cCpo.
            loc_cSel = crSigCdCli.CfgFis&loc_cCpo.s

            *** mena - 30/06/2014 - incluida posicao 37 da string de configuracao (flag NF) ao gravar e ler ***
            If (par_uTip = [GRAVAR])
                If Not Empty(loc_oObj.txt_4c_CdGrupos.Value) And Not Empty(loc_oObj.txt_4c_CdContas.Value) And Not Empty(loc_oObj.txt_4c_PctAliqs.Value)
                    loc_oObj.opt_4c_SelTipos.Value = 2
                EndIf

                loc_cUpd =    Padr(loc_oObj.txt_4c_CdGrupos.Value, 10) + ;
                        Padr(loc_oObj.txt_4c_CdContas.Value, 10) + ;
                        Padr(loc_oObj.txt_4c_PctAliqs.Value, 05) + ;
                        Padr(loc_oObj.txt_4c_Receitas.Value, 10) + ;
                        Padr(loc_oObj.opt_4c_SelTipos.Value, 01) + ;
                        Padr(loc_oObj.chk_4c_SelFI.Value, 01) + ;
                        Space(13) && Esse Space(14) esta guardado para necessidade futura

                Replace CfgFis&loc_cCpo.s With loc_cUpd In crSigCdCli
            Else
                loc_oObj.txt_4c_CdGrupos.Value = Substr(loc_cSel, 01, 10)
                loc_oObj.txt_4c_CdContas.Value = Substr(loc_cSel, 11, 10)
                loc_oObj.txt_4c_DsContas.Value = []
                loc_oObj.txt_4c_PctAliqs.Value = Val(Substr(loc_cSel, 21, 5))
                loc_oObj.txt_4c_Receitas.Value = Substr(loc_cSel, 26, 10)
                loc_oObj.opt_4c_SelTipos.Value = Val(Substr(loc_cSel, 36, 1))
                loc_oObj.chk_4c_SelFI.Value = Val(Substr(loc_cSel, 37, 1))
                If Not Empty(loc_oObj.txt_4c_CdContas.Value)
                    loc_cQuery = [Select RClis From SigCdCli Where IClis = '] + Padr(loc_oObj.txt_4c_CdContas.Value, 10) + [']
                    If (THISFORM.poDataMgr.SqlExecute(loc_cQuery, [LocalBus]) < 1)
                        Use In LocalBus
                        MsgErro([Favor Reinicializar o Processo!!!], ([Falha na Conex] + CHR(227) + [o (LocalBus - ]) + loc_aArr(loc_nCnt, 1) + [)])
                        Return .f.
                    EndIf
                    Go Top In LocalBus
                    loc_oObj.txt_4c_DsContas.Value = LocalBus.RClis
                    Use In LocalBus
                EndIf
            EndIf
        Next

        Return .t.
    ENDPROC

    *===========================================================================
    * MsvExcluir - msv_excluir do SCX: apaga a conta e as tabelas filhas
    *===========================================================================
    PROCEDURE MsvExcluir()
        Private loc_cCli, loc_cGrC, loc_cGru

        loc_cCli = crSigCdCli.IClis
        loc_cGrC = crSigCdCli.Grupos + crSigCdCli.IClis
        loc_cGru = crSigCdCli.Grupos

        With THISFORM.poDataMgr
            If Not .Delete('crSigCdCli')
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o...'))
                Return 0
            EndIf
            If (.SQLExecute('Delete From SigCdCeb Where Grucontas = ?loc_cGrC', '') < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o'))
                Return 0
            EndIf
            If (.SQLExecute('Delete From SigCdClh  Where GruContas = ?loc_cGrC', '') < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o'))
                Return 0
            EndIf
            If (.SQLExecute('Delete From SigClCrc Where IClis = ?loc_cCli', '') < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o'))
                Return 0
            EndIf
            If (.SQLExecute('Delete From SigClLcr Where GruContas = ?loc_cGrC', '') < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o'))
                Return 0
            EndIf
            If (.SQLExecute('Delete From SigCdCem Where GruContas = ?loc_cGrC', '') < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o'))
                Return 0
            EndIf
            If (.SQLExecute('Delete From SigClLan  Where GruContas = ?loc_cGrC', '') < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o'))
                Return 0
            EndIf
            If (.SQLExecute('Delete From SigTelLg  Where Grupos = ?loc_cGru And Contas = ?loc_cCli', '') < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o'))
                Return 0
            EndIf
            If (.SQLExecute('Delete From SigClInf Where Contas    = ?loc_cCli', '') < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o'))
                Return 0
            EndIf
            If (.SQLExecute('Delete From SigCdCe Where IClis = ?loc_cCli', '') < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o'))
                Return 0
            EndIf
            If (.SQLExecute('Delete From SigCdCeT Where IClis = ?loc_cCli', '') < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o'))
                Return 0
            Endif
            If (.SQLExecute('Delete From SigClStp Where IClis = ?loc_cCli', '') < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o'))
                Return 0
            Endif

            If (THISFORM.poDataMgr.Commit() < 1)
                MsgErro('Favor Reinicializar o Processo!!!', ('Falha na Conex' + CHR(227) + 'o...'))
                Return 0
            EndIf
        EndWith

        THISFORM.pnRetGravacao = 1

        = fGravarLog('C',THISFORM.Name,THISFORM.pcEscolha,'Tabela(SigCdCli) C.P.(ICLIS)=' + Alltrim(loc_cCli),Iif(Type('gc_4c_UsuarioLogado')=='C',gc_4c_UsuarioLogado,''))


    ENDPROC

    *===========================================================================
    * MsvProcurar - msv_procurar do SCX: procura por codigo / nome /
    * CPF-CNPJ / razao / contato / caracteristica; achados vao para crProcurar
    *===========================================================================
    PROCEDURE MsvProcurar()
        LOCAL loc_cQuery, loc_cMsg, loc_cCarac, loc_cChv, loc_cGrupo, loc_cRazao
        *-- membro do VCX com acento no nome (getRazao): lido por EVALUATE (regra #4)
        loc_cRazao = EVALUATE("THISFORM.this_oConta.pgFrameDados.pgFrameDados1.getRaz" + CHR(227) + "o.Value")
        Private loc_cTmp, loc_cGru

        loc_cGru = THISFORM.pgf_4c_Paginas.Page1.cnt_4c_Filtros.txt_4c_Grupo.Value

        If Not Empty(loc_cGru) And (crSigCdGcr.TpCads <> 1)
            With THISFORM.this_oConta.pgFrameDados.pgFrameDados5
                Do Case
                    Case Not Empty(.get_Codigo.Value)
                        loc_cTmp = Alltrim(.get_Codigo.Value)
                        THISFORM.poDatamgr.CursorQuery('SigCdCli', 'crTmp', 'IClis', loc_cTmp)
                        THISFORM.BuscaPor = 1

                    Case Not Empty(.get_Descr.Value)
                        loc_cTmp = Padr(.get_Descr.Value, 50)
                        loc_cMsg = Iif(Empty(loc_cGru), [Procura Sem Grupo Definido], [Procura No Grupo "] + Alltrim(loc_cGru) + ["])

                        THISFORM.pnRetorno = THISFORM.PerguntarModoProcura(loc_cGru)   && Do Form SigOpCtd do legado

                        If THISFORM.pnRetorno <> 0
                            Wait Window ('Aguarde!!! Procurando Contas Iniciadas Com a Descri' + CHR(231) + CHR(227) + 'o Informada...') NoWait
                            If ! THISFORM.pnRetorno = 4
                                loc_cTmp = Iif(THISFORM.pnRetorno = 2 or THISFORM.pnRetorno = 3, '%', '') + ;
                                        Alltrim(.get_Descr.Value) + ;
                                        Iif(THISFORM.pnRetorno = 1 or THISFORM.pnRetorno = 3, '%', '')
                            EndIf 

                            loc_cQuery = [Select * ] + ;
                                        [From SigCdCli ] + ;
                                       [Where Rtrim(RClis) ] + Iif(THISFORM.pnRetorno = 4, [=], [Like]) + [ ?loc_cTmp] + ;
                                                 Iif(Empty(loc_cGru), [], [ And Grupos = ?loc_cGru])
                            THISFORM.poDataMgr.SqlExecute(loc_cQuery, [crTmp])
                            Wait Clear
                        EndIf
                        THISFORM.BuscaPor = 2
                EndCase    
            EndWith
        Else
            Select Caracteris from crSigClCrc where !EMPTY(NVL(Caracteris, "")) Into Cursor crProcCarac ReadWrite

            With THISFORM.this_oConta.pgFrameDados.pgFrameDados1
                Do Case
                    Case Not Empty(.getCodigo.Value)
                        loc_cTmp = Alltrim(.getCodigo.Value)
                        THISFORM.poDatamgr.CursorQuery('SigCdCli', 'crTmp', 'IClis', loc_cTmp)
                        THISFORM.BuscaPor = 1

                    Case Not Empty(.getNome.Value)
                        loc_cTmp = Padr(.getNome.Value, 50)

                        loc_cMsg = Iif(Empty(loc_cGru), [Procura Sem Grupo Definido], [Procura No Grupo "] + Alltrim(loc_cGru) + ["])

                        THISFORM.pnRetorno = THISFORM.PerguntarModoProcura(loc_cGru)   && Do Form SigOpCtd do legado

                        If THISFORM.pnRetorno <> 0
                            Wait Window ('Aguarde!!! Procurando Contas Iniciadas Com a Descri' + CHR(231) + CHR(227) + 'o Informada...') NoWait
                            If Not THISFORM.pnRetorno = 4
                                loc_cTmp = Iif(THISFORM.pnRetorno = 2 or THISFORM.pnRetorno = 3, '%', '') + ;
                                        Alltrim(.getNome.Value) + ;
                                        Iif(THISFORM.pnRetorno = 1 or THISFORM.pnRetorno = 3, '%', '')
                            EndIf

                            loc_cQuery = [Select * ] + ;
                                        [From SigCdCli ] + ;
                                       [Where Rtrim(RClis) ] + Iif(THISFORM.pnRetorno = 4, [=], [Like]) + [ ?loc_cTmp] + ;
                                                 Iif(Empty(loc_cGru), [], [ And Grupos = ?loc_cGru])
                            THISFORM.poDataMgr.SqlExecute(loc_cQuery, [crTmp])

                            Wait Clear
                        EndIf

                        THISFORM.BuscaPor = 2

                    Case Not Empty(Strtran(Strtran(Strtran(.getCpfCgc.Value, '.', ''), '/', ''), '-', ''))
                        loc_cTmp = Alltrim(.getCpfCgc.Value)

                        loc_cQuery = [Select * ] + ;
                                    [From SigCdCli ] + ;
                                   [Where Cpfs = ?loc_cTmp] + ;
                                             Iif(Empty(loc_cGru), [], [ And Grupos = ?loc_cGru])
                        THISFORM.poDataMgr.SqlExecute(loc_cQuery, [crTmp])

                        THISFORM.BuscaPor = 3

                    Case Not Empty(loc_cRazao)
                        loc_cTmp = Padr(loc_cRazao, 50)

                        loc_cMsg = Iif(Empty(loc_cGru), [Procura Sem Grupo Definido], [Procura No Grupo "] + Alltrim(loc_cGru) + ["])

                        THISFORM.pnRetorno = THISFORM.PerguntarModoProcura(loc_cGru)   && Do Form SigOpCtd do legado

                        If THISFORM.pnRetorno <> 0
                            Wait Window ('Aguarde!!! Procurando Contas Iniciadas Com a Descri' + CHR(231) + CHR(227) + 'o Informada...') NoWait
                            If ! THISFORM.pnRetorno = 4
                                loc_cTmp = Iif(THISFORM.pnRetorno = 2 or THISFORM.pnRetorno = 3, '%', '') + ;
                                        Alltrim(loc_cRazao) + ;
                                        Iif(THISFORM.pnRetorno = 1 or THISFORM.pnRetorno = 3, '%', '')
                            EndIf
                            loc_cQuery = [Select * ] + ;
                                        [From SigCdCli ] + ;
                                       [Where Rtrim(Razaos) ] + Iif(THISFORM.pnRetorno = 4, [=], [Like]) + [ ?loc_cTmp] + ;
                                                 Iif(Empty(loc_cGru), [], [ And Grupos = ?loc_cGru])
                            THISFORM.poDataMgr.SqlExecute(loc_cQuery, [crTmp])

                            Wait Clear
                        EndIf

                        THISFORM.BuscaPor = 2

                    Case Not Empty(.get_Contato.Value)    
                        loc_cTmp = Padr(.get_Contato.Value, 40)

                        loc_cMsg = Iif(Empty(loc_cGru), [Procura Sem Grupo Definido], [Procura No Grupo "] + Alltrim(loc_cGru) + ["])

                        THISFORM.pnRetorno = THISFORM.PerguntarModoProcura(loc_cGru)   && Do Form SigOpCtd do legado

                        If THISFORM.pnRetorno <> 0
                            Wait Window 'Aguarde!!! Procurando Contatos Iniciados Com os Dados Informados...' NoWait
                            If Not THISFORM.pnRetorno = 4
                                loc_cTmp = Iif(THISFORM.pnRetorno = 2 or THISFORM.pnRetorno = 3, '%', '') + ;
                                        Alltrim(.get_Contato.Value) + ;
                                        Iif(THISFORM.pnRetorno = 1 or THISFORM.pnRetorno = 3, '%', '')
                            EndIf

                            loc_cQuery = [Select * ] + ;
                                        [From SigCdCli ] + ;
                                       [Where Rtrim(Contato) ] + Iif(THISFORM.pnRetorno = 4, [=], [Like]) + [ ?loc_cTmp] + ;
                                                 Iif(Empty(loc_cGru), [], [ And Grupos = ?loc_cGru])
                            THISFORM.poDataMgr.SqlExecute(loc_cQuery, [crTmp])

                            Wait Clear
                        EndIf

                        THISFORM.BuscaPor = 1

                    Case Reccount([crProcCarac]) > 0 && Tiago - 04/08/2014 - SRCOM - busca por caracteristicas
                        loc_cCarac = []
                        Select crProcCarac
                        Scan
                            loc_cCarac = loc_cCarac + Iif(Empty(loc_cCarac),[('],[',']) + Alltrim(crProcCarac.Caracteris)
                        EndScan
                        loc_cCarac = Iif(Empty(loc_cCarac),'',loc_cCarac + [') ])

                        loc_cQuery = [Select a.* ] + ;
                                    [From SigCdCli a Inner Join SigClCrc b On a.Iclis = b.Iclis ] + ;
                                   [Where b.Caracteris in ] + loc_cCarac
                        THISFORM.poDataMgr.SqlExecute(loc_cQuery, [crTmp])

                        THISFORM.BuscaPor = 4            
                EndCase
            EndWith
        EndIf

        If Used('crTmp') And (Reccount('crTmp') > 0)
            Select crTmp
            Go Top In crTmp
            If Not Empty(crTmp.Grupos)
                loc_cGrupo = crTmp.Grupos
                If Not fAcessoContab(gc_4c_UsuarioLogado, 'C', loc_cGrupo, THISFORM.pgf_4c_Paginas.Page1.cnt_4c_Filtros.txt_4c_Grupo, THISFORM.pgf_4c_Paginas.Page1.cnt_4c_Filtros.txt_4c_DGrupo,,'SIGE')
                    MsgAviso('Acesso Negado!!!', ('Aten' + CHR(231) + CHR(227) + 'o!!!'))
                    Return 0
                EndIf
            EndIf

            Select crTmp
            Scan
                loc_cChv = crTmp.IClis
                If Not Seek(loc_cChv, 'crProcurar', 'IClis')
                    Scatter MemVar Memo
                     Insert Into crProcurar From MemVar
                EndIf 
            EndScan
            Go Top In crTmp

            THISFORM.CodClis = crTmp.IClis
            Use In crTmp
        EndIf 
    ENDPROC

    *===========================================================================
    * CopiarImpostosGrupoClick - btnCopImpGrups.Click do SCX: copia a grade
    * fiscal do cadastro do grupo de contas
    *===========================================================================
    PROCEDURE CopiarImpostosGrupoClick()
        LOCAL loc_nCnt, loc_cCpo, loc_oObj, loc_cSel, loc_cQuery
        LOCAL ARRAY loc_aArr(9, 1)
        If MsgConfirma(([Confirma a C] + CHR(243) + [pia dos Dados do Cadastro do Grupo de Contas?]), ([C] + CHR(243) + [pia de Dados]))
            loc_cQuery = [Select * ] + ;
                        [From SigCdGcr ] + ;
                       [Where Codigos = '] + crSigCdCli.Grupos + ['] 

            If (THISFORM.poDataMgr.SqlExecute(loc_cQuery, [LocalGcr]) < 1)
                MsgErro([Favor Reinicializar o Processo!!!], ([Falha na Conex] + CHR(227) + [o (LocalGcr)]))
                Return .f.
            EndIf
            Select LocalGcr
            Go Top In LocalGcr
            If Not Eof([LocalGcr])
                loc_aArr(1,1) = [ICMS]
                loc_aArr(2,1) = [IPI]
                loc_aArr(3,1) = [II]
                loc_aArr(4,1) = [ISS]
                loc_aArr(5,1) = [IRRF]
                loc_aArr(6,1) = [INSS]
                loc_aArr(7,1) = [PIS]
                loc_aArr(8,1) = [CSSL]
                loc_aArr(9,1) = [COFINS]

                For loc_nCnt = 1 To 9
                    loc_cCpo = Left(loc_aArr(loc_nCnt, 1), 2)
                    loc_oObj = THISFORM.this_oConta.PgframeDados.PgFrameDados9.cnt_4c_&loc_cCpo.
                    loc_cSel = crSigCdGcr.CfgFis&loc_cCpo.s

                    loc_oObj.txt_4c_CdGrupos.Value = Substr(loc_cSel, 01, 10)
                    loc_oObj.txt_4c_CdContas.Value = Substr(loc_cSel, 11, 10)
                    loc_oObj.txt_4c_DsContas.Value = []
                    loc_oObj.txt_4c_PctAliqs.Value = Val(Substr(loc_cSel, 21, 5))
                    loc_oObj.txt_4c_Receitas.Value = Substr(loc_cSel, 26, 10)
                    loc_oObj.opt_4c_SelTipos.Value = Iif(Empty(loc_oObj.txt_4c_PctAliqs.Value), 1, 2)
                    If Not Empty(loc_oObj.txt_4c_CdContas.Value)
                        loc_cQuery = [Select RClis From SigCdCli Where IClis = '] + Padr(loc_oObj.txt_4c_CdContas.Value, 10) + [']
                        If (THISFORM.poDataMgr.SqlExecute(loc_cQuery, [LocalBus]) < 1)
                            Use In LocalBus
                            Use In LocalGcr
                            MsgErro([Favor Reinicializar o Processo!!!], ([Falha na Conex] + CHR(227) + [o (LocalBus - ]) + loc_aArr(loc_nCnt, 1) + [)])
                            Return .f.
                        EndIf
                        Go Top In LocalBus
                        loc_oObj.txt_4c_DsContas.Value = LocalBus.RClis
                        Use In LocalBus
                    EndIf
                Next
            EndIf
            Use In LocalGcr
        EndIf        
    ENDPROC

ENDDEFINE
