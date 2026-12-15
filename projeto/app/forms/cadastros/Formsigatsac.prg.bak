*==============================================================================
* Formsigatsac.prg - Formulario de Cadastro de Atendimentos
* Migrado de: SIGATSAC.SCX (frmcadastro)
* Fase 4/8: Grid (grd_4c_Lista) + botoes CRUD da Page1 (Incluir/Visualizar/
* Alterar/Excluir/Buscar/Encerrar) + CarregarLista()/AlternarPagina().
* Fase 5/8: PageFrame interno de Page2 (pgf_4c_1: abas Dados/Solucoes/
* Operacao/Gerada do legado Pageframe1) + Parte 1 (metade superior) dos
* campos da aba Dados. Restante dos campos entra na Fase 6. Eventos de
* Click dos botoes entram nas Fases 7/8.
* Fase 9: Sub-pagina pgf_4c_1.Page3 (PageOper - aba "Operacao" do legado
* Pageframe1) - campos de Motivo de Abertura/Parecer Final/Operacao/
* Transacao/Serie/Nota/Data (ConfigurarPgPageOper + lookups dependentes).
* Fase 10: Sub-pagina pgf_4c_1.Page4 (PgGerada - aba "Gerada" do legado
* Pageframe1) - grade somente-leitura das movimentacoes geradas pelo
* atendimento (SigCdSLg LEFT JOIN SigMvCab) + botao Subniveis que abre o
* Acompanhamento Operacional (FormSIGMVMVT) para a transacao selecionada.
*==============================================================================

DEFINE CLASS Formsigatsac AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 651
    Width       = 997
    Caption     = "Atendimento"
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
    this_lEmLookup        = .F.

    *-- Guarda de LostFocus (regra #47): so reabre o lookup quando o valor
    *-- do campo mudou desde a ultima validacao (no legado, Valid so dispara
    *-- com o valor alterado; LostFocus dispara sempre que o foco sai)
    this_cUltimoValidarCodCliValidado      = ""
    this_cUltimoValidarNomCliValidado      = ""
    this_cUltimoValidarCpfClienteValidado  = ""
    this_cUltimoValidarClassValidado       = ""
    this_cUltimoValidarSubClassValidado    = ""
    this_cUltimoValidarCodDepValidado      = ""
    this_cUltimoValidarDesDepValidado      = ""
    this_cUltimoValidarSubClassEValidado   = ""
    this_cUltimoValidarSubClassSValidado   = ""
    this_cUltimoValidarDopesValidado       = ""
    this_cUltimoValidarNumesValidado       = ""

    *==========================================================================
    * Init - REGRA CRITICA: Apenas RETURN DODEFAULT()
    * FormBase.Init() ja chama InicializarForm() - NAO duplicar!
    *==========================================================================
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    * InicializarForm - Configura estrutura completa
    * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("sigatsacBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar sigatsacBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "Formsigatsac.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()

                WITH THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho
                    .lbl_4c_Sombra.Caption = THIS.Caption
                    .lbl_4c_Titulo.Caption = THIS.Caption
                ENDWITH

                THIS.pgf_4c_Paginas.Visible    = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar Formsigatsac:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "Formsigatsac.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ConfigurarPageFrame - Cria PageFrame externo com Page1 (Lista) e Page2 (Dados)
    * Top=-29 para esconder abas; controles compensam +29 no Top
    *==========================================================================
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

    *==========================================================================
    * ConfigurarPaginaLista - Page1: cabecalho + grid (grd_4c_Lista) +
    * botoes CRUD (cnt_4c_Botoes/cnt_4c_Saida). Filtros e campos na Fase 5.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra herdado do framework.vcx)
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

        *-- Container Botoes CRUD (Grupo_op no legado: Left=540, Top=7, Width=389)
        *-- Usa o padrao CANONICO do framework (Top=29, Left=542, Width=390),
        *-- que ja embute a compensacao da faixa do cabecalho - CLAUDE.md
        *-- "framework_frmcadastro_layout.md"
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

        *-- Botao Incluir (legado: Grupo_op.Inserir, Left=5)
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

        *-- Botao Visualizar (legado: Grupo_op.Consultar, Left=80)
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

        *-- Botao Alterar (legado: Grupo_op.Alterar, Left=155)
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

        *-- Botao Excluir (legado: Grupo_op.Excluir, Left=230)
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

        *-- Botao Buscar (legado: Grupo_op.Procurar, Left=305)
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

        *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10, prevalece
        *-- sobre o legado: Grupo_Saida.Left=915/Width=85/Caption="Sair")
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

        *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width/Height=75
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

        *-- Grid de listagem de atendimentos (legado: Pagina.Lista.Grade)
        *-- Top=214+29=243 (compensacao PageFrame), Left=12, Width=936,
        *-- Height=377, FontName="Tahoma" e ForeColor=RGB(90,90,90) EXATOS
        *-- do dump (SIGATSAC.SCX linhas 888-896)
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria
        *-- as colunas imediatamente)
        loc_oPagina.grd_4c_Lista.ColumnCount = 10
        WITH loc_oPagina.grd_4c_Lista
            .Top                = 243
            .Left               = 12
            .Width              = 936
            .Height             = 377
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
            .GridLines          = 3
            .Visible            = .T.
        ENDWITH

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *==========================================================================
    * CarregarLista - Carrega dados no grid da Page1 (grd_4c_Lista)
    * Colunas/legendas EXATAS do pColuna do Init legado (regra #35b)
    * OBRIGATORIO: ControlSource/Width/Headers APOS RecordSource (regras #2/#48)
    *==========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                loc_lResultado = .T.
            ELSE
                IF !THIS.this_oBusinessObject.Buscar("")
                    loc_lResultado = .F.
                ELSE
                    loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                    *-- RecordSource FORA do WITH, ANTES do ControlSource
                    loc_oGrid.ColumnCount  = 10
                    loc_oGrid.RecordSource = "cursor_4c_Dados"

                    loc_oGrid.Column1.ControlSource  = "cursor_4c_Dados.Numos"
                    loc_oGrid.Column2.ControlSource  = "cursor_4c_Dados.DtAberts"
                    loc_oGrid.Column3.ControlSource  = "cursor_4c_Dados.Cpfs"
                    loc_oGrid.Column4.ControlSource  = "cursor_4c_Dados.Rclis"
                    loc_oGrid.Column5.ControlSource  = "cursor_4c_Dados.Atends"
                    loc_oGrid.Column6.ControlSource  = "cursor_4c_Dados.CodDeps"
                    loc_oGrid.Column7.ControlSource  = "cursor_4c_Dados.Class"
                    loc_oGrid.Column8.ControlSource  = "cursor_4c_Dados.ChkOpe"
                    loc_oGrid.Column9.ControlSource  = "cursor_4c_Dados.Priors"
                    loc_oGrid.Column10.ControlSource = "cursor_4c_Dados.UltAtends"

                    loc_oGrid.Column1.Width  = 63
                    loc_oGrid.Column2.Width  = 75
                    loc_oGrid.Column3.Width  = 105
                    loc_oGrid.Column4.Width  = 200
                    loc_oGrid.Column5.Width  = 80
                    loc_oGrid.Column6.Width  = 80
                    loc_oGrid.Column7.Width  = 133
                    loc_oGrid.Column8.Width  = 30
                    loc_oGrid.Column9.Width  = 45
                    loc_oGrid.Column10.Width = 75

                    *-- Headers APOS RecordSource (RecordSource reseta captions)
                    loc_oGrid.Column1.Header1.Caption  = "Atendimento"
                    loc_oGrid.Column2.Header1.Caption  = "Abertura"
                    loc_oGrid.Column3.Header1.Caption  = "Cpf"
                    loc_oGrid.Column4.Header1.Caption  = "Nome"
                    loc_oGrid.Column5.Header1.Caption  = "Atendente"
                    loc_oGrid.Column6.Header1.Caption  = "Depto."
                    loc_oGrid.Column7.Header1.Caption  = "Classifica" + CHR(231) + CHR(227) + "o"
                    loc_oGrid.Column8.Header1.Caption  = "Op"
                    loc_oGrid.Column9.Header1.Caption  = "Prio."
                    loc_oGrid.Column10.Header1.Caption = "Ult. Atend."

                    GO TOP IN cursor_4c_Dados
                    loc_oGrid.Refresh()

                    loc_lResultado = .T.
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "Formsigatsac.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
    * Ao voltar para Page1, recarrega a lista (regra #2)
    *==========================================================================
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

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
                "Formsigatsac.AlternarPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ConfigurarPaginaDados - Page2: container de botoes de acao + PageFrame
    * interno (legado: Pageframe1, com abas reais Dados/Solucoes/Operacao/
    * Gerada - Top=128+29=157 compensacao da faixa, Tabs=.T. pois sao abas
    * navegaveis pelo usuario, nao o truque de esconder do pgf_4c_Paginas
    * externo). Campos da aba Dados - Parte 1 (metade superior, Top<=207 no
    * dump legado) nesta fase; restante (Say20 em diante) na Fase 6.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina, loc_oAba
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Botoes de Acao (Confirmar/Cancelar) - padrao canonico
        *-- framework_frmcadastro_layout.md (cnt_4c_Salva). Click na Fase 7/8.
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 33
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle   = 0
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

        *-- PageFrame interno (legado: Pageframe1, dump top=128 left=8
        *-- width=984 height=465; +29 de compensacao da faixa do pgf_4c_Paginas)
        loc_oPagina.AddObject("pgf_4c_1", "PageFrame")
        loc_oPagina.pgf_4c_1.PageCount = 4
        WITH loc_oPagina.pgf_4c_1
            .Top     = 157
            .Left    = 8
            .Width   = 984
            .Height  = 465
            .Tabs    = .T.
            .Visible = .T.

            .Page1.Caption = "Dados"
            .Page2.Caption = "Solu" + CHR(231) + CHR(245) + "es"
            .Page3.Caption = "Opera" + CHR(231) + CHR(227) + "o"
            .Page4.Caption = "Gerada"
        ENDWITH

        *-- Aba 1 (pagDados do legado) - campos principais, Parte 1
        loc_oAba = loc_oPagina.pgf_4c_1.Page1

        *-- Say1 + getOS (legado: top=8/4, left=56/141)
        loc_oAba.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oAba.lbl_4c_Label1
            .Caption   = "Atendimento :"
            .Top       = 8
            .Left      = 56
            .Width     = 82
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_OS", "TextBox")
        WITH loc_oAba.txt_4c_OS
            .Top       = 4
            .Left      = 141
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- Say2 + GetCpf/getCodCli/getNomCli (legado: top=34/30, cliente)
        loc_oAba.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oAba.lbl_4c_Label2
            .Caption   = "Cliente :"
            .Top       = 34
            .Left      = 96
            .Width     = 70
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_CodCli", "TextBox")
        WITH loc_oAba.txt_4c_CodCli
            .Top       = 30
            .Left      = 141
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Cpf", "TextBox")
        WITH loc_oAba.txt_4c_Cpf
            .Top       = 30
            .Left      = 224
            .Width     = 145
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_NomCli", "TextBox")
        WITH loc_oAba.txt_4c_NomCli
            .Top       = 30
            .Left      = 372
            .Width     = 333
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say8 + Getddd/GetTel1/GetTel2 (legado: top=60/56, telefone)
        loc_oAba.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oAba.lbl_4c_Label8
            .Caption   = "Telefone :"
            .Top       = 60
            .Left      = 87
            .Width     = 75
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Ddd", "TextBox")
        WITH loc_oAba.txt_4c_Ddd
            .Top       = 56
            .Left      = 141
            .Width     = 38
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Tel1", "TextBox")
        WITH loc_oAba.txt_4c_Tel1
            .Top       = 56
            .Left      = 182
            .Width     = 150
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Tel2", "TextBox")
        WITH loc_oAba.txt_4c_Tel2
            .Top       = 56
            .Left      = 335
            .Width     = 150
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say4 + getClass (classificacao, legado: top=92/88)
        loc_oAba.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oAba.lbl_4c_Label4
            .Caption   = "Classifica" + CHR(231) + CHR(227) + "o :"
            .Top       = 92
            .Left      = 68
            .Width     = 115
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Class", "TextBox")
        WITH loc_oAba.txt_4c_Class
            .Top       = 88
            .Left      = 141
            .Width     = 150
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say14 + getPrazos + Say15 (prazo em dias, legado: top=92/88)
        loc_oAba.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oAba.lbl_4c_Label14
            .Caption   = "Prazo: "
            .Top       = 92
            .Left      = 299
            .Width     = 55
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Prazos", "TextBox")
        WITH loc_oAba.txt_4c_Prazos
            .Top       = 88
            .Left      = 342
            .Width     = 31
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oAba.lbl_4c_Label15
            .Caption   = "dia(s)"
            .Top       = 92
            .Left      = 378
            .Width     = 50
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        *-- memObs (observacoes, legado: top=88, left=423, width=549, height=100)
        loc_oAba.AddObject("obj_4c_MemObs", "EditBox")
        WITH loc_oAba.obj_4c_MemObs
            .Top       = 88
            .Left      = 423
            .Width     = 549
            .Height    = 100
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say16 + GetSubClass (subclassificacao, legado: top=117/114)
        loc_oAba.AddObject("lbl_4c_Label16", "Label")
        WITH loc_oAba.lbl_4c_Label16
            .Caption   = "Subclassifica" + CHR(231) + CHR(227) + "o :"
            .Top       = 117
            .Left      = 52
            .Width     = 140
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_SubClass", "TextBox")
        WITH loc_oAba.txt_4c_SubClass
            .Top       = 114
            .Left      = 141
            .Width     = 278
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say5 + DtAbert/getHrAbert (data/hora abertura, legado: top=144/140)
        loc_oAba.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oAba.lbl_4c_Label5
            .Caption   = "Data de Abertura :"
            .Top       = 144
            .Left      = 45
            .Width     = 130
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_DtAbert", "TextBox")
        WITH loc_oAba.txt_4c_DtAbert
            .Top       = 140
            .Left      = 141
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = {}
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_HrAbert", "TextBox")
        WITH loc_oAba.txt_4c_HrAbert
            .Top       = 140
            .Left      = 224
            .Width     = 45
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say7 + getAtend (atendente, legado: top=144/140)
        loc_oAba.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oAba.lbl_4c_Label7
            .Caption   = "Atendente: "
            .Top       = 144
            .Left      = 274
            .Width     = 80
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Atend", "TextBox")
        WITH loc_oAba.txt_4c_Atend
            .Top       = 140
            .Left      = 339
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say11 + getPubl/getDPubl (forma de publicidade, legado: top=170/166)
        loc_oAba.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oAba.lbl_4c_Label11
            .Caption   = "Forma de Publicidade :"
            .Top       = 170
            .Left      = 28
            .Width     = 160
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Publ", "TextBox")
        WITH loc_oAba.txt_4c_Publ
            .Top       = 166
            .Left      = 141
            .Width     = 31
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_DPubl", "TextBox")
        WITH loc_oAba.txt_4c_DPubl
            .Top       = 166
            .Left      = 173
            .Width     = 246
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say19 + Say22 + lblAcabamento + get_Motivos (prioridade/motivo/
        *-- encaminhamento, legado: top=206/207/202)
        loc_oAba.AddObject("lbl_4c_Label19", "Label")
        WITH loc_oAba.lbl_4c_Label19
            .Caption   = "Prioridade :"
            .Top       = 206
            .Left      = 81
            .Width     = 85
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("lbl_4c_LblAcabamento", "Label")
        WITH loc_oAba.lbl_4c_LblAcabamento
            .Caption   = "Motivo :"
            .Top       = 207
            .Left      = 344
            .Width     = 41
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c__Motivos", "TextBox")
        WITH loc_oAba.txt_4c__Motivos
            .Top       = 202
            .Left      = 392
            .Width     = 112
            .Height    = 25
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("lbl_4c_Label22", "Label")
        WITH loc_oAba.lbl_4c_Label22
            .Caption   = "Encaminhar Para"
            .Top       = 206
            .Left      = 517
            .Width     = 97
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        *-- cmbPrioridade (legado: top=202, left=141, width=84, height=25).
        *-- O dump nao traz o RowSource explicito deste combo; itens abaixo
        *-- seguem a escala 1/2/3 da coluna numerica Priors (grade da Lista).
        loc_oAba.AddObject("cbo_4c_Prioridade", "ComboBox")
        WITH loc_oAba.cbo_4c_Prioridade
            .Top           = 202
            .Left          = 141
            .Width         = 84
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Style         = 2
            .RowSourceType = 1
            .RowSource     = "1 - Baixa,2 - M" + CHR(233) + "dia,3 - Alta"
            .BoundColumn   = 1
            .Visible       = .T.
        ENDWITH

        *-- Say20 + Say21 + getDepEnv/getDDepEnv/getRespEnv/getDRespEnv
        *-- (departamento/responsavel de envio, legado: top=229/255/225/251)
        loc_oAba.AddObject("lbl_4c_Label20", "Label")
        WITH loc_oAba.lbl_4c_Label20
            .Caption   = "Departamento :"
            .Top       = 229
            .Left      = 515
            .Width     = 90
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_DepEnv", "TextBox")
        WITH loc_oAba.txt_4c_DepEnv
            .Top       = 225
            .Left      = 608
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_DDepEnv", "TextBox")
        WITH loc_oAba.txt_4c_DDepEnv
            .Top       = 225
            .Left      = 691
            .Width     = 278
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("lbl_4c_Label21", "Label")
        WITH loc_oAba.lbl_4c_Label21
            .Caption   = "Respons" + CHR(225) + "vel :"
            .Top       = 255
            .Left      = 525
            .Width     = 82
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_RespEnv", "TextBox")
        WITH loc_oAba.txt_4c_RespEnv
            .Top       = 251
            .Left      = 608
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_DRespEnv", "TextBox")
        WITH loc_oAba.txt_4c_DRespEnv
            .Top       = 251
            .Left      = 691
            .Width     = 278
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say3 + GetCodDep/GetDesDep (departamento, legado: top=261/257)
        loc_oAba.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oAba.lbl_4c_Label3
            .Caption   = "Departamento :"
            .Top       = 261
            .Left      = 60
            .Width     = 78
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_CodDep", "TextBox")
        WITH loc_oAba.txt_4c_CodDep
            .Top       = 257
            .Left      = 141
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_DesDep", "TextBox")
        WITH loc_oAba.txt_4c_DesDep
            .Top       = 257
            .Left      = 224
            .Width     = 280
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say9 + GetCodGer/GetNomGer (responsavel, legado: top=287/283)
        loc_oAba.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oAba.lbl_4c_Label9
            .Caption   = "Respons" + CHR(225) + "vel :"
            .Top       = 287
            .Left      = 68
            .Width     = 70
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_CodGer", "TextBox")
        WITH loc_oAba.txt_4c_CodGer
            .Top       = 283
            .Left      = 141
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_NomGer", "TextBox")
        WITH loc_oAba.txt_4c_NomGer
            .Top       = 283
            .Left      = 224
            .Width     = 280
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say10 + GetCodVen/GetNomVen (vendedor, legado: top=312/309)
        loc_oAba.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oAba.lbl_4c_Label10
            .Caption   = "Vendedor :"
            .Top       = 312
            .Left      = 83
            .Width     = 55
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_CodVen", "TextBox")
        WITH loc_oAba.txt_4c_CodVen
            .Top       = 309
            .Left      = 141
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_NomVen", "TextBox")
        WITH loc_oAba.txt_4c_NomVen
            .Top       = 309
            .Left      = 224
            .Width     = 280
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say18 + GetQtdes (quantidade, legado: top=317/335 - alinhado a
        *-- linha do Produto, nao a de Vendedor)
        loc_oAba.AddObject("lbl_4c_Label18", "Label")
        WITH loc_oAba.lbl_4c_Label18
            .Caption   = "Quantidade :"
            .Top       = 317
            .Left      = 516
            .Width     = 65
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Qtdes", "TextBox")
        WITH loc_oAba.txt_4c_Qtdes
            .Top       = 335
            .Left      = 508
            .Width     = 93
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- Say12 + GetCodProd/GetDesProd (produto, legado: top=339/335)
        loc_oAba.AddObject("lbl_4c_Label12", "Label")
        WITH loc_oAba.lbl_4c_Label12
            .Caption   = "Produto :"
            .Top       = 339
            .Left      = 91
            .Width     = 47
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_CodProd", "TextBox")
        WITH loc_oAba.txt_4c_CodProd
            .Top       = 335
            .Left      = 141
            .Width     = 108
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_DesProd", "TextBox")
        WITH loc_oAba.txt_4c_DesProd
            .Top       = 335
            .Left      = 252
            .Width     = 252
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say13 + GetCodCol/GetDesCol (grupo de venda/colecao, legado: top=391/387)
        loc_oAba.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oAba.lbl_4c_Label13
            .Caption   = "Grupo  de Venda :"
            .Top       = 391
            .Left      = 49
            .Width     = 89
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_CodCol", "TextBox")
        WITH loc_oAba.txt_4c_CodCol
            .Top       = 387
            .Left      = 141
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_DesCol", "TextBox")
        WITH loc_oAba.txt_4c_DesCol
            .Top       = 387
            .Left      = 224
            .Width     = 280
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say17 + GetCodFor/GetNomFor (fornecedor, legado: top=364/361 -
        *-- When = .F. no dump: campo permanentemente desabilitado no legado)
        loc_oAba.AddObject("lbl_4c_Label17", "Label")
        WITH loc_oAba.lbl_4c_Label17
            .Caption   = "Fornecedor :"
            .Top       = 364
            .Left      = 74
            .Width     = 64
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_CodFor", "TextBox")
        WITH loc_oAba.txt_4c_CodFor
            .Top       = 361
            .Left      = 141
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Enabled   = .F.
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_NomFor", "TextBox")
        WITH loc_oAba.txt_4c_NomFor
            .Top       = 361
            .Left      = 224
            .Width     = 280
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Enabled   = .F.
            .Visible   = .T.
        ENDWITH

        *-- Say6 + getDtEnc/getHrEnc/getAtdEnc/btnCEncerra (encerramento,
        *-- legado: top=416/413/413/414)
        loc_oAba.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oAba.lbl_4c_Label6
            .Caption   = "Encerramento :"
            .Top       = 416
            .Left      = 62
            .Width     = 78
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_AtdEnc", "TextBox")
        WITH loc_oAba.txt_4c_AtdEnc
            .Top       = 413
            .Left      = 141
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_DtEnc", "TextBox")
        WITH loc_oAba.txt_4c_DtEnc
            .Top       = 413
            .Left      = 224
            .Width     = 80
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = {}
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_HrEnc", "TextBox")
        WITH loc_oAba.txt_4c_HrEnc
            .Top       = 413
            .Left      = 307
            .Width     = 45
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Botao Cancelar Encerramento - estrutural; Click na Fase 7/8
        loc_oAba.AddObject("cmd_4c_BtnCEncerra", "CommandButton")
        WITH loc_oAba.cmd_4c_BtnCEncerra
            .Caption       = "Cancelar Encerramento"
            .Top           = 414
            .Left          = 355
            .Width         = 147
            .Height        = 22
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- lbl_empresa + getemp/getdemp (empresa, legado: top=234/229 -
        *-- fAcessoEmpresa 'C' em getemp, 'D' em getdemp)
        loc_oAba.AddObject("lbl_4c_LblEmpresa", "Label")
        WITH loc_oAba.lbl_4c_LblEmpresa
            .Caption   = "Empresa :"
            .Top       = 234
            .Left      = 88
            .Width     = 50
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Emp", "TextBox")
        WITH loc_oAba.txt_4c_Emp
            .Top       = 229
            .Left      = 141
            .Width     = 31
            .Height    = 25
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Demp", "TextBox")
        WITH loc_oAba.txt_4c_Demp
            .Top       = 229
            .Left      = 175
            .Width     = 329
            .Height    = 25
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Commandgroup1 (navegacao para Cadastro de Cliente - Do Form
        *-- SigAtSap) e btnCongv (abre Contas a Receber do cliente) sao
        *-- botoes de fluxo complexo: estrutura entra na Fase 7/8 junto
        *-- com o Click de todos os demais botoes do form.

        *-- BINDEVENTs dos lookups da aba Dados (LostFocus - regra #47: o
        *-- legado valida/abre o picker no Valid, que equivale a LostFocus;
        *-- NUNCA KeyPress sem testar a tecla, que abriria a cada caractere)
        BINDEVENT(loc_oAba.txt_4c_CodCli,   "LostFocus", THIS, "ValidarCodCli")
        BINDEVENT(loc_oAba.txt_4c_NomCli,   "LostFocus", THIS, "ValidarNomCli")
        BINDEVENT(loc_oAba.txt_4c_Cpf,      "LostFocus", THIS, "ValidarCpfCliente")
        BINDEVENT(loc_oAba.txt_4c_Class,    "LostFocus", THIS, "ValidarClass")
        BINDEVENT(loc_oAba.txt_4c_SubClass, "LostFocus", THIS, "ValidarSubClass")
        BINDEVENT(loc_oAba.txt_4c_Publ,     "LostFocus", THIS, "ValidarPubl")
        BINDEVENT(loc_oAba.txt_4c_DPubl,    "LostFocus", THIS, "ValidarDPubl")
        BINDEVENT(loc_oAba.txt_4c__Motivos, "LostFocus", THIS, "ValidarMotivos")
        BINDEVENT(loc_oAba.txt_4c_CodDep,   "LostFocus", THIS, "ValidarCodDep")
        BINDEVENT(loc_oAba.txt_4c_DesDep,   "LostFocus", THIS, "ValidarDesDep")
        BINDEVENT(loc_oAba.txt_4c_DepEnv,   "LostFocus", THIS, "ValidarDepEnv")
        BINDEVENT(loc_oAba.txt_4c_DDepEnv,  "LostFocus", THIS, "ValidarDDepEnv")
        BINDEVENT(loc_oAba.txt_4c_RespEnv,  "LostFocus", THIS, "ValidarRespEnv")
        BINDEVENT(loc_oAba.txt_4c_DRespEnv, "LostFocus", THIS, "ValidarDRespEnv")
        BINDEVENT(loc_oAba.txt_4c_CodVen,   "LostFocus", THIS, "ValidarCodVen")
        BINDEVENT(loc_oAba.txt_4c_NomVen,   "LostFocus", THIS, "ValidarNomVen")
        BINDEVENT(loc_oAba.txt_4c_CodGer,   "LostFocus", THIS, "ValidarCodGer")
        BINDEVENT(loc_oAba.txt_4c_NomGer,   "LostFocus", THIS, "ValidarNomGer")
        BINDEVENT(loc_oAba.txt_4c_CodProd,  "LostFocus", THIS, "ValidarCodProd")
        BINDEVENT(loc_oAba.txt_4c_DesProd,  "LostFocus", THIS, "ValidarDesProd")
        BINDEVENT(loc_oAba.txt_4c_CodCol,   "LostFocus", THIS, "ValidarCodCol")
        BINDEVENT(loc_oAba.txt_4c_DesCol,   "LostFocus", THIS, "ValidarDesCol")
        BINDEVENT(loc_oAba.txt_4c_Emp,      "LostFocus", THIS, "ValidarEmp")
        BINDEVENT(loc_oAba.txt_4c_Demp,     "LostFocus", THIS, "ValidarDemp")

        THIS.ConfigurarPgPageOper()
        THIS.ConfigurarPgPgGerada()

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *==========================================================================
    * ConfigurarPgPageOper - Aba 3 (PageOper do legado) - Motivo da Abertura/
    * Parecer Final (GetSubClassE/GetSubClassS, SigCdSCl filtrado por
    * Classe+nChkAbes/nChkPars), Operacao (GetDopes, SigCdSOp filtrado por
    * Departamento), Codigo da transacao (GetNumes, SigMvCab+SigMvNfi) e os
    * tres campos so-leitura Serie/Nota/Data (legado: When=.F. fixo, nunca
    * digitados - preenchidos pelo lookup de GetNumes).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPgPageOper()
        LOCAL loc_oPagina, loc_oAba
        loc_oPagina = THIS.pgf_4c_Paginas.Page2
        loc_oAba    = loc_oPagina.pgf_4c_1.Page3

        *-- Say16 + GetSubClassE (motivo da abertura, legado: top=100/97)
        loc_oAba.AddObject("lbl_4c_Label16", "Label")
        WITH loc_oAba.lbl_4c_Label16
            .Caption   = "Motivo da Abertura :"
            .Top       = 100
            .Left      = 181
            .Width     = 135
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_SubClassE", "TextBox")
        WITH loc_oAba.txt_4c_SubClassE
            .Top       = 97
            .Left      = 288
            .Width     = 271
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say1 + GetSubClassS (parecer final, legado: top=126/123)
        loc_oAba.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oAba.lbl_4c_Label1
            .Caption   = "Parecer Final :"
            .Top       = 126
            .Left      = 212
            .Width     = 100
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_SubClassS", "TextBox")
        WITH loc_oAba.txt_4c_SubClassS
            .Top       = 123
            .Left      = 288
            .Width     = 272
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say2 + GetDopes (operacao, legado: top=153/150)
        loc_oAba.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oAba.lbl_4c_Label2
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o :"
            .Top       = 153
            .Left      = 227
            .Width     = 70
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Dopes", "TextBox")
        WITH loc_oAba.txt_4c_Dopes
            .Top       = 150
            .Left      = 288
            .Width     = 161
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say3 + GetNumes (codigo da transacao, legado: top=180/177)
        loc_oAba.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oAba.lbl_4c_Label3
            .Caption   = "Codigo :"
            .Top       = 180
            .Left      = 241
            .Width     = 55
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Numes", "TextBox")
        WITH loc_oAba.txt_4c_Numes
            .Top       = 177
            .Left      = 288
            .Width     = 54
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Say4 + GetSerie (serie, legado: top=207/204; When=.F. - nunca
        *-- digitado, so preenchido pelo lookup de GetNumes)
        loc_oAba.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oAba.lbl_4c_Label4
            .Caption   = "S" + CHR(233) + "rie :"
            .Top       = 207
            .Left      = 250
            .Width     = 50
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Serie", "TextBox")
        WITH loc_oAba.txt_4c_Serie
            .Top       = 204
            .Left      = 288
            .Width     = 36
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Enabled   = .F.
            .Visible   = .T.
        ENDWITH

        *-- Say5 + GetNota (nota fiscal, legado: top=234/231; When=.F. - nunca
        *-- digitado, so preenchido pelo lookup de GetNumes)
        loc_oAba.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oAba.lbl_4c_Label5
            .Caption   = "Nota Fiscal :"
            .Top       = 234
            .Left      = 222
            .Width     = 90
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Nota", "TextBox")
        WITH loc_oAba.txt_4c_Nota
            .Top       = 231
            .Left      = 288
            .Width     = 54
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Enabled   = .F.
            .Visible   = .T.
        ENDWITH

        *-- Say6 + GetData (data, legado: top=260/257; When=.F. - nunca
        *-- digitado, so preenchido pelo lookup de GetNumes)
        loc_oAba.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oAba.lbl_4c_Label6
            .Caption   = "Data :"
            .Top       = 260
            .Left      = 251
            .Width     = 45
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oAba.AddObject("txt_4c_Data", "TextBox")
        WITH loc_oAba.txt_4c_Data
            .Top       = 257
            .Left      = 288
            .Width     = 85
            .Height    = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Enabled   = .F.
            .Visible   = .T.
        ENDWITH

        *-- BINDEVENTs dos lookups da aba Operacao (LostFocus - regra #47:
        *-- equivalente ao Valid do legado; NUNCA KeyPress sem testar tecla)
        BINDEVENT(loc_oAba.txt_4c_SubClassE, "LostFocus", THIS, "ValidarSubClassE")
        BINDEVENT(loc_oAba.txt_4c_SubClassS, "LostFocus", THIS, "ValidarSubClassS")
        BINDEVENT(loc_oAba.txt_4c_Dopes,     "LostFocus", THIS, "ValidarDopes")
        BINDEVENT(loc_oAba.txt_4c_Numes,     "LostFocus", THIS, "ValidarNumes")
    ENDPROC

    *==========================================================================
    * ConfigurarPgPgGerada - Aba 4 (PgGerada do legado) - grade somente-
    * leitura (legado: Grid1, top=8/left=193/width=491/height=419) com as
    * movimentacoes geradas pelo atendimento, e o CommandGroup de 1 botao
    * (cmdSubnivel/btnSubNivel, top=172/left=683/width=85/height=85) que
    * abre o Acompanhamento Operacional (SigMvMvt) para a linha
    * selecionada. ControlSource/Width/Header das colunas ficam para
    * CarregarGradeGerada() - a cursor_4c_Gerada ainda nao existe aqui
    * (regra #41: Column.ControlSource de cursor inexistente derruba o
    * Init). CmdSubnivel nasce oculto - legado so mostra com Eof()=.F.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPgPgGerada()
        LOCAL loc_oAba
        loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page4

        *-- Grid1 (legado: ColumnCount=5, ReadOnly=.T., RowHeight=16,
        *-- ScrollBars=2, DeleteMark=.F., GridLineColor=238,238,238)
        loc_oAba.AddObject("grd_4c_Dados", "Grid")
        *-- ColumnCount FORA do WITH (Problema 36)
        loc_oAba.grd_4c_Dados.ColumnCount = 5
        WITH loc_oAba.grd_4c_Dados
            .Top           = 8
            .Left          = 193
            .Width         = 491
            .Height        = 419
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ReadOnly      = .T.
            .DeleteMark    = .F.
            .RowHeight     = 16
            .ScrollBars    = 2
            .GridLineColor = RGB(238, 238, 238)
            .Visible       = .T.
            .RecordMark   = .F.
        ENDWITH

        *-- CommandGroup Subniveis (legado: AutoSize=.T. - no-op em
        *-- CommandGroup, regra #31 - a geometria do botao INTERNO eh quem
        *-- importa; BorderColor/SpecialEffect do grupo sao do dump)
        loc_oAba.AddObject("obj_4c_CmdSubnivel", "CommandGroup")
        WITH loc_oAba.obj_4c_CmdSubnivel
            .ButtonCount   = 1
            .Top           = 172
            .Left          = 683
            .Width         = 85
            .Height        = 85
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .BorderColor   = RGB(136, 189, 188)
            .Visible       = .F.
        ENDWITH

        WITH loc_oAba.obj_4c_CmdSubnivel.Buttons(1)
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .WordWrap        = .T.
            .Picture         = gc_4c_CaminhoIcones + "geral_pendencia_60.jpg"
            .Caption         = "Subn" + CHR(237) + "veis"
            .ToolTipText     = "Subniveis"
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oAba.obj_4c_CmdSubnivel, "Click", THIS, "BtnSubnivelClick")
    ENDPROC

    *==========================================================================
    * CarregarGradeGerada - Popula a grade da aba Gerada (legado:
    * PgGerada.Activate) com SigCdSLg LEFT JOIN SigMvCab filtrado pelo
    * numero do atendimento (txt_4c_OS). obj_4c_CmdSubnivel so aparece
    * com linhas (legado: Eof() -> CmdSubnivel.Visible = .F.).
    * OBRIGATORIO: ControlSource/Width/Headers APOS RecordSource
    * (regras #2/#48 - RecordSource reseta cabecalhos e larguras).
    *==========================================================================
    PROTECTED PROCEDURE CarregarGradeGerada()
        LOCAL loc_oAbaDados, loc_oAbaGerada, loc_oGrid, loc_nNumos, loc_cSQL, loc_nResultado

        TRY
            loc_oAbaDados  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            loc_oAbaGerada = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page4
            loc_oGrid      = loc_oAbaGerada.grd_4c_Dados
            loc_nNumos     = loc_oAbaDados.txt_4c_OS.Value

            IF USED("cursor_4c_Gerada")
                USE IN cursor_4c_Gerada
            ENDIF

            loc_oGrid.RecordSource = ""

            IF VARTYPE(loc_nNumos) = "N" AND loc_nNumos > 0
                loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, b.Datas, b.Usuars" + ;
                    " FROM SigCdSLg a" + ;
                    " LEFT JOIN SigMvCab b ON a.Emps = b.Emps AND a.Dopes = b.Dopes AND a.Numes = b.Numes" + ;
                    " WHERE a.NumOs = " + FormatarNumeroSQL(loc_nNumos, 0)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Gerada")
            ELSE
                loc_nResultado = -1
            ENDIF

            IF loc_nResultado >= 0 AND USED("cursor_4c_Gerada") AND RECCOUNT("cursor_4c_Gerada") > 0
                loc_oGrid.ColumnCount  = 5
                loc_oGrid.RecordSource = "cursor_4c_Gerada"

                loc_oGrid.Column1.ControlSource = "cursor_4c_Gerada.Emps"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Gerada.Dopes"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Gerada.Numes"
                loc_oGrid.Column4.ControlSource = "cursor_4c_Gerada.Datas"
                loc_oGrid.Column5.ControlSource = "cursor_4c_Gerada.Usuars"

                loc_oGrid.Column1.Width = 31
                loc_oGrid.Column2.Width = 150
                loc_oGrid.Column3.Width = 52
                loc_oGrid.Column4.Width = 140
                loc_oGrid.Column5.Width = 80

                loc_oGrid.Column1.Header1.Caption = "Emp"
                loc_oGrid.Column2.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
                loc_oGrid.Column3.Header1.Caption = "Numero"
                loc_oGrid.Column4.Header1.Caption = "Data"
                loc_oGrid.Column5.Header1.Caption = "Usu" + CHR(225) + "rio"

                GO TOP IN cursor_4c_Gerada
                loc_oGrid.Refresh()

                loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .T.
            ELSE
                loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .F.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar grade de movimenta" + CHR(231) + CHR(245) + "es geradas:" + CHR(13) + ;
                loException.Message, "Formsigatsac.CarregarGradeGerada")
            IF VARTYPE(loc_oAbaGerada) = "O"
                loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .F.
            ENDIF
        ENDTRY
    ENDPROC

    *==========================================================================
    * ExecutarLookupSimples - helper generico para lookup de par codigo/
    * descricao contra UMA tabela (FormBuscaAuxiliar Modo 1 - regra #37: o
    * Init ja tenta o match exato; so mostra o picker se nao achou).
    * par_oTxtBusca   - TextBox cujo Value e o criterio de busca
    * par_cCampoBusca - Nome da coluna correspondente a par_oTxtBusca
    * par_cCampoCod/par_cCampoDesc - Colunas a reler do cursor apos selecao
    * par_oTxtCod/par_oTxtDesc - TextBoxes a preencher (par_oTxtDesc pode
    * ser .NULL. quando so existe campo de codigo na tela, ex. Motivos)
    *==========================================================================
    PROTECTED PROCEDURE ExecutarLookupSimples(par_oTxtBusca, par_cTabela, ;
            par_cCampoBusca, par_cCampoCod, par_cCampoDesc, par_cTitulo, ;
            par_oTxtCod, par_oTxtDesc)
        LOCAL loc_cValor, loc_cCursor, loc_oBusca
        loc_cValor = ALLTRIM(par_oTxtBusca.Value)

        IF !EMPTY(loc_cValor)
            loc_cCursor = "cursor_4c_BuscaAux"

            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                par_cTabela, loc_cCursor, par_cCampoBusca, loc_cValor, par_cTitulo)

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna(par_cCampoCod, "", "C" + CHR(243) + "digo")
                    IF VARTYPE(par_oTxtDesc) = "O"
                        loc_oBusca.mAddColuna(par_cCampoDesc, "", "Descri" + CHR(231) + CHR(227) + "o")
                    ENDIF
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
                    SELECT (loc_cCursor)
                    IF VARTYPE(par_oTxtCod) = "O"
                        par_oTxtCod.Value = ALLTRIM(EVALUATE(par_cCampoCod))
                    ENDIF
                    IF VARTYPE(par_oTxtDesc) = "O"
                        par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCampoDesc))
                    ENDIF
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirBuscaCliente - lookup de cliente (SigCdCli) por Codigo/Nome/CPF.
    * Replica getCodCli/getNomCli/GetCpf.Valid (regra #49: fwbuscaext +
    * fAcessoContas no legado); como o FormBuscaAuxiliar faz SELECT *, o
    * cursor ja traz ddd/telefones/cpf do cliente encontrado.
    *==========================================================================
    PROTECTED PROCEDURE AbrirBuscaCliente(par_oTxtBusca, par_cCampoBusca)
        LOCAL loc_oAba, loc_cValor, loc_cCursor, loc_oBusca
        loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
        loc_cValor = ALLTRIM(par_oTxtBusca.Value)

        IF !EMPTY(loc_cValor)
            loc_cCursor = "cursor_4c_BuscaCliente"

            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdCli", loc_cCursor, par_cCampoBusca, loc_cValor, ;
                "Sele" + CHR(231) + CHR(227) + "o de Cliente")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Rclis", "", "Nome")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
                    SELECT (loc_cCursor)
                    loc_oAba.txt_4c_CodCli.Value = ALLTRIM(TratarNulo(Iclis, ""))
                    loc_oAba.txt_4c_NomCli.Value = ALLTRIM(TratarNulo(Rclis, ""))
                    loc_oAba.txt_4c_Cpf.Value    = ALLTRIM(TratarNulo(Cpfs,  ""))
                    loc_oAba.txt_4c_Ddd.Value    = ALLTRIM(TratarNulo(Ddds,  ""))
                    loc_oAba.txt_4c_Tel1.Value   = ALLTRIM(TratarNulo(Tel1s, ""))
                    loc_oAba.txt_4c_Tel2.Value   = ALLTRIM(TratarNulo(Tel2s, ""))
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirLookupClasse - Select Distinct Codigos,Descs,Prazos From SigCdSCl
    * (getClass.Valid). Preenche Class e Prazos (regra #39: transcrever a
    * query do legado literalmente).
    *==========================================================================
    PROTECTED PROCEDURE AbrirLookupClasse()
        LOCAL loc_oAba, loc_cSQL, loc_nResultado, loc_oBusca
        loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1

        IF USED("cursor_4c_BuscaClasse")
            USE IN cursor_4c_BuscaClasse
        ENDIF

        loc_cSQL = "SELECT DISTINCT Codigos, Descs, Prazos FROM SigCdSCl ORDER BY Codigos"
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaClasse")

        IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaClasse") OR RECCOUNT("cursor_4c_BuscaClasse") = 0
            MsgAviso("Nenhuma classifica" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel.")
            IF USED("cursor_4c_BuscaClasse")
                USE IN cursor_4c_BuscaClasse
            ENDIF
        ELSE
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
            IF VARTYPE(loc_oBusca) = "O"
                loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaClasse"
                loc_oBusca.this_cTitulo        = "Classifica" + CHR(231) + CHR(227) + "o"
                loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna("Descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
                loc_oBusca.Show()

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaClasse")
                    SELECT cursor_4c_BuscaClasse
                    loc_oAba.txt_4c_Class.Value  = ALLTRIM(cursor_4c_BuscaClasse.Codigos)
                    loc_oAba.txt_4c_Prazos.Value = TratarNulo(cursor_4c_BuscaClasse.Prazos, 0)
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaClasse")
                USE IN cursor_4c_BuscaClasse
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirLookupSubClasse - Select cSubClas,Texto From SigCdSCl Where
    * Codigos=<classe> And nChkFols=1 (GetSubClass.Valid). Exige classe
    * preenchida (mesma dependencia do legado).
    *==========================================================================
    PROTECTED PROCEDURE AbrirLookupSubClasse()
        LOCAL loc_oAba, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
        loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
        loc_cClasse = ALLTRIM(loc_oAba.txt_4c_Class.Value)

        IF EMPTY(loc_cClasse)
            MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar a Subclassifica" + CHR(231) + CHR(227) + "o.")
        ELSE
            IF USED("cursor_4c_BuscaSubClasse")
                USE IN cursor_4c_BuscaSubClasse
            ENDIF

            loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
                " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
                " AND nChkFols = 1 ORDER BY cSubClas"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasse")

            IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasse") OR RECCOUNT("cursor_4c_BuscaSubClasse") = 0
                MsgAviso("Nenhuma subclassifica" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
                IF USED("cursor_4c_BuscaSubClasse")
                    USE IN cursor_4c_BuscaSubClasse
                ENDIF
            ELSE
                IF RECCOUNT("cursor_4c_BuscaSubClasse") = 1
                    SELECT cursor_4c_BuscaSubClasse
                    loc_oAba.txt_4c_SubClass.Value = ALLTRIM(cursor_4c_BuscaSubClasse.cSubClas)
                    USE IN cursor_4c_BuscaSubClasse
                ELSE
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                    IF VARTYPE(loc_oBusca) = "O"
                        loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasse"
                        loc_oBusca.this_cTitulo        = "Subclassifica" + CHR(231) + CHR(227) + "o"
                        loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
                        loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
                        loc_oBusca.Show()

                        IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasse")
                            SELECT cursor_4c_BuscaSubClasse
                            loc_oAba.txt_4c_SubClass.Value = ALLTRIM(cursor_4c_BuscaSubClasse.cSubClas)
                        ENDIF

                        loc_oBusca.Release()
                    ENDIF

                    IF USED("cursor_4c_BuscaSubClasse")
                        USE IN cursor_4c_BuscaSubClasse
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirLookupDepartamento - Select a.CodDep, b.Descricaos From SigCdSDp a
    * Inner Join SigCdDpt b On a.CodDep=b.Codigos Where a.Codigos=<classe>
    * And a.cSubClas=<subclasse> (GetCodDep/GetDesDep.Valid). Exige classe
    * e subclasse preenchidas.
    *==========================================================================
    PROTECTED PROCEDURE AbrirLookupDepartamento()
        LOCAL loc_oAba, loc_cClasse, loc_cSubClasse, loc_cSQL, loc_nResultado, loc_oBusca
        loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
        loc_cClasse    = ALLTRIM(loc_oAba.txt_4c_Class.Value)
        loc_cSubClasse = ALLTRIM(loc_oAba.txt_4c_SubClass.Value)

        IF EMPTY(loc_cClasse) OR EMPTY(loc_cSubClasse)
            MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o e a Subclassifica" + CHR(231) + CHR(227) + "o antes de selecionar o Departamento.")
        ELSE
            IF USED("cursor_4c_BuscaDep")
                USE IN cursor_4c_BuscaDep
            ENDIF

            loc_cSQL = "SELECT a.CodDep, b.Descricaos FROM SigCdSDp a" + ;
                " INNER JOIN SigCdDpt b ON a.CodDep = b.Codigos" + ;
                " WHERE a.Codigos = " + EscaparSQL(loc_cClasse) + ;
                " AND a.cSubClas = " + EscaparSQL(loc_cSubClasse)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaDep")

            IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaDep") OR RECCOUNT("cursor_4c_BuscaDep") = 0
                MsgAviso("Nenhum departamento dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
                IF USED("cursor_4c_BuscaDep")
                    USE IN cursor_4c_BuscaDep
                ENDIF
            ELSE
                IF RECCOUNT("cursor_4c_BuscaDep") = 1
                    SELECT cursor_4c_BuscaDep
                    loc_oAba.txt_4c_CodDep.Value = ALLTRIM(cursor_4c_BuscaDep.CodDep)
                    loc_oAba.txt_4c_DesDep.Value = ALLTRIM(cursor_4c_BuscaDep.Descricaos)
                    USE IN cursor_4c_BuscaDep
                ELSE
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                    IF VARTYPE(loc_oBusca) = "O"
                        loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaDep"
                        loc_oBusca.this_cTitulo        = "Departamento"
                        loc_oBusca.mAddColuna("CodDep",     "", "C" + CHR(243) + "digo")
                        loc_oBusca.mAddColuna("Descricaos", "", "Descri" + CHR(231) + CHR(227) + "o")
                        loc_oBusca.Show()

                        IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDep")
                            SELECT cursor_4c_BuscaDep
                            loc_oAba.txt_4c_CodDep.Value = ALLTRIM(cursor_4c_BuscaDep.CodDep)
                            loc_oAba.txt_4c_DesDep.Value = ALLTRIM(cursor_4c_BuscaDep.Descricaos)
                        ENDIF

                        loc_oBusca.Release()
                    ENDIF

                    IF USED("cursor_4c_BuscaDep")
                        USE IN cursor_4c_BuscaDep
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirLookupSubClasseEntrada - Select cSubClas,Texto From SigCdSCl Where
    * Codigos=<classe> And nChkAbes=1 (GetSubClassE.Valid - "Motivo da
    * Abertura"). Exige classe preenchida (mesma dependencia do legado).
    *==========================================================================
    PROTECTED PROCEDURE AbrirLookupSubClasseEntrada()
        LOCAL loc_oAbaDados, loc_oAbaOper, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
        loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
        loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
        loc_cClasse   = ALLTRIM(loc_oAbaDados.txt_4c_Class.Value)

        IF EMPTY(loc_cClasse)
            MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar o Motivo da Abertura.")
        ELSE
            IF USED("cursor_4c_BuscaSubClasseE")
                USE IN cursor_4c_BuscaSubClasseE
            ENDIF

            loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
                " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
                " AND nChkAbes = 1 ORDER BY cSubClas"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasseE")

            IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasseE") OR RECCOUNT("cursor_4c_BuscaSubClasseE") = 0
                MsgAviso("Nenhum motivo de abertura dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
                IF USED("cursor_4c_BuscaSubClasseE")
                    USE IN cursor_4c_BuscaSubClasseE
                ENDIF
            ELSE
                IF RECCOUNT("cursor_4c_BuscaSubClasseE") = 1
                    SELECT cursor_4c_BuscaSubClasseE
                    loc_oAbaOper.txt_4c_SubClassE.Value = ALLTRIM(cursor_4c_BuscaSubClasseE.cSubClas)
                    USE IN cursor_4c_BuscaSubClasseE
                ELSE
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                    IF VARTYPE(loc_oBusca) = "O"
                        loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasseE"
                        loc_oBusca.this_cTitulo        = "Motivo da Abertura"
                        loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
                        loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
                        loc_oBusca.Show()

                        IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasseE")
                            SELECT cursor_4c_BuscaSubClasseE
                            loc_oAbaOper.txt_4c_SubClassE.Value = ALLTRIM(cursor_4c_BuscaSubClasseE.cSubClas)
                        ENDIF

                        loc_oBusca.Release()
                    ENDIF

                    IF USED("cursor_4c_BuscaSubClasseE")
                        USE IN cursor_4c_BuscaSubClasseE
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirLookupSubClasseSaida - Select cSubClas,Texto From SigCdSCl Where
    * Codigos=<classe> And nChkPars=1 (GetSubClassS.Valid - "Parecer Final").
    * Exige classe preenchida (mesma dependencia do legado).
    *==========================================================================
    PROTECTED PROCEDURE AbrirLookupSubClasseSaida()
        LOCAL loc_oAbaDados, loc_oAbaOper, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
        loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
        loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
        loc_cClasse   = ALLTRIM(loc_oAbaDados.txt_4c_Class.Value)

        IF EMPTY(loc_cClasse)
            MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar o Parecer Final.")
        ELSE
            IF USED("cursor_4c_BuscaSubClasseS")
                USE IN cursor_4c_BuscaSubClasseS
            ENDIF

            loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
                " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
                " AND nChkPars = 1 ORDER BY cSubClas"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasseS")

            IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasseS") OR RECCOUNT("cursor_4c_BuscaSubClasseS") = 0
                MsgAviso("Nenhum parecer final dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
                IF USED("cursor_4c_BuscaSubClasseS")
                    USE IN cursor_4c_BuscaSubClasseS
                ENDIF
            ELSE
                IF RECCOUNT("cursor_4c_BuscaSubClasseS") = 1
                    SELECT cursor_4c_BuscaSubClasseS
                    loc_oAbaOper.txt_4c_SubClassS.Value = ALLTRIM(cursor_4c_BuscaSubClasseS.cSubClas)
                    USE IN cursor_4c_BuscaSubClasseS
                ELSE
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                    IF VARTYPE(loc_oBusca) = "O"
                        loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasseS"
                        loc_oBusca.this_cTitulo        = "Parecer Final"
                        loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
                        loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
                        loc_oBusca.Show()

                        IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasseS")
                            SELECT cursor_4c_BuscaSubClasseS
                            loc_oAbaOper.txt_4c_SubClassS.Value = ALLTRIM(cursor_4c_BuscaSubClasseS.cSubClas)
                        ENDIF

                        loc_oBusca.Release()
                    ENDIF

                    IF USED("cursor_4c_BuscaSubClasseS")
                        USE IN cursor_4c_BuscaSubClasseS
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirLookupOperacao - Select Dopes From SigCdSOp Where Codigos=<coddep>
    * (GetDopes.Valid). Exige departamento preenchido (mesma dependencia do
    * legado - "Departamento invalido!!!").
    *==========================================================================
    PROTECTED PROCEDURE AbrirLookupOperacao()
        LOCAL loc_oAbaDados, loc_oAbaOper, loc_cCodDep, loc_cSQL, loc_nResultado, loc_oBusca
        loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
        loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
        loc_cCodDep   = ALLTRIM(loc_oAbaDados.txt_4c_CodDep.Value)

        IF EMPTY(loc_cCodDep)
            MsgAviso("Departamento inv" + CHR(225) + "lido !!!")
        ELSE
            IF USED("cursor_4c_BuscaOperacao")
                USE IN cursor_4c_BuscaOperacao
            ENDIF

            loc_cSQL = "SELECT Dopes FROM SigCdSOp" + ;
                " WHERE Codigos = " + EscaparSQL(loc_cCodDep) + ;
                " ORDER BY Dopes"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaOperacao")

            IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaOperacao") OR RECCOUNT("cursor_4c_BuscaOperacao") = 0
                MsgAviso("Nenhuma opera" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel para este departamento.")
                IF USED("cursor_4c_BuscaOperacao")
                    USE IN cursor_4c_BuscaOperacao
                ENDIF
            ELSE
                IF RECCOUNT("cursor_4c_BuscaOperacao") = 1
                    SELECT cursor_4c_BuscaOperacao
                    loc_oAbaOper.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
                    USE IN cursor_4c_BuscaOperacao
                ELSE
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                    IF VARTYPE(loc_oBusca) = "O"
                        loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaOperacao"
                        loc_oBusca.this_cTitulo        = "Opera" + CHR(231) + CHR(227) + "o"
                        loc_oBusca.mAddColuna("Dopes", "", "C" + CHR(243) + "digo")
                        loc_oBusca.Show()

                        IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOperacao")
                            SELECT cursor_4c_BuscaOperacao
                            loc_oAbaOper.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
                        ENDIF

                        loc_oBusca.Release()
                    ENDIF

                    IF USED("cursor_4c_BuscaOperacao")
                        USE IN cursor_4c_BuscaOperacao
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirLookupNumeroTransacao - Select a.Emps,a.Dopes,a.Numes,a.Datas,
    * a.Notas,b.Series,b.nFis,b.Emis From SigMvCab a Left Join SigMvNfi b On
    * a.EmpDopNums=b.EmpDopNums Where a.Emps=<emp> And a.Dopes=<operacao> And
    * (a.ContaOs=<conta> Or a.Contads=<conta>), com os filtros adicionais de
    * ChkSubn/ChkPagos conforme nOPtBxas/nOPtPagos de SigCdSOp (GetNumes.Valid
    * - regra #17: transcrever a formula/condicoes do legado literalmente).
    * Preenche Numes + os 3 campos so-leitura (Serie/Nota/Data).
    *==========================================================================
    PROTECTED PROCEDURE AbrirLookupNumeroTransacao()
        LOCAL loc_oAbaDados, loc_oAbaOper, loc_cCodDep, loc_cDopes, loc_cEmp, loc_cConta
        LOCAL loc_cSQL, loc_nResultado, loc_oBusca, loc_cFiltroBxa, loc_cFiltroPag
        loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
        loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
        loc_cCodDep   = ALLTRIM(loc_oAbaDados.txt_4c_CodDep.Value)
        loc_cDopes    = ALLTRIM(loc_oAbaOper.txt_4c_Dopes.Value)
        loc_cEmp      = ALLTRIM(loc_oAbaDados.txt_4c_Emp.Value)
        loc_cConta    = ALLTRIM(loc_oAbaDados.txt_4c_CodCli.Value)

        IF EMPTY(loc_cCodDep)
            MsgAviso("Departamento inv" + CHR(225) + "lido !!!")
        ELSE
            IF EMPTY(loc_cDopes)
                MsgAviso("Opera" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida !!!")
            ELSE
                IF EMPTY(loc_cEmp)
                    MsgAviso("Empresa inv" + CHR(225) + "lida !!!")
                ELSE
                    IF USED("cursor_4c_BuscaSOpNum")
                        USE IN cursor_4c_BuscaSOpNum
                    ENDIF

                    loc_cSQL = "SELECT * FROM SigCdSOp WHERE Codigos = " + EscaparSQL(loc_cCodDep) + ;
                        " AND Dopes = " + EscaparSQL(loc_cDopes)
                    SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSOpNum")

                    IF !USED("cursor_4c_BuscaSOpNum") OR RECCOUNT("cursor_4c_BuscaSOpNum") = 0
                        MsgAviso("Opera" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida !!!")
                        IF USED("cursor_4c_BuscaSOpNum")
                            USE IN cursor_4c_BuscaSOpNum
                        ENDIF
                    ELSE
                        loc_cFiltroBxa = ""
                        DO CASE
                            CASE cursor_4c_BuscaSOpNum.nOPtBxas = 1
                                loc_cFiltroBxa = " AND a.ChkSubn = 1"
                            CASE cursor_4c_BuscaSOpNum.nOPtBxas = 2
                                loc_cFiltroBxa = " AND a.ChkSubn = 0"
                        ENDCASE

                        loc_cFiltroPag = ""
                        DO CASE
                            CASE cursor_4c_BuscaSOpNum.nOPtPagos = 1
                                loc_cFiltroPag = " AND a.ChkPagos = 1"
                            CASE cursor_4c_BuscaSOpNum.nOPtPagos = 2
                                loc_cFiltroPag = " AND a.ChkPagos = 0"
                        ENDCASE

                        USE IN cursor_4c_BuscaSOpNum

                        IF USED("cursor_4c_BuscaNumes")
                            USE IN cursor_4c_BuscaNumes
                        ENDIF

                        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Datas, a.Notas, b.Series, b.nFis, b.Emis" + ;
                            " FROM SigMvCab a LEFT JOIN SigMvNfi b ON a.EmpDopNums = b.EmpDopNums" + ;
                            " WHERE a.Emps = " + EscaparSQL(loc_cEmp) + ;
                            " AND a.Dopes = " + EscaparSQL(loc_cDopes) + ;
                            " AND (a.ContaOs = " + EscaparSQL(loc_cConta) + ;
                            " OR a.Contads = " + EscaparSQL(loc_cConta) + ")" + ;
                            loc_cFiltroBxa + loc_cFiltroPag + ;
                            " ORDER BY a.Numes"
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaNumes")

                        IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaNumes") OR RECCOUNT("cursor_4c_BuscaNumes") = 0
                            MsgAviso("Nenhuma transa" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel.")
                            IF USED("cursor_4c_BuscaNumes")
                                USE IN cursor_4c_BuscaNumes
                            ENDIF
                        ELSE
                            IF RECCOUNT("cursor_4c_BuscaNumes") = 1
                                SELECT cursor_4c_BuscaNumes
                                loc_oAbaOper.txt_4c_Numes.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Numes, ""))
                                loc_oAbaOper.txt_4c_Nota.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.nFis,  ""))
                                loc_oAbaOper.txt_4c_Serie.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Series, ""))
                                loc_oAbaOper.txt_4c_Data.Value  = IIF(ISNULL(cursor_4c_BuscaNumes.Emis), "", DTOC(cursor_4c_BuscaNumes.Emis))
                                USE IN cursor_4c_BuscaNumes
                            ELSE
                                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                                IF VARTYPE(loc_oBusca) = "O"
                                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaNumes"
                                    loc_oBusca.this_cTitulo        = "Transa" + CHR(231) + CHR(245) + "es"
                                    loc_oBusca.mAddColuna("Numes", "", "C" + CHR(243) + "digo")
                                    loc_oBusca.mAddColuna("Datas", "", "Data")
                                    loc_oBusca.mAddColuna("Notas", "", "Docto")
                                    loc_oBusca.Show()

                                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaNumes")
                                        SELECT cursor_4c_BuscaNumes
                                        loc_oAbaOper.txt_4c_Numes.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Numes, ""))
                                        loc_oAbaOper.txt_4c_Nota.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.nFis,  ""))
                                        loc_oAbaOper.txt_4c_Serie.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Series, ""))
                                        loc_oAbaOper.txt_4c_Data.Value  = IIF(ISNULL(cursor_4c_BuscaNumes.Emis), "", DTOC(cursor_4c_BuscaNumes.Emis))
                                    ENDIF

                                    loc_oBusca.Release()
                                ENDIF

                                IF USED("cursor_4c_BuscaNumes")
                                    USE IN cursor_4c_BuscaNumes
                                ENDIF
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * Validar<Campo> - handlers de LostFocus (regra #47) para cada campo com
    * lookup da aba Dados. Guarda this_lEmLookup evita reentrancia quando o
    * picker modal rouba e devolve o foco (regra #37/#47).
    *==========================================================================
    PROCEDURE ValidarCodCli()
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_CodCli.Value)
        IF loc_cValor == THIS.this_cUltimoValidarCodCliValidado
            RETURN
        ENDIF
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirBuscaCliente(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_CodCli, "Iclis")
            THIS.this_lEmLookup = .F.
        ENDIF
        THIS.this_cUltimoValidarCodCliValidado = loc_cValor
    ENDPROC

    PROCEDURE ValidarNomCli()
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_NomCli.Value)
        IF loc_cValor == THIS.this_cUltimoValidarNomCliValidado
            RETURN
        ENDIF
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirBuscaCliente(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_NomCli, "Rclis")
            THIS.this_lEmLookup = .F.
        ENDIF
        THIS.this_cUltimoValidarNomCliValidado = loc_cValor
    ENDPROC

    PROCEDURE ValidarCpfCliente()
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_Cpf.Value)
        IF loc_cValor == THIS.this_cUltimoValidarCpfClienteValidado
            RETURN
        ENDIF
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirBuscaCliente(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_Cpf, "Cpfs")
            THIS.this_lEmLookup = .F.
        ENDIF
        THIS.this_cUltimoValidarCpfClienteValidado = loc_cValor
    ENDPROC

    PROCEDURE ValidarClass()
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_Class.Value)
        IF loc_cValor == THIS.this_cUltimoValidarClassValidado
            RETURN
        ENDIF
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirLookupClasse()
            THIS.this_lEmLookup = .F.
        ENDIF
        THIS.this_cUltimoValidarClassValidado = loc_cValor
    ENDPROC

    PROCEDURE ValidarSubClass()
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_SubClass.Value)
        IF loc_cValor == THIS.this_cUltimoValidarSubClassValidado
            RETURN
        ENDIF
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirLookupSubClasse()
            THIS.this_lEmLookup = .F.
        ENDIF
        THIS.this_cUltimoValidarSubClassValidado = loc_cValor
    ENDPROC

    PROCEDURE ValidarCodDep()
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_CodDep.Value)
        IF loc_cValor == THIS.this_cUltimoValidarCodDepValidado
            RETURN
        ENDIF
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirLookupDepartamento()
            THIS.this_lEmLookup = .F.
        ENDIF
        THIS.this_cUltimoValidarCodDepValidado = loc_cValor
    ENDPROC

    PROCEDURE ValidarDesDep()
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_DesDep.Value)
        IF loc_cValor == THIS.this_cUltimoValidarDesDepValidado
            RETURN
        ENDIF
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirLookupDepartamento()
            THIS.this_lEmLookup = .F.
        ENDIF
        THIS.this_cUltimoValidarDesDepValidado = loc_cValor
    ENDPROC

    PROCEDURE ValidarPubl()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_Publ, "SigCdFpb", "Cods", ;
                "Cods", "Descs", "Forma de Publicidade", loc_oAba.txt_4c_Publ, loc_oAba.txt_4c_DPubl)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarDPubl()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DPubl, "SigCdFpb", "Descs", ;
                "Cods", "Descs", "Forma de Publicidade", loc_oAba.txt_4c_Publ, loc_oAba.txt_4c_DPubl)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarMotivos()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c__Motivos, "SigCdMtv", "Cods", ;
                "Cods", "Descs", "Motivo", loc_oAba.txt_4c__Motivos, .NULL.)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarDepEnv()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DepEnv, "SigCdDpt", "Codigos", ;
                "Codigos", "Descricaos", "Departamento de Envio", loc_oAba.txt_4c_DepEnv, loc_oAba.txt_4c_DDepEnv)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarDDepEnv()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DDepEnv, "SigCdDpt", "Descricaos", ;
                "Codigos", "Descricaos", "Departamento de Envio", loc_oAba.txt_4c_DepEnv, loc_oAba.txt_4c_DDepEnv)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarRespEnv()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_RespEnv, "SigCdUsu", "Usuarios", ;
                "Usuarios", "ncomps", "Respons" + CHR(225) + "vel pelo Envio", loc_oAba.txt_4c_RespEnv, loc_oAba.txt_4c_DRespEnv)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarDRespEnv()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DRespEnv, "SigCdUsu", "ncomps", ;
                "Usuarios", "ncomps", "Respons" + CHR(225) + "vel pelo Envio", loc_oAba.txt_4c_RespEnv, loc_oAba.txt_4c_DRespEnv)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarCodVen()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodVen, "SigCdCli", "Iclis", ;
                "Iclis", "Rclis", "Vendedor", loc_oAba.txt_4c_CodVen, loc_oAba.txt_4c_NomVen)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarNomVen()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_NomVen, "SigCdCli", "Rclis", ;
                "Iclis", "Rclis", "Vendedor", loc_oAba.txt_4c_CodVen, loc_oAba.txt_4c_NomVen)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarCodGer()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodGer, "SigCdCli", "Iclis", ;
                "Iclis", "Rclis", "Respons" + CHR(225) + "vel", loc_oAba.txt_4c_CodGer, loc_oAba.txt_4c_NomGer)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarNomGer()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_NomGer, "SigCdCli", "Rclis", ;
                "Iclis", "Rclis", "Respons" + CHR(225) + "vel", loc_oAba.txt_4c_CodGer, loc_oAba.txt_4c_NomGer)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarCodProd()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodProd, "SigCdPro", "CPros", ;
                "CPros", "DPros", "Produto", loc_oAba.txt_4c_CodProd, loc_oAba.txt_4c_DesProd)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarDesProd()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DesProd, "SigCdPro", "DPros", ;
                "CPros", "DPros", "Produto", loc_oAba.txt_4c_CodProd, loc_oAba.txt_4c_DesProd)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarCodCol()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodCol, "SigCdCol", "colecoes", ;
                "colecoes", "descs", "Grupo de Venda", loc_oAba.txt_4c_CodCol, loc_oAba.txt_4c_DesCol)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarDesCol()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DesCol, "SigCdCol", "descs", ;
                "colecoes", "descs", "Grupo de Venda", loc_oAba.txt_4c_CodCol, loc_oAba.txt_4c_DesCol)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarEmp()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_Emp, "SigCdEmp", "Cemps", ;
                "Cemps", "Razas", "Sele" + CHR(231) + CHR(227) + "o de Empresa", loc_oAba.txt_4c_Emp, loc_oAba.txt_4c_Demp)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROCEDURE ValidarDemp()
        LOCAL loc_oAba
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            THIS.ExecutarLookupSimples(loc_oAba.txt_4c_Demp, "SigCdEmp", "Razas", ;
                "Cemps", "Razas", "Sele" + CHR(231) + CHR(227) + "o de Empresa", loc_oAba.txt_4c_Emp, loc_oAba.txt_4c_Demp)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    *==========================================================================
    * Validar<Campo> - handlers de LostFocus (regra #47) da aba Operacao
    * (pgf_4c_1.Page3 - PageOper do legado)
    *==========================================================================
    PROCEDURE ValidarSubClassE()
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3.txt_4c_SubClassE.Value)
        IF loc_cValor == THIS.this_cUltimoValidarSubClassEValidado
            RETURN
        ENDIF
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirLookupSubClasseEntrada()
            THIS.this_lEmLookup = .F.
        ENDIF
        THIS.this_cUltimoValidarSubClassEValidado = loc_cValor
    ENDPROC

    PROCEDURE ValidarSubClassS()
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3.txt_4c_SubClassS.Value)
        IF loc_cValor == THIS.this_cUltimoValidarSubClassSValidado
            RETURN
        ENDIF
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirLookupSubClasseSaida()
            THIS.this_lEmLookup = .F.
        ENDIF
        THIS.this_cUltimoValidarSubClassSValidado = loc_cValor
    ENDPROC

    PROCEDURE ValidarDopes()
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3.txt_4c_Dopes.Value)
        IF loc_cValor == THIS.this_cUltimoValidarDopesValidado
            RETURN
        ENDIF
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirLookupOperacao()
            THIS.this_lEmLookup = .F.
        ENDIF
        THIS.this_cUltimoValidarDopesValidado = loc_cValor
    ENDPROC

    PROCEDURE ValidarNumes()
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(TRANSFORM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3.txt_4c_Numes.Value))
        IF loc_cValor == THIS.this_cUltimoValidarNumesValidado
            RETURN
        ENDIF
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirLookupNumeroTransacao()
            THIS.this_lEmLookup = .F.
        ENDIF
        THIS.this_cUltimoValidarNumesValidado = loc_cValor
    ENDPROC

    *==========================================================================
    * BtnSubnivelClick - Abre o Acompanhamento Operacional (FormSIGMVMVT)
    * para a transacao da linha selecionada na grade da aba Gerada (legado:
    * cmdSubnivel.btnSubNivel.Click -> Do Form SigMvMvt With .f.,
    * crTmpSacLg.Emps, crTmpSacLg.Dopes, crTmpSacLg.Numes - nao-modal).
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *==========================================================================
    PROCEDURE BtnSubnivelClick()
        LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_oForm

        IF USED("cursor_4c_Gerada") AND !EOF("cursor_4c_Gerada")
            SELECT cursor_4c_Gerada
            loc_cEmps  = ALLTRIM(cursor_4c_Gerada.Emps)
            loc_cDopes = ALLTRIM(cursor_4c_Gerada.Dopes)
            loc_nNumes = cursor_4c_Gerada.Numes

            TRY
                loc_oForm = CREATEOBJECT("FormSIGMVMVT", .F., loc_cEmps, loc_cDopes, loc_nNumes)
                IF VARTYPE(loc_oForm) = "O"
                    loc_oForm.Show()
                ENDIF
            CATCH TO loException
                MostrarErro("Erro ao abrir o Acompanhamento Operacional:" + CHR(13) + ;
                    loException.Message, "Formsigatsac.BtnSubnivelClick")
            ENDTRY
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnIncluirClick - Prepara BO/Form para INCLUSAO e vai para a Page2
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *==========================================================================
    PROCEDURE BtnIncluirClick()
        THIS.this_oBusinessObject.NovoRegistro()
        THIS.LimparCampos()
        THIS.this_cModoAtual = "INCLUIR"
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)
    ENDPROC

    *==========================================================================
    * BtnVisualizarClick - Carrega o atendimento selecionado na grade em
    * modo somente leitura (coluna Numos de cursor_4c_Dados eh a chave)
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *==========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_nNumos
        loc_nNumos = 0

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_nNumos = cursor_4c_Dados.Numos
        ENDIF

        IF loc_nNumos = 0
            MsgAviso("Selecione um atendimento para visualizar.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
                THIS.this_cModoAtual = "VISUALIZAR"
                THIS.BOParaForm()
                THIS.HabilitarCampos(.F.)
                THIS.AjustarBotoesPorModo()
                THIS.AlternarPagina(2)
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnAlterarClick - Carrega o atendimento selecionado na grade para
    * edicao (coluna Numos de cursor_4c_Dados eh a chave)
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *==========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_nNumos
        loc_nNumos = 0

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_nNumos = cursor_4c_Dados.Numos
        ENDIF

        IF loc_nNumos = 0
            MsgAviso("Selecione um atendimento para alterar.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
                THIS.this_oBusinessObject.EditarRegistro()
                THIS.this_cModoAtual = "ALTERAR"
                THIS.BOParaForm()
                THIS.HabilitarCampos(.T.)
                THIS.AjustarBotoesPorModo()
                THIS.AlternarPagina(2)
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnExcluirClick - Exclui o atendimento selecionado na grade, com
    * confirmacao previa (coluna Numos de cursor_4c_Dados eh a chave)
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *==========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_nNumos
        loc_nNumos = 0

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_nNumos = cursor_4c_Dados.Numos
        ENDIF

        IF loc_nNumos = 0
            MsgAviso("Selecione um atendimento para excluir.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do atendimento [" + ;
                        TRANSFORM(loc_nNumos) + "]?", "Confirmar Exclus" + CHR(227) + "o")
                    IF THIS.this_oBusinessObject.Excluir()
                        MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
                        THIS.CarregarLista()
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnBuscarClick - Entra em modo BUSCAR (busca por exemplo - legado:
    * msv_procurar, acionado pelo botao "Procurar" com pcEscolha='PROCURAR').
    * SO os campos getOS/getCodCli (plprocurar=.T. no dump) ficam editaveis
    * (ver HabilitarCampos); quem executa a procura eh o Confirmar
    * (BtnSalvarClick -> ExecutarBuscaPorExemplo).
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *==========================================================================
    PROCEDURE BtnBuscarClick()
        THIS.this_oBusinessObject.NovoRegistro()

        *-- Modo ANTES de LimparCampos/HabilitarCampos - ver comentario
        *-- acima sobre os dois campos plprocurar
        THIS.this_cModoAtual = "BUSCAR"

        THIS.LimparCampos()
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)

        MsgInfo("Informe o n" + CHR(250) + "mero do atendimento ou o c" + CHR(243) + ;
            "digo do cliente e clique em Confirmar para procurar.", ;
            "Procurar Atendimento")
    ENDPROC

    *==========================================================================
    * ExecutarBuscaPorExemplo - Procura o atendimento pelo numero (getOS) ou,
    * na ausencia deste, pelo codigo do cliente (getCodCli) - legado:
    * msv_procurar faz Seek por NumOs e, se vazio, por CodClis. Achado,
    * carrega o registro em modo ALTERAR (permite edicao, como o legado
    * faz ao reposicionar o cursor no registro encontrado).
    *==========================================================================
    PROTECTED PROCEDURE ExecutarBuscaPorExemplo()
        LOCAL loc_oAba, loc_nNumos, loc_cCodCli, loc_cSQL, loc_nResultado

        TRY
            loc_oAba    = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
            loc_nNumos  = loc_oAba.txt_4c_OS.Value
            loc_cCodCli = ALLTRIM(loc_oAba.txt_4c_CodCli.Value)

            IF (VARTYPE(loc_nNumos) != "N" OR loc_nNumos = 0) AND !EMPTY(loc_cCodCli)
                IF USED("cursor_4c_BuscaOS")
                    USE IN cursor_4c_BuscaOS
                ENDIF

                loc_cSQL = "SELECT TOP 1 Numos FROM SigCdSos" + ;
                    " WHERE CodClis = " + EscaparSQL(loc_cCodCli) + ;
                    " ORDER BY Numos DESC"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaOS")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaOS") AND RECCOUNT("cursor_4c_BuscaOS") > 0
                    loc_nNumos = cursor_4c_BuscaOS.Numos
                ELSE
                    loc_nNumos = 0
                ENDIF

                IF USED("cursor_4c_BuscaOS")
                    USE IN cursor_4c_BuscaOS
                ENDIF
            ENDIF

            IF VARTYPE(loc_nNumos) != "N" OR loc_nNumos = 0
                MsgAviso("Informe o n" + CHR(250) + "mero do atendimento ou o c" + CHR(243) + ;
                    "digo do cliente para procurar.")
            ELSE
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
                    THIS.this_oBusinessObject.EditarRegistro()
                    THIS.this_cModoAtual = "ALTERAR"
                    THIS.BOParaForm()
                    THIS.HabilitarCampos(.T.)
                    THIS.AjustarBotoesPorModo()
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao procurar o atendimento:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "Formsigatsac.ExecutarBuscaPorExemplo")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnSalvarClick - Confirmar. Em modo BUSCAR executa a procura por
    * exemplo; em INCLUIR/ALTERAR valida os campos obrigatorios do legado
    * (Salva.Click: getCodCli e getClass - regra #17, transcrito literal)
    * e grava via FormParaBO()/Salvar(). Falha ja reportada pelo
    * BusinessBase (regra #20) - so completamos quando nao reportou.
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *==========================================================================
    PROCEDURE BtnSalvarClick()
        IF THIS.this_cModoAtual == "BUSCAR"
            THIS.ExecutarBuscaPorExemplo()
        ELSE
            IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
                MsgAviso("Nada a confirmar neste modo.")
            ELSE
                IF THIS.FormParaBO()
                    IF THIS.this_oBusinessObject.Salvar()
                        MsgInfo("Atendimento salvo com sucesso!")
                        THIS.AlternarPagina(1)
                    ELSE
                        IF !THIS.this_oBusinessObject.this_lErroExibido
                            MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + ;
                                "vel gravar o atendimento.", "Confirmar")
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnCancelarClick - Volta para a Lista sem gravar (AlternarPagina(1)
    * ja reposiciona this_cModoAtual = "LISTA" e recarrega a grade)
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *==========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.AlternarPagina(1)
    ENDPROC

    *==========================================================================
    * BtnEncerrarClick - Fecha o formulario (botao Encerrar da Lista)
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *==========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * FormParaBO - Transfere os campos da aba Dados (Page2.pgf_4c_1.Page1)
    * para o BO, antes de Salvar(). Valida CodCli e Class (legado:
    * Pagina.Dados.Grupo_Salva.Salva.Click, primeiras duas checagens -
    * regra #17, transcrito literal; as demais checagens dependem das
    * abas Solucoes/Operacao, nao migradas nesta fase).
    *==========================================================================
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oAba, loc_cPrior, loc_lResultado
        loc_lResultado = .F.
        loc_oAba       = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1

        IF EMPTY(ALLTRIM(loc_oAba.txt_4c_CodCli.Value))
            MsgAviso("C" + CHR(243) + "digo do Cliente Inv" + CHR(225) + "lido !!")
            loc_oAba.txt_4c_CodCli.SetFocus()
        ELSE
            IF EMPTY(ALLTRIM(loc_oAba.txt_4c_Class.Value))
                MsgAviso("A Classifica" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida !!")
                loc_oAba.txt_4c_Class.SetFocus()
            ELSE
                WITH THIS.this_oBusinessObject
                    .this_cCodClis   = ALLTRIM(loc_oAba.txt_4c_CodCli.Value)
                    .this_cClass     = ALLTRIM(loc_oAba.txt_4c_Class.Value)
                    .this_nPrazocls  = loc_oAba.txt_4c_Prazos.Value
                    .this_cObss      = ALLTRIM(loc_oAba.obj_4c_MemObs.Value)
                    .this_cSubClass  = ALLTRIM(loc_oAba.txt_4c_SubClass.Value)
                    .this_dDtAberts  = ConverterParaData(loc_oAba.txt_4c_DtAbert.Value)
                    .this_cHrAberts  = ALLTRIM(loc_oAba.txt_4c_HrAbert.Value)
                    .this_cAtends    = ALLTRIM(loc_oAba.txt_4c_Atend.Value)
                    .this_cPubls     = ALLTRIM(loc_oAba.txt_4c_Publ.Value)
                    .this_cMotivos   = ALLTRIM(loc_oAba.txt_4c__Motivos.Value)
                    .this_cDepEnv    = ALLTRIM(loc_oAba.txt_4c_DepEnv.Value)
                    .this_cRespEnv   = ALLTRIM(loc_oAba.txt_4c_RespEnv.Value)
                    .this_cCodDeps   = ALLTRIM(loc_oAba.txt_4c_CodDep.Value)
                    .this_cCodGers   = ALLTRIM(loc_oAba.txt_4c_CodGer.Value)
                    .this_cCodVens   = ALLTRIM(loc_oAba.txt_4c_CodVen.Value)
                    .this_nNQtdes    = loc_oAba.txt_4c_Qtdes.Value
                    .this_cCPros     = ALLTRIM(loc_oAba.txt_4c_CodProd.Value)
                    .this_cColecoes  = ALLTRIM(loc_oAba.txt_4c_CodCol.Value)
                    .this_cEmps      = ALLTRIM(loc_oAba.txt_4c_Emp.Value)
                    .this_cAtdEncs   = ALLTRIM(loc_oAba.txt_4c_AtdEnc.Value)
                    .this_dDtEncs    = ConverterParaData(loc_oAba.txt_4c_DtEnc.Value)
                    .this_cHrEncs    = ALLTRIM(loc_oAba.txt_4c_HrEnc.Value)

                    IF THIS.this_cModoAtual == "INCLUIR"
                        .this_nNumos = loc_oAba.txt_4c_OS.Value
                    ENDIF

                    *-- Prioridade: combo exibe o texto, BO guarda "1"/"2"/"3"
                    loc_cPrior = ALLTRIM(loc_oAba.cbo_4c_Prioridade.Value)
                    DO CASE
                        CASE loc_cPrior == "1 - Baixa"
                            .this_cPriors = "1"
                        CASE loc_cPrior == "2 - M" + CHR(233) + "dia"
                            .this_cPriors = "2"
                        CASE loc_cPrior == "3 - Alta"
                            .this_cPriors = "3"
                        OTHERWISE
                            .this_cPriors = ""
                    ENDCASE
                ENDWITH

                loc_lResultado = .T.
            ENDIF
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * BOParaForm - Transfere dados do BO para a aba Dados (Page2.pgf_4c_1.
    * Page1) apos CarregarPorCodigo. Campos que SigCdSos nao guarda (nome/
    * cpf/telefone do cliente, descricoes de depto/produto/etc.) sao
    * re-obtidos aqui por JOIN, pois vem de outras tabelas (regra PILAR 2:
    * SigCdSos so tem o codigo).
    *==========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oAba, loc_cPrior
        loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1

        loc_oAba.txt_4c_OS.Value        = THIS.this_oBusinessObject.this_nNumos
        loc_oAba.txt_4c_CodCli.Value    = THIS.this_oBusinessObject.this_cCodClis
        loc_oAba.txt_4c_Class.Value     = THIS.this_oBusinessObject.this_cClass
        loc_oAba.txt_4c_Prazos.Value    = THIS.this_oBusinessObject.this_nPrazocls
        loc_oAba.obj_4c_MemObs.Value    = THIS.this_oBusinessObject.this_cObss
        loc_oAba.txt_4c_SubClass.Value  = THIS.this_oBusinessObject.this_cSubClass
        loc_oAba.txt_4c_DtAbert.Value   = ConverterParaData(THIS.this_oBusinessObject.this_dDtAberts)
        loc_oAba.txt_4c_HrAbert.Value   = THIS.this_oBusinessObject.this_cHrAberts
        loc_oAba.txt_4c_Atend.Value     = THIS.this_oBusinessObject.this_cAtends
        loc_oAba.txt_4c_Publ.Value      = THIS.this_oBusinessObject.this_cPubls
        loc_oAba.txt_4c__Motivos.Value  = THIS.this_oBusinessObject.this_cMotivos
        loc_oAba.txt_4c_DepEnv.Value    = THIS.this_oBusinessObject.this_cDepEnv
        loc_oAba.txt_4c_RespEnv.Value   = THIS.this_oBusinessObject.this_cRespEnv
        loc_oAba.txt_4c_CodDep.Value    = THIS.this_oBusinessObject.this_cCodDeps
        loc_oAba.txt_4c_CodGer.Value    = THIS.this_oBusinessObject.this_cCodGers
        loc_oAba.txt_4c_CodVen.Value    = THIS.this_oBusinessObject.this_cCodVens
        loc_oAba.txt_4c_Qtdes.Value     = THIS.this_oBusinessObject.this_nNQtdes
        loc_oAba.txt_4c_CodProd.Value   = THIS.this_oBusinessObject.this_cCPros
        loc_oAba.txt_4c_CodCol.Value    = THIS.this_oBusinessObject.this_cColecoes
        loc_oAba.txt_4c_Emp.Value       = THIS.this_oBusinessObject.this_cEmps
        loc_oAba.txt_4c_AtdEnc.Value    = THIS.this_oBusinessObject.this_cAtdEncs
        loc_oAba.txt_4c_DtEnc.Value     = ConverterParaData(THIS.this_oBusinessObject.this_dDtEncs)
        loc_oAba.txt_4c_HrEnc.Value     = THIS.this_oBusinessObject.this_cHrEncs

        *-- Prioridade: BO guarda "1"/"2"/"3" em this_cPriors; o combo exibe
        *-- o texto completo (RowSourceType=1) - casar pelo 1o caractere
        loc_cPrior = ALLTRIM(THIS.this_oBusinessObject.this_cPriors)
        DO CASE
            CASE LEFT(loc_cPrior, 1) = "1"
                loc_oAba.cbo_4c_Prioridade.Value = "1 - Baixa"
            CASE LEFT(loc_cPrior, 1) = "2"
                loc_oAba.cbo_4c_Prioridade.Value = "2 - M" + CHR(233) + "dia"
            CASE LEFT(loc_cPrior, 1) = "3"
                loc_oAba.cbo_4c_Prioridade.Value = "3 - Alta"
            OTHERWISE
                loc_oAba.cbo_4c_Prioridade.Value = ""
        ENDCASE

        *-- Campos de descricao: SigCdSos so guarda o codigo - recarregar
        *-- a descricao via JOIN com a tabela de origem
        THIS.CarregarDescricaoCliente(loc_oAba.txt_4c_CodCli.Value)

        loc_oAba.txt_4c_DPubl.Value    = THIS.ObterDescricaoPorCodigo("SigCdFpb", "Cods", loc_oAba.txt_4c_Publ.Value, "Descs")
        loc_oAba.txt_4c_DDepEnv.Value  = THIS.ObterDescricaoPorCodigo("SigCdDpt", "Codigos", loc_oAba.txt_4c_DepEnv.Value, "Descricaos")
        loc_oAba.txt_4c_DRespEnv.Value = THIS.ObterDescricaoPorCodigo("SigCdUsu", "Usuarios", loc_oAba.txt_4c_RespEnv.Value, "ncomps")
        loc_oAba.txt_4c_DesDep.Value   = THIS.ObterDescricaoPorCodigo("SigCdDpt", "Codigos", loc_oAba.txt_4c_CodDep.Value, "Descricaos")
        loc_oAba.txt_4c_NomGer.Value   = THIS.ObterDescricaoPorCodigo("SigCdCli", "Iclis", loc_oAba.txt_4c_CodGer.Value, "Rclis")
        loc_oAba.txt_4c_NomVen.Value   = THIS.ObterDescricaoPorCodigo("SigCdCli", "Iclis", loc_oAba.txt_4c_CodVen.Value, "Rclis")
        loc_oAba.txt_4c_DesProd.Value  = THIS.ObterDescricaoPorCodigo("SigCdPro", "CPros", loc_oAba.txt_4c_CodProd.Value, "DPros")
        loc_oAba.txt_4c_DesCol.Value   = THIS.ObterDescricaoPorCodigo("SigCdCol", "colecoes", loc_oAba.txt_4c_CodCol.Value, "descs")
        loc_oAba.txt_4c_Demp.Value     = THIS.ObterDescricaoPorCodigo("SigCdEmp", "Cemps", loc_oAba.txt_4c_Emp.Value, "Razas")

        *-- Aba Gerada (legado: PgGerada.Activate) - depende do numero do
        *-- atendimento ja atribuido acima
        THIS.CarregarGradeGerada()
    ENDPROC

    *==========================================================================
    * CarregarDescricaoCliente - Preenche Nome/Cpf/Ddd/Tel1/Tel2 do cliente
    * a partir do codigo (SigCdCli). Esses campos nao existem em SigCdSos.
    *==========================================================================
    PROTECTED PROCEDURE CarregarDescricaoCliente(par_cCodigo)
        LOCAL loc_oAba, loc_cSQL, loc_nResultado
        loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1

        loc_oAba.txt_4c_NomCli.Value = ""
        loc_oAba.txt_4c_Cpf.Value    = ""
        loc_oAba.txt_4c_Ddd.Value    = ""
        loc_oAba.txt_4c_Tel1.Value   = ""
        loc_oAba.txt_4c_Tel2.Value   = ""

        TRY
            IF !EMPTY(ALLTRIM(par_cCodigo))
                IF USED("cursor_4c_DescCliente")
                    USE IN cursor_4c_DescCliente
                ENDIF

                loc_cSQL = "SELECT Rclis, Cpfs, Ddds, Tel1s, Tel2s FROM SigCdCli" + ;
                    " WHERE Iclis = " + EscaparSQL(ALLTRIM(par_cCodigo))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescCliente")

                IF loc_nResultado >= 0 AND USED("cursor_4c_DescCliente") AND RECCOUNT("cursor_4c_DescCliente") > 0
                    SELECT cursor_4c_DescCliente
                    loc_oAba.txt_4c_NomCli.Value = ALLTRIM(TratarNulo(Rclis, ""))
                    loc_oAba.txt_4c_Cpf.Value    = ALLTRIM(TratarNulo(Cpfs,  ""))
                    loc_oAba.txt_4c_Ddd.Value    = ALLTRIM(TratarNulo(Ddds,  ""))
                    loc_oAba.txt_4c_Tel1.Value   = ALLTRIM(TratarNulo(Tel1s, ""))
                    loc_oAba.txt_4c_Tel2.Value   = ALLTRIM(TratarNulo(Tel2s, ""))
                ENDIF

                IF USED("cursor_4c_DescCliente")
                    USE IN cursor_4c_DescCliente
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar descri" + CHR(231) + CHR(227) + "o do cliente:" + CHR(13) + ;
                loException.Message, "Formsigatsac.CarregarDescricaoCliente")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ObterDescricaoPorCodigo - Helper generico para reler a descricao de um
    * campo de lookup ao carregar um registro existente (Alterar/Visualizar).
    * SigCdSos so guarda o codigo; a descricao vem de outra tabela.
    *==========================================================================
    PROTECTED PROCEDURE ObterDescricaoPorCodigo(par_cTabela, par_cCampoCod, par_cValor, par_cCampoDesc)
        LOCAL loc_cSQL, loc_nResultado, loc_cCursor, loc_cDescricao
        loc_cDescricao = ""

        TRY
            IF !EMPTY(ALLTRIM(par_cValor))
                loc_cCursor = "cursor_4c_Descricao"
                IF USED(loc_cCursor)
                    USE IN (loc_cCursor)
                ENDIF

                loc_cSQL = "SELECT " + par_cCampoDesc + " FROM " + par_cTabela + ;
                    " WHERE " + par_cCampoCod + " = " + EscaparSQL(ALLTRIM(par_cValor))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

                IF loc_nResultado >= 0 AND USED(loc_cCursor) AND RECCOUNT(loc_cCursor) > 0
                    SELECT (loc_cCursor)
                    loc_cDescricao = ALLTRIM(TratarNulo(EVALUATE(par_cCampoDesc), ""))
                ENDIF

                IF USED(loc_cCursor)
                    USE IN (loc_cCursor)
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao obter descri" + CHR(231) + CHR(227) + "o (" + par_cTabela + "):" + CHR(13) + ;
                loException.Message, "Formsigatsac.ObterDescricaoPorCodigo")
            loc_cDescricao = ""
        ENDTRY

        RETURN loc_cDescricao
    ENDPROC

    *==========================================================================
    * HabilitarCampos - Habilita/desabilita os campos editaveis da aba Dados
    * - txt_4c_OS/txt_4c_CodCli: editaveis no INCLUIR e no BUSCAR (legado:
    *   getOS/getCodCli.When = INSERIR/PROCURAR, plprocurar = .T. no dump)
    * - Ddd/Tel1/Tel2/Cpf/DtAbert/HrAbert/Atend: sempre .F. (legado: When=.F.,
    *   preenchidos so por lookup/sistema, nunca digitados)
    * - AtdEnc/DtEnc/HrEnc: sempre .F. (so alterados pelo fluxo de Encerramento)
    * - CodFor/NomFor: ja ficam .F. fixo desde ConfigurarPaginaDados
    *==========================================================================
    PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oAba, loc_lEdita, loc_lProcura, loc_lChave
        loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1

        *-- Regra: em modo BUSCAR (busca por exemplo - msv_procurar do
        *-- legado), SO os dois campos plprocurar=.T. do dump (getOS/
        *-- getCodCli) ficam editaveis; os demais permanecem desabilitados
        *-- mesmo com par_lHabilitar = .T.
        loc_lProcura = (THIS.this_cModoAtual == "BUSCAR")
        loc_lEdita   = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .F.) AND !loc_lProcura
        loc_lChave   = (loc_lEdita AND THIS.this_cModoAtual == "INCLUIR") OR loc_lProcura

        loc_oAba.txt_4c_OS.Enabled         = loc_lChave
        loc_oAba.txt_4c_CodCli.Enabled     = loc_lEdita OR loc_lProcura

        loc_oAba.txt_4c_NomCli.Enabled     = loc_lEdita
        loc_oAba.txt_4c_Cpf.Enabled        = loc_lEdita
        loc_oAba.txt_4c_Class.Enabled      = loc_lEdita
        loc_oAba.txt_4c_Prazos.Enabled     = loc_lEdita
        loc_oAba.obj_4c_MemObs.Enabled     = loc_lEdita
        loc_oAba.txt_4c_SubClass.Enabled   = loc_lEdita
        loc_oAba.txt_4c_Publ.Enabled       = loc_lEdita
        loc_oAba.txt_4c_DPubl.Enabled      = loc_lEdita
        loc_oAba.txt_4c__Motivos.Enabled   = loc_lEdita
        loc_oAba.cbo_4c_Prioridade.Enabled = loc_lEdita
        loc_oAba.txt_4c_DepEnv.Enabled     = loc_lEdita
        loc_oAba.txt_4c_DDepEnv.Enabled    = loc_lEdita
        loc_oAba.txt_4c_RespEnv.Enabled    = loc_lEdita
        loc_oAba.txt_4c_DRespEnv.Enabled   = loc_lEdita
        loc_oAba.txt_4c_CodDep.Enabled     = loc_lEdita
        loc_oAba.txt_4c_DesDep.Enabled     = loc_lEdita
        loc_oAba.txt_4c_CodGer.Enabled     = loc_lEdita
        loc_oAba.txt_4c_NomGer.Enabled     = loc_lEdita
        loc_oAba.txt_4c_CodVen.Enabled     = loc_lEdita
        loc_oAba.txt_4c_NomVen.Enabled     = loc_lEdita
        loc_oAba.txt_4c_Qtdes.Enabled      = loc_lEdita
        loc_oAba.txt_4c_CodProd.Enabled    = loc_lEdita
        loc_oAba.txt_4c_DesProd.Enabled    = loc_lEdita
        loc_oAba.txt_4c_CodCol.Enabled     = loc_lEdita
        loc_oAba.txt_4c_DesCol.Enabled     = loc_lEdita
        loc_oAba.txt_4c_Emp.Enabled        = loc_lEdita
        loc_oAba.txt_4c_Demp.Enabled       = loc_lEdita

        loc_oAba.txt_4c_Ddd.Enabled     = .F.
        loc_oAba.txt_4c_Tel1.Enabled    = .F.
        loc_oAba.txt_4c_Tel2.Enabled    = .F.
        loc_oAba.txt_4c_DtAbert.Enabled = .F.
        loc_oAba.txt_4c_HrAbert.Enabled = .F.
        loc_oAba.txt_4c_Atend.Enabled   = .F.

        loc_oAba.txt_4c_AtdEnc.Enabled = .F.
        loc_oAba.txt_4c_DtEnc.Enabled  = .F.
        loc_oAba.txt_4c_HrEnc.Enabled  = .F.
    ENDPROC

    *==========================================================================
    * LimparCampos - Limpa a aba Dados para um novo registro (Incluir).
    * DtAbert/HrAbert/Atend sao preenchidos com os valores padrao do sistema
    * (data/hora atual, usuario logado) - legado: campos nunca digitados.
    *==========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oAba
        loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1

        loc_oAba.txt_4c_OS.Value         = 0
        loc_oAba.txt_4c_CodCli.Value     = ""
        loc_oAba.txt_4c_NomCli.Value     = ""
        loc_oAba.txt_4c_Cpf.Value        = ""
        loc_oAba.txt_4c_Ddd.Value        = ""
        loc_oAba.txt_4c_Tel1.Value       = ""
        loc_oAba.txt_4c_Tel2.Value       = ""
        loc_oAba.txt_4c_Class.Value      = ""
        loc_oAba.txt_4c_Prazos.Value     = 0
        loc_oAba.obj_4c_MemObs.Value     = ""
        loc_oAba.txt_4c_SubClass.Value   = ""
        loc_oAba.txt_4c_DtAbert.Value    = DATE()
        loc_oAba.txt_4c_HrAbert.Value    = PADL(ALLTRIM(TRANSFORM(HOUR(DATETIME()))), 2, "0") + ;
            ":" + PADL(ALLTRIM(TRANSFORM(MINUTE(DATETIME()))), 2, "0")
        loc_oAba.txt_4c_Atend.Value      = IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")
        loc_oAba.txt_4c_Publ.Value       = ""
        loc_oAba.txt_4c_DPubl.Value      = ""
        loc_oAba.txt_4c__Motivos.Value   = ""
        loc_oAba.cbo_4c_Prioridade.Value = ""
        loc_oAba.txt_4c_DepEnv.Value     = ""
        loc_oAba.txt_4c_DDepEnv.Value    = ""
        loc_oAba.txt_4c_RespEnv.Value    = ""
        loc_oAba.txt_4c_DRespEnv.Value   = ""
        loc_oAba.txt_4c_CodDep.Value     = ""
        loc_oAba.txt_4c_DesDep.Value     = ""
        loc_oAba.txt_4c_CodGer.Value     = ""
        loc_oAba.txt_4c_NomGer.Value     = ""
        loc_oAba.txt_4c_CodVen.Value     = ""
        loc_oAba.txt_4c_NomVen.Value     = ""
        loc_oAba.txt_4c_Qtdes.Value      = 0
        loc_oAba.txt_4c_CodProd.Value    = ""
        loc_oAba.txt_4c_DesProd.Value    = ""
        loc_oAba.txt_4c_CodCol.Value     = ""
        loc_oAba.txt_4c_DesCol.Value     = ""
        loc_oAba.txt_4c_Emp.Value        = ""
        loc_oAba.txt_4c_Demp.Value       = ""
        loc_oAba.txt_4c_AtdEnc.Value     = ""
        loc_oAba.txt_4c_DtEnc.Value      = {}
        loc_oAba.txt_4c_HrEnc.Value      = ""

        *-- Aba Gerada: sem OS ainda, grade vazia e botao Subniveis oculto
        THIS.CarregarGradeGerada()
    ENDPROC

    *==========================================================================
    * AjustarBotoesPorModo - Ajusta o botao Confirmar da aba Dados conforme
    * o modo atual. INCLUIR/ALTERAR: habilitado | VISUALIZAR: desabilitado
    *==========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oPagina, loc_lEditando
        loc_oPagina   = THIS.pgf_4c_Paginas.Page2
        *-- BUSCAR entra aqui pois o Confirmar eh quem executa a busca
        *-- por exemplo (msv_procurar do legado) - ver ExecutarBuscaPorExemplo
        loc_lEditando = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "BUSCAR")

        IF PEMSTATUS(loc_oPagina, "cnt_4c_BotoesAcao", 5)
            IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Confirmar", 5)
                loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = loc_lEditando OR (THIS.this_cModoAtual = "EXCLUIR")
            ENDIF
            IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Cancelar", 5)
                loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled = .T.
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
    *==========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto, loc_nP

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                *-- obj_4c_CmdSubnivel nasce oculto de proposito (legado so
                *-- mostra com Eof()=.F. - ver ConfigurarPgPgGerada/
                *-- CarregarGradeGerada); nao forcar Visible aqui
                IF PEMSTATUS(loc_oObjeto, "Visible", 5) AND !INLIST(loc_oObjeto.Name, "obj_4c_CmdSubnivel")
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

    *==========================================================================
    * Destroy - Libera recursos ao fechar o formulario
    *==========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF

        IF USED("cursor_4c_DescCliente")
            USE IN cursor_4c_DescCliente
        ENDIF

        IF USED("cursor_4c_Descricao")
            USE IN cursor_4c_Descricao
        ENDIF

        IF USED("cursor_4c_Gerada")
            USE IN cursor_4c_Gerada
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
