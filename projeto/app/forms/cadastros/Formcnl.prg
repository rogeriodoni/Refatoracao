*===========================================================================
* Formcnl.prg - Contagem de Produtos por Localizacao (SIGCDCNL, frmcadastro)
* Tabelas: SigCdCnL (cabecalho) + SigCdCnI (itens)
*
* Lista: faixa + Grupo_op/Grupo_Saida + Espelho/Fechar/Abrir; grade do pColuna
*        (Data, Vendedor, Codigo), contagem encerrada em azul.
* Dados: sem faixa; vendedor, ordenacao (OptOrdem -> SigCdCnL.Qtds), grade de
*        localizacoes com o estoque (SigOpEtq + SigMvesl) e a quantidade
*        contada, e o painel com os niveis da localizacao corrente.
*===========================================================================

DEFINE CLASS Formcnl AS FormBase

    Height      = 600
    Width       = 1000
    Caption     = "Contagem de Produtos por Localiza" + CHR(231) + CHR(227) + "o"
    AutoCenter  = .T.
    ShowWindow  = 1
    WindowType  = 1
    ControlBox  = .F.
    Closable    = .F.
    MaxButton   = .F.
    TitleBar    = 0
    Themes      = .F.
    BorderStyle = 2

    this_oBusinessObject = .NULL.
    this_cModoAtual      = "LISTA"
    this_cLocRegister    = ""       && cidchaves a reposicionar na Lista
    this_lEmLookup       = .F.
    this_lAcessoEstoque  = .T.      && fChecaAcesso([SIGCDCNL],[ESTOQUE])
    this_lAcessoReabrir  = .T.      && fChecaAcesso([SIGCDCNL],[REABRIR])

    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            loc_lSucesso = DODEFAULT()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formcnl.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Init do legado: GrPadVens obrigatorio, niveis, acessos
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lValidandoUI, loc_oErro
        loc_lSucesso = .F.
        loc_lValidandoUI = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)
        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("cnlBO")
            DO CASE
                CASE VARTYPE(THIS.this_oBusinessObject) != "O"
                    MsgErro("Erro ao criar cnlBO", "Formcnl.InicializarForm")
                CASE !loc_lValidandoUI AND !THIS.this_oBusinessObject.CarregarParametros()
                    *-- a mensagem do legado ja foi exibida; a tela nao abre
                OTHERWISE
                    IF !loc_lValidandoUI
                        THIS.this_oBusinessObject.CarregarNiveis()
                    ENDIF
                    THIS.this_lAcessoEstoque = fChecaAcesso("SIGCDCNL", "ESTOQUE")
                    THIS.this_lAcessoReabrir = fChecaAcesso("SIGCDCNL", "REABRIR")
                    THIS.ConfigurarPageFrame()
                    THIS.ConfigurarPaginaLista()
                    THIS.ConfigurarPaginaDados()
                    THIS.CarregarLista()
                    *-- Init: Select crSigCdCnL / Go Bottom
                    IF USED("cursor_4c_Dados")
                        GO BOTTOM IN cursor_4c_Dados
                    ENDIF
                    THIS.pgf_4c_Paginas.ActivePage = 1
                    THIS.this_cModoAtual = "LISTA"
                    loc_lSucesso = .T.
            ENDCASE
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Formcnl.InicializarForm")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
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
            .Page1.BackColor = RGB(100, 100, 100)
            .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
            .Page2.Caption   = "Dados"
            .Page2.BackColor = RGB(100, 100, 100)
            .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - faixa (so na Lista), botoes e grade (SCX + 29)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPg1, loc_oCab, loc_oGrid

        loc_oPg1 = THIS.pgf_4c_Paginas.Page1

        loc_oPg1.AddObject("cnt_4c_Cabecalho", "Container")
        loc_oCab = loc_oPg1.cnt_4c_Cabecalho
        WITH loc_oCab
            .Top           = 30
            .Left          = 0
            .Width         = THIS.Width
            .Height        = 80
            .BackColor     = RGB(100, 100, 100)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH
        loc_oCab.AddObject("lbl_4c_Sombra", "Label")
        WITH loc_oCab.lbl_4c_Sombra
            .AutoSize  = .F.
            .Caption   = THIS.Caption
            .Top       = 15
            .Left      = 10
            .Width     = 530
            .Height    = 40
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        loc_oCab.AddObject("lbl_4c_Titulo", "Label")
        WITH loc_oCab.lbl_4c_Titulo
            .AutoSize  = .F.
            .Caption   = THIS.Caption
            .Top       = 18
            .Left      = 10
            .Width     = 530
            .Height    = 46
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(255, 255, 255)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPg1.AddObject("cnt_4c_Botoes", "Container")
        WITH loc_oPg1.cnt_4c_Botoes
            .Top         = 29
            .Left        = 542
            .Width       = 390
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        THIS.CriarBotao(loc_oPg1.cnt_4c_Botoes, "cmd_4c_Incluir", "Incluir", "cadastro_inserir_26.jpg", 5, "BtnIncluirClick")
        THIS.CriarBotao(loc_oPg1.cnt_4c_Botoes, "cmd_4c_Visualizar", "Visualizar", "cadastro_vizualizar_60.jpg", 80, "BtnVisualizarClick")
        THIS.CriarBotao(loc_oPg1.cnt_4c_Botoes, "cmd_4c_Alterar", "Alterar", "cadastro_alterar_60.jpg", 155, "BtnAlterarClick")
        THIS.CriarBotao(loc_oPg1.cnt_4c_Botoes, "cmd_4c_Excluir", "Excluir", "cadastro_excluir_60.jpg", 230, "BtnExcluirClick")
        THIS.CriarBotao(loc_oPg1.cnt_4c_Botoes, "cmd_4c_Buscar", "Buscar", "cadastro_procurar_60.jpg", 305, "BtnBuscarClick")

        loc_oPg1.AddObject("cnt_4c_Saida", "Container")
        WITH loc_oPg1.cnt_4c_Saida
            .Top         = 29
            .Left        = 917
            .Width       = 90
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        THIS.CriarBotao(loc_oPg1.cnt_4c_Saida, "cmd_4c_Encerrar", "Encerrar", "cadastro_sair_60.jpg", 5, "BtnEncerrarClick")

        *-- cmdEspelho / Fecha / Abre (SCX: Top 82, Comic Sans, imagem a esquerda)
        THIS.CriarBotaoLista(loc_oPg1, "cmd_4c_Espelho", "Espelho", "geral_nota_60.jpg", 14, "", "BtnEspelhoClick")
        THIS.CriarBotaoLista(loc_oPg1, "cmd_4c_Fechar", "Fechar", "cadastro_salvar_60.jpg", 119, ;
            "Fechamento de Contagem", "BtnFecharContagemClick")
        THIS.CriarBotaoLista(loc_oPg1, "cmd_4c_Abrir", "Abrir", "cadastro_inserir_60.jpg", 224, ;
            "Reabre a Contagem por Localiza" + CHR(231) + CHR(227) + "o", "BtnAbrirContagemClick")
        loc_oPg1.cmd_4c_Fechar.Visible = THIS.this_lAcessoEstoque
        loc_oPg1.cmd_4c_Abrir.Visible  = THIS.this_lAcessoReabrir

        loc_oPg1.AddObject("grd_4c_Lista", "Grid")
        loc_oGrid = loc_oPg1.grd_4c_Lista
        loc_oGrid.ColumnCount = 3
        WITH loc_oGrid
            .Top                = 152
            .Left               = 12
            .Width              = 940
            .Height             = 470
            .FontName           = "Tahoma"
            .FontSize           = 8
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
            .ReadOnly           = .T.
            .Visible            = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - posicoes do SCX + 29, sem faixa
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPg2, loc_oSalva, loc_oGrid

        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        *-- Grupo_Salva: Left 817 / Top 11, Salva em 7 e Cancelar em 83
        loc_oPg2.AddObject("cnt_4c_BotoesAcao", "Container")
        loc_oSalva = loc_oPg2.cnt_4c_BotoesAcao
        WITH loc_oSalva
            .Top         = 40
            .Left        = 817
            .Width       = 163
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        THIS.CriarBotao(loc_oSalva, "cmd_4c_Confirmar", "\<Confirmar", "cadastro_salvar_60.jpg", 7, "BtnSalvarClick")
        THIS.CriarBotao(loc_oSalva, "cmd_4c_Cancelar", "Cancelar", "cadastro_cancelar_60.jpg", 83, "BtnCancelarClick")
        WITH loc_oSalva.cmd_4c_Confirmar
            .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_salvar_60_off.bmp"
            .ToolTipText     = "Confirma os Dados Informados na Tela"
        ENDWITH
        WITH loc_oSalva.cmd_4c_Cancelar
            .Cancel      = .T.
            .ToolTipText = "[ESC] Retorna a Tela Anterior Sem Modificar os Dados"
        ENDWITH

        *-- Shape1 (moldura do painel de niveis)
        loc_oPg2.AddObject("shp_4c_Niveis", "Shape")
        WITH loc_oPg2.shp_4c_Niveis
            .Top       = 198
            .Left      = 626
            .Width     = 364
            .Height    = 144
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Rotulos (antes dos campos). Label4/Label2/Label1 declaram Alignment = 1
        THIS.CriarRotulo(loc_oPg2, "lbl_4c_Codigo", "Codigo : ", 128, 301, 45, 1)
        THIS.CriarRotulo(loc_oPg2, "lbl_4c_Vendedor", "Vendedor : ", 156, 288, 58, 1)
        THIS.CriarRotulo(loc_oPg2, "lbl_4c_Ordenacao", "Ordena" + CHR(231) + CHR(227) + "o :", 179, 284, 62, 0)
        THIS.CriarRotulo(loc_oPg2, "lbl_4c_Local", "Local : ", 201, 310, 36, 1)
        THIS.CriarRotulo(loc_oPg2, "lbl_4c_Base", "Base :", 221, 707, 32, 0)
        THIS.CriarRotulo(loc_oPg2, "lbl_4c_Nivel2", "Segundo N" + CHR(237) + "vel :", 249, 662, 77, 0)
        THIS.CriarRotulo(loc_oPg2, "lbl_4c_Nivel3", "Terceiro N" + CHR(237) + "vel :", 277, 665, 74, 0)
        THIS.CriarRotulo(loc_oPg2, "lbl_4c_Nivel4", "Quarto N" + CHR(237) + "vel :", 305, 670, 69, 0)

        *-- SigCdCnL.cods char(10) / vends char(10); SigCdCli.rclis
        THIS.CriarCampo(loc_oPg2, "txt_4c_Codigo", 123, 349, 80, 10)
        THIS.CriarCampo(loc_oPg2, "txt_4c_Conta", 151, 349, 80, 10)
        THIS.CriarCampo(loc_oPg2, "txt_4c_DConta", 151, 431, 290, 50)

        *-- OptOrdem: ControlSource crSigCdCnl.Qtds (Value = coluna)
        THIS.CriarOpcoes(loc_oPg2, "opt_4c_Ordem", 174, 346, 355, 25, ;
            "Base|Segundo N" + CHR(237) + "vel|Terceiro N" + CHR(237) + "vel|Quarto N" + CHR(237) + "vel", ;
            "5,59,167,272", "5,5,5,5")

        *-- painel de niveis: SigLcNv1..4 (cods 2/2/2/4, descs 20); When .F.
        THIS.CriarCampo(loc_oPg2, "txt_4c_Base", 216, 743, 54, 2)
        THIS.CriarCampo(loc_oPg2, "txt_4c_DBase", 216, 799, 174, 20)
        THIS.CriarCampo(loc_oPg2, "txt_4c_Nvl2", 244, 743, 54, 2)
        THIS.CriarCampo(loc_oPg2, "txt_4c_DNvl2", 244, 799, 174, 20)
        THIS.CriarCampo(loc_oPg2, "txt_4c_Nvl3", 272, 743, 54, 2)
        THIS.CriarCampo(loc_oPg2, "txt_4c_DNvl3", 272, 799, 174, 20)
        THIS.CriarCampo(loc_oPg2, "txt_4c_Nvl4", 300, 743, 54, 4)
        THIS.CriarCampo(loc_oPg2, "txt_4c_DNvl4", 300, 799, 174, 20)

        *-- GrdLoc
        loc_oPg2.AddObject("grd_4c_Locais", "Grid")
        loc_oGrid = loc_oPg2.grd_4c_Locais
        loc_oGrid.ColumnCount = 3
        WITH loc_oGrid
            .Top           = 198
            .Left          = 349
            .Width         = 263
            .Height        = 419
            .FontName      = "Tahoma"
            .FontSize      = 8
            .RowHeight     = 16
            .ScrollBars    = 2
            .DeleteMark    = .F.
            .RecordMark    = .F.
            .GridLineColor = RGB(238, 238, 238)
            .Visible       = .T.
        ENDWITH
        THIS.VincularGradeLocais()

        BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "LocaisAfterRowColChange")
        BINDEVENT(loc_oPg2.opt_4c_Ordem, "InteractiveChange", THIS, "OrdemInteractiveChange")
        BINDEVENT(loc_oPg2.txt_4c_Conta, "LostFocus", THIS, "ContaLostFocus")
        BINDEVENT(loc_oPg2.txt_4c_DConta, "LostFocus", THIS, "DContaLostFocus")
    ENDPROC

    *==========================================================================
    * FABRICAS
    *==========================================================================
    PROCEDURE CriarBotao(par_oPai, par_cNome, par_cCaption, par_cIcone, par_nLeft, par_cMetodo)
        par_oPai.AddObject(par_cNome, "CommandButton")
        WITH EVALUATE("par_oPai." + par_cNome)
            .Caption         = par_cCaption
            .Picture         = gc_4c_CaminhoIcones + par_cIcone
            .PicturePosition = 13
            .Top             = 5
            .Left            = par_nLeft
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .WordWrap        = .T.
            .MousePointer    = 15
            .Visible         = .T.
        ENDWITH
        BINDEVENT(EVALUATE("par_oPai." + par_cNome), "Click", THIS, par_cMetodo)
    ENDPROC

    *-- botoes soltos da Lista (cmdEspelho/Fecha/Abre do SCX)
    PROCEDURE CriarBotaoLista(par_oPai, par_cNome, par_cCaption, par_cIcone, par_nLeft, par_cDica, par_cMetodo)
        par_oPai.AddObject(par_cNome, "CommandButton")
        WITH EVALUATE("par_oPai." + par_cNome)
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
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .ToolTipText     = par_cDica
            .Visible         = .T.
        ENDWITH
        BINDEVENT(EVALUATE("par_oPai." + par_cNome), "Click", THIS, par_cMetodo)
    ENDPROC

    PROCEDURE CriarRotulo(par_oPai, par_cNome, par_cCaption, par_nTop, par_nLeft, par_nWidth, par_nAlinhamento)
        par_oPai.AddObject(par_cNome, "Label")
        WITH EVALUATE("par_oPai." + par_cNome)
            .AutoSize  = .F.
            .Caption   = par_cCaption
            .Top       = par_nTop
            .Left      = par_nLeft
            .Width     = par_nWidth
            .Height    = 15
            .Alignment = par_nAlinhamento
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
    ENDPROC

    PROCEDURE CriarCampo(par_oPai, par_cNome, par_nTop, par_nLeft, par_nWidth, par_nMax)
        par_oPai.AddObject(par_cNome, "TextBox")
        WITH EVALUATE("par_oPai." + par_cNome)
            .Value         = ""
            .Top           = par_nTop
            .Left          = par_nLeft
            .Width         = par_nWidth
            .Height        = 24
            .FontName      = "Verdana"
            .FontSize      = 8
            .Margin        = 3
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .MaxLength     = par_nMax
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *-- OptionGroup sem moldura; legendas e posicoes dos botoes do SCX (regra #45)
    PROCEDURE CriarOpcoes(par_oPai, par_cNome, par_nTop, par_nLeft, par_nWidth, par_nHeight, par_cCaptions, par_cLefts, par_cTops)
        LOCAL loc_aCap[1], loc_aLef[1], loc_aTop[1], loc_nN, loc_nI
        loc_nN = ALINES(loc_aCap, par_cCaptions, 0, "|")
        = ALINES(loc_aLef, par_cLefts, 0, ",")
        = ALINES(loc_aTop, par_cTops, 0, ",")
        par_oPai.AddObject(par_cNome, "OptionGroup")
        WITH EVALUATE("par_oPai." + par_cNome)
            .ButtonCount = loc_nN
            .BackStyle   = 0
            .BorderStyle = 0
            .Top         = par_nTop
            .Left        = par_nLeft
            .Width       = par_nWidth
            .Height      = par_nHeight
            .Value       = 1
            FOR loc_nI = 1 TO loc_nN
                WITH .Buttons(loc_nI)
                    .Caption   = loc_aCap[loc_nI]
                    .Left      = VAL(loc_aLef[loc_nI])
                    .Top       = VAL(loc_aTop[loc_nI])
                    .AutoSize  = .T.
                    .BackStyle = 0
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .ForeColor = RGB(90, 90, 90)
                    .Visible   = .T.
                ENDWITH
            ENDFOR
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * LISTA
    *==========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lOk, loc_oGrid
        loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

        IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
            loc_lOk = .F.
        ELSE
            loc_lOk = THIS.this_oBusinessObject.Buscar("")
        ENDIF
        IF !loc_lOk AND !USED("cursor_4c_Dados")
            *-- consulta falhou (o erro ja foi exibido): grade vazia, com os titulos
            CREATE CURSOR cursor_4c_Dados (cidchaves C(20), cods C(10), conferido N(1), datas T, ;
                locals C(10), qtds N(5), vends C(10), emps C(3), desvends C(50), dlocals C(20))
        ENDIF

        loc_oGrid.ColumnCount  = 3
        loc_oGrid.RecordSource = "cursor_4c_Dados"
        WITH loc_oGrid
            .Column1.ControlSource = "TTOD(cursor_4c_Dados.datas)"
            .Column2.ControlSource = "cursor_4c_Dados.vends"
            .Column3.ControlSource = "cursor_4c_Dados.cods"
            *-- Init: SetAll DynamicForeColor (contagem encerrada em azul)
            .SetAll("DynamicForeColor", "IIF(NVL(cursor_4c_Dados.conferido, 0) = 1, RGB(0,0,255), RGB(0,0,0))", "Column")
        ENDWITH
        THIS.FormatarGridLista(loc_oGrid)

        SELECT cursor_4c_Dados
        GO TOP
        IF !EMPTY(THIS.this_cLocRegister)
            LOCATE FOR ALLTRIM(cidchaves) == THIS.this_cLocRegister
            IF !FOUND()
                GO TOP
            ENDIF
        ENDIF
        loc_oGrid.Refresh()
        RETURN loc_lOk
    ENDPROC

    *-- pColuna do Init legado; larguras por ULTIMO (regras #35c/#41)
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        WITH par_oGrid
            .FontName = "Tahoma"
            .FontSize = 8
            .Column1.Header1.Caption = "Data"
            .Column2.Header1.Caption = "Vendedor"
            .Column3.Header1.Caption = "C" + CHR(243) + "digo"
            .Column1.Width = 70
            .Column2.Width = 150
            .Column3.Width = 100
        ENDWITH
    ENDPROC

    PROCEDURE AlternarPagina(par_nPagina, par_lManterLista)
        IF VARTYPE(par_nPagina) != "N" OR !BETWEEN(par_nPagina, 1, 2)
            RETURN .F.
        ENDIF
        THIS.pgf_4c_Paginas.ActivePage = par_nPagina
        IF par_nPagina = 1
            THIS.this_cModoAtual = "LISTA"
            IF !par_lManterLista
                THIS.CarregarLista()
            ENDIF
        ELSE
            *-- regra #21: repintar a grade com a pagina ja visivel
            GO TOP IN (THIS.this_oBusinessObject.this_cCursorItens)
            THIS.pgf_4c_Paginas.Page2.grd_4c_Locais.Refresh()
        ENDIF
        RETURN .T.
    ENDPROC

    *-- SetFocus so com o form visivel (o teste automatizado instancia sem Show)
    PROCEDURE Focar(par_oControle)
        IF THIS.Visible AND VARTYPE(par_oControle) = "O" AND par_oControle.Enabled AND par_oControle.Visible
            par_oControle.SetFocus()
        ENDIF
    ENDPROC

    PROCEDURE ChaveDaLista()
        LOCAL loc_cChave
        loc_cChave = ""
        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            loc_cChave = ALLTRIM(NVL(cursor_4c_Dados.cidchaves, ""))
        ENDIF
        RETURN loc_cChave
    ENDPROC

    *==========================================================================
    * GRADE DE LOCALIZACOES (GrdLoc)
    *==========================================================================
    PROCEDURE VincularGradeLocais()
        LOCAL loc_oGrid, loc_cCur, loc_nI
        loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Locais
        loc_cCur  = THIS.this_oBusinessObject.this_cCursorItens
        IF !USED(loc_cCur)
            CREATE CURSOR (loc_cCur) (Locals C(10), Qtde N(10, 0), QtdCtg N(5, 0), ;
                Nivel1s C(2), Nivel2s C(2), Nivel3s C(2), Nivel4s C(3))
        ENDIF
        loc_oGrid.ColumnCount  = 3
        loc_oGrid.RecordSource = loc_cCur
        WITH loc_oGrid
            .Column1.ControlSource = loc_cCur + ".Locals"
            .Column2.ControlSource = loc_cCur + ".QtdCtg"
            .Column3.ControlSource = loc_cCur + ".Qtde"
            .Column1.Header1.Caption = "Localiza" + CHR(231) + CHR(227) + "o"
            .Column2.Header1.Caption = "Qtde."
            .Column3.Header1.Caption = "Estoque"
        ENDWITH
        *-- fontes/alinhamentos do SCX depois do RecordSource (que reconstroi as colunas)
        FOR loc_nI = 1 TO 3
            WITH loc_oGrid.Columns(loc_nI)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .Movable   = .F.
                .Resizable = .F.
                .Header1.FontName  = "Tahoma"
                .Header1.FontSize  = 8
                .Header1.Alignment = 2
                .Text1.BorderStyle = 0
                .Text1.Margin      = 0
                .Text1.ForeColor   = RGB(0, 0, 0)
                .Text1.BackColor   = RGB(255, 255, 255)
            ENDWITH
        ENDFOR
        WITH loc_oGrid
            .ReadOnly = .F.
            *-- When das celulas: Localizacao/Estoque nunca; Qtde. so em INSERIR/ALTERAR
            .Column1.ReadOnly = .T.
            .Column2.ReadOnly = !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            .Column3.ReadOnly = .T.
            .Column1.Width = 110
            .Column2.Width = 60
            *-- fChecaAcesso([SIGCDCNL],[ESTOQUE]): sem acesso a coluna some
            .Column3.Width = IIF(THIS.this_lAcessoEstoque, 70, 0)
        ENDWITH
        GO TOP IN (loc_cCur)
        loc_oGrid.Refresh()
    ENDPROC

    *-- GrdLoc.AfterRowColChange: detalha a localizacao da linha corrente
    PROCEDURE LocaisAfterRowColChange(par_nColIndex)
        LOCAL loc_cCur, loc_cLocal, loc_oBO
        loc_cCur = THIS.this_oBusinessObject.this_cCursorItens
        loc_oBO  = THIS.this_oBusinessObject
        THIS.LimparNiveis()
        IF !USED(loc_cCur) OR EOF(loc_cCur)
            RETURN
        ENDIF
        loc_cLocal = EVALUATE(loc_cCur + ".Locals")
        WITH THIS.pgf_4c_Paginas.Page2
            .txt_4c_Base.Value  = SUBSTR(loc_cLocal, 1, 2)
            .txt_4c_Nvl2.Value  = SUBSTR(loc_cLocal, 3, 2)
            .txt_4c_Nvl3.Value  = SUBSTR(loc_cLocal, 5, 2)
            .txt_4c_Nvl4.Value  = SUBSTR(loc_cLocal, 7, 3)
            .txt_4c_DBase.Value = loc_oBO.DescricaoNivel(1, SUBSTR(loc_cLocal, 1, 2))
            .txt_4c_DNvl2.Value = loc_oBO.DescricaoNivel(2, SUBSTR(loc_cLocal, 3, 2))
            .txt_4c_DNvl3.Value = loc_oBO.DescricaoNivel(3, SUBSTR(loc_cLocal, 5, 2))
            .txt_4c_DNvl4.Value = loc_oBO.DescricaoNivel(4, SUBSTR(loc_cLocal, 7, 3))
        ENDWITH
    ENDPROC

    PROCEDURE LimparNiveis()
        WITH THIS.pgf_4c_Paginas.Page2
            .txt_4c_Base.Value  = ""
            .txt_4c_DBase.Value = ""
            .txt_4c_Nvl2.Value  = ""
            .txt_4c_DNvl2.Value = ""
            .txt_4c_Nvl3.Value  = ""
            .txt_4c_DNvl3.Value = ""
            .txt_4c_Nvl4.Value  = ""
            .txt_4c_DNvl4.Value = ""
        ENDWITH
    ENDPROC

    *-- OptOrdem.Valid: Set Order To Locals/Nivel2s/Nivel3s/Nivel4s
    PROCEDURE OrdemInteractiveChange()
        THIS.this_oBusinessObject.OrdenarItens(THIS.pgf_4c_Paginas.Page2.opt_4c_Ordem.Value)
        THIS.pgf_4c_Paginas.Page2.grd_4c_Locais.Refresh()
    ENDPROC

    *==========================================================================
    * CAMPOS
    *==========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oBO
        loc_oBO = THIS.this_oBusinessObject
        WITH THIS.pgf_4c_Paginas.Page2
            .txt_4c_Codigo.Value = ALLTRIM(loc_oBO.this_cCodigo)
            .txt_4c_Conta.Value  = ALLTRIM(loc_oBO.this_cVends)
            .txt_4c_DConta.Value = ALLTRIM(loc_oBO.this_cDesVends)
            .opt_4c_Ordem.Value  = loc_oBO.this_nQtds
        ENDWITH
        THIS.LimparNiveis()
    ENDPROC

    PROTECTED PROCEDURE FormParaBO()
        WITH THIS.pgf_4c_Paginas.Page2
            THIS.this_oBusinessObject.this_cVends    = ALLTRIM(.txt_4c_Conta.Value)
            THIS.this_oBusinessObject.this_cDesVends = ALLTRIM(.txt_4c_DConta.Value)
            THIS.this_oBusinessObject.this_nQtds     = .opt_4c_Ordem.Value
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarRegras - When de cada controle do legado
    *   getCods/getBase/getNvl*/getD*: When .F.
    *   getConta: INSERIR (o legado tambem lista CONSULTAR, que eh somente
    *             leitura); liberado tambem no PROCURAR, que localiza por ele
    *   getDConta: INSERIR e getConta vazio
    *--------------------------------------------------------------------------
    PROCEDURE AplicarRegras()
        LOCAL loc_cModo, loc_lEdita
        loc_cModo  = THIS.this_cModoAtual
        loc_lEdita = INLIST(loc_cModo, "INCLUIR", "ALTERAR")
        WITH THIS.pgf_4c_Paginas.Page2
            .txt_4c_Codigo.Enabled = .F.
            .txt_4c_Conta.Enabled  = INLIST(loc_cModo, "INCLUIR", "PROCURAR")
            .txt_4c_DConta.Enabled = (loc_cModo = "INCLUIR") AND EMPTY(.txt_4c_Conta.Value)
            .opt_4c_Ordem.Enabled  = loc_lEdita
            .txt_4c_Base.Enabled   = .F.
            .txt_4c_DBase.Enabled  = .F.
            .txt_4c_Nvl2.Enabled   = .F.
            .txt_4c_DNvl2.Enabled  = .F.
            .txt_4c_Nvl3.Enabled   = .F.
            .txt_4c_DNvl3.Enabled  = .F.
            .txt_4c_Nvl4.Enabled   = .F.
            .txt_4c_DNvl4.Enabled  = .F.
            .grd_4c_Locais.Column2.ReadOnly = !loc_lEdita
            .cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = .T.
            .cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled  = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * LOOKUPS (Valid do legado -> LostFocus com guarda, regra #47)
    *==========================================================================
    PROCEDURE ContaLostFocus()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.BuscarVendedor(.F.)
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE DContaLostFocus()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.BuscarVendedor(.T.)
        THIS.this_lEmLookup = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarVendedor - getConta.Valid (par_lPorNome = getDConta.Valid)
    *   vendedores do grupo GrPadVens; achando o exato preenche codigo e nome,
    *   senao abre a busca (fwbuscaint); sem escolha os dois ficam vazios
    *   (o legado le o registro corrente do cursor, que fica no fim)
    *--------------------------------------------------------------------------
    PROCEDURE BuscarVendedor(par_lPorNome)
        LOCAL loc_oPg2, loc_oBusca, loc_cValor, loc_cTabela, loc_oErro
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2
        IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "PROCURAR") OR ;
                (par_lPorNome AND THIS.this_cModoAtual != "INCLUIR")
            RETURN
        ENDIF
        loc_cValor = ALLTRIM(IIF(par_lPorNome, loc_oPg2.txt_4c_DConta.Value, loc_oPg2.txt_4c_Conta.Value))
        IF EMPTY(loc_cValor)
            loc_oPg2.txt_4c_Conta.Value  = ""
            loc_oPg2.txt_4c_DConta.Value = ""
            THIS.AplicarRegras()
            RETURN
        ENDIF
        TRY
            *-- getDConta.Valid usa lcVends = [] no filtro do SigCdAcJ
            loc_cTabela = THIS.this_oBusinessObject.TabelaVendedores(IIF(par_lPorNome, "", loc_cValor), par_lPorNome)
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, loc_cTabela, "cursor_4c_BuscaVend", ;
                IIF(par_lPorNome, "rclis", "iclis"), loc_cValor, "Vendedores")
            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    IF par_lPorNome
                        loc_oBusca.mAddColuna("rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
                        loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo")
                    ELSE
                        loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo")
                        loc_oBusca.mAddColuna("rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
                    ENDIF
                    loc_oBusca.Show()
                ENDIF
                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaVend")
                    loc_oPg2.txt_4c_Conta.Value  = ALLTRIM(cursor_4c_BuscaVend.iclis)
                    loc_oPg2.txt_4c_DConta.Value = ALLTRIM(NVL(cursor_4c_BuscaVend.rclis, ""))
                ELSE
                    loc_oPg2.txt_4c_Conta.Value  = ""
                    loc_oPg2.txt_4c_DConta.Value = ""
                ENDIF
                loc_oBusca.Release()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Vendedores")
        ENDTRY
        IF USED("cursor_4c_BuscaVend")
            USE IN cursor_4c_BuscaVend
        ENDIF
        THIS.AplicarRegras()
    ENDPROC

    *==========================================================================
    * BOTOES DA LISTA (Grupo_op.Click do legado)
    *==========================================================================
    PROCEDURE BtnIncluirClick()
        LOCAL loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2
        THIS.this_cModoAtual = "INCLUIR"
        THIS.this_oBusinessObject.NovaContagem()
        THIS.BOParaForm()
        THIS.this_oBusinessObject.MontarItens(THIS.this_oBusinessObject.this_cCodigo, "INCLUIR", 0, 0)
        THIS.VincularGradeLocais()
        THIS.AplicarRegras()
        THIS.AlternarPagina(2)
        THIS.Focar(loc_oPg2.txt_4c_Conta)
    ENDPROC

    PROCEDURE BtnVisualizarClick()
        THIS.AbrirRegistro("VISUALIZAR")
    ENDPROC

    PROCEDURE BtnAlterarClick()
        THIS.AbrirRegistro("ALTERAR")
    ENDPROC

    PROCEDURE AbrirRegistro(par_cModo)
        LOCAL loc_cChave, loc_oPg2, loc_oBO
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_oBO    = THIS.this_oBusinessObject
        loc_cChave = THIS.ChaveDaLista()
        IF EMPTY(loc_cChave)
            RETURN .F.
        ENDIF
        *-- InList(pcEscolha,'ALTERAR','EXCLUIR') And crSigCdCnl.Conferido = 1
        IF par_cModo = "ALTERAR" AND NVL(cursor_4c_Dados.conferido, 0) = 1
            MsgAviso("Contagem J" + CHR(225) + " Encerrada !!!", "")
            RETURN .F.
        ENDIF
        IF !loc_oBO.CarregarPorCodigo(loc_cChave)
            RETURN .F.
        ENDIF
        IF par_cModo = "ALTERAR"
            loc_oBO.EditarRegistro()
        ENDIF
        THIS.this_cLocRegister = loc_cChave
        THIS.this_cModoAtual   = par_cModo
        THIS.BOParaForm()
        loc_oBO.MontarItens(loc_oBO.this_cCodigo, par_cModo, loc_oBO.this_nConferido, loc_oBO.this_nQtds)
        THIS.VincularGradeLocais()
        THIS.AplicarRegras()
        THIS.AlternarPagina(2)
        IF par_cModo = "ALTERAR"
            THIS.Focar(loc_oPg2.grd_4c_Locais)
        ELSE
            THIS.Focar(loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar)
        ENDIF
        RETURN .T.
    ENDPROC

    PROCEDURE BtnExcluirClick()
        LOCAL loc_cChave
        loc_cChave = THIS.ChaveDaLista()
        IF EMPTY(loc_cChave)
            RETURN .F.
        ENDIF
        IF NVL(cursor_4c_Dados.conferido, 0) = 1
            MsgAviso("Contagem J" + CHR(225) + " Encerrada !!!", "")
            RETURN .F.
        ENDIF
        IF !MsgConfirma("Deseja Realmente Excluir Esses Dados?", ;
                "Confirma" + CHR(231) + CHR(227) + "o de Exclus" + CHR(227) + "o")
            RETURN .F.
        ENDIF
        IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave) AND THIS.this_oBusinessObject.Excluir()
            THIS.this_cLocRegister = ""
        ENDIF
        THIS.CarregarLista()
        RETURN .T.
    ENDPROC

    *-- Procurar do legado (msv_procurar): localiza na Lista pelo vendedor
    PROCEDURE BtnBuscarClick()
        LOCAL loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2
        THIS.this_cModoAtual = "PROCURAR"
        THIS.this_oBusinessObject.NovoRegistro()
        THIS.this_oBusinessObject.this_cCodigo   = ""
        THIS.this_oBusinessObject.this_cVends    = ""
        THIS.this_oBusinessObject.this_cDesVends = ""
        THIS.this_oBusinessObject.this_nQtds     = 0
        THIS.BOParaForm()
        THIS.this_oBusinessObject.MontarItens("", "PROCURAR", 0, 0)
        THIS.VincularGradeLocais()
        THIS.AplicarRegras()
        THIS.AlternarPagina(2)
        THIS.Focar(loc_oPg2.txt_4c_Conta)
    ENDPROC

    PROCEDURE ProcurarRegistro()
        LOCAL loc_cVend, loc_nRec
        loc_cVend = UPPER(ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c_Conta.Value))
        loc_nRec  = 0
        IF !EMPTY(loc_cVend) AND USED("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            LOCATE FOR UPPER(ALLTRIM(vends)) == loc_cVend
            IF FOUND()
                loc_nRec = RECNO()
            ENDIF
        ENDIF
        IF !EMPTY(loc_cVend) AND loc_nRec = 0
            MsgAviso("Registro n" + CHR(227) + "o encontrado", "Procurar")
            RETURN .F.
        ENDIF
        THIS.AlternarPagina(1, .T.)
        IF loc_nRec > 0
            SELECT cursor_4c_Dados
            GO loc_nRec
        ENDIF
        THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
        THIS.Focar(THIS.pgf_4c_Paginas.Page1.grd_4c_Lista)
        RETURN .T.
    ENDPROC

    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * cmdEspelho.Click - estoque por localizacao (SigReCn2.frx, impressora)
    *--------------------------------------------------------------------------
    PROCEDURE BtnEspelhoClick()
        LOCAL loc_cFrx, loc_nSel, loc_oErro
        loc_nSel = SELECT()
        loc_cFrx = gc_4c_CaminhoReports + "SigReCn2.frx"
        IF THIS.this_oBusinessObject.MontarEspelho("csTmpCdCnI")
            IF FILE(loc_cFrx)
                TRY
                    SELECT csTmpCdCnI
                    REPORT FORM (loc_cFrx) TO PRINTER PROMPT NOCONSOLE
                CATCH TO loc_oErro
                    MsgErro(loc_oErro.Message, "Espelho")
                ENDTRY
            ELSE
                *-- o layout SigReCn2.frx do legado nao veio no acervo
                MsgAviso("Layout do relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado:" + CHR(13) + loc_cFrx, "Espelho")
            ENDIF
        ENDIF
        IF USED("csTmpCdCnI")
            USE IN csTmpCdCnI
        ENDIF
        SELECT (loc_nSel)
    ENDPROC

    *-- Fecha.Click: encerra a contagem (Conferido = 1)
    PROCEDURE BtnFecharContagemClick()
        THIS.MarcarContagem(1)
    ENDPROC

    *-- Abre.Click: reabre a contagem (Conferido = 0)
    PROCEDURE BtnAbrirContagemClick()
        THIS.MarcarContagem(0)
    ENDPROC

    PROCEDURE MarcarContagem(par_nConferido)
        LOCAL loc_cChave
        loc_cChave = THIS.ChaveDaLista()
        IF EMPTY(loc_cChave)
            RETURN .F.
        ENDIF
        IF par_nConferido = 1 AND NVL(cursor_4c_Dados.conferido, 0) = 1
            MsgAviso("Contagem J" + CHR(225) + " Encerrada !!!", "")
            RETURN .F.
        ENDIF
        IF par_nConferido = 0 AND NVL(cursor_4c_Dados.conferido, 0) = 0
            MsgAviso("Contagem N" + CHR(227) + "o est" + CHR(225) + " Encerrada !!!", "")
            RETURN .F.
        ENDIF
        IF MsgConfirma(IIF(par_nConferido = 1, ;
                "Este Contagem ser" + CHR(225) + " Finalizada, Deseja encerrar a Contagem ???", ;
                "Este Contagem ser" + CHR(225) + " Aberta Novamente, Deseja Continuar a Contagem ???"), ;
                "ATEN" + CHR(199) + CHR(195) + "O !!!")
            IF THIS.this_oBusinessObject.MarcarConferido(loc_cChave, par_nConferido)
                THIS.this_cLocRegister = loc_cChave
                THIS.CarregarLista()
            ENDIF
        ENDIF
        THIS.Focar(THIS.pgf_4c_Paginas.Page1.grd_4c_Lista)
        RETURN .T.
    ENDPROC

    *==========================================================================
    * CONFIRMAR - Grupo_Salva.Salva.Click do legado
    *==========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_oPg2, loc_oBO

        DO CASE
            CASE THIS.this_cModoAtual = "PROCURAR"
                RETURN THIS.ProcurarRegistro()
            CASE THIS.this_cModoAtual = "VISUALIZAR"
                RETURN THIS.AlternarPagina(1, .T.)
        ENDCASE

        loc_oPg2 = THIS.pgf_4c_Paginas.Page2
        loc_oBO  = THIS.this_oBusinessObject
        IF EMPTY(loc_oPg2.txt_4c_Conta.Value)
            MsgAviso("Vendedor Inv" + CHR(225) + "lido!!!", "Aten" + CHR(231) + CHR(227) + "o!!!")
            THIS.Focar(loc_oPg2.txt_4c_Conta)
            RETURN .F.
        ENDIF
        THIS.FormParaBO()
        IF loc_oBO.Salvar()
            THIS.this_cLocRegister = ALLTRIM(loc_oBO.this_cCidChaves)
            THIS.AlternarPagina(1)
        ENDIF
        RETURN .T.
    ENDPROC

    PROCEDURE BtnCancelarClick()
        THIS.this_oBusinessObject.CancelarEdicao()
        THIS.AlternarPagina(1)
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_nI
        FOR loc_nI = 1 TO 4
            IF USED("csNivel" + STR(loc_nI, 1))
                USE IN ("csNivel" + STR(loc_nI, 1))
            ENDIF
        ENDFOR
        IF USED("csSigCdCnI")
            USE IN csSigCdCnI
        ENDIF
        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF
        THIS.this_oBusinessObject = .NULL.
        DODEFAULT()
    ENDPROC

ENDDEFINE
