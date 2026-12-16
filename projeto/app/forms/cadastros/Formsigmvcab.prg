*==============================================================================
* Formsigmvcab.prg - Formulario de Movimentacao (SigMvCab)
* Migrado de: sigmvcab.SCX (frmcadastro)
* Tabela principal: SigMvCab (BO: sigmvcabBO)
*==============================================================================

DEFINE CLASS Formsigmvcab AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width EXATOS do SCX)
    Height      = 600
    Width       = 1050
    Caption     = "Movimenta" + CHR(231) + CHR(227) + "o"
    AutoCenter  = .T.
    ShowWindow  = 1
    WindowType  = 1
    ControlBox  = .F.
    TitleBar    = 0
    Themes      = .F.
    BorderStyle = 2
    *-- frmcadastro legado: DataSession = 2. Sem isso a tela herdava a sessao de quem
    *-- a abriu (SIGPGTIT/SIGOPIND) e o BO dava ZAP + APPEND no cursor_4c_MvcDados DO PAI
    *-- (estrutura do pai, sem MascNum -> "Variable 'MASCNUM' is not found" e lista do pai apagada)
    DataSession = 2

    *-- Propriedades de estado
    this_oBusinessObject = .NULL.
    this_cModoAtual      = "LISTA"
    this_cDope           = ""     && Codigo da movimentacao (Dopes) em exibicao
    this_lConsultaExterna = .F.   && legado: _pconsulta (aberta pela SIGOPIND)
    this_oAntForm        = .NULL. && legado: pAntForm (tela que abriu)
    this_cEmps           = ""     && Empresa do filtro da lista (Emps)
    this_cAntEmps        = ""     && Ultimo filtro de empresa carregado (Antempr do legado)
    this_dAntIni         = {}     && Ultima data inicial carregada (Antdtini do legado)
    this_dAntFim         = {}     && Ultima data final carregada (Antdtfin do legado)
    this_lEmValidacao    = .F.    && Guarda de reentrancia dos handlers de LostFocus
    this_lEmLookup       = .F.    && Guarda de reentrancia dos lookups (picker modal)
    this_oCampoLookup    = .NULL. && Campo que disparou o lookup em andamento
    this_cOcultos        = ""     && Nomes (maiusculos) dos controles que iniciam Visible = .F. no legado
    this_nLocNumes       = 0      && Numero a reposicionar na grade apos recarregar (LocRegister do legado)
    this_cColunasLista   = ""     && Colunas da Lista "campo|titulo|largura;..." (SigOpLso ou padrao do legado)
    this_nModoCorLista   = 0      && Cores da Lista: 1 Gesind sem Produc, 2 Gesind com Produc, 3 sem Gesind (0 = nao calculado)
    this_lCorBalanco     = .F.    && Fundo por fechamento de balanco (ProcBals/ProcDBal)
    this_cStsReprovado   = ""     && Substr(crSigOpCdd.StsGrvs,2,1): status de reprovado
    pcEscolha            = ""     && legado: pcEscolha (INSERIR/ALTERAR/CONSULTAR/PROCURAR) lido pelas telas filhas
    CfgTitJob            = "Job"          && legado: fRetLabels([Job]) - lido pela SIGREJOB (Caption)
    CfgTitResponsavel    = "Responsavel"  && legado: fRetLabels([Responsavel]) - lido pelo SigReJobBO (rodape)
    this_cChaveSessao    = ""     && modo|EmpDopNums dos cursores da sessao (TprMvCab, crTpmMvItn, xPar...)

    *===========================================================================
    * Init - FormBase.Init() ja chama InicializarForm(); NAO duplicar a chamada
    *===========================================================================
    *-- Legado: LParameters Dope, _pNume, _pEmps, _pConsulta, pCaixa, pAntForm, pData,
    *-- pCancelar, pTelaPdv, pModal, pAlterar, pMovMacro (12 - FormSigMvExp passa ate 12;
    *-- mais argumentos que LPARAMETERS estoura "Too many arguments").
    *-- A tela eh POR OPERACAO: _Dope = Padr(Dope,20) filtra a Lista e vira o Caption.
    PROCEDURE Init(par_cDope, par_nNume, par_cEmps, par_lConsulta, par_nCaixa, par_oAntForm, ;
            par_dData, par_lCancelar, par_lTelaPdv, par_lModal, par_lAlterar, par_cMovMacro)
        LOCAL loc_lOk, loc_cEmps
        *-- Sessao privada nasce com os SETs default do VFP: repete os do main.prg
        *-- (FormBase.Init so cuida de DATE/CENTURY/MARK)
        SET DELETED ON
        SET EXACT ON
        SET TALK OFF
        SET CONFIRM ON
        SET NEAR OFF
        SET DECIMALS TO 2
        SET POINT TO ","
        SET SEPARATOR TO "."
        SET CURRENCY TO "R$ "
        SET CURRENCY LEFT
        SET REPROCESS TO AUTOMATIC
        IF VARTYPE(par_cDope) = "C" AND !EMPTY(par_cDope)
            THIS.this_cDope = PADR(par_cDope, 20)
            THIS.Caption    = ALLTRIM(par_cDope)
        ENDIF
        THIS.this_lConsultaExterna = (VARTYPE(par_lConsulta) = "L" AND par_lConsulta)
        THIS.this_oAntForm         = IIF(VARTYPE(par_oAntForm) = "O", par_oAntForm, .NULL.)
        loc_cEmps = IIF(VARTYPE(par_cEmps) = "C" AND !EMPTY(par_cEmps), par_cEmps, go_4c_Sistema.cCodEmpresa)

        loc_lOk = DODEFAULT()

        *-- Legado (If _pConsulta Or pAlterar): a lista traz so o documento pedido e
        *-- abre a ficha. pCaixa logico -> Grupo_Op.Click(2) (Visualizar); pCaixa
        *-- numerico -> Grupo_Op.Click(pCaixa): 3 = Alterar (SIGOPIND passa 3)
        IF loc_lOk AND (THIS.this_lConsultaExterna OR (VARTYPE(par_lAlterar) = "L" AND par_lAlterar)) AND ;
                !EMPTY(THIS.this_cDope) AND VARTYPE(par_nNume) = "N"
            THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros.cnt_4c_Periodo.txt_4c_Empresa.Value = PADR(loc_cEmps, 3)
            THIS.this_oBusinessObject.this_cFiltroChaveExterna = ;
                THIS.this_oBusinessObject.MontarChaveEmpDopNums(loc_cEmps, THIS.this_cDope, par_nNume)
            THIS.CarregarLista()
            IF USED("cursor_4c_MvcDados") AND RECCOUNT("cursor_4c_MvcDados") > 0
                GO TOP IN cursor_4c_MvcDados
                IF VARTYPE(par_nCaixa) = "N" AND par_nCaixa = 3
                    THIS.BtnAlterarClick()
                ELSE
                    THIS.BtnVisualizarClick()
                ENDIF
            ENDIF
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *===========================================================================
    * InicializarForm - Cria o BO, o PageFrame e carrega a lista
    * Chamado automaticamente pelo FormBase.Init()
    *===========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("sigmvcabBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar sigmvcabBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "Formsigmvcab.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()

                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                THIS.pgf_4c_Paginas.Visible    = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual           = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    IF PEMSTATUS(THIS, "CarregarLista", 5)
                        THIS.CarregarLista()
                    ENDIF
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            MostrarErro("Erro ao inicializar Formsigmvcab:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                "Formsigmvcab.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * ConfigurarPageFrame - PageFrame com Page1 (Lista) e Page2 (Dados)
    * Top=-29 esconde as abas; controles das Pages compensam +29 no Top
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
            .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
            .Page2.BackColor = RGB(255, 255, 255)
        ENDWITH

        THIS.ConfigurarPaginaLista()
        THIS.ConfigurarPaginaDados()
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaLista - Page1: faixa do cabecalho e container dos botoes CRUD
    * Faixa = PRIMEIRO AddObject (botoes ficam dentro da area dela e vem depois)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *-- Fundo padrao do framework frmcadastro (sem isso a pagina fica branca)
        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- cntSombra do legado (Top=0, Height=80) -> Top=29 com a compensacao
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top         = 29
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

        THIS.ConfigurarFiltrosLista(loc_oPagina)
        THIS.ConfigurarLegendaLista(loc_oPagina)
        THIS.ConfigurarGridLista(loc_oPagina)
        THIS.ConfigurarBotoesLista(loc_oPagina)

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * AdicionarRotuloLista - Label de dados (classe say: esquerda, sem AutoSize)
    *===========================================================================
    PROTECTED PROCEDURE AdicionarRotuloLista(par_oPai, par_cNome, par_cCaption, par_nLeft, par_nTop, par_nWidth)
        par_oPai.AddObject(par_cNome, "Label")
        STORE par_cCaption TO ("par_oPai." + par_cNome + ".Caption")
        WITH EVALUATE("par_oPai." + par_cNome)
            .Left      = par_nLeft
            .Top       = par_nTop
            .Width     = par_nWidth
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * AdicionarOpcoesLista - OptionGroup de 3 botoes (legendas/dicas/Left/Width
    * em listas separadas por "|"; Left/Width transcritos do SCX)
    *===========================================================================
    PROTECTED PROCEDURE AdicionarOpcoesLista(par_oPai, par_cNome, par_nLeft, par_nTop, par_nWidth, ;
            par_cLegendas, par_cDicas, par_cLefts, par_cLarguras)
        LOCAL loc_nI, loc_oBotao

        par_oPai.AddObject(par_cNome, "OptionGroup")
        WITH EVALUATE("par_oPai." + par_cNome)
            .ButtonCount = 3
            .Left        = par_nLeft
            .Top         = par_nTop
            .Width       = par_nWidth
            .Height      = 14
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 1
            .Themes      = .F.
            .Visible     = .T.
        ENDWITH

        FOR loc_nI = 1 TO 3
            loc_oBotao = EVALUATE("par_oPai." + par_cNome + ".Buttons(" + TRANSFORM(loc_nI) + ")")
            WITH loc_oBotao
                .Caption     = GETWORDNUM(par_cLegendas, loc_nI, "|")
                .ToolTipText = GETWORDNUM(par_cDicas, loc_nI, "|")
                .Left        = VAL(GETWORDNUM(par_cLefts, loc_nI, "|"))
                .Top         = 0
                .Width       = VAL(GETWORDNUM(par_cLarguras, loc_nI, "|"))
                .Height      = 15
                .AutoSize    = .T.
                .BackStyle   = 0
                .FontName    = "Tahoma"
                .FontSize    = 8
                .ForeColor   = RGB(90, 90, 90)
                .Themes      = .F.
            ENDWITH
        ENDFOR
    ENDPROC

    *===========================================================================
    * ConfigurarFiltrosLista - cntFiltros do legado (Top=73 -> 102 com +29)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarFiltrosLista(par_oPagina)
        LOCAL loc_cEmpresa, loc_oFiltros, loc_oPeriodo, loc_cPendDica, loc_cPagoDica

        loc_cEmpresa = ""
        IF TYPE("go_4c_Sistema.cCodEmpresa") = "C"
            loc_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa)
        ENDIF

        par_oPagina.AddObject("cnt_4c_Filtros", "Container")
        WITH par_oPagina.cnt_4c_Filtros
            .Top         = 102
            .Left        = 25
            .Width       = 588
            .Height      = 66
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        loc_oFiltros = par_oPagina.cnt_4c_Filtros

        *-- Cnt_periodo: Empresa + periodo
        loc_oFiltros.AddObject("cnt_4c_Periodo", "Container")
        WITH loc_oFiltros.cnt_4c_Periodo
            .Top         = 8
            .Left        = 4
            .Width       = 252
            .Height      = 52
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        loc_oPeriodo = loc_oFiltros.cnt_4c_Periodo

        *-- Rotulos antes dos campos (caixa transparente nao pode bloquear clique)
        THIS.AdicionarRotuloLista(loc_oPeriodo, "lbl_4c_Empresa", "\<Empresa :", 10, 7, 52)
        THIS.AdicionarRotuloLista(loc_oPeriodo, "lbl_4c_Periodo", "Per" + CHR(237) + "odo :", 15, 32, 48)
        THIS.AdicionarRotuloLista(loc_oPeriodo, "lbl_4c_Ate", CHR(224), 151, 32, 12)

        loc_oPeriodo.AddObject("txt_4c_Empresa", "TextBox")
        WITH loc_oPeriodo.txt_4c_Empresa
            .Left          = 64
            .Top           = 3
            .Width         = 35
            .Height        = 23
            .MaxLength     = 3
            .Format        = "K!"
            .Value         = loc_cEmpresa
            .SpecialEffect = 1
            .Themes        = .F.
            .ToolTipText   = "Filtro de Empresa"
            .Visible       = .T.
        ENDWITH

        loc_oPeriodo.AddObject("txt_4c_DataInicial", "TextBox")
        WITH loc_oPeriodo.txt_4c_DataInicial
            .Left          = 64
            .Top           = 28
            .Width         = 80
            .Height        = 21
            .Format        = "K"
            .Value         = DATE() - THIS.ObterPeriodoFiltro()
            .SpecialEffect = 1
            .Themes        = .F.
            .ToolTipText   = "Filtro de Data Inicial de Lan" + CHR(231) + "amentos"
            .Visible       = .T.
        ENDWITH

        loc_oPeriodo.AddObject("txt_4c_DataFinal", "TextBox")
        WITH loc_oPeriodo.txt_4c_DataFinal
            .Left          = 167
            .Top           = 28
            .Width         = 80
            .Height        = 21
            .Format        = "K"
            .Value         = DATE() + THIS.ObterPeriodoFiltro()
            .SpecialEffect = 1
            .Themes        = .F.
            .ToolTipText   = "Filtro de Data Final de Lan" + CHR(231) + "amentos"
            .Visible       = .T.
        ENDWITH

        loc_cPendDica = "Elimina Filtro de Opera" + CHR(231) + CHR(245) + "es Pendentes / Baixadas|" + ;
            "Filtro das Opera" + CHR(231) + CHR(245) + "es Pendentes|" + ;
            "Filtro das Opera" + CHR(231) + CHR(245) + "es Baixadas"
        THIS.AdicionarOpcoesLista(loc_oFiltros, "opt_4c_Ordem", 300, 12, 198, ;
            "Global|Pendentes|Baixadas", loc_cPendDica, "5|60|134", "47|69|61")

        loc_cPagoDica = "Elimina Filtro de Opera" + CHR(231) + CHR(245) + "es Pagas / N" + CHR(227) + "o Pagas|" + ;
            "Filtro de Opera" + CHR(231) + CHR(245) + "es N" + CHR(227) + "o Pagas|" + ;
            "Filtro de Opera" + CHR(231) + CHR(245) + "es Pagas"
        THIS.AdicionarOpcoesLista(loc_oFiltros, "opt_4c_Pago", 300, 37, 183, ;
            "Global|N" + CHR(227) + "o Pagas|Pagas", loc_cPagoDica, "5|60|134", "47|69|47")

        loc_oFiltros.AddObject("cmd_4c_CarregaLista", "CommandButton")
        WITH loc_oFiltros.cmd_4c_CarregaLista
            .Top         = 12
            .Left        = 512
            .Width       = 40
            .Height      = 40
            .Caption     = ""
            .Picture     = gc_4c_CaminhoIcones + "cadastro_seta_baixo_20.jpg"
            .BackColor   = RGB(255, 255, 255)
            .Themes      = .F.
            .ToolTipText = "Carregar Dados Para a Grade"
            .Visible     = .T.
        ENDWITH

        *-- Usuario de lancamento: existe no legado mas inicia OCULTO
        par_oPagina.AddObject("lbl_4c_Usuario", "Label")
        WITH par_oPagina.lbl_4c_Usuario
            .Caption   = "Usu" + CHR(225) + "rio :"
            .Left      = 146
            .Top       = 117
            .Width     = 45
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .F.
        ENDWITH

        par_oPagina.AddObject("txt_4c_Usuario", "TextBox")
        WITH par_oPagina.txt_4c_Usuario
            .Left          = 196
            .Top           = 113
            .Width         = 81
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .Themes        = .F.
            .ToolTipText   = "Usu" + CHR(225) + "rio de Lan" + CHR(231) + "amento"
            .Visible       = .F.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarLegendaLista - 7 caixinhas coloridas acima da grade (Top=132 -> 161)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarLegendaLista(par_oPagina)
        LOCAL loc_nI, loc_cNome, loc_cDica, loc_nCor
        LOCAL ARRAY loc_aCores[7]

        loc_aCores[1] = RGB(255, 128, 64)
        loc_aCores[2] = RGB(0, 0, 255)
        loc_aCores[3] = RGB(0, 255, 0)
        loc_aCores[4] = RGB(249, 249, 0)
        loc_aCores[5] = RGB(255, 209, 164)
        loc_aCores[6] = RGB(255, 255, 196)
        loc_aCores[7] = RGB(160, 243, 231)

        par_oPagina.AddObject("cnt_4c_Legenda", "Container")
        WITH par_oPagina.cnt_4c_Legenda
            .Top         = 161
            .Left        = 28
            .Width       = 119
            .Height      = 17
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        FOR loc_nI = 1 TO 7
            loc_cNome = "txt_4c_Botao" + TRANSFORM(loc_nI)
            DO CASE
            CASE loc_nI = 4
                loc_cDica = "Origem e Destino j" + CHR(225) + " Processado fechamento de balan" + CHR(231) + "o"
            CASE loc_nI = 5
                loc_cDica = "Origem j" + CHR(225) + " Processado fechamento de balan" + CHR(231) + "o"
            CASE loc_nI = 6
                loc_cDica = "Destino j" + CHR(225) + " Processado fechamento de balan" + CHR(231) + "o"
            CASE loc_nI = 7
                loc_cDica = "Opera" + CHR(231) + CHR(227) + "o com Pagamento"
            OTHERWISE
                loc_cDica = ""
            ENDCASE

            par_oPagina.cnt_4c_Legenda.AddObject(loc_cNome, "TextBox")
            WITH EVALUATE("par_oPagina.cnt_4c_Legenda." + loc_cNome)
                .Left              = (loc_nI - 1) * 17
                .Top               = 1
                .Width             = 17
                .Height            = 16
                .BorderStyle       = 1
                .SpecialEffect     = 1
                .BackColor         = loc_aCores[loc_nI]
                .DisabledBackColor = loc_aCores[loc_nI]
                .BorderColor       = RGB(90, 90, 90)
                .ReadOnly          = .T.
                .TabStop           = .F.
                .Themes            = .F.
                .ToolTipText       = loc_cDica
                .Visible           = .T.
            ENDWITH
        ENDFOR
    ENDPROC

    *===========================================================================
    * ConfigurarGridLista - Grade (Left=23, Top=150 -> 179, 995x443)
    * ControlSource/Headers/Width so em CarregarLista (cursor ainda nao existe)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarGridLista(par_oPagina)
        LOCAL loc_nI, loc_oGrid

        par_oPagina.AddObject("grd_4c_Lista", "Grid")
        loc_oGrid = par_oPagina.grd_4c_Lista

        loc_oGrid.RecordSourceType = 1
        loc_oGrid.ColumnCount      = 7

        WITH loc_oGrid
            .Top                = 179
            .Left               = 23
            .Width              = 995
            .Height             = 443
            .FontName           = "Verdana"
            .FontSize           = 8
            .ForeColor          = RGB(90, 90, 90)
            .BackColor          = RGB(255, 255, 255)
            .GridLineColor      = RGB(238, 238, 238)
            .GridLines          = 3
            .HighlightBackColor = RGB(255, 255, 255)
            .HighlightForeColor = RGB(15, 41, 104)
            .HighlightStyle     = 2
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .RowHeight          = 16
            .ScrollBars         = 2
            .ReadOnly           = .T.
            .Visible            = .T.
        ENDWITH

        FOR loc_nI = 1 TO 7
            STORE .F. TO ("loc_oGrid.Column" + TRANSFORM(loc_nI) + ".Movable")
            STORE .F. TO ("loc_oGrid.Column" + TRANSFORM(loc_nI) + ".Resizable")
            STORE .T. TO ("loc_oGrid.Column" + TRANSFORM(loc_nI) + ".ReadOnly")
        ENDFOR
    ENDPROC

    *===========================================================================
    * AdicionarBotaoCrud - CommandButton padrao do framework (75x75, icone acima)
    *===========================================================================
    PROTECTED PROCEDURE AdicionarBotaoCrud(par_oPai, par_cNome, par_cCaption, par_cIcone, par_nLeft)
        par_oPai.AddObject(par_cNome, "CommandButton")
        WITH EVALUATE("par_oPai." + par_cNome)
            .Caption         = par_cCaption
            .Picture         = gc_4c_CaminhoIcones + par_cIcone
            .PicturePosition = 13
            .Top             = 5
            .Left            = par_nLeft
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .WordWrap        = .T.
            .AutoSize        = .F.
            .MousePointer    = 15
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .SpecialEffect   = 0
            .Themes          = .F.
            .Visible         = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * AdicionarBotaoExtraLista - Documentos / Pagamentos / Outros Niveis (105x40)
    *===========================================================================
    PROTECTED PROCEDURE AdicionarBotaoExtraLista(par_oPagina, par_cNome, par_cCaption, par_cIcone, par_nLeft, par_cDica)
        par_oPagina.AddObject(par_cNome, "CommandButton")
        WITH EVALUATE("par_oPagina." + par_cNome)
            .Caption         = par_cCaption
            .Picture         = gc_4c_CaminhoIcones + par_cIcone
            .PicturePosition = 1
            .Top             = 111
            .Left            = par_nLeft
            .Width           = 105
            .Height          = 40
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .WordWrap        = .T.
            .MousePointer    = 15
            .ToolTipText     = par_cDica
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .Visible         = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarBotoesLista - Botoes CRUD, saida canonica, botoes extras e
    * mensagem "Aguarde". Criados por ULTIMO para desenharem sobre a faixa.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesLista(par_oPagina)
        LOCAL loc_nI, loc_cNome, loc_oAguarde

        *-- Grupo_op: 5 botoes lado direito (legado 592 + canonico: termina onde a saida comeca)
        par_oPagina.AddObject("cnt_4c_Botoes", "Container")
        WITH par_oPagina.cnt_4c_Botoes
            .Top         = 27
            .Left        = 542
            .Width       = 380
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        THIS.AdicionarBotaoCrud(par_oPagina.cnt_4c_Botoes, "cmd_4c_Incluir", "Incluir", "cadastro_inserir_26.jpg", 5)
        THIS.AdicionarBotaoCrud(par_oPagina.cnt_4c_Botoes, "cmd_4c_Visualizar", "Visualizar", "cadastro_vizualizar_60.jpg", 80)
        THIS.AdicionarBotaoCrud(par_oPagina.cnt_4c_Botoes, "cmd_4c_Alterar", "Alterar", "cadastro_alterar_60.jpg", 155)
        THIS.AdicionarBotaoCrud(par_oPagina.cnt_4c_Botoes, "cmd_4c_Excluir", "Excluir", "cadastro_excluir_60.jpg", 230)
        THIS.AdicionarBotaoCrud(par_oPagina.cnt_4c_Botoes, "cmd_4c_Buscar", "Buscar", "cadastro_procurar_60.jpg", 305)

        *-- Saida: padrao canonico (regra #10 prevalece sobre o SCX)
        par_oPagina.AddObject("cnt_4c_Saida", "Container")
        WITH par_oPagina.cnt_4c_Saida
            .Top         = 27
            .Left        = 917
            .Width       = 90
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        THIS.AdicionarBotaoCrud(par_oPagina.cnt_4c_Saida, "cmd_4c_Encerrar", "Encerrar", "cadastro_sair_60.jpg", 5)

        *-- ImpDoc / FPagto / SubNiveis (Top=82 -> 111)
        THIS.AdicionarBotaoExtraLista(par_oPagina, "cmd_4c_Documentos", "\<Documentos", ;
            "relatorio_impressora_26.jpg", 733, "Impress" + CHR(227) + "o de Documentos")
        THIS.AdicionarBotaoExtraLista(par_oPagina, "cmd_4c_Pagamentos", "\<Pagamentos", ;
            "geral_calculadora_26.jpg", 838, "Formas de Pagamento")
        THIS.AdicionarBotaoExtraLista(par_oPagina, "cmd_4c_SubNiveis", "\<Outros N" + CHR(237) + "veis", ;
            "geral_subnivel_26.jpg", 943, "Subn" + CHR(237) + "veis")

        *-- Mensagem "Aguarde" (btnAguarde e Command1 do legado): iniciam OCULTAS
        FOR loc_nI = 1 TO 2
            loc_cNome = IIF(loc_nI = 1, "cmd_4c_Aguarde", "cmd_4c_Command1")
            par_oPagina.AddObject(loc_cNome, "CommandButton")
            loc_oAguarde = EVALUATE("par_oPagina." + loc_cNome)
            WITH loc_oAguarde
                .Top             = IIF(loc_nI = 1, 304, 300) + 29
                .Left            = 304
                .Width           = 490
                .Height          = 90
                .Caption         = "  Aguarde!  Atualizando  Consulta . . ."
                .Picture         = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
                .PicturePosition = 1
                .FontName        = "Tahoma"
                .FontSize        = 14
                .FontBold        = .T.
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .SpecialEffect   = 1
                .Themes          = .F.
                .Visible         = .F.
            ENDWITH
        ENDFOR

        THIS.VincularEventosLista(par_oPagina)
    ENDPROC

    *===========================================================================
    * VincularEventosLista - BINDEVENTs da Page1 (handlers PUBLIC)
    * Handlers de CRUD sao ligados quando existem na classe
    *===========================================================================
    PROTECTED PROCEDURE VincularEventosLista(par_oPagina)
        LOCAL loc_oBotoes, loc_oFiltros, loc_oPeriodo

        loc_oBotoes  = par_oPagina.cnt_4c_Botoes
        loc_oFiltros = par_oPagina.cnt_4c_Filtros
        loc_oPeriodo = loc_oFiltros.cnt_4c_Periodo

        IF PEMSTATUS(THIS, "BtnIncluirClick", 5)
            BINDEVENT(loc_oBotoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
        ENDIF
        IF PEMSTATUS(THIS, "BtnVisualizarClick", 5)
            BINDEVENT(loc_oBotoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
        ENDIF
        IF PEMSTATUS(THIS, "BtnAlterarClick", 5)
            BINDEVENT(loc_oBotoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
        ENDIF
        IF PEMSTATUS(THIS, "BtnExcluirClick", 5)
            BINDEVENT(loc_oBotoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
        ENDIF
        IF PEMSTATUS(THIS, "BtnBuscarClick", 5)
            BINDEVENT(loc_oBotoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
        ENDIF
        BINDEVENT(par_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")

        IF PEMSTATUS(THIS, "BtnDocumentosClick", 5)
            BINDEVENT(par_oPagina.cmd_4c_Documentos, "Click", THIS, "BtnDocumentosClick")
        ENDIF
        IF PEMSTATUS(THIS, "BtnPagamentosClick", 5)
            BINDEVENT(par_oPagina.cmd_4c_Pagamentos, "Click", THIS, "BtnPagamentosClick")
        ENDIF
        IF PEMSTATUS(THIS, "BtnSubNiveisClick", 5)
            BINDEVENT(par_oPagina.cmd_4c_SubNiveis, "Click", THIS, "BtnSubNiveisClick")
        ENDIF

        BINDEVENT(loc_oFiltros.cmd_4c_CarregaLista, "Click", THIS, "BtnCarregarListaClick")
        BINDEVENT(loc_oFiltros.opt_4c_Ordem, "InteractiveChange", THIS, "FiltroListaChanged")
        BINDEVENT(loc_oFiltros.opt_4c_Pago, "InteractiveChange", THIS, "FiltroListaChanged")
        BINDEVENT(loc_oPeriodo.txt_4c_Empresa, "LostFocus", THIS, "ValidarEmpresaLista")
        BINDEVENT(loc_oPeriodo.txt_4c_DataInicial, "LostFocus", THIS, "ValidarDataInicialLista")
        BINDEVENT(loc_oPeriodo.txt_4c_DataFinal, "LostFocus", THIS, "ValidarDataFinalLista")
    ENDPROC

    *===========================================================================
    * CarregarLista - Consulta a lista (BO.BuscarLista) e liga a grade
    * PUBLIC: chamado por AlternarPagina e pelo harness de testes
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_lProsseguir, loc_oPagina, loc_oGrid, loc_oErro
        LOCAL loc_cEmps, loc_dIni, loc_dFim

        loc_lResultado  = .F.
        loc_lProsseguir = .T.
        loc_oPagina     = THIS.pgf_4c_Paginas.Page1
        loc_oGrid       = loc_oPagina.grd_4c_Lista

        TRY
            IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                loc_lProsseguir = .F.
                loc_lResultado  = .T.
            ENDIF

            IF loc_lProsseguir
                loc_cEmps = ALLTRIM(loc_oPagina.cnt_4c_Filtros.cnt_4c_Periodo.txt_4c_Empresa.Value)
                loc_dIni  = loc_oPagina.cnt_4c_Filtros.cnt_4c_Periodo.txt_4c_DataInicial.Value
                loc_dFim  = loc_oPagina.cnt_4c_Filtros.cnt_4c_Periodo.txt_4c_DataFinal.Value

                *-- Guard clause: empresa e periodo sao obrigatorios
                IF EMPTY(loc_cEmps) OR EMPTY(loc_dIni) OR EMPTY(loc_dFim)
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                THIS.this_cEmps = loc_cEmps
                loc_oPagina.cmd_4c_Aguarde.Visible = .T.
                loc_oPagina.cmd_4c_Aguarde.Refresh()

                IF THIS.this_oBusinessObject.BuscarLista(loc_cEmps, THIS.this_cDope, loc_dIni, loc_dFim, ;
                        loc_oPagina.cnt_4c_Filtros.opt_4c_Ordem.Value, ;
                        loc_oPagina.cnt_4c_Filtros.opt_4c_Pago.Value, ;
                        ALLTRIM(loc_oPagina.txt_4c_Usuario.Value), "")

                    IF USED("cursor_4c_MvcDados")
                        THIS.VincularColunasLista(loc_oGrid)

                        GO TOP IN cursor_4c_MvcDados

                        *-- LocRegister do legado: volta ao registro procurado/gravado
                        IF THIS.this_nLocNumes > 0
                            SELECT cursor_4c_MvcDados
                            LOCATE FOR Numes = THIS.this_nLocNumes
                            IF EOF("cursor_4c_MvcDados")
                                GO TOP IN cursor_4c_MvcDados
                            ENDIF
                            THIS.this_nLocNumes = 0
                        ENDIF
                        loc_oGrid.Refresh()
                    ENDIF

                    THIS.this_cAntEmps = loc_cEmps
                    THIS.this_dAntIni  = loc_dIni
                    THIS.this_dAntFim  = loc_dFim
                    loc_lResultado     = .T.
                ENDIF

                loc_oPagina.cmd_4c_Aguarde.Visible = .F.
            ENDIF

        CATCH TO loc_oErro
            loc_oPagina.cmd_4c_Aguarde.Visible = .F.
            MsgErro("Erro ao carregar a lista:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigmvcab.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * ObterPeriodoFiltro - Legado: Dt_inicial = Date() - goSistema.PerFiltros e
    * Dt_Final = Date() + goSistema.PerFiltros (SigCdPam.PerFiltros). Sem a coluna
    * no banco (DB_MTCRL_PRE nao tem) o periodo fica no dia corrente.
    *===========================================================================
    PROCEDURE ObterPeriodoFiltro()
        LOCAL loc_nDias
        loc_nDias = 0
        IF SQLEXEC(gnConnHandle, "SELECT TOP 1 PerFiltros FROM SigCdPam", "cursor_4c_TmpPer") > 0
            IF RECCOUNT("cursor_4c_TmpPer") > 0
                loc_nDias = MAX(NVL(cursor_4c_TmpPer.PerFiltros, 0), 0)
            ENDIF
            USE IN cursor_4c_TmpPer
        ENDIF
        RETURN loc_nDias
    ENDPROC

    *===========================================================================
    * MontarColunasLista - Colunas da Lista como o Init legado:
    *   Reccount('crSigOpLso') = 0 Or _pConsulta Or pAlterar -> 9 colunas padrao
    *   senao uma coluna por linha de SigOpLso (Campos, Descrs, Tams*7+10), por Seqs
    *===========================================================================
    PROTECTED PROCEDURE MontarColunasLista()
        LOCAL loc_cCols
        loc_cCols = ""
        IF !THIS.this_lConsultaExterna AND !EMPTY(THIS.this_cDope)
            IF SQLEXEC(gnConnHandle, "SELECT Seqs, Campos, Descrs, Tams FROM SigOpLso WHERE Dopes = " + ;
                    EscaparSQL(THIS.this_cDope) + " ORDER BY Seqs", "cursor_4c_TmpLso") > 0
                SELECT cursor_4c_TmpLso
                SCAN
                    loc_cCols = loc_cCols + ALLTRIM(NVL(Campos, "")) + "|" + ALLTRIM(NVL(Descrs, "")) + "|" + ;
                        TRANSFORM(NVL(Tams, 10) * 7 + 10) + ";"
                ENDSCAN
                USE IN cursor_4c_TmpLso
            ENDIF
        ENDIF
        IF EMPTY(loc_cCols)
            loc_cCols = "Emps|Emp|31;" + ;
                "PADL(NUMES,10,[0])|C" + CHR(243) + "digo|80;" + ;
                "Datas|Data|75;" + ;
                "Valos|Valor|96;" + ;
                "Notas|Documento|70;" + ;
                "Usuars|Usuario|70;" + ;
                "Contaos|Origem|75;" + ;
                "Contads|Destino|75;" + ;
                "Usuals|Usu Alt|68;"
        ENDIF
        THIS.this_cColunasLista = loc_cCols
    ENDPROC

    *===========================================================================
    * VincularColunasLista - Liga a grade ao cursor_4c_MvcDados nas colunas do
    * MontarColunasLista. Ordem da regra #41: ColumnCount -> RecordSource ->
    * ControlSource -> Width -> Header. Campo que o cursor nao tem fica de fora.
    *===========================================================================
    PROCEDURE VincularColunasLista(par_oGrid)
        LOCAL loc_nI, loc_nCol, loc_cDef, loc_cCampo, loc_cFonte, loc_oCol
        LOCAL ARRAY loc_aCol(1, 3)

        IF EMPTY(THIS.this_cColunasLista)
            THIS.MontarColunasLista()
        ENDIF

        loc_nCol = 0
        FOR loc_nI = 1 TO GETWORDCOUNT(THIS.this_cColunasLista, ";")
            loc_cDef   = GETWORDNUM(THIS.this_cColunasLista, loc_nI, ";")
            loc_cCampo = GETWORDNUM(loc_cDef, 1, "|")
            IF "(" $ loc_cCampo
                *-- expressao do pColuna (ex.: PADL(NUMES,10,[0])) sobre o cursor
                loc_cFonte = "(" + STRTRAN(UPPER(loc_cCampo), "NUMES", "cursor_4c_MvcDados.Numes") + ")"
            ELSE
                IF TYPE("cursor_4c_MvcDados." + loc_cCampo) = "U"
                    LOOP
                ENDIF
                loc_cFonte = "cursor_4c_MvcDados." + loc_cCampo
            ENDIF
            loc_nCol = loc_nCol + 1
            DIMENSION loc_aCol(loc_nCol, 3)
            loc_aCol(loc_nCol, 1) = loc_cFonte
            loc_aCol(loc_nCol, 2) = GETWORDNUM(loc_cDef, 2, "|")
            loc_aCol(loc_nCol, 3) = VAL(GETWORDNUM(loc_cDef, 3, "|"))
        ENDFOR

        par_oGrid.ColumnCount  = MAX(loc_nCol, 1)
        par_oGrid.RecordSource = "cursor_4c_MvcDados"
        FOR loc_nI = 1 TO loc_nCol
            loc_oCol = par_oGrid.Columns(loc_nI)
            loc_oCol.ControlSource = loc_aCol(loc_nI, 1)
            loc_oCol.Movable   = .F.
            loc_oCol.Resizable = .F.
            loc_oCol.ReadOnly  = .T.
        ENDFOR
        THIS.FormatarGridLista(par_oGrid)
        FOR loc_nI = 1 TO loc_nCol
            loc_oCol = par_oGrid.Columns(loc_nI)
            loc_oCol.Width = loc_aCol(loc_nI, 3)
            loc_oCol.Header1.Caption   = loc_aCol(loc_nI, 2)
            loc_oCol.Header1.Alignment = 2
        ENDFOR

        *-- Cores das linhas (Init legado: SetAll DynamicForeColor/DynamicBackColor)
        IF THIS.this_nModoCorLista = 0
            THIS.AplicarLegendaLista()
        ENDIF
        par_oGrid.SetAll("DynamicForeColor", "THISFORM.CorFrenteLista()", "Column")
        par_oGrid.SetAll("DynamicBackColor", "THISFORM.CorFundoLista()", "Column")
    ENDPROC

    *===========================================================================
    * AplicarLegendaLista - Legenda (Botao1..7) e regra de cor das linhas da Lista
    * conforme SigCdPam.Gesind e SigCdOpe.Produc (Init legado). Sem configuracao
    * de ECF no sistema novo (crSigFiFis), operacao de cupom (CupFis 1/3) segue o
    * ramo "sem impressora".
    *===========================================================================
    PROCEDURE AplicarLegendaLista()
        LOCAL loc_oLeg, loc_nGesind, loc_nI
        LOCAL ARRAY loc_aCor(7), loc_aDica(7), loc_aVer(7)

        THIS.CarregarConfigOperacao(.F.)
        loc_nGesind = 0
        IF SQLEXEC(gnConnHandle, "SELECT TOP 1 Gesind FROM SigCdPam", "cursor_4c_TmpPer") > 0
            IF RECCOUNT("cursor_4c_TmpPer") > 0
                loc_nGesind = THIS.CfgN("cursor_4c_TmpPer", "Gesind")
            ENDIF
            USE IN cursor_4c_TmpPer
        ENDIF
        THIS.this_cStsReprovado = SUBSTR(THIS.CfgC("crSigOpCdd", "StsGrvs"), 2, 1)
        THIS.this_lCorBalanco = (THIS.CfgN("crSigCdOpe", "Origems") = 1 AND INLIST(THIS.CfgN("crSigCdOpe", "EstOrigs"), 1, 2, 4)) OR ;
            (THIS.CfgN("crSigCdOpe", "Destinos") = 1 AND INLIST(THIS.CfgN("crSigCdOpe", "EstDests"), 1, 2, 4))

        loc_oLeg = THIS.pgf_4c_Paginas.Page1.cnt_4c_Legenda
        FOR loc_nI = 1 TO 7
            loc_aCor(loc_nI)  = EVALUATE("loc_oLeg.txt_4c_Botao" + TRANSFORM(loc_nI) + ".BackColor")
            loc_aDica(loc_nI) = EVALUATE("loc_oLeg.txt_4c_Botao" + TRANSFORM(loc_nI) + ".ToolTipText")
            loc_aVer(loc_nI)  = .T.
        ENDFOR

        DO CASE
        CASE loc_nGesind = 1 AND THIS.CfgN("crSigCdOpe", "Produc") != 1
            THIS.this_nModoCorLista = 1
            loc_aCor(1)  = RGB(0, 0, 255)
            loc_aDica(1) = "Movimenta" + CHR(231) + CHR(227) + "o com Baixa Total"
            loc_aVer(2)  = .F.
            loc_aCor(3)  = RGB(255, 0, 128)
            loc_aDica(3) = "Movimenta" + CHR(231) + CHR(227) + "o com Status de Reprovado"
            loc_aVer(4)  = THIS.this_lCorBalanco
            loc_aVer(5)  = THIS.this_lCorBalanco
            loc_aVer(6)  = THIS.this_lCorBalanco
        CASE loc_nGesind = 1
            THIS.this_nModoCorLista = 2
            loc_aCor(1)  = RGB(249, 249, 0)
            loc_aDica(1) = "Movimenta" + CHR(231) + CHR(227) + "o com Ordem de Produ" + CHR(231) + CHR(227) + "o e Baixa Total ou Parcial"
            loc_aCor(2)  = RGB(255, 0, 0)
            loc_aDica(2) = "Movimenta" + CHR(231) + CHR(227) + "o com Ordem de Produ" + CHR(231) + CHR(227) + "o ou Cancelada"
            loc_aCor(3)  = RGB(0, 0, 255)
            loc_aDica(3) = "Movimenta" + CHR(231) + CHR(227) + "o com Baixa Total"
            loc_aCor(4)  = RGB(255, 0, 255)
            loc_aDica(4) = "Movimenta" + CHR(231) + CHR(227) + "o Com Baixa Parcial"
            loc_aCor(7)  = RGB(255, 0, 128)
            loc_aDica(7) = "Movimenta" + CHR(231) + CHR(227) + "o com Status de Reprovado"
        OTHERWISE
            THIS.this_nModoCorLista = 3
            loc_aCor(1)  = RGB(255, 0, 0)
            loc_aDica(1) = "Movimenta" + CHR(231) + CHR(227) + "o Cancelada"
            loc_aCor(2)  = RGB(0, 0, 255)
            loc_aDica(2) = "Movimenta" + CHR(231) + CHR(227) + "o com Baixa Total"
            loc_aCor(3)  = RGB(255, 0, 255)
            loc_aDica(3) = "Movimenta" + CHR(231) + CHR(227) + "o Com Baixa Parcial"
            loc_aCor(4)  = RGB(255, 0, 128)
            loc_aDica(4) = "Movimenta" + CHR(231) + CHR(227) + "o com Status de Reprovado"
        ENDCASE

        FOR loc_nI = 1 TO 7
            WITH EVALUATE("loc_oLeg.txt_4c_Botao" + TRANSFORM(loc_nI))
                .BackColor         = loc_aCor(loc_nI)
                .DisabledBackColor = loc_aCor(loc_nI)
                .ToolTipText       = loc_aDica(loc_nI)
                .Visible           = loc_aVer(loc_nI)
            ENDWITH
        ENDFOR
    ENDPROC

    *-- Campo logico da linha corrente da Lista (bit chega como L ou N)
    PROCEDURE LogLista(par_cCampo)
        LOCAL loc_xVal
        loc_xVal = .F.
        IF USED("cursor_4c_MvcDados") AND !EOF("cursor_4c_MvcDados") AND TYPE("cursor_4c_MvcDados." + par_cCampo) != "U"
            loc_xVal = EVALUATE("cursor_4c_MvcDados." + par_cCampo)
            DO CASE
            CASE ISNULL(loc_xVal)
                loc_xVal = .F.
            CASE VARTYPE(loc_xVal) = "N"
                loc_xVal = (loc_xVal <> 0)
            CASE VARTYPE(loc_xVal) != "L"
                loc_xVal = .F.
            ENDCASE
        ENDIF
        RETURN loc_xVal
    ENDPROC

    *-- DynamicForeColor da Lista (expressoes do Init legado, por modo)
    PROCEDURE CorFrenteLista()
        LOCAL loc_nCor, loc_lReprov, loc_nNops
        loc_lReprov = !EMPTY(THIS.this_cStsReprovado) AND USED("cursor_4c_MvcDados") AND !EOF("cursor_4c_MvcDados") AND ;
            NVL(cursor_4c_MvcDados.pStatus, "") == THIS.this_cStsReprovado
        loc_nNops = IIF(USED("cursor_4c_MvcDados") AND !EOF("cursor_4c_MvcDados"), NVL(cursor_4c_MvcDados.Nops, 0), 0)
        DO CASE
        CASE THIS.this_nModoCorLista = 1
            loc_nCor = IIF(loc_lReprov, RGB(255, 0, 128), IIF(THIS.LogLista("LCancelas"), RGB(255, 128, 64), ;
                IIF(THIS.LogLista("ChkSubn"), RGB(0, 0, 255), RGB(0, 0, 0))))
        CASE THIS.this_nModoCorLista = 2
            loc_nCor = IIF(THIS.LogLista("LCancelas"), RGB(255, 0, 0), IIF(loc_lReprov, RGB(255, 0, 128), ;
                IIF(THIS.LogLista("ChkSubn"), RGB(0, 0, 225), IIF(THIS.LogLista("ChkBxParcs"), RGB(255, 0, 255), ;
                IIF(loc_nNops > 0, RGB(255, 128, 64), RGB(0, 0, 0))))))
        OTHERWISE
            loc_nCor = IIF(THIS.LogLista("LCancelas"), RGB(255, 0, 0), IIF(loc_lReprov, RGB(255, 0, 128), ;
                IIF(THIS.LogLista("ChkSubn"), RGB(0, 0, 255), IIF(THIS.LogLista("ChkBxParcs"), RGB(255, 0, 255), ;
                RGB(0, 0, 0)))))
        ENDCASE
        RETURN loc_nCor
    ENDPROC

    *-- DynamicBackColor da Lista
    PROCEDURE CorFundoLista()
        LOCAL loc_nCor, loc_nNops
        loc_nNops = IIF(USED("cursor_4c_MvcDados") AND !EOF("cursor_4c_MvcDados"), NVL(cursor_4c_MvcDados.Nops, 0), 0)
        DO CASE
        CASE THIS.this_nModoCorLista = 1 AND THIS.this_lCorBalanco
            loc_nCor = IIF(THIS.LogLista("ProcBals") AND THIS.LogLista("ProcDbal"), RGB(220, 255, 220), ;
                IIF(THIS.LogLista("ProcBals"), RGB(255, 209, 164), IIF(THIS.LogLista("ProcDbal"), RGB(255, 255, 196), ;
                IIF(THIS.LogLista("ChkPagos"), RGB(160, 243, 231), RGB(255, 255, 255)))))
        CASE THIS.this_nModoCorLista = 2
            loc_nCor = IIF(loc_nNops > 0 AND (THIS.LogLista("ChkSubn") OR THIS.LogLista("ChkBxParcs")), ;
                RGB(249, 249, 0), RGB(255, 255, 255))
        OTHERWISE
            loc_nCor = IIF(THIS.LogLista("ChkPagos"), RGB(160, 243, 231), RGB(255, 255, 255))
        ENDCASE
        RETURN loc_nCor
    ENDPROC

    *===========================================================================
    * FormatarGridLista - Fonte da grade (chamado APOS RecordSource/ControlSource)
    *===========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        par_oGrid.FontName = "Verdana"
        par_oGrid.FontSize = 8
        par_oGrid.SetAll("ForeColor", RGB(90, 90, 90), "Column")
        par_oGrid.SetAll("FontName", "Verdana", "Header")
        par_oGrid.SetAll("FontSize", 8, "Header")
    ENDPROC

    *===========================================================================
    * AlternarPagina - Funil de navegacao entre Lista (1) e Dados (2)
    * Voltar para a Lista restaura o modo, recarrega a grade e reabilita botoes
    *===========================================================================
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF VARTYPE(par_nPagina) = "N" AND BETWEEN(par_nPagina, 1, 2)
            THIS.pgf_4c_Paginas.ActivePage = par_nPagina

            IF par_nPagina = 1
                THIS.this_cModoAtual = "LISTA"
                THIS.FecharSessaoMovimento()
                THIS.CarregarLista()
            ENDIF

            THIS.AjustarBotoesPorModo()
            IF par_nPagina = 2
                THIS.AplicarConfigOperacao()
                THIS.AjustarBotaoBoleto()
                THIS.AtualizarImagemProduto()
            ENDIF
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Botoes da Lista habilitados so no modo LISTA
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_lLista, loc_oPagina, loc_oBotoes

        loc_lLista  = (THIS.this_cModoAtual == "LISTA")
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_oBotoes = loc_oPagina.cnt_4c_Botoes

        loc_oBotoes.cmd_4c_Incluir.Enabled     = loc_lLista
        loc_oBotoes.cmd_4c_Visualizar.Enabled  = loc_lLista
        loc_oBotoes.cmd_4c_Alterar.Enabled     = loc_lLista
        loc_oBotoes.cmd_4c_Excluir.Enabled     = loc_lLista
        loc_oBotoes.cmd_4c_Buscar.Enabled      = loc_lLista
        loc_oPagina.cmd_4c_Documentos.Enabled  = loc_lLista
        loc_oPagina.cmd_4c_Pagamentos.Enabled  = loc_lLista
        loc_oPagina.cmd_4c_SubNiveis.Enabled   = loc_lLista
        loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar.Enabled = .T.

        *-- Dados: Confirmar so em INCLUIR/ALTERAR; Cancelar sempre ativo (padrao frmcadastro)
        loc_oBotoes = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao
        loc_oBotoes.cmd_4c_Confirmar.Enabled = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "BUSCAR")
        loc_oBotoes.cmd_4c_Cancelar.Enabled  = .T.
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Sair (legado: fecha a consulta e libera o form)
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        IF USED("cursor_4c_MvcDados")
            USE IN cursor_4c_MvcDados
        ENDIF
        THIS.Release()
    ENDPROC

    *===========================================================================
    * BtnCarregarListaClick - Botao "seta para baixo" dos filtros
    *===========================================================================
    PROCEDURE BtnCarregarListaClick()
        THIS.CarregarLista()
    ENDPROC

    *===========================================================================
    * FiltroListaChanged - OptionGroups de ordem/pago recarregam a grade
    *===========================================================================
    PROCEDURE FiltroListaChanged()
        THIS.CarregarLista()
    ENDPROC

    *===========================================================================
    * ValidarEmpresaLista - Empresa obrigatoria (Valid do Get_cd_empresa)
    *===========================================================================
    PROCEDURE ValidarEmpresaLista()
        LOCAL loc_oTxt

        IF !THIS.this_lEmValidacao
            THIS.this_lEmValidacao = .T.
            loc_oTxt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros.cnt_4c_Periodo.txt_4c_Empresa

            IF EMPTY(ALLTRIM(loc_oTxt.Value))
                MsgAviso("Preenchimento Obrigat" + CHR(243) + "rio!!!", "Empresa")
                loc_oTxt.Value = THIS.this_cEmps
            ELSE
                THIS.this_cEmps = ALLTRIM(loc_oTxt.Value)
            ENDIF

            THIS.this_lEmValidacao = .F.
        ENDIF
    ENDPROC

    *===========================================================================
    * ValidarDataInicialLista - Inicial > Final arrasta a Final
    *===========================================================================
    PROCEDURE ValidarDataInicialLista()
        LOCAL loc_oPeriodo
        loc_oPeriodo = THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros.cnt_4c_Periodo

        IF !EMPTY(loc_oPeriodo.txt_4c_DataInicial.Value) AND ;
                loc_oPeriodo.txt_4c_DataInicial.Value > loc_oPeriodo.txt_4c_DataFinal.Value
            loc_oPeriodo.txt_4c_DataFinal.Value = loc_oPeriodo.txt_4c_DataInicial.Value
        ENDIF
    ENDPROC

    *===========================================================================
    * ValidarDataFinalLista - Final < Inicial arrasta a Inicial; recarrega se mudou
    *===========================================================================
    PROCEDURE ValidarDataFinalLista()
        LOCAL loc_oPeriodo, loc_dIni, loc_dFim, loc_cEmps

        loc_oPeriodo = THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros.cnt_4c_Periodo

        IF !EMPTY(loc_oPeriodo.txt_4c_DataFinal.Value) AND ;
                loc_oPeriodo.txt_4c_DataFinal.Value < loc_oPeriodo.txt_4c_DataInicial.Value
            loc_oPeriodo.txt_4c_DataInicial.Value = loc_oPeriodo.txt_4c_DataFinal.Value
        ENDIF

        loc_dIni  = loc_oPeriodo.txt_4c_DataInicial.Value
        loc_dFim  = loc_oPeriodo.txt_4c_DataFinal.Value
        loc_cEmps = ALLTRIM(loc_oPeriodo.txt_4c_Empresa.Value)

        IF loc_dIni != THIS.this_dAntIni OR loc_dFim != THIS.this_dAntFim OR loc_cEmps != THIS.this_cAntEmps
            THIS.CarregarLista()
        ENDIF
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Page2: container dos botoes Confirmar/Cancelar
    * Sem faixa de cabecalho na Dados (decisao do testador 2026-10-15)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        *-- Fundo padrao do framework frmcadastro (sem isso a pagina fica branca)
        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- TxtCaption do legado (Top 0 -> 29): faixa escura com Emps+Dopes+Numes do documento
        loc_oPagina.AddObject("lbl_4c_TxtCaption", "Label")
        WITH loc_oPagina.lbl_4c_TxtCaption
            .Top       = 29
            .Left      = -1
            .Width     = 1298
            .Height    = 19
            .FontName  = "Tahoma"
            .FontBold  = .T.
            .BackStyle = 1
            .BackColor = RGB(90, 90, 90)
            .ForeColor = RGB(255, 255, 255)
            .Caption   = SPACE(5) + "Movimenta" + CHR(231) + CHR(227) + "o"
            .Visible   = .T.
        ENDWITH

        *-- grupo_salva do legado: Left=891, Top=20 (Top=49 com +29)
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 49
            .Left        = 891
            .Width       = 155
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- pgfPrincipal do legado: Top=108 -> 137 com a compensacao +29
        loc_oPagina.AddObject("pgf_4c_Principal", "PageFrame")
        WITH loc_oPagina.pgf_4c_Principal
            .PageCount = 3
            .Top       = 137
            .Left      = 6
            .Width     = 431
            .Height    = 492
            .Themes    = .F.
            .Visible   = .T.

            .Page1.Caption   = "Contas"
            .Page1.FontBold  = .T.
            .Page1.FontName  = "Tahoma"
            .Page1.FontSize  = 8
            .Page1.BackColor = RGB(255, 255, 255)
            .Page1.ForeColor = RGB(90, 90, 90)

            .Page2.Caption   = "Operacional"
            .Page2.FontBold  = .T.
            .Page2.FontName  = "Tahoma"
            .Page2.FontSize  = 8
            .Page2.BackColor = RGB(255, 255, 255)
            .Page2.ForeColor = RGB(90, 90, 90)

            .Page3.Caption   = "Informa" + CHR(231) + CHR(245) + "es"
            .Page3.FontBold  = .T.
            .Page3.FontName  = "Tahoma"
            .Page3.FontSize  = 8
            .Page3.BackColor = RGB(255, 255, 255)
            .Page3.ForeColor = RGB(90, 90, 90)
        ENDWITH

        *-- Controles que o legado cria com Visible = .F. (TornarControlesVisiveis os preserva)
        THIS.this_cOcultos = "," + ;
            "CMD_4C_BTNITENS,CMD_4C_NOTAFISCAL,CMD_4C_PAGTO,CMD_4C_DADOS,CMD_4C_BOLETO," + ;
            "CMD_4C_DOCUMENTO,CMD_4C_IMPNOTA,GRD_4C_FINANC,GRD_4C_MULTISUBN,GRD_4C_OPERACAO," + ;
            "GRD_4C_PRECOS,IMG_4C_IMGPRODS,TXT_4C_PVIDEALS,LBL_4C_LBLPVIDEALS,TXT_4C_MOEDAS," + ;
            "TXT_4C_NOTAS,LBL_4C_LBLNOTAS,LBL_4C_LBLTOTPRS,TXT_4C_TOTPRS,LBL_4C_LBLDFPAGS," + ;
            "TXT_4C_DFPAGS,LBL_4C_LBLDESCONTOS,TXT_4C_DESCONTOS,TXT_4C_VALDESCS," + ;
            "LBL_4C_LBLACRESCIMOS,TXT_4C_ACRESCIMOS,TXT_4C_VALACRES,LBL_4C_LBLVALVRS," + ;
            "TXT_4C_VALVRS,LBL_4C_LBLVALINS,TXT_4C_VALINS,LBL_4C_LBLPCTVRS,TXT_4C_PCTVRS,"

        THIS.CriarCursoresDados()

        THIS.ConfigurarAbaContas(loc_oPagina.pgf_4c_Principal.Page1)
        THIS.ConfigurarAbaOperacional(loc_oPagina.pgf_4c_Principal.Page2)
        THIS.ConfigurarAbaInformacoes(loc_oPagina.pgf_4c_Principal.Page3)

        THIS.ConfigurarBotoesAcaoDados(loc_oPagina)
        THIS.ConfigurarBotoesOperacaoDados(loc_oPagina)
        THIS.ConfigurarGradesAuxiliares(loc_oPagina)
        THIS.ConfigurarPainelProdutos(loc_oPagina)
        THIS.ConfigurarPainelObservacao(loc_oPagina)
        THIS.ConfigurarPainelTef()
        THIS.VincularEventosDados(loc_oPagina)
        THIS.VincularLookups()

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * ConfigurarAbaContas - pgContas: Job, Origem, Destino, Vendedor, Responsavel,
    * Conserto, Centro de Custo, lista de vendedores e Informacoes de Vendas
    * Tops de desenho do SCX; AjustarGruposContas empilha conforme a visibilidade
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarAbaContas(par_oAba)
        LOCAL loc_oJob, loc_oOrigem, loc_oDestino, loc_oVendedor, loc_oResp, loc_oCusto
        LOCAL loc_oConserto, loc_oLista

        *-- Job (Top=3, 422x70, borda plana; BorderColor azul do legado vira cinza)
        par_oAba.AddObject("cnt_4c_Job", "Container")
        loc_oJob = par_oAba.cnt_4c_Job
        WITH loc_oJob
            .Top           = 3
            .Left          = 2
            .Width         = 422
            .Height        = 70
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderWidth   = 0
            .SpecialEffect = 2
            .BorderColor   = RGB(90, 90, 90)
            .Visible       = .T.
        ENDWITH
        THIS.AdicionarRotuloVertical(loc_oJob, "lbl_4c_Lbl01", "Job", 2, -1, 21, 65)
        THIS.AdicionarRotuloDados(loc_oJob, "lbl_4c_LblTabDes", "Conta", 22, 0, 7, .F.)
        THIS.AdicionarRotuloDados(loc_oJob, "lbl_4c__dConta", "Nome", 22, 30, 7, .F.)
        THIS.AdicionarCampoDados(loc_oJob, "txt_4c__Conta", 22, 12, 80, 18, 10, "")
        THIS.AdicionarCampoDados(loc_oJob, "txt_4c_Dconta", 22, 42, 302, 18, 40, "")
        THIS.AdicionarBotaoDados(loc_oJob, "cmd_4c_BtnJob", 339, -4, 75, 75, "geral_contatos_60.jpg", ;
            "Tela de Lan" + CHR(231) + "amento", "Job", .T.)
        THIS.AdicionarBotaoDados(loc_oJob, "cmd_4c_BtnPastas", 107, 1, 40, 40, "geral_pasta_26.jpg", ;
            "Abrir o Diret" + CHR(243) + "rio / Pasta de Arquivos", "", .F.)

        *-- Origem (Top=73, efeito plano, opcao de busca Nome/Razao)
        loc_oOrigem = THIS.ConfigurarBlocoConta(par_oAba, "cnt_4c_Origem", 73, "Origem", 0, 41, 2, .T., 138)
        THIS.AdicionarBotaoDados(loc_oOrigem, "cmd_4c_Bot_Consulta", 327, 19, 40, 40, "geral_calendario_26.jpg", ;
            "<F4> Faz a Consulta Gen" + CHR(233) + "rica de Vendas desta Conta...", "", .F.)
        THIS.AdicionarBotaoDados(loc_oOrigem, "cmd_4c_BtnCadastros", 368, 19, 40, 40, "geral_pastas_28.jpg", ;
            "<F2> Acessa o Cadastro Desta Conta", "", .F.)

        *-- Destino (Top=136)
        loc_oDestino = THIS.ConfigurarBlocoConta(par_oAba, "cnt_4c_Destino", 136, "Destino", 0, 41, 0, .T., 139)
        THIS.AdicionarBotaoDados(loc_oDestino, "cmd_4c_Bot_Consulta", 327, 19, 40, 40, "geral_calendario_26.jpg", ;
            "<F5> Faz a Consulta Gen" + CHR(233) + "rica de Vendas desta Conta...", "", .F.)
        THIS.AdicionarBotaoDados(loc_oDestino, "cmd_4c_BtnCadastros", 368, 19, 40, 40, "geral_pastas_28.jpg", ;
            "<F3> Acessa o Cadastro Desta Conta", "", .F.)

        *-- Responsavel (Top=199)
        loc_oResp = THIS.ConfigurarBlocoConta(par_oAba, "cnt_4c_Responsavel", 199, ;
            "Respons" + CHR(225) + "vel", 27, 39, 0, .F., 139)

        *-- Vendedor (Top=262)
        loc_oVendedor = THIS.ConfigurarBlocoConta(par_oAba, "cnt_4c_Vendedor", 262, "Vendedor", 29, 41, 0, .F., 139)
        THIS.AdicionarBotaoDados(loc_oVendedor, "cmd_4c_Bot_Pendentes", 327, 19, 40, 40, "geral_usuarios_26.jpg", ;
            "Listagem de Vendedores", "", .F.)

        *-- Centro de custo (Top=384)
        loc_oCusto = THIS.ConfigurarBlocoConta(par_oAba, "cnt_4c_CentroCusto", 384, "C. Custo", 27, 39, 0, .F., 139)

        *-- Conserto (Top=325)
        par_oAba.AddObject("cnt_4c_Conserto", "Container")
        loc_oConserto = par_oAba.cnt_4c_Conserto
        WITH loc_oConserto
            .Top           = 325
            .Left          = 2
            .Width         = 422
            .Height        = 63
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH
        THIS.AdicionarRotuloVertical(loc_oConserto, "lbl_4c_Lbl01", "Conserto", 1, -1, 21, 65)
        THIS.AdicionarRotuloDados(loc_oConserto, "lbl_4c_LblEmpD", "Emp.D", 26, 1, 7, .F.)
        THIS.AdicionarRotuloDados(loc_oConserto, "lbl_4c_Label1", "Status", 71, 1, 7, .F.)
        THIS.AdicionarRotuloDados(loc_oConserto, "lbl_4c_LblEntregas", "Prz. Entrega ", 267, 1, 7, .F.)
        THIS.AdicionarCampoDados(loc_oConserto, "txt_4c_EmpD", 26, 13, 31, 18, 3, "")
        THIS.AdicionarCampoDados(loc_oConserto, "txt_4c_PStatus", 71, 13, 31, 18, 1, "")
        loc_oConserto.txt_4c_PStatus.Alignment = 2
        THIS.AdicionarCampoDados(loc_oConserto, "txt_4c_DPStatus", 105, 13, 146, 18, 30, "")
        loc_oConserto.txt_4c_DPStatus.Format       = "K"
        loc_oConserto.txt_4c_DPStatus.RightToLeft  = .T.
        THIS.AdicionarCampoDados(loc_oConserto, "txt_4c_Entregas", 267, 13, 72, 18, 0, {})

        *-- Lista de vendedores (flutuante: inicia oculta, Top=257)
        par_oAba.AddObject("cnt_4c_ListaVendedor", "Container")
        loc_oLista = par_oAba.cnt_4c_ListaVendedor
        WITH loc_oLista
            .Top           = 257
            .Left          = 2
            .Width         = 439
            .Height        = 181
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .F.
        ENDWITH
        THIS.AdicionarRotuloVertical(loc_oLista, "lbl_4c_Lbl01", "Lista Vendedores", 1, -7, 20, 122)
        THIS.ConfigurarGradeVendedores(loc_oLista)

        *-- Informacoes de Vendas (Top=322)
        THIS.ConfigurarInfoVendas(par_oAba)

        THIS.AjustarGruposContas()
    ENDPROC

    *===========================================================================
    * ConfigurarBlocoConta - Bloco padrao Grupo / Conta / CPF-CNPJ / Nome (422x63)
    * par_nTopRotNome/par_nTopTxtNome = Top do label e do campo Nome (variam por bloco)
    * par_lOpcaoBusca = .T. troca o label Nome pelo OptionGroup Nome/Razao
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBlocoConta(par_oAba, par_cNome, par_nTop, par_cTitulo, ;
            par_nTopRotNome, par_nTopTxtNome, par_nEfeito, par_lOpcaoBusca, par_nWidthCpf)
        LOCAL loc_oCnt, loc_oOpt

        par_oAba.AddObject(par_cNome, "Container")
        loc_oCnt = EVALUATE("par_oAba." + par_cNome)

        WITH loc_oCnt
            .Top           = par_nTop
            .Left          = 2
            .Width         = 422
            .Height        = 63
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderWidth   = 0
            .SpecialEffect = par_nEfeito
            .Visible       = .T.
        ENDWITH

        THIS.AdicionarRotuloVertical(loc_oCnt, "lbl_4c_Lbl01", par_cTitulo, 1, -1, 21, 65)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label1", "Grupo", 22, -2, 7, .F.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label2", "Conta", 104, -2, 7, .F.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c__CPF", "CPF / CNPJ", 186, -2, 7, .F.)

        IF !par_lOpcaoBusca
            THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c__dConta", "Nome", 22, par_nTopRotNome, 7, .F.)
        ENDIF

        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Grupo", 22, 10, 80, 18, 10, "")
        loc_oCnt.txt_4c_Grupo.Alignment = 1
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Conta", 104, 10, 80, 18, 10, "")
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Cpf", 186, 10, par_nWidthCpf, 18, 0, "")
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Dconta", 22, par_nTopTxtNome, 302, 18, 40, "")

        IF par_lOpcaoBusca
            loc_oCnt.AddObject("opt_4c_OptBusca", "OptionGroup")
            loc_oOpt = loc_oCnt.opt_4c_OptBusca
            WITH loc_oOpt
                .ButtonCount = 2
                .BackStyle   = 0
                .BorderStyle = 0
                .Left        = 15
                .Top         = 28
                .Width       = 110
                .Height      = 11
                .Themes      = .F.
                .Visible     = .T.
            ENDWITH
            WITH loc_oOpt.Buttons(1)
                .Caption   = "Nome"
                .FontName  = "Tahoma"
                .FontSize  = 7
                .Left      = 5
                .Top       = 0
                .Width     = 45
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
                .Themes    = .F.
            ENDWITH
            WITH loc_oOpt.Buttons(2)
                .Caption   = "Raz" + CHR(227) + "o"
                .FontName  = "Tahoma"
                .FontSize  = 7
                .Left      = 52
                .Top       = 0
                .Width     = 45
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
                .Themes    = .F.
            ENDWITH
            loc_oOpt.Value = 1
        ENDIF

        RETURN loc_oCnt
    ENDPROC

    *===========================================================================
    * ConfigurarGradeVendedores - Grade da lista de vendedores (4 colunas)
    * O cursor existe ANTES do bind (regra #41); ordem visual direta, sem ColumnOrder
    * (legado: Codigo, Nome, Segmento, Grupo)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarGradeVendedores(par_oLista)
        LOCAL loc_oGrid

        IF !USED("cursor_4c_Vendedores")
            SET NULL ON
            CREATE CURSOR cursor_4c_Vendedores (Contas C(10), Nomes C(40), Segmentos C(10), Grupos C(10))
            SET NULL OFF
        ENDIF

        par_oLista.AddObject("grd_4c_Vendedores", "Grid")
        loc_oGrid = par_oLista.grd_4c_Vendedores

        loc_oGrid.ColumnCount      = 4
        loc_oGrid.RecordSourceType = 1
        loc_oGrid.RecordSource     = "cursor_4c_Vendedores"

        loc_oGrid.Column1.ControlSource = "cursor_4c_Vendedores.Contas"
        loc_oGrid.Column2.ControlSource = "cursor_4c_Vendedores.Nomes"
        loc_oGrid.Column3.ControlSource = "cursor_4c_Vendedores.Segmentos"
        loc_oGrid.Column4.ControlSource = "cursor_4c_Vendedores.Grupos"

        loc_oGrid.Column1.Width = 80
        loc_oGrid.Column2.Width = 210
        loc_oGrid.Column3.Width = 80
        loc_oGrid.Column4.Width = 80

        loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
        loc_oGrid.Column2.Header1.Caption = "Nome"
        loc_oGrid.Column3.Header1.Caption = "Segmento"
        loc_oGrid.Column4.Header1.Caption = "Grupo"

        WITH loc_oGrid
            .Left          = 21
            .Top           = 1
            .Width         = 396
            .Height        = 179
            .FontName      = "Verdana"
            .FontSize      = 8
            .DeleteMark    = .F.
            .RecordMark    = .F.
            .HeaderHeight  = 16
            .RowHeight     = 16
            .ScrollBars    = 2
            .Panel         = 1
            .GridLineColor = RGB(238, 238, 238)
            .Visible       = .T.
        ENDWITH

        loc_oGrid.FontName = "Verdana"
        loc_oGrid.FontSize = 8
        loc_oGrid.SetAll("FontName", "Verdana", "Header")
        loc_oGrid.SetAll("FontSize", 8, "Header")
        loc_oGrid.SetAll("Alignment", 2, "Header")
        loc_oGrid.SetAll("Movable", .F., "Column")
        loc_oGrid.Column1.Resizable = .F.
    ENDPROC

    *===========================================================================
    * ConfigurarInfoVendas - cntInfVendas (Top=322, 411x146)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarInfoVendas(par_oAba)
        LOCAL loc_oCnt

        par_oAba.AddObject("cnt_4c_InfVendas", "Container")
        loc_oCnt = par_oAba.cnt_4c_InfVendas
        WITH loc_oCnt
            .Top           = 322
            .Left          = 6
            .Width         = 411
            .Height        = 146
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label4", "Informa" + CHR(231) + CHR(245) + "es de Vendas", 5, 1, 8, .T.)
        THIS.AdicionarLinhaDados(loc_oCnt, "lin_4c_Line1", 6, 17, 364)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label2", "Ocasi" + CHR(227) + "o", 12, 23, 8, .F.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblDatas", "Data", 152, 23, 8, .F.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label1", "Compra Para", 238, 23, 8, .F.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label3", "Anota" + CHR(231) + CHR(245) + "es", 12, 62, 8, .F.)

        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Ocasiao", 13, 38, 135, 21, 40, "")
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_DtOcasiao", 152, 38, 80, 21, 0, {})
        loc_oCnt.txt_4c_DtOcasiao.Format = "K"
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_CompPara", 238, 38, 129, 21, 40, "")

        *-- Data "Compra Para": desabilitada e oculta no legado
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_DtCompPara", 321, 116, 80, 21, 0, {})
        loc_oCnt.txt_4c_DtCompPara.Format  = "K"
        loc_oCnt.txt_4c_DtCompPara.Enabled = .F.
        loc_oCnt.txt_4c_DtCompPara.Visible = .F.

        loc_oCnt.AddObject("obj_4c_GetObsOcas", "EditBox")
        WITH loc_oCnt.obj_4c_GetObsOcas
            .Left          = 12
            .Top           = 76
            .Width         = 355
            .Height        = 62
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .Value         = ""
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarAbaInformacoes - pgInformacoes: Origem/Destino (regime tributario),
    * Forma de Publicidade e botoes Comissao/Titulos/Impostos/Arquivos
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarAbaInformacoes(par_oAba)
        LOCAL loc_oCnt

        loc_oCnt = THIS.ConfigurarBlocoRegime(par_oAba, "cnt_4c_Origem", "Origem", 7, 2, 26, 27)
        loc_oCnt = THIS.ConfigurarBlocoRegime(par_oAba, "cnt_4c_Destino", "Destino", 63, 0, 25, 26)

        *-- Forma de Publicidade (Top=122)
        par_oAba.AddObject("cnt_4c_FPubl", "Container")
        loc_oCnt = par_oAba.cnt_4c_FPubl
        WITH loc_oCnt
            .Top           = 122
            .Left          = 2
            .Width         = 358
            .Height        = 56
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label4", "Forma Publicidade", 5, 1, 8, .T.)
        THIS.AdicionarLinhaDados(loc_oCnt, "lin_4c_Line1", 6, 17, 340)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label17", "Forma Publicidade :", 24, 31, 8, .F.)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_CodFPubl", 125, 28, 31, 23, 0, "")
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_DesFPubl", 158, 28, 187, 23, 0, "")

        *-- Botoes (Top=368)
        THIS.AdicionarBotaoDados(par_oAba, "cmd_4c_Comissao", 63, 368, 75, 75, "geral_contatos_60.jpg", ;
            "Comiss" + CHR(227) + "o", "Comiss" + CHR(227) + "o", .T.)
        THIS.AdicionarBotaoDados(par_oAba, "cmd_4c_BtnTitulos", 138, 368, 75, 75, "geral_sel_pasta_60.jpg", ;
            "T" + CHR(237) + "tulos Gerados", "T" + CHR(237) + "tulos", .T.)
        THIS.AdicionarBotaoDados(par_oAba, "cmd_4c_BtnImpostos", 213, 368, 75, 75, "geral_calendario_60.jpg", ;
            "Impostos Gerados", "Impostos", .T.)
        THIS.AdicionarBotaoDados(par_oAba, "cmd_4c_BtnArquivos", 288, 368, 75, 75, "geral_arquivo_60.jpg", ;
            "Arquivos Relacionados a Esta Movimenta" + CHR(231) + CHR(227) + "o", "Arquivos", .T.)
    ENDPROC

    *===========================================================================
    * ConfigurarBlocoRegime - Origem/Destino da aba Informacoes (358x56..57)
    * Titulo + linha + "Regime Tributario :" + ComboBox (valor = letra do regime)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBlocoRegime(par_oAba, par_cNome, par_cTitulo, par_nTop, par_nEfeito, ;
            par_nLeftRotulo, par_nTopCombo)
        LOCAL loc_oCnt

        par_oAba.AddObject(par_cNome, "Container")
        loc_oCnt = EVALUATE("par_oAba." + par_cNome)

        WITH loc_oCnt
            .Top           = par_nTop
            .Left          = 2
            .Width         = 358
            .Height        = IIF(par_cTitulo == "Origem", 57, 56)
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderWidth   = 0
            .SpecialEffect = par_nEfeito
            .Visible       = .T.
        ENDWITH

        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label4", par_cTitulo, 5, 1, 8, .T.)
        THIS.AdicionarLinhaDados(loc_oCnt, "lin_4c_Line1", 6, 17, 340)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label1", "Regime Tribut" + CHR(225) + "rio :", ;
            par_nLeftRotulo, 31, 8, .F.)

        loc_oCnt.AddObject("cbo_4c_CmbRegime", "ComboBox")
        WITH loc_oCnt.cbo_4c_CmbRegime
            .RowSourceType = 1
            .RowSource     = "Simples Nacional,S,Nenhum,N,Lucro Presumido,P,Lucro Real,R,Lucro Arbitrado,A,MEI,M"
            .ColumnCount   = 2
            .ColumnWidths  = "105,15"
            .BoundColumn   = 2
            .Left          = 122
            .Top           = par_nTopCombo
            .Width         = 130
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .Value         = "N"
            .Visible       = .T.
        ENDWITH

        RETURN loc_oCnt
    ENDPROC

    *===========================================================================
    * AdicionarRotuloDados - Label "say" do legado: esquerda, transparente, sem Width no SCX
    * Width = largura aproximada do texto (AutoSize nao funciona em AddObject)
    *===========================================================================
    PROTECTED PROCEDURE AdicionarRotuloDados(par_oPai, par_cNome, par_cCaption, par_nLeft, par_nTop, ;
            par_nFonte, par_lNegrito)
        LOCAL loc_nLargura

        loc_nLargura = LEN(par_cCaption) * IIF(par_nFonte <= 7, 5, 6) + IIF(par_lNegrito, 10, 4)

        par_oPai.AddObject(par_cNome, "Label")
        WITH EVALUATE("par_oPai." + par_cNome)
            .Caption   = par_cCaption
            .Left      = par_nLeft
            .Top       = par_nTop
            .Width     = loc_nLargura
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = par_nFonte
            .FontBold  = par_lNegrito
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * AdicionarRotuloVertical - Titulo lateral do bloco (Rotation = 90, Tahoma 7 negrito)
    *===========================================================================
    PROTECTED PROCEDURE AdicionarRotuloVertical(par_oPai, par_cNome, par_cCaption, par_nLeft, par_nTop, ;
            par_nWidth, par_nHeight)
        par_oPai.AddObject(par_cNome, "Label")
        WITH EVALUATE("par_oPai." + par_cNome)
            .Caption   = par_cCaption
            .AutoSize  = .F.
            .Left      = par_nLeft
            .Top       = par_nTop
            .Width     = par_nWidth
            .Height    = par_nHeight
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 7
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .Rotation  = 90
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * AdicionarCampoDados - TextBox padrao (Tahoma 8, margem 0, borda plana)
    * par_xValor define o tipo do Value ("" caractere, {} data); par_nMaxLength 0 = sem limite
    *===========================================================================
    PROTECTED PROCEDURE AdicionarCampoDados(par_oPai, par_cNome, par_nLeft, par_nTop, par_nWidth, ;
            par_nHeight, par_nMaxLength, par_xValor)
        par_oPai.AddObject(par_cNome, "TextBox")
        WITH EVALUATE("par_oPai." + par_cNome)
            .Value             = par_xValor
            .Left              = par_nLeft
            .Top               = par_nTop
            .Width             = par_nWidth
            .Height            = par_nHeight
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Margin            = 0
            .SpecialEffect     = 1
            .DisabledBackColor = RGB(255, 255, 255)
            .Themes            = .F.
            .Visible           = .T.
            IF par_nMaxLength > 0
                .MaxLength = par_nMaxLength
            ENDIF
        ENDWITH
    ENDPROC

    *===========================================================================
    * AdicionarLinhaDados - Line horizontal de separacao de titulo (BorderWidth 2)
    *===========================================================================
    PROTECTED PROCEDURE AdicionarLinhaDados(par_oPai, par_cNome, par_nLeft, par_nTop, par_nWidth)
        par_oPai.AddObject(par_cNome, "Line")
        WITH EVALUATE("par_oPai." + par_cNome)
            .Left        = par_nLeft
            .Top         = par_nTop
            .Width       = par_nWidth
            .Height      = 0
            .BorderWidth = 2
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * AdicionarBotaoDados - CommandButton com icone de vbmp\ (nome do dump do legado)
    * par_lGrande = .T. -> botao 75x75 com legenda (Comic Sans MS, icone acima)
    *===========================================================================
    PROTECTED PROCEDURE AdicionarBotaoDados(par_oPai, par_cNome, par_nLeft, par_nTop, par_nWidth, ;
            par_nHeight, par_cIcone, par_cDica, par_cCaption, par_lGrande)
        par_oPai.AddObject(par_cNome, "CommandButton")
        WITH EVALUATE("par_oPai." + par_cNome)
            .Left          = par_nLeft
            .Top           = par_nTop
            .Width         = par_nWidth
            .Height        = par_nHeight
            .Caption       = par_cCaption
            .Picture       = gc_4c_CaminhoIcones + par_cIcone
            .ToolTipText   = par_cDica
            .SpecialEffect = 0
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(90, 90, 90)
            .Themes        = .F.
            .Visible       = .T.
            IF par_lGrande
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .WordWrap        = .T.
                .MousePointer    = 15
                .PicturePosition = 13
            ENDIF
        ENDWITH
    ENDPROC

    *===========================================================================
    * AjustarGruposContas - Empilha os blocos da aba Contas conforme a visibilidade
    * (ajustagrupos do legado). Lista de vendedores so ocupa espaco sem Responsavel
    *===========================================================================
    PROCEDURE AjustarGruposContas()
        LOCAL loc_oAba, loc_nTop, loc_nI, loc_cNome, loc_oBloco
        LOCAL ARRAY loc_aBlocos(8)

        loc_aBlocos(1) = "cnt_4c_Job"
        loc_aBlocos(2) = "cnt_4c_Origem"
        loc_aBlocos(3) = "cnt_4c_Destino"
        loc_aBlocos(4) = "cnt_4c_Vendedor"
        loc_aBlocos(5) = "cnt_4c_Responsavel"
        loc_aBlocos(6) = "cnt_4c_ListaVendedor"
        loc_aBlocos(7) = "cnt_4c_Conserto"
        loc_aBlocos(8) = "cnt_4c_CentroCusto"

        loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.Page1
        loc_nTop = 3

        FOR loc_nI = 1 TO 8
            loc_cNome  = loc_aBlocos(loc_nI)
            loc_oBloco = EVALUATE("loc_oAba." + loc_cNome)

            IF loc_cNome == "cnt_4c_ListaVendedor" AND loc_oAba.cnt_4c_Responsavel.Visible
                LOOP
            ENDIF

            loc_oBloco.Top = loc_nTop
            IF loc_oBloco.Visible
                loc_nTop = loc_nTop + loc_oBloco.Height
            ENDIF
        ENDFOR
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Visible = .T. recursivo (Pages e Controls)
    *===========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_nP, loc_oObjeto

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                *-- Controles que iniciam OCULTOS no legado (Visible = .F.) nao sao
                *-- tornados visiveis: aguarde da lista e usuario de lancamento
                IF INLIST(UPPER(loc_oObjeto.Name), "CMD_4C_AGUARDE", "CMD_4C_COMMAND1", ;
                        "LBL_4C_USUARIO", "TXT_4C_USUARIO", "TXT_4C_DTCOMPPARA")
                    LOOP
                ENDIF

                *-- Ocultos da Dados (lista montada em ConfigurarPaginaDados)
                IF ("," + UPPER(loc_oObjeto.Name) + ",") $ THIS.this_cOcultos
                    LOOP
                ENDIF

                *-- Painel flutuante (lista de vendedores): continua oculto, mas os
                *-- controles internos ficam visiveis para quando o painel for aberto
                IF UPPER(loc_oObjeto.Name) == "CNT_4C_LISTAVENDEDOR"
                    THIS.TornarControlesVisiveis(loc_oObjeto)
                    LOOP
                ENDIF

                *-- Containers cujo Visible NAO deve ser forcado: preserva o estado que
                *-- o metodo de criacao definiu e so torna visiveis os filhos
                IF INLIST(UPPER(loc_oObjeto.Name), "CNT_4C_CABECALHO", "CNT_4C_LEGENDA", ;
                        "CNT_4C_BOTOESACAO", "CNT_4C_INFVENDAS", "CNT_4C_FPUBL", "CNT_4C_REFFS")
                    THIS.TornarControlesVisiveis(loc_oObjeto)
                    LOOP
                ENDIF

                IF PEMSTATUS(loc_oObjeto, "Visible", 5)
                    loc_oObjeto.Visible = .T.
                ENDIF

                IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
                    FOR loc_nP = 1 TO loc_oObjeto.PageCount
                        THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
                    ENDFOR
                ENDIF

                IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                    THIS.TornarControlesVisiveis(loc_oObjeto)
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *===========================================================================
    * Destroy - Libera BO e cursores
    *===========================================================================
    PROCEDURE Destroy()
        LOCAL loc_nI, loc_cCursor

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        IF USED("cursor_4c_MvcDados")
            USE IN cursor_4c_MvcDados
        ENDIF

        THIS.FecharSessaoMovimento()

        IF USED("cursor_4c_Vendedores")
            USE IN cursor_4c_Vendedores
        ENDIF

        IF USED("crSigCdOpe")
            USE IN crSigCdOpe
        ENDIF

        IF USED("crSigOpCdc")
            USE IN crSigOpCdc
        ENDIF

        IF USED("crSigOpCdi")
            USE IN crSigOpCdi
        ENDIF

        IF USED("crSigOpCdd")
            USE IN crSigOpCdd
        ENDIF

        IF USED("cursor_4c_MvcPam")
            USE IN cursor_4c_MvcPam
        ENDIF

        IF USED("cursor_4c_TmpCfg")
            USE IN cursor_4c_TmpCfg
        ENDIF

        FOR loc_nI = 1 TO 8
            loc_cCursor = GETWORDNUM("cursor_4c_MvcItens,cursor_4c_Precos,cursor_4c_Eventos," + ;
                "cursor_4c_MvcOperacao,cursor_4c_TotalMoeda,cursor_4c_Mobra,cursor_4c_Devol," + ;
                "cursor_4c_BuscaLkp", loc_nI, ",")
            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF
        ENDFOR

        DODEFAULT()
    ENDPROC

    *===========================================================================
    * CriarCursoresDados - Cursores iniciais (vazios) das grades da Dados
    * Existem ANTES do bind (regra #41); SET NULL ON porque o SQL Server devolve NULL
    *===========================================================================
    PROTECTED PROCEDURE CriarCursoresDados()
        SET NULL ON

        IF !USED("cursor_4c_MvcItens")
            CREATE CURSOR cursor_4c_MvcItens (Cpros C(14), Dpros C(40), Obs C(60), CodCors C(4), CodTams C(4), ;
                Qtds N(12,3), Pesos N(12,3), Units N(14,2), Moedas C(3), Totas N(14,2), ;
                Operacoes C(30), Iconfs L)
        ENDIF
        IF !USED("cursor_4c_Precos")
            CREATE CURSOR cursor_4c_Precos (Lprecos C(30), Tabds C(10), Units N(14,2), Moedas C(3))
        ENDIF
        IF !USED("cursor_4c_Eventos")
            CREATE CURSOR cursor_4c_Eventos (Cods C(10), Descs C(30))
        ENDIF
        IF !USED("cursor_4c_MvcOperacao")
            CREATE CURSOR cursor_4c_MvcOperacao (Codigos N(10,0))
        ENDIF
        IF !USED("cursor_4c_Devol")
            CREATE CURSOR cursor_4c_Devol (Codigos N(10,0))
        ENDIF
        IF !USED("cursor_4c_TotalMoeda")
            CREATE CURSOR cursor_4c_TotalMoeda (Moeds C(3), ValTots N(14,2), Tipos C(1), Pcts N(6,2), Difers N(14,2))
        ENDIF
        IF !USED("cursor_4c_Mobra")
            CREATE CURSOR cursor_4c_Mobra (Moeds C(3), Qtdes N(14,2), Coefs N(10,4), Teors N(10,4), ;
                ValTots N(14,2), MObras N(14,2))
        ENDIF

        SET NULL OFF
    ENDPROC

    *===========================================================================
    * ConfigurarAbaOperacional - pgOperacional (coordenadas do SCX, relativas a Page)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarAbaOperacional(par_oAba)
        LOCAL loc_oAtend, loc_oResumo

        *-- Grades de totais: Mobra primeiro, Total por cima (ZOrder do legado)
        THIS.AdicionarGradeDados(par_oAba, "grd_4c_Mobra", "cursor_4c_Mobra", ;
            "Moeds,Qtdes,Coefs,Teors,ValTots,MObras", "Moe|Qtde|Coefs|Teor|Valor|M.Obra", ;
            "28,70,40,40,70,70", 5, 272, 344, 55, "Arial", 17, .T.)
        THIS.AdicionarGradeDados(par_oAba, "grd_4c_Total", "cursor_4c_TotalMoeda", ;
            "Moeds,ValTots,Tipos,Pcts,Difers", "Moe|Valor|Tp|(%)|Diferen" + CHR(231) + "a", ;
            "28,70,20,40,70", 5, 272, 253, 55, "Arial", 17, .T.)
        par_oAba.grd_4c_Mobra.Column5.InputMask = "999,999.99"
        par_oAba.grd_4c_Mobra.Column6.InputMask = "999,999.99"
        par_oAba.grd_4c_Total.Column4.InputMask = "999.99"
        par_oAba.grd_4c_Total.Column5.InputMask = "999,999.99"

        *-- Rotulos
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblCodigos", "C" + CHR(243) + "digo ", 5, -1, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblDatas", "Data", 87, -1, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblDtFecha", "Encerramento", 174, -1, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblEmpD", "Emp.D", 261, -1, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblTpFats", "Tp.Fat", 300, -1, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblEmpRet", "Emp.R", 340, -1, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblEmpsDev", "Emp.D", 381, -1, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblNotas", "Documento", 5, 35, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblTabDes", "Tb.Varia" + CHR(231) + CHR(227) + "o", 87, 35, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_Label1", "Status", 174, 35, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_Lbl_nota", "Nota Fiscal", 363, 35, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblNrOps", "N" + CHR(186) + " OP", 5, 71, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblLstPrecos", ;
            "Lista de Pre" + CHR(231) + "ifica" + CHR(231) + CHR(227) + "o", 87, 71, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblPedido", "Pedido E-Commerce", 5, 107, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblCDRastreio", "Cod. Rastreio", 217, 107, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_Label2", "Transp. E-Commerce", 5, 145, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblChaveNota", "Chave Nota", 5, 179, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblTotal", "Totais", 7, 252, 8, .T.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblValServs", "Servi" + CHR(231) + "os :", 17, 335, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblValTos", "Valor Total :", 6, 358, 8, .F.)
        *-- Rotulos ocultos (valores/descontos detalhados)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblTotPrs", "Vfpag :", 29, 446, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblDFpags", "Desc.F.Pagto ", 186, 430, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblDescontos", "Desconto", 186, 340, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblAcrescimos", "Acr" + CHR(233) + "scimo", 186, 386, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblValVrs", "Varia" + CHR(231) + CHR(227) + "o :", 16, 403, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblValIns", "Valor :", 33, 380, 8, .F.)
        THIS.AdicionarRotuloDados(par_oAba, "lbl_4c_LblPctVrs", "(%)", 73, 424, 8, .F.)

        *-- Linha 1: codigo, data, encerramento, empresas, tipo de faturamento
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_Codigo", 5, 13, 75, 21, 6, "")
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_Datas", 87, 13, 80, 21, 0, {})
        par_oAba.txt_4c_Datas.Format = "K"
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_DtFecha", 174, 13, 80, 21, 0, {})
        par_oAba.txt_4c_DtFecha.Format   = "K"
        par_oAba.txt_4c_DtFecha.ReadOnly = .T.
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_EmpD", 261, 13, 31, 21, 3, "")
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_TpFats", 300, 13, 31, 21, 3, "")
        par_oAba.txt_4c_TpFats.Format = "K"
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_EmpRet", 340, 13, 31, 21, 3, "")
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_EmpsDev", 381, 13, 31, 21, 3, "")

        *-- Linha 2: documento (oculto), tabela de variacao, status, nota fiscal
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_Notas", 5, 50, 75, 21, 6, "")
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_TabDes", 87, 50, 80, 21, 10, "")
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_PStatus", 174, 50, 31, 21, 1, "")
        par_oAba.txt_4c_PStatus.Alignment = 2
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_DPStatus", 208, 50, 146, 21, 30, "")
        par_oAba.txt_4c_DPStatus.Format      = "K"
        par_oAba.txt_4c_DPStatus.RightToLeft = .T.
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_Nota", 361, 50, 63, 21, "999999")

        *-- Linha 3: numero da OP e lista de precos
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_NrOps", 5, 85, 75, 21, 6, "")
        par_oAba.txt_4c_NrOps.Format   = "999999"
        par_oAba.txt_4c_NrOps.ReadOnly = .T.
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_LstPrecos", 87, 85, 220, 21, 30, "")
        par_oAba.txt_4c_LstPrecos.Format      = "K"
        par_oAba.txt_4c_LstPrecos.RightToLeft = .T.

        *-- Atendimentos
        par_oAba.AddObject("cnt_4c_Atend", "Container")
        loc_oAtend = par_oAba.cnt_4c_Atend
        WITH loc_oAtend
            .Top         = 62
            .Left        = 316
            .Width       = 103
            .Height      = 56
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        THIS.AdicionarRotuloDados(loc_oAtend, "lbl_4c_LblPedido", "Atendimentos", 13, 7, 8, .F.)
        THIS.AdicionarBotaoDados(loc_oAtend, "cmd_4c_BtnVends", 4, 18, 94, 38, "geral_marcar_26.jpg", ;
            "Selecionar Finalidade da opera" + CHR(231) + CHR(227) + "o para ser usada no relat" + CHR(243) + ;
            "rio de opera" + CHR(231) + CHR(245) + "es.", "Vendedores", .F.)
        loc_oAtend.cmd_4c_BtnVends.PicturePosition = 1
        loc_oAtend.cmd_4c_BtnVends.FontSize        = 7

        *-- Pedido / rastreio / transportadora / chave da nota
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_PedidoWeb", 5, 121, 209, 21, 30, "")
        par_oAba.txt_4c_PedidoWeb.RightToLeft = .T.
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_CDRastreio", 217, 121, 151, 21, 30, "")
        par_oAba.txt_4c_CDRastreio.RightToLeft = .T.
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_IdTransp", 5, 159, 74, 21, 15, "")
        par_oAba.txt_4c_IdTransp.RightToLeft = .T.
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_DIdTransp", 80, 159, 207, 21, 0, "")
        par_oAba.txt_4c_DIdTransp.ReadOnly    = .T.
        par_oAba.txt_4c_DIdTransp.RightToLeft = .T.
        THIS.AdicionarCampoDados(par_oAba, "txt_4c_ChaveNota", 5, 193, 283, 21, 44, "")
        par_oAba.txt_4c_ChaveNota.RightToLeft  = .T.
        par_oAba.txt_4c_ChaveNota.ToolTipText = "Campo Referente a Importa" + CHR(231) + CHR(227) + "o da Chave NFE do XML "
        THIS.AdicionarBotaoDados(par_oAba, "cmd_4c_BtnChaves", 291, 173, 94, 41, "geral_arquivo_26.jpg", ;
            "Informar Chaves de Acesso", "Chaves", .F.)
        par_oAba.cmd_4c_BtnChaves.PicturePosition = 1
        par_oAba.cmd_4c_BtnChaves.FontSize        = 7

        par_oAba.AddObject("chk_4c_CkOperPend", "CheckBox")
        WITH par_oAba.chk_4c_CkOperPend
            .Left        = 5
            .Top         = 218
            .Height      = 15
            .Width       = 95
            .AutoSize    = .T.
            .Alignment   = 0
            .BackStyle   = 0
            .Caption     = "Rel" + CHR(243) + "gio Terceiro"
            .FontName    = "Tahoma"
            .FontSize    = 8
            .ForeColor   = RGB(90, 90, 90)
            .ToolTipText = "Opera" + CHR(231) + CHR(245) + "es Pendentes"
            .Value       = 0
            .Visible     = .T.
        ENDWITH

        *-- Totais
        THIS.AdicionarLinhaDados(par_oAba, "lin_4c_LinTotal", 5, 268, 343)
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_ValServs", 73, 332, 106, 21, "999,999,999.99")
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_ValTos", 73, 355, 106, 21, "999,999,999.99")
        par_oAba.txt_4c_ValServs.Format = "K"
        par_oAba.txt_4c_ValTos.Format   = "K"

        par_oAba.AddObject("cnt_4c_Resumo", "Container")
        loc_oResumo = par_oAba.cnt_4c_Resumo
        WITH loc_oResumo
            .Top           = 335
            .Left          = 184
            .Width         = 174
            .Height        = 134
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH
        THIS.AdicionarRotuloDados(loc_oResumo, "lbl_4c_Label27", "Valor Total", 18, -1, 8, .F.)
        THIS.AdicionarCampoNumerico(loc_oResumo, "txt_4c_Valos", 18, 14, 106, 21, "999,999,999.99")
        THIS.AdicionarRotuloDados(loc_oResumo, "lbl_4c_Label1", "Valor Op. Cr" + CHR(233) + "dito", 18, 43, 8, .F.)
        THIS.AdicionarCampoNumerico(loc_oResumo, "txt_4c_ValNDevs", 18, 58, 106, 21, "999,999,999.99")
        THIS.AdicionarRotuloDados(loc_oResumo, "lbl_4c_Label2", "Valor L" + CHR(237) + "quido", 18, 87, 8, .F.)
        THIS.AdicionarCampoNumerico(loc_oResumo, "txt_4c_Liquidos", 18, 102, 106, 21, "999,999,999.99")
        loc_oResumo.txt_4c_Valos.ReadOnly    = .T.
        loc_oResumo.txt_4c_ValNDevs.ReadOnly = .T.
        loc_oResumo.txt_4c_Liquidos.ReadOnly = .T.

        *-- Campos ocultos (somente leitura no legado)
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_TotPrs", 73, 444, 106, 20, "999,999,999.99")
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_DFpags", 186, 443, 58, 21, "999.99")
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_Descontos", 186, 355, 60, 21, "999.99%")
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_ValDescs", 248, 355, 107, 21, "999,999,999.99")
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_Acrescimos", 186, 399, 60, 21, "999.99%")
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_ValAcres", 248, 399, 107, 21, "999,999,999.99")
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_ValVrs", 73, 400, 106, 20, "999,999,999.99")
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_ValIns", 73, 378, 106, 20, "999,999,999.99")
        THIS.AdicionarCampoNumerico(par_oAba, "txt_4c_PctVrs", 97, 422, 82, 20, "99999.9999")
        par_oAba.txt_4c_TotPrs.ReadOnly    = .T.
        par_oAba.txt_4c_DFpags.ReadOnly    = .T.
        par_oAba.txt_4c_Descontos.ReadOnly = .T.
        par_oAba.txt_4c_ValDescs.ReadOnly  = .T.
        par_oAba.txt_4c_Acrescimos.ReadOnly = .T.
        par_oAba.txt_4c_ValAcres.ReadOnly  = .T.
        par_oAba.txt_4c_ValIns.ReadOnly    = .T.
    ENDPROC

    *===========================================================================
    * ConfigurarBotoesAcaoDados - Confirmar / Cancelar (grupo_salva do legado)
    * Icones do padrao canonico: cadastro_salvar_60 / cadastro_cancelar_60
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesAcaoDados(par_oPagina)
        LOCAL loc_oCnt

        loc_oCnt = par_oPagina.cnt_4c_BotoesAcao
        THIS.AdicionarBotaoDados(loc_oCnt, "cmd_4c_Confirmar", 5, 5, 75, 75, "cadastro_salvar_60.jpg", ;
            "Confirmar", "Confirmar", .T.)
        *-- Desabilitado (Visualizar) o JPG vira quadrado cinza; o framework usa a versao _off
        loc_oCnt.cmd_4c_Confirmar.DisabledPicture = gc_4c_CaminhoIcones + "cadastro_salvar_60_off.bmp"
        THIS.AdicionarBotaoDados(loc_oCnt, "cmd_4c_Cancelar", 80, 5, 75, 75, "cadastro_cancelar_60.jpg", ;
            "Cancelar", "Cancelar", .T.)
    ENDPROC

    *===========================================================================
    * ConfigurarBotoesOperacaoDados - Barra de botoes da Dados (Top 22 do SCX -> 51)
    * Produtos/Nota/Recebimento/Informacoes/Boleto/Documento/Nota Fiscal iniciam
    * ocultos (o legado os liga por configuracao da movimentacao)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesOperacaoDados(par_oPagina)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_BtnItens", 12, 51, 75, 75, "geral_produtos_60.jpg", ;
            "Tela de Itens", "Produtos", .T.)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_NotaFiscal", 87, 51, 75, 75, "geral_nota_60.jpg", ;
            "Dados Fiscais", "Nota Fiscal", .T.)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_Pagto", 162, 51, 75, 75, "geral_calculadora_60.jpg", ;
            "Formas de Pagamento", "Recebimento", .T.)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_Dados", 237, 51, 75, 75, "geral_adicao_60.jpg", ;
            "Complementos da Opera" + CHR(231) + CHR(227) + "o", "Informa" + CHR(231) + CHR(245) + "es", .T.)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_Cotacao", 312, 51, 75, 75, "geral_cambio_60.jpg", ;
            "Edita os Valores de Cota" + CHR(231) + CHR(227) + "o das Moedas", "C" + CHR(226) + "mbio", .T.)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_ImpEtiqueta", 387, 51, 75, 75, "geral_etiqueta_qr_60.jpg", ;
            "Impress" + CHR(227) + "o de Etiquetas", "Etiquetas", .T.)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_Boleto", 462, 51, 75, 75, "geral_boleto_26.jpg", ;
            "Impress" + CHR(227) + "o de Boleto de Opera" + CHR(231) + CHR(227) + "o", "Boleto", .T.)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_Documento", 537, 51, 75, 75, "geral_documento_26.jpg", ;
            "Impress" + CHR(227) + "o de Documentos", "Documento", .T.)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_ImpNota", 612, 51, 75, 75, "geral_nota_26.jpg", ;
            "Impress" + CHR(227) + "o de Nota Fiscal", "Nota Fiscal", .T.)

        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_Bot_Pendentes", 796, 52, 40, 37, "geral_datas_26.jpg", ;
            "Pend" + CHR(234) + "ncias", "", .F.)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_Bot_limite", 796, 85, 40, 37, "geral_chaves_26.jpg", ;
            "Limite de Cr" + CHR(233) + "dito", "", .F.)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_Bot_buscapen", 836, 51, 40, 37, "geral_lupa_26.jpg", ;
            "Buscar Pend" + CHR(234) + "ncias", "", .F.)
        THIS.AdicionarBotaoDados(par_oPagina, "cmd_4c_Bot_buscaNivel", 796, 88, 40, 37, "geral_pendencia_26.jpg", ;
            "Buscar Pend" + CHR(234) + "ncias", "", .F.)

        *-- Shapes decorativos do legado (transparentes, sem borda)
        par_oPagina.AddObject("shp_4c_ShpBtnGs", "Shape")
        WITH par_oPagina.shp_4c_ShpBtnGs
            .Top = 45
            .Left = -1
            .Width = 7
            .Height = 15
            .BackStyle = 0
            .BorderStyle = 0
        ENDWITH
        par_oPagina.AddObject("shp_4c_ShpBtnPs", "Shape")
        WITH par_oPagina.shp_4c_ShpBtnPs
            .Top = 47
            .Left = 456
            .Width = 234
            .Height = 83
            .BackStyle = 0
            .BorderStyle = 0
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarGradesAuxiliares - Grades laterais da Dados (Left 692, Top 20 -> 49)
    * Devolucao (visivel) e Financeiro/MultiSubN/Operacao (ocultas no legado)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarGradesAuxiliares(par_oPagina)
        THIS.AdicionarGradeDados(par_oPagina, "grd_4c_Financ", "cursor_4c_MvcOperacao", "Codigos", ;
            "Opera" + CHR(231) + CHR(227) + "o", "80", 693, 49, 102, 80, "Courier New", 16, .F.)
        THIS.AdicionarGradeDados(par_oPagina, "grd_4c_MultiSubN", "cursor_4c_MvcOperacao", "Codigos", ;
            "* Opera" + CHR(231) + CHR(227) + "o *", "80", 692, 49, 102, 80, "Courier New", 16, .F.)
        THIS.AdicionarGradeDados(par_oPagina, "grd_4c_Operacao", "cursor_4c_MvcOperacao", "Codigos", ;
            "Opera" + CHR(231) + CHR(227) + "o", "80", 692, 49, 102, 80, "Courier New", 16, .F.)
        THIS.AdicionarGradeDados(par_oPagina, "grd_4c_Devol", "cursor_4c_Devol", "Codigos", ;
            "Oper. Cr" + CHR(233) + "dito", "80", 692, 49, 101, 80, "Courier New", 16, .T.)

        par_oPagina.grd_4c_Devol.Column1.InputMask = "9999999999"
        par_oPagina.grd_4c_Devol.Column1.Text1.MaxLength = 8
    ENDPROC

    *===========================================================================
    * ConfigurarPainelProdutos - cntProdLeilao (Top 107 -> 136): grade de itens,
    * botoes de produto e PageFrame "Dados do Produto" / "Precificacao"
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPainelProdutos(par_oPagina)
        LOCAL loc_oCnt, loc_oGrid, loc_oPg1, loc_oPg2, loc_nI

        par_oPagina.AddObject("cnt_4c_ProdLeilao", "Container")
        loc_oCnt = par_oPagina.cnt_4c_ProdLeilao
        WITH loc_oCnt
            .Top           = 136
            .Left          = 434
            .Width         = 617
            .Height        = 473
            .BackStyle     = 0
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- Grade de itens (ordem visual direta; sem ColumnOrder)
        THIS.AdicionarGradeDados(loc_oCnt, "grd_4c_Itens", "cursor_4c_MvcItens", ;
            "Cpros,CodCors,CodTams,Qtds,Pesos,Units,Moedas,Totas,Operacoes", ;
            "Produto|Cor|Tam|Qtd.|Peso|Valor|Moe|Total|Movimenta" + CHR(231) + CHR(227) + "o", ;
            "100,25,25,60,60,80,25,90,115", 5, 8, 609, 193, "Arial", 17, .T.)
        loc_oGrid = loc_oCnt.grd_4c_Itens
        loc_oGrid.ToolTipText = "Grade de Produtos"
        loc_oGrid.Column1.FontUnderline = .T.
        loc_oGrid.Column1.ForeColor     = RGB(0, 0, 255)
        loc_oGrid.Column1.Format        = "K!"
        loc_oGrid.Column1.InputMask     = "!!!!!!!!!!!!!!"
        loc_oGrid.Column4.InputMask     = "999999.999"
        loc_oGrid.Column4.DynamicForeColor = "IIF(cursor_4c_MvcItens.Iconfs, RGB(0,0,255), RGB(0,0,0))"
        loc_oGrid.Column5.InputMask     = "99999.999"
        loc_oGrid.Column6.InputMask     = "9999,999.99"
        loc_oGrid.Column8.InputMask     = "999,999,999.99"
        loc_oGrid.Column8.Alignment     = 3
        loc_oGrid.Column2.ReadOnly      = .T.
        loc_oGrid.Column3.ReadOnly      = .T.
        loc_oGrid.Column7.ReadOnly      = .T.
        loc_oGrid.Column8.ReadOnly      = .T.
        loc_oGrid.Column9.ReadOnly      = .T.

        *-- Moldura dos botoes (borda do legado 231,254,253 -> cinza das labels)
        loc_oCnt.AddObject("shp_4c_Shape1", "Shape")
        WITH loc_oCnt.shp_4c_Shape1
            .Top         = 205
            .Left        = 11
            .Width       = 541
            .Height      = 43
            .BackStyle   = 0
            .BorderColor = RGB(90, 90, 90)
        ENDWITH

        THIS.AdicionarBotaoDados(loc_oCnt, "cmd_4c_BtnCadPro", 13, 211, 105, 35, "geral_produtos_26 .jpg", ;
            "Cadastro de Produtos", "Ca\<dastro de Produtos", .T.)
        THIS.AdicionarBotaoDados(loc_oCnt, "cmd_4c_BtnPBuscas", 117, 211, 105, 35, "cadastro_procurar_26.jpg", ;
            "Procurar Produtos", "Proc\<ura de Produtos", .T.)
        THIS.AdicionarBotaoDados(loc_oCnt, "cmd_4c_BtnAltPrecos", 222, 211, 105, 35, "geral_calculadora_26.jpg", ;
            "Alterar Pre" + CHR(231) + "os", "Al\<tera" + CHR(231) + CHR(227) + "o de Pre" + CHR(231) + "os", .T.)
        THIS.AdicionarBotaoDados(loc_oCnt, "cmd_4c_BtnPApaga", 327, 211, 105, 35, "cadastro_excluir_26.jpg", ;
            "Apagar Produto da Grade", "E\<xclus" + CHR(227) + "o de Produtos", .T.)
        FOR loc_nI = 1 TO 4
            WITH EVALUATE("loc_oCnt." + GETWORDNUM("cmd_4c_BtnCadPro,cmd_4c_BtnPBuscas," + ;
                    "cmd_4c_BtnAltPrecos,cmd_4c_BtnPApaga", loc_nI, ","))
                .PicturePosition = 1
                .Enabled         = .F.
            ENDWITH
        ENDFOR

        *-- PageFrame do produto
        loc_oCnt.AddObject("pgf_4c_Pagina", "PageFrame")
        WITH loc_oCnt.pgf_4c_Pagina
            .PageCount = 2
            .Top       = 213
            .Left      = 8
            .Width     = 618
            .Height    = 264
            .Themes    = .F.
            .Visible   = .T.

            .Page1.Caption   = "Dados do \<Produto"
            .Page1.FontName  = "Tahoma"
            .Page1.FontSize  = 8
            .Page1.BackColor = RGB(255, 255, 255)
            .Page1.ForeColor = RGB(90, 90, 90)

            .Page2.Caption   = "Preci\<fica" + CHR(231) + CHR(227) + "o"
            .Page2.FontName  = "Tahoma"
            .Page2.FontSize  = 8
            .Page2.BackColor = RGB(255, 255, 255)
            .Page2.ForeColor = RGB(90, 90, 90)
        ENDWITH
        loc_oPg1 = loc_oCnt.pgf_4c_Pagina.Page1
        loc_oPg2 = loc_oCnt.pgf_4c_Pagina.Page2

        THIS.ConfigurarPaginaProduto(loc_oPg1)

        THIS.AdicionarGradeDados(loc_oPg2, "grd_4c_Precos", "cursor_4c_Precos", "Lprecos,Tabds,Units,Moedas", ;
            "Lista de Pre" + CHR(231) + "o|Tab.Desconto|Unit" + CHR(225) + "rio|Moe", "210,80,70,30", ;
            61, 15, 416, 166, "Tahoma", 16, .F.)
        loc_oPg2.grd_4c_Precos.ReadOnly = .T.
        loc_oPg2.grd_4c_Precos.Column3.InputMask = "9999,999.99"
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaProduto - Page "Dados do Produto" (coordenadas do SCX)
    * Campos ligados ao cursor da grade (ControlSource do legado: crTpmMvItn)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaProduto(par_oPg)
        LOCAL loc_oReffs

        par_oPg.AddObject("chk_4c_Fwcheckbox1", "CheckBox")
        WITH par_oPg.chk_4c_Fwcheckbox1
            .Left      = 23
            .Top       = 195
            .Width     = 40
            .Height    = 40
            .Style     = 1
            .Picture   = gc_4c_CaminhoIcones + "geral_adicao_26.jpg"
            .Caption   = ""
            .BackColor = RGB(255, 255, 255)
            .Value     = 1
            .Visible   = .T.
        ENDWITH

        THIS.AdicionarMemoDados(par_oPg, "obj_4c_GetDPro3s", 68, 169, 455, 62, "K!")

        par_oPg.AddObject("shp_4c_Shape4", "Shape")
        WITH par_oPg.shp_4c_Shape4
            .Top         = 21
            .Left        = 2
            .Width       = 167
            .Height      = 144
            .BackStyle   = 0
            .BorderWidth = 2
            .Visible     = .T.
        ENDWITH

        par_oPg.AddObject("img_4c_ImgProds", "Image")
        WITH par_oPg.img_4c_ImgProds
            .Stretch     = 1
            .Left        = 4
            .Top         = 23
            .Width       = 163
            .Height      = 140
            .ToolTipText = "Imagem do Produto [Duplo Click Para Zoom]"
            .Visible     = .F.
        ENDWITH

        THIS.AdicionarRotuloDados(par_oPg, "lbl_4c_Label2", "Descri" + CHR(231) + CHR(227) + "o", 173, 4, 8, .F.)
        THIS.AdicionarCampoDados(par_oPg, "txt_4c_DPros", 173, 19, 350, 23, 0, "")
        par_oPg.txt_4c_DPros.Format        = "K!"
        par_oPg.txt_4c_DPros.ControlSource = "cursor_4c_MvcItens.Dpros"
        par_oPg.txt_4c_DPros.ToolTipText   = "Descri" + CHR(231) + CHR(227) + "o do Produto"

        THIS.AdicionarRotuloDados(par_oPg, "lbl_4c_LblObs", "Observa" + CHR(231) + CHR(227) + "o do Produto", 171, 45, 8, .F.)
        THIS.AdicionarMemoDados(par_oPg, "obj_4c_GetObs", 171, 59, 352, 23, "")
        par_oPg.obj_4c_GetObs.ControlSource = "cursor_4c_MvcItens.Obs"
        par_oPg.obj_4c_GetObs.ToolTipText   = "Observa" + CHR(231) + CHR(227) + "o do Produto"

        THIS.AdicionarRotuloDados(par_oPg, "lbl_4c_Label5", "Barra", 171, 83, 8, .F.)
        THIS.AdicionarCampoNumerico(par_oPg, "txt_4c_Barras", 171, 98, 118, 23, "")
        par_oPg.txt_4c_Barras.ReadOnly    = .T.
        par_oPg.txt_4c_Barras.ToolTipText = "C" + CHR(243) + "digo de Barras do Produto"

        THIS.AdicionarRotuloDados(par_oPg, "lbl_4c_LblCodCors", "Cor", 292, 84, 8, .F.)
        THIS.AdicionarCampoDados(par_oPg, "txt_4c_CodCors", 292, 98, 40, 23, 4, "")
        par_oPg.txt_4c_CodCors.ControlSource = "cursor_4c_MvcItens.CodCors"
        par_oPg.txt_4c_CodCors.ToolTipText   = "Cor do Produto"

        THIS.AdicionarRotuloDados(par_oPg, "lbl_4c_LblCodTams", "Tam", 335, 84, 8, .F.)
        THIS.AdicionarCampoDados(par_oPg, "txt_4c_CodTams", 335, 98, 40, 23, 4, "")
        par_oPg.txt_4c_CodTams.ControlSource = "cursor_4c_MvcItens.CodTams"
        par_oPg.txt_4c_CodTams.ToolTipText   = "Tamanho do Produto"

        par_oPg.AddObject("cnt_4c_Reffs", "Container")
        loc_oReffs = par_oPg.cnt_4c_Reffs
        WITH loc_oReffs
            .Top         = 80
            .Left        = 376
            .Width       = 153
            .Height      = 42
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        THIS.AdicionarRotuloDados(loc_oReffs, "lbl_4c_LblReffs", ;
            "Refer" + CHR(234) + "ncia do Fornecedor", 2, 3, 8, .F.)
        THIS.AdicionarCampoDados(loc_oReffs, "txt_4c_Reffs", 2, 18, 147, 23, 0, "")
        loc_oReffs.txt_4c_Reffs.ReadOnly    = .T.
        loc_oReffs.txt_4c_Reffs.ToolTipText = "Refer" + CHR(234) + "ncia do Fornecedor"

        *-- Preco atual (verde, somente leitura) e moeda
        THIS.AdicionarRotuloDados(par_oPg, "lbl_4c_Label1", "Pre" + CHR(231) + "o Atual", 171, 122, 8, .F.)
        THIS.AdicionarCampoNumerico(par_oPg, "txt_4c_PVens", 171, 137, 118, 27, "9999,999.999")
        THIS.AdicionarCampoDados(par_oPg, "txt_4c_MoeVs", 292, 137, 40, 27, 0, "")
        WITH par_oPg.txt_4c_PVens
            .FontBold          = .T.
            .FontSize          = 12
            .ReadOnly          = .T.
            .BackColor         = RGB(217, 254, 207)
            .DisabledBackColor = RGB(217, 254, 207)
            .ToolTipText       = "Pre" + CHR(231) + "o Atual"
        ENDWITH
        WITH par_oPg.txt_4c_MoeVs
            .FontBold          = .T.
            .FontSize          = 12
            .ReadOnly          = .T.
            .BackColor         = RGB(217, 254, 207)
            .DisabledBackColor = RGB(217, 254, 207)
            .ToolTipText       = "Moeda do Pre" + CHR(231) + "o Atual"
        ENDWITH

        *-- Preco minimo / moeda ideal (ocultos no legado)
        THIS.AdicionarRotuloDados(par_oPg, "lbl_4c_LblPVIdeals", "Pre" + CHR(231) + "o M" + CHR(237) + "nimo", 335, 122, 8, .F.)
        THIS.AdicionarCampoNumerico(par_oPg, "txt_4c_PVIdeals", 335, 137, 118, 27, "9999,999.999")
        THIS.AdicionarCampoDados(par_oPg, "txt_4c_Moedas", 456, 137, 40, 27, 0, "")
        par_oPg.txt_4c_PVIdeals.FontBold = .T.
        par_oPg.txt_4c_PVIdeals.FontSize = 12
        par_oPg.txt_4c_PVIdeals.ReadOnly = .T.
        par_oPg.txt_4c_Moedas.FontBold   = .T.
        par_oPg.txt_4c_Moedas.FontSize   = 12
        par_oPg.txt_4c_Moedas.ReadOnly   = .T.

        *-- Descricao completa (right-align legitimo: o SCX declara Width e Alignment)
        par_oPg.AddObject("lbl_4c_Lbldesccpl", "Label")
        WITH par_oPg.lbl_4c_Lbldesccpl
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o : Completa :"
            .Left      = -3
            .Top       = 168
            .Width     = 69
            .Height    = 28
            .AutoSize  = .F.
            .WordWrap  = .T.
            .Alignment = 1
            .BackStyle = 0
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarPainelObservacao - cntObs (Top 114 -> 143): observacao, eventos
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPainelObservacao(par_oPagina)
        LOCAL loc_oCnt, loc_oObs, loc_oEventos

        par_oPagina.AddObject("cnt_4c_Obs", "Container")
        loc_oCnt = par_oPagina.cnt_4c_Obs
        WITH loc_oCnt
            .Top           = 143
            .Left          = 438
            .Width         = 610
            .Height        = 466
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        loc_oCnt.AddObject("cnt_4c_Observacao", "Container")
        loc_oObs = loc_oCnt.cnt_4c_Observacao
        WITH loc_oObs
            .Top         = -11
            .Left        = 5
            .Width       = 620
            .Height      = 477
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        THIS.AdicionarRotuloDados(loc_oObs, "lbl_4c_LblObservas", "Observa" + CHR(231) + CHR(227) + "o :", 13, 23, 8, .T.)
        THIS.AdicionarCampoNumerico(loc_oObs, "txt_4c_CodObs", 92, 19, 32, 22, "999")
        THIS.AdicionarRotuloDados(loc_oObs, "lbl_4c_Label1", "Descri" + CHR(231) + CHR(227) + "o :", 161, 23, 8, .T.)
        THIS.AdicionarCampoDados(loc_oObs, "txt_4c_ObsCabMovs", 230, 19, 363, 22, 40, "")
        loc_oObs.txt_4c_ObsCabMovs.Format      = "K!"
        loc_oObs.txt_4c_ObsCabMovs.FontSize    = 9
        loc_oObs.txt_4c_ObsCabMovs.RightToLeft = .T.
        THIS.AdicionarMemoDados(loc_oObs, "obj_4c_GetDesObs", 2, 46, 591, 300, "")

        *-- Eventos
        loc_oObs.AddObject("cnt_4c_Eventos", "Container")
        loc_oEventos = loc_oObs.cnt_4c_Eventos
        WITH loc_oEventos
            .Top           = 353
            .Left          = 4
            .Width         = 372
            .Height        = 120
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH
        THIS.AdicionarRotuloDados(loc_oEventos, "lbl_4c_Label4", "Eventos", 5, 1, 8, .T.)
        THIS.AdicionarLinhaDados(loc_oEventos, "lin_4c_Line1", 6, 17, 340)
        THIS.AdicionarBotaoDados(loc_oEventos, "cmd_4c_Command1", 290, 24, 45, 45, "geral_selecionar_26.jpg", ;
            "Inserir", "", .F.)
        THIS.AdicionarBotaoDados(loc_oEventos, "cmd_4c_Command2", 290, 68, 45, 45, "cadastro_excluir_26.jpg", ;
            "Excluir", "", .F.)
        loc_oEventos.cmd_4c_Command1.ForeColor = RGB(0, 128, 0)
        loc_oEventos.cmd_4c_Command2.ForeColor = RGB(255, 0, 0)

        THIS.AdicionarGradeDados(loc_oEventos, "grd_4c_Eventos", "cursor_4c_Eventos", "Cods,Descs", ;
            "Evento|Descri" + CHR(231) + CHR(227) + "o", "80,150", 25, 20, 262, 96, "Arial", 20, .T.)
    ENDPROC

    *===========================================================================
    * ConfigurarPainelTef - CntTefTxt: mensagens do TEF/cupom vinculado (oculto)
    * Fica no nivel do form (Left 60, Top 204 do SCX), por cima do PageFrame
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPainelTef()
        LOCAL loc_oCnt

        THIS.AddObject("cnt_4c_TefTxt", "Container")
        loc_oCnt = THIS.cnt_4c_TefTxt
        WITH loc_oCnt
            .Top           = 204
            .Left          = 60
            .Width         = 691
            .Height        = 127
            .SpecialEffect = 0
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .F.
        ENDWITH

        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label1", "Impress" + CHR(227) + "o Cupom Vinculado : ", 4, 5, 10, .T.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label2", "Mensagem Operador : ", 4, 47, 10, .T.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label3", "Mensagem Cliente : ", 4, 84, 10, .T.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_TxtTpTrans", "", 219, 5, 11, .T.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_TxtOper", "", 167, 47, 11, .T.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_TxtCli", "", 154, 84, 11, .T.)

        WITH loc_oCnt.lbl_4c_TxtTpTrans
            .Width    = 405
            .Height   = 22
            .WordWrap = .T.
        ENDWITH
        WITH loc_oCnt.lbl_4c_TxtOper
            .Width    = 458
            .Height   = 20
            .WordWrap = .T.
        ENDWITH
        WITH loc_oCnt.lbl_4c_TxtCli
            .Width    = 470
            .Height   = 20
            .WordWrap = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * AdicionarCampoNumerico - TextBox numerico (Value = 0, alinhado a direita)
    *===========================================================================
    PROTECTED PROCEDURE AdicionarCampoNumerico(par_oPai, par_cNome, par_nLeft, par_nTop, par_nWidth, ;
            par_nHeight, par_cMascara)
        THIS.AdicionarCampoDados(par_oPai, par_cNome, par_nLeft, par_nTop, par_nWidth, par_nHeight, 0, 0)
        WITH EVALUATE("par_oPai." + par_cNome)
            .Alignment = 3
            IF !EMPTY(par_cMascara)
                .InputMask = par_cMascara
            ENDIF
        ENDWITH
    ENDPROC

    *===========================================================================
    * AdicionarMemoDados - EditBox padrao (Tahoma 8, borda plana)
    *===========================================================================
    PROTECTED PROCEDURE AdicionarMemoDados(par_oPai, par_cNome, par_nLeft, par_nTop, par_nWidth, ;
            par_nHeight, par_cFormato)
        par_oPai.AddObject(par_cNome, "EditBox")
        WITH EVALUATE("par_oPai." + par_cNome)
            .Left          = par_nLeft
            .Top           = par_nTop
            .Width         = par_nWidth
            .Height        = par_nHeight
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .Value         = ""
            .Visible       = .T.
            IF !EMPTY(par_cFormato)
                .Format = par_cFormato
            ENDIF
        ENDWITH
    ENDPROC

    *===========================================================================
    * AdicionarGradeDados - Grade ligada a cursor ja existente
    * par_cCampos "a,b,c"; par_cTitulos "A|B|C"; par_cLarguras "10,20,30"
    * Ordem: ColumnCount -> RecordSource -> ControlSource -> Width -> Header (regras #35/#41)
    *===========================================================================
    PROTECTED PROCEDURE AdicionarGradeDados(par_oPai, par_cNome, par_cCursor, par_cCampos, par_cTitulos, ;
            par_cLarguras, par_nLeft, par_nTop, par_nWidth, par_nHeight, par_cFonte, par_nAltCab, par_lVisivel)
        LOCAL loc_oGrid, loc_nCols, loc_nI

        loc_nCols = GETWORDCOUNT(par_cCampos, ",")

        par_oPai.AddObject(par_cNome, "Grid")
        loc_oGrid = EVALUATE("par_oPai." + par_cNome)

        loc_oGrid.ColumnCount      = loc_nCols
        loc_oGrid.RecordSourceType = 1
        loc_oGrid.RecordSource     = par_cCursor

        FOR loc_nI = 1 TO loc_nCols
            WITH EVALUATE("loc_oGrid.Column" + TRANSFORM(loc_nI))
                .ControlSource = par_cCursor + "." + GETWORDNUM(par_cCampos, loc_nI, ",")
                .Width         = VAL(GETWORDNUM(par_cLarguras, loc_nI, ","))
                .Header1.Caption = GETWORDNUM(par_cTitulos, loc_nI, "|")
                .Movable       = .F.
                .FontName      = par_cFonte
                .FontSize      = 8
                .Header1.FontName  = par_cFonte
                .Header1.FontSize  = 8
                .Header1.Alignment = 2
            ENDWITH
        ENDFOR

        WITH loc_oGrid
            .Left          = par_nLeft
            .Top           = par_nTop
            .Width         = par_nWidth
            .Height        = par_nHeight
            .FontName      = par_cFonte
            .FontSize      = 8
            .DeleteMark    = .F.
            .RecordMark    = .F.
            .HeaderHeight  = par_nAltCab
            .RowHeight     = 17
            .ScrollBars    = 2
            .GridLineColor = RGB(238, 238, 238)
            .Visible       = par_lVisivel
        ENDWITH
    ENDPROC

    *===========================================================================
    * VincularClick - Liga o Click a BtnXxxClick quando o metodo existe no form
    *===========================================================================
    PROTECTED PROCEDURE VincularClick(par_oBotao, par_cMetodo)
        IF PEMSTATUS(THIS, par_cMetodo, 5)
            BINDEVENT(par_oBotao, "Click", THIS, par_cMetodo)
        ENDIF
    ENDPROC

    *===========================================================================
    * VincularEventosDados - Botoes da Dados, grades e filtros do produto
    *===========================================================================
    PROTECTED PROCEDURE VincularEventosDados(par_oPagina)
        LOCAL loc_oCnt

        THIS.VincularClick(par_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "BtnSalvarClick")
        THIS.VincularClick(par_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "BtnCancelarClick")

        THIS.VincularClick(par_oPagina.cmd_4c_BtnItens, "BtnItensClick")
        THIS.VincularClick(par_oPagina.cmd_4c_NotaFiscal, "BtnNotaFiscalClick")
        THIS.VincularClick(par_oPagina.cmd_4c_Pagto, "BtnPagtoClick")
        THIS.VincularClick(par_oPagina.cmd_4c_Dados, "BtnDadosClick")
        THIS.VincularClick(par_oPagina.cmd_4c_Cotacao, "BtnCotacaoClick")
        THIS.VincularClick(par_oPagina.cmd_4c_ImpEtiqueta, "BtnEtiquetaClick")
        THIS.VincularClick(par_oPagina.cmd_4c_Boleto, "BtnBoletoClick")
        THIS.VincularClick(par_oPagina.cmd_4c_Documento, "BtnDocumentoClick")
        THIS.VincularClick(par_oPagina.cmd_4c_ImpNota, "BtnImpNotaClick")
        THIS.VincularClick(par_oPagina.cmd_4c_Bot_Pendentes, "BtnPendenciasClick")
        THIS.VincularClick(par_oPagina.cmd_4c_Bot_limite, "BtnLimiteCreditoClick")
        THIS.VincularClick(par_oPagina.cmd_4c_Bot_buscapen, "BtnBuscarPendenciasClick")
        THIS.VincularClick(par_oPagina.cmd_4c_Bot_buscaNivel, "BtnBuscarNivelClick")

        THIS.VincularClick(par_oPagina.pgf_4c_Principal.Page2.cnt_4c_Atend.cmd_4c_BtnVends, "BtnVendedoresClick")
        THIS.VincularClick(par_oPagina.pgf_4c_Principal.Page2.cmd_4c_BtnChaves, "BtnChavesClick")
        THIS.VincularClick(par_oPagina.pgf_4c_Principal.Page3.cmd_4c_Comissao, "BtnComissaoClick")
        THIS.VincularClick(par_oPagina.pgf_4c_Principal.Page3.cmd_4c_BtnTitulos, "BtnTitulosClick")
        THIS.VincularClick(par_oPagina.pgf_4c_Principal.Page3.cmd_4c_BtnImpostos, "BtnImpostosClick")
        THIS.VincularClick(par_oPagina.pgf_4c_Principal.Page3.cmd_4c_BtnArquivos, "BtnArquivosClick")

        loc_oCnt = par_oPagina.cnt_4c_ProdLeilao
        BINDEVENT(loc_oCnt.grd_4c_Itens, "AfterRowColChange", THIS, "GradeItensAfterRowColChange")
        BINDEVENT(loc_oCnt.pgf_4c_Pagina.Page1.img_4c_ImgProds, "DblClick", THIS, "ImgProdsDblClick")
        THIS.VincularClick(loc_oCnt.cmd_4c_BtnCadPro, "BtnCadProdutoClick")
        THIS.VincularClick(loc_oCnt.cmd_4c_BtnAltPrecos, "BtnAltPrecosClick")
        THIS.VincularClick(loc_oCnt.cmd_4c_BtnPApaga, "BtnApagarProdutoClick")
        *-- "Procura de Produtos" abre o lookup de produto (legado: Do Form SigOpBus)
        BINDEVENT(loc_oCnt.cmd_4c_BtnPBuscas, "Click", THIS, "BtnProcurarProdutoClick")

        THIS.VincularClick(par_oPagina.cnt_4c_Obs.cnt_4c_Observacao.cnt_4c_Eventos.cmd_4c_Command1, "BtnInserirEventoClick")
        THIS.VincularClick(par_oPagina.cnt_4c_Obs.cnt_4c_Observacao.cnt_4c_Eventos.cmd_4c_Command2, "BtnExcluirEventoClick")

        *-- Aba Contas: Job, consulta de grupo de vendas e cadastro da conta (Origem/Destino)
        THIS.VincularClick(par_oPagina.pgf_4c_Principal.Page1.cnt_4c_Job.cmd_4c_BtnJob, "BtnJobClick")
        THIS.VincularClick(par_oPagina.pgf_4c_Principal.Page1.cnt_4c_Origem.cmd_4c_Bot_Consulta, "BtnConsultaOrigemClick")
        THIS.VincularClick(par_oPagina.pgf_4c_Principal.Page1.cnt_4c_Destino.cmd_4c_Bot_Consulta, "BtnConsultaDestinoClick")
        THIS.VincularClick(par_oPagina.pgf_4c_Principal.Page1.cnt_4c_Origem.cmd_4c_BtnCadastros, "BtnCadastroOrigemClick")
        THIS.VincularClick(par_oPagina.pgf_4c_Principal.Page1.cnt_4c_Destino.cmd_4c_BtnCadastros, "BtnCadastroDestinoClick")
    ENDPROC

    *===========================================================================
    * VincularLookups - Campos com lookup: F4, duplo clique e validacao ao sair
    * (legado: fwbuscaext no Valid). Cada campo guarda em Tag o AbrirLookupXxx
    *===========================================================================
    PROTECTED PROCEDURE VincularLookups()
        LOCAL loc_oLista, loc_oDados, loc_oContas, loc_oOper, loc_oInfo, loc_oBloco, loc_oObs
        LOCAL loc_oProd, loc_nI
        LOCAL ARRAY loc_aBlocos(5)

        loc_oLista  = THIS.pgf_4c_Paginas.Page1
        loc_oDados  = THIS.pgf_4c_Paginas.Page2
        loc_oContas = loc_oDados.pgf_4c_Principal.Page1
        loc_oOper   = loc_oDados.pgf_4c_Principal.Page2
        loc_oInfo   = loc_oDados.pgf_4c_Principal.Page3
        loc_oObs    = loc_oDados.cnt_4c_Obs.cnt_4c_Observacao
        loc_oProd   = loc_oDados.cnt_4c_ProdLeilao

        *-- Filtro da Lista
        THIS.VincularLookup(loc_oLista.cnt_4c_Filtros.cnt_4c_Periodo.txt_4c_Empresa, "AbrirLookupEmpresaLista")

        *-- Blocos Grupo / Conta / CPF / Nome
        loc_aBlocos(1) = "cnt_4c_Origem"
        loc_aBlocos(2) = "cnt_4c_Destino"
        loc_aBlocos(3) = "cnt_4c_Vendedor"
        loc_aBlocos(4) = "cnt_4c_Responsavel"
        loc_aBlocos(5) = "cnt_4c_CentroCusto"
        FOR loc_nI = 1 TO 5
            loc_oBloco = EVALUATE("loc_oContas." + loc_aBlocos(loc_nI))
            THIS.VincularLookup(loc_oBloco.txt_4c_Grupo, "AbrirLookupGrupo")
            THIS.VincularLookup(loc_oBloco.txt_4c_Conta, "AbrirLookupConta")
            THIS.VincularLookup(loc_oBloco.txt_4c_Cpf, "AbrirLookupCpf")
            THIS.VincularLookup(loc_oBloco.txt_4c_Dconta, "AbrirLookupNomeConta")
        ENDFOR
        THIS.VincularLookup(loc_oContas.cnt_4c_Job.txt_4c__Conta, "AbrirLookupConta")
        THIS.VincularLookup(loc_oContas.cnt_4c_Job.txt_4c_Dconta, "AbrirLookupNomeConta")

        *-- Conserto
        THIS.VincularLookup(loc_oContas.cnt_4c_Conserto.txt_4c_EmpD, "AbrirLookupEmpresa")
        THIS.VincularLookup(loc_oContas.cnt_4c_Conserto.txt_4c_PStatus, "AbrirLookupStatus")
        THIS.VincularLookup(loc_oContas.cnt_4c_Conserto.txt_4c_DPStatus, "AbrirLookupStatus")

        *-- Informacoes de vendas
        THIS.VincularLookup(loc_oContas.cnt_4c_InfVendas.txt_4c_Ocasiao, "AbrirLookupOcasiao")
        THIS.VincularLookup(loc_oContas.cnt_4c_InfVendas.txt_4c_CompPara, "AbrirLookupCompPara")

        *-- Operacional
        THIS.VincularLookup(loc_oOper.txt_4c_TpFats, "AbrirLookupTpFat")
        THIS.VincularLookup(loc_oOper.txt_4c_EmpD, "AbrirLookupEmpresa")
        THIS.VincularLookup(loc_oOper.txt_4c_EmpRet, "AbrirLookupEmpresa")
        THIS.VincularLookup(loc_oOper.txt_4c_EmpsDev, "AbrirLookupEmpresa")
        THIS.VincularLookup(loc_oOper.txt_4c_TabDes, "AbrirLookupTabelaDesconto")
        THIS.VincularLookup(loc_oOper.txt_4c_PStatus, "AbrirLookupStatus")
        THIS.VincularLookup(loc_oOper.txt_4c_DPStatus, "AbrirLookupStatus")
        THIS.VincularLookup(loc_oOper.txt_4c_LstPrecos, "AbrirLookupListaPrecos")
        THIS.VincularLookup(loc_oOper.txt_4c_IdTransp, "AbrirLookupTransportadora")
        THIS.VincularLookup(loc_oOper.grd_4c_Total.Column1.Text1, "AbrirLookupMoeda")
        THIS.VincularLookup(loc_oOper.grd_4c_Mobra.Column1.Text1, "AbrirLookupMoeda")

        *-- Informacoes
        THIS.VincularLookup(loc_oInfo.cnt_4c_FPubl.txt_4c_CodFPubl, "AbrirLookupPublicidade")
        THIS.VincularLookup(loc_oInfo.cnt_4c_FPubl.txt_4c_DesFPubl, "AbrirLookupPublicidade")

        *-- Observacao e eventos
        THIS.VincularLookup(loc_oObs.txt_4c_CodObs, "AbrirLookupObservacao")
        THIS.VincularLookup(loc_oObs.cnt_4c_Eventos.grd_4c_Eventos.Column1.Text1, "AbrirLookupEvento")

        *-- Produto: campos do painel e celulas da grade de itens
        THIS.VincularLookup(loc_oProd.pgf_4c_Pagina.Page1.txt_4c_CodCors, "AbrirLookupCor")
        THIS.VincularLookup(loc_oProd.pgf_4c_Pagina.Page1.txt_4c_CodTams, "AbrirLookupTamanho")
        THIS.VincularLookup(loc_oProd.grd_4c_Itens.Column1.Text1, "AbrirLookupProduto")
        THIS.VincularLookup(loc_oProd.grd_4c_Itens.Column2.Text1, "AbrirLookupCor")
        THIS.VincularLookup(loc_oProd.grd_4c_Itens.Column3.Text1, "AbrirLookupTamanho")

        *-- Segmento na lista de vendedores
        THIS.VincularLookup(loc_oContas.cnt_4c_ListaVendedor.grd_4c_Vendedores.Column3.Text1, "AbrirLookupSegmento")
    ENDPROC

    *===========================================================================
    * VincularLookup - Registra o metodo no Tag do campo e liga os 4 eventos
    * Handlers PUBLIC e com os parametros do evento (regra #3)
    *===========================================================================
    PROTECTED PROCEDURE VincularLookup(par_oCampo, par_cMetodo)
        par_oCampo.Tag = par_cMetodo
        BINDEVENT(par_oCampo, "KeyPress", THIS, "LookupKeyPress")
        BINDEVENT(par_oCampo, "DblClick", THIS, "LookupDblClick")
        BINDEVENT(par_oCampo, "GotFocus", THIS, "LookupGotFocus")
        BINDEVENT(par_oCampo, "LostFocus", THIS, "LookupLostFocus")
    ENDPROC

    *===========================================================================
    * ObterOrigemEvento - Objeto que disparou o evento BINDEVENT corrente
    *===========================================================================
    PROTECTED PROCEDURE ObterOrigemEvento()
        LOCAL loc_oOrigem, loc_oErro
        LOCAL ARRAY loc_aEvento(1)

        loc_oOrigem = .NULL.
        TRY
            IF AEVENTS(loc_aEvento, 0) > 0
                loc_oOrigem = loc_aEvento(1, 1)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "ObterOrigemEvento")
            loc_oOrigem = .NULL.
        ENDTRY

        RETURN loc_oOrigem
    ENDPROC

    PROCEDURE LookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3   && F4
            THIS.DispararLookup(THIS.ObterOrigemEvento(), .T.)
        ENDIF
    ENDPROC

    PROCEDURE LookupDblClick()
        THIS.DispararLookup(THIS.ObterOrigemEvento(), .T.)
    ENDPROC

    *-- Guarda o valor ao entrar: o lookup so abre se o valor MUDOU (Valid do legado)
    PROCEDURE LookupGotFocus()
        LOCAL loc_oOrigem
        loc_oOrigem = THIS.ObterOrigemEvento()
        IF VARTYPE(loc_oOrigem) = "O"
            loc_oOrigem.Comment = ALLTRIM(TRANSFORM(NVL(loc_oOrigem.Value, "")))
        ENDIF
    ENDPROC

    PROCEDURE LookupLostFocus()
        THIS.DispararLookup(THIS.ObterOrigemEvento(), .F.)
    ENDPROC

    *===========================================================================
    * DispararLookup - Chama o AbrirLookupXxx do Tag do campo
    * par_lForcar = .T. (F4/duplo clique) ignora a checagem de valor alterado
    *===========================================================================
    PROCEDURE DispararLookup(par_oCampo, par_lForcar)
        LOCAL loc_cValor

        IF VARTYPE(par_oCampo) = "O" AND !THIS.this_lEmLookup
            IF !EMPTY(par_oCampo.Tag) AND par_oCampo.Enabled AND !par_oCampo.ReadOnly
                loc_cValor = ALLTRIM(TRANSFORM(NVL(par_oCampo.Value, "")))

                IF par_lForcar OR (!EMPTY(loc_cValor) AND loc_cValor != par_oCampo.Comment)
                    THIS.this_oCampoLookup = par_oCampo
                    EVALUATE("THIS." + par_oCampo.Tag + "()")
                    THIS.this_oCampoLookup = .NULL.
                    par_oCampo.Comment = ALLTRIM(TRANSFORM(NVL(par_oCampo.Value, "")))
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * ExecutarBuscaCampo - Motor dos lookups (FormBuscaAuxiliar, modo tabela SQL)
    * Retorna .T. quando o usuario escolheu um registro; o cursor
    * cursor_4c_BuscaLkp fica aberto para o chamador ler (ValorLookup) e fechar.
    * Contrato (regras #36/#37): 1o arg = handle; Show() so se nao achou exato;
    * valor so e atribuido sob this_lSelecionou; tabela vazia nao abre picker
    *===========================================================================
    PROTECTED PROCEDURE ExecutarBuscaCampo(par_oCampo, par_cTabela, par_cCampoCod, par_cCampoDesc, ;
            par_cCampoBusca, par_cTitulo, par_cFiltro, par_nMaxLinhas)
        LOCAL loc_lEscolheu, loc_oBusca, loc_cValor, loc_cCursor, loc_xValor, loc_cTipo, loc_oErro

        loc_lEscolheu = .F.
        loc_cCursor   = "cursor_4c_BuscaLkp"

        IF !THIS.this_lEmLookup AND VARTYPE(par_oCampo) = "O"
            THIS.this_lEmLookup = .T.
            THIS.FecharCursorLookup()

            loc_cValor = ""
            loc_xValor = par_oCampo.Value
            loc_cTipo  = VARTYPE(loc_xValor)
            IF loc_cTipo = "C"
                loc_cValor = ALLTRIM(loc_xValor)
            ENDIF
            IF loc_cTipo = "N"
                IF loc_xValor > 0
                    loc_cValor = ALLTRIM(STR(loc_xValor, 15, 0))
                ENDIF
            ENDIF

            loc_oBusca = .NULL.
            TRY
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, par_cTabela, loc_cCursor, ;
                    par_cCampoBusca, loc_cValor, par_cTitulo, .F., .F., par_cFiltro, par_nMaxLinhas)
            CATCH TO loc_oErro
                MsgErro("Erro ao abrir a busca de " + par_cTitulo + ":" + CHR(13) + loc_oErro.Message, "Lookup")
                loc_oBusca = .NULL.
            ENDTRY

            *-- Show() FORA do TRY (regra #29)
            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro AND USED(loc_cCursor)
                    loc_oBusca.mAddColuna(par_cCampoCod, "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna(par_cCampoDesc, "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF
                loc_lEscolheu = loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
                loc_oBusca.Release()
            ENDIF

            THIS.this_lEmLookup = .F.
        ENDIF

        RETURN loc_lEscolheu
    ENDPROC

    *-- Valor (texto, sem espacos) de uma coluna do registro escolhido no lookup
    PROTECTED PROCEDURE ValorLookup(par_cCampo)
        LOCAL loc_cValor
        loc_cValor = ""
        IF USED("cursor_4c_BuscaLkp")
            loc_cValor = ALLTRIM(TRANSFORM(NVL(EVALUATE("cursor_4c_BuscaLkp." + par_cCampo), "")))
        ENDIF
        RETURN loc_cValor
    ENDPROC

    PROTECTED PROCEDURE FecharCursorLookup()
        IF USED("cursor_4c_BuscaLkp")
            USE IN cursor_4c_BuscaLkp
        ENDIF
    ENDPROC

    *===========================================================================
    * GravarValorLookup - Atribui o codigo escolhido ao campo. Em celula de grade
    * grava tambem no ControlSource da coluna: dentro do Valid o cursor so recebe o
    * valor depois, e o texto digitado sobrescreveria a escolha (regra #46)
    *===========================================================================
    PROTECTED PROCEDURE GravarValorLookup(par_oCampo, par_xValor)
        LOCAL loc_cFonte, loc_cAlias

        par_oCampo.Value = par_xValor

        IF UPPER(par_oCampo.Parent.BaseClass) == "COLUMN"
            loc_cFonte = par_oCampo.Parent.ControlSource
            IF !EMPTY(loc_cFonte) AND AT(".", loc_cFonte) > 0
                loc_cAlias = LEFT(loc_cFonte, AT(".", loc_cFonte) - 1)
                IF USED(loc_cAlias) AND !EOF(loc_cAlias)
                    STORE par_xValor TO (loc_cFonte)
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *-- Atribui valor a um campo irmao (se existir no mesmo container)
    PROTECTED PROCEDURE DefinirValorFilho(par_oPai, par_cNome, par_xValor)
        LOCAL loc_oFilho
        IF PEMSTATUS(par_oPai, par_cNome, 5)
            loc_oFilho = EVALUATE("par_oPai." + par_cNome)
            THIS.GravarValorLookup(loc_oFilho, par_xValor)
        ENDIF
    ENDPROC

    *-- Grava na coluna de um cursor da grade (registro corrente)
    PROTECTED PROCEDURE GravarNoCursor(par_cAliasCampo, par_xValor)
        LOCAL loc_cAlias
        loc_cAlias = LEFT(par_cAliasCampo, AT(".", par_cAliasCampo) - 1)
        IF USED(loc_cAlias) AND !EOF(loc_cAlias)
            STORE par_xValor TO (par_cAliasCampo)
        ENDIF
    ENDPROC

    *===========================================================================
    * LOOKUPS - cada AbrirLookupXxx usa o campo que disparou (this_oCampoLookup)
    * Tabelas/colunas conferidas em docs\schema.sql e no dump do legado (fwbuscaext)
    *===========================================================================

    *-- Empresa do filtro da Lista (SigCdEmp: cemps / razas)
    PROCEDURE AbrirLookupEmpresaLista()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdEmp", "cemps", "razas", "cemps", "Empresa", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("cemps"))
                THIS.this_cEmps = THIS.ValorLookup("cemps")
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Empresa (Emp.D / Emp.R / Emp.D devolucao / Conserto)
    PROCEDURE AbrirLookupEmpresa()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdEmp", "cemps", "razas", "cemps", "Empresa", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("cemps"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Grupo de conta (SigCdGcr: Codigos / Descrs - NAO e SigCdGrp)
    PROCEDURE AbrirLookupGrupo()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdGcr", "Codigos", "Descrs", "Codigos", ;
                    "Grupo de Conta", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("Codigos"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Conta (SigCdCli: Iclis / Rclis) filtrada pelo grupo do mesmo bloco
    PROCEDURE AbrirLookupConta()
        THIS.BuscarContaPor("Iclis")
    ENDPROC

    PROCEDURE AbrirLookupCpf()
        THIS.BuscarContaPor("Cpfs")
    ENDPROC

    *-- Nome: Razaos quando o OptionGroup do bloco esta em "Razao", senao Rclis
    PROCEDURE AbrirLookupNomeConta()
        LOCAL loc_oCampo, loc_cColuna
        loc_oCampo  = THIS.this_oCampoLookup
        loc_cColuna = "Rclis"
        IF VARTYPE(loc_oCampo) = "O"
            IF PEMSTATUS(loc_oCampo.Parent, "opt_4c_OptBusca", 5)
                IF loc_oCampo.Parent.opt_4c_OptBusca.Value = 2
                    loc_cColuna = "Razaos"
                ENDIF
            ENDIF
            THIS.BuscarContaPor(loc_cColuna)
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE BuscarContaPor(par_cColuna)
        LOCAL loc_oCampo, loc_oPai, loc_cFiltro, loc_cGrupo

        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            loc_oPai    = loc_oCampo.Parent
            loc_cFiltro = ""
            IF PEMSTATUS(loc_oPai, "txt_4c_Grupo", 5)
                loc_cGrupo = ALLTRIM(loc_oPai.txt_4c_Grupo.Value)
                IF !EMPTY(loc_cGrupo)
                    loc_cFiltro = "grupos = " + EscaparSQL(loc_cGrupo)
                ENDIF
            ENDIF

            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdCli", "Iclis", "Rclis", par_cColuna, "Conta", loc_cFiltro, 0)
                THIS.DefinirValorFilho(loc_oPai, "txt_4c_Conta", THIS.ValorLookup("Iclis"))
                THIS.DefinirValorFilho(loc_oPai, "txt_4c__Conta", THIS.ValorLookup("Iclis"))
                THIS.DefinirValorFilho(loc_oPai, "txt_4c_Dconta", THIS.ValorLookup("Rclis"))
                THIS.DefinirValorFilho(loc_oPai, "txt_4c_Cpf", THIS.ValorLookup("Cpfs"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Ocasiao (SigCdOcs): o campo guarda a DESCRICAO (legado: crListaRemota.Descs)
    PROCEDURE AbrirLookupOcasiao()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdOcs", "cods", "descs", "descs", "Ocasi" + CHR(227) + "o", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("descs"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Compra Para (SigCdCmp): tambem guarda a descricao
    PROCEDURE AbrirLookupCompPara()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdCmp", "cods", "descs", "descs", "Compra Para", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("descs"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Tipo de faturamento (SigCdTif: Codigos / Descricaos)
    PROCEDURE AbrirLookupTpFat()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdTif", "codigos", "descricaos", "codigos", ;
                    "Tipo de Faturamento", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("codigos"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Status (SigStats: cods / descs), restrito aos status da movimentacao
    PROCEDURE AbrirLookupStatus()
        LOCAL loc_oCampo, loc_oPai, loc_cBusca
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            loc_oPai   = loc_oCampo.Parent
            loc_cBusca = IIF(UPPER(loc_oCampo.Name) == "TXT_4C_DPSTATUS", "descs", "cods")
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigStats", "cods", "descs", loc_cBusca, "Status", ;
                    THIS.FiltroStatusOperacao(), 0)
                THIS.DefinirValorFilho(loc_oPai, "txt_4c_PStatus", THIS.ValorLookup("cods"))
                THIS.DefinirValorFilho(loc_oPai, "txt_4c_DPStatus", THIS.ValorLookup("descs"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Filtro do lookup de status: visiveis e, havendo SigOpsts da movimentacao, so os dela
    PROTECTED PROCEDURE FiltroStatusOperacao()
        LOCAL loc_cFiltro, loc_nResultado

        loc_cFiltro = "chkvisivel = 1"
        IF !EMPTY(THIS.this_cDope)
            loc_nResultado = SQLEXEC(gnConnHandle, "SELECT COUNT(*) AS Qt FROM SigOpsts WHERE Dopes = " + ;
                EscaparSQL(THIS.this_cDope), "cursor_4c_QtStatus")
            IF loc_nResultado > 0 AND USED("cursor_4c_QtStatus")
                IF cursor_4c_QtStatus.Qt > 0
                    loc_cFiltro = loc_cFiltro + " AND cods IN (SELECT Status FROM SigOpsts WHERE Dopes = " + ;
                        EscaparSQL(THIS.this_cDope) + ")"
                ENDIF
            ENDIF
            IF USED("cursor_4c_QtStatus")
                USE IN cursor_4c_QtStatus
            ENDIF
        ENDIF

        RETURN loc_cFiltro
    ENDPROC

    *-- Tabela de variacao (SigOpTdz: codigos / descrs), vigente e habilitada na movimentacao
    PROCEDURE AbrirLookupTabelaDesconto()
        LOCAL loc_oCampo, loc_cFiltro
        loc_oCampo  = THIS.this_oCampoLookup
        loc_cFiltro = "(DtTerms IS NULL OR DtTerms >= GETDATE())"
        IF VARTYPE(loc_oCampo) = "O"
            IF !EMPTY(THIS.this_cDope)
                loc_cFiltro = loc_cFiltro + " AND codigos IN (SELECT Tabds FROM SigOpTdo WHERE Dopes = " + ;
                    EscaparSQL(THIS.this_cDope) + ")"
            ENDIF
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigOpTdz", "codigos", "descrs", "codigos", ;
                    "Cadastro de Tabelas", loc_cFiltro, 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("codigos"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Lista de precos (SigCdLpc: lprecos)
    PROCEDURE AbrirLookupListaPrecos()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdLpc", "lprecos", "fpags", "lprecos", ;
                    "Listas de Pre" + CHR(231) + "o", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("lprecos"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Transportadora e-commerce (SigPrTrp: itras / razaos); o campo guarda itras
    PROCEDURE AbrirLookupTransportadora()
        LOCAL loc_oCampo, loc_oPai
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            loc_oPai = loc_oCampo.Parent
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigPrTrp", "itras", "razaos", "itras", "Transportadora", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("itras"))
                THIS.DefinirValorFilho(loc_oPai, "txt_4c_DIdTransp", THIS.ValorLookup("razaos"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Moeda (SigCdMoe: cmoes / dmoes) - celulas das grades de totais
    PROCEDURE AbrirLookupMoeda()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdMoe", "cmoes", "dmoes", "cmoes", "Moeda", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("cmoes"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Forma de publicidade (SigCdFpb: cods / descs): codigo e descricao no mesmo container
    PROCEDURE AbrirLookupPublicidade()
        LOCAL loc_oCampo, loc_oPai, loc_cBusca
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            loc_oPai   = loc_oCampo.Parent
            loc_cBusca = IIF(UPPER(loc_oCampo.Name) == "TXT_4C_DESFPUBL", "descs", "cods")
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdFpb", "cods", "descs", loc_cBusca, ;
                    "Forma de Publicidade", "", 0)
                THIS.DefinirValorFilho(loc_oPai, "txt_4c_CodFPubl", THIS.ValorLookup("cods"))
                THIS.DefinirValorFilho(loc_oPai, "txt_4c_DesFPubl", THIS.ValorLookup("descs"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Observacao padrao (SigCdObs: Codigos numerico / Descrs; texto em observas)
    PROCEDURE AbrirLookupObservacao()
        LOCAL loc_oCampo, loc_oPai
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            loc_oPai = loc_oCampo.Parent
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdObs", "Codigos", "Descrs", "Codigos", ;
                    "Observa" + CHR(231) + CHR(227) + "o", "", 0)
                THIS.GravarValorLookup(loc_oCampo, VAL(THIS.ValorLookup("Codigos")))
                THIS.DefinirValorFilho(loc_oPai, "obj_4c_GetDesObs", THIS.ValorLookup("observas"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Evento (SigCdEvt: cods / descs) - celula da grade de eventos
    PROCEDURE AbrirLookupEvento()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdEvt", "cods", "descs", "cods", "Evento", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("cods"))
                THIS.GravarNoCursor("cursor_4c_Eventos.Descs", THIS.ValorLookup("descs"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Segmento (SigCdSct: codigos / descs) - celula da lista de vendedores
    PROCEDURE AbrirLookupSegmento()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdSct", "codigos", "descs", "codigos", "Segmento", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("codigos"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Cor (SigCdCor: cods / descs) - campo do painel e celula da grade
    PROCEDURE AbrirLookupCor()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdCor", "cods", "descs", "cods", "Cor", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("cods"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Tamanho (SigCdTam: cods / descs)
    PROCEDURE AbrirLookupTamanho()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdTam", "cods", "descs", "cods", "Tamanho", "", 0)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("cods"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- Produto (SigCdPro: cpros / dpros), limitado a 500 linhas como o fwbuscaext legado
    PROCEDURE AbrirLookupProduto()
        LOCAL loc_oCampo
        loc_oCampo = THIS.this_oCampoLookup
        IF VARTYPE(loc_oCampo) = "O"
            IF THIS.ExecutarBuscaCampo(loc_oCampo, "SigCdPro", "cpros", "dpros", "cpros", "Produto", "", 500)
                THIS.GravarValorLookup(loc_oCampo, THIS.ValorLookup("cpros"))
                THIS.GravarNoCursor("cursor_4c_MvcItens.Dpros", THIS.ValorLookup("dpros"))
            ENDIF
            THIS.FecharCursorLookup()
        ENDIF
    ENDPROC

    *-- "Procura de Produtos": so com o codigo da linha vazio (regra do legado)
    PROCEDURE BtnProcurarProdutoClick()
        LOCAL loc_oCnt, loc_lVazio

        loc_oCnt   = THIS.pgf_4c_Paginas.Page2.cnt_4c_ProdLeilao
        loc_lVazio = .T.
        IF USED("cursor_4c_MvcItens") AND !EOF("cursor_4c_MvcItens")
            loc_lVazio = EMPTY(ALLTRIM(NVL(cursor_4c_MvcItens.Cpros, "")))
        ENDIF

        IF loc_lVazio
            THIS.this_oCampoLookup = loc_oCnt.grd_4c_Itens.Column1.Text1
            THIS.AbrirLookupProduto()
            THIS.this_oCampoLookup = .NULL.
            loc_oCnt.grd_4c_Itens.Refresh()
        ELSE
            MsgInfo("O c" + CHR(243) + "digo do Produto tem que estar vazio para acionar procura!!!", "Aten" + CHR(231) + CHR(227) + "o")
        ENDIF
    ENDPROC

    *===========================================================================
    * ObterMapaCampos - Mapa controle da Dados -> propriedade do BO
    * Formato: "<caminho a partir da Page2>|<propriedade this_ do BO>|<tipo>;..."
    * Tipos: C=char, D=data (BO guarda datetime), N=numerico, L=logico (BO 0/1),
    *        V=char numerico (Notas char(6) <-> controle numerico)
    *===========================================================================
    PROTECTED PROCEDURE ObterMapaCampos()
        LOCAL loc_cOp, loc_cCt, loc_cInf, loc_cObs, loc_cMapa

        loc_cOp  = "pgf_4c_Principal.Page2."
        loc_cCt  = "pgf_4c_Principal.Page1."
        loc_cInf = "pgf_4c_Principal.Page3."
        loc_cObs = "cnt_4c_Obs.cnt_4c_Observacao."

        *-- Aba Operacional
        loc_cMapa = ;
            loc_cOp + "txt_4c_Codigo|cMascnum|C;" + ;
            loc_cOp + "txt_4c_Datas|dDatas|D;" + ;
            loc_cOp + "txt_4c_DtFecha|dDtfechas|D;" + ;
            loc_cOp + "txt_4c_EmpD|cEmpds|C;" + ;
            loc_cOp + "txt_4c_TpFats|cTpfats|C;" + ;
            loc_cOp + "txt_4c_EmpRet|cEmpret|C;" + ;
            loc_cOp + "txt_4c_EmpsDev|cEmpsdev|C;" + ;
            loc_cOp + "txt_4c_Notas|cNotas|C;" + ;
            loc_cOp + "txt_4c_Nota|cNotas|V;" + ;
            loc_cOp + "txt_4c_TabDes|cTabds|C;" + ;
            loc_cOp + "txt_4c_PStatus|cPstatus|C;" + ;
            loc_cOp + "txt_4c_NrOps|nNops|N;" + ;
            loc_cOp + "txt_4c_LstPrecos|cLprecos|C;" + ;
            loc_cOp + "txt_4c_PedidoWeb|cPedidoweb|C;" + ;
            loc_cOp + "txt_4c_CDRastreio|cCdrastreio|C;" + ;
            loc_cOp + "txt_4c_IdTransp|cIdtransp|C;" + ;
            loc_cOp + "txt_4c_ChaveNota|cChavenota|C;" + ;
            loc_cOp + "chk_4c_CkOperPend|nCkoperpend|L;" + ;
            loc_cOp + "txt_4c_ValServs|nValservs|N;" + ;
            loc_cOp + "txt_4c_ValTos|nValos|N;" + ;
            loc_cOp + "cnt_4c_Resumo.txt_4c_Valos|nValos|N;" + ;
            loc_cOp + "cnt_4c_Resumo.txt_4c_ValNDevs|nValndevs|N;" + ;
            loc_cOp + "txt_4c_ValIns|nValinis|N;" + ;
            loc_cOp + "txt_4c_ValVrs|nValvars|N;" + ;
            loc_cOp + "txt_4c_PctVrs|nVars|N;" + ;
            loc_cOp + "txt_4c_Descontos|nDescs|N;" + ;
            loc_cOp + "txt_4c_ValDescs|nValdescs|N;" + ;
            loc_cOp + "txt_4c_Acrescimos|nAcres|N;" + ;
            loc_cOp + "txt_4c_ValAcres|nValacres|N;" + ;
            loc_cOp + "txt_4c_DFpags|nDesc2s|N;"

        *-- Aba Contas
        loc_cMapa = loc_cMapa + ;
            loc_cCt + "cnt_4c_Job.txt_4c__Conta|cJobs|C;" + ;
            loc_cCt + "cnt_4c_Origem.txt_4c_Grupo|cGrupoos|C;" + ;
            loc_cCt + "cnt_4c_Origem.txt_4c_Conta|cContaos|C;" + ;
            loc_cCt + "cnt_4c_Destino.txt_4c_Grupo|cGrupods|C;" + ;
            loc_cCt + "cnt_4c_Destino.txt_4c_Conta|cContads|C;" + ;
            loc_cCt + "cnt_4c_Vendedor.txt_4c_Grupo|cGrvends|C;" + ;
            loc_cCt + "cnt_4c_Vendedor.txt_4c_Conta|cVends|C;" + ;
            loc_cCt + "cnt_4c_Responsavel.txt_4c_Grupo|cGrresps|C;" + ;
            loc_cCt + "cnt_4c_Responsavel.txt_4c_Conta|cResps|C;" + ;
            loc_cCt + "cnt_4c_CentroCusto.txt_4c_Grupo|cGrupoccs|C;" + ;
            loc_cCt + "cnt_4c_CentroCusto.txt_4c_Conta|cContaccs|C;" + ;
            loc_cCt + "cnt_4c_Conserto.txt_4c_EmpD|cEmpds|C;" + ;
            loc_cCt + "cnt_4c_Conserto.txt_4c_PStatus|cPstatus|C;" + ;
            loc_cCt + "cnt_4c_Conserto.txt_4c_Entregas|dPrazoents|D;" + ;
            loc_cCt + "cnt_4c_InfVendas.txt_4c_Ocasiao|cOcasiao|C;" + ;
            loc_cCt + "cnt_4c_InfVendas.txt_4c_DtOcasiao|dDtocasiao|D;" + ;
            loc_cCt + "cnt_4c_InfVendas.txt_4c_CompPara|cComppara|C;" + ;
            loc_cCt + "cnt_4c_InfVendas.txt_4c_DtCompPara|dDtcomppara|D;" + ;
            loc_cCt + "cnt_4c_InfVendas.obj_4c_GetObsOcas|cObsocas|C;"

        *-- Aba Informacoes e painel de observacao
        loc_cMapa = loc_cMapa + ;
            loc_cInf + "cnt_4c_FPubl.txt_4c_CodFPubl|cFpubls|C;" + ;
            loc_cObs + "txt_4c_CodObs|nCodobs|N;" + ;
            loc_cObs + "txt_4c_ObsCabMovs|cObscabmovs|C;" + ;
            loc_cObs + "obj_4c_GetDesObs|cObses|C"

        RETURN loc_cMapa
    ENDPROC

    *===========================================================================
    * LimparCampos - Volta os campos da Dados e as grades auxiliares ao inicial
    *===========================================================================
    PROCEDURE LimparCampos()
        LOCAL loc_oPg2, loc_cMapa, loc_nI, loc_cLinha, loc_cCaminho, loc_cTipo, loc_xPadrao, loc_cCursor

        loc_oPg2  = THIS.pgf_4c_Paginas.Page2
        loc_cMapa = THIS.ObterMapaCampos()

        FOR loc_nI = 1 TO GETWORDCOUNT(loc_cMapa, ";")
            loc_cLinha   = GETWORDNUM(loc_cMapa, loc_nI, ";")
            loc_cCaminho = GETWORDNUM(loc_cLinha, 1, "|")
            loc_cTipo    = GETWORDNUM(loc_cLinha, 3, "|")

            DO CASE
            CASE loc_cTipo == "D"
                loc_xPadrao = {}
            CASE loc_cTipo == "N" OR loc_cTipo == "V"
                loc_xPadrao = 0
            CASE loc_cTipo == "L"
                loc_xPadrao = .F.
            OTHERWISE
                loc_xPadrao = ""
            ENDCASE

            STORE loc_xPadrao TO ("loc_oPg2." + loc_cCaminho + ".Value")
        ENDFOR

        loc_oPg2.pgf_4c_Principal.Page2.cnt_4c_Resumo.txt_4c_Liquidos.Value = 0
        loc_oPg2.pgf_4c_Principal.Page3.cnt_4c_Origem.cbo_4c_CmbRegime.Value = "N"
        loc_oPg2.pgf_4c_Principal.Page3.cnt_4c_Destino.cbo_4c_CmbRegime.Value = "N"
        loc_oPg2.pgf_4c_Principal.Page1.cnt_4c_Origem.opt_4c_OptBusca.Value = 1
        loc_oPg2.pgf_4c_Principal.Page1.cnt_4c_Destino.opt_4c_OptBusca.Value = 1

        *-- Cursores das grades: so ZAP (o cursor ligado ao grid nunca eh recriado)
        FOR loc_nI = 1 TO 8
            loc_cCursor = GETWORDNUM("cursor_4c_MvcItens,cursor_4c_Precos,cursor_4c_Eventos," + ;
                "cursor_4c_MvcOperacao,cursor_4c_TotalMoeda,cursor_4c_Mobra,cursor_4c_Devol," + ;
                "cursor_4c_Vendedores", loc_nI, ",")
            IF USED(loc_cCursor)
                ZAP IN (loc_cCursor)
            ENDIF
        ENDFOR
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere o BO carregado para os campos da Dados
    *===========================================================================
    PROCEDURE BOParaForm()
        LOCAL loc_oPg2, loc_oBO, loc_cMapa, loc_nI, loc_cLinha, loc_cCaminho, loc_cProp, loc_cTipo, loc_xVal

        loc_oPg2  = THIS.pgf_4c_Paginas.Page2
        loc_oBO   = THIS.this_oBusinessObject
        loc_cMapa = THIS.ObterMapaCampos()

        FOR loc_nI = 1 TO GETWORDCOUNT(loc_cMapa, ";")
            loc_cLinha   = GETWORDNUM(loc_cMapa, loc_nI, ";")
            loc_cCaminho = GETWORDNUM(loc_cLinha, 1, "|")
            loc_cProp    = GETWORDNUM(loc_cLinha, 2, "|")
            loc_cTipo    = GETWORDNUM(loc_cLinha, 3, "|")
            loc_xVal     = EVALUATE("loc_oBO.this_" + loc_cProp)

            DO CASE
            CASE loc_cTipo == "D"
                loc_xVal = ConverterParaData(loc_xVal)
                IF EMPTY(loc_xVal)
                    loc_xVal = {}
                ELSE
                    IF YEAR(loc_xVal) <= 1900
                        loc_xVal = {}
                    ENDIF
                ENDIF
            CASE loc_cTipo == "L"
                IF VARTYPE(loc_xVal) != "L"
                    IF VARTYPE(loc_xVal) = "L"
                        loc_xVal = loc_xVal
                    ELSE
                        loc_xVal = (NVL(loc_xVal, 0) = 1)
                    ENDIF
                ENDIF
            CASE loc_cTipo == "V"
                loc_xVal = VAL(ALLTRIM(TRANSFORM(NVL(loc_xVal, ""))))
            CASE loc_cTipo == "N"
                loc_xVal = NVL(loc_xVal, 0)
            OTHERWISE
                loc_xVal = RTRIM(TRANSFORM(NVL(loc_xVal, "")))
            ENDCASE

            STORE loc_xVal TO ("loc_oPg2." + loc_cCaminho + ".Value")
        ENDFOR

        *-- Valor liquido = total da operacao (ramo padrao do Refresh do legado)
        loc_oPg2.pgf_4c_Principal.Page2.cnt_4c_Resumo.txt_4c_Liquidos.Value = NVL(loc_oBO.this_nValos, 0)

        *-- Nome e CPF/CNPJ das contas (o legado busca em SigCdCli ao carregar)
        THIS.CarregarDescricoesContas()

        THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.ActivePage = 1
        THIS.pgf_4c_Paginas.Page2.Refresh()
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere os campos da Dados para o BO (antes de Salvar)
    *===========================================================================
    PROCEDURE FormParaBO()
        LOCAL loc_oPg2, loc_oBO, loc_cMapa, loc_nI, loc_cLinha, loc_cCaminho, loc_cProp, loc_cTipo, loc_xVal

        loc_oPg2  = THIS.pgf_4c_Paginas.Page2
        loc_oBO   = THIS.this_oBusinessObject
        loc_cMapa = THIS.ObterMapaCampos()

        FOR loc_nI = 1 TO GETWORDCOUNT(loc_cMapa, ";")
            loc_cLinha   = GETWORDNUM(loc_cMapa, loc_nI, ";")
            loc_cCaminho = GETWORDNUM(loc_cLinha, 1, "|")
            loc_cProp    = GETWORDNUM(loc_cLinha, 2, "|")
            loc_cTipo    = GETWORDNUM(loc_cLinha, 3, "|")
            loc_xVal     = EVALUATE("loc_oPg2." + loc_cCaminho + ".Value")

            DO CASE
            CASE loc_cTipo == "D"
                IF EMPTY(loc_xVal)
                    loc_xVal = {}
                ELSE
                    loc_xVal = DTOT(ConverterParaData(loc_xVal))
                ENDIF
            CASE loc_cTipo == "L"
                loc_xVal = IIF(loc_xVal, 1, 0)
            CASE loc_cTipo == "V"
                *-- Notas char(6): numerico do controle -> char com zeros a esquerda
                loc_xVal = IIF(NVL(loc_xVal, 0) = 0, "", TRANSFORM(loc_xVal, "@L 999999"))
            CASE loc_cTipo == "N"
                loc_xVal = NVL(loc_xVal, 0)
            OTHERWISE
                loc_xVal = NVL(loc_xVal, "")
            ENDCASE

            STORE loc_xVal TO ("loc_oBO.this_" + loc_cProp)
        ENDFOR
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita os campos editaveis da Dados
    * Campos calculados/somente leitura do legado (When = .F.) ficam sempre
    * desabilitados. Chamar DEPOIS de setar this_cModoAtual.
    *===========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        THIS.HabilitarContainerDados(THIS.pgf_4c_Paginas.Page2, par_lHabilitar)
    ENDPROC

    PROTECTED PROCEDURE HabilitarContainerDados(par_oCnt, par_lHabilitar)
        LOCAL loc_nI, loc_nP, loc_oObj, loc_cBase, loc_cSomenteLeitura

        loc_cSomenteLeitura = "," + ;
            "TXT_4C_CODIGO,TXT_4C_DTFECHA,TXT_4C_DPSTATUS,TXT_4C_DIDTRANSP,TXT_4C_NROPS," + ;
            "TXT_4C_VALSERVS,TXT_4C_VALTOS,TXT_4C_VALOS,TXT_4C_VALNDEVS,TXT_4C_LIQUIDOS," + ;
            "TXT_4C_TOTPRS,TXT_4C_DFPAGS,TXT_4C_DESCONTOS,TXT_4C_VALDESCS,TXT_4C_ACRESCIMOS," + ;
            "TXT_4C_VALACRES,TXT_4C_VALVRS,TXT_4C_VALINS,TXT_4C_PVENS,TXT_4C_BARRAS," + ;
            "TXT_4C_MOEVS,TXT_4C_MOEDAS,TXT_4C_PVIDEALS,TXT_4C_REFFS,TXT_4C_DTCOMPPARA," + ;
            "CBO_4C_CMBREGIME,"

        FOR loc_nI = 1 TO par_oCnt.ControlCount
            loc_oObj  = par_oCnt.Controls(loc_nI)
            loc_cBase = UPPER(loc_oObj.BaseClass)

            DO CASE
            CASE INLIST(loc_cBase, "TEXTBOX", "EDITBOX", "CHECKBOX", "COMBOBOX", "OPTIONGROUP")
                IF ("," + UPPER(loc_oObj.Name) + ",") $ loc_cSomenteLeitura
                    loc_oObj.Enabled = .F.
                ELSE
                    loc_oObj.Enabled = par_lHabilitar
                ENDIF
            CASE loc_cBase == "PAGEFRAME"
                FOR loc_nP = 1 TO loc_oObj.PageCount
                    THIS.HabilitarContainerDados(loc_oObj.Pages(loc_nP), par_lHabilitar)
                ENDFOR
            CASE INLIST(loc_cBase, "CONTAINER", "PAGE")
                THIS.HabilitarContainerDados(loc_oObj, par_lHabilitar)
            ENDCASE
        ENDFOR
    ENDPROC

    *===========================================================================
    * CarregarRegistroSelecionado - Carrega no BO a linha corrente da grade
    * par_lCompleto = .T.: tambem carrega itens e transfere para os campos
    *===========================================================================
    PROTECTED PROCEDURE CarregarRegistroSelecionado(par_lCompleto)
        LOCAL loc_lResultado, loc_lProsseguir, loc_cChave, loc_oBO

        loc_lResultado  = .F.
        loc_lProsseguir = .T.
        loc_oBO         = THIS.this_oBusinessObject
        THIS.FecharSessaoMovimento()

        IF !USED("cursor_4c_MvcDados")
            loc_lProsseguir = .F.
        ELSE
            IF EOF("cursor_4c_MvcDados")
                loc_lProsseguir = .F.
            ENDIF
        ENDIF

        IF !loc_lProsseguir
            MsgAviso("Selecione uma movimenta" + CHR(231) + CHR(227) + "o na grade.", "Aten" + CHR(231) + CHR(227) + "o")
        ELSE
            loc_cChave = ALLTRIM(NVL(cursor_4c_MvcDados.CidChaves, ""))

            IF loc_oBO.CarregarPorCodigo(loc_cChave)
                loc_lResultado = .T.

                IF par_lCompleto
                    THIS.LimparCampos()
                    loc_oBO.CarregarItens(loc_oBO.MontarChaveEmpDopNums( ;
                        loc_oBO.this_cEmps, loc_oBO.this_cDopes, loc_oBO.this_nNumes))
                    THIS.BOParaForm()
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Nova movimentacao (legado: Grupo_Op.Click(1) / INSERIR)
    * Numero do documento eh gerado na gravacao (fGerUniqueKey do legado)
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        LOCAL loc_oErro, loc_oBO, loc_oPg2, loc_lProsseguir

        loc_lProsseguir = .T.
        loc_oBO         = THIS.this_oBusinessObject

        IF EMPTY(THIS.this_cEmps)
            MsgAviso("Preenchimento Obrigat" + CHR(243) + "rio!!!", "Empresa")
            loc_lProsseguir = .F.
        ENDIF

        IF loc_lProsseguir AND EMPTY(THIS.this_cDope)
            MsgAviso("Opera" + CHR(231) + CHR(227) + "o da movimenta" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o informada.", "Aten" + CHR(231) + CHR(227) + "o")
            loc_lProsseguir = .F.
        ENDIF

        IF loc_lProsseguir
            TRY
                loc_oBO.NovoRegistro()
                THIS.FecharSessaoMovimento()
                THIS.LimparCampos()

                loc_oBO.this_cEmps   = THIS.this_cEmps
                loc_oBO.this_cDopes  = THIS.this_cDope
                loc_oBO.this_dDatas  = DATETIME()
                IF TYPE("gc_4c_UsuarioLogado") = "C"
                    loc_oBO.this_cUsuars = LEFT(gc_4c_UsuarioLogado, 10)
                ENDIF

                loc_oPg2 = THIS.pgf_4c_Paginas.Page2
                loc_oPg2.pgf_4c_Principal.Page2.txt_4c_Datas.Value = DATE()

                *-- Linha em branco na grade de itens (legado: Insert Into crTpmMvItn)
                IF USED("cursor_4c_MvcItens")
                    SELECT cursor_4c_MvcItens
                    APPEND BLANK
                    GO TOP IN cursor_4c_MvcItens
                ENDIF

                THIS.this_cModoAtual = "INCLUIR"
                THIS.HabilitarCampos(.T.)
                THIS.AlternarPagina(2)
                loc_oPg2.pgf_4c_Principal.ActivePage = 1
                loc_oPg2.Refresh()

                IF loc_oPg2.pgf_4c_Principal.Page1.cnt_4c_Origem.txt_4c_Grupo.Enabled
                    loc_oPg2.pgf_4c_Principal.Page1.cnt_4c_Origem.txt_4c_Grupo.SetFocus()
                ENDIF
            CATCH TO loc_oErro
                MsgErro("Erro ao incluir:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigmvcab.BtnIncluirClick")
                THIS.this_cModoAtual = "LISTA"
                THIS.AjustarBotoesPorModo()
            ENDTRY
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnAlterarClick - Altera a movimentacao selecionada (legado: ALTERAR)
    *===========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_oErro

        TRY
            IF THIS.CarregarRegistroSelecionado(.T.) AND THIS.ValidarAlteracaoExclusao(3)
                THIS.this_oBusinessObject.EditarRegistro()
                THIS.this_cModoAtual = "ALTERAR"
                THIS.HabilitarCampos(.T.)
                THIS.AlternarPagina(2)
                THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.ActivePage = 1
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao alterar:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigmvcab.BtnAlterarClick")
            THIS.this_cModoAtual = "LISTA"
            THIS.AjustarBotoesPorModo()
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnVisualizarClick - Consulta somente leitura (legado: CONSULTAR)
    * Confirmar fica desabilitado; Cancelar volta para a Lista
    *===========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_oErro

        TRY
            IF THIS.CarregarRegistroSelecionado(.T.)
                THIS.this_cModoAtual = "VISUALIZAR"
                THIS.HabilitarCampos(.F.)
                THIS.AlternarPagina(2)
                THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.ActivePage = 1
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao visualizar:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigmvcab.BtnVisualizarClick")
            THIS.this_cModoAtual = "LISTA"
            THIS.AjustarBotoesPorModo()
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnExcluirClick - Exclui a movimentacao selecionada (legado: EXCLUIR)
    * Confirma, chama BO.Excluir() (PUBLIC; o BO apaga as tabelas filhas numa
    * transacao e reporta a falha) e recarrega a lista
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_oErro, loc_oBO, loc_cDescricao

        loc_oBO = THIS.this_oBusinessObject

        TRY
            IF THIS.CarregarRegistroSelecionado(.F.) AND THIS.ValidarAlteracaoExclusao(4)
                loc_cDescricao = ALLTRIM(loc_oBO.this_cDopes) + " " + ;
                    ALLTRIM(IIF(EMPTY(loc_oBO.this_cMascnum), TRANSFORM(loc_oBO.this_nNumes), loc_oBO.this_cMascnum))

                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o da movimenta" + CHR(231) + CHR(227) + "o " + ;
                        loc_cDescricao + "?", "Excluir")
                    IF loc_oBO.Excluir()
                        MsgInfo("Movimenta" + CHR(231) + CHR(227) + "o exclu" + CHR(237) + "da com sucesso!", "Excluir")
                    ENDIF
                ELSE
                    loc_oBO.LimparDados()
                ENDIF

                THIS.CarregarLista()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigmvcab.BtnExcluirClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - Procura por exemplo (legado: Grupo_Op.Click(5) / PROCURAR)
    * NAO abre picker: limpa a ficha, habilita so os campos de procura, vai para
    * a Dados; o Confirmar executa a procura (msv_procurar) e volta para a Lista
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        LOCAL loc_oErro, loc_lProsseguir

        loc_lProsseguir = .T.

        IF EMPTY(THIS.this_cEmps) OR EMPTY(THIS.this_cDope)
            MsgAviso("Informe a empresa e a opera" + CHR(231) + CHR(227) + "o antes de procurar.", "Aten" + CHR(231) + CHR(227) + "o")
            loc_lProsseguir = .F.
        ENDIF

        IF loc_lProsseguir
            TRY
                THIS.this_oBusinessObject.LimparDados()
                THIS.LimparCampos()
                THIS.this_cModoAtual = "BUSCAR"
                THIS.HabilitarCampos(.F.)
                THIS.HabilitarCamposBusca()
                THIS.AlternarPagina(2)
                THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.ActivePage = 1
                THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.Page2.txt_4c_Codigo.SetFocus()
            CATCH TO loc_oErro
                MsgErro("Erro ao iniciar a procura:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigmvcab.BtnBuscarClick")
                THIS.this_cModoAtual = "LISTA"
                THIS.AjustarBotoesPorModo()
            ENDTRY
        ENDIF
    ENDPROC

    *===========================================================================
    * HabilitarCamposBusca - Campos com When de PROCURAR no legado: Codigo,
    * Documento, e Grupo/Conta/Nome/CPF de Origem e Destino
    *===========================================================================
    PROTECTED PROCEDURE HabilitarCamposBusca()
        LOCAL loc_oPg2, loc_oOper, loc_oContas, loc_nI, loc_oBloco

        loc_oPg2    = THIS.pgf_4c_Paginas.Page2
        loc_oOper   = loc_oPg2.pgf_4c_Principal.Page2
        loc_oContas = loc_oPg2.pgf_4c_Principal.Page1

        loc_oOper.txt_4c_Codigo.Enabled = .T.
        loc_oOper.txt_4c_Notas.Enabled  = .T.

        FOR loc_nI = 1 TO 2
            loc_oBloco = EVALUATE("loc_oContas." + IIF(loc_nI = 1, "cnt_4c_Origem", "cnt_4c_Destino"))
            loc_oBloco.txt_4c_Grupo.Enabled  = .T.
            loc_oBloco.txt_4c_Conta.Enabled  = .T.
            loc_oBloco.txt_4c_Dconta.Enabled = .T.
            loc_oBloco.txt_4c_Cpf.Enabled    = .T.
        ENDFOR
    ENDPROC

    *===========================================================================
    * ExecutarProcura - msv_procurar do legado: Do Case na MESMA ordem de
    * prioridade (Numero, Documento, Origem, Destino); Set Near On posiciona no
    * registro mais proximo. A grade fica no registro e a Lista recarrega nele.
    *===========================================================================
    PROTECTED PROCEDURE ExecutarProcura()
        LOCAL loc_oErro, loc_oOper, loc_oContas, loc_lAchou, loc_nNumero, loc_nRec, loc_nNumes
        LOCAL loc_cCodigo, loc_cNotas, loc_cGrupoO, loc_cContaO, loc_cGrupoD, loc_cContaD, loc_cDigitos

        loc_oOper   = THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.Page2
        loc_oContas = THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.Page1
        loc_lAchou  = .F.
        loc_nNumes  = 0

        TRY
            loc_cCodigo = ALLTRIM(NVL(loc_oOper.txt_4c_Codigo.Value, ""))
            loc_cNotas  = ALLTRIM(NVL(loc_oOper.txt_4c_Notas.Value, ""))
            loc_cGrupoO = ALLTRIM(NVL(loc_oContas.cnt_4c_Origem.txt_4c_Grupo.Value, ""))
            loc_cContaO = ALLTRIM(NVL(loc_oContas.cnt_4c_Origem.txt_4c_Conta.Value, ""))
            loc_cGrupoD = ALLTRIM(NVL(loc_oContas.cnt_4c_Destino.txt_4c_Grupo.Value, ""))
            loc_cContaD = ALLTRIM(NVL(loc_oContas.cnt_4c_Destino.txt_4c_Conta.Value, ""))

            IF USED("cursor_4c_MvcDados")
                SELECT cursor_4c_MvcDados
                SET NEAR ON

                DO CASE
                CASE !EMPTY(loc_cCodigo)
                    *-- fRetornaInt: so os digitos do numero
                    loc_cDigitos = CHRTRAN(loc_cCodigo, CHRTRAN(loc_cCodigo, "0123456789", ""), "")
                    loc_nNumero  = VAL(loc_cDigitos)
                    INDEX ON Numes TAG tg_busca
                    SET ORDER TO TAG tg_busca
                    SEEK loc_nNumero
                    loc_lAchou = .T.

                CASE !EMPTY(loc_cNotas)
                    INDEX ON NVL(Notas, "") TAG tg_busca
                    SET ORDER TO TAG tg_busca
                    SEEK loc_cNotas
                    loc_lAchou = .T.

                CASE !EMPTY(loc_cGrupoO) OR !EMPTY(loc_cContaO)
                    INDEX ON NVL(GrupoOs, "") + NVL(Contaos, "") TAG tg_busca
                    SET ORDER TO TAG tg_busca
                    SEEK PADR(loc_cGrupoO, 10) + loc_cContaO
                    loc_lAchou = .T.

                CASE !EMPTY(loc_cGrupoD)
                    INDEX ON NVL(GrupoDs, "") + NVL(Contads, "") TAG tg_busca
                    SET ORDER TO TAG tg_busca
                    SEEK PADR(loc_cGrupoD, 10) + loc_cContaD
                    loc_lAchou = .T.
                ENDCASE

                SET NEAR OFF

                IF loc_lAchou
                    IF EOF("cursor_4c_MvcDados")
                        GO BOTTOM IN cursor_4c_MvcDados
                    ENDIF
                    loc_nNumes = cursor_4c_MvcDados.Numes
                    loc_nRec   = RECNO("cursor_4c_MvcDados")

                    *-- tag so serve para posicionar: a ordem da grade volta ao SQL
                    SET ORDER TO
                    DELETE TAG tg_busca
                    GO loc_nRec IN cursor_4c_MvcDados
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            SET NEAR OFF
            MsgErro("Erro ao procurar:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigmvcab.ExecutarProcura")
        ENDTRY

        THIS.this_nLocNumes = loc_nNumes
        THIS.LimparCampos()
        THIS.HabilitarCampos(.F.)
        THIS.AlternarPagina(1)
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Confirmar (legado: Grupo_Salva.Salva.Click)
    * BUSCAR executa a procura; VISUALIZAR so volta; INCLUIR/ALTERAR gravam.
    * Numero do documento: fGerUniqueKey(Alltrim(Dopes) + Emps), como no legado;
    * devolvido com fCanUniqueKey se a gravacao falhar. Validacoes FORA do TRY.
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_oErro, loc_oBO, loc_oPg2, loc_lProsseguir, loc_lNovo, loc_nNumes, loc_cChaveNum

        loc_oBO         = THIS.this_oBusinessObject
        loc_oPg2        = THIS.pgf_4c_Paginas.Page2
        loc_lProsseguir = .T.
        loc_lNovo       = (THIS.this_cModoAtual == "INCLUIR")
        loc_nNumes      = 0
        loc_cChaveNum   = ""

        DO CASE
        CASE THIS.this_cModoAtual == "BUSCAR"
            THIS.ExecutarProcura()
            loc_lProsseguir = .F.
        CASE !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            THIS.BtnCancelarClick()
            loc_lProsseguir = .F.
        ENDCASE

        *-- Validacoes antes do TRY
        IF loc_lProsseguir
            IF EMPTY(loc_oPg2.pgf_4c_Principal.Page2.txt_4c_Datas.Value)
                MsgAviso("Data da movimenta" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o informada.", "Obrigat" + CHR(243) + "rio")
                loc_oPg2.pgf_4c_Principal.ActivePage = 2
                loc_oPg2.pgf_4c_Principal.Page2.txt_4c_Datas.SetFocus()
                loc_lProsseguir = .F.
            ENDIF
        ENDIF

        IF loc_lProsseguir
            TRY
                THIS.FormParaBO()

                IF loc_lNovo
                    loc_cChaveNum = ALLTRIM(loc_oBO.this_cDopes) + ALLTRIM(loc_oBO.this_cEmps)
                    loc_nNumes    = fGerUniqueKey(loc_cChaveNum)

                    IF loc_nNumes <= 0
                        MsgAviso("N" + CHR(250) + "mero da movimenta" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lido. " + ;
                            "N" + CHR(227) + "o foi poss" + CHR(237) + "vel gerar o n" + CHR(250) + "mero.", "Aten" + CHR(231) + CHR(227) + "o")
                        loc_lProsseguir = .F.
                    ELSE
                        loc_oBO.this_nNumes      = loc_nNumes
                        loc_oBO.this_cMascnum    = fGerMascara(loc_nNumes)
                        loc_oBO.this_cEmpdopnums = loc_oBO.MontarChaveEmpDopNums( ;
                            loc_oBO.this_cEmps, loc_oBO.this_cDopes, loc_nNumes)
                    ENDIF
                ENDIF

                IF loc_lProsseguir
                    IF loc_oBO.Salvar()
                        THIS.this_nLocNumes = loc_oBO.this_nNumes
                        MsgInfo("Movimenta" + CHR(231) + CHR(227) + "o salva com sucesso!", "Confirmar")
                        THIS.LimparCampos()
                        THIS.HabilitarCampos(.F.)
                        THIS.AlternarPagina(1)
                    ELSE
                        IF loc_lNovo
                            =fCanUniqueKey(loc_nNumes, loc_cChaveNum)
                            loc_oBO.this_nNumes = 0
                        ENDIF
                        IF !loc_oBO.this_lErroExibido
                            MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel gravar a movimenta" + CHR(231) + CHR(227) + "o.", "Confirmar")
                        ENDIF
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                IF loc_lNovo AND loc_nNumes > 0
                    =fCanUniqueKey(loc_nNumes, loc_cChaveNum)
                    loc_oBO.this_nNumes = 0
                ENDIF
                MsgErro("Erro ao salvar:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigmvcab.BtnSalvarClick")
            ENDTRY
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Cancelar (legado: Grupo_Salva.Cancelar.Click)
    * Descarta a edicao e volta para a Lista (AlternarPagina recarrega a grade)
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oErro

        TRY
            THIS.this_oBusinessObject.CancelarEdicao()
            THIS.this_oBusinessObject.LimparDados()
            THIS.LimparCampos()
            THIS.HabilitarCampos(.F.)
            THIS.AlternarPagina(1)
        CATCH TO loc_oErro
            MsgErro("Erro ao cancelar:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigmvcab.BtnCancelarClick")
            THIS.this_cModoAtual = "LISTA"
            THIS.AjustarBotoesPorModo()
        ENDTRY
    ENDPROC

    *===========================================================================
    * CarregarConfigOperacao - crSigCdOpe / crSigOpCdc da operacao (Dopes)
    * Legado: poDataMgr.CursorQuery('SigCdOpe','crSigCdOpe','dopes',_dope) e
    * CursorQuery('SigOpCdc','crSigOpCdc','Dopes',_dope). Nome legado mantido:
    * Formsigmvcom le CrSigCdOpe pelo nome.
    *===========================================================================
    PROCEDURE CarregarConfigOperacao(par_lForcar)
        LOCAL loc_lOk, loc_lForcar, loc_nRes1, loc_nRes2, loc_oErro
        loc_lOk     = .F.
        loc_lForcar = (VARTYPE(par_lForcar) = "L" AND par_lForcar)
        IF !EMPTY(THIS.this_cDope)
            IF !loc_lForcar AND USED("crSigCdOpe") AND USED("crSigOpCdc") AND ;
                    USED("crSigOpCdi") AND USED("crSigOpCdd")
                loc_lOk = .T.
            ELSE
                TRY
                    loc_nRes1 = SQLEXEC(gnConnHandle, "SELECT * FROM SigCdOpe WHERE Dopes = " + ;
                        EscaparSQL(THIS.this_cDope), "crSigCdOpe")
                    loc_nRes2 = SQLEXEC(gnConnHandle, "SELECT * FROM SigOpCdc WHERE Dopes = " + ;
                        EscaparSQL(THIS.this_cDope), "crSigOpCdc")
                    *-- Legado: CursorQuery('SigOpCdi'/'SigOpCdd','crSigOpCdi'/'crSigOpCdd','Dopes',...)
                    IF loc_nRes1 > 0 AND loc_nRes2 > 0
                        loc_nRes1 = SQLEXEC(gnConnHandle, "SELECT * FROM SigOpCdi WHERE Dopes = " + ;
                            EscaparSQL(THIS.this_cDope), "crSigOpCdi")
                        loc_nRes2 = SQLEXEC(gnConnHandle, "SELECT * FROM SigOpCdd WHERE Dopes = " + ;
                            EscaparSQL(THIS.this_cDope), "crSigOpCdd")
                    ENDIF
                    loc_lOk = (loc_nRes1 > 0 AND loc_nRes2 > 0)
                    IF !loc_lOk
                        MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o")
                    ENDIF
                CATCH TO loc_oErro
                    MsgErro(loc_oErro.Message, "Formsigmvcab.CarregarConfigOperacao")
                    loc_lOk = .F.
                ENDTRY
            ENDIF
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *===========================================================================
    * CfgN / CfgC - Le um campo dos cursores de configuracao da operacao
    * (crSigCdOpe/crSigOpCdc/crSigOpCdi/crSigOpCdd). Cursor ausente, EOF, coluna
    * inexistente no banco ou NULL devolvem 0 / "" (bit chega como 1/0).
    *===========================================================================
    PROCEDURE CfgN(par_cCursor, par_cCampo)
        LOCAL loc_xVal
        loc_xVal = 0
        IF USED(par_cCursor) AND !EOF(par_cCursor) AND TYPE(par_cCursor + "." + par_cCampo) != "U"
            loc_xVal = EVALUATE(par_cCursor + "." + par_cCampo)
            DO CASE
            CASE ISNULL(loc_xVal)
                loc_xVal = 0
            CASE VARTYPE(loc_xVal) = "L"
                loc_xVal = IIF(loc_xVal, 1, 0)
            CASE VARTYPE(loc_xVal) = "C"
                loc_xVal = VAL(loc_xVal)
            CASE !INLIST(VARTYPE(loc_xVal), "N", "Y")
                loc_xVal = 0
            ENDCASE
        ENDIF
        RETURN loc_xVal
    ENDPROC

    PROCEDURE CfgC(par_cCursor, par_cCampo)
        LOCAL loc_xVal
        loc_xVal = ""
        IF USED(par_cCursor) AND !EOF(par_cCursor) AND TYPE(par_cCursor + "." + par_cCampo) != "U"
            loc_xVal = NVL(EVALUATE(par_cCursor + "." + par_cCampo), "")
            IF VARTYPE(loc_xVal) != "C"
                loc_xVal = TRANSFORM(loc_xVal)
            ENDIF
        ENDIF
        RETURN loc_xVal
    ENDPROC

    *===========================================================================
    * AplicarConfigOperacao - O que a configuracao da operacao (SigCdOpe,
    * SigOpCdc, SigOpCdi, SigOpCdd) mostra ou esconde na pagina Dados.
    * Transcrito de: Init (bloco With ThisForm.Pagina.Dados), AjustaBotoes,
    * HabilitaJob/AjustaJobs e Grupo_op.Click (grades auxiliares, botoes de
    * pendencia, NrOps/DtFecha/Lista de precos/Notas, Cadastros, Comissao).
    * Chamado em AlternarPagina(2), depois do modo e do HabilitarCampos.
    *===========================================================================
    PROCEDURE AplicarConfigOperacao()
        LOCAL loc_oPg, loc_oCt, loc_oOp, loc_oInf, loc_oObs, loc_oBO, loc_cEsc, loc_cChave
        LOCAL loc_lVer, loc_lEdita, loc_lSub5, loc_nSubNs, loc_nN, loc_lAux, loc_cEmpCod, loc_oErro
        LOCAL loc_lJob, loc_lConserto

        IF EMPTY(THIS.this_cDope) OR !THIS.CarregarConfigOperacao(.F.)
            RETURN .F.
        ENDIF

        loc_oPg  = THIS.pgf_4c_Paginas.Page2
        loc_oCt  = loc_oPg.pgf_4c_Principal.Page1
        loc_oOp  = loc_oPg.pgf_4c_Principal.Page2
        loc_oInf = loc_oPg.pgf_4c_Principal.Page3
        loc_oObs = loc_oPg.cnt_4c_Obs.cnt_4c_Observacao
        loc_oBO  = THIS.this_oBusinessObject

        *-- pcEscolha do legado a partir do modo do migrado
        DO CASE
        CASE THIS.this_cModoAtual == "INCLUIR"
            loc_cEsc = "INSERIR"
        CASE THIS.this_cModoAtual == "ALTERAR"
            loc_cEsc = "ALTERAR"
        CASE THIS.this_cModoAtual == "VISUALIZAR"
            loc_cEsc = "CONSULTAR"
        CASE THIS.this_cModoAtual == "BUSCAR"
            loc_cEsc = "PROCURAR"
        OTHERWISE
            loc_cEsc = ""
        ENDCASE
        loc_lEdita = INLIST(loc_cEsc, "INSERIR", "ALTERAR")
        loc_cChave = ""
        IF loc_cEsc != "INSERIR" AND !EMPTY(loc_oBO.this_cDopes)
            loc_cChave = loc_oBO.MontarChaveEmpDopNums(loc_oBO.this_cEmps, loc_oBO.this_cDopes, loc_oBO.this_nNumes)
        ENDIF

        *-- TxtCaption: Space(5) + EmpDopNums (ou o Caption no INSERIR)
        loc_oPg.lbl_4c_TxtCaption.Caption = SPACE(5) + IIF(EMPTY(loc_cChave), THIS.Caption, loc_cChave)

        TRY
            *------------------------------------------------------------------
            * Barra de botoes (AjustaBotoes + Init)
            *------------------------------------------------------------------
            loc_oPg.cmd_4c_BtnItens.Visible = INLIST(THIS.CfgN("crSigCdOpe", "DigItens"), 1, 3, 4, 5, 6, 7, 8)
            loc_oPg.cmd_4c_Pagto.Visible    = (THIS.CfgN("crSigCdOpe", "Parcs") = 1)
            loc_oPg.cmd_4c_NotaFiscal.Visible = INLIST(THIS.CfgN("crSigCdOpe", "NFiscals"), 1, 2) AND ;
                INLIST(loc_cEsc, "INSERIR", "ALTERAR", "CONSULTAR") OR ;
                (THIS.CfgN("crSigCdOpe", "CupFis") = 3 AND loc_cEsc == "CONSULTAR")
            loc_oPg.cmd_4c_Dados.Visible = (INLIST(THIS.CfgN("crSigCdOpe", "DigObs"), 1, 3) OR ;
                INLIST(THIS.CfgN("crSigCdOpe", "DigDoc"), 1, 3) OR ;
                INLIST(THIS.CfgN("crSigCdOpe", "DtEmis"), 1, 3) OR ;
                INLIST(THIS.CfgN("crSigCdOpe", "DtEntrs"), 1, 4) OR ;
                THIS.CfgN("crSigCdOpe", "DadosNotas") = 1) AND INLIST(loc_cEsc, "INSERIR", "ALTERAR", "CONSULTAR")
            loc_oPg.cmd_4c_Cotacao.Visible = loc_lEdita AND THIS.CfgN("crSigCdOpe", "EdCotas") = 1 AND ;
                fChecaAcesso(PADL(ALLTRIM(THIS.CfgC("crSigCdOpe", "NDopes")), 8, "0"), "COTACAO")
            loc_oPg.cmd_4c_ImpEtiqueta.Visible = (loc_cEsc == "CONSULTAR") AND ;
                (THIS.CfgN("crSigOpCdc", "Ietiqs") = 1 OR INLIST(THIS.CfgN("crSigCdOpe", "CtrlLotes"), 1, 2))

            loc_oPg.cmd_4c_Documento.Visible = .F.
            IF loc_cEsc == "CONSULTAR"
                loc_oPg.cmd_4c_Documento.Visible = INLIST(THIS.CfgN("crSigCdOpe", "Docus"), 1, 3, 4, 5, 6, 7, 8, 9, 10) OR ;
                    THIS.CfgN("crSigOpCdi", "ChkInvs") = 1
            ENDIF

            *-- Nota Fiscal (impressao): precedencia do legado mantida - o ramo
            *-- (Tiponfs <> 4 And Agrupas = 1) fica fora do E com CONSULTAR
            loc_lAux = .F.
            IF loc_cEsc == "CONSULTAR" AND INLIST(THIS.CfgN("crSigCdOpe", "NFiscals"), 1, 2) AND ;
                    THIS.CfgN("crSigCdOpe", "Tiponfs") = 4 AND !EMPTY(loc_cChave)
                IF SQLEXEC(gnConnHandle, "SELECT TOP 1 Series FROM SigMvNfi WHERE EmpDopNums = " + ;
                        EscaparSQL(loc_cChave), "cursor_4c_TmpCfg") > 0 AND RECCOUNT("cursor_4c_TmpCfg") > 0
                    loc_cEmpCod = NVL(cursor_4c_TmpCfg.Series, "")
                    IF SQLEXEC(gnConnHandle, "SELECT EmpCods, ImpNfs FROM SigCdSer WHERE EmpCods IN (" + ;
                            EscaparSQL(PADR(loc_oBO.this_cEmps, 3) + loc_cEmpCod) + ", " + ;
                            EscaparSQL(SPACE(3) + loc_cEmpCod) + ") ORDER BY EmpCods DESC", "cursor_4c_TmpCfg") > 0 ;
                            AND RECCOUNT("cursor_4c_TmpCfg") > 0
                        GO TOP IN cursor_4c_TmpCfg
                        loc_lAux = INLIST(NVL(cursor_4c_TmpCfg.ImpNfs, 0), 1, 3)
                    ENDIF
                ENDIF
            ENDIF
            loc_oPg.cmd_4c_ImpNota.Visible = loc_lAux OR ;
                (THIS.CfgN("crSigCdOpe", "Tiponfs") <> 4 AND THIS.CfgN("crSigCdOpe", "Agrupas") = 1)

            loc_oPg.cmd_4c_Bot_limite.Visible = INLIST(THIS.CfgN("crSigCdOpe", "Democreds"), 1, 3) AND loc_cEsc == "INSERIR"
            loc_oPg.cmd_4c_Bot_limite.Enabled = loc_oPg.cmd_4c_Bot_limite.Visible

            *------------------------------------------------------------------
            * Grades auxiliares e botoes de pendencia (Grupo_op.Click)
            *------------------------------------------------------------------
            loc_nSubNs = THIS.CfgN("crSigCdOpe", "SubNs")
            loc_lSub5  = (loc_nSubNs = 5 AND fChecaAcesso(PADL(ALLTRIM(THIS.CfgC("crSigCdOpe", "NDopes")), 8, "0"), "SUBNIVEL"))
            loc_lAux   = INLIST(THIS.CfgN("crSigCdOpe", "CupFis"), 1, 3) AND loc_cEsc == "INSERIR"

            loc_oPg.grd_4c_Operacao.Visible = (loc_nSubNs = 1 OR (loc_nSubNs = 3 AND !EMPTY(THIS.CfgC("crSigCdOpe", "Nivels")))) AND ;
                loc_cEsc != "PROCURAR" AND !loc_lAux
            loc_oPg.grd_4c_Devol.Visible = THIS.CfgN("crSigCdOpe", "Vendas") = 1 AND ;
                INLIST(THIS.CfgN("crSigCdOpe", "Opcrs"), 1, 3, 6) AND !loc_lAux
            loc_oPg.grd_4c_Financ.Visible = THIS.CfgN("crSigOpCdd", "RcFinas") = 1 AND INLIST(loc_cEsc, "CONSULTAR", "EXCLUIR")
            loc_oPg.grd_4c_MultiSubN.Visible = .F.     && csSigOpCsn (multi subnivel) nao portado
            loc_oPg.cmd_4c_Bot_Pendentes.Visible = (INLIST(loc_nSubNs, 1, 3, 4, 6) OR loc_lSub5) AND ;
                loc_cEsc != "PROCURAR" AND THIS.CfgN("crSigOpCdc", "HabPends") = 0
            loc_oPg.cmd_4c_Bot_buscapen.Visible = (INLIST(loc_nSubNs, 1, 4, 6) OR loc_lSub5) AND ;
                loc_cEsc != "PROCURAR" AND THIS.CfgN("crSigOpCdd", "Otica") = 1
            loc_oPg.cmd_4c_Bot_buscaNivel.Visible = (INLIST(loc_nSubNs, 1, 4, 6) OR loc_lSub5) AND ;
                loc_cEsc != "PROCURAR" AND THIS.CfgN("crSigOpCdd", "ChkMacro") = 1

            *------------------------------------------------------------------
            * Aba Contas
            *------------------------------------------------------------------
            loc_lJob = INLIST(INT(VAL(SUBSTR(THIS.CfgC("crSigOpCdi", "LbltxidCs"), 25, 1))), 1, 3)
            loc_oCt.cnt_4c_Job.Visible = loc_lJob
            loc_oCt.cnt_4c_Job.cmd_4c_BtnJob.Visible = loc_lJob AND ;
                INT(VAL(SUBSTR(THIS.CfgC("crSigOpCdd", "ConfigGers"), 157, 1))) = 1

            loc_oCt.cnt_4c_Origem.Visible  = (THIS.CfgN("crSigCdOpe", "Origems") = 1)
            loc_oCt.cnt_4c_Destino.Visible = (THIS.CfgN("crSigCdOpe", "Destinos") = 1)
            loc_oCt.cnt_4c_Vendedor.Visible = INLIST(THIS.CfgN("crSigCdOpe", "Vendes"), 1, 2, 4, 5)
            loc_lVer = .F.
            IF loc_cEsc == "CONSULTAR" AND USED("cursor_4c_Vendedores")
                SELECT cursor_4c_Vendedores
                COUNT FOR !EMPTY(NVL(Contas, "")) TO loc_nN
                loc_lVer = (loc_nN > 0)
            ENDIF
            loc_oCt.cnt_4c_Vendedor.cmd_4c_Bot_Pendentes.Visible = ;
                INLIST(THIS.CfgN("crSigOpCdc", "InibMVends"), 2, 4, 5, 6, 7) OR loc_lVer
            loc_oCt.cnt_4c_Responsavel.Visible = (INLIST(THIS.CfgN("crSigCdOpe", "Vendes"), 1, 2, 5) AND ;
                INLIST(THIS.CfgN("crSigCdOpe", "ComisDivs"), 3, 5)) OR ;
                INLIST(THIS.CfgN("crSigCdOpe", "ComisDivs"), 1, 4, 6, 7, 8, 9, 10, 11, 12)
            loc_oCt.cnt_4c_CentroCusto.Visible = !EMPTY(THIS.CfgC("crSigOpCdd", "GruposCC"))

            loc_lConserto = (THIS.CfgN("crSigOpCdd", "ConsertoPc") = 1)
            loc_oCt.cnt_4c_Conserto.Visible = loc_lConserto
            loc_oOp.Enabled  = !loc_lConserto
            loc_oInf.Enabled = !loc_lConserto

            loc_oCt.cnt_4c_Origem.cmd_4c_Bot_Consulta.Visible  = INLIST(THIS.CfgN("crSigCdOpe", "ConGVends"), 1, 3)
            loc_oCt.cnt_4c_Destino.cmd_4c_Bot_Consulta.Visible = INLIST(THIS.CfgN("crSigCdOpe", "ConGVends"), 2, 3)
            loc_lAux = INLIST(loc_cEsc, "INSERIR", "ALTERAR", "CONSULTAR") AND THIS.CfgN("crSigCdOpe", "CadCliAuts") != 1
            loc_oCt.cnt_4c_Origem.cmd_4c_BtnCadastros.Visible  = loc_lAux AND THIS.CfgN("crSigCdOpe", "CadClis") = 1
            loc_oCt.cnt_4c_Destino.cmd_4c_BtnCadastros.Visible = loc_lAux AND THIS.CfgN("crSigCdOpe", "CadClis") = 2
            loc_oCt.cnt_4c_InfVendas.Visible = (THIS.CfgN("crSigOpCdi", "ChkInfVnd") = 1)

            *-- Grupo/conta fixos pela operacao (so faz sentido editando)
            IF loc_lEdita
                loc_oCt.cnt_4c_Origem.txt_4c_Grupo.Enabled   = THIS.CfgN("crSigCdOpe", "FixGOrigs") = 0
                loc_oCt.cnt_4c_Origem.txt_4c_Conta.Enabled   = THIS.CfgN("crSigCdOpe", "FixCOrigs") = 0
                loc_oCt.cnt_4c_Origem.txt_4c_Cpf.Enabled     = THIS.CfgN("crSigCdOpe", "FixCOrigs") = 0 AND ;
                    THIS.CfgN("crSigOpCdi", "OrBlqCpf") != 1
                loc_oCt.cnt_4c_Origem.txt_4c_Dconta.Enabled  = THIS.CfgN("crSigCdOpe", "FixCOrigs") = 0
                loc_oCt.cnt_4c_Destino.txt_4c_Grupo.Enabled  = THIS.CfgN("crSigCdOpe", "FixGDests") = 0
                loc_oCt.cnt_4c_Destino.txt_4c_Conta.Enabled  = THIS.CfgN("crSigCdOpe", "FixCDests") = 0
                loc_oCt.cnt_4c_Destino.txt_4c_Cpf.Enabled    = THIS.CfgN("crSigCdOpe", "FixCDests") = 0 AND ;
                    THIS.CfgN("crSigOpCdi", "DsBlqCpf") != 1
                loc_oCt.cnt_4c_Destino.txt_4c_Dconta.Enabled = THIS.CfgN("crSigCdOpe", "FixCDests") = 0
                loc_oCt.cnt_4c_Vendedor.txt_4c_Grupo.Enabled = THIS.CfgN("crSigCdOpe", "FixGVends") = 0
                loc_lAux = (TYPE("crSigOpCdi.AltVd1s") = "N" AND THIS.CfgN("crSigOpCdi", "AltVd1s") = 0)
                loc_oCt.cnt_4c_Vendedor.txt_4c_Conta.Enabled  = loc_lAux
                loc_oCt.cnt_4c_Vendedor.txt_4c_Cpf.Enabled    = loc_lAux
                loc_oCt.cnt_4c_Vendedor.txt_4c_Dconta.Enabled = loc_lAux
                loc_oCt.cnt_4c_Responsavel.txt_4c_Grupo.Enabled = THIS.CfgN("crSigCdOpe", "FixGVen2s") = 0
            ENDIF
            THIS.AjustarGruposContas()

            *------------------------------------------------------------------
            * Aba Operacional (bloco do Init + Grupo_op.Click)
            *------------------------------------------------------------------
            loc_lAux = (INT(VAL(SUBSTR(THIS.CfgC("crSigOpCdi", "LbltxidCs"), 16, 1))) = 3)
            loc_oOp.txt_4c_PStatus.Visible  = loc_lAux
            loc_oOp.lbl_4c_Label1.Visible   = loc_lAux
            loc_oOp.txt_4c_DPStatus.Visible = loc_lAux

            loc_lAux = INLIST(THIS.CfgN("crSigCdOpe", "PedClis"), 1, 3)
            loc_oOp.txt_4c_PedidoWeb.Visible = loc_lAux
            loc_oOp.lbl_4c_LblPedido.Visible = loc_lAux
            loc_oOp.lbl_4c_Label2.Visible    = loc_lAux
            loc_oOp.txt_4c_IdTransp.Visible  = loc_lAux
            loc_oOp.txt_4c_DIdTransp.Visible = loc_lAux

            loc_lAux = INLIST(THIS.CfgN("crSigOpCdi", "InfCodRast"), 1, 3)
            loc_oOp.txt_4c_CDRastreio.Visible    = loc_lAux
            loc_oOp.lbl_4c_LblCDRastreio.Visible = loc_lAux

            loc_lAux = fChecaAcesso(PADL(ALLTRIM(THIS.CfgC("crSigCdOpe", "NDopes")), 8, "0"), "CARREGACAD")
            loc_oOp.txt_4c_ChaveNota.Visible    = loc_lAux
            loc_oOp.lbl_4c_LblChaveNota.Visible = loc_lAux
            loc_oOp.cmd_4c_BtnChaves.Visible    = loc_lAux

            *-- Variacao
            loc_lAux = (THIS.CfgN("crSigCdOpe", "Vars") = 1 AND (THIS.CfgN("crSigCdOpe", "Parcs") = 2 OR ;
                THIS.CfgN("crSigOpCdc", "VarPads") <> 0)) OR THIS.CfgN("crSigCdOpe", "ParAutos") = 6
            loc_oOp.txt_4c_ValIns.Visible    = loc_lAux
            loc_oOp.lbl_4c_LblValIns.Visible = loc_lAux
            loc_oOp.txt_4c_PctVrs.Visible    = loc_lAux
            loc_oOp.lbl_4c_LblPctVrs.Visible = loc_lAux
            loc_oOp.txt_4c_ValVrs.Visible    = loc_lAux
            loc_oOp.lbl_4c_LblValVrs.Visible = loc_lAux

            *-- Empresa destino / retirada / devolucao
            loc_lAux = INLIST(THIS.CfgN("crSigCdOpe", "Transs"), 1, 4)
            loc_oOp.txt_4c_EmpD.Visible    = loc_lAux
            loc_oOp.lbl_4c_LblEmpD.Visible = loc_lAux
            loc_lAux = INLIST(THIS.CfgN("crSigOpCdi", "InfEmpRet"), 1, 3)
            loc_oOp.txt_4c_EmpRet.Visible    = loc_lAux
            loc_oOp.lbl_4c_LblEmpRet.Visible = loc_lAux
            loc_lAux = (THIS.CfgN("crSigOpCdi", "EmpSubVend") = 1)
            loc_oOp.txt_4c_EmpsDev.Visible    = loc_lAux
            loc_oOp.lbl_4c_LblEmpsDev.Visible = loc_lAux

            *-- Sempre ocultos no legado: desconto F.Pagto, desconto, acrescimo, Vfpag
            STORE .F. TO loc_oOp.txt_4c_DFpags.Visible, loc_oOp.lbl_4c_LblDFpags.Visible, ;
                loc_oOp.txt_4c_Descontos.Visible, loc_oOp.lbl_4c_LblDescontos.Visible, ;
                loc_oOp.txt_4c_ValDescs.Visible, loc_oOp.txt_4c_Acrescimos.Visible, ;
                loc_oOp.lbl_4c_LblAcrescimos.Visible, loc_oOp.txt_4c_ValAcres.Visible, ;
                loc_oOp.txt_4c_TotPrs.Visible, loc_oOp.lbl_4c_LblTotPrs.Visible

            loc_lAux = (THIS.CfgN("crSigOpCdi", "ChkOperPen") = 1)
            loc_oOp.lbl_4c_Lbl_nota.Visible   = loc_lAux
            loc_oOp.txt_4c_Nota.Visible       = loc_lAux
            loc_oOp.chk_4c_CkOperPend.Visible = loc_lAux

            loc_lAux = (THIS.CfgN("crSigCdOpe", "HabServs") = 1)
            loc_oOp.lbl_4c_LblValServs.Visible = loc_lAux
            loc_oOp.txt_4c_ValServs.Visible    = loc_lAux

            loc_oOp.cnt_4c_Resumo.Visible = THIS.CfgN("crSigCdOpe", "Vendas") = 1 AND ;
                INLIST(THIS.CfgN("crSigCdOpe", "Opcrs"), 1, 3, 6)

            loc_lAux = INLIST(THIS.CfgN("crSigCdOpe", "TabDescs"), 1, 2, 4, 5, 6)
            loc_oOp.txt_4c_TabDes.Visible    = loc_lAux
            loc_oOp.lbl_4c_LblTabDes.Visible = loc_lAux

            loc_lAux = INLIST(THIS.CfgN("crSigCdOpe", "EdTpFats"), 1, 3)
            loc_oOp.txt_4c_TpFats.Visible    = loc_lAux
            loc_oOp.lbl_4c_LblTpFats.Visible = loc_lAux

            *-- Atendimentos: so na operacao padrao dos parametros (crSigCdPam.Dopes)
            loc_lAux = .F.
            IF SQLEXEC(gnConnHandle, "SELECT TOP 1 Dopes FROM SigCdPam", "cursor_4c_MvcPam") > 0 AND ;
                    RECCOUNT("cursor_4c_MvcPam") > 0
                loc_lAux = (ALLTRIM(THIS.CfgC("crSigCdOpe", "Dopes")) == ALLTRIM(NVL(cursor_4c_MvcPam.Dopes, "")))
            ENDIF
            loc_oOp.cnt_4c_Atend.Visible = loc_lAux

            loc_lAux = INLIST(THIS.CfgN("crSigCdOpe", "ValPres"), 1, 3)
            loc_oOp.grd_4c_Total.Visible   = loc_lAux AND THIS.CfgN("crSigCdOpe", "CalcMos") != 1
            loc_oOp.grd_4c_Mobra.Visible   = loc_lAux AND THIS.CfgN("crSigCdOpe", "CalcMos") = 1
            loc_oOp.lbl_4c_LblTotal.Visible = loc_lAux
            loc_oOp.lin_4c_LinTotal.Visible = loc_lAux

            *-- No OP / Encerramento (globaliza ou servicos)
            loc_lAux = INLIST(THIS.CfgN("crSigCdOpe", "Globalizas"), 1, 2) OR ;
                INLIST(THIS.CfgN("crSigCdOpe", "Servicos"), 1, 2) AND loc_cEsc != "INSERIR"
            loc_oOp.txt_4c_NrOps.Visible     = loc_lAux
            loc_oOp.lbl_4c_LblNrOps.Visible  = loc_lAux
            loc_oOp.txt_4c_DtFecha.Visible   = loc_lAux
            loc_oOp.lbl_4c_LblDtFecha.Visible = loc_lAux

            loc_lAux = THIS.CfgN("crSigCdOpe", "PrecoPs") = 1 AND ;
                INLIST(THIS.CfgN("crSigCdOpe", "LPrecos"), 1, 2, 4, 5) AND THIS.CfgN("crSigOpCdc", "HablPrecs") = 0
            loc_oOp.txt_4c_LstPrecos.Visible    = loc_lAux
            loc_oOp.lbl_4c_LblLstPrecos.Visible = loc_lAux

            *-- Campo Documento so para Procurar
            loc_oOp.txt_4c_Notas.Visible    = (loc_cEsc == "PROCURAR")
            loc_oOp.lbl_4c_LblNotas.Visible = (loc_cEsc == "PROCURAR")

            *------------------------------------------------------------------
            * Aba Informacoes
            *------------------------------------------------------------------
            loc_oInf.cnt_4c_Origem.Visible  = loc_oCt.cnt_4c_Origem.Visible
            loc_oInf.cnt_4c_Destino.Visible = loc_oCt.cnt_4c_Destino.Visible
            loc_oInf.cnt_4c_FPubl.Visible   = INLIST(THIS.CfgN("crSigCdOpe", "FPubl"), 1, 3)

            loc_lVer = .F.
            IF INLIST(loc_cEsc, "CONSULTAR", "EXCLUIR") AND !EMPTY(loc_cChave) AND ;
                    INT(VAL(SUBSTR(THIS.CfgC("crSigOpCdi", "LbltxidCs"), 24, 1))) = 1
                IF SQLEXEC(gnConnHandle, "SELECT TOP 1 Titulos FROM SigMvCcr WHERE EmpDopNums = " + ;
                        EscaparSQL(loc_cChave) + " AND Opers = " + ;
                        EscaparSQL(IIF(THIS.CfgN("crSigCdOpe", "Opers") = 1, "C", "D")), "cursor_4c_TmpCfg") > 0
                    loc_lVer = (RECCOUNT("cursor_4c_TmpCfg") > 0)
                ENDIF
            ENDIF
            loc_oInf.cmd_4c_BtnTitulos.Visible = loc_lVer
            loc_oInf.cmd_4c_BtnImpostos.Visible = INT(VAL(SUBSTR(THIS.CfgC("crSigOpCdi", "LbltxidCs"), 27, 1))) > 1 AND ;
                loc_oPg.cmd_4c_BtnItens.Visible AND loc_oPg.cmd_4c_NotaFiscal.Visible AND ;
                !INLIST(loc_cEsc, "INSERIR", "PROCURAR")
            IF !loc_oInf.cmd_4c_BtnTitulos.Visible
                loc_oInf.cmd_4c_BtnImpostos.Left = loc_oInf.cmd_4c_BtnTitulos.Left
            ENDIF
            loc_oInf.cmd_4c_BtnArquivos.Visible = INT(VAL(SUBSTR(THIS.CfgC("crSigOpCdd", "ConfigGers"), 194, 1))) = 1 AND ;
                INLIST(loc_cEsc, "ALTERAR", "EXCLUIR", "CONSULTAR")
            *-- Comissao: some com CComis = 2, exceto Edita Comissao = C.Custo
            loc_oInf.cmd_4c_Comissao.Visible = !(THIS.CfgN("crSigCdOpe", "CComis") = 2 AND ;
                !INLIST(THIS.CfgN("crSigCdOpe", "EdComis"), 3, 4))

            *------------------------------------------------------------------
            * Lado direito (MontaDireita): grade de leilao/produtos so com
            * vendedores de leilao ou macro; senao o painel de observacao
            * (ChecaVendedores do leilao nao portado)
            *------------------------------------------------------------------
            loc_lAux = (THIS.CfgN("crSigOpCdc", "InibMVends") = 7 OR THIS.CfgN("crSigOpCdd", "ChkMacro") = 1)
            loc_oPg.cnt_4c_ProdLeilao.Visible = loc_lAux
            loc_oPg.cnt_4c_Obs.Visible = !loc_lAux AND loc_oPg.cmd_4c_Dados.Visible AND ;
                INT(VAL(SUBSTR(THIS.CfgC("crSigOpCdi", "LbltxidCs"), 28, 1))) = 1

            *------------------------------------------------------------------
            * Eventos (painel de observacao)
            *------------------------------------------------------------------
            loc_lAux = INLIST(THIS.CfgN("crSigOpCdd", "Eventos"), 1, 3)
            loc_oObs.cnt_4c_Eventos.Visible = loc_lAux
            loc_oObs.obj_4c_GetDesObs.Height = IIF(loc_lAux, 300, 425)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                "Formsigmvcab.AplicarConfigOperacao")
        ENDTRY

        IF USED("cursor_4c_TmpCfg")
            USE IN cursor_4c_TmpCfg
        ENDIF
        RETURN .T.
    ENDPROC

    *===========================================================================
    * CarregarDescricoesContas - Nome (Rclis) e CPF/CNPJ (Cpfs) das contas
    * (Grupo_op.Click do legado: Select Iclis, Rclis, Cpfs From SigCdCli ...)
    *===========================================================================
    PROCEDURE CarregarDescricoesContas()
        LOCAL loc_oCt, loc_oBO
        loc_oCt = THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.Page1
        loc_oBO = THIS.this_oBusinessObject
        THIS.PreencherConta(loc_oCt.cnt_4c_Origem, loc_oBO.this_cContaos, .T.)
        THIS.PreencherConta(loc_oCt.cnt_4c_Destino, loc_oBO.this_cContads, .T.)
        THIS.PreencherConta(loc_oCt.cnt_4c_CentroCusto, loc_oBO.this_cContaccs, .T.)
        THIS.PreencherConta(loc_oCt.cnt_4c_Vendedor, loc_oBO.this_cVends, .T.)
        THIS.PreencherConta(loc_oCt.cnt_4c_Responsavel, loc_oBO.this_cResps, .T.)
        THIS.PreencherConta(loc_oCt.cnt_4c_Job, loc_oBO.this_cJobs, .F.)
    ENDPROC

    PROCEDURE PreencherConta(par_oCnt, par_cConta, par_lCpf)
        LOCAL loc_cNome, loc_cCpf
        STORE "" TO loc_cNome, loc_cCpf
        IF !EMPTY(NVL(par_cConta, ""))
            IF SQLEXEC(gnConnHandle, "SELECT Rclis, Cpfs FROM SigCdCli WHERE Iclis = " + ;
                    EscaparSQL(par_cConta), "cursor_4c_TmpCfg") > 0 AND RECCOUNT("cursor_4c_TmpCfg") > 0
                loc_cNome = RTRIM(NVL(cursor_4c_TmpCfg.Rclis, ""))
                loc_cCpf  = RTRIM(NVL(cursor_4c_TmpCfg.Cpfs, ""))
            ENDIF
            IF USED("cursor_4c_TmpCfg")
                USE IN cursor_4c_TmpCfg
            ENDIF
        ENDIF
        par_oCnt.txt_4c_Dconta.Value = loc_cNome
        IF par_lCpf
            par_oCnt.txt_4c_Cpf.Value = loc_cCpf
        ENDIF
    ENDPROC

    *-- Legado: .Boleto.Visible = Inlist(crSigOpCdc.VenBols,1,3) And pcEscolha = 'CONSULTAR'
    PROCEDURE AjustarBotaoBoleto()
        LOCAL loc_lVer
        loc_lVer = .F.
        IF THIS.this_cModoAtual == "VISUALIZAR"
            IF THIS.CarregarConfigOperacao(.F.)
                IF !EOF("crSigOpCdc")
                    loc_lVer = INLIST(NVL(crSigOpCdc.VenBols, 0), 1, 3)
                ENDIF
            ENDIF
        ENDIF
        THIS.pgf_4c_Paginas.Page2.cmd_4c_Boleto.Visible = loc_lVer
    ENDPROC

    *-- Legado pagina.dados.Boleto.Click
    PROCEDURE BtnBoletoClick()
        LOCAL loc_oBO, loc_nVenBols, loc_nEtiBols
        loc_oBO = THIS.this_oBusinessObject
        IF THIS.CarregarConfigOperacao(.T.)
            IF !EOF("crSigOpCdc")
                loc_nVenBols = NVL(crSigOpCdc.VenBols, 0)
                loc_nEtiBols = NVL(crSigOpCdc.EtiBols, 0)
                IF loc_nVenBols = 1
                    *-- Legado: ThisForm.ImpBol() - ainda nao portado
                    MsgAviso("Impress" + CHR(227) + "o de boleto (ImpBol) ainda n" + CHR(227) + ;
                        "o migrada.", "Boleto")
                ENDIF
                IF loc_nVenBols = 3
                    THIS.AbrirBoletoZebra(loc_oBO.this_cEmps, loc_oBO.this_cDopes, loc_oBO.this_nNumes)
                ENDIF
                IF loc_nEtiBols = 1
                    *-- Legado: ThisForm.mEtiqCons() - ainda nao portado
                    MsgAviso("Etiqueta de boleto (mEtiqCons) ainda n" + CHR(227) + ;
                        "o migrada.", "Boleto")
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *-- Legado: Do Form SigReBol With TprMvCab.Emps, TprMvCab.Dopes, TprMvCab.Numes
    PROCEDURE AbrirBoletoZebra(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_oTela, loc_oErro
        loc_oTela = .NULL.
        TRY
            loc_oTela = CREATEOBJECT("Formsigrebol", par_cEmps, par_cDopes, par_nNumes)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Abrir Formsigrebol")
            loc_oTela = .NULL.
        ENDTRY
        IF VARTYPE(loc_oTela) = "O"
            loc_oTela.Show()
        ENDIF
        loc_oTela = .NULL.
    ENDPROC

    *-- FigJpgs (SigCdPro, text base64) - mesma decodificacao do AfterRowColChange legado
    PROCEDURE DecodificarFiguraProduto(par_cFig)
        RETURN STRCONV(STRTRAN(STRTRAN(STRTRAN(par_cFig, "data:image/png;base64,", ""), ;
            "data:image/jpeg;base64,", ""), "data:image/jpg;base64,", ""), 14)
    ENDPROC

    *-- Detalhe da linha corrente (sem filtro de coluna - regra #46)
    PROCEDURE GradeItensAfterRowColChange(par_nColIndex)
        THIS.AtualizarImagemProduto()
    ENDPROC

    *-- Legado AfterRowColChange: imagem do produto quando crSigCdOpe.Imagems=1 e Confes<>1
    PROCEDURE AtualizarImagemProduto()
        LOCAL loc_oImg, loc_cCpros, loc_cArquivo, loc_cFoto, loc_nRes, loc_lMostrar, loc_oErro
        loc_oImg     = THIS.pgf_4c_Paginas.Page2.cnt_4c_ProdLeilao.pgf_4c_Pagina.Page1.img_4c_ImgProds
        loc_lMostrar = .F.
        loc_cCpros   = ""
        loc_cArquivo = SYS(2023) + "\" + go_4c_Sistema.Sys2015Tmp + "SigOpPro.jpg"
        loc_oImg.Visible = .F.
        loc_oImg.Picture = ""
        TRY
            IF USED("cursor_4c_MvcItens")
                IF !EOF("cursor_4c_MvcItens")
                    loc_cCpros = NVL(cursor_4c_MvcItens.Cpros, "")
                ENDIF
            ENDIF
            IF !EMPTY(loc_cCpros) AND THIS.CarregarConfigOperacao(.F.)
                IF !EOF("crSigCdOpe")
                    IF NVL(crSigCdOpe.Imagems, 0) = 1 AND NVL(crSigCdOpe.Confes, 0) <> 1
                        loc_nRes = SQLEXEC(gnConnHandle, "SELECT FigJpgs FROM SigCdPro WHERE Cpros = " + ;
                            EscaparSQL(loc_cCpros), "cursor_4c_FigPro")
                        IF loc_nRes > 0 AND RECCOUNT("cursor_4c_FigPro") > 0
                            IF !EMPTY(NVL(cursor_4c_FigPro.FigJpgs, ""))
                                loc_cFoto = THIS.DecodificarFiguraProduto(cursor_4c_FigPro.FigJpgs)
                                IF STRTOFILE(loc_cFoto, loc_cArquivo) > 0
                                    CLEAR RESOURCES (loc_cArquivo)
                                    loc_lMostrar = .T.
                                ENDIF
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formsigmvcab.AtualizarImagemProduto")
            loc_lMostrar = .F.
        ENDTRY
        IF USED("cursor_4c_FigPro")
            USE IN cursor_4c_FigPro
        ENDIF
        IF loc_lMostrar
            loc_oImg.Picture = loc_cArquivo
            loc_oImg.Visible = .T.
        ENDIF
    ENDPROC

    *-- Legado imgProds.DblClick: Do Form SigOpZom
    PROCEDURE ImgProdsDblClick()
        LOCAL loc_cCpros, loc_cArquivo, loc_cTexto, loc_cFoto, loc_nRes, loc_lAbrir, loc_oZoom, loc_oErro
        loc_lAbrir   = .F.
        loc_cCpros   = ""
        loc_cTexto   = ""
        loc_oZoom    = .NULL.
        loc_cArquivo = SYS(2023) + "\" + go_4c_Sistema.Sys2015Tmp + SYS(2015) + ".jpg"
        IF USED("cursor_4c_MvcItens")
            IF !EOF("cursor_4c_MvcItens")
                loc_cCpros = NVL(cursor_4c_MvcItens.Cpros, "")
            ENDIF
        ENDIF
        IF !EMPTY(loc_cCpros)
            TRY
                loc_nRes = SQLEXEC(gnConnHandle, "SELECT Cpros, Dpros, FigJpgs FROM SigCdPro WHERE Cpros = " + ;
                    EscaparSQL(loc_cCpros), "cursor_4c_ZoomPro")
                IF loc_nRes > 0 AND RECCOUNT("cursor_4c_ZoomPro") > 0
                    IF !EMPTY(NVL(cursor_4c_ZoomPro.FigJpgs, ""))
                        loc_cFoto = THIS.DecodificarFiguraProduto(cursor_4c_ZoomPro.FigJpgs)
                        IF STRTOFILE(loc_cFoto, loc_cArquivo) > 0 AND FILE(loc_cArquivo)
                            loc_cTexto = "Produto : " + NVL(cursor_4c_ZoomPro.Cpros, "") + " - " + ;
                                NVL(cursor_4c_ZoomPro.Dpros, "")
                            loc_lAbrir = .T.
                        ENDIF
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formsigmvcab.ImgProdsDblClick")
                loc_lAbrir = .F.
            ENDTRY
            IF USED("cursor_4c_ZoomPro")
                USE IN cursor_4c_ZoomPro
            ENDIF
        ENDIF
        IF loc_lAbrir
            TRY
                loc_oZoom = CREATEOBJECT("Formsigopzom", loc_cArquivo, loc_cTexto, " ")
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Abrir Formsigopzom")
                loc_oZoom = .NULL.
            ENDTRY
            IF VARTYPE(loc_oZoom) = "O"
                loc_oZoom.Show()
            ENDIF
            loc_oZoom = .NULL.
            IF FILE(loc_cArquivo)
                DELETE FILE (loc_cArquivo)
            ENDIF
        ENDIF
    ENDPROC

    *-- Legado Comissao.Click -> ThisForm.Comissao(). Portado so o CONSULTAR com
    *-- CComis/ComCargs = 1 (le SigCdCmm); calculo fCalcularComissao nao existe ainda
    PROCEDURE BtnComissaoClick()
        LOCAL loc_oBO, loc_cChave, loc_nRes, loc_oCom, loc_oErro, loc_lAbrir, loc_lOk
        loc_oBO    = THIS.this_oBusinessObject
        loc_lAbrir = .F.
        loc_lOk    = .F.
        loc_oCom   = .NULL.
        IF THIS.CarregarConfigOperacao(.T.)
            IF !EOF("crSigCdOpe")
                loc_lOk = .T.
            ENDIF
        ENDIF
        IF loc_lOk
            DO CASE
                CASE NVL(crSigCdOpe.CComis, 0) = 1 OR NVL(crSigCdOpe.ComCargs, 0) = 1
                    IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
                        MsgAviso("C" + CHR(225) + "lculo de comiss" + CHR(227) + "o (fCalcularComissao) ainda n" + ;
                            CHR(227) + "o migrado.", "Comiss" + CHR(227) + "o")
                    ELSE
                        loc_cChave = loc_oBO.MontarChaveEmpDopNums(loc_oBO.this_cEmps, loc_oBO.this_cDopes, ;
                            loc_oBO.this_nNumes)
                        TRY
                            loc_nRes = SQLEXEC(gnConnHandle, "SELECT *, CAST('' AS char(10)) AS GruCads, " + ;
                                "0 AS CtFils, CAST('' AS char(50)) AS rclis FROM SigCdCmm WHERE EmpDopNums = " + ;
                                EscaparSQL(loc_cChave), "CrTmpComis")
                            IF loc_nRes < 1
                                MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o")
                            ELSE
                                SELECT CrTmpComis
                                GO TOP
                                loc_lAbrir = (!EOF("CrTmpComis") OR NVL(crSigCdOpe.EdComis, 0) = 1)
                            ENDIF
                        CATCH TO loc_oErro
                            MsgErro(loc_oErro.Message, "Formsigmvcab.BtnComissaoClick")
                            loc_lAbrir = .F.
                        ENDTRY
                    ENDIF
                CASE INLIST(NVL(crSigCdOpe.EdComis, 0), 3, 4, 5)
                    MsgAviso("Comiss" + CHR(227) + "o desta opera" + CHR(231) + CHR(227) + "o (EdComis " + ;
                        TRANSFORM(crSigCdOpe.EdComis) + ") ainda n" + CHR(227) + "o migrada.", "Comiss" + CHR(227) + "o")
            ENDCASE
        ENDIF
        IF loc_lAbrir
            SELECT CrTmpComis
            TRY
                loc_oCom = CREATEOBJECT("Formsigmvcom", .F., THIS)
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Abrir Formsigmvcom")
                loc_oCom = .NULL.
            ENDTRY
            IF VARTYPE(loc_oCom) = "O"
                loc_oCom.Show()
            ENDIF
            loc_oCom = .NULL.
        ENDIF
        IF USED("CrTmpComis")
            USE IN CrTmpComis
        ENDIF
    ENDPROC

    *===========================================================================
    * SESSAO DO MOVIMENTO - cursores que as telas filhas (SigOpPro, SigOpPag,
    * SigOpFis, SigOpInf) leem e gravam na datasession desta ficha.
    * Legado: criacursor + carga do registro no Grupo_Op.Click (TprMvCab,
    * crTpmMvItn, xPar, crSigMvNfi, TmpOperacao, CrSigCdEmp). A ficha migrada
    * guarda o cabecalho no BO; antes de abrir uma filha o BO eh copiado para
    * TprMvCab e, na volta, TprMvCab volta para o BO e para a tela.
    *===========================================================================
    PROCEDURE ObterEscolhaLegado()
        LOCAL loc_cEsc
        DO CASE
            CASE THIS.this_cModoAtual == "INCLUIR"
                loc_cEsc = "INSERIR"
            CASE THIS.this_cModoAtual == "ALTERAR"
                loc_cEsc = "ALTERAR"
            CASE THIS.this_cModoAtual == "BUSCAR"
                loc_cEsc = "PROCURAR"
            OTHERWISE
                loc_cEsc = "CONSULTAR"
        ENDCASE
        RETURN loc_cEsc
    ENDPROC

    PROCEDURE FecharSessaoMovimento()
        LOCAL loc_nI, loc_cCursor
        FOR loc_nI = 1 TO 7
            loc_cCursor = GETWORDNUM("TprMvCab,crTpmMvItn,xPar,crSigMvNfi,TmpOperacao,CrSigCdEmp,cursor_4c_SesTmp", loc_nI, ",")
            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF
        ENDFOR
        THIS.this_cChaveSessao = ""
    ENDPROC

    *-- Monta (ou reaproveita) os cursores da sessao para o registro corrente
    PROCEDURE PrepararSessaoMovimento()
        LOCAL loc_lOk, loc_oBO, loc_cChave, loc_cSessao, loc_oErro, loc_lNovo, loc_cWhere

        loc_lOk   = .F.
        loc_oBO   = THIS.this_oBusinessObject
        THIS.pcEscolha = THIS.ObterEscolhaLegado()
        loc_lNovo = (THIS.this_cModoAtual == "INCLUIR")

        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            THIS.FormParaBO()
        ENDIF

        loc_cChave  = loc_oBO.MontarChaveEmpDopNums(loc_oBO.this_cEmps, loc_oBO.this_cDopes, NVL(loc_oBO.this_nNumes, 0))
        loc_cSessao = THIS.this_cModoAtual + "|" + loc_cChave

        TRY
            IF !(THIS.this_cChaveSessao == loc_cSessao) OR !USED("TprMvCab")
                THIS.FecharSessaoMovimento()
                loc_cWhere = IIF(loc_lNovo, " WHERE 0 = 1", " WHERE EmpDopNums = " + EscaparSQL(loc_cChave))

                *-- TprMvCab (criacursor: colunas extras do legado)
                THIS.SessaoSql("SELECT * FROM SigMvCab" + loc_cWhere)
                SELECT *, 000.00 AS vCompensa2, 000000000.00 AS vlFretes, 000000000.00 AS VarTots, .F. AS LibCsgs, ;
                    000000000.00 AS VlrFrts, 000000000.00 AS VlrDacs, 0000.000000 AS AliqMed ;
                    FROM cursor_4c_SesTmp INTO CURSOR TprMvCab READWRITE
                IF RECCOUNT("TprMvCab") = 0
                    APPEND BLANK IN TprMvCab
                ELSE
                    IF TYPE("TprMvCab.vCompensas") != "U"
                        REPLACE vCompensa2 WITH NVL(TprMvCab.vCompensas, 0) IN TprMvCab
                    ENDIF
                ENDIF
                GO TOP IN TprMvCab

                *-- crTpmMvItn (criacursor)
                THIS.SessaoSql("SELECT * FROM SigMvItn" + loc_cWhere + IIF(loc_lNovo, "", " ORDER BY Citens"))
                SELECT *, .F. AS cProIns, 000000.000 AS Qtdabaixar, SPACE(40) AS Reffs, ;
                    0 AS SubnObrigs, .F. AS ImpCupFis, .F. AS Marcas, 00000.000 AS APesos, ;
                    .F. AS BlqAlts, SPACE(30) AS lPrecos, ;
                    SPACE(10) AS GrupoEts, SPACE(10) AS ContaEts, CTOD("") AS PrzEnts, 00000000.00 AS ValFrts, ;
                    00000000.00 AS DespAces, 00000000.00 AS ValSegs, .F. AS AltImpost, 0000000000 AS LocalEnts, ;
                    SPACE(10) AS ContaEs, .F. AS Desmembs, 00000.000 AS MtCubs, ;
                    "   " AS AbrevAs, 000000000.00 AS ValCars, .F. AS LibCsgs, SPACE(10) AS UsuLibQMin, ;
                    .F. AS ChkAbrevs, SPACE(10) AS CfoSub, .F. AS CarCompos, .F. AS CadProd, ;
                    SPACE(10) AS UsuLibSal, .F. AS EtiqOk, 00 AS TpTroca, SPACE(4) AS Codcors, ;
                    SPACE(4) AS Codtams, .F. AS Checado, 000000000.00 AS CustoCmvs, ;
                    0000000000 AS OldcItens, .F. AS ckIncentivo ;
                    FROM cursor_4c_SesTmp INTO CURSOR crTpmMvItn READWRITE
                SELECT crTpmMvItn
                INDEX ON CItens TAG CItens
                INDEX ON Cpros TAG CPros
                SET ORDER TO
                GO TOP

                *-- crSigMvNfi
                THIS.SessaoSql("SELECT * FROM SigMvNfi" + loc_cWhere)
                SELECT * FROM cursor_4c_SesTmp INTO CURSOR crSigMvNfi READWRITE
                GO TOP IN crSigMvNfi

                *-- xPar (criacursor + carga: VPags/Valocurs zerados, nDias = vencimento - emissao)
                THIS.SessaoSql("SELECT * FROM SigMvPar" + loc_cWhere + IIF(loc_lNovo, "", " ORDER BY Vencs, FPags"))
                SELECT *, 0000000000 AS nDias, 000000 AS nChaves, " " AS Infos, 0 AS Acumulas, ;
                    Valos AS Totccs, 0000.000 AS pDescs, 0000000000.00 AS bcds, .F. AS BloqItens, 0000000.000 AS Encargos ;
                    FROM cursor_4c_SesTmp INTO CURSOR xPar READWRITE
                SELECT xPar
                REPLACE ALL VPags WITH 0, Valocurs WITH 0
                SCAN
                    REPLACE nDias WITH MAX(0, NVL(TTOD(xPar.Vencs) - ;
                        IIF(!EOF("crSigMvNfi") AND !EMPTY(NVL(crSigMvNfi.Emis, {})), TTOD(crSigMvNfi.Emis), TTOD(TprMvCab.Datas)), 0)) IN xPar
                ENDSCAN
                INDEX ON Vencs TAG Vencs
                INDEX ON FPags TAG FPags
                SET ORDER TO
                GO TOP

                *-- TmpOperacao (estrutura do legado; subniveis de SigMvPec com Codigos)
                CREATE CURSOR TmpOperacao (Emps C(3), Dopes C(20), Numes N(6), Codigos N(10), EmpSubns C(3), Porcs N(5,1), ;
                    Notas C(6), Valos N(12,2), ValoBxs N(12,2), OldValoBxs N(12,2), CMoes C(3), ;
                    Cotas N(12,5), Ecfs C(7), ChkSubn L, ChkBxParcs L, VlFretes N(12,2), ValInis N(12,2), ;
                    Validado L, Series C(3), Nemps C(40), Saida L, DespAces N(12,2), VlLibOpes N(12,2))
                IF !loc_lNovo
                    THIS.SessaoSql("SELECT Emps, Dopes, Numes, Codigos, EmpSubns, ValoBxs FROM SigMvPec" + loc_cWhere + ;
                        " AND ISNULL(Codigos, 0) <> 0")
                    SELECT cursor_4c_SesTmp
                    SCAN
                        INSERT INTO TmpOperacao (Emps, Dopes, Numes, Codigos, EmpSubns, ValoBxs) VALUES ;
                            (NVL(cursor_4c_SesTmp.Emps, ""), NVL(cursor_4c_SesTmp.Dopes, ""), NVL(cursor_4c_SesTmp.Numes, 0), ;
                            NVL(cursor_4c_SesTmp.Codigos, 0), NVL(cursor_4c_SesTmp.EmpSubns, ""), NVL(cursor_4c_SesTmp.ValoBxs, 0))
                    ENDSCAN
                ENDIF
                IF RECCOUNT("TmpOperacao") = 0
                    INSERT INTO TmpOperacao (Emps, Dopes, Numes) VALUES (loc_oBO.this_cEmps, loc_oBO.this_cDopes, NVL(loc_oBO.this_nNumes, 0))
                ENDIF
                GO TOP IN TmpOperacao

                THIS.this_cChaveSessao = loc_cSessao
            ENDIF

            *-- o que foi digitado na ficha vai para TprMvCab (ControlSource do legado)
            IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
                THIS.CopiarBOParaCabecalho()
            ENDIF

            *-- CrSigCdEmp: empresa destino (legado) ou a propria
            THIS.SessaoSql("SELECT * FROM SigCdEmp WHERE Cemps = " + ;
                EscaparSQL(IIF(EMPTY(NVL(TprMvCab.Empds, "")), TprMvCab.Emps, TprMvCab.Empds)))
            SELECT * FROM cursor_4c_SesTmp INTO CURSOR CrSigCdEmp READWRITE
            USE IN cursor_4c_SesTmp
            SELECT TprMvCab
            loc_lOk = THIS.CarregarConfigOperacao()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigmvcab.PrepararSessaoMovimento")
            loc_lOk = .F.
        ENDTRY

        RETURN loc_lOk
    ENDPROC

    *-- SQLEXEC para cursor_4c_SesTmp; erro vira exception (tratada pelo chamador)
    PROCEDURE SessaoSql(par_cSQL)
        IF SQLEXEC(gnConnHandle, par_cSQL, "cursor_4c_SesTmp") < 1
            ERROR "Falha na Conex" + CHR(227) + "o: " + CapturarErroSQL()
        ENDIF
    ENDPROC

    *-- BO -> TprMvCab: cada coluna recebe a property this_<tipo><coluna> do BO
    PROCEDURE CopiarBOParaCabecalho()
        LOCAL loc_oBO, loc_nI, loc_cCampo, loc_cTipo, loc_nP, loc_cProp, loc_xVal
        loc_oBO = THIS.this_oBusinessObject
        FOR loc_nI = 1 TO FCOUNT("TprMvCab")
            loc_cCampo = FIELD(loc_nI, "TprMvCab")
            loc_cTipo  = TYPE("TprMvCab." + loc_cCampo)
            FOR loc_nP = 1 TO 6
                loc_cProp = "this_" + SUBSTR("cnldtm", loc_nP, 1) + loc_cCampo
                IF PEMSTATUS(loc_oBO, loc_cProp, 5)
                    loc_xVal = EVALUATE("loc_oBO." + loc_cProp)
                    DO CASE
                        CASE ISNULL(loc_xVal)
                            loc_xVal = .NULL.
                        CASE loc_cTipo = "T" AND VARTYPE(loc_xVal) = "D"
                            loc_xVal = IIF(EMPTY(loc_xVal), .NULL., DTOT(loc_xVal))
                        CASE loc_cTipo = "D" AND VARTYPE(loc_xVal) = "T"
                            loc_xVal = TTOD(loc_xVal)
                        CASE loc_cTipo = "N" AND VARTYPE(loc_xVal) = "L"
                            loc_xVal = IIF(loc_xVal, 1, 0)
                        CASE loc_cTipo = "L" AND VARTYPE(loc_xVal) = "N"
                            loc_xVal = (loc_xVal = 1)
                        CASE INLIST(loc_cTipo, "C", "M") AND VARTYPE(loc_xVal) != "C"
                            loc_xVal = .NULL.
                        CASE loc_cTipo = "N" AND VARTYPE(loc_xVal) != "N"
                            loc_xVal = .NULL.
                    ENDCASE
                    IF !ISNULL(loc_xVal)
                        REPLACE (loc_cCampo) WITH loc_xVal IN TprMvCab
                    ENDIF
                    EXIT
                ENDIF
            ENDFOR
        ENDFOR
    ENDPROC

    *-- Volta da filha: TprMvCab -> BO -> ficha (mantendo a aba corrente)
    PROCEDURE RetornarSessaoMovimento()
        LOCAL loc_nAba, loc_oErro
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR") AND USED("TprMvCab")
            TRY
                loc_nAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.ActivePage
                THIS.this_oBusinessObject.CarregarDoCursor("TprMvCab")
                THIS.BOParaForm()
                THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.ActivePage = loc_nAba
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formsigmvcab.RetornarSessaoMovimento")
            ENDTRY
        ENDIF
        THIS.Enabled = .T.
    ENDPROC

    *-- Abre uma tela filha modal com (THIS, DataSessionId, [p3], [p4])
    PROCEDURE AbrirTelaFilhaMovimento(par_cClasse, par_nParams, par_lP3, par_lP4)
        LOCAL loc_oFilha, loc_oErro
        loc_oFilha = .NULL.
        GarantirClasse(par_cClasse)
        TRY
            IF par_nParams > 2
                loc_oFilha = CREATEOBJECT(par_cClasse, THIS, THIS.DataSessionId, par_lP3, par_lP4)
            ELSE
                loc_oFilha = CREATEOBJECT(par_cClasse, THIS, THIS.DataSessionId)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Abrir " + par_cClasse)
            loc_oFilha = .NULL.
        ENDTRY
        IF VARTYPE(loc_oFilha) = "O"
            loc_oFilha.Show(1)
        ENDIF
        loc_oFilha = .NULL.
        SET DATASESSION TO THIS.DataSessionId
        THIS.RetornarSessaoMovimento()
    ENDPROC

    *===========================================================================
    * BtnItensClick - legado: pagina.dados.btnItens.Click (SigOpPro / SigOpOrc)
    *===========================================================================
    PROCEDURE BtnItensClick()
        LOCAL loc_lSeguir, loc_lSubNivel
        loc_lSeguir = (THIS.this_cModoAtual != "BUSCAR")
        IF loc_lSeguir
            loc_lSeguir = THIS.PrepararSessaoMovimento()
        ENDIF
        IF loc_lSeguir AND INLIST(THIS.pcEscolha, "INSERIR", "ALTERAR")
            DO CASE
                CASE INLIST(THIS.CfgN("crSigCdOpe", "TabDObrigs"), 1, 3) AND EMPTY(NVL(TprMvCab.TabDs, ""))
                    MsgAviso("Obrigat" + CHR(243) + "rio Informar Tabela de Varia" + CHR(231) + CHR(227) + "o.", "")
                    loc_lSeguir = .F.
                CASE THIS.CfgN("crSigCdOpe", "LPrecos") = 5 AND EMPTY(NVL(TprMvCab.LPrecos, ""))
                    MsgAviso("Obrigat" + CHR(243) + "rio Informar Lista de Pre" + CHR(231) + "o.", ;
                        "Movimenta" + CHR(231) + CHR(227) + "o com Lista de Pre" + CHR(231) + "o Obrigat" + CHR(243) + "ria")
                    loc_lSeguir = .F.
                OTHERWISE
                    SELECT xPar
                    LOCATE FOR BloqItens
                    IF FOUND()
                        MsgErro("Altera" + CHR(231) + CHR(227) + "o de Itens bloqueado. Favor Excluir Condi" + ;
                            CHR(231) + CHR(245) + "es de Pagamento!!!", "")
                        loc_lSeguir = .F.
                    ENDIF
            ENDCASE
        ENDIF
        IF loc_lSeguir AND THIS.pcEscolha == "ALTERAR" AND TYPE("TprMvCab.Nops") != "U"
            IF !EMPTY(NVL(TprMvCab.Nops, ""))
                MsgAviso("Movimenta" + CHR(231) + CHR(227) + "o j" + CHR(225) + " globalizada. Os Itens n" + CHR(227) + ;
                    "o podem ser alterados !!!", "")
                loc_lSeguir = .F.
            ENDIF
        ENDIF
        IF loc_lSeguir
            SELECT TmpOperacao
            LOCATE FOR !EMPTY(Codigos)
            loc_lSubNivel = FOUND()
            IF INLIST(THIS.CfgN("crSigCdOpe", "SubnObrigs"), 1, 3) AND !loc_lSubNivel
                MsgAviso("Movimenta" + CHR(231) + CHR(227) + "o configurada para SubNivel Obrigat" + CHR(243) + "rio!!!", "")
                loc_lSeguir = .F.
            ENDIF
        ENDIF
        IF loc_lSeguir
            IF INLIST(THIS.CfgN("crSigCdOpe", "DigItens"), 1, 3, 8)
                THIS.AbrirTelaFilhaMovimento("Formsigoppro", 2)
            ELSE
                MsgAviso("Itens desta opera" + CHR(231) + CHR(227) + "o (SigOpOrc) ainda n" + CHR(227) + "o migrados.", "Itens")
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnNotaFiscalClick - legado: pagina.dados.NotaFiscal.Click (SigOpFis)
    *===========================================================================
    PROCEDURE BtnNotaFiscalClick()
        LOCAL loc_nItens, loc_lSeguir
        loc_lSeguir = (THIS.this_cModoAtual != "BUSCAR")
        IF loc_lSeguir
            loc_lSeguir = THIS.PrepararSessaoMovimento()
        ENDIF
        IF loc_lSeguir AND (INLIST(THIS.CfgN("crSigCdOpe", "NFiscals"), 1, 2) OR THIS.CfgN("crSigCdOpe", "CupFis") = 3)
            IF EMPTY(NVL(TprMvCab.ContaOs, "")) OR EMPTY(NVL(TprMvCab.ContaDs, ""))
                MsgAviso("Conta Origem e Conta Destino Devem estar preenchidas!!!", "")
            ELSE
                SELECT crTpmMvItn
                COUNT TO loc_nItens
                IF INLIST(THIS.pcEscolha, "INSERIR", "ALTERAR") AND loc_nItens > THIS.CfgN("crSigCdOpe", "QtdItes")
                    MsgAviso("Quantidade de Itens Dessa Movimenta" + CHR(231) + CHR(227) + "o Excede o N" + CHR(250) + ;
                        "mero M" + CHR(225) + "ximo Permitido.", PROPER(ALLTRIM(THIS.CfgC("crSigCdOpe", "Dopes"))) + ;
                        " Permite " + ALLTRIM(STR(THIS.CfgN("crSigCdOpe", "QtdItes"))) + ;
                        IIF(THIS.CfgN("crSigCdOpe", "QtdItes") = 1, " Item", " Itens"))
                ELSE
                    THIS.AbrirTelaFilhaMovimento("Formsigopfis", 2)
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnPagtoClick - legado: pagina.dados.Pagto.Click (SigOpPag)
    *===========================================================================
    PROCEDURE BtnPagtoClick()
        LOCAL loc_lSeguir
        loc_lSeguir = (THIS.this_cModoAtual != "BUSCAR")
        IF loc_lSeguir
            loc_lSeguir = THIS.PrepararSessaoMovimento()
        ENDIF
        IF loc_lSeguir AND THIS.CfgN("crSigCdOpe", "Parcs") = 1
            SELECT xPar
            THIS.AbrirTelaFilhaMovimento("Formsigoppag", 4, .F., .F.)
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnDadosClick - legado: pagina.dados.Dados.Click (SigOpInf)
    *===========================================================================
    PROCEDURE BtnDadosClick()
        IF THIS.this_cModoAtual != "BUSCAR"
            IF THIS.PrepararSessaoMovimento()
                THIS.AbrirTelaFilhaMovimento("Formsigopinf", 4, .F., .F.)
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * AbrirDialogo - CREATEOBJECT(classe, p1..pN) com a classe carregada sob
    * demanda e Show(1) FORA do TRY (regra #29). Devolve o objeto (ou .NULL.)
    * para o chamador ler o retorno; quem recebe libera com LiberarDialogo.
    * par_cTela vem SEM o prefixo "Form" (ex.: "SigOpCot"): o carregador de
    * classes varre o fonte atras de nomes de classe e carregaria em cadeia,
    * ao abrir a SIGMVCAB, cada tela citada aqui com tudo o que ela cita
    * (130 arquivos, mais de 8 minutos). Assim cada tela so carrega no clique.
    *===========================================================================
    PROCEDURE AbrirDialogo(par_cTela, par_nParams, par_x1, par_x2, par_x3, par_x4, par_x5, par_x6, par_x7)
        LOCAL loc_oTela, loc_oErro, loc_cClasse
        loc_cClasse = "Form" + par_cTela
        loc_oTela = .NULL.
        GarantirClasse(loc_cClasse)
        TRY
            DO CASE
                CASE par_nParams = 0
                    loc_oTela = CREATEOBJECT(loc_cClasse)
                CASE par_nParams = 1
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_x1)
                CASE par_nParams = 2
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_x1, par_x2)
                CASE par_nParams = 3
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_x1, par_x2, par_x3)
                CASE par_nParams = 4
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_x1, par_x2, par_x3, par_x4)
                CASE par_nParams = 5
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_x1, par_x2, par_x3, par_x4, par_x5)
                CASE par_nParams = 6
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_x1, par_x2, par_x3, par_x4, par_x5, par_x6)
                OTHERWISE
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_x1, par_x2, par_x3, par_x4, par_x5, par_x6, par_x7)
            ENDCASE
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Abrir " + loc_cClasse)
            loc_oTela = .NULL.
        ENDTRY
        IF VARTYPE(loc_oTela) = "O"
            loc_oTela.Show(1)
        ENDIF
        SET DATASESSION TO THIS.DataSessionId
        RETURN loc_oTela
    ENDPROC

    PROCEDURE LiberarDialogo(par_oTela)
        IF VARTYPE(par_oTela) = "O"
            par_oTela.Release()
        ENDIF
    ENDPROC

    *===========================================================================
    * ChaveMovimento - Emps + Dopes + Str(Numes,6) do TprMvCab (char(29), regra #42)
    *===========================================================================
    PROCEDURE ChaveMovimento()
        RETURN PADR(NVL(TprMvCab.Emps, ""), 3) + PADR(NVL(TprMvCab.Dopes, ""), 20) + STR(NVL(TprMvCab.Numes, 0), 6)
    ENDPROC

    PROCEDURE AvisarNaoMigrada(par_cTela)
        MsgAviso("Tela " + par_cTela + " ainda n" + CHR(227) + "o dispon" + CHR(237) + "vel a partir desta movimenta" + ;
            CHR(231) + CHR(227) + "o.", "Aviso")
    ENDPROC

    *===========================================================================
    * Lista: SubNiveis.Click (Do Form SigMvSbn with Thisform)
    *===========================================================================
    PROCEDURE BtnSubNiveisClick()
        LOCAL loc_oTela
        IF USED("cursor_4c_MvcDados") AND !EOF("cursor_4c_MvcDados")
            loc_oTela = THIS.AbrirDialogo("SigMvSbn", 4, THIS, cursor_4c_MvcDados.Emps, ;
                cursor_4c_MvcDados.Dopes, cursor_4c_MvcDados.Numes)
            THIS.LiberarDialogo(loc_oTela)
        ENDIF
    ENDPROC

    *===========================================================================
    * Lista: FPagto.Click - chkopfec(2) e SigOpPag em alteracao direta
    * (pcEscolha = 'ALTERAR', plAltDireta = .T.)
    *===========================================================================
    PROCEDURE BtnPagamentosClick()
        IF THIS.CarregarRegistroSelecionado(.T.)
            THIS.CarregarConfigOperacao()
            IF THIS.ChecarFechamentoOperacao() AND THIS.PrepararSessaoMovimento()
                THIS.pcEscolha = "ALTERAR"
                SELECT xPar
                THIS.AbrirTelaFilhaMovimento("Formsigoppag", 4, .T., .F.)
                SELECT xPar
                SET ORDER TO
            ENDIF
            THIS.FecharSessaoMovimento()
        ENDIF
    ENDPROC

    *===========================================================================
    * Lista: ImpDoc.Click e Dados: Documento.Click - ImpDocto do legado
    *===========================================================================
    PROCEDURE BtnDocumentosClick()
        IF THIS.CarregarRegistroSelecionado(.T.)
            IF THIS.PrepararSessaoMovimento()
                THIS.ImprimirDocumentos()
            ENDIF
            THIS.FecharSessaoMovimento()
        ENDIF
    ENDPROC

    PROCEDURE BtnDocumentoClick()
        IF THIS.this_cModoAtual != "BUSCAR"
            IF THIS.PrepararSessaoMovimento()
                THIS.ImprimirDocumentos()
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * ImprimirDocumentos - impdocto: documento por crSigCdOpe.Docus, documento
    * da operacao vinculada (nOpCrs), multiplas (GerOpes = 2), inventario
    * (chkInvs) e titulos gerados (lbltxidCs pos. 24). SigPrIdc (prg) nao veio
    * no acervo: avisa em vez de sumir. SigReJob abre com THIS (CfgTitJob).
    *===========================================================================
    PROCEDURE ImprimirDocumentos()
        LOCAL loc_nDocus, loc_oTela, loc_cTxid, loc_cChave, loc_oErro
        TRY
            loc_nDocus = THIS.CfgN("crSigCdOpe", "Docus")
            loc_cTxid  = THIS.CfgC("crSigOpCdi", "lbltxidCs")
            loc_cChave = THIS.ChaveMovimento()

            IF INLIST(loc_nDocus, 1, 5, 11)
                THIS.AvisarNaoMigrada("SIGPRIDC (impress" + CHR(227) + "o do documento)")
            ENDIF
            IF INLIST(loc_nDocus, 3, 4, 6, 7, 8, 9, 10, 11, 12)
                loc_oTela = THIS.AbrirDialogo("sigreifx", 5, TprMvCab.Emps, TprMvCab.Dopes, TprMvCab.Numes, .F., .T.)
                THIS.LiberarDialogo(loc_oTela)
            ENDIF
            IF INLIST(INT(VAL(SUBSTR(loc_cTxid, 25, 1))), 1, 3) AND ;
                    INT(VAL(SUBSTR(THIS.CfgC("crSigOpCdd", "ConfigGers"), 157, 1))) = 1
                *-- Legado: Do Form SigReJob With ThisForm
                loc_oTela = THIS.AbrirDialogo("SigReJob", 1, THIS)
                THIS.LiberarDialogo(loc_oTela)
            ENDIF

            *-- Documento da operacao vinculada (EmpDnCrds)
            IF !EMPTY(THIS.CfgC("crSigCdOpe", "nOpCrs"))
                IF SQLEXEC(gnConnHandle, "SELECT a.Emps, a.Dopes, a.Numes, b.Docus FROM SigMvCab a, SigCdOpe b " + ;
                        "WHERE a.EmpDnCrds = " + EscaparSQL(loc_cChave) + " AND b.Dopes = a.Dopes", "cursor_4c_DocVinc") > 0
                    IF RECCOUNT("cursor_4c_DocVinc") > 0
                        IF INLIST(NVL(cursor_4c_DocVinc.Docus, 0), 1, 5)
                            THIS.AvisarNaoMigrada("SIGPRIDC (impress" + CHR(227) + "o do documento)")
                        ENDIF
                        IF INLIST(NVL(cursor_4c_DocVinc.Docus, 0), 3, 6, 7, 8, 9, 10, 11)
                            loc_oTela = THIS.AbrirDialogo("sigreifx", 5, cursor_4c_DocVinc.Emps, ;
                                cursor_4c_DocVinc.Dopes, cursor_4c_DocVinc.Numes, .F., .T.)
                            THIS.LiberarDialogo(loc_oTela)
                        ENDIF
                    ENDIF
                ENDIF
                IF USED("cursor_4c_DocVinc")
                    USE IN cursor_4c_DocVinc
                ENDIF
            ENDIF

            IF THIS.CfgN("crSigOpCdc", "GerOpes") = 2
                loc_oTela = THIS.AbrirDialogo("SigOpIgm", 5, THIS, TprMvCab.Emps, TprMvCab.Dopes, TprMvCab.Numes, .T.)
                THIS.LiberarDialogo(loc_oTela)
            ENDIF
            IF THIS.CfgN("crSigOpCdi", "chkInvs") = 1
                loc_oTela = THIS.AbrirDialogo("SigReIiv", 3, TprMvCab.Emps, TprMvCab.Dopes, TprMvCab.Numes)
                THIS.LiberarDialogo(loc_oTela)
            ENDIF

            *-- Titulos gerados (lbltxidCs pos. 24 = 1)
            IF INT(VAL(SUBSTR(loc_cTxid, 24, 1))) = 1
                IF SQLEXEC(gnConnHandle, "SELECT Emps, Dopcs, Numcs, Titulos, Pastas FROM SigMvCcr WHERE EmpDopNums = " + ;
                        EscaparSQL(loc_cChave) + " AND Opers = " + EscaparSQL(IIF(THIS.CfgN("crSigCdOpe", "Opers") = 1, "C", "D")), ;
                        "cursor_4c_LocalTits") > 0
                    IF RECCOUNT("cursor_4c_LocalTits") > 0
                        loc_oTela = THIS.AbrirDialogo("SigReIdt", 6, THIS, cursor_4c_LocalTits.Emps, ;
                            cursor_4c_LocalTits.Dopcs, cursor_4c_LocalTits.Titulos, cursor_4c_LocalTits.Numcs, ;
                            cursor_4c_LocalTits.Pastas)
                        THIS.LiberarDialogo(loc_oTela)
                    ENDIF
                ENDIF
                IF USED("cursor_4c_LocalTits")
                    USE IN cursor_4c_LocalTits
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Imprimir documentos")
        ENDTRY
    ENDPROC

    *===========================================================================
    * Dados: Cotacao.Click - Do Form SigOpCot With Thisform, TprMvCab.Datas
    * (TmpCot: Create Cursor TmpCot (Cmoes c(3), valos n(12,5), aValos n(12,5)))
    *===========================================================================
    PROCEDURE BtnCotacaoClick()
        LOCAL loc_oTela
        IF THIS.this_cModoAtual != "BUSCAR" AND THIS.PrepararSessaoMovimento()
            IF !USED("TmpCot")
                CREATE CURSOR TmpCot (Cmoes C(3), valos N(12,5), aValos N(12,5))
                INDEX ON Cmoes TAG Cmoes
            ENDIF
            IF !PEMSTATUS(THIS, "this_cCursorCotacao", 5)
                THIS.AddProperty("this_cCursorCotacao", "TmpCot")
                THIS.AddProperty("this_cCursorCabecalho", "TprMvCab")
            ENDIF
            loc_oTela = THIS.AbrirDialogo("SigOpCot", 2, THIS, TprMvCab.Datas)
            THIS.LiberarDialogo(loc_oTela)
        ENDIF
    ENDPROC

    *===========================================================================
    * Dados: ImpNota.Click - SigReInf quando ImpDocNFs = 1 e a nota existe
    *===========================================================================
    PROCEDURE BtnImpNotaClick()
        LOCAL loc_lImprime, loc_cSerie, loc_oTela
        IF THIS.this_cModoAtual != "BUSCAR" AND THIS.PrepararSessaoMovimento()
            IF THIS.CfgN("crSigOpCdi", "ImpDocNFs") = 1 AND INLIST(THIS.CfgN("crSigCdOpe", "NFiscals"), 1, 2) AND ;
                    USED("crSigMvNfi") AND RECCOUNT("crSigMvNfi") > 0
                SELECT crSigMvNfi
                GO TOP
                loc_cSerie   = NVL(crSigMvNfi.Series, "")
                loc_lImprime = .F.
                IF THIS.CfgN("crSigCdOpe", "TipoNfs") = 4
                    IF SQLEXEC(gnConnHandle, "SELECT TOP 1 ImpNfs FROM SigCdSer WHERE EmpCods IN (" + ;
                            EscaparSQL(PADR(NVL(TprMvCab.Emps, ""), 3) + loc_cSerie) + ", " + ;
                            EscaparSQL(SPACE(3) + loc_cSerie) + ") ORDER BY EmpCods DESC", "cursor_4c_SerNf") > 0
                        loc_lImprime = RECCOUNT("cursor_4c_SerNf") > 0 AND INLIST(NVL(cursor_4c_SerNf.ImpNfs, 0), 1, 3)
                        USE IN cursor_4c_SerNf
                    ENDIF
                ELSE
                    loc_lImprime = (THIS.CfgN("crSigCdOpe", "Agrupas") = 1)
                ENDIF
                IF loc_lImprime
                    loc_oTela = THIS.AbrirDialogo("SigReInf", 4, TprMvCab.Emps, TprMvCab.Dopes, TprMvCab.Numes, loc_cSerie)
                    THIS.LiberarDialogo(loc_oTela)
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * Dados: bot_limite.Click - DemoCreds = 1 -> SigOpLbC, senao SigOpLrC(..., 0)
    *===========================================================================
    PROCEDURE BtnLimiteCreditoClick()
        LOCAL loc_oTela
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR") AND THIS.PrepararSessaoMovimento()
            IF THIS.CfgN("crSigCdOpe", "DemoCreds") = 1
                loc_oTela = THIS.AbrirDialogo("SigOpLbC", 2, THIS, THIS.CfgC("crSigCdOpe", "Dopes"))
            ELSE
                loc_oTela = THIS.AbrirDialogo("SigOpLrC", 3, THIS, THIS.CfgC("crSigCdOpe", "Dopes"), 0)
            ENDIF
            THIS.LiberarDialogo(loc_oTela)
        ENDIF
    ENDPROC

    *===========================================================================
    * Dados: Bot_Pendentes / bot_buscapen / bot_buscaNivel (SigOpPen) e
    * cntProdLeilao.btnCadPro (SigCdPro): as telas migradas (FormSIGOPPEN,
    * FormProduto) ainda nao recebem os parametros de tela filha
    *===========================================================================
    PROCEDURE BtnPendenciasClick()
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "VISUALIZAR")
            THIS.AvisarNaoMigrada("SIGOPPEN (pend" + CHR(234) + "ncias)")
        ENDIF
    ENDPROC

    PROCEDURE BtnBuscarPendenciasClick()
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            THIS.AvisarNaoMigrada("SIGOPPEN (pend" + CHR(234) + "ncias)")
        ENDIF
    ENDPROC

    PROCEDURE BtnBuscarNivelClick()
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            THIS.AvisarNaoMigrada("SIGOPPEN (pend" + CHR(234) + "ncias)")
        ENDIF
    ENDPROC

    PROCEDURE BtnCadProdutoClick()
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            THIS.AvisarNaoMigrada("SIGCDPRO (cadastro de produto)")
        ENDIF
    ENDPROC

    *===========================================================================
    * Dados: ImpEtiqueta.Click - Etiqueta(): confirma e abre SigOpIpE
    * (TpTlEtiqs = 2) ou SigOpEtS (Formsigopets ainda sem parametros)
    *===========================================================================
    PROCEDURE BtnEtiquetaClick()
        LOCAL loc_oTela
        IF THIS.this_cModoAtual != "BUSCAR" AND THIS.PrepararSessaoMovimento()
            IF MsgConfirma("Confirma impress" + CHR(227) + "o das Etiquetas ?(S/N)", THIS.ChaveMovimento())
                IF THIS.CfgN("crSigOpCdd", "TpTlEtiqs") = 2
                    loc_oTela = THIS.AbrirDialogo("SigOpIpE", 2, THIS, .T.)
                    THIS.LiberarDialogo(loc_oTela)
                ELSE
                    THIS.AvisarNaoMigrada("SIGOPETS (etiquetas)")
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * Operacional: btnVends.Valid (SigMvAte) e btnChaves.Valid (SigMvChv)
    *===========================================================================
    PROCEDURE BtnVendedoresClick()
        LOCAL loc_oTela
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "VISUALIZAR") AND THIS.PrepararSessaoMovimento()
            IF EMPTY(NVL(TprMvCab.GrVends, ""))
                MsgErro(CHR(201) + " necess" + CHR(225) + "rio escolher um grupo de vendedores!!!", "Aviso")
            ELSE
                loc_oTela = THIS.AbrirDialogo("SigMvAte", 4, TprMvCab.EmpDopNums, TprMvCab.Emps, ;
                    TprMvCab.GrVends, THIS.pcEscolha)
                THIS.LiberarDialogo(loc_oTela)
            ENDIF
        ENDIF
    ENDPROC

    PROCEDURE BtnChavesClick()
        LOCAL loc_oTela
        IF THIS.this_cModoAtual != "BUSCAR" AND THIS.PrepararSessaoMovimento()
            IF !EMPTY(NVL(TprMvCab.ChaveNota, ""))
                MsgErro("Chave de Nota j" + CHR(225) + " Informada!!!", "Aviso")
            ELSE
                loc_oTela = THIS.AbrirDialogo("SigMvChv", 2, THIS.pcEscolha, TprMvCab.EmpDopNums)
                THIS.LiberarDialogo(loc_oTela)
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * Informacoes: btnTitulos (SigMvTit), btnImpostos (SigMvTta), btnArquivos (SigOpDoc)
    *===========================================================================
    PROCEDURE BtnTitulosClick()
        LOCAL loc_oTela
        IF THIS.this_cModoAtual != "BUSCAR" AND THIS.PrepararSessaoMovimento()
            loc_oTela = THIS.AbrirDialogo("sigmvtit", 2, THIS.ChaveMovimento(), ;
                IIF(THIS.CfgN("crSigCdOpe", "Opers") = 1, "C", "D"))
            THIS.LiberarDialogo(loc_oTela)
        ENDIF
    ENDPROC

    PROCEDURE BtnImpostosClick()
        LOCAL loc_oTela
        IF THIS.this_cModoAtual != "BUSCAR" AND THIS.PrepararSessaoMovimento()
            IF USED("crSigMvImp")
                USE IN crSigMvImp
            ENDIF
            IF SQLEXEC(gnConnHandle, "SELECT * FROM SigMvImp WHERE EmpDopNums = " + EscaparSQL(THIS.ChaveMovimento()), ;
                    "crSigMvImp") > 0
                loc_oTela = THIS.AbrirDialogo("SigMvTta", 2, "crSigMvImp", "CONSULTAR")
                THIS.LiberarDialogo(loc_oTela)
            ELSE
                MsgErro("Falha ao ler SigMvImp: " + CapturarErroSQL(), "Impostos")
            ENDIF
        ENDIF
    ENDPROC

    *-- pcEsc = Iif(pcEscolha = 'CONSULTAR' And fChecaAcesso(Padl(NDopes,8,'0'), 'ALTARQCON'), 'ALTERAR', pcEscolha)
    PROCEDURE BtnArquivosClick()
        LOCAL loc_oTela, loc_cEsc
        IF INLIST(THIS.this_cModoAtual, "ALTERAR", "VISUALIZAR") AND THIS.PrepararSessaoMovimento()
            IF !EMPTY(NVL(TprMvCab.Emps, "")) AND !EMPTY(NVL(TprMvCab.Dopes, "")) AND !EMPTY(NVL(TprMvCab.Numes, 0))
                loc_cEsc = THIS.pcEscolha
                IF loc_cEsc == "CONSULTAR" AND fChecaAcesso(PADL(ALLTRIM(TRANSFORM(THIS.CfgN("crSigCdOpe", "NDopes"))), 8, "0"), "ALTARQCON")
                    loc_cEsc = "ALTERAR"
                ENDIF
                loc_oTela = THIS.AbrirDialogo("SigOpDoc", 2, THIS.ChaveMovimento(), loc_cEsc)
                THIS.LiberarDialogo(loc_oTela)
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * Contas: job.btnJob (SigOpJob) - conta de destino, senao a de origem
    *===========================================================================
    PROCEDURE BtnJobClick()
        LOCAL loc_cCta, loc_oTela
        IF THIS.this_cModoAtual != "BUSCAR" AND THIS.PrepararSessaoMovimento()
            loc_cCta = ""
            IF !EMPTY(NVL(TprMvCab.ContaOs, ""))
                loc_cCta = TprMvCab.ContaOs
            ENDIF
            IF !EMPTY(NVL(TprMvCab.ContaDs, ""))
                loc_cCta = TprMvCab.ContaDs
            ENDIF
            DO CASE
                CASE EMPTY(NVL(TprMvCab.Jobs, ""))
                    MsgAviso("Necess" + CHR(225) + "rio Preencher o Job!!!", "Aten" + CHR(231) + CHR(227) + "o!!!")
                CASE EMPTY(ALLTRIM(loc_cCta))
                    MsgAviso("Necess" + CHR(225) + "rio Preencher a Origem OU o Destino!!!", "Aten" + CHR(231) + CHR(227) + "o!!!")
                OTHERWISE
                    loc_oTela = THIS.AbrirDialogo("SigOpJob", 5, THIS, TprMvCab.Emps, TprMvCab.Dopes, TprMvCab.Numes, loc_cCta)
                    THIS.LiberarDialogo(loc_oTela)
            ENDCASE
        ENDIF
    ENDPROC

    *===========================================================================
    * Contas: Origem/Destino.Bot_Consulta (SigOpCgv) e btnCadastros (SIGCDCTA)
    *===========================================================================
    PROCEDURE BtnConsultaOrigemClick()
        THIS.ConsultarGrupoVendas(THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.Page1.cnt_4c_Origem)
    ENDPROC

    PROCEDURE BtnConsultaDestinoClick()
        THIS.ConsultarGrupoVendas(THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.Page1.cnt_4c_Destino)
    ENDPROC

    PROCEDURE ConsultarGrupoVendas(par_oCnt)
        LOCAL loc_oTela
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "VISUALIZAR")
            IF EMPTY(par_oCnt.txt_4c_Conta.Value)
                MsgAviso(CHR(201) + " necess" + CHR(225) + "rio o preenchimento da Conta...", "")
                par_oCnt.txt_4c_Conta.SetFocus()
            ELSE
                IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
                    THIS.Enabled = .F.
                    loc_oTela = THIS.AbrirDialogo("sigopcgv", 2, THIS, par_oCnt.txt_4c_Conta.Value)
                    THIS.LiberarDialogo(loc_oTela)
                    THIS.Enabled = .T.
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    PROCEDURE BtnCadastroOrigemClick()
        THIS.AbrirCadastroConta(THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.Page1.cnt_4c_Origem)
    ENDPROC

    PROCEDURE BtnCadastroDestinoClick()
        THIS.AbrirCadastroConta(THIS.pgf_4c_Paginas.Page2.pgf_4c_Principal.Page1.cnt_4c_Destino)
    ENDPROC

    PROCEDURE AbrirCadastroConta(par_oCnt)
        LOCAL loc_oTela
        IF EMPTY(par_oCnt.txt_4c_Conta.Value)
            MsgAviso(CHR(201) + " Necess" + CHR(225) + "rio o Preenchimento Da Conta!!!", "Dados Incompletos")
            par_oCnt.txt_4c_Conta.SetFocus()
        ELSE
            IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "VISUALIZAR")
                loc_oTela = THIS.AbrirDialogo("CTA", 7, "0", "SIGCDCTA", par_oCnt.txt_4c_Conta.Value, .T., "", "", ;
                    THIS.this_cModoAtual == "VISUALIZAR")
                THIS.LiberarDialogo(loc_oTela)
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * ValidarAlteracaoExclusao - travas do Grupo_Op.Click legado para 3 (Alterar)
    * e 4 (Excluir): fechamento da operacao (chkopfec), NF-e ja emitida, periodo
    * bloqueado (fVerificaBloqueio / VerBloqueio2) e movimentacao cancelada.
    * fBloqueioPorPeriodo (2a checagem de periodo do legado) nao veio no acervo.
    *===========================================================================
    PROCEDURE ValidarAlteracaoExclusao(par_nOpcao)
        LOCAL loc_lOk, loc_oBO, loc_cChave, loc_dData, loc_oErro
        loc_lOk = .T.
        loc_oBO = THIS.this_oBusinessObject
        loc_cChave = loc_oBO.MontarChaveEmpDopNums(loc_oBO.this_cEmps, loc_oBO.this_cDopes, loc_oBO.this_nNumes)
        TRY
            THIS.CarregarConfigOperacao()
            loc_lOk = THIS.ChecarFechamentoOperacao()
            IF SQLEXEC(gnConnHandle, "SELECT TOP 1 stats FROM SigPrNfe WHERE empdopnums = " + EscaparSQL(loc_cChave) + ;
                    " ORDER BY datas DESC", "cursor_4c_SesTmp") > 0
                IF RECCOUNT("cursor_4c_SesTmp") > 0 AND ALLTRIM(NVL(cursor_4c_SesTmp.stats, "")) == "EMI"
                    MsgAviso("Nota Fiscal Eletr" + CHR(244) + "nica j" + CHR(225) + " emitida !!!", "")
                    loc_lOk = .F.
                ENDIF
            ENDIF
            IF SQLEXEC(gnConnHandle, "SELECT Datas, LCancelas FROM SigMvCab WHERE EmpDopNums = " + EscaparSQL(loc_cChave), ;
                    "cursor_4c_SesTmp") > 0 AND RECCOUNT("cursor_4c_SesTmp") > 0
                loc_dData = cursor_4c_SesTmp.Datas
                IF !(fVerificaBloqueio(loc_dData, gnConnHandle) = 0 OR ;
                        THIS.VerificarBloqueioOperacao(loc_dData, THIS.CfgN("crSigOpCdc", "Bloqueios"), THIS.CfgN("crSigOpCdd", "DdBlqs")))
                    MsgAviso("Periodo Bloqueado !!!", "")
                    loc_lOk = .F.
                ENDIF
                IF ConverterParaLogico(cursor_4c_SesTmp.LCancelas)
                    MsgAviso("Movimenta" + CHR(231) + CHR(227) + "o Cancelada!!!", "")
                    loc_lOk = .F.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formsigmvcab.ValidarAlteracaoExclusao")
            loc_lOk = .F.
        ENDTRY
        IF USED("cursor_4c_SesTmp")
            USE IN cursor_4c_SesTmp
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *-- legado: VerBloqueio2 (bloqueio da propria operacao: tipo 2 = dias retroativos)
    PROCEDURE VerificarBloqueioOperacao(par_dData, par_nTipo, par_nDias)
        LOCAL loc_lRet, loc_dDat
        loc_dDat = IIF(VARTYPE(par_dData) = "T", TTOD(par_dData), IIF(VARTYPE(par_dData) = "D", par_dData, DATE()))
        IF par_nTipo = 2
            loc_lRet = (par_nDias = 0 OR loc_dDat >= DATE() - par_nDias)
        ELSE
            loc_lRet = .F.
        ENDIF
        RETURN loc_lRet
    ENDPROC

    *-- legado: chkopfec. O 1o bloco depende de fChecaAcesso([ALTPGTOFEC]), que no
    *-- sistema novo sempre libera; fica o 2o: fechamento com saldo na transitoria
    PROCEDURE ChecarFechamentoOperacao()
        LOCAL loc_lOk
        loc_lOk = .T.
        IF SQLEXEC(gnConnHandle, "SELECT TOP 1 a.Dopes, b.grutran, b.contran FROM SigCdPam a, SigCdPac b", "cursor_4c_SesTmp") > 0 ;
                AND RECCOUNT("cursor_4c_SesTmp") > 0
            IF ALLTRIM(THIS.CfgC("crSigCdOpe", "Dopes")) == ALLTRIM(NVL(cursor_4c_SesTmp.Dopes, "")) AND ;
                    !EMPTY(NVL(cursor_4c_SesTmp.grutran, "")) AND !EMPTY(NVL(cursor_4c_SesTmp.contran, ""))
                IF SQLEXEC(gnConnHandle, "SELECT SUM(sqtds) AS sqtds FROM SigMvEst WHERE grupos = " + ;
                        EscaparSQL(ALLTRIM(cursor_4c_SesTmp.grutran)) + " AND estos = " + EscaparSQL(ALLTRIM(cursor_4c_SesTmp.contran)) + ;
                        " AND emps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa), "cursor_4c_SesTmp") > 0
                    IF NVL(cursor_4c_SesTmp.sqtds, 0) > 0
                        MsgAviso("Opera" + CHR(231) + CHR(227) + "o de fechamento n" + CHR(227) + "o pode ser feita pois h" + CHR(225) + ;
                            " saldo na conta transitoria de transfer" + CHR(234) + "ncia !!!", "")
                        loc_lOk = .F.
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
        RETURN loc_lOk
    ENDPROC

ENDDEFINE
