*==============================================================================
* Formsigopinf.prg - Informacoes Gerais do movimento
* Migrado de: SIGOPINF.SCX (form plano, filho da ficha de movimento)
* Aberto pelo form pai: CREATEOBJECT("Formsigopinf", oFormPai, nDataSession, ;
*                                    lAlteracaoDireta, lAutomatico)
* Trabalha sobre o cursor TprMvCab do pai (DataSession compartilhada); o legado
* nao usa PageFrame (form plano 1000x600), entao a estrutura base eh o proprio
* Form: cabecalho cinza + area dos botoes de acao no canto superior direito.
*==============================================================================

DEFINE CLASS Formsigopinf AS FormBase

    Width        = 1000
    Height       = 600
    AutoCenter   = .T.
    BorderStyle  = 2
    TitleBar     = 0
    ShowWindow = 1
    ControlBox   = .F.
    MaxButton    = .F.
    MinButton    = .F.
    Movable      = .F.
    KeyPreview   = .T.
    ShowTips     = .T.
    WindowType   = 1
    WindowState  = 0
    AlwaysOnTop  = .F.
    ClipControls = .F.
    Themes       = .F.
    Caption      = ""

    *-- Parametros do Init legado: pForm, pData, plAltDireta, plAutomatico
    this_oParentForm      = .NULL.
    this_cPcEscolha       = ""
    this_nDataSessionPai  = 0
    this_lAlteracaoDireta = .F.
    this_lAutomatico      = .F.

    *-- Controle de lookups modais (reentrancia do Valid/LostFocus)
    this_lEmLookup        = .F.

    *-- Valor do codigo de observacao ao entrar no campo (Tag do legado) e
    *-- resultado dos pickers de observacao e de conta
    this_nCodObsAnterior  = 0
    this_nObsSel          = 0
    this_cContaSel        = ""
    this_cNomeSel         = ""
    this_cCpfSel          = ""

    *--------------------------------------------------------------------------
    * Init - recebe o contexto do form pai e delega a montagem ao FormBase
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_oParentForm, par_nDataSes, par_lAltDireta, par_lAutomatico)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            *-- Set DataSession To pData: enxerga TprMvCab e demais cursores do pai
            IF VARTYPE(par_nDataSes) = "N" AND par_nDataSes > 0
                THIS.this_nDataSessionPai = par_nDataSes
                SET DATASESSION TO par_nDataSes
            ENDIF
            IF VARTYPE(par_oParentForm) = "O"
                THIS.this_oParentForm = par_oParentForm
                IF PEMSTATUS(par_oParentForm, "pcEscolha", 5)
                    THIS.this_cPcEscolha = UPPER(ALLTRIM(par_oParentForm.pcEscolha))
                ENDIF
                par_oParentForm.Enabled = .F.
            ENDIF
            THIS.this_lAlteracaoDireta = (VARTYPE(par_lAltDireta) = "L" AND par_lAltDireta)
            THIS.this_lAutomatico      = (VARTYPE(par_lAutomatico) = "L" AND par_lAutomatico)
            loc_lSucesso = DODEFAULT()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Formsigopinf.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - chamado pelo FormBase.Init (NUNCA chamar direto)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            THIS.Caption = "Informa" + CHR(231) + CHR(245) + "es Gerais"
            THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
            THIS.this_oBusinessObject = CREATEOBJECT("sigopinfBO")
            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Erro ao criar Business Object sigopinfBO.", "Erro")
            ELSE
                THIS.this_oBusinessObject.this_cModoEscolha     = THIS.this_cPcEscolha
                THIS.this_oBusinessObject.this_lAlteracaoDireta = THIS.this_lAlteracaoDireta
                THIS.this_oBusinessObject.this_lAutomatico      = THIS.this_lAutomatico
                THIS.ConfigurarCabecalho()
                THIS.ConfigurarContainerBotoes()
                THIS.ConfigurarPaginaDados()
                THIS.CarregarDadosPai()
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro InicializarForm")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * cntSombra: Top=0, Left=0, Height=80, BackColor 100,100,100
    * lblSombra Top=18 (preto) / lblTitulo Top=17 (branco), Tahoma 18 bold.
    * Primeiro AddObject do form: os botoes de acao ficam em Top=-2..83, dentro
    * da area da faixa, e precisam ser criados DEPOIS para desenhar por cima.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Cabecalho", "Container")
        WITH THIS.cnt_4c_Cabecalho
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
        WITH THIS.cnt_4c_Cabecalho.lbl_4c_Sombra
            .AutoSize  = .F.
            .Caption   = THIS.Caption
            .Top       = 18
            .Left      = 10
            .Width     = 769
            .Height    = 40
            .FontName  = "Tahoma"
            .FontSize  = 18
            .FontBold  = .T.
            .WordWrap  = .T.
            .Alignment = 0
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
        WITH THIS.cnt_4c_Cabecalho.lbl_4c_Titulo
            .AutoSize  = .F.
            .Caption   = THIS.Caption
            .Top       = 17
            .Left      = 10
            .Width     = 769
            .Height    = 46
            .FontName  = "Tahoma"
            .FontSize  = 18
            .FontBold  = .T.
            .WordWrap  = .T.
            .Alignment = 0
            .ForeColor = RGB(255, 255, 255)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * Area dos tres botoes de acao do legado (cmdEntrega Left=770, cmdCotacao
    * Left=845, cntBotoes/Salvar Left=920; todos Top=-2, 85x85). O container
    * eh transparente e cobre Left 770..1005; os botoes entram nele depois.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarContainerBotoes()
        THIS.AddObject("cnt_4c_Botoes", "Container")
        WITH THIS.cnt_4c_Botoes
            .Top         = -2
            .Left        = 770
            .Width       = 235
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        THIS.ConfigurarBotoesAcao()
    ENDPROC

    *--------------------------------------------------------------------------
    * Botoes de acao (cada um era um CommandGroup de 1 botao no legado, 85x85,
    * botao interno em 5,5 com 75x75). Dentro do container (Left 770) ficam em
    * Left 5 / 80 / 155: Entrega (770), Cotacao (845), Salvar (920).
    * O legado nao tem grade nem botoes CRUD: estes tres sao toda a barra.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoesAcao()
        THIS.cnt_4c_Botoes.AddObject("cmd_4c_Entrega", "CommandButton")
        WITH THIS.cnt_4c_Botoes.cmd_4c_Entrega
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .AutoSize        = .F.
            .Caption         = "\<Entrega"
            .Picture         = gc_4c_CaminhoIcones + "geral_relogio_60.jpg"
            .PicturePosition = 13
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .WordWrap        = .T.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .SpecialEffect   = 0
            .Themes          = .F.
            .MousePointer    = 15
            .ToolTipText     = "Alterar Prazo de Entrega <F3>"
            .Visible         = .T.
        ENDWITH
        THIS.cnt_4c_Botoes.AddObject("cmd_4c_Cotacao", "CommandButton")
        WITH THIS.cnt_4c_Botoes.cmd_4c_Cotacao
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .AutoSize        = .F.
            .Caption         = "\<Cota" + CHR(231) + CHR(227) + "o"
            .Picture         = gc_4c_CaminhoIcones + "geral_cambio_60.jpg"
            .PicturePosition = 13
            .FontName        = "Tahoma"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .WordWrap        = .T.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .SpecialEffect   = 0
            .Themes          = .F.
            .MousePointer    = 15
            .ToolTipText     = "Alterar Cota" + CHR(231) + CHR(227) + "o Informativa"
            .Visible         = .T.
        ENDWITH
        THIS.cnt_4c_Botoes.AddObject("cmd_4c_Salvar", "CommandButton")
        WITH THIS.cnt_4c_Botoes.cmd_4c_Salvar
            .Top             = 5
            .Left            = 155
            .Width           = 75
            .Height          = 75
            .AutoSize        = .F.
            .Caption         = "\<Salvar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .PicturePosition = 13
            .FontName        = "Tahoma"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .WordWrap        = .T.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .SpecialEffect   = 0
            .Themes          = .F.
            .MousePointer    = 15
            .ToolTipText     = "Gravar os Dados Informados"
            .Visible         = .T.
        ENDWITH
        BINDEVENT(THIS.cnt_4c_Botoes.cmd_4c_Entrega, "Click", THIS, "BtnEntregaClick")
        BINDEVENT(THIS.cnt_4c_Botoes.cmd_4c_Cotacao, "Click", THIS, "BtnCotacaoClick")
        BINDEVENT(THIS.cnt_4c_Botoes.cmd_4c_Salvar,  "Click", THIS, "BtnSalvarClick")
        THIS.AjustarBotoesPorModo()
    ENDPROC

    *--------------------------------------------------------------------------
    * Campos do form (o legado eh plano: sem PageFrame, entao nao ha o +29 do
    * PageFrame.Top=-29; Left/Top do SCX vao crus). Cria todos os blocos na
    * ordem do SCX: Volumes, Observacao, Protocolo, Entrega, Codigos, Documentos,
    * ECF, Serie, datas, Pedido, Finalidade e Lacre; a posicao final dos blocos
    * visiveis vem de AjustarObjetos (AjustaObjs do legado).
    * Todos os containers sao transparentes (BackStyle 0) e sem borda, e cada
    * label eh criado ANTES do campo vizinho (a caixa transparente nao pode
    * ficar por cima do TextBox).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        THIS.ConfigurarBlocoVolumes()
        THIS.ConfigurarBlocoObservacao()
        THIS.ConfigurarBlocoProtocolo()
        THIS.ConfigurarBlocoEntrega()
        THIS.ConfigurarBlocoCodigos()
        THIS.ConfigurarBlocoDocumentos()
        THIS.ConfigurarBlocoFiscal()
        THIS.ConfigurarBlocoDatas()
        THIS.ConfigurarBlocoPedido()
        THIS.ConfigurarBlocoFinalidade()
        THIS.ConfigurarBlocoLacre()
        THIS.VincularEventos()
    ENDPROC

    *--------------------------------------------------------------------------
    * cntCodigos (Top 96, Left 2, 67x45): mascnum char(10), somente leitura
    * (legado: getCodigos.When = .F.), fonte em negrito
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBlocoCodigos()
        LOCAL loc_oCnt
        THIS.AdicionarContainerDados("cnt_4c_Codigos", 96, 2, 67, 45)
        loc_oCnt = THIS.cnt_4c_Codigos
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblCodigos", "C" + CHR(243) + "digo ", 3, 3, .F.)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Codigos", "", 3, 20, 61, "", "", 10)
        loc_oCnt.txt_4c_Codigos.Alignment = 0
        loc_oCnt.txt_4c_Codigos.FontBold  = .T.
        loc_oCnt.txt_4c_Codigos.ReadOnly  = .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * cntDocumentos (Top 96, Left 69, 170x45): notas char(6) e numeronota char(10)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBlocoDocumentos()
        LOCAL loc_oCnt
        THIS.AdicionarContainerDados("cnt_4c_Documentos", 96, 69, 170, 45)
        loc_oCnt = THIS.cnt_4c_Documentos
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblDocumentos", "Documento", 3, 3, .F., 56)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_Label1", "Nota", 73, 3, .F., 25)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Documentos", "", 3, 20, 67, "", "", 6)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_NumeroNota", "", 73, 20, 94, "", "", 10)
        loc_oCnt.txt_4c_Documentos.Alignment  = 0
        loc_oCnt.txt_4c_NumeroNota.Alignment  = 0
    ENDPROC

    *--------------------------------------------------------------------------
    * cntEcfs (Top 96, Left 240, 65x45) e cntNemps (Top 96, Left 305, 156x45):
    * ecfs char(7); nemps char(40) no banco, 20 no campo (legado MaxLength = 20,
    * que eh a largura de SIGFIMPF.cimpfabs)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBlocoFiscal()
        LOCAL loc_oCnt
        THIS.AdicionarContainerDados("cnt_4c_Ecfs", 96, 240, 65, 45)
        loc_oCnt = THIS.cnt_4c_Ecfs
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblEcfs", "ECF  ", 3, 3, .F., 27)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Ecfs", "", 3, 20, 59, "", "9999999", 7)
        loc_oCnt.txt_4c_Ecfs.Alignment = 0
        THIS.AdicionarContainerDados("cnt_4c_Nemps", 96, 305, 156, 45)
        loc_oCnt = THIS.cnt_4c_Nemps
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblNemps", "N" + CHR(186) + " S" + CHR(233) + "rie Imp.", 3, 3, .F., 66)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Nemps", "", 3, 20, 150, "", "", 20)
        loc_oCnt.txt_4c_Nemps.Alignment = 0
    ENDPROC

    *--------------------------------------------------------------------------
    * Linha de datas (Top 147): Emissao (2), Prz. Entrega (88), Recepcao (174)
    * e Dt. Prometida (260), cada uma 86x45 com o campo de 80 em Top 20.
    * Colunas datetime; o TextBox guarda DATE (fweditdata).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBlocoDatas()
        THIS.AdicionarBlocoData("cnt_4c_Emiss", "lbl_4c_LblEmiss", "txt_4c_Emiss", ;
            "Data Emiss" + CHR(227) + "o ", 2)
        THIS.AdicionarBlocoData("cnt_4c_Entregas", "lbl_4c_LblEntregas", "txt_4c_Entregas", ;
            "Prz. Entrega ", 88)
        THIS.AdicionarBlocoData("cnt_4c_Recepcaos", "lbl_4c_LblRecepcaos", "txt_4c_Recepcaos", ;
            "Recep" + CHR(231) + CHR(227) + "o ", 174)
        THIS.AdicionarBlocoData("cnt_4c_PrzEnts", "lbl_4c_LblPrzEnts", "txt_4c_PrzEnts", ;
            "Dt. Prometida", 260)
    ENDPROC

    PROTECTED PROCEDURE AdicionarBlocoData(par_cContainer, par_cLabel, par_cCampo, par_cCaption, par_nLeft)
        LOCAL loc_oCnt
        THIS.AdicionarContainerDados(par_cContainer, 147, par_nLeft, 86, 45)
        loc_oCnt = EVALUATE("THIS." + par_cContainer)
        THIS.AdicionarRotuloDados(loc_oCnt, par_cLabel, par_cCaption, 3, 3, .F.)
        THIS.AdicionarCampoDados(loc_oCnt, par_cCampo, {}, 3, 20, 80, "", "", 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * cntPedido (Top 96, Left 522, 61x45): npedclis numeric(15,0), digita 6
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBlocoPedido()
        LOCAL loc_oCnt
        THIS.AdicionarContainerDados("cnt_4c_Pedido", 96, 522, 61, 45)
        loc_oCnt = THIS.cnt_4c_Pedido
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblPedido", "Pedido", 3, 3, .F., 34)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Pedido", 0, 3, 20, 55, "K", "999999", 0)
        loc_oCnt.txt_4c_Pedido.MaxLength = 6
    ENDPROC

    *--------------------------------------------------------------------------
    * CntObs2 (Top 96, Left 582, 66x64): Finalidade (codobs2 char(60)) escolhida
    * em FormSIGOPins; o legado so tem o botao (sem campo de texto)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBlocoFinalidade()
        LOCAL loc_oCnt
        THIS.AdicionarContainerDados("cnt_4c_Obs2", 96, 582, 66, 64)
        loc_oCnt = THIS.cnt_4c_Obs2
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblFinalidade", "Finalidade", 3, 3, .F., 50)
        loc_oCnt.AddObject("cmd_4c_BtnMultObs", "CommandButton")
        WITH loc_oCnt.cmd_4c_BtnMultObs
            .Top           = 20
            .Left          = 3
            .Width         = 40
            .Height        = 40
            .Caption       = ""
            .Picture       = gc_4c_CaminhoIcones + "geral_marcar_26.jpg"
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .MousePointer  = 15
            .ToolTipText   = "Selecionar Finalidades"
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * cntLivre (Top 189, Left 2, 352x45): Lacre - nlivdg numeric(15,0)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBlocoLacre()
        LOCAL loc_oCnt
        THIS.AdicionarContainerDados("cnt_4c_Livre", 189, 2, 352, 45)
        loc_oCnt = THIS.cnt_4c_Livre
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblNLivDg", "Lacre", 3, 3, .F., 28)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_NLivDg", 0, 3, 20, 169, "", "999999999999999", 0)
        loc_oCnt.txt_4c_NLivDg.MaxLength = 15
    ENDPROC

    *--------------------------------------------------------------------------
    * BINDEVENTs dos campos e botoes internos. Lookups vao em LostFocus (o
    * legado valida no Valid, ao SAIR do campo) e os handlers ficam PUBLIC.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE VincularEventos()
        BINDEVENT(THIS.cnt_4c_Observacao.txt_4c_CodObs, "GotFocus",  THIS, "CodObsGotFocus")
        BINDEVENT(THIS.cnt_4c_Observacao.txt_4c_CodObs, "LostFocus", THIS, "CodObsLostFocus")
        BINDEVENT(THIS.cnt_4c_Observacao.cmd_4c_BtnMultObs, "Click", THIS, "BtnMultObsClick")
        BINDEVENT(THIS.cnt_4c_Obs2.cmd_4c_BtnMultObs, "Click", THIS, "BtnFinalidadeClick")
        BINDEVENT(THIS.cnt_4c_Entrega.txt_4c_Contas, "LostFocus", THIS, "ContasLostFocus")
        BINDEVENT(THIS.cnt_4c_Entrega.txt_4c_DConta, "LostFocus", THIS, "DContaLostFocus")
        BINDEVENT(THIS.cnt_4c_Entrega.txt_4c_Cpfs, "LostFocus", THIS, "CpfsLostFocus")
        BINDEVENT(THIS.cnt_4c_Entrega.cmd_4c_CmdEntrega, "Click", THIS, "BtnLocalEntregaClick")
        BINDEVENT(THIS.cnt_4c_Nemps.txt_4c_Nemps, "LostFocus", THIS, "NempsLostFocus")
        BINDEVENT(THIS.cnt_4c_Emiss.txt_4c_Emiss, "LostFocus", THIS, "EmissLostFocus")
        BINDEVENT(THIS.cnt_4c_Entregas.txt_4c_Entregas, "LostFocus", THIS, "EntregasLostFocus")
        BINDEVENT(THIS.cnt_4c_Recepcaos.txt_4c_Recepcaos, "LostFocus", THIS, "RecepcaosLostFocus")
        BINDEVENT(THIS.cnt_4c_PrzEnts.txt_4c_PrzEnts, "LostFocus", THIS, "PrzEntsLostFocus")
    ENDPROC

    *--------------------------------------------------------------------------
    * Carga a partir do movimento do form pai (cursor TprMvCab, DataSession
    * do pai): BO <- cursor, configuracao da operacao, padroes do Init legado,
    * tela <- BO, visibilidade/layout por configuracao e modo.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDadosPai()
        LOCAL loc_oBO, loc_nArea, loc_oErro
        loc_oBO = THIS.this_oBusinessObject
        loc_nArea = SELECT()
        TRY
            IF USED("TprMvCab")
                loc_oBO.CarregarDoCursor("TprMvCab")
            ENDIF
            loc_oBO.CarregarConfigOperacao()
            loc_oBO.ObterCnpjEmpresa()
            THIS.AplicarContaEntregaPadrao()
            THIS.AplicarObsPadrao()
            loc_oBO.AplicarPadroes()
            THIS.BOParaForm()
            THIS.AplicarConfigOperacao()
            THIS.AplicarModoCampos()
            THIS.AjustarObjetos()
            THIS.AjustarBotoesPorModo()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro CarregarDadosPai")
        ENDTRY
        SELECT (loc_nArea)
    ENDPROC

    *--------------------------------------------------------------------------
    * Init legado: saida (Opers = 2) sem conta de entrega e DtEntrs 3..6 herda a
    * conta de destino; DtEntrs = 5 usa a conta de entrega do subnivel.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarContaEntregaPadrao()
        LOCAL loc_oBO, loc_cConta
        loc_oBO = THIS.this_oBusinessObject
        IF loc_oBO.this_nOpers = 2 AND EMPTY(loc_oBO.this_cContaEs) AND INLIST(loc_oBO.this_nDtEntrs, 3, 4, 5, 6)
            loc_oBO.this_cContaEs = loc_oBO.this_cContaDs
            IF loc_oBO.this_nDtEntrs = 5
                loc_cConta = loc_oBO.ObterContaEntregaSubNivel()
                IF !EMPTY(loc_cConta)
                    loc_oBO.this_cContaEs = loc_cConta
                ENDIF
            ENDIF
        ENDIF
        IF !EMPTY(loc_oBO.this_cContaEs)
            loc_oBO.CarregarDadosConta(loc_oBO.this_cContaEs)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Init legado: observacao padrao da operacao (ObsPads, ou a de SigCdOop por
    * CFOP) em INSERIR/ALTERAR com a observacao ainda vazia
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarObsPadrao()
        LOCAL loc_oBO, loc_nCodigo, loc_cTexto, loc_cSub
        loc_oBO = THIS.this_oBusinessObject
        IF INLIST(loc_oBO.this_nDigObs, 1, 3) AND INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR") AND EMPTY(loc_oBO.this_cObses)
            loc_nCodigo = loc_oBO.ObterCodigoObsPadrao(THIS.ObterCfopMovimento(.T.))
            IF loc_nCodigo > 0
                loc_cSub = IIF(USED("TmpOperacao"), "TmpOperacao", "")
                loc_cTexto = loc_oBO.ObterObservacaoPadrao(loc_nCodigo, loc_cSub, loc_oBO.this_cCnpjEmpresa)
                IF loc_oBO.this_lObsEmEs
                    loc_oBO.this_nCodObs = loc_nCodigo
                    IF USED("TprMvCab") AND TYPE("TprMvCab.ObsEs") != "U"
                        REPLACE ObsEs WITH loc_cTexto IN TprMvCab
                    ENDIF
                ELSE
                    IF !EMPTY(loc_cTexto)
                        loc_oBO.this_nCodObs = loc_nCodigo
                        loc_oBO.this_cObses  = loc_cTexto
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CFOP do movimento (crSigMvNfi): o Init usa CfoSubs e cai para Cfis; o
    * Valid do codigo de observacao usa so Cfis
    *--------------------------------------------------------------------------
    PROCEDURE ObterCfopMovimento(par_lComSubs)
        LOCAL loc_cCfop
        loc_cCfop = ""
        IF USED("crSigMvNfi")
            IF par_lComSubs AND TYPE("crSigMvNfi.CfoSubs") = "C" AND !EMPTY(crSigMvNfi.CfoSubs)
                loc_cCfop = ALLTRIM(crSigMvNfi.CfoSubs)
            ELSE
                IF TYPE("crSigMvNfi.Cfis") = "C"
                    loc_cCfop = ALLTRIM(crSigMvNfi.Cfis)
                ENDIF
            ENDIF
        ENDIF
        RETURN loc_cCfop
    ENDPROC

    *--------------------------------------------------------------------------
    * BO -> tela (equivale ao ControlSource = TprMvCab.* do legado)
    *--------------------------------------------------------------------------
    PROCEDURE BOParaForm()
        LOCAL loc_oBO
        loc_oBO = THIS.this_oBusinessObject
        THIS.cnt_4c_Volumes.txt_4c_Qtds.Value     = loc_oBO.this_nQtdes
        THIS.cnt_4c_Volumes.txt_4c_Espes.Value    = loc_oBO.this_cEspes
        THIS.cnt_4c_Volumes.txt_4c_PLiqs.Value    = loc_oBO.this_nPLiqs
        THIS.cnt_4c_Volumes.txt_4c_PBrus.Value    = loc_oBO.this_nPBrus
        THIS.cnt_4c_Volumes.txt_4c_ValTrans.Value = loc_oBO.this_nValTrans
        THIS.cnt_4c_Observacao.txt_4c_CodObs.Value       = loc_oBO.this_nCodObs
        THIS.cnt_4c_Observacao.obj_4c_GetDesObs.Value    = loc_oBO.this_cObses
        THIS.cnt_4c_Protocolo.txt_4c_Protocolos.Value    = loc_oBO.this_nProtats
        THIS.cnt_4c_Entrega.txt_4c_Contas.Value   = loc_oBO.this_cContaEs
        THIS.cnt_4c_Entrega.txt_4c_DConta.Value   = loc_oBO.this_cDescContaEs
        THIS.cnt_4c_Entrega.txt_4c_Cpfs.Value     = loc_oBO.this_cCpfContaEs
        THIS.cnt_4c_Codigos.txt_4c_Codigos.Value  = loc_oBO.this_cMascNum
        THIS.cnt_4c_Documentos.txt_4c_Documentos.Value   = loc_oBO.this_cNotas
        THIS.cnt_4c_Documentos.txt_4c_NumeroNota.Value   = loc_oBO.this_cNumeroNota
        THIS.cnt_4c_Ecfs.txt_4c_Ecfs.Value        = loc_oBO.this_cEcfs
        THIS.cnt_4c_Nemps.txt_4c_Nemps.Value      = loc_oBO.this_cNemps
        THIS.cnt_4c_Emiss.txt_4c_Emiss.Value      = ConverterParaData(loc_oBO.this_dDtEmis)
        THIS.cnt_4c_Entregas.txt_4c_Entregas.Value = ConverterParaData(loc_oBO.this_dPrazoEnts)
        THIS.cnt_4c_Recepcaos.txt_4c_Recepcaos.Value = ConverterParaData(loc_oBO.this_dDtRecs)
        THIS.cnt_4c_PrzEnts.txt_4c_PrzEnts.Value  = ConverterParaData(loc_oBO.this_dPrzClis)
        THIS.cnt_4c_Pedido.txt_4c_Pedido.Value    = loc_oBO.this_nPedClis
        THIS.cnt_4c_Livre.txt_4c_NLivDg.Value     = loc_oBO.this_nLivDg
    ENDPROC

    *--------------------------------------------------------------------------
    * tela -> BO, e BO -> TprMvCab do pai. O legado grava direto no cursor via
    * ControlSource, e o form pai le TprMvCab ao voltar - por isso a copia.
    *--------------------------------------------------------------------------
    PROCEDURE FormParaBO()
        LOCAL loc_oBO, loc_lOk, loc_oErro
        loc_lOk = .F.
        loc_oBO = THIS.this_oBusinessObject
        TRY
            loc_oBO.this_nQtdes     = THIS.cnt_4c_Volumes.txt_4c_Qtds.Value
            loc_oBO.this_cEspes     = THIS.cnt_4c_Volumes.txt_4c_Espes.Value
            loc_oBO.this_nPLiqs     = THIS.cnt_4c_Volumes.txt_4c_PLiqs.Value
            loc_oBO.this_nPBrus     = THIS.cnt_4c_Volumes.txt_4c_PBrus.Value
            loc_oBO.this_nValTrans  = THIS.cnt_4c_Volumes.txt_4c_ValTrans.Value
            loc_oBO.this_nCodObs    = THIS.cnt_4c_Observacao.txt_4c_CodObs.Value
            loc_oBO.this_cObses     = THIS.cnt_4c_Observacao.obj_4c_GetDesObs.Value
            loc_oBO.this_nProtats   = THIS.cnt_4c_Protocolo.txt_4c_Protocolos.Value
            loc_oBO.this_cContaEs   = ALLTRIM(THIS.cnt_4c_Entrega.txt_4c_Contas.Value)
            loc_oBO.this_cNotas     = THIS.cnt_4c_Documentos.txt_4c_Documentos.Value
            loc_oBO.this_cNumeroNota = THIS.cnt_4c_Documentos.txt_4c_NumeroNota.Value
            loc_oBO.this_cEcfs      = THIS.cnt_4c_Ecfs.txt_4c_Ecfs.Value
            loc_oBO.this_cNemps     = THIS.cnt_4c_Nemps.txt_4c_Nemps.Value
            loc_oBO.this_dDtEmis    = THIS.cnt_4c_Emiss.txt_4c_Emiss.Value
            loc_oBO.this_dPrazoEnts = THIS.cnt_4c_Entregas.txt_4c_Entregas.Value
            loc_oBO.this_dDtRecs    = THIS.cnt_4c_Recepcaos.txt_4c_Recepcaos.Value
            loc_oBO.this_dPrzClis   = THIS.cnt_4c_PrzEnts.txt_4c_PrzEnts.Value
            loc_oBO.this_nPedClis   = THIS.cnt_4c_Pedido.txt_4c_Pedido.Value
            loc_oBO.this_nLivDg     = THIS.cnt_4c_Livre.txt_4c_NLivDg.Value
            THIS.EscreverCursorPai()
            loc_lOk = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro FormParaBO")
            loc_lOk = .F.
        ENDTRY
        RETURN loc_lOk
    ENDPROC

    PROTECTED PROCEDURE EscreverCursorPai()
        LOCAL loc_oBO
        loc_oBO = THIS.this_oBusinessObject
        IF USED("TprMvCab")
            REPLACE Qtdes WITH loc_oBO.this_nQtdes IN TprMvCab
            REPLACE Espes WITH loc_oBO.this_cEspes IN TprMvCab
            REPLACE PLiqs WITH loc_oBO.this_nPLiqs IN TprMvCab
            REPLACE PBrus WITH loc_oBO.this_nPBrus IN TprMvCab
            REPLACE ValTrans WITH loc_oBO.this_nValTrans IN TprMvCab
            REPLACE CodObs WITH loc_oBO.this_nCodObs IN TprMvCab
            REPLACE Obses WITH loc_oBO.this_cObses IN TprMvCab
            REPLACE CodObs2 WITH loc_oBO.this_cCodObs2 IN TprMvCab
            REPLACE Protats WITH loc_oBO.this_nProtats IN TprMvCab
            REPLACE ContaEs WITH loc_oBO.this_cContaEs IN TprMvCab
            REPLACE Notas WITH loc_oBO.this_cNotas IN TprMvCab
            REPLACE NumeroNota WITH loc_oBO.this_cNumeroNota IN TprMvCab
            REPLACE Ecfs WITH loc_oBO.this_cEcfs IN TprMvCab
            REPLACE Nemps WITH loc_oBO.this_cNemps IN TprMvCab
            REPLACE nPedClis WITH loc_oBO.this_nPedClis IN TprMvCab
            REPLACE NLivDg WITH loc_oBO.this_nLivDg IN TprMvCab
            THIS.GravarDataPai("DtEmis",    loc_oBO.this_dDtEmis)
            THIS.GravarDataPai("PrazoEnts", loc_oBO.this_dPrazoEnts)
            THIS.GravarDataPai("DtRecs",    loc_oBO.this_dDtRecs)
            THIS.GravarDataPai("PrzClis",   loc_oBO.this_dPrzClis)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Coluna datetime do pai recebe DATE da tela sem perder a hora quando o dia
    * nao mudou (o legado regrava a hora do prazo em fDtoSQL)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE GravarDataPai(par_cCampo, par_dValor)
        LOCAL loc_uAtual, loc_dNovo, loc_lMantem
        loc_dNovo = ConverterParaData(par_dValor)
        loc_uAtual = EVALUATE("TprMvCab." + par_cCampo)
        loc_lMantem = .F.
        IF VARTYPE(loc_uAtual) = "T" AND !EMPTY(loc_uAtual) AND !EMPTY(loc_dNovo)
            loc_lMantem = (ConverterParaData(loc_uAtual) = loc_dNovo)
        ENDIF
        IF !loc_lMantem
            IF VARTYPE(loc_uAtual) != "D"
                loc_dNovo = IIF(EMPTY(loc_dNovo), {}, DTOT(loc_dNovo))
            ENDIF
            DO CASE
                CASE UPPER(par_cCampo) == "DTEMIS"
                    REPLACE DtEmis WITH loc_dNovo IN TprMvCab
                CASE UPPER(par_cCampo) == "PRAZOENTS"
                    REPLACE PrazoEnts WITH loc_dNovo IN TprMvCab
                CASE UPPER(par_cCampo) == "DTRECS"
                    REPLACE DtRecs WITH loc_dNovo IN TprMvCab
                CASE UPPER(par_cCampo) == "PRZCLIS"
                    REPLACE PrzClis WITH loc_dNovo IN TprMvCab
            ENDCASE
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Init legado: visibilidade dos blocos e legendas conforme a operacao
    * (SigCdOpe / SigOpCdc / SigOpCdd / SigOpCdi)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarConfigOperacao()
        LOCAL loc_oBO, loc_cTexto
        loc_oBO = THIS.this_oBusinessObject
        THIS.cnt_4c_Observacao.Visible = INLIST(loc_oBO.this_nDigObs, 1, 3)
        THIS.cnt_4c_Entrega.Visible    = INLIST(loc_oBO.this_nDtEntrs, 3, 4, 5, 6)
        THIS.cnt_4c_Obs2.Visible       = (loc_oBO.this_nFinalidade = 1)
        THIS.cnt_4c_Ecfs.Visible       = (loc_oBO.this_nCupFis = 4)
        THIS.cnt_4c_Nemps.Visible      = (loc_oBO.this_nCupFis = 4)
        THIS.cnt_4c_Volumes.Visible    = (loc_oBO.this_nDadosNotas = 1)
        THIS.cnt_4c_Protocolo.Visible  = (loc_oBO.this_nEditProts = 1)
        THIS.cnt_4c_Pedido.Visible     = INLIST(loc_oBO.this_nPedClisCfg, 1, 3, 4, 5)
        THIS.cnt_4c_Documentos.Visible = INLIST(loc_oBO.this_nDigDoc, 1, 3, 4, 5)
        THIS.cnt_4c_Emiss.Visible      = INLIST(loc_oBO.this_nDtEmis, 1, 3)
        THIS.cnt_4c_Entregas.Visible   = INLIST(loc_oBO.this_nDtEntrs, 1, 4, 6)
        THIS.cnt_4c_Recepcaos.Visible  = (loc_oBO.this_nDigRecs = 1)
        THIS.cnt_4c_PrzEnts.Visible    = (loc_oBO.this_nPrzLjs = 1)

        THIS.cnt_4c_Volumes.lbl_4c_LblTransp.Caption    = "Transporte"
        THIS.cnt_4c_Volumes.lbl_4c_LblVlrTransp.Caption = "Valor Transporte"
        IF !EMPTY(loc_oBO.this_cDocTransp)
            THIS.cnt_4c_Volumes.lbl_4c_LblTransp.Caption    = ALLTRIM(loc_oBO.this_cDocTransp)
            THIS.cnt_4c_Volumes.lbl_4c_LblVlrTransp.Caption = "Valor " + ALLTRIM(loc_oBO.this_cDocTransp)
        ENDIF
        THIS.cnt_4c_Entregas.lbl_4c_LblEntregas.Caption = "Prz. Entrega"
        IF (loc_oBO.this_nDckPrze = 1 OR loc_oBO.this_nChkPrzEnts = 1) AND !EMPTY(loc_oBO.this_cDocPrzE)
            THIS.cnt_4c_Entregas.lbl_4c_LblEntregas.Caption = ALLTRIM(PROPER(loc_oBO.this_cDocPrzE))
        ENDIF
        loc_cTexto = "Dt. Prometida"
        IF !EMPTY(loc_oBO.this_cDocPrzLjs)
            loc_cTexto = ALLTRIM(loc_oBO.this_cDocPrzLjs)
        ENDIF
        THIS.cnt_4c_PrzEnts.lbl_4c_LblPrzEnts.Caption = loc_cTexto
    ENDPROC

    *--------------------------------------------------------------------------
    * When dos campos do legado: editavel so em INSERIR/ALTERAR (Entregas so em
    * INSERIR; Codigos nunca; Documento/Nota conforme NFiscals/DigDoc; nome e
    * CPF da conta so enquanto nao ha conta). ReadOnly em vez de Enabled para o
    * texto nao ficar acinzentado como no When do legado.
    *--------------------------------------------------------------------------
    PROCEDURE AplicarModoCampos()
        LOCAL loc_oBO, loc_lEdita, loc_lDoc, loc_lSemConta
        loc_oBO = THIS.this_oBusinessObject
        loc_lEdita = INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
        loc_lDoc = loc_lEdita AND !INLIST(loc_oBO.this_nNFiscals, 1, 2) AND !INLIST(loc_oBO.this_nDigDoc, 4, 5)
        loc_lSemConta = loc_lEdita AND EMPTY(THIS.cnt_4c_Entrega.txt_4c_Contas.Value)
        THIS.cnt_4c_Volumes.txt_4c_Qtds.ReadOnly     = !loc_lEdita
        THIS.cnt_4c_Volumes.txt_4c_Espes.ReadOnly    = !loc_lEdita
        THIS.cnt_4c_Volumes.txt_4c_PLiqs.ReadOnly    = !loc_lEdita
        THIS.cnt_4c_Volumes.txt_4c_PBrus.ReadOnly    = !loc_lEdita
        THIS.cnt_4c_Volumes.txt_4c_ValTrans.ReadOnly = !loc_lEdita
        THIS.cnt_4c_Observacao.txt_4c_CodObs.ReadOnly    = !loc_lEdita
        *-- When do legado: com acesso ALTINFO edita exceto em EXCLUIR; sem acesso cai no DoDefault (editavel)
        IF fChecaAcesso(THIS.ObterOperacaoAcesso(), "ALTINFO")
            THIS.cnt_4c_Observacao.obj_4c_GetDesObs.ReadOnly = (THIS.this_cPcEscolha == "EXCLUIR")
        ELSE
            THIS.cnt_4c_Observacao.obj_4c_GetDesObs.ReadOnly = .F.
        ENDIF
        THIS.cnt_4c_Protocolo.txt_4c_Protocolos.ReadOnly = !loc_lEdita
        THIS.cnt_4c_Entrega.txt_4c_Contas.ReadOnly   = !loc_lEdita
        THIS.cnt_4c_Entrega.txt_4c_DConta.ReadOnly   = !loc_lSemConta
        THIS.cnt_4c_Entrega.txt_4c_Cpfs.ReadOnly     = !loc_lSemConta
        THIS.cnt_4c_Documentos.txt_4c_Documentos.ReadOnly = !loc_lDoc
        THIS.cnt_4c_Documentos.txt_4c_NumeroNota.ReadOnly = !loc_lDoc
        THIS.cnt_4c_Ecfs.txt_4c_Ecfs.ReadOnly        = !loc_lEdita
        THIS.cnt_4c_Nemps.txt_4c_Nemps.ReadOnly      = !loc_lEdita
        THIS.cnt_4c_Emiss.txt_4c_Emiss.ReadOnly      = !loc_lEdita
        THIS.cnt_4c_Entregas.txt_4c_Entregas.ReadOnly = (THIS.this_cPcEscolha != "INSERIR")
        THIS.cnt_4c_Recepcaos.txt_4c_Recepcaos.ReadOnly = !loc_lEdita
        THIS.cnt_4c_PrzEnts.txt_4c_PrzEnts.ReadOnly  = !loc_lEdita
        THIS.cnt_4c_Pedido.txt_4c_Pedido.ReadOnly    = !(loc_lEdita AND loc_oBO.this_nPedClisCfg != 5)
        THIS.cnt_4c_Livre.txt_4c_NLivDg.ReadOnly     = !loc_lEdita
    ENDPROC

    *--------------------------------------------------------------------------
    * Operacao usada na checagem de acesso ALTINFO (o legado passa
    * Padl(SigCdOpe.nDopes, 8, "0"); o BO nao guarda nDopes)
    *--------------------------------------------------------------------------
    PROCEDURE ObterOperacaoAcesso()
        RETURN THIS.this_oBusinessObject.this_cOperacao
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustaObjs do legado: reposiciona os blocos VISIVEIS em linhas. Linha 1 a
    * partir de cntCodigos (Codigos e Documentos ficam fixos), linha 2 logo
    * abaixo, depois Observacao, Entrega e Volumes empilhados na mesma coluna.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarObjetos()
        LOCAL loc_nLf0, loc_nTp0, loc_nLft, loc_nTop, loc_nAltLinha
        loc_nLf0 = THIS.cnt_4c_Codigos.Left
        loc_nTp0 = THIS.cnt_4c_Codigos.Top
        loc_nAltLinha = THIS.cnt_4c_Codigos.Height
        loc_nLft = loc_nLf0 + THIS.cnt_4c_Documentos.Width + THIS.cnt_4c_Codigos.Width
        loc_nTop = loc_nTp0
        loc_nLft = THIS.PosicionarBloco(THIS.cnt_4c_Ecfs, loc_nLft, loc_nTop)
        loc_nLft = THIS.PosicionarBloco(THIS.cnt_4c_Nemps, loc_nLft, loc_nTop)
        loc_nLft = THIS.PosicionarBloco(THIS.cnt_4c_Protocolo, loc_nLft, loc_nTop)
        loc_nLft = THIS.PosicionarBloco(THIS.cnt_4c_Pedido, loc_nLft, loc_nTop)
        loc_nLft = loc_nLf0
        loc_nTop = loc_nTp0 + loc_nAltLinha + 1
        loc_nLft = THIS.PosicionarBloco(THIS.cnt_4c_Emiss, loc_nLft, loc_nTop)
        loc_nLft = THIS.PosicionarBloco(THIS.cnt_4c_Entregas, loc_nLft, loc_nTop)
        loc_nLft = THIS.PosicionarBloco(THIS.cnt_4c_Recepcaos, loc_nLft, loc_nTop)
        loc_nLft = THIS.PosicionarBloco(THIS.cnt_4c_PrzEnts, loc_nLft, loc_nTop)
        loc_nLft = THIS.PosicionarBloco(THIS.cnt_4c_Livre, loc_nLft, loc_nTop)
        loc_nLft = loc_nLf0
        IF THIS.cnt_4c_Emiss.Visible OR THIS.cnt_4c_Entregas.Visible OR THIS.cnt_4c_Recepcaos.Visible OR ;
                THIS.cnt_4c_PrzEnts.Visible OR THIS.cnt_4c_Livre.Visible
            loc_nTop = loc_nTop + loc_nAltLinha + 1
        ENDIF
        IF THIS.cnt_4c_Observacao.Visible
            THIS.PosicionarBloco(THIS.cnt_4c_Observacao, loc_nLft, loc_nTop)
            loc_nTop = loc_nTop + THIS.cnt_4c_Observacao.Height + 1
        ENDIF
        IF THIS.cnt_4c_Entrega.Visible
            THIS.PosicionarBloco(THIS.cnt_4c_Entrega, loc_nLft, loc_nTop)
            loc_nTop = loc_nTop + THIS.cnt_4c_Entrega.Height + 1
        ENDIF
        IF THIS.cnt_4c_Volumes.Visible
            THIS.PosicionarBloco(THIS.cnt_4c_Volumes, loc_nLft, loc_nTop)
        ENDIF
    ENDPROC

    *-- Coloca o bloco em (Left, Top) se visivel e devolve o Left do proximo
    PROTECTED PROCEDURE PosicionarBloco(par_oBloco, par_nLeft, par_nTop)
        LOCAL loc_nProximo
        loc_nProximo = par_nLeft
        IF par_oBloco.Visible
            par_oBloco.Left = par_nLeft
            par_oBloco.Top  = par_nTop
            loc_nProximo = par_nLeft + par_oBloco.Width
        ENDIF
        RETURN loc_nProximo
    ENDPROC

    *--------------------------------------------------------------------------
    * Data digitada anterior a 01/01/1900 eh recusada (Valid dos quatro campos
    * de data); a data volta vazia para o usuario redigitar
    *--------------------------------------------------------------------------
    PROCEDURE EmissLostFocus()
        THIS.ValidarDataCampo(THIS.cnt_4c_Emiss.txt_4c_Emiss)
    ENDPROC

    PROCEDURE EntregasLostFocus()
        THIS.ValidarDataCampo(THIS.cnt_4c_Entregas.txt_4c_Entregas)
    ENDPROC

    PROCEDURE RecepcaosLostFocus()
        THIS.ValidarDataCampo(THIS.cnt_4c_Recepcaos.txt_4c_Recepcaos)
    ENDPROC

    PROCEDURE PrzEntsLostFocus()
        THIS.ValidarDataCampo(THIS.cnt_4c_PrzEnts.txt_4c_PrzEnts)
    ENDPROC

    PROTECTED PROCEDURE ValidarDataCampo(par_oTxt)
        IF !par_oTxt.ReadOnly AND !EMPTY(par_oTxt.Value)
            IF ConverterParaData(par_oTxt.Value) < {^1900-01-01}
                MsgAviso("Data incorreta. Informe uma data V" + CHR(225) + "lida!!!!", "Aten" + CHR(231) + CHR(227) + "o")
                par_oTxt.Value = {}
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * getNemps.Valid: numero de serie da impressora fiscal precisa existir em
    * SIGFIMPF (comparado codificado, como o legado)
    *--------------------------------------------------------------------------
    PROCEDURE NempsLostFocus()
        LOCAL loc_oTxt, loc_nSituacao
        loc_oTxt = THIS.cnt_4c_Nemps.txt_4c_Nemps
        IF !EMPTY(loc_oTxt.Value) AND !loc_oTxt.ReadOnly
            loc_nSituacao = THIS.this_oBusinessObject.ImpressoraFiscalCadastrada(loc_oTxt.Value)
            DO CASE
                CASE loc_nSituacao = 0
                    MsgAviso("Impressora Fiscal n" + CHR(227) + "o Cadastrada!!", "ERRO")
                    loc_oTxt.Value = ""
                CASE loc_nSituacao < 0
                    MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o (CrSIGFIMPF)")
            ENDCASE
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * getCodObs: guarda o valor ao entrar (Tag do legado) e valida ao sair.
    * Valor inexistente na faixa abre o picker de observacoes; ESC volta ao
    * valor anterior; escolhido, carrega o texto da observacao.
    *--------------------------------------------------------------------------
    PROCEDURE CodObsGotFocus()
        THIS.this_nCodObsAnterior = THIS.cnt_4c_Observacao.txt_4c_CodObs.Value
    ENDPROC

    PROCEDURE CodObsLostFocus()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.CodObsLostFocusExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE CodObsLostFocusExec()
        LOCAL loc_oTxt, loc_nValor, loc_nIni, loc_nFim
        loc_nIni = 0
        loc_nFim = 999
        loc_oTxt = THIS.cnt_4c_Observacao.txt_4c_CodObs
        loc_nValor = loc_oTxt.Value
        IF loc_nValor != 0 AND loc_nValor != THIS.this_nCodObsAnterior AND !loc_oTxt.ReadOnly
            THIS.this_oBusinessObject.ObterFaixaObservacao(THIS.ObterCfopMovimento(.F.), @loc_nIni, @loc_nFim)
            IF THIS.BuscarObservacao(loc_nValor, loc_nIni, loc_nFim)
                loc_oTxt.Value = THIS.this_nObsSel
                THIS.MontarObservacao(THIS.this_nObsSel)
            ELSE
                loc_oTxt.Value = THIS.this_nCodObsAnterior
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Picker de observacoes da faixa [ini, fim]: o Init do FormBuscaAuxiliar ja
    * tenta o match exato; so mostra o dialogo quando nao resolveu
    *--------------------------------------------------------------------------
    PROCEDURE BuscarObservacao(par_nValor, par_nIni, par_nFim)
        LOCAL loc_oBusca, loc_lSel, loc_oErro
        loc_lSel = .F.
        loc_oBusca = .NULL.
        THIS.this_nObsSel = 0
        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdObs", "cursor_4c_BuscaObs", ;
                "codigos", ALLTRIM(STR(par_nValor)), "Observa" + CHR(231) + CHR(245) + "es", .F., .T., ;
                "codigos BETWEEN " + FormatarNumeroSQL(par_nIni, 0) + " AND " + FormatarNumeroSQL(par_nFim, 0))
        CATCH TO loc_oErro
            MsgErro("Erro ao abrir a busca de observa" + CHR(231) + CHR(245) + "es: " + loc_oErro.Message, "Formsigopinf.BuscarObservacao")
            loc_oBusca = .NULL.
        ENDTRY
        IF VARTYPE(loc_oBusca) = "O"
            IF !loc_oBusca.this_lAchouRegistro
                loc_oBusca.mAddColuna("codigos", "999", "C" + CHR(243) + "d.")
                loc_oBusca.mAddColuna("descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
                loc_oBusca.Show()
            ENDIF
            IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaObs")
                SELECT cursor_4c_BuscaObs
                THIS.this_nObsSel = TratarNulo(codigos, 0)
                loc_lSel = (THIS.this_nObsSel > 0)
            ENDIF
            loc_oBusca.Release()
        ENDIF
        IF USED("cursor_4c_BuscaObs")
            USE IN cursor_4c_BuscaObs
        ENDIF
        RETURN loc_lSel
    ENDPROC

    *-- montaobs do legado: texto da observacao escolhida na caixa de texto
    PROCEDURE MontarObservacao(par_nCodigo)
        LOCAL loc_oBO, loc_cTexto
        loc_oBO = THIS.this_oBusinessObject
        loc_cTexto = loc_oBO.ObterObservacaoPadrao(par_nCodigo, IIF(USED("TmpOperacao"), "TmpOperacao", ""), ;
            loc_oBO.this_cCnpjEmpresa)
        IF !EMPTY(loc_cTexto)
            THIS.cnt_4c_Observacao.obj_4c_GetDesObs.Value = loc_cTexto
        ENDIF
        THIS.cnt_4c_Observacao.obj_4c_GetDesObs.Refresh()
        THIS.cnt_4c_Observacao.txt_4c_CodObs.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * btnMultObs (observacoes): so em INSERIR/ALTERAR; com codigo digitado o
    * legado recusa. FormSIGOPins grava o texto escolhido em TprMvCab.obses.
    *--------------------------------------------------------------------------
    PROCEDURE BtnMultObsClick()
        LOCAL loc_oDlg, loc_oErro, loc_oBO
        loc_oDlg = .NULL.
        IF INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
            IF THIS.cnt_4c_Observacao.txt_4c_CodObs.Value > 0
                MsgErro("Para Selecionar M" + CHR(250) + "ltiplas Observa" + CHR(231) + CHR(245) + "es N" + CHR(227) + "o" + CHR(13) + ;
                    "Pode Ser Informado o C" + CHR(243) + "digo de Observa" + CHR(231) + CHR(227) + "o", ;
                    "Aten" + CHR(231) + CHR(227) + "o")
                THIS.cnt_4c_Observacao.txt_4c_CodObs.SetFocus()
            ELSE
                THIS.EscreverCursorPai()
                TRY
                    loc_oDlg = CREATEOBJECT("FormSIGOPins")
                CATCH TO loc_oErro
                    MsgErro("Erro ao abrir a sele" + CHR(231) + CHR(227) + "o de observa" + CHR(231) + CHR(245) + "es: " + ;
                        loc_oErro.Message, "Formsigopinf.BtnMultObsClick")
                    loc_oDlg = .NULL.
                ENDTRY
                IF VARTYPE(loc_oDlg) = "O"
                    loc_oDlg.Show()
                    loc_oBO = THIS.this_oBusinessObject
                    IF USED("TprMvCab")
                        loc_oBO.this_cObses = TratarNulo(EVALUATE("TprMvCab.Obses"), "")
                    ENDIF
                    THIS.cnt_4c_Observacao.obj_4c_GetDesObs.Value = loc_oBO.this_cObses
                    THIS.cnt_4c_Observacao.obj_4c_GetDesObs.Refresh()
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CntObs2.btnMultObs (Finalidade): Do Form SigOpIns With poDataMgr,
    * TprMvCab.CodObs2 e Replace CodObs2 With Alltrim(listaObs)
    *--------------------------------------------------------------------------
    PROCEDURE BtnFinalidadeClick()
        LOCAL loc_oDlg, loc_oErro, loc_oBO
        loc_oDlg = .NULL.
        loc_oBO = THIS.this_oBusinessObject
        IF INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
            TRY
                loc_oDlg = CREATEOBJECT("FormSIGOPins", ALLTRIM(loc_oBO.this_cCodObs2))
            CATCH TO loc_oErro
                MsgErro("Erro ao abrir a sele" + CHR(231) + CHR(227) + "o de finalidades: " + ;
                    loc_oErro.Message, "Formsigopinf.BtnFinalidadeClick")
                loc_oDlg = .NULL.
            ENDTRY
            IF VARTYPE(loc_oDlg) = "O"
                loc_oDlg.Show()
                IF loc_oDlg.this_lConfirmado
                    loc_oBO.this_cCodObs2 = LEFT(ALLTRIM(loc_oDlg.this_cListaSelecionadas), 60)
                    IF USED("TprMvCab")
                        REPLACE CodObs2 WITH loc_oBO.this_cCodObs2 IN TprMvCab
                    ENDIF
                ENDIF
                loc_oDlg.Release()
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Picker de contas (SigCdCli) por codigo, nome ou CPF/CNPJ. Devolve .T. com
    * conta/nome/CPF em this_cContaSel/this_cNomeSel/this_cCpfSel. NAO usa
    * fAcessoContas: ele preenche o campo com o primeiro registro parcial.
    *--------------------------------------------------------------------------
    PROCEDURE BuscarConta(par_cCampo, par_cValor)
        LOCAL loc_oBusca, loc_lSel, loc_oErro
        loc_lSel = .F.
        loc_oBusca = .NULL.
        THIS.this_cContaSel = ""
        THIS.this_cNomeSel  = ""
        THIS.this_cCpfSel   = ""
        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdCli", "cursor_4c_BuscaConta", ;
                par_cCampo, ALLTRIM(par_cValor), "Clientes", .F., .T., "", 1000)
        CATCH TO loc_oErro
            MsgErro("Erro ao abrir a busca de contas: " + loc_oErro.Message, "Formsigopinf.BuscarConta")
            loc_oBusca = .NULL.
        ENDTRY
        IF VARTYPE(loc_oBusca) = "O"
            IF !loc_oBusca.this_lAchouRegistro
                loc_oBusca.mAddColuna("Cpfs", "", "C.P.F. / C.N.P.J.")
                loc_oBusca.mAddColuna("Rclis", "", "Nome")
                loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna("Grupos", "", "Grupo")
                loc_oBusca.Show()
            ENDIF
            IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaConta")
                SELECT cursor_4c_BuscaConta
                THIS.this_cContaSel = ALLTRIM(TratarNulo(iclis, ""))
                THIS.this_cNomeSel  = ALLTRIM(TratarNulo(rclis, ""))
                THIS.this_cCpfSel   = ALLTRIM(TratarNulo(cpfs, ""))
                loc_lSel = !EMPTY(THIS.this_cContaSel)
            ENDIF
            loc_oBusca.Release()
        ENDIF
        IF USED("cursor_4c_BuscaConta")
            USE IN cursor_4c_BuscaConta
        ENDIF
        RETURN loc_lSel
    ENDPROC

    *-- Limpa conta, nome e CPF da entrega (e reavalia o que fica editavel)
    PROTECTED PROCEDURE LimparContaEntrega()
        THIS.cnt_4c_Entrega.txt_4c_Contas.Value = ""
        THIS.cnt_4c_Entrega.txt_4c_DConta.Value = ""
        THIS.cnt_4c_Entrega.txt_4c_Cpfs.Value   = ""
        THIS.AplicarModoCampos()
    ENDPROC

    *--------------------------------------------------------------------------
    * Aceita a conta de entrega: carrega nome/CPF, aplica a situacao da conta
    * (ExibSits = 4) e a regra ChCtEntrs (diferente do destino/origem)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AceitarContaEntrega(par_cConta)
        LOCAL loc_oBO, loc_lAceita, loc_cMsg
        loc_oBO = THIS.this_oBusinessObject
        loc_lAceita = loc_oBO.CarregarDadosConta(par_cConta)
        IF !loc_lAceita
            THIS.LimparContaEntrega()
        ELSE
            IF loc_oBO.ConsultarSituacaoConta(par_cConta)
                MsgAviso(loc_oBO.this_cSitMensagem, "SITUA" + CHR(199) + CHR(195) + "O")
                IF loc_oBO.this_lSitBloqueiaMov
                    MsgAviso("Movimenta" + CHR(231) + CHR(227) + "o Bloqueada pela Situacao da Conta...", "Aten" + CHR(231) + CHR(227) + "o")
                    loc_lAceita = .F.
                ENDIF
                IF loc_lAceita AND loc_oBO.this_lSitBloqueiaDesc
                    loc_lAceita = .F.
                ENDIF
            ENDIF
            IF loc_lAceita
                IF (loc_oBO.this_nChCtEntrs = 1 AND ALLTRIM(par_cConta) == ALLTRIM(loc_oBO.this_cContaDs)) OR ;
                        (loc_oBO.this_nChCtEntrs = 2 AND ALLTRIM(par_cConta) == ALLTRIM(loc_oBO.this_cContaOs))
                    loc_cMsg = IIF(loc_oBO.this_nChCtEntrs = 1, "Destino", "Origem")
                    MsgAviso("Conta de Entrega Tem que ser diferente da Conta de " + loc_cMsg, "Aten" + CHR(231) + CHR(227) + "o")
                    loc_lAceita = .F.
                ENDIF
            ENDIF
            IF loc_lAceita
                THIS.cnt_4c_Entrega.txt_4c_Contas.Value = ALLTRIM(par_cConta)
                THIS.cnt_4c_Entrega.txt_4c_DConta.Value = loc_oBO.this_cDescContaEs
                THIS.cnt_4c_Entrega.txt_4c_Cpfs.Value   = loc_oBO.this_cCpfContaEs
                THIS.AplicarModoCampos()
            ELSE
                THIS.LimparContaEntrega()
            ENDIF
        ENDIF
    ENDPROC

    *-- getContas.Valid: conta digitada; sem achar abre o picker (ESC limpa)
    PROCEDURE ContasLostFocus()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ContasLostFocusExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE ContasLostFocusExec()
        LOCAL loc_cConta
        loc_cConta = ALLTRIM(THIS.cnt_4c_Entrega.txt_4c_Contas.Value)
        IF !THIS.cnt_4c_Entrega.txt_4c_Contas.ReadOnly
            IF EMPTY(loc_cConta)
                THIS.LimparContaEntrega()
            ELSE
                IF THIS.this_oBusinessObject.CarregarDadosConta(loc_cConta)
                    THIS.AceitarContaEntrega(loc_cConta)
                ELSE
                    IF THIS.BuscarConta("iclis", loc_cConta)
                        THIS.AceitarContaEntrega(THIS.this_cContaSel)
                    ELSE
                        THIS.LimparContaEntrega()
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *-- getDConta.Valid: nome digitado (so quando nao ha conta); abre o picker
    PROCEDURE DContaLostFocus()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.DContaLostFocusExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE DContaLostFocusExec()
        LOCAL loc_cNome
        loc_cNome = ALLTRIM(THIS.cnt_4c_Entrega.txt_4c_DConta.Value)
        IF !THIS.cnt_4c_Entrega.txt_4c_DConta.ReadOnly AND !EMPTY(loc_cNome)
            IF THIS.BuscarConta("rclis", loc_cNome)
                THIS.AceitarContaEntrega(THIS.this_cContaSel)
            ELSE
                THIS.LimparContaEntrega()
            ENDIF
        ENDIF
    ENDPROC

    *-- getCpfs.LostFocus: normaliza o CPF/CNPJ, acha a conta ou oferece cadastrar
    PROCEDURE CpfsLostFocus()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.CpfsLostFocusExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE CpfsLostFocusExec()
        LOCAL loc_oTxt, loc_oBO, loc_cCgc, loc_cCpf, loc_cConta, loc_nQtd, loc_lDummy
        loc_oTxt = THIS.cnt_4c_Entrega.txt_4c_Cpfs
        loc_oBO = THIS.this_oBusinessObject
        loc_cConta = ""
        IF !loc_oTxt.ReadOnly AND !EMPTY(loc_oTxt.Value)
            loc_cCgc = STRTRAN(STRTRAN(STRTRAN(ALLTRIM(loc_oTxt.Value), ".", ""), "-", ""), "/", "")
            IF LEN(ALLTRIM(loc_cCgc)) <> 14
                loc_cCpf = TRANSFORM(loc_cCgc, "@R 999.999.999-99")
            ELSE
                loc_cCpf = TRANSFORM(loc_cCgc, "@R 99.999.999/9999-99")
            ENDIF
            loc_oTxt.Value = loc_cCpf
            loc_lDummy = INLIST(loc_cCpf, "999.999.999-99", "99.999.999/9999-99")
            loc_nQtd = IIF(loc_lDummy, 0, loc_oBO.LocalizarContaPorCpf(loc_cCpf))
            IF loc_nQtd > 0
                loc_cConta = loc_oBO.this_cContaLocalizada
            ELSE
                IF THIS.this_cPcEscolha = "INSERIR" AND ;
                        MsgConfirma("Conta N" + CHR(227) + "o Cadastrada!!! Deseja Cadastrar?", "Conta")
                    loc_cConta = THIS.CadastrarConta(IIF(loc_lDummy, "", loc_cCpf))
                ENDIF
                IF EMPTY(loc_cConta)
                    IF THIS.BuscarConta("cpfs", IIF(loc_lDummy, "", loc_cCpf))
                        loc_cConta = THIS.this_cContaSel
                    ENDIF
                ENDIF
            ENDIF
            IF EMPTY(loc_cConta)
                THIS.LimparContaEntrega()
            ELSE
                THIS.AceitarContaEntrega(loc_cConta)
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Do Form SigCdCli With cpf, grupo padrao, .F., .T., .F., "1", "1" To RetCli.
    * Devolve a conta (IClis) cadastrada, ou "" se nada foi gravado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CadastrarConta(par_cCpf)
        LOCAL loc_oCli, loc_oErro, loc_cRet, loc_cConta
        loc_oCli = .NULL.
        loc_cConta = ""
        TRY
            loc_oCli = CREATEOBJECT("FormCliente", par_cCpf, THIS.this_oBusinessObject.ObterGrupoPadraoCliente(), ;
                0, .T., "", "1", "1")
        CATCH TO loc_oErro
            MsgErro("Erro ao abrir o cadastro de contas: " + loc_oErro.Message, "Formsigopinf.CadastrarConta")
            loc_oCli = .NULL.
        ENDTRY
        IF VARTYPE(loc_oCli) = "O"
            loc_oCli.Show()
            loc_cRet = ALLTRIM(loc_oCli.RetCodCliente)
            loc_oCli.Release()
            IF !EMPTY(loc_cRet)
                IF LEN(loc_cRet) <= 10 AND THIS.this_oBusinessObject.CarregarDadosConta(loc_cRet)
                    loc_cConta = loc_cRet
                ELSE
                    IF THIS.this_oBusinessObject.LocalizarContaPorCpf(loc_cRet) > 0
                        loc_cConta = THIS.this_oBusinessObject.this_cContaLocalizada
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
        RETURN loc_cConta
    ENDPROC

    *--------------------------------------------------------------------------
    * cntEntrega.cmdEntrega.Valid: local de entrega da conta (FormEnd =
    * SigCdEnd). Em INSERIR/ALTERAR o endereco escolhido volta em LocalEnts.
    *--------------------------------------------------------------------------
    PROCEDURE BtnLocalEntregaClick()
        LOCAL loc_oBO, loc_oEnd, loc_oErro, loc_cConta
        loc_oBO = THIS.this_oBusinessObject
        loc_oEnd = .NULL.
        IF INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR", "CONSULTAR")
            loc_cConta = ALLTRIM(THIS.cnt_4c_Entrega.txt_4c_Contas.Value)
            IF EMPTY(loc_cConta)
                MsgAviso("Informe a conta de entrega antes de escolher o local.", "Aten" + CHR(231) + CHR(227) + "o")
            ELSE
                IF loc_oBO.CarregarDadosConta(loc_cConta)
                    TRY
                        loc_oEnd = CREATEOBJECT("FormEnd", loc_oBO.this_cGrupoContaEs, loc_cConta, ;
                            loc_oBO.this_cDescContaEs, THIS.this_cPcEscolha, .NULL., loc_oBO.this_nLocalEnts)
                    CATCH TO loc_oErro
                        MsgErro("Erro ao abrir o local de entrega: " + loc_oErro.Message, "Formsigopinf.BtnLocalEntregaClick")
                        loc_oEnd = .NULL.
                    ENDTRY
                    IF VARTYPE(loc_oEnd) = "O"
                        loc_oEnd.Show()
                        IF INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
                            THIS.EscolherLocalEntrega(loc_cConta)
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *-- fEndEntrega(@laArray, poDataMgr): laArray(2) = codigo do local escolhido
    PROTECTED PROCEDURE EscolherLocalEntrega(par_cConta)
        LOCAL loc_oCnx, loc_oErro
        LOCAL ARRAY loc_aEnd[1]
        loc_oCnx = .NULL.
        TRY
            loc_oCnx = CREATEOBJECT("fSqlConector", gnConnHandle)
            IF VARTYPE(loc_oCnx) = "O"
                loc_oCnx.pOpnRelease = .T.
                loc_aEnd[1] = par_cConta
                IF fEndEntrega(@loc_aEnd, loc_oCnx)
                    IF ALEN(loc_aEnd) >= 2 AND VARTYPE(loc_aEnd[2]) = "N"
                        THIS.this_oBusinessObject.this_nLocalEnts = loc_aEnd[2]
                        IF USED("TprMvCab")
                            REPLACE LocalEnts WITH loc_aEnd[2] IN TprMvCab
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao escolher o local de entrega: " + loc_oErro.Message, "Formsigopinf.EscolherLocalEntrega")
        ENDTRY
        loc_oCnx = .NULL.
    ENDPROC

    *--------------------------------------------------------------------------
    * Cria um container transparente de agrupamento (cntXxx do legado)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarContainerDados(par_cNome, par_nTop, par_nLeft, par_nWidth, par_nHeight)
        THIS.AddObject(par_cNome, "Container")
        WITH EVALUATE("THIS." + par_cNome)
            .Top         = par_nTop
            .Left        = par_nLeft
            .Width       = par_nWidth
            .Height      = par_nHeight
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * Label da classe "say": legado nao declara Width nem Alignment (esquerda,
    * AutoSize). AutoSize eh no-op em AddObject, entao Width explicita que caiba
    * o texto; BackStyle 0 deixa a caixa invisivel.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarRotuloDados(par_oPai, par_cNome, par_cCaption, par_nLeft, par_nTop, par_lNegrito, par_nWidth)
        LOCAL loc_nWidth
        loc_nWidth = IIF(VARTYPE(par_nWidth) = "N" AND par_nWidth > 0, par_nWidth, ;
            LEN(par_cCaption) * IIF(par_lNegrito, 7, 6) + 8)
        par_oPai.AddObject(par_cNome, "Label")
        WITH EVALUATE("par_oPai." + par_cNome)
            .AutoSize  = .F.
            .WordWrap  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = par_cCaption
            .Left      = par_nLeft
            .Top       = par_nTop
            .Width     = loc_nWidth
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = par_lNegrito
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * TextBox da classe fwget (Height 23, SpecialEffect 1, Margin 0, texto
    * preto, borda cinza 100). par_xValor define o tipo do Value ("" char / 0
    * numerico). MaxLength vem da coluna no schema (nunca do Width); numerico
    * nao leva MaxLength (o InputMask limita).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarCampoDados(par_oPai, par_cNome, par_xValor, par_nLeft, par_nTop, par_nWidth, par_cFormat, par_cMascara, par_nMaxLen)
        par_oPai.AddObject(par_cNome, "TextBox")
        WITH EVALUATE("par_oPai." + par_cNome)
            .FontName         = "Tahoma"
            .FontSize         = 8
            .Alignment        = 3
            .Left             = par_nLeft
            .Top              = par_nTop
            .Width            = par_nWidth
            .Height           = 23
            .Margin           = 0
            .SpecialEffect    = 1
            .ForeColor        = RGB(0, 0, 0)
            .BorderColor      = RGB(100, 100, 100)
            .DisabledBackColor = RGB(255, 255, 255)
            IF !EMPTY(par_cFormat)
                .Format = par_cFormat
            ENDIF
            IF !EMPTY(par_cMascara)
                .InputMask = par_cMascara
            ENDIF
            IF VARTYPE(par_nMaxLen) = "N" AND par_nMaxLen > 0
                .MaxLength = par_nMaxLen
            ENDIF
            .Value   = par_xValor
            .Visible = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * cntVolumes (Top 264, Left 488, 509x66): Qtde / Especie / Pesos / Frete
    * Colunas: qtdes n(6), espes c(10), pliqs/pbrus n(7,2), valtrans n(8,2)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBlocoVolumes()
        LOCAL loc_oCnt
        THIS.AdicionarContainerDados("cnt_4c_Volumes", 264, 488, 509, 66)
        loc_oCnt = THIS.cnt_4c_Volumes
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblTransp", "Transporte", 3, 3, .T.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblQtds", "Qtde.", 3, 23, .F.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblEspes", "Esp" + CHR(233) + "cie", 57, 23, .F.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblPLiqs", "Peso L" + CHR(237) + "quido", 147, 23, .F.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblPBrus", "Peso Bruto", 223, 23, .F.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblVlrTransp", "Valor Transporte", 299, 23, .F.)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Qtds",     0,  3,  40, 51, "K", "999999", 6)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Espes",    "", 57, 40, 87, "",  "",       10)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_PLiqs",    0,  147, 40, 73, "", "99,999.99", 0)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_PBrus",    0,  223, 40, 73, "", "99,999.99", 0)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_ValTrans", 0,  299, 40, 90, "", "999,999.99", 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * cntObservacao (Top 228, Left 12, 465x303): codigo, texto e botao de
    * multiplas observacoes. obses eh text (EditBox sem limite); codobs n(3).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBlocoObservacao()
        LOCAL loc_oCnt
        THIS.AdicionarContainerDados("cnt_4c_Observacao", 228, 12, 465, 303)
        loc_oCnt = THIS.cnt_4c_Observacao
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblObservas", ;
            "Observa" + CHR(231) + CHR(227) + "o :", 3, 23, .T.)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_CodObs", 0, 92, 19, 32, "", "999", 0)
        loc_oCnt.AddObject("obj_4c_GetDesObs", "EditBox")
        WITH loc_oCnt.obj_4c_GetDesObs
            .FontName       = "Tahoma"
            .FontSize       = 8
            .Left           = 3
            .Top            = 46
            .Width          = 453
            .Height         = 254
            .SpecialEffect  = 1
            .ForeColor      = RGB(0, 0, 0)
            .BorderColor    = RGB(100, 100, 100)
            .ScrollBars     = 2
            .Value          = ""
            .Visible        = .T.
        ENDWITH
        loc_oCnt.AddObject("cmd_4c_BtnMultObs", "CommandButton")
        WITH loc_oCnt.cmd_4c_BtnMultObs
            .Top           = 5
            .Left          = 135
            .Width         = 40
            .Height        = 40
            .Caption       = ""
            .Picture       = gc_4c_CaminhoIcones + "geral_marcar_26.jpg"
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .MousePointer  = 15
            .ToolTipText   = "Selecionar M" + CHR(250) + "ltiplas Observa" + CHR(231) + CHR(245) + "es"
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * cntProtocolo (Top 96, Left 461, 61x45): protats numeric(6,0)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBlocoProtocolo()
        LOCAL loc_oCnt
        THIS.AdicionarContainerDados("cnt_4c_Protocolo", 96, 461, 61, 45)
        loc_oCnt = THIS.cnt_4c_Protocolo
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblProtocolos", "Protocolo", 3, 3, .F., 47)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Protocolos", 0, 3, 20, 55, "K", "999999", 6)
    ENDPROC

    *--------------------------------------------------------------------------
    * cntEntrega (Top 192, Left 489, 504x66): conta de entrega (contaes c(10)),
    * CPF/CNPJ e nome (os dois ultimos sem ControlSource: preenchidos pelo
    * lookup da conta) e o botao de local de entrega.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBlocoEntrega()
        LOCAL loc_oCnt
        THIS.AdicionarContainerDados("cnt_4c_Entrega", 192, 489, 504, 66)
        loc_oCnt = THIS.cnt_4c_Entrega
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblEntregas", "Entrega", 3, 3, .T.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblContas", "Conta", 3, 23, .F.)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblCpfs", "CPF / CNPJ", 77, 23, .F., 56)
        THIS.AdicionarRotuloDados(loc_oCnt, "lbl_4c_LblDConta", "Nome", 210, 23, .F., 29)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Contas", "", 3,   40, 72,  "", "", 10)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_Cpfs",   "", 77,  40, 131, "", "", 0)
        THIS.AdicionarCampoDados(loc_oCnt, "txt_4c_DConta", "", 210, 40, 285, "", "", 0)
        *-- Contas/Cpfs/DConta: texto livre (legado sem Alignment especifico)
        loc_oCnt.txt_4c_Contas.Alignment = 0
        loc_oCnt.txt_4c_Cpfs.Alignment   = 0
        loc_oCnt.txt_4c_DConta.Alignment = 0
        loc_oCnt.AddObject("cmd_4c_CmdEntrega", "CommandButton")
        WITH loc_oCnt.cmd_4c_CmdEntrega
            .Top           = 0
            .Left          = 455
            .Width         = 40
            .Height        = 40
            .Caption       = ""
            .Picture       = gc_4c_CaminhoIcones + "geral_relogio_26.jpg"
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .MousePointer  = 15
            .ToolTipText   = "Local de Entrega"
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * Legado: cmdEntrega.Visible = InList(DtEntrs,1,4,6) And Not
    * InList(pcEscolha,'INSERIR','EXCLUIR'). Chamado tambem pelo harness.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_lEntrega
        loc_lEntrega = INLIST(THIS.this_oBusinessObject.this_nDtEntrs, 1, 4, 6) AND ;
            !INLIST(THIS.this_cPcEscolha, "INSERIR", "EXCLUIR")
        THIS.cnt_4c_Botoes.cmd_4c_Entrega.Visible = loc_lEntrega
    ENDPROC

    *--------------------------------------------------------------------------
    * cmdEntrega.Valid: DO FORM SigOpEnt WITH Emps, Dopes, Numes, ldDat, ThisForm,
    * lnMin, ldEst, .F., lnMax. Os limites vem da configuracao da operacao.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEntregaClick()
        LOCAL loc_oErro, loc_oEntrega, loc_dPrazo, loc_dEstoque, loc_nMin, loc_nMax
        loc_oEntrega = .NULL.
        TRY
            WITH THIS.this_oBusinessObject
                loc_dPrazo   = IIF(EMPTY(.this_dPrazoEnts), DATE(), ConverterParaData(.this_dPrazoEnts))
                loc_dEstoque = IIF(EMPTY(.this_dDatas), DATE(), ConverterParaData(.this_dDatas))
                loc_nMin     = IIF(EMPTY(.this_nMinEnts), 0, .this_nMinEnts)
                loc_nMax     = IIF(EMPTY(.this_nMaxEnts), 0, .this_nMaxEnts)
                loc_oEntrega = CREATEOBJECT("FormSigOpEnt", .this_cEmpresa, .this_cOperacao, ;
                    .this_nNumero, loc_dPrazo, THIS, loc_nMin, loc_dEstoque, .F., loc_nMax)
            ENDWITH
        CATCH TO loc_oErro
            MsgErro("Erro ao abrir Prazo de Entrega: " + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigopinf.BtnEntregaClick")
            loc_oEntrega = .NULL.
        ENDTRY
        IF VARTYPE(loc_oEntrega) = "O"
            loc_oEntrega.Show()
            THIS.Refresh()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * cmdCotacao.Valid: DO FORM SigPrCtc WITH ThisForm, DataSessionId, pcEscolha,
    * Emps, Dopes, Numes (a DataSession eh a corrente - ver cabecalho do FormSigPrCtc)
    *--------------------------------------------------------------------------
    PROCEDURE BtnCotacaoClick()
        LOCAL loc_oErro, loc_oCotacao
        loc_oCotacao = .NULL.
        TRY
            WITH THIS.this_oBusinessObject
                loc_oCotacao = CREATEOBJECT("FormSigPrCtc", THIS, THIS.this_cPcEscolha, ;
                    .this_cEmpresa, .this_cOperacao, .this_nNumero)
            ENDWITH
        CATCH TO loc_oErro
            MsgErro("Erro ao abrir Cota" + CHR(231) + CHR(227) + "o: " + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formsigopinf.BtnCotacaoClick")
            loc_oCotacao = .NULL.
        ENDTRY
        IF VARTYPE(loc_oCotacao) = "O"
            loc_oCotacao.Show()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * btnSelItens.Click (Salvar). INSERIR/ALTERAR: valida (ValidarDados do BO
    * traz todas as regras do legado), pede liberacao de prazo fora da faixa
    * (SigOpSen LIBPRZENT) e, na alteracao direta, grava no SigMvCab; depois
    * volta ao pai (ThisForm.Return). Demais modos: so a observacao (ALTINFO).
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        LOCAL loc_lFechar, loc_lOk, loc_oErro
        loc_lFechar = .F.
        TRY
            WITH THIS.this_oBusinessObject
                IF INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
                    loc_lOk = THIS.TransferirTelaParaBO()
                    IF loc_lOk
                        loc_lOk = .ValidarDados()
                        IF !loc_lOk AND !EMPTY(.this_cMotivoLiberacao)
                            IF THIS.PedirLiberacaoPrazo()
                                .this_lPrazoLiberado = .T.
                                loc_lOk = .ValidarDados()
                            ENDIF
                        ENDIF
                        IF !loc_lOk
                            MsgAviso(.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                            THIS.FocarCampoValidacao(.this_cCampoFoco)
                        ENDIF
                    ENDIF
                    IF loc_lOk
                        loc_lOk = .AntesDeGravar()
                    ENDIF
                    IF loc_lOk AND .this_lAlteracaoDireta
                        loc_lOk = .Atualizar()
                    ENDIF
                    loc_lFechar = loc_lOk
                ELSE
                    .this_cObses = THIS.cnt_4c_Observacao.obj_4c_GetDesObs.Value
                    loc_lFechar = .AtualizarObservacao()
                ENDIF
            ENDWITH
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro BtnSalvarClick")
            loc_lFechar = .F.
        ENDTRY
        IF loc_lFechar
            THIS.Release()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Move os valores da tela para o BO (FormParaBO) e para o cursor do pai.
    *--------------------------------------------------------------------------
    PROCEDURE TransferirTelaParaBO()
        LOCAL loc_lOk
        loc_lOk = .T.
        IF PEMSTATUS(THIS, "FormParaBO", 5)
            loc_lOk = THIS.FormParaBO()
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * Do Form SigOpSen With 'LIBPRZENT', 'Libera Prazo de Entrega' To _Retorno;
    * llOk = Left(_Retorno,1) = "*". Libera so a primeira vez (validok).
    *--------------------------------------------------------------------------
    PROCEDURE PedirLiberacaoPrazo()
        LOCAL loc_oSenha, loc_oErro, loc_cRetorno
        loc_oSenha   = .NULL.
        loc_cRetorno = ""
        TRY
            loc_oSenha = CREATEOBJECT("Formsigopsen", "LIBPRZENT", "Libera Prazo de Entrega", " ")
        CATCH TO loc_oErro
            MsgErro("Erro ao abrir a autoriza" + CHR(231) + CHR(227) + "o: " + loc_oErro.Message, ;
                "Formsigopinf.PedirLiberacaoPrazo")
            loc_oSenha = .NULL.
        ENDTRY
        IF VARTYPE(loc_oSenha) = "O"
            loc_oSenha.Show()
            loc_cRetorno = loc_oSenha.this_cRetorno
            loc_oSenha.Release()
        ENDIF
        RETURN (LEFT(loc_cRetorno, 1) == "*")
    ENDPROC

    *--------------------------------------------------------------------------
    * Foco no campo que reprovou a validacao (nomes de this_cCampoFoco do BO).
    * Campos ausentes na tela sao ignorados, nunca geram erro.
    *--------------------------------------------------------------------------
    PROCEDURE FocarCampoValidacao(par_cCampo)
        LOCAL loc_cCaminho
        loc_cCaminho = ""
        DO CASE
            CASE par_cCampo == "CODOBS"
                loc_cCaminho = "cnt_4c_Observacao.txt_4c_CodObs"
            CASE par_cCampo == "DESOBS"
                loc_cCaminho = "cnt_4c_Observacao.obj_4c_GetDesObs"
            CASE par_cCampo == "EMISS"
                loc_cCaminho = "cnt_4c_Emiss.txt_4c_Emiss"
            CASE par_cCampo == "ENTREGAS"
                loc_cCaminho = "cnt_4c_Entregas.txt_4c_Entregas"
            CASE par_cCampo == "RECEPCAOS"
                loc_cCaminho = "cnt_4c_Recepcaos.txt_4c_Recepcaos"
            CASE par_cCampo == "ECFS"
                loc_cCaminho = "cnt_4c_Ecfs.txt_4c_Ecfs"
            CASE par_cCampo == "NEMPS"
                loc_cCaminho = "cnt_4c_Nemps.txt_4c_Nemps"
        ENDCASE
        IF !EMPTY(loc_cCaminho)
            IF TYPE("THIS." + loc_cCaminho) = "O"
                EVALUATE("THIS." + loc_cCaminho + ".SetFocus()")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * O legado nao tem botoes Incluir/Alterar/Visualizar/Excluir: o modo vem do
    * pai (ThisForm.pcEscolha = INSERIR/ALTERAR/CONSULTAR/EXCLUIR) e define o
    * When de cada campo e a visibilidade do botao Entrega. Os quatro eventos
    * abaixo sao os pontos de entrada de cada modo (o pai e o harness os chamam
    * de fora da classe, por isso PUBLIC) e passam pelo mesmo funil.
    *--------------------------------------------------------------------------
    PROCEDURE BtnIncluirClick()
        THIS.EntrarModo("INSERIR")
    ENDPROC

    PROCEDURE BtnAlterarClick()
        THIS.EntrarModo("ALTERAR")
    ENDPROC

    PROCEDURE BtnVisualizarClick()
        THIS.EntrarModo("CONSULTAR")
    ENDPROC

    *-- EXCLUIR: o legado so exibe os dados (campos travados, observacao so
    *-- editavel com acesso ALTINFO); a exclusao do movimento pertence ao pai
    PROCEDURE BtnExcluirClick()
        THIS.EntrarModo("EXCLUIR")
    ENDPROC

    *--------------------------------------------------------------------------
    * Funil dos quatro modos: grava o modo no form e no BO, recarrega o movimento
    * do cursor do pai (padroes do Init legado dependem do modo: observacao
    * padrao so em INSERIR/ALTERAR) e reaplica campos, botoes e layout.
    *--------------------------------------------------------------------------
    PROCEDURE EntrarModo(par_cModo)
        LOCAL loc_oErro, loc_lProsseguir
        loc_lProsseguir = (VARTYPE(THIS.this_oBusinessObject) = "O" AND ;
            INLIST(par_cModo, "INSERIR", "ALTERAR", "CONSULTAR", "EXCLUIR"))
        IF loc_lProsseguir
            TRY
                THIS.this_cPcEscolha = par_cModo
                THIS.this_oBusinessObject.this_cModoEscolha = par_cModo
                THIS.this_oBusinessObject.this_cCampoFoco = ""
                THIS.this_oBusinessObject.this_lPrazoLiberado = .F.
                THIS.CarregarDadosPai()
                THIS.Refresh()
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro EntrarModo")
            ENDTRY
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Atalhos do legado (KeyPress do form): F2 abre o local de entrega
    * (cntEntrega.cmdEntrega) e F3 o prazo de entrega (cmdEntrega). So agem
    * quando o botao correspondente esta visivel, como no legado.
    *--------------------------------------------------------------------------
    PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            IF par_nKeyCode = -1 AND THIS.cnt_4c_Entrega.Visible AND THIS.cnt_4c_Entrega.cmd_4c_CmdEntrega.Visible
                THIS.BtnLocalEntregaClick()
                NODEFAULT
            ENDIF
            IF par_nKeyCode = -2 AND THIS.cnt_4c_Botoes.cmd_4c_Entrega.Visible
                THIS.BtnEntregaClick()
                NODEFAULT
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Encerrar: fecha sem gravar. O movimento so chega ao cursor do pai no
    * FormParaBO (dentro do Salvar), entao sair aqui nao deixa nada pela metade.
    * O Destroy reabilita o form pai.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *-- Cancelar = mesmo caminho de Encerrar (a tela so grava no cursor do pai dentro do Salvar)
    PROCEDURE BtnCancelarClick()
        THIS.BtnEncerrarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * O legado nao tem pesquisa nem lista: Buscar recarrega o movimento do
    * cursor do pai, descartando o que foi digitado e ainda nao salvo.
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.CarregarLista()
    ENDPROC

    PROCEDURE CarregarLista()
        THIS.this_oBusinessObject.this_cCampoFoco = ""
        THIS.this_oBusinessObject.this_lPrazoLiberado = .F.
        THIS.CarregarDadosPai()
        THIS.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * Habilita/trava os campos conforme o modo (When do legado). Habilitar = .F.
    * trava tudo; .T. devolve a regra de cada campo por modo.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_cModo
        IF VARTYPE(par_lHabilitar) = "L" AND !par_lHabilitar
            loc_cModo = THIS.this_cPcEscolha
            THIS.this_cPcEscolha = "CONSULTAR"
            THIS.AplicarModoCampos()
            THIS.this_cPcEscolha = loc_cModo
        ELSE
            THIS.AplicarModoCampos()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Zera todos os campos da tela com o vazio do tipo de cada um
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        THIS.cnt_4c_Volumes.txt_4c_Qtds.Value     = 0
        THIS.cnt_4c_Volumes.txt_4c_Espes.Value    = ""
        THIS.cnt_4c_Volumes.txt_4c_PLiqs.Value    = 0
        THIS.cnt_4c_Volumes.txt_4c_PBrus.Value    = 0
        THIS.cnt_4c_Volumes.txt_4c_ValTrans.Value = 0
        THIS.cnt_4c_Observacao.txt_4c_CodObs.Value    = 0
        THIS.cnt_4c_Observacao.obj_4c_GetDesObs.Value = ""
        THIS.cnt_4c_Protocolo.txt_4c_Protocolos.Value = 0
        THIS.cnt_4c_Entrega.txt_4c_Contas.Value   = ""
        THIS.cnt_4c_Entrega.txt_4c_DConta.Value   = ""
        THIS.cnt_4c_Entrega.txt_4c_Cpfs.Value     = ""
        THIS.cnt_4c_Codigos.txt_4c_Codigos.Value  = ""
        THIS.cnt_4c_Documentos.txt_4c_Documentos.Value = ""
        THIS.cnt_4c_Documentos.txt_4c_NumeroNota.Value = ""
        THIS.cnt_4c_Ecfs.txt_4c_Ecfs.Value        = ""
        THIS.cnt_4c_Nemps.txt_4c_Nemps.Value      = ""
        THIS.cnt_4c_Emiss.txt_4c_Emiss.Value      = {}
        THIS.cnt_4c_Entregas.txt_4c_Entregas.Value = {}
        THIS.cnt_4c_Recepcaos.txt_4c_Recepcaos.Value = {}
        THIS.cnt_4c_PrzEnts.txt_4c_PrzEnts.Value  = {}
        THIS.cnt_4c_Pedido.txt_4c_Pedido.Value    = 0
        THIS.cnt_4c_Livre.txt_4c_NLivDg.Value     = 0
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - devolve o controle ao form pai e libera referencias
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oParentForm) = "O"
            THIS.this_oParentForm.Enabled = .T.
        ENDIF
        THIS.this_oParentForm     = .NULL.
        THIS.this_oBusinessObject = .NULL.
        DODEFAULT()
    ENDPROC

ENDDEFINE
