*==============================================================================
* FormLpr.prg - Listas de Precificacao
* Migrado de: SIGCDLPR.SCX
* Tabelas: SigCdLpc (cabecalho), SigCdLpi (itens da lista)
* Herda de: FormBase
*
* Uso: CREATEOBJECT("FormLpr")             && modo venda (padrao)
*      CREATEOBJECT("FormLpr", .T.)        && modo compra
*      CREATEOBJECT("FormLpr", .F., nome)  && venda com nome customizado
*==============================================================================

DEFINE CLASS FormLpr AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY)
    Height          = 600
    Width           = 1000
    Caption         = "Listas de Precificacao"
    AutoCenter      = .T.
    ShowWindow      = 1
    WindowType      = 1
    ControlBox      = .F.
    TitleBar        = 0
    Themes          = .F.
    BorderStyle     = 2
    FontName        = "Tahoma"
    FontSize        = 8

    *-- Propriedades de navegacao
    this_oBusinessObject    = .NULL.
    this_cModoAtual         = "LISTA"

    *-- Propriedades especificas do SigCdLpr (mapeadas do ThisForm original)
    this_cCompVenda         = " "    && "C"=compra, " "=venda
    this_cPcEscolha         = ""     && INSERIR/ALTERAR/PROCURAR/EXCLUIR
    this_lBusca             = .F.    && flag modo busca ativo
    this_cAntCPro           = ""     && anti-bounce: ultimo cpros validado na grade
    this_cAntDPro           = ""     && anti-bounce: ultimo dpros validado na grade
    this_cAntLPreco         = ""     && anti-bounce: ultimo lpreco validado
    this_nOldCasas          = 0      && backup de SET DECIMALS antes do form
    this_lPlCancelar        = .F.    && flag: usuario cancelou operacao
    this_lUpdateok          = .T.    && flag: ultima operacao Update foi bem-sucedida
    this_cNomeFrm           = ""     && identidade do form para DO FORM ... WITH
    this_cLprecosAtual      = ""     && lpreco selecionado na lista (para detalhe)
    *-- Guarda de reentrancia dos lookups abertos de LostFocus (regra #37, Erro195)
    this_lEmLookup = .F.
    *-- Nome exigido por FormSigPrSlp.CmdAdicionarClick (PEMSTATUS no form pai)
    CompVenda = " "

    *==========================================================================
    * Init - Inicializa o formulario
    * par_lCompra: .T. = modo compra, .F. ou omitido = modo venda
    * par_cNomeFrm: nome alternativo do form (usado em DO FORM ... WITH ThisForm)
    *==========================================================================
    PROCEDURE Init(par_lCompra, par_cNomeFrm)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            *-- Definir modo compra vs venda ANTES do DODEFAULT()
            IF VARTYPE(par_lCompra) = "L" AND par_lCompra
                THIS.this_cCompVenda = "C"
            ELSE
                THIS.this_cCompVenda = " "
            ENDIF

            THIS.CompVenda = THIS.this_cCompVenda

            *-- Registrar nome customizado (para formularios abertos com DO FORM ... WITH)
            IF VARTYPE(par_cNomeFrm) = "C" AND !EMPTY(par_cNomeFrm)
                THIS.this_cNomeFrm = par_cNomeFrm
            ELSE
                THIS.this_cNomeFrm = "FormLpr"
            ENDIF

            *-- FormBase.Init() chama InicializarForm() internamente
            loc_lResultado = DODEFAULT()

        CATCH TO loException
            MsgErro("Erro: " + loException.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loException.LineNo), "FormLpr.Init")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * InicializarForm - Configura estrutura completa (chamado pelo FormBase.Init)
    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            *-- Caption com acentos (regra CLAUDE.md #4 - usar CHR())
            THIS.Caption = "Listas de Precifica" + CHR(231) + CHR(227) + "o"     && SCX: mesmo titulo em venda e compra

            *-- Criar Business Object
            THIS.this_oBusinessObject = CREATEOBJECT("LprBO")

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject.this_cCompVenda = THIS.this_cCompVenda

                *-- Legado (Init): so troca os decimais se SigCdPam.ncasas estiver preenchido
                THIS.this_nOldCasas = 0
                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    IF THIS.this_oBusinessObject.CarregarParametros() AND ;
                       !EMPTY(THIS.this_oBusinessObject.this_nCasas)
                        THIS.this_nOldCasas = SET("Decimals")
                        SET DECIMALS TO THIS.this_oBusinessObject.this_nCasas
                    ENDIF
                ENDIF

                THIS.ConfigurarPageFrame()

                THIS.ConfigurarPaginaLista()
                THIS.ConfigurarPaginaDados()

                *-- Carregar dados apenas se nao estiver validando UI (sem conexao SQL)
                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                THIS.pgf_4c_Paginas.Page1.cmd_4c_Atualizar.Enabled = ;
                    fChecaAcesso(ALLTRIM(UPPER(THIS.this_cNomeFrm)), "PRECOS")

                THIS.pgf_4c_Paginas.Visible    = .T.
                THIS.AjustarFonteOpcoes()
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual           = "LISTA"
                THIS.this_cPcEscolha           = ""

                loc_lSucesso = .T.

            ELSE
                MsgErro("Erro ao criar LprBO" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                        "Inicializa" + CHR(231) + CHR(227) + "o")
            ENDIF

        CATCH TO loException
            MsgErro("Erro: " + loException.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loException.LineNo), "FormLpr.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ConfigurarPageFrame - Cria PageFrame com Page1=Lista e Page2=Dados
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        TRY
            THIS.AddObject("pgf_4c_Paginas", "PageFrame")
            WITH THIS.pgf_4c_Paginas
                .PageCount     = 2
                .Top           = -29
                .Left          = 0
                .Width         = THIS.Width
                .Height        = THIS.Height + 29
                .Tabs          = .F.
                .Visible       = .T.
                .Page1.Caption = "Lista"
                .Page2.Caption = "Dados"
                .Page1.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
                .Page2.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
            ENDWITH
        CATCH TO loException
            MsgErro("Erro: " + loException.Message, "FormLpr.ConfigurarPageFrame")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ConfigurarPaginaLista - Page1: Grid + botoes CRUD completo
    * Cabecalho, 5 botoes CRUD, Encerrar, filtros, Atualizar, Imprimir,
    * painel ImpLista (oculto) e grd_4c_Lista
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina, loc_oCnt, loc_oGrid
        TRY
            loc_oPagina = THIS.pgf_4c_Paginas.Page1
            loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *----------------------------------------------------------------------
            * Cabecalho cinza superior (cntSombra do legado)
            * Top=31 = 2 (original) + 29 (compensacao PageFrame.Top=-29)
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
            WITH loc_oPagina.cnt_4c_Cabecalho
                .Top         = 31
                .Left        = 0
                .Width       = THIS.Width
                .Height      = 80
                .BackColor   = RGB(100, 100, 100)
                .BorderWidth = 0
                .Visible     = .T.

                .AddObject("lbl_4c_Sombra", "Label")
                WITH .lbl_4c_Sombra
                    .Caption   = THIS.Caption
                    .Top       = 15
                    .Left      = 12
                    .Width     = THIS.Width
                    .Height    = 40
                    .AutoSize  = .F.
                    .FontName  = "Tahoma"
                    .FontSize  = 16
                    .FontBold  = .T.
                    .ForeColor = RGB(0, 0, 0)
                    .BackStyle = 0
                    .Visible   = .T.
                ENDWITH

                .AddObject("lbl_4c_Titulo", "Label")
                WITH .lbl_4c_Titulo
                    .Caption   = THIS.Caption
                    .Top       = 18
                    .Left      = 10
                    .Width     = THIS.Width
                    .Height    = 46
                    .AutoSize  = .F.
                    .FontName  = "Tahoma"
                    .FontSize  = 16
                    .FontBold  = .T.
                    .ForeColor = RGB(255, 255, 255)
                    .BackStyle = 0
                    .Visible   = .T.
                ENDWITH
            ENDWITH

            *----------------------------------------------------------------------
            * Container botoes CRUD (lado direito - Grupo_Op do legado)
            * 5 botoes: Incluir(5), Visualizar(80), Alterar(155), Excluir(230), Buscar(305)
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
            loc_oCnt = loc_oPagina.cnt_4c_Botoes
            WITH loc_oCnt
                .Top         = 29
                .Left        = 542
                .Width       = 390
                .Height      = 85
                .BackStyle   = 0
                .BorderWidth = 0
                .Visible     = .T.

                .AddObject("cmd_4c_Incluir", "CommandButton")
                WITH .cmd_4c_Incluir
                    .Caption         = "Incluir"
                    .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
                    .PicturePosition = 13
                    .Top             = 5
                    .Left = 5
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
                    .MousePointer    = 15
                    .WordWrap        = .T.
                    .AutoSize        = .F.
                    .Visible         = .T.
                ENDWITH

                .AddObject("cmd_4c_Visualizar", "CommandButton")
                WITH .cmd_4c_Visualizar
                    .Caption         = "Visualizar"
                    .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
                    .PicturePosition = 13
                    .Top             = 5
                    .Left = 80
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
                    .MousePointer    = 15
                    .WordWrap        = .T.
                    .AutoSize        = .F.
                    .Visible         = .T.
                ENDWITH

                .AddObject("cmd_4c_Alterar", "CommandButton")
                WITH .cmd_4c_Alterar
                    .Caption         = "Alterar"
                    .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
                    .PicturePosition = 13
                    .Top             = 5
                    .Left = 155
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
                    .MousePointer    = 15
                    .WordWrap        = .T.
                    .AutoSize        = .F.
                    .Visible         = .T.
                ENDWITH

                .AddObject("cmd_4c_Excluir", "CommandButton")
                WITH .cmd_4c_Excluir
                    .Caption         = "Excluir"
                    .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
                    .PicturePosition = 13
                    .Top             = 5
                    .Left = 230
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
                    .MousePointer    = 15
                    .WordWrap        = .T.
                    .AutoSize        = .F.
                    .Visible         = .T.
                ENDWITH

                .AddObject("cmd_4c_Buscar", "CommandButton")
                WITH .cmd_4c_Buscar
                    .Caption         = "Buscar"
                    .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
                    .PicturePosition = 13
                    .Top             = 5
                    .Left = 305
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
                    .MousePointer    = 15
                    .WordWrap        = .T.
                    .AutoSize        = .F.
                    .Visible         = .T.
                ENDWITH
            ENDWITH

            *----------------------------------------------------------------------
            * Container Saida (padrao canonico - CLAUDE.md regra #10)
            * Left=917, Width=90, cmd_4c_Encerrar (Width=75, Height=75)
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("cnt_4c_Saida", "Container")
            WITH loc_oPagina.cnt_4c_Saida
                .Top         = 29
                .Left        = 917
                .Width       = 90
                .Height      = 85
                .BackStyle   = 0
                .BorderWidth = 0
                .Visible     = .T.

                .AddObject("cmd_4c_Encerrar", "CommandButton")
                WITH .cmd_4c_Encerrar
                    .Caption         = "Encerrar"
                    .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
                    .PicturePosition = 13
                    .Top             = 5
                    .Left = 5
                    .Width           = 75
                    .Height          = 75
                    .FontName        = "Tahoma"
                    .FontSize        = 8
                    .FontBold        = .T.
                    .FontItalic      = .T.
                    .ForeColor       = RGB(90, 90, 90)
                    .BackColor       = RGB(255, 255, 255)
                    .SpecialEffect   = 0
                    .MousePointer    = 15
                    .WordWrap        = .T.
                    .AutoSize        = .F.
                    .Visible         = .T.
                ENDWITH
            ENDWITH

            *----------------------------------------------------------------------
            * Container filtros (cntFiltros do legado): moldura em volta do
            * Optiongroup1 e dos botoes Atualizar/Imprimir. Top = 84 + 29.
            * 1=A Vencer, 2=Vencidas, 3=Geral (Value = 3 no SCX)
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("cnt_4c_Filtros", "Container")
            WITH loc_oPagina.cnt_4c_Filtros
                .Top         = 113
                .Left        = 32
                .Width       = 408
                .Height      = 86
                .BackStyle   = 0
                .BorderWidth = 1
                .BorderColor = RGB(90, 90, 90)
                .Visible     = .T.

                .AddObject("opt_4c_Vencimento", "OptionGroup")
                WITH .opt_4c_Vencimento
                    .ButtonCount = 3
                    .BorderStyle = 0
                    .Top         = 4
                    .Left        = 6
                    .Width       = 227
                    .Height      = 25
                    .BackStyle   = 0
                    .Value       = 3
                    .Visible     = .T.
                    WITH .Buttons(1)
                        .Caption   = "A Vencer"
                        .Left      = 5
                        .Top       = 5
                        .FontName  = "Tahoma"
                        .FontSize  = 8
                        .FontBold  = .T.
                        .BackStyle = 0
                        .AutoSize  = .T.
                        .ForeColor = RGB(90, 90, 90)
                    ENDWITH
                    WITH .Buttons(2)
                        .Caption   = "Vencidas"
                        .Left      = 90
                        .Top       = 5
                        .FontName  = "Tahoma"
                        .FontSize  = 8
                        .FontBold  = .T.
                        .BackStyle = 0
                        .AutoSize  = .T.
                        .ForeColor = RGB(90, 90, 90)
                    ENDWITH
                    WITH .Buttons(3)
                        .Caption   = "Geral"
                        .Left      = 174
                        .Top       = 5
                        .FontName  = "Tahoma"
                        .FontSize  = 8
                        .FontBold  = .T.
                        .BackStyle = 0
                        .AutoSize  = .T.
                        .ForeColor = RGB(90, 90, 90)
                    ENDWITH
                ENDWITH
            ENDWITH

            *----------------------------------------------------------------------
            * Botao Atualizar (bnt_Atualiza do legado)
            * Publica lista no sistema (flags=1). Top=119 = 90+29, Left=287
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("cmd_4c_Atualizar", "CommandButton")
            WITH loc_oPagina.cmd_4c_Atualizar
                .Caption         = "Atualizar"
                .Picture         = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
                .PicturePosition = 13
                .Top             = 119
                .Left            = 287
                .Width           = 75
                .Height          = 75
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .F.
                .SpecialEffect   = 0
                .MousePointer    = 15
                .WordWrap        = .T.
                .AutoSize        = .F.
                .Visible         = .T.
            ENDWITH

            *----------------------------------------------------------------------
            * Botao Imprimir standalone (imprimir do legado)
            * Abre painel ImpLista. Top=119 = 90+29, Left=362
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("cmd_4c_ImprimirLista", "CommandButton")
            WITH loc_oPagina.cmd_4c_ImprimirLista
                .Caption         = "Imprimir"
                .Picture         = gc_4c_CaminhoIcones + "geral_impressora_normal_60.jpg"
                .PicturePosition = 13
                .Top             = 119
                .Left            = 362
                .Width           = 75
                .Height          = 75
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .F.
                .SpecialEffect   = 0
                .MousePointer    = 15
                .WordWrap        = .T.
                .AutoSize        = .F.
                .Visible         = .T.
            ENDWITH

            *----------------------------------------------------------------------
            * Container painel impressao (ImpLista do legado) - inicial oculto
            * Top=273 = 244 (original) + 29. Aparece sobre o grid ao clicar Imprimir.
            * TornarControlesVisiveis pula este container mas processa seus filhos.
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("cnt_4c_ImpLista", "Container")
            WITH loc_oPagina.cnt_4c_ImpLista
                .Top         = 273
                .Left        = 211
                .Width       = 577
                .Height      = 129
                .BackStyle   = 1
                .BackColor   = RGB(255, 255, 255)
                .BorderWidth = 1
                .Visible     = .F.

                .AddObject("lbl_4c_TituloImp", "Label")
                WITH .lbl_4c_TituloImp
                    .Caption   = "Impress" + CHR(227) + "o de Listas"
                    .Top       = 9
                    .Left      = 25
                    .Width     = 203
                    .Height    = 26
                    .AutoSize  = .F.
                    .FontName  = "Tahoma"
                    .FontSize  = 15
                    .FontBold  = .T.
                    .ForeColor = RGB(90, 90, 90)
                    .BackStyle = 0
                    .Visible   = .T.
                ENDWITH

                .AddObject("lbl_4c_TipoImpLabel", "Label")
                WITH .lbl_4c_TipoImpLabel
                    .Caption   = "Tipo :"
                    .Top       = 45
                    .Left      = 30
                    .Width     = 29
                    .Height    = 15
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .ForeColor = RGB(90, 90, 90)
                    .BackStyle = 0
                    .Visible   = .T.
                ENDWITH

                .AddObject("opt_4c_TipoImp", "OptionGroup")
                WITH .opt_4c_TipoImp
                    .ButtonCount = 4
                    .BorderStyle = 0
                    .Top         = 41
                    .Left        = 57
                    .Width       = 214
                    .Height      = 51
                    .BackStyle   = 0
                    .Value       = 1
                    .Visible     = .T.
                    WITH .Buttons(1)
                        .Caption   = "Normal"
                        .Left      = 5
                        .Top       = 6
                        .FontName  = "Tahoma"
                        .FontSize  = 8
                        .BackStyle = 0
                        .AutoSize  = .T.
                        .ForeColor = RGB(90, 90, 90)
                    ENDWITH
                    WITH .Buttons(2)
                        .Caption   = "Por Embalagem"
                        .Left      = 5
                        .Top       = 25
                        .FontName  = "Tahoma"
                        .FontSize  = 8
                        .BackStyle = 0
                        .AutoSize  = .T.
                        .ForeColor = RGB(90, 90, 90)
                    ENDWITH
                    WITH .Buttons(3)
                        .Caption   = CHR(205) + "ndice"
                        .Left      = 134
                        .Top       = 6
                        .Width     = 61
                        .FontName  = "Tahoma"
                        .FontSize  = 8
                        .BackStyle = 0
                        .ForeColor = RGB(90, 90, 90)
                    ENDWITH
                    WITH .Buttons(4)
                        .Caption   = "Linha"
                        .Left      = 134
                        .Top       = 25
                        .Width     = 61
                        .FontName  = "Tahoma"
                        .FontSize  = 8
                        .BackStyle = 0
                        .ForeColor = RGB(90, 90, 90)
                    ENDWITH
                ENDWITH

                .AddObject("lbl_4c_FotoLabel", "Label")
                WITH .lbl_4c_FotoLabel
                    .Caption   = "Imagem :"
                    .Top       = 88
                    .Left      = 13
                    .Width     = 47
                    .Height    = 15
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .ForeColor = RGB(90, 90, 90)
                    .BackStyle = 0
                    .Visible   = .T.
                ENDWITH

                .AddObject("opt_4c_FotoImp", "OptionGroup")
                WITH .opt_4c_FotoImp
                    .ButtonCount = 2
                    .BorderStyle = 0
                    .Top         = 84
                    .Left        = 57
                    .Width       = 97
                    .Height      = 25
                    .BackStyle   = 0
                    .Value       = 2
                    .Visible     = .T.
                    WITH .Buttons(1)
                        .Caption   = "Sim"
                        .Left      = 5
                        .Top       = 5
                        .FontName  = "Tahoma"
                        .FontSize  = 8
                        .BackStyle = 0
                        .AutoSize  = .T.
                        .ForeColor = RGB(90, 90, 90)
                    ENDWITH
                    WITH .Buttons(2)
                        .Caption   = "N" + CHR(227) + "o"
                        .Left      = 51
                        .Top       = 5
                        .FontName  = "Tahoma"
                        .FontSize  = 8
                        .BackStyle = 0
                        .AutoSize  = .T.
                        .ForeColor = RGB(90, 90, 90)
                    ENDWITH
                ENDWITH

                .AddObject("cmd_4c_ImpExcel", "CommandButton")
                .AddObject("cmd_4c_ImpVideo", "CommandButton")
                .AddObject("cmd_4c_ImpImpressora", "CommandButton")
                .AddObject("cmd_4c_ImpFechar", "CommandButton")
                THIS.ConfigurarBotaoImp(.cmd_4c_ImpExcel, "\<Excel", "relatorio_excel_26.jpg", 422)
                THIS.ConfigurarBotaoImp(.cmd_4c_ImpVideo, "\<V" + CHR(237) + "deo", "relatorio_video_26.jpg", 347)
                THIS.ConfigurarBotaoImp(.cmd_4c_ImpImpressora, "\<Impressora", "relatorio_impressora_26.jpg", 272)
                *-- cmd_grupo do legado: group Left=493/Top=-2 + Command1 Left=5/Top=5
                THIS.ConfigurarBotaoImp(.cmd_4c_ImpFechar, "Encerrar", "relatorio_sair_60.jpg", 498)
            ENDWITH

            *----------------------------------------------------------------------
            * Grid principal (Grade do legado - mostra CrSigCdLpc)
            * Top=200: abaixo dos botoes Atualizar/Imprimir (top=119, height=75 -> ate 194)
            * Width=910: nao sobrepoe cnt_4c_Saida (left=917)
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("grd_4c_Lista", "Grid")
            loc_oGrid = loc_oPagina.grd_4c_Lista
            loc_oGrid.Top               = 204
            loc_oGrid.Left              = 31
            loc_oGrid.Width             = 937
            loc_oGrid.Height            = 422
            loc_oGrid.FontName          = "Verdana"
            loc_oGrid.FontSize          = 8
            loc_oGrid.ForeColor         = RGB(90, 90, 90)
            loc_oGrid.BackColor         = RGB(255, 255, 255)
            loc_oGrid.GridLineColor     = RGB(238, 238, 238)
            loc_oGrid.HighlightBackColor = RGB(255, 255, 255)
            loc_oGrid.HighlightForeColor = RGB(15, 41, 104)
            loc_oGrid.HighlightStyle    = 2
            loc_oGrid.DeleteMark        = .F.
            loc_oGrid.RecordMark        = .F.
            loc_oGrid.RowHeight         = 18
            loc_oGrid.ScrollBars        = 2
            loc_oGrid.ReadOnly          = .T.
            loc_oGrid.GridLines         = 3
            loc_oGrid.Visible           = .T.
            *-- Colunas, cabecalhos e larguras: CarregarLista (pColuna do legado, regra #35)
            loc_oGrid.ColumnCount       = IIF(THIS.this_cCompVenda = "C", 6, 4)

            *----------------------------------------------------------------------
            * BINDEVENTs dos botoes (todos os handlers devem ser PUBLIC)
            *----------------------------------------------------------------------
            BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir,    "Click", THIS, "BtnIncluirClick")
            BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
            BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar,    "Click", THIS, "BtnAlterarClick")
            BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir,    "Click", THIS, "BtnExcluirClick")
            BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar,     "Click", THIS, "BtnBuscarClick")
            BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar,    "Click", THIS, "BtnEncerrarClick")
            BINDEVENT(loc_oPagina.cmd_4c_Atualizar,                "Click", THIS, "BtnAtualizarClick")
            BINDEVENT(loc_oPagina.cmd_4c_ImprimirLista,            "Click", THIS, "BtnImprimirListaClick")
            BINDEVENT(loc_oPagina.cnt_4c_Filtros.opt_4c_Vencimento, "InteractiveChange", THIS, "FiltroVencimentoChanged")
            BINDEVENT(loc_oPagina.cnt_4c_ImpLista.cmd_4c_ImpVideo,      "Click", THIS, "BtnImpVideoClick")
            BINDEVENT(loc_oPagina.cnt_4c_ImpLista.cmd_4c_ImpImpressora, "Click", THIS, "BtnImpImpressoraClick")
            BINDEVENT(loc_oPagina.cnt_4c_ImpLista.cmd_4c_ImpExcel,      "Click", THIS, "BtnImpExcelClick")
            BINDEVENT(loc_oPagina.cnt_4c_ImpLista.cmd_4c_ImpFechar,     "Click", THIS, "BtnImpFecharClick")

            THIS.TornarControlesVisiveis(loc_oPagina)

        CATCH TO loException
            MsgErro("Erro: " + loException.Message, "FormLpr.ConfigurarPaginaLista")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ConfigurarPaginaDados - Page2: campos do cabecalho SigCdLpc (Fase 5)
    * Campos: Empresa, Codigo, Lpreco, Fpg, area de busca na grade, botoes
    * Fase 6 adiciona: Grade/GradeC (itens SigCdLpi) e controles ocultos
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina, loc_oCnt
        TRY
            loc_oPagina = THIS.pgf_4c_Paginas.Page2
            loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"



            *----------------------------------------------------------------------
            * Container botoes acao do cabecalho (Grupo_Salva do legado)
            * Top=26=-3+29, Left=843, Width=160, Height=85
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
            loc_oCnt = loc_oPagina.cnt_4c_BotoesAcao
            WITH loc_oCnt
                .Top         = 26
                .Left        = 843
                .Width       = 160
                .Height      = 85
                .BackStyle   = 0
                .BorderWidth = 0
                .Visible     = .T.

                .AddObject("cmd_4c_Confirmar", "CommandButton")
                WITH .cmd_4c_Confirmar
                    .Caption         = "Confirmar"
                    .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
                    .PicturePosition = 13
                    .Top             = 5
                    .Left            = 5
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
                    .MousePointer    = 15
                    .WordWrap        = .T.
                    .AutoSize        = .F.
                    .Visible         = .T.
                ENDWITH

                .AddObject("cmd_4c_Cancelar", "CommandButton")
                WITH .cmd_4c_Cancelar
                    .Caption         = "Cancelar"
                    .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
                    .PicturePosition = 13
                    .Top             = 5
                    .Left            = 80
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
                    .MousePointer    = 15
                    .WordWrap        = .T.
                    .AutoSize        = .F.
                    .Visible         = .T.
                ENDWITH
            ENDWITH

            *----------------------------------------------------------------------
            * Shape1 - retangulo de agrupamento lado direito (Shape1 do legado)
            * top=8+29=37, left=723, width=91, height=110
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("shp_4c_Shape1", "Shape")
            WITH loc_oPagina.shp_4c_Shape1
                .Top         = 37
                .Left        = 723
                .Width       = 91
                .Height      = 110
                .BorderStyle = 0     && D:1650 - o Shape1 do legado nao tem borda
                .BorderColor = RGB(90, 90, 90)
                .BackStyle   = 0
                .Visible     = .T.
            ENDWITH

            *----------------------------------------------------------------------
            * Say4 "Empresa :" + txt_4c_Emps (getEmps do legado)
            * Say4: top=16+29=45, left=56, width=50, height=15
            * txt_4c_Emps: top=12+29=41, left=108, width=35, height=23
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("lbl_4c_Say4", "Label")
            WITH loc_oPagina.lbl_4c_Say4
                .Caption   = "Empresa :"
                .Top       = 45
                .Left      = 56
                .Width     = 50
                .Height    = 15
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            loc_oPagina.AddObject("txt_4c_Emps", "TextBox")
            WITH loc_oPagina.txt_4c_Emps
                .Value     = ""
                .Top       = 41
                .Left      = 108
                .Width     = 35
                .Height    = 23
                .FontName  = "Tahoma"
                .FontSize  = 8
                .MaxLength = 3
                .Visible   = .T.
            ENDWITH

            *----------------------------------------------------------------------
            * Say3 "Codigo :" + txt_4c_Codigo (Get_codigo do legado - somente leitura)
            * Say3: top=42+29=71, left=64, width=42, height=15
            * txt_4c_Codigo: top=38+29=67, left=108, width=94, height=23
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("lbl_4c_Say3", "Label")
            WITH loc_oPagina.lbl_4c_Say3
                .Caption   = "C" + CHR(243) + "digo :"
                .Top       = 71
                .Left      = 64
                .Width     = 42
                .Height    = 15
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            loc_oPagina.AddObject("txt_4c_Codigo", "TextBox")
            WITH loc_oPagina.txt_4c_Codigo
                .Value     = ""
                .InputMask = "999999"
                .Top       = 67
                .Left      = 108
                .Width     = 94
                .Height    = 23
                .FontName  = "Tahoma"
                .FontSize  = 8
                .MaxLength = 6
                .ReadOnly  = .T.
                .Visible   = .T.
            ENDWITH

            *----------------------------------------------------------------------
            * txt_4c_Lpreco (Get_lpreco do legado) - codigo da lista de precos
            * top=38+29=67, left=205, width=290, height=23
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("txt_4c_Lpreco", "TextBox")
            WITH loc_oPagina.txt_4c_Lpreco
                .Value     = ""
                .Format = "K!"
                .Top       = 67
                .Left      = 205
                .Width     = 290
                .Height    = 23
                .FontName  = "Tahoma"
                .FontSize  = 8
                .MaxLength = 30
                .Visible   = .T.
            ENDWITH

            *----------------------------------------------------------------------
            * Say12 "Cond. Pagto :" + txt_4c_Fpg (Get_fpg do legado)
            * Say12: top=68+29=97, left=37, width=69, height=15
            * txt_4c_Fpg: top=65+29=94, left=108, width=94, height=23
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("lbl_4c_Say12", "Label")
            WITH loc_oPagina.lbl_4c_Say12
                .Caption   = "Cond. Pagto :"
                .Top       = 97
                .Left      = 37
                .Width     = 69
                .Height    = 15
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            loc_oPagina.AddObject("txt_4c_Fpg", "TextBox")
            WITH loc_oPagina.txt_4c_Fpg
                .Value     = ""
                .Top       = 94
                .Left      = 108
                .Width     = 94
                .Height    = 23
                .FontName  = "Tahoma"
                .FontSize  = 8
                .MaxLength = 12
                .Visible   = .T.
            ENDWITH

            *----------------------------------------------------------------------
            * Shape2 - linha separadora horizontal (top=145+29=174, left=9, width=980)
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("shp_4c_Shape2", "Shape")
            WITH loc_oPagina.shp_4c_Shape2
                .Top         = 174
                .Left        = 9
                .Width       = 980
                .Height      = 1
                .BorderStyle = 1
                .BorderColor = RGB(90, 90, 90)
                .BackStyle   = 0
                .Visible     = .T.
            ENDWITH

            *----------------------------------------------------------------------
            * Area de busca na grade (abaixo da linha separadora):
            * lbl_4c_LblProcura: top=158+29=187, left=56, width=55, height=13
            * txt_4c_Txtcpros:   top=154+29=183, left=108, width=119, height=22
            * txt_4c_Txtdpros:   top=154+29=183, left=230, width=342, height=22
            * cmd_4c_Busca:      top=149+29=178, left=576, width=36,  height=33
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("lbl_4c_LblProcura", "Label")
            WITH loc_oPagina.lbl_4c_LblProcura
                .Caption   = "Busca :"
                .Top       = 187
                .Left      = 56
                .Width     = 55
                .Height    = 13
                .FontName  = "Tahoma"
                .FontBold  = .T.
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            loc_oPagina.AddObject("txt_4c_Txtcpros", "TextBox")
            WITH loc_oPagina.txt_4c_Txtcpros
                .Value     = ""
                .Format = "!K"
                .Top       = 183
                .Left      = 108
                .Width     = 119
                .Height    = 22
                .FontName  = "Tahoma"
                .FontBold  = .T.
                .FontSize  = 8
                .MaxLength = 14
                .Visible   = .T.
            ENDWITH

            loc_oPagina.AddObject("txt_4c_Txtdpros", "TextBox")
            WITH loc_oPagina.txt_4c_Txtdpros
                .Value     = ""
                .Format = "!K"
                .Top       = 183
                .Left      = 230
                .Width     = 342
                .Height    = 22
                .FontName  = "Tahoma"
                .FontBold  = .T.
                .FontSize  = 8
                .MaxLength = 40
                .Visible   = .T.
            ENDWITH

            loc_oPagina.AddObject("cmd_4c_Busca", "CommandButton")
            WITH loc_oPagina.cmd_4c_Busca
                .Caption         = ""
                .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_26.jpg"
                .PicturePosition = 0
                .Top             = 178
                .Left            = 576
                .Width           = 36
                .Height          = 33
                .FontName        = "Verdana"
                .BackColor       = RGB(255, 255, 255)
                .FontSize        = 8
                .Themes          = .F.
                .SpecialEffect   = 0
                .MousePointer    = 15
                .Visible         = .T.
            ENDWITH

            *----------------------------------------------------------------------
            * BINDEVENTs dos controles da Page2 (Fase 5)
            *----------------------------------------------------------------------
            BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click",     THIS, "BtnSalvarClick")
            BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar,  "Click",     THIS, "BtnCancelarClick")
            BINDEVENT(loc_oPagina.txt_4c_Emps, "LostFocus", THIS, "ValidarEmpresa")
            BINDEVENT(loc_oPagina.txt_4c_Lpreco, "LostFocus", THIS, "ValidarLpreco")
            BINDEVENT(loc_oPagina.txt_4c_Fpg,     "LostFocus",                     THIS, "ValidarFpg")
            BINDEVENT(loc_oPagina.txt_4c_Txtcpros, "LostFocus",                    THIS, "ValidarCpros")
            BINDEVENT(loc_oPagina.txt_4c_Txtdpros, "LostFocus",                    THIS, "ValidarDpros")
            BINDEVENT(loc_oPagina.cmd_4c_Busca,   "Click",                         THIS, "BtnBuscaGradeClick")

            *----------------------------------------------------------------------
            * grd_4c_GradeC - Grade modo COMPRA (7 colunas)
            * top=184+29=213, left=8, width=982, height=293
            * ControlSources sao vinculados em VincularGrade() quando cursor existe
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("grd_4c_GradeC", "Grid")
            loc_oPagina.grd_4c_GradeC.ColumnCount  = 7
            loc_oPagina.grd_4c_GradeC.RecordSource = ""
            WITH loc_oPagina.grd_4c_GradeC
                .Top          = 213
                .Left         = 8
                .Width        = 982
                .Height       = 293
                .ReadOnly     = .F.
                .GridLines    = 1
                .GridLineColor = RGB(238, 238, 238)
                .DeleteMark   = .F.
                .RecordMark   = .F.
                .Visible      = .T.
                .FontName     = "Tahoma"
                .FontSize     = 8
                WITH .Column1
                    .Width = 100
                ENDWITH
                WITH .Column2
                    .Width = 250
                ENDWITH
                WITH .Column3
                    .Width = 130
                ENDWITH
                WITH .Column4
                    .Width = 110
                ENDWITH
                WITH .Column5
                    .Width = 120
                ENDWITH
                WITH .Column6
                    .Width = 52
                ENDWITH
                WITH .Column7
                    .Width = 120
                ENDWITH
            ENDWITH

            *----------------------------------------------------------------------
            * grd_4c_Grade - Grade modo VENDA (9 colunas)
            * top=184+29=213, left=8, width=982, height=293
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("grd_4c_Grade", "Grid")
            loc_oPagina.grd_4c_Grade.ColumnCount  = 9
            loc_oPagina.grd_4c_Grade.RecordSource = ""
            WITH loc_oPagina.grd_4c_Grade
                .Top          = 213
                .Left         = 8
                .Width        = 982
                .Height       = 293
                .ReadOnly     = .F.
                .GridLines    = 1
                .GridLineColor = RGB(238, 238, 238)
                .DeleteMark   = .F.
                .RecordMark   = .F.     && era em WITH .Column1: Column nao tem RecordMark ->
                                        && "Property RECORDMARK is not found" abortava o
                                        && ConfigurarPaginaDados aqui e NADA abaixo era
                                        && criado (botoes, OptionGroups, BINDEVENTs)
                .Visible      = .T.
                .FontName     = "Tahoma"
                .FontSize     = 8
                WITH .Column1
                    .Width = 100
                ENDWITH
                WITH .Column2
                    .Width = 250
                ENDWITH
                WITH .Column3
                    .Width = 90
                ENDWITH
                WITH .Column4
                    .Width = 50
                ENDWITH
                WITH .Column5
                    .Width = 70
                ENDWITH
                WITH .Column6
                    .Width = 90
                ENDWITH
                WITH .Column7
                    .Width = 90
                ENDWITH
                WITH .Column8
                    .Width = 50
                ENDWITH
                WITH .Column9
                    .Width = 82
                ENDWITH
            ENDWITH

            *----------------------------------------------------------------------
            * Botoes de acao na grade (linha inferior: top=499+29=528)
            * INSERE=left28, DELETE=left103, COPIA=left178, Seleciona=left253
            * CmdVencimento=left328 - todos width=75, height=75
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("cmd_4c_INSERE", "CommandButton")
            WITH loc_oPagina.cmd_4c_INSERE
                .Caption         = "Inserir"
                .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_60.jpg"
                .PicturePosition = 13
                .Top             = 528
                .Left            = 28
                .Width           = 75
                .Height          = 75
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .F.
                .SpecialEffect   = 0
                .MousePointer    = 15
                .WordWrap        = .T.
                .AutoSize        = .F.
                .Visible         = .T.
            ENDWITH

            loc_oPagina.AddObject("cmd_4c_DELETE", "CommandButton")
            WITH loc_oPagina.cmd_4c_DELETE
                .Caption         = "Excluir"
                .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
                .PicturePosition = 13
                .Top             = 528
                .Left            = 103
                .Width           = 75
                .Height          = 75
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .F.
                .SpecialEffect   = 0
                .MousePointer    = 15
                .WordWrap        = .T.
                .AutoSize        = .F.
                .Visible         = .T.
            ENDWITH

            loc_oPagina.AddObject("cmd_4c_COPIA", "CommandButton")
            WITH loc_oPagina.cmd_4c_COPIA
                .Caption         = "Duplicar"
                .Picture         = gc_4c_CaminhoIcones + "geral_duplicar_60.jpg"
                .PicturePosition = 13
                .Top             = 528
                .Left            = 178
                .Width           = 75
                .Height          = 75
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .F.
                .SpecialEffect   = 0
                .MousePointer    = 15
                .WordWrap        = .T.
                .AutoSize        = .F.
                .Visible         = .T.
            ENDWITH

            loc_oPagina.AddObject("cmd_4c_Seleciona", "CommandButton")
            WITH loc_oPagina.cmd_4c_Seleciona
                .Caption         = "Selecionar"
                .Picture         = gc_4c_CaminhoIcones + "geral_produtos_60.jpg"
                .PicturePosition = 13
                .Top             = 528
                .Left            = 253
                .Width           = 75
                .Height          = 75
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .F.
                .SpecialEffect   = 0
                .MousePointer    = 15
                .WordWrap        = .T.
                .AutoSize        = .F.
                .Visible         = .T.
            ENDWITH

            loc_oPagina.AddObject("cmd_4c_CmdVencimento", "CommandButton")
            WITH loc_oPagina.cmd_4c_CmdVencimento
                .Caption         = "Vencimento"
                .Picture         = gc_4c_CaminhoIcones + "geral_calendario_60.jpg"
                .PicturePosition = 13
                .Top             = 528
                .Left            = 328
                .Width           = 75
                .Height          = 75
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .F.
                .SpecialEffect   = 0
                .MousePointer    = 15
                .WordWrap        = .T.
                .AutoSize        = .F.
                .Visible         = .T.
            ENDWITH

            *----------------------------------------------------------------------
            * cnt_4c_Vencimentos - painel flutuante de data de vencimento em massa
            * top=499+29=528, left=415, width=200, height=75, Visible=.F.
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("cnt_4c_Vencimentos", "Container")
            WITH loc_oPagina.cnt_4c_Vencimentos
                .Top         = 528
                .Left        = 415
                .Width       = 200
                .Height      = 75
                .BackStyle   = 1
                .BackColor   = RGB(255, 255, 255)
                .Visible     = .F.

                .AddObject("lbl_4c_VencSay", "Label")
                WITH .lbl_4c_VencSay
                    .Caption   = "Vencimento Em:"
                    .Top       = 15
                    .Left      = 14
                    .Width     = 90
                    .Height    = 15
                    .BackStyle = 0
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .ForeColor = RGB(90, 90, 90)
                    .Visible   = .T.
                ENDWITH

                .AddObject("txt_4c_GetVencs", "TextBox")
                WITH .txt_4c_GetVencs
                    .Value    = {}
                    .Top      = 34
                    .Left     = 14
                    .Width    = 80
                    .Height   = 23
                    .FontName = "Tahoma"
                    .FontSize = 8
                    .Visible  = .T.
                ENDWITH

                .AddObject("cmd_4c_SalvaVenc", "CommandButton")
                WITH .cmd_4c_SalvaVenc
                    .Caption     = ""
                    .Picture     = gc_4c_CaminhoIcones + "cadastro_salvar_32.jpg"
                    .ToolTipText = "Altera os Vencimentos"
                    .Top         = 17
                    .Left        = 106
                    .Width       = 43
                    .Height      = 42
                    .BackColor   = RGB(255, 255, 255)
                    .Themes      = .F.
                    .Visible     = .T.
                ENDWITH

                .AddObject("cmd_4c_FechaVenc", "CommandButton")
                WITH .cmd_4c_FechaVenc
                    .Caption     = ""
                    .Picture     = gc_4c_CaminhoIcones + "cadastro_sair_32.jpg"
                    .ToolTipText = "Cancelar a Altera" + CHR(231) + CHR(227) + "o"
                    .Top         = 17
                    .Left        = 149
                    .Width       = 43
                    .Height      = 42
                    .BackColor   = RGB(255, 255, 255)
                    .Themes      = .F.
                    .Visible     = .T.
                ENDWITH
            ENDWITH

            *----------------------------------------------------------------------
            * Controles opcionais (Visible=.F.) - ativados conforme flags da lista
            * opt_4c_Opt_Comissao  : top=63+29=92,  left=288 - tipo comissao
            * opt_4c_Opt_ApliTabD  : top=91+29=120, left=621 - aplica tab.desconto
            * opt_4c_Opt_Vencimento: top=63+29=92,  left=621 - tipo vencimento
            * opt_4c_Opt_Formula   : top=38+29=67,  left=621 - tipo formula
            * lbl_4c_Say9          : top=42+29=71,  left=540 - "Aplica Formulas"
            * txt_4c_Tabd          : top=91+29=120, left=108 - tabela desconto
            * txt_4c_Juros         : top=91+29=120, left=294 - % juros a.m.
            * cmd_4c_SelecionaC    : top=2+29=31,   left=773 - sel.produtos compra
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("opt_4c_Opt_Comissao", "OptionGroup")
            WITH loc_oPagina.opt_4c_Opt_Comissao
                .ButtonCount = 2
                .Top         = 92
                .Left        = 288
                .Width       = 94
                .Height      = 22
                .Value       = 2   && SCX legado: Value = 2 (Nao) - Erro180 sweep
                .BackStyle   = 0
                .Visible     = .F.
                WITH .Buttons(1)
                    .Caption   = "Sim"
                    .Left      = 5
                    .Top       = 4
                    .Width     = 40
                    .AutoSize  = .T.
                    .ForeColor = RGB(90, 90, 90)
                    .BackColor       = RGB(255, 255, 255)
                    .Themes    = .F.
                ENDWITH
                WITH .Buttons(2)
                    .Caption   = "N" + CHR(227) + "o"
                    .Left      = 50
                    .Top       = 4
                    .Width     = 50
                    .AutoSize  = .T.
                    .ForeColor = RGB(90, 90, 90)
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .Themes    = .F.
                ENDWITH
            ENDWITH

            loc_oPagina.AddObject("opt_4c_Opt_ApliTabD", "OptionGroup")
            WITH loc_oPagina.opt_4c_Opt_ApliTabD
                .ButtonCount = 2
                .Top         = 120
                .Left        = 621
                .Width       = 94
                .Height      = 22
                .Value       = 2   && SCX legado: Value = 2 (D:1784)
                .BackStyle   = 0
                .Visible     = .F.
                WITH .Buttons(1)
                    .Caption   = "Sim"
                    .Left      = 5
                    .Top       = 4
                    .Width     = 40
                    .AutoSize  = .T.
                    .ForeColor = RGB(90, 90, 90)
                    .BackColor       = RGB(255, 255, 255)
                    .Themes    = .F.
                ENDWITH
                WITH .Buttons(2)
                    .Caption   = "N" + CHR(227) + "o"
                    .Left      = 50
                    .Top       = 4
                    .Width     = 50
                    .AutoSize  = .T.
                    .ForeColor = RGB(90, 90, 90)
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .Themes    = .F.
                ENDWITH
            ENDWITH

            loc_oPagina.AddObject("opt_4c_Opt_Vencimento", "OptionGroup")
            WITH loc_oPagina.opt_4c_Opt_Vencimento
                .ButtonCount = 2
                .Top         = 92
                .Left        = 621
                .Width       = 94
                .Height      = 22
                .Value       = 2   && SCX legado: Value = 2 (Nao) - Erro180 sweep
                .BackStyle   = 0
                .Visible     = .F.
                WITH .Buttons(1)
                    .Caption   = "Sim"
                    .Left      = 5
                    .Top       = 4
                    .Width     = 40
                    .AutoSize  = .T.
                    .ForeColor = RGB(90, 90, 90)
                    .BackColor       = RGB(255, 255, 255)
                    .Themes    = .F.
                ENDWITH
                WITH .Buttons(2)
                    .Caption   = "N" + CHR(227) + "o"
                    .Left      = 50
                    .Top       = 4
                    .Width     = 50
                    .AutoSize  = .T.
                    .ForeColor = RGB(90, 90, 90)
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .Themes    = .F.
                ENDWITH
            ENDWITH

            loc_oPagina.AddObject("opt_4c_Opt_Formula", "OptionGroup")
            WITH loc_oPagina.opt_4c_Opt_Formula
                .ButtonCount = 2
                .Top         = 67
                .Left        = 621
                .Width       = 94
                .Height      = 22
                .Value       = 2   && SCX legado: Value = 2 (Nao) - Erro180 sweep
                .BackStyle   = 0
                .Visible     = .F.
                WITH .Buttons(1)
                    .Caption   = "Sim"
                    .Left      = 5
                    .Top       = 4
                    .Width     = 40
                    .AutoSize  = .T.
                    .ForeColor = RGB(90, 90, 90)
                    .BackColor       = RGB(255, 255, 255)
                    .Themes    = .F.
                ENDWITH
                WITH .Buttons(2)
                    .Caption   = "N" + CHR(227) + "o"
                    .Left      = 50
                    .Top       = 4
                    .Width     = 50
                    .AutoSize  = .T.
                    .ForeColor = RGB(90, 90, 90)
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .Themes    = .F.
                ENDWITH
            ENDWITH

            loc_oPagina.AddObject("lbl_4c_Say9", "Label")
            WITH loc_oPagina.lbl_4c_Say9
                .Caption   = "Aplica F" + CHR(243) + "rmulas :"
                .Top       = 71
                .Left      = 540
                .Width     = 80
                .Height    = 15
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .F.
            ENDWITH

            loc_oPagina.AddObject("lbl_4c_Say1", "Label")
            WITH loc_oPagina.lbl_4c_Say1
                .Caption   = "Vencimento :"
                .Top       = 95
                .Left      = 559
                .Width     = 62
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .F.
            ENDWITH

            loc_oPagina.AddObject("lbl_4c_Say2", "Label")
            WITH loc_oPagina.lbl_4c_Say2
                .Caption   = "Comiss" + CHR(227) + "o :"
                .Top       = 97
                .Left      = 238
                .Width     = 50
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .F.
            ENDWITH

            loc_oPagina.AddObject("lbl_4c_Say5", "Label")
            WITH loc_oPagina.lbl_4c_Say5
                .Caption   = "Tabela de Desconto :"
                .Top       = 124
                .Left      = 519
                .Width     = 102
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .F.
            ENDWITH

            loc_oPagina.AddObject("lbl_4c_Say6", "Label")
            WITH loc_oPagina.lbl_4c_Say6
                .Caption   = "Tab.Desconto:"
                .Top       = 124
                .Left      = 33
                .Width     = 73
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .F.
            ENDWITH

            loc_oPagina.AddObject("lbl_4c_Say7", "Label")
            WITH loc_oPagina.lbl_4c_Say7
                .Caption   = "% Juros a.m.:"
                .Top       = 124
                .Left      = 221
                .Width     = 71
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .F.
            ENDWITH

            loc_oPagina.AddObject("txt_4c_Tabd", "TextBox")
            WITH loc_oPagina.txt_4c_Tabd
                .Value     = ""
                .Top       = 120
                .Left      = 108
                .Width     = 94
                .Height    = 23
                .FontName  = "Tahoma"
                .FontSize  = 8
                .MaxLength = 10
                .Visible   = .F.
            ENDWITH

            loc_oPagina.AddObject("txt_4c_Juros", "TextBox")
            WITH loc_oPagina.txt_4c_Juros
                .Value    = 0
                .Alignment = 3
                .InputMask = "99.999"
                .Top      = 120
                .Left     = 294
                .Width    = 69
                .Height   = 23
                .FontName = "Tahoma"
                .FontSize = 8
                .Visible  = .F.
            ENDWITH

            loc_oPagina.AddObject("cmd_4c_SelecionaC", "CommandButton")
            WITH loc_oPagina.cmd_4c_SelecionaC
                .Caption         = "Selecionar Produtos"
                .Picture         = gc_4c_CaminhoIcones + "geral_produtos_60.jpg"
                .PicturePosition = 7
                .Top             = 31
                .Left            = 773
                .Width           = 75
                .Height          = 75
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .F.
                .SpecialEffect   = 0
                .MousePointer    = 15
                .WordWrap        = .T.
                .AutoSize        = .F.
                .Visible         = .F.
            ENDWITH

            *----------------------------------------------------------------------
            * cnt_4c_Compra - Container modo compra: Indice, Fornecedor, Data
            * top=89+29=118, left=-15, width=512, height=51, Visible=.F.
            *----------------------------------------------------------------------
            loc_oPagina.AddObject("cnt_4c_Compra", "Container")
            WITH loc_oPagina.cnt_4c_Compra
                .Top         = 118
                .Left        = -15
                .Width       = 512
                .Height      = 51
                .BackStyle   = 0
                .BorderWidth = 0
                .Visible     = .F.

                .AddObject("lbl_4c_CompraIndice", "Label")
                WITH .lbl_4c_CompraIndice
                    .Caption   = CHR(205) + "ndice Reajuste :"
                    .Top       = 32
                    .Left      = 37
                    .Width     = 85
                    .Height    = 15
                    .BackStyle = 0
                    .ForeColor = RGB(90, 90, 90)
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .Visible   = .T.
                ENDWITH

                .AddObject("txt_4c_GetIndice", "TextBox")
                WITH .txt_4c_GetIndice
                    .Value    = 0
                    .InputMask = "999.9999"
                    .ToolTipText = "Digite o " + CHR(205) + "ndice de Reajuste"
                    .Top      = 28
                    .Left     = 123
                    .Width    = 94
                    .Height   = 23
                    .FontName = "Tahoma"
                    .FontSize = 8
                    .Visible  = .T.
                ENDWITH

                .AddObject("lbl_4c_CompraForn", "Label")
                WITH .lbl_4c_CompraForn
                    .Caption   = "Fornecedor :"
                    .Top       = 5
                    .Left      = 57
                    .Width     = 70
                    .Height    = 15
                    .BackStyle = 0
                    .ForeColor = RGB(90, 90, 90)
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .Visible   = .F.
                ENDWITH

                .AddObject("txt_4c_GetConta", "TextBox")
                WITH .txt_4c_GetConta
                    .Value    = ""
                    .MaxLength = 10
                    .Top      = 2
                    .Left     = 123
                    .Width    = 94
                    .Height   = 23
                    .FontName = "Tahoma"
                    .FontSize = 8
                    .Visible  = .F.
                ENDWITH

                .AddObject("txt_4c_GetDconta", "TextBox")
                WITH .txt_4c_GetDconta
                    .Value    = ""
                    .MaxLength = 50
                    .Top      = 2
                    .Left     = 219
                    .Width    = 290
                    .Height   = 23
                    .FontName = "Tahoma"
                    .FontSize = 8
                    .Visible  = .F.
                ENDWITH

                .AddObject("lbl_4c_CompraDataIni", "Label")
                WITH .lbl_4c_CompraDataIni
                    .Caption   = "Data Inicial :"
                    .Top       = 32
                    .Left      = 246
                    .Width     = 70
                    .Height    = 15
                    .BackStyle = 0
                    .ForeColor = RGB(90, 90, 90)
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .Visible   = .F.
                ENDWITH

                .AddObject("txt_4c_FwVenc", "TextBox")
                WITH .txt_4c_FwVenc
                    .Value    = {}
                    .StrictDateEntry = 0
                    .Format   = "E"
                    .InputMask = "99/99/9999"
                    .Top      = 28
                    .Left     = 310
                    .Width    = 80
                    .Height   = 23
                    .FontName = "Tahoma"
                    .FontSize = 8
                    .Visible  = .F.
                ENDWITH
            ENDWITH

            *----------------------------------------------------------------------
            * BINDEVENTs para controles adicionados na Fase 6
            *----------------------------------------------------------------------
            BINDEVENT(loc_oPagina.cmd_4c_INSERE,        "Click",            THIS, "BtnINSEREClick")
            BINDEVENT(loc_oPagina.cmd_4c_DELETE,        "Click",            THIS, "BtnDELETEClick")
            BINDEVENT(loc_oPagina.cmd_4c_COPIA,         "Click",            THIS, "BtnCOPIAClick")
            BINDEVENT(loc_oPagina.cmd_4c_Seleciona,     "Click",            THIS, "BtnSelecionaClick")
            BINDEVENT(loc_oPagina.cmd_4c_CmdVencimento, "Click",            THIS, "BtnCmdVencimentoClick")
            BINDEVENT(loc_oPagina.cnt_4c_Vencimentos.cmd_4c_SalvaVenc, "Click", THIS, "BtnSalvaVencimentoClick")
            BINDEVENT(loc_oPagina.cnt_4c_Vencimentos.cmd_4c_FechaVenc, "Click", THIS, "BtnFechaVencimentoClick")
            BINDEVENT(loc_oPagina.cmd_4c_SelecionaC,   "Click",            THIS, "BtnSelecionaCClick")
            BINDEVENT(loc_oPagina.grd_4c_Grade,  "AfterRowColChange", THIS, "GradeAfterRowColChange")
            BINDEVENT(loc_oPagina.grd_4c_GradeC, "AfterRowColChange", THIS, "GradeAfterRowColChange")
            BINDEVENT(loc_oPagina.txt_4c_Tabd, "KeyPress",  THIS, "TeclaTabd")
            BINDEVENT(loc_oPagina.txt_4c_Tabd, "LostFocus", THIS, "ValidarTabd")
            BINDEVENT(loc_oPagina.cnt_4c_Compra.txt_4c_GetConta,  "LostFocus", THIS, "ValidarGetConta")
            BINDEVENT(loc_oPagina.cnt_4c_Compra.txt_4c_GetDconta, "LostFocus", THIS, "ValidarGetDconta")
            BINDEVENT(loc_oPagina.cnt_4c_Compra.txt_4c_FwVenc,    "LostFocus", THIS, "ValidarFwVenc")
            BINDEVENT(loc_oPagina.grd_4c_GradeC.Column1.Header1, "Click", THIS, "GradeCOrdenarCpros")
            BINDEVENT(loc_oPagina.grd_4c_GradeC.Column2.Header1, "Click", THIS, "GradeCOrdenarDpros")
            BINDEVENT(loc_oPagina.grd_4c_GradeC.Column3.Header1, "Click", THIS, "GradeCOrdenarReffs")
            BINDEVENT(loc_oPagina.cnt_4c_Compra.txt_4c_GetConta,  "KeyPress",  THIS, "TeclaGetConta")
            BINDEVENT(loc_oPagina.cnt_4c_Compra.txt_4c_GetDconta, "KeyPress",  THIS, "TeclaGetDconta")

            THIS.TornarControlesVisiveis(loc_oPagina)

            *-- Ocultar controles opcionais apos TornarControlesVisiveis
            loc_oPagina.opt_4c_Opt_Comissao.Visible   = .F.
            loc_oPagina.opt_4c_Opt_ApliTabD.Visible   = .F.
            loc_oPagina.opt_4c_Opt_Vencimento.Visible = .F.
            loc_oPagina.opt_4c_Opt_Formula.Visible    = .F.
            loc_oPagina.lbl_4c_Say9.Visible           = .F.
            loc_oPagina.txt_4c_Tabd.Visible           = .F.
            loc_oPagina.txt_4c_Juros.Visible          = .F.
            loc_oPagina.cmd_4c_SelecionaC.Visible     = .F.
            THIS.AjustarVendaCompra()

        CATCH TO loException
            MsgErro("Erro: " + loException.Message, "FormLpr.ConfigurarPaginaDados")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnSalvarClick - Salva o cabecalho da lista de precos (SigCdLpc)
    * Chamado pelo cmd_4c_Confirmar da Page2
    *==========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_oPg2, loc_cLpreco, loc_cEmps, loc_nI, loc_oErro, loc_lGravou
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        *-- Visualizar nao grava; Buscar so localiza (msv_procurar) ao voltar
        IF INLIST(THIS.this_cPcEscolha, "CONSULTAR", "PROCURAR")
            THIS.AlternarPagina(1)
            RETURN
        ENDIF

        *-- Validacoes do Salva.Click, na ordem do legado (RETURN fora do TRY)
        loc_cLpreco = ALLTRIM(loc_oPg2.txt_4c_Lpreco.Value)
        loc_cEmps   = ALLTRIM(loc_oPg2.txt_4c_Emps.Value)
        IF EMPTY(loc_cLpreco)
            MsgAviso("Lista de Pre" + CHR(231) + "o Inv" + CHR(225) + "lida !!!", "")
            loc_oPg2.txt_4c_Lpreco.SetFocus()
            RETURN
        ENDIF
        IF "'" $ loc_cLpreco
            MsgAviso("C" + CHR(243) + "digo inv" + CHR(225) + "lido.", "Aviso")
            loc_oPg2.txt_4c_Lpreco.SetFocus()
            RETURN
        ENDIF
        IF THIS.this_cPcEscolha = "INSERIR"
            IF THIS.this_oBusinessObject.ExisteLista(loc_cLpreco)
                MsgAviso("Lista de Pre" + CHR(231) + "o j" + CHR(225) + " cadastrada !!!", "")
                loc_oPg2.txt_4c_Lpreco.SetFocus()
                RETURN
            ENDIF
            IF !EMPTY(loc_cEmps) AND THIS.this_oBusinessObject.ExisteListaEmpresa(loc_cEmps)
                MsgAviso("J" + CHR(225) + " Existe uma Lista de Pre" + CHR(231) + "o Cadastrado para a Empresa.", ;
                         "Aten" + CHR(231) + CHR(227) + "o!!!")
                loc_oPg2.txt_4c_Lpreco.SetFocus()
                RETURN
            ENDIF
        ENDIF

        loc_lGravou = .F.
        TRY
            THIS.FormParaBO()
            IF THIS.PrepararItensParaGravar(loc_cLpreco)
                IF THIS.this_cPcEscolha = "ALTERAR" AND THIS.this_oBusinessObject.this_lFlags
                    =fGravarLog("C", "SigCdLpc", THIS.this_cPcEscolha, "Lista de Pre" + CHR(231) + "os: " + loc_cLpreco + ;
                        " Alterada Ap" + CHR(243) + "s Atualiza" + CHR(231) + CHR(227) + "o de Pre" + CHR(231) + "os.", gc_4c_UsuarioLogado)
                ENDIF
                IF THIS.this_cPcEscolha = "ALTERAR"
                    THIS.GravarLogItens()
                ENDIF
                loc_lGravou = THIS.this_oBusinessObject.SalvarComItens()
            ENDIF
        CATCH TO loc_oErro
            loc_lGravou = .F.
            MsgErro("Erro ao salvar:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnSalvarClick")
        ENDTRY

        IF loc_lGravou
            MsgInfo("Lista salva com sucesso!", "")
            THIS.AlternarPagina(1)
        ENDIF
    ENDPROC

    *==========================================================================
    * PrepararItensParaGravar - laco do Salva.Click: descarta linha sem produto (e,
    * em compra, sem custo novo), completa lprecos/cidchaves e conta nqtdes
    *==========================================================================
    PROTECTED PROCEDURE PrepararItensParaGravar(par_cLpreco)
        LOCAL loc_nQtdes
        loc_nQtdes = 0
        SELECT cursor_4c_LprItens
        SCAN
            IF EMPTY(cursor_4c_LprItens.cpros) OR (THIS.this_cCompVenda = "C" AND EMPTY(cursor_4c_LprItens.pcuss))
                DELETE
            ELSE
                REPLACE ordems WITH "", lprecos WITH par_cLpreco, ;
                        cidchaves WITH IIF(EMPTY(cidchaves), fUniqueIds(), cidchaves) IN cursor_4c_LprItens
                loc_nQtdes = loc_nQtdes + 1
            ENDIF
        ENDSCAN
        GO TOP IN cursor_4c_LprItens
        IF loc_nQtdes < 1
            MsgErro("Nenhum Item Foi Digitado Nesta Lista. Corrija Por Favor!!!", "Erro!!!")
            RETURN .F.
        ENDIF
        THIS.this_oBusinessObject.this_nNqtdes = loc_nQtdes
        RETURN .T.
    ENDPROC

    *==========================================================================
    * GravarLogItens - gravarlog do legado: compara crOriginal x itens atuais.
    * fGravarLog hoje eh no-op documentado (utils\fgravarlog.prg)
    *==========================================================================
    PROTECTED PROCEDURE GravarLogItens()
        LOCAL loc_cTip, loc_cCpros
        IF !USED("cursor_4c_LprOriginal")
            RETURN
        ENDIF
        SELECT cursor_4c_LprOriginal
        SCAN
            loc_cTip   = ""
            loc_cCpros = cursor_4c_LprOriginal.cpros
            SELECT cursor_4c_LprItens
            LOCATE FOR cpros == loc_cCpros
            IF EOF("cursor_4c_LprItens")
                loc_cTip = "EXCLUIR"
            ELSE
                IF cursor_4c_LprOriginal.pvens <> cursor_4c_LprItens.pvens OR ;
                   cursor_4c_LprOriginal.vencis <> cursor_4c_LprItens.vencis OR ;
                   cursor_4c_LprOriginal.vencfs <> cursor_4c_LprItens.vencfs
                    loc_cTip = "ALTERAR"
                ENDIF
            ENDIF
            IF !EMPTY(loc_cTip)
                =fGravarLog("T", "SigCdLpc", loc_cTip, "Lista:" + ALLTRIM(cursor_4c_LprOriginal.lprecos) + ;
                    "/Produto:" + ALLTRIM(loc_cCpros) + "/Valor:" + ALLTRIM(STR(cursor_4c_LprOriginal.pvens, 12, 2)) + ;
                    "/Vencto:" + DTOC(cursor_4c_LprOriginal.vencis) + "-" + DTOC(cursor_4c_LprOriginal.vencfs), gc_4c_UsuarioLogado)
            ENDIF
            SELECT cursor_4c_LprOriginal
        ENDSCAN
        SELECT cursor_4c_LprItens
        SCAN
            loc_cCpros = cursor_4c_LprItens.cpros
            SELECT cursor_4c_LprOriginal
            LOCATE FOR cpros == loc_cCpros
            IF EOF("cursor_4c_LprOriginal")
                =fGravarLog("T", "SigCdLpc", "INCLUIR", "Lista:" + ALLTRIM(cursor_4c_LprItens.lprecos) + ;
                    "/Produto:" + ALLTRIM(loc_cCpros) + "/Valor:" + ALLTRIM(STR(cursor_4c_LprItens.pvens, 12, 2)) + ;
                    "/Vencto:" + DTOC(cursor_4c_LprItens.vencis) + "-" + DTOC(cursor_4c_LprItens.vencfs), gc_4c_UsuarioLogado)
            ENDIF
            SELECT cursor_4c_LprItens
        ENDSCAN
        GO TOP IN cursor_4c_LprItens
    ENDPROC

    *==========================================================================
    * BtnCancelarClick - Cancela edicao e volta para a lista (Page1)
    *==========================================================================
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oErro
        TRY
            THIS.this_oBusinessObject.CancelarEdicao()
            THIS.this_cLprecosAtual = ""
            THIS.AlternarPagina(1)
        CATCH TO loc_oErro
            MsgErro("Erro ao cancelar:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnCancelarClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ValidarEmpresa - LostFocus do txt_4c_Emps
    * Valida empresa digitada; se vazio pre-preenche com empresa logada
    *==========================================================================
    PROCEDURE ValidarEmpresa()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarEmpresaExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    *-- Legado: fAcessoEmpresa(Usuar,'C',valor,getEmps,...) - vazio eh aceito (Salva.Click
    *-- testa Not Empty); codigo inexistente abre o browse; ESC limpa. fAcessoEmpresa
    *-- nao foi portada: o filtro SigCdAcE fica em VerificarAcessoEmpresa.
    PROCEDURE ValidarEmpresaExec()
        LOCAL loc_oPg2, loc_cEmps, loc_oBusca, loc_oErro
        loc_oPg2  = THIS.pgf_4c_Paginas.Page2
        loc_cEmps = ALLTRIM(loc_oPg2.txt_4c_Emps.Value)
        IF EMPTY(loc_cEmps) OR loc_oPg2.txt_4c_Emps.ReadOnly
            RETURN
        ENDIF
        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdEmp", ;
                "cursor_4c_LprBusEmp", "cemps", loc_cEmps, "Empresas")
            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("cemps", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("razas", "", "Raz" + CHR(227) + "o Social")
                    loc_oBusca.Show()
                ENDIF
                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_LprBusEmp")
                    loc_oPg2.txt_4c_Emps.Value = ALLTRIM(cursor_4c_LprBusEmp.cemps)
                ELSE
                    loc_oPg2.txt_4c_Emps.Value = ""
                ENDIF
                loc_oBusca.Release()
            ENDIF
            IF USED("cursor_4c_LprBusEmp")
                USE IN cursor_4c_LprBusEmp
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro: " + loc_oErro.Message, "FormLpr.ValidarEmpresa")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ValidarLpreco - LostFocus do txt_4c_Lpreco
    * Para INSERIR: verifica duplicata. Para PROCURAR: carrega registro.
    *==========================================================================
    PROCEDURE ValidarLpreco()
        LOCAL loc_oPg2, loc_cLpreco, loc_oErro
        loc_oPg2    = THIS.pgf_4c_Paginas.Page2
        loc_cLpreco = ALLTRIM(loc_oPg2.txt_4c_Lpreco.Value)

        *-- Legado (Valid): so INSERIR consulta duplicata. Em PROCURAR nada acontece aqui
        *-- - a localizacao eh ao confirmar. SetFocus em LostFocus NAO (erro 103).
        IF EMPTY(loc_cLpreco) OR THIS.this_cPcEscolha <> "INSERIR" OR loc_cLpreco == THIS.this_cAntLPreco
            RETURN
        ENDIF
        TRY
            IF THIS.this_oBusinessObject.ExisteLista(loc_cLpreco)
                MsgAviso("Lista de Pre" + CHR(231) + "o j" + CHR(225) + " cadastrada !!!", "")
                loc_oPg2.txt_4c_Lpreco.Value = THIS.this_cAntLPreco
            ELSE
                THIS.this_cAntLPreco = loc_cLpreco
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro: " + loc_oErro.Message, "FormLpr.ValidarLpreco")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ValidarFpg - LostFocus do txt_4c_Fpg (Cond. Pagamento)
    * Lookup em SigOpFp por fpags (campo fpags)
    *==========================================================================
    *-- Guarda de reentrancia (regra #37): o picker eh MODAL e tira o foco do
    *-- campo, o que redispara este proprio LostFocus. O corpo vive em ValidarFpgExec
    *-- para que a flag seja SEMPRE liberada, inclusive nos RETURN antecipados.
    *-- Ligado a "KeyPress" o lookup abria a cada tecla, antes de o usuario
    *-- terminar de digitar o codigo (Erro195). Legado valida no Valid do campo.
    PROCEDURE ValidarFpg()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarFpgExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarFpgExec()
        LOCAL loc_oPg2, loc_cFpg
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2
        loc_cFpg = ALLTRIM(loc_oPg2.txt_4c_Fpg.Value)

        IF EMPTY(loc_cFpg)
            RETURN
        ENDIF

        TRY
            LOCAL loc_oBusca, loc_cSQL3
            *-- Verificar se fpag existe
            loc_cSQL3 = "SELECT TOP 1 fpags FROM SigOpFp WHERE fpags = " + EscaparSQL(loc_cFpg)
            LOCAL loc_nRes
            loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL3, "cursor_4c_BuscaFpg")
            IF loc_nRes >= 0 AND RECCOUNT("cursor_4c_BuscaFpg") = 0
                *-- Nao encontrou exato - abrir lookup
                IF USED("cursor_4c_BuscaFpg")
                    USE IN cursor_4c_BuscaFpg
                ENDIF
                THIS.AbrirBuscaFpg(loc_cFpg)
            ELSE
                IF USED("cursor_4c_BuscaFpg")
                    USE IN cursor_4c_BuscaFpg
                ENDIF
            ENDIF

        CATCH TO loException
            MsgErro("Erro: " + loException.Message, "FormLpr.ValidarFpg")
        ENDTRY
    ENDPROC

    *==========================================================================
    * AbrirBuscaFpg - Abre FormBuscaAuxiliar para selecionar Cond. Pagamento
    *==========================================================================
    PROCEDURE AbrirBuscaFpg(par_cFpgAtual)
        LOCAL loc_oPg2, loc_oBusca
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigOpFp", "cursor_4c_BuscaFpg", "fpags", ;
                ALLTRIM(par_cFpgAtual), "Condi" + CHR(231) + CHR(245) + "es de Pagamento")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("fpags",  "XXXXXXXXXXXX", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("fparcs", "",             "Parcelas")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaFpg")
                    SELECT cursor_4c_BuscaFpg
                    loc_oPg2.txt_4c_Fpg.Value = ALLTRIM(cursor_4c_BuscaFpg.fpags)
                ELSE
                    IF !loc_oBusca.this_lAchouRegistro
                        loc_oPg2.txt_4c_Fpg.Value = ""
                    ENDIF
                ENDIF
                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaFpg")
                USE IN cursor_4c_BuscaFpg
            ENDIF

        CATCH TO loException
            MsgErro("Erro: " + loException.Message, "FormLpr.AbrirBuscaFpg")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ValidarCpros - LostFocus do txt_4c_Txtcpros (busca na grade por codigo)
    * Lookup em SigCdPro por cpros; preenche txt_4c_Txtdpros automaticamente
    *==========================================================================
    *-- Guarda de reentrancia (regra #37): o picker eh MODAL e tira o foco do
    *-- campo, o que redispara este proprio LostFocus. O corpo vive em ValidarCprosExec
    *-- para que a flag seja SEMPRE liberada, inclusive nos RETURN antecipados.
    *-- Ligado a "KeyPress" o lookup abria a cada tecla, antes de o usuario
    *-- terminar de digitar o codigo (Erro195). Legado valida no Valid do campo.
    PROCEDURE ValidarCpros()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarCprosExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarCprosExec()
        LOCAL loc_oPg2, loc_cCpros, loc_oBusca
        loc_oPg2  = THIS.pgf_4c_Paginas.Page2
        loc_cCpros = ALLTRIM(loc_oPg2.txt_4c_Txtcpros.Value)

        IF EMPTY(loc_cCpros) OR loc_cCpros == THIS.this_cAntCPro
            RETURN
        ENDIF

        THIS.this_cAntCPro = loc_cCpros

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdPro", "cursor_4c_BuscaProd", "cpros", loc_cCpros, "Produtos", 1000)

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("cpros", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("dpros", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaProd")
                    SELECT cursor_4c_BuscaProd
                    loc_oPg2.txt_4c_Txtcpros.Value = ALLTRIM(cursor_4c_BuscaProd.cpros)
                    loc_oPg2.txt_4c_Txtdpros.Value = ALLTRIM(cursor_4c_BuscaProd.dpros)
                    THIS.this_cAntCPro = ALLTRIM(cursor_4c_BuscaProd.cpros)
                    THIS.this_cAntDPro = ALLTRIM(cursor_4c_BuscaProd.dpros)
                ELSE
                    IF !loc_oBusca.this_lAchouRegistro
                        loc_oPg2.txt_4c_Txtcpros.Value = ""
                        loc_oPg2.txt_4c_Txtdpros.Value = ""
                        THIS.this_cAntCPro = ""
                        THIS.this_cAntDPro = ""
                    ENDIF
                ENDIF
                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaProd")
                USE IN cursor_4c_BuscaProd
            ENDIF

        CATCH TO loException
            MsgErro("Erro: " + loException.Message, "FormLpr.ValidarCpros")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ValidarDpros - LostFocus do txt_4c_Txtdpros (busca na grade por descricao)
    * Ativo apenas quando txt_4c_Txtcpros estiver vazio
    *==========================================================================
    *-- Guarda de reentrancia (regra #37): o picker eh MODAL e tira o foco do
    *-- campo, o que redispara este proprio LostFocus. O corpo vive em ValidarDprosExec
    *-- para que a flag seja SEMPRE liberada, inclusive nos RETURN antecipados.
    *-- Ligado a "KeyPress" o lookup abria a cada tecla, antes de o usuario
    *-- terminar de digitar o codigo (Erro195). Legado valida no Valid do campo.
    PROCEDURE ValidarDpros()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDprosExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarDprosExec()
        LOCAL loc_oPg2, loc_cDpros, loc_oBusca
        loc_oPg2  = THIS.pgf_4c_Paginas.Page2
        loc_cDpros = ALLTRIM(loc_oPg2.txt_4c_Txtdpros.Value)

        IF !EMPTY(loc_oPg2.txt_4c_Txtcpros.Value)
            RETURN
        ENDIF

        IF EMPTY(loc_cDpros) OR loc_cDpros == THIS.this_cAntDPro
            RETURN
        ENDIF

        THIS.this_cAntDPro = loc_cDpros

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdPro", "cursor_4c_BuscaProd", "dpros", loc_cDpros, "Produtos", 1000)

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("dpros", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.mAddColuna("cpros", "", "C" + CHR(243) + "digo")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaProd")
                    SELECT cursor_4c_BuscaProd
                    loc_oPg2.txt_4c_Txtdpros.Value = ALLTRIM(cursor_4c_BuscaProd.dpros)
                    loc_oPg2.txt_4c_Txtcpros.Value = ALLTRIM(cursor_4c_BuscaProd.cpros)
                    THIS.this_cAntDPro = ALLTRIM(cursor_4c_BuscaProd.dpros)
                    THIS.this_cAntCPro = ALLTRIM(cursor_4c_BuscaProd.cpros)
                ELSE
                    IF !loc_oBusca.this_lAchouRegistro
                        loc_oPg2.txt_4c_Txtdpros.Value = ""
                        THIS.this_cAntDPro = ""
                    ENDIF
                ENDIF
                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaProd")
                USE IN cursor_4c_BuscaProd
            ENDIF

        CATCH TO loException
            MsgErro("Erro: " + loException.Message, "FormLpr.ValidarDpros")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnBuscaGradeClick - Click do botao Busca na area de pesquisa da grade
    * Busca no cursor de itens (cursor_4c_LprItens) pelo cpros digitado e
    * posiciona o foco na grade (grade sera vinculada na Fase 6)
    *==========================================================================
    PROCEDURE BtnBuscaGradeClick()
        LOCAL loc_oPg2, loc_cCpros, loc_oErro
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cCpros = loc_oPg2.txt_4c_Txtcpros.Value

        TRY
            IF USED("cursor_4c_LprItens")
                SET NEAR ON
                IF !EMPTY(loc_cCpros)
                    IF !SEEK(PADR(loc_cCpros, 14), "cursor_4c_LprItens", "cpros")
                        loc_oPg2.txt_4c_Txtcpros.Value = ""
                        loc_oPg2.txt_4c_Txtdpros.Value = ""
                    ENDIF
                ENDIF
                SET NEAR OFF
                loc_oPg2.txt_4c_Txtcpros.Refresh()
                loc_oPg2.txt_4c_Txtdpros.Refresh()
                IF THIS.this_cCompVenda = "C"
                    loc_oPg2.grd_4c_GradeC.Refresh()
                    loc_oPg2.grd_4c_GradeC.Column1.SetFocus()
                ELSE
                    loc_oPg2.grd_4c_Grade.Refresh()
                    loc_oPg2.grd_4c_Grade.Column1.SetFocus()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro: " + loc_oErro.Message, "FormLpr.BtnBuscaGradeClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * FormParaBO - Transfere valores do formulario para o Business Object
    * Fase 5: campos do cabecalho SigCdLpc
    *==========================================================================
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oPg2, loc_oErro
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            WITH THIS.this_oBusinessObject
                .this_cEmps    = ALLTRIM(loc_oPg2.txt_4c_Emps.Value)
                .this_cLprecos = ALLTRIM(loc_oPg2.txt_4c_Lpreco.Value)
                .this_cFpags   = ALLTRIM(loc_oPg2.txt_4c_Fpg.Value)
                .this_cTipos   = THIS.this_cCompVenda
                .this_cTabds   = ALLTRIM(loc_oPg2.txt_4c_Tabd.Value)
                *-- OptionGroup com ControlSource direto no legado: sem +1/-1 (regra #45)
                .this_nFormulas   = loc_oPg2.opt_4c_Opt_Formula.Value
                .this_nComiss     = loc_oPg2.opt_4c_Opt_Comissao.Value
                .this_nNvencs     = loc_oPg2.opt_4c_Opt_Vencimento.Value
                .this_nAplictabds = loc_oPg2.opt_4c_Opt_ApliTabD.Value
                .this_nDescos     = loc_oPg2.txt_4c_Juros.Value
                .this_cContas     = ALLTRIM(loc_oPg2.cnt_4c_Compra.txt_4c_GetConta.Value)
                .this_dVencis     = loc_oPg2.cnt_4c_Compra.txt_4c_FwVenc.Value
            ENDWITH
        CATCH TO loc_oErro
            MsgErro("Erro: " + loc_oErro.Message, "FormLpr.FormParaBO")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BOParaForm - Transfere valores do Business Object para o formulario
    * Fase 5: campos do cabecalho SigCdLpc
    *==========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPg2, loc_oErro
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            WITH THIS.this_oBusinessObject
                loc_oPg2.txt_4c_Emps.Value   = ALLTRIM(.this_cEmps)
                loc_oPg2.txt_4c_Codigo.Value = TRANSFORM(.this_nCodigos)
                loc_oPg2.txt_4c_Lpreco.Value = ALLTRIM(.this_cLprecos)
                loc_oPg2.txt_4c_Fpg.Value    = ALLTRIM(.this_cFpags)
                loc_oPg2.txt_4c_Tabd.Value   = ALLTRIM(.this_cTabds)
                loc_oPg2.opt_4c_Opt_Formula.Value    = .this_nFormulas
                loc_oPg2.opt_4c_Opt_Comissao.Value   = .this_nComiss
                loc_oPg2.opt_4c_Opt_Vencimento.Value = .this_nNvencs
                loc_oPg2.opt_4c_Opt_ApliTabD.Value   = .this_nAplictabds
                loc_oPg2.txt_4c_Juros.Value          = .this_nDescos
                loc_oPg2.cnt_4c_Compra.txt_4c_GetConta.Value = ALLTRIM(.this_cContas)
                loc_oPg2.cnt_4c_Compra.txt_4c_FwVenc.Value   = ConverterParaData(.this_dVencis)
            ENDWITH

            *-- Anti-bounce: atualizar rastreadores
            THIS.this_cAntLPreco = ALLTRIM(THIS.this_oBusinessObject.this_cLprecos)
            THIS.this_cAntCPro   = ""
            THIS.this_cAntDPro   = ""
            loc_oPg2.txt_4c_Txtcpros.Value = ""
            loc_oPg2.txt_4c_Txtdpros.Value = ""
        CATCH TO loc_oErro
            MsgErro("Erro: " + loc_oErro.Message, "FormLpr.BOParaForm")
        ENDTRY
    ENDPROC

    *==========================================================================
    * LimparCampos - Limpa todos os campos editaveis da Page2
    *==========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPg2, loc_oErro
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            *-- O legado NAO pre-preenche Emps: Salva.Click testa Not Empty(getEmps)
            loc_oPg2.txt_4c_Emps.Value     = ""
            loc_oPg2.txt_4c_Codigo.Value   = ""
            loc_oPg2.txt_4c_Lpreco.Value   = ""
            loc_oPg2.txt_4c_Fpg.Value      = ""
            loc_oPg2.txt_4c_Tabd.Value     = ""
            loc_oPg2.txt_4c_Juros.Value    = 0
            loc_oPg2.txt_4c_Txtcpros.Value = ""
            loc_oPg2.txt_4c_Txtdpros.Value = ""
            loc_oPg2.cnt_4c_Compra.txt_4c_GetConta.Value  = ""
            loc_oPg2.cnt_4c_Compra.txt_4c_GetDconta.Value = ""
            loc_oPg2.cnt_4c_Compra.txt_4c_GetIndice.Value = 0
            loc_oPg2.cnt_4c_Compra.txt_4c_FwVenc.Value    = {}
            loc_oPg2.opt_4c_Opt_Formula.Value    = 2
            loc_oPg2.opt_4c_Opt_Comissao.Value   = 2
            loc_oPg2.opt_4c_Opt_Vencimento.Value = 2
            loc_oPg2.opt_4c_Opt_ApliTabD.Value   = 2
            THIS.this_cAntLPreco = ""
            THIS.this_cAntCPro   = ""
            THIS.this_cAntDPro   = ""
        CATCH TO loc_oErro
            MsgErro("Erro: " + loc_oErro.Message, "FormLpr.LimparCampos")
        ENDTRY
    ENDPROC

    *==========================================================================
    * HabilitarCampos - Habilita ou desabilita campos conforme modo e flags
    * par_lHabilitar: .T. = habilitar campos editaveis, .F. = somente leitura
    *==========================================================================
    PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPg2, loc_lEdita, loc_cEsc, loc_oErro, loc_lVisual, loc_lVenda
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2
        loc_cEsc = THIS.this_cPcEscolha

        TRY
            *-- When do legado: (INSERIR) Or (ALTERAR And Not Flags)
            loc_lEdita = (loc_cEsc = "INSERIR") OR (loc_cEsc = "ALTERAR" AND !THIS.this_oBusinessObject.this_lFlags)

            loc_oPg2.txt_4c_Emps.ReadOnly   = !loc_lEdita
            loc_oPg2.txt_4c_Lpreco.ReadOnly = !(loc_lEdita OR loc_cEsc = "PROCURAR")
            loc_oPg2.txt_4c_Fpg.ReadOnly    = !loc_lEdita
            loc_oPg2.txt_4c_Tabd.ReadOnly   = !loc_lEdita
            loc_oPg2.txt_4c_Juros.ReadOnly  = !loc_lEdita
            loc_oPg2.opt_4c_Opt_Formula.Enabled    = loc_lEdita
            loc_oPg2.opt_4c_Opt_Comissao.Enabled   = loc_lEdita
            loc_oPg2.opt_4c_Opt_Vencimento.Enabled = loc_lEdita
            loc_oPg2.opt_4c_Opt_ApliTabD.Enabled   = loc_lEdita
            WITH loc_oPg2.cnt_4c_Compra
                .txt_4c_GetIndice.ReadOnly = !loc_lEdita
                .txt_4c_GetConta.ReadOnly  = !loc_lEdita
                .txt_4c_GetDconta.ReadOnly = !loc_lEdita
                .txt_4c_FwVenc.ReadOnly    = !loc_lEdita
            ENDWITH

            *-- D:3150-3159 - visibilidade dos botoes por modo
            loc_lVisual = INLIST(loc_cEsc, "INSERIR", "ALTERAR")
            loc_lVenda  = (THIS.this_cCompVenda <> "C")
            loc_oPg2.cmd_4c_COPIA.Visible     = loc_lVisual AND loc_lVenda
            loc_oPg2.cmd_4c_INSERE.Visible    = loc_lVisual AND loc_lVenda
            loc_oPg2.cmd_4c_DELETE.Visible    = loc_lVisual AND loc_lVenda
            loc_oPg2.cmd_4c_Seleciona.Visible = loc_lVisual AND loc_lVenda
            loc_oPg2.cmd_4c_COPIA.Enabled     = loc_lEdita
            loc_oPg2.cmd_4c_INSERE.Enabled    = loc_lEdita
            loc_oPg2.cmd_4c_DELETE.Enabled    = loc_lEdita
            loc_oPg2.cmd_4c_Seleciona.Enabled = loc_lEdita
            loc_oPg2.cmd_4c_SelecionaC.Enabled = loc_lEdita
            loc_oPg2.cmd_4c_CmdVencimento.Visible = (loc_cEsc = "ALTERAR")
            loc_oPg2.cnt_4c_Vencimentos.Visible   = .F.
            loc_oPg2.cnt_4c_Vencimentos.Enabled   = .F.
            loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = .T.
            loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled  = .T.
        CATCH TO loc_oErro
            MsgErro("Erro: " + loc_oErro.Message, "FormLpr.HabilitarCampos")
        ENDTRY
    ENDPROC

    *==========================================================================
    * AjustarVendaCompra - bloco IF ThisForm.CompVenda = [C] do Init legado
    *==========================================================================
    PROTECTED PROCEDURE AjustarVendaCompra()
        LOCAL loc_oPg2, loc_lCompra
        loc_oPg2    = THIS.pgf_4c_Paginas.Page2
        loc_lCompra = (THIS.this_cCompVenda = "C")

        loc_oPg2.lbl_4c_Say1.Visible = !loc_lCompra
        loc_oPg2.lbl_4c_Say2.Visible = !loc_lCompra
        loc_oPg2.lbl_4c_Say5.Visible = !loc_lCompra
        loc_oPg2.lbl_4c_Say6.Visible = !loc_lCompra
        loc_oPg2.lbl_4c_Say7.Visible = !loc_lCompra
        loc_oPg2.lbl_4c_Say9.Visible = !loc_lCompra
        loc_oPg2.opt_4c_Opt_Comissao.Visible   = !loc_lCompra
        loc_oPg2.opt_4c_Opt_Formula.Visible    = !loc_lCompra
        loc_oPg2.opt_4c_Opt_Vencimento.Visible = !loc_lCompra
        loc_oPg2.opt_4c_Opt_ApliTabD.Visible   = !loc_lCompra
        loc_oPg2.txt_4c_Tabd.Visible           = !loc_lCompra
        loc_oPg2.txt_4c_Juros.Visible          = !loc_lCompra
        loc_oPg2.grd_4c_Grade.Visible          = !loc_lCompra
        loc_oPg2.grd_4c_GradeC.Visible         = loc_lCompra
        loc_oPg2.cmd_4c_SelecionaC.Visible     = loc_lCompra
        WITH loc_oPg2.cnt_4c_Compra
            .Visible = loc_lCompra
            .lbl_4c_CompraForn.Visible    = loc_lCompra
            .lbl_4c_CompraDataIni.Visible = loc_lCompra
            .lbl_4c_CompraIndice.Visible  = loc_lCompra
            .txt_4c_GetConta.Visible      = loc_lCompra
            .txt_4c_GetDconta.Visible     = loc_lCompra
            .txt_4c_FwVenc.Visible        = loc_lCompra
            .txt_4c_GetIndice.Visible     = loc_lCompra
        ENDWITH
    ENDPROC

    *-- Botao do painel de impressao (Cmd_excel/Cmd_Visual/Cmd_Imprimir/cmd_ok)
    PROCEDURE ConfigurarBotaoImp(par_oBotao, par_cCaption, par_cPicture, par_nLeft)
        WITH par_oBotao
            .Caption         = par_cCaption
            .Picture         = gc_4c_CaminhoIcones + par_cPicture
            .PicturePosition = 13
            .Top             = 3
            .Left            = par_nLeft
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .MousePointer    = 15
            .WordWrap        = .T.
            .Visible         = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * CarregarItens - Carrega SigCdLpi no cursor_4c_LprItens e vincula grids
    * par_cLprecos: codigo da lista; vazio = nova lista (cursor nao carregado)
    *==========================================================================
    PROTECTED PROCEDURE CarregarItens(par_cLprecos)
        LOCAL loc_oPg2, loc_oErro
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            *-- Desliga as grades ANTES de recriar o cursor (legado: RecordSource = '')
            loc_oPg2.grd_4c_Grade.RecordSource  = ""
            loc_oPg2.grd_4c_GradeC.RecordSource = ""
            THIS.this_oBusinessObject.CarregarItens(par_cLprecos, THIS.this_cCompVenda)
            THIS.VincularGrade()
            IF USED("cursor_4c_LprOriginal")
                USE IN cursor_4c_LprOriginal
            ENDIF
            IF THIS.this_cPcEscolha = "ALTERAR" AND USED("cursor_4c_LprItens")
                SELECT * FROM cursor_4c_LprItens INTO CURSOR cursor_4c_LprOriginal
            ENDIF
            *-- Legado: ALTERAR posiciona no fim; demais no inicio
            IF USED("cursor_4c_LprItens")
                IF THIS.this_cPcEscolha = "ALTERAR"
                    GO BOTTOM IN cursor_4c_LprItens
                ELSE
                    GO TOP IN cursor_4c_LprItens
                ENDIF
            ENDIF
            loc_oPg2.grd_4c_Grade.Refresh()
            loc_oPg2.grd_4c_GradeC.Refresh()
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar itens:" + CHR(13) + loc_oErro.Message, "FormLpr.CarregarItens")
        ENDTRY
    ENDPROC

    *==========================================================================
    * VincularGrade - Define RecordSource, ControlSources e Headers dos grids
    * Exibe grd_4c_GradeC em modo compra; grd_4c_Grade em modo venda
    *==========================================================================
    PROTECTED PROCEDURE VincularGrade()
        LOCAL loc_oPg2, loc_oGrid, loc_oErro, loc_nI
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            IF !USED("cursor_4c_LprItens")
                RETURN
            ENDIF
            IF THIS.this_cCompVenda = "C"
                loc_oGrid = loc_oPg2.grd_4c_GradeC
                loc_oGrid.ColumnCount  = 7
                loc_oGrid.RecordSource = "cursor_4c_LprItens"
                loc_oGrid.Column1.ControlSource = "cursor_4c_LprItens.cpros"
                loc_oGrid.Column2.ControlSource = "cursor_4c_LprItens.dpros"
                loc_oGrid.Column3.ControlSource = "cursor_4c_LprItens.reffs"
                loc_oGrid.Column4.ControlSource = "cursor_4c_LprItens.ean13"
                loc_oGrid.Column5.ControlSource = "cursor_4c_LprItens.pvens"
                loc_oGrid.Column6.ControlSource = "cursor_4c_LprItens.moevs"
                loc_oGrid.Column7.ControlSource = "cursor_4c_LprItens.pcuss"
                loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "d. Produto"
                loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o do Produto"
                loc_oGrid.Column3.Header1.Caption = "Ref.Fornecedor"
                loc_oGrid.Column4.Header1.Caption = "EAN"
                loc_oGrid.Column5.Header1.Caption = "Custo Atual"
                loc_oGrid.Column6.Header1.Caption = "Moe"
                loc_oGrid.Column7.Header1.Caption = "Custo Novo"
                *-- Grid.ReadOnly = .F. propaga: 1..6 voltam a ReadOnly DEPOIS dele (When = .F. no legado)
                loc_oGrid.ReadOnly = .F.
                FOR loc_nI = 1 TO 6
                    loc_oGrid.Columns(loc_nI).ReadOnly = .T.
                ENDFOR
                THIS.InstalarCelula(loc_oGrid.Column7, "custo", "9999999.999", 0)
                loc_oGrid.ScrollBars = 2
                loc_oGrid.Column5.InputMask = "9999999.999"
                loc_oGrid.RowHeight = 17
                THIS.FontesGrade(loc_oGrid, "Arial")
                loc_oGrid.Column1.Width = 108
                loc_oGrid.Column2.Width = 160
                loc_oGrid.Column3.Width = 115
                loc_oGrid.Column4.Width = 98
                loc_oGrid.Column5.Width = 85
                loc_oGrid.Column6.Width = 31
                loc_oGrid.Column7.Width = 85
            ELSE
                loc_oGrid = loc_oPg2.grd_4c_Grade
                loc_oGrid.ColumnCount  = 9
                loc_oGrid.RecordSource = "cursor_4c_LprItens"
                loc_oGrid.Column1.ControlSource = "cursor_4c_LprItens.cpros"
                loc_oGrid.Column2.ControlSource = "cursor_4c_LprItens.dpros"
                loc_oGrid.Column3.ControlSource = "cursor_4c_LprItens.pvens"
                loc_oGrid.Column4.ControlSource = "cursor_4c_LprItens.moevs"
                loc_oGrid.Column5.ControlSource = "cursor_4c_LprItens.comiss"
                loc_oGrid.Column6.ControlSource = "cursor_4c_LprItens.vencis"
                loc_oGrid.Column7.ControlSource = "cursor_4c_LprItens.vencfs"
                loc_oGrid.Column8.ControlSource = "cursor_4c_LprItens.ccontroles"
                loc_oGrid.Column9.ControlSource = "cursor_4c_LprItens.precode"
                loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "d. Produto"
                loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o do Produto"
                loc_oGrid.Column3.Header1.Caption = "Pr. Venda"
                loc_oGrid.Column4.Header1.Caption = "Moe"
                loc_oGrid.Column5.Header1.Caption = "Comiss."
                loc_oGrid.Column6.Header1.Caption = "Venc. Inicial"
                loc_oGrid.Column7.Header1.Caption = "Venc. Final"
                loc_oGrid.Column8.Header1.Caption = "C"
                loc_oGrid.Column9.Header1.Caption = "Pr. De"
                loc_oGrid.ReadOnly = .F.
                THIS.InstalarCelulasProduto(loc_oGrid)
                THIS.InstalarCelula(loc_oGrid.Column3, "pvens", "9999,999.99", 0)
                THIS.InstalarCelula(loc_oGrid.Column4, "moevs", "", 3)
                THIS.InstalarCelula(loc_oGrid.Column5, "comiss", "999.99", 0)
                THIS.InstalarCelula(loc_oGrid.Column6, "vencis", "", 0)
                THIS.InstalarCelula(loc_oGrid.Column7, "vencfs", "", 0)
                THIS.InstalarCelula(loc_oGrid.Column8, "ccontroles", "", 1)
                THIS.InstalarCelula(loc_oGrid.Column9, "precode", "9999,999.99", 0)
                *-- ColumnOrder TROCA com a coluna que ja esta na posicao: a sequencia abaixo
                *-- produz Cod/Descr/Pr.De/Pr.Venda/Moe/Comiss/VencI/VencF/C como no SCX
                loc_oGrid.Column9.ColumnOrder = 3
                loc_oGrid.Column3.ColumnOrder = 4
                loc_oGrid.Column4.ColumnOrder = 5
                loc_oGrid.Column5.ColumnOrder = 6
                loc_oGrid.Column6.ColumnOrder = 7
                loc_oGrid.Column7.ColumnOrder = 8
                loc_oGrid.Column8.ColumnOrder = 9
                loc_oGrid.ScrollBars = 2
                loc_oGrid.RowHeight = 17
                THIS.FontesGrade(loc_oGrid, "Tahoma")
                loc_oGrid.Column8.Visible = (ALLTRIM(THIS.this_oBusinessObject.this_cTpInstalas) == "T")
                *-- Width por ultimo (regra #41)
                loc_oGrid.Column1.Width = 108
                loc_oGrid.Column2.Width = 273
                loc_oGrid.Column3.Width = 100
                loc_oGrid.Column4.Width = 25
                loc_oGrid.Column5.Width = 45
                loc_oGrid.Column6.Width = 73
                loc_oGrid.Column7.Width = 73
                loc_oGrid.Column8.Width = 15
                loc_oGrid.Column9.Width = 100
            ENDIF
            loc_oGrid.Refresh()
        CATCH TO loc_oErro
            MsgErro("Erro ao vincular grade:" + CHR(13) + loc_oErro.Message, "FormLpr.VincularGrade")
        ENDTRY
    ENDPROC

    *-- Fontes do dump: celulas Courier New 8 (Column8 Arial), cabecalho conforme a grade
    PROTECTED PROCEDURE FontesGrade(par_oGrid, par_cFonteHeader)
        LOCAL loc_nI, loc_oCol
        par_oGrid.FontName = "Arial"
        par_oGrid.FontSize = 8
        FOR loc_nI = 1 TO par_oGrid.ColumnCount
            loc_oCol = par_oGrid.Columns(loc_nI)
            loc_oCol.FontName = IIF(UPPER(loc_oCol.Name) = "COLUMN8", "Arial", "Courier New")
            loc_oCol.FontSize = 8
            loc_oCol.Movable   = .F.
            loc_oCol.Resizable = .F.
            loc_oCol.Header1.FontName  = par_cFonteHeader
            loc_oCol.Header1.FontSize  = 8
            loc_oCol.Header1.Alignment = 2
        ENDFOR
    ENDPROC

    *-- Poe TextBoxCelulaLpr_4c na coluna (idempotente). Mascara DEPOIS do ControlSource.
    PROTECTED PROCEDURE InstalarCelula(par_oCol, par_cCampo, par_cMask, par_nMax)
        IF !PEMSTATUS(par_oCol, "txt_4c_Celula", 5)
            par_oCol.AddObject("txt_4c_Celula", "TextBoxCelulaLpr_4c")
        ENDIF
        WITH par_oCol.txt_4c_Celula
            .this_cCampo = par_cCampo
            .FontName    = IIF(par_cCampo = "ccontroles", "Arial", "Courier New")
            .FontSize    = 8
            .BorderStyle = 0
            .Margin      = 0
            .Visible     = .T.
            IF !EMPTY(par_cMask)
                .InputMask = par_cMask
            ENDIF
            IF par_nMax > 0
                .MaxLength = par_nMax
            ENDIF
        ENDWITH
        par_oCol.CurrentControl = "txt_4c_Celula"
        par_oCol.Sparse         = .F.
        par_oCol.ReadOnly       = .F.
    ENDPROC

    *-- Header.Click da GradeC (legado: Set Order + cabecalho verde)
    PROCEDURE GradeCOrdenarCpros()
        THIS.OrdenarGradeC("cpros", 1)
    ENDPROC

    PROCEDURE GradeCOrdenarDpros()
        THIS.OrdenarGradeC("dpros", 2)
    ENDPROC

    PROCEDURE GradeCOrdenarReffs()
        THIS.OrdenarGradeC("reffs", 3)
    ENDPROC

    PROCEDURE OrdenarGradeC(par_cTag, par_nColuna)
        LOCAL loc_oGrid, loc_nI
        IF !USED("cursor_4c_LprItens") OR UPPER(ORDER("cursor_4c_LprItens")) == UPPER(par_cTag)
            RETURN
        ENDIF
        SELECT cursor_4c_LprItens
        SET ORDER TO TAG (par_cTag)
        loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_GradeC
        FOR loc_nI = 1 TO 3
            loc_oGrid.Columns(loc_nI).Header1.BackColor = IIF(loc_nI = par_nColuna, RGB(220, 255, 220), RGB(236, 233, 216))
        ENDFOR
        loc_oGrid.Refresh()
    ENDPROC

    *==========================================================================
    * BtnINSEREClick - Insere linha em branco no cursor de itens da lista
    *==========================================================================
    PROCEDURE BtnINSEREClick()
        LOCAL loc_oPg2, loc_nRecno, loc_oErro
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            IF USED("cursor_4c_LprItens")
                SELECT cursor_4c_LprItens
                loc_nRecno = RECNO()
                IF !SEEK(SPACE(14), "cursor_4c_LprItens", "cpros")
                    INSERT INTO cursor_4c_LprItens (lprecos, ordems, vencis, vencfs) ;
                        VALUES (ALLTRIM(loc_oPg2.txt_4c_Lpreco.Value), CHR(255), {}, {})
                    GO BOTTOM
                ELSE
                    GO loc_nRecno
                ENDIF
                loc_oPg2.grd_4c_Grade.Refresh()
                loc_oPg2.grd_4c_Grade.Column1.SetFocus()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir item:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnINSEREClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnDELETEClick - Marca item atual como excluido no cursor de itens
    *==========================================================================
    PROCEDURE BtnDELETEClick()
        LOCAL loc_oPg2, loc_oErro
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            IF !EMPTY(loc_oPg2.txt_4c_Lpreco.Value) AND INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR") ;
               AND USED("cursor_4c_LprItens") AND !EOF("cursor_4c_LprItens")
                IF !EMPTY(cursor_4c_LprItens.cpros) AND ;
                   THIS.this_oBusinessObject.ChecaGrpVenda(cursor_4c_LprItens.cpros)
                    SELECT cursor_4c_LprItens
                    DELETE
                    IF !EOF()
                        SKIP
                        SKIP -1
                    ENDIF
                    loc_oPg2.grd_4c_Grade.Refresh()
                    loc_oPg2.grd_4c_Grade.SetFocus()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir item:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnDELETEClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnCOPIAClick - Duplica o item atual no cursor de itens
    *==========================================================================
    PROCEDURE BtnCOPIAClick()
        LOCAL loc_oPg2, loc_cLpreco, loc_oSlp, loc_oErro
        loc_oPg2    = THIS.pgf_4c_Paginas.Page2
        loc_cLpreco = ALLTRIM(loc_oPg2.txt_4c_Lpreco.Value)
        loc_oSlp    = .NULL.

        IF EMPTY(loc_cLpreco) OR !INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
            RETURN
        ENDIF

        TRY
            THIS.PrepararCursorSlp()
            loc_oSlp = CREATEOBJECT("FormSigPrSlp", THIS, loc_cLpreco)
        CATCH TO loc_oErro
            MsgErro("Erro ao abrir sele" + CHR(231) + CHR(227) + "o de lista:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnCOPIAClick")
            loc_oSlp = .NULL.
        ENDTRY

        *-- Show modal FORA do TRY (regra #29). O legado esconde ThisForm antes do Do Form;
        *-- aqui nao: esconder form modal encerra o Show() de quem o abriu no menu.
        IF VARTYPE(loc_oSlp) = "O"
            loc_oSlp.Show()
            loc_oSlp = .NULL.
        ENDIF

        TRY
            THIS.MesclarItensSlp()
        CATCH TO loc_oErro
            MsgErro("Erro ao copiar itens:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnCOPIAClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * PrepararCursorSlp / MesclarItensSlp - FormSigPrSlp grava no alias CrSigCdLpi,
    * com tag CPros e vencis/vencfs T (Insert From MemVar da SigCdLpi). O cursor de
    * trabalho aqui tem datas D, por isso a ponte, em vez de um USE AGAIN.
    *==========================================================================
    PROCEDURE PrepararCursorSlp()
        LOCAL loc_nArea
        loc_nArea = SELECT()
        IF USED("CrSigCdLpi")
            USE IN CrSigCdLpi
        ENDIF
        CREATE CURSOR CrSigCdLpi (cidchaves c(20), lprecos c(30), cpros c(14), dpros c(65), reffs c(40), ;
            ean13 n(13,0), pcuss n(16,6), moevs c(3), pvens n(16,6), vencis t NULL, vencfs t NULL, ;
            comiss n(6,2), cgrus c(3), flagutabs l, ordems c(1), ccontroles c(1), precode n(12,5), lNovo4c l)
        INDEX ON cpros TAG CPros
        SELECT cursor_4c_LprItens
        SCAN FOR !EMPTY(cursor_4c_LprItens.cpros)
            INSERT INTO CrSigCdLpi (cpros, cidchaves, lNovo4c) VALUES (cursor_4c_LprItens.cpros, cursor_4c_LprItens.cidchaves, .F.)
            SELECT cursor_4c_LprItens
        ENDSCAN
        *-- Area livre: a grade do FormSigPrSlp nasce sem RecordSource e liga na area corrente;
        *-- com um cursor aberto, o CheckBox da Column1 estoura Data type mismatch no AddObject
        SELECT 0
    ENDPROC

    PROCEDURE MesclarItensSlp()
        LOCAL loc_lLegado
        IF !USED("CrSigCdLpi")
            RETURN
        ENDIF
        SELECT CrSigCdLpi
        SCAN
            IF !SEEK(CrSigCdLpi.cpros, "cursor_4c_LprItens", "cpros")
                INSERT INTO cursor_4c_LprItens (cidchaves, lprecos, cpros, dpros, reffs, ean13, pcuss, moevs, pvens, ;
                    vencis, vencfs, comiss, cgrus, flagutabs, ccontroles, precode) ;
                    VALUES (CrSigCdLpi.cidchaves, CrSigCdLpi.lprecos, CrSigCdLpi.cpros, CrSigCdLpi.dpros, ;
                    NVL(CrSigCdLpi.reffs, ""), NVL(CrSigCdLpi.ean13, 0), NVL(CrSigCdLpi.pcuss, 0), CrSigCdLpi.moevs, ;
                    CrSigCdLpi.pvens, ConverterParaData(CrSigCdLpi.vencis), ConverterParaData(CrSigCdLpi.vencfs), ;
                    CrSigCdLpi.comiss, CrSigCdLpi.cgrus, CrSigCdLpi.flagutabs, NVL(CrSigCdLpi.ccontroles, ""), ;
                    NVL(CrSigCdLpi.precode, 0))
            ENDIF
            SELECT CrSigCdLpi
        ENDSCAN
        USE IN CrSigCdLpi
        GO TOP IN cursor_4c_LprItens
        THIS.pgf_4c_Paginas.Page2.grd_4c_Grade.Refresh()
    ENDPROC

    *==========================================================================
    * BtnSelecionaClick - Abre browser de produtos para adicionar item a lista
    *==========================================================================
    PROCEDURE BtnSelecionaClick()
        LOCAL loc_oPg2, loc_oErro, loc_cCaption
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        IF EMPTY(loc_oPg2.txt_4c_Lpreco.Value) OR !INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
            RETURN
        ENDIF

        TRY
            IF THIS.this_cCompVenda = "C"
                *-- carregaitens: todos os produtos do fornecedor + indice
                THIS.this_oBusinessObject.CarregarProdutosFornecedor( ;
                    loc_oPg2.cnt_4c_Compra.txt_4c_GetConta.Value, ;
                    loc_oPg2.cnt_4c_Compra.txt_4c_GetIndice.Value, ;
                    loc_oPg2.cnt_4c_Compra.txt_4c_FwVenc.Value, ;
                    ALLTRIM(loc_oPg2.txt_4c_Lpreco.Value))
                loc_oPg2.grd_4c_GradeC.Refresh()
                loc_oPg2.grd_4c_GradeC.Column7.SetFocus()
            ELSE
                *-- Do Form SigOpSep With ThisForm: form legado NAO esta no acervo
                MsgAviso("Sele" + CHR(231) + CHR(227) + "o de produtos (SigOpSep) n" + CHR(227) + ;
                         "o est" + CHR(225) + " dispon" + CHR(237) + "vel: a tela legada n" + CHR(227) + ;
                         "o existe no acervo migrado. Use Inserir.", "Aviso")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao selecionar produto:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnSelecionaClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnCmdVencimentoClick - Exibe ou oculta o painel de vencimento em massa
    *==========================================================================
    PROCEDURE BtnCmdVencimentoClick()
        LOCAL loc_oErro
        TRY
            THIS.HabilitarPaginaDados(.F.)
            WITH THIS.pgf_4c_Paginas.Page2.cnt_4c_Vencimentos
                .Visible = .T.
                .Enabled = .T.
                .txt_4c_GetVencs.SetFocus()
            ENDWITH
        CATCH TO loc_oErro
            MsgErro("Erro: " + loc_oErro.Message, "FormLpr.BtnCmdVencimentoClick")
        ENDTRY
    ENDPROC

    *-- cmdVencimento/cmdSalva: habilita ou desabilita tudo menos o painel
    PROTECTED PROCEDURE HabilitarPaginaDados(par_lEnabled)
        LOCAL loc_oPg2, loc_nI
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2
        FOR loc_nI = 1 TO loc_oPg2.ControlCount
            IF UPPER(loc_oPg2.Controls(loc_nI).Name) <> "CNT_4C_VENCIMENTOS"
                loc_oPg2.Controls(loc_nI).Enabled = par_lEnabled
            ENDIF
        ENDFOR
        IF par_lEnabled
            THIS.HabilitarCampos(.T.)
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnSalvaVencimentoClick - Aplica data de vencimento a todos os itens
    *==========================================================================
    PROCEDURE BtnSalvaVencimentoClick()
        LOCAL loc_oPg2, loc_dVenc, loc_lPode, loc_oErro
        loc_oPg2  = THIS.pgf_4c_Paginas.Page2
        loc_dVenc = loc_oPg2.cnt_4c_Vencimentos.txt_4c_GetVencs.Value

        IF EMPTY(loc_dVenc)
            MsgErro("Data Inv" + CHR(225) + "lida!!!", "Aten" + CHR(231) + CHR(227) + "o")
            RETURN
        ENDIF

        TRY
            loc_lPode = .T.
            SELECT cursor_4c_LprItens
            SCAN FOR loc_lPode
                loc_lPode = THIS.this_oBusinessObject.ChecaGrpVenda(cursor_4c_LprItens.cpros)
                SELECT cursor_4c_LprItens
            ENDSCAN
            IF loc_lPode
                *-- Update crSigCdLpi Set Vencfs = ldDat (so no cursor: grava no Confirmar)
                REPLACE ALL vencfs WITH loc_dVenc IN cursor_4c_LprItens
                GO TOP IN cursor_4c_LprItens
                MsgInfo("Vencimentos Alterados Para " + DTOC(loc_dVenc) + " !!!", "Aten" + CHR(231) + CHR(227) + "o")
                THIS.HabilitarPaginaDados(.T.)
                loc_oPg2.grd_4c_Grade.Refresh()
                loc_oPg2.grd_4c_GradeC.Refresh()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao aplicar vencimento:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnSalvaVencimentoClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnFechaVencimentoClick - Oculta o painel de vencimento sem salvar
    *==========================================================================
    PROCEDURE BtnFechaVencimentoClick()
        LOCAL loc_oErro
        TRY
            THIS.HabilitarPaginaDados(.T.)
        CATCH TO loc_oErro
            MsgErro("Erro: " + loc_oErro.Message, "FormLpr.BtnFechaVencimentoClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnSelecionaCClick - Selecionar Produtos (modo compra, Visible=.F. padrao)
    * Reutiliza logica de BtnSelecionaClick adaptada para compra
    *==========================================================================
    PROCEDURE BtnSelecionaCClick()
        THIS.BtnSelecionaClick()
    ENDPROC

    *==========================================================================
    * GradeAfterRowColChange - AfterRowColChange de grd_4c_Grade/grd_4c_GradeC
    * Legado (Grade/GradeC.AfterRowColChange): so limpa as caixas de busca.
    * A validacao do produto NAO mora aqui: nColIndex eh a coluna de DESTINO, e
    * com "IF par_nColIndex = 1" o lookup so rodava ao ENTRAR na coluna 1,
    * validando a linha de destino (Erro191/regra #46). Ela esta no Valid da
    * celula (TextBoxProdutoLpr_4c -> ValidarProdutoGrade).
    *==========================================================================
    PROCEDURE GradeAfterRowColChange(par_nColIndex)
        LOCAL loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            loc_oPg2.txt_4c_Txtcpros.Value = ""
            loc_oPg2.txt_4c_Txtdpros.Value = ""
            loc_oPg2.txt_4c_Txtcpros.Refresh()
            loc_oPg2.txt_4c_Txtdpros.Refresh()
        CATCH TO loException
            MsgErro(loException.Message, "FormLpr.GradeAfterRowColChange")
        ENDTRY
    ENDPROC

    *==========================================================================
    * InstalarCelulasProduto - poe TextBoxProdutoLpr_4c nas colunas Codigo (1) e
    * Descricao (2) da grade de VENDA. Chamado no VincularGrade: o ColumnCount/
    * RecordSource de la pode recriar as colunas, entao reinstala sempre que
    * faltar (idempotente). CurrentControl + Sparse = .F. (regra #18).
    *==========================================================================
    PROTECTED PROCEDURE InstalarCelulasProduto(par_oGrid)
        LOCAL loc_nCol, loc_oCol
        FOR loc_nCol = 1 TO 2
            loc_oCol = par_oGrid.Columns(loc_nCol)
            IF !PEMSTATUS(loc_oCol, "txt_4c_Produto", 5)
                loc_oCol.AddObject("txt_4c_Produto", "TextBoxProdutoLpr_4c")
            ENDIF
            WITH loc_oCol.txt_4c_Produto
                .this_cCampo = IIF(loc_nCol = 1, "cpros", "dpros")
                .FontName    = "Courier New"
                .FontSize    = 8
                .BorderStyle = 0
                .Margin      = 0
                .MaxLength   = IIF(loc_nCol = 1, 14, 65)   && cpros c(14) / dpros c(65) no schema
                IF loc_nCol = 1
                    .InputMask = "!!!!!!!!!!!!!!"
                ENDIF
                .Visible     = .T.
            ENDWITH
            loc_oCol.CurrentControl = "txt_4c_Produto"
            loc_oCol.Sparse         = .F.
        ENDFOR
    ENDPROC

    *==========================================================================
    * PodeEditarProdutoGrade - When de Grade.Column1/Column2.Text1 do legado:
    *   Empty(cpros) And pcEscolha = INSERIR  Or  (pcEscolha = ALTERAR And !Flags)
    *==========================================================================
    PROCEDURE PodeEditarProdutoGrade()
        LOCAL loc_lPode
        loc_lPode = .F.
        IF USED("cursor_4c_LprItens") AND !EOF("cursor_4c_LprItens")
            loc_lPode = (EMPTY(cursor_4c_LprItens.cpros) AND THIS.this_cPcEscolha = "INSERIR") OR ;
                        (THIS.this_cPcEscolha = "ALTERAR" AND !THIS.this_oBusinessObject.this_lFlags)
        ENDIF
        RETURN loc_lPode
    ENDPROC

    *==========================================================================
    * PodeEditarCelula - When das demais celulas (transcrito coluna a coluna).
    * "A Or B And C" do legado: AND liga antes do OR.
    *==========================================================================
    PROCEDURE PodeEditarCelula(par_cCampo)
        LOCAL loc_lIns, loc_lAlt, loc_lVazio, loc_lPode
        IF !USED("cursor_4c_LprItens") OR EOF("cursor_4c_LprItens")
            RETURN .F.
        ENDIF
        loc_lIns   = (THIS.this_cPcEscolha = "INSERIR")
        loc_lAlt   = (THIS.this_cPcEscolha = "ALTERAR" AND !THIS.this_oBusinessObject.this_lFlags)
        loc_lVazio = EMPTY(cursor_4c_LprItens.cpros)
        DO CASE
            CASE par_cCampo = "pvens"
                loc_lPode = loc_lIns OR loc_lAlt
            CASE INLIST(par_cCampo, "moevs", "comiss", "ccontroles")
                loc_lPode = loc_lIns OR (loc_lAlt AND !loc_lVazio)
            CASE INLIST(par_cCampo, "vencis", "vencfs", "custo")
                loc_lPode = INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR") AND !loc_lVazio
            OTHERWISE      && precode: sem When no legado; Visualizar nao edita
                loc_lPode = INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
        ENDCASE
        RETURN loc_lPode
    ENDPROC

    *-- GotFocus: This.Tag guarda o valor de entrada (usado pelo ChecaGrpVenda)
    PROCEDURE TagCelula(par_cCampo, par_uValor)
        LOCAL loc_cTag
        DO CASE
            CASE INLIST(par_cCampo, "vencis", "vencfs")
                loc_cTag = DTOS(par_uValor)
            CASE par_cCampo = "pvens"
                loc_cTag = STR(par_uValor, 12, 4)
            CASE par_cCampo = "moevs"
                loc_cTag = PADR(par_uValor, 3)
            OTHERWISE
                loc_cTag = ""
        ENDCASE
        RETURN loc_cTag
    ENDPROC

    *==========================================================================
    * ValidarCelula - Valid das celulas (transcrito). fArredondamento do Pr. Venda
    * nao existe no acervo: calculo nao ganha stub (regra #27), o valor fica como digitado.
    *==========================================================================
    PROCEDURE ValidarCelula(par_oTxt)
        LOCAL loc_cCampo, loc_lOk, loc_oBusca, loc_oErro, loc_lMudou
        loc_cCampo = par_oTxt.this_cCampo
        loc_lOk    = .T.
        TRY
            loc_lMudou = !(par_oTxt.Tag == THIS.TagCelula(loc_cCampo, par_oTxt.Value))
            DO CASE
                CASE loc_cCampo = "pvens"
                    IF loc_lMudou AND !THIS.this_oBusinessObject.ChecaGrpVenda(cursor_4c_LprItens.cpros)
                        loc_lOk = .F.
                    ELSE
                        IF par_oTxt.Value < 0
                            MsgAviso("Pre" + CHR(231) + "o de Venda Inv" + CHR(225) + "lido !!!", "")
                            par_oTxt.Value = 0
                            loc_lOk = .F.
                        ENDIF
                    ENDIF
                CASE loc_cCampo = "moevs"
                    IF !EMPTY(par_oTxt.Value)
                        IF loc_lMudou AND !THIS.this_oBusinessObject.ChecaGrpVenda(cursor_4c_LprItens.cpros)
                            loc_lOk = .F.
                        ELSE
                            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdMoe", ;
                                "cursor_4c_LprBusMoe", "cmoes", ALLTRIM(par_oTxt.Value), "Moedas")
                            IF VARTYPE(loc_oBusca) = "O"
                                IF !loc_oBusca.this_lAchouRegistro
                                    loc_oBusca.mAddColuna("cmoes", "XXXXXX", "C" + CHR(243) + "digo")
                                    loc_oBusca.mAddColuna("dmoes", "", "Descri" + CHR(231) + CHR(227) + "o")
                                    loc_oBusca.Show()
                                ENDIF
                                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_LprBusMoe")
                                    par_oTxt.Value = cursor_4c_LprBusMoe.cmoes
                                ELSE
                                    par_oTxt.Value = ""
                                ENDIF
                                loc_oBusca.Release()
                            ENDIF
                            IF USED("cursor_4c_LprBusMoe")
                                USE IN cursor_4c_LprBusMoe
                            ENDIF
                        ENDIF
                    ENDIF
                CASE loc_cCampo = "comiss"
                    IF par_oTxt.Value < 0
                        MsgAviso("Valor de Comiss" + CHR(227) + "o Inv" + CHR(225) + "lido !!!", "")
                        par_oTxt.Value = 0
                        loc_lOk = .F.
                    ENDIF
                CASE INLIST(loc_cCampo, "vencis", "vencfs")
                    IF loc_lMudou AND !THIS.this_oBusinessObject.ChecaGrpVenda(cursor_4c_LprItens.cpros)
                        loc_lOk = .F.
                    ELSE
                        IF par_oTxt.Value < cursor_4c_LprItens.vencis
                            MsgAviso("Vencimento Inv" + CHR(225) + "lido !!!", "")
                            loc_lOk = .F.
                        ENDIF
                    ENDIF
                CASE loc_cCampo = "custo"
                    IF par_oTxt.Value < 0
                        MsgAviso("Valor Inv" + CHR(225) + "lido !!!", "")
                        loc_lOk = .F.
                    ENDIF
            ENDCASE
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormLpr.ValidarCelula")
        ENDTRY
        RETURN loc_lOk
    ENDPROC

    *-- Option1 sem fonte definida saia maior que o Option2 (SCX: Tahoma 8 nos dois)
    PROTECTED PROCEDURE AjustarFonteOpcoes()
        LOCAL loc_oPg, loc_nI, loc_nB, loc_oObj
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        FOR loc_nI = 1 TO loc_oPg.ControlCount
            loc_oObj = loc_oPg.Controls(loc_nI)
            IF UPPER(loc_oObj.BaseClass) = "OPTIONGROUP"
                FOR loc_nB = 1 TO loc_oObj.ButtonCount
                    loc_oObj.Buttons(loc_nB).FontName = "Tahoma"
                    loc_oObj.Buttons(loc_nB).FontSize = 8
                ENDFOR
            ENDIF
        ENDFOR
    ENDPROC

    *==========================================================================
    * ValidarProdutoGrade - Valid das celulas Codigo/Descricao da grade de venda
    * Transcreve Grade.Column1.Text1.Valid (busca por cpros) e Column2.Text1.Valid
    * (busca por dpros) do legado. O valor digitado esta em par_oTxt.Value - o
    * cursor so recebe DEPOIS do Valid; o resultado volta para par_oTxt.Value.
    * Retorno .F. = fica na celula (legado: Return .F. / Return 0).
    *==========================================================================
    PROCEDURE ValidarProdutoGrade(par_oTxt)
        LOCAL loc_cCampo, loc_cValor, loc_lRetorno, loc_oBusca, loc_lEscolheu
        LOCAL loc_nRecno, loc_nDup, loc_cCpros, loc_oGrid
        loc_cCampo   = par_oTxt.this_cCampo
        loc_cValor   = ALLTRIM(NVL(par_oTxt.Value, ""))
        loc_lRetorno = .T.

        IF !USED("cursor_4c_LprItens") OR EOF("cursor_4c_LprItens")
            RETURN .T.
        ENDIF
        *-- Legado: If This.Value = ThisForm.AntCPro/AntDPro -> Return
        IF loc_cValor == ALLTRIM(par_oTxt.this_cValorAnterior)
            RETURN .T.
        ENDIF

        loc_oGrid = par_oTxt.Parent.Parent
        TRY
            SELECT cursor_4c_LprItens
            loc_nRecno = RECNO()

            DO CASE
            CASE EMPTY(loc_cValor) AND loc_cCampo = "cpros"
                *-- Codigo apagado: limpa a linha (ordems CHR(255) = linha vazia, vai ao fim)
                IF !EMPTY(par_oTxt.this_cValorAnterior)
                    REPLACE dpros WITH "", pvens WITH 0, precode WITH 0, moevs WITH "", ;
                            comiss WITH 0, ordems WITH CHR(255) IN cursor_4c_LprItens
                ENDIF

            CASE EMPTY(loc_cValor)
                *-- Descricao apagada: o legado nao faz nada

            OTHERWISE
                *-- Descricao: produto ja na lista (Seek em dpros, prefixo)
                IF loc_cCampo = "dpros"
                    LOCATE FOR dpros = loc_cValor AND RECNO() <> loc_nRecno
                    IF FOUND()
                        MsgAviso("Produto " + ALLTRIM(cursor_4c_LprItens.cpros) + " j" + CHR(225) + ;
                                 " cadastrado nessa Lista de Pre" + CHR(231) + "os !!!", "Aten" + CHR(231) + CHR(227) + "o")
                        par_oTxt.Value = ""
                        loc_lRetorno   = .F.
                    ENDIF
                    GO loc_nRecno IN cursor_4c_LprItens
                ENDIF

                IF loc_lRetorno
                    loc_lEscolheu = .F.
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdPro", ;
                        "cursor_4c_BuscaProdGrade", loc_cCampo, loc_cValor, "Produtos")
                    IF VARTYPE(loc_oBusca) = "O"
                        IF !loc_oBusca.this_lAchouRegistro
                            IF loc_cCampo = "cpros"
                                loc_oBusca.mAddColuna("cpros", "", "C" + CHR(243) + "digo")
                                loc_oBusca.mAddColuna("dpros", "", "Descri" + CHR(231) + CHR(227) + "o")
                            ELSE
                                loc_oBusca.mAddColuna("dpros", "", "Descri" + CHR(231) + CHR(227) + "o")
                                loc_oBusca.mAddColuna("cpros", "", "C" + CHR(243) + "digo")
                            ENDIF
                            loc_oBusca.Show()
                        ENDIF
                        loc_lEscolheu = loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaProdGrade")
                        loc_oBusca.Release()
                    ENDIF

                    IF loc_lEscolheu
                        loc_cCpros = cursor_4c_BuscaProdGrade.cpros
                        *-- Legado: grupo bloqueado so quando o produto MUDOU (This.Tag)
                        IF !(par_oTxt.Tag == PADR(loc_cValor, par_oTxt.MaxLength)) ;
                           AND !THIS.this_oBusinessObject.ChecaGrpVenda(loc_cCpros)
                            loc_lRetorno = .F.
                        ELSE
                            *-- pvens sem fArredondamento: funcao global do legado
                            *-- (SIGFUNCS) nao portada; eh CALCULO, nao ganha stub
                            *-- (regra #27). Pendencia registrada no Erro191-FormLpr.
                            REPLACE cpros   WITH loc_cCpros, ;
                                    cgrus   WITH cursor_4c_BuscaProdGrade.cgrus, ;
                                    ordems  WITH "", ;
                                    dpros   WITH cursor_4c_BuscaProdGrade.dpros, ;
                                    pvens   WITH NVL(cursor_4c_BuscaProdGrade.pvens, 0), ;
                                    moevs   WITH NVL(cursor_4c_BuscaProdGrade.moevs, ""), ;
                                    precode WITH NVL(cursor_4c_BuscaProdGrade.precode, 0) ;
                                    IN cursor_4c_LprItens
                            par_oTxt.Value = ALLTRIM(EVALUATE("cursor_4c_BuscaProdGrade." + loc_cCampo))
                        ENDIF
                    ELSE
                        par_oTxt.Value = ""     && legado: LastKey() = 27 -> This.Value = ''
                    ENDIF
                    IF USED("cursor_4c_BuscaProdGrade")
                        USE IN cursor_4c_BuscaProdGrade
                    ENDIF
                ENDIF

                *-- Codigo: produto repetido na lista (legado: Select ... Where Recno() <> lnRecno)
                IF loc_lRetorno AND loc_cCampo = "cpros" AND !EMPTY(par_oTxt.Value)
                    SELECT cursor_4c_LprItens
                    COUNT FOR cpros = PADR(par_oTxt.Value, 14) AND RECNO() <> loc_nRecno TO loc_nDup
                    GO loc_nRecno IN cursor_4c_LprItens
                    IF loc_nDup > 0
                        MsgAviso("O Produto " + CHR(34) + ALLTRIM(par_oTxt.Value) + CHR(34) + " J" + CHR(225) + ;
                                 " Est" + CHR(225) + " Em Uso Nesta Lista!!!", "Aten" + CHR(231) + CHR(227) + "o!!!")
                        par_oTxt.Value = SPACE(14)
                        loc_lRetorno   = .F.     && legado: Return 0 - fica na celula
                        *-- Desvio consciente: o legado ja tinha feito o Replace e
                        *-- deixava descricao/preco do produto RECUSADO na linha;
                        *-- aqui a linha volta a ficar vazia (ordems CHR(255) = vazia)
                        REPLACE cpros WITH "", cgrus WITH "", dpros WITH "", pvens WITH 0, ;
                                moevs WITH "", precode WITH 0, ordems WITH CHR(255) IN cursor_4c_LprItens
                    ENDIF
                ENDIF
            ENDCASE

            par_oTxt.this_cValorAnterior = par_oTxt.Value
            loc_oGrid.Refresh()
        CATCH TO loException
            MsgErro(loException.Message, "FormLpr.ValidarProdutoGrade")
        ENDTRY

        RETURN loc_lRetorno
    ENDPROC

    *==========================================================================
    * CarregarLista - Carrega lista de SigCdLpc no Grid da Page1
    * Chama Buscar() no BO com filtro de CompVenda e opcoes de vencimento
    *==========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid, loc_nFiltro, loc_oErro, loc_lCompra, loc_nI
        loc_lResultado = .F.
        loc_lCompra    = (THIS.this_cCompVenda = "C")

        TRY
            loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
            *-- Desliga ANTES de refazer o cursor, senao o VFP destroi as colunas
            loc_oGrid.RecordSource = ""
            IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                IF !USED("cursor_4c_Dados")
                    CREATE CURSOR cursor_4c_Dados (lprecos c(30), codigos n(6,0), emps c(3), nqtdes n(5,0), ;
                        contas c(10), vencis t NULL, flags l)
                ENDIF
                loc_lResultado = .T.
            ELSE
                loc_nFiltro = THIS.pgf_4c_Paginas.Page1.cnt_4c_Filtros.opt_4c_Vencimento.Value
                loc_lResultado = THIS.this_oBusinessObject.Buscar(THIS.this_cCompVenda, loc_nFiltro)
            ENDIF

            IF loc_lResultado AND USED("cursor_4c_Dados")
                GO BOTTOM IN cursor_4c_Dados    && mAtivaPagina1: Go Bottom
                *-- pColuna do Init legado
                loc_oGrid.ColumnCount  = IIF(loc_lCompra, 6, 4)
                loc_oGrid.RecordSource = "cursor_4c_Dados"
                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.lprecos"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.codigos"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.emps"
                loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.nqtdes"
                loc_oGrid.Column2.InputMask = "999999"
                loc_oGrid.Column4.InputMask = "999999"
                loc_oGrid.Column1.Header1.Caption = "Lista de Pre" + CHR(231) + "os"
                loc_oGrid.Column2.Header1.Caption = "Codigos"
                loc_oGrid.Column3.Header1.Caption = "Emps"
                loc_oGrid.Column4.Header1.Caption = "No. Produtos"
                IF loc_lCompra
                    loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.contas"
                    loc_oGrid.Column6.ControlSource = "ConverterParaData(cursor_4c_Dados.vencis)"
                    loc_oGrid.Column5.Header1.Caption = "Fornecedor"
                    loc_oGrid.Column6.Header1.Caption = "Iniciar Em"
                    *-- Legado: lista atualizada em azul; azul nao se usa (regra #12) -> 90,90,90
                    loc_oGrid.SetAll("DynamicForeColor", ;
                        "IIF(ConverterParaLogico(cursor_4c_Dados.flags), RGB(90,90,90), RGB(0,0,0))", "Column")
                ENDIF
                THIS.FormatarGridLista(loc_oGrid)
                *-- Width por ultimo (regra #41)
                loc_oGrid.Column1.Width = 220
                loc_oGrid.Column2.Width = 50
                loc_oGrid.Column3.Width = 50
                loc_oGrid.Column4.Width = 80
                IF loc_lCompra
                    loc_oGrid.Column5.Width = 80
                    loc_oGrid.Column6.Width = 80
                ENDIF
                FOR loc_nI = 1 TO loc_oGrid.ColumnCount
                    loc_oGrid.Columns(loc_nI).ReadOnly = .T.
                ENDFOR
                loc_oGrid.Refresh()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar lista:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), "FormLpr.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * FormatarGridLista - Formata visual do grid da lista
    *==========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        WITH par_oGrid
            .FontName = "Verdana"
            .FontSize = 8
        ENDWITH
    ENDPROC

    *==========================================================================
    * TornarControlesVisiveis - Torna controles visiveis recursivamente
    * Containers flutuantes que devem iniciar ocultos sao pulados (mas seus
    * filhos sao processados para que fiquem prontos ao serem exibidos).
    *==========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto, loc_cNome, loc_nP
        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)
            IF VARTYPE(loc_oObjeto) = "O"
                loc_cNome = UPPER(loc_oObjeto.Name)

                *-- Containers flutuantes que iniciam ocultos no legado
                IF INLIST(loc_cNome, "CNT_4C_IMPLISTA", "CNT_4C_VENCIMENTOS", "CNT_4C_COMPRA", ;
                    "CNT_4C_CABECALHO", "CNT_4C_BOTOESACAO")
                    *-- Nao tornar visivel, mas processar filhos (ficam prontos para Show)
                    IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                        THIS.TornarControlesVisiveis(loc_oObjeto)
                    ENDIF
                    LOOP
                ENDIF

                IF PEMSTATUS(loc_oObjeto, "Visible", 5)
                    loc_oObjeto.Visible = .T.
                ENDIF

                *-- PageFrame: iterar Pages
                IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
                    FOR loc_nP = 1 TO loc_oObjeto.PageCount
                        THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
                    ENDFOR
                ENDIF

                *-- Containers: recursar nos filhos
                IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                    THIS.TornarControlesVisiveis(loc_oObjeto)
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *==========================================================================
    * AlternarPagina - Alterna entre Page1 (lista) e Page2 (detalhe de itens)
    * Ao voltar para Page1 (par_nPagina=1) recarrega a lista automaticamente
    *==========================================================================
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_oPg2, loc_cLocalizar, loc_oErro
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2
        TRY
            THIS.this_cModoAtual = IIF(par_nPagina = 1, "LISTA", "DADOS")
            IF par_nPagina = 1
                *-- mAtivaPagina1: reposiciona pela lista digitada/gravada
                loc_cLocalizar = ALLTRIM(loc_oPg2.txt_4c_Lpreco.Value)
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cPcEscolha    = ""
                THIS.this_cLprecosAtual = ""
                IF THIS.CarregarLista() AND !EMPTY(loc_cLocalizar) AND USED("cursor_4c_Dados")
                    SELECT cursor_4c_Dados
                    LOCATE FOR lprecos = loc_cLocalizar
                    IF EOF()
                        GO BOTTOM
                    ENDIF
                    THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
                ENDIF
            ELSE
                THIS.pgf_4c_Paginas.ActivePage = 2
                THIS.LimparCampos()
                IF THIS.this_cPcEscolha <> "PROCURAR"
                    THIS.BOParaForm()
                ENDIF
                THIS.CarregarItens(THIS.this_cLprecosAtual)
                THIS.HabilitarCampos(.T.)
                IF THIS.Visible
                    DO CASE
                        CASE INLIST(THIS.this_cPcEscolha, "INSERIR", "PROCURAR")
                            loc_oPg2.txt_4c_Lpreco.SetFocus()
                        CASE THIS.this_cPcEscolha = "ALTERAR" AND THIS.this_cCompVenda <> "C"
                            loc_oPg2.grd_4c_Grade.Column1.SetFocus()
                        CASE THIS.this_cPcEscolha = "CONSULTAR"
                            loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.SetFocus()
                    ENDCASE
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro: " + loc_oErro.Message, "FormLpr.AlternarPagina")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnIncluirClick - Inicia inclusao de nova lista de precos (vai para Page2)
    *==========================================================================
    PROCEDURE BtnIncluirClick()
        LOCAL loc_oErro
        TRY
            THIS.this_cPcEscolha    = "INSERIR"
            THIS.this_cLprecosAtual = ""
            *-- NovoRegistro liga this_lEmEdicao/this_lNovoRegistro e aplica os defaults
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.this_oBusinessObject.this_cTipos   = THIS.this_cCompVenda
            THIS.this_oBusinessObject.this_cLprecos = ""
            *-- D:3082-3083: codigo e chave nascem no INSERIR
            THIS.this_oBusinessObject.this_nCodigos   = fGerUniqueKey("SigCdLpc")
            THIS.this_oBusinessObject.this_cCidchaves = fUniqueIds()
            THIS.AlternarPagina(2)
        CATCH TO loc_oErro
            MsgErro("Erro ao incluir:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnIncluirClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnVisualizarClick - Visualiza lista selecionada em modo somente leitura
    *==========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_cLprecos, loc_lOk
        loc_cLprecos = ""
        loc_lOk      = .F.

        TRY
            IF USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0 AND ;
               !EOF("cursor_4c_Dados") AND !BOF("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                loc_cLprecos = ALLTRIM(cursor_4c_Dados.lprecos)
                loc_lOk = .T.
            ENDIF

            IF loc_lOk AND !EMPTY(loc_cLprecos)
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cLprecos)
                    THIS.this_cPcEscolha    = "CONSULTAR"     && Consultar do Grupo_Op: nao grava
                    THIS.this_cLprecosAtual = loc_cLprecos
                    THIS.AlternarPagina(2)
                ENDIF
            ELSE
                MsgAviso("Selecione uma lista de pre" + CHR(231) + "os!", "Aviso")
            ENDIF
        CATCH TO loException
            MsgErro("Erro ao visualizar:" + CHR(13) + loException.Message, "FormLpr.BtnVisualizarClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnAlterarClick - Altera lista selecionada
    * Se flags=1 (ja publicada), pede confirmacao antes de prosseguir
    *==========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_cLprecos, loc_nFlags, loc_lOk, loc_lProsseguir
        loc_cLprecos    = ""
        loc_nFlags      = 0
        loc_lOk         = .F.
        loc_lProsseguir = .T.

        TRY
            IF USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0 AND ;
               !EOF("cursor_4c_Dados") AND !BOF("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                loc_cLprecos = ALLTRIM(cursor_4c_Dados.lprecos)
                loc_nFlags   = IIF(ConverterParaLogico(cursor_4c_Dados.flags), 1, 0)
                loc_lOk = .T.
            ENDIF

            IF loc_lOk AND !EMPTY(loc_cLprecos)
                IF loc_lProsseguir
                    IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cLprecos)
                        *-- Erro180 (sweep): faltava o EditarRegistro(), que eh
                        *-- quem liga this_lEmEdicao. Sem ele Salvar() recusava
                        *-- com "Nao esta em modo de edicao" e a ALTERACAO
                        *-- tambem nao gravava. CarregarPorCodigo ja repos
                        *-- this_lNovoRegistro = .F., entao o guard do
                        *-- EditarRegistro passa.
                        THIS.this_oBusinessObject.EditarRegistro()
                        THIS.this_cPcEscolha    = "ALTERAR"
                        THIS.this_cLprecosAtual = loc_cLprecos
                        THIS.AlternarPagina(2)
                    ENDIF
                ENDIF
            ELSE
                MsgAviso("Selecione uma lista de pre" + CHR(231) + "os!", "Aviso")
            ENDIF
        CATCH TO loException
            MsgErro("Erro ao alterar:" + CHR(13) + loException.Message, "FormLpr.BtnAlterarClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnExcluirClick - Exclui lista selecionada
    * Bloqueia exclusao se lista ja foi publicada (flags=1)
    *==========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cLprecos, loc_nFlags, loc_lOk
        loc_cLprecos = ""
        loc_nFlags   = 0
        loc_lOk      = .F.

        TRY
            IF USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0 AND ;
               !EOF("cursor_4c_Dados") AND !BOF("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                loc_cLprecos = ALLTRIM(cursor_4c_Dados.lprecos)
                loc_nFlags   = IIF(ConverterParaLogico(cursor_4c_Dados.flags), 1, 0)
                loc_lOk = .T.
            ENDIF

            IF loc_lOk AND !EMPTY(loc_cLprecos)
                IF loc_nFlags = 1
                    MsgErro("Lista j" + CHR(225) + " atualizada no sistema." + CHR(13) + ;
                            "N" + CHR(227) + "o " + CHR(233) + " poss" + CHR(237) + ;
                            "vel excluir!", "Aviso")
                ELSE
                    IF MsgConfirma("Confirma exclus" + CHR(227) + "o da lista [" + ;
                                   loc_cLprecos + "]?", "Confirmar")
                        IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cLprecos)
                            IF THIS.this_oBusinessObject.Excluir()
                                =fGravarLog("C", "SigCdLpc", "EXCLUIR", "Lista de Pre" + CHR(231) + "os: " + ;
                                    loc_cLprecos + " Exclu" + CHR(237) + "da.", gc_4c_UsuarioLogado)
                                MsgInfo("Lista exclu" + CHR(237) + "da com sucesso!", "")
                                THIS.CarregarLista()
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF
            ELSE
                MsgAviso("Selecione uma lista de pre" + CHR(231) + "os!", "Aviso")
            ENDIF
        CATCH TO loException
            MsgErro("Erro ao excluir:" + CHR(13) + loException.Message, "FormLpr.BtnExcluirClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnBuscarClick - Recarrega a lista (equivalente a bnt_Busca do legado)
    *==========================================================================
    PROCEDURE BtnBuscarClick()
        LOCAL loc_oErro
        TRY
            *-- D:3035-3041: abre Dados com o codigo em foco; Confirmar localiza na lista
            THIS.this_oBusinessObject.CancelarEdicao()
            THIS.this_cPcEscolha    = "PROCURAR"
            THIS.this_cLprecosAtual = ""
            THIS.AlternarPagina(2)
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnBuscarClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnEncerrarClick - Fecha o formulario
    *==========================================================================
    PROCEDURE BtnEncerrarClick()
        TRY
            THIS.Release()
        CATCH TO loException
            MsgErro("Erro ao encerrar:" + CHR(13) + loException.Message, "FormLpr.BtnEncerrarClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnAtualizarClick - Publica a lista selecionada no sistema (flags=1)
    * Avisa se lista ja foi publicada e pede confirmacao antes de repetir
    *==========================================================================
    PROCEDURE BtnAtualizarClick()
        LOCAL loc_cLprecos, loc_lSeguir, loc_oErro, loc_nAlerta, loc_lPublicou
        loc_cLprecos  = ""
        loc_lSeguir   = .F.
        loc_lPublicou = .F.

        TRY
            IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados") AND !BOF("cursor_4c_Dados")
                loc_cLprecos = cursor_4c_Dados.lprecos
                DO CASE
                    CASE ConverterParaData(cursor_4c_Dados.vencis) > DATE()
                        MsgAviso("Lista de Pre" + CHR(231) + "o com Data de Vencimento para " + ;
                                 DTOC(ConverterParaData(cursor_4c_Dados.vencis)), "")
                    CASE ConverterParaLogico(cursor_4c_Dados.flags)
                        MsgAviso("Lista de Pre" + CHR(231) + "o j" + CHR(225) + " Atualizada !!!", "")
                    OTHERWISE
                        loc_lSeguir = THIS.this_oBusinessObject.LerItensDaLista(loc_cLprecos, "cursor_4c_LprAlerta")
                ENDCASE
            ELSE
                MsgAviso("Selecione uma lista de pre" + CHR(231) + "os!", "Aviso")
            ENDIF

            IF loc_lSeguir
                SELECT cursor_4c_LprAlerta
                COUNT FOR ConverterParaData(vencfs) >= DATE() OR EMPTY(ConverterParaData(vencfs)) TO loc_nAlerta
                IF loc_nAlerta > 0
                    loc_lSeguir = MsgConfirma("Existe Produto Com Vencimento Maior Ou Igual a Hoje" + CHR(13) + ;
                        "Deseja Prosseguir Com a Atualiza" + CHR(231) + CHR(227) + "o Mesmo Assim?", ;
                        "Aten" + CHR(231) + CHR(227) + "o!!!")
                ENDIF
            ENDIF
            IF loc_lSeguir
                SELECT cursor_4c_LprAlerta
                SCAN FOR loc_lSeguir
                    loc_lSeguir = THIS.this_oBusinessObject.ChecaGrpVenda(cursor_4c_LprAlerta.cpros)
                    SELECT cursor_4c_LprAlerta
                ENDSCAN
            ENDIF
            IF USED("cursor_4c_LprAlerta")
                USE IN cursor_4c_LprAlerta
            ENDIF

            IF loc_lSeguir AND MsgConfirma("Confirma a Atualiza" + CHR(231) + CHR(227) + "o dos Pre" + CHR(231) + "os ", ;
                                           "Confirma" + CHR(231) + CHR(227) + "o")
                loc_lPublicou = THIS.this_oBusinessObject.AtualizarPrecos(loc_cLprecos)
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar pre" + CHR(231) + "os:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnAtualizarClick")
        ENDTRY

        IF loc_lPublicou
            =fGravarLog("T", THIS.this_cNomeFrm, gc_4c_UsuarioLogado, "Atualiza" + CHR(231) + CHR(227) + ;
                "o de pre" + CHR(231) + "o dos produtos com a lista de pre" + CHR(231) + "o : " + loc_cLprecos)
            MsgInfo("Lista [" + ALLTRIM(loc_cLprecos) + "] atualizada com sucesso!", "")
            THIS.CarregarLista()
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnImprimirListaClick - Exibe ou oculta o painel de impressao (toggle)
    *==========================================================================
    PROCEDURE BtnImprimirListaClick()
        LOCAL loc_oPg1, loc_lAbrir, loc_oErro
        loc_oPg1 = THIS.pgf_4c_Paginas.Page1
        TRY
            loc_lAbrir = !loc_oPg1.cnt_4c_ImpLista.Visible
            IF loc_lAbrir
                *-- Legado: So abre com lista posicionada; imprime os itens DELA
                loc_lAbrir = USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                IF loc_lAbrir
                    loc_lAbrir = THIS.this_oBusinessObject.LerItensDaLista(cursor_4c_Dados.lprecos, "cursor_4c_LprImp")
                ENDIF
            ENDIF
            THIS.AlternarPainelImpressao(loc_lAbrir)
            IF loc_lAbrir
                loc_oPg1.cnt_4c_ImpLista.opt_4c_TipoImp.Buttons(1).SetFocus()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao exibir impressao:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnImprimirListaClick")
        ENDTRY
    ENDPROC

    *-- Abre/fecha o painel; o legado trava a lista e os botoes enquanto aberto.
    *-- cmd_4c_ImprimirLista fica ligado: clicar de novo fecha.
    PROCEDURE AlternarPainelImpressao(par_lAbrir)
        WITH THIS.pgf_4c_Paginas.Page1
            .cnt_4c_ImpLista.ZOrder(0)      && criado antes da grade: sem isto fica atras dela
            .cnt_4c_ImpLista.Visible = par_lAbrir
            .cnt_4c_Botoes.Enabled   = !par_lAbrir
            .grd_4c_Lista.Enabled    = !par_lAbrir
            .cnt_4c_Saida.Enabled    = !par_lAbrir
        ENDWITH
    ENDPROC

    *==========================================================================
    * FiltroVencimentoChanged - Recarrega lista ao alterar o filtro de vencimento
    *==========================================================================
    PROCEDURE FiltroVencimentoChanged()
        LOCAL loc_oErro
        TRY
            THIS.CarregarLista()
        CATCH TO loc_oErro
            MsgErro("Erro ao filtrar:" + CHR(13) + loc_oErro.Message, "FormLpr.FiltroVencimentoChanged")
        ENDTRY
    ENDPROC

    *==========================================================================
    * MontarRelatorio - Monta cursor_4c_Relatorio para impressao de listas
    * par_nTipo: 1=Vendas, 2=Compras, 3=Analise, 4=Embalagem
    * Retorna .T. se cursor montado com dados
    *==========================================================================
    PROTECTED FUNCTION MontarRelatorio(par_nTipo)
        LOCAL loc_cSQL, loc_lOk, loc_oErro, loc_nFoto, loc_cCod, loc_cFoto
        loc_lOk   = .F.
        loc_nFoto = THIS.pgf_4c_Paginas.Page1.cnt_4c_ImpLista.opt_4c_FotoImp.Value

        TRY
            *-- Transcricao de montarel (lista corrente, ja lida em cursor_4c_LprImp)
            IF USED("CsRelatorio")
                USE IN CsRelatorio
            ENDIF
            IF par_nTipo = 1
                CREATE CURSOR CsRelatorio (cpros c(14), dpros c(65), cgrus c(3), dgrus c(20), pesoms n(9,3), ;
                    pvens n(16,6), precode n(16,6), moevs c(3), linhas c(10), situas n(1), indices n(9,3), ;
                    dcompos c(30), OrdImg c(11))
            ELSE
                CREATE CURSOR CsRelatorio (cpros c(14), dpros c(65), cgrus c(3), dgrus c(20), pvens n(16,6), ;
                    precode n(16,6), moevs c(3), situas n(1), dcompos c(30), OrdImg c(11))
            ENDIF
            loc_lOk = .T.
            SELECT cursor_4c_LprImp
            SCAN FOR loc_lOk
                IF par_nTipo = 1
                    loc_cSQL = "SELECT a.Cpros, a.linhas, a.cgrus, a.situas, a.pesoms, b.tpvendas, c.dgrus, d.dcompos, a.figJpgs" + ;
                               " FROM SigCdPro a LEFT JOIN SigCdLin b ON b.linhas = a.linhas" + ;
                               " LEFT JOIN SigCdGrp c ON c.cgrus = a.cgrus LEFT JOIN SigPrCpo d ON d.cpros = a.cpros" + ;
                               " WHERE a.cpros = " + EscaparSQL(cursor_4c_LprImp.cpros)
                ELSE
                    loc_cSQL = "SELECT cpros, cgrus, situas, figJpgs FROM SigCdPro WHERE cpros = " + EscaparSQL(cursor_4c_LprImp.cpros)
                ENDIF
                IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LprRelPro") < 1
                    MsgErro("Favor reinicializar o processo." + CHR(13) + CapturarErroSQL(), "Falha na Conex" + CHR(227) + "o")
                    loc_lOk = .F.
                ELSE
                    IF !EOF("cursor_4c_LprRelPro")
                        SELECT cursor_4c_LprImp
                        SCATTER MEMVAR
                        m.situas = cursor_4c_LprRelPro.situas
                        m.cgrus  = cursor_4c_LprRelPro.cgrus
                        IF par_nTipo = 1
                            m.dgrus   = NVL(cursor_4c_LprRelPro.dgrus, "")
                            m.dcompos = NVL(cursor_4c_LprRelPro.dcompos, "")
                            m.pesoms  = cursor_4c_LprRelPro.pesoms
                            m.indices = IIF(!EMPTY(cursor_4c_LprRelPro.linhas) AND NVL(cursor_4c_LprRelPro.tpvendas, "0") = "2", m.pesoms, 1)
                            m.linhas  = cursor_4c_LprRelPro.linhas
                        ENDIF
                        INSERT INTO CsRelatorio FROM MEMVAR
                        IF loc_nFoto = 1
                            IF ISNULL(cursor_4c_LprRelPro.figJpgs) OR EMPTY(cursor_4c_LprRelPro.figJpgs)
                                REPLACE OrdImg WITH "FBRANCOS" IN CsRelatorio
                            ELSE
                                loc_cCod = CHRTRAN(ALLTRIM(cursor_4c_LprRelPro.Cpros), "/ ,", "")
                                REPLACE OrdImg WITH "F" + loc_cCod IN CsRelatorio
                                loc_cFoto = STRTRAN(STRTRAN(STRTRAN(cursor_4c_LprRelPro.figJpgs, "data:image/png;base64,", ""), ;
                                    "data:image/jpeg;base64,", ""), "data:image/jpg;base64,", "")
                                STRTOFILE(STRCONV(loc_cFoto, 14), SYS(2023) + "\F" + loc_cCod + ".Jpg")
                                CLEAR RESOURCES
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF
                SELECT cursor_4c_LprImp
            ENDSCAN
            IF USED("cursor_4c_LprRelPro")
                USE IN cursor_4c_LprRelPro
            ENDIF
        CATCH TO loc_oErro
            loc_lOk = .F.
            MsgErro("Erro ao montar relat" + CHR(243) + "rio:" + CHR(13) + loc_oErro.Message, "FormLpr.MontarRelatorio")
        ENDTRY

        RETURN loc_lOk
    ENDFUNC

    *==========================================================================
    * ImprimirLista - Cmd_Visual/Cmd_Imprimir: Normal e Linha = SigCdLpr; Embalagem =
    * SigCdLp2 (com TmpEmb); Indice = SigCdLp1. Os tres FRX NAO estao no acervo: sem
    * o arquivo avisa, nao inventa layout.
    *==========================================================================
    PROTECTED PROCEDURE ImprimirLista(par_cModo)
        LOCAL loc_nOpt, loc_cFrx, loc_nI, loc_oErro
        loc_nOpt = THIS.pgf_4c_Paginas.Page1.cnt_4c_ImpLista.opt_4c_TipoImp.Value
        loc_cFrx = IIF(loc_nOpt = 2, "SigCdLp2", IIF(INLIST(loc_nOpt, 1, 4), "SigCdLpr", "SigCdLp1"))

        IF !FILE(gc_4c_CaminhoReports + loc_cFrx + ".frx")
            MsgAviso("Relat" + CHR(243) + "rio " + loc_cFrx + " n" + CHR(227) + "o dispon" + CHR(237) + ;
                     "vel: o layout legado (.frx) n" + CHR(227) + "o existe no acervo migrado.", "Aviso")
            RETURN .F.
        ENDIF

        TRY
            IF THIS.MontarRelatorio(IIF(loc_nOpt = 2, 2, 1))
                IF loc_nOpt = 2
                    THIS.MontarTmpEmb()
                ENDIF
                GO TOP IN CsRelatorio
                SELECT CsRelatorio
                THIS.ExecutarReportForm(loc_cFrx, par_cModo, "CsRelatorio")
                IF USED("TmpEmb")
                    USE IN TmpEmb
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao imprimir:" + CHR(13) + loc_oErro.Message, "FormLpr.ImprimirLista")
        ENDTRY
        THIS.AlternarPainelImpressao(.F.)
        RETURN .T.
    ENDPROC

    *-- TmpEmb do relatorio por embalagem (SigCdEmb, ate 5 linhas)
    PROTECTED PROCEDURE MontarTmpEmb()
        LOCAL loc_nI, loc_cN
        CREATE CURSOR TmpEmb (Emb1 c(3), Mult1 n(6,1), Preco1 n(12,2), Emb2 c(3), Mult2 n(6,1), Preco2 n(12,2), ;
            Emb3 c(3), Mult3 n(6,1), Preco3 n(12,2), Emb4 c(3), Mult4 n(6,1), Preco4 n(12,2), ;
            Emb5 c(3), Mult5 n(6,1), Preco5 n(12,2), Emb6 c(3), Mult6 n(6,1), Preco6 n(12,2))
        APPEND BLANK
        IF SQLEXEC(gnConnHandle, "SELECT * FROM SigCdEmb", "cursor_4c_LprEmb") < 1
            MsgErro("Favor reinicializar o processo." + CHR(13) + CapturarErroSQL(), "Falha na Conex" + CHR(227) + "o")
            RETURN
        ENDIF
        SELECT cursor_4c_LprEmb
        FOR loc_nI = 1 TO 5
            IF EOF("cursor_4c_LprEmb")
                EXIT
            ENDIF
            loc_cN = STR(loc_nI, 1)
            REPLACE ("Emb" + loc_cN) WITH cursor_4c_LprEmb.cods, ("Mult" + loc_cN) WITH cursor_4c_LprEmb.multis, ;
                    ("Preco" + loc_cN) WITH cursor_4c_LprEmb.precos IN TmpEmb
            SKIP IN cursor_4c_LprEmb
        ENDFOR
        USE IN cursor_4c_LprEmb
    ENDPROC

    *==========================================================================
    * BtnImpVideoClick - Visualiza relatorio de listas em video (PREVIEW)
    *==========================================================================
    PROCEDURE BtnImpVideoClick()
        THIS.ImprimirLista("PREVIEW")
    ENDPROC

    *==========================================================================
    * BtnImpImpressoraClick - Imprime relatorio de listas na impressora
    *==========================================================================
    PROCEDURE BtnImpImpressoraClick()
        THIS.ImprimirLista("PRINTER_PROMPT")
    ENDPROC

    *==========================================================================
    * BtnImpExcelClick - Exporta relatorio de listas para Excel (XLS)
    *==========================================================================
    PROCEDURE BtnImpExcelClick()
        LOCAL loc_cArquivo, loc_oErro
        TRY
            loc_cArquivo = PUTFILE("Nome da Planilha", "", "XLS")
            IF !EMPTY(loc_cArquivo)
                THIS.ExportarExcel(loc_cArquivo)
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao exportar Excel:" + CHR(13) + loc_oErro.Message, "FormLpr.BtnImpExcelClick")
        ENDTRY
        THIS.AlternarPainelImpressao(.F.)
    ENDPROC

    *-- Cmd_excel: Copy To dos itens da lista corrente
    PROCEDURE ExportarExcel(par_cArquivo)
        IF USED("cursor_4c_LprImp") AND fVerificaPasta(par_cArquivo, 2)
            SELECT cursor_4c_LprImp
            GO TOP
            COPY TO (par_cArquivo) TYPE XL5
            IF FILE(par_cArquivo)
                MsgInfo("Planilha Gerada Com Sucesso !!!", "")
                RETURN .T.
            ENDIF
        ELSE
            MsgAviso("Erro na gera" + CHR(231) + CHR(227) + "o da planilha," + CHR(10) + ;
                     "Verificar Diret" + CHR(243) + "rio ou planilha j" + CHR(225) + " aberta.", "")
        ENDIF
        RETURN .F.
    ENDPROC

    *==========================================================================
    * BtnImpFecharClick - Oculta o painel de impressao cnt_4c_ImpLista
    *==========================================================================
    PROCEDURE BtnImpFecharClick()
        THIS.AlternarPainelImpressao(.F.)
    ENDPROC

    *==========================================================================
    * ValidarTabd - LostFocus do txt_4c_Tabd (Tabela de Desconto)
    * Lookup em SigOpTdz por codigos
    *==========================================================================
    PROCEDURE ValidarTabd()
        IF THIS.this_lEmLookup OR THIS.pgf_4c_Paginas.Page2.txt_4c_Tabd.ReadOnly
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarTabdExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarTabdExec()
        LOCAL loc_cTabd, loc_oErro
        loc_cTabd = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c_Tabd.Value)
        IF !EMPTY(loc_cTabd)
            TRY
                *-- O proprio FormBuscaAuxiliar faz o match exato
                THIS.AbrirBuscaTabd()
            CATCH TO loc_oErro
                MsgErro("Erro: " + loc_oErro.Message, "FormLpr.ValidarTabd")
            ENDTRY
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirBuscaTabd - Abre FormBuscaAuxiliar para selecionar Tabela de Desconto
    *==========================================================================
    PROCEDURE AbrirBuscaTabd()
        LOCAL loc_oPg2, loc_oBusca, loc_cTabd
        loc_oPg2  = THIS.pgf_4c_Paginas.Page2
        loc_cTabd = ALLTRIM(loc_oPg2.txt_4c_Tabd.Value)

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigOpTdz", "cursor_4c_BuscaTabd", "codigos", loc_cTabd, ;
                "Tabelas de Desconto")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("codigos", "XXXXXXXXXX", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("descrs",  "",           "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaTabd")
                    SELECT cursor_4c_BuscaTabd
                    loc_oPg2.txt_4c_Tabd.Value = ALLTRIM(cursor_4c_BuscaTabd.codigos)
                ELSE
                    IF !loc_oBusca.this_lAchouRegistro
                        loc_oPg2.txt_4c_Tabd.Value = ""
                    ENDIF
                ENDIF
                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaTabd")
                USE IN cursor_4c_BuscaTabd
            ENDIF

        CATCH TO loException
            MsgErro("Erro: " + loException.Message, "FormLpr.AbrirBuscaTabd")
        ENDTRY
    ENDPROC

    *==========================================================================
    * TeclaTabd - KeyPress do txt_4c_Tabd
    * F4/F5: abre lookup. ENTER/TAB: valida.
    *==========================================================================
    PROCEDURE TeclaTabd(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_lAnt
        IF INLIST(par_nKeyCode, 115, 116) AND !THIS.pgf_4c_Paginas.Page2.txt_4c_Tabd.ReadOnly
            loc_lAnt = THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirBuscaTabd()
            THIS.this_lEmLookup = loc_lAnt
        ENDIF
    ENDPROC

    *==========================================================================
    * ValidarGetConta - LostFocus do txt_4c_GetConta (Fornecedor, modo compra)
    * Lookup em SigCdCli por iclis; preenche txt_4c_GetDconta automaticamente
    *==========================================================================
    PROCEDURE ValidarGetConta()
        IF THIS.this_lEmLookup OR THIS.pgf_4c_Paginas.Page2.cnt_4c_Compra.txt_4c_GetConta.ReadOnly
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarGetContaExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarGetContaExec()
        LOCAL loc_oCnt, loc_oErro
        loc_oCnt = THIS.pgf_4c_Paginas.Page2.cnt_4c_Compra
        IF EMPTY(ALLTRIM(loc_oCnt.txt_4c_GetConta.Value))
            loc_oCnt.txt_4c_GetDconta.Value = ""
        ELSE
            TRY
                THIS.AbrirBuscaGetConta()
            CATCH TO loc_oErro
                MsgErro("Erro: " + loc_oErro.Message, "FormLpr.ValidarGetConta")
            ENDTRY
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirBuscaGetConta - Abre FormBuscaAuxiliar para selecionar Fornecedor
    * (modo compra - campo GetConta de cnt_4c_Compra)
    *==========================================================================
    PROCEDURE AbrirBuscaGetConta()
        LOCAL loc_oPg2, loc_oCnt, loc_oBusca, loc_cConta
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_oCnt   = loc_oPg2.cnt_4c_Compra
        loc_cConta = ALLTRIM(loc_oCnt.txt_4c_GetConta.Value)

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdCli", "cursor_4c_BuscaForns", "iclis", loc_cConta, ;
                "Fornecedor")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("iclis", "XXXXXXXXXXXXXXXXXXXX", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("rclis", "",                    "Raz" + CHR(227) + "o Social")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaForns")
                    SELECT cursor_4c_BuscaForns
                    loc_oCnt.txt_4c_GetConta.Value  = ALLTRIM(cursor_4c_BuscaForns.iclis)
                    loc_oCnt.txt_4c_GetDconta.Value = ALLTRIM(cursor_4c_BuscaForns.rclis)
                ELSE
                    IF !loc_oBusca.this_lAchouRegistro
                        loc_oCnt.txt_4c_GetConta.Value  = ""
                        loc_oCnt.txt_4c_GetDconta.Value = ""
                    ENDIF
                ENDIF
                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaForns")
                USE IN cursor_4c_BuscaForns
            ENDIF

        CATCH TO loException
            MsgErro("Erro: " + loException.Message, "FormLpr.AbrirBuscaGetConta")
        ENDTRY
    ENDPROC

    *==========================================================================
    * TeclaGetConta - KeyPress do txt_4c_GetConta (Fornecedor modo compra)
    * F4/F5: abre lookup. ENTER/TAB: valida.
    *==========================================================================
    PROCEDURE TeclaGetConta(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_lAnt
        IF INLIST(par_nKeyCode, 115, 116) AND !THIS.pgf_4c_Paginas.Page2.cnt_4c_Compra.txt_4c_GetConta.ReadOnly
            loc_lAnt = THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirBuscaGetConta()
            THIS.this_lEmLookup = loc_lAnt
        ENDIF
    ENDPROC

    *==========================================================================
    * ValidarGetDconta - LostFocus do txt_4c_GetDconta (Descricao Fornecedor)
    * Ativo apenas quando txt_4c_GetConta estiver vazio (busca por nome)
    *==========================================================================
    PROCEDURE ValidarGetDconta()
        IF THIS.this_lEmLookup OR THIS.pgf_4c_Paginas.Page2.cnt_4c_Compra.txt_4c_GetDconta.ReadOnly
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarGetDcontaExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    *-- Get_dconta.When: so com Get_conta vazio
    PROCEDURE ValidarGetDcontaExec()
        LOCAL loc_oCnt, loc_oErro
        loc_oCnt = THIS.pgf_4c_Paginas.Page2.cnt_4c_Compra
        IF EMPTY(ALLTRIM(loc_oCnt.txt_4c_GetConta.Value)) AND !EMPTY(ALLTRIM(loc_oCnt.txt_4c_GetDconta.Value))
            TRY
                THIS.AbrirBuscaGetDconta()
            CATCH TO loc_oErro
                MsgErro("Erro: " + loc_oErro.Message, "FormLpr.ValidarGetDconta")
            ENDTRY
        ENDIF
    ENDPROC

    *-- fweditdata_VENC.Valid: data passada recusada. Sem SetFocus em LostFocus (erro 103):
    *-- avisa e limpa; so age se o valor mudou, para nao bloquear lista antiga.
    PROCEDURE ValidarFwVenc()
        LOCAL loc_oTxt
        loc_oTxt = THIS.pgf_4c_Paginas.Page2.cnt_4c_Compra.txt_4c_FwVenc
        IF !loc_oTxt.ReadOnly AND !EMPTY(loc_oTxt.Value) AND loc_oTxt.Value < DATE() AND ;
           loc_oTxt.Value <> ConverterParaData(THIS.this_oBusinessObject.this_dVencis)
            MsgAviso("Vencimento Inv" + CHR(225) + "lido !!!", "")
            loc_oTxt.Value = {}
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirBuscaGetDconta - Abre FormBuscaAuxiliar para Fornecedor por descricao
    *==========================================================================
    PROCEDURE AbrirBuscaGetDconta()
        LOCAL loc_oPg2, loc_oCnt, loc_oBusca, loc_cDconta
        loc_oPg2    = THIS.pgf_4c_Paginas.Page2
        loc_oCnt    = loc_oPg2.cnt_4c_Compra
        loc_cDconta = ALLTRIM(loc_oCnt.txt_4c_GetDconta.Value)

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdCli", "cursor_4c_BuscaForns", "rclis", loc_cDconta, ;
                "Fornecedor")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("rclis", "",                    "Raz" + CHR(227) + "o Social")
                    loc_oBusca.mAddColuna("iclis", "XXXXXXXXXXXXXXXXXXXX", "C" + CHR(243) + "digo")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaForns")
                    SELECT cursor_4c_BuscaForns
                    loc_oCnt.txt_4c_GetConta.Value  = ALLTRIM(cursor_4c_BuscaForns.iclis)
                    loc_oCnt.txt_4c_GetDconta.Value = ALLTRIM(cursor_4c_BuscaForns.rclis)
                ELSE
                    IF !loc_oBusca.this_lAchouRegistro
                        loc_oCnt.txt_4c_GetDconta.Value = ""
                    ENDIF
                ENDIF
                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaForns")
                USE IN cursor_4c_BuscaForns
            ENDIF

        CATCH TO loException
            MsgErro("Erro: " + loException.Message, "FormLpr.AbrirBuscaGetDconta")
        ENDTRY
    ENDPROC

    *==========================================================================
    * TeclaGetDconta - KeyPress do txt_4c_GetDconta (Descricao Fornecedor)
    * F4/F5/ENTER/TAB: abre lookup por nome.
    *==========================================================================
    PROCEDURE TeclaGetDconta(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_lAnt
        IF INLIST(par_nKeyCode, 115, 116) AND !THIS.pgf_4c_Paginas.Page2.cnt_4c_Compra.txt_4c_GetDconta.ReadOnly
            loc_lAnt = THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirBuscaGetDconta()
            THIS.this_lEmLookup = loc_lAnt
        ENDIF
    ENDPROC

    *==========================================================================
    * ExecutarReportForm - Helper canonico para REPORT FORM com locale isolado
    * par_cRelatorioBase: nome-base do FRX (sem path, sem .frx)
    * par_cModo        : "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"
    * par_cCursorDados : alias do cursor consumido pelo FRX (guard vazio)
    *==========================================================================
    PROTECTED PROCEDURE ExecutarReportForm(par_cRelatorioBase, par_cModo, par_cCursorDados)
        LOCAL loc_cFRX, loc_cPointOrig, loc_cSepOrig, loc_nBehaviorOrig
        loc_cFRX = FULLPATH(gc_4c_CaminhoReports + par_cRelatorioBase + ".frx")

        IF !FILE(loc_cFRX)
            MsgErro("Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado:" + ;
                CHR(13) + loc_cFRX, "Erro")
            RETURN .F.
        ENDIF

        IF VARTYPE(par_cCursorDados) == "C" AND !EMPTY(par_cCursorDados)
            IF !USED(par_cCursorDados) OR RECCOUNT(par_cCursorDados) = 0
                MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                    "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
        ENDIF

        loc_cPointOrig    = SET("POINT")
        loc_cSepOrig      = SET("SEPARATOR")
        loc_nBehaviorOrig = SET("REPORTBEHAVIOR")
        SET POINT TO "."
        SET SEPARATOR TO ","
        SET REPORTBEHAVIOR 80

        DO CASE
            CASE par_cModo == "PREVIEW"
                REPORT FORM (loc_cFRX) PREVIEW NOCONSOLE
            CASE par_cModo == "PRINTER_PROMPT"
                REPORT FORM (loc_cFRX) TO PRINTER PROMPT NOCONSOLE
            CASE par_cModo == "PRINTER"
                REPORT FORM (loc_cFRX) TO PRINTER NOCONSOLE
        ENDCASE

        SET POINT TO (loc_cPointOrig)
        SET SEPARATOR TO (loc_cSepOrig)
        SET REPORTBEHAVIOR (loc_nBehaviorOrig)

        TRY
            SET SYSMENU TO DEFAULT
            RELEASE POPUP popArquivo, popCadastros, popMovimentos, popRelatorios, popFerramentas, popAjuda
            CriarMenuPrincipal()
        CATCH
        ENDTRY

        RETURN .T.
    ENDPROC

    *==========================================================================
    * Destroy - Libera recursos ao fechar o formulario
    *==========================================================================
    PROCEDURE Destroy()
        TRY
            *-- Restaurar decimais originais
            IF THIS.this_nOldCasas > 0
                SET DECIMALS TO (THIS.this_nOldCasas)
            ENDIF

            *-- Liberar Business Object
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject = .NULL.
            ENDIF

            *-- Fechar cursores de trabalho
            IF USED("cursor_4c_Dados")
                USE IN cursor_4c_Dados
            ENDIF
            IF USED("cursor_4c_LprItens")
                USE IN cursor_4c_LprItens
            ENDIF
            IF USED("cursor_4c_LprOriginal")
                USE IN cursor_4c_LprOriginal
            ENDIF
            IF USED("cursor_4c_LprImp")
                USE IN cursor_4c_LprImp
            ENDIF
            IF USED("cursor_4c_LprItensCopia")
                USE IN cursor_4c_LprItensCopia
            ENDIF
            IF USED("cursor_4c_BuscaProd")
                USE IN cursor_4c_BuscaProd
            ENDIF
            IF USED("cursor_4c_BuscaMoe")
                USE IN cursor_4c_BuscaMoe
            ENDIF
            IF USED("cursor_4c_BuscaFpg")
                USE IN cursor_4c_BuscaFpg
            ENDIF
            IF USED("cursor_4c_BuscaTabd")
                USE IN cursor_4c_BuscaTabd
            ENDIF
            IF USED("cursor_4c_Relatorio")
                USE IN cursor_4c_Relatorio
            ENDIF

        CATCH TO loException
            MsgErro("Erro: " + loException.Message, "FormLpr.Destroy")
        ENDTRY

        DODEFAULT()
    ENDPROC

ENDDEFINE

*==============================================================================
* TextBoxProdutoLpr_4c - celulas Codigo (cpros) e Descricao (dpros) da grade de
* VENDA do FormLpr (Erro191). Transcreve Grade.Column1/Column2.Text1 do legado:
*   GotFocus -> This.Tag = Padr(This.Value, 14|40)
*   When     -> guarda o valor anterior (ThisForm.AntCPro/AntDPro) e libera
*               conforme modo/Flags (THISFORM.PodeEditarProdutoGrade)
*   Valid    -> THISFORM.ValidarProdutoGrade
* Eventos embutidos na classe: BINDEVENT em Valid de TextBox dentro de Column
* nao dispara de forma confiavel (TextBoxGridLookup.prg).
*==============================================================================
DEFINE CLASS TextBoxProdutoLpr_4c AS TextBox
    this_cCampo         = "cpros"
    this_cValorAnterior = ""

    PROCEDURE GotFocus()
        THIS.Tag = PADR(NVL(THIS.Value, ""), IIF(THIS.this_cCampo = "cpros", 14, 65))
    ENDPROC

    PROCEDURE When()
        LOCAL loc_lPode
        THIS.this_cValorAnterior = NVL(THIS.Value, "")
        loc_lPode = .T.
        IF PEMSTATUS(THISFORM, "PodeEditarProdutoGrade", 5)
            loc_lPode = THISFORM.PodeEditarProdutoGrade()
        ENDIF
        RETURN loc_lPode
    ENDPROC

    PROCEDURE Valid()
        LOCAL loc_lRetorno
        loc_lRetorno = .T.
        IF PEMSTATUS(THISFORM, "ValidarProdutoGrade", 5)
            loc_lRetorno = THISFORM.ValidarProdutoGrade(THIS)
        ENDIF
        RETURN loc_lRetorno
    ENDPROC
ENDDEFINE

*==============================================================================
* TextBoxCelulaLpr_4c - demais celulas editaveis das grades (Pr. Venda, Moeda,
* Comissao, Vencimentos, Controle, Pr. De e Custo Novo). When/Valid/GotFocus
* embutidos: BINDEVENT em Valid de TextBox de Column nao eh confiavel.
*==============================================================================
DEFINE CLASS TextBoxCelulaLpr_4c AS TextBox
    this_cCampo = ""

    PROCEDURE GotFocus()
        THIS.Tag = THISFORM.TagCelula(THIS.this_cCampo, THIS.Value)
    ENDPROC

    PROCEDURE When()
        RETURN THISFORM.PodeEditarCelula(THIS.this_cCampo)
    ENDPROC

    PROCEDURE Valid()
        RETURN THISFORM.ValidarCelula(THIS)
    ENDPROC
ENDDEFINE
