*==============================================================================
* Formsigopsit.prg - Descricao do Item (sub-nivel: Tamanho/Cor/Embalagem/Qtde/Peso)
* Migrado de: SIGOPSIT.SCX (form plano, filho do movimento - NAO eh CRUD)
* Aberto pelo form pai: CREATEOBJECT("Formsigopsit", oFormPai, nDataSession)
* Trabalha sobre os cursores do pai (crTpmMvIts / crTpmMvItn / CrTmpGru /
* CrSigCdOpe); quem grava no banco eh o pai.
* Layout legado 1000 x 600, sem barra de titulo, modal, fundo new_background.jpg.
* Nao ha PageFrame: o SCX tem so cabecalho, grade e totais soltos no form.
*==============================================================================

*------------------------------------------------------------------------------
* TextBoxCelulaOpsit: TextBox posto nas colunas Tamanho/Cor/Embalagem da grade.
* O legado valida a celula no Valid/When do Text1 da coluna (BINDEVENT nao eh
* confiavel em Column) - por isso o evento mora na classe e delega ao form.
* this_cTipo: "TAM" | "COR" | "EMB" | "EMBENT"
*------------------------------------------------------------------------------
DEFINE CLASS TextBoxCelulaOpsit AS TextBox

    this_cTipo  = ""
    BorderStyle = 0

    PROCEDURE When()
        RETURN THISFORM.CelulaEditavel(THIS)
    ENDPROC

    PROCEDURE Valid()
        THISFORM.ValidarCelula(THIS, THIS.this_cTipo)
        THIS.Refresh()
    ENDPROC

ENDDEFINE

DEFINE CLASS Formsigopsit AS FormBase

    Width        = 1000
    Height       = 600
    AutoCenter   = .T.
    TitleBar     = 0
    ShowWindow   = 1
    WindowType   = 1
    ControlBox   = .F.
    MaxButton    = .F.
    MinButton    = .F.
    Movable      = .F.
    BorderStyle  = 1
    ClipControls = .F.
    ShowTips     = .T.
    Themes       = .F.
    Caption      = ""

    *-- Init do legado: ParentForm, Op_Escolha e pnDatSes
    this_oParentForm  = .NULL.
    this_cOpEscolha   = ""
    this_nDataSession = 0

    *-- Grade (Init legado): coluna do Peso, deslocamentos dos totais e SLeitura<N>
    this_cColunaPeso  = ""
    this_nLeftPeso    = 0
    this_nLeftQtde    = 0
    DIMENSION this_aSLeitura[20]

    *-- Lookup de celula (legado OldValue / fwBuscaExt): valor antes da edicao,
    *-- guarda de reentrancia do picker modal e resultado da resolucao do codigo
    this_xValorAnterior = ""
    this_lEmLookup      = .F.
    this_cCelCodigo     = ""
    this_cCelDescricao  = ""

    *--------------------------------------------------------------------------
    * Init(poForm, pnDatSes): desabilita o pai, entra na datasession dele e
    * resolve o modo (CONSULTAR quando o item pai ja tem codigo de barras)
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_oParentForm, par_nDataSes)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF VARTYPE(par_nDataSes) = "N" AND par_nDataSes > 0
                THIS.this_nDataSession = par_nDataSes
                SET DATASESSION TO par_nDataSes
            ENDIF
            IF VARTYPE(par_oParentForm) = "O"
                THIS.this_oParentForm = par_oParentForm
                IF PEMSTATUS(par_oParentForm, "Op_Escolha", 5)
                    THIS.this_cOpEscolha = UPPER(ALLTRIM(par_oParentForm.Op_Escolha))
                ENDIF
                par_oParentForm.Enabled = .F.
            ENDIF
            *-- Op_Escolha = Iif(IsEmpty(crTpmMvItn.CodBarras), poForm.Op_Escolha, 'CONSULTAR')
            IF USED("crTpmMvItn")
                IF !EMPTY(crTpmMvItn.CodBarras)
                    THIS.this_cOpEscolha = "CONSULTAR"
                ENDIF
            ENDIF
            loc_lSucesso = DODEFAULT()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Formsigopsit.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm: chamado pelo FormBase.Init (via DODEFAULT) - UMA vez so
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            THIS.Caption = "Descri" + CHR(231) + CHR(227) + "o do Item"
            THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
            THIS.this_oBusinessObject = CREATEOBJECT("sigopsitBO")
            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Erro ao criar Business Object sigopsitBO.", "Erro")
            ELSE
                THIS.this_oBusinessObject.this_cOpEscolha   = THIS.this_cOpEscolha
                THIS.this_oBusinessObject.this_nDataSession = THIS.this_nDataSession
                THIS.ConfigurarCabecalho()
                THIS.ConfigurarBotoes()
                THIS.ConfigurarCamposProduto()
                IF THIS.ConfigurarGrade()
                    THIS.ConfigurarTotais()
                    THIS.TornarControlesVisiveis(THIS)
                    *-- DEPOIS do TornarControlesVisiveis: ele forca Visible = .T. em tudo
                    THIS.AjustarBotaoApaga()
                    THIS.AjustarVisibilidadeTotais()
                    THIS.CarregarDados()
                    loc_lSucesso = .T.
                ENDIF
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
    * lblSombra Top=18 (preto) / lblTitulo Top=17 (branco): Tahoma 18 bold
    * Container na largura TOTAL do form (o SCX tem 1004)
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
    * TornarControlesVisiveis: AddObject cria com Visible=.F.
    * Containers que nao devem ser forcados a Visible=.T. ficam no INLIST abaixo
    * (cnt_4c_Cabecalho: ja nasce visivel e seus labels sao configurados no
    * ConfigurarCabecalho). Percorre Pages de PageFrame e Controls de container.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_nP, loc_oObjeto
        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)
            IF VARTYPE(loc_oObjeto) = "O" AND ;
               !INLIST(UPPER(loc_oObjeto.Name), "CNT_4C_CABECALHO")
                IF PEMSTATUS(loc_oObjeto, "Visible", 5)
                    loc_oObjeto.Visible = .T.
                ENDIF
                IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
                    FOR loc_nP = 1 TO loc_oObjeto.PageCount
                        THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
                    ENDFOR
                ELSE
                    IF UPPER(loc_oObjeto.BaseClass) != "OPTIONGROUP" AND ;
                       UPPER(loc_oObjeto.BaseClass) != "COMMANDGROUP" AND ;
                       UPPER(loc_oObjeto.BaseClass) != "GRID"
                        IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                            THIS.TornarControlesVisiveis(loc_oObjeto)
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes: Shape1 (invisivel no legado), Encerrar (ok) e Apaga.
    * Posicoes do SCX: Encerrar 921,3 75x75 / Apaga 837,257 45x45.
    * Azul 36,84,155 do legado nao se usa: vira RGB(90, 90, 90).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("shp_4c_Shape1", "Shape")
        WITH THIS.shp_4c_Shape1
            .Top         = 12
            .Left        = 902
            .Height      = 32
            .Width       = 36
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(136, 189, 188)
        ENDWITH

        THIS.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH THIS.cmd_4c_Encerrar
            .Top         = 3
            .Left        = 921
            .Height      = 75
            .Width       = 75
            .FontName    = "Comic Sans MS"
            .FontSize    = 8
            .FontBold    = .T.
            .FontItalic  = .T.
            .Picture     = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .Cancel      = .T.
            .Caption     = "Encerrar"
            .ToolTipText = "[ESC] Sair"
            .ForeColor   = RGB(90, 90, 90)
            .BackColor   = RGB(255, 255, 255)
            .Themes           = .T.
            .Visible     = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")

        THIS.AddObject("cmd_4c_Apaga", "CommandButton")
        WITH THIS.cmd_4c_Apaga
            .Top         = 257
            .Left        = 837
            .Height      = 45
            .Width       = 45
            .FontName    = "Verdana"
            .FontSize    = 8
            .FontBold    = .T.
            .FontItalic  = .T.
            .Picture     = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
            .Caption     = ""
            .ToolTipText = "Apagar Item"
            .ForeColor   = RGB(90, 90, 90)
            .BackColor   = RGB(255, 255, 255)
            .Themes           = .T.
            .Visible     = .F.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Apaga, "Click", THIS, "BtnApagaClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposProduto: Label1 "Produto :" + Get_Produto + Get_Descricao
    * (campos de identificacao do item pai, somente leitura - preenchidos em
    * CarregarDados a partir de crTpmMvItn.CPros / DPros).
    * Posicoes do SCX (form plano, sem PageFrame: Top sem compensacao):
    *   Label1 85,87 50x15 | Get_Produto 142,83 112x23 | Get_Descricao 256,83 312x23
    * O label vem ANTES dos TextBox (criado primeiro, nao bloqueia o clique) e
    * leva AutoSize = .F. com Width/Height do SCX (AutoSize eh no-op em AddObject).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposProduto()
        THIS.AddObject("lbl_4c_Label1", "Label")
        WITH THIS.lbl_4c_Label1
            .AutoSize  = .F.
            .Caption   = "Produto : "
            .Top       = 87
            .Left      = 85
            .Width     = 50
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_Produto", "TextBox")
        WITH THIS.txt_4c_Produto
            .Value             = ""
            .Top               = 83
            .Left              = 142
            .Width             = 112
            .Height            = 23
            .FontName          = "Courier New"
            .ReadOnly          = .T.
            .Enabled           = .T.
            .DisabledBackColor = RGB(255, 255, 255)
            .ToolTipText       = "C" + CHR(243) + "digo do Produto"
            .Visible           = .T.
        ENDWITH

        THIS.AddObject("txt_4c_DescProduto", "TextBox")
        WITH THIS.txt_4c_DescProduto
            .Value             = ""
            .Top               = 83
            .Left              = 256
            .Width             = 312
            .Height            = 23
            .FontName          = "Courier New"
            .ReadOnly          = .T.
            .Enabled           = .T.
            .DisabledBackColor = RGB(255, 255, 255)
            .ToolTipText       = "Descri" + CHR(231) + CHR(227) + "o do Produto"
            .Visible           = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotaoApaga: legado Apaga.Visible/Enabled =
    *   (CrSigCdOpe.Confes # 1) AND InList(Op_Escolha, 'INSERIR','ALTERAR')
    *   [AND fChecaAcesso(PadL(nDopes,8,'0'), "CANCITEM") no Enabled]
    * Botao so de icone nao pode ficar Enabled = .F. (icone some): o acesso
    * entra na Visible, em vez de desabilitar.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AjustarBotaoApaga()
        LOCAL loc_lVisivel
        loc_lVisivel = .F.
        IF USED("CrSigCdOpe")
            loc_lVisivel = (CrSigCdOpe.Confes # 1) AND ;
                INLIST(THIS.this_cOpEscolha, "INSERIR", "ALTERAR")
            IF loc_lVisivel
                loc_lVisivel = fChecaAcesso(PADL(CrSigCdOpe.nDopes, 8, "0"), "CANCITEM")
            ENDIF
        ENDIF
        THIS.cmd_4c_Apaga.Visible = loc_lVisivel
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarCaptionItem: legado Init - Caption = Dopes: CPros CGrus-DGrus,
    * copiado para lblSombra e lblTitulo
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AtualizarCaptionItem()
        LOCAL loc_cCaption
        IF USED("CrSigCdOpe") AND USED("crTpmMvItn") AND USED("CrTmpGru")
            loc_cCaption = ALLTRIM(CrSigCdOpe.Dopes) + ": " + ALLTRIM(crTpmMvItn.CPros) + " " + ;
                ALLTRIM(CrTmpGru.CGrus) + "-" + ALLTRIM(CrTmpGru.DGrus)
            THIS.Caption = loc_cCaption
            THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cCaption
            THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cCaption
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarGrade: transcricao do bloco With Thisform.fwgrade do Init legado.
    * Os cursores (crTpmMvIts etc.) sao do form PAI; sem eles (modo de teste) a
    * grade fica criada e sem colunas ligadas. Ordem: ColumnCount -> RecordSource
    * -> ControlSource -> Width (por ULTIMO, RecordSource/ControlSource recalcula
    * as larguras para 90).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarGrade()
        LOCAL loc_lSucesso, loc_oErro, loc_oBO, loc_oGrid
        LOCAL loc_nCols, loc_nColuna, loc_nLargura, loc_nLargMax, loc_nDesl, loc_nI
        LOCAL loc_lEdita, loc_lLeitura, loc_lDescTams, loc_lDescCors, loc_lDescEmbs
        LOCAL loc_cMascara, loc_nAltEtiqs, loc_nEPesos
        LOCAL ARRAY loc_aLarg[20]
        loc_lSucesso = .T.

        TRY
            THIS.AddObject("grd_4c_Dados", "Grid")
            loc_oGrid = THIS.grd_4c_Dados
            WITH loc_oGrid
                .Top               = 109
                .Left              = 73
                .Width             = 755
                .Height            = 455
                .FontName          = "Courier New"
                .FontSize          = 8
                .AllowHeaderSizing = .F.
                .DeleteMark        = .F.
                .RecordMark        = .F.
                .RowHeight         = 16
                .ScrollBars        = 2
                .ReadOnly          = .F.
                .GridLineColor     = RGB(238, 238, 238)
                .ToolTipText       = "Grade de Itens"
                .Visible           = .T.
            ENDWITH

            IF USED("crTpmMvIts") AND USED("crTpmMvItn") AND USED("CrTmpGru") AND ;
               USED("CrSigCdOpe") AND USED("CrSigOpCdd")

                loc_oBO = THIS.this_oBusinessObject
                THIS.AtualizarCaptionItem()

                *-- legado cWhere: expressao da linha "em branco"
                loc_oBO.ConfigurarFiltroLinha(CrTmpGru.TipoEstos, CrTmpGru.Cores, ;
                    CrTmpGru.Tams, CrTmpGru.Embs)

                *-- legado lSubNivel: algum TmpOperacao.Codigos preenchido
                loc_oBO.this_lSubNivel = .F.
                IF USED("TmpOperacao")
                    SELECT TmpOperacao
                    SCAN FOR !EMPTY(Codigos)
                        loc_oBO.this_lSubNivel = .T.
                    ENDSCAN
                ENDIF

                THIS.PrepararLinhaInicial()
                THIS.PrepararCursorDescricoes()

                loc_nAltEtiqs = IIF(USED("CrSigOpCdc"), CrSigOpCdc.AltEtiqs, 0)
                loc_nEPesos   = CrSigCdOpe.EPesos
                loc_lEdita    = INLIST(THIS.this_cOpEscolha, "INSERIR", "ALTERAR")

                FOR loc_nI = 1 TO 20
                    THIS.this_aSLeitura[loc_nI] = .T.
                ENDFOR
                FOR loc_nI = 1 TO 20
                    loc_aLarg[loc_nI] = 0
                ENDFOR

                loc_nCols = loc_oBO.ContarColunasGrade(CrTmpGru.TipoEstos, CrTmpGru.Cores, ;
                    CrTmpGru.Tams, CrTmpGru.Embs, CrTmpGru.Entregas, CrTmpGru.Pesos)
                loc_lDescTams = loc_oBO.this_lDescTams
                loc_lDescCors = loc_oBO.this_lDescCors
                loc_lDescEmbs = loc_oBO.this_lDescEmbs

                SELECT crTpmMvIts
                GO TOP

                loc_oGrid.ColumnCount = loc_nCols
                loc_oGrid.RecordSource = "crTpmMvIts"

                loc_nColuna  = 1
                loc_nDesl    = 40
                loc_nLargura = 40
                THIS.this_nLeftPeso = 0

                *-- #
                loc_aLarg[loc_nColuna] = 40
                THIS.ConfigurarColunaGrade(loc_nColuna, "csTmpDesc.nLinhas", "#", .T., ;
                    "", "9999", 4, .F.)
                loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                loc_nColuna  = loc_nColuna + 1

                *-- C.Barras (14 posicoes - MonteCarlo)
                loc_aLarg[loc_nColuna] = 100
                THIS.ConfigurarColunaGrade(loc_nColuna, "crTpmMvIts.CodBarras", "C.Barras", .T., ;
                    "", "99999999999999", 14, .F.)
                loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                loc_nColuna  = loc_nColuna + 1

                *-- Tamanho (+ descricao)
                IF CrTmpGru.Tams = 1
                    THIS.this_aSLeitura[loc_nColuna] = .F.
                    loc_lLeitura = !loc_lEdita
                    loc_aLarg[loc_nColuna] = 40
                    THIS.ConfigurarColunaGrade(loc_nColuna, "crTpmMvIts.CodTams", "Tamanho", ;
                        loc_lLeitura, "K", "!!!!", 0, .F., .NULL., "TAM")
                    loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                    loc_nColuna  = loc_nColuna + 1
                    IF loc_lDescTams
                        loc_aLarg[loc_nColuna] = 140
                        THIS.ConfigurarColunaGrade(loc_nColuna, "csTmpDesc.cDescTams", ;
                            "Descri" + CHR(231) + CHR(227) + "o do Tamanho", .T., "", "", 0, .T.)
                        loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                        loc_nColuna  = loc_nColuna + 1
                    ENDIF
                ENDIF

                *-- Cor (+ descricao)
                IF CrTmpGru.Cores = 1
                    THIS.this_aSLeitura[loc_nColuna] = .F.
                    loc_lLeitura = !loc_lEdita
                    loc_aLarg[loc_nColuna] = 40
                    THIS.ConfigurarColunaGrade(loc_nColuna, "crTpmMvIts.CodCors", "Cor", ;
                        loc_lLeitura, "K", "!!!!", 0, .F., .NULL., "COR")
                    loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                    loc_nColuna  = loc_nColuna + 1
                    IF loc_lDescCors
                        loc_aLarg[loc_nColuna] = 240
                        THIS.ConfigurarColunaGrade(loc_nColuna, "csTmpDesc.cDescCors", ;
                            "Descri" + CHR(231) + CHR(227) + "o da Cor", .T., "", "", 0, .T.)
                        loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                        loc_nColuna  = loc_nColuna + 1
                    ENDIF
                ENDIF

                *-- Embalagem (+ descricao) e Qtde Embalagem
                IF CrTmpGru.Embs = 1
                    THIS.this_aSLeitura[loc_nColuna] = loc_oBO.ColunaSomenteLeitura("EMB", loc_nEPesos, loc_nAltEtiqs)
                    loc_lLeitura = THIS.this_aSLeitura[loc_nColuna] OR !loc_lEdita
                    loc_aLarg[loc_nColuna] = 40
                    THIS.ConfigurarColunaGrade(loc_nColuna, "crTpmMvIts.CodEmbs", "Embalag", ;
                        loc_lLeitura, "K", "!!!", 0, .F., 9, "EMB")
                    STORE RGB(0, 0, 0) TO ("loc_oGrid.Column" + ALLTRIM(STR(loc_nColuna)) + ".ForeColor")
                    loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                    loc_nColuna  = loc_nColuna + 1
                    IF loc_lDescEmbs
                        loc_aLarg[loc_nColuna] = 140
                        THIS.ConfigurarColunaGrade(loc_nColuna, "csTmpDesc.cDescEmbs", ;
                            "Descri" + CHR(231) + CHR(227) + "o ", .T., "", "", 0, .T.)
                        loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                        loc_nColuna  = loc_nColuna + 1
                    ENDIF
                    THIS.this_aSLeitura[loc_nColuna] = loc_oBO.ColunaSomenteLeitura("EMB", loc_nEPesos, loc_nAltEtiqs)
                    loc_aLarg[loc_nColuna] = 60
                    THIS.ConfigurarColunaGrade(loc_nColuna, "crTpmMvIts.QtdEmbs", "Qtde Embalag", ;
                        .T., "K", "9999.9", 0, .F.)
                    loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                    loc_nColuna  = loc_nColuna + 1
                ENDIF

                *-- Peso
                IF CrTmpGru.Pesos = 1
                    THIS.this_cColunaPeso = ALLTRIM(STR(loc_nColuna))
                    THIS.this_aSLeitura[loc_nColuna] = loc_oBO.ColunaSomenteLeitura("PESO", loc_nEPesos, loc_nAltEtiqs)
                    loc_lLeitura = THIS.this_aSLeitura[loc_nColuna] OR !loc_lEdita
                    THIS.this_nLeftPeso = loc_nLargura - loc_nDesl
                    loc_aLarg[loc_nColuna] = 70
                    THIS.ConfigurarColunaGrade(loc_nColuna, "crTpmMvIts.Pesos", "Peso", ;
                        loc_lLeitura, "", "9999.999", 0, .F.)
                    loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                    loc_nColuna  = loc_nColuna + 1
                ENDIF

                *-- Qtde (mascara pelo CasQtds da operacao)
                loc_cMascara = loc_oBO.ObterMascaraQuantidade(CrSigOpCdd.CasQtds)
                THIS.this_nLeftQtde = loc_nLargura - loc_nDesl
                THIS.this_aSLeitura[loc_nColuna] = loc_oBO.ColunaSomenteLeitura("EMB", loc_nEPesos, loc_nAltEtiqs)
                loc_lLeitura = THIS.this_aSLeitura[loc_nColuna] OR !loc_lEdita
                loc_aLarg[loc_nColuna] = 70
                THIS.ConfigurarColunaGrade(loc_nColuna, "crTpmMvIts.Qtds", "Qtde", ;
                    loc_lLeitura, "", loc_cMascara, 0, .F.)
                STORE loc_cMascara TO ("loc_oGrid.Column" + ALLTRIM(STR(loc_nColuna)) + ".Text1.InputMask")
                loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                loc_nColuna  = loc_nColuna + 1

                *-- Entrega (embalagem e qtde)
                IF CrTmpGru.Entregas = 1
                    *-- Embalagem de entrega: SLeitura = Not (INSERIR Or (ALTERAR And AltEtiqs # 1))
                    *-- e lookup fwBuscaExt em SigCdEmb (Case 'crTpmMvIts.CodEmbEnts' legado)
                    THIS.this_aSLeitura[loc_nColuna] = loc_oBO.ColunaSomenteLeitura("EMB", loc_nEPesos, loc_nAltEtiqs)
                    loc_lLeitura = THIS.this_aSLeitura[loc_nColuna] OR !loc_lEdita
                    loc_aLarg[loc_nColuna] = 60
                    THIS.ConfigurarColunaGrade(loc_nColuna, "crTpmMvIts.CodEmbEnts", "Embalagem", ;
                        loc_lLeitura, "", "", 0, .F., .NULL., "EMBENT")
                    loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                    loc_nColuna  = loc_nColuna + 1
                    THIS.this_aSLeitura[loc_nColuna] = loc_oBO.ColunaSomenteLeitura("EMB", loc_nEPesos, loc_nAltEtiqs)
                    loc_lLeitura = THIS.this_aSLeitura[loc_nColuna] OR !loc_lEdita
                    loc_aLarg[loc_nColuna] = 60
                    THIS.ConfigurarColunaGrade(loc_nColuna, "crTpmMvIts.QtdEnts", "Qtde", ;
                        loc_lLeitura, "", "", 0, .F.)
                    loc_nLargura = loc_nLargura + loc_aLarg[loc_nColuna]
                    loc_nColuna  = loc_nColuna + 1
                ENDIF

                *-- Larguras por ULTIMO (RecordSource/ControlSource as recalcula)
                FOR loc_nI = 1 TO loc_nColuna - 1
                    STORE loc_aLarg[loc_nI] TO ("loc_oGrid.Column" + ALLTRIM(STR(loc_nI)) + ".Width")
                ENDFOR

                loc_nLargMax = loc_oGrid.Width
                loc_oGrid.Left  = loc_oGrid.Left + IIF(loc_nLargura > loc_nLargMax, 0, INT((loc_nLargMax - loc_nLargura) / 2))
                loc_oGrid.Width = loc_nLargura
                loc_oGrid.SetAll("DynamicForeColor", ;
                    "IIF(crTpmMvItn.iConfs = .T., RGB(0,0,255), RGB(0,0,0))", "Column")

                SELECT crTpmMvIts
                GO TOP
                loc_oGrid.Refresh()
            ENDIF
            *-- fwGrade.AfterRowColChange do legado: totais + relacao a cada troca de linha
            BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GradeAfterRowColChange")
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ConfigurarGrade")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarColunaGrade: propriedades comuns de cada coluna do legado.
    * NAO define Width (vai por ultimo, ver ConfigurarGrade).
    * par_lDescricao = coluna de descricao (Text1.Margin = 2 / Text1.ReadOnly)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarColunaGrade(par_nIdx, par_cFonte, par_cTitulo, par_lLeitura, ;
            par_cFormato, par_cMascara, par_nTamMax, par_lDescricao, par_nFonteTam, par_cTipoCelula)
        LOCAL loc_oGrid, loc_oColuna
        loc_oGrid = THIS.grd_4c_Dados
        loc_oColuna = EVALUATE("loc_oGrid.Column" + ALLTRIM(STR(par_nIdx)))

        *-- Coluna com lookup (Tamanho/Cor/Embalagem): TextBox com When/Valid proprios.
        *-- AddObject + CurrentControl ANTES do ControlSource; Sparse = .F. para valer
        *-- em todas as linhas; Visible explicito (TornarControlesVisiveis nao entra em Grid)
        IF VARTYPE(par_cTipoCelula) = "C" AND !EMPTY(par_cTipoCelula)
            loc_oColuna.AddObject("txt_4c_Celula", "TextBoxCelulaOpsit")
            loc_oColuna.txt_4c_Celula.this_cTipo = par_cTipoCelula
            loc_oColuna.txt_4c_Celula.FontName   = "Courier New"
            IF VARTYPE(par_nFonteTam) = "N"
                loc_oColuna.txt_4c_Celula.FontSize = par_nFonteTam
            ENDIF
            loc_oColuna.txt_4c_Celula.Visible = .T.
            loc_oColuna.CurrentControl = "txt_4c_Celula"
            loc_oColuna.Sparse         = .F.
        ENDIF

        WITH loc_oColuna
            .FontName      = "Courier New"
            IF VARTYPE(par_nFonteTam) = "N"
                .FontSize  = par_nFonteTam
            ENDIF
            .ControlSource = par_cFonte
            .Movable       = .F.
            .Resizable     = .F.
            .ReadOnly      = par_lLeitura
            .Visible       = .T.
            IF !EMPTY(par_cFormato)
                .Format    = par_cFormato
            ENDIF
            IF !EMPTY(par_cMascara)
                .InputMask = par_cMascara
            ENDIF
            IF par_nTamMax > 0
                .Text1.MaxLength = par_nTamMax
            ENDIF
            IF par_lDescricao
                .Text1.Margin   = 2
                .Text1.ReadOnly = .T.
            ENDIF
            .Header1.Alignment = 2
            .Header1.Caption   = par_cTitulo
            .Header1.FontName  = "Arial"
            .Header1.FontSize  = 7
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararLinhaInicial: legado Init - em INSERIR (ou ALTERAR sem AltEtiqs) e
    * sem nenhuma linha para o item, insere a linha em branco; senao Go Top
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PrepararLinhaInicial()
        LOCAL loc_nCItens, loc_lEditaLinhas, loc_nAltEtiqs
        LOCAL ARRAY loc_aCnt[1]
        loc_nAltEtiqs = IIF(USED("CrSigOpCdc"), CrSigOpCdc.AltEtiqs, 0)
        loc_lEditaLinhas = (THIS.this_cOpEscolha == "INSERIR") OR ;
            (loc_nAltEtiqs # 1 AND THIS.this_cOpEscolha == "ALTERAR")

        IF loc_lEditaLinhas
            loc_nCItens = crTpmMvItn.CItens
            SELECT COUNT(*) FROM crTpmMvIts WHERE CItens = m.loc_nCItens INTO ARRAY loc_aCnt
            IF loc_aCnt[1] = 0
                THIS.InserirLinhaVazia(.F.)
            ENDIF
        ELSE
            SELECT crTpmMvIts
            GO TOP
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * InserirLinhaVazia: Insert Into crTpmMvIts (...) do legado, via BO.
    * par_lCabecalho = .T. busca Emps/Dopes/Numes em TprMvCab (Apaga.Click);
    * .F. usa crTpmMvItn (Init)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InserirLinhaVazia(par_lCabecalho)
        LOCAL loc_oBO, loc_nRec, loc_cCor, loc_cTam, loc_cUni
        loc_oBO = THIS.this_oBusinessObject
        IF par_lCabecalho AND USED("TprMvCab")
            loc_oBO.this_cEmps  = TprMvCab.Emps
            loc_oBO.this_cDopes = TprMvCab.Dopes
            loc_oBO.this_nNumes = TprMvCab.Numes
        ELSE
            loc_oBO.this_cEmps  = crTpmMvItn.Emps
            loc_oBO.this_cDopes = crTpmMvItn.Dopes
            loc_oBO.this_nNumes = crTpmMvItn.Numes
        ENDIF
        loc_oBO.this_cCpros = crTpmMvItn.CPros
        loc_oBO.this_nCitens = crTpmMvItn.CItens

        loc_cCor = ""
        loc_cTam = " "
        loc_cUni = " "
        IF USED("CrTmpPro")
            loc_cCor = CrTmpPro.Codcors
            loc_cTam = CrTmpPro.CodTams
            loc_cUni = CrTmpPro.CuniFors
        ENDIF
        loc_nRec = loc_oBO.InserirLinhaPadrao(CrTmpGru.Embs, CrTmpGru.Pesos, CrTmpGru.Cores, ;
            CrTmpGru.Tams, loc_cCor, loc_cTam, loc_cUni, crTpmMvItn.Pesos)
        RETURN loc_nRec
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararCursorDescricoes: csTmpDesc (nLinhas/nControle/cDesc*) com indice
    * iControle, uma linha por registro de crTpmMvIts (nControle = RECNO),
    * nLinhas renumerado em sequencia, e Set Relation crTpmMvIts -> csTmpDesc
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PrepararCursorDescricoes()
        LOCAL loc_nLinha, loc_cControle
        IF !USED("csTmpDesc")
            CREATE CURSOR csTmpDesc (nLinhas N(4), nControle N(8), cDescTams C(20), ;
                cDescCors C(40), cDescEmbs C(20))
            INDEX ON STR(nControle, 8) TAG iControle
        ENDIF

        loc_nLinha = 1
        SELECT crTpmMvIts
        GO TOP
        SCAN
            loc_cControle = STR(RECNO("crTpmMvIts"), 8)
            SELECT csTmpDesc
            SET ORDER TO iControle
            IF !SEEK(loc_cControle)
                INSERT INTO csTmpDesc (nControle) VALUES (RECNO("crTpmMvIts"))
            ENDIF
            REPLACE nLinhas WITH loc_nLinha IN csTmpDesc
            loc_nLinha = loc_nLinha + 1
            SELECT crTpmMvIts
        ENDSCAN
        THIS.this_oBusinessObject.this_nProximoItem = loc_nLinha

        SELECT csTmpDesc
        SET ORDER TO iControle
        SELECT crTpmMvIts
        SET RELATION TO STR(RECNO("crTpmMvIts"), 8) INTO csTmpDesc
        GO TOP
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDados: carga/repintura da grade de sub-itens. Transcreve o
    * fwGrade.AfterRowColChange legado:
    *   Select [ ] as Agrupar, Sum(Qtds) As TQtdes, Sum(Pesos) As TPesos
    *     From crTpmMvIts Where CItens = crTpmMvItn.CItens And Not IsEmpty(Qtds)
    *   Get_TQtde.Value = TQtdes / Get_TPeso.Value = TPesos
    *   Column1/Column2.ReadOnly = .T.
    *   Set Relation to Str(Recno('crTpmMvIts'),8) Into csTmpDesc
    * + GO TOP / Refresh do Init legado (regra #21: popular cursor nao repinta).
    * Totais de EXIBICAO (Sum simples, como o legado). Os totais do BO
    * (TotalizarItens, ponderados por QtdEmbs) sao do Encerrar - nao mexer aqui.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDados(par_lManterPosicao)
        LOCAL loc_lSucesso, loc_oErro, loc_oGrid, loc_nCItens, loc_nQtde, loc_nPeso
        LOCAL ARRAY loc_aTot[1, 2]
        loc_lSucesso = .F.
        TRY
            loc_oGrid = THIS.grd_4c_Dados
            IF USED("crTpmMvIts") AND USED("crTpmMvItn")
                loc_nCItens = crTpmMvItn.CItens
                loc_aTot[1, 1] = 0
                loc_aTot[1, 2] = 0
                SELECT SUM(Qtds), SUM(Pesos) FROM crTpmMvIts ;
                    WHERE CItens = m.loc_nCItens AND !EMPTY(Qtds) ;
                    INTO ARRAY loc_aTot
                loc_nQtde = IIF(_TALLY > 0, NVL(loc_aTot[1, 1], 0), 0)
                loc_nPeso = IIF(_TALLY > 0, NVL(loc_aTot[1, 2], 0), 0)

                *-- legado: Get_Produto.Value = CPros / Get_Descricao.Value = DPros
                THIS.txt_4c_Produto.Value     = ALLTRIM(NVL(crTpmMvItn.CPros, ""))
                THIS.txt_4c_DescProduto.Value = ALLTRIM(NVL(crTpmMvItn.DPros, ""))

                IF PEMSTATUS(THIS, "txt_4c_TQtde", 5)
                    THIS.txt_4c_TQtde.Value = loc_nQtde
                ENDIF
                IF PEMSTATUS(THIS, "txt_4c_TPeso", 5)
                    THIS.txt_4c_TPeso.Value = loc_nPeso
                ENDIF

                IF loc_oGrid.ColumnCount >= 2
                    loc_oGrid.Column1.ReadOnly = .T.
                    loc_oGrid.Column2.ReadOnly = .T.
                ENDIF

                SELECT crTpmMvIts
                IF USED("csTmpDesc")
                    SET RELATION TO STR(RECNO("crTpmMvIts"), 8) INTO csTmpDesc
                ENDIF
                IF !par_lManterPosicao
                    GO TOP IN crTpmMvIts
                ENDIF
                loc_oGrid.Refresh()
            ENDIF
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro CarregarDados")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GradeAfterRowColChange: handler do BINDEVENT (PUBLIC, recebe nColIndex).
    * Sem filtro de coluna - recalcula os totais da linha corrente (regra #46:
    * esse eh o uso certo de AfterRowColChange; validacao de celula fica no Valid).
    *--------------------------------------------------------------------------
    PROCEDURE GradeAfterRowColChange(par_nColIndex)
        THIS.CarregarDados(.T.)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarTotais: Get_TQtde / Get_TPeso do SCX (Top 568, 72x23, sempre
    * desabilitados - When = .F. e Enabled = .F. no Init, DisabledBackColor
    * 255,255,220). Left = Left da grade + deslocamento da coluna + 16 (Init legado).
    * Os valores sao preenchidos em CarregarDados.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarTotais()
        LOCAL loc_nLeftGrade
        loc_nLeftGrade = THIS.grd_4c_Dados.Left

        THIS.AddObject("txt_4c_TQtde", "TextBox")
        WITH THIS.txt_4c_TQtde
            .Value             = 0
            .Top               = 568
            .Left              = loc_nLeftGrade + THIS.this_nLeftQtde + 16
            .Width             = 72
            .Height            = 23
            .FontName          = "Courier New"
            .Enabled           = .F.
            .DisabledBackColor = RGB(255, 255, 220)
            .ToolTipText       = "Total de Quantidade"
            .Visible           = .T.
        ENDWITH

        THIS.AddObject("txt_4c_TPeso", "TextBox")
        WITH THIS.txt_4c_TPeso
            .Value             = 0
            .Top               = 568
            .Left              = loc_nLeftGrade + THIS.this_nLeftPeso + 16
            .Width             = 72
            .Height            = 23
            .FontName          = "Courier New"
            .Enabled           = .F.
            .DisabledBackColor = RGB(255, 255, 220)
            .ToolTipText       = "Total de Peso"
            .Visible           = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarVisibilidadeTotais: Get_TPeso.Visible = (CrTmpGru.Pesos = 1);
    * Get_TQtde sempre visivel. Roda DEPOIS do TornarControlesVisiveis.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AjustarVisibilidadeTotais()
        LOCAL loc_lPeso
        loc_lPeso = .F.
        IF USED("CrTmpGru")
            loc_lPeso = (CrTmpGru.Pesos = 1)
        ENDIF
        THIS.txt_4c_TPeso.Visible = loc_lPeso
        THIS.txt_4c_TQtde.Visible = .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CelulaEditavel: When do Text1 da coluna (legado). Guarda o valor antes da
    * edicao (Thisform.OldValue) e libera a celula so em INSERIR/ALTERAR e se a
    * coluna nao for SLeitura<N>. PUBLIC: chamado de dentro do TextBox da coluna.
    *--------------------------------------------------------------------------
    PROCEDURE CelulaEditavel(par_oTxt)
        LOCAL loc_nColuna, loc_lEdita
        THIS.this_xValorAnterior = par_oTxt.Value
        loc_nColuna = par_oTxt.Parent.ColumnOrder
        loc_lEdita  = INLIST(THIS.this_cOpEscolha, "INSERIR", "ALTERAR")
        IF loc_lEdita AND BETWEEN(loc_nColuna, 1, 20)
            loc_lEdita = !THIS.this_aSLeitura[loc_nColuna]
        ENDIF
        RETURN loc_lEdita
    ENDPROC

    *--------------------------------------------------------------------------
    * ResolverCodigoCelula: o fwBuscaExt do legado - tenta o codigo EXATO e, se
    * nao achar, abre o picker (LIKE por prefixo, fallback lista completa).
    * Devolve .T. com this_cCelCodigo/this_cCelDescricao preenchidos; .F. quando
    * o usuario cancelou (ESC) ou nao ha registro.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ResolverCodigoCelula(par_cTabela, par_cValor, par_cTitulo)
        LOCAL loc_lResolvido, loc_nResultado
        loc_lResolvido = .F.
        THIS.this_cCelCodigo    = ""
        THIS.this_cCelDescricao = ""

        loc_nResultado = SQLEXEC(gnConnHandle, ;
            "SELECT Cods, Descs FROM " + par_cTabela + " WHERE Cods = " + EscaparSQL(par_cValor), ;
            "cursor_4c_CelExata")
        IF loc_nResultado > 0 AND USED("cursor_4c_CelExata")
            IF RECCOUNT("cursor_4c_CelExata") > 0
                THIS.this_cCelCodigo    = ALLTRIM(TratarNulo(cursor_4c_CelExata.Cods, ""))
                THIS.this_cCelDescricao = ALLTRIM(TratarNulo(cursor_4c_CelExata.Descs, ""))
                loc_lResolvido = .T.
            ENDIF
        ENDIF
        IF USED("cursor_4c_CelExata")
            USE IN cursor_4c_CelExata
        ENDIF

        IF !loc_lResolvido
            *-- legado: If Not loLista.plAchouRegistro -> mAddColuna + Show
            loc_lResolvido = THIS.AbrirLookupCelula(par_cTabela, par_cValor, par_cTitulo)
        ENDIF
        RETURN loc_lResolvido
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirLookupCelula: picker do fwBuscaExt legado para as celulas Tamanho
    * (SigCdTam), Cor (SigCdCor), Embalagem e Embalagem de Entrega (SigCdEmb).
    * Colunas do legado: mAddColuna('Cods','','Codigo') / ('Descs','','Descricao').
    * Pattern A: SQL no caller com LIKE por prefixo em codigo OU descricao e
    * fallback lista completa quando o prefixo nao casa nada; FormBuscaAuxiliar
    * sem parametros + DefinirCursor + Mostrar (respeita this_lSelecionou).
    * Sem aviso quando o universo eh vazio (regra #50): devolve .F. e o Valid
    * aplica a regra do ESC do legado (valor anterior se AltEtiqs = 1, senao '').
    * Devolve .T. com this_cCelCodigo/this_cCelDescricao preenchidos.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirLookupCelula(par_cTabela, par_cValor, par_cTitulo)
        LOCAL loc_lSelecionou, loc_oBusca, loc_cCursor, loc_cSQLBase, loc_cSQL
        LOCAL loc_nResultado, loc_cFiltro, loc_oErro
        loc_lSelecionou = .F.
        loc_oBusca      = .NULL.
        loc_cCursor     = "cursor_4c_BuscaCelula"
        loc_cFiltro     = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), "")
        THIS.this_cCelCodigo    = ""
        THIS.this_cCelDescricao = ""

        TRY
            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF
            loc_cSQLBase = "SELECT Cods, Descs FROM " + par_cTabela

            *-- 1a consulta: prefixo digitado no codigo (legado: Seek pelo codigo)
            loc_nResultado = 0
            IF !EMPTY(loc_cFiltro)
                loc_cSQL = loc_cSQLBase + ;
                    " WHERE Cods LIKE " + EscaparSQL(loc_cFiltro + "%") + ;
                    " ORDER BY Cods"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
            ENDIF

            *-- 2a consulta (fallback): lista completa
            IF EMPTY(loc_cFiltro) OR loc_nResultado < 1 OR !USED(loc_cCursor) OR RECCOUNT(loc_cCursor) = 0
                IF USED(loc_cCursor)
                    USE IN (loc_cCursor)
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQLBase + " ORDER BY Cods", loc_cCursor)
            ENDIF

            IF loc_nResultado < 1
                MsgErro("Erro ao consultar " + par_cTabela + CHR(13) + CapturarErroSQL(), ;
                    "Erro SQL")
            ELSE
                IF USED(loc_cCursor) AND RECCOUNT(loc_cCursor) > 0
                    SELECT (loc_cCursor)
                    GO TOP
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                    IF VARTYPE(loc_oBusca) = "O"
                        *-- Modo 2 (sem params): cursor local pre-existente, antes do Show
                        loc_oBusca.this_cCursorDestino = loc_cCursor
                        loc_oBusca.DefinirCursor(loc_cCursor, "Cods", "Descs", ;
                            IIF(VARTYPE(par_cTitulo) = "C", par_cTitulo, ;
                            "Sele" + CHR(231) + CHR(227) + "o"))
                        *-- titulos das colunas iguais ao legado
                        loc_oBusca.this_nColunas = 0
                        loc_oBusca.mAddColuna("Cods", "", "C" + CHR(243) + "digo")
                        loc_oBusca.mAddColuna("Descs", "", "Descri" + CHR(231) + CHR(227) + "o")
                        IF loc_oBusca.Mostrar()
                            THIS.this_cCelCodigo    = ALLTRIM(loc_oBusca.cCodigoSelecionado)
                            THIS.this_cCelDescricao = ALLTRIM(loc_oBusca.cDescricaoSelecionada)
                            loc_lSelecionou = !EMPTY(THIS.this_cCelCodigo)
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_lSelecionou = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro AbrirLookupCelula")
        ENDTRY

        IF VARTYPE(loc_oBusca) = "O"
            loc_oBusca.Release()
        ENDIF
        loc_oBusca = .NULL.
        IF USED(loc_cCursor)
            USE IN (loc_cCursor)
        ENDIF
        RETURN loc_lSelecionou
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarDescricaoLinha: Select csTmpDesc / Seek Str(Recno('crTpmMvIts'),8)
    * / Replace csTmpDesc.<campo> With <descricao> (legado, ao fim de cada Case)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AtualizarDescricaoLinha(par_cCampo, par_cDescricao)
        LOCAL loc_cChave
        IF USED("csTmpDesc") AND USED("crTpmMvIts")
            loc_cChave = STR(RECNO("crTpmMvIts"), 8)
            SELECT csTmpDesc
            SET ORDER TO iControle
            IF SEEK(loc_cChave)
                REPLACE &par_cCampo. WITH par_cDescricao IN csTmpDesc
            ENDIF
            SELECT crTpmMvIts
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * RefrescarColunasEditaveis: fim do mValidaColunas legado - repinta cada
    * coluna que nao eh SLeitura<N>
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE RefrescarColunasEditaveis()
        LOCAL loc_nI, loc_oColuna
        IF USED("crTpmMvIts")
            SELECT crTpmMvIts
            FOR loc_nI = 1 TO MIN(THIS.grd_4c_Dados.ColumnCount, 20)
                IF !THIS.this_aSLeitura[loc_nI]
                    loc_oColuna = EVALUATE("THIS.grd_4c_Dados.Column" + ALLTRIM(STR(loc_nI)))
                    loc_oColuna.Refresh()
                ENDIF
            ENDFOR
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCelula: Valid das colunas Tamanho/Cor/Embalagem (Case CodTams /
    * CodCors / CodEmbs do mValidaColunas legado). PUBLIC: chamado de dentro do
    * TextBox da coluna (regra #46 - validacao de celula mora no Valid, nunca
    * em AfterRowColChange). Sem RETURN: o Valid da classe devolve o default.
    *   - valor vazio/ESC/setas: so restaura o valor anterior quando AltEtiqs = 1
    *   - achou: segue direto; senao abre o picker (ESC volta ao valor anterior
    *     se AltEtiqs = 1, ou limpa)
    *   - TAM: zera aQtds, traz Peso (SigPrTam.PesoMs) e preco (Precops = 1)
    *   - COR: restricao da operacao por cor (SigCdRpo), zera aQtds
    *   - EMB: Qtde Embalagem/Preco da embalagem, preco unico, CodEmbEnts
    *   - EMBENT: Embalagem de entrega (SigCdEmb); ESC limpa; recalcula QtdEnts
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCelula(par_oTxt, par_cTipo)
        LOCAL loc_oErro, loc_oBO, loc_cValor, loc_cCodigo, loc_cDescricao, loc_cTabela, loc_cCampoDesc
        LOCAL loc_nAltEtiqs, loc_lMudou, loc_lAbortar, loc_nPeso, loc_nValor, loc_nMultis, loc_nPreco
        LOCAL loc_cMsg, loc_cTitulo, loc_nTamCor

        IF !THIS.this_lEmLookup
            *-- guarda de reentrancia: o picker eh MODAL e devolve o foco ao campo
            THIS.this_lEmLookup = .T.
            TRY
                loc_oBO       = THIS.this_oBusinessObject
                loc_nAltEtiqs = IIF(USED("CrSigOpCdc"), CrSigOpCdc.AltEtiqs, 0)
                loc_cValor    = IIF(VARTYPE(par_oTxt.Value) = "C", ALLTRIM(par_oTxt.Value), "")
                loc_lAbortar  = .F.
                loc_cDescricao = ""

                IF !INLIST(LASTKEY(), 5, 24) AND !EMPTY(loc_cValor)
                    DO CASE
                        CASE par_cTipo == "TAM"
                            loc_cTabela = "SigCdTam"
                            loc_cCampoDesc = "cDescTams"
                        CASE par_cTipo == "COR"
                            loc_cTabela = "SigCdCor"
                            loc_cCampoDesc = "cDescCors"
                        CASE par_cTipo == "EMBENT"
                            loc_cTabela = "SigCdEmb"
                            loc_cCampoDesc = ""
                        OTHERWISE
                            loc_cTabela = "SigCdEmb"
                            loc_cCampoDesc = "cDescEmbs"
                    ENDCASE
                    loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o"

                    IF THIS.ResolverCodigoCelula(loc_cTabela, loc_cValor, loc_cTitulo)
                        par_oTxt.Value = THIS.this_cCelCodigo
                        loc_cDescricao = THIS.this_cCelDescricao
                    ELSE
                        *-- EmbEntrega no legado: Iif(Lastkey() == 27, '', Cods) - sem AltEtiqs
                        IF par_cTipo == "EMBENT"
                            par_oTxt.Value = ""
                        ELSE
                            par_oTxt.Value = IIF(loc_nAltEtiqs = 1, THIS.this_xValorAnterior, "")
                        ENDIF
                        loc_cDescricao = ""
                    ENDIF

                    *-- COR: restricao de operacao (SigCdRpo) antes de aceitar o valor
                    IF par_cTipo == "COR" AND USED("TprMvCab") AND USED("CrTmpGru")
                        loc_nTamCor = FSIZE("CodCors", "crTpmMvIts")
                        loc_cMsg = loc_oBO.ValidarRestricaoCor(TprMvCab.Dopes, TprMvCab.ContaDs, ;
                            TprMvCab.ContaOs, PADR(ALLTRIM(par_oTxt.Value), loc_nTamCor), ;
                            CrTmpGru.Cgrus, CrTmpGru.Mercs)
                        IF !EMPTY(loc_cMsg)
                            IF LEFT(loc_cMsg, 5) == "Favor"
                                MsgErro(loc_cMsg, "Falha na Conex" + CHR(227) + "o")
                                loc_lAbortar = .T.
                            ELSE
                                MsgAviso(loc_cMsg, "Restri" + CHR(231) + CHR(227) + "o")
                                par_oTxt.Value = ""
                            ENDIF
                        ENDIF
                    ENDIF

                    IF !loc_lAbortar
                        loc_cCodigo = ALLTRIM(par_oTxt.Value)
                        loc_lMudou  = (VARTYPE(par_oTxt.Value) # VARTYPE(THIS.this_xValorAnterior)) OR ;
                            (par_oTxt.Value # THIS.this_xValorAnterior)

                        DO CASE
                            CASE par_cTipo == "TAM"
                                IF loc_lMudou
                                    REPLACE aQtds WITH 0 IN crTpmMvIts
                                    IF !EMPTY(loc_cCodigo)
                                        IF loc_oBO.ObterDadosPrecoTamanho(crTpmMvIts.Cpros, loc_cCodigo)
                                            IF USED("cursor_4c_PrTam")
                                                IF RECCOUNT("cursor_4c_PrTam") > 0
                                                    loc_nPeso = TratarNulo(cursor_4c_PrTam.PesoMs, "N")
                                                    IF !EMPTY(loc_nPeso)
                                                        REPLACE Pesos WITH loc_nPeso IN crTpmMvIts
                                                    ENDIF
                                                    IF CrSigCdOpe.Precops = 1
                                                        loc_nValor = TratarNulo(cursor_4c_PrTam.Valor, "N")
                                                        IF !EMPTY(loc_nValor)
                                                            REPLACE Units WITH loc_nValor IN crTpmMvItn
                                                        ENDIF
                                                    ENDIF
                                                ENDIF
                                                USE IN cursor_4c_PrTam
                                            ENDIF
                                        ENDIF
                                    ENDIF
                                ENDIF
                                THIS.AtualizarDescricaoLinha("cDescTams", loc_cDescricao)

                            CASE par_cTipo == "COR"
                                IF loc_lMudou
                                    REPLACE aQtds WITH 0 IN crTpmMvIts
                                ENDIF
                                THIS.AtualizarDescricaoLinha("cDescCors", loc_cDescricao)

                            CASE par_cTipo == "EMBENT"
                                *-- legado: Cursorquery('SigCdEmb',...,CodEmbEnts) e, com MultiS,
                                *-- Replace QtdEnts With QtdEmbs * Qtds / CrTmpEmb.MultiS
                                IF !EMPTY(loc_cCodigo)
                                    loc_nMultis = loc_oBO.ObterMultiplicadorEmbalagem(loc_cCodigo)
                                    IF !EMPTY(loc_nMultis)
                                        REPLACE QtdEnts WITH crTpmMvIts.QtdEmbs * crTpmMvIts.Qtds / loc_nMultis ;
                                            IN crTpmMvIts
                                    ENDIF
                                ENDIF

                            OTHERWISE
                                THIS.AtualizarDescricaoLinha("cDescEmbs", loc_cDescricao)
                                IF !EMPTY(loc_cCodigo)
                                    loc_nMultis = loc_oBO.ObterMultiplicadorEmbalagem(loc_cCodigo)
                                    loc_nPreco  = loc_oBO.this_nPrecoEmb
                                    IF !loc_oBO.AplicarPrecoEmbalagem(loc_nMultis, loc_nPreco, loc_cCodigo)
                                        MsgAviso("Todas as embalagens devem ter o mesmo pre" + CHR(231) + "o!", ;
                                            "Aten" + CHR(231) + CHR(227) + "o")
                                        par_oTxt.Value = ""
                                    ENDIF
                                    IF loc_oBO.this_nPrecoEmb # 0
                                        REPLACE unitembs WITH loc_oBO.this_nPrecoEmb IN crTpmMvItn
                                    ENDIF
                                ENDIF
                        ENDCASE
                    ENDIF
                ELSE
                    IF EMPTY(loc_cValor) AND loc_nAltEtiqs = 1
                        par_oTxt.Value = THIS.this_xValorAnterior
                        par_oTxt.Refresh()
                    ENDIF
                ENDIF

                IF !loc_lAbortar
                    THIS.RefrescarColunasEditaveis()
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro ValidarCelula")
            ENDTRY
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnApagaClick: transcricao do Apaga.Click legado
    *--------------------------------------------------------------------------
    PROCEDURE BtnApagaClick()
        LOCAL loc_oBO, loc_oErro, loc_cControle, loc_nRec, loc_oColuna
        loc_oBO = THIS.this_oBusinessObject
        TRY
            IF USED("crTpmMvIts") AND USED("csTmpDesc")
                loc_oBO.this_nProximoItem = 1
                SELECT crTpmMvIts
                IF !loc_oBO.LinhaEstaVazia() AND !EMPTY(crTpmMvIts.Qtds)
                    SELECT crTpmMvIts
                    SET RELATION OFF INTO csTmpDesc
                    loc_cControle = STR(RECNO("crTpmMvIts"), 8)
                    DELETE
                    SELECT csTmpDesc
                    SET ORDER TO iControle
                    =SEEK(loc_cControle)
                    IF !EOF()
                        DELETE
                    ENDIF
                    loc_oBO.this_nProximoItem = 1
                    SELECT csTmpDesc
                    GO TOP
                    SCAN
                        REPLACE nLinhas WITH loc_oBO.this_nProximoItem IN csTmpDesc
                        loc_oBO.this_nProximoItem = loc_oBO.this_nProximoItem + 1
                    ENDSCAN
                    SELECT crTpmMvIts
                    SET RELATION TO STR(RECNO("crTpmMvIts"), 8) INTO csTmpDesc
                    THIS.grd_4c_Dados.Column1.Refresh()
                ENDIF

                SELECT crTpmMvIts
                IF EOF() AND (CrSigCdOpe.SubNObrigs # 1)
                    loc_nRec = THIS.InserirLinhaVazia(.T.)
                    IF loc_nRec > 0
                        *-- InserirLinhaPadrao ja avancou o contador (nCItem2 + 1)
                        INSERT INTO csTmpDesc (nControle, nLinhas) ;
                            VALUES (RECNO("crTpmMvIts"), loc_oBO.this_nProximoItem - 1)
                    ENDIF
                ENDIF

                SELECT crTpmMvIts
                THIS.CarregarDados(.T.)
                loc_oColuna = THIS.grd_4c_Dados.Column3
                loc_oColuna.SetFocus()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro BtnApagaClick")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick: transcricao do ok.Click legado. Em INSERIR/ALTERAR valida
    * e totaliza; recusando, o form continua aberto. Em qualquer caso fechando,
    * fecha csTmpDesc, reabilita o pai (lValidaQtd = .T.) e libera o form.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        LOCAL loc_lFechar, loc_oErro
        loc_lFechar = .T.
        TRY
            IF INLIST(THIS.this_cOpEscolha, "INSERIR", "ALTERAR")
                loc_lFechar = THIS.ValidarEncerramentoItens()
            ENDIF

            IF loc_lFechar
                IF USED("csTmpDesc")
                    USE IN csTmpDesc
                ENDIF
                IF VARTYPE(THIS.this_oParentForm) = "O"
                    THIS.this_oParentForm.Enabled = .T.
                    IF PEMSTATUS(THIS.this_oParentForm, "lValidaQtd", 5)
                        THIS.this_oParentForm.lValidaQtd = .T.
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_lFechar = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro BtnEncerrarClick")
        ENDTRY

        IF loc_lFechar
            THIS.Release()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarEncerramentoItens: corpo do ok.Click - totaliza (apagando linhas de
    * Qtde 0), exige peso, confere multiplo/qtde, baixa o sub-nivel (xBaixa) e
    * devolve Qtde/Peso ao item pai. .F. = recusou (ja avisou o usuario)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ValidarEncerramentoItens()
        LOCAL loc_lOk, loc_oBO, loc_cMsg, loc_oColuna, loc_nLtMinSv
        LOCAL loc_lCarregaItens, loc_lChecaQtde, loc_lChecaOper, loc_lVoltar, loc_nPeso
        loc_lOk = .T.
        loc_oBO = THIS.this_oBusinessObject

        IF !(USED("crTpmMvIts") AND USED("crTpmMvItn") AND USED("CrTmpGru") AND ;
             USED("CrSigCdOpe") AND USED("CrSigOpCdd"))
            RETURN .T.
        ENDIF

        loc_cMsg = loc_oBO.TotalizarItens(CrTmpGru.Pesos, CrSigCdOpe.EPesos, ;
            CrSigCdOpe.NCPesos, crTpmMvItn.Pesos)

        IF !EMPTY(loc_cMsg)
            loc_lOk = .F.
            IF loc_oBO.this_nLinhaErro > 0 AND USED("csTmpDesc")
                SELECT crTpmMvIts
                GO loc_oBO.this_nLinhaErro
                loc_cMsg = "Obrigat" + CHR(243) + "rio Informar Peso do Item " + ;
                    ALLTRIM(STR(csTmpDesc.nLinhas)) + "."
            ENDIF
            MsgAviso(loc_cMsg, "Aten" + CHR(231) + CHR(227) + "o")
            IF !EMPTY(THIS.this_cColunaPeso)
                loc_oColuna = EVALUATE("THIS.grd_4c_Dados.Column" + THIS.this_cColunaPeso)
                loc_oColuna.SetFocus()
            ENDIF
        ELSE
            loc_nLtMinSv = IIF(USED("CrTmpPro"), CrTmpPro.LtMinSv, 0)
            loc_cMsg = loc_oBO.ValidarEncerramento(CrSigCdOpe.ZerQtds, CrSigOpCdd.ChkQtMinv, loc_nLtMinSv)
            IF !EMPTY(loc_cMsg)
                loc_lOk = .F.
                MsgAviso(loc_cMsg, "Aten" + CHR(231) + CHR(227) + "o")
            ENDIF
        ENDIF

        IF loc_lOk
            SELECT crTpmMvIts
            SET ORDER TO
            loc_nPeso = IIF(CrTmpGru.Pesos = 1, loc_oBO.this_nPesoMedio, crTpmMvItn.Pesos)

            loc_lCarregaItens = INLIST(CrSigCdOpe.ItAutos, 1, 3, 4, 5)
            loc_lChecaQtde    = (CrSigCdOpe.ChkQtdss = 4)
            loc_lChecaOper    = .T.
            IF USED("CrSigOpCdc")
                loc_lChecaOper = EMPTY(CrSigOpCdc.ChkOpers) OR (crTpmMvItn.Opers = CrSigOpCdc.ChkOpers)
            ENDIF

            loc_lVoltar = .F.
            IF loc_oBO.this_lSubNivel AND loc_lChecaQtde AND loc_lChecaOper AND ;
               !loc_lCarregaItens AND loc_oBO.this_nTotalQtde > 0 AND USED("xBaixa")
                SELECT xBaixa
                IF !SEEK(crTpmMvItn.CPros)
                    MsgAviso("Produto " + crTpmMvItn.CPros + " n" + CHR(227) + "o encontrado para baixa!!", "Aten" + CHR(231) + CHR(227) + "o")
                    loc_lVoltar = .T.
                ELSE
                    IF loc_oBO.this_nTotalQtde > xBaixa.Qtds - xBaixa.QtBaixas + crTpmMvItn.Qtds
                        MsgAviso("Imposs" + CHR(237) + "vel baixar uma quantidade maior do que a pendente no subn" + CHR(237) + "vel!", "Aten" + CHR(231) + CHR(227) + "o")
                        loc_lVoltar = .T.
                    ELSE
                        REPLACE QtBaixas WITH QtBaixas + loc_oBO.this_nTotalQtde - crTpmMvItn.Qtds IN xBaixa
                    ENDIF
                ENDIF
            ENDIF

            SELECT crTpmMvIts
            SET ORDER TO
            IF TAGNO("CItens", "", "crTpmMvIts") > 0
                SET ORDER TO CItens
            ENDIF
            SET KEY TO crTpmMvItn.CItens

            IF loc_lVoltar
                loc_lOk = .F.
            ELSE
                *-- legado: Parentform.fwgrade.Qtd/Peso.Text1.Value (ligados a crTpmMvItn)
                SELECT crTpmMvItn
                REPLACE Qtds WITH loc_oBO.this_nTotalQtde, Pesos WITH loc_nPeso IN crTpmMvItn
                IF VARTYPE(THIS.this_oParentForm) = "O"
                    THIS.this_oParentForm.Refresh()
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * ItemBloqueadoParaEdicao: legado Op_Escolha = Iif(IsEmpty(CodBarras), Op,
    * 'CONSULTAR') - item pai ja com codigo de barras eh sempre so de consulta
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ItemBloqueadoParaEdicao()
        LOCAL loc_lBloqueado
        loc_lBloqueado = .F.
        IF USED("crTpmMvItn")
            loc_lBloqueado = !EMPTY(crTpmMvItn.CodBarras)
        ENDIF
        RETURN loc_lBloqueado
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarModo: troca o modo (INSERIR/ALTERAR/CONSULTAR) e repinta o que o
    * legado deriva dele: botao Apaga, celulas editaveis (When/SLeitura<N>) e
    * a grade. Sem RETURN dentro do TRY.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarModo(par_cModo)
        LOCAL loc_oErro
        TRY
            THIS.this_cOpEscolha = par_cModo
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject.this_cOpEscolha = par_cModo
            ENDIF
            THIS.AjustarBotaoApaga()
            THIS.RefrescarColunasEditaveis()
            THIS.grd_4c_Dados.Refresh()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro AplicarModo")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnIncluirClick: entra em modo INSERIR (celulas editaveis, Apaga visivel).
    * Recusa quando o item pai ja tem codigo de barras (so consulta).
    *--------------------------------------------------------------------------
    PROCEDURE BtnIncluirClick()
        IF THIS.ItemBloqueadoParaEdicao()
            MsgAviso("Item com c" + CHR(243) + "digo de barras: somente consulta.", ;
                "Aten" + CHR(231) + CHR(227) + "o")
        ELSE
            THIS.AplicarModo("INSERIR")
            THIS.CarregarDados(.T.)
            THIS.grd_4c_Dados.Column3.SetFocus()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnAlterarClick: entra em modo ALTERAR sobre as linhas ja carregadas
    *--------------------------------------------------------------------------
    PROCEDURE BtnAlterarClick()
        IF THIS.ItemBloqueadoParaEdicao()
            MsgAviso("Item com c" + CHR(243) + "digo de barras: somente consulta.", ;
                "Aten" + CHR(231) + CHR(227) + "o")
        ELSE
            THIS.AplicarModo("ALTERAR")
            THIS.grd_4c_Dados.Column3.SetFocus()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick: volta ao modo CONSULTAR (celulas travadas, sem Apaga)
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        THIS.AplicarModo("CONSULTAR")
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnExcluirClick: apaga a linha corrente - mesmo caminho do Apaga.Click
    * legado, so em INSERIR/ALTERAR
    *--------------------------------------------------------------------------
    PROCEDURE BtnExcluirClick()
        IF INLIST(THIS.this_cOpEscolha, "INSERIR", "ALTERAR")
            THIS.BtnApagaClick()
        ELSE
            MsgAviso("Exclus" + CHR(227) + "o dispon" + CHR(237) + "vel apenas em Inclus" + CHR(227) + "o ou Altera" + CHR(231) + CHR(227) + "o.", ;
                "Aten" + CHR(231) + CHR(227) + "o")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista: PUBLIC (o harness de teste chama de fora). A "lista" deste
    * form eh a grade de sub-itens: recarrega totais e repinta a grade, voltando
    * ao topo (regra #21: popular cursor nao repinta a grade).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        RETURN THIS.CarregarDados(.F.)
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo: PUBLIC. Unico botao que depende do modo eh o Apaga
    * (legado: Visible = nao Confes AND InList(Op_Escolha,'INSERIR','ALTERAR')).
    * Encerrar fica sempre habilitado. Botao so de icone nao leva Enabled = .F.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        THIS.AjustarBotaoApaga()
        THIS.cmd_4c_Encerrar.Enabled = .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos: liga/desliga a edicao das celulas. .T. reaplica o modo
    * corrente (colunas SLeitura<N> continuam travadas); .F. trava tudo e
    * equivale ao modo CONSULTAR.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        IF VARTYPE(par_lHabilitar) != "L"
            par_lHabilitar = .T.
        ENDIF
        IF par_lHabilitar
            THIS.AplicarModo(IIF(INLIST(THIS.this_cOpEscolha, "INSERIR", "ALTERAR"), ;
                THIS.this_cOpEscolha, "ALTERAR"))
        ELSE
            THIS.AplicarModo("CONSULTAR")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos: zera os campos de identificacao e os totais da tela (os
    * dados da grade pertencem ao pai e nao sao apagados aqui)
    *--------------------------------------------------------------------------
    PROCEDURE LimparCampos()
        THIS.txt_4c_Produto.Value     = ""
        THIS.txt_4c_DescProduto.Value = ""
        THIS.txt_4c_TQtde.Value       = 0
        THIS.txt_4c_TPeso.Value       = 0
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO: leva a linha corrente da grade (crTpmMvIts) para as
    * properties do BO. Devolve .F. quando nao ha linha ou a leitura falha.
    *--------------------------------------------------------------------------
    PROCEDURE FormParaBO()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF USED("crTpmMvIts") AND !EOF("crTpmMvIts") AND ;
               VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_lSucesso = THIS.this_oBusinessObject.CarregarDoCursor("crTpmMvIts")
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro FormParaBO")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm: mostra na tela o produto do BO e os totais de EXIBICAO da
    * linha (Sum simples, como o legado) via CarregarDados
    *--------------------------------------------------------------------------
    PROCEDURE BOParaForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O" AND ;
               !EMPTY(THIS.this_oBusinessObject.this_cCpros)
                THIS.txt_4c_Produto.Value = ALLTRIM(THIS.this_oBusinessObject.this_cCpros)
            ENDIF
            loc_lSucesso = THIS.CarregarDados(.T.)
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro BOParaForm")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnBuscarClick: o legado nao tem busca; a acao equivalente eh reler a
    * grade e os totais e devolver o foco para a coluna editavel
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.CarregarLista()
        IF THIS.grd_4c_Dados.ColumnCount >= 3
            THIS.grd_4c_Dados.Column3.SetFocus()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick: o legado grava no ok.Click (valida, totaliza e devolve
    * Qtde/Peso ao item pai; quem persiste no banco eh o pai). Mesmo caminho.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnEncerrarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick: o botao de saida do legado eh Cancel = .T. (ESC) e eh o
    * mesmo ok.Click - nao existe descarte separado
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        THIS.BtnEncerrarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy: reabilita o pai (poForm.Enabled = .F. no Init legado)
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
