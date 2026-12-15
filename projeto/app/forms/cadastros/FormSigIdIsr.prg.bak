*==============================================================================
* FormSigIdIsr.prg - Formulario de Cadastro de Series de RPS
* Migrado de: SIGIDISR.SCX (frmcadastro)
* Tabela: SigCdSrp (PK posicional: Emps+Tipos+Series = EmpTipoSer)
*==============================================================================

DEFINE CLASS FormSigIdIsr AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Cadastro de S" + CHR(233) + "ries de RPS"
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

    *-- Guarda de valor-nao-mudou dos handlers de LostFocus (regra #44/Problema 45):
    *-- LostFocus dispara SEMPRE ao sair do campo, mas o Valid do legado so
    *-- dispara quando o valor MUDA. .NULL. como sentinela inicial (nunca
    *-- casa com Character, nem com campo vazio) ate a 1a validacao de verdade.
    this_cUltimoValidarEmpsValidado     = .NULL.
    this_cUltimoValidarDEmpsValidado    = .NULL.
    this_cUltimoValidarOperRetsValidado = .NULL.
    this_cUltimoValidarOperEntsValidado = .NULL.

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
            THIS.this_oBusinessObject = CREATEOBJECT("SigIdIsrBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SigIdIsrBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigIdIsr.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"
                THIS.AjustarBotoesPorModo()

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSigIdIsr:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigIdIsr.InicializarForm")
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
    * ConfigurarPaginaLista - Estrutura base de Page1 (Lista)
    * Fase 3: apenas cabecalho + container de botoes (vazio)
    * Fase 4: Grid de listagem + botoes CRUD (cmd_4c_Incluir/Alterar/etc) +
    *         cnt_4c_Saida/cmd_4c_Encerrar
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado) - faixa cinza do titulo
        *-- Regra #11 CLAUDE.md: Top=29, Left=0, Width=THIS.Width, Height=80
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
            .Width     = THIS.Width - 20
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
            .Width     = THIS.Width - 20
            .Height    = 46
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(255, 255, 255)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- Container Botoes CRUD (Grupo_op no legado)
        *-- Canonico: Left=542, Top=29, Width=390, Height=85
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

        *-- Grid de listagem de series de RPS (colunas do pColuna do Init legado - regra #35b)
        *-- Emps(31,"Emp") Tipos(45,"Tipo") Series(45,"Serie") Descs(220,"Descricao")
        *-- OperRets(150,"Operacao de Retorno") OperEnts(150,"Operacao de Entrada")
        *-- Canonico framework: Top=117, Left=26, Width=880, Height=498
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
        loc_oPagina.grd_4c_Lista.ColumnCount = 6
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
    * ConfigurarPaginaDados - Estrutura base de Page2 (Dados)
    * Fase 3: apenas cabecalho + container de botoes de acao (vazio)
    * Fase 5-6: TextBoxes/Labels dos campos (Emps, Tipos, Series, Descs,
    *           ProxRps, OperRets, OperEnts) + lookups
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

        *-- Container BotoesAcao (Grupo_Salva no legado)
        *-- Canonico: Left=842, Top=33, Width=160, Height=85
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 33
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle = 1
            .BackColor   = RGB(255, 255, 255)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            .Caption         = "Confirmar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .Themes          = .F.
            .SpecialEffect   = 0
            .WordWrap        = .T.
            .AutoSize        = .F.
            .MousePointer    = 15
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")

        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .Themes          = .F.
            .SpecialEffect   = 0
            .WordWrap        = .T.
            .AutoSize        = .F.
            .MousePointer    = 15
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")

        *----------------------------------------------------------------------
        * CAMPO 1: Empresa (Emps) - Label1.top=149+29=178, left=259, width=50
        *   getTipos (campo 2) vem antes do Label2 no layout original (TabIndex)
        *----------------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPagina.lbl_4c_Label1
            .Caption   = "Empresa :"
            .Top       = 178
            .Left      = 259
            .Width     = 50
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * CAMPO 2: Tipo (Tipos) - Label2.top=175+29=204, getTipos.top=171+29=200
        *   MaxLength=5 (char(5) no schema.sql), Format="K!" transcrito do dump
        *----------------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.lbl_4c_Label2
            .Caption   = "Tipo :"
            .Top       = 204
            .Left      = 280
            .Width     = 29
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Tipos", "TextBox")
        WITH loc_oPagina.txt_4c_Tipos
            .Value         = ""
            .Top           = 200
            .Left          = 313
            .Width         = 45
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 5
            .Format        = "K!"
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * CAMPO 3: Serie (Series) - Label3.top=201+29=230, getSeries.top=197+29=226
        *   MaxLength=5 (char(5) no schema.sql), Format="K!" transcrito do dump
        *----------------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPagina.lbl_4c_Label3
            .Caption   = "S" + CHR(233) + "rie :"
            .Top       = 230
            .Left      = 276
            .Width     = 33
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Series", "TextBox")
        WITH loc_oPagina.txt_4c_Series
            .Value         = ""
            .Top           = 226
            .Left          = 313
            .Width         = 45
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 5
            .Format        = "K!"
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * CAMPO 4: Label da Descricao (Descs) - Label4.top=227+29=256
        *   O txt_4c_Descricao (getDescs) entra na Fase 6 (2a metade dos campos)
        *----------------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPagina.lbl_4c_Label4
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o :"
            .Top       = 256
            .Left      = 254
            .Width     = 55
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * CAMPO 5: N. Proximo RPS (getProxRps) - Label5.top=253+29=282
        *   getProxRps.top=249+29=278. NAO persiste em SigCdSrp: eh sequencia em
        *   SigSySeq (chave Emps+'RPS'+Series, coluna Conteudo) - calculado no
        *   Click de Incluir/Confirmar do legado, nao faz parte do FormParaBO.
        *   MaxLength=12 e Format="K!" transcritos do dump (campo numerico).
        *----------------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPagina.lbl_4c_Label5
            .Caption   = "N" + CHR(186) + " Pr" + CHR(243) + "ximo RPS :"
            .Top       = 282
            .Left      = 225
            .Width     = 84
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_ProxRps", "TextBox")
        WITH loc_oPagina.txt_4c_ProxRps
            .Value         = 0
            .Top           = 278
            .Left          = 313
            .Width         = 100
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 12
            .Format        = "K!"
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * CAMPO 6: Empresa (getEmps) - Top=145+29=174, Left=313, Width=31, Height=23
        *   Nao bindado a FormBuscaAuxiliar classico: fAcessoEmpresa(Usuar,'C',...)
        *   do legado eh MODO LOOKUP (5 args) - substituido por SigCdEmp.Cemps/Razas
        *   (feedback_facessoempresa_nao_portada). MaxLength=3 (emps char(3)).
        *----------------------------------------------------------------------
        loc_oPagina.AddObject("txt_4c_Emps", "TextBox")
        WITH loc_oPagina.txt_4c_Emps
            .Value         = ""
            .Top           = 174
            .Left          = 313
            .Width         = 31
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 3
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_Emps, "LostFocus", THIS, "ValidarEmps")
        BINDEVENT(loc_oPagina.txt_4c_Emps, "DblClick", THIS, "AbrirBuscaEmpresa")

        *----------------------------------------------------------------------
        * CAMPO 7: Descricao da Empresa (getDEmps) - Top=174, Left=347, Width=290
        *   ControlSource="" no legado - nao persiste em SigCdSrp, eh auxiliar de
        *   UI (Razas de SigCdEmp). When legado: Empty(getEmps.Value) - so
        *   editavel quando o codigo esta vazio (entrada alternativa pela
        *   descricao) - replicado via AtualizarEstadoDEmps/ReadOnly.
        *----------------------------------------------------------------------
        loc_oPagina.AddObject("txt_4c_DEmps", "TextBox")
        WITH loc_oPagina.txt_4c_DEmps
            .Value         = ""
            .Top           = 174
            .Left          = 347
            .Width         = 290
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_DEmps, "LostFocus", THIS, "ValidarDEmps")
        BINDEVENT(loc_oPagina.txt_4c_DEmps, "DblClick", THIS, "AbrirBuscaDesEmpresa")

        THIS.AtualizarEstadoDEmps()

        *----------------------------------------------------------------------
        * CAMPO 8: Descricao (getDescs) - Label4.top=256 (ja criado). Top=252,
        *   Left=313, Width=290, MaxLength=40 (descs char(40)), Format="K!"
        *----------------------------------------------------------------------
        loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
        WITH loc_oPagina.txt_4c_Descricao
            .Value         = ""
            .Top           = 252
            .Left          = 313
            .Width         = 290
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 40
            .Format        = "K!"
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * CAMPO 9: Operacao de Retorno (Label6.top=279+29=308, getOperRets.top=304)
        *   fAcessoMovmto(Usuar, This.Value, This) do legado - substituido por
        *   SigCdOpe.Dopes (single-column: Dopes eh PK e descricao ao mesmo
        *   tempo - feedback_sigcdope_single_column). MaxLength=20, Format="K!"
        *----------------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPagina.lbl_4c_Label6
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o de Retorno :"
            .Top       = 308
            .Left      = 196
            .Width     = 113
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_OperRets", "TextBox")
        WITH loc_oPagina.txt_4c_OperRets
            .Value         = ""
            .Top           = 304
            .Left          = 313
            .Width         = 150
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 20
            .Format        = "K!"
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_OperRets, "LostFocus", THIS, "ValidarOperRets")
        BINDEVENT(loc_oPagina.txt_4c_OperRets, "DblClick", THIS, "AbrirBuscaOperRets")

        *----------------------------------------------------------------------
        * CAMPO 10: Operacao de Entrada (Label7.top=305+29=334, getOperEnts.top=330)
        *   fAcessoMovmto(Usuar, This.Value, This) - mesma substituicao acima
        *----------------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPagina.lbl_4c_Label7
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o de Entrada :"
            .Top       = 334
            .Left      = 197
            .Width     = 112
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_OperEnts", "TextBox")
        WITH loc_oPagina.txt_4c_OperEnts
            .Value         = ""
            .Top           = 330
            .Left          = 313
            .Width         = 150
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 20
            .Format        = "K!"
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_OperEnts, "LostFocus", THIS, "ValidarOperEnts")
        BINDEVENT(loc_oPagina.txt_4c_OperEnts, "DblClick", THIS, "AbrirBuscaOperEnts")

        *----------------------------------------------------------------------
        * Label8 - "(Servico Tomado)" - anotacao ao lado de OperEnts (Top=334)
        *----------------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oPagina.lbl_4c_Label8
            .Caption   = "(Servi" + CHR(231) + CHR(227) + "o Tomado)"
            .Top       = 334
            .Left      = 466
            .Width     = 86
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * AtualizarEstadoDEmps - Simula getDEmps.When do legado.
    *   getDEmps.When: Return Empty(ThisForm.Pagina.Dados.getEmps.Value)
    *   Campo de descricao so e editavel quando o codigo da empresa esta vazio.
    *===========================================================================
    PROCEDURE AtualizarEstadoDEmps()
        LOCAL loc_oPg
        TRY
            loc_oPg = THIS.pgf_4c_Paginas.Page2
            loc_oPg.txt_4c_DEmps.ReadOnly = !EMPTY(ALLTRIM(loc_oPg.txt_4c_Emps.Value))
        CATCH TO loException
            MsgErro(loException.Message, "Erro")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ConexaoAtiva - .T. quando gnConnHandle serve para SQLEXEC.
    * SQLEXEC com handle INVALIDO nao devolve -1: dispara EXCECAO. Como os
    * Validar* abaixo sao handlers de LostFocus (BINDEVENT), a excecao escapa
    * do handler e o usuario ve um Program Error cru so por mudar de campo -
    * ou a tela fecha, se o Show() estiver dentro de um TRY (regra #29).
    * Sem conexao nao se valida nada: o digitado FICA como esta (regra #50).
    *===========================================================================
    PROTECTED PROCEDURE ConexaoAtiva()
        RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
    ENDPROC

    *===========================================================================
    * LOOKUP - EMPRESA pelo codigo (SigCdEmp.Cemps)
    * Equivalente a getEmps.Valid: fAcessoEmpresa(Usuar,'C',...) do legado
    * fAcessoEmpresa NAO foi portada (feedback_facessoempresa_nao_portada) -
    * substituido por SQL exato + FormBuscaAuxiliar sobre SigCdEmp.
    *===========================================================================
    PROCEDURE AbrirBuscaEmpresa()
        LOCAL loc_cValor, loc_oBusca, loc_oPg
        loc_oPg    = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_Emps.Value)
        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
            "SigCdEmp", "cursor_4c_BuscaEmp", "Cemps", loc_cValor, ;
            "Sele" + CHR(231) + CHR(227) + "o de Empresa", ;
            .F., .T., "")
        IF VARTYPE(loc_oBusca) = "O"
            IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
                loc_oPg.txt_4c_Emps.Value  = ALLTRIM(cursor_4c_BuscaEmp.Cemps)
                loc_oPg.txt_4c_DEmps.Value = ALLTRIM(cursor_4c_BuscaEmp.Razas)
            ELSE
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmp")
                        loc_oPg.txt_4c_Emps.Value  = ALLTRIM(cursor_4c_BuscaEmp.Cemps)
                        loc_oPg.txt_4c_DEmps.Value = ALLTRIM(cursor_4c_BuscaEmp.Razas)
                    ENDIF
                ENDIF
            ENDIF
            loc_oBusca.Release()
        ENDIF
        IF USED("cursor_4c_BuscaEmp")
            USE IN cursor_4c_BuscaEmp
        ENDIF
        THIS.AtualizarEstadoDEmps()
    ENDPROC

    PROCEDURE ValidarEmps()
        LOCAL loc_cValor, loc_cSQL, loc_nResultado, loc_oPg
        loc_oPg    = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_Emps.Value)

        *-- Guarda de valor-nao-mudou (regra #44/Problema 45): LostFocus
        *-- dispara mesmo sem edicao; o Valid do legado so roda se mudou.
        IF VARTYPE(THIS.this_cUltimoValidarEmpsValidado) = "C" AND ;
                loc_cValor == THIS.this_cUltimoValidarEmpsValidado
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF
        IF EMPTY(loc_cValor)
            loc_oPg.txt_4c_DEmps.Value = ""
            THIS.AtualizarEstadoDEmps()
        ELSE
            loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cValor)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpVal")
            IF loc_nResultado > 0 AND USED("cursor_4c_EmpVal")
                SELECT cursor_4c_EmpVal
                IF !EOF()
                    loc_oPg.txt_4c_DEmps.Value = ALLTRIM(Razas)
                ELSE
                    loc_oPg.txt_4c_DEmps.Value = ""
                    THIS.AbrirBuscaEmpresa()
                ENDIF
            ELSE
                loc_oPg.txt_4c_DEmps.Value = ""
                THIS.AbrirBuscaEmpresa()
            ENDIF
            IF USED("cursor_4c_EmpVal")
                USE IN cursor_4c_EmpVal
            ENDIF
            THIS.AtualizarEstadoDEmps()
        ENDIF

        THIS.this_cUltimoValidarEmpsValidado = loc_cValor
    ENDPROC

    *===========================================================================
    * LOOKUP - EMPRESA pela descricao (SigCdEmp.Razas)
    * Equivalente a getDEmps.Valid: fAcessoEmpresa(Usuar,'D',...) do legado
    *===========================================================================
    PROCEDURE AbrirBuscaDesEmpresa()
        LOCAL loc_cValor, loc_oBusca, loc_oPg
        loc_oPg    = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_DEmps.Value)
        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
            "SigCdEmp", "cursor_4c_BuscaEmpD", "Razas", loc_cValor, ;
            "Sele" + CHR(231) + CHR(227) + "o de Empresa", ;
            .F., .T., "")
        IF VARTYPE(loc_oBusca) = "O"
            IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
                loc_oPg.txt_4c_DEmps.Value = ALLTRIM(cursor_4c_BuscaEmpD.Razas)
                loc_oPg.txt_4c_Emps.Value  = ALLTRIM(cursor_4c_BuscaEmpD.Cemps)
            ELSE
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
                    loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpD")
                        loc_oPg.txt_4c_DEmps.Value = ALLTRIM(cursor_4c_BuscaEmpD.Razas)
                        loc_oPg.txt_4c_Emps.Value  = ALLTRIM(cursor_4c_BuscaEmpD.Cemps)
                    ENDIF
                ENDIF
            ENDIF
            loc_oBusca.Release()
        ENDIF
        IF USED("cursor_4c_BuscaEmpD")
            USE IN cursor_4c_BuscaEmpD
        ENDIF
        THIS.AtualizarEstadoDEmps()
    ENDPROC

    PROCEDURE ValidarDEmps()
        LOCAL loc_cValor, loc_cSQL, loc_nResultado, loc_oPg
        loc_oPg    = THIS.pgf_4c_Paginas.Page2
        IF loc_oPg.txt_4c_DEmps.ReadOnly OR !THIS.ConexaoAtiva()
            RETURN
        ENDIF
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_DEmps.Value)

        *-- Guarda de valor-nao-mudou (regra #44/Problema 45): LostFocus
        *-- dispara mesmo sem edicao; o Valid do legado so roda se mudou.
        IF VARTYPE(THIS.this_cUltimoValidarDEmpsValidado) = "C" AND ;
                loc_cValor == THIS.this_cUltimoValidarDEmpsValidado
            RETURN
        ENDIF

        IF EMPTY(loc_cValor)
            loc_oPg.txt_4c_Emps.Value = ""
            THIS.AtualizarEstadoDEmps()
        ELSE
            loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp WHERE Razas LIKE " + EscaparSQL(loc_cValor + "%")
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpDescVal")
            IF loc_nResultado > 0 AND USED("cursor_4c_EmpDescVal")
                SELECT cursor_4c_EmpDescVal
                IF !EOF()
                    loc_oPg.txt_4c_Emps.Value  = ALLTRIM(Cemps)
                    loc_oPg.txt_4c_DEmps.Value = ALLTRIM(Razas)
                ELSE
                    THIS.AbrirBuscaDesEmpresa()
                ENDIF
            ELSE
                THIS.AbrirBuscaDesEmpresa()
            ENDIF
            IF USED("cursor_4c_EmpDescVal")
                USE IN cursor_4c_EmpDescVal
            ENDIF
            THIS.AtualizarEstadoDEmps()
        ENDIF

        THIS.this_cUltimoValidarDEmpsValidado = loc_cValor
    ENDPROC

    *===========================================================================
    * LOOKUP - OPERACAO DE RETORNO (SigCdOpe.Dopes - single-column)
    * Equivalente a getOperRets.Valid: fAcessoMovmto(Usuar, This.Value, This)
    * fAcessoMovmto NAO foi portada - substituido por SQL exato + FormBuscaAuxiliar
    *===========================================================================
    PROCEDURE AbrirBuscaOperRets()
        LOCAL loc_cValor, loc_oBusca, loc_oPg
        loc_oPg    = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_OperRets.Value)
        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
            "SigCdOpe", "cursor_4c_BuscaOpeR", "Dopes", loc_cValor, ;
            "Sele" + CHR(231) + CHR(227) + "o de Opera" + CHR(231) + CHR(227) + "o", ;
            .F., .T., "")
        IF VARTYPE(loc_oBusca) = "O"
            IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
                loc_oPg.txt_4c_OperRets.Value = ALLTRIM(cursor_4c_BuscaOpeR.Dopes)
            ELSE
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Dopes", "", "Opera" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOpeR")
                        loc_oPg.txt_4c_OperRets.Value = ALLTRIM(cursor_4c_BuscaOpeR.Dopes)
                    ENDIF
                ENDIF
            ENDIF
            loc_oBusca.Release()
        ENDIF
        IF USED("cursor_4c_BuscaOpeR")
            USE IN cursor_4c_BuscaOpeR
        ENDIF
    ENDPROC

    PROCEDURE ValidarOperRets()
        LOCAL loc_cValor, loc_cSQL, loc_nResultado, loc_oPg
        loc_oPg    = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_OperRets.Value)

        *-- Guarda de valor-nao-mudou (regra #44/Problema 45): LostFocus
        *-- dispara mesmo sem edicao; o Valid do legado so roda se mudou.
        IF VARTYPE(THIS.this_cUltimoValidarOperRetsValidado) = "C" AND ;
                loc_cValor == THIS.this_cUltimoValidarOperRetsValidado
            RETURN
        ENDIF

        IF EMPTY(loc_cValor) OR !THIS.ConexaoAtiva()
            RETURN
        ENDIF
        loc_cSQL = "SELECT Dopes FROM SigCdOpe WHERE Dopes = " + EscaparSQL(loc_cValor)
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpeRVal")
        IF loc_nResultado > 0 AND USED("cursor_4c_OpeRVal")
            SELECT cursor_4c_OpeRVal
            IF EOF()
                loc_oPg.txt_4c_OperRets.Value = ""
                THIS.AbrirBuscaOperRets()
            ENDIF
        ELSE
            loc_oPg.txt_4c_OperRets.Value = ""
            THIS.AbrirBuscaOperRets()
        ENDIF
        IF USED("cursor_4c_OpeRVal")
            USE IN cursor_4c_OpeRVal
        ENDIF

        THIS.this_cUltimoValidarOperRetsValidado = loc_cValor
    ENDPROC

    *===========================================================================
    * LOOKUP - OPERACAO DE ENTRADA (SigCdOpe.Dopes - single-column)
    * Equivalente a getOperEnts.Valid: fAcessoMovmto(Usuar, This.Value, This)
    *===========================================================================
    PROCEDURE AbrirBuscaOperEnts()
        LOCAL loc_cValor, loc_oBusca, loc_oPg
        loc_oPg    = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_OperEnts.Value)
        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
            "SigCdOpe", "cursor_4c_BuscaOpeE", "Dopes", loc_cValor, ;
            "Sele" + CHR(231) + CHR(227) + "o de Opera" + CHR(231) + CHR(227) + "o", ;
            .F., .T., "")
        IF VARTYPE(loc_oBusca) = "O"
            IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
                loc_oPg.txt_4c_OperEnts.Value = ALLTRIM(cursor_4c_BuscaOpeE.Dopes)
            ELSE
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Dopes", "", "Opera" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOpeE")
                        loc_oPg.txt_4c_OperEnts.Value = ALLTRIM(cursor_4c_BuscaOpeE.Dopes)
                    ENDIF
                ENDIF
            ENDIF
            loc_oBusca.Release()
        ENDIF
        IF USED("cursor_4c_BuscaOpeE")
            USE IN cursor_4c_BuscaOpeE
        ENDIF
    ENDPROC

    PROCEDURE ValidarOperEnts()
        LOCAL loc_cValor, loc_cSQL, loc_nResultado, loc_oPg
        loc_oPg    = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_OperEnts.Value)

        *-- Guarda de valor-nao-mudou (regra #44/Problema 45): LostFocus
        *-- dispara mesmo sem edicao; o Valid do legado so roda se mudou.
        IF VARTYPE(THIS.this_cUltimoValidarOperEntsValidado) = "C" AND ;
                loc_cValor == THIS.this_cUltimoValidarOperEntsValidado
            RETURN
        ENDIF

        IF EMPTY(loc_cValor) OR !THIS.ConexaoAtiva()
            RETURN
        ENDIF
        loc_cSQL = "SELECT Dopes FROM SigCdOpe WHERE Dopes = " + EscaparSQL(loc_cValor)
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpeEVal")
        IF loc_nResultado > 0 AND USED("cursor_4c_OpeEVal")
            SELECT cursor_4c_OpeEVal
            IF EOF()
                loc_oPg.txt_4c_OperEnts.Value = ""
                THIS.AbrirBuscaOperEnts()
            ENDIF
        ELSE
            loc_oPg.txt_4c_OperEnts.Value = ""
            THIS.AbrirBuscaOperEnts()
        ENDIF
        IF USED("cursor_4c_OpeEVal")
            USE IN cursor_4c_OpeEVal
        ENDIF

        THIS.this_cUltimoValidarOperEntsValidado = loc_cValor
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Prepara novo registro e vai para Page2 em modo INCLUIR
    * Legado: pagina.lista.grupo_op.Click(INSERIR) - getProxRps.Value fica em 0
    * (nao consultado em SigSySeq); getEmps/getTipos/getSeries editaveis.
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        TRY
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.this_cModoAtual = "INCLUIR"
            THIS.LimparCampos()
            THIS.HabilitarCampos(.T.)
            THIS.AlternarPagina(2)
            *-- Legado: Case INLIST(pcEscolha,"INSERIR","PROCURAR") -> getEmps.SetFocus
            THIS.pgf_4c_Paginas.Page2.txt_4c_Emps.SetFocus
        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.BtnIncluirClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnVisualizarClick - Carrega serie selecionada em modo somente leitura
    * Legado: pcEscolha = 'CONSULTAR'
    *===========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_cChave
        TRY
            IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
                MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
            ELSE
                SELECT cursor_4c_Dados
                loc_cChave = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
                    THIS.this_cModoAtual = "VISUALIZAR"
                    THIS.BOParaForm()
                    THIS.HabilitarCampos(.F.)
                    THIS.AlternarPagina(2)
                ENDIF
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.BtnVisualizarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnAlterarClick - Carrega serie selecionada para edicao
    * Legado: pcEscolha = 'ALTERAR' - Emps/Tipos/Series NAO editaveis (sao PK)
    *===========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_cChave
        TRY
            IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
                MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
            ELSE
                SELECT cursor_4c_Dados
                loc_cChave = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
                    THIS.this_oBusinessObject.EditarRegistro()
                    THIS.this_cModoAtual = "ALTERAR"
                    THIS.BOParaForm()
                    THIS.HabilitarCampos(.T.)
                    THIS.AlternarPagina(2)
                    *-- Legado: Case pcEscolha=="ALTERAR" -> getDescs.SetFocus
                    THIS.pgf_4c_Paginas.Page2.txt_4c_Descricao.SetFocus
                ENDIF
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.BtnAlterarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnExcluirClick - Confirma e exclui a serie de RPS selecionada
    * Legado: pcEscolha = 'EXCLUIR' (DELETE efetivo no grupo_salva.salva.Click
    * via DoDefault() - aqui o exclusao eh direta, com confirmacao modal)
    * Regra #20 CLAUDE.md: Excluir() ja reporta falha via ExibirFalha;
    * o ELSE aqui so cobre o caso de falha AINDA NAO exibida.
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cChave, loc_cDescricao
        TRY
            IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
                MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
            ELSE
                SELECT cursor_4c_Dados
                loc_cChave     = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
                loc_cDescricao = ALLTRIM(cursor_4c_Dados.Descs)

                IF MsgConfirma("Confirma exclus" + CHR(227) + "o da s" + CHR(233) + "rie de RPS" + CHR(13) + ;
                        loc_cDescricao + "?", "Confirmar Exclus" + CHR(227) + "o")
                    IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
                        IF THIS.this_oBusinessObject.Excluir()
                            MsgInfo("S" + CHR(233) + "rie de RPS exclu" + CHR(237) + "da com sucesso!", "Sucesso")
                            THIS.CarregarLista()
                        ELSE
                            IF !THIS.this_oBusinessObject.this_lErroExibido
                                MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel excluir o registro.", "Confirmar")
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.BtnExcluirClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - Entra em modo BUSCA POR EXEMPLO (pcEscolha='PROCURAR')
    * O legado NAO abre picker aqui: o SCX tem PROCEDURE msv_procurar, ou seja
    * o Buscar poe a ficha em branco, habilita SO os campos de chave
    * (getEmps/getTipos/getSeries, cujo When eh INSERIR/PROCURAR), vai para a
    * pagina de Dados com o foco em getEmps (Do Case do grupo_op.Click) e quem
    * EXECUTA a consulta eh o Confirmar -> ExecutarBusca().
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.this_cModoAtual = "BUSCAR"
            THIS.LimparCampos()
            THIS.HabilitarCampos(.T.)
            THIS.AlternarPagina(2)
            THIS.pgf_4c_Paginas.Page2.txt_4c_Emps.SetFocus
            loc_lResultado = .T.
        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.BtnBuscarClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario (cmd_4c_Encerrar da pagina Lista)
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Confirmar da pagina Dados
    * Transcrito de pagina.dados.grupo_salva.salva.Click do legado: em
    * PROCURAR o Confirmar NAO grava, executa a busca; em INSERIR/ALTERAR
    * valida os campos (com o foco no campo recusado) e grava.
    * Regra #20 CLAUDE.md: Salvar() ja reporta a falha via ExibirFalha - o
    * ELSE aqui so cobre o caso de falha AINDA NAO exibida.
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        *-- Modo BUSCAR nao grava: executa o msv_procurar do legado
        IF THIS.this_cModoAtual = "BUSCAR"
            RETURN THIS.ExecutarBusca()
        ENDIF

        *-- Validacoes FORA do TRY (RETURN proibido dentro de TRY/CATCH)
        IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            RETURN .F.
        ENDIF

        IF !THIS.ValidarPreAcao()
            RETURN .F.
        ENDIF

        TRY
            THIS.FormParaBO()

            IF THIS.this_oBusinessObject.Salvar()
                MsgInfo("S" + CHR(233) + "rie de RPS salva com sucesso!", "Confirmar")
                THIS.AlternarPagina(1)
                loc_lResultado = .T.
            ELSE
                IF !THIS.this_oBusinessObject.this_lErroExibido
                    MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel gravar o registro.", ;
                        "Confirmar")
                ENDIF
            ENDIF

        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.BtnSalvarClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Cancelar da pagina Dados
    * Legado (grupo_salva.cancelar.Click): = DoDefault() e, se plCancelar,
    * mAtivaPagina1 - ou seja volta para a Lista e a recarrega.
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            THIS.this_oBusinessObject.CancelarEdicao()
            THIS.this_cModoAtual = "LISTA"
            THIS.LimparCampos()
            THIS.AlternarPagina(1)
            loc_lResultado = .T.
        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.BtnCancelarClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * ExecutarBusca - Transcricao de msv_procurar + LocateCursor do legado.
    * O legado monta laCampos SO com os campos NAO VAZIOS (Emps, Tipos,
    * Series, nessa ordem) e chama poDataMgr.LocateCursor('crSigCdSrp',
    * @laCampos): ele NAO filtra a grade, POSICIONA o cursor no primeiro
    * registro que casa. Por isso aqui a lista eh recarregada completa e o
    * cursor eh posicionado com um SCAN - nao com WHERE.
    * Campo vazio nao entra na comparacao; nenhum campo preenchido deixa o
    * cursor no topo. Nao encontrar NAO eh erro (o legado tambem nao avisa).
    *===========================================================================
    PROCEDURE ExecutarBusca()
        LOCAL loc_lResultado, loc_oPg2, loc_cEmps, loc_cTipos, loc_cSeries
        LOCAL loc_nRegistro, loc_lCasa
        loc_lResultado = .F.

        TRY
            loc_oPg2    = THIS.pgf_4c_Paginas.Page2
            loc_cEmps   = UPPER(ALLTRIM(loc_oPg2.txt_4c_Emps.Value))
            loc_cTipos  = UPPER(ALLTRIM(loc_oPg2.txt_4c_Tipos.Value))
            loc_cSeries = UPPER(ALLTRIM(loc_oPg2.txt_4c_Series.Value))

            THIS.this_cModoAtual = "LISTA"
            THIS.AlternarPagina(1)

            loc_nRegistro = 0

            IF USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
                SELECT cursor_4c_Dados
                GO TOP

                SCAN
                    loc_lCasa = .T.

                    IF !EMPTY(loc_cEmps) AND ;
                            UPPER(ALLTRIM(cursor_4c_Dados.emps)) != loc_cEmps
                        loc_lCasa = .F.
                    ENDIF

                    IF loc_lCasa AND !EMPTY(loc_cTipos) AND ;
                            UPPER(ALLTRIM(cursor_4c_Dados.tipos)) != loc_cTipos
                        loc_lCasa = .F.
                    ENDIF

                    IF loc_lCasa AND !EMPTY(loc_cSeries) AND ;
                            UPPER(ALLTRIM(cursor_4c_Dados.series)) != loc_cSeries
                        loc_lCasa = .F.
                    ENDIF

                    IF loc_lCasa
                        loc_nRegistro = RECNO()
                        EXIT
                    ENDIF
                ENDSCAN

                IF loc_nRegistro > 0
                    GO loc_nRegistro IN cursor_4c_Dados
                ELSE
                    GO TOP IN cursor_4c_Dados
                ENDIF

                *-- Repintar: popular/navegar o cursor NAO repinta a grade (regra #21)
                THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
            ENDIF

            loc_lResultado = .T.

        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.ExecutarBusca")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * ValidarPreAcao - Validacoes de grupo_salva.salva.Click do legado, com o
    * FOCO no campo recusado (parte que so a UI sabe fazer). Le os TextBoxes
    * (fonte unica) e nao usa TRY, para que os RETURN de guarda sejam validos.
    * Messagebox(...,48) do legado = exclamacao = MsgAviso.
    * O BO repete as mesmas checagens em ValidarDados() - manter as duas
    * listas sincronizadas.
    *===========================================================================
    PROTECTED PROCEDURE ValidarPreAcao()
        LOCAL loc_oPg2, loc_cEmps, loc_cTipos, loc_cSeries
        LOCAL loc_cOperRets, loc_cOperEnts, loc_cChave

        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        loc_cEmps     = ALLTRIM(loc_oPg2.txt_4c_Emps.Value)
        loc_cTipos    = ALLTRIM(loc_oPg2.txt_4c_Tipos.Value)
        loc_cSeries   = ALLTRIM(loc_oPg2.txt_4c_Series.Value)
        loc_cOperRets = ALLTRIM(loc_oPg2.txt_4c_OperRets.Value)
        loc_cOperEnts = ALLTRIM(loc_oPg2.txt_4c_OperEnts.Value)

        IF EMPTY(loc_cEmps)
            MsgAviso("A empresa precisa ser informada...", "")
            loc_oPg2.txt_4c_Emps.SetFocus
            RETURN .F.
        ENDIF

        IF EMPTY(loc_cTipos)
            MsgAviso("O tipo da RPS precisa ser informado...", "")
            loc_oPg2.txt_4c_Tipos.SetFocus
            RETURN .F.
        ENDIF

        IF EMPTY(loc_cSeries)
            *-- Texto transcrito do legado, inclusive o "percisa" (PILAR 1)
            MsgAviso("A s" + CHR(233) + "rie da RPS percisa ser informada...", "")
            loc_oPg2.txt_4c_Series.SetFocus
            RETURN .F.
        ENDIF

        IF EMPTY(loc_cOperRets)
            MsgAviso("A opera" + CHR(231) + CHR(227) + "o de retorno deve ser informada...", "")
            loc_oPg2.txt_4c_OperRets.SetFocus
            RETURN .F.
        ENDIF

        IF EMPTY(loc_cOperEnts)
            MsgAviso("A opera" + CHR(231) + CHR(227) + "o de entrada (servi" + CHR(231) + ;
                "o tomado) deve ser informada...", "")
            loc_oPg2.txt_4c_OperEnts.SetFocus
            RETURN .F.
        ENDIF

        IF loc_cOperRets == loc_cOperEnts
            MsgAviso("A opera" + CHR(231) + CHR(227) + "o de entrada (servi" + CHR(231) + ;
                "o tomado) n" + CHR(227) + "o pode ser igual a opera" + CHR(231) + CHR(227) + ;
                "o de retorno (servi" + CHR(231) + "o prestado)...", "")
            loc_oPg2.txt_4c_OperEnts.SetFocus
            RETURN .F.
        ENDIF

        *-- 'Serie ja cadastrada!' - so em INSERIR, como no legado
        *-- (ChkRegister('SigCdSrp','EmpTipoSer',lcChave)). Chave POSICIONAL:
        *-- PADR nas partes, nunca ALLTRIM (regra #42).
        IF THIS.this_cModoAtual = "INCLUIR"
            loc_cChave = PADR(loc_cEmps, 3) + PADR(loc_cTipos, 5) + PADR(loc_cSeries, 5)
            IF THIS.this_oBusinessObject.ExisteChave(loc_cChave)
                MsgAviso("S" + CHR(233) + "rie j" + CHR(225) + " cadastrada!", "")
                loc_oPg2.txt_4c_Series.SetFocus
                RETURN .F.
            ENDIF
        ENDIF

        RETURN .T.
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere os campos da Page2 para as propriedades do BO
    * getDEmps (descricao da empresa) NAO entra: ControlSource vazio no
    * legado, eh auxiliar de UI (Razas de SigCdEmp), nao coluna de SigCdSrp.
    * this_cEmpTipoSer tambem NAO eh tocado aqui - em INCLUIR quem monta eh
    * Inserir() (chave posicional) e em ALTERAR ele vem do registro carregado
    * e eh o WHERE do UPDATE.
    *===========================================================================
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oPg2, loc_oBO

        TRY
            loc_oPg2 = THIS.pgf_4c_Paginas.Page2
            loc_oBO  = THIS.this_oBusinessObject

            loc_oBO.this_cEmps     = ALLTRIM(loc_oPg2.txt_4c_Emps.Value)
            loc_oBO.this_cTipos    = ALLTRIM(loc_oPg2.txt_4c_Tipos.Value)
            loc_oBO.this_cSeries   = ALLTRIM(loc_oPg2.txt_4c_Series.Value)
            loc_oBO.this_cDescs    = ALLTRIM(loc_oPg2.txt_4c_Descricao.Value)
            loc_oBO.this_cOperRets = ALLTRIM(loc_oPg2.txt_4c_OperRets.Value)
            loc_oBO.this_cOperEnts = ALLTRIM(loc_oPg2.txt_4c_OperEnts.Value)

            *-- getProxRps: numerico no cadastro, mas o TextBox pode devolver
            *-- Character conforme o Format - converter sem presumir o tipo
            IF VARTYPE(loc_oPg2.txt_4c_ProxRps.Value) = "N"
                loc_oBO.this_nProxRps = loc_oPg2.txt_4c_ProxRps.Value
            ELSE
                loc_oBO.this_nProxRps = ALLTRIM(TRANSFORM(loc_oPg2.txt_4c_ProxRps.Value))
            ENDIF

        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.FormParaBO")
        ENDTRY
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Habilita/desabilita botoes conforme o modo atual.
    * Os 5 botoes CRUD da pagina Lista so valem em modo LISTA; quem REABILITA
    * eh o funil AlternarPagina(1) (CLAUDE.md regra #40 - sem isso o usuario
    * grava, volta para a Lista e encontra os botoes cinza).
    * Confirmar: INCLUIR/ALTERAR/BUSCAR (em VISUALIZAR nao se grava).
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oBotoes, loc_oAcao, loc_lLista

        TRY
            loc_oBotoes = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
            loc_oAcao   = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao

            loc_lLista = (THIS.this_cModoAtual = "LISTA")

            loc_oBotoes.cmd_4c_Incluir.Enabled    = loc_lLista
            loc_oBotoes.cmd_4c_Visualizar.Enabled = loc_lLista
            loc_oBotoes.cmd_4c_Alterar.Enabled    = loc_lLista
            loc_oBotoes.cmd_4c_Excluir.Enabled    = loc_lLista
            loc_oBotoes.cmd_4c_Buscar.Enabled     = loc_lLista

            loc_oAcao.cmd_4c_Confirmar.Enabled = ;
                INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "BUSCAR")
            loc_oAcao.cmd_4c_Cancelar.Enabled  = .T.

        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere propriedades do BO para os campos da Page2
    * getDEmps (descricao da empresa) eh UI-only - busca Razas em SigCdEmp
    *===========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPg2, loc_cSQL, loc_nResultado
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            loc_oPg2.txt_4c_Emps.Value      = ALLTRIM(THIS.this_oBusinessObject.this_cEmps)
            loc_oPg2.txt_4c_Tipos.Value     = ALLTRIM(THIS.this_oBusinessObject.this_cTipos)
            loc_oPg2.txt_4c_Series.Value    = ALLTRIM(THIS.this_oBusinessObject.this_cSeries)
            loc_oPg2.txt_4c_Descricao.Value = ALLTRIM(THIS.this_oBusinessObject.this_cDescs)
            loc_oPg2.txt_4c_OperRets.Value  = ALLTRIM(THIS.this_oBusinessObject.this_cOperRets)
            loc_oPg2.txt_4c_OperEnts.Value  = ALLTRIM(THIS.this_oBusinessObject.this_cOperEnts)
            loc_oPg2.txt_4c_ProxRps.Value   = THIS.this_oBusinessObject.this_nProxRps

            loc_oPg2.txt_4c_DEmps.Value = ""
            IF !EMPTY(ALLTRIM(THIS.this_oBusinessObject.this_cEmps))
                loc_cSQL = "SELECT Razas FROM SigCdEmp WHERE Cemps = " + ;
                    EscaparSQL(ALLTRIM(THIS.this_oBusinessObject.this_cEmps))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpBOF")
                IF loc_nResultado > 0 AND USED("cursor_4c_EmpBOF")
                    SELECT cursor_4c_EmpBOF
                    IF !EOF()
                        loc_oPg2.txt_4c_DEmps.Value = ALLTRIM(Razas)
                    ENDIF
                ENDIF
                IF USED("cursor_4c_EmpBOF")
                    USE IN cursor_4c_EmpBOF
                ENDIF
            ENDIF

            THIS.AtualizarEstadoDEmps()
        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.BOParaForm")
        ENDTRY
    ENDPROC

    *===========================================================================
    * LimparCampos - Limpa os campos da Page2 (modo INCLUIR)
    *===========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            loc_oPg2.txt_4c_Emps.Value      = ""
            loc_oPg2.txt_4c_DEmps.Value     = ""
            loc_oPg2.txt_4c_Tipos.Value     = ""
            loc_oPg2.txt_4c_Series.Value    = ""
            loc_oPg2.txt_4c_Descricao.Value = ""
            loc_oPg2.txt_4c_OperRets.Value  = ""
            loc_oPg2.txt_4c_OperEnts.Value  = ""
            loc_oPg2.txt_4c_ProxRps.Value   = 0

            THIS.AtualizarEstadoDEmps()
        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.LimparCampos")
        ENDTRY
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita campos conforme this_cModoAtual
    * Legado (When de cada campo):
    *   getEmps/getTipos/getSeries: INLIST(pcEscolha,'INSERIR','PROCURAR')
    *   getDescs/getProxRps:        INLIST(pcEscolha,'INSERIR','ALTERAR')
    *   getOperRets/getOperEnts:    INLIST(pcEscolha,"INSERIR","ALTERAR")
    * O modo eh a UNICA autoridade: par_lHabilitar fica na assinatura pelo
    * contrato dos chamadores, mas quem decide eh this_cModoAtual - do
    * contrario VISUALIZAR(.F.) e ALTERAR(.T.) dariam resultados
    * inconsistentes para o mesmo campo. Os botoes vao em AjustarBotoesPorModo.
    *===========================================================================
    PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPg2, loc_lModoChave, loc_lModoDados
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            loc_lModoChave = INLIST(THIS.this_cModoAtual, "INCLUIR", "BUSCAR")
            loc_lModoDados = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")

            loc_oPg2.txt_4c_Emps.ReadOnly      = !loc_lModoChave
            loc_oPg2.txt_4c_Tipos.ReadOnly     = !loc_lModoChave
            loc_oPg2.txt_4c_Series.ReadOnly    = !loc_lModoChave
            loc_oPg2.txt_4c_Descricao.ReadOnly = !loc_lModoDados
            loc_oPg2.txt_4c_ProxRps.ReadOnly   = !loc_lModoDados
            loc_oPg2.txt_4c_OperRets.ReadOnly  = !loc_lModoDados
            loc_oPg2.txt_4c_OperEnts.ReadOnly  = !loc_lModoDados

            THIS.AjustarBotoesPorModo()
            THIS.AtualizarEstadoDEmps()
        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsr.HabilitarCampos")
        ENDTRY
    ENDPROC

    *===========================================================================
    * CarregarLista - Carrega dados no grid da Page1
    * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
    * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            IF !THIS.this_oBusinessObject.Buscar("")
                loc_lResultado = .F.
            ELSE
                loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH per Problema 36)
                loc_oGrid.ColumnCount = 6
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.Emps"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.Tipos"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.Series"
                loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.Descs"
                loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.OperRets"
                loc_oGrid.Column6.ControlSource = "cursor_4c_Dados.OperEnts"

                *-- Fonte do Grid ANTES das larguras: medido no VFP9 (2026-12-09)
                *-- que Grid.FontSize = N RESETA toda Column.Width para 45 - com o
                *-- FormatarGridLista no FIM, as 6 larguras do pColuna legado eram
                *-- descartadas em silencio e a grade saia toda com 45px.
                *-- Column.Width vai por ULTIMO (CLAUDE.md regra #35c).
                THIS.FormatarGridLista(loc_oGrid)

                loc_oGrid.Column1.Width = 31
                loc_oGrid.Column2.Width = 45
                loc_oGrid.Column3.Width = 45
                loc_oGrid.Column4.Width = 220
                loc_oGrid.Column5.Width = 150
                loc_oGrid.Column6.Width = 150

                *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
                *-- Headers do pColuna do Init legado (comportamento.json) - regra #35b
                loc_oGrid.Column1.Header1.Caption = "Emp"
                loc_oGrid.Column2.Header1.Caption = "Tipo"
                loc_oGrid.Column3.Header1.Caption = "S" + CHR(233) + "rie"
                loc_oGrid.Column4.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
                loc_oGrid.Column5.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o de Retorno"
                loc_oGrid.Column6.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o de Entrada"

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigIdIsr.CarregarLista")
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

                THIS.AjustarBotoesPorModo()

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
                "FormSigIdIsr.AlternarPagina")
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
                "FormSigIdIsr.FormatarGridLista")
        ENDTRY
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * Percorre Pages de PageFrames e Controls de Containers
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
    * Destroy - Libera referencias do formulario
    *===========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
