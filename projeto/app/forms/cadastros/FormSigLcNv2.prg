*==============================================================================
* FormSigLcNv2.prg - Formulario de Cadastro de Nivel de Localizacao
* Migrado de: SIGLCNV2.SCX (frmcadastro)
*==============================================================================

DEFINE CLASS FormSigLcNv2 AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Cadastro de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o"
    AutoCenter  = .T.
    ShowWindow  = 1
    WindowType  = 1
    ControlBox  = .F.
    TitleBar    = 0
    Themes      = .F.
    BorderStyle = 2

    *-- Propriedades de estado
    this_oBusinessObject = .NULL.
    this_cModoAtual      = "LISTA"

    *===========================================================================
    * Init - Inicializa o formulario
    * REGRA CRITICA: Apenas RETURN DODEFAULT()
    * FormBase.Init() ja chama InicializarForm() - NAO duplicar a chamada!
    *===========================================================================
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *===========================================================================
    * InicializarForm - Configura estrutura completa
    * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
    *===========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigLcNv2BO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SigLcNv2BO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigLcNv2.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                    THIS.AjustarBotoesPorModo()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSigLcNv2:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv2.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
    * Top=-29 para esconder abas; controles compensam +29 no Top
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
    * ConfigurarPaginaLista - Page1 (Lista): cabecalho, Grid (Cods/Descs, per
    * Init.pColuna do legado) e botoes CRUD (Incluir/Visualizar/Alterar/
    * Excluir/Buscar + Encerrar canonico)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina, loc_oGrid
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado) - Top=2+29=31
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top         = 31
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

        *-- Container Botoes CRUD (Grupo_op no legado) - canonico Left=542, Top=29
        loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
        WITH loc_oPagina.cnt_4c_Botoes
            .Top         = 29
            .Left        = 542
            .Width       = 390
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Incluir (Left=5)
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

        *-- Botao Visualizar (Left=80)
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

        *-- Botao Alterar (Left=155)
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

        *-- Botao Excluir (Left=230)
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

        *-- Botao Buscar (Left=305)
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

        *-- Container Saida - PADRAO CANONICO (prevalece sobre legado, CLAUDE.md regra #10)
        loc_oPagina.AddObject("cnt_4c_Saida", "Container")
        WITH loc_oPagina.cnt_4c_Saida
            .Top         = 29
            .Left        = 917
            .Width       = 90
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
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

        *-- Grid de listagem (Top=117=88+29, Left=26, Width=890, Height=498)
        *-- Colunas Cods/Descs per Init.pColuna do legado (widths 080/150)
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        loc_oGrid = loc_oPagina.grd_4c_Lista
        *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
        loc_oGrid.ColumnCount = 2
        WITH loc_oGrid
            .Top                = 117
            .Left               = 26
            .Width              = 890
            .Height             = 498
            .FontName           = "Verdana"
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
            .GridLines          = 3
            .ReadOnly           = .T.
            .Visible            = .T.
            .Column1.Width           = 80
            .Column1.Header1.Caption = "C" + CHR(243) + "digo"
            .Column2.Width           = 150
            .Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
        ENDWITH
        BINDEVENT(loc_oGrid, "DblClick", THIS, "BtnVisualizarClick")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Page2 (Dados): cabecalho (regra #11, nas duas
    * paginas), botoes de acao e primeira metade dos campos (Codigo/Descricao).
    * Fase 6 adiciona a grade de niveis (grdNivel).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina, loc_oGrid
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (faixa cinza - CLAUDE.md regra #11, nas DUAS
        *-- paginas). DEVE ser o PRIMEIRO AddObject da pagina: os containers
        *-- de botao (Top 29..33) sao criados DEPOIS para desenhar por cima.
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

        *-- Container Botoes de Acao (Grupo_Salva no legado) - canonico Left=842, Top=33
        *-- Criado DEPOIS do cabecalho para desenhar por cima (regra #11)
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 33
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle = 0
            .BackColor   = RGB(255, 255, 255)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Confirmar (Grupo_Salva.Salva no legado, Left=5)
        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            .Caption         = "Confirmar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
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
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")

        *-- Botao Cancelar (Grupo_Salva.Cancelar no legado, Left=80)
        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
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
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")

        *-- Label "Codigo :" (Say1 no legado, Top=141+29=170) - classe say
        *-- pura: sem Width/Alignment no dump -> AutoSize/esquerda (regra #23)
        loc_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPagina.lbl_4c_Label1
            .Caption   = "C" + CHR(243) + "digo :"
            .Top       = 170
            .Left      = 396
            .Width     = 43
            .Height    = 17
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- TextBox Codigo (getCods no legado, Top=137+29=166) - SigLcNv2.cods
        *-- char(2), chave de negocio (getCods.plprocurar = .T. no legado)
        loc_oPagina.AddObject("txt_4c_Codigo", "TextBox")
        WITH loc_oPagina.txt_4c_Codigo
            .Top           = 166
            .Left          = 443
            .Width         = 31
            .Height        = 24
            .MaxLength     = 2
            .Format        = "K!"
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .Value         = ""
            .Visible       = .T.
        ENDWITH

        *-- Label "Descricao :" (Say2 no legado, Top=167+29=196)
        loc_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.lbl_4c_Label2
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o :"
            .Top       = 196
            .Left      = 383
            .Width     = 56
            .Height    = 17
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- TextBox Descricao (getDescs no legado, Top=163+29=192) - SigLcNv2.descs char(20)
        loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
        WITH loc_oPagina.txt_4c_Descricao
            .Top           = 192
            .Left          = 443
            .Width         = 179
            .Height        = 24
            .MaxLength     = 20
            .Format        = "K!"
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .Value         = ""
            .Visible       = .T.
        ENDWITH

        *-- Grade de Niveis (grdNivel no legado, Top=190+29=219, Left=357,
        *-- Width=320, Height=387). Mostra TODOS os niveis de SigLcNv1,
        *-- marcados (checkbox) conforme o XML gravado em Nivel. NAO vincula
        *-- RecordSource/ControlSource aqui: cursor_4c_Niveis so existe apos
        *-- SigLcNv2BO.CarregarGradeNiveis() rodar (CarregarGradeNiveis do
        *-- Form, chamado por Incluir/Alterar/Visualizar) - bind fica la.
        loc_oPagina.AddObject("grd_4c_Dados", "Grid")
        loc_oGrid = loc_oPagina.grd_4c_Dados

        *-- DESFAZER auto-bind ANTES do ColumnCount (regra #18 - grid nasce
        *-- ligado ao alias da work area corrente; com coluna ja vinculada a
        *-- campo incompativel, o AddObject do CheckBox na Column3 estoura
        *-- "Data type mismatch" e InicializarForm devolve .F.)
        loc_oGrid.RecordSourceType = 1
        loc_oGrid.RecordSource     = ""

        WITH loc_oGrid
            .Top           = 219
            .Left          = 357
            .Width         = 320
            .Height        = 387
            .FontName      = "Tahoma"
            .FontSize      = 8
            .DeleteMark    = .F.
            .RecordMark    = .F.
            .RowHeight     = 16
            .ScrollBars    = 2
            .GridLineColor = RGB(238, 238, 238)
            .ColumnCount   = 3
            .ReadOnly      = .F.
            .Visible       = .T.
        ENDWITH

        *-- Column1 - Localizacao (Descs). ColumnOrder=2 (2a posicao visual)
        WITH loc_oGrid.Column1
            .FontName          = "Tahoma"
            .FontSize          = 8
            .ColumnOrder       = 2
            .Width             = 228
            .Movable           = .F.
            .Resizable         = .F.
            .Header1.FontName  = "Tahoma"
            .Header1.FontSize  = 8
            .Header1.Alignment = 2
            .Header1.Caption   = "Localiza" + CHR(231) + CHR(227) + "o"
            .Text1.FontName    = "Tahoma"
            .Text1.FontSize    = 8
            .Text1.Alignment   = 3
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ReadOnly    = .T.    && legado: Column1.Text1.When -> Return .F. (descs nao eh digitavel)
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Column2 - Codigo (Cods). ColumnOrder=3 (3a posicao visual)
        WITH loc_oGrid.Column2
            .FontName          = "Tahoma"
            .FontSize          = 8
            .ColumnOrder       = 3
            .Width             = 50
            .Movable           = .F.
            .Resizable         = .F.
            .Header1.FontName  = "Tahoma"
            .Header1.FontSize  = 8
            .Header1.Alignment = 2
            .Header1.Caption   = "C" + CHR(243) + "digo"
            .Text1.FontName    = "Tahoma"
            .Text1.FontSize    = 8
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ReadOnly    = .T.
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Column3 - Marcas (checkbox). ColumnOrder=1 (1a posicao visual -
        *-- igual ao legado, onde Column3.ControlSource=Marcas eh a 1a col)
        WITH loc_oGrid.Column3
            .FontName         = "Tahoma"
            .FontSize         = 8
            .ColumnOrder      = 1
            .Width            = 17
            .Header1.FontName = "Tahoma"
            .Header1.FontSize = 8
            .Header1.Caption  = ""
        ENDWITH

        *-- CheckBox via AddObject + CurrentControl (regra #18) - sem isto a
        *-- coluna continua desenhando Text1 e o checkbox nunca aparece.
        loc_oGrid.Column3.AddObject("chk_4c_Check1", "CheckBox")
        WITH loc_oGrid.Column3.chk_4c_Check1
            .Top       = 1
            .Left      = 1
            .Height    = 14
            .Width     = 14
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .Caption   = ""
            *-- .Value NUMERICO: a coluna liga em cursor_4c_Niveis.Marcas
            *-- N(1,0) - CheckBox nasce com .Value LOGICO (.F.) e, sem isto,
            *-- o bind do ControlSource estoura "Data type mismatch".
            .Value     = 0
            .Visible   = .T.
        ENDWITH
        loc_oGrid.Column3.CurrentControl = "chk_4c_Check1"
        loc_oGrid.Column3.Sparse         = .F.
        loc_oGrid.Column3.ReadOnly       = .F.

        *-- Toggle do checkbox (Check1.Click/MouseDown/MouseUp/KeyPress do
        *-- legado): o Click nativo eh suprimido (NODEFAULT) e o valor
        *-- alterna por codigo no KeyPress (Enter/Espaco) - MouseUp simula
        *-- Enter para o clique do mouse tambem alternar.
        BINDEVENT(loc_oGrid.Column3.chk_4c_Check1, "Click",     THIS, "ChkNivelClick")
        BINDEVENT(loc_oGrid.Column3.chk_4c_Check1, "MouseDown", THIS, "ChkNivelMouseDown")
        BINDEVENT(loc_oGrid.Column3.chk_4c_Check1, "MouseUp",   THIS, "ChkNivelMouseUp")
        BINDEVENT(loc_oGrid.Column3.chk_4c_Check1, "KeyPress",  THIS, "ChkNivelKeyPress")

        *-- Ordem de tabulacao do SCX (TabIndex: Say1=1, getCods=2, Say2=3,
        *-- getDescs=4, grdNivel=5, Grupo_Salva=6): o bloco de botoes vem por
        *-- ULTIMO. Sem isto, a ordem de criacao faz o Tab sair de
        *-- Confirmar/Cancelar ANTES do Codigo - divergencia do PILAR 1.
        *-- Atribuir em ordem CRESCENTE do valor alvo e DEPOIS de todos os
        *-- AddObject: medido no VFP9 (automation\probe_tabindex.prg) que
        *-- setar TabIndex DESLOCA os demais, e so a ordem crescente produz o
        *-- resultado pretendido (Codigo=1, Descricao=2, Grade=3, Botoes=4;
        *-- cabecalho e labels, que nao recebem foco, vao para 5..7).
        loc_oPagina.txt_4c_Codigo.TabIndex     = 1
        loc_oPagina.txt_4c_Descricao.TabIndex  = 2
        loc_oPagina.grd_4c_Dados.TabIndex      = 3
        loc_oPagina.cnt_4c_BotoesAcao.TabIndex = 4

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * CarregarLista - Carrega dados no grid da Page1
    * OBRIGATORIO: ControlSource/Width/Header1.Caption reconfigurados APOS
    * RecordSource (Problema 2/48: RecordSource reseta auto-bind e cabecalhos)
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        *-- Sem conexao SQL (ValidarUIFidelity define gnConnHandle = -1) o
        *-- Buscar estoura e o CATCH do BO abre MsgErro MODAL, que pendura o
        *-- processo headless. O guard fica AQUI, e nao so no InicializarForm,
        *-- porque AlternarPagina(1) tambem chama CarregarLista.
        IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
            RETURN .T.
        ENDIF

        TRY
            IF !THIS.this_oBusinessObject.Buscar("")
                loc_lResultado = .F.
            ELSE
                loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                *-- ColumnCount/RecordSource FORA do WITH (Problema 36)
                loc_oGrid.ColumnCount  = 2
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                *-- ControlSource APOS RecordSource (auto-bind seria sobrescrito)
                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.cods"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"

                *-- Fonte ANTES das larguras (regra #53.5): medido no VFP9 em
                *-- automation\probe_gridfont_width.prg que reatribuir
                *-- Grid.FontName/FontSize RECALCULA Column.Width (80 -> 43 e
                *-- 150 -> 144). Com o FormatarGridLista no fim, as larguras do
                *-- pColuna do legado (080/150) eram apagadas em silencio.
                THIS.FormatarGridLista(loc_oGrid)

                *-- Width por ULTIMO entre o que o RecordSource/fonte resetam
                loc_oGrid.Column1.Width = 80
                loc_oGrid.Column2.Width = 150

                *-- Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
                loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
                loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv2.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
    * Ao voltar para Page1, recarrega a lista
    *===========================================================================
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
                MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + TRANSFORM(par_nPagina))
            ELSE
                THIS.pgf_4c_Paginas.ActivePage = par_nPagina

                IF par_nPagina = 1
                    THIS.this_cModoAtual = "LISTA"
                    THIS.CarregarLista()
                ENDIF

                *-- FUNIL de volta (regra #40): reabilitar os botoes AQUI, e nao
                *-- em cada Btn*Click de entrada. Fora do IF para que a ida a
                *-- Page2 tambem apague os botoes da Lista e ajuste Confirmar.
                THIS.AjustarBotoesPorModo()

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
                "FormSigLcNv2.AlternarPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * CarregarGradeNiveis - Monta e vincula a grade de niveis (SigLcNv1) na
    * Page2. Chamado ao entrar em INCLUIR/ALTERAR/VISUALIZAR. O BO monta
    * cursor_4c_Niveis (todos os niveis + marcas vindas do XML gravado); o
    * Form so faz o bind (RecordSource reseta Width/Header/CurrentControl -
    * regra #18/#48, reaplicados na ordem canonica).
    *===========================================================================
    PROCEDURE CarregarGradeNiveis()
        LOCAL loc_oGrid, loc_lResultado
        loc_lResultado = .F.

        loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Dados

        *-- DESVINCULAR a grade ANTES de o BO rodar o SQLEXEC - exatamente a
        *-- ordem do legado, que faz "grdNivel.RecordSource = []" ANTES do
        *-- SqlExecute em Pagina.Lista.Grupo_op.Click. Da 2a entrada na
        *-- Page2 em diante o alias cursor_4c_Niveis ainda esta ligado a
        *-- grade; o SQLEXEC substitui o alias e, com a grade vinculada, o
        *-- VFP zera o ColumnCount e DESTROI o chk_4c_Check1 criado por
        *-- AddObject na Column3 (o CurrentControl seguinte estouraria
        *-- "Unknown member CHK_4C_CHECK1" e a marcacao sumiria da tela).
        *-- Column3 volta para Text1 porque RecordSource auto-liga por
        *-- POSICAO: com o CheckBox como CurrentControl, a 3a posicao do
        *-- cursor (descs, char) colide com o Value numerico - "Data type
        *-- mismatch".
        loc_oGrid.Column3.CurrentControl = "Text1"
        loc_oGrid.RecordSource = ""

        IF THIS.this_oBusinessObject.CarregarGradeNiveis()
            loc_oGrid.RecordSource = "cursor_4c_Niveis"
            loc_oGrid.Column1.ControlSource = "cursor_4c_Niveis.descs"
            loc_oGrid.Column2.ControlSource = "cursor_4c_Niveis.cods"
            loc_oGrid.Column3.ControlSource = "cursor_4c_Niveis.Marcas"

            loc_oGrid.Column1.Width           = 228
            loc_oGrid.Column1.Header1.Caption = "Localiza" + CHR(231) + CHR(227) + "o"

            loc_oGrid.Column2.Width           = 50
            loc_oGrid.Column2.Header1.Caption = "C" + CHR(243) + "digo"

            loc_oGrid.Column3.Width           = 17
            loc_oGrid.Column3.Header1.Caption = ""
            loc_oGrid.Column3.CurrentControl  = "chk_4c_Check1"
            loc_oGrid.Column3.Sparse          = .F.

            SELECT cursor_4c_Niveis
            GO TOP
            loc_oGrid.Refresh()

            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * ChkNivelClick/MouseDown/MouseUp/KeyPress - toggle do checkbox Marcas
    * (Column3.Check1 do legado). O Click/MouseDown nativos sao suprimidos
    * (NODEFAULT) e o valor alterna por codigo no KeyPress (Enter/Espaco);
    * MouseUp simula Enter para o clique do mouse tambem alternar.
    *===========================================================================
    PROCEDURE ChkNivelClick()
        NODEFAULT
    ENDPROC

    PROCEDURE ChkNivelMouseDown(par_nButton, par_nShift, par_nXCoord, par_nYCoord)
        NODEFAULT
    ENDPROC

    PROCEDURE ChkNivelMouseUp(par_nButton, par_nShift, par_nXCoord, par_nYCoord)
        THIS.ChkNivelKeyPress(13, 0)
        NODEFAULT
    ENDPROC

    *===========================================================================
    * ChkNivelKeyPress - Column3.Check1.KeyPress do legado:
    *   Replace crSigLcNv1.Marcas With IIf(Marcas==0,1,0) / Refresh
    * When do legado: so age em INSERIR/ALTERAR.
    *===========================================================================
    PROCEDURE ChkNivelKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            RETURN
        ENDIF

        IF !INLIST(par_nKeyCode, 13, 32)
            RETURN
        ENDIF

        IF USED("cursor_4c_Niveis") AND !EOF("cursor_4c_Niveis")
            REPLACE cursor_4c_Niveis.Marcas WITH IIF(cursor_4c_Niveis.Marcas = 0, 1, 0)
            THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
        ENDIF

        NODEFAULT
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere Codigo/Descricao da Page2 para o BO
    *===========================================================================
    PROCEDURE FormParaBO()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        THIS.this_oBusinessObject.this_cCods  = ALLTRIM(loc_oPagina.txt_4c_Codigo.Value)
        THIS.this_oBusinessObject.this_cDescs = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere Codigo/Descricao do BO para a Page2
    *===========================================================================
    PROCEDURE BOParaForm()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Codigo.Value    = THIS.this_oBusinessObject.this_cCods
        loc_oPagina.txt_4c_Descricao.Value = THIS.this_oBusinessObject.this_cDescs
    ENDPROC

    *===========================================================================
    * LimparCamposDados - Limpa Codigo/Descricao da Page2
    *===========================================================================
    PROCEDURE LimparCamposDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Codigo.Value    = ""
        loc_oPagina.txt_4c_Descricao.Value = ""
    ENDPROC

    *===========================================================================
    * HabilitarCamposDados - Habilita/desabilita campos e o botao Confirmar
    * da Page2. Codigo (chave de negocio) so eh editavel em INCLUIR e BUSCAR
    * - no legado, getCods.When = InList(pcEscolha,'INSERIR','PROCURAR') e
    * getCods eh o UNICO campo com plprocurar = .T., por isso a Descricao
    * fica travada no modo BUSCAR (busca por exemplo so pelo Codigo).
    *===========================================================================
    PROCEDURE HabilitarCamposDados(par_lHabilitar)
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Codigo.Enabled = par_lHabilitar AND ;
            INLIST(THIS.this_cModoAtual, "INCLUIR", "BUSCAR")

        loc_oPagina.txt_4c_Descricao.Enabled = par_lHabilitar AND ;
            INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")

        loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = par_lHabilitar
    ENDPROC

    *===========================================================================
    * PosicionarFocoDados - Do Case do fim de Pagina.Lista.Grupo_op.Click
    * (SIGLCNV2.SCX):
    *   INSERIR/PROCURAR -> getCods | ALTERAR -> getDescs
    *   Otherwise (VISUALIZAR) -> Grupo_Salva.Salva
    * Em VISUALIZAR o Confirmar fica desabilitado (padrao do sistema novo
    * para o modo consulta), entao o foco cai no Cancelar - SetFocus em
    * controle com Enabled = .F. dispara erro de runtime.
    *===========================================================================
    PROCEDURE PosicionarFocoDados()
        LOCAL loc_oPagina, loc_oAlvo
        loc_oPagina = THIS.pgf_4c_Paginas.Page2
        loc_oAlvo   = .NULL.

        DO CASE
            CASE INLIST(THIS.this_cModoAtual, "INCLUIR", "BUSCAR")
                loc_oAlvo = loc_oPagina.txt_4c_Codigo

            CASE THIS.this_cModoAtual = "ALTERAR"
                loc_oAlvo = loc_oPagina.txt_4c_Descricao

            OTHERWISE
                loc_oAlvo = loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
        ENDCASE

        IF VARTYPE(loc_oAlvo) = "O" AND !(loc_oAlvo.Enabled AND loc_oAlvo.Visible)
            loc_oAlvo = loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
        ENDIF

        IF VARTYPE(loc_oAlvo) = "O" AND loc_oAlvo.Enabled AND loc_oAlvo.Visible
            loc_oAlvo.SetFocus()
        ENDIF
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
    *===========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto, loc_nP

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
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
    * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
    *===========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        TRY
            WITH par_oGrid
                .FontName = "Tahoma"
                .FontSize = 8
            ENDWITH
        CATCH TO loException
            MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
                "FormSigLcNv2.FormatarGridLista")
        ENDTRY
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Repoe o estado dos botoes conforme this_cModoAtual.
    *
    * Chamado pelo FUNIL AlternarPagina (regra #40): quem so chama este metodo
    * nos Btn*Click de ENTRADA (Incluir/Alterar/Visualizar/Buscar) deixa os 5
    * botoes da Lista cinza depois de GRAVAR e depois de CANCELAR - nao estoura,
    * nao entra em log, e a tela fica inutilizavel ate ser fechada.
    *
    * Page1 (Lista): os 5 botoes CRUD so vivem no modo LISTA; Visualizar/
    * Alterar/Excluir exigem ainda registro posicionado no cursor.
    * Page2 (Dados): Confirmar desabilitado em VISUALIZAR (padrao do sistema
    * novo para o modo consulta - PosicionarFocoDados conta com isso);
    * Cancelar SEMPRE habilitado, senao o usuario fica preso na ficha.
    * Grade de niveis: a coluna do CheckBox (Marcas) so aceita clique em
    * INCLUIR/ALTERAR - Column3.Check1.When do legado eh
    * InList(pcEscolha,'INSERIR','ALTERAR'). Column.ReadOnly DEPOIS do
    * Grid.ReadOnly (regra #18 - o do grid propaga e sobrescreve a coluna).
    *
    * PUBLIC: TesteAutomatico.prg chama THIS.oForm.AjustarBotoesPorModo() de
    * FORA da classe (regra #3) - PROTECTED falharia com "Property
    * AJUSTARBOTOESPORMODO is not found."
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oPg1, loc_oPg2, loc_lLista, loc_lTemRegistro, loc_lEditando, loc_oGrid

        TRY
            loc_oPg1   = THIS.pgf_4c_Paginas.Page1
            loc_oPg2   = THIS.pgf_4c_Paginas.Page2
            loc_lLista = (THIS.this_cModoAtual = "LISTA")

            loc_lTemRegistro = loc_lLista AND USED("cursor_4c_Dados") AND ;
                RECCOUNT("cursor_4c_Dados") > 0 AND !EOF("cursor_4c_Dados")

            WITH loc_oPg1.cnt_4c_Botoes
                .cmd_4c_Incluir.Enabled    = loc_lLista
                .cmd_4c_Visualizar.Enabled = loc_lTemRegistro
                .cmd_4c_Alterar.Enabled    = loc_lTemRegistro
                .cmd_4c_Excluir.Enabled    = loc_lTemRegistro
                .cmd_4c_Buscar.Enabled     = loc_lLista
                .Visible                   = .T.
            ENDWITH

            *-- Encerrar NUNCA desabilita: eh a unica saida da tela
            loc_oPg1.cnt_4c_Saida.cmd_4c_Encerrar.Enabled = .T.
            loc_oPg1.cnt_4c_Saida.Visible                 = .T.

            WITH loc_oPg2.cnt_4c_BotoesAcao
                .cmd_4c_Confirmar.Enabled = (THIS.this_cModoAtual != "VISUALIZAR")
                .cmd_4c_Cancelar.Enabled  = .T.
                .Visible                  = .T.
            ENDWITH

            loc_lEditando = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            loc_oGrid     = loc_oPg2.grd_4c_Dados

            loc_oGrid.ReadOnly         = !loc_lEditando
            loc_oGrid.Column3.ReadOnly = !loc_lEditando

        CATCH TO loException
            MostrarErro("Erro ao ajustar bot" + CHR(245) + "es:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv2.AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Prepara BO para novo registro e navega para Page2
    * PUBLIC: BINDEVENT requer metodo publico
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        TRY
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.this_cModoAtual = "INCLUIR"
            THIS.AlternarPagina(2)
            THIS.LimparCamposDados()
            THIS.CarregarGradeNiveis()
            THIS.HabilitarCamposDados(.T.)
            THIS.AjustarBotoesPorModo()
            THIS.PosicionarFocoDados()
        CATCH TO loException
            MostrarErro("Erro em BtnIncluirClick:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv2.BtnIncluirClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnVisualizarClick - Carrega registro selecionado em modo somente leitura
    * PUBLIC: BINDEVENT requer metodo publico
    *===========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_cCidchaves
        loc_cCidchaves = ""

        TRY

            IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
            ENDIF

            IF EMPTY(loc_cCidchaves)
                MsgAviso("Selecione um registro para visualizar.")
            ELSE
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
                    THIS.this_cModoAtual = "VISUALIZAR"
                    THIS.AlternarPagina(2)
                    THIS.BOParaForm()
                    THIS.CarregarGradeNiveis()
                    THIS.HabilitarCamposDados(.F.)
                    THIS.AjustarBotoesPorModo()
                    THIS.PosicionarFocoDados()
                ELSE
                    MsgAviso("Registro n" + CHR(227) + "o encontrado. A lista ser" + ;
                        CHR(225) + " atualizada.")
                    THIS.CarregarLista()
                    THIS.AjustarBotoesPorModo()
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro em BtnVisualizarClick:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv2.BtnVisualizarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnAlterarClick - Carrega registro selecionado para edicao
    * PUBLIC: BINDEVENT requer metodo publico
    *===========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_cCidchaves
        loc_cCidchaves = ""

        TRY

            IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
            ENDIF

            IF EMPTY(loc_cCidchaves)
                MsgAviso("Selecione um registro para alterar.")
            ELSE
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
                    THIS.this_oBusinessObject.EditarRegistro()
                    THIS.this_cModoAtual = "ALTERAR"
                    THIS.AlternarPagina(2)
                    THIS.BOParaForm()
                    THIS.CarregarGradeNiveis()
                    THIS.HabilitarCamposDados(.T.)
                    THIS.AjustarBotoesPorModo()
                    THIS.PosicionarFocoDados()
                ELSE
                    MsgAviso("Registro n" + CHR(227) + "o encontrado. A lista ser" + ;
                        CHR(225) + " atualizada.")
                    THIS.CarregarLista()
                    THIS.AjustarBotoesPorModo()
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro em BtnAlterarClick:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv2.BtnAlterarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnExcluirClick - Exclui registro selecionado apos confirmacao
    * PUBLIC: BINDEVENT requer metodo publico
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cCidchaves, loc_cCodigo
        loc_cCidchaves = ""
        loc_cCodigo    = ""

        TRY

            IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
                loc_cCodigo    = ALLTRIM(cursor_4c_Dados.cods)
            ENDIF

            IF EMPTY(loc_cCidchaves)
                MsgAviso("Selecione um registro para excluir.")
            ELSE
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
                    IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do n" + CHR(237) + ;
                        "vel de localiza" + CHR(231) + CHR(227) + "o [" + loc_cCodigo + "]?", ;
                        "Confirmar Exclus" + CHR(227) + "o")
                        IF THIS.this_oBusinessObject.Excluir()
                            MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
                            THIS.CarregarLista()
                            THIS.AjustarBotoesPorModo()
                        ENDIF
                    ENDIF
                ELSE
                    MsgAviso("Registro n" + CHR(227) + "o encontrado. A lista ser" + ;
                        CHR(225) + " atualizada.")
                    THIS.CarregarLista()
                    THIS.AjustarBotoesPorModo()
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro em BtnExcluirClick:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv2.BtnExcluirClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - BUSCA POR EXEMPLO (pcEscolha = PROCURAR do legado).
    * O SCX tem PROCEDURE msv_procurar e getCods.plprocurar = .T.: o Buscar
    * NAO abre picker - poe o form no modo BUSCAR, limpa a ficha, vai para a
    * pagina de Dados com APENAS o Codigo digitavel, e quem executa a
    * localizacao eh o Confirmar (ver BtnSalvarClick).
    * PUBLIC: BINDEVENT requer metodo publico
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        TRY
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.this_cModoAtual = "BUSCAR"
            THIS.AlternarPagina(2)
            THIS.LimparCamposDados()
            THIS.CarregarGradeNiveis()
            THIS.HabilitarCamposDados(.T.)
            THIS.AjustarBotoesPorModo()
            THIS.PosicionarFocoDados()
        CATCH TO loException
            MostrarErro("Erro em BtnBuscarClick:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv2.BtnBuscarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * LocalizarNaLista - msv_procurar do legado:
    *   If Not Empty(getCods.Value)
    *       poDataMgr.LocateCursor([crSigLcNv2], [Cods], getCods.Value)
    * Localiza na lista JA carregada (nao refiltra a consulta - o legado
    * mantem a lista inteira e so reposiciona o ponteiro) e reposiciona a
    * grade. Sem o Refresh a grade continua desenhando a linha anterior.
    *===========================================================================
    PROCEDURE LocalizarNaLista(par_cCodigo)
        LOCAL loc_cCodigo, loc_nRegAnterior, loc_lAchou

        loc_cCodigo = IIF(VARTYPE(par_cCodigo) = "C", ALLTRIM(par_cCodigo), "")
        loc_lAchou  = .F.

        IF !EMPTY(loc_cCodigo) AND USED("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_nRegAnterior = RECNO("cursor_4c_Dados")

            LOCATE FOR UPPER(ALLTRIM(NVL(cursor_4c_Dados.cods, ""))) == UPPER(loc_cCodigo)
            loc_lAchou = FOUND()

            IF !loc_lAchou
                *-- Nao achou: devolve o ponteiro para onde estava (o legado
                *-- nao esvazia nem reordena a lista quando a busca falha).
                IF BETWEEN(loc_nRegAnterior, 1, RECCOUNT("cursor_4c_Dados"))
                    GO loc_nRegAnterior IN cursor_4c_Dados
                ENDIF
            ENDIF

            THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
        ENDIF

        RETURN loc_lAchou
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Confirmar (Grupo_Salva.Salva no legado): grava
    * Codigo/Descricao + a marcacao de niveis (cursor_4c_Niveis -> XML em
    * this_cNivel, montado dentro de Inserir()/Atualizar() do BO). Sem
    * ELSE (regra #20 - BusinessBase.Salvar() ja chama ExibirFalha em toda
    * falha de validacao/gravacao).
    * PUBLIC: BINDEVENT requer metodo publico.
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_cCodBusca, loc_lResultado
        loc_lResultado = .F.

        TRY
            *-- Modo BUSCAR (PROCURAR do legado): o Salva.Click do SCX so valida
            *-- e grava em INSERIR/ALTERAR; nos outros modos cai direto no
            *-- DoDefault (que dispara msv_procurar) + mAtivaPagina1. Aqui:
            *-- volta para a Lista e reposiciona no codigo digitado.
            *-- IF/ELSE (sem RETURN antecipado): RETURN dentro de TRY dispara
            *-- "RETURN/RETRY statement not allowed in TRY/CATCH" (regra #1).
            IF THIS.this_cModoAtual = "BUSCAR"
                loc_cCodBusca = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c_Codigo.Value)
                THIS.AlternarPagina(1)
                THIS.LocalizarNaLista(loc_cCodBusca)
                loc_lResultado = .T.
            ELSE
                THIS.FormParaBO()

                *-- Sem ELSE (regra #20): BusinessBase.Salvar() ja chama
                *-- ExibirFalha em todo caminho de recusa/erro.
                IF THIS.this_oBusinessObject.Salvar()
                    MsgInfo("Registro salvo com sucesso!")
                    THIS.AlternarPagina(1)
                    loc_lResultado = .T.
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao gravar n" + CHR(237) + "vel de localiza" + ;
                CHR(231) + CHR(227) + "o:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv2.BtnSalvarClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Cancelar (Grupo_Salva.Cancelar no legado)
    * PUBLIC: BINDEVENT requer metodo publico.
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        TRY
            THIS.this_oBusinessObject.CancelarEdicao()
            THIS.AlternarPagina(1)
        CATCH TO loException
            MostrarErro("Erro em BtnCancelarClick:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv2.BtnCancelarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario
    * PUBLIC: BINDEVENT requer metodo publico
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        TRY
            THIS.Release()
        CATCH TO loException
            MostrarErro("Erro em BtnEncerrarClick:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv2.BtnEncerrarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * Destroy - Libera recursos ao fechar o formulario
    *===========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF

        IF USED("cursor_4c_Niveis")
            USE IN cursor_4c_Niveis
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
