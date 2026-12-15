*==============================================================================
* FormSigLcNv4.prg - Formulario de Cadastro de Nivel de Localizacao
* Migrado de: SIGLCNV4.SCX (frmcadastro)
*==============================================================================

DEFINE CLASS FormSigLcNv4 AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Cadastro de Nivel de Localiza" + CHR(231) + CHR(227) + "o"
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
            THIS.this_oBusinessObject = CREATEOBJECT("SigLcNv4BO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SigLcNv4BO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigLcNv4.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSigLcNv4:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv4.InicializarForm")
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
    * ConfigurarPaginaLista - Page1 (Lista): faixa de cabecalho + Grid de
    * niveis de localizacao (cods/descs) + botoes CRUD (Incluir, Visualizar,
    * Alterar, Excluir, Buscar) + container de saida (Encerrar).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado) - faixa cinza do topo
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

        *-- Container Botoes CRUD (Grupo_op no legado: Left=543, Top=-1, Width=390, Height=85)
        *-- Canonico: Left=542, Top=29 (-1+29 compensacao), Width=390, Height=85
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
            .FontName        = "Comic Sans MS"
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
            .FontName        = "Comic Sans MS"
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
            .FontName        = "Comic Sans MS"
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
            .FontName        = "Comic Sans MS"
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
            .FontName        = "Comic Sans MS"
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

        *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10, prevalece sobre o legado)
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
            .FontName        = "Comic Sans MS"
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

        *-- Grid de listagem dos niveis de localizacao (cods/descs)
        *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
        *-- Width=880: nao sobrepoe cnt_4c_Saida (Left=917), margem de 11px
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        *-- ColumnCount FORA do WITH (regra #36: dentro do WITH nao cria colunas imediatamente)
        loc_oPagina.grd_4c_Lista.ColumnCount = 2
        WITH loc_oPagina.grd_4c_Lista
            .Top                = 117
            .Left               = 26
            .Width              = 880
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
            .Visible            = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Estrutura base da Page2 (Dados)
    * Cabecalho + container de botoes de acao (vazio - botoes/campos em fases futuras)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Cabecalho cinza (identico ao da pagina Lista) - CLAUDE.md regra #11
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top         = 29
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
                .Left      = 10
                .Width     = THIS.Width
                .Height    = 40
                .FontName  = "Tahoma"
                .FontSize  = 16
                .FontBold  = .T.
                .ForeColor = RGB(0, 0, 0)
                .BackStyle = 0
                .AutoSize  = .F.
                .Visible   = .T.
            ENDWITH

            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Caption   = THIS.Caption
                .Top       = 18
                .Left      = 10
                .Width     = THIS.Width
                .Height    = 46
                .FontName  = "Tahoma"
                .FontSize  = 16
                .FontBold  = .T.
                .ForeColor = RGB(255, 255, 255)
                .BackStyle = 0
                .AutoSize  = .F.
                .Visible   = .T.
            ENDWITH
        ENDWITH

        *-- Container BotoesAcao (Grupo_Salva no legado: Left=817, Top=11, Width=160, Height=85)
        *-- Com compensacao PageFrame +29: Top=40 (11+29)
        *-- Confirmar (BtnSalvarClick) e Cancelar (BtnCancelarClick) sao
        *-- criados logo abaixo, ja com o BINDEVENT de Click
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 40
            .Left        = 817
            .Width       = 160
            .Height      = 85
            .BackStyle = 1
            .BackColor = RGB(255, 255, 255)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Confirmar (Left=5)
        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            .Caption         = "Confirmar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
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

        *-- Botao Cancelar (Left=80)
        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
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

        *----------------------------------------------------------------------
        *-- CAMPOS PARTE 1/2 - Say1/getCods (Codigo do Nivel de Localizacao)
        *-- Compensacao PageFrame.Top=-29: Top_migrado = Top_legado + 29
        *----------------------------------------------------------------------

        *-- Label "Codigo :" (Say1, top 141+29=170, left=397)
        loc_oPagina.AddObject("lbl_4c_Codigo", "Label")
        WITH loc_oPagina.lbl_4c_Codigo
            .Caption   = "C" + CHR(243) + "digo :"
            .Top       = 170
            .Left      = 397
            .Width     = 42
            .Height    = 17
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- TextBox Codigo (getCods, top 137+29=166, left=443, width=44, height=24)
        *-- plprocurar=.T. no legado: editavel em INSERIR/PROCURAR, bloqueado em ALTERAR
        *-- (HabilitarCampos/AjustarBotoesPorModo ficam para fase de botoes/validacao)
        loc_oPagina.AddObject("txt_4c_Codigo", "TextBox")
        WITH loc_oPagina.txt_4c_Codigo
            .Value         = ""
            .Top           = 166
            .Left          = 443
            .Width         = 44
            .Height        = 24
            .MaxLength     = 4
            .FontName      = "Tahoma"
            .FontSize      = 8
            .Format        = "K!"
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        *-- CAMPOS PARTE 2/2 - Say2/getDescs (Descricao do Nivel de Localizacao)
        *-- Compensacao PageFrame.Top=-29: Top_migrado = Top_legado + 29
        *----------------------------------------------------------------------

        *-- Label "Descricao :" (Say2, top 167+29=196, left=384)
        loc_oPagina.AddObject("lbl_4c_Descricao", "Label")
        WITH loc_oPagina.lbl_4c_Descricao
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o :"
            .Top       = 196
            .Left      = 384
            .Width     = 59
            .Height    = 17
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- TextBox Descricao (getDescs, top 163+29=192, left=443, width=179, height=24)
        loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
        WITH loc_oPagina.txt_4c_Descricao
            .Value         = ""
            .Top           = 192
            .Left          = 443
            .Width         = 179
            .Height        = 24
            .MaxLength     = 20
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            *-- Format "K!" transcrito do SCX (getDescs): o "!" forca
            *-- MAIUSCULA, ou seja muda o DADO gravado, nao so a exibicao
            *-- (regra #49). SpecialEffect = 1 (borda plana) tambem vem do
            *-- dump e acompanha a caixa de 24px (regra #54).
            .Format        = "K!"
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *-- Grid de niveis de localizacao (grdNivel do legado) - marcacao via
        *-- checkbox das linhas de SigLcNv3. Posicao transcrita do SCX
        *-- (Top=190/Left=357 +29 compensacao). RecordSource/ControlSource
        *-- NAO sao ligados aqui (regra #41: o cursor_4c_Niveis so existe
        *-- apos BO.CarregarGradeNiveis, chamado por THIS.VincularGradeNiveis()
        *-- ao entrar em Incluir/Alterar/Visualizar) - aqui so a estrutura
        *-- estatica das colunas.
        loc_oPagina.AddObject("grd_4c_Nivel", "Grid")
        loc_oPagina.grd_4c_Nivel.ColumnCount = 3
        WITH loc_oPagina.grd_4c_Nivel
            .Top                = 219
            .Left               = 357
            .Width              = 320
            .Height             = 387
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
            .Visible            = .T.
        ENDWITH

        *-- Column1 (Localizacao/descs) e Column2 (Codigo/cods) somente leitura
        *-- (legado: Column1.Text1.When / Column2.Text1.When = Return .F.)
        loc_oPagina.grd_4c_Nivel.Column1.ReadOnly = .T.
        loc_oPagina.grd_4c_Nivel.Column2.ReadOnly = .T.

        *-- Column3 (Marcas) - checkbox de marcacao (regra #18: AddObject +
        *-- CurrentControl + Sparse=.F. + ReadOnly=.F. DEPOIS do Grid.ReadOnly).
        *-- A criacao, as propriedades e os 4 BINDEVENT ficam no instalador
        *-- IDEMPOTENTE, que VincularGradeNiveis re-chama a cada revinculo.
        THIS.GarantirCheckBoxNivel()
        loc_oPagina.grd_4c_Nivel.Column3.ReadOnly = .F.

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * Percorre Controls() de containers e Pages() de PageFrames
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
    * CarregarLista - Popula cursor_4c_Dados (SigLcNv4BO.Buscar) e liga o
    * Grid da Page1. ControlSource/Header APOS RecordSource (regras #41/#48:
    * ligar antes do cursor existir estoura "Alias is not found" no Init; o
    * RecordSource reseta Header/ControlSource atribuidos antes dele).
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            IF !THIS.this_oBusinessObject.Buscar("")
                loc_lResultado = .F.
            ELSE
                loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                loc_oGrid.ColumnCount  = 2
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.cods"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"

                loc_oGrid.Column1.Width = 80
                loc_oGrid.Column2.Width = 795

                loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
                loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"

                THIS.FormatarGridLista(loc_oGrid)
                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv4.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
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
                "FormSigLcNv4.FormatarGridLista")
        ENDTRY
    ENDPROC

    *===========================================================================
    * VincularGradeNiveis - Popula cursor_4c_Niveis (BO.CarregarGradeNiveis,
    * que ja mescla this_cNivel/XML nas marcas) e liga o Grid de niveis de
    * localizacao (SigLcNv3) da Page2. RecordSource/ControlSource/Header SO
    * depois de o cursor existir (regra #41) - por isso nao entra em
    * ConfigurarPaginaDados. Chamado por BtnIncluirClick/BtnAlterarClick/
    * BtnVisualizarClick/BtnBuscarClick, sempre com a Page2 ja ativa.
    *===========================================================================
    PROCEDURE VincularGradeNiveis()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel

            *-- Desvincula a grade ANTES de o BO derrubar/recriar o cursor
            *-- (legado: "This.parent.parent.Dados.grdNivel.RecordSource = []").
            *-- Fechar (USE IN) o alias que eh RecordSource de um Grid ARRASA a
            *-- celula da coluna: medido no VFP9 em 2026-12-09, ColumnCount e o
            *-- proprio objeto sobrevivem mas o CurrentControl volta VAZIO; em
            *-- outra medicao do projeto o objeto do Column.AddObject foi
            *-- destruido junto. Nos dois casos a Column3 volta a desenhar o
            *-- Text1 com 0/1 cru, sem como marcar linha nenhuma - sem erro e
            *-- sem log. Medido tambem que RecordSource = "" NAO arrasa nada
            *-- (ColumnCount=3, objeto vivo), por isso desvincular aqui eh
            *-- seguro; o GarantirCheckBoxNivel abaixo repoe a celula.
            loc_oGrid.RecordSource = ""

            IF !THIS.this_oBusinessObject.CarregarGradeNiveis()
                loc_lResultado = .F.
            ELSE
                loc_oGrid.ColumnCount  = 3
                loc_oGrid.RecordSource = "cursor_4c_Niveis"

                loc_oGrid.Column1.ControlSource = "cursor_4c_Niveis.descs"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Niveis.cods"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Niveis.marcas"

                loc_oGrid.Column1.Width = 190
                loc_oGrid.Column2.Width = 60
                loc_oGrid.Column3.Width = 50

                loc_oGrid.Column1.Header1.Caption = "Localiza" + CHR(231) + CHR(227) + "o"
                loc_oGrid.Column2.Header1.Caption = "C" + CHR(243) + "digo"
                loc_oGrid.Column3.Header1.Caption = ""

                *-- Repoe a celula da Column3 (CurrentControl/Sparse) e, se o
                *-- USE IN do BO tiver levado o objeto, recria o checkbox com
                *-- os 4 BINDEVENT do legado.
                THIS.GarantirCheckBoxNivel()

                *-- Column3.ReadOnly: so marca em INCLUIR/ALTERAR (legado:
                *-- Check1.When = InList(pcEscolha,'INSERIR','ALTERAR'))
                loc_oGrid.Column3.ReadOnly = !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")

                loc_oGrid.Refresh()
                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar n" + CHR(237) + "veis de localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv4.VincularGradeNiveis")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * GarantirCheckBoxNivel - Instalador IDEMPOTENTE do CheckBox de marcacao
    * da Column3 da grade de niveis (legado: grdNivel.Column3.Check1).
    * Chamado em DOIS pontos: na criacao (ConfigurarPaginaDados) e a cada
    * revinculo (VincularGradeNiveis) - o BO derruba e recria cursor_4c_Niveis,
    * e isso zera o CurrentControl da coluna (podendo levar tambem o objeto do
    * Column.AddObject), por isso a instalacao nao pode viver so na
    * configuracao. O PEMSTATUS eh o gate: AddObject repetido estouraria.
    * NAO atribuir .Value aqui: na 2a passada o ControlSource da coluna ja
    * esta ligado e a atribuicao gravaria na linha corrente do cursor.
    *===========================================================================
    PROTECTED PROCEDURE GarantirCheckBoxNivel()
        LOCAL loc_oColuna, loc_lNova

        loc_oColuna = THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel.Columns(3)
        loc_lNova   = !PEMSTATUS(loc_oColuna, "chk_4c_Check1", 5)

        IF loc_lNova
            loc_oColuna.AddObject("chk_4c_Check1", "CheckBox")

            WITH loc_oColuna.chk_4c_Check1
                .Caption = ""
                .Visible = .T.
            ENDWITH

            *-- Os 4 handlers do legado (Column3.Check1): o binding nativo do
            *-- CheckBox de coluna NAO alterna o valor - Click e MouseDown
            *-- suprimem o toggle padrao (NODEFAULT), MouseUp e KeyPress
            *-- alternam a marca por codigo. Vao JUNTO com o AddObject: objeto
            *-- recriado eh outro objeto e as ligacoes antigas morreram.
            BINDEVENT(loc_oColuna.chk_4c_Check1, "Click",     THIS, "ChkNivelClick")
            BINDEVENT(loc_oColuna.chk_4c_Check1, "MouseDown", THIS, "ChkNivelMouseDown")
            BINDEVENT(loc_oColuna.chk_4c_Check1, "MouseUp",   THIS, "ChkNivelMouseUp")
            BINDEVENT(loc_oColuna.chk_4c_Check1, "KeyPress",  THIS, "ChkNivelKeyPress")
        ENDIF

        *-- Sempre (regra #18): sem CurrentControl a coluna segue desenhando
        *-- o Text1 dela; sem Sparse=.F. o checkbox so aparece na linha ativa
        loc_oColuna.CurrentControl = "chk_4c_Check1"
        loc_oColuna.Sparse         = .F.
    ENDPROC

    *===========================================================================
    * FocarCampoInicial - Do Case final de Pagina.Lista.Grupo_op.Click
    * (SIGLCNV4.SCX): INSERIR/PROCURAR -> getCods, ALTERAR -> getDescs,
    * Otherwise (CONSULTAR) -> Grupo_Salva.Salva. SetFocus em controle
    * desabilitado/invisivel estoura em runtime, entao cada destino eh
    * conferido antes: em VISUALIZAR o Confirmar fica desabilitado
    * (AjustarBotoesPorModo) e o foco vai para o Cancelar.
    *===========================================================================
    PROTECTED PROCEDURE FocarCampoInicial()
        LOCAL loc_oPagina, loc_oDestino

        loc_oPagina  = THIS.pgf_4c_Paginas.Page2
        loc_oDestino = .NULL.

        DO CASE
            CASE INLIST(THIS.this_cModoAtual, "INCLUIR", "PROCURAR")
                loc_oDestino = loc_oPagina.txt_4c_Codigo

            CASE THIS.this_cModoAtual == "ALTERAR"
                loc_oDestino = loc_oPagina.txt_4c_Descricao

            OTHERWISE
                IF loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled
                    loc_oDestino = loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
                ELSE
                    loc_oDestino = loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
                ENDIF
        ENDCASE

        IF VARTYPE(loc_oDestino) = "O" AND loc_oDestino.Enabled AND loc_oDestino.Visible
            loc_oDestino.SetFocus()
        ENDIF
    ENDPROC

    *===========================================================================
    * LimparCampos - Override de FormBase (hook PROTECTED vazio). Limpa os
    * campos editaveis da Page2 (Codigo/Descricao). Chamado por
    * BtnIncluirClick/BtnBuscarClick antes de entrar em modo INCLUIR/PROCURAR.
    *===========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Codigo.Value    = ""
        loc_oPagina.txt_4c_Descricao.Value = ""
    ENDPROC

    *===========================================================================
    * BOParaForm - Override de FormBase (hook PROTECTED vazio). Transfere
    * as propriedades do BO (ja carregadas via CarregarPorCodigo) para os
    * campos da Page2. Chamado por BtnAlterarClick/BtnVisualizarClick.
    *===========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Codigo.Value    = THIS.this_oBusinessObject.this_cCodigo
        loc_oPagina.txt_4c_Descricao.Value = THIS.this_oBusinessObject.this_cDescricao
    ENDPROC

    *===========================================================================
    * FormParaBO - Override de FormBase (hook PROTECTED vazio). Transfere
    * os campos digitados da Page2 para o BO antes de Salvar(). A marcacao
    * dos niveis (cursor_4c_Niveis) ja esta no BO.MontarXMLNiveis(), chamada
    * internamente por Inserir()/Atualizar() - nao precisa repetir aqui.
    *===========================================================================
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        THIS.this_oBusinessObject.this_cCodigo    = ALLTRIM(loc_oPagina.txt_4c_Codigo.Value)
        THIS.this_oBusinessObject.this_cDescricao = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita os campos editaveis da Page2.
    * Transcrito do When de cada campo (SIGLCNV4.SCX):
    *   getCods.When  = InList(pcEscolha,'INSERIR','PROCURAR')   (plprocurar=.T.)
    *   getDescs.When = generico fwget (plProcurar nao setado)  = InList(pcEscolha,'INSERIR','ALTERAR')
    * Em PROCURAR (busca por exemplo, BtnBuscarClick), Codigo fica editavel
    * para digitar o valor buscado e Descricao fica desabilitada.
    *===========================================================================
    PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Codigo.Enabled    = par_lHabilitar AND INLIST(THIS.this_cModoAtual, "INCLUIR", "PROCURAR")
        loc_oPagina.txt_4c_Descricao.Enabled = par_lHabilitar AND INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
    ENDPROC

    *===========================================================================
    * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
    * Ao voltar para Page1, recarrega a lista. Override de FormBase.AlternarPagina
    * (regra #40: a chamada de AjustarBotoesPorModo mora no FUNIL, nao so nos
    * botoes que entram em edicao - senao os botoes CRUD da Page1 ficam
    * desabilitados para sempre depois do primeiro Incluir/Alterar).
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

                THIS.AjustarBotoesPorModo()

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
                "FormSigLcNv4.AlternarPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Habilita/desabilita os 5 botoes CRUD da Page1
    * conforme this_cModoAtual. Em modo LISTA ficam habilitados; em
    * INCLUIR/ALTERAR/VISUALIZAR/PROCURAR ficam desabilitados (o usuario
    * esta na Page2). PUBLIC: harness de TesteAutomatico.prg chama direto
    * de fora (regra #3).
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oBotoesLista, loc_oBotoesAcao, loc_lModoLista

        loc_oBotoesLista = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
        loc_oBotoesAcao  = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao
        loc_lModoLista   = (THIS.this_cModoAtual == "LISTA")

        loc_oBotoesLista.cmd_4c_Incluir.Enabled    = loc_lModoLista
        loc_oBotoesLista.cmd_4c_Visualizar.Enabled = loc_lModoLista
        loc_oBotoesLista.cmd_4c_Alterar.Enabled    = loc_lModoLista
        loc_oBotoesLista.cmd_4c_Excluir.Enabled    = loc_lModoLista
        loc_oBotoesLista.cmd_4c_Buscar.Enabled     = loc_lModoLista

        *-- Salva.Enabled legado = Not(pcEscolha==CONSULTAR): habilitado em
        *-- INCLUIR/ALTERAR/PROCURAR, desabilitado so em VISUALIZAR
        loc_oBotoesAcao.cmd_4c_Confirmar.Enabled = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "PROCURAR")
        loc_oBotoesAcao.cmd_4c_Cancelar.Enabled  = .T.
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Prepara o BO para inclusao e vai para a Page2.
    * Transcrito de Pagina.Lista.Grupo_op.Click com This.Value=1 (frmcadastro:
    * pcEscolha=[INSERIR] + NewReg) + o bloco proprio do SCX, que revincula a
    * grade de niveis e poe o foco em getCods.
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        THIS.this_oBusinessObject.NovoRegistro()
        THIS.LimparCampos()
        THIS.this_cModoAtual = "INCLUIR"
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)
        THIS.VincularGradeNiveis()
        THIS.FocarCampoInicial()
    ENDPROC

    *===========================================================================
    * BtnVisualizarClick - Carrega o registro selecionado em modo
    * somente leitura e vai para a Page2
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_cChave
        loc_cChave = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
        ENDIF

        IF EMPTY(loc_cChave)
            MsgAviso("Selecione um registro para visualizar.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
                THIS.this_cModoAtual = "VISUALIZAR"
                THIS.BOParaForm()
                THIS.HabilitarCampos(.F.)
                THIS.AjustarBotoesPorModo()
                THIS.AlternarPagina(2)
                THIS.VincularGradeNiveis()
                THIS.FocarCampoInicial()
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnAlterarClick - Carrega o registro selecionado para edicao e vai
    * para a Page2
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_cChave
        loc_cChave = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
        ENDIF

        IF EMPTY(loc_cChave)
            MsgAviso("Selecione um registro para alterar.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
                THIS.this_oBusinessObject.EditarRegistro()
                THIS.this_cModoAtual = "ALTERAR"
                THIS.BOParaForm()
                THIS.HabilitarCampos(.T.)
                THIS.AjustarBotoesPorModo()
                THIS.AlternarPagina(2)
                THIS.VincularGradeNiveis()
                THIS.FocarCampoInicial()
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnExcluirClick - Exclui o registro selecionado, com confirmacao
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cChave, loc_cCodigo
        loc_cChave  = ""
        loc_cCodigo = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_cChave  = ALLTRIM(cursor_4c_Dados.cidchaves)
            loc_cCodigo = ALLTRIM(cursor_4c_Dados.cods)
        ENDIF

        IF EMPTY(loc_cChave)
            MsgAviso("Selecione um registro para excluir.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do n" + CHR(237) + "vel [" + loc_cCodigo + "]?", ;
                    "Confirmar Exclus" + CHR(227) + "o")
                    IF THIS.this_oBusinessObject.Excluir()
                        MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
                        THIS.CarregarLista()
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - Busca por exemplo (NAO abre picker). Transcrito de
    * Pagina.Dados.Procedure (SIGLCNV4: "If Not Empty(getCods.Value)
    * ThisForm.poDataMgr.LocateCursor('crSigLcNv4','Cods',getCods.Value)")
    * e getCods.When = InList(pcEscolha,'INSERIR','PROCURAR'): poe o form em
    * modo PROCURAR, limpa a ficha e vai para a Page2 - quem localiza o
    * registro digitado eh o Confirmar (BtnSalvarClick, ramo PROCURAR).
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        THIS.this_oBusinessObject.NovoRegistro()
        THIS.LimparCampos()
        THIS.this_cModoAtual = "PROCURAR"
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)
        THIS.VincularGradeNiveis()
        THIS.FocarCampoInicial()
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Confirma a acao atual (Pagina.Dados). Transcrito de
    * Grupo_Salva.Salva.Click (SIGLCNV4.SCX): em modo PROCURAR nao grava -
    * localiza o Codigo digitado em cursor_4c_Dados (msv_procurar faz
    * LocateCursor por Cods) e volta para a Lista. Em INCLUIR/ALTERAR,
    * valida e salva via BO.
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_cCodigo

        IF THIS.this_cModoAtual == "PROCURAR"
            loc_cCodigo = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c_Codigo.Value)

            *-- Busca por exemplo NAO grava: desfaz o NovoRegistro() que
            *-- BtnBuscarClick usou so para limpar a ficha, senao o BO fica
            *-- com this_lEmEdicao = .T. depois de uma simples consulta.
            THIS.this_oBusinessObject.CancelarEdicao()
            THIS.AlternarPagina(1)

            IF !EMPTY(loc_cCodigo) AND USED("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                LOCATE FOR ALLTRIM(cods) == loc_cCodigo

                *-- LOCATE que nao acha deixa o ponteiro em EOF() e a grade
                *-- aparece VAZIA - o usuario leria isso como "a lista sumiu".
                *-- Nao achar nao eh erro (regra #50): volta para o topo e a
                *-- lista inteira continua a vista.
                IF !FOUND()
                    GO TOP IN cursor_4c_Dados
                ENDIF

                THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
            ENDIF

            RETURN
        ENDIF

        IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            RETURN
        ENDIF

        THIS.FormParaBO()

        IF THIS.this_oBusinessObject.Salvar()
            MsgInfo("Registro salvo com sucesso!")
            THIS.AlternarPagina(1)
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Cancela a edicao e volta para a lista. Transcrito de
    * Pagina.Dados.Grupo_Salva.Cancelar.Click (SIGLCNV4.SCX): "=DoDefault() /
    * If ThisForm.plCancelar / ThisForm.mAtivapagina1" - o DoDefault do
    * frmcadastro eh que desfaz a edicao, e no novo sistema isso eh
    * BO.CancelarEdicao(). Sem ele o BO fica com this_lEmEdicao = .T. e
    * this_lNovoRegistro preso do fluxo anterior.
    * O modo e o recarregamento da lista moram em AlternarPagina(1) (regra
    * #40, o FUNIL de volta) - repetir aqui dispararia um 2o SQLEXEC.
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.this_oBusinessObject.CancelarEdicao()
        THIS.AlternarPagina(1)
    ENDPROC

    *===========================================================================
    * ChkNivelClick - Suprime o toggle nativo (legado: Column3.Check1.Click =
    * NoDefault). Sem este handler o valor pode alternar duas vezes e nada
    * muda na tela.
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE ChkNivelClick()
        NODEFAULT
    ENDPROC

    *===========================================================================
    * ChkNivelMouseDown - Suprime o toggle nativo do botao do mouse
    * (legado: Column3.Check1.MouseDown = LParameters ... / NoDefault)
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE ChkNivelMouseDown(par_nButton, par_nShift, par_nXCoord, par_nYCoord)
        NODEFAULT
    ENDPROC

    *===========================================================================
    * ChkNivelMouseUp - Alterna a marca no clique do mouse. Transcrito de
    * Column3.Check1.MouseUp (SIGLCNV4.SCX): dispara o equivalente ao
    * KeyPress com tecla 13 (Enter) e aplica NoDefault - eh o clique
    * SIMPLES que marca, nao o duplo.
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE ChkNivelMouseUp(par_nButton, par_nShift, par_nXCoord, par_nYCoord)
        THIS.ChkNivelKeyPress(13, 0)
        NODEFAULT
    ENDPROC

    *===========================================================================
    * ChkNivelKeyPress - Alterna a marcacao do nivel com Enter(13) ou
    * Espaco(32). Transcrito de Column3.Check1.KeyPress (SIGLCNV4.SCX):
    *   Replace crSigLcNv3.Marcas With IIf(crSigLcNv3.Marcas == 0,1,0)
    * A trava de modo vem do Check1.When do legado
    * (InList(pcEscolha,'INSERIR','ALTERAR')) e mora AQUI DENTRO: BINDEVENT
    * descarta o retorno do delegate, entao um When ligado por BINDEVENT nao
    * bloquearia a edicao.
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE ChkNivelKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_nMarca

        IF INLIST(par_nKeyCode, 13, 32) ;
                AND INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR") ;
                AND USED("cursor_4c_Niveis") AND !EOF("cursor_4c_Niveis")

            loc_nMarca = IIF(cursor_4c_Niveis.Marcas = 0, 1, 0)
            REPLACE cursor_4c_Niveis.Marcas WITH loc_nMarca IN cursor_4c_Niveis

            THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel.Refresh()
            NODEFAULT
        ENDIF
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

        IF USED("cursor_4c_Carrega")
            USE IN cursor_4c_Carrega
        ENDIF

        IF USED("cursor_4c_Niveis")
            USE IN cursor_4c_Niveis
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
