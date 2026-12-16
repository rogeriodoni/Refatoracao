*==============================================================================
* Formemp.prg - Formulario de Cadastro de Empresas
* Migrado de: SIGCDEMP.SCX (frmcadastro)
* Estrutura especial: Page2 (Dados) contem 4 sub-containers controlados por
* opt_4c_Guia (OptionGroup como seletor visual de sub-paginas)
*==============================================================================

DEFINE CLASS Formemp AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 605
    Width       = 1000
    Caption     = "Cadastro de Empresas"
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
    this_nSubPagina      = 1

    *-- Guarda de reentrancia dos lookups abertos em LostFocus (regras #37/#47)
    this_lEmLookup       = .F.

    *-- Lancamentos Fiscais (aba Fiscal): grupo,conta,descricao de cada linha.
    *-- 5 primeiras = Debito (origem), 5 ultimas = Credito (destino), na ordem
    *-- Contabil, ICMS, IPI, PIS, COFINS.
    this_cLinhasFiscais  = "GRUPOO,CONTAO,Dcontao;GRUICMO,CONICMO,DconIcmo;GRUIPIO,CONIPIO,DconIpio;" + ;
        "GRUPISO,CONPISO,DconPiso;GRUCONO,CONCONO,DconCono;GRUPOD,CONTAD,Dcontad;GRUICMD,CONICMD,DconIcmd;" + ;
        "GRUIPID,CONIPID,Dconipid;GRUPISD,CONPISD,DconPisd;GRUCOND,CONCOND,DconCond"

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
            THIS.this_oBusinessObject = CREATEOBJECT("empBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar empBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "Formemp.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar Formemp:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "Formemp.InicializarForm")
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
    * ConfigurarPaginaLista - Configura Page1 com cabecalho, containers e saida
    * Grid e botoes CRUD adicionados na Fase 4
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado)
        *-- Original Top=1; com compensacao +29: Top=31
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

        *-- Container Botoes CRUD
        loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
        WITH loc_oPagina.cnt_4c_Botoes
            .Top         = 29
            .Left        =  542
            .Width       = 895
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Incluir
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
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")

        *-- Botao Visualizar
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
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")

        *-- Botao Alterar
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
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")

        *-- Botao Excluir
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
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")

        *-- Botao Buscar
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
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")

        *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10)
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

        *-- Grid de lista de empresas
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        WITH loc_oPagina.grd_4c_Lista
            .Top               = 127
            .Left              = 20
            .Width             = 939
            .Height            = 489
            .ColumnCount       = 6
            .RecordSourceType  = 1
            .ReadOnly          = .T.
            .DeleteMark        = .F.
            .RecordMark        = .F.
            .ScrollBars        = 3
            .GridLines         = 3
            .AllowHeaderSizing = .T.
            .FontName          = "Tahoma"
            .FontSize          = 8
            .GridLineColor     = RGB(238, 238, 238)
            .Visible           = .T.
        ENDWITH

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Configura Page2: opt_4c_Guia + 4 sub-containers
    * Arquitetura especial: optGuia (OptionGroup 4 botoes) seleciona qual
    * sub-container (cnt_4c_Page1..4) fica visivel
    * Botoes CRUD de edicao e campos de dados adicionados nas Fases 4-6
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Pagina Dados SEM faixa de cabecalho (CLAUDE.md #11, revisao 2026-10-15):
        *-- no frmcadastro legado o cntSombra existe so em Pagina.Lista.

        *-- opt_4c_Guia - optGuia do legado (classe fwselpagina): OptionGroup de
        *-- botoes GRAFICOS (Style = 1) que trocam a pagina do PgDados.
        *-- SCX: Top=-4 (+29 = 25), Left=24, Width=712, Height=85.
        *-- Captions = Caption das Pages do PgDados (fwselpagina.selpage).
        *-- Option5..Option12 da classe ficam Visible = .F. em runtime -> o
        *-- "Option12" do Form Designer nao aparece para o usuario.
        loc_oPagina.AddObject("opt_4c_Guia", "OptionGroup")
        loc_oPagina.opt_4c_Guia.ButtonCount = 4
        WITH loc_oPagina.opt_4c_Guia
            .Top         = 25
            .Left        = 24
            .Width       = 712
            .Height      = 85
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 1
            .Visible     = .T.
        ENDWITH
        THIS.ConfigurarBotaoGuia(loc_oPagina.opt_4c_Guia.Buttons(1), "Principais", ;
            "cadastro_vizualizar_60.jpg", 0, 13)
        THIS.ConfigurarBotaoGuia(loc_oPagina.opt_4c_Guia.Buttons(2), "Configura" + CHR(231) + CHR(227) + "o", ;
            "geral_multiplos_60.jpg", 75, 13)
        THIS.ConfigurarBotaoGuia(loc_oPagina.opt_4c_Guia.Buttons(3), "Fiscal", ;
            "geral_nota_60.jpg", 150, 13)
        THIS.ConfigurarBotaoGuia(loc_oPagina.opt_4c_Guia.Buttons(4), "Configura NFCe", ;
            "geral_pn_btn_60.jpg", 225, 7)
        BINDEVENT(loc_oPagina.opt_4c_Guia, "Click", THIS, "GuiaClick")
        BINDEVENT(loc_oPagina.opt_4c_Guia, "InteractiveChange", THIS, "GuiaClick")

        *-- Container BotoesAcao (Confirmar/Cancelar) = Grupo_Salva do legado
        *-- SCX: Pagina.Dados.Grupo_Salva.Left=839, Top=-3 (+29 = 26). A pagina
        *-- Dados do legado NAO tem Encerrar - so Confirmar/Cancelar.
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 26
            .Left        = 839
            .Width       = 160
            .Height      = 85
            .BackStyle = 0
            .BackColor   = RGB(255, 255, 255)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Confirmar
        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            .Caption         = "Confirmar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_salvar_60_off.bmp"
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
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnConfirmarClick")

        *-- Botao Cancelar
        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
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
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")

        *-- Sub-containers = PgDados.Page1..Page4 do legado. No legado
        *-- Pagina.Top=-27 e PgDados.Top=-25 escondem as abas, entao o Top do
        *-- SCX de cada controle ja eh a coordenada no form (Get_codigo Top=135
        *-- -> 135 px do topo). Aqui a Page2 comeca em form y = -29, logo o
        *-- container fica em Top = 29 (form y 0) e os filhos usam o Top CRU do
        *-- SCX. Height cobre ate o fim do form (controles vao ate Top 583).
        *-- Containers sao transparentes e cobrem a barra do topo: ZOrder(1) no
        *-- fim manda-os para tras, senao bloqueiam o clique nos botoes.
        THIS.CriarSubContainer(loc_oPagina, "cnt_4c_Page1", .T.)
        THIS.ConfigurarSubPage1(loc_oPagina)

        THIS.CriarSubContainer(loc_oPagina, "cnt_4c_Page2", .F.)
        THIS.ConfigurarSubPage2(loc_oPagina)

        THIS.CriarSubContainer(loc_oPagina, "cnt_4c_Page3", .F.)
        THIS.ConfigurarSubPage3(loc_oPagina)

        THIS.CriarSubContainer(loc_oPagina, "cnt_4c_Page4", .F.)
        THIS.ConfigurarSubPage4(loc_oPagina)

        *-- Controles das abas Configuracao/Fiscal/NFCe que faltavam (molduras,
        *-- imagens, botoes) e as validacoes de saida de campo do legado
        THIS.ConfigurarExtrasAbas(loc_oPagina)

        loc_oPagina.cnt_4c_Page4.ZOrder(1)
        loc_oPagina.cnt_4c_Page3.ZOrder(1)
        loc_oPagina.cnt_4c_Page2.ZOrder(1)
        loc_oPagina.cnt_4c_Page1.ZOrder(1)

        THIS.TornarControlesVisiveis(loc_oPagina)

        *-- Garantir que apenas cnt_4c_Page1 fica visivel apos TornarControlesVisiveis
        *-- (TCV seta tudo Visible=.T.; restaurar estado correto dos sub-containers)
        THIS.AlternarSubPagina(1)
        IF PEMSTATUS(loc_oPagina, "opt_4c_Guia", 5)
            loc_oPagina.opt_4c_Guia.Value = 1
        ENDIF
    ENDPROC

    *===========================================================================
    * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
    *===========================================================================
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
                MostrarErro("Par" + CHR(226) + "metro inv" + CHR(225) + "lido para AlternarPagina: " + ;
                    TRANSFORM(par_nPagina), "Formemp.AlternarPagina")
            ELSE
                THIS.pgf_4c_Paginas.ActivePage = par_nPagina

                IF par_nPagina = 1
                    *-- Erro176: normaliza o modo aqui (padrao canonico) para nao
                    *-- depender de cada caller lembrar de faze-lo antes de chamar
                    THIS.this_cModoAtual = "LISTA"
                ENDIF

                *-- Erro176: reabilita os botoes CRUD ao VOLTAR para a Lista
                THIS.AjustarBotoesPorModo()

                loc_lResultado = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + ;
                loException.Message, "Formemp.AlternarPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * AlternarSubPagina - Mostra sub-container N (1-4) em Page2, esconde os demais
    * Chamado por GuiaClick e programaticamente na validacao
    *===========================================================================
    PROCEDURE AlternarSubPagina(par_nSubPagina)
        LOCAL loc_oPagina, loc_lResultado
        loc_lResultado = .F.

        TRY
            IF VARTYPE(par_nSubPagina) != "N" OR par_nSubPagina < 1 OR par_nSubPagina > 4
                MostrarErro("Sub-p" + CHR(225) + "gina inv" + CHR(225) + "lida: " + ;
                    TRANSFORM(par_nSubPagina), "Formemp.AlternarSubPagina")
            ELSE
                loc_oPagina = THIS.pgf_4c_Paginas.Page2

                IF PEMSTATUS(loc_oPagina, "cnt_4c_Page1", 5)
                    loc_oPagina.cnt_4c_Page1.Visible = (par_nSubPagina = 1)
                ENDIF
                IF PEMSTATUS(loc_oPagina, "cnt_4c_Page2", 5)
                    loc_oPagina.cnt_4c_Page2.Visible = (par_nSubPagina = 2)
                ENDIF
                IF PEMSTATUS(loc_oPagina, "cnt_4c_Page3", 5)
                    loc_oPagina.cnt_4c_Page3.Visible = (par_nSubPagina = 3)
                ENDIF
                IF PEMSTATUS(loc_oPagina, "cnt_4c_Page4", 5)
                    loc_oPagina.cnt_4c_Page4.Visible = (par_nSubPagina = 4)
                ENDIF

                THIS.this_nSubPagina = par_nSubPagina
                loc_lResultado = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao alternar sub-p" + CHR(225) + "gina:" + CHR(13) + ;
                loException.Message, "Formemp.AlternarSubPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * ConfigurarBotaoGuia - Botao grafico do opt_4c_Guia (fwselpagina legado:
    * Style=1, Comic Sans MS 8 negrito italico, 90,90,90 sobre branco, Themes
    * .F.; Picture/Left/Top/Width/Height/PicturePosition do SCX)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBotaoGuia(par_oBotao, par_cCaption, par_cIcone, par_nLeft, par_nPicPos)
        WITH par_oBotao
            .Style           = 1
            .Caption         = par_cCaption
            .Picture         = gc_4c_CaminhoIcones + par_cIcone
            .PicturePosition = par_nPicPos
            .Left            = par_nLeft
            .Top             = 6
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Alignment       = 2
            .WordWrap        = .T.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * CriarSubContainer - Container transparente de uma pagina do PgDados
    *===========================================================================
    PROTECTED PROCEDURE CriarSubContainer(par_oPagina, par_cNome, par_lVisivel)
        par_oPagina.AddObject(par_cNome, "Container")
        WITH EVALUATE("par_oPagina." + par_cNome)
            .Top         = 29
            .Left        = 0
            .Width       = THIS.Width
            .Height      = THIS.Height
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = par_lVisivel
        ENDWITH
    ENDPROC

    *===========================================================================
    * NumeroDaTela - Valor numerico de um TextBox com InputMask numerica
    * (aceita o Value numerico ou um texto digitado)
    *===========================================================================
    PROTECTED PROCEDURE NumeroDaTela(par_uValor)
        LOCAL loc_nValor
        loc_nValor = 0
        DO CASE
            CASE VARTYPE(par_uValor) = "N"
                loc_nValor = par_uValor
            CASE VARTYPE(par_uValor) = "C"
                loc_nValor = VAL(STRTRAN(ALLTRIM(par_uValor), ",", "."))
        ENDCASE
        RETURN loc_nValor
    ENDPROC

    *===========================================================================
    * CodigoDaLetra - campo S/N ou A/B gravado como numero (legado: Valid de
    * Get_tipoof/Get_estoque faz Replace com 1 ou 2). Sem o usuario mexer
    * (letra igual a exibida), devolve o codigo original do banco.
    *===========================================================================
    PROTECTED PROCEDURE CodigoDaLetra(par_cTela, par_cOriginal, par_cExibido, par_cLetra1, par_cCod1, par_cCod2)
        LOCAL loc_cTela, loc_cRetorno
        loc_cTela = UPPER(ALLTRIM(NVL(par_cTela, "")))
        DO CASE
            CASE loc_cTela == par_cExibido
                loc_cRetorno = par_cOriginal
            CASE loc_cTela == par_cLetra1
                loc_cRetorno = par_cCod1
            OTHERWISE
                loc_cRetorno = par_cCod2
        ENDCASE
        RETURN loc_cRetorno
    ENDPROC

    *===========================================================================
    * DataParaTela - datetime do banco -> DATE para o TextBox (legado:
    * Format "E" + NullDisplay "  /  /    "). A sentinela 01/01/1900 que o
    * banco guarda em data nao informada aparece VAZIA, como data nula.
    *===========================================================================
    PROTECTED PROCEDURE DataParaTela(par_uData)
        LOCAL loc_dData
        loc_dData = ConverterParaData(par_uData)
        IF loc_dData = DATE(1900, 1, 1)
            loc_dData = {}
        ENDIF
        RETURN loc_dData
    ENDPROC

    *===========================================================================
    * DataDaTela - valor a gravar a partir do TextBox de data. Se o usuario
    * nao mexeu (mesma data exibida por DataParaTela), devolve o valor que
    * veio do banco - preserva hora e sentinela 1900, o que se grava nao muda.
    *===========================================================================
    PROTECTED PROCEDURE DataDaTela(par_uTela, par_uOriginal)
        LOCAL loc_uRetorno
        IF ConverterParaData(par_uTela) = THIS.DataParaTela(par_uOriginal)
            loc_uRetorno = par_uOriginal
        ELSE
            loc_uRetorno = ConverterParaData(par_uTela)
        ENDIF
        RETURN loc_uRetorno
    ENDPROC

    *===========================================================================
    * GuiaClick - Handler do Click em opt_4c_Guia
    * PUBLIC: BINDEVENT requer metodo publico (CLAUDE.md regra #3)
    *===========================================================================
    PROCEDURE GuiaClick()
        LOCAL loc_oPagina, loc_nSub
        loc_oPagina = THIS.pgf_4c_Paginas.Page2
        loc_nSub    = 1

        TRY
            IF PEMSTATUS(loc_oPagina, "opt_4c_Guia", 5)
                loc_nSub = loc_oPagina.opt_4c_Guia.Value
                IF VARTYPE(loc_nSub) != "N" OR loc_nSub < 1 OR loc_nSub > 4
                    loc_nSub = 1
                ENDIF
                THIS.AlternarSubPagina(loc_nSub)
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao selecionar guia:" + CHR(13) + loException.Message, ;
                "Formemp.GuiaClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * CarregarLista - Executa query e vincula grid
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF
                CREATE CURSOR cursor_4c_Dados (cemps C(3), nemps N(4,0), razsocs C(50), razas C(40), cgcs C(20), ativas N(1,0))
                loc_lResultado = .T.
            ELSE
                IF !THIS.this_oBusinessObject.Buscar("")
                MsgErro("Erro ao carregar lista de empresas.", "Formemp")
            ELSE
                loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                loc_oGrid.ColumnCount  = 6
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.cemps"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.nemps"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.razsocs"
                loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.razas"
                loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.cgcs"
                loc_oGrid.Column6.ControlSource = "cursor_4c_Dados.ativas"

                loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
                loc_oGrid.Column2.Header1.Caption = "N" + CHR(250) + "mero"
                loc_oGrid.Column3.Header1.Caption = "Raz. Social"
                loc_oGrid.Column4.Header1.Caption = "Nome Fantasia"
                loc_oGrid.Column5.Header1.Caption = "CNPJ"
                loc_oGrid.Column6.Header1.Caption = "Ativo"

                THIS.FormatarGridLista(loc_oGrid)
                loc_oGrid.Refresh()
                loc_lResultado = .T.
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message, ;
                "Formemp.CarregarLista")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario
    * PUBLIC: BINDEVENT requer metodo publico (CLAUDE.md regra #3)
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
    *===========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto, loc_nP, loc_cNome

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                loc_cNome = UPPER(loc_oObjeto.Name)

                IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
                    FOR loc_nP = 1 TO loc_oObjeto.PageCount
                        THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
                    ENDFOR
                ENDIF

                IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                    THIS.TornarControlesVisiveis(loc_oObjeto)
                ENDIF

                IF INLIST(loc_cNome, "CNT_4C_CABECALHO", "CNT_4C_PAGE3", "CNT_4C_PAGE4")
                    LOOP
                ENDIF

                IF PEMSTATUS(loc_oObjeto, "Visible", 5)
                    loc_oObjeto.Visible = .T.
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *===========================================================================
    * FormatarGridLista - Formata visual do grid de lista
    *===========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        TRY
            WITH par_oGrid
                .FontName     = "Tahoma"
                .FontSize     = 8
                .HeaderHeight = 22
                .RowHeight    = 18
            ENDWITH

            WITH par_oGrid.Column1
                .Width     = 50
                .Alignment = 0
            ENDWITH
            WITH par_oGrid.Column2
                .Width     = 60
                .Alignment = 0
            ENDWITH
            WITH par_oGrid.Column3
                .Width     = 150
                .Alignment = 0
            ENDWITH
            WITH par_oGrid.Column4
                .Width     = 340
                .Alignment = 0
            ENDWITH
            WITH par_oGrid.Column5
                .Width     = 130
                .Alignment = 0
            ENDWITH
            WITH par_oGrid.Column6
                .Width     = 60
                .Alignment = 0
            ENDWITH

        CATCH TO loException
            MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
                "Formemp.FormatarGridLista")
        ENDTRY
    ENDPROC

    *===========================================================================
    * CRUD Handlers - PUBLIC (BINDEVENT requer metodo publico, CLAUDE.md regra #3)
    *===========================================================================

    PROCEDURE BtnIncluirClick()
        TRY
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.this_cModoAtual = "INCLUIR"
            THIS.LimparCampos()
            *-- legado (INSERIR): Cadastramento e Inicio de Operacao = Date()
            THIS.pgf_4c_Paginas.Page2.cnt_4c_Page1.txt_4c_DTCADAS.Value  = DATE()
            THIS.pgf_4c_Paginas.Page2.cnt_4c_Page1.txt_4c_DTINIOPS.Value = DATE()
            THIS.HabilitarCampos(.T.)
            THIS.AjustarBotoesPorModo()
            THIS.AlternarPagina(2)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.BtnIncluirClick")
        ENDTRY
    ENDPROC

    PROCEDURE BtnVisualizarClick()
        LOCAL loc_cCodigo
        TRY
            IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
                MsgAviso("Selecione uma empresa na lista.", "Aten" + CHR(231) + CHR(227) + "o")
            ELSE
                SELECT cursor_4c_Dados
                loc_cCodigo = ALLTRIM(cursor_4c_Dados.cemps)
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                    THIS.this_cModoAtual = "VISUALIZAR"
                    THIS.BOParaForm()
                    THIS.HabilitarCampos(.F.)
                    THIS.AjustarBotoesPorModo()
                    THIS.AlternarPagina(2)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.BtnVisualizarClick")
        ENDTRY
    ENDPROC

    PROCEDURE BtnAlterarClick()
        LOCAL loc_cCodigo
        TRY
            IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
                MsgAviso("Selecione uma empresa na lista.", "Aten" + CHR(231) + CHR(227) + "o")
            ELSE
                SELECT cursor_4c_Dados
                loc_cCodigo = ALLTRIM(cursor_4c_Dados.cemps)
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                    THIS.this_oBusinessObject.EditarRegistro()
                    THIS.this_cModoAtual = "ALTERAR"
                    THIS.BOParaForm()
                    THIS.HabilitarCampos(.T.)
                    THIS.AjustarBotoesPorModo()
                    THIS.AlternarPagina(2)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.BtnAlterarClick")
        ENDTRY
    ENDPROC

    PROCEDURE BtnExcluirClick()
        LOCAL loc_cCodigo, loc_cDescricao, loc_lConfirma
        TRY
            IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
                MsgAviso("Selecione uma empresa na lista.", "Aten" + CHR(231) + CHR(227) + "o")
            ELSE
                SELECT cursor_4c_Dados
                loc_cCodigo    = ALLTRIM(cursor_4c_Dados.cemps)
                loc_cDescricao = ALLTRIM(cursor_4c_Dados.razas)

                IF loc_cCodigo == ALLTRIM(go_4c_Sistema.cCodEmpresa)
                    MsgAviso("N" + CHR(227) + "o " + CHR(233) + " poss" + CHR(237) + "vel excluir" + CHR(13) + ;
                        "a empresa corrente.", "Aten" + CHR(231) + CHR(227) + "o")
                ELSE
                    loc_lConfirma = MsgConfirma("Confirma exclus" + CHR(227) + "o da empresa" + CHR(13) + ;
                        loc_cCodigo + " - " + loc_cDescricao + "?", ;
                        "Confirmar Exclus" + CHR(227) + "o")

                    IF loc_lConfirma
                        IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                            IF THIS.this_oBusinessObject.Excluir()
                                MsgInfo("Empresa exclu" + CHR(237) + "da com sucesso!", "Sucesso")
                                THIS.CarregarLista()
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.BtnExcluirClick")
        ENDTRY
    ENDPROC

    PROCEDURE BtnBuscarClick()
        LOCAL loc_oBusca, loc_cFiltro, loc_oGrid
        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdEmp", "cursor_4c_BuscaEmp", "Cemps", "", "Buscar Empresa")

            IF VARTYPE(loc_oBusca) = "O"
                loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
                loc_oBusca.Show()

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmp")
                    SELECT cursor_4c_BuscaEmp
                    loc_cFiltro = ALLTRIM(cursor_4c_BuscaEmp.Cemps)
                    loc_oGrid   = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
                    IF USED("cursor_4c_Dados")
                        SELECT cursor_4c_Dados
                        LOCATE FOR ALLTRIM(cemps) = loc_cFiltro
                        loc_oGrid.Refresh()
                    ENDIF
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaEmp")
                USE IN cursor_4c_BuscaEmp
            ENDIF
        CATCH TO loc_oErro
            IF VARTYPE(loc_oBusca) = "O"
                loc_oBusca.Release()
            ENDIF
            IF USED("cursor_4c_BuscaEmp")
                USE IN cursor_4c_BuscaEmp
            ENDIF
            MsgErro(loc_oErro.Message, "Formemp.BtnBuscarClick")
        ENDTRY
    ENDPROC

    PROCEDURE BtnConfirmarClick()
        LOCAL loc_lResultado
        loc_lResultado = .F.
        TRY
            THIS.FormParaBO()

            IF THIS.ValidarAntesDeSalvar() AND THIS.this_oBusinessObject.Salvar()
                IF THIS.this_cModoAtual = "INCLUIR"
                    MsgInfo("Empresa inclu" + CHR(237) + "da com sucesso!", "Sucesso")
                ELSE
                    MsgInfo("Empresa atualizada com sucesso!", "Sucesso")
                ENDIF
                THIS.this_cModoAtual = "LISTA"
                THIS.CarregarLista()
                THIS.AlternarPagina(1)
                loc_lResultado = .T.
            ELSE
                IF !EMPTY(THIS.this_oBusinessObject.this_cMensagemErro)
                    MsgErro(THIS.this_oBusinessObject.this_cMensagemErro, "Erro ao salvar")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.BtnConfirmarClick")
        ENDTRY
        RETURN loc_lResultado
    ENDPROC

    PROCEDURE BtnCancelarClick()
        TRY
            THIS.this_cModoAtual = "LISTA"
            THIS.AlternarPagina(1)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.BtnCancelarClick")
        ENDTRY
    ENDPROC

    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oPg1, loc_oPg2, loc_lEmLista
        TRY
            loc_lEmLista = (THIS.this_cModoAtual = "LISTA")
            loc_oPg1     = THIS.pgf_4c_Paginas.Page1
            loc_oPg2     = THIS.pgf_4c_Paginas.Page2

            IF PEMSTATUS(loc_oPg1, "cnt_4c_Botoes", 5)
                IF PEMSTATUS(loc_oPg1.cnt_4c_Botoes, "cmd_4c_Incluir", 5)
                    loc_oPg1.cnt_4c_Botoes.cmd_4c_Incluir.Enabled    = loc_lEmLista
                    loc_oPg1.cnt_4c_Botoes.cmd_4c_Visualizar.Enabled = loc_lEmLista
                    loc_oPg1.cnt_4c_Botoes.cmd_4c_Alterar.Enabled    = loc_lEmLista
                    loc_oPg1.cnt_4c_Botoes.cmd_4c_Excluir.Enabled    = loc_lEmLista
                    loc_oPg1.cnt_4c_Botoes.cmd_4c_Buscar.Enabled     = loc_lEmLista
                ENDIF
            ENDIF

            IF PEMSTATUS(loc_oPg2, "cnt_4c_BotoesAcao", 5)
                IF PEMSTATUS(loc_oPg2.cnt_4c_BotoesAcao, "cmd_4c_Confirmar", 5)
                    loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = ;
                        INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oP1, loc_oP2, loc_oP3, loc_oP4, loc_oBO
        TRY
            loc_oBO = THIS.this_oBusinessObject
            loc_oP1 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page1
            loc_oP2 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2
            loc_oP3 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3
            loc_oP4 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page4

            *-- Page1: Identificacao
            loc_oBO.this_cCodigo           = ALLTRIM(loc_oP1.txt_4c_Codigo.Value)
            loc_oBO.this_nNumero           = ALLTRIM(loc_oP1.txt_4c_Numero.Value)
            loc_oBO.this_nTipoCgc          = loc_oP1.obj_4c_OpcaoCPFCGC.Value
            loc_oBO.this_cCgc              = ALLTRIM(loc_oP1.txt_4c_Cgc.Value)
            loc_oBO.this_cIe               = ALLTRIM(loc_oP1.txt_4c_IES.Value)
            loc_oBO.this_nSituacao         = loc_oP1.cbo_4c_FWCOMBO1.ListIndex
            loc_oBO.this_cRazaoSocial      = ALLTRIM(loc_oP1.txt_4c_Razsoc.Value)
            loc_oBO.this_cNomeReduzido     = ALLTRIM(loc_oP1.txt_4c_Empr.Value)
            loc_oBO.this_cNomeFantasia     = ALLTRIM(loc_oP1.txt_4c_Nome.Value)
            loc_oBO.this_cIm               = ALLTRIM(loc_oP1.txt_4c_IMS.Value)
            loc_oBO.this_cCnae             = ALLTRIM(loc_oP1.txt_4c_CNAE.Value)
            loc_oBO.this_cResponsavel      = ALLTRIM(loc_oP1.txt_4c_Resp.Value)
            loc_oBO.this_cCargo            = ALLTRIM(loc_oP1.txt_4c_Cargo.Value)
            loc_oBO.this_cPostoFiscal      = ALLTRIM(loc_oP1.txt_4c_Postofiscal.Value)
            loc_oBO.this_cEan13            = ALLTRIM(loc_oP1.txt_4c_EAN13.Value)
            loc_oBO.this_cCEstoque         = ALLTRIM(loc_oP1.txt_4c_CEstoque.Value)
            loc_oBO.this_cGrupoCC          = ALLTRIM(loc_oP1.txt_4c__GRUPOC.Value)
            loc_oBO.this_cContaC           = ALLTRIM(loc_oP1.txt_4c__CONTAC.Value)
            loc_oBO.this_cContaArls        = ALLTRIM(loc_oP1.txt_4c_CONTARLS.Value)
            loc_oBO.this_cCodEmpresa       = ALLTRIM(loc_oP1.txt_4c_CodEmpresa.Value)
            loc_oBO.this_lAnaVends         = (loc_oP1.chk_4c_ChkAnaVends.Value = 1)
            loc_oBO.this_cCodRepres        = ALLTRIM(loc_oP1.txt_4c_CodRepres.Value)
            loc_oBO.this_cGrupoEmpresarial = ALLTRIM(loc_oP1.txt_4c_Grupo.Value)
            loc_oBO.this_cClassificacaoEmp = ALLTRIM(loc_oP1.txt_4c_Class.Value)
            loc_oBO.this_lEscritorio       = (loc_oP1.chk_4c_ChkEsc.Value = 1)

            *-- Page1: Endereco
            loc_oBO.this_cCep              = ALLTRIM(loc_oP1.txt_4c_Cep.Value)
            loc_oBO.this_cPais             = ALLTRIM(loc_oP1.txt_4c_Pais.Value)
            loc_oBO.this_nFusoHorario      = ALLTRIM(loc_oP1.txt_4c_4.Value)
            loc_oBO.this_cEndereco         = ALLTRIM(loc_oP1.txt_4c_End.Value)
            loc_oBO.this_cNumEndereco      = ALLTRIM(loc_oP1.txt_4c_3.Value)
            loc_oBO.this_cComplemento      = ALLTRIM(loc_oP1.txt_4c_Comp.Value)
            loc_oBO.this_cBairro           = ALLTRIM(loc_oP1.txt_4c_Bairro.Value)
            loc_oBO.this_cCidade           = ALLTRIM(loc_oP1.txt_4c_Cid.Value)
            loc_oBO.this_cEstado           = ALLTRIM(loc_oP1.txt_4c_Est.Value)
            loc_oBO.this_cRegiao           = ALLTRIM(loc_oP1.txt_4c_REGIAOS.Value)

            *-- Page1: Contatos
            loc_oBO.this_cTelefone1        = ALLTRIM(loc_oP1.txt_4c_Tel1.Value)
            loc_oBO.this_cTelefone2        = ALLTRIM(loc_oP1.txt_4c_Tel2.Value)
            loc_oBO.this_cFax              = ALLTRIM(loc_oP1.txt_4c_Fax.Value)
            loc_oBO.this_cEmail            = ALLTRIM(loc_oP1.txt_4c__emails.Value)

            *-- Page1: Datas
            loc_oBO.this_dDtCadastro       = THIS.DataDaTela(loc_oP1.txt_4c_DTCADAS.Value, loc_oBO.this_dDtCadastro)
            loc_oBO.this_cNumProtBx        = ALLTRIM(loc_oP1.txt_4c_NUMPROTBX.Value)
            loc_oBO.this_dDtProtBx         = THIS.DataDaTela(loc_oP1.txt_4c_DTPROTBX.Value, loc_oBO.this_dDtProtBx)
            loc_oBO.this_dDtEncerramento   = THIS.DataDaTela(loc_oP1.txt_4c_DTENCERRAS.Value, loc_oBO.this_dDtEncerramento)
            loc_oBO.this_nRegimeTrib       = loc_oP1.cbo_4c_CmbRegime.ListIndex
            loc_oBO.this_dDtInicioOperacao = THIS.DataDaTela(loc_oP1.txt_4c_DTINIOPS.Value, loc_oBO.this_dDtInicioOperacao)
            loc_oBO.this_nAliqSimples      = THIS.NumeroDaTela(loc_oP1.txt_4c_Fwget1.Value)

            *-- Page1: Aliquotas
            loc_oBO.this_nMercIR           = THIS.NumeroDaTela(loc_oP1.txt_4c_MIR.Value)
            loc_oBO.this_nMercCSLL         = THIS.NumeroDaTela(loc_oP1.txt_4c_MCSLL.Value)
            loc_oBO.this_nMercPIS          = THIS.NumeroDaTela(loc_oP1.txt_4c_MPIS.Value)
            loc_oBO.this_nMercCofins       = THIS.NumeroDaTela(loc_oP1.txt_4c_MCOFINS.Value)
            loc_oBO.this_nServIR           = THIS.NumeroDaTela(loc_oP1.txt_4c_SIR.Value)
            loc_oBO.this_nServCSLL         = THIS.NumeroDaTela(loc_oP1.txt_4c_SCSLL.Value)
            loc_oBO.this_nServPIS          = THIS.NumeroDaTela(loc_oP1.txt_4c_SPIS.Value)
            loc_oBO.this_nServCofins       = THIS.NumeroDaTela(loc_oP1.txt_4c_SCOFINS.Value)
            loc_oBO.this_nAliqIR           = THIS.NumeroDaTela(loc_oP1.txt_4c_AIR.Value)
            loc_oBO.this_nAliqCSLL         = THIS.NumeroDaTela(loc_oP1.txt_4c_ACSLL.Value)

            *-- Page1: De olho no Imposto
            loc_oBO.this_nMostraImp        = loc_oP1.cnt_4c_DeOlho.opt_4c_MostraImp.Value
            loc_oBO.this_nMostraPara       = loc_oP1.cnt_4c_DeOlho.opt_4c_MostraPara.Value
            loc_oBO.this_nAliqImpAprox     = THIS.NumeroDaTela(loc_oP1.cnt_4c_DeOlho.txt_4c_Fwget3.Value)

            *-- Page1: Email Alerta
            loc_oBO.this_cSmtpAlerta       = ALLTRIM(loc_oP1.cnt_4c_Alerta.txt_4c_Servs.Value)
            loc_oBO.this_nPortaAlerta      = ALLTRIM(loc_oP1.cnt_4c_Alerta.txt_4c_Porta.Value)
            loc_oBO.this_cEmailAlerta      = ALLTRIM(loc_oP1.cnt_4c_Alerta.txt_4c_Emailnfe.Value)
            loc_oBO.this_cSenhaAlerta      = ALLTRIM(loc_oP1.cnt_4c_Alerta.txt_4c_Senhas.Value)

            *-- Page2: Impressao e Saida
            loc_oBO.this_cImpressora       = ALLTRIM(loc_oP2.txt_4c_Impc.Value)
            loc_oBO.this_cCarrAutomatico   = ALLTRIM(loc_oP2.txt_4c_Caraut.Value)
            loc_oBO.this_cEtiqProd         = ALLTRIM(loc_oP2.txt_4c_Etiqprod.Value)
            loc_oBO.this_cMemoBoleto       = ALLTRIM(loc_oP2.obj_4c_Memo_boleto.Value)
            loc_oBO.this_cTipoOf           = THIS.CodigoDaLetra(loc_oP2.txt_4c_Tipoof.Value, loc_oBO.this_cTipoOf, IIF(VAL(loc_oBO.this_cTipoOf) = 2, "B", "A"), "A", "1", "2")
            loc_oBO.this_cPinPadLinha1     = ALLTRIM(loc_oP2.obj_4c_GetPPLinha1s.Value)
            loc_oBO.this_cPinPadLinha2     = ALLTRIM(loc_oP2.obj_4c_GetPPlinha2s.Value)
            loc_oBO.this_cCodServSaida     = ALLTRIM(loc_oP2.txt_4c__CodServs.Value)
            loc_oBO.this_cDescServSaida    = ALLTRIM(loc_oP2.txt_4c_Dservs.Value)
            loc_oBO.this_cEstoqueCtrl      = THIS.CodigoDaLetra(loc_oP2.txt_4c_Estoque.Value, loc_oBO.this_cEstoqueCtrl, IIF(VAL(loc_oBO.this_cEstoqueCtrl) = 1, "S", "N"), "S", "1", "2")
            loc_oBO.this_nDifPeso          = ALLTRIM(loc_oP2.txt_4c_Difpes.Value)
            loc_oBO.this_nAdicional        = THIS.NumeroDaTela(loc_oP2.txt_4c_Adicional.Value)

            *-- Page2: Sitef / Bonus / Transporte
            loc_oBO.this_cEmpSitef         = ALLTRIM(loc_oP2.txt_4c_EmpSitef.Value)
            loc_oBO.this_nTpTrans          = ALLTRIM(loc_oP2.txt_4c__TpTrans.Value)
            loc_oBO.this_nPercCreds        = THIS.NumeroDaTela(loc_oP2.txt_4c_PercCreds.Value)
            loc_oBO.this_nPerComis         = THIS.NumeroDaTela(loc_oP2.txt_4c_PerComis.Value)
            loc_oBO.this_nOpcComis         = loc_oP2.obj_4c_Opc_comis.Value
            loc_oBO.this_nCalcCustos       = loc_oP2.obj_4c_OPTCALCCUSTOS.Value
            loc_oBO.this_nAltTrans         = loc_oP2.obj_4c_OPT_ALTTRANS.Value
            loc_oBO.this_nChkMrcfs         = loc_oP2.obj_4c_OPT_ALTTRANS.Value
            loc_oBO.this_lBlqDt            = (loc_oP2.obj_4c_Op_blqdt.Value = 1)
            loc_oBO.this_nBlqDatas         = loc_oP2.obj_4c_Op_blqdt.Value
            loc_oBO.this_nBriefing         = loc_oP2.obj_4c_Optiongroup1.Value
            loc_oBO.this_nEcommerce        = loc_oP2.obj_4c_Optiongroup2.Value

            *-- Page2: Empresa OS / SEDEX / Sub
            loc_oBO.this_cEmpBal           = ALLTRIM(loc_oP2.txt_4c_EmpBal.Value)
            loc_oBO.this_nTempoSub         = THIS.NumeroDaTela(loc_oP2.txt_4c_TempoSubn.Value)
            loc_oBO.this_cDopInt           = ALLTRIM(loc_oP2.txt_4c_Dope_int.Value)
            loc_oBO.this_cDac              = ALLTRIM(loc_oP2.txt_4c_DAC.Value)
            loc_oBO.this_cBanco            = ALLTRIM(loc_oP2.txt_4c_Banco.Value)
            loc_oBO.this_cAgencia          = ALLTRIM(loc_oP2.txt_4c_Agenc.Value)
            loc_oBO.this_cConta            = ALLTRIM(loc_oP2.txt_4c_Conta.Value)
            loc_oBO.this_cContratoDef      = ALLTRIM(loc_oP2.txt_4c_Contrato.Value)
            loc_oBO.this_cAgenciaSedex     = ALLTRIM(loc_oP2.txt_4c_Agencia.Value)
            loc_oBO.this_cCartaoSedex      = ALLTRIM(loc_oP2.txt_4c_Cartao.Value)

            *-- Page2: Email Padrao
            loc_oBO.this_cSmtpEmail        = ALLTRIM(loc_oP2.cnt_4c_EmailPad.txt_4c_Servs.Value)
            loc_oBO.this_nPortaEmail       = THIS.NumeroDaTela(loc_oP2.cnt_4c_EmailPad.txt_4c_Porta.Value)
            loc_oBO.this_cEmailPad         = ALLTRIM(loc_oP2.cnt_4c_EmailPad.txt_4c_Email.Value)
            loc_oBO.this_cSenhaEmail       = ALLTRIM(loc_oP2.cnt_4c_EmailPad.txt_4c_Senhas.Value)

            *-- Page2: Distribuicao / CDL
            loc_oBO.this_cSaiCol           = ALLTRIM(loc_oP2.txt_4c_Saicol.Value)
            loc_oBO.this_cCdlSenha         = ALLTRIM(loc_oP2.txt_4c_Cdlsenhas.Value)

            *-- Page3: CFOP / Moeda / Mrcf
            loc_oBO.this_cMcTotal          = ALLTRIM(loc_oP3.txt_4c_Mctotal.Value)
            loc_oBO.this_cCfoInt           = ALLTRIM(loc_oP3.txt_4c_Cfo_Int.Value)
            loc_oBO.this_nProxMrcf         = THIS.NumeroDaTela(loc_oP3.txt_4c_Mrcf.Value)

            *-- Page3: Grupos e Contas Contabeis (Orig)
            loc_oBO.this_cGrupoIcmsOrig    = ALLTRIM(loc_oP3.txt_4c__GRUPOO.Value)
            loc_oBO.this_cContaIcmsOrig    = ALLTRIM(loc_oP3.txt_4c__CONTAO.Value)
            loc_oBO.this_cGrupoIcmsDeb     = ALLTRIM(loc_oP3.txt_4c__GRUICMO.Value)
            loc_oBO.this_cContaIcmsDeb     = ALLTRIM(loc_oP3.txt_4c__CONICMO.Value)
            loc_oBO.this_cGrupoIpi         = ALLTRIM(loc_oP3.txt_4c__GRUIPIO.Value)
            loc_oBO.this_cContaIpi         = ALLTRIM(loc_oP3.txt_4c__CONIPIO.Value)
            loc_oBO.this_cGrupoPis         = ALLTRIM(loc_oP3.txt_4c__GRUPISO.Value)
            loc_oBO.this_cContaPis         = ALLTRIM(loc_oP3.txt_4c__CONPISO.Value)
            loc_oBO.this_cGrupoCofins      = ALLTRIM(loc_oP3.txt_4c__GRUCONO.Value)
            loc_oBO.this_cContaCofins      = ALLTRIM(loc_oP3.txt_4c__CONCONO.Value)

            *-- Page3: Grupos e Contas Contabeis (Dev)
            loc_oBO.this_cGrupoIcmsDevOrig = ALLTRIM(loc_oP3.txt_4c__GRUPOD.Value)
            loc_oBO.this_cContaIcmsDevOrig = ALLTRIM(loc_oP3.txt_4c__CONTAD.Value)
            loc_oBO.this_cGrupoIcmsDevDeb  = ALLTRIM(loc_oP3.txt_4c__GRUICMD.Value)
            loc_oBO.this_cContaIcmsDevDeb  = ALLTRIM(loc_oP3.txt_4c__CONICMD.Value)
            loc_oBO.this_cGrupoIpiDev      = ALLTRIM(loc_oP3.txt_4c__GRUIPID.Value)
            loc_oBO.this_cContaIpiDev      = ALLTRIM(loc_oP3.txt_4c__CONIPID.Value)
            loc_oBO.this_cGrupoPisDev      = ALLTRIM(loc_oP3.txt_4c__GRUPISD.Value)
            loc_oBO.this_cContaPisDev      = ALLTRIM(loc_oP3.txt_4c__CONPISD.Value)
            loc_oBO.this_cGrupoCofDev      = ALLTRIM(loc_oP3.txt_4c__GRUCOND.Value)
            loc_oBO.this_cContaCofDev      = ALLTRIM(loc_oP3.txt_4c__CONCOND.Value)

            *-- Page3: Config Fiscais
            loc_oBO.this_nPorcPis          = THIS.NumeroDaTela(loc_oP3.txt_4c__PORCPIS.Value)
            loc_oBO.this_nPorcCons         = THIS.NumeroDaTela(loc_oP3.txt_4c__PORCCONS.Value)
            loc_oBO.this_cPerfil           = ALLTRIM(loc_oP3.txt_4c_Perfil.Value)
            loc_oBO.this_nIndica           = ALLTRIM(loc_oP3.txt_4c__indicas.Value)
            loc_oBO.this_nRegTribCat44     = ALLTRIM(loc_oP3.txt_4c_REGTRIB.Value)
            loc_oBO.this_cCcustos          = ALLTRIM(loc_oP3.txt_4c_Ccustos.Value)
            loc_oBO.this_cTipoEfd          = LTRIM(STR(loc_oP3.cbo_4c_CB_TIPOEFD.ListIndex))
            loc_oBO.this_cRegEsp           = ALLTRIM(loc_oP3.txt_4c_RegEsps.Value)
            loc_oBO.this_cCodOper          = ALLTRIM(loc_oP3.txt_4c__CodOper.Value)
            loc_oBO.this_cCodSMun          = ALLTRIM(loc_oP3.txt_4c_Codigo.Value)
            loc_oBO.this_nProxMrcf         = THIS.NumeroDaTela(loc_oP3.txt_4c_Mrcf.Value)

            *-- Page3: Email NF-e
            loc_oBO.this_cSmtpNfe          = ALLTRIM(loc_oP3.txt_4c_Servs.Value)
            loc_oBO.this_nPortaNfe         = THIS.NumeroDaTela(loc_oP3.txt_4c_Porta.Value)
            loc_oBO.this_cEmailNfe         = ALLTRIM(loc_oP3.txt_4c_Emailnfe.Value)
            loc_oBO.this_cSenhaNfe         = ALLTRIM(loc_oP3.txt_4c_Senhas.Value)
            loc_oBO.this_cPastaEmail       = ALLTRIM(loc_oP3.txt_4c_Pastas.Value)
            loc_oBO.this_cTextoNfe         = ALLTRIM(loc_oP3.obj_4c_Get_textonfe.Value)
            loc_oBO.this_cTextoPaf         = ALLTRIM(loc_oP3.obj_4c_Get_textopaf.Value)
            loc_oBO.this_cLogo             = ALLTRIM(loc_oP3.txt_4c_Logo.Value)
            loc_oBO.this_cPastaFci         = ALLTRIM(loc_oP3.txt_4c_PastaFci.Value)

            *-- Page4: NFC-e
            loc_oBO.this_cChaveParceiro    = ALLTRIM(loc_oP4.txt_4c__chavep.Value)
            loc_oBO.this_cChaveContrib     = ALLTRIM(loc_oP4.txt_4c__chavec.Value)
            loc_oBO.this_cCsc              = ALLTRIM(loc_oP4.txt_4c__csc.Value)

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.FormParaBO")
        ENDTRY
    ENDPROC

    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oP1, loc_oP2, loc_oP3, loc_oP4, loc_oBO
        TRY
            loc_oBO = THIS.this_oBusinessObject
            loc_oP1 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page1
            loc_oP2 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2
            loc_oP3 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3
            loc_oP4 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page4

            *-- Page1: Identificacao
            loc_oP1.txt_4c_Codigo.Value          = loc_oBO.this_cCodigo
            loc_oP1.txt_4c_Numero.Value          = TRANSFORM(loc_oBO.this_nNumero)
            loc_oP1.obj_4c_OpcaoCPFCGC.Value     = IIF(loc_oBO.this_nTipoCgc = 0, 2, loc_oBO.this_nTipoCgc)
            loc_oP1.txt_4c_Cgc.Value             = loc_oBO.this_cCgc
            loc_oP1.txt_4c_IES.Value             = loc_oBO.this_cIe
            loc_oP1.cbo_4c_FWCOMBO1.ListIndex    = loc_oBO.this_nSituacao
            loc_oP1.txt_4c_Razsoc.Value          = loc_oBO.this_cRazaoSocial
            loc_oP1.txt_4c_Empr.Value            = loc_oBO.this_cNomeReduzido
            loc_oP1.txt_4c_Nome.Value            = loc_oBO.this_cNomeFantasia
            loc_oP1.txt_4c_IMS.Value             = loc_oBO.this_cIm
            loc_oP1.txt_4c_CNAE.Value            = loc_oBO.this_cCnae
            loc_oP1.txt_4c_Resp.Value            = loc_oBO.this_cResponsavel
            loc_oP1.txt_4c_Cargo.Value           = loc_oBO.this_cCargo
            loc_oP1.txt_4c_Postofiscal.Value     = loc_oBO.this_cPostoFiscal
            loc_oP1.txt_4c_EAN13.Value           = loc_oBO.this_cEan13
            loc_oP1.txt_4c_CEstoque.Value        = loc_oBO.this_cCEstoque
            loc_oP1.txt_4c__GRUPOC.Value         = loc_oBO.this_cGrupoCC
            loc_oP1.txt_4c__CONTAC.Value         = loc_oBO.this_cContaC
            loc_oP1.txt_4c_CONTARLS.Value        = loc_oBO.this_cContaArls
            loc_oP1.txt_4c_CodEmpresa.Value      = loc_oBO.this_cCodEmpresa
            loc_oP1.chk_4c_ChkAnaVends.Value     = IIF(loc_oBO.this_lAnaVends, 1, 0)
            loc_oP1.txt_4c_CodRepres.Value       = loc_oBO.this_cCodRepres
            loc_oP1.txt_4c_Grupo.Value           = loc_oBO.this_cGrupoEmpresarial
            loc_oP1.txt_4c_Class.Value           = loc_oBO.this_cClassificacaoEmp
            loc_oP1.chk_4c_ChkEsc.Value          = IIF(loc_oBO.this_lEscritorio, 1, 0)

            *-- Page1: Endereco
            loc_oP1.txt_4c_Cep.Value             = loc_oBO.this_cCep
            loc_oP1.txt_4c_Pais.Value            = loc_oBO.this_cPais
            loc_oP1.txt_4c_4.Value               = TRANSFORM(loc_oBO.this_nFusoHorario)
            loc_oP1.txt_4c_End.Value             = loc_oBO.this_cEndereco
            loc_oP1.txt_4c_3.Value               = loc_oBO.this_cNumEndereco
            loc_oP1.txt_4c_Comp.Value            = loc_oBO.this_cComplemento
            loc_oP1.txt_4c_Bairro.Value          = loc_oBO.this_cBairro
            loc_oP1.txt_4c_Cid.Value             = loc_oBO.this_cCidade
            loc_oP1.txt_4c_Est.Value             = loc_oBO.this_cEstado
            loc_oP1.txt_4c_REGIAOS.Value         = loc_oBO.this_cRegiao

            *-- Page1: Contatos
            loc_oP1.txt_4c_Tel1.Value            = loc_oBO.this_cTelefone1
            loc_oP1.txt_4c_Tel2.Value            = loc_oBO.this_cTelefone2
            loc_oP1.txt_4c_Fax.Value             = loc_oBO.this_cFax
            loc_oP1.txt_4c__emails.Value         = loc_oBO.this_cEmail

            *-- Page1: Datas
            loc_oP1.txt_4c_DTCADAS.Value         = THIS.DataParaTela(loc_oBO.this_dDtCadastro)
            loc_oP1.txt_4c_NUMPROTBX.Value       = loc_oBO.this_cNumProtBx
            loc_oP1.txt_4c_DTPROTBX.Value        = THIS.DataParaTela(loc_oBO.this_dDtProtBx)
            loc_oP1.txt_4c_DTENCERRAS.Value      = THIS.DataParaTela(loc_oBO.this_dDtEncerramento)
            loc_oP1.cbo_4c_CmbRegime.ListIndex   = IIF(BETWEEN(loc_oBO.this_nRegimeTrib, 1, loc_oP1.cbo_4c_CmbRegime.ListCount), loc_oBO.this_nRegimeTrib, 0)
            loc_oP1.txt_4c_DTINIOPS.Value        = THIS.DataParaTela(loc_oBO.this_dDtInicioOperacao)
            loc_oP1.txt_4c_Fwget1.Value          = loc_oBO.this_nAliqSimples

            *-- Page1: Aliquotas
            loc_oP1.txt_4c_MIR.Value             = loc_oBO.this_nMercIR
            loc_oP1.txt_4c_MCSLL.Value           = loc_oBO.this_nMercCSLL
            loc_oP1.txt_4c_MPIS.Value            = loc_oBO.this_nMercPIS
            loc_oP1.txt_4c_MCOFINS.Value         = loc_oBO.this_nMercCofins
            loc_oP1.txt_4c_SIR.Value             = loc_oBO.this_nServIR
            loc_oP1.txt_4c_SCSLL.Value           = loc_oBO.this_nServCSLL
            loc_oP1.txt_4c_SPIS.Value            = loc_oBO.this_nServPIS
            loc_oP1.txt_4c_SCOFINS.Value         = loc_oBO.this_nServCofins
            loc_oP1.txt_4c_AIR.Value             = loc_oBO.this_nAliqIR
            loc_oP1.txt_4c_ACSLL.Value           = loc_oBO.this_nAliqCSLL

            *-- Page1: De olho no Imposto (ControlSource direto: mostraim,
            *-- mostrapara, aliqia - o valor da coluna EH o botao)
            loc_oP1.cnt_4c_DeOlho.opt_4c_MostraImp.Value  = loc_oBO.this_nMostraImp
            loc_oP1.cnt_4c_DeOlho.opt_4c_MostraPara.Value = loc_oBO.this_nMostraPara
            loc_oP1.cnt_4c_DeOlho.txt_4c_Fwget3.Value     = loc_oBO.this_nAliqImpAprox

            *-- Page1: Email Alerta
            loc_oP1.cnt_4c_Alerta.txt_4c_Servs.Value    = loc_oBO.this_cSmtpAlerta
            loc_oP1.cnt_4c_Alerta.txt_4c_Porta.Value    = TRANSFORM(loc_oBO.this_nPortaAlerta)
            loc_oP1.cnt_4c_Alerta.txt_4c_Emailnfe.Value = loc_oBO.this_cEmailAlerta
            loc_oP1.cnt_4c_Alerta.txt_4c_Senhas.Value   = loc_oBO.this_cSenhaAlerta

            *-- Page2: Impressao e Saida
            loc_oP2.txt_4c_Impc.Value            = loc_oBO.this_cImpressora
            loc_oP2.txt_4c_Caraut.Value          = loc_oBO.this_cCarrAutomatico
            loc_oP2.txt_4c_Etiqprod.Value        = loc_oBO.this_cEtiqProd
            loc_oP2.obj_4c_Memo_boleto.Value     = loc_oBO.this_cMemoBoleto
            loc_oP2.txt_4c_Tipoof.Value          = IIF(VAL(loc_oBO.this_cTipoOf) = 2, "B", "A")
            loc_oP2.obj_4c_GetPPLinha1s.Value    = loc_oBO.this_cPinPadLinha1
            loc_oP2.obj_4c_GetPPlinha2s.Value    = loc_oBO.this_cPinPadLinha2
            loc_oP2.txt_4c__CodServs.Value       = loc_oBO.this_cCodServSaida
            loc_oP2.txt_4c_Dservs.Value          = loc_oBO.this_cDescServSaida
            loc_oP2.txt_4c_Estoque.Value         = IIF(VAL(loc_oBO.this_cEstoqueCtrl) = 1, "S", "N")
            loc_oP2.txt_4c_Difpes.Value          = TRANSFORM(loc_oBO.this_nDifPeso)
            loc_oP2.txt_4c_Adicional.Value       = loc_oBO.this_nAdicional

            *-- Page2: Sitef / Bonus / Transporte
            loc_oP2.txt_4c_EmpSitef.Value        = loc_oBO.this_cEmpSitef
            loc_oP2.txt_4c__TpTrans.Value        = TRANSFORM(loc_oBO.this_nTpTrans)
            loc_oP2.txt_4c_PercCreds.Value       = loc_oBO.this_nPercCreds
            loc_oP2.txt_4c_PerComis.Value        = loc_oBO.this_nPerComis
            loc_oP2.obj_4c_Opc_comis.Value       = loc_oBO.this_nOpcComis
            loc_oP2.obj_4c_OPTCALCCUSTOS.Value   = loc_oBO.this_nCalcCustos
            loc_oP2.obj_4c_OPT_ALTTRANS.Value    = loc_oBO.this_nAltTrans
            loc_oP2.obj_4c_Op_blqdt.Value        = loc_oBO.this_nBlqDatas
            loc_oP2.obj_4c_Optiongroup1.Value    = loc_oBO.this_nBriefing
            loc_oP2.obj_4c_Optiongroup2.Value    = loc_oBO.this_nEcommerce

            *-- Page2: Empresa OS / SEDEX / Sub
            loc_oP2.txt_4c_EmpBal.Value          = loc_oBO.this_cEmpBal
            loc_oP2.txt_4c_TempoSubn.Value       = loc_oBO.this_nTempoSub
            loc_oP2.txt_4c_Dope_int.Value        = loc_oBO.this_cDopInt
            loc_oP2.txt_4c_DAC.Value             = loc_oBO.this_cDac
            loc_oP2.txt_4c_Banco.Value           = loc_oBO.this_cBanco
            loc_oP2.txt_4c_Agenc.Value           = loc_oBO.this_cAgencia
            loc_oP2.txt_4c_Conta.Value           = loc_oBO.this_cConta
            loc_oP2.txt_4c_Contrato.Value        = loc_oBO.this_cContratoDef
            loc_oP2.txt_4c_Agencia.Value         = loc_oBO.this_cAgenciaSedex
            loc_oP2.txt_4c_Cartao.Value          = loc_oBO.this_cCartaoSedex

            *-- Page2: Email Padrao
            loc_oP2.cnt_4c_EmailPad.txt_4c_Servs.Value  = loc_oBO.this_cSmtpEmail
            loc_oP2.cnt_4c_EmailPad.txt_4c_Porta.Value  = loc_oBO.this_nPortaEmail
            loc_oP2.cnt_4c_EmailPad.txt_4c_Email.Value  = loc_oBO.this_cEmailPad
            loc_oP2.cnt_4c_EmailPad.txt_4c_Senhas.Value = loc_oBO.this_cSenhaEmail

            *-- Page2: Distribuicao / CDL
            loc_oP2.txt_4c_Saicol.Value          = loc_oBO.this_cSaiCol
            loc_oP2.txt_4c_Cdlsenhas.Value       = loc_oBO.this_cCdlSenha

            *-- Page3: CFOP / Moeda / Mrcf
            loc_oP3.txt_4c_Mctotal.Value         = loc_oBO.this_cMcTotal
            loc_oP3.txt_4c_Cfo_Int.Value         = loc_oBO.this_cCfoInt
            loc_oP3.txt_4c_Mrcf.Value            = loc_oBO.this_nProxMrcf

            *-- Page3: Grupos e Contas (Orig)
            loc_oP3.txt_4c__GRUPOO.Value         = loc_oBO.this_cGrupoIcmsOrig
            loc_oP3.txt_4c__CONTAO.Value         = loc_oBO.this_cContaIcmsOrig
            loc_oP3.txt_4c__GRUICMO.Value        = loc_oBO.this_cGrupoIcmsDeb
            loc_oP3.txt_4c__CONICMO.Value        = loc_oBO.this_cContaIcmsDeb
            loc_oP3.txt_4c__GRUIPIO.Value        = loc_oBO.this_cGrupoIpi
            loc_oP3.txt_4c__CONIPIO.Value        = loc_oBO.this_cContaIpi
            loc_oP3.txt_4c__GRUPISO.Value        = loc_oBO.this_cGrupoPis
            loc_oP3.txt_4c__CONPISO.Value        = loc_oBO.this_cContaPis
            loc_oP3.txt_4c__GRUCONO.Value        = loc_oBO.this_cGrupoCofins
            loc_oP3.txt_4c__CONCONO.Value        = loc_oBO.this_cContaCofins

            *-- Page3: Grupos e Contas (Dev)
            loc_oP3.txt_4c__GRUPOD.Value         = loc_oBO.this_cGrupoIcmsDevOrig
            loc_oP3.txt_4c__CONTAD.Value         = loc_oBO.this_cContaIcmsDevOrig
            loc_oP3.txt_4c__GRUICMD.Value        = loc_oBO.this_cGrupoIcmsDevDeb
            loc_oP3.txt_4c__CONICMD.Value        = loc_oBO.this_cContaIcmsDevDeb
            loc_oP3.txt_4c__GRUIPID.Value        = loc_oBO.this_cGrupoIpiDev
            loc_oP3.txt_4c__CONIPID.Value        = loc_oBO.this_cContaIpiDev
            loc_oP3.txt_4c__GRUPISD.Value        = loc_oBO.this_cGrupoPisDev
            loc_oP3.txt_4c__CONPISD.Value        = loc_oBO.this_cContaPisDev
            loc_oP3.txt_4c__GRUCOND.Value        = loc_oBO.this_cGrupoCofDev
            loc_oP3.txt_4c__CONCOND.Value        = loc_oBO.this_cContaCofDev

            *-- Page3: Config Fiscais
            loc_oP3.txt_4c__PORCPIS.Value        = loc_oBO.this_nPorcPis
            loc_oP3.txt_4c__PORCCONS.Value       = loc_oBO.this_nPorcCons
            loc_oP3.txt_4c_Perfil.Value          = loc_oBO.this_cPerfil
            loc_oP3.txt_4c__indicas.Value        = TRANSFORM(loc_oBO.this_nIndica)
            loc_oP3.txt_4c_REGTRIB.Value         = TRANSFORM(loc_oBO.this_nRegTribCat44)
            loc_oP3.txt_4c_Ccustos.Value         = loc_oBO.this_cCcustos
            loc_oP3.cbo_4c_CB_TIPOEFD.ListIndex  = IIF(BETWEEN(VAL(loc_oBO.this_cTipoEfd), 1, loc_oP3.cbo_4c_CB_TIPOEFD.ListCount), VAL(loc_oBO.this_cTipoEfd), 0)
            loc_oP3.txt_4c_RegEsps.Value         = loc_oBO.this_cRegEsp
            loc_oP3.txt_4c__CodOper.Value        = loc_oBO.this_cCodOper
            loc_oP3.txt_4c_Codigo.Value          = loc_oBO.this_cCodSMun

            *-- Page3: Email NF-e
            loc_oP3.txt_4c_Servs.Value           = loc_oBO.this_cSmtpNfe
            loc_oP3.txt_4c_Porta.Value           = loc_oBO.this_nPortaNfe
            loc_oP3.txt_4c_Emailnfe.Value        = loc_oBO.this_cEmailNfe
            loc_oP3.txt_4c_Senhas.Value          = loc_oBO.this_cSenhaNfe
            loc_oP3.txt_4c_Pastas.Value          = loc_oBO.this_cPastaEmail
            loc_oP3.obj_4c_Get_textonfe.Value    = loc_oBO.this_cTextoNfe
            loc_oP3.obj_4c_Get_textopaf.Value    = loc_oBO.this_cTextoPaf
            loc_oP3.txt_4c_Logo.Value            = loc_oBO.this_cLogo
            loc_oP3.txt_4c_PastaFci.Value        = loc_oBO.this_cPastaFci

            *-- Page4: NFC-e
            loc_oP4.txt_4c__chavep.Value         = loc_oBO.this_cChaveParceiro
            loc_oP4.txt_4c__chavec.Value         = loc_oBO.this_cChaveContrib
            loc_oP4.txt_4c__csc.Value            = loc_oBO.this_cCsc

            *-- descricoes das contas fiscais, imagens e marca dos lookups
            THIS.CarregarDescricoesFiscais()
            THIS.ExibirImagensEmpresa()
            THIS.MarcarCamposValidados()

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.BOParaForm")
        ENDTRY
    ENDPROC

    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oP1, loc_oP2, loc_oP3, loc_oP4
        TRY
            loc_oP1 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page1
            loc_oP2 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2
            loc_oP3 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3
            loc_oP4 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page4

            *-- Page1
            loc_oP1.txt_4c_Codigo.Value          = ""
            loc_oP1.txt_4c_Numero.Value          = ""
            loc_oP1.obj_4c_OpcaoCPFCGC.Value     = 2
            loc_oP1.txt_4c_Cgc.Value             = ""
            loc_oP1.txt_4c_IES.Value             = ""
            loc_oP1.cbo_4c_FWCOMBO1.ListIndex    = 0
            loc_oP1.txt_4c_Razsoc.Value          = ""
            loc_oP1.txt_4c_Empr.Value            = ""
            loc_oP1.txt_4c_Nome.Value            = ""
            loc_oP1.txt_4c_IMS.Value             = ""
            loc_oP1.txt_4c_CNAE.Value            = ""
            loc_oP1.txt_4c_Resp.Value            = ""
            loc_oP1.txt_4c_Cargo.Value           = ""
            loc_oP1.txt_4c_Postofiscal.Value     = ""
            loc_oP1.txt_4c_EAN13.Value           = ""
            loc_oP1.txt_4c_CEstoque.Value        = ""
            loc_oP1.txt_4c__GRUPOC.Value         = ""
            loc_oP1.txt_4c__CONTAC.Value         = ""
            loc_oP1.txt_4c_CONTARLS.Value        = ""
            loc_oP1.txt_4c_CodEmpresa.Value      = ""
            loc_oP1.chk_4c_ChkAnaVends.Value     = 0
            loc_oP1.txt_4c_CodRepres.Value       = ""
            loc_oP1.txt_4c_Grupo.Value           = ""
            loc_oP1.txt_4c_Class.Value           = ""
            loc_oP1.chk_4c_ChkEsc.Value          = 0
            loc_oP1.txt_4c_Cep.Value             = ""
            loc_oP1.txt_4c_Pais.Value            = ""
            loc_oP1.txt_4c_4.Value               = ""
            loc_oP1.txt_4c_End.Value             = ""
            loc_oP1.txt_4c_3.Value               = ""
            loc_oP1.txt_4c_Comp.Value            = ""
            loc_oP1.txt_4c_Bairro.Value          = ""
            loc_oP1.txt_4c_Cid.Value             = ""
            loc_oP1.txt_4c_Est.Value             = ""
            loc_oP1.txt_4c_REGIAOS.Value         = ""
            loc_oP1.txt_4c_Tel1.Value            = ""
            loc_oP1.txt_4c_Tel2.Value            = ""
            loc_oP1.txt_4c_Fax.Value             = ""
            loc_oP1.txt_4c__emails.Value         = ""
            loc_oP1.txt_4c_DTCADAS.Value         = {}
            loc_oP1.txt_4c_NUMPROTBX.Value       = ""
            loc_oP1.txt_4c_DTPROTBX.Value        = {}
            loc_oP1.txt_4c_DTENCERRAS.Value      = {}
            loc_oP1.cbo_4c_CmbRegime.ListIndex   = 0
            loc_oP1.txt_4c_DTINIOPS.Value        = {}
            loc_oP1.txt_4c_Fwget1.Value          = 0
            loc_oP1.txt_4c_MIR.Value             = 0
            loc_oP1.txt_4c_MCSLL.Value           = 0
            loc_oP1.txt_4c_MPIS.Value            = 0
            loc_oP1.txt_4c_MCOFINS.Value         = 0
            loc_oP1.txt_4c_SIR.Value             = 0
            loc_oP1.txt_4c_SCSLL.Value           = 0
            loc_oP1.txt_4c_SPIS.Value            = 0
            loc_oP1.txt_4c_SCOFINS.Value         = 0
            loc_oP1.txt_4c_AIR.Value             = 0
            loc_oP1.txt_4c_ACSLL.Value           = 0
            loc_oP1.cnt_4c_DeOlho.opt_4c_MostraImp.Value  = 0
            loc_oP1.cnt_4c_DeOlho.opt_4c_MostraPara.Value = 0
            loc_oP1.cnt_4c_DeOlho.txt_4c_Fwget3.Value     = 0
            loc_oP1.cnt_4c_Alerta.txt_4c_Servs.Value    = ""
            loc_oP1.cnt_4c_Alerta.txt_4c_Porta.Value    = ""
            loc_oP1.cnt_4c_Alerta.txt_4c_Emailnfe.Value = ""
            loc_oP1.cnt_4c_Alerta.txt_4c_Senhas.Value   = ""

            *-- Page2
            loc_oP2.txt_4c_Impc.Value            = ""
            loc_oP2.txt_4c_Caraut.Value          = ""
            loc_oP2.txt_4c_Etiqprod.Value        = ""
            loc_oP2.obj_4c_Memo_boleto.Value     = ""
            loc_oP2.txt_4c_Tipoof.Value          = ""
            loc_oP2.obj_4c_GetPPLinha1s.Value    = ""
            loc_oP2.obj_4c_GetPPlinha2s.Value    = ""
            loc_oP2.txt_4c__CodServs.Value       = ""
            loc_oP2.txt_4c_Dservs.Value          = ""
            loc_oP2.txt_4c_Estoque.Value         = ""
            loc_oP2.txt_4c_Difpes.Value          = ""
            loc_oP2.txt_4c_Adicional.Value       = 0
            loc_oP2.txt_4c_EmpSitef.Value        = ""
            loc_oP2.txt_4c__TpTrans.Value        = ""
            loc_oP2.txt_4c_PercCreds.Value       = 0
            loc_oP2.txt_4c_PerComis.Value        = 0
            loc_oP2.txt_4c_EmpBal.Value          = ""
            loc_oP2.txt_4c_TempoSubn.Value       = 0
            loc_oP2.txt_4c_Dope_int.Value        = ""
            loc_oP2.txt_4c_DAC.Value             = ""
            loc_oP2.txt_4c_Banco.Value           = ""
            loc_oP2.txt_4c_Agenc.Value           = ""
            loc_oP2.txt_4c_Conta.Value           = ""
            loc_oP2.txt_4c_Contrato.Value        = ""
            loc_oP2.txt_4c_Agencia.Value         = ""
            loc_oP2.txt_4c_Cartao.Value          = ""
            loc_oP2.cnt_4c_EmailPad.txt_4c_Servs.Value  = ""
            loc_oP2.cnt_4c_EmailPad.txt_4c_Porta.Value  = 0
            loc_oP2.cnt_4c_EmailPad.txt_4c_Email.Value  = ""
            loc_oP2.cnt_4c_EmailPad.txt_4c_Senhas.Value = ""
            loc_oP2.txt_4c_Saicol.Value          = ""
            loc_oP2.txt_4c_Cdlsenhas.Value       = ""

            *-- Page3
            loc_oP3.txt_4c_Mctotal.Value         = ""
            loc_oP3.txt_4c_Cfo_Int.Value         = ""
            loc_oP3.txt_4c_Mrcf.Value            = 1
            loc_oP3.txt_4c__GRUPOO.Value         = ""
            loc_oP3.txt_4c__CONTAO.Value         = ""
            loc_oP3.txt_4c__GRUICMO.Value        = ""
            loc_oP3.txt_4c__CONICMO.Value        = ""
            loc_oP3.txt_4c__GRUIPIO.Value        = ""
            loc_oP3.txt_4c__CONIPIO.Value        = ""
            loc_oP3.txt_4c__GRUPISO.Value        = ""
            loc_oP3.txt_4c__CONPISO.Value        = ""
            loc_oP3.txt_4c__GRUCONO.Value        = ""
            loc_oP3.txt_4c__CONCONO.Value        = ""
            loc_oP3.txt_4c__GRUPOD.Value         = ""
            loc_oP3.txt_4c__CONTAD.Value         = ""
            loc_oP3.txt_4c__GRUICMD.Value        = ""
            loc_oP3.txt_4c__CONICMD.Value        = ""
            loc_oP3.txt_4c__GRUIPID.Value        = ""
            loc_oP3.txt_4c__CONIPID.Value        = ""
            loc_oP3.txt_4c__GRUPISD.Value        = ""
            loc_oP3.txt_4c__CONPISD.Value        = ""
            loc_oP3.txt_4c__GRUCOND.Value        = ""
            loc_oP3.txt_4c__CONCOND.Value        = ""
            loc_oP3.txt_4c__PORCPIS.Value        = 0
            loc_oP3.txt_4c__PORCCONS.Value       = 0
            loc_oP3.txt_4c_Perfil.Value          = ""
            loc_oP3.txt_4c__indicas.Value        = ""
            loc_oP3.txt_4c_REGTRIB.Value         = ""
            loc_oP3.txt_4c_Ccustos.Value         = ""
            loc_oP3.cbo_4c_CB_TIPOEFD.ListIndex  = 0
            loc_oP3.txt_4c_RegEsps.Value         = ""
            loc_oP3.txt_4c__CodOper.Value        = ""
            loc_oP3.txt_4c_Codigo.Value          = ""
            loc_oP3.txt_4c_Servs.Value           = ""
            loc_oP3.txt_4c_Porta.Value           = 0
            loc_oP3.txt_4c_Emailnfe.Value        = ""
            loc_oP3.txt_4c_Senhas.Value          = ""
            loc_oP3.txt_4c_Pastas.Value          = ""
            loc_oP3.obj_4c_Get_textonfe.Value    = ""
            loc_oP3.obj_4c_Get_textopaf.Value    = ""
            loc_oP3.txt_4c_Logo.Value            = ""
            loc_oP3.txt_4c_PastaFci.Value        = ""

            *-- Page4
            loc_oP4.txt_4c__chavep.Value         = ""
            loc_oP4.txt_4c__chavec.Value         = ""
            loc_oP4.txt_4c__csc.Value            = ""

            THIS.ExibirImagensEmpresa()
            THIS.MarcarCamposValidados()

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.LimparCampos")
        ENDTRY
    ENDPROC

    PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oP1, loc_oP2, loc_oP3, loc_oP4
        TRY
            loc_oP1 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page1
            loc_oP2 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2
            loc_oP3 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3
            loc_oP4 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page4

            *-- Page1
            loc_oP1.txt_4c_Codigo.ReadOnly       = !par_lHabilitar
            loc_oP1.txt_4c_Numero.ReadOnly       = !par_lHabilitar
            loc_oP1.txt_4c_Cgc.ReadOnly          = !par_lHabilitar
            loc_oP1.txt_4c_IES.ReadOnly          = !par_lHabilitar
            loc_oP1.txt_4c_Razsoc.ReadOnly       = !par_lHabilitar
            loc_oP1.txt_4c_Empr.ReadOnly         = !par_lHabilitar
            loc_oP1.txt_4c_Nome.ReadOnly         = !par_lHabilitar
            loc_oP1.txt_4c_IMS.ReadOnly          = !par_lHabilitar
            loc_oP1.txt_4c_CNAE.ReadOnly         = !par_lHabilitar
            loc_oP1.txt_4c_Resp.ReadOnly         = !par_lHabilitar
            loc_oP1.txt_4c_Cargo.ReadOnly        = !par_lHabilitar
            loc_oP1.txt_4c_Postofiscal.ReadOnly  = !par_lHabilitar
            loc_oP1.txt_4c_EAN13.ReadOnly        = !par_lHabilitar
            loc_oP1.txt_4c_CEstoque.ReadOnly     = !par_lHabilitar
            loc_oP1.txt_4c__GRUPOC.ReadOnly      = !par_lHabilitar
            loc_oP1.txt_4c__CONTAC.ReadOnly      = !par_lHabilitar
            loc_oP1.txt_4c_CONTARLS.ReadOnly     = !par_lHabilitar
            loc_oP1.txt_4c_CodEmpresa.ReadOnly   = !par_lHabilitar
            loc_oP1.txt_4c_CodRepres.ReadOnly    = !par_lHabilitar
            loc_oP1.txt_4c_Grupo.ReadOnly        = !par_lHabilitar
            loc_oP1.txt_4c_Class.ReadOnly        = !par_lHabilitar
            loc_oP1.txt_4c_Cep.ReadOnly          = !par_lHabilitar
            loc_oP1.txt_4c_Pais.ReadOnly         = !par_lHabilitar
            loc_oP1.txt_4c_4.ReadOnly            = !par_lHabilitar
            loc_oP1.txt_4c_End.ReadOnly          = !par_lHabilitar
            loc_oP1.txt_4c_3.ReadOnly            = !par_lHabilitar
            loc_oP1.txt_4c_Comp.ReadOnly         = !par_lHabilitar
            loc_oP1.txt_4c_Bairro.ReadOnly       = !par_lHabilitar
            loc_oP1.txt_4c_Cid.ReadOnly          = !par_lHabilitar
            loc_oP1.txt_4c_Est.ReadOnly          = !par_lHabilitar
            loc_oP1.txt_4c_REGIAOS.ReadOnly      = !par_lHabilitar
            loc_oP1.txt_4c_Tel1.ReadOnly         = !par_lHabilitar
            loc_oP1.txt_4c_Tel2.ReadOnly         = !par_lHabilitar
            loc_oP1.txt_4c_Fax.ReadOnly          = !par_lHabilitar
            loc_oP1.txt_4c__emails.ReadOnly      = !par_lHabilitar
            loc_oP1.txt_4c_DTCADAS.ReadOnly      = !par_lHabilitar
            loc_oP1.txt_4c_NUMPROTBX.ReadOnly    = !par_lHabilitar
            loc_oP1.txt_4c_DTPROTBX.ReadOnly     = !par_lHabilitar
            loc_oP1.txt_4c_DTENCERRAS.ReadOnly   = !par_lHabilitar
            loc_oP1.txt_4c_DTINIOPS.ReadOnly     = !par_lHabilitar
            loc_oP1.txt_4c_Fwget1.ReadOnly       = !par_lHabilitar
            loc_oP1.txt_4c_MIR.ReadOnly          = !par_lHabilitar
            loc_oP1.txt_4c_MCSLL.ReadOnly        = !par_lHabilitar
            loc_oP1.txt_4c_MPIS.ReadOnly         = !par_lHabilitar
            loc_oP1.txt_4c_MCOFINS.ReadOnly      = !par_lHabilitar
            loc_oP1.txt_4c_SIR.ReadOnly          = !par_lHabilitar
            loc_oP1.txt_4c_SCSLL.ReadOnly        = !par_lHabilitar
            loc_oP1.txt_4c_SPIS.ReadOnly         = !par_lHabilitar
            loc_oP1.txt_4c_SCOFINS.ReadOnly      = !par_lHabilitar
            loc_oP1.txt_4c_AIR.ReadOnly          = !par_lHabilitar
            loc_oP1.txt_4c_ACSLL.ReadOnly        = !par_lHabilitar
            *-- CntDeOlho (legado: When = INSERIR/ALTERAR)
            loc_oP1.cnt_4c_DeOlho.opt_4c_MostraImp.Enabled  = par_lHabilitar
            loc_oP1.cnt_4c_DeOlho.opt_4c_MostraPara.Enabled = par_lHabilitar
            loc_oP1.cnt_4c_DeOlho.txt_4c_Fwget3.ReadOnly    = !par_lHabilitar
            loc_oP1.cnt_4c_Alerta.txt_4c_Servs.ReadOnly    = !par_lHabilitar
            loc_oP1.cnt_4c_Alerta.txt_4c_Porta.ReadOnly    = !par_lHabilitar
            loc_oP1.cnt_4c_Alerta.txt_4c_Emailnfe.ReadOnly = !par_lHabilitar
            loc_oP1.cnt_4c_Alerta.txt_4c_Senhas.ReadOnly   = !par_lHabilitar

            *-- Page2
            loc_oP2.txt_4c_Impc.ReadOnly         = !par_lHabilitar
            loc_oP2.txt_4c_Caraut.ReadOnly       = !par_lHabilitar
            loc_oP2.txt_4c_Etiqprod.ReadOnly     = !par_lHabilitar
            loc_oP2.txt_4c_Tipoof.ReadOnly       = !par_lHabilitar
            loc_oP2.txt_4c__CodServs.ReadOnly    = !par_lHabilitar
            loc_oP2.txt_4c_Dservs.ReadOnly       = !par_lHabilitar
            loc_oP2.txt_4c_Estoque.ReadOnly      = !par_lHabilitar
            loc_oP2.txt_4c_Difpes.ReadOnly       = !par_lHabilitar
            loc_oP2.txt_4c_Adicional.ReadOnly    = !par_lHabilitar
            loc_oP2.txt_4c_EmpSitef.ReadOnly     = !par_lHabilitar
            loc_oP2.txt_4c__TpTrans.ReadOnly     = !par_lHabilitar
            loc_oP2.txt_4c_PercCreds.ReadOnly    = !par_lHabilitar
            loc_oP2.txt_4c_PerComis.ReadOnly     = !par_lHabilitar
            loc_oP2.txt_4c_EmpBal.ReadOnly       = !par_lHabilitar
            loc_oP2.txt_4c_TempoSubn.ReadOnly    = !par_lHabilitar
            loc_oP2.txt_4c_Dope_int.ReadOnly     = !par_lHabilitar
            loc_oP2.txt_4c_DAC.ReadOnly          = !par_lHabilitar
            loc_oP2.txt_4c_Banco.ReadOnly        = !par_lHabilitar
            loc_oP2.txt_4c_Agenc.ReadOnly        = !par_lHabilitar
            loc_oP2.txt_4c_Conta.ReadOnly        = !par_lHabilitar
            loc_oP2.txt_4c_Contrato.ReadOnly     = !par_lHabilitar
            loc_oP2.txt_4c_Agencia.ReadOnly      = !par_lHabilitar
            loc_oP2.txt_4c_Cartao.ReadOnly       = !par_lHabilitar
            loc_oP2.cnt_4c_EmailPad.txt_4c_Servs.ReadOnly  = !par_lHabilitar
            loc_oP2.cnt_4c_EmailPad.txt_4c_Porta.ReadOnly  = !par_lHabilitar
            loc_oP2.cnt_4c_EmailPad.txt_4c_Email.ReadOnly  = !par_lHabilitar
            loc_oP2.cnt_4c_EmailPad.txt_4c_Senhas.ReadOnly = !par_lHabilitar
            loc_oP2.txt_4c_Saicol.ReadOnly       = !par_lHabilitar
            loc_oP2.txt_4c_Cdlsenhas.ReadOnly    = !par_lHabilitar

            *-- Page3
            loc_oP3.txt_4c_Mctotal.ReadOnly      = !par_lHabilitar
            loc_oP3.txt_4c_Cfo_Int.ReadOnly      = !par_lHabilitar
            loc_oP3.txt_4c_Mrcf.ReadOnly         = !par_lHabilitar
            loc_oP3.txt_4c__GRUPOO.ReadOnly      = !par_lHabilitar
            loc_oP3.txt_4c__CONTAO.ReadOnly      = !par_lHabilitar
            loc_oP3.txt_4c__GRUICMO.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__CONICMO.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__GRUIPIO.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__CONIPIO.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__GRUPISO.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__CONPISO.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__GRUCONO.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__CONCONO.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__GRUPOD.ReadOnly      = !par_lHabilitar
            loc_oP3.txt_4c__CONTAD.ReadOnly      = !par_lHabilitar
            loc_oP3.txt_4c__GRUICMD.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__CONICMD.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__GRUIPID.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__CONIPID.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__GRUPISD.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__CONPISD.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__GRUCOND.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__CONCOND.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__PORCPIS.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c__PORCCONS.ReadOnly    = !par_lHabilitar
            loc_oP3.txt_4c_Perfil.ReadOnly       = !par_lHabilitar
            loc_oP3.txt_4c__indicas.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c_REGTRIB.ReadOnly      = !par_lHabilitar
            loc_oP3.txt_4c_Ccustos.ReadOnly      = !par_lHabilitar
            loc_oP3.txt_4c_RegEsps.ReadOnly      = !par_lHabilitar
            loc_oP3.txt_4c__CodOper.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c_Codigo.ReadOnly       = !par_lHabilitar
            loc_oP3.txt_4c_Servs.ReadOnly        = !par_lHabilitar
            loc_oP3.txt_4c_Porta.ReadOnly        = !par_lHabilitar
            loc_oP3.txt_4c_Emailnfe.ReadOnly     = !par_lHabilitar
            loc_oP3.txt_4c_Senhas.ReadOnly       = !par_lHabilitar
            loc_oP3.txt_4c_Pastas.ReadOnly       = !par_lHabilitar
            loc_oP3.txt_4c_Logo.ReadOnly         = !par_lHabilitar
            loc_oP3.txt_4c_PastaFci.ReadOnly     = !par_lHabilitar

            *-- Page4
            loc_oP4.txt_4c__chavep.ReadOnly      = !par_lHabilitar
            loc_oP4.txt_4c__chavec.ReadOnly      = !par_lHabilitar
            loc_oP4.txt_4c__csc.ReadOnly         = !par_lHabilitar

            *-- When do legado nas descricoes e botoes das abas (depende do modo)
            THIS.AtualizarEdicaoAbas()

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.HabilitarCampos")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ConfigurarSubPage1 - Adiciona campos da Page1: identificacao ate separador
    * Cobre: chkEsc, Codigo, Numero, CPF/CNPJ, CGC, IE, Situacao,
    *        RazaoSocial, IM, NomeReduzido, NomeFantasia, CNAE, GrupoEmp,
    *        Responsavel, PostoFiscal, ClassificacaoEmp, Cargo, EAN13, CEstoque,
    *        GrupoCOTEP, ContaCOTEP, ContaXEmp, CodInterno, AnaVends, CodRegional
    *===========================================================================
    PROCEDURE ConfigurarSubPage1(par_oPagina)
        LOCAL loc_oCnt
        loc_oCnt = par_oPagina.cnt_4c_Page1

        *-- CheckBox Escritorio
        loc_oCnt.AddObject("chk_4c_ChkEsc", "CheckBox")
        WITH loc_oCnt.chk_4c_ChkEsc
            .Top      = 118
            .Left     = 911
            .Width    = 65
            .Height   = 15
            .Caption  = "Escrit" + CHR(243) + "rio"
            .Value    = 0
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Linha 1: Codigo / Numero / CPF-CNPJ / CGC / IE / Situacao
        loc_oCnt.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oCnt.lbl_4c_Label1
            .Top      = 139
            .Left     = 95
            .Width    = 42
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "C" + CHR(243) + "digo :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Codigo", "TextBox")
        WITH loc_oCnt.txt_4c_Codigo
            .Top      = 135
            .Left     = 139
            .Width    = 31
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .Format = "!K"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label24", "Label")
        WITH loc_oCnt.lbl_4c_Label24
            .Top      = 139
            .Left     = 176
            .Width    = 46
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "N" + CHR(250) + "mero :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Numero", "TextBox")
        WITH loc_oCnt.txt_4c_Numero
            .Top      = 135
            .Left     = 232
            .Width    = 31
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "999"
        ENDWITH

        loc_oCnt.AddObject("obj_4c_OpcaoCPFCGC", "OptionGroup")
        WITH loc_oCnt.obj_4c_OpcaoCPFCGC
            .Top         = 137
            .Left        = 269
            .Width       = 99
            .Height      = 20
            .ButtonCount = 2
            .Value       = 2
            .BackStyle   = 0
            .BorderStyle = 0
            .Visible     = .T.
            WITH .Buttons(1)
                .Caption  = "CPF"
                .Value    = 0
                .Top      = 0
                .Left     = 0
                .Width    = 47
                .Height   = 20
                .AutoSize = .F.
            ENDWITH
            WITH .Buttons(2)
                .Caption  = "CNPJ"
                .Value    = 0
                .Top      = 0
                .Left     = 49
                .Width    = 50
                .Height   = 20
                .AutoSize = .F.
                .FontName = "Tahoma"
                .FontSize = 8
            ENDWITH
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Cgc", "TextBox")
        WITH loc_oCnt.txt_4c_Cgc
            .Top      = 135
            .Left     = 367
            .Width    = 132
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.999.999/9999-99"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label23", "Label")
        WITH loc_oCnt.lbl_4c_Label23
            .Top      = 141
            .Left     = 567
            .Width    = 19
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "IE :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_IES", "TextBox")
        WITH loc_oCnt.txt_4c_IES
            .Top      = 137
            .Left     = 588
            .Width    = 115
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label26", "Label")
        WITH loc_oCnt.lbl_4c_Label26
            .Top      = 141
            .Left     = 809
            .Width    = 75
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Situa" + CHR(231) + CHR(227) + "o :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("cbo_4c_FWCOMBO1", "ComboBox")
        WITH loc_oCnt.cbo_4c_FWCOMBO1
            .Top           = 137
            .Left          = 861
            .Width         = 115
            .Height        = 22
            .RowSourceType = 1
            .RowSource     = "A,I"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .Visible       = .T.
        ENDWITH

        *-- Linha 2: Razao Social / IM / Nome Reduzido
        loc_oCnt.AddObject("lbl_4c_Label16", "Label")
        WITH loc_oCnt.lbl_4c_Label16
            .Top      = 164
            .Left     = 68
            .Width    = 100
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Raz" + CHR(227) + "o Social :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Razsoc", "TextBox")
        WITH loc_oCnt.txt_4c_Razsoc
            .Top      = 160
            .Left     = 139
            .Width    = 360
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .Format = "K!"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label34", "Label")
        WITH loc_oCnt.lbl_4c_Label34
            .Top      = 166
            .Left     = 565
            .Width    = 21
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "IM :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_IMS", "TextBox")
        WITH loc_oCnt.txt_4c_IMS
            .Top      = 162
            .Left     = 588
            .Width    = 115
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oCnt.lbl_4c_Label15
            .Top      = 166
            .Left     = 776
            .Width    = 110
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Nome Reduzido :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Empr", "TextBox")
        WITH loc_oCnt.txt_4c_Empr
            .Top      = 162
            .Left     = 861
            .Width    = 115
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Linha 3: Nome Fantasia / CNAE / Grupo Empresarial
        loc_oCnt.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oCnt.lbl_4c_Label2
            .Top      = 189
            .Left     = 57
            .Width    = 110
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Nome Fantasia :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Nome", "TextBox")
        WITH loc_oCnt.txt_4c_Nome
            .Top      = 185
            .Left     = 139
            .Width    = 360
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .Format = "K!"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oCnt.lbl_4c_Label5
            .Top      = 191
            .Left     = 550
            .Width    = 36
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "CNAE :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_CNAE", "TextBox")
        WITH loc_oCnt.txt_4c_CNAE
            .Top      = 187
            .Left     = 588
            .Width    = 115
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label29", "Label")
        WITH loc_oCnt.lbl_4c_Label29
            .Top      = 191
            .Left     = 763
            .Width    = 130
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Grupo Empresarial :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Grupo", "TextBox")
        WITH loc_oCnt.txt_4c_Grupo
            .Top      = 187
            .Left     = 861
            .Width    = 115
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "!!!!!!!!!!!!!!!"
            .Format = "K!"
        ENDWITH
        BINDEVENT(loc_oCnt.txt_4c_Grupo, "KeyPress", THIS, "KeyPressGrupoEmp")

        *-- Linha 4: Responsavel / Posto Fiscal / Classificacao Empresarial
        loc_oCnt.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oCnt.lbl_4c_Label3
            .Top      = 213
            .Left     = 67
            .Width    = 70
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Respons" + CHR(225) + "vel :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Resp", "TextBox")
        WITH loc_oCnt.txt_4c_Resp
            .Top      = 210
            .Left     = 139
            .Width    = 360
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label25", "Label")
        WITH loc_oCnt.lbl_4c_Label25
            .Top      = 216
            .Left     = 521
            .Width    = 65
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Posto Fiscal :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Postofiscal", "TextBox")
        WITH loc_oCnt.txt_4c_Postofiscal
            .Top      = 212
            .Left     = 588
            .Width    = 115
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label30", "Label")
        WITH loc_oCnt.lbl_4c_Label30
            .Top      = 216
            .Left     = 731
            .Width    = 180
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Classifica" + CHR(231) + CHR(227) + "o Empresarial :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Class", "TextBox")
        WITH loc_oCnt.txt_4c_Class
            .Top      = 212
            .Left     = 861
            .Width    = 115
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "!!!!!!!!!!!!!!!"
            .Format = "K!"
        ENDWITH
        BINDEVENT(loc_oCnt.txt_4c_Class, "KeyPress", THIS, "KeyPressClassEmp")

        *-- Linha 5: Cargo Responsavel / EAN13 / Conta Estoque / CmdCtaCtg
        loc_oCnt.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oCnt.lbl_4c_Label4
            .Top      = 239
            .Left     = 35
            .Width    = 102
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Cargo Respons" + CHR(225) + "vel :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Cargo", "TextBox")
        WITH loc_oCnt.txt_4c_Cargo
            .Top      = 235
            .Left     = 139
            .Width    = 360
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label27", "Label")
        WITH loc_oCnt.lbl_4c_Label27
            .Top      = 241
            .Left     = 545
            .Width    = 41
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "EAN13 :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_EAN13", "TextBox")
        WITH loc_oCnt.txt_4c_EAN13
            .Top      = 237
            .Left     = 588
            .Width    = 115
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "9999999999999"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label52", "Label")
        WITH loc_oCnt.lbl_4c_Label52
            .Top      = 241
            .Left     = 764
            .Width    = 95
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Conta de Estoque :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_CEstoque", "TextBox")
        WITH loc_oCnt.txt_4c_CEstoque
            .Top      = 237
            .Left     = 861
            .Width    = 80
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .Format = "K!"
        ENDWITH

        loc_oCnt.AddObject("cmd_4c_CmdCtaCtg", "CommandButton")
        WITH loc_oCnt.cmd_4c_CmdCtaCtg
            .Top          = 237
            .Left         = 943
            .Width        = 46
            .Height       = 46
            .Caption      = "Contas"
            .Picture         = gc_4c_CaminhoIcones + "geral_contatos_60.jpg"
            .PicturePosition = 7
            .FontName        = "Comic Sans MS"
            .FontSize        = 7
            .FontBold        = .T.
            .FontItalic      = .T.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .Visible      = .T.
        ENDWITH
        BINDEVENT(loc_oCnt.cmd_4c_CmdCtaCtg, "Click", THIS, "CmdCtaCtgClick")

        *-- Linha 6: Grupo/Conta COTEP / Conta x Emp / Cod Interno / Regional
        loc_oCnt.AddObject("lbl_4c_Label32", "Label")
        WITH loc_oCnt.lbl_4c_Label32
            .Top      = 264
            .Left     = 30
            .Width    = 107
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Grupo/Conta COTEP :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__GRUPOC", "TextBox")
        WITH loc_oCnt.txt_4c__GRUPOC
            .Top      = 260
            .Left     = 139
            .Width    = 87
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH
        BINDEVENT(loc_oCnt.txt_4c__GRUPOC, "KeyPress", THIS, "KeyPressGrupoCC")

        loc_oCnt.AddObject("lbl_4c_Label21", "Label")
        WITH loc_oCnt.lbl_4c_Label21
            .Top      = 264
            .Left     = 228
            .Width    = 8
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "/"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CONTAC", "TextBox")
        WITH loc_oCnt.txt_4c__CONTAC
            .Top      = 260
            .Left     = 236
            .Width    = 87
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH
        BINDEVENT(loc_oCnt.txt_4c__CONTAC, "KeyPress", THIS, "KeyPressContaC")

        loc_oCnt.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oCnt.lbl_4c_Label6
            .Top      = 264
            .Left     = 328
            .Width    = 70
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Conta x Emp :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_CONTARLS", "TextBox")
        WITH loc_oCnt.txt_4c_CONTARLS
            .Top      = 260
            .Left     = 412
            .Width    = 87
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH
        BINDEVENT(loc_oCnt.txt_4c_CONTARLS, "KeyPress", THIS, "KeyPressContarls")

        loc_oCnt.AddObject("lbl_4c_Label46", "Label")
        WITH loc_oCnt.lbl_4c_Label46
            .Top      = 266
            .Left     = 521
            .Width    = 65
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Cod Interno :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_CodEmpresa", "TextBox")
        WITH loc_oCnt.txt_4c_CodEmpresa
            .Top      = 262
            .Left     = 588
            .Width    = 53
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label53", "Label")
        WITH loc_oCnt.lbl_4c_Label53
            .Top      = 266
            .Left     = 787
            .Width    = 72
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Cod Regional :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_CodRepres", "TextBox")
        WITH loc_oCnt.txt_4c_CodRepres
            .Top      = 262
            .Left     = 862
            .Width    = 48
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Linha 7: CEP / Pais / No Horas Fuso (top=292)
        loc_oCnt.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oCnt.lbl_4c_Label11
            .Top      = 296
            .Left     = 109
            .Width    = 28
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "CEP :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Cep", "TextBox")
        WITH loc_oCnt.txt_4c_Cep
            .Top      = 292
            .Left     = 139
            .Width    = 80
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99999-999"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label19", "Label")
        WITH loc_oCnt.lbl_4c_Label19
            .Top      = 296
            .Left     = 231
            .Width    = 28
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Pa" + CHR(237) + "s :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Pais", "TextBox")
        WITH loc_oCnt.txt_4c_Pais
            .Top      = 292
            .Left     = 261
            .Width    = 204
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oCnt.lbl_4c_Label7
            .Top      = 296
            .Left     = 523
            .Width    = 86
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "N" + CHR(186) + " Horas (Fuso) :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_4", "TextBox")
        WITH loc_oCnt.txt_4c_4
            .Top      = 292
            .Left     = 611
            .Width    = 80
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "999"
        ENDWITH

        *-- Linha 8: Endereco / Numero
        loc_oCnt.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oCnt.lbl_4c_Label8
            .Top      = 319
            .Left     = 83
            .Width    = 54
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Endere" + CHR(231) + "o :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_End", "TextBox")
        WITH loc_oCnt.txt_4c_End
            .Top      = 316
            .Left     = 139
            .Width    = 407
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label17", "Label")
        WITH loc_oCnt.lbl_4c_Label17
            .Top      = 319
            .Left     = 563
            .Width    = 46
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "N" + CHR(250) + "mero :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_3", "TextBox")
        WITH loc_oCnt.txt_4c_3
            .Top      = 316
            .Left     = 611
            .Width    = 80
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Linha 9: Complemento / Bairro
        loc_oCnt.AddObject("lbl_4c_Label20", "Label")
        WITH loc_oCnt.lbl_4c_Label20
            .Top      = 343
            .Left     = 63
            .Width    = 74
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Complemento :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Comp", "TextBox")
        WITH loc_oCnt.txt_4c_Comp
            .Top      = 340
            .Left     = 139
            .Width    = 240
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oCnt.lbl_4c_Label9
            .Top      = 344
            .Left     = 572
            .Width    = 37
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Bairro :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Bairro", "TextBox")
        WITH loc_oCnt.txt_4c_Bairro
            .Top      = 340
            .Left     = 611
            .Width    = 80
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Linha 10: Cidade / UF / Regiao
        loc_oCnt.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oCnt.lbl_4c_Label10
            .Top      = 368
            .Left     = 95
            .Width    = 42
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Cidade :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Cid", "TextBox")
        WITH loc_oCnt.txt_4c_Cid
            .Top      = 364
            .Left     = 139
            .Width    = 240
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label12", "Label")
        WITH loc_oCnt.lbl_4c_Label12
            .Top      = 368
            .Left     = 409
            .Width    = 22
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "UF :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Est", "TextBox")
        WITH loc_oCnt.txt_4c_Est
            .Top       = 364
            .Left      = 433
            .Width     = 25
            .Height    = 22
            .MaxLength = 2
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
            .InputMask = "AA"
        ENDWITH
        BINDEVENT(loc_oCnt.txt_4c_Est, "KeyPress", THIS, "KeyPressUF")

        loc_oCnt.AddObject("lbl_4c_Label38", "Label")
        WITH loc_oCnt.lbl_4c_Label38
            .Top      = 368
            .Left     = 567
            .Width    = 42
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Regi" + CHR(227) + "o :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_REGIAOS", "TextBox")
        WITH loc_oCnt.txt_4c_REGIAOS
            .Top      = 364
            .Left     = 611
            .Width    = 80
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH
        BINDEVENT(loc_oCnt.txt_4c_REGIAOS, "KeyPress", THIS, "KeyPressRegiao")

        *-- Linha 11: Telefones
        loc_oCnt.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oCnt.lbl_4c_Label13
            .Top      = 391
            .Left     = 81
            .Width    = 56
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Telefones :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Tel1", "TextBox")
        WITH loc_oCnt.txt_4c_Tel1
            .Top      = 388
            .Left     = 139
            .Width    = 183
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Tel2", "TextBox")
        WITH loc_oCnt.txt_4c_Tel2
            .Top      = 388
            .Left     = 324
            .Width    = 182
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Fax", "TextBox")
        WITH loc_oCnt.txt_4c_Fax
            .Top      = 388
            .Left     = 508
            .Width    = 183
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Linha 12: Email
        loc_oCnt.AddObject("lbl_4c_Label36", "Label")
        WITH loc_oCnt.lbl_4c_Label36
            .Top      = 415
            .Left     = 100
            .Width    = 37
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "e-mail :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__emails", "TextBox")
        WITH loc_oCnt.txt_4c__emails
            .Top      = 412
            .Left     = 139
            .Width    = 552
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Datas
        loc_oCnt.AddObject("lbl_4c_Label45", "Label")
        WITH loc_oCnt.lbl_4c_Label45
            .Top      = 449
            .Left     = 54
            .Width    = 83
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Cadastramento :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DTCADAS", "TextBox")
        WITH loc_oCnt.txt_4c_DTCADAS
            .Value     = {}
            .Format    = "E"
            .Alignment = 3
            .Top      = 445
            .Left     = 139
            .Width    = 80
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label49", "Label")
        WITH loc_oCnt.lbl_4c_Label49
            .Top      = 449
            .Left     = 254
            .Width    = 139
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Protocolo Baixa Fazend" + CHR(225) + "ria :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_NUMPROTBX", "TextBox")
        WITH loc_oCnt.txt_4c_NUMPROTBX
            .Top      = 445
            .Left     = 395
            .Width    = 66
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label50", "Label")
        WITH loc_oCnt.lbl_4c_Label50
            .Top      = 449
            .Left     = 488
            .Width    = 80
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Data Protocolo :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DTPROTBX", "TextBox")
        WITH loc_oCnt.txt_4c_DTPROTBX
            .Value     = {}
            .Format    = "E"
            .Alignment = 3
            .Top      = 445
            .Left     = 570
            .Width    = 80
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label48", "Label")
        WITH loc_oCnt.lbl_4c_Label48
            .Top      = 473
            .Left     = 61
            .Width    = 76
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Encerramento :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DTENCERRAS", "TextBox")
        WITH loc_oCnt.txt_4c_DTENCERRAS
            .Value     = {}
            .Format    = "E"
            .Alignment = 3
            .Top      = 469
            .Left     = 139
            .Width    = 80
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label5b", "Label")
        WITH loc_oCnt.lbl_4c_Label5b
            .Top      = 473
            .Left     = 300
            .Width    = 93
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Regime Tribut" + CHR(225) + "rio :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("cbo_4c_CmbRegime", "ComboBox")
        WITH loc_oCnt.cbo_4c_CmbRegime
            .Top           = 469
            .Left          = 395
            .Width         = 140
            .Height        = 22
            .RowSourceType = 1
            .RowSource     = "Simples Nacional,Lucro Presumido,Lucro Real,Lucro Arbitrado"
            .Style         = 2
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .Visible       = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label47", "Label")
        WITH loc_oCnt.lbl_4c_Label47
            .Top      = 498
            .Left     = 38
            .Width    = 99
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "In" + CHR(237) + "cio de Opera" + CHR(231) + CHR(227) + "o :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DTINIOPS", "TextBox")
        WITH loc_oCnt.txt_4c_DTINIOPS
            .Value     = {}
            .Format    = "E"
            .Alignment = 3
            .Top      = 494
            .Left     = 139
            .Width    = 80
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label51", "Label")
        WITH loc_oCnt.lbl_4c_Label51
            .Top      = 498
            .Left     = 264
            .Width    = 128
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Al" + CHR(237) + "quota Simples Nacional :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Fwget1", "TextBox")
        WITH loc_oCnt.txt_4c_Fwget1
            .Top      = 495
            .Left     = 395
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        *-- Bloco de aliquotas (Mercadorias / Servicos / Aliquotas)
        loc_oCnt.AddObject("lbl_4c_Label22", "Label")
        WITH loc_oCnt.lbl_4c_Label22
            .Top      = 472
            .Left     = 695
            .Width    = 70
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Mercadorias"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label40", "Label")
        WITH loc_oCnt.lbl_4c_Label40
            .Top      = 472
            .Left     = 813
            .Width    = 50
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Servi" + CHR(231) + "os"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label41", "Label")
        WITH loc_oCnt.lbl_4c_Label41
            .Top      = 472
            .Left     = 914
            .Width    = 60
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Al" + CHR(237) + "quotas"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label28", "Label")
        WITH loc_oCnt.lbl_4c_Label28
            .Top      = 495
            .Left     = 720
            .Width    = 15
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "IR"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label31", "Label")
        WITH loc_oCnt.lbl_4c_Label31
            .Top      = 518
            .Left     = 708
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "CSLL"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oCnt.lbl_4c_Label14
            .Top      = 541
            .Left     = 715
            .Width    = 20
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "PIS"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label18", "Label")
        WITH loc_oCnt.lbl_4c_Label18
            .Top      = 564
            .Left     = 693
            .Width    = 42
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "COFINS"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label37", "Label")
        WITH loc_oCnt.lbl_4c_Label37
            .Top      = 495
            .Left     = 827
            .Width    = 15
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "IR"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label39", "Label")
        WITH loc_oCnt.lbl_4c_Label39
            .Top      = 518
            .Left     = 815
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "CSLL"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label33", "Label")
        WITH loc_oCnt.lbl_4c_Label33
            .Top      = 541
            .Left     = 822
            .Width    = 20
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "PIS"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label35", "Label")
        WITH loc_oCnt.lbl_4c_Label35
            .Top      = 564
            .Left     = 800
            .Width    = 42
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "COFINS"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label42", "Label")
        WITH loc_oCnt.lbl_4c_Label42
            .Top      = 497
            .Left     = 920
            .Width    = 15
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "IR"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label43", "Label")
        WITH loc_oCnt.lbl_4c_Label43
            .Top      = 520
            .Left     = 908
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "CSLL"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Mercadorias
        loc_oCnt.AddObject("txt_4c_MIR", "TextBox")
        WITH loc_oCnt.txt_4c_MIR
            .Top      = 493
            .Left     = 735
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        loc_oCnt.AddObject("txt_4c_MCSLL", "TextBox")
        WITH loc_oCnt.txt_4c_MCSLL
            .Top      = 516
            .Left     = 735
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        loc_oCnt.AddObject("txt_4c_MPIS", "TextBox")
        WITH loc_oCnt.txt_4c_MPIS
            .Top      = 539
            .Left     = 735
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        loc_oCnt.AddObject("txt_4c_MCOFINS", "TextBox")
        WITH loc_oCnt.txt_4c_MCOFINS
            .Top      = 562
            .Left     = 735
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        *-- Servicos
        loc_oCnt.AddObject("txt_4c_SIR", "TextBox")
        WITH loc_oCnt.txt_4c_SIR
            .Top      = 493
            .Left     = 842
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        loc_oCnt.AddObject("txt_4c_SCSLL", "TextBox")
        WITH loc_oCnt.txt_4c_SCSLL
            .Top      = 516
            .Left     = 842
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        loc_oCnt.AddObject("txt_4c_SPIS", "TextBox")
        WITH loc_oCnt.txt_4c_SPIS
            .Top      = 539
            .Left     = 842
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        loc_oCnt.AddObject("txt_4c_SCOFINS", "TextBox")
        WITH loc_oCnt.txt_4c_SCOFINS
            .Top      = 562
            .Left     = 842
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        *-- Aliquotas (colunas)
        loc_oCnt.AddObject("txt_4c_AIR", "TextBox")
        WITH loc_oCnt.txt_4c_AIR
            .Top      = 493
            .Left     = 935
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        loc_oCnt.AddObject("txt_4c_ACSLL", "TextBox")
        WITH loc_oCnt.txt_4c_ACSLL
            .Top      = 516
            .Left     = 935
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        *-- Container cntAlerta (Dados email Alerta)
        loc_oCnt.AddObject("cnt_4c_Alerta", "Container")
        WITH loc_oCnt.cnt_4c_Alerta
            .Top         = 291
            .Left        = 693
            .Width       = 303
            .Height      = 143
            *-- SCX (cntAlerta / cntEmailPad): BackStyle = 0, BorderWidth = 0
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oCnt.cnt_4c_Alerta.AddObject("lbl_4c_Label46", "Label")
        WITH loc_oCnt.cnt_4c_Alerta.lbl_4c_Label46
            .Top      = 2
            .Left     = 3
            .Width    = 120
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Dados email Alerta"
            .FontName = "Tahoma"
            .FontSize = 8
            .FontBold = .T.
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_Alerta.AddObject("lbl_4c_Label54", "Label")
        WITH loc_oCnt.cnt_4c_Alerta.lbl_4c_Label54
            .Top      = 20
            .Left     = 3
            .Width    = 71
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Servidor SMTP"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_Alerta.AddObject("txt_4c_Servs", "TextBox")
        WITH loc_oCnt.cnt_4c_Alerta.txt_4c_Servs
            .Top      = 35
            .Left     = 3
            .Width    = 187
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_Alerta.AddObject("lbl_4c_Label55", "Label")
        WITH loc_oCnt.cnt_4c_Alerta.lbl_4c_Label55
            .Top      = 19
            .Left     = 209
            .Width    = 57
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Porta SMTP"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_Alerta.AddObject("txt_4c_Porta", "TextBox")
        WITH loc_oCnt.cnt_4c_Alerta.txt_4c_Porta
            .Top      = 34
            .Left     = 209
            .Width    = 28
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "999"
        ENDWITH

        loc_oCnt.cnt_4c_Alerta.AddObject("lbl_4c_Label52", "Label")
        WITH loc_oCnt.cnt_4c_Alerta.lbl_4c_Label52
            .Top      = 61
            .Left     = 3
            .Width    = 80
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Email para envio"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_Alerta.AddObject("txt_4c_Emailnfe", "TextBox")
        WITH loc_oCnt.cnt_4c_Alerta.txt_4c_Emailnfe
            .Top      = 75
            .Left     = 3
            .Width    = 298
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_Alerta.AddObject("lbl_4c_Label53", "Label")
        WITH loc_oCnt.cnt_4c_Alerta.lbl_4c_Label53
            .Top      = 103
            .Left     = 3
            .Width    = 80
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Senha do e_mail"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_Alerta.AddObject("txt_4c_Senhas", "TextBox")
        WITH loc_oCnt.cnt_4c_Alerta.txt_4c_Senhas
            .Top      = 117
            .Left     = 3
            .Width    = 298
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- chkAnaVends do PgDados.Page1 legado: "Entra no Oficial1",
        *-- ControlSource crSigCdEmp.oficial1 (o chkAnaVends da Page3 eh
        *-- outro controle: "Sem uso", Visible = .F., coluna anavends)
        loc_oCnt.AddObject("chk_4c_ChkAnaVends", "CheckBox")
        WITH loc_oCnt.chk_4c_ChkAnaVends
            .Top       = 266
            .Left      = 646
            .Width     = 97
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Entra no Oficial1"
            .Value     = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- Linhas separadoras e quadro "Base lucro presumido" (Shapes do SCX,
        *-- BorderColor 90,90,90, SpecialEffect 1, BackStyle 0)
        THIS.CriarLinha(loc_oCnt, "shp_4c_Shape1", 287, 10, 976, 1)
        THIS.CriarLinha(loc_oCnt, "shp_4c_Shape2", 439, 10, 976, 1)
        THIS.CriarLinha(loc_oCnt, "shp_4c_Shape4", 468, 675, 311, 122)
        THIS.CriarLinha(loc_oCnt, "shp_4c_Shape9", 468, 784, 2, 122)
        THIS.CriarLinha(loc_oCnt, "shp_4c_Shape5", 468, 891, 2, 122)
        THIS.CriarLinha(loc_oCnt, "shp_4c_Shape8", 489, 675, 310, 1)

        *-- CntDeOlho: "De olho no Imposto" / "Mostra Imposto para" /
        *-- "Aliquota Imposto Aproximado" (colunas mostraim, mostrapara, aliqia)
        loc_oCnt.AddObject("cnt_4c_DeOlho", "Container")
        WITH loc_oCnt.cnt_4c_DeOlho
            .Top         = 513
            .Left        = 204
            .Width       = 442
            .Height      = 67
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        WITH loc_oCnt.cnt_4c_DeOlho
            .AddObject("lbl_4c_Label46", "Label")
            WITH .lbl_4c_Label46
                .Top       = 5
                .Left      = 87
                .Width     = 102
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .Caption   = "De olho no Imposto :"
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            .AddObject("lbl_4c_Label52", "Label")
            WITH .lbl_4c_Label52
                .Top       = 26
                .Left      = 80
                .Width     = 109
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .Caption   = "Mostra Imposto para :"
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            .AddObject("lbl_4c_Label53", "Label")
            WITH .lbl_4c_Label53
                .Top       = 48
                .Left      = 39
                .Width     = 150
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .Caption   = "Al" + CHR(237) + "quota Imposto Aproximado :"
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
        ENDWITH

        loc_oCnt.cnt_4c_DeOlho.AddObject("opt_4c_MostraImp", "OptionGroup")
        loc_oCnt.cnt_4c_DeOlho.opt_4c_MostraImp.ButtonCount = 4
        WITH loc_oCnt.cnt_4c_DeOlho.opt_4c_MostraImp
            .Top         = 2
            .Left        = 193
            .Width       = 239
            .Height      = 20
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 1
            .ToolTipText = "Indicar o documento fiscal onde o imposto aproximado deve ser apresentado"
            .Visible     = .T.
        ENDWITH
        THIS.ConfigurarOpcaoDeOlho(loc_oCnt.cnt_4c_DeOlho.opt_4c_MostraImp.Buttons(1), "Nenhum", 3, 70)
        THIS.ConfigurarOpcaoDeOlho(loc_oCnt.cnt_4c_DeOlho.opt_4c_MostraImp.Buttons(2), "ECF", 74, 45)
        THIS.ConfigurarOpcaoDeOlho(loc_oCnt.cnt_4c_DeOlho.opt_4c_MostraImp.Buttons(3), "NFe", 124, 44)
        THIS.ConfigurarOpcaoDeOlho(loc_oCnt.cnt_4c_DeOlho.opt_4c_MostraImp.Buttons(4), "Ambos", 171, 61)

        loc_oCnt.cnt_4c_DeOlho.AddObject("opt_4c_MostraPara", "OptionGroup")
        loc_oCnt.cnt_4c_DeOlho.opt_4c_MostraPara.ButtonCount = 3
        WITH loc_oCnt.cnt_4c_DeOlho.opt_4c_MostraPara
            .Top         = 23
            .Left        = 193
            .Width       = 239
            .Height      = 21
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 1
            .ToolTipText = "Se o imposto " + CHR(233) + " apresentado, indicar para quem ele pode ser apresentado"
            .Visible     = .T.
        ENDWITH
        THIS.ConfigurarOpcaoDeOlho(loc_oCnt.cnt_4c_DeOlho.opt_4c_MostraPara.Buttons(1), "Ambos", 3, 70)
        THIS.ConfigurarOpcaoDeOlho(loc_oCnt.cnt_4c_DeOlho.opt_4c_MostraPara.Buttons(2), "CPF", 74, 45)
        THIS.ConfigurarOpcaoDeOlho(loc_oCnt.cnt_4c_DeOlho.opt_4c_MostraPara.Buttons(3), "CNPJ", 124, 56)

        loc_oCnt.cnt_4c_DeOlho.AddObject("txt_4c_Fwget3", "TextBox")
        WITH loc_oCnt.cnt_4c_DeOlho.txt_4c_Fwget3
            .Top           = 45
            .Left          = 191
            .Width         = 42
            .Height        = 21
            .Alignment     = 3
            .Value         = 0
            .InputMask     = "99.99"
            .Margin        = 0
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ToolTipText   = "Aliquota a ser aplicada no calculo do imposto aproximado, quando nao for poss" + CHR(237) + "vel fazer uso da tabela do IBPT"
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * CriarLinha - Shape de moldura/linha do SCX
    *===========================================================================
    PROTECTED PROCEDURE CriarLinha(par_oCnt, par_cNome, par_nTop, par_nLeft, par_nWidth, par_nHeight)
        par_oCnt.AddObject(par_cNome, "Shape")
        WITH EVALUATE("par_oCnt." + par_cNome)
            .Top           = par_nTop
            .Left          = par_nLeft
            .Width         = par_nWidth
            .Height        = par_nHeight
            .BackStyle     = 0
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .Visible       = .T.
            *-- moldura vai para tras: por cima ela roubaria o clique das caixas
            .ZOrder(1)
        ENDWITH
    ENDPROC

    *===========================================================================
    * CriarLabelAba - Label "say" das abas (Tahoma 8, 90,90,90, transparente,
    * alinhado a esquerda - regras #12 e #23)
    *===========================================================================
    PROTECTED PROCEDURE CriarLabelAba(par_oCnt, par_cNome, par_nTop, par_nLeft, par_nWidth, par_cCaption)
        par_oCnt.AddObject(par_cNome, "Label")
        WITH EVALUATE("par_oCnt." + par_cNome)
            .Top       = par_nTop
            .Left      = par_nLeft
            .Width     = par_nWidth
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = par_cCaption
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * CriarGrupoOpcoes - OptionGroup do SCX: captions e Lefts separados por
    * "|" (a ordem do botao EH o valor gravado), botoes AutoSize no Top dado
    *===========================================================================
    PROTECTED PROCEDURE CriarGrupoOpcoes(par_oCnt, par_cNome, par_nTop, par_nLeft, par_nWidth, par_nHeight, ;
            par_cCaptions, par_cLefts, par_nTopBotao)
        LOCAL loc_oGrupo, loc_nI, loc_nBotoes
        loc_nBotoes = GETWORDCOUNT(par_cCaptions, "|")
        par_oCnt.AddObject(par_cNome, "OptionGroup")
        loc_oGrupo = EVALUATE("par_oCnt." + par_cNome)
        loc_oGrupo.ButtonCount = loc_nBotoes
        WITH loc_oGrupo
            .Top         = par_nTop
            .Left        = par_nLeft
            .Width       = par_nWidth
            .Height      = par_nHeight
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 0
            .Visible     = .T.
        ENDWITH
        FOR loc_nI = 1 TO loc_nBotoes
            WITH loc_oGrupo.Buttons(loc_nI)
                .Caption   = GETWORDNUM(par_cCaptions, loc_nI, "|")
                .Left      = VAL(GETWORDNUM(par_cLefts, loc_nI, "|"))
                .Top       = par_nTopBotao
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Themes    = .F.
                .Visible   = .T.
            ENDWITH
        ENDFOR
    ENDPROC

    *===========================================================================
    * ConfigurarOpcaoDeOlho - OptionButton dos grupos do CntDeOlho (SCX:
    * Tahoma 8, BackStyle 0, ForeColor 90,90,90, Top 2, Height 17)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarOpcaoDeOlho(par_oOpcao, par_cCaption, par_nLeft, par_nWidth)
        WITH par_oOpcao
            .Caption   = par_cCaption
            .Left      = par_nLeft
            .Top       = 2
            .Width     = par_nWidth
            .Height    = 17
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Themes    = .F.
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * KeyPressGrupoEmp - F4/F5: lookup Grupo Empresarial (SigCdGre.grupo)
    *===========================================================================
    PROCEDURE KeyPressGrupoEmp(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oCnt, loc_oForm
        IF par_nKeyCode = 115 OR par_nKeyCode = 13
            TRY
                loc_oCnt  = THIS.pgf_4c_Paginas.Pages(2).cnt_4c_Page1
                loc_oForm = CREATEOBJECT("FormBuscaAuxiliar", ;
                    "SigCdGre", "grupo", "gruclass", ;
                    "Grupo Empresarial", "", ;
                    ALLTRIM(loc_oCnt.txt_4c_Grupo.Value))
                IF VARTYPE(loc_oForm) = "O"
                    loc_oForm.Show()
                    IF !EMPTY(loc_oForm.this_cValorSelecionado)
                        loc_oCnt.txt_4c_Grupo.Value = ALLTRIM(loc_oForm.this_cValorSelecionado)
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formemp.KeyPressGrupoEmp")
            ENDTRY
            par_nKeyCode = 0
        ENDIF
        IF par_nKeyCode = 9 OR par_nKeyCode = 13
            KEYBOARD CHR(9)
        ENDIF
    ENDPROC

    *===========================================================================
    * KeyPressClassEmp - F4/F5: lookup Classificacao Empresarial (SigCdGre.class)
    *===========================================================================
    PROCEDURE KeyPressClassEmp(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oCnt, loc_oForm
        IF par_nKeyCode = 115 OR par_nKeyCode = 13
            TRY
                loc_oCnt  = THIS.pgf_4c_Paginas.Pages(2).cnt_4c_Page1
                loc_oForm = CREATEOBJECT("FormBuscaAuxiliar", ;
                    "SigCdGre", "class", "gruclass", ;
                    "Classifica" + CHR(231) + CHR(227) + "o Empresarial", "", ;
                    ALLTRIM(loc_oCnt.txt_4c_Class.Value))
                IF VARTYPE(loc_oForm) = "O"
                    loc_oForm.Show()
                    IF !EMPTY(loc_oForm.this_cValorSelecionado)
                        loc_oCnt.txt_4c_Class.Value = ALLTRIM(loc_oForm.this_cValorSelecionado)
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formemp.KeyPressClassEmp")
            ENDTRY
            par_nKeyCode = 0
        ENDIF
        IF par_nKeyCode = 9 OR par_nKeyCode = 13
            KEYBOARD CHR(9)
        ENDIF
    ENDPROC

    *===========================================================================
    * KeyPressGrupoCC - F4/F5: lookup Grupo COTEP (SigCdGcr.Codigos)
    *===========================================================================
    PROCEDURE KeyPressGrupoCC(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oCnt, loc_oForm
        IF par_nKeyCode = 115 OR par_nKeyCode = 13
            TRY
                loc_oCnt  = THIS.pgf_4c_Paginas.Pages(2).cnt_4c_Page1
                loc_oForm = CREATEOBJECT("FormBuscaAuxiliar", ;
                    "SigCdGcr", "Codigos", "descrs", ;
                    "Grupo COTEP", "", ;
                    ALLTRIM(loc_oCnt.txt_4c__GRUPOC.Value))
                IF VARTYPE(loc_oForm) = "O"
                    loc_oForm.Show()
                    IF !EMPTY(loc_oForm.this_cValorSelecionado)
                        loc_oCnt.txt_4c__GRUPOC.Value = ALLTRIM(loc_oForm.this_cValorSelecionado)
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formemp.KeyPressGrupoCC")
            ENDTRY
            par_nKeyCode = 0
        ENDIF
        IF par_nKeyCode = 9 OR par_nKeyCode = 13
            KEYBOARD CHR(9)
        ENDIF
    ENDPROC

    *===========================================================================
    * KeyPressContaC - F4/F5: lookup Conta COTEP (SIGSYACC.cdcontas)
    *===========================================================================
    PROCEDURE KeyPressContaC(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oCnt, loc_oForm
        IF par_nKeyCode = 115 OR par_nKeyCode = 13
            TRY
                loc_oCnt  = THIS.pgf_4c_Paginas.Pages(2).cnt_4c_Page1
                loc_oForm = CREATEOBJECT("FormBuscaAuxiliar", ;
                    "SIGSYACC", "cdcontas", "grcontas", ;
                    "Conta COTEP", "", ;
                    ALLTRIM(loc_oCnt.txt_4c__CONTAC.Value))
                IF VARTYPE(loc_oForm) = "O"
                    loc_oForm.Show()
                    IF !EMPTY(loc_oForm.this_cValorSelecionado)
                        loc_oCnt.txt_4c__CONTAC.Value = ALLTRIM(loc_oForm.this_cValorSelecionado)
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formemp.KeyPressContaC")
            ENDTRY
            par_nKeyCode = 0
        ENDIF
        IF par_nKeyCode = 9 OR par_nKeyCode = 13
            KEYBOARD CHR(9)
        ENDIF
    ENDPROC

    *===========================================================================
    * KeyPressContarls - F4/F5: lookup Conta x Emp (SIGSYACC.cdcontas)
    *===========================================================================
    PROCEDURE KeyPressContarls(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oCnt, loc_oForm
        IF par_nKeyCode = 115 OR par_nKeyCode = 13
            TRY
                loc_oCnt  = THIS.pgf_4c_Paginas.Pages(2).cnt_4c_Page1
                loc_oForm = CREATEOBJECT("FormBuscaAuxiliar", ;
                    "SIGSYACC", "cdcontas", "grcontas", ;
                    "Conta x Emp", "", ;
                    ALLTRIM(loc_oCnt.txt_4c_CONTARLS.Value))
                IF VARTYPE(loc_oForm) = "O"
                    loc_oForm.Show()
                    IF !EMPTY(loc_oForm.this_cValorSelecionado)
                        loc_oCnt.txt_4c_CONTARLS.Value = ALLTRIM(loc_oForm.this_cValorSelecionado)
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formemp.KeyPressContarls")
            ENDTRY
            par_nKeyCode = 0
        ENDIF
        IF par_nKeyCode = 9 OR par_nKeyCode = 13
            KEYBOARD CHR(9)
        ENDIF
    ENDPROC

    *===========================================================================
    * CmdCtaCtgClick - Abre cadastro de contas contabeis (SigCtCtg)
    *===========================================================================
    PROCEDURE CmdCtaCtgClick
        LOCAL loc_oCnt, loc_cCodEmp
        TRY
            loc_oCnt    = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page1
            loc_cCodEmp = ALLTRIM(loc_oCnt.txt_4c_Codigo.Value)
            IF EMPTY(loc_cCodEmp)
                MsgAviso("Selecione uma empresa antes de abrir Contas Cont" + CHR(225) + "beis.")
            ELSE
                MsgAviso("Cadastro de Contas Cont" + CHR(225) + "beis n" + CHR(227) + "o migrado ainda." + CHR(13) + ;
                    "Empresa: " + loc_cCodEmp)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.CmdCtaCtgClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ConfigurarSubPage2 - Aba Operacional: impressora, boleto, PinPad, etc.
    *===========================================================================
    PROCEDURE ConfigurarSubPage2(par_oPagina)
        LOCAL loc_oCnt
        loc_oCnt = par_oPagina.cnt_4c_Page2

        *-- Imprime Carne / Numeracao Automatica
        loc_oCnt.AddObject("lbl_4c_Label17", "Label")
        WITH loc_oCnt.lbl_4c_Label17
            .Top      = 95
            .Left     = 116
            .Width    = 79
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Imprime Carn" + CHR(233) + " :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Impc", "TextBox")
        WITH loc_oCnt.txt_4c_Impc
            .Top       = 91
            .Left      = 197
            .Width     = 15
            .Height    = 24
            .MaxLength = 1
            .Format    = "M"
            .InputMask = "S,N"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label18", "Label")
        WITH loc_oCnt.lbl_4c_Label18
            .Top      = 96
            .Left     = 216
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "[S/N]"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label16", "Label")
        WITH loc_oCnt.lbl_4c_Label16
            .Top      = 121
            .Left     = 43
            .Width    = 152
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Carne Numera" + CHR(231) + CHR(227) + "o Autom" + CHR(225) + "tica :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Caraut", "TextBox")
        WITH loc_oCnt.txt_4c_Caraut
            .Top       = 117
            .Left      = 197
            .Width     = 15
            .Height    = 24
            .MaxLength = 1
            .Format    = "M"
            .InputMask = "S,N"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label19", "Label")
        WITH loc_oCnt.lbl_4c_Label19
            .Top      = 122
            .Left     = 216
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "[S/N]"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Obs. Etiquetas de Produto
        loc_oCnt.AddObject("lbl_4c_Label22", "Label")
        WITH loc_oCnt.lbl_4c_Label22
            .Top      = 147
            .Left     = 59
            .Width    = 136
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Obs. Etiquetas de Produto :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Etiqprod", "TextBox")
        WITH loc_oCnt.txt_4c_Etiqprod
            .Top       = 143
            .Left      = 197
            .Width     = 15
            .Height    = 24
            .MaxLength = 1
            .Format    = "M"
            .InputMask = "S,N"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label23", "Label")
        WITH loc_oCnt.lbl_4c_Label23
            .Top      = 148
            .Left     = 216
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "[S/N]"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Tipo Of
        loc_oCnt.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oCnt.lbl_4c_Label13
            .Top      = 173
            .Left     = 147
            .Width    = 48
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Tipo Of. :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Tipoof", "TextBox")
        WITH loc_oCnt.txt_4c_Tipoof
            .Top       = 169
            .Left      = 197
            .Width     = 15
            .Height    = 24
            .MaxLength = 1
            .Format    = "M"
            .InputMask = "A,B"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label21", "Label")
        WITH loc_oCnt.lbl_4c_Label21
            .Top      = 174
            .Left     = 216
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "[A/B]"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Observacao do Boleto
        loc_oCnt.AddObject("lbl_4c_Label24", "Label")
        WITH loc_oCnt.lbl_4c_Label24
            .Top      = 96
            .Left     = 314
            .Width    = 115
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Observa" + CHR(231) + CHR(227) + "o do Boleto :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("obj_4c_Memo_boleto", "EditBox")
        WITH loc_oCnt.obj_4c_Memo_boleto
            .MaxLength = 150
            .Top      = 91
            .Left     = 430
            .Width    = 493
            .Height   = 24
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- PinPad Msg 1 / 2
        loc_oCnt.AddObject("lbl_4c_Label30", "Label")
        WITH loc_oCnt.lbl_4c_Label30
            .Top      = 122
            .Left     = 350
            .Width    = 79
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "PinPad - Msg 1 :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("obj_4c_GetPPLinha1s", "EditBox")
        WITH loc_oCnt.obj_4c_GetPPLinha1s
            .MaxLength = 16
            .Top      = 117
            .Left     = 430
            .Width    = 493
            .Height   = 24
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oCnt.lbl_4c_Label15
            .Top      = 148
            .Left     = 350
            .Width    = 79
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "PinPad - Msg 2 :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("obj_4c_GetPPlinha2s", "EditBox")
        WITH loc_oCnt.obj_4c_GetPPlinha2s
            .MaxLength = 16
            .Top      = 143
            .Left     = 430
            .Width    = 493
            .Height   = 24
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Cod. Servico de Saida / Desc
        loc_oCnt.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oCnt.lbl_4c_Label9
            .Top      = 174
            .Left     = 315
            .Width    = 114
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "C" + CHR(243) + "d. Servi" + CHR(231) + "o de Sa" + CHR(237) + "da :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CodServs", "TextBox")
        WITH loc_oCnt.txt_4c__CodServs
            .Top      = 169
            .Left     = 430
            .Width    = 80
            .Height   = 24
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .Format = "K!"
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Dservs", "TextBox")
        WITH loc_oCnt.txt_4c_Dservs
            .Top      = 169
            .Left     = 512
            .Width    = 411
            .Height   = 24
            .ReadOnly = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Estoque / Diferenca Pesagem / Adicional
        loc_oCnt.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oCnt.lbl_4c_Label5
            .Top      = 199
            .Left     = 147
            .Width    = 48
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Estoque :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Estoque", "TextBox")
        WITH loc_oCnt.txt_4c_Estoque
            .Top       = 196
            .Left      = 197
            .Width     = 15
            .Height    = 23
            .MaxLength = 1
            .Format    = "M"
            .InputMask = "S,N"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label20", "Label")
        WITH loc_oCnt.lbl_4c_Label20
            .Top      = 200
            .Left     = 216
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "[S/N]"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label36", "Label")
        WITH loc_oCnt.lbl_4c_Label36
            .Top      = 224
            .Left     = 42
            .Width    = 153
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Analisa Diferen" + CHR(231) + "a de Pesagem :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Difpes", "TextBox")
        WITH loc_oCnt.txt_4c_Difpes
            .Top       = 221
            .Left      = 197
            .Width     = 15
            .Height    = 23
            .MaxLength = 1
            .Format    = "M"
            .InputMask = "S,N, "
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label37", "Label")
        WITH loc_oCnt.lbl_4c_Label37
            .Top      = 225
            .Left     = 217
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "[S/N]"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oCnt.lbl_4c_Label2
            .Top      = 249
            .Left     = 60
            .Width    = 136
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Adicional Entrega Servi" + CHR(231) + "os :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Adicional", "TextBox")
        WITH loc_oCnt.txt_4c_Adicional
            .Top      = 246
            .Left     = 197
            .Width    = 24
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oCnt.lbl_4c_Label3
            .Top      = 249
            .Left     = 225
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Dias."
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Empresa OS
        loc_oCnt.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oCnt.lbl_4c_Label14
            .Top      = 274
            .Left     = 108
            .Width    = 87
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Empresa de OSs :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_EmpBal", "TextBox")
        WITH loc_oCnt.txt_4c_EmpBal
            .Top       = 271
            .Left      = 197
            .Width     = 36
            .Height    = 23
            .MaxLength = 3
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
        ENDWITH

        *-- Qtde Minutos Subnivel
        loc_oCnt.AddObject("lbl_4c_Label41", "Label")
        WITH loc_oCnt.lbl_4c_Label41
            .Top      = 296
            .Left     = 49
            .Width    = 146
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Qtde de Minutos do Subn" + CHR(237) + "vel :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_TempoSubn", "TextBox")
        WITH loc_oCnt.txt_4c_TempoSubn
            .Top      = 296
            .Left     = 197
            .Width    = 55
            .Height   = 20
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "999999"
        ENDWITH

        *-- Empresa Sitef
        loc_oCnt.AddObject("lbl_4c_Label25", "Label")
        WITH loc_oCnt.lbl_4c_Label25
            .Top      = 200
            .Left     = 354
            .Width    = 75
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Empresa Sitef :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_EmpSitef", "TextBox")
        WITH loc_oCnt.txt_4c_EmpSitef
            .MaxLength = 3
            .Top      = 195
            .Left     = 430
            .Width    = 36
            .Height   = 24
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Tipo Transporte
        loc_oCnt.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oCnt.lbl_4c_Label8
            .Top      = 225
            .Left     = 344
            .Width    = 85
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Tipo Transporte :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__TpTrans", "TextBox")
        WITH loc_oCnt.txt_4c__TpTrans
            .Top      = 221
            .Left     = 430
            .Width    = 52
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .Format = "K!"
        ENDWITH

        *-- Credito de Bonus
        loc_oCnt.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oCnt.lbl_4c_Label1
            .Top      = 250
            .Left     = 338
            .Width    = 90
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Cr" + CHR(233) + "dito de B" + CHR(244) + "nus :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_PercCreds", "TextBox")
        WITH loc_oCnt.txt_4c_PercCreds
            .Top      = 246
            .Left     = 430
            .Width    = 52
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "999.99"
            .Format = "K!"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label35", "Label")
        WITH loc_oCnt.lbl_4c_Label35
            .Top      = 250
            .Left     = 485
            .Width    = 15
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "%"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Comissao de Vendedores / %
        loc_oCnt.AddObject("lbl_4c_Label42", "Label")
        WITH loc_oCnt.lbl_4c_Label42
            .Top      = 274
            .Left     = 300
            .Width    = 129
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Comiss" + CHR(227) + "o de Vendedores :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_PerComis", "TextBox")
        WITH loc_oCnt.txt_4c_PerComis
            .Top      = 270
            .Left     = 430
            .Width    = 52
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "999.99"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label44", "Label")
        WITH loc_oCnt.lbl_4c_Label44
            .Top      = 274
            .Left     = 485
            .Width    = 15
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "%"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- OptionGroups da Configuracao: legendas, ordem e geometria do SCX
        *-- (regra #45 - a ORDEM do botao eh o valor gravado na coluna).
        *-- Calculo de Custo: CALCCUSTOS (1=Online, 2=Background)
        THIS.CriarLabelAba(loc_oCnt, "lbl_4c_Label11", 239, 610, 89, "C" + CHR(225) + "lculo de Custo :")
        THIS.CriarGrupoOpcoes(loc_oCnt, "obj_4c_OPTCALCCUSTOS", 235, 699, 214, 23, ;
            "Online|Background", "4|68", 4)

        *-- Comissao por: comiss (1=Condicao de Pagto, 2=Responsavel)
        THIS.CriarLabelAba(loc_oCnt, "lbl_4c_Label27", 220, 626, 73, "Comiss" + CHR(227) + "o por :")
        THIS.CriarGrupoOpcoes(loc_oCnt, "obj_4c_Opc_comis", 215, 698, 222, 25, ;
            "Condi" + CHR(231) + CHR(227) + "o de Pagto|Respons" + CHR(225) + "vel", "5|138", 5)

        *-- Agrupar MRCF: NCHKMRCFS (1=Sim, 2=Nao)
        THIS.CriarLabelAba(loc_oCnt, "lbl_4c_Label28", 257, 620, 79, "Agrupar MRCF :")
        THIS.CriarGrupoOpcoes(loc_oCnt, "obj_4c_OPT_ALTTRANS", 256, 698, 120, 15, ;
            "Sim|N" + CHR(227) + "o", "5|69", 0)

        *-- Empresa na Tela de Briefing: DIVNOTAS (1=Ambas 2=Um 3=Dois 4=Nenhuma 5=Tres)
        THIS.CriarLabelAba(loc_oCnt, "lbl_4c_Label40", 275, 557, 142, "Empresa na Tela de Briefing :")
        THIS.CriarGrupoOpcoes(loc_oCnt, "obj_4c_Optiongroup1", 270, 698, 313, 23, ;
            "Ambas|Um|Dois|Nenhuma|Tr" + CHR(234) + "s", "5|69|122|178|257", 5)

        *-- Ignorar no E-Commerce: nchkecomm (1=Sim, 2=Nao)
        THIS.CriarLabelAba(loc_oCnt, "lbl_4c_Label39", 202, 576, 123, "Ignorar no E-Commerce :")
        THIS.CriarGrupoOpcoes(loc_oCnt, "obj_4c_Optiongroup2", 201, 698, 120, 15, ;
            "Sim|N" + CHR(227) + "o", "5|69", 0)

        *-- Permite Alterar Data da Movimentacao: blqdatas (1=Sim, 2=Nao)
        THIS.CriarLabelAba(loc_oCnt, "lbl_4c_label52", 295, 508, 191, "Permite Alterar Data da Movimenta" + CHR(231) + CHR(227) + "o:")
        THIS.CriarGrupoOpcoes(loc_oCnt, "obj_4c_Op_blqdt", 291, 698, 209, 21, ;
            "Sim|N" + CHR(227) + "o", "5|69", 2)

        *-- Invoice CBD / SISPAG (Banco/Agencia/Conta/DAC)
        loc_oCnt.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oCnt.lbl_4c_Label4
            .Top      = 346
            .Left     = 353
            .Width    = 113
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Invoice CBD / SISPAG :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oCnt.lbl_4c_Label6
            .Top      = 328
            .Left     = 468
            .Width    = 31
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Banco"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Banco", "TextBox")
        WITH loc_oCnt.txt_4c_Banco
            .Top      = 342
            .Left     = 468
            .Width    = 38
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oCnt.lbl_4c_Label7
            .Top      = 328
            .Left     = 511
            .Width    = 40
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Agencia"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Agenc", "TextBox")
        WITH loc_oCnt.txt_4c_Agenc
            .Top      = 342
            .Left     = 511
            .Width    = 45
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oCnt.lbl_4c_Label10
            .Top      = 328
            .Left     = 561
            .Width    = 31
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Conta"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Conta", "TextBox")
        WITH loc_oCnt.txt_4c_Conta
            .Top      = 342
            .Left     = 562
            .Width    = 73
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label43", "Label")
        WITH loc_oCnt.lbl_4c_Label43
            .Top      = 328
            .Left     = 635
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "DAC"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DAC", "TextBox")
        WITH loc_oCnt.txt_4c_DAC
            .MaxLength = 1
            .Top      = 342
            .Left     = 640
            .Width    = 17
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .Format = "K!"
        ENDWITH

        *-- Operacao Atual Cupom Fiscal / Dope_int
        loc_oCnt.AddObject("lbl_4c_Label12", "Label")
        WITH loc_oCnt.lbl_4c_Label12
            .Top      = 328
            .Left     = 697
            .Width    = 142
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Opera" + CHR(231) + CHR(227) + "o Atual Cupom Fiscal"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Dope_int", "TextBox")
        WITH loc_oCnt.txt_4c_Dope_int
            .MaxLength = 20
            .Top      = 342
            .Left     = 697
            .Width    = 150
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- SEDEX
        loc_oCnt.AddObject("lbl_4c_Label29", "Label")
        WITH loc_oCnt.lbl_4c_Label29
            .Top      = 328
            .Left     = 17
            .Width    = 36
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "SEDEX"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label31", "Label")
        WITH loc_oCnt.lbl_4c_Label31
            .Top      = 341
            .Left     = 76
            .Width    = 67
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "N" + CHR(186) + " Contrato :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Contrato", "TextBox")
        WITH loc_oCnt.txt_4c_Contrato
            .Top      = 338
            .Left     = 145
            .Width    = 157
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label32", "Label")
        WITH loc_oCnt.lbl_4c_Label32
            .Top      = 367
            .Left     = 81
            .Width    = 62
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "N" + CHR(186) + " Ag" + CHR(234) + "ncia :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Agencia", "TextBox")
        WITH loc_oCnt.txt_4c_Agencia
            .MaxLength = 10
            .Top      = 364
            .Left     = 145
            .Width    = 80
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label34", "Label")
        WITH loc_oCnt.lbl_4c_Label34
            .Top      = 394
            .Left     = 36
            .Width    = 107
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Cart" + CHR(227) + "o de Postagem :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Cartao", "TextBox")
        WITH loc_oCnt.txt_4c_Cartao
            .MaxLength = 10
            .Top      = 391
            .Left     = 145
            .Width    = 80
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .Format = "K!"
        ENDWITH

        *-- Container Email Padrao
        loc_oCnt.AddObject("cnt_4c_EmailPad", "Container")
        WITH loc_oCnt.cnt_4c_EmailPad
            .Top         = 421
            .Left        = 8
            .Width       = 303
            .Height      = 143
            *-- SCX (cntAlerta / cntEmailPad): BackStyle = 0, BorderWidth = 0
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oCnt.cnt_4c_EmailPad.AddObject("lbl_4c_Label46", "Label")
        WITH loc_oCnt.cnt_4c_EmailPad.lbl_4c_Label46
            .Top      = 2
            .Left     = 3
            .Width    = 120
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Dados email padr" + CHR(227) + "o"
            .FontName = "Tahoma"
            .FontSize = 8
            .FontBold = .T.
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_EmailPad.AddObject("lbl_4c_Label54", "Label")
        WITH loc_oCnt.cnt_4c_EmailPad.lbl_4c_Label54
            .Top      = 20
            .Left     = 3
            .Width    = 71
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Servidor SMTP"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_EmailPad.AddObject("txt_4c_Servs", "TextBox")
        WITH loc_oCnt.cnt_4c_EmailPad.txt_4c_Servs
            .Top      = 35
            .Left     = 3
            .Width    = 187
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_EmailPad.AddObject("lbl_4c_Label55", "Label")
        WITH loc_oCnt.cnt_4c_EmailPad.lbl_4c_Label55
            .Top      = 19
            .Left     = 209
            .Width    = 57
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Porta SMTP"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_EmailPad.AddObject("txt_4c_Porta", "TextBox")
        WITH loc_oCnt.cnt_4c_EmailPad.txt_4c_Porta
            .Top      = 34
            .Left     = 209
            .Width    = 28
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "999"
        ENDWITH

        loc_oCnt.cnt_4c_EmailPad.AddObject("lbl_4c_Label52", "Label")
        WITH loc_oCnt.cnt_4c_EmailPad.lbl_4c_Label52
            .Top      = 61
            .Left     = 3
            .Width    = 80
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Email para envio"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_EmailPad.AddObject("txt_4c_Email", "TextBox")
        WITH loc_oCnt.cnt_4c_EmailPad.txt_4c_Email
            .Top      = 75
            .Left     = 3
            .Width    = 298
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_EmailPad.AddObject("lbl_4c_Label53", "Label")
        WITH loc_oCnt.cnt_4c_EmailPad.lbl_4c_Label53
            .Top      = 103
            .Left     = 3
            .Width    = 80
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Senha do e_mail"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.cnt_4c_EmailPad.AddObject("txt_4c_Senhas", "TextBox")
        WITH loc_oCnt.cnt_4c_EmailPad.txt_4c_Senhas
            .PasswordChar = "*"
            .Top      = 117
            .Left     = 3
            .Width    = 298
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Distribuicao de Estoque / CDL
        loc_oCnt.AddObject("lbl_4c_Label38", "Label")
        WITH loc_oCnt.lbl_4c_Label38
            .Top      = 522
            .Left     = 322
            .Width    = 120
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Distribui" + CHR(231) + CHR(227) + "o de estoque"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Saicol", "TextBox")
        WITH loc_oCnt.txt_4c_Saicol
            .MaxLength = 254
            .Top      = 538
            .Left     = 322
            .Width    = 150
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label53", "Label")
        WITH loc_oCnt.lbl_4c_Label53
            .Top      = 522
            .Left     = 488
            .Width    = 87
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Senha do CDL Rio"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Cdlsenhas", "TextBox")
        WITH loc_oCnt.txt_4c_Cdlsenhas
            .PasswordChar = "*"
            .Top      = 538
            .Left     = 488
            .Width    = 120
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarSubPage3 - Aba Fiscal: grupos/contas contabeis, NFe, config fiscal
    *===========================================================================
    PROCEDURE ConfigurarSubPage3(par_oPagina)
        LOCAL loc_oCnt
        loc_oCnt = par_oPagina.cnt_4c_Page3

        *-- Header: Lancamentos Fiscais
        loc_oCnt.AddObject("lbl_4c_Label20", "Label")
        WITH loc_oCnt.lbl_4c_Label20
            .Top      = 130
            .Left     = 18
            .Width    = 130
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Lan" + CHR(231) + "amentos Fiscais"
            .FontName = "Tahoma"
            .FontSize = 8
            .FontBold = .T.
            .Visible  = .T.
        ENDWITH

        *-- Moeda / CFOP
        loc_oCnt.AddObject("lbl_4c_Label12", "Label")
        WITH loc_oCnt.lbl_4c_Label12
            .Top      = 130
            .Left     = 178
            .Width    = 46
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Moeda :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Mctotal", "TextBox")
        WITH loc_oCnt.txt_4c_Mctotal
            .MaxLength = 3
            .Top      = 126
            .Left     = 226
            .Width    = 31
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label25", "Label")
        WITH loc_oCnt.lbl_4c_Label25
            .Top      = 130
            .Left     = 297
            .Width    = 41
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "CFOP :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Cfo_Int", "TextBox")
        WITH loc_oCnt.txt_4c_Cfo_Int
            .MaxLength = 10
            .Top      = 126
            .Left     = 340
            .Width    = 91
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Cabecalhos da tabela contabil
        loc_oCnt.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oCnt.lbl_4c_Label5
            .Top      = 155
            .Left     = 16
            .Width    = 40
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Valor"
            .FontName = "Tahoma"
            .FontSize = 8
            .FontBold = .T.
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oCnt.lbl_4c_Label11
            .Top      = 156
            .Left     = 67
            .Width    = 40
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "D" + CHR(233) + "bito"
            .FontName = "Tahoma"
            .FontSize = 8
            .FontBold = .T.
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oCnt.lbl_4c_Label10
            .Top      = 156
            .Left     = 370
            .Width    = 40
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Cr" + CHR(233) + "dito"
            .FontName = "Tahoma"
            .FontSize = 8
            .FontBold = .T.
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oCnt.lbl_4c_Label1
            .Top      = 175
            .Left     = 66
            .Width    = 35
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Grupo"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label22", "Label")
        WITH loc_oCnt.lbl_4c_Label22
            .Top      = 175
            .Left     = 152
            .Width    = 35
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Conta"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oCnt.lbl_4c_Label4
            .Top      = 175
            .Left     = 370
            .Width    = 35
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Grupo"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label21", "Label")
        WITH loc_oCnt.lbl_4c_Label21
            .Top      = 175
            .Left     = 452
            .Width    = 35
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Conta"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oCnt.lbl_4c_Label6
            .Top      = 195
            .Left     = 17
            .Width    = 40
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Cont" + CHR(225) + "bil"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oCnt.lbl_4c_Label7
            .Top      = 219
            .Left     = 31
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "ICMS"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label17", "Label")
        WITH loc_oCnt.lbl_4c_Label17
            .Top      = 242
            .Left     = 42
            .Width    = 18
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "IPI"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oCnt.lbl_4c_Label13
            .Top      = 265
            .Left     = 40
            .Width    = 20
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "PIS"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oCnt.lbl_4c_Label14
            .Top      = 288
            .Left     = 18
            .Width    = 42
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "COFINS"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Grupo/Conta Contabil Orig (Contabil / ICMS / IPI / PIS / COFINS)
        loc_oCnt.AddObject("txt_4c__GRUPOO", "TextBox")
        WITH loc_oCnt.txt_4c__GRUPOO
            .Top      = 193
            .Left     = 64
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CONTAO", "TextBox")
        WITH loc_oCnt.txt_4c__CONTAO
            .Top      = 193
            .Left     = 147
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Dcontao", "TextBox")
        WITH loc_oCnt.txt_4c_Dcontao
            .Top      = 193
            .Left     = 227
            .Width    = 134
            .Height   = 21
            .ReadOnly = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__GRUICMO", "TextBox")
        WITH loc_oCnt.txt_4c__GRUICMO
            .Top      = 216
            .Left     = 64
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CONICMO", "TextBox")
        WITH loc_oCnt.txt_4c__CONICMO
            .Top      = 216
            .Left     = 147
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DconIcmo", "TextBox")
        WITH loc_oCnt.txt_4c_DconIcmo
            .Top      = 216
            .Left     = 227
            .Width    = 134
            .Height   = 21
            .ReadOnly = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__GRUIPIO", "TextBox")
        WITH loc_oCnt.txt_4c__GRUIPIO
            .Top      = 239
            .Left     = 64
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CONIPIO", "TextBox")
        WITH loc_oCnt.txt_4c__CONIPIO
            .Top      = 239
            .Left     = 147
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DconIpio", "TextBox")
        WITH loc_oCnt.txt_4c_DconIpio
            .Top      = 239
            .Left     = 227
            .Width    = 134
            .Height   = 21
            .ReadOnly = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__GRUPISO", "TextBox")
        WITH loc_oCnt.txt_4c__GRUPISO
            .Top      = 262
            .Left     = 64
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CONPISO", "TextBox")
        WITH loc_oCnt.txt_4c__CONPISO
            .Top      = 262
            .Left     = 147
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DconPiso", "TextBox")
        WITH loc_oCnt.txt_4c_DconPiso
            .Top      = 262
            .Left     = 227
            .Width    = 134
            .Height   = 21
            .ReadOnly = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__GRUCONO", "TextBox")
        WITH loc_oCnt.txt_4c__GRUCONO
            .Top      = 285
            .Left     = 64
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CONCONO", "TextBox")
        WITH loc_oCnt.txt_4c__CONCONO
            .Top      = 285
            .Left     = 147
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DconCono", "TextBox")
        WITH loc_oCnt.txt_4c_DconCono
            .Top      = 285
            .Left     = 227
            .Width    = 134
            .Height   = 21
            .ReadOnly = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Grupo/Conta Contabil Dev (Contabil / ICMS / IPI / PIS / COFINS)
        loc_oCnt.AddObject("txt_4c__GRUPOD", "TextBox")
        WITH loc_oCnt.txt_4c__GRUPOD
            .Top      = 193
            .Left     = 366
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CONTAD", "TextBox")
        WITH loc_oCnt.txt_4c__CONTAD
            .Top      = 193
            .Left     = 449
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Dcontad", "TextBox")
        WITH loc_oCnt.txt_4c_Dcontad
            .Top      = 193
            .Left     = 530
            .Width    = 149
            .Height   = 21
            .ReadOnly = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__GRUICMD", "TextBox")
        WITH loc_oCnt.txt_4c__GRUICMD
            .Top      = 216
            .Left     = 366
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CONICMD", "TextBox")
        WITH loc_oCnt.txt_4c__CONICMD
            .Top      = 216
            .Left     = 450
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DconIcmd", "TextBox")
        WITH loc_oCnt.txt_4c_DconIcmd
            .Top      = 216
            .Left     = 530
            .Width    = 149
            .Height   = 21
            .ReadOnly = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__GRUIPID", "TextBox")
        WITH loc_oCnt.txt_4c__GRUIPID
            .Top      = 239
            .Left     = 366
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CONIPID", "TextBox")
        WITH loc_oCnt.txt_4c__CONIPID
            .Top      = 239
            .Left     = 450
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Dconipid", "TextBox")
        WITH loc_oCnt.txt_4c_Dconipid
            .Top      = 239
            .Left     = 530
            .Width    = 149
            .Height   = 21
            .ReadOnly = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__GRUPISD", "TextBox")
        WITH loc_oCnt.txt_4c__GRUPISD
            .Top      = 262
            .Left     = 366
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CONPISD", "TextBox")
        WITH loc_oCnt.txt_4c__CONPISD
            .Top      = 262
            .Left     = 450
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DconPisd", "TextBox")
        WITH loc_oCnt.txt_4c_DconPisd
            .Top      = 262
            .Left     = 530
            .Width    = 149
            .Height   = 21
            .ReadOnly = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__GRUCOND", "TextBox")
        WITH loc_oCnt.txt_4c__GRUCOND
            .Top      = 285
            .Left     = 366
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CONCOND", "TextBox")
        WITH loc_oCnt.txt_4c__CONCOND
            .Top      = 285
            .Left     = 450
            .Width    = 78
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_DconCond", "TextBox")
        WITH loc_oCnt.txt_4c_DconCond
            .Top      = 285
            .Left     = 530
            .Width    = 149
            .Height   = 21
            .ReadOnly = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Aliq (PORCPIS / PORCCONS)
        loc_oCnt.AddObject("lbl_4c_Label16", "Label")
        WITH loc_oCnt.lbl_4c_Label16
            .Top      = 155
            .Left     = 696
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Aliq"
            .FontName = "Tahoma"
            .FontSize = 8
            .FontBold = .T.
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__PORCPIS", "TextBox")
        WITH loc_oCnt.txt_4c__PORCPIS
            .Top      = 262
            .Left     = 684
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        loc_oCnt.AddObject("txt_4c__PORCCONS", "TextBox")
        WITH loc_oCnt.txt_4c__PORCCONS
            .Top      = 285
            .Left     = 684
            .Width    = 42
            .Height   = 21
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99"
        ENDWITH

        *-- Proximo Mapa Res. / Perfil / Indicador / Centro de Custo / Reg.Trib. / Tipo EFD
        loc_oCnt.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oCnt.lbl_4c_Label15
            .Top      = 319
            .Left     = 79
            .Width    = 101
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Pr" + CHR(243) + "ximo Mapa Res. :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Mrcf", "TextBox")
        WITH loc_oCnt.txt_4c_Mrcf
            .Top      = 315
            .Left     = 182
            .Width    = 59
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label24", "Label")
        WITH loc_oCnt.lbl_4c_Label24
            .Top      = 319
            .Left     = 297
            .Width    = 33
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Perfil :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Perfil", "TextBox")
        WITH loc_oCnt.txt_4c_Perfil
            .Top       = 315
            .Left      = 332
            .Width     = 17
            .Height    = 23
            .MaxLength = 1
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label26", "Label")
        WITH loc_oCnt.lbl_4c_Label26
            .Top      = 319
            .Left     = 355
            .Width    = 50
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "(A/B/C)"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label27", "Label")
        WITH loc_oCnt.lbl_4c_Label27
            .Top      = 319
            .Left     = 487
            .Width    = 51
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Indicador:"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__indicas", "TextBox")
        WITH loc_oCnt.txt_4c__indicas
            .Top       = 315
            .Left      = 540
            .Width     = 15
            .Height    = 23
            .MaxLength = 1
            .Format    = "M"
            .InputMask = "0,1"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label28", "Label")
        WITH loc_oCnt.lbl_4c_Label28
            .Top      = 319
            .Left     = 561
            .Width    = 30
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "(0/1)"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label39", "Label")
        WITH loc_oCnt.lbl_4c_Label39
            .Top      = 319
            .Left     = 657
            .Width    = 134
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Regime Especial Tribut" + CHR(225) + "rio :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_RegEsps", "TextBox")
        WITH loc_oCnt.txt_4c_RegEsps
            .Top       = 315
            .Left      = 793
            .Width     = 24
            .Height    = 22
            .MaxLength = 2
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
            .InputMask = "99"
            .Format = "K!"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label23", "Label")
        WITH loc_oCnt.lbl_4c_Label23
            .Top      = 344
            .Left     = 92
            .Width    = 88
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Centro de Custo :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Ccustos", "TextBox")
        WITH loc_oCnt.txt_4c_Ccustos
            .Top      = 340
            .Left     = 182
            .Width    = 80
            .Height   = 23
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .Format = "K!"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label29", "Label")
        WITH loc_oCnt.lbl_4c_Label29
            .Top      = 344
            .Left     = 279
            .Width    = 51
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Tipo EFD :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("cbo_4c_CB_TIPOEFD", "ComboBox")
        WITH loc_oCnt.cbo_4c_CB_TIPOEFD
            .Top           = 340
            .Left          = 332
            .Width         = 227
            .Height        = 22
            .RowSourceType = 1
            .RowSource     = "1-ATO COTEPE/ICMS N" + CHR(186) + " 9 - DE 18 DE ABRIL DE 2008,2-ATO COTEPE N" + CHR(186) + " 70 - DE 2 DE DEZEMBRO DE 2005"
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .Visible       = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label19", "Label")
        WITH loc_oCnt.lbl_4c_Label19
            .Top      = 369
            .Left     = 44
            .Width    = 136
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Regime Tribut" + CHR(225) + "rio (CAT44) :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_REGTRIB", "TextBox")
        WITH loc_oCnt.txt_4c_REGTRIB
            .Top       = 365
            .Left      = 182
            .Width     = 25
            .Height    = 23
            .MaxLength = 2
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Visible   = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label34", "Label")
        WITH loc_oCnt.lbl_4c_Label34
            .Top      = 344
            .Left     = 682
            .Width    = 109
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "C" + CHR(243) + "d. Servi" + CHR(231) + "o Federal :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__CodOper", "TextBox")
        WITH loc_oCnt.txt_4c__CodOper
            .MaxLength = 4
            .Top      = 340
            .Left     = 793
            .Width    = 38
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "9999"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label42", "Label")
        WITH loc_oCnt.lbl_4c_Label42
            .Top      = 369
            .Left     = 677
            .Width    = 114
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "C" + CHR(243) + "d. Servi" + CHR(231) + "o Municipal :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Codigo", "TextBox")
        WITH loc_oCnt.txt_4c_Codigo
            .Top      = 365
            .Left     = 793
            .Width    = 66
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "99.99.99"
            .MaxLength = 8
        ENDWITH

        *-- Header: Dados Para NF-e
        loc_oCnt.AddObject("lbl_4c_Label31", "Label")
        WITH loc_oCnt.lbl_4c_Label31
            .Top      = 401
            .Left     = 18
            .Width    = 100
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Dados Para NF-e"
            .FontName = "Tahoma"
            .FontSize = 8
            .FontBold = .T.
            .Visible  = .T.
        ENDWITH

        *-- Servidor SMTP / Porta / Email NF-e / Senha / Pasta
        loc_oCnt.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oCnt.lbl_4c_Label9
            .Top      = 418
            .Left     = 84
            .Width    = 78
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Servidor SMTP :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Servs", "TextBox")
        WITH loc_oCnt.txt_4c_Servs
            .Top      = 415
            .Left     = 164
            .Width    = 187
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label45", "Label")
        WITH loc_oCnt.lbl_4c_Label45
            .Top      = 418
            .Left     = 368
            .Width    = 64
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Porta SMTP :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Porta", "TextBox")
        WITH loc_oCnt.txt_4c_Porta
            .Top      = 415
            .Left     = 434
            .Width    = 28
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
            .InputMask = "999"
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oCnt.lbl_4c_Label2
            .Top      = 442
            .Left     = 38
            .Width    = 124
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Email para envio de NFe :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Emailnfe", "TextBox")
        WITH loc_oCnt.txt_4c_Emailnfe
            .Top      = 439
            .Left     = 164
            .Width    = 298
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oCnt.lbl_4c_Label3
            .Top      = 466
            .Left     = 75
            .Width    = 87
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Senha do e_mail :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Senhas", "TextBox")
        WITH loc_oCnt.txt_4c_Senhas
            .PasswordChar = "*"
            .Top      = 463
            .Left     = 164
            .Width    = 298
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oCnt.lbl_4c_Label8
            .Top      = 490
            .Left     = 63
            .Width    = 99
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Pasta base da NFe :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Pastas", "TextBox")
        WITH loc_oCnt.txt_4c_Pastas
            .Top      = 487
            .Left     = 164
            .Width    = 298
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label30", "Label")
        WITH loc_oCnt.lbl_4c_Label30
            .Top      = 514
            .Left     = 53
            .Width    = 109
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Logotipo da Empresa :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_Logo", "TextBox")
        WITH loc_oCnt.txt_4c_Logo
            .Top      = 511
            .Left     = 164
            .Width    = 298
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label33", "Label")
        WITH loc_oCnt.lbl_4c_Label33
            .Top      = 539
            .Left     = 43
            .Width    = 119
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Pasta grava" + CHR(231) + CHR(227) + "o do FCI :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c_PastaFci", "TextBox")
        WITH loc_oCnt.txt_4c_PastaFci
            .Top      = 536
            .Left     = 164
            .Width    = 298
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Texto email NFe autorizada (EditBox)
        loc_oCnt.AddObject("lbl_4c_Label36", "Label")
        WITH loc_oCnt.lbl_4c_Label36
            .Top      = 419
            .Left     = 503
            .Width    = 226
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Texto do e-mail para envio da NFe autorizada :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("obj_4c_Get_textonfe", "EditBox")
        WITH loc_oCnt.obj_4c_Get_textonfe
            .Top      = 434
            .Left     = 502
            .Width    = 488
            .Height   = 50
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- Mensagem ECF/Sat (EditBox)
        loc_oCnt.AddObject("lbl_4c_Label38", "Label")
        WITH loc_oCnt.lbl_4c_Label38
            .Top      = 497
            .Left     = 503
            .Width    = 224
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Mensages promocionais ECF/Assinatura do Sat"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("obj_4c_Get_textopaf", "EditBox")
        WITH loc_oCnt.obj_4c_Get_textopaf
            .Top      = 512
            .Left     = 502
            .Width    = 488
            .Height   = 45
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        *-- PgDados.Page3.chkAnaVends do legado eh "Sem uso", Visible = .F.:
        *-- nao migrado. O "Entra no Oficial1" (oficial1) fica na Page1.
    ENDPROC

    *===========================================================================
    * ConfigurarSubPage4 - Aba NFC-e: chaves parceiro/contribuinte e CSC
    *===========================================================================
    PROCEDURE ConfigurarSubPage4(par_oPagina)
        LOCAL loc_oCnt
        loc_oCnt = par_oPagina.cnt_4c_Page4

        loc_oCnt.AddObject("cmd_4c_ConfGne", "CommandButton")
        WITH loc_oCnt.cmd_4c_ConfGne
            .Top      = 132
            .Left     = 358
            .Width    = 115
            .Height   = 24
            .Caption  = "Configura GNE"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oCnt.lbl_4c_Label1
            .Top      = 161
            .Left     = 91
            .Width    = 97
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Chave do parceiro :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__chavep", "TextBox")
        WITH loc_oCnt.txt_4c__chavep
            .Top      = 157
            .Left     = 190
            .Width    = 283
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oCnt.lbl_4c_Label2
            .Top      = 186
            .Left     = 49
            .Width    = 139
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "Chave Acesso Contribuinte :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__chavec", "TextBox")
        WITH loc_oCnt.txt_4c__chavec
            .Top      = 181
            .Left     = 190
            .Width    = 283
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oCnt.lbl_4c_Label3
            .Top      = 208
            .Left     = 159
            .Width    = 29
            .Height   = 15
            .AutoSize = .F.
            .Caption  = "CSC :"
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH

        loc_oCnt.AddObject("txt_4c__csc", "TextBox")
        WITH loc_oCnt.txt_4c__csc
            .Top      = 205
            .Left     = 190
            .Width    = 283
            .Height   = 22
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * KeyPressUF - F4/F5: limita a 2 letras e converte para maiusculo
    *===========================================================================
    PROCEDURE KeyPressUF(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oCnt
        IF par_nKeyCode = 115 OR par_nKeyCode = 13
            TRY
                loc_oCnt = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page1
                IF PEMSTATUS(loc_oCnt, "txt_4c_Est", 5)
                    loc_oCnt.txt_4c_Est.Value = UPPER(ALLTRIM(loc_oCnt.txt_4c_Est.Value))
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formemp.KeyPressUF")
            ENDTRY
            par_nKeyCode = 0
        ENDIF
        IF par_nKeyCode = 9 OR par_nKeyCode = 13
            KEYBOARD CHR(9)
        ENDIF
    ENDPROC

    *===========================================================================
    * KeyPressRegiao - F4/F5: lookup Regiao (SigCdReg.Regiaos)
    *===========================================================================
    PROCEDURE KeyPressRegiao(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oCnt, loc_oForm
        IF par_nKeyCode = 115 OR par_nKeyCode = 13
            TRY
                loc_oCnt  = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page1
                loc_oForm = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                    "SigCdReg", "cursor_4c_BuscaReg", "Regiaos", ;
                    ALLTRIM(loc_oCnt.txt_4c_REGIAOS.Value), ;
                    "Regi" + CHR(227) + "o")
                IF VARTYPE(loc_oForm) = "O"
                    loc_oForm.mAddColuna("Regiaos", "!!!!!!!!", "C" + CHR(243) + "d.")
                    loc_oForm.mAddColuna("descs", "@!!!!!!!!!!!!!!!!!!!!!!!!!!", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oForm.Show()
                    IF loc_oForm.this_lSelecionou AND USED("cursor_4c_BuscaReg")
                        SELECT cursor_4c_BuscaReg
                        loc_oCnt.txt_4c_REGIAOS.Value = ALLTRIM(cursor_4c_BuscaReg.Regiaos)
                    ENDIF
                    IF USED("cursor_4c_BuscaReg")
                        USE IN cursor_4c_BuscaReg
                    ENDIF
                    loc_oForm.Release()
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formemp.KeyPressRegiao")
            ENDTRY
            par_nKeyCode = 0
        ENDIF
        IF par_nKeyCode = 9 OR par_nKeyCode = 13
            KEYBOARD CHR(9)
        ENDIF
    ENDPROC


    *===========================================================================
    * ConfigurarExtrasAbas - controles do SCX que a migracao nao gerou nas abas
    * Configuracao (Page2) e Fiscal (Page3), e o Click do Configura GNE (Page4).
    * Tambem liga os lookups em LostFocus (legado valida no Valid - regra #47).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarExtrasAbas(par_oPagina)
        LOCAL loc_oP2, loc_oP3, loc_oP4, loc_nI, loc_cLinha
        loc_oP2 = par_oPagina.cnt_4c_Page2
        loc_oP3 = par_oPagina.cnt_4c_Page3
        loc_oP4 = par_oPagina.cnt_4c_Page4

        *-- Configuracao: linha, moldura SEDEX e molduras das imagens
        THIS.CriarLinha(loc_oP2, "shp_4c_Shape1",  319,   9, 974,   1)
        THIS.CriarLinha(loc_oP2, "shp_4c_Shape2",  324,   9, 300,  95)
        THIS.CriarLinha(loc_oP2, "shp_4c_Shape3",  386, 415, 215, 126)
        THIS.CriarLinha(loc_oP2, "shp_4c_Shape3r", 386, 697, 215, 126)
        loc_oP2.lbl_4c_Label29.FontBold = .T.

        THIS.CriarLabelAba(loc_oP2, "lbl_4c_Label46",  369, 416, 170, "Imagem de Fundo do Sistema")
        THIS.CriarLabelAba(loc_oP2, "lbl_4c_Label46r", 369, 698, 128, "Imagem de Relat" + CHR(243) + "rios")
        loc_oP2.lbl_4c_Label46.FontBold  = .T.
        loc_oP2.lbl_4c_Label46r.FontBold = .T.
        THIS.CriarImagemAba(loc_oP2, "img_4c_FigJpg",  387, 416, 213, 124)
        THIS.CriarImagemAba(loc_oP2, "img_4c_FigJpgr", 387, 698, 213, 124)

        *-- cmdgFigura/cmdgFigurar/cmdgSedex: CommandGroup de 1 botao 40x40
        *-- (Top/Left do grupo + 5)
        THIS.CriarBotaoIconeAba(loc_oP2, "cmd_4c_Figura",  468, 364, "geral_picture_26.jpg",  "Figura")
        THIS.CriarBotaoIconeAba(loc_oP2, "cmd_4c_Figurar", 468, 646, "geral_picture_26.jpg",  "Figura")
        THIS.CriarBotaoIconeAba(loc_oP2, "cmd_4c_Sedex",   370, 250, "geral_etiqueta_26.jpg", "Etiquetas Sedex")
        BINDEVENT(loc_oP2.cmd_4c_Figura,  "Click", THIS, "BtnFiguraClick")
        BINDEVENT(loc_oP2.cmd_4c_Figurar, "Click", THIS, "BtnFigurarClick")
        BINDEVENT(loc_oP2.cmd_4c_Sedex,   "Click", THIS, "BtnSedexClick")

        *-- Fiscal: grade de linhas da tabela de lancamentos e linha do NF-e
        THIS.CriarLinha(loc_oP3, "shp_4c_Shape1",  152,   9, 722, 158)
        THIS.CriarLinha(loc_oP3, "shp_4c_Shape2",  152,  60,   2, 158)
        THIS.CriarLinha(loc_oP3, "shp_4c_Shape9",  152, 363,   1, 158)
        THIS.CriarLinha(loc_oP3, "shp_4c_Shape11", 153, 681,   1, 157)
        THIS.CriarLinha(loc_oP3, "shp_4c_Shape10", 173, 446,   2, 137)
        THIS.CriarLinha(loc_oP3, "shp_4c_Shape4",  173, 144,   2, 136)
        THIS.CriarLinha(loc_oP3, "shp_4c_Shape8",  173,   9, 720,   1)
        THIS.CriarLinha(loc_oP3, "shp_4c_Shape7",  190,  60, 622,   1)
        THIS.CriarLinha(loc_oP3, "shp_4c_Shape3",  394,   6, 984,   1)

        *-- Cnt_Assina: Assinatura Eletronica (coluna resp_visto)
        loc_oP3.AddObject("cnt_4c_Assina", "Container")
        WITH loc_oP3.cnt_4c_Assina
            .Top         = 133
            .Left        = 728
            .Width       = 258
            .Height      = 192
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        THIS.CriarLabelAba(loc_oP3.cnt_4c_Assina, "lbl_4c_Label26", 2, 63, 193, "Assinatura Eletr" + CHR(244) + "nica")
        THIS.CriarLinha(loc_oP3.cnt_4c_Assina, "shp_4c_Shape1", 19, 63, 195, 158)
        THIS.CriarImagemAba(loc_oP3.cnt_4c_Assina, "img_4c_FigJpg", 20, 64, 193, 156)
        THIS.CriarBotaoIconeAba(loc_oP3.cnt_4c_Assina, "cmd_4c_Figura", 131, 15, "geral_picture_26.jpg", "Figura")
        BINDEVENT(loc_oP3.cnt_4c_Assina.cmd_4c_Figura, "Click", THIS, "BtnAssinaturaClick")

        *-- Fwbtnp1 "..." do Logotipo da Empresa (GETFILE)
        loc_oP3.AddObject("cmd_4c_Fwbtnp1", "CommandButton")
        WITH loc_oP3.cmd_4c_Fwbtnp1
            .Top      = 512
            .Left     = 466
            .Width    = 26
            .Height   = 22
            .Caption  = "..."
            .FontName = "Tahoma"
            .FontSize = 8
            .Visible  = .T.
        ENDWITH
        BINDEVENT(loc_oP3.cmd_4c_Fwbtnp1, "Click", THIS, "BtnLogoClick")

        *-- Configura GNE
        BINDEVENT(loc_oP4.cmd_4c_ConfGne, "Click", THIS, "BtnConfGneClick")

        *-- Saida de campo (Valid do legado)
        BINDEVENT(loc_oP2.txt_4c__CodServs, "LostFocus", THIS, "ValidarCodServs")
        BINDEVENT(loc_oP2.txt_4c_Dservs,    "LostFocus", THIS, "ValidarDservs")
        BINDEVENT(loc_oP2.txt_4c__TpTrans,  "LostFocus", THIS, "ValidarTpTrans")
        BINDEVENT(loc_oP2.txt_4c_Dope_int,  "LostFocus", THIS, "ValidarDopeInt")
        BINDEVENT(loc_oP2.txt_4c_Saicol,    "LostFocus", THIS, "ValidarSaicol")
        BINDEVENT(loc_oP3.txt_4c_Cfo_Int,   "LostFocus", THIS, "ValidarCfoInt")
        BINDEVENT(loc_oP3.txt_4c_Mctotal,   "LostFocus", THIS, "ValidarMctotal")
        BINDEVENT(loc_oP3.txt_4c_Perfil,    "LostFocus", THIS, "ValidarPerfil")
        BINDEVENT(loc_oP3.txt_4c_RegEsps,   "LostFocus", THIS, "ValidarRegEsps")
        FOR loc_nI = 1 TO GETWORDCOUNT(THIS.this_cLinhasFiscais, ";")
            loc_cLinha = GETWORDNUM(THIS.this_cLinhasFiscais, loc_nI, ";")
            BINDEVENT(EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinha, 1, ",")), "LostFocus", THIS, "ValidarGrupoFiscal")
            BINDEVENT(EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinha, 2, ",")), "LostFocus", THIS, "ValidarContaFiscal")
            BINDEVENT(EVALUATE("loc_oP3.txt_4c_"  + GETWORDNUM(loc_cLinha, 3, ",")), "LostFocus", THIS, "ValidarDescContaFiscal")
        ENDFOR

        *-- Labels "say" sem cor propria saiam pretos (regra #12) e com fundo
        *-- opaco - a classe say do legado eh BackStyle = 0 (transparente).
        *-- Varre a pagina inteira (containers das 4 abas e o que estiver solto).
        THIS.AplicarCorLabels(par_oPagina)
    ENDPROC

    *===========================================================================
    * Helpers de criacao das abas
    *===========================================================================
    PROTECTED PROCEDURE CriarImagemAba(par_oCnt, par_cNome, par_nTop, par_nLeft, par_nWidth, par_nHeight)
        par_oCnt.AddObject(par_cNome, "Image")
        WITH EVALUATE("par_oCnt." + par_cNome)
            .Top     = par_nTop
            .Left    = par_nLeft
            .Width   = par_nWidth
            .Height  = par_nHeight
            .Stretch = 1
            .Visible = .F.
        ENDWITH
    ENDPROC

    PROTECTED PROCEDURE CriarBotaoIconeAba(par_oCnt, par_cNome, par_nTop, par_nLeft, par_cIcone, par_cDica)
        par_oCnt.AddObject(par_cNome, "CommandButton")
        WITH EVALUATE("par_oCnt." + par_cNome)
            .Top         = par_nTop
            .Left        = par_nLeft
            .Width       = 40
            .Height      = 40
            .Caption     = ""
            .Picture     = gc_4c_CaminhoIcones + par_cIcone
            .ToolTipText = par_cDica
            .BackColor   = RGB(255, 255, 255)
            .Themes      = .F.
            .Visible     = .T.
        ENDWITH
    ENDPROC

    PROTECTED PROCEDURE AplicarCorLabels(par_oCnt)
        LOCAL loc_nI, loc_oCtrl, loc_oPag
        FOR loc_nI = 1 TO par_oCnt.ControlCount
            loc_oCtrl = par_oCnt.Controls(loc_nI)
            DO CASE
                CASE INLIST(UPPER(loc_oCtrl.BaseClass), "LABEL", "CHECKBOX")
                    IF loc_oCtrl.ForeColor = RGB(0, 0, 0)
                        loc_oCtrl.ForeColor = RGB(90, 90, 90)
                    ENDIF
                    loc_oCtrl.BackStyle = 0
                CASE INLIST(UPPER(loc_oCtrl.BaseClass), "CONTAINER", "PAGE")
                    THIS.AplicarCorLabels(loc_oCtrl)
                CASE UPPER(loc_oCtrl.BaseClass) == "PAGEFRAME"
                    FOR EACH loc_oPag IN loc_oCtrl.Pages
                        THIS.AplicarCorLabels(loc_oPag)
                    ENDFOR
            ENDCASE
        ENDFOR
    ENDPROC

    *===========================================================================
    * AtualizarEdicaoAbas - When do legado nos campos de descricao e nos
    * botoes de imagem (so INSERIR/ALTERAR). Chamado ao trocar de modo e
    * depois de cada validacao que mexe no par codigo/descricao.
    *===========================================================================
    PROCEDURE AtualizarEdicaoAbas()
        LOCAL loc_oP2, loc_oP3, loc_lEdicao, loc_nI, loc_cLinha, loc_oGrupo, loc_oConta, loc_oDesc
        loc_oP2     = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2
        loc_oP3     = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3
        loc_lEdicao = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")

        *-- Get_dservs.When: Empty(Get_CodServs.Value)
        loc_oP2.txt_4c_Dservs.ReadOnly = !(loc_lEdicao AND EMPTY(ALLTRIM(loc_oP2.txt_4c__CodServs.Value)))

        *-- conta: When !Empty(grupo); descricao: When !Empty(grupo) And Empty(conta)
        FOR loc_nI = 1 TO GETWORDCOUNT(THIS.this_cLinhasFiscais, ";")
            loc_cLinha = GETWORDNUM(THIS.this_cLinhasFiscais, loc_nI, ";")
            loc_oGrupo = EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinha, 1, ","))
            loc_oConta = EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinha, 2, ","))
            loc_oDesc  = EVALUATE("loc_oP3.txt_4c_"  + GETWORDNUM(loc_cLinha, 3, ","))
            loc_oConta.ReadOnly = !(loc_lEdicao AND !EMPTY(ALLTRIM(loc_oGrupo.Value)))
            loc_oDesc.ReadOnly  = !(loc_lEdicao AND !EMPTY(ALLTRIM(loc_oGrupo.Value)) AND EMPTY(ALLTRIM(loc_oConta.Value)))
        ENDFOR

        *-- botoes de imagem/SEDEX/logo: so em INSERIR/ALTERAR (legado)
        loc_oP2.cmd_4c_Figura.Visible               = loc_lEdicao
        loc_oP2.cmd_4c_Figurar.Visible              = loc_lEdicao
        loc_oP2.cmd_4c_Sedex.Enabled                = loc_lEdicao
        loc_oP3.cnt_4c_Assina.cmd_4c_Figura.Visible = loc_lEdicao
        loc_oP3.cmd_4c_Fwbtnp1.Enabled              = loc_lEdicao
    ENDPROC

    *===========================================================================
    * MarcarCamposValidados - guarda em .Tag o valor carregado, para o
    * LostFocus nao revalidar (nem abrir picker) quando so se passa pelo campo
    *===========================================================================
    PROCEDURE MarcarCamposValidados()
        LOCAL loc_oP2, loc_oP3, loc_nI, loc_cLinha, loc_nJ, loc_oCampo
        loc_oP2 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2
        loc_oP3 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3
        loc_oP2.txt_4c__CodServs.Tag = ALLTRIM(loc_oP2.txt_4c__CodServs.Value)
        loc_oP2.txt_4c_Dservs.Tag    = ALLTRIM(loc_oP2.txt_4c_Dservs.Value)
        loc_oP2.txt_4c__TpTrans.Tag  = ALLTRIM(loc_oP2.txt_4c__TpTrans.Value)
        loc_oP2.txt_4c_Dope_int.Tag  = ALLTRIM(loc_oP2.txt_4c_Dope_int.Value)
        loc_oP2.txt_4c_Saicol.Tag    = ALLTRIM(loc_oP2.txt_4c_Saicol.Value)
        loc_oP3.txt_4c_Cfo_Int.Tag   = ALLTRIM(loc_oP3.txt_4c_Cfo_Int.Value)
        loc_oP3.txt_4c_Mctotal.Tag   = ALLTRIM(loc_oP3.txt_4c_Mctotal.Value)
        loc_oP3.txt_4c_RegEsps.Tag   = ALLTRIM(loc_oP3.txt_4c_RegEsps.Value)
        FOR loc_nI = 1 TO GETWORDCOUNT(THIS.this_cLinhasFiscais, ";")
            loc_cLinha = GETWORDNUM(THIS.this_cLinhasFiscais, loc_nI, ";")
            FOR loc_nJ = 1 TO 3
                loc_oCampo = EVALUATE("loc_oP3.txt_4c_" + IIF(loc_nJ < 3, "_", "") + GETWORDNUM(loc_cLinha, loc_nJ, ","))
                loc_oCampo.Tag = ALLTRIM(loc_oCampo.Value)
            ENDFOR
        ENDFOR
        THIS.AtualizarEdicaoAbas()
    ENDPROC

    *===========================================================================
    * CampoMudou - .T. se o campo deve ser validado (modo de edicao, fora de
    * outro lookup e valor diferente do ultimo validado)
    *===========================================================================
    PROTECTED PROCEDURE CampoMudou(par_oCampo)
        LOCAL loc_lMudou
        loc_lMudou = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR") AND !THIS.this_lEmLookup AND ;
            !(ALLTRIM(par_oCampo.Value) == ALLTRIM(par_oCampo.Tag))
        RETURN loc_lMudou
    ENDPROC

    *===========================================================================
    * AbrirBuscaAba - FormBuscaAuxiliar com o contrato da regra #37: Show() so
    * se o match exato nao resolveu; .T. so se o usuario escolheu. O registro
    * escolhido fica posicionado em cursor_4c_BuscaAba.
    * par_cColunas: "campo|mascara|titulo;campo|mascara|titulo"
    *===========================================================================
    PROTECTED PROCEDURE AbrirBuscaAba(par_cTabela, par_cCampo, par_cValor, par_cTitulo, par_cColunas)
        LOCAL loc_oBusca, loc_lEscolheu, loc_nI, loc_cCol, loc_oErro
        loc_lEscolheu = .F.
        IF USED("cursor_4c_BuscaAba")
            USE IN cursor_4c_BuscaAba
        ENDIF
        THIS.this_lEmLookup = .T.
        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, par_cTabela, "cursor_4c_BuscaAba", ;
                par_cCampo, ALLTRIM(par_cValor), par_cTitulo)
            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    FOR loc_nI = 1 TO GETWORDCOUNT(par_cColunas, ";")
                        loc_cCol = GETWORDNUM(par_cColunas, loc_nI, ";")
                        loc_oBusca.mAddColuna(GETWORDNUM(loc_cCol, 1, "|"), GETWORDNUM(loc_cCol, 2, "|"), GETWORDNUM(loc_cCol, 3, "|"))
                    ENDFOR
                    loc_oBusca.Show()
                ENDIF
                loc_lEscolheu = loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaAba")
                IF loc_lEscolheu
                    SELECT cursor_4c_BuscaAba
                ENDIF
                loc_oBusca.Release()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Formemp.AbrirBuscaAba")
        ENDTRY
        THIS.this_lEmLookup = .F.
        RETURN loc_lEscolheu
    ENDPROC

    *===========================================================================
    * Configuracao - Valid dos lookups
    *===========================================================================
    *-- get_CodServs.Valid: SigCdSrv, preenche Get_dservs
    PROCEDURE ValidarCodServs()
        LOCAL loc_oP2
        loc_oP2 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2
        IF THIS.CampoMudou(loc_oP2.txt_4c__CodServs)
            IF EMPTY(ALLTRIM(loc_oP2.txt_4c__CodServs.Value))
                loc_oP2.txt_4c_Dservs.Value = ""
            ELSE
                IF THIS.AbrirBuscaAba("SigCdSrv", "CodServs", loc_oP2.txt_4c__CodServs.Value, "Sele" + CHR(231) + CHR(227) + "o", ;
                        "CodServs|XXXXXXXXXX|C" + CHR(243) + "digo;DescServs||Descri" + CHR(231) + CHR(227) + "o")
                    loc_oP2.txt_4c__CodServs.Value = ALLTRIM(cursor_4c_BuscaAba.CodServs)
                    loc_oP2.txt_4c_Dservs.Value    = ALLTRIM(cursor_4c_BuscaAba.DescServs)
                ENDIF
            ENDIF
            loc_oP2.txt_4c__CodServs.Tag = ALLTRIM(loc_oP2.txt_4c__CodServs.Value)
            loc_oP2.txt_4c_Dservs.Tag    = ALLTRIM(loc_oP2.txt_4c_Dservs.Value)
            THIS.AtualizarEdicaoAbas()
        ENDIF
    ENDPROC

    *-- Get_dservs.Valid (When: codigo vazio): busca o servico pela descricao
    PROCEDURE ValidarDservs()
        LOCAL loc_oP2
        loc_oP2 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2
        IF !loc_oP2.txt_4c_Dservs.ReadOnly AND THIS.CampoMudou(loc_oP2.txt_4c_Dservs)
            IF EMPTY(ALLTRIM(loc_oP2.txt_4c_Dservs.Value))
                loc_oP2.txt_4c__CodServs.Value = ""
            ELSE
                IF THIS.AbrirBuscaAba("SigCdSrv", "DescServs", loc_oP2.txt_4c_Dservs.Value, "Sele" + CHR(231) + CHR(227) + "o", ;
                        "DescServs||Descri" + CHR(231) + CHR(227) + "o;CodServs|XXXXXXXXXX|C" + CHR(243) + "digo")
                    loc_oP2.txt_4c_Dservs.Value    = ALLTRIM(cursor_4c_BuscaAba.DescServs)
                    loc_oP2.txt_4c__CodServs.Value = ALLTRIM(cursor_4c_BuscaAba.CodServs)
                ENDIF
            ENDIF
            loc_oP2.txt_4c__CodServs.Tag = ALLTRIM(loc_oP2.txt_4c__CodServs.Value)
            loc_oP2.txt_4c_Dservs.Tag    = ALLTRIM(loc_oP2.txt_4c_Dservs.Value)
            THIS.AtualizarEdicaoAbas()
        ENDIF
    ENDPROC

    *-- get_TpTrans.Valid: SigPrTrn
    PROCEDURE ValidarTpTrans()
        LOCAL loc_oCampo
        loc_oCampo = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2.txt_4c__TpTrans
        IF THIS.CampoMudou(loc_oCampo) AND !EMPTY(ALLTRIM(loc_oCampo.Value))
            IF THIS.AbrirBuscaAba("SigPrTrn", "Codigos", loc_oCampo.Value, "Tipo Transporte", ;
                    "Codigos|XXXXXX|C" + CHR(243) + "digo;Descrs|XXXXXXXXXXXXXXXXXXXX|Descri" + CHR(231) + CHR(227) + "o")
                loc_oCampo.Value = ALLTRIM(cursor_4c_BuscaAba.Codigos)
            ENDIF
        ENDIF
        loc_oCampo.Tag = ALLTRIM(loc_oCampo.Value)
    ENDPROC

    *-- Get_dope_int.Valid / Get_saicol.Valid: operacao da SigCdOpe
    PROCEDURE ValidarDopeInt()
        THIS.ValidarOperacaoAba(THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2.txt_4c_Dope_int, "Opera" + CHR(231) + CHR(227) + "o")
    ENDPROC

    PROCEDURE ValidarSaicol()
        THIS.ValidarOperacaoAba(THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2.txt_4c_Saicol, "Movimenta" + CHR(231) + CHR(227) + "o")
    ENDPROC

    PROTECTED PROCEDURE ValidarOperacaoAba(par_oCampo, par_cTitulo)
        IF THIS.CampoMudou(par_oCampo) AND !EMPTY(ALLTRIM(par_oCampo.Value))
            IF THIS.AbrirBuscaAba("SigCdOpe", "Dopes", par_oCampo.Value, "Sele" + CHR(231) + CHR(227) + "o", "Dopes||" + par_cTitulo)
                par_oCampo.Value = ALLTRIM(cursor_4c_BuscaAba.Dopes)
            ENDIF
        ENDIF
        par_oCampo.Tag = ALLTRIM(par_oCampo.Value)
    ENDPROC

    *===========================================================================
    * Fiscal - Valid dos lookups
    *===========================================================================
    *-- Get_Cfo_Int.Valid: SigCdCfo
    PROCEDURE ValidarCfoInt()
        LOCAL loc_oCampo
        loc_oCampo = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3.txt_4c_Cfo_Int
        IF THIS.CampoMudou(loc_oCampo) AND !EMPTY(ALLTRIM(loc_oCampo.Value))
            IF THIS.AbrirBuscaAba("SigCdCfo", "Codigos", loc_oCampo.Value, "Codigos", ;
                    "Codigos|XXXXXXXXX|CFO;descricaos||Descri" + CHR(231) + CHR(227) + "o")
                loc_oCampo.Value = ALLTRIM(cursor_4c_BuscaAba.Codigos)
            ENDIF
        ENDIF
        loc_oCampo.Tag = ALLTRIM(loc_oCampo.Value)
    ENDPROC

    *-- getMctotal.Valid: SigCdMoe
    PROCEDURE ValidarMctotal()
        LOCAL loc_oCampo
        loc_oCampo = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3.txt_4c_Mctotal
        IF THIS.CampoMudou(loc_oCampo) AND !EMPTY(ALLTRIM(loc_oCampo.Value))
            IF THIS.AbrirBuscaAba("SigCdMoe", "Cmoes", loc_oCampo.Value, "Sele" + CHR(231) + CHR(227) + "o", ;
                    "CMoes||C" + CHR(243) + "digo;DMoes||Descri" + CHR(231) + CHR(227) + "o")
                loc_oCampo.Value = ALLTRIM(cursor_4c_BuscaAba.CMoes)
            ENDIF
        ENDIF
        loc_oCampo.Tag = ALLTRIM(loc_oCampo.Value)
    ENDPROC

    *-- getperfil.Valid: so A/B/C
    PROCEDURE ValidarPerfil()
        LOCAL loc_oCampo
        loc_oCampo = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3.txt_4c_Perfil
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR") AND !EMPTY(ALLTRIM(loc_oCampo.Value)) AND ;
                !INLIST(UPPER(ALLTRIM(loc_oCampo.Value)), "A", "B", "C")
            MsgAviso("Perfil n" + CHR(227) + "o aceito.", "Aviso")
            loc_oCampo.Value = ""
        ENDIF
    ENDPROC

    *-- getRegEsps.Valid: lista fixa crRegEsps do Init do legado
    PROCEDURE ValidarRegEsps()
        LOCAL loc_oCampo, loc_oBusca, loc_cValor, loc_oErro
        loc_oCampo = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3.txt_4c_RegEsps
        IF THIS.CampoMudou(loc_oCampo) AND !EMPTY(ALLTRIM(loc_oCampo.Value))
            THIS.CriarCursorRegEsps()
            loc_cValor = PADR(ALLTRIM(loc_oCampo.Value), 2)
            IF !SEEK(loc_cValor, "cursor_4c_RegEsps", "Cods")
                THIS.this_lEmLookup = .T.
                TRY
                    loc_oBusca = CREATEOBJECT("FormBuscaSimples", "cursor_4c_RegEsps", "RE")
                    loc_oBusca.mAddColuna("Cods", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show(1)
                    IF TYPE("loc_oBusca") = "O" AND !ISNULL(loc_oBusca)
                        loc_oBusca.Release()
                    ENDIF
                CATCH TO loc_oErro
                    MsgErro(loc_oErro.Message, "Formemp.ValidarRegEsps")
                ENDTRY
                THIS.this_lEmLookup = .F.
            ENDIF
            loc_oCampo.Value = cursor_4c_RegEsps.Cods
        ENDIF
        loc_oCampo.Tag = ALLTRIM(loc_oCampo.Value)
    ENDPROC

    PROTECTED PROCEDURE CriarCursorRegEsps()
        LOCAL loc_nArea
        IF !USED("cursor_4c_RegEsps")
            loc_nArea = SELECT()
            CREATE CURSOR cursor_4c_RegEsps (Cods C(2), Descrs C(40))
            INSERT INTO cursor_4c_RegEsps VALUES ("00", "Nenhum")
            INSERT INTO cursor_4c_RegEsps VALUES ("01", "Microempresa Municipal")
            INSERT INTO cursor_4c_RegEsps VALUES ("02", "Estimativa")
            INSERT INTO cursor_4c_RegEsps VALUES ("03", "Sociedade de Profissionais")
            INSERT INTO cursor_4c_RegEsps VALUES ("04", "Cooperativa")
            INSERT INTO cursor_4c_RegEsps VALUES ("05", "Microempreendedor Individual")
            INSERT INTO cursor_4c_RegEsps VALUES ("06", "Art. 33, inc. II, item 8, Lei n" + CHR(186) + " 691/84")
            INDEX ON Cods TAG Cods
            INDEX ON Descrs TAG Descrs
            SET ORDER TO Cods
            SELECT (loc_nArea)
        ENDIF
    ENDPROC

    *===========================================================================
    * Linhas da tabela de Lancamentos Fiscais: grupo, conta, descricao
    *===========================================================================
    PROTECTED PROCEDURE LinhaFiscalDoCampo(par_cNome)
        LOCAL loc_nI, loc_cLinha, loc_cAchou, loc_cNome
        loc_cAchou = ""
        loc_cNome  = UPPER(STRTRAN(STRTRAN(UPPER(par_cNome), "TXT_4C__", ""), "TXT_4C_", ""))
        FOR loc_nI = 1 TO GETWORDCOUNT(THIS.this_cLinhasFiscais, ";")
            loc_cLinha = GETWORDNUM(THIS.this_cLinhasFiscais, loc_nI, ";")
            IF INLIST(loc_cNome, UPPER(GETWORDNUM(loc_cLinha, 1, ",")), UPPER(GETWORDNUM(loc_cLinha, 2, ",")), ;
                    UPPER(GETWORDNUM(loc_cLinha, 3, ",")))
                loc_cAchou = loc_cLinha
                EXIT
            ENDIF
        ENDFOR
        RETURN loc_cAchou
    ENDPROC

    *-- GET_GRU*.Valid: fAcessoContab; vazio limpa a conta e a descricao
    PROCEDURE ValidarGrupoFiscal(par_oCampo)
        LOCAL loc_aEv[1], loc_oGrupo, loc_cLinha, loc_oP3
        IF VARTYPE(par_oCampo) = "O"
            loc_oGrupo = par_oCampo
        ELSE
            AEVENTS(loc_aEv, 0)
            loc_oGrupo = loc_aEv[1]
        ENDIF
        loc_oP3    = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3
        loc_cLinha = THIS.LinhaFiscalDoCampo(loc_oGrupo.Name)
        IF !EMPTY(loc_cLinha) AND THIS.CampoMudou(loc_oGrupo)
            IF EMPTY(ALLTRIM(loc_oGrupo.Value))
                STORE "" TO ("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinha, 2, ",") + ".Value")
                STORE "" TO ("loc_oP3.txt_4c_"  + GETWORDNUM(loc_cLinha, 3, ",") + ".Value")
            ELSE
                THIS.this_lEmLookup = .T.
                fAcessoContab(gc_4c_UsuarioLogado, "C", loc_oGrupo.Value, loc_oGrupo)
                THIS.this_lEmLookup = .F.
            ENDIF
            loc_oGrupo.Tag = ALLTRIM(loc_oGrupo.Value)
            THIS.AtualizarEdicaoAbas()
        ENDIF
    ENDPROC

    *-- GET_CON*.Valid: fAcessoContas(grupo, 'C'); recusa -> "Acesso Negado !!"
    PROCEDURE ValidarContaFiscal(par_oCampo)
        LOCAL loc_aEv[1], loc_oConta, loc_oGrupo, loc_oDesc, loc_cLinha, loc_oP3, loc_lOk
        IF VARTYPE(par_oCampo) = "O"
            loc_oConta = par_oCampo
        ELSE
            AEVENTS(loc_aEv, 0)
            loc_oConta = loc_aEv[1]
        ENDIF
        loc_oP3    = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3
        loc_cLinha = THIS.LinhaFiscalDoCampo(loc_oConta.Name)
        IF !EMPTY(loc_cLinha) AND !loc_oConta.ReadOnly AND THIS.CampoMudou(loc_oConta)
            loc_oGrupo = EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinha, 1, ","))
            loc_oDesc  = EVALUATE("loc_oP3.txt_4c_"  + GETWORDNUM(loc_cLinha, 3, ","))
            IF EMPTY(ALLTRIM(loc_oConta.Value))
                loc_oDesc.Value = ""
            ELSE
                THIS.this_lEmLookup = .T.
                loc_lOk = fAcessoContas(gc_4c_UsuarioLogado, ALLTRIM(loc_oGrupo.Value), "C", loc_oConta.Value, loc_oConta, loc_oDesc)
                THIS.this_lEmLookup = .F.
                IF !loc_lOk
                    MsgAviso("Acesso Negado !!", "")
                    loc_oConta.Value = ""
                    loc_oDesc.Value  = ""
                ENDIF
            ENDIF
            loc_oConta.Tag = ALLTRIM(loc_oConta.Value)
            loc_oDesc.Tag  = ALLTRIM(loc_oDesc.Value)
            THIS.AtualizarEdicaoAbas()
        ENDIF
    ENDPROC

    *-- Get_dcon*.Valid (When: grupo preenchido e conta vazia): fAcessoContas 'D'
    PROCEDURE ValidarDescContaFiscal()
        LOCAL loc_aEv[1], loc_oConta, loc_oGrupo, loc_oDesc, loc_cLinha, loc_oP3, loc_lOk
        AEVENTS(loc_aEv, 0)
        loc_oDesc  = loc_aEv[1]
        loc_oP3    = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3
        loc_cLinha = THIS.LinhaFiscalDoCampo(loc_oDesc.Name)
        IF !EMPTY(loc_cLinha) AND !loc_oDesc.ReadOnly AND THIS.CampoMudou(loc_oDesc)
            loc_oGrupo = EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinha, 1, ","))
            loc_oConta = EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinha, 2, ","))
            IF EMPTY(ALLTRIM(loc_oDesc.Value))
                loc_oConta.Value = ""
            ELSE
                THIS.this_lEmLookup = .T.
                loc_lOk = fAcessoContas(gc_4c_UsuarioLogado, ALLTRIM(loc_oGrupo.Value), "D", loc_oDesc.Value, loc_oConta, loc_oDesc)
                THIS.this_lEmLookup = .F.
                IF !loc_lOk
                    MsgAviso("Acesso Negado !!", "")
                    loc_oDesc.Value  = ""
                    loc_oConta.Value = ""
                ENDIF
            ENDIF
            loc_oConta.Tag = ALLTRIM(loc_oConta.Value)
            loc_oDesc.Tag  = ALLTRIM(loc_oDesc.Value)
            THIS.AtualizarEdicaoAbas()
        ENDIF
    ENDPROC

    *-- Descricoes das contas fiscais ao carregar (legado: rClis da SigCdCli)
    PROTECTED PROCEDURE CarregarDescricoesFiscais()
        LOCAL loc_oP3, loc_nI, loc_cLinha, loc_oConta, loc_oDesc
        loc_oP3 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3
        FOR loc_nI = 1 TO GETWORDCOUNT(THIS.this_cLinhasFiscais, ";")
            loc_cLinha = GETWORDNUM(THIS.this_cLinhasFiscais, loc_nI, ";")
            loc_oConta = EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinha, 2, ","))
            loc_oDesc  = EVALUATE("loc_oP3.txt_4c_"  + GETWORDNUM(loc_cLinha, 3, ","))
            loc_oDesc.Value = ""
            IF !EMPTY(ALLTRIM(loc_oConta.Value))
                IF SQLEXEC(gnConnHandle, "SELECT rClis FROM SigCdCli WHERE iClis = " + ;
                        EscaparSQL(loc_oConta.Value), "cursor_4c_DescConta") > 0
                    IF RECCOUNT("cursor_4c_DescConta") > 0
                        loc_oDesc.Value = ALLTRIM(NVL(cursor_4c_DescConta.rClis, ""))
                    ENDIF
                ENDIF
                IF USED("cursor_4c_DescConta")
                    USE IN cursor_4c_DescConta
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *===========================================================================
    * Imagens (Figura/Figurar/Assinatura) - FILETOSTR na coluna text, exibida
    * por arquivo temporario como no legado
    *===========================================================================
    PROCEDURE BtnFiguraClick()
        THIS.TrocarImagemEmpresa("this_cLogos", THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2.img_4c_FigJpg, .T.)
    ENDPROC

    PROCEDURE BtnFigurarClick()
        THIS.TrocarImagemEmpresa("this_cLogoRels", THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2.img_4c_FigJpgr, .T.)
    ENDPROC

    PROCEDURE BtnAssinaturaClick()
        *-- Cnt_Assina.cmdgFigura do legado nao oferece "retirar a imagem"
        THIS.TrocarImagemEmpresa("this_cRespVisto", THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3.cnt_4c_Assina.img_4c_FigJpg, .F.)
    ENDPROC

    PROTECTED PROCEDURE TrocarImagemEmpresa(par_cPropriedade, par_oImagem, par_lPermiteRetirar)
        LOCAL loc_cFigura, loc_cDirAnt, loc_oBO, loc_oErro
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            loc_oBO = THIS.this_oBusinessObject
            TRY
                loc_cDirAnt = SYS(5) + SYS(2003)
                IF TYPE("goSistema.DirImagens") = "C" AND DIRECTORY(goSistema.DirImagens)
                    SET DEFAULT TO (goSistema.DirImagens)
                ENDIF
                loc_cFigura = ALLTRIM(GETPICT("Formato Jpeg:JPG;Formato Bitmap:BMP", "Nome do Arquivo:", "Selecionar"))
                SET DEFAULT TO (loc_cDirAnt)
                IF !EMPTY(loc_cFigura) AND FILE(loc_cFigura)
                    IF MsgConfirma("Confirma a Transfer" + CHR(234) + "ncia da Imagem ?", "")
                        WAIT WINDOW "Aguarde!!! Transferindo a Imagem..." NOWAIT
                        STORE FILETOSTR(loc_cFigura) TO ("loc_oBO." + par_cPropriedade)
                        WAIT CLEAR
                        loc_oBO.this_lImagensAlteradas = .T.
                    ENDIF
                ELSE
                    IF par_lPermiteRetirar AND MsgConfirma("Deseja Retirar a Imagem da Base de Dados?", "")
                        STORE "" TO ("loc_oBO." + par_cPropriedade)
                        loc_oBO.this_lImagensAlteradas = .T.
                    ENDIF
                ENDIF
                THIS.ExibirImagem(par_oImagem, EVALUATE("loc_oBO." + par_cPropriedade))
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formemp.TrocarImagemEmpresa")
            ENDTRY
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE ExibirImagem(par_oImagem, par_cConteudo)
        LOCAL loc_cArquivo
        CLEAR RESOURCES
        par_oImagem.Picture = ""
        par_oImagem.Visible = .F.
        IF !EMPTY(NVL(par_cConteudo, ""))
            loc_cArquivo = ADDBS(SYS(2023)) + "4c_" + SYS(2015) + ".jpg"
            IF STRTOFILE(par_cConteudo, loc_cArquivo) > 0
                par_oImagem.Picture = loc_cArquivo
                par_oImagem.Visible = .T.
                DELETE FILE (loc_cArquivo)
            ENDIF
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE ExibirImagensEmpresa()
        LOCAL loc_oBO
        loc_oBO = THIS.this_oBusinessObject
        THIS.ExibirImagem(THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2.img_4c_FigJpg, loc_oBO.this_cLogos)
        THIS.ExibirImagem(THIS.pgf_4c_Paginas.Page2.cnt_4c_Page2.img_4c_FigJpgr, loc_oBO.this_cLogoRels)
        THIS.ExibirImagem(THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3.cnt_4c_Assina.img_4c_FigJpg, loc_oBO.this_cRespVisto)
    ENDPROC

    *-- Fwbtnp1: escolhe o arquivo do logotipo da NF-e
    PROCEDURE BtnLogoClick()
        LOCAL loc_oCampo
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            loc_oCampo = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3.txt_4c_Logo
            loc_oCampo.Value = GETFILE("jpg;jpeg;bmp", "Selecione o arquivo de logo", "Abrir")
            loc_oCampo.SetFocus()
        ENDIF
    ENDPROC

    *-- cmdgSedex: Do Form SigCdSed With ThisForm (When: INSERIR/ALTERAR)
    PROCEDURE BtnSedexClick()
        LOCAL loc_oForm, loc_oErro
        loc_oForm = .NULL.
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            TRY
                loc_oForm = CREATEOBJECT("FormSed", THIS, THIS.this_cModoAtual)
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formemp.BtnSedexClick")
                loc_oForm = .NULL.
            ENDTRY
            IF VARTYPE(loc_oForm) = "O"
                loc_oForm.Show(1)
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnConfGneClick - ConfGne.Click do legado: grava na DarumaFramework a
    * configuracao NFC-e com os dados do cadastro da empresa
    *===========================================================================
    PROCEDURE BtnConfGneClick()
        LOCAL loc_oBO, loc_oErro, loc_lOk, loc_cSer, loc_cUFO, loc_cRaz, loc_cFan, loc_cIes, loc_cCpf
        LOCAL loc_cLgr, loc_cNro, loc_cCpl, loc_cBai, loc_cCid, loc_cCEP, loc_cRegime, loc_cUfIbge, loc_cCidIbge
        loc_oBO = THIS.this_oBusinessObject
        loc_lOk = .T.
        TRY
            DECLARE INTEGER regAlterarValor_Daruma IN "DarumaFramework" STRING StrTagNFCe, STRING StrValorTagNFCe
            DECLARE INTEGER regAlterarValor_NFCe_Daruma IN "DarumaFramework" STRING StrTagNFCe, STRING StrValorTagNFCe
        CATCH TO loc_oErro
            MsgErro("DarumaFramework n" + CHR(227) + "o encontrada: " + loc_oErro.Message, "Configura GNE")
            loc_lOk = .F.
        ENDTRY

        IF loc_lOk AND INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            *-- legado le crSigCdEmp, que ja reflete o que esta na tela
            THIS.FormParaBO()
        ENDIF

        IF loc_lOk
            TRY
                loc_cSer = "3"
                IF SQLEXEC(gnConnHandle, "SELECT cods, ctiponfs, emps FROM SigCdSer WHERE ctiponfs = 'NFCE' AND emps = " + ;
                        EscaparSQL(ALLTRIM(loc_oBO.this_cCodigo)), "cursor_4c_LocalSerie") < 1
                    MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (LocalSerie)")
                    loc_lOk = .F.
                ELSE
                    IF RECCOUNT("cursor_4c_LocalSerie") > 0
                        *-- serie alfa vira 1
                        loc_cSer = ALLTRIM(cursor_4c_LocalSerie.cods)
                        loc_cSer = IIF(LEN(loc_cSer) = 1, "00" + loc_cSer, IIF(LEN(loc_cSer) = 2, "0" + loc_cSer, loc_cSer))
                        loc_cSer = ALLTRIM(STR(VAL(IIF(ISDIGIT(SUBSTR(loc_cSer, 1, 1)) AND ISDIGIT(SUBSTR(loc_cSer, 2, 1)) AND ;
                            ISDIGIT(SUBSTR(loc_cSer, 3, 1)), loc_cSer, "1"))))
                    ENDIF
                    USE IN cursor_4c_LocalSerie
                ENDIF

                IF loc_lOk
                    loc_cUFO = ALLTRIM(fLimpaTexto(loc_oBO.this_cEstado))
                    loc_cRaz = ALLTRIM(fLimpaTexto(STRTRAN(PADR(IIF(!EMPTY(loc_oBO.this_cRazaoSocial), loc_oBO.this_cRazaoSocial, ;
                        loc_oBO.this_cNomeFantasia), 60), "|", " ")))
                    loc_cFan = ALLTRIM(fLimpaTexto(STRTRAN(loc_oBO.this_cNomeFantasia, "|", " ")))
                    loc_cIes = ALLTRIM(fLimpaTexto(loc_oBO.this_cIe))
                    loc_cIes = ALLTRIM(fLimpaTexto(STRTRAN(STRTRAN(loc_cIes, ".", ""), "-", "")))
                    loc_cCpf = ALLTRIM(fLimpaTexto(STRTRAN(STRTRAN(STRTRAN(loc_oBO.this_cCgc, ".", ""), "-", ""), "/", "")))
                    loc_cLgr = ALLTRIM(fLimpaTexto(STRTRAN(loc_oBO.this_cEndereco, "|", " ")))
                    loc_cNro = ALLTRIM(fLimpaTexto(ALLTRIM(loc_oBO.this_cNumEndereco)))
                    loc_cCpl = ALLTRIM(fLimpaTexto(STRTRAN(loc_oBO.this_cComplemento, "|", " ")))
                    loc_cBai = ALLTRIM(fLimpaTexto(STRTRAN(loc_oBO.this_cBairro, "|", " ")))
                    loc_cCid = ALLTRIM(fLimpaTexto(STRTRAN(STRTRAN(loc_oBO.this_cCidade, "'", " "), "|", " ")))
                    loc_cCEP = ALLTRIM(fLimpaTexto(PADR(STRTRAN(loc_oBO.this_cCep, "-", ""), 8)))
                    loc_cCEP = ALLTRIM(fLimpaTexto(IIF(VAL(loc_cCEP) = 0, "", loc_cCEP)))
                    loc_cRegime  = ALLTRIM(STR(loc_oBO.this_nRegimeTrib))
                    loc_cUfIbge  = THIS.CodigoIbgeUF(loc_cUFO)
                    loc_cCidIbge = THIS.CodigoIbgeCidade(loc_cCid, loc_cUFO)

                    THIS.GravarTagDaruma(.T., "CONFIGURACAO\EmpPK", ALLTRIM(loc_oBO.this_cChaveParceiro))
                    THIS.GravarTagDaruma(.T., "CONFIGURACAO\EmpCK", ALLTRIM(loc_oBO.this_cChaveContrib))
                    THIS.GravarTagDaruma(.T., "CONFIGURACAO\IDTokenSefaz", "000001")
                    THIS.GravarTagDaruma(.T., "CONFIGURACAO\TokenSefaz", ALLTRIM(loc_oBO.this_cCsc))
                    THIS.GravarTagDaruma(.T., "CONFIGURACAO\TipoAmbiente", "1")
                    THIS.GravarTagDaruma(.T., "CONFIGURACAO\PathXMLRetorno", ".\XML_NFCE\")
                    IF !DIRECTORY(".\XML_NFCE")
                        MD (".\XML_NFCE")
                    ENDIF
                    THIS.GravarTagDaruma(.T., "IDE\cUF", loc_cUfIbge)
                    THIS.GravarTagDaruma(.T., "IDE\cMunFG", loc_cCidIbge)
                    THIS.GravarTagDaruma(.T., "IDE\nNF", "999999")
                    THIS.GravarTagDaruma(.T., "IDE\Serie", loc_cSer)
                    THIS.GravarTagDaruma(.T., "EMIT\CNPJ", loc_cCpf)
                    THIS.GravarTagDaruma(.T., "EMIT\CPF", "22222222222")
                    THIS.GravarTagDaruma(.T., "EMIT\xNome", loc_cRaz)
                    THIS.GravarTagDaruma(.T., "EMIT\xFant", loc_cFan)
                    THIS.GravarTagDaruma(.T., "EMIT\enderEmit\xLgr", loc_cLgr)
                    THIS.GravarTagDaruma(.T., "EMIT\enderEmit\Nro", loc_cNro)
                    THIS.GravarTagDaruma(.T., "EMIT\enderEmit\xCpl", loc_cCpl)
                    THIS.GravarTagDaruma(.T., "EMIT\enderEmit\xBairro", loc_cBai)
                    THIS.GravarTagDaruma(.T., "EMIT\enderEmit\cMun", loc_cCidIbge)
                    THIS.GravarTagDaruma(.T., "EMIT\enderEmit\xMun", loc_cCid)
                    THIS.GravarTagDaruma(.T., "EMIT\enderEmit\UF", loc_cUFO)
                    THIS.GravarTagDaruma(.T., "EMIT\enderEmit\CEP", loc_cCEP)
                    THIS.GravarTagDaruma(.T., "EMIT\IE", loc_cIes)
                    THIS.GravarTagDaruma(.T., "EMIT\CRT", loc_cRegime)
                    THIS.GravarTagDaruma(.F., "NFCE\IMPRESSORA\ControleAutomatico", "1")
                    MsgAviso("Configura" + CHR(231) + CHR(227) + "o executada com sucesso", "Configura GNE")
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message, "Formemp.BtnConfGneClick")
            ENDTRY
        ENDIF
    ENDPROC

    *-- regAlterarValor(_NFCe)_Daruma + MostraErro do legado (retorno <> 0)
    PROTECTED PROCEDURE GravarTagDaruma(par_lNfce, par_cTag, par_cValor)
        LOCAL loc_nRet
        IF par_lNfce
            loc_nRet = regAlterarValor_NFCe_Daruma(par_cTag, par_cValor)
        ELSE
            loc_nRet = regAlterarValor_Daruma(par_cTag, par_cValor)
        ENDIF
        IF loc_nRet <> 0
            MsgErro("DarumaFramework devolveu " + TRANSFORM(loc_nRet) + " ao gravar " + par_cTag + ".", "Configura GNE")
        ENDIF
    ENDPROC

    *-- fCodIbge(2,...) do legado: codigo IBGE da UF (SigCdUfs.UFIBGEs)
    PROTECTED PROCEDURE CodigoIbgeUF(par_cUF)
        LOCAL loc_cRetorno
        loc_cRetorno = ""
        IF SQLEXEC(gnConnHandle, "SELECT UFIBGEs FROM SigCdUfs WHERE Estados = " + EscaparSQL(par_cUF), "cursor_4c_IbgeUF") > 0
            IF RECCOUNT("cursor_4c_IbgeUF") > 0 AND NVL(cursor_4c_IbgeUF.UFIBGEs, 0) > 0
                loc_cRetorno = ALLTRIM(STR(cursor_4c_IbgeUF.UFIBGEs, 2))
            ENDIF
            USE IN cursor_4c_IbgeUF
        ENDIF
        RETURN loc_cRetorno
    ENDPROC

    *-- fCodIbge(1,...) do legado: codigo IBGE do municipio (SigCdMun)
    PROTECTED PROCEDURE CodigoIbgeCidade(par_cCidade, par_cUF)
        LOCAL loc_cRetorno, loc_cUfIbge
        loc_cRetorno = ""
        loc_cUfIbge  = THIS.CodigoIbgeUF(par_cUF)
        IF !EMPTY(par_cCidade) AND !EMPTY(loc_cUfIbge)
            IF SQLEXEC(gnConnHandle, "SELECT codigos FROM SigCdMun WHERE descs = " + EscaparSQL(UPPER(par_cCidade)) + ;
                    " AND ufibges = " + loc_cUfIbge, "cursor_4c_IbgeMun") > 0
                IF RECCOUNT("cursor_4c_IbgeMun") > 0
                    loc_cRetorno = ALLTRIM(cursor_4c_IbgeMun.codigos)
                ENDIF
                USE IN cursor_4c_IbgeMun
            ENDIF
        ENDIF
        RETURN loc_cRetorno
    ENDPROC

    *===========================================================================
    * ValidarAntesDeSalvar - Salva.Click do legado (INSERIR/ALTERAR). Leva o
    * usuario para a aba do campo com problema. Chamado depois do FormParaBO.
    *===========================================================================
    PROTECTED PROCEDURE ValidarAntesDeSalvar()
        LOCAL loc_oBO, loc_oP3, loc_lOk, loc_cDoc, loc_cIes, loc_nRet, loc_oErro, loc_nI, loc_cRotulo
        LOCAL loc_lVazio, loc_lPreenchido, loc_cLinhaO, loc_cLinhaD, loc_cPorc
        loc_oBO = THIS.this_oBusinessObject
        loc_oP3 = THIS.pgf_4c_Paginas.Page2.cnt_4c_Page3
        loc_lOk = .T.

        *-- Estado
        IF EMPTY(ALLTRIM(loc_oBO.this_cEstado)) OR ;
                SQLEXEC(gnConnHandle, "SELECT estados FROM SigCdUfs WHERE estados = " + EscaparSQL(loc_oBO.this_cEstado), "cursor_4c_ChkUf") < 1
            loc_lOk = .F.
        ELSE
            loc_lOk = (RECCOUNT("cursor_4c_ChkUf") > 0)
        ENDIF
        IF USED("cursor_4c_ChkUf")
            USE IN cursor_4c_ChkUf
        ENDIF
        IF !loc_lOk
            MsgAviso("Estado Inv" + CHR(225) + "lido !", "Informa" + CHR(231) + CHR(227) + "o Obrigat" + CHR(243) + "ria")
            THIS.IrParaAba(1, "txt_4c_Est")
        ENDIF

        IF loc_lOk AND EMPTY(ALLTRIM(loc_oBO.this_cCodigo))
            MsgAviso("Empresa Inv" + CHR(225) + "lida !!", "")
            THIS.IrParaAba(1, "txt_4c_Codigo")
            loc_lOk = .F.
        ENDIF
        IF loc_lOk AND EMPTY(ALLTRIM(loc_oBO.this_cNomeFantasia))
            MsgAviso("Nome da Empresa Inv" + CHR(225) + "lida !!", "")
            THIS.IrParaAba(1, "txt_4c_Nome")
            loc_lOk = .F.
        ENDIF
        IF loc_lOk AND EMPTY(ALLTRIM(loc_oBO.this_cCodEmpresa))
            MsgAviso("Entrar com c" + CHR(243) + "digo interno da empresa !!", "")
            THIS.IrParaAba(1, "txt_4c_CodEmpresa")
            loc_lOk = .F.
        ENDIF

        *-- Empresa Sitef ja usada por outra empresa
        IF loc_lOk AND !EMPTY(ALLTRIM(loc_oBO.this_cEmpSitef))
            IF SQLEXEC(gnConnHandle, "SELECT cemps FROM SigCdEmp WHERE cempsitefs = " + EscaparSQL(loc_oBO.this_cEmpSitef), ;
                    "cursor_4c_ChkSitef") > 0
                IF RECCOUNT("cursor_4c_ChkSitef") = 1 AND !(ALLTRIM(cursor_4c_ChkSitef.cemps) == ALLTRIM(loc_oBO.this_cCodigo))
                    MsgAviso("Empresa Sitef J" + CHR(225) + " Utilizada.", "")
                    THIS.IrParaAba(2, "txt_4c_EmpSitef")
                    loc_lOk = .F.
                ENDIF
                USE IN cursor_4c_ChkSitef
            ENDIF
        ENDIF

        *-- CPF / CNPJ
        IF loc_lOk
            loc_cDoc = ALLTRIM(STRTRAN(STRTRAN(STRTRAN(loc_oBO.this_cCgc, ".", ""), "-", ""), "/", ""))
            IF !EMPTY(loc_cDoc)
                IF loc_oBO.this_nTipoCgc = 1
                    IF !fValidarCPF(loc_cDoc)
                        MsgAviso("CPF Inv" + CHR(225) + "lido.", "Aten" + CHR(231) + CHR(227) + "o!")
                        THIS.IrParaAba(1, "txt_4c_Cgc")
                        loc_lOk = .F.
                    ENDIF
                ELSE
                    IF !fValidarCNPJ(loc_cDoc)
                        MsgAviso("CNPJ Inv" + CHR(225) + "lido.", "Aten" + CHR(231) + CHR(227) + "o!")
                        THIS.IrParaAba(1, "txt_4c_Cgc")
                        loc_lOk = .F.
                    ENDIF
                ENDIF
            ENDIF
        ENDIF

        *-- So uma empresa como Escritorio
        IF loc_lOk AND loc_oBO.this_lEscritorio
            IF SQLEXEC(gnConnHandle, "SELECT cemps FROM SigCdEmp WHERE chkesc = 1 AND cemps <> " + EscaparSQL(loc_oBO.this_cCodigo), ;
                    "cursor_4c_ChkEsc") < 1
                MsgErro("Favor Reiniciar o Processo.", "Falha de Conex" + CHR(227) + "o (csChkEsc)")
                loc_lOk = .F.
            ELSE
                IF RECCOUNT("cursor_4c_ChkEsc") > 0
                    MsgAviso("J" + CHR(225) + " Existem Empresas informadas Como Escrit" + CHR(243) + "rio", "Favor Verificar.")
                    THIS.IrParaAba(1, "")
                    loc_lOk = .F.
                ENDIF
                USE IN cursor_4c_ChkEsc
            ENDIF
        ENDIF

        *-- Inscricao Estadual (ISENTA -> ISENTO; DllInscE32 por UF)
        IF loc_lOk
            loc_cIes = UPPER(ALLTRIM(STRTRAN(STRTRAN(STRTRAN(STRTRAN(loc_oBO.this_cIe, ".", ""), "-", ""), "/", ""), " ", "")))
            IF loc_cIes == "ISENTA"
                loc_oBO.this_cIe = "ISENTO"
            ELSE
                IF !EMPTY(loc_cIes)
                    loc_nRet = 0
                    TRY
                        DECLARE INTEGER ConsisteInscricaoEstadual IN "DllInscE32.Dll" STRING @Insc, STRING @Uf
                        loc_nRet = ConsisteInscricaoEstadual(loc_cIes, PADR(loc_oBO.this_cEstado, 2))
                    CATCH TO loc_oErro
                        *-- sem a DLL a IE nao eh conferida, como no Init do legado (Try/Catch)
                        loc_nRet = 0
                    ENDTRY
                    IF loc_nRet = 1
                        MsgAviso("Inscri" + CHR(231) + CHR(227) + "o Estadual Inv" + CHR(225) + "lida Para o Estado " + ;
                            loc_oBO.this_cEstado + " !!!", "Aten" + CHR(231) + CHR(227) + "o!!!")
                        THIS.IrParaAba(1, "txt_4c_IES")
                        loc_lOk = .F.
                    ENDIF
                ENDIF
            ENDIF
        ENDIF

        *-- Encerramento nao pode ser anterior ao inicio das operacoes
        IF loc_lOk AND !EMPTY(THIS.DataParaTela(loc_oBO.this_dDtEncerramento)) AND ;
                THIS.DataParaTela(loc_oBO.this_dDtEncerramento) < THIS.DataParaTela(loc_oBO.this_dDtInicioOperacao)
            MsgAviso("A data de encerramento n" + CHR(227) + "o pode ser anterior a data de in" + CHR(237) + ;
                "cio das opera" + CHR(231) + CHR(245) + "es. Verifique!", "Aten" + CHR(231) + CHR(227) + "o")
            THIS.IrParaAba(1, "txt_4c_DTENCERRAS")
            loc_lOk = .F.
        ENDIF

        *-- INCLUIR: empresa ja cadastrada
        IF loc_lOk AND THIS.this_cModoAtual = "INCLUIR"
            IF SQLEXEC(gnConnHandle, "SELECT cemps FROM SigCdEmp WHERE cemps = " + EscaparSQL(loc_oBO.this_cCodigo), ;
                    "cursor_4c_ChkCod") > 0
                IF RECCOUNT("cursor_4c_ChkCod") > 0
                    MsgAviso("Empresa j" + CHR(225) + " Cadastrada !!", "")
                    THIS.IrParaAba(1, "txt_4c_Codigo")
                    loc_lOk = .F.
                ENDIF
                USE IN cursor_4c_ChkCod
            ENDIF
        ENDIF

        *-- Fiscal: grupo/conta de debito e credito preenchidos juntos (PIS e
        *-- COFINS tambem exigem a aliquota)
        FOR loc_nI = 1 TO 5
            IF !loc_lOk
                EXIT
            ENDIF
            loc_cLinhaO = GETWORDNUM(THIS.this_cLinhasFiscais, loc_nI, ";")
            loc_cLinhaD = GETWORDNUM(THIS.this_cLinhasFiscais, loc_nI + 5, ";")
            loc_cRotulo = GETWORDNUM("Contabil,ICMs,IPI,PIS,COFINS", loc_nI, ",")
            loc_cPorc   = ICASE(loc_nI = 4, "PORCPIS", loc_nI = 5, "PORCCONS", "")
            loc_lVazio = EMPTY(ALLTRIM(EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinhaO, 1, ",") + ".Value"))) OR ;
                EMPTY(ALLTRIM(EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinhaO, 2, ",") + ".Value"))) OR ;
                EMPTY(ALLTRIM(EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinhaD, 1, ",") + ".Value"))) OR ;
                EMPTY(ALLTRIM(EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinhaD, 2, ",") + ".Value")))
            IF !EMPTY(loc_cPorc)
                loc_lVazio = loc_lVazio OR THIS.NumeroDaTela(EVALUATE("loc_oP3.txt_4c__" + loc_cPorc + ".Value")) = 0
            ENDIF
            loc_lPreenchido = !EMPTY(ALLTRIM(EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinhaO, 1, ",") + ".Value"))) OR ;
                !EMPTY(ALLTRIM(EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinhaO, 2, ",") + ".Value"))) OR ;
                !EMPTY(ALLTRIM(EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinhaD, 1, ",") + ".Value"))) OR ;
                !EMPTY(ALLTRIM(EVALUATE("loc_oP3.txt_4c__" + GETWORDNUM(loc_cLinhaD, 2, ",") + ".Value")))
            IF loc_lVazio AND loc_lPreenchido
                MsgErro("Grupos" + IIF(EMPTY(loc_cPorc), " ou Contas", ", Contas ou Porcentagem") + " do " + ;
                    loc_cRotulo + " Invalidos !!!", "")
                THIS.IrParaAba(3, "txt_4c__" + GETWORDNUM(loc_cLinhaO, 1, ","))
                loc_lOk = .F.
            ENDIF
        ENDFOR

        RETURN loc_lOk
    ENDPROC

    *-- leva o usuario para a aba e o campo do erro
    PROTECTED PROCEDURE IrParaAba(par_nAba, par_cCampo)
        LOCAL loc_oCnt, loc_oCampo
        THIS.pgf_4c_Paginas.Page2.opt_4c_Guia.Value = par_nAba
        THIS.AlternarSubPagina(par_nAba)
        loc_oCnt = EVALUATE("THIS.pgf_4c_Paginas.Page2.cnt_4c_Page" + TRANSFORM(par_nAba))
        IF !EMPTY(par_cCampo) AND PEMSTATUS(loc_oCnt, par_cCampo, 5)
            loc_oCampo = EVALUATE("loc_oCnt." + par_cCampo)
            IF loc_oCampo.Visible AND loc_oCampo.Enabled AND THIS.Visible
                loc_oCampo.SetFocus()
            ENDIF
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

        IF USED("cursor_4c_Busca")
            USE IN cursor_4c_Busca
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE

