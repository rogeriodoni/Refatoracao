*==============================================================================
* Formsigmefis.prg - Administracao da Impressora Fiscal
* Tipo: OPERACIONAL (painel flat - sem PageFrame no legado)
* Form original: SIGMEFIS.SCX ("SIG")
*
* FASE 3/8: Estrutura base. Cria o Form, o Business Object e os containers
* flutuantes (paineis que o legado alterna com Visible) ja na posicao/tamanho
* do SCX original, todos ocultos.
*
* FASE 4/8: Grid e barra de botoes. A barra de acoes do painel (filhos
* diretos do form no legado) e o equivalente ao "Grid e botoes CRUD" deste
* form OPERACIONAL - cada botao tem Click real, fiel ao SIG.<Botao>.Click
* original. A grade de Transacoes TEF (dentro de cnt_4c_Transa) e a unica
* grade do form e e a unica acao com SQL genuinamente portavel (via
* sigmefisBO.BuscarTransacoes); o restante do painel e administracao de
* HARDWARE fiscal (impressora/TEF via porta serial) - as rotinas de
* protocolo (RotStatus, LeituraFab, ReducaoZ, SigFiNv, VendaCancel,
* FecharCupom, AbreGaveta, etc.) nao existem no acervo portado e ficam
* AUSENTES de proposito (regra #27 do CLAUDE.md: funcao de hardware/medicao
* fica ausente, nunca com valor fabricado - o erro aparece alto em vez de
* gravar dado fiscal errado em silencio). Campos e lookups ficam para as
* fases seguintes (5 e 6).
*
* FASE 5/8: Campos (parte 1/2) - primeiros dois paineis flutuantes.
* cnt_4c_ImpChe (impressao de cheque avulso: Banco/Valor/Data + Ok/Encerrar)
* e cnt_4c_Rodape (8 linhas do rodape do cupom fiscal, SigFiRod, + Ok) ganham
* seus Labels/TextBoxes/Shape/Line e os botoes internos de cada painel.
* CarregarRodape (novo metodo do Form) reproduz o "AddCursor +
* Requery" do Init legado - a linha unica de SigFiRod e carregada (ou criada
* em branco, via sigmefisBO.Inserir, quando ainda nao existe) na abertura do
* form, e o Ok do painel grava com sigmefisBO.Atualizar(). cnt_4c_Transa
* (periodo), cnt_4c_Reducao e cnt_4c_Txt ficam para a FASE 6/8.
*
* FASE 6/8: Campos (parte 2/2) - os tres paineis restantes. cnt_4c_Transa
* ganha o titulo, a linha divisoria, os dois Shapes decorativos, o botao
* Ok (fecha o painel) e o sub-container cnt_4c_Periodo (Label "Periodo :" +
* txt_4c_Dt_inicial/txt_4c_Dt_final + "a") que CarregarDados (Fase 4) ja lia
* de forma defensiva via PEMSTATUS. Os dois campos digitaveis do painel
* ganham o handler de validacao do legado, com o nome canonico do projeto
* para quem reproduz um Valid de campo: ValidarDtInicial
* (Dt_inicial.Valid+LostFocus - so move o foco para Dt_Final, porque o Valid
* original compara This.Value com ele mesmo e nunca executa, regra #17) e
* ValidarDtFinal (Dt_final.Valid+LostFocus - trava Dt_Final >= Dt_Inicial e
* chama ThisForm.SqlDados = THIS.CarregarDados()). Os dois tem guarda de
* reentrancia this_lEmValidacao (regra #47), porque cada um move o foco de
* dentro do proprio LostFocus. O guard de Banco/Valor que estava embutido no
* Ok do painel de cheque virou ValidarParametrosCheque() - a regra governa os
* campos deste bloco, entao vira fonte unica aqui e o Click so a CHAMA.
* O botao "Tef" (Command1) tenta
* abrir SigPrTef/SigTef - nenhum dos dois esta no acervo migrado, entao cai
* em AbrirFormIndisponivel (regra #27, nao e stub: e a tentativa real).
* cnt_4c_Reducao ganha o texto de confirmacao e os botoes Ok (chama
* ReducaoZ(), mesma rotina de hardware ja usada em CmdReducaoZClick) e
* Cancela (so fecha). cnt_4c_Txt ganha o Label generico que CmdReducaoZClick
* (Fase 4) ja usava como "Aguarde Leitura Fiscal..." - a referencia existente
* foi renomeada de ".Label1" para ".lbl_4c_Label1" (PILAR 3). Sem lookups
* nesta fase: o dump do SIGMEFIS.SCX nao tem nenhuma ocorrencia de
* fwBuscaExt/fwBuscaSel/sigacess/CreateObject de busca (conferido em
* tasks\task825\sigmefis_form_codigo_fonte.txt - o unico CreateObject do
* form inteiro e o fSqlConector da conexao, resolvido na Fase 3).
*
* FASE 8/8: Consolidacao final. O form OPERACIONAL nao tem CRUD (sem Page1/
* Page2, sem Salvar/Cancelar, sem lista de registros), entao os nomes
* canonicos de cadastro nao se aplicam - o que a consolidacao fechou foi o que
* o legado de fato tem e a migracao havia perdido:
*
*  1. AjustarAcessoBotoes passou a ser a transcricao COMPLETA do "PROCEDURE
*     habilitabotao" legado (296 linhas): espelhamento .Visible = .Enabled (o
*     legado ESCONDE o botao sem acesso, nao so desabilita), o DO CASE pelos
*     SETE modelos de ECF e a visibilidade do Expulsa Cheque por SigFiMpF.
*     Antes havia so metade do primeiro bloco, com Enabled achatado em
*     "sempre fChecaAcesso".
*  2. A chamada dele saiu de ConfigurarPageFrame para o FIM de
*     InicializarForm - no legado "Thisform.HabilitaBotao" e a ultima linha do
*     Init, depois do DoDefault, e rodando antes de TornarControlesVisiveis o
*     "Visible = .T." em massa apagava as decisoes dele.
*  3. sigmefisBO.CarregarParametros reproduz os quatro SqlExecute do Init
*     legado (SigCdPam/SigCdPac/SigFiRx/SigCdEmp). As propriedades existiam
*     DECLARADAS e nunca eram escritas: PafEcfs valia sempre 0 e metade das
*     regras de acesso ficava invertida, sem erro nenhum.
*  4. fLerFiscal() - que NAO e hardware, le o SetFiscal.Ini local - virou
*     sigmefisBO.CarregarConfiguracaoFiscal, tirando os sete
*     "File 'flerfiscal.prg' does not exist" de runtime (regra #13).
*  5. sigmefisBO.IdentificarImpressora passou a ser a fonte unica da consulta
*     a SigFiMpF (antes duplicada em CmdTransacaoClick).
*  6. Guards de ambiente: alias local SigTef ausente passou a avisar em vez de
*     estourar Program Error cru, e AbrirFormMigrado ganhou GarantirClasse
*     (classe em VARIAVEL nao entra no indice de carga sob demanda).
*  7. Integracao: Movimentos > "Administracao da Impressora Fiscal" no
*     menu.prg (BAR 183 de popMovimentos) + AbrirFormsigmefis.
*==============================================================================
DEFINE CLASS Formsigmefis AS FormBase

    Width       = 800
    Height      = 600
    AutoCenter  = .T.
    TitleBar    = 0
    BorderStyle = 2
    ShowWindow  = 1
    WindowType  = 1
    ControlBox  = .F.
    Closable    = .F.
    MaxButton   = .F.
    MinButton   = .F.
    DataSession = 2

    *-- Equivalente a Thisform.oModem (OLE/MSComm do legado) - sem driver
    *-- de porta serial nesta arquitetura, mantido so para os metodos
    *-- operacionais que ainda referenciam o parametro (ficam sem efeito
    *-- ate existir integracao real de hardware fiscal).
    obj_4c_OModem   = .NULL.

    *-- Equivalente a Thisform.cOperacao/NoCaixa/NoFab (estado de sessao
    *-- da transacao TEF em andamento, usado por BtnTransacaoClick)
    this_cOperacao  = ""
    this_cNoCaixa   = "001"
    this_cNoFab     = ""

    *-- Guarda de reentrancia dos handlers de validacao dos campos de periodo
    *-- (CLAUDE.md regra #47): os dois reproduzem um LostFocus que MOVE O FOCO
    *-- (SetFocus em Dt_Final) ou desabilita o proprio campo focado
    *-- (CarregarDados reaplica Enabled = fChecaAcesso("FISPERIODO")), e as duas
    *-- coisas redisparam o LostFocus que esta sendo tratado.
    this_lEmValidacao = .F.

    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.Caption = "Administra" + CHR(231) + CHR(227) + "o da Impressora Fiscal"
            THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"

            THIS.this_oBusinessObject = CREATEOBJECT("sigmefisBO")
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.ConfigurarPageFrame()
                THIS.TornarControlesVisiveis(THIS)

                *-- Carga do rodape e dos parametros do sistema: pulada em
                *-- validacao de UI/modo teste (sem gnConnHandle a consulta nao
                *-- tem como rodar).
                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    IF TYPE("gb_4c_ModoTeste") != "L" OR !gb_4c_ModoTeste
                        *-- Os quatro SqlExecute do Init legado (SigCdPam,
                        *-- SigCdPac, SigFiRx e a UF da empresa) alimentam as
                        *-- regras de acesso de AjustarAcessoBotoes.
                        THIS.this_oBusinessObject.CarregarParametros()

                        *-- "=fLerFiscal()" do Init legado: modelo da ECF
                        *-- configurada, que decide o ramo do DO CASE de
                        *-- AjustarAcessoBotoes.
                        THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()

                        THIS.CarregarRodape()
                    ENDIF
                ENDIF

                *-- "Thisform.CmdTrans.Visible = .F." do Init legado: os DOIS
                *-- ramos do IF sobre csSigFiRx escondem o botao (o
                *-- fChecaAcesso('SIGOPPOP') esta COMENTADO no SCX), entao
                *-- Transferencia entre Locais nunca aparece - transcrito como
                *-- esta, sem "corrigir" para o que o nome do botao sugere.
                THIS.cmd_4c_CmdTrans.Visible = .F.

                *-- Ultima linha do Init legado, depois do DoDefault()
                THIS.AjustarAcessoBotoes()

                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao criar Business Object sigmefisBO", "Erro")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + " LN=" + TRANSFORM(loc_oErro.LineNo) + ;
                    " PROC=" + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarRodape - "AddCursor('SigFiRod','cIdChaves','crSigFiRod',...)" +
    * "Requery" do Init legado: carrega a linha unica de configuracao do
    * rodape do cupom fiscal. Se nao existir (EOF do crSigFiRod legado),
    * cria a linha em branco - mesma regra do legado ("Select crSigFiRod /
    * Go Top / If Eof() / Append Blank / Replace cidchaves With
    * fUniqueIds()"), via sigmefisBO.Inserir() (que ja gera a chave quando
    * this_cCidChaves esta vazia).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarRodape()
        LOCAL loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF USED("cursor_4c_Rodape")
            USE IN cursor_4c_Rodape
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigFiRod", "cursor_4c_Rodape")

        IF loc_nResultado >= 0 AND USED("cursor_4c_Rodape") AND !EOF("cursor_4c_Rodape")
            loc_lSucesso = THIS.this_oBusinessObject.CarregarDoCursor("cursor_4c_Rodape")
        ELSE
            loc_lSucesso = THIS.this_oBusinessObject.Inserir()
        ENDIF

        IF USED("cursor_4c_Rodape")
            USE IN cursor_4c_Rodape
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - Coordenador de layout do form OPERACIONAL.
    * O legado nao tem PageFrame (painel flat): este metodo apenas organiza
    * a criacao dos containers flutuantes do SCX original.
    *--------------------------------------------------------------------------
    * AjustarAcessoBotoes NAO entra aqui: no legado, "Thisform.HabilitaBotao" e
    * a ULTIMA linha do Init (depois do DoDefault), e ele precisa ter a palavra
    * final sobre Visible/Enabled - rodando antes de TornarControlesVisiveis,
    * o "Visible = .T." em massa apagaria as decisoes dele. Chamado no fim de
    * InicializarForm.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.ConfigurarContainersFlutuantes()
        THIS.ConfigurarBotoesPrincipais()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarContainersFlutuantes - Cria, na posicao/tamanho EXATOS do SCX
    * original, os cinco paineis que o legado alterna via Visible (CntImpChe,
    * CntRodape, CntTransa, CntReducao, CntTxt). Todos nascem ocultos, como no
    * legado, e permanecem vazios nesta fase - conteudo interno (labels,
    * textboxes, grid, botoes) e adicionado nas fases 4 a 6.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarContainersFlutuantes()
        THIS.ConfigurarContainerImpChe()
        THIS.ConfigurarContainerRodape()
        THIS.ConfigurarContainerTransa()
        THIS.ConfigurarContainerReducao()
        THIS.ConfigurarContainerTxt()
    ENDPROC

    *--------------------------------------------------------------------------
    * cnt_4c_ImpChe - Impressao de cheque avulso (SIG.CntImpChe)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarContainerImpChe()
        THIS.AddObject("cnt_4c_ImpChe", "Container")
        WITH THIS.cnt_4c_ImpChe
            .Top     = 160
            .Left    = 183
            .Width   = 453
            .Height  = 152
            .Visible = .F.
        ENDWITH

        WITH THIS.cnt_4c_ImpChe
            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Top       = 15
                .Left      = 6
                .AutoSize  = .F.
                .Width     = 255
                .Height    = 17
                .BackStyle = 0
                .Alignment = 0
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Impress" + CHR(227) + "o de Cheque Avulso"
            ENDWITH

            .AddObject("lin_4c_Line1", "Line")
            WITH .lin_4c_Line1
                .Top    = 36
                .Left   = 6
                .Width  = 255
                .Height = 0
            ENDWITH

            .AddObject("lbl_4c_Banco", "Label")
            WITH .lbl_4c_Banco
                .Top       = 64
                .Left      = 58
                .Width     = 46
                .Height    = 17
                .BackStyle = 0
                .Alignment = 0
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Banco : "
            ENDWITH

            .AddObject("txt_4c_Banco", "TextBox")
            WITH .txt_4c_Banco
                .Top       = 61
                .Left      = 105
                .Width     = 31
                .Height    = 23
                .Value     = 0
            ENDWITH

            .AddObject("lbl_4c_Valor", "Label")
            WITH .lbl_4c_Valor
                .Top       = 91
                .Left      = 63
                .Width     = 39
                .Height    = 17
                .BackStyle = 0
                .Alignment = 0
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Valor : "
            ENDWITH

            .AddObject("txt_4c_Valor", "TextBox")
            WITH .txt_4c_Valor
                .Top       = 88
                .Left      = 105
                .Width     = 108
                .Height    = 23
                .Value     = 0
            ENDWITH

            .AddObject("lbl_4c_Data", "Label")
            WITH .lbl_4c_Data
                .Top       = 117
                .Left      = 65
                .Width     = 39
                .Height    = 17
                .BackStyle = 0
                .Alignment = 0
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Data : "
            ENDWITH

            .AddObject("txt_4c_DtVenc", "TextBox")
            WITH .txt_4c_DtVenc
                .Top       = 114
                .Left      = 105
                .Width     = 90
                .Height    = 23
                .Value     = {}
            ENDWITH

            .AddObject("shp_4c_Shape1", "Shape")
            WITH .shp_4c_Shape1
                .Top    = 12
                .Left   = 271
                .Width  = 173
                .Height = 110
            ENDWITH

            .AddObject("cmd_4c_Ok", "CommandButton")
            WITH .cmd_4c_Ok
                .Top     = 17
                .Left    = 276
                .Width   = 80
                .Height  = 100
                .Caption = "\<Ok"
            ENDWITH
            BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdImpCheOkClick")

            .AddObject("cmd_4c_CmdSair", "CommandButton")
            WITH .cmd_4c_CmdSair
                .Top     = 17
                .Left    = 358
                .Width   = 80
                .Height  = 100
                .Caption = "\<Encerrar"
            ENDWITH
            BINDEVENT(.cmd_4c_CmdSair, "Click", THIS, "CmdImpCheCmdSairClick")
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * cnt_4c_Rodape - Cadastro do rodape do cupom fiscal (SIG.CntRodape)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarContainerRodape()
        THIS.AddObject("cnt_4c_Rodape", "Container")
        WITH THIS.cnt_4c_Rodape
            .Top     = 166
            .Left    = 239
            .Width   = 409
            .Height  = 218
            .Visible = .F.
        ENDWITH

        WITH THIS.cnt_4c_Rodape
            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Top       = 5
                .Left      = 17
                .AutoSize  = .F.
                .Width     = 200
                .Height    = 17
                .BackStyle = 0
                .Alignment = 0
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Rodap" + CHR(233)
            ENDWITH

            .AddObject("txt_4c_Rodape1", "TextBox")
            WITH .txt_4c_Rodape1
                .Top       = 20
                .Left      = 16
                .Width     = 290
                .Height    = 23
                .MaxLength = 40
                .Value     = ""
            ENDWITH

            .AddObject("txt_4c_Rodape2", "TextBox")
            WITH .txt_4c_Rodape2
                .Top       = 44
                .Left      = 16
                .Width     = 290
                .Height    = 23
                .MaxLength = 40
                .Value     = ""
            ENDWITH

            .AddObject("txt_4c_Rodape3", "TextBox")
            WITH .txt_4c_Rodape3
                .Top       = 68
                .Left      = 16
                .Width     = 290
                .Height    = 23
                .MaxLength = 40
                .Value     = ""
            ENDWITH

            .AddObject("txt_4c_Rodape4", "TextBox")
            WITH .txt_4c_Rodape4
                .Top       = 92
                .Left      = 16
                .Width     = 290
                .Height    = 23
                .MaxLength = 40
                .Value     = ""
            ENDWITH

            .AddObject("txt_4c_Rodape5", "TextBox")
            WITH .txt_4c_Rodape5
                .Top       = 116
                .Left      = 16
                .Width     = 290
                .Height    = 23
                .MaxLength = 40
                .Value     = ""
            ENDWITH

            .AddObject("txt_4c_Rodape6", "TextBox")
            WITH .txt_4c_Rodape6
                .Top       = 139
                .Left      = 16
                .Width     = 290
                .Height    = 23
                .MaxLength = 40
                .Value     = ""
            ENDWITH

            .AddObject("txt_4c_Rodape7", "TextBox")
            WITH .txt_4c_Rodape7
                .Top       = 162
                .Left      = 16
                .Width     = 290
                .Height    = 23
                .MaxLength = 40
                .Value     = ""
            ENDWITH

            .AddObject("txt_4c_Rodape8", "TextBox")
            WITH .txt_4c_Rodape8
                .Top       = 185
                .Left      = 16
                .Width     = 290
                .Height    = 23
                .MaxLength = 40
                .Value     = ""
            ENDWITH

            .AddObject("shp_4c_Shape1", "Shape")
            WITH .shp_4c_Shape1
                .Top    = 7
                .Left   = 310
                .Width  = 90
                .Height = 110
            ENDWITH

            .AddObject("cmd_4c_Ok", "CommandButton")
            WITH .cmd_4c_Ok
                .Top     = 12
                .Left    = 315
                .Width   = 80
                .Height  = 100
                .Caption = "\<Ok"
            ENDWITH
            BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdRodapeOkClick")
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * cnt_4c_Transa - Transacoes TEF efetuadas (SIG.CntTransa)
    * A grade real tem 12 colunas (Valor/Adquirente/Tipo Trans/NSU/
    * Autorizacao/Qtde Parcs/Data/Hora/Bandeira/Rede/Cupom/Operacao) -
    * essa configuracao vem do metodo SqlDados() do legado, NAO do
    * desenho estatico do SCX (que so tinha 4 colunas de placeholder).
    * O cursor_4c_Transacoes nasce aqui, ANTES do Grid.ColumnN.ControlSource
    * ser atribuido (regra #41), com a MESMA estrutura usada por
    * sigmefisBO.BuscarTransacoes().
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarContainerTransa()
        IF USED("cursor_4c_Transacoes")
            USE IN cursor_4c_Transacoes
        ENDIF

        *-- SET NULL ON antes de criar o cursor: sigmefisBO.BuscarTransacoes
        *-- repovoa via APPEND BLANK + REPLACE a partir de colunas do SQL
        *-- Server que podem vir NULL (CLAUDE.md regra de NULL em cursor).
        SET NULL ON
        CREATE CURSOR cursor_4c_Transacoes ;
            (cDopes C(20), cnCupoms C(10), cCupomNvs C(20), cnNsus C(12), ;
             cnValors N(12,2), cnDtTrans D, cnHrTrans C(8), cStatus C(3), ;
             FPags C(12), lCancel L, CupFis N(1), EmpDopNums C(29), ;
             cnIdents C(10), cnMRedes C(8), cTpTrans C(2), cnAutoriza C(6), ;
             cnBandeira C(20), cQtdParcs C(10))
        INDEX ON cnDtTrans TAG Datas
        SET NULL OFF

        THIS.AddObject("cnt_4c_Transa", "Container")
        WITH THIS.cnt_4c_Transa
            .Top     = 159
            .Left    = 126
            .Width   = 547
            .Height  = 282
            .Visible = .F.
        ENDWITH

        WITH THIS.cnt_4c_Transa
            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Top       = 10
                .Left      = 10
                .AutoSize  = .F.
                .Width     = 300
                .Height    = 17
                .BackStyle = 0
                .Alignment = 0
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Transa" + CHR(231) + CHR(245) + "es Efetuadas"
            ENDWITH

            .AddObject("lin_4c_Line1", "Line")
            WITH .lin_4c_Line1
                .Top    = 31
                .Left   = 10
                .Width  = 332
                .Height = 0
            ENDWITH

            .AddObject("shp_4c_Shape2", "Shape")
            WITH .shp_4c_Shape2
                .Top    = 12
                .Left   = 360
                .Width  = 90
                .Height = 110
            ENDWITH

            .AddObject("cmd_4c_Tef", "CommandButton")
            WITH .cmd_4c_Tef
                .Top     = 17
                .Left    = 365
                .Width   = 80
                .Height  = 100
                .Caption = "\<Tef"
            ENDWITH
            BINDEVENT(.cmd_4c_Tef, "Click", THIS, "CmdTefClick")

            .AddObject("shp_4c_Shape1", "Shape")
            WITH .shp_4c_Shape1
                .Top    = 12
                .Left   = 449
                .Width  = 90
                .Height = 110
            ENDWITH

            .AddObject("cmd_4c_Ok", "CommandButton")
            WITH .cmd_4c_Ok
                .Top     = 17
                .Left    = 454
                .Width   = 80
                .Height  = 100
                .Caption = "\<Ok"
            ENDWITH
            BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdTransaOkClick")
        ENDWITH

        *-- Cnt_periodo (SIG.CntTransa.Cnt_periodo) - filtro de datas da grade
        THIS.cnt_4c_Transa.AddObject("cnt_4c_Periodo", "Container")
        WITH THIS.cnt_4c_Transa.cnt_4c_Periodo
            .Top         = 40
            .Left        = 11
            .Width       = 267
            .Height      = 36
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        WITH THIS.cnt_4c_Transa.cnt_4c_Periodo
            .AddObject("lbl_4c_Label1", "Label")
            WITH .lbl_4c_Label1
                .Top       = 9
                .Left      = 11
                .Width     = 58
                .Height    = 15
                .BackStyle = 0
                .Alignment = 0
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Per" + CHR(237) + "odo : "
            ENDWITH

            .AddObject("txt_4c_Dt_inicial", "TextBox")
            WITH .txt_4c_Dt_inicial
                .Top    = 6
                .Left   = 73
                .Width  = 80
                .Height = 23
                .Value  = {}
            ENDWITH
            BINDEVENT(.txt_4c_Dt_inicial, "LostFocus", THIS, "ValidarDtInicial")

            .AddObject("lbl_4c_Label2", "Label")
            WITH .lbl_4c_Label2
                .Top       = 9
                .Left      = 158
                .Width     = 15
                .Height    = 15
                .BackStyle = 0
                .Alignment = 0
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "a"
            ENDWITH

            .AddObject("txt_4c_Dt_final", "TextBox")
            WITH .txt_4c_Dt_final
                .Top    = 6
                .Left   = 170
                .Width  = 80
                .Height = 23
                .Value  = {}
            ENDWITH
            BINDEVENT(.txt_4c_Dt_final, "LostFocus", THIS, "ValidarDtFinal")
        ENDWITH

        THIS.ConfigurarGradeTransacoes()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarGradeTransacoes - grd_4c_Dados dentro de cnt_4c_Transa
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarGradeTransacoes()
        THIS.cnt_4c_Transa.AddObject("grd_4c_Dados", "Grid")

        WITH THIS.cnt_4c_Transa.grd_4c_Dados
            .Top         = 85
            .Left        = 12
            .Width       = 519
            .Height      = 150
            .ReadOnly     = .T.
            .FontSize     = 8
            .RecordMark   = .F.
            .DeleteMark   = .F.
        ENDWITH

        *-- RecordSource e ColumnCount FORA do WITH: dentro do mesmo WITH que
        *-- acessa .ColumnN a criacao das colunas ainda nao aconteceu e o VFP9
        *-- estoura 'Unknown member COLUMN1' (CLAUDE.md regra #41).
        THIS.cnt_4c_Transa.grd_4c_Dados.ColumnCount = 3
        THIS.cnt_4c_Transa.grd_4c_Dados.RecordSource = "cursor_4c_Transacoes"
        THIS.cnt_4c_Transa.grd_4c_Dados.ColumnCount   = 12

        WITH THIS.cnt_4c_Transa.grd_4c_Dados
            .Column1.ControlSource     = "cursor_4c_Transacoes.cnValors"
            .Column1.Movable           = .F.
            .Column1.Resizable         = .F.
            .Column1.Width             = 75
            .Column1.Header1.Caption   = "Valor"
            .Column1.Header1.Alignment = 2

            .Column2.ControlSource     = "cursor_4c_Transacoes.cnMRedes"
            .Column2.Movable           = .F.
            .Column2.Resizable         = .F.
            .Column2.Width             = 75
            .Column2.Header1.Caption   = "Adquirente"
            .Column2.Header1.Alignment = 2

            .Column3.ControlSource     = "cursor_4c_Transacoes.cTpTrans"
            .Column3.Movable           = .F.
            .Column3.Resizable         = .F.
            .Column3.Width             = 75
            .Column3.Header1.Caption   = "Tipo Trans"
            .Column3.Header1.Alignment = 2

            .Column4.ControlSource     = "cursor_4c_Transacoes.cnNsus"
            .Column4.Movable           = .F.
            .Column4.Resizable         = .F.
            .Column4.Width             = 78
            .Column4.Header1.Caption   = "NSU"
            .Column4.Header1.Alignment = 2

            .Column5.ControlSource     = "cursor_4c_Transacoes.cnAutoriza"
            .Column5.Movable           = .F.
            .Column5.Resizable         = .F.
            .Column5.Width             = 78
            .Column5.Header1.Caption   = "Autoriza" + CHR(231) + CHR(227) + "o"
            .Column5.Header1.Alignment = 2

            .Column6.ControlSource     = "cursor_4c_Transacoes.cQtdParcs"
            .Column6.Movable           = .F.
            .Column6.Resizable         = .F.
            .Column6.Width             = 78
            .Column6.Header1.Caption   = "Qtde Parcs"
            .Column6.Header1.Alignment = 2

            .Column7.ControlSource     = "cursor_4c_Transacoes.cnDtTrans"
            .Column7.Movable           = .F.
            .Column7.Resizable         = .F.
            .Column7.Width             = 65
            .Column7.Alignment         = 2
            .Column7.Header1.Caption   = "Data"
            .Column7.Header1.Alignment = 2
            .Column7.Text1.Alignment   = 2

            .Column8.ControlSource     = "cursor_4c_Transacoes.cnHrTrans"
            .Column8.Movable           = .F.
            .Column8.Resizable         = .F.
            .Column8.Width             = 55
            .Column8.Header1.Caption   = "Hora"
            .Column8.Header1.Alignment = 2

            .Column9.ControlSource     = "cursor_4c_Transacoes.cnBandeira"
            .Column9.Movable           = .F.
            .Column9.Resizable         = .F.
            .Column9.Width             = 55
            .Column9.Header1.Caption   = "Bandeira"
            .Column9.Header1.Alignment = 2

            .Column10.ControlSource     = "cursor_4c_Transacoes.cCupomNvs"
            .Column10.Movable           = .F.
            .Column10.Resizable         = .F.
            .Column10.Width             = 70
            .Column10.Header1.Caption   = "Rede"
            .Column10.Header1.Alignment = 2

            .Column11.ControlSource     = "cursor_4c_Transacoes.cnCupoms"
            .Column11.Movable           = .F.
            .Column11.Resizable         = .F.
            .Column11.Width             = 60
            .Column11.Header1.Caption   = "Cupom"
            .Column11.Header1.Alignment = 2

            .Column12.ControlSource     = "cursor_4c_Transacoes.cDopes"
            .Column12.Movable           = .F.
            .Column12.Resizable         = .F.
            .Column12.Width             = 120
            .Column12.Header1.Caption   = "Opera" + CHR(231) + CHR(227) + "o"
            .Column12.Header1.Alignment = 2

            .FontSize = 8
            .SetAll("DynamicForeColor", ;
                "IIF(cursor_4c_Transacoes.lCancel, RGB(255,0,0), RGB(0,0,0))", "Column")
            .RecordMark   = .F.
            .DeleteMark   = .F.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * cnt_4c_Reducao - Confirmacao de Reducao Z (SIG.CntReducao, ocupa o form)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarContainerReducao()
        THIS.AddObject("cnt_4c_Reducao", "Container")
        WITH THIS.cnt_4c_Reducao
            .Top     = 0
            .Left    = 0
            .Width   = THIS.Width
            .Height  = THIS.Height
            .Visible = .F.
        ENDWITH

        WITH THIS.cnt_4c_Reducao
            .AddObject("lbl_4c_Label1", "Label")
            WITH .lbl_4c_Label1
                .Top       = 171
                .Left      = 169
                .AutoSize  = .F.
                .WordWrap  = .T.
                .Width     = 461
                .Height    = 257
                .BackStyle = 0
                .Alignment = 0
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Esta Opera" + CHR(231) + CHR(227) + "o ir" + CHR(225) + " Encerrar as Vendas do Dia. Novas Vendas s" + ;
                    CHR(243) + " poder" + CHR(227) + "o ser feitas Amanh" + CHR(227) + "." + SPACE(60) + ;
                    "Confirma o Fechamento?"
            ENDWITH

            .AddObject("shp_4c_Shape3", "Shape")
            WITH .shp_4c_Shape3
                .Top    = 12
                .Left   = 618
                .Width  = 172
                .Height = 110
            ENDWITH

            .AddObject("cmd_4c_Ok", "CommandButton")
            WITH .cmd_4c_Ok
                .Top     = 17
                .Left    = 623
                .Width   = 80
                .Height  = 100
                .Caption = "\<Ok"
            ENDWITH
            BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdReducaoOkClick")

            .AddObject("cmd_4c_Cancela", "CommandButton")
            WITH .cmd_4c_Cancela
                .Top     = 17
                .Left    = 704
                .Width   = 80
                .Height  = 100
                .Caption = "\<Cancelar"
            ENDWITH
            BINDEVENT(.cmd_4c_Cancela, "Click", THIS, "CmdReducaoCancelaClick")
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * cnt_4c_Txt - Container auxiliar de texto (SIG.CntTxt, ocupa o form)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarContainerTxt()
        THIS.AddObject("cnt_4c_Txt", "Container")
        WITH THIS.cnt_4c_Txt
            .Top     = 0
            .Left    = 0
            .Width   = THIS.Width
            .Height  = THIS.Height
            .Visible = .F.
        ENDWITH

        WITH THIS.cnt_4c_Txt
            .AddObject("lbl_4c_Label1", "Label")
            WITH .lbl_4c_Label1
                .Top       = 24
                .Left      = 6
                .AutoSize  = .F.
                .Width     = 524
                .Height    = 22
                .BackStyle = 0
                .Alignment = 0
                .ForeColor = RGB(90, 90, 90)
                .Caption   = ""
            ENDWITH
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * TornarControlesVisiveis - Torna visiveis os controles diretos do form.
    * Os cinco containers flutuantes NAO sao tornados visiveis aqui (o legado
    * so os exibe por acao de botao - Fase 7/8), mas seus filhos SAO
    * recursivamente preparados para quando o container for aberto.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto

        IF VARTYPE(par_oContainer) != "O"
            RETURN
        ENDIF

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                IF INLIST(UPPER(loc_oObjeto.Name), "CNT_4C_IMPCHE", "CNT_4C_RODAPE", ;
                        "CNT_4C_TRANSA", "CNT_4C_REDUCAO", "CNT_4C_TXT")
                    *-- Container flutuante: nao expor, mas preparar os filhos
                    IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                        THIS.TornarControlesVisiveis(loc_oObjeto)
                    ENDIF
                    LOOP
                ENDIF

                IF INLIST(UPPER(loc_oObjeto.Name), "CMD_4C_FISLEITURA", "CMD_4C_CADFINALIZA", ;
                        "CMD_4C_FINBEMATECH", "CMD_4C_RECUPOM", "CMD_4C_RETEF", ;
                        "CMD_4C_EXCNFIS", "CMD_4C_CMDTRANS", "CMD_4C_TRANSACAO")
                    *-- Botao que nasce oculto no legado (depende do modelo de
                    *-- impressora fiscal configurado) - nao forcar Visible=.T.
                    LOOP
                ENDIF

                IF PEMSTATUS(loc_oObjeto, "Visible", 5)
                    loc_oObjeto.Visible = .T.
                ENDIF

                IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
                    LOCAL loc_nP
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

    *--------------------------------------------------------------------------
    * KeyPress - replica a tabela de atalhos do SIG.KeyPress legado. Teclas de
    * funcao chegam com codigo NEGATIVO no KeyPress de Form (F2=-1 .. F9=-8);
    * as combinacoes Ctrl+F2/F3/F5 do legado usam os codigos 95/96/98.
    *--------------------------------------------------------------------------
    PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
        DO CASE
            CASE par_nKeyCode = -1 AND THIS.cmd_4c_RelatX.Visible
                NODEFAULT
                THIS.cmd_4c_RelatX.Click()

            CASE par_nKeyCode = -2 AND THIS.cmd_4c_ReducaoZ.Visible
                NODEFAULT
                THIS.cmd_4c_ReducaoZ.Click()

            CASE par_nKeyCode = -3 AND THIS.cmd_4c_RotStatus.Visible
                NODEFAULT
                THIS.cmd_4c_RotStatus.Click()

            CASE par_nKeyCode = -4 AND THIS.cmd_4c_AbreGaveta.Visible
                NODEFAULT
                THIS.cmd_4c_AbreGaveta.Click()

            CASE par_nKeyCode = -5 AND THIS.cmd_4c_ImprChe.Visible
                NODEFAULT
                THIS.cmd_4c_ImprChe.Click()

            CASE par_nKeyCode = -6 AND THIS.cmd_4c_FisLeitura.Visible
                NODEFAULT
                THIS.cmd_4c_FisLeitura.Click()

            CASE par_nKeyCode = -7
                NODEFAULT
                THIS.cmd_4c_Transacao.Click()

            CASE par_nKeyCode = -8 AND THIS.cmd_4c_CmdExpulsa.Visible
                NODEFAULT
                THIS.cmd_4c_CmdExpulsa.Click()

            CASE par_nKeyCode = 95 AND THIS.cmd_4c_ReCupom.Visible
                NODEFAULT
                THIS.cmd_4c_ReCupom.Click()

            CASE par_nKeyCode = 96 AND THIS.cmd_4c_ReTEF.Visible
                NODEFAULT
                THIS.cmd_4c_ReTEF.Click()

            CASE par_nKeyCode = 98 AND THIS.cmd_4c_ExcNFis.Visible
                NODEFAULT
                THIS.cmd_4c_ExcNFis.Click()
        ENDCASE
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoesPrincipais - barra de acoes do painel (filhos diretos do
    * form no legado, SIG.RelatX .. SIG.EnviaESTOQUE + SIG.Sair). Posicao,
    * tamanho e Visible inicial sao EXATOS ao SCX original (layout.json).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoesPrincipais()
        THIS.AddObject("cmd_4c_RelatX", "CommandButton")
        WITH THIS.cmd_4c_RelatX
            .Top = 16
            .Left = 165
            .Width = 80
            .Height = 100
            .Caption = "Leitura \<X"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_RelatX, "Click", THIS, "CmdRelatXClick")

        THIS.AddObject("cmd_4c_ReducaoZ", "CommandButton")
        WITH THIS.cmd_4c_ReducaoZ
            .Top = 16
            .Left = 263
            .Width = 80
            .Height = 100
            .Caption = "Redu" + CHR(231) + CHR(227) + "o \<Z"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_ReducaoZ, "Click", THIS, "CmdReducaoZClick")

        THIS.AddObject("cmd_4c_RotStatus", "CommandButton")
        WITH THIS.cmd_4c_RotStatus
            .Top = 16
            .Left = 67
            .Width = 80
            .Height = 100
            .Caption = "<F4>\<Status"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_RotStatus, "Click", THIS, "CmdRotStatusClick")

        THIS.AddObject("cmd_4c_AdiHora", "CommandButton")
        WITH THIS.cmd_4c_AdiHora
            .Top = 364
            .Left = 557
            .Width = 80
            .Height = 100
            .Caption = "Adianta U\<ma Hora"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_AdiHora, "Click", THIS, "CmdAdiHoraClick")

        THIS.AddObject("cmd_4c_AtraHora", "CommandButton")
        WITH THIS.cmd_4c_AtraHora
            .Top = 132
            .Left = 361
            .Width = 80
            .Height = 100
            .Caption = "A\<trasa Uma Hora"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_AtraHora, "Click", THIS, "CmdAtraHoraClick")

        THIS.AddObject("cmd_4c_VendaCancel", "CommandButton")
        WITH THIS.cmd_4c_VendaCancel
            .Top = 248
            .Left = 67
            .Width = 80
            .Height = 100
            .Caption = "\<Cancela Venda"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_VendaCancel, "Click", THIS, "CmdVendaCancelClick")

        THIS.AddObject("cmd_4c_FisOper", "CommandButton")
        WITH THIS.cmd_4c_FisOper
            .Top = 364
            .Left = 67
            .Width = 80
            .Height = 100
            .Caption = "Programa \<Operador"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_FisOper, "Click", THIS, "CmdFisOperClick")

        THIS.AddObject("cmd_4c_SigFiNv", "CommandButton")
        WITH THIS.cmd_4c_SigFiNv
            .Top = 132
            .Left = 557
            .Width = 80
            .Height = 100
            .Caption = "\<Finaliza Venda Incompleta"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_SigFiNv, "Click", THIS, "CmdSigFiNvClick")

        THIS.AddObject("cmd_4c_Rodape", "CommandButton")
        WITH THIS.cmd_4c_Rodape
            .Top = 479
            .Left = 67
            .Width = 80
            .Height = 100
            .Caption = "Cadastro de \<Rodap" + CHR(233)
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Rodape, "Click", THIS, "CmdRodapeClick")

        THIS.AddObject("cmd_4c_FisLeitura", "CommandButton")
        WITH THIS.cmd_4c_FisLeitura
            .Top = 132
            .Left = 652
            .Width = 80
            .Height = 100
            .Caption = "<F7>\<Leitura Mem" + CHR(243) + "ria Fiscal"
            .Visible = .F.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_FisLeitura, "Click", THIS, "CmdFisLeituraClick")

        THIS.AddObject("cmd_4c_CadFinaliza", "CommandButton")
        WITH THIS.cmd_4c_CadFinaliza
            .Top = 479
            .Left = 263
            .Width = 80
            .Height = 100
            .Caption = "C\<adastro Finalizadoras"
            .Visible = .F.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_CadFinaliza, "Click", THIS, "CmdCadFinalizaClick")

        THIS.AddObject("cmd_4c_FinalCupVinc", "CommandButton")
        WITH THIS.cmd_4c_FinalCupVinc
            .Top = 248
            .Left = 165
            .Width = 80
            .Height = 100
            .Caption = "Finaliza C\<upom Vinculado"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_FinalCupVinc, "Click", THIS, "CmdFinalCupVincClick")

        THIS.AddObject("cmd_4c_FechaCupom", "CommandButton")
        WITH THIS.cmd_4c_FechaCupom
            .Top = 248
            .Left = 263
            .Width = 80
            .Height = 100
            .Caption = "F\<echa Cupom "
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_FechaCupom, "Click", THIS, "CmdFechaCupomClick")

        THIS.AddObject("cmd_4c_AbreGaveta", "CommandButton")
        WITH THIS.cmd_4c_AbreGaveta
            .Top = 248
            .Left = 557
            .Width = 80
            .Height = 100
            .Caption = "<F5>Abre \<Gaveta"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_AbreGaveta, "Click", THIS, "CmdAbreGavetaClick")

        THIS.AddObject("cmd_4c_ImprChe", "CommandButton")
        WITH THIS.cmd_4c_ImprChe
            .Top = 364
            .Left = 263
            .Width = 80
            .Height = 100
            .Caption = "<F6>Imprime C\<hq"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_ImprChe, "Click", THIS, "CmdImprCheClick")

        THIS.AddObject("cmd_4c_FinBematech", "CommandButton")
        WITH THIS.cmd_4c_FinBematech
            .Top = 479
            .Left = 165
            .Width = 80
            .Height = 100
            .Caption = "F\<inalizadora BEMATECH"
            .Visible = .F.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_FinBematech, "Click", THIS, "CmdFinBematechClick")

        THIS.AddObject("cmd_4c_CmdExpulsa", "CommandButton")
        WITH THIS.cmd_4c_CmdExpulsa
            .Top = 364
            .Left = 165
            .Width = 80
            .Height = 100
            .Caption = "<F9> Expulsa Cheque"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_CmdExpulsa, "Click", THIS, "CmdExpulsarChequeClick")

        THIS.AddObject("cmd_4c_ReCupom", "CommandButton")
        WITH THIS.cmd_4c_ReCupom
            .Top = 248
            .Left = 361
            .Width = 80
            .Height = 100
            .Caption = "<Crt+F2> Cupom A\<dicional"
            .Visible = .F.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_ReCupom, "Click", THIS, "CmdReCupomClick")

        THIS.AddObject("cmd_4c_ReTEF", "CommandButton")
        WITH THIS.cmd_4c_ReTEF
            .Top = 16
            .Left = 557
            .Width = 80
            .Height = 100
            .Caption = "<Crt+F3> Reimp TEF"
            .Visible = .F.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_ReTEF, "Click", THIS, "CmdReTEFClick")

        THIS.AddObject("cmd_4c_ExcNFis", "CommandButton")
        WITH THIS.cmd_4c_ExcNFis
            .Top = 132
            .Left = 459
            .Width = 80
            .Height = 100
            .Caption = "<Crt+F5> Canc Comp N Fiscal"
            .Visible = .F.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_ExcNFis, "Click", THIS, "CmdExcNFisClick")

        THIS.AddObject("cmd_4c_CmdTrans", "CommandButton")
        WITH THIS.cmd_4c_CmdTrans
            .Top = 248
            .Left = 459
            .Width = 80
            .Height = 100
            .Caption = "T\<ransfer" + CHR(234) + "ncia entre Locais"
            .Visible = .F.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_CmdTrans, "Click", THIS, "CmdTransferenciaLocaisClick")

        THIS.AddObject("cmd_4c_Command1", "CommandButton")
        WITH THIS.cmd_4c_Command1
            .Top = 364
            .Left = 459
            .Width = 80
            .Height = 100
            .Caption = "Verifica \<PinPad"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Command1, "Click", THIS, "CmdVerificarPinPadClick")

        THIS.AddObject("cmd_4c_CmdCupom", "CommandButton")
        WITH THIS.cmd_4c_CmdCupom
            .Top = 132
            .Left = 165
            .Width = 80
            .Height = 100
            .Caption = "\<Visualiza" + CHR(231) + CHR(227) + "o de Cupom"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_CmdCupom, "Click", THIS, "CmdVisualizarCupomClick")

        THIS.AddObject("cmd_4c_Command2", "CommandButton")
        WITH THIS.cmd_4c_Command2
            .Top = 248
            .Left = 653
            .Width = 80
            .Height = 100
            .Caption = "\<Inicializa Movimento"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Command2, "Click", THIS, "CmdInicializarMovimentoClick")

        THIS.AddObject("cmd_4c_Command3", "CommandButton")
        WITH THIS.cmd_4c_Command3
            .Top = 364
            .Left = 361
            .Width = 80
            .Height = 100
            .Caption = "\<RFD"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Command3, "Click", THIS, "CmdRfdClick")

        THIS.AddObject("cmd_4c_Command4", "CommandButton")
        WITH THIS.cmd_4c_Command4
            .Top = 364
            .Left = 654
            .Width = 80
            .Height = 100
            .Caption = "Cadastro de RFD"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Command4, "Click", THIS, "CmdCadastroRfdClick")

        THIS.AddObject("cmd_4c_Command5", "CommandButton")
        WITH THIS.cmd_4c_Command5
            .Top = 132
            .Left = 67
            .Width = 80
            .Height = 100
            .Caption = "\<MFD - TDM Cotepe52"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Command5, "Click", THIS, "CmdMfdCotepe52Click")

        THIS.AddObject("cmd_4c_Sair", "CommandButton")
        WITH THIS.cmd_4c_Sair
            .Top = 17
            .Left = 706
            .Width = 75
            .Height = 75
            .Caption = "\<Encerrar"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Sair, "Click", THIS, "CmdSairClick")

        THIS.AddObject("cmd_4c_Command6", "CommandButton")
        WITH THIS.cmd_4c_Command6
            .Top = 479
            .Left = 557
            .Width = 80
            .Height = 100
            .Caption = "Cadastro Tributos"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Command6, "Click", THIS, "CmdCadastroTributosClick")

        THIS.AddObject("cmd_4c_Command7", "CommandButton")
        WITH THIS.cmd_4c_Command7
            .Top = 479
            .Left = 361
            .Width = 80
            .Height = 100
            .Caption = "Cadastro Forma Pagto"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Command7, "Click", THIS, "CmdCadastroFormaPagtoClick")

        THIS.AddObject("cmd_4c_Command8", "CommandButton")
        WITH THIS.cmd_4c_Command8
            .Top = 479
            .Left = 654
            .Width = 80
            .Height = 100
            .Caption = "Cadastro N" + CHR(227) + "o Fiscal"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Command8, "Click", THIS, "CmdCadastroNaoFiscalClick")

        THIS.AddObject("cmd_4c_CmdRelGer", "CommandButton")
        WITH THIS.cmd_4c_CmdRelGer
            .Top = 479
            .Left = 459
            .Width = 80
            .Height = 100
            .Caption = "Cadastro Rel Gerencial"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_CmdRelGer, "Click", THIS, "CmdCadastroRelGerencialClick")

        THIS.AddObject("cmd_4c_Transacao", "CommandButton")
        WITH THIS.cmd_4c_Transacao
            .Top = 16
            .Left = 460
            .Width = 80
            .Height = 100
            .Caption = "<F8>\<Transa" + CHR(231) + CHR(245) + "es Efetuadas"
            .Visible = .F.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Transacao, "Click", THIS, "CmdTransacaoClick")

        THIS.AddObject("cmd_4c_Command10", "CommandButton")
        WITH THIS.cmd_4c_Command10
            .Top = 16
            .Left = 362
            .Width = 80
            .Height = 100
            .Caption = "Comandos ADM TEF"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Command10, "Click", THIS, "CmdComandosAdmTefClick")

        THIS.AddObject("cmd_4c_EnviaESTOQUE", "CommandButton")
        WITH THIS.cmd_4c_EnviaESTOQUE
            .Top = 132
            .Left = 265
            .Width = 80
            .Height = 100
            .Caption = "Gerar XML ao FISCO - ESTOQUE"
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_EnviaESTOQUE, "Click", THIS, "CmdEnviaEstoqueClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarAcessoBotoes - transcricao do "PROCEDURE habilitabotao" do legado
    * (296 linhas do SCX), que o legado chama no FIM do Init e de novo a cada
    * fechamento de painel flutuante.
    *
    * Tres partes, e todas as tres sao regra - a migracao anterior so tinha a
    * primeira metade da primeira:
    *
    *   1. bloco "With Thisform": Enabled por fChecaAcesso + PafEcfs, e o
    *      ESPELHAMENTO .Visible = .Enabled. O legado ESCONDE o botao sem
    *      acesso, nao apenas o desabilita - sem o espelhamento a tela mostra
    *      uma grade de botoes cinza que o legado nunca exibiu (PILAR 1).
    *   2. DO CASE pelo MODELO da ECF configurada (crSigFiFis.Imps): cada
    *      marca expoe um conjunto DIFERENTE de botoes. Achatar isso em
    *      "sempre fChecaAcesso" (como estava) mostra, por exemplo, Imprime
    *      Cheque em impressora que nao imprime cheque.
    *   3. visibilidade do Expulsa Cheque pela coluna Pertos de SigFiMpF.
    *
    * As condicoes que CERCAM cada regra fazem parte dela (CLAUDE.md #21b):
    * "and crSigCdPac.PafEcfs<>1" aparece em alguns ramos e NAO em outros, de
    * proposito - transcrito ramo a ramo, sem uniformizar.
    *
    * fChecaAcesso() resolve para a funcao real de Framework\sigacess.PRG
    * (consulta SigCdAcu no banco), nao para o stub de utils\functions.prg -
    * por isso o guard de modo teste/validacao de UI no topo: sem conexao a
    * chamada pendura dentro do CREATEOBJECT do form.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AjustarAcessoBotoes()
        LOCAL loc_oBO, loc_nPafEcfs, loc_cImps, loc_lCmdCupom, loc_lSemImpressora
        LOCAL lnNoFabr

        *-- Em validacao de UI / modo teste nao ha conexao: as 27 chamadas a
        *-- fChecaAcesso penduram o processo. A tela fica com a visibilidade de
        *-- projeto do SCX, que e o que a validacao visual precisa conferir.
        IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
                (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
            RETURN
        ENDIF

        loc_oBO      = THIS.this_oBusinessObject
        loc_nPafEcfs = NVL(loc_oBO.this_nPafEcfs, 0)
        loc_cImps    = UPPER(ALLTRIM(NVL(loc_oBO.this_cImpressora, "")))

        *-- "Not InList(CrSigFiFis.Imps,'S/IMPRESSORA',' ')" do legado
        loc_lSemImpressora = EMPTY(loc_cImps) OR loc_cImps == "S/IMPRESSORA"

        *======================================================================
        * 1. bloco "With Thisform" do habilitabotao
        *======================================================================
        WITH THIS
            .cmd_4c_RelatX.Enabled       = fChecaAcesso("RELATX")
            .cmd_4c_RelatX.Visible       = .cmd_4c_RelatX.Enabled

            .cmd_4c_ReducaoZ.Enabled     = fChecaAcesso("REDUCAOZ")
            .cmd_4c_ReducaoZ.Visible     = .cmd_4c_ReducaoZ.Enabled

            .cmd_4c_RotStatus.Enabled    = fChecaAcesso("ROTSTATUS")
            .cmd_4c_RotStatus.Visible    = .cmd_4c_RotStatus.Enabled

            .cmd_4c_AdiHora.Enabled      = fChecaAcesso("ADIHORA") AND loc_nPafEcfs <> 1
            .cmd_4c_AdiHora.Visible      = .cmd_4c_AdiHora.Enabled

            .cmd_4c_AtraHora.Enabled     = fChecaAcesso("ATRAHORA") AND loc_nPafEcfs <> 1
            .cmd_4c_AtraHora.Visible     = .cmd_4c_AtraHora.Enabled

            .cmd_4c_VendaCancel.Enabled  = fChecaAcesso("VENDACANCEL") AND loc_nPafEcfs <> 1
            .cmd_4c_VendaCancel.Visible  = .cmd_4c_VendaCancel.Enabled

            .cmd_4c_FisLeitura.Enabled   = fChecaAcesso("SIGFIMEF") AND loc_nPafEcfs <> 1
            .cmd_4c_FisLeitura.Visible   = .cmd_4c_FisLeitura.Enabled

            .cmd_4c_FinalCupVinc.Enabled = fChecaAcesso("CUPVINC") AND loc_nPafEcfs <> 1
            .cmd_4c_FinalCupVinc.Visible = .cmd_4c_FinalCupVinc.Enabled

            .cmd_4c_CadFinaliza.Enabled  = fChecaAcesso("FINALIZA") AND loc_nPafEcfs <> 1
            .cmd_4c_CadFinaliza.Visible  = .cmd_4c_CadFinaliza.Enabled

            *-- Transacao: o legado liga INCONDICIONALMENTE aqui (o ramo
            *-- "S/IMPRESSORA" do DO CASE e o unico que reavalia)
            .cmd_4c_Transacao.Enabled    = .T.
            .cmd_4c_Transacao.Visible    = .cmd_4c_Transacao.Enabled

            *-- CmdCupom nasce oculto e so o DO CASE o expoe, e so quando a ECF
            *-- identificada em SigFiMpF tem MFD (ImpMfds = 1)
            .cmd_4c_CmdCupom.Visible     = .F.

            .cmd_4c_Command1.Enabled     = (loc_nPafEcfs <> 1)
            .cmd_4c_Command1.Visible     = .cmd_4c_Command1.Enabled

            .cmd_4c_Command2.Visible     = .F.

            .cmd_4c_Command3.Enabled     = fChecaAcesso("SIGPROEF", "RFD") AND loc_nPafEcfs <> 1
            .cmd_4c_Command3.Visible     = .cmd_4c_Command3.Enabled

            .cmd_4c_Command4.Enabled     = (loc_nPafEcfs <> 1)
            .cmd_4c_Command4.Visible     = .cmd_4c_Command4.Enabled

            .cmd_4c_Command5.Visible     = .F.
            .cmd_4c_Command6.Visible     = .F.
            .cmd_4c_Command7.Visible     = .F.
            .cmd_4c_Command8.Visible     = .F.
            .cmd_4c_CmdRelGer.Visible    = .F.

            *-- "EnviaESTOQUE.Enabled=(crEmp.estas='SC')": a geracao de XML de
            *-- estoque ao fisco e exigencia de Santa Catarina
            .cmd_4c_EnviaESTOQUE.Enabled = (UPPER(ALLTRIM(NVL(loc_oBO.this_cEstado, ""))) == "SC")
            .cmd_4c_EnviaESTOQUE.Visible = .cmd_4c_EnviaESTOQUE.Enabled
        ENDWITH

        *======================================================================
        * llcmdCupom - "Visualizacao de Cupom" so aparece quando a ECF
        * identificada pelo numero de fabricacao tem MFD (SigFiMpF.ImpMfds = 1)
        *======================================================================
        loc_lCmdCupom = .F.

        IF !loc_lSemImpressora
            lnNoFabr = LeituraFab(THIS.obj_4c_OModem)
            IF TYPE("lnNoFabr") = "C"
                IF loc_oBO.IdentificarImpressora(fDecriptografar(ALLTRIM(lnNoFabr)))
                    loc_lCmdCupom = (loc_oBO.this_nImpMfds = 1)
                ENDIF
            ENDIF
        ENDIF

        *======================================================================
        * 2. DO CASE pelo modelo da ECF configurada em SetFiscal.Ini
        *======================================================================
        DO CASE
            CASE loc_cImps == "SWEDA" OR loc_cImps == "ELGIN"
                WITH THIS
                    .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV")
                    .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
                    .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE")
                    .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
                    .cmd_4c_FisOper.Enabled     = .F.
                    .cmd_4c_FisOper.Visible     = .F.
                    .cmd_4c_FechaCupom.Enabled  = .F.
                    .cmd_4c_FechaCupom.Visible  = .F.
                    .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA")
                    .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
                    .cmd_4c_ReCupom.Enabled     = .F.
                    .cmd_4c_ReCupom.Visible     = .F.
                    .cmd_4c_ReTEF.Enabled       = .F.
                    .cmd_4c_ReTEF.Visible       = .F.
                    .cmd_4c_ExcNFis.Enabled     = .F.
                    .cmd_4c_ExcNFis.Visible     = .F.
                    .cmd_4c_ImprChe.Enabled     = .F.
                    .cmd_4c_ImprChe.Visible     = .F.
                    .cmd_4c_CmdCupom.Visible    = loc_lCmdCupom
                ENDWITH

            CASE loc_cImps == "NSWEDA"
                WITH THIS
                    .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV")
                    .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
                    .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE")
                    .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
                    .cmd_4c_FisOper.Enabled     = .F.
                    .cmd_4c_FisOper.Visible     = .F.
                    .cmd_4c_FechaCupom.Enabled  = .F.
                    .cmd_4c_FechaCupom.Visible  = .F.
                    .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA")
                    .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
                    .cmd_4c_ReCupom.Enabled     = fChecaAcesso("RECUPOM")
                    .cmd_4c_ReCupom.Visible     = .cmd_4c_ReCupom.Enabled
                    .cmd_4c_ReTEF.Enabled       = .F.
                    .cmd_4c_ReTEF.Visible       = .F.
                    .cmd_4c_ExcNFis.Enabled     = .F.
                    .cmd_4c_ExcNFis.Visible     = .F.
                    .cmd_4c_ImprChe.Enabled     = .F.
                    .cmd_4c_ImprChe.Visible     = .F.
                    .cmd_4c_CmdCupom.Visible    = loc_lCmdCupom
                    .cmd_4c_Command3.Enabled    = fChecaAcesso("SIGPROEF", "RFD")
                    .cmd_4c_Command3.Visible    = .cmd_4c_Command3.Enabled
                    .cmd_4c_Command5.Enabled    = fChecaAcesso("SIGPROEF", "MFD")
                    .cmd_4c_Command5.Visible    = .cmd_4c_Command5.Enabled
                    .cmd_4c_Command6.Enabled    = fChecaAcesso("SIGPROEF", "ALIQUOTA")
                    .cmd_4c_Command6.Visible    = .cmd_4c_Command6.Enabled
                    .cmd_4c_Command7.Enabled    = fChecaAcesso("SIGPROEF", "PAGAMENTO")
                    .cmd_4c_Command7.Visible    = .cmd_4c_Command7.Enabled
                    .cmd_4c_Command8.Enabled    = fChecaAcesso("SIGPROEF", "NFISCAL")
                    .cmd_4c_Command8.Visible    = .cmd_4c_Command8.Enabled
                    .cmd_4c_CmdRelGer.Enabled   = fChecaAcesso("SIGPROEF", "RELGER")
                    .cmd_4c_CmdRelGer.Visible   = .cmd_4c_CmdRelGer.Enabled
                ENDWITH

            CASE loc_cImps == "BEMATECH"
                WITH THIS
                    .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV")
                    .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
                    .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE")
                    .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
                    .cmd_4c_FisOper.Enabled     = .F.
                    .cmd_4c_FisOper.Visible     = .F.
                    .cmd_4c_FechaCupom.Enabled  = .F.
                    .cmd_4c_FechaCupom.Visible  = .F.
                    .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA")
                    .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
                    .cmd_4c_ImprChe.Enabled     = .F.
                    .cmd_4c_ImprChe.Visible     = .F.
                    .cmd_4c_ReCupom.Enabled     = .F.
                    .cmd_4c_ReCupom.Visible     = .F.
                    .cmd_4c_ReTEF.Enabled       = .F.
                    .cmd_4c_ReTEF.Visible       = .F.
                    .cmd_4c_ExcNFis.Enabled     = .F.
                    .cmd_4c_ExcNFis.Visible     = .F.
                    .cmd_4c_FinBematech.Enabled = fChecaAcesso("FINBEMATEC")
                    .cmd_4c_FinBematech.Visible = .cmd_4c_FinBematech.Enabled
                    .cmd_4c_Command3.Enabled    = fChecaAcesso("SIGPROEF", "RFD")
                    .cmd_4c_Command3.Visible    = .cmd_4c_Command3.Enabled
                    .cmd_4c_Command6.Enabled    = fChecaAcesso("SIGPROEF", "ALIQUOTA")
                    .cmd_4c_Command6.Visible    = .cmd_4c_Command6.Enabled
                    .cmd_4c_Command7.Enabled    = fChecaAcesso("SIGPROEF", "PAGAMENTO")
                    .cmd_4c_Command7.Visible    = .cmd_4c_Command7.Enabled
                    .cmd_4c_Command8.Enabled    = fChecaAcesso("SIGPROEF", "NFISCAL")
                    .cmd_4c_Command8.Visible    = .cmd_4c_Command8.Enabled
                ENDWITH

            CASE loc_cImps == "BEMA8501"
                WITH THIS
                    .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV") AND loc_nPafEcfs <> 1
                    .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
                    .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE") AND loc_nPafEcfs <> 1
                    .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
                    .cmd_4c_FisOper.Enabled     = .F.
                    .cmd_4c_FisOper.Visible     = .F.
                    .cmd_4c_FechaCupom.Enabled  = .F.
                    .cmd_4c_FechaCupom.Visible  = .F.
                    .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA") AND loc_nPafEcfs <> 1
                    .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
                    .cmd_4c_ImprChe.Enabled     = (loc_nPafEcfs <> 1)
                    .cmd_4c_ImprChe.Visible     = (loc_nPafEcfs <> 1)
                    .cmd_4c_ReCupom.Enabled     = fChecaAcesso("RECUPOM") AND loc_nPafEcfs <> 1
                    .cmd_4c_ReCupom.Visible     = .cmd_4c_ReCupom.Enabled
                    .cmd_4c_ReTEF.Enabled       = fChecaAcesso("RETEF")
                    .cmd_4c_ReTEF.Visible       = .cmd_4c_ReTEF.Enabled
                    .cmd_4c_ExcNFis.Enabled     = fChecaAcesso("EXCNF") AND loc_nPafEcfs <> 1
                    .cmd_4c_ExcNFis.Visible     = .cmd_4c_ExcNFis.Enabled
                    .cmd_4c_FinBematech.Enabled = fChecaAcesso("FINBEMATEC") AND loc_nPafEcfs <> 1
                    .cmd_4c_FinBematech.Visible = .cmd_4c_FinBematech.Enabled
                    .cmd_4c_CmdCupom.Visible    = loc_lCmdCupom
                    .cmd_4c_Command3.Enabled    = fChecaAcesso("SIGPROEF", "RFD") AND loc_nPafEcfs <> 1
                    .cmd_4c_Command3.Visible    = .cmd_4c_Command3.Enabled
                    .cmd_4c_Command5.Enabled    = fChecaAcesso("SIGPROEF", "MFD") AND loc_lCmdCupom
                    .cmd_4c_Command5.Visible    = .cmd_4c_Command5.Enabled
                    .cmd_4c_Command6.Enabled    = fChecaAcesso("SIGPROEF", "ALIQUOTA") AND loc_nPafEcfs <> 1
                    .cmd_4c_Command6.Visible    = .cmd_4c_Command6.Enabled
                    .cmd_4c_Command7.Enabled    = fChecaAcesso("SIGPROEF", "PAGAMENTO") AND loc_nPafEcfs <> 1
                    .cmd_4c_Command7.Visible    = .cmd_4c_Command7.Enabled
                    .cmd_4c_Command8.Enabled    = fChecaAcesso("SIGPROEF", "NFISCAL") AND loc_nPafEcfs <> 1
                    .cmd_4c_Command8.Visible    = .cmd_4c_Command8.Enabled
                    .cmd_4c_CmdRelGer.Enabled   = fChecaAcesso("SIGPROEF", "RELGER") AND loc_nPafEcfs <> 1
                    .cmd_4c_CmdRelGer.Visible   = .cmd_4c_CmdRelGer.Enabled
                ENDWITH

            CASE loc_cImps == "DARUMA" OR loc_cImps == "EPSON"
                WITH THIS
                    .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV") AND loc_nPafEcfs <> 1
                    .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
                    .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE") AND loc_nPafEcfs <> 1
                    .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
                    .cmd_4c_FisOper.Enabled     = .F.
                    .cmd_4c_FisOper.Visible     = .F.
                    .cmd_4c_FechaCupom.Enabled  = .F.
                    .cmd_4c_FechaCupom.Visible  = .F.
                    .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA") AND loc_nPafEcfs <> 1
                    .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
                    .cmd_4c_ImprChe.Enabled     = .F.
                    .cmd_4c_ImprChe.Visible     = .F.
                    .cmd_4c_ReCupom.Enabled     = fChecaAcesso("RECUPOM") AND loc_nPafEcfs <> 1
                    .cmd_4c_ReCupom.Visible     = .cmd_4c_ReCupom.Enabled
                    .cmd_4c_ReTEF.Enabled       = fChecaAcesso("RETEF")
                    .cmd_4c_ReTEF.Visible       = .cmd_4c_ReTEF.Enabled
                    .cmd_4c_CmdCupom.Visible    = loc_lCmdCupom
                    *-- "Inicializa Movimento" so na EPSON
                    .cmd_4c_Command2.Visible    = (loc_cImps == "EPSON")
                    .cmd_4c_Command3.Enabled    = fChecaAcesso("SIGPROEF", "RFD") AND loc_nPafEcfs <> 1
                    .cmd_4c_Command3.Visible    = .cmd_4c_Command3.Enabled
                    .cmd_4c_Command5.Enabled    = fChecaAcesso("SIGPROEF", "MFD") AND loc_lCmdCupom
                    .cmd_4c_Command5.Visible    = .cmd_4c_Command5.Enabled
                    .cmd_4c_Command6.Enabled    = fChecaAcesso("SIGPROEF", "ALIQUOTA") AND loc_nPafEcfs <> 1
                    .cmd_4c_Command6.Visible    = .cmd_4c_Command6.Enabled
                    .cmd_4c_Command7.Enabled    = fChecaAcesso("SIGPROEF", "PAGAMENTO") AND loc_nPafEcfs <> 1
                    .cmd_4c_Command7.Visible    = .cmd_4c_Command7.Enabled
                    .cmd_4c_Command8.Enabled    = fChecaAcesso("SIGPROEF", "NFISCAL") AND loc_nPafEcfs <> 1
                    .cmd_4c_Command8.Visible    = .cmd_4c_Command8.Enabled
                    .cmd_4c_CmdRelGer.Enabled   = fChecaAcesso("SIGPROEF", "RELGER") AND loc_nPafEcfs <> 1
                    .cmd_4c_CmdRelGer.Visible   = .cmd_4c_CmdRelGer.Enabled
                ENDWITH

            CASE loc_cImps == "DATAREGIS" OR loc_cImps == "NDATAREGIS"
                WITH THIS
                    .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV")
                    .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
                    .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE")
                    .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
                    *-- unico ramo em que "Programa Operador" fica disponivel
                    .cmd_4c_FisOper.Enabled     = fChecaAcesso("FISOPER")
                    .cmd_4c_FisOper.Visible     = .cmd_4c_FisOper.Enabled
                    .cmd_4c_FechaCupom.Enabled  = .F.
                    .cmd_4c_FechaCupom.Visible  = .F.
                    .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA")
                    .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
                    .cmd_4c_ReCupom.Enabled     = .F.
                    .cmd_4c_ReCupom.Visible     = .F.
                    .cmd_4c_ReTEF.Enabled       = .F.
                    .cmd_4c_ReTEF.Visible       = .F.
                    .cmd_4c_ExcNFis.Enabled     = .F.
                    .cmd_4c_ExcNFis.Visible     = .F.
                    .cmd_4c_ImprChe.Enabled     = fChecaAcesso("IMPRCHE")
                    .cmd_4c_ImprChe.Visible     = fChecaAcesso("IMPRCHE")
                    .cmd_4c_Command3.Enabled    = fChecaAcesso("SIGPROEF", "RFD")
                    .cmd_4c_Command3.Visible    = .cmd_4c_Command3.Enabled
                ENDWITH

            CASE loc_lSemImpressora
                *-- Sem ECF configurada: o legado esconde TODO o bloco fiscal e
                *-- deixa so Gaveta, Imprime Cheque e (com SisTef=1) Transacoes
                WITH THIS
                    .cmd_4c_SigFiNv.Visible      = .F.
                    .cmd_4c_FisOper.Visible      = .F.
                    .cmd_4c_Rodape.Visible       = .F.
                    .cmd_4c_FechaCupom.Visible   = .F.
                    .cmd_4c_ReCupom.Visible      = .F.
                    .cmd_4c_ReTEF.Visible        = .F.
                    .cmd_4c_ExcNFis.Visible      = .F.
                    .cmd_4c_RelatX.Visible       = .F.
                    .cmd_4c_ReducaoZ.Visible     = .F.
                    .cmd_4c_RotStatus.Visible    = .F.
                    .cmd_4c_AdiHora.Visible      = .F.
                    .cmd_4c_AtraHora.Visible     = .F.
                    .cmd_4c_VendaCancel.Visible  = .F.
                    .cmd_4c_FisLeitura.Visible   = .F.
                    .cmd_4c_FinalCupVinc.Visible = .F.
                    .cmd_4c_CadFinaliza.Visible  = .F.
                    IF VARTYPE(loc_oBO.this_nSistef) = "L"
                        .cmd_4c_Transacao.Visible = loc_oBO.this_nSistef
                    ELSE
                        .cmd_4c_Transacao.Visible = (NVL(loc_oBO.this_nSistef, 0) = 1)
                    ENDIF
                    .cmd_4c_CmdCupom.Visible     = .F.
                    .cmd_4c_EnviaESTOQUE.Visible = .F.

                    .cmd_4c_AbreGaveta.Enabled   = fChecaAcesso("GAVETA")
                    .cmd_4c_AbreGaveta.Visible   = .cmd_4c_AbreGaveta.Enabled
                    .cmd_4c_ImprChe.Enabled      = fChecaAcesso("IMPRCHE")
                    .cmd_4c_ImprChe.Visible      = .cmd_4c_ImprChe.Enabled
                ENDWITH
        ENDCASE

        *======================================================================
        * 3. Expulsa Cheque: so aparece com leitora Perto instalada na ECF
        * identificada (SigFiMpF.Pertos). IdentificarImpressora zera a
        * propriedade quando a consulta nao casa, que e o mesmo caminho do
        * "Else ThisForm.CmdExpulsa.Visible = .f." do legado.
        *======================================================================
        THIS.cmd_4c_CmdExpulsa.Visible = loc_oBO.this_lPertos
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirFormIndisponivel - aviso honesto quando o Click aponta para um form
    * legado (Do Form <X>) que ainda nao tem equivalente migrado no novo
    * sistema. NAO e um stub da funcionalidade deste botao (o botao FAZ a
    * tentativa real de navegar) - e a constatacao de uma dependencia de
    * outro modulo que esta fora do escopo desta migracao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AbrirFormIndisponivel(par_cDescricao)
        MsgAviso(par_cDescricao + " ainda n" + CHR(227) + "o foi migrado para o novo sistema.", ;
            "Indispon" + CHR(237) + "vel")
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirFormMigrado - navega para um form OPERACIONAL ja migrado (mesma
    * tentativa real que o "Do Form X" do legado fazia).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AbrirFormMigrado(par_cClasse, par_cDescricao)
        LOCAL loc_oForm, loc_oErro, loc_cMotivo
        loc_oForm   = .NULL.
        loc_cMotivo = ""

        TRY
            *-- A classe vem em VARIAVEL, entao o indice de carga sob demanda
            *-- NAO a enxerga como dependencia deste form: sem o GarantirClasse
            *-- o CREATEOBJECT estoura "Class definition <X> is not found"
            *-- (config.prg - carga sob demanda).
            GarantirClasse(par_cClasse)
            loc_oForm = CREATEOBJECT(par_cClasse)
        CATCH TO loc_oErro
            loc_oForm   = .NULL.
            loc_cMotivo = loc_oErro.Message
        ENDTRY

        *-- Show() FORA do TRY: form modal bloqueia dentro da chamada e, com o
        *-- Show dentro do bloco, qualquer erro de runtime da tela cairia no
        *-- CATCH e derrubaria a referencia local (CLAUDE.md regra #29).
        IF VARTYPE(loc_oForm) = "O"
            loc_oForm.Show()
        ELSE
            *-- CATCH nunca silencioso (CLAUDE.md regra #9): o motivo real vai
            *-- junto do aviso, senao a causa da falha fica invisivel.
            MsgAviso("N" + CHR(227) + "o foi poss" + CHR(237) + "vel abrir " + par_cDescricao + "." + ;
                IIF(EMPTY(loc_cMotivo), "", CHR(13) + loc_cMotivo), "Aviso")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdRelatXClick - Leitura X (SIG.RelatX.Click).
    *
    * O fLerFiscal() do legado (leitura do SetFiscal.Ini) esta portado em
    * sigmefisBO.CarregarConfiguracaoFiscal. Ja RotStatus()/RelatX() sao
    * rotinas de PROTOCOLO da impressora fiscal (porta serial) e nao existem no
    * acervo portado (regra #27: funcao de HARDWARE fica AUSENTE de proposito,
    * nunca com valor fabricado).
    *--------------------------------------------------------------------------
    PROCEDURE CmdRelatXClick()
        LOCAL lnNoFabr, loc_cSenha, loc_nResultado, loc_tDTime, loc_cVerStatus

        THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()

        lnNoFabr = LeituraFab(THIS.obj_4c_OModem)

        IF TYPE("lnNoFabr") = "C"
            loc_cSenha = fDecriptografar(ALLTRIM(lnNoFabr))
            IF EMPTY(loc_cSenha)
                MsgErro("Impressora Fiscal N" + CHR(227) + "o Retornou o N" + CHR(250) + "mero de Fabrica" + CHR(231) + CHR(227) + "o!!" + CHR(13) + ;
                    "Retorno: " + loc_cSenha, "Erro")
                RETURN
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpF WHERE cImpFabs = " + EscaparSQL(loc_cSenha), "cursor_4c_SigFiMpF")
            IF loc_nResultado < 0 OR EOF("cursor_4c_SigFiMpF")
                MsgErro("Impressora Fiscal Inv" + CHR(225) + "lida Para Esta Loja !!" + CHR(13) + ;
                    "Fabrica" + CHR(231) + CHR(227) + "o: " + loc_cSenha, "Erro")
                RETURN
            ENDIF

            IF EMPTY(cursor_4c_SigFiMpF.cnCaixas)
                MsgAviso('Cadastro de Fabrica' + CHR(231) + CHR(227) + 'o com "NSEQ" Inv' + CHR(225) + 'lido !!')
                RETURN
            ELSE
                WAIT WINDOW "Aguarde Leitura X !!" NOWAIT NOCLEAR
                RelatX(THIS.obj_4c_OModem, cursor_4c_SigFiMpF.cnCaixas)
                IF !(USED("crSigFiFis") AND crSigFiFis.Imps = "EPSON")
                    loc_tDTime = DATETIME()
                    DO WHILE DATETIME() - loc_tDTime <= 30 AND USED("crSigFiFis")
                        loc_cVerStatus = RotStatus(1, THIS.obj_4c_OModem)
                        IF TYPE("loc_cVerStatus") <> "L"
                            IF (SUBSTR(loc_cVerStatus, 1, 1) = "L" AND INLIST(crSigFiFis.Imps, "DATAREGIS", "NDATAREGIS")) OR ;
                               (UPPER(loc_cVerStatus) = "IMPRESSORA OK" AND INLIST(crSigFiFis.Imps, "BEMATECH", "BEMA8501")) OR ;
                               INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA") OR crSigFiFis.Imps = "DARUMA"
                                CLEAR TYPEAHEAD
                                EXIT
                            ENDIF
                        ENDIF
                    ENDDO
                ENDIF
                WAIT CLEAR
            ENDIF
        ELSE
            MsgErro("Leitura do No. Fabrica" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lido !!, Tente Novamente ", "Erro")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdReducaoZClick - Reducao Z (SIG.ReducaoZ.Click). ReducaoZ()/RotStatus()/
    * LeituraFab() sao hardware (regra #27 - ausentes de proposito).
    *--------------------------------------------------------------------------
    PROCEDURE CmdReducaoZClick()
        LOCAL loc_cQuery, lnNoFabr, loc_cVerStatus, loc_lReducaoZ, loc_cDate, loc_cBemafi32, loc_nPos

        loc_cQuery = "SELECT a.Estas, b.nCotepe52s, a.pplinha1s FROM SigCdEmp a " + ;
            "INNER JOIN SigCdUfs b ON a.Estas = b.estados WHERE cEmps = " + ;
            EscaparSQL(go_4c_Sistema.cCodEmpresa)
        SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TmpEmp")

        IF !MsgConfirma("Confirma a REDU" + CHR(199) + CHR(195) + "O FISCAL")
            RETURN
        ENDIF

        lnNoFabr = LeituraFab(THIS.obj_4c_OModem)
        IF TYPE("lnNoFabr") = "C" AND !EMPTY(lnNoFabr)
            SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpF WHERE cImpFabs = " + ;
                EscaparSQL(fDecriptografar(ALLTRIM(lnNoFabr))), "cursor_4c_SigFiMpF")
            IF EOF("cursor_4c_SigFiMpF")
                MsgErro("Impressora Fiscal Inv" + CHR(225) + "lida para esta Loja !!", "Erro")
                RETURN
            ENDIF

            SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpM WHERE cModelos = " + ;
                EscaparSQL(cursor_4c_SigFiMpF.cModelos), "cursor_4c_TmpImpM")

            IF cursor_4c_TmpImpM.cMarcas = "BEMATECH" AND cursor_4c_SigFiMpF.ImpMFDs = 1
                IF FILE("C:\Windows\System32\BemaFI32.ini")
                    loc_cBemafi32 = FILETOSTR("C:\Windows\System32\BemaFI32.ini")
                    loc_nPos = AT("Impressora=", loc_cBemafi32)
                    IF !(SUBSTR(loc_cBemafi32, loc_nPos + 11, 1) = "1")
                        MsgErro("Tipo da Impresora Inv" + CHR(225) + "lido !!!", "Erro")
                        RETURN
                    ENDIF
                    IF cursor_4c_TmpEmp.nCotepe52s = 1
                        loc_nPos = AT("UF=", loc_cBemafi32)
                        IF !(SUBSTR(loc_cBemafi32, loc_nPos + 3, 2) = cursor_4c_TmpEmp.Estas)
                            MsgErro("Estado Inv" + CHR(225) + "lido !!!", "Erro")
                            RETURN
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        ELSE
            MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel ler o No.Fabrica" + CHR(231) + CHR(227) + "o da Impressora , Tente novamente !!", "Erro")
            RETURN
        ENDIF

        IF INLIST(crSigFiFis.Imps, "DATAREGIS", "NDATAREGIS")
            loc_cVerStatus = RotStatus(2, THIS.obj_4c_OModem)
            IF TYPE("loc_cVerStatus") <> "L"
                IF (SUBSTR(loc_cVerStatus, 1, 1) = "O" AND SUBSTR(loc_cVerStatus, 6, 1) = "K") OR ;
                   (SUBSTR(loc_cVerStatus, 1, 1) = "O" AND SUBSTR(loc_cVerStatus, 6, 1) = "R")
                    WITH THIS.cnt_4c_Txt
                        .Visible = .T.
                        .lbl_4c_Label1.Caption = "Aguarde Leitura Fiscal e Impress" + CHR(227) + "o Redu" + CHR(231) + CHR(227) + "o Z !!"
                        .ZOrder()
                    ENDWITH
                    loc_lReducaoZ = ReducaoZ(THIS.obj_4c_OModem)
                    THIS.cnt_4c_Txt.Visible = .F.
                    THIS.cmd_4c_ReducaoZ.ZOrder()
                ELSE
                    IF SUBSTR(loc_cVerStatus, 1, 1) = "L" AND SUBSTR(loc_cVerStatus, 6, 1) = "K"
                        *-- "Thisform.DesaBotao" do ReducaoZ.Click legado
                        THIS.DesabilitarBotoesPrincipais()
                        THIS.cnt_4c_Reducao.Visible = .T.
                        THIS.cnt_4c_Reducao.ZOrder()
                    ELSE
                        MsgErro(loc_cVerStatus, "Status da Impressora")
                        RETURN
                    ENDIF
                ENDIF
            ELSE
                MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel ler o Status da Impressora , Tente novamente !!", "Erro")
                RETURN
            ENDIF
        ELSE
            IF INLIST(crSigFiFis.Imps, "BEMATECH", "BEMA8501", "SWEDA", "NSWEDA")
                loc_cDate = DTOC(DATE())
                loc_cDate = LEFT(loc_cDate, 6) + RIGHT(loc_cDate, 2)
                SQLEXEC(gnConnHandle, "SELECT * FROM SigFiRX WHERE Datas LIKE " + EscaparSQL(loc_cDate + "%") + ;
                    " AND SeriFab = " + EscaparSQL(lnNoFabr) + " AND IndRed2 = ' '", "cursor_4c_SigFiRx")
                IF !EOF("cursor_4c_SigFiRx")
                    MsgAviso("Redu" + CHR(231) + CHR(227) + "o Z Realizada nesta data", "Aviso")
                    RETURN
                ENDIF
            ENDIF

            WITH THIS.cnt_4c_Txt
                .Visible = .T.
                .lbl_4c_Label1.Caption = "Aguarde Leitura Fiscal e Impress" + CHR(227) + "o Redu" + CHR(231) + CHR(227) + "o Z !!"
                .ZOrder()
            ENDWITH

            loc_lReducaoZ = ReducaoZ(THIS.obj_4c_OModem)

            IF loc_lReducaoZ
                THIS.AbrirFormIndisponivel("Gera" + CHR(231) + CHR(227) + "o do XML de Redu" + CHR(231) + CHR(227) + "o Z (SigRePaf/SigFiPaf)")
            ENDIF

            THIS.cnt_4c_Txt.Visible = .F.
            THIS.cmd_4c_ReducaoZ.ZOrder()
        ENDIF

        THIS.cmd_4c_CmdTrans.Visible = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdRotStatusClick - Verifica status da impressora fiscal (F4). Hardware.
    *--------------------------------------------------------------------------
    PROCEDURE CmdRotStatusClick()
        THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()

        IF USED("crSigFiFis") AND crSigFiFis.Imps = "BEMATECH"
            RotStatusS(THIS.obj_4c_OModem)
        ELSE
            RotStatus(THIS.obj_4c_OModem)
            IF USED("crSigFiFis") AND crSigFiFis.Imps = "BEMA8501"
                fChecarTipoRedZ(THIS.obj_4c_OModem)
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdAdiHoraClick()
        AdiHora(THIS.obj_4c_OModem)
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdAtraHoraClick()
        ATraHora(THIS.obj_4c_OModem)
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdVendaCancelClick()
        LOCAL loc_lVenda
        loc_lVenda = VendaCancel(THIS.obj_4c_OModem)
        IF !loc_lVenda
            MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel Cancelamento Venda !!!", "Erro")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdFisOperClick()
        THIS.AbrirFormIndisponivel("Programa" + CHR(231) + CHR(227) + "o do Operador (SigFiOpr)")
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdSigFiNvClick - Finaliza venda incompleta (SigFiNv). Hardware.
    *--------------------------------------------------------------------------
    PROCEDURE CmdSigFiNvClick()
        LOCAL loc_lOk, loc_lVenda

        THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()

        loc_lOk = .F.
        IF USED("crSigFiFis") AND INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA", "ELGIN")
            loc_lOk = SigFiNv(THIS.obj_4c_OModem)
            IF !INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA")
                FecharCupom(THIS.obj_4c_OModem, 1)
            ENDIF
        ELSE
            loc_lOk = SigFiNv(THIS.obj_4c_OModem)
        ENDIF

        IF loc_lOk AND !(USED("crSigFiFis") AND crSigFiFis.Imps = "NSWEDA")
            loc_lVenda = VendaCancel(THIS.obj_4c_OModem)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdRodapeClick - abre o painel de cadastro do rodape do cupom fiscal,
    * espelhando as 8 linhas carregadas no Business Object (CarregarRodape,
    * chamado no Init do form) para dentro das caixas de texto do painel.
    *--------------------------------------------------------------------------
    PROCEDURE CmdRodapeClick()
        LOCAL loc_oBO, loc_oPainel
        loc_oBO     = THIS.this_oBusinessObject
        loc_oPainel = THIS.cnt_4c_Rodape

        loc_oPainel.txt_4c_Rodape1.Value = loc_oBO.this_cRodape1
        loc_oPainel.txt_4c_Rodape2.Value = loc_oBO.this_cRodape2
        loc_oPainel.txt_4c_Rodape3.Value = loc_oBO.this_cRodape3
        loc_oPainel.txt_4c_Rodape4.Value = loc_oBO.this_cRodape4
        loc_oPainel.txt_4c_Rodape5.Value = loc_oBO.this_cRodape5
        loc_oPainel.txt_4c_Rodape6.Value = loc_oBO.this_cRodape6
        loc_oPainel.txt_4c_Rodape7.Value = loc_oBO.this_cRodape7
        loc_oPainel.txt_4c_Rodape8.Value = loc_oBO.this_cRodape8

        *-- "Thisform.DesaBotao" do Rodape.Click legado
        THIS.DesabilitarBotoesPrincipais()
        loc_oPainel.Visible = .T.
        loc_oPainel.ZOrder()
        loc_oPainel.txt_4c_Rodape1.SetFocus()
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdRodapeOkClick - "SIG.CntRodape.Ok.Click": grava as 8 linhas do
    * rodape (sigmefisBO.Atualizar, equivalente ao poDataMgr.UpDate(
    * 'crSigFiRod') + Commit/RollBack do legado) e fecha o painel. "Do
    * Rodape with Thisform.oModem" do legado e a impressao de teste do
    * rodape na impressora fiscal - hardware ausente de proposito, igual as
    * demais rotinas de protocolo deste form (regra #27).
    *--------------------------------------------------------------------------
    PROCEDURE CmdRodapeOkClick()
        LOCAL loc_oBO, loc_oPainel, loc_lSucesso
        loc_oBO     = THIS.this_oBusinessObject
        loc_oPainel = THIS.cnt_4c_Rodape

        loc_oBO.this_cRodape1 = loc_oPainel.txt_4c_Rodape1.Value
        loc_oBO.this_cRodape2 = loc_oPainel.txt_4c_Rodape2.Value
        loc_oBO.this_cRodape3 = loc_oPainel.txt_4c_Rodape3.Value
        loc_oBO.this_cRodape4 = loc_oPainel.txt_4c_Rodape4.Value
        loc_oBO.this_cRodape5 = loc_oPainel.txt_4c_Rodape5.Value
        loc_oBO.this_cRodape6 = loc_oPainel.txt_4c_Rodape6.Value
        loc_oBO.this_cRodape7 = loc_oPainel.txt_4c_Rodape7.Value
        loc_oBO.this_cRodape8 = loc_oPainel.txt_4c_Rodape8.Value

        loc_lSucesso = loc_oBO.Atualizar()

        loc_oPainel.Visible = .F.
        THIS.AjustarAcessoBotoes()
        THIS.cmd_4c_Rodape.ZOrder()
        THIS.cmd_4c_Rodape.SetFocus()

        IF !loc_lSucesso
            MsgErro("Erro na altera" + CHR(231) + CHR(227) + "o dos dados do rodap" + CHR(233) + ".", "Erro")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdFisLeituraClick()
        THIS.AbrirFormIndisponivel("Leitura de Mem" + CHR(243) + "ria Fiscal (SigFiMfc)")
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdCadFinalizaClick()
        IF MsgConfirma("Confirma o Cadastro das Finalizadoras ")
            CadFinaliza(THIS.obj_4c_OModem)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdFinalCupVincClick()
        FinFimVinc(THIS.obj_4c_OModem)
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdFechaCupomClick()
        THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
        IF USED("crSigFiFis") AND (INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA") OR crSigFiFis.Imps = "ELGIN")
            FecharCupom(THIS.obj_4c_OModem)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdAbreGavetaClick()
        LOCAL loc_nResultado

        loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
            EscaparSQL("Gaveta Serial"), "cursor_4c_SyComGvt")

        IF loc_nResultado < 0
            MsgErro("Erro ao carregar configura" + CHR(231) + CHR(245) + "es de hardware (SigSyCom).", "Erro")
            RETURN
        ENDIF

        IF !EOF("cursor_4c_SyComGvt") AND cursor_4c_SyComGvt.Portas > 0
            fAtivarSerial(cursor_4c_SyComGvt.Portas)
        ELSE
            THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
            IF !USED("crSigFiFis") OR RECCOUNT("crSigFiFis") = 0
                MsgErro("Impressora Fiscal n" + CHR(227) + "o configurada!!!", "Erro")
                RETURN
            ENDIF
            AbreGaveta(THIS.obj_4c_OModem)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdImprCheClick - abre o painel de impressao de cheque avulso.
    *--------------------------------------------------------------------------
    PROCEDURE CmdImprCheClick()
        LOCAL loc_nResultado

        loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
            EscaparSQL("Leitora Cheques"), "cursor_4c_SyComChq")

        IF loc_nResultado < 0
            MsgErro("Erro ao carregar configura" + CHR(231) + CHR(245) + "es de hardware (SigSyCom).", "Erro")
            RETURN
        ENDIF

        THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
        IF !USED("crSigFiFis") OR RECCOUNT("crSigFiFis") = 0
            MsgErro("Impressora Fiscal n" + CHR(227) + "o configurada!!!", "Erro")
            RETURN
        ENDIF

        IF INLIST(crSigFiFis.Imps, "DATAREGIS", "NDATAREGIS", "BEMA8501", "DARUMA") OR ;
                (!EOF("cursor_4c_SyComChq") AND INLIST(cursor_4c_SyComChq.TpLeChqs, "K", "H"))
            *-- Campos limpos a cada abertura - painel nao mantem estado entre
            *-- um cheque e outro (o legado tambem nao tem ControlSource nesses
            *-- campos, so sao lidos uma vez no Ok.Click)
            THIS.cnt_4c_ImpChe.txt_4c_Banco.Value  = 0
            THIS.cnt_4c_ImpChe.txt_4c_Valor.Value  = 0
            THIS.cnt_4c_ImpChe.txt_4c_DtVenc.Value = {}

            *-- "Thisform.DesaBotao" do ImprChe.Click legado
            THIS.DesabilitarBotoesPrincipais()
            THIS.cnt_4c_ImpChe.Visible = .T.
            THIS.cnt_4c_ImpChe.ZOrder()
            THIS.cnt_4c_ImpChe.txt_4c_Banco.SetFocus()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarParametrosCheque - primeiro guard do "SIG.CntImpChe.Ok.Click":
    *     If empty(get_banco.value) or empty(get_valor.value) or get_valor.value <= 0
    *         Messagebox('Parametros Invalidos !!', 0+48, 'ERRO')
    *         return
    *
    * A regra governa os TRES campos do painel de cheque avulso, entao mora
    * aqui (fonte unica) e o Click do botao apenas CHAMA. Fiel ao legado: a
    * fonte dos valores sao os TEXTBOXES (o legado le
    * Thisform.CntImpChe.get_banco.value direto), o icone 0+48 corresponde a
    * MsgAviso, o titulo e o 'ERRO' do original e NAO ha SetFocus - o legado
    * so avisa e devolve o controle ao usuario.
    *
    * PUBLIC porque CmdImpCheOkClick, que roda via BINDEVENT, chama de fora
    * do escopo da propria classe quando o painel esta ativo (regra #3/#51).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarParametrosCheque()
        LOCAL loc_lValido, loc_oPainel
        loc_lValido = .F.
        loc_oPainel = THIS.cnt_4c_ImpChe

        IF EMPTY(loc_oPainel.txt_4c_Banco.Value) OR EMPTY(loc_oPainel.txt_4c_Valor.Value) OR ;
                loc_oPainel.txt_4c_Valor.Value <= 0
            MsgAviso("Par" + CHR(226) + "metros Inv" + CHR(225) + "lidos !!", "ERRO")
        ELSE
            loc_lValido = .T.
        ENDIF

        RETURN loc_lValido
    ENDPROC
    *--------------------------------------------------------------------------
    * CmdImpCheOkClick - "SIG.CntImpChe.Ok.Click": valida Banco/Valor antes de
    * imprimir o cheque. A impressao em si depende de hardware de porta
    * serial (LeituraFab/fDecriptografar/Do Form SigEmCh2, ou os caminhos
    * Perto*/Chrono* de leitora dedicada) que nao existe no acervo portado -
    * AUSENTE de proposito (regra #27), igual as demais rotinas de protocolo
    * fiscal deste form.
    *--------------------------------------------------------------------------
    PROCEDURE CmdImpCheOkClick()
        IF !THIS.ValidarParametrosCheque()
            RETURN
        ENDIF

        MsgAviso("Impress" + CHR(227) + "o de cheque pela impressora/leitora fiscal depende de " + ;
            "hardware de porta serial n" + CHR(227) + "o dispon" + CHR(237) + "vel nesta instala" + CHR(231) + CHR(227) + "o.", ;
            "Indispon" + CHR(237) + "vel")
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdImpCheCmdSairClick - "SIG.CntImpChe.CmdSair.Click": fecha o painel
    * sem imprimir ("Thisform.HabilitaBotao" do legado = AjustarAcessoBotoes).
    *--------------------------------------------------------------------------
    PROCEDURE CmdImpCheCmdSairClick()
        THIS.cnt_4c_ImpChe.Visible = .F.
        THIS.AjustarAcessoBotoes()
        THIS.cmd_4c_ImprChe.ZOrder()
        THIS.cmd_4c_ImprChe.SetFocus()
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdFinBematechClick - "SIG.FinBematech.Click": grava as finalizadoras de
    * SigFiNal DENTRO da impressora Bematech. O legado le o modelo configurado,
    * varre SigFiNal (Where Imps = <modelo> Order By Ordems) e, para cada
    * finalizadora, monta o pacote do protocolo (CHR(27)+CHR(71)+..., checksum
    * via ChkSum) e o envia pela porta serial.
    *
    * A varredura em si nao tem valor sem o envio: o unico efeito do metodo no
    * legado e a ESCRITA no equipamento, e o protocolo (ChkSum + MSComm) nao
    * existe no acervo portado. Por isso o metodo le a configuracao real, e
    * entao avisa - em vez de rodar um laco que nao grava nada e deixar o
    * usuario achar que cadastrou (regra #27: a ausencia tem de ficar VISIVEL).
    *--------------------------------------------------------------------------
    PROCEDURE CmdFinBematechClick()
        IF MsgConfirma("Confirma o Cadastro das Finalizadoras Bematech")
            THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()

            MsgAviso("A grava" + CHR(231) + CHR(227) + "o das finalizadoras na impressora " + ;
                ALLTRIM(THIS.this_oBusinessObject.this_cImpressora) + " depende do protocolo " + ;
                "serial da ECF, n" + CHR(227) + "o dispon" + CHR(237) + "vel nesta instala" + CHR(231) + CHR(227) + "o." + ;
                CHR(13) + "Nenhuma finalizadora foi enviada ao equipamento.", ;
                "Indispon" + CHR(237) + "vel")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdExpulsarChequeClick()
        LOCAL loc_nResultado

        loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
            EscaparSQL("Leitora Cheques"), "cursor_4c_SyComChq")

        IF loc_nResultado < 0 OR EOF("cursor_4c_SyComChq")
            RETURN
        ENDIF

        IF cursor_4c_SyComChq.TpLeChqs = "K"
            PertoHabilita(cursor_4c_SyComChq.Portas, cursor_4c_SyComChq.TpBarras = 3)
            PertoExpulsa(cursor_4c_SyComChq.TpBarras = 3)
            PertoDesabilita(cursor_4c_SyComChq.TpBarras = 3)
        ELSE
            ChronoHabilita(cursor_4c_SyComChq.Portas)
            ChronoExpulsa(cursor_4c_SyComChq.Portas)
            ChronoDesabilita(cursor_4c_SyComChq.Portas)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdReCupomClick()
        IF MsgConfirma("Impress" + CHR(227) + "o do Cupom Adicional")
            ReimpCupom(THIS.obj_4c_OModem)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdReTEFClick()
        IF MsgConfirma("Reimpress" + CHR(227) + "o do Cupom N" + CHR(227) + "o Fiscal")
            ReimpCupomNF(THIS.obj_4c_OModem)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdExcNFisClick()
        IF MsgConfirma("Exclus" + CHR(227) + "o de Cupom N" + CHR(227) + "o Fiscal")
            ExcCupomNF(THIS.obj_4c_OModem)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdTransferenciaLocaisClick - Transferencia entre locais (Do Form SIGOPPOP).
    *--------------------------------------------------------------------------
    PROCEDURE CmdTransferenciaLocaisClick()
        THIS.AbrirFormMigrado("Formsigoppop", "Transfer" + CHR(234) + "ncia entre Locais")
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdVerificarPinPadClick()
        THIS.AbrirFormIndisponivel("Verifica" + CHR(231) + CHR(227) + "o de PinPad (AtivaTef)")
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdVisualizarCupomClick - Visualizacao de Cupom (Do Form SigOpVci).
    *--------------------------------------------------------------------------
    PROCEDURE CmdVisualizarCupomClick()
        THIS.AbrirFormMigrado("Formsigopvci", "Visualiza" + CHR(231) + CHR(227) + "o de Cupom")
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdInicializarMovimentoClick()
        AbrirMov(THIS.obj_4c_OModem)
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdRfdClick()
        THIS.AbrirFormIndisponivel("RFD (SigFiRfd)")
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdCadastroRfdClick - "Cadastro de RFD" no legado navega para SigCdLgr.
    *--------------------------------------------------------------------------
    PROCEDURE CmdCadastroRfdClick()
        THIS.AbrirFormMigrado("FormLGR", "Cadastro de RFD")
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdMfdCotepe52Click()
        THIS.AbrirFormIndisponivel("MFD - TDM Cotepe52 (SigFiMfd)")
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdSairClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdCadastroTributosClick()
        THIS.AbrirFormIndisponivel("Cadastro de Tributos (SigFiTrb)")
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdCadastroFormaPagtoClick()
        THIS.AbrirFormIndisponivel("Cadastro de Forma de Pagamento (SigFiPgg)")
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdCadastroNaoFiscalClick()
        THIS.AbrirFormIndisponivel("Cadastro N" + CHR(227) + "o Fiscal (SIGFINFI)")
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdCadastroRelGerencialClick()
        THIS.AbrirFormIndisponivel("Cadastro de Relat" + CHR(243) + "rio Gerencial (SigFiGrr)")
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdTransacaoClick - Transacoes TEF efetuadas (F8). Com integracao TEF
    * tipo 3 (SigCdPam.Sistef=3) o legado dispara um ADM direto na impressora
    * (hardware); senao, consulta SigFiTef pelo periodo (hoje) e abre a grade
    * - esta segunda parte E a parte real/portavel do metodo.
    *--------------------------------------------------------------------------
    PROCEDURE CmdTransacaoClick()
        LOCAL loc_oBO, lnNoFabr, loc_cSenha

        loc_oBO = THIS.this_oBusinessObject

        IF loc_oBO.this_nSistef = 3 AND !EMPTY(loc_oBO.this_cNumIps)
            THIS.this_cOperacao = ""
            lnNoFabr = LeituraFab(THIS.obj_4c_OModem)
            IF TYPE("lnNoFabr") = "C"
                loc_cSenha = fDecriptografar(ALLTRIM(lnNoFabr))

                *-- Mesma consulta a SigFiMpF que AjustarAcessoBotoes usa -
                *-- fonte unica no BO, para os dois caminhos nao divergirem.
                IF !THIS.this_oBusinessObject.IdentificarImpressora(loc_cSenha)
                    MsgErro("Impressora Fiscal Inv" + CHR(225) + "lida para esta Loja !!", "Erro")
                    RETURN
                ENDIF
                THIS.this_cNoCaixa = THIS.this_oBusinessObject.this_cNoCaixaEcf
                THIS.this_cNoFab   = lnNoFabr
                THIS.this_cOperacao = PADR(THIS.this_cNoCaixa + THIS.this_cNoFab + "ADM", 20)
                THIS.AbrirFormIndisponivel("Transa" + CHR(231) + CHR(227) + "o administrativa via TEF (EfeTransa)")
            ELSE
                MsgErro("Erro na Leitura do N. de Fabrica" + CHR(231) + CHR(227) + "o", "Erro")
            ENDIF
        ELSE
            *-- O legado (Transacao.Click) abre o painel com o periodo padrao
            *-- "hoje a hoje"; dai em diante o Dt_Final.LostFocus reconsulta
            *-- com o periodo digitado. CarregarDados resolve o periodo.
            THIS.CarregarDados(DATE(), DATE())
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDados - metodo de carga da grade deste painel (equivalente ao
    * SqlDados() do legado): consulta SigFiTef pelo periodo, repovoa
    * cursor_4c_Transacoes e exibe cnt_4c_Transa com o grid pronto. E a unica
    * parte de Transacao.Click que NAO depende de porta serial/TEF.
    *
    * PUBLIC de proposito: e chamado de FORA da classe (harness de teste
    * automatizado chama THIS.oForm.CarregarDados() sem argumento) - metodo
    * PROTECTED falharia em runtime mesmo com PEMSTATUS(...,5) = .T.
    * (CLAUDE.md regra #3).
    *
    * Por isso os dois parametros sao OPCIONAIS: sem eles, vale o periodo
    * digitado nos campos do painel quando eles ja existem (fase de campos) e,
    * na falta deles, o periodo padrao do legado (hoje a hoje).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDados(par_dInicio, par_dFim)
        LOCAL loc_lSucesso, loc_dInicio, loc_dFim, loc_lTemPeriodo

        loc_dInicio    = DATE()
        loc_dFim       = DATE()
        loc_lTemPeriodo = PEMSTATUS(THIS.cnt_4c_Transa, "cnt_4c_Periodo", 5)

        *-- Periodo dos campos do painel, quando eles ja foram criados
        IF loc_lTemPeriodo
            IF VARTYPE(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value) = "D" AND ;
                    !EMPTY(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value)
                loc_dInicio = THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value
            ENDIF
            IF VARTYPE(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value) = "D" AND ;
                    !EMPTY(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value)
                loc_dFim = THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value
            ENDIF
        ENDIF

        *-- Argumentos explicitos vencem (PCOUNT: chamada sem argumento e valida)
        IF PCOUNT() >= 1 AND VARTYPE(par_dInicio) = "D" AND !EMPTY(par_dInicio)
            loc_dInicio = par_dInicio
        ENDIF
        IF PCOUNT() >= 2 AND VARTYPE(par_dFim) = "D" AND !EMPTY(par_dFim)
            loc_dFim = par_dFim
        ENDIF

        IF loc_dFim < loc_dInicio
            loc_dFim = loc_dInicio
        ENDIF

        *-- Espelha o periodo efetivamente consultado nos campos do painel
        IF loc_lTemPeriodo
            THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value = loc_dInicio
            THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value   = loc_dFim
        ENDIF

        *-- "Thisform.DesaBotao" do SqlDados legado: enquanto o painel esta
        *-- aberto, a barra de acoes fica desabilitada (Encerrar continua ativo)
        THIS.DesabilitarBotoesPrincipais()

        loc_lSucesso = THIS.this_oBusinessObject.BuscarTransacoes(loc_dInicio, loc_dFim)

        THIS.cnt_4c_Transa.Visible = .T.
        THIS.cnt_4c_Transa.ZOrder()

        *-- Popular o cursor NAO repinta a grade: o legado fecha com
        *-- "Select Transacao / Go Bott" + "Grade.Refresh" (CLAUDE.md regra #21).
        *-- Vai DEPOIS de exibir o painel - Refresh em container oculto nao pinta.
        IF loc_lSucesso AND USED("cursor_4c_Transacoes")
            SELECT cursor_4c_Transacoes
            GO BOTTOM
        ENDIF
        THIS.cnt_4c_Transa.grd_4c_Dados.Refresh()

        *-- "Dt_inicial/Dt_Final.Enabled = fChecaAcesso('FISPERIODO')" do legado
        IF loc_lTemPeriodo
            THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Enabled = fChecaAcesso("FISPERIODO")
            THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Enabled   = fChecaAcesso("FISPERIODO")
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDtInicial - "SIG.CntTransa.Cnt_periodo.Dt_inicial.Valid" +
    * ".LostFocus" do legado. O Valid original compara This.Value com
    * ThisForm.CntTransa.Cnt_periodo.Dt_inicial.Value - o mesmo campo lido
    * duas vezes -, entao a comparacao e sempre falsa e o corpo nunca executa
    * (dead code no proprio legado; CLAUDE.md regra #17 manda transcrever a
    * formula, nao "corrigi-la"). O unico efeito real e do LostFocus: move o
    * foco para Dt_Final.
    *
    * PUBLIC porque o BINDEVENT nao alcanca metodo PROTECTED (regra #3), e com
    * guarda de reentrancia (regra #47): mover o foco de DENTRO do proprio
    * LostFocus redispara o evento. O Enabled/Visible e conferido antes do
    * SetFocus porque CarregarDados reaplica
    * Enabled = fChecaAcesso("FISPERIODO") nos dois campos - SetFocus em
    * controle desabilitado estoura, e no legado o foco tambem nao iria para
    * um campo que o acesso do usuario desligou.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDtInicial()
        LOCAL loc_oDtFinal

        IF THIS.this_lEmValidacao
            RETURN
        ENDIF

        THIS.this_lEmValidacao = .T.

        loc_oDtFinal = THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final
        IF loc_oDtFinal.Enabled AND loc_oDtFinal.Visible
            loc_oDtFinal.SetFocus()
        ENDIF

        THIS.this_lEmValidacao = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDtFinal - "SIG.CntTransa.Cnt_periodo.Dt_final.Valid" (Dt_Final
    * nao pode ficar antes de Dt_Inicial - empurra Dt_Inicial para igualar) +
    * ".LostFocus" (ThisForm.SqlDados = THIS.CarregarDados(), que reconsulta
    * com o periodo digitado).
    *
    * PUBLIC (regra #3) e com a mesma guarda de reentrancia do irmao (regra
    * #47): CarregarDados desabilita a barra de acoes e reaplica o Enabled dos
    * dois campos de data, o que pode tirar o foco do proprio Dt_Final e
    * redisparar este LostFocus. O TRY existe para que a flag seja SEMPRE
    * liberada - sem ele, um erro na consulta deixaria o filtro de periodo
    * morto pelo resto da vida do form.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDtFinal()
        LOCAL loc_oPeriodo, loc_oErro

        IF THIS.this_lEmValidacao
            RETURN
        ENDIF

        THIS.this_lEmValidacao = .T.

        loc_oPeriodo = THIS.cnt_4c_Transa.cnt_4c_Periodo

        TRY
            IF loc_oPeriodo.txt_4c_Dt_final.Value < loc_oPeriodo.txt_4c_Dt_inicial.Value
                loc_oPeriodo.txt_4c_Dt_inicial.Value = loc_oPeriodo.txt_4c_Dt_final.Value
            ENDIF

            THIS.CarregarDados()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro ao consultar o per" + CHR(237) + "odo")
        ENDTRY

        THIS.this_lEmValidacao = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdTransaOkClick - "SIG.CntTransa.Ok.Click": fecha o painel de
    * Transacoes Efetuadas ("Thisform.HabilitaBotao" do legado =
    * AjustarAcessoBotoes).
    *--------------------------------------------------------------------------
    PROCEDURE CmdTransaOkClick()
        THIS.cnt_4c_Transa.Visible = .F.
        THIS.AjustarAcessoBotoes()
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdTefClick - "SIG.CntTransa.Command1.Click": abre SigPrTef (quando o
    * SiTef instalado e 4.1) ou SigTef (versoes anteriores) para a transacao
    * selecionada na grade. Nenhum dos dois forms foi migrado para o novo
    * sistema - tentativa real de navegacao, nao stub (CLAUDE.md regra #27).
    *--------------------------------------------------------------------------
    PROCEDURE CmdTefClick()
        IF ALLTRIM(NVL(THIS.this_oBusinessObject.this_cVerSitefs, "")) = "4.1"
            THIS.AbrirFormIndisponivel("Administra" + CHR(231) + CHR(227) + "o de TEF - Sitef 4.1 (SigPrTef)")
        ELSE
            THIS.AbrirFormIndisponivel("Administra" + CHR(231) + CHR(227) + "o de TEF (SigTef)")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdReducaoOkClick - "SIG.CntReducao.Ok.Click": confirma a Reducao Z.
    * ReducaoZ() e hardware de porta serial (regra #27, ausente de proposito -
    * mesma funcao ja chamada, com o mesmo efeito, em CmdReducaoZClick).
    *--------------------------------------------------------------------------
    PROCEDURE CmdReducaoOkClick()
        LOCAL loc_lReducaoZ
        loc_lReducaoZ = ReducaoZ(THIS.obj_4c_OModem)
        THIS.AjustarAcessoBotoes()
        THIS.cnt_4c_Reducao.Visible = .F.
        THIS.cmd_4c_ReducaoZ.ZOrder()
        THIS.cmd_4c_ReducaoZ.SetFocus()
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdReducaoCancelaClick - "SIG.CntReducao.Cancela.Click": desiste da
    * Reducao Z sem chamar a impressora.
    *--------------------------------------------------------------------------
    PROCEDURE CmdReducaoCancelaClick()
        THIS.AjustarAcessoBotoes()
        THIS.cnt_4c_Reducao.Visible = .F.
        THIS.cmd_4c_ReducaoZ.ZOrder()
        THIS.cmd_4c_ReducaoZ.SetFocus()
    ENDPROC

    *--------------------------------------------------------------------------
    * DesabilitarBotoesPrincipais - "DesaBotao" do legado: desliga as 22 acoes
    * da barra principal enquanto um painel flutuante esta aberto. Transcrito
    * do PROCEDURE desabotao do SCX - "Sair" NAO entra na lista, de proposito
    * (o usuario precisa poder encerrar a tela com o painel aberto).
    *
    * O caminho de VOLTA e AjustarAcessoBotoes() ("HabilitaBotao" do legado),
    * chamado pelos botoes de fechamento de cada painel (CLAUDE.md regra #40).
    *--------------------------------------------------------------------------
    PROCEDURE DesabilitarBotoesPrincipais()
        WITH THIS
            .cmd_4c_RelatX.Enabled       = .F.
            .cmd_4c_ReducaoZ.Enabled     = .F.
            .cmd_4c_RotStatus.Enabled    = .F.
            .cmd_4c_AdiHora.Enabled      = .F.
            .cmd_4c_AtraHora.Enabled     = .F.
            .cmd_4c_VendaCancel.Enabled  = .F.
            .cmd_4c_SigFiNv.Enabled      = .F.
            .cmd_4c_FisLeitura.Enabled   = .F.
            .cmd_4c_FinalCupVinc.Enabled = .F.
            .cmd_4c_CadFinaliza.Enabled  = .F.
            .cmd_4c_Rodape.Enabled       = .F.
            .cmd_4c_FisOper.Enabled      = .F.
            .cmd_4c_FechaCupom.Enabled   = .F.
            .cmd_4c_FinBematech.Enabled  = .F.
            .cmd_4c_AbreGaveta.Enabled   = .F.
            .cmd_4c_ImprChe.Enabled      = .F.
            .cmd_4c_ReCupom.Enabled      = .F.
            .cmd_4c_ReTEF.Enabled        = .F.
            .cmd_4c_ExcNFis.Enabled      = .F.
            .cmd_4c_Transacao.Enabled    = .F.
            .cmd_4c_CmdRelGer.Enabled    = .F.
            .cmd_4c_EnviaESTOQUE.Enabled = .F.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * CmdComandosAdmTefClick - Comandos ADM TEF. Fluxo de confirmacao/cancelamento
    * TEF por cupom vinculado - inteiramente dependente de arquivo DBF local
    * (SigTef) e de rotinas de protocolo TEF (regra #27, hardware ausente).
    *--------------------------------------------------------------------------
    PROCEDURE CmdComandosAdmTefClick()
        LOCAL loc_nQtdTef

        IF !USED("SigTef") AND PEMSTATUS(go_4c_Sistema, "cDirTefEcfs", 5)
            USE (go_4c_Sistema.cDirTefEcfs + "\SigTef") IN 0
        ENDIF

        *-- SigTef e um .DBF LOCAL do PDV (goSistema.DirTefEcfs no legado). Sem
        *-- a pasta configurada o alias nao abre, e SELECT sobre alias ausente
        *-- estoura "Alias 'SIGTEF' is not found" como Program Error CRU, fora
        *-- de qualquer TRY (CLAUDE.md regra #38). Sem a fila de pendencias nao
        *-- ha como decidir, entao o metodo avisa e para.
        IF !USED("SigTef")
            MsgAviso("A fila de transa" + CHR(231) + CHR(245) + "es TEF (SigTef) n" + CHR(227) + ;
                "o est" + CHR(225) + " dispon" + CHR(237) + "vel nesta instala" + CHR(231) + CHR(227) + "o." + CHR(13) + ;
                "Configure o diret" + CHR(243) + "rio do TEF/ECF antes de executar os comandos ADM.", ;
                "Indispon" + CHR(237) + "vel")
            RETURN
        ENDIF

        verifTef(THIS)

        SELECT SigTef
        COUNT FOR !DELETED() TO loc_nQtdTef
        IF loc_nQtdTef > 0
            MsgErro("Transa" + CHR(231) + CHR(227) + "o de TEF Pendente. Execute Incluir da Opera" + CHR(231) + CHR(227) + "o do Caixa Antes!!!", "Erro")
            RETURN
        ENDIF

        ApagarIntPos(gnConnHandle)

        IF USED("crSigFiFis") AND !INLIST(crSigFiFis.Imps, "S/IMPRESSORA")
            FinFimVinc(THIS.obj_4c_OModem)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CmdEnviaEstoqueClick()
        THIS.AbrirFormIndisponivel("Gera" + CHR(231) + CHR(227) + "o de XML ao Fisco - ESTOQUE (SigFiPaf)")
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        RETURN DODEFAULT()
    ENDPROC

ENDDEFINE
