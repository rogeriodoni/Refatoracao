*==============================================================================
* FormSigAtAop.prg - Formulario de Cadastro de Operacoes do Departamento
* Migrado de: SIGATAOP.SCX (frmcadastro)
*==============================================================================

DEFINE CLASS FormSigAtAop AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Cadastro de Opera" + CHR(231) + CHR(245) + "es do Departamento"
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
    this_lEmLookup       = .F.    && Guarda de reentrancia: picker modal aberto de LostFocus (regra #37)

    *-- Guardas de "valor nao mudou" para os handlers de LostFocus (LostFocus
    *-- dispara SEMPRE, diferente do Valid do legado, que so dispara quando o
    *-- valor MUDA) - evita reabrir o lookup ao simplesmente tabular pelo campo
    this_cUltimoValidarDepartamentoCodValidado  = ""
    this_cUltimoValidarDepartamentoDescValidado = ""
    this_cUltimoValidarCodServicoValidado       = ""
    this_cUltimoValidarDescServicoValidado      = ""
    this_cUltimoValidarCondPagtoValidado        = ""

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
            THIS.this_oBusinessObject = CREATEOBJECT("SigAtAopBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SigAtAopBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigAtAop.InicializarForm")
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
                    IF PEMSTATUS(THIS, "CarregarLista", 5)
                        THIS.CarregarLista()
                    ENDIF
                    THIS.CarregarCursorServicos()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSigAtAop:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigAtAop.InicializarForm")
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
    * ConfigurarPaginaLista - Estrutura completa da Page1 (Lista)
    * Cria faixa do cabecalho (PRIMEIRO AddObject, regra #11), botoes CRUD,
    * container de saida (regra #10 - canonico, prevalece sobre o legado) e
    * o grid que lista os registros de cursor_4c_Dados (operacoes do
    * departamento - SigCdSOp, populado por SigAtAopBO.Buscar()).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado) - PRIMEIRO AddObject da pagina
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

        *-- Container Botoes CRUD (Grupo_op no legado) - canonico Left=542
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

        *-- Container Saida - PADRAO CANONICO (regra #10, prevalece sobre o legado)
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

        *-- Grid de listagem (cursor_4c_Dados: operacoes do departamento - SigCdSOp)
        *-- Canonico framework: Top=117 (88+29 compensacao), Left=12, Width=950, Height=476
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
        loc_oPagina.grd_4c_Lista.ColumnCount = 5
        WITH loc_oPagina.grd_4c_Lista
            .Top                = 117
            .Left               = 12
            .Width              = 950
            .Height             = 476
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
    * Cria faixa do cabecalho (regra #11, nas duas paginas) e container
    * vazio para os botoes de acao. Campos sao preenchidos nas Fases 5-6.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (regra #11 - faixa tambem na pagina Dados)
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

        *-- Container Botoes de Acao (Confirmar/Cancelar - canonico cnt_4c_Salva)
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 33
            .Left        = 842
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

        *-- FASE 5/8: Campos principais - Parte 1 (Departamento + Grade de Operacoes)
        THIS.ConfigurarCamposDepartamento(loc_oPagina)
        THIS.ConfigurarGradeOperacoes(loc_oPagina)
        THIS.ConfigurarOpcoesBaixaPagamento(loc_oPagina)

        *-- FASE 6/8: Campos restantes - Parte 2 (Servico/ISS/Cond Pagto/Valor)
        THIS.ConfigurarCamposServico(loc_oPagina)

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * ConfigurarCamposServico - Dados do Servico (Page2) - 2a metade dos campos
    * Legado: Label2/get_CodServ (SigCdPro.cPros), Label5/get_VlServ
    * (nVlServs), Label3/get_ISS (nAliIss), Label4/get_CondPag (SigOpFp.fPags).
    * get_CodServ/get_DescServ fazem lookup bidirecional no cursor LOCAL
    * cursor_4c_Servicos (equivalente ao crSigCdPro do legado: produtos do
    * grupo marcado como Servico, SigCdGrp.Servicos=1), carregado uma vez em
    * InicializarForm -> CarregarCursorServicos. get_CondPag faz fwBuscaExt
    * em SigOpFp (fPags).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarCamposServico(par_oPagina)
        par_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH par_oPagina.lbl_4c_Label2
            .Caption   = "C" + CHR(243) + "d. Servi" + CHR(231) + "o :"
            .Top       = 460
            .Left      = 143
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

        *-- get_CodServ -> txt_4c__CodServ (SigCdPro.cPros, char(14) - rule #19)
        par_oPagina.AddObject("txt_4c__CodServ", "TextBox")
        WITH par_oPagina.txt_4c__CodServ
            .Top       = 453
            .Left      = 222
            .Width     = 108
            .Height    = 25
            .MaxLength = 14
            .Format    = "K"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- get_DescServ -> txt_4c__DescServ (SigCdPro.dPros, char(65))
        par_oPagina.AddObject("txt_4c__DescServ", "TextBox")
        WITH par_oPagina.txt_4c__DescServ
            .Top       = 453
            .Left      = 331
            .Width     = 298
            .Height    = 25
            .MaxLength = 65
            .Format    = "K"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Lookup bidirecional em cursor_4c_Servicos (local) - regra #47:
        *-- LostFocus, nao KeyPress (o legado so valida ao SAIR do campo).
        BINDEVENT(par_oPagina.txt_4c__CodServ,  "LostFocus", THIS, "ValidarCodServico")
        BINDEVENT(par_oPagina.txt_4c__DescServ, "LostFocus", THIS, "ValidarDescServico")

        par_oPagina.AddObject("lbl_4c_Label3", "Label")
        WITH par_oPagina.lbl_4c_Label3
            .Caption   = "% ISS :"
            .Top       = 486
            .Left      = 337
            .Width     = 39
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        *-- get_ISS -> txt_4c__ISS (SigCdSOp.nAliIss, numeric(4,2))
        par_oPagina.AddObject("txt_4c__ISS", "TextBox")
        WITH par_oPagina.txt_4c__ISS
            .Top       = 482
            .Left      = 384
            .Width     = 50
            .Height    = 25
            .InputMask = "99.99"
            .Format    = "K"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        par_oPagina.AddObject("lbl_4c_Label4", "Label")
        WITH par_oPagina.lbl_4c_Label4
            .Caption   = "Cond Pagto : "
            .Top       = 486
            .Left      = 437
            .Width     = 68
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        *-- get_CondPag -> txt_4c__CondPag (SigOpFp.fPags, char(12))
        par_oPagina.AddObject("txt_4c__CondPag", "TextBox")
        WITH par_oPagina.txt_4c__CondPag
            .Top       = 482
            .Left      = 513
            .Width     = 95
            .Height    = 25
            .MaxLength = 12
            .Format    = "K"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Lookup em SigOpFp (fPags) - regra #47: LostFocus.
        BINDEVENT(par_oPagina.txt_4c__CondPag, "LostFocus", THIS, "ValidarCondPagto")

        par_oPagina.AddObject("lbl_4c_Label5", "Label")
        WITH par_oPagina.lbl_4c_Label5
            .Caption   = "Valor Servi" + CHR(231) + "o :"
            .Top       = 488
            .Left      = 142
            .Width     = 71
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        *-- get_VlServ -> txt_4c__VlServ (SigCdSOp.nVlServs, numeric(11,2))
        par_oPagina.AddObject("txt_4c__VlServ", "TextBox")
        WITH par_oPagina.txt_4c__VlServ
            .Top       = 482
            .Left      = 222
            .Width     = 110
            .Height    = 25
            .InputMask = "9,999,999.99"
            .Format    = "K"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Value     = 0
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarCamposDepartamento - Selecao do Departamento (Page2)
    * Legado: SIGATAOP.PAGINA.DADOS.Label1 / GetCodDp / GetDesDp
    * GetCodDp.Valid faz fwBuscaExt em SigCdDpt (Codigos/Descricaos) e preenche
    * GetDesDp; GetDesDp.Valid faz o caminho inverso. O BINDEVENT dessa busca
    * (F4/LostFocus -> SigCdDpt) eh cablado na fase de lookups (regra #47).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarCamposDepartamento(par_oPagina)
        par_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH par_oPagina.lbl_4c_Label1
            .Caption   = "Departamento :"
            .Top       = 211
            .Left      = 135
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

        *-- GetCodDp -> txt_4c_CodDp (this_cCodigo: codigo do Departamento, SigCdDpt)
        par_oPagina.AddObject("txt_4c_CodDp", "TextBox")
        WITH par_oPagina.txt_4c_CodDp
            .Top       = 204
            .Left      = 227
            .Width     = 100
            .Height    = 25
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- GetDesDp -> txt_4c_DesDp (descricao do Departamento, somente leitura)
        par_oPagina.AddObject("txt_4c_DesDp", "TextBox")
        WITH par_oPagina.txt_4c_DesDp
            .Top       = 204
            .Left      = 330
            .Width     = 280
            .Height    = 25
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Value     = ""
            .ReadOnly  = .T.
            .TabStop   = .F.
            .Visible   = .T.
        ENDWITH

        *-- Lookup bidirecional em SigCdDpt (Codigos/Descricaos) - legado:
        *-- GetCodDp.Valid busca por Codigos, GetDesDp.Valid busca por
        *-- Descricaos; os dois preenchem AMBOS os campos (regra #47: LostFocus,
        *-- nao KeyPress - o legado so valida ao SAIR do campo).
        BINDEVENT(par_oPagina.txt_4c_CodDp, "LostFocus", THIS, "ValidarDepartamentoCod")
        BINDEVENT(par_oPagina.txt_4c_DesDp, "LostFocus", THIS, "ValidarDepartamentoDesc")
    ENDPROC

    *===========================================================================
    * ConfigurarGradeOperacoes - Grade de Operacoes do Departamento (Page2)
    * Legado: SIGATAOP.PAGINA.DADOS.Grid1 (Operacoes/G/OS) + Commandgroup1
    * (Inserir/Excluir linha). Cada linha da grade = 1 operacao (dopes) do
    * departamento, com os flags Gera Operacao (geropers) e Gera Ordem de
    * Servico (geropservs). Grade local (cursor_4c_GradeOperacoes); a coluna
    * Operacao ganha lookup F4 (SigCdOpe) na fase de lookups, e a populacao a
    * partir do departamento selecionado entra na fase de carga de dados.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarGradeOperacoes(par_oPagina)
        IF !USED("cursor_4c_GradeOperacoes")
            SET NULL ON
            CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
            SET NULL OFF
        ENDIF

        par_oPagina.AddObject("grd_4c_Dados", "Grid")
        *-- ColumnCount e RecordSource FORA do WITH (Problema 36)
        par_oPagina.grd_4c_Dados.ColumnCount  = 3
        par_oPagina.grd_4c_Dados.RecordSource = "cursor_4c_GradeOperacoes"
        WITH par_oPagina.grd_4c_Dados
            .Top        = 234
            .Left       = 208
            .Width      = 245
            .Height     = 214
            .FontName   = "Tahoma"
            .FontSize   = 8
            .ForeColor  = RGB(90, 90, 90)
            .BackColor  = RGB(255, 255, 255)
            .DeleteMark = .F.
            .RecordMark = .F.
            .ScrollBars = 2
            .GridLines  = 3

            *-- ControlSource APOS RecordSource (Problema 48 - senao eh sobrescrito)
            .Column1.ControlSource = "cursor_4c_GradeOperacoes.dopes"
            .Column2.ControlSource = "cursor_4c_GradeOperacoes.geropers"
            .Column3.ControlSource = "cursor_4c_GradeOperacoes.geropservs"

            .Column1.Width = 150
            .Column2.Width = 40
            .Column3.Width = 40

            *-- Headers APOS RecordSource (Problema 2/32 - RecordSource reseta captions)
            .Column1.Header1.Caption = "Opera" + CHR(231) + CHR(245) + "es"
            .Column2.Header1.Caption = "G"
            .Column3.Header1.Caption = "OS"

            *-- Lookup da Operacao (SigCdOpe/Dopes): classe TextBox com Valid
            *-- embutido (regra #46/#18) - BINDEVENT em Valid de Column.Text1
            *-- nao eh confiavel.
            .Column1.AddObject("txt_4c_Operacao", "TextBoxOperacaoSOp_4c")
            .Column1.CurrentControl = "txt_4c_Operacao"
            .Column1.Sparse         = .F.

            .Visible = .T.
        ENDWITH

        *-- Commandgroup1 -> obj_4c_Commandgroup1 (Inserir/Excluir linha da grade)
        par_oPagina.AddObject("obj_4c_Commandgroup1", "CommandGroup")
        WITH par_oPagina.obj_4c_Commandgroup1
            .ButtonCount = 2
            .Top         = 395
            .Left        = 467
            .Width       = 90
            .Height      = 50
            .Visible     = .T.
        ENDWITH

        WITH par_oPagina.obj_4c_Commandgroup1.Buttons(1)
            .Caption   = "Inserir"
            .Top       = 5
            .Left      = 5
            .Width     = 40
            .Height    = 40
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .AutoSize  = .F.
            .Themes    = .F.
        ENDWITH

        WITH par_oPagina.obj_4c_Commandgroup1.Buttons(2)
            .Caption   = "Excluir"
            .Top       = 5
            .Left      = 45
            .Width     = 40
            .Height    = 40
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .AutoSize  = .F.
            .Themes    = .F.
        ENDWITH

        BINDEVENT(par_oPagina.obj_4c_Commandgroup1, "Click", THIS, "GradeOperacoesClick")
    ENDPROC

    *===========================================================================
    * GradeOperacoesClick - Handler do Commandgroup1 (Inserir/Excluir linha)
    * Legado: Button1.Click insere linha em branco (se nao houver uma vazia) e
    * foca a 1a coluna; Button2.Click exclui a linha atual e volta ao topo.
    * REGRA #3/#17: metodo PUBLIC (BINDEVENT exige) e CATCH nunca silencioso.
    *===========================================================================
    PROCEDURE GradeOperacoesClick()
        LOCAL loc_nOpcao

        TRY
            loc_nOpcao = THIS.pgf_4c_Paginas.Page2.obj_4c_Commandgroup1.Value

            IF !USED("cursor_4c_GradeOperacoes")
                SET NULL ON
                CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
                SET NULL OFF
            ENDIF

            IF loc_nOpcao = 1
                SELECT cursor_4c_GradeOperacoes
                LOCATE FOR EMPTY(dopes)
                IF EOF()
                    APPEND BLANK
                    REPLACE geropers WITH 0, geropservs WITH 0
                    GO BOTTOM
                ENDIF
                THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.SetFocus()
                THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Column1.SetFocus()
            ELSE
                IF RECCOUNT("cursor_4c_GradeOperacoes") > 0
                    SELECT cursor_4c_GradeOperacoes
                    DELETE
                    GO TOP
                    THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro na grade de opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
                loException.Message, "FormSigAtAop.GradeOperacoesClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * CarregarCursorServicos - Carrega cursor_4c_Servicos (local)
    * Legado (Init): lcQuery = Select a.Cpros, a.Dpros From SigCdPro a,
    * SigCdGrp b Where a.Cgrus = b.Cgrus And b.Servicos = 1 -> crSigCdPro,
    * indexado em Cpros e Dpros para Seek. Usado pelo lookup bidirecional de
    * get_CodServ/get_DescServ (ConfigurarCamposServico).
    *===========================================================================
    PROTECTED PROCEDURE CarregarCursorServicos()
        LOCAL loc_cSQL, loc_nResultado

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                IF !USED("cursor_4c_Servicos")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Servicos (Cpros C(14), Dpros C(65))
                    SET NULL OFF
                    SELECT cursor_4c_Servicos
                    INDEX ON Cpros TAG Cpros
                    INDEX ON Dpros TAG Dpros
                ENDIF
            ELSE
                IF USED("cursor_4c_Servicos")
                    USE IN cursor_4c_Servicos
                ENDIF

                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    SELECT a.cpros AS Cpros, a.dpros AS Dpros
                    FROM SigCdPro a INNER JOIN SigCdGrp b ON a.cgrus = b.cgrus
                    WHERE b.servicos = 1
                ENDTEXT

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Servicos")

                IF loc_nResultado >= 0 AND USED("cursor_4c_Servicos")
                    SELECT cursor_4c_Servicos
                    INDEX ON Cpros TAG Cpros
                    INDEX ON Dpros TAG Dpros
                ELSE
                    MostrarErro("Erro ao carregar servi" + CHR(231) + "os:" + CHR(13) + ;
                        CapturarErroSQL(), "FormSigAtAop.CarregarCursorServicos")
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar servi" + CHR(231) + "os:" + CHR(13) + ;
                loException.Message, "FormSigAtAop.CarregarCursorServicos")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ValidarDepartamentoCod / ValidarDepartamentoDesc - LostFocus (regra #47)
    * Legado: GetCodDp.Valid busca por Codigos; GetDesDp.Valid busca por
    * Descricaos. Os dois preenchem AMBOS os campos (SigCdDpt).
    *===========================================================================
    PROCEDURE ValidarDepartamentoCod()
        LOCAL loc_oPg2, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        TRY
            loc_oPg2   = THIS.pgf_4c_Paginas.Page2
            loc_cValor = ALLTRIM(loc_oPg2.txt_4c_CodDp.Value)

            IF loc_cValor == THIS.this_cUltimoValidarDepartamentoCodValidado
                RETURN
            ENDIF

            IF EMPTY(loc_cValor)
                loc_oPg2.txt_4c_DesDp.Value = ""
            ELSE
                THIS.AbrirLookupDepartamento("Codigos")
            ENDIF

            THIS.this_cUltimoValidarDepartamentoCodValidado = loc_cValor
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.ValidarDepartamentoCod: " + loException.Message, "Erro")
        ENDTRY
    ENDPROC

    PROCEDURE ValidarDepartamentoDesc()
        LOCAL loc_oPg2, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        TRY
            loc_oPg2   = THIS.pgf_4c_Paginas.Page2
            loc_cValor = ALLTRIM(loc_oPg2.txt_4c_DesDp.Value)

            IF loc_cValor == THIS.this_cUltimoValidarDepartamentoDescValidado
                RETURN
            ENDIF

            IF !EMPTY(loc_cValor)
                THIS.AbrirLookupDepartamento("Descricaos")
            ENDIF

            THIS.this_cUltimoValidarDepartamentoDescValidado = loc_cValor
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.ValidarDepartamentoDesc: " + loException.Message, "Erro")
        ENDTRY
    ENDPROC

    *===========================================================================
    * AbrirLookupDepartamento - Lookup em SigCdDpt (Codigos/Descricaos)
    * par_cCampoBusca indica qual campo foi editado ("Codigos" ou
    * "Descricaos") - o FormBuscaAuxiliar busca por ele, e a selecao preenche
    * SEMPRE os dois campos do form (regra #37).
    *===========================================================================
    PROTECTED PROCEDURE AbrirLookupDepartamento(par_cCampoBusca)
        LOCAL loc_oPg2, loc_cValor, loc_oBusca
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = IIF(par_cCampoBusca == "Codigos", ;
            ALLTRIM(loc_oPg2.txt_4c_CodDp.Value), ALLTRIM(loc_oPg2.txt_4c_DesDp.Value))

        THIS.this_lEmLookup = .T.
        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdDpt", "cursor_4c_BuscaDpt", par_cCampoBusca, loc_cValor, ;
                "Departamento")

            IF VARTYPE(loc_oBusca) = "O"
                IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
                    IF USED("cursor_4c_BuscaDpt")
                        loc_oPg2.txt_4c_CodDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Codigos)
                        loc_oPg2.txt_4c_DesDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Descricaos)
                    ENDIF
                ELSE
                    IF !loc_oBusca.this_lAchouRegistro
                        loc_oBusca.mAddColuna("Codigos",    "", "C" + CHR(243) + "digo")
                        loc_oBusca.mAddColuna("Descricaos", "", "Descri" + CHR(231) + CHR(227) + "o")
                        loc_oBusca.Show()
                        IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDpt")
                            loc_oPg2.txt_4c_CodDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Codigos)
                            loc_oPg2.txt_4c_DesDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Descricaos)
                        ENDIF
                    ENDIF
                ENDIF
                loc_oBusca.Release()
            ENDIF
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.AbrirLookupDepartamento: " + loException.Message, "Erro")
        ENDTRY
        *-- Liberar DEPOIS do ENDTRY, para valer tambem quando o CATCH dispara
        THIS.this_lEmLookup = .F.

        IF USED("cursor_4c_BuscaDpt")
            USE IN cursor_4c_BuscaDpt
        ENDIF
    ENDPROC

    *===========================================================================
    * ValidarCodServico / ValidarDescServico - LostFocus (regra #47)
    * Legado: get_CodServ.Valid busca por cPros no cursor local crSigCdPro
    * (Seek); get_DescServ.Valid busca por dPros. Campo vazio limpa os DOIS
    * (comportamento do "Else" do legado).
    *===========================================================================
    PROCEDURE ValidarCodServico()
        LOCAL loc_oPg2, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        TRY
            loc_oPg2   = THIS.pgf_4c_Paginas.Page2
            loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CodServ.Value)

            IF loc_cValor == THIS.this_cUltimoValidarCodServicoValidado
                RETURN
            ENDIF

            IF EMPTY(loc_cValor)
                loc_oPg2.txt_4c__CodServ.Value  = ""
                loc_oPg2.txt_4c__DescServ.Value = ""
            ELSE
                THIS.AbrirLookupCodServico()
            ENDIF

            THIS.this_cUltimoValidarCodServicoValidado = loc_cValor
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.ValidarCodServico: " + loException.Message, "Erro")
        ENDTRY
    ENDPROC

    PROCEDURE ValidarDescServico()
        LOCAL loc_oPg2, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        TRY
            loc_oPg2   = THIS.pgf_4c_Paginas.Page2
            loc_cValor = ALLTRIM(loc_oPg2.txt_4c__DescServ.Value)

            IF loc_cValor == THIS.this_cUltimoValidarDescServicoValidado
                RETURN
            ENDIF

            IF EMPTY(loc_cValor)
                loc_oPg2.txt_4c__CodServ.Value  = ""
                loc_oPg2.txt_4c__DescServ.Value = ""
            ELSE
                THIS.AbrirLookupDescServico()
            ENDIF

            THIS.this_cUltimoValidarDescServicoValidado = loc_cValor
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.ValidarDescServico: " + loException.Message, "Erro")
        ENDTRY
    ENDPROC

    *===========================================================================
    * AbrirLookupCodServico / AbrirLookupDescServico - cursor_4c_Servicos
    * Primeiro tenta SEEK exato no cursor local (ja carregado em
    * InicializarForm); sem match, usa DefinirCursor+Mostrar (Pattern A -
    * cursor pre-populado) para exibir a grade de selecao.
    *===========================================================================
    PROTECTED PROCEDURE AbrirLookupCodServico()
        LOCAL loc_oPg2, loc_cValor, loc_oBusca
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CodServ.Value)

        THIS.this_lEmLookup = .T.
        TRY
            IF !USED("cursor_4c_Servicos")
                THIS.CarregarCursorServicos()
            ENDIF

            IF USED("cursor_4c_Servicos") AND SEEK(loc_cValor, "cursor_4c_Servicos", "Cpros")
                loc_oPg2.txt_4c__CodServ.Value  = ALLTRIM(cursor_4c_Servicos.Cpros)
                loc_oPg2.txt_4c__DescServ.Value = ALLTRIM(cursor_4c_Servicos.Dpros)
            ELSE
                IF USED("cursor_4c_Servicos")
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                    loc_oBusca.DefinirCursor("cursor_4c_Servicos", "Cpros", "Dpros", "Servi" + CHR(231) + "os")
                    IF loc_oBusca.Mostrar()
                        loc_oPg2.txt_4c__CodServ.Value  = loc_oBusca.cCodigoSelecionado
                        loc_oPg2.txt_4c__DescServ.Value = loc_oBusca.cDescricaoSelecionada
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.AbrirLookupCodServico: " + loException.Message, "Erro")
        ENDTRY
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE AbrirLookupDescServico()
        LOCAL loc_oPg2, loc_cValor, loc_oBusca
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg2.txt_4c__DescServ.Value)

        THIS.this_lEmLookup = .T.
        TRY
            IF !USED("cursor_4c_Servicos")
                THIS.CarregarCursorServicos()
            ENDIF

            IF USED("cursor_4c_Servicos") AND SEEK(loc_cValor, "cursor_4c_Servicos", "Dpros")
                loc_oPg2.txt_4c__CodServ.Value  = ALLTRIM(cursor_4c_Servicos.Cpros)
                loc_oPg2.txt_4c__DescServ.Value = ALLTRIM(cursor_4c_Servicos.Dpros)
            ELSE
                IF USED("cursor_4c_Servicos")
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                    loc_oBusca.DefinirCursor("cursor_4c_Servicos", "Dpros", "Cpros", "Servi" + CHR(231) + "os")
                    IF loc_oBusca.Mostrar()
                        loc_oPg2.txt_4c__DescServ.Value = loc_oBusca.cCodigoSelecionado
                        loc_oPg2.txt_4c__CodServ.Value  = loc_oBusca.cDescricaoSelecionada
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.AbrirLookupDescServico: " + loException.Message, "Erro")
        ENDTRY
        THIS.this_lEmLookup = .F.
    ENDPROC

    *===========================================================================
    * ValidarCondPagto / AbrirLookupCondPagto - LostFocus (regra #47)
    * Legado: get_CondPag.Valid faz fwBuscaExt em SigOpFp (campo fPags).
    *===========================================================================
    PROCEDURE ValidarCondPagto()
        LOCAL loc_oPg2, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        TRY
            loc_oPg2   = THIS.pgf_4c_Paginas.Page2
            loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CondPag.Value)

            IF loc_cValor == THIS.this_cUltimoValidarCondPagtoValidado
                RETURN
            ENDIF

            IF !EMPTY(loc_cValor)
                THIS.AbrirLookupCondPagto()
            ENDIF

            THIS.this_cUltimoValidarCondPagtoValidado = loc_cValor
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.ValidarCondPagto: " + loException.Message, "Erro")
        ENDTRY
    ENDPROC

    PROTECTED PROCEDURE AbrirLookupCondPagto()
        LOCAL loc_oPg2, loc_cValor, loc_oBusca
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CondPag.Value)

        THIS.this_lEmLookup = .T.
        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigOpFp", "cursor_4c_BuscaCondPag", "fPags", loc_cValor, ;
                "Condi" + CHR(231) + CHR(227) + "o de Pagamento")

            IF VARTYPE(loc_oBusca) = "O"
                IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
                    IF USED("cursor_4c_BuscaCondPag")
                        loc_oPg2.txt_4c__CondPag.Value = ALLTRIM(cursor_4c_BuscaCondPag.fPags)
                    ENDIF
                ELSE
                    IF !loc_oBusca.this_lAchouRegistro
                        loc_oBusca.mAddColuna("fPags", "", "Cond Pagto")
                        loc_oBusca.Show()
                        IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCondPag")
                            loc_oPg2.txt_4c__CondPag.Value = ALLTRIM(cursor_4c_BuscaCondPag.fPags)
                        ENDIF
                    ENDIF
                ENDIF
                loc_oBusca.Release()
            ENDIF
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.AbrirLookupCondPagto: " + loException.Message, "Erro")
        ENDTRY
        THIS.this_lEmLookup = .F.

        IF USED("cursor_4c_BuscaCondPag")
            USE IN cursor_4c_BuscaCondPag
        ENDIF
    ENDPROC

    *===========================================================================
    * ValidarOperacaoGradeExec - Valid da celula Operacao (Grid1.Column1)
    * Chamado pela classe TextBoxOperacaoSOp_4c (textboxgridlookup.PRG) via
    * THISFORM - PUBLIC obrigatorio (regra #3). Dentro do Valid o valor
    * digitado esta em par_oTxt.Value, o cursor da grade ainda nao recebeu
    * (regra #46) - atribuir par_oTxt.Value basta, o Grid regrava no commit
    * da celula.
    *===========================================================================
    PROCEDURE ValidarOperacaoGradeExec(par_oTxt)
        LOCAL loc_cValor
        loc_cValor = ALLTRIM(par_oTxt.Value)

        IF !EMPTY(loc_cValor)
            THIS.AbrirBuscaOperacaoGrade(par_oTxt)
        ENDIF

        RETURN .T.
    ENDPROC

    *===========================================================================
    * AbrirBuscaOperacaoGrade - Lookup em SigCdOpe (Dopes - PK e descricao)
    *===========================================================================
    PROTECTED PROCEDURE AbrirBuscaOperacaoGrade(par_oTxt)
        LOCAL loc_cValor, loc_oBusca

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        loc_cValor = ALLTRIM(par_oTxt.Value)
        THIS.this_lEmLookup = .T.
        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdOpe", "cursor_4c_BuscaOperacao", "Dopes", loc_cValor, ;
                "Opera" + CHR(231) + CHR(227) + "o")

            IF VARTYPE(loc_oBusca) = "O"
                IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
                    IF USED("cursor_4c_BuscaOperacao")
                        par_oTxt.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
                    ENDIF
                ELSE
                    IF !loc_oBusca.this_lAchouRegistro
                        loc_oBusca.mAddColuna("Dopes", "", "C" + CHR(243) + "digo")
                        loc_oBusca.Show()
                        IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOperacao")
                            par_oTxt.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
                        ENDIF
                    ENDIF
                ENDIF
                loc_oBusca.Release()
            ENDIF
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.AbrirBuscaOperacaoGrade: " + loException.Message, "Erro")
        ENDTRY
        THIS.this_lEmLookup = .F.

        IF USED("cursor_4c_BuscaOperacao")
            USE IN cursor_4c_BuscaOperacao
        ENDIF
    ENDPROC

    *===========================================================================
    * ConfigurarOpcoesBaixaPagamento - OptionGroups de opcao (Page2)
    * Legado: SIGATAOP.PAGINA.DADOS.Optiongroup1 (noptbxas) e Optiongroup2
    * (noptpagos). REGRA #33: OptionGroup NAO tem ForeColor/BackStyle proprios
    * - cor e estilo vao nos Buttons().
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarOpcoesBaixaPagamento(par_oPagina)
        par_oPagina.AddObject("obj_4c_Optiongroup1", "OptionGroup")
        WITH par_oPagina.obj_4c_Optiongroup1
            .ButtonCount = 3
            .Top         = 234
            .Left        = 466
            .Width       = 136
            .Height      = 64
            .Value       = 1
            .Visible     = .T.
        ENDWITH
        WITH par_oPagina.obj_4c_Optiongroup1.Buttons(1)
            .Caption   = "Baixado"
            .BackStyle = 0
            .Top       = 5
            .Left      = 5
            .Width     = 56
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Themes    = .F.
        ENDWITH
        WITH par_oPagina.obj_4c_Optiongroup1.Buttons(2)
            .Caption   = "N" + CHR(227) + "o Baixado"
            .BackStyle = 0
            .Top       = 24
            .Left      = 5
            .Width     = 78
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Themes    = .F.
        ENDWITH
        WITH par_oPagina.obj_4c_Optiongroup1.Buttons(3)
            .Caption   = "Todos"
            .BackStyle = 0
            .Top       = 43
            .Left      = 5
            .Width     = 47
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Themes    = .F.
        ENDWITH

        par_oPagina.AddObject("obj_4c_Optiongroup2", "OptionGroup")
        WITH par_oPagina.obj_4c_Optiongroup2
            .ButtonCount = 3
            .Top         = 297
            .Left        = 466
            .Width       = 136
            .Height      = 64
            .Value       = 1
            .Visible     = .T.
        ENDWITH
        WITH par_oPagina.obj_4c_Optiongroup2.Buttons(1)
            .Caption   = "Pago"
            .BackStyle = 0
            .Top       = 5
            .Left      = 5
            .Width     = 61
            .Height    = 17
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Themes    = .F.
        ENDWITH
        WITH par_oPagina.obj_4c_Optiongroup2.Buttons(2)
            .Caption   = "N" + CHR(227) + "o Pago"
            .BackStyle = 0
            .Top       = 24
            .Left      = 5
            .Width     = 64
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Themes    = .F.
        ENDWITH
        WITH par_oPagina.obj_4c_Optiongroup2.Buttons(3)
            .Caption   = "Todos"
            .BackStyle = 0
            .Top       = 43
            .Left      = 5
            .Width     = 61
            .Height    = 17
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Themes    = .F.
        ENDWITH
    ENDPROC

    *===========================================================================
    * CarregarLista - Carrega dados no grid da Page1
    * Operacoes do departamento (SigCdSOp, via SigAtAopBO.Buscar() -> cursor_4c_Dados)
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

                *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH - Problema 36)
                loc_oGrid.ColumnCount = 5
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.codigos"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.dopes"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.cDescServ"
                loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.fpags"
                loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.nvlservs"

                loc_oGrid.Column1.Width = 80
                loc_oGrid.Column2.Width = 150
                loc_oGrid.Column3.Width = 350
                loc_oGrid.Column4.Width = 150
                loc_oGrid.Column5.Width = 150

                *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
                *-- Column1 lista "codigos" (codigo do departamento) - legado (Init, tasks\task835)
                *-- reserva "Departamento" para a coluna Descricaos e usa "C?digo" para "codigos"
                *-- (pColuna('codigos','','','C?digo',080,.T.) / pColuna('Descricaos','','','Departamento',290,.T.))
                loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
                loc_oGrid.Column2.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
                loc_oGrid.Column3.Header1.Caption = "Servi" + CHR(231) + "o"
                loc_oGrid.Column4.Header1.Caption = "Cond Pagto"
                loc_oGrid.Column5.Header1.Caption = "Valor Servi" + CHR(231) + "o"

                THIS.FormatarGridLista(loc_oGrid)
                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigAtAop.CarregarLista")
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

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
                "FormSigAtAop.AlternarPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Inicia inclusao de novas operacoes para um departamento
    * Legado: GetCodDp.When = "pcEscolha='PROCURAR'" - o codigo do departamento
    * so e digitavel ANTES de fixar o registro; aqui isso vira "editavel so em
    * INCLUIR" (HabilitarCampos), pois a grade de operacoes (grd_4c_Dados /
    * cursor_4c_GradeOperacoes) pertence inteira a esse departamento. Usuario
    * escolhe o departamento (lookup LostFocus ja cablado em
    * ValidarDepartamentoCod/Desc) e inclui as operacoes na grade
    * (Commandgroup1 - GradeOperacoesClick); BtnSalvarClick grava 1 linha de
    * SigCdSOp por operacao da grade, compartilhando os campos de
    * servico/pagamento/opcoes.
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        TRY
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.this_cModoAtual = "INCLUIR"
            THIS.LimparCampos()
            THIS.HabilitarCampos(.T.)
            THIS.AlternarPagina(2)
            THIS.pgf_4c_Paginas.Page2.txt_4c_CodDp.SetFocus()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtAop.BtnIncluirClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnAlterarClick - Altera o registro selecionado na lista (cidchaves)
    * Carrega o BO pela chave do registro clicado, repassa para o form
    * (BOParaForm) e recarrega a grade com TODAS as operacoes do mesmo
    * departamento (CarregarGradeOperacoesPorDepartamento).
    *===========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_cIdChaves

        TRY
            loc_cIdChaves = THIS.ObterCidChavesSelecionado()

            IF EMPTY(loc_cIdChaves)
                MsgAviso("Selecione um registro para alterar!")
            ELSE
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cIdChaves)
                    THIS.this_oBusinessObject.EditarRegistro()
                    THIS.this_cModoAtual = "ALTERAR"
                    THIS.BOParaForm()
                    THIS.CarregarGradeOperacoesPorDepartamento(THIS.this_oBusinessObject.this_cCodigo)
                    THIS.HabilitarCampos(.T.)
                    THIS.AlternarPagina(2)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtAop.BtnAlterarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnVisualizarClick - Visualiza o registro selecionado (somente leitura)
    * Vinculado tambem ao DblClick do grd_4c_Lista (ConfigurarPaginaLista).
    *===========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_cIdChaves

        TRY
            loc_cIdChaves = THIS.ObterCidChavesSelecionado()

            IF EMPTY(loc_cIdChaves)
                MsgAviso("Selecione um registro para visualizar!")
            ELSE
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cIdChaves)
                    THIS.this_cModoAtual = "VISUALIZAR"
                    THIS.BOParaForm()
                    THIS.CarregarGradeOperacoesPorDepartamento(THIS.this_oBusinessObject.this_cCodigo)
                    THIS.HabilitarCampos(.F.)
                    THIS.AlternarPagina(2)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtAop.BtnVisualizarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnExcluirClick - Exclui o registro (cidchaves) selecionado na lista
    * Regra #20: BusinessBase.Excluir() ja reporta falha - sem ELSE aqui.
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cIdChaves, loc_cCodigo, loc_cDopes

        TRY
            loc_cIdChaves = THIS.ObterCidChavesSelecionado()

            IF EMPTY(loc_cIdChaves)
                MsgAviso("Selecione um registro para excluir!")
            ELSE
                SELECT cursor_4c_Dados
                loc_cCodigo = ALLTRIM(codigos)
                loc_cDopes  = ALLTRIM(dopes)

                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o da opera" + CHR(231) + CHR(227) + "o " + ;
                        loc_cDopes + " do departamento " + loc_cCodigo + "?", ;
                        "Confirmar Exclus" + CHR(227) + "o")
                    IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cIdChaves)
                        IF THIS.this_oBusinessObject.Excluir()
                            MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!", "Confirmar")
                            THIS.CarregarLista()
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtAop.BtnExcluirClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Grava 1 linha de SigCdSOp por operacao da grade
    * (cursor_4c_GradeOperacoes), compartilhando codigo do departamento e os
    * campos de servico/pagamento/opcoes da Page2. Linha ja existente
    * (mesmo codigos+dopes) grava como UPDATE, senao INSERT.
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_lResultado, loc_oPg2, loc_oBO, loc_cCodigo, loc_nRegistrosGravados, loc_cIdChavesLinha
        loc_lResultado = .F.
        loc_nRegistrosGravados = 0

        loc_oPg2    = THIS.pgf_4c_Paginas.Page2
        loc_cCodigo = ALLTRIM(loc_oPg2.txt_4c_CodDp.Value)

        IF EMPTY(loc_cCodigo)
            MsgAviso("Informe o departamento.", "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        IF !USED("cursor_4c_GradeOperacoes") OR RECCOUNT("cursor_4c_GradeOperacoes") = 0
            MsgAviso("Inclua pelo menos uma opera" + CHR(231) + CHR(227) + "o na grade.", ;
                "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        TRY
            loc_oBO = THIS.this_oBusinessObject

            SELECT cursor_4c_GradeOperacoes
            SCAN FOR !EMPTY(dopes)
                loc_cIdChavesLinha = THIS.ObterIdChavesExistente(loc_cCodigo, ALLTRIM(dopes))

                IF EMPTY(loc_cIdChavesLinha)
                    loc_oBO.NovoRegistro()
                ELSE
                    loc_oBO.EditarRegistro()
                    loc_oBO.this_cIdChaves = loc_cIdChavesLinha
                ENDIF

                *-- Campos COMPARTILHADOS por todas as linhas (Departamento,
                *-- Servico/ISS/Cond.Pagto/Valor, opcoes de Baixa/Pagamento)
                THIS.FormParaBO()

                *-- Campos POR LINHA da grade (variam a cada operacao)
                loc_oBO.this_cDopes      = ALLTRIM(dopes)
                loc_oBO.this_nGerOpers   = geropers
                loc_oBO.this_nGerOpServs = geropservs

                IF loc_oBO.Salvar()
                    loc_nRegistrosGravados = loc_nRegistrosGravados + 1
                ENDIF

                SELECT cursor_4c_GradeOperacoes
            ENDSCAN

            IF loc_nRegistrosGravados > 0
                MsgInfo("Registro salvo com sucesso!", "Confirmar")
                THIS.this_cModoAtual = "LISTA"
                THIS.AlternarPagina(1)
                loc_lResultado = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtAop.BtnSalvarClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Cancela edicao e volta para a Lista
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        TRY
            THIS.this_cModoAtual = "LISTA"
            THIS.AlternarPagina(1)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtAop.BtnCancelarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - Lookup em SigCdDpt para localizar departamento na lista
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        LOCAL loc_oBusca, loc_cFiltro, loc_oGrid

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdDpt", "cursor_4c_BuscaDpt", "Codigos", "", "Buscar Departamento")

            IF VARTYPE(loc_oBusca) = "O"
                loc_oBusca.mAddColuna("Codigos",    "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna("Descricaos", "", "Descri" + CHR(231) + CHR(227) + "o")
                loc_oBusca.Show()

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDpt")
                    SELECT cursor_4c_BuscaDpt
                    loc_cFiltro = ALLTRIM(cursor_4c_BuscaDpt.Codigos)
                    loc_oGrid   = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
                    IF USED("cursor_4c_Dados")
                        SELECT cursor_4c_Dados
                        LOCATE FOR ALLTRIM(codigos) = loc_cFiltro
                        loc_oGrid.Refresh()
                    ENDIF
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaDpt")
                USE IN cursor_4c_BuscaDpt
            ENDIF
        CATCH TO loc_oErro
            IF VARTYPE(loc_oBusca) = "O"
                loc_oBusca.Release()
            ENDIF
            IF USED("cursor_4c_BuscaDpt")
                USE IN cursor_4c_BuscaDpt
            ENDIF
            MsgErro(loc_oErro.Message, "FormSigAtAop.BtnBuscarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Habilita/desabilita botoes CRUD da Lista conforme
    * haja ou nao registro selecionado. PUBLIC: o harness de teste automatico
    * chama este metodo direto de fora da classe (regra #3).
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oBotoes, loc_lTemSelecao
        loc_oBotoes     = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
        loc_lTemSelecao = USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0

        TRY
            WITH loc_oBotoes
                .cmd_4c_Incluir.Enabled    = .T.
                .cmd_4c_Visualizar.Enabled = loc_lTemSelecao
                .cmd_4c_Alterar.Enabled    = loc_lTemSelecao
                .cmd_4c_Excluir.Enabled    = loc_lTemSelecao
                .cmd_4c_Buscar.Enabled     = .T.
            ENDWITH
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtAop.AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita os campos editaveis da Page2
    * Departamento (txt_4c_CodDp): editavel SOMENTE em INCLUIR (legado:
    * GetCodDp.When = "pcEscolha='PROCURAR'" - uma vez fixado o departamento,
    * fica travado em ALTERAR/VISUALIZAR porque a grade de operacoes abaixo
    * pertence a ele). Campos de descricao permanecem SEMPRE ReadOnly
    * (preenchidos via lookup, nunca digitados).
    *===========================================================================
    PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            loc_oPg2.txt_4c_CodDp.ReadOnly = !(par_lHabilitar AND THIS.this_cModoAtual == "INCLUIR")
            loc_oPg2.txt_4c_DesDp.ReadOnly = .T.

            loc_oPg2.txt_4c__CodServ.ReadOnly  = !par_lHabilitar
            loc_oPg2.txt_4c__DescServ.ReadOnly = .T.
            loc_oPg2.txt_4c__ISS.ReadOnly      = !par_lHabilitar
            loc_oPg2.txt_4c__CondPag.ReadOnly  = !par_lHabilitar
            loc_oPg2.txt_4c__VlServ.ReadOnly   = !par_lHabilitar

            loc_oPg2.obj_4c_Optiongroup1.Enabled = par_lHabilitar
            loc_oPg2.obj_4c_Optiongroup2.Enabled = par_lHabilitar

            loc_oPg2.grd_4c_Dados.ReadOnly        = !par_lHabilitar
            loc_oPg2.obj_4c_Commandgroup1.Enabled = par_lHabilitar

            loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = par_lHabilitar
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtAop.HabilitarCampos")
        ENDTRY
    ENDPROC

    *===========================================================================
    * LimparCampos - Limpa os campos da Page2 e zera a grade de operacoes
    *===========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            loc_oPg2.txt_4c_CodDp.Value     = ""
            loc_oPg2.txt_4c_DesDp.Value     = ""
            loc_oPg2.txt_4c__CodServ.Value  = ""
            loc_oPg2.txt_4c__DescServ.Value = ""
            loc_oPg2.txt_4c__ISS.Value      = 0
            loc_oPg2.txt_4c__CondPag.Value  = ""
            loc_oPg2.txt_4c__VlServ.Value   = 0
            loc_oPg2.obj_4c_Optiongroup1.Value = 1
            loc_oPg2.obj_4c_Optiongroup2.Value = 1

            IF !USED("cursor_4c_GradeOperacoes")
                SET NULL ON
                CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
                SET NULL OFF
            ELSE
                SELECT cursor_4c_GradeOperacoes
                ZAP
            ENDIF

            loc_oPg2.grd_4c_Dados.Refresh()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtAop.LimparCampos")
        ENDTRY
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere Form -> BO os campos COMPARTILHADOS por todas as
    * linhas da grade (Departamento + Servico/ISS/Cond.Pagto/Valor + opcoes de
    * Baixa/Pagamento). Chamado 1x por BtnSalvarClick ANTES do SCAN da grade;
    * os campos POR LINHA (this_cDopes/this_nGerOpers/this_nGerOpServs) sao
    * atribuidos dentro do loop, pois variam a cada operacao da grade.
    *===========================================================================
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oPg2, loc_oBO
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2
        loc_oBO  = THIS.this_oBusinessObject

        TRY
            loc_oBO.this_cCodigo   = ALLTRIM(loc_oPg2.txt_4c_CodDp.Value)
            loc_oBO.this_cCodServs = ALLTRIM(loc_oPg2.txt_4c__CodServ.Value)
            loc_oBO.this_cFPags    = ALLTRIM(loc_oPg2.txt_4c__CondPag.Value)
            loc_oBO.this_nAliIss   = loc_oPg2.txt_4c__ISS.Value
            loc_oBO.this_nVlServs  = loc_oPg2.txt_4c__VlServ.Value
            loc_oBO.this_nOptBxas  = loc_oPg2.obj_4c_Optiongroup1.Value
            loc_oBO.this_nOptPagos = loc_oPg2.obj_4c_Optiongroup2.Value
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtAop.FormParaBO")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere BO -> Form (chamado apos CarregarPorCodigo)
    *===========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPg2, loc_oBO
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2
        loc_oBO  = THIS.this_oBusinessObject

        TRY
            loc_oPg2.txt_4c_CodDp.Value = loc_oBO.this_cCodigo
            loc_oPg2.txt_4c_DesDp.Value = THIS.ObterDescricaoDepartamento(loc_oBO.this_cCodigo)

            loc_oPg2.txt_4c__CodServ.Value  = loc_oBO.this_cCodServs
            loc_oPg2.txt_4c__DescServ.Value = THIS.ObterDescricaoServico(loc_oBO.this_cCodServs)

            loc_oPg2.txt_4c__ISS.Value     = loc_oBO.this_nAliIss
            loc_oPg2.txt_4c__CondPag.Value = loc_oBO.this_cFPags
            loc_oPg2.txt_4c__VlServ.Value  = loc_oBO.this_nVlServs

            loc_oPg2.obj_4c_Optiongroup1.Value = IIF(INLIST(loc_oBO.this_nOptBxas, 1, 2, 3), loc_oBO.this_nOptBxas, 1)
            loc_oPg2.obj_4c_Optiongroup2.Value = IIF(INLIST(loc_oBO.this_nOptPagos, 1, 2, 3), loc_oBO.this_nOptPagos, 1)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtAop.BOParaForm")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ObterDescricaoDepartamento - Le descricaos de SigCdDpt pelo codigo
    * (consulta direta, sem abrir picker - usado por BOParaForm)
    *===========================================================================
    PROTECTED PROCEDURE ObterDescricaoDepartamento(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_cDescricao
        loc_cDescricao = ""

        IF EMPTY(par_cCodigo)
            RETURN loc_cDescricao
        ENDIF

        TRY
            IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_DescDpt")
                    USE IN cursor_4c_DescDpt
                ENDIF

                loc_cSQL = "SELECT descricaos FROM SigCdDpt WHERE codigos = " + EscaparSQL(par_cCodigo)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescDpt")

                IF loc_nResultado >= 0 AND USED("cursor_4c_DescDpt") AND RECCOUNT("cursor_4c_DescDpt") > 0
                    loc_cDescricao = ALLTRIM(cursor_4c_DescDpt.descricaos)
                ENDIF

                IF USED("cursor_4c_DescDpt")
                    USE IN cursor_4c_DescDpt
                ENDIF
            ENDIF
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.ObterDescricaoDepartamento: " + loException.Message, "Erro")
        ENDTRY

        RETURN loc_cDescricao
    ENDPROC

    *===========================================================================
    * ObterDescricaoServico - Le Dpros de cursor_4c_Servicos (local) pelo Cpros
    * (consulta direta via SEEK - usado por BOParaForm)
    *===========================================================================
    PROTECTED PROCEDURE ObterDescricaoServico(par_cCodigo)
        LOCAL loc_cDescricao
        loc_cDescricao = ""

        IF EMPTY(par_cCodigo)
            RETURN loc_cDescricao
        ENDIF

        TRY
            IF !USED("cursor_4c_Servicos")
                THIS.CarregarCursorServicos()
            ENDIF

            IF USED("cursor_4c_Servicos") AND SEEK(par_cCodigo, "cursor_4c_Servicos", "Cpros")
                loc_cDescricao = ALLTRIM(cursor_4c_Servicos.Dpros)
            ENDIF
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.ObterDescricaoServico: " + loException.Message, "Erro")
        ENDTRY

        RETURN loc_cDescricao
    ENDPROC

    *===========================================================================
    * CarregarGradeOperacoesPorDepartamento - Popula cursor_4c_GradeOperacoes
    * com TODAS as operacoes (dopes/geropers/geropservs) de SigCdSOp para o
    * departamento informado. Cursor temporario + ZAP + APPEND (regra #34/48 -
    * preserva as colunas ja configuradas no grd_4c_Dados).
    *===========================================================================
    PROTECTED PROCEDURE CarregarGradeOperacoesPorDepartamento(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado

        TRY
            IF !USED("cursor_4c_GradeOperacoes")
                SET NULL ON
                CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
                SET NULL OFF
            ENDIF

            SELECT cursor_4c_GradeOperacoes
            ZAP

            IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0 AND !EMPTY(par_cCodigo)
                IF USED("cursor_4c_GradeOperacoesTemp")
                    USE IN cursor_4c_GradeOperacoesTemp
                ENDIF

                loc_cSQL = "SELECT dopes, geropers, geropservs FROM SigCdSOp" + ;
                    " WHERE codigos = " + EscaparSQL(par_cCodigo) + " ORDER BY dopes"

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_GradeOperacoesTemp")

                IF loc_nResultado >= 0 AND USED("cursor_4c_GradeOperacoesTemp")
                    SELECT cursor_4c_GradeOperacoes
                    APPEND FROM DBF("cursor_4c_GradeOperacoesTemp")
                    USE IN cursor_4c_GradeOperacoesTemp
                ENDIF
            ENDIF

            GO TOP IN cursor_4c_GradeOperacoes

            IF PEMSTATUS(THIS.pgf_4c_Paginas.Page2, "grd_4c_Dados", 5)
                THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar grade de opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
                loException.Message, "FormSigAtAop.CarregarGradeOperacoesPorDepartamento")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ObterCidChavesSelecionado - Le cidchaves do registro corrente da Lista
    *===========================================================================
    PROTECTED PROCEDURE ObterCidChavesSelecionado()
        LOCAL loc_cIdChaves
        loc_cIdChaves = ""

        IF USED("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            IF RECCOUNT() > 0 AND !EOF()
                loc_cIdChaves = ALLTRIM(cidchaves)
            ENDIF
        ENDIF

        RETURN loc_cIdChaves
    ENDPROC

    *===========================================================================
    * ObterIdChavesExistente - Verifica se ja existe SigCdSOp para o par
    * codigos+dopes informado (usado por BtnSalvarClick p/ decidir INSERT x UPDATE)
    *===========================================================================
    PROTECTED PROCEDURE ObterIdChavesExistente(par_cCodigo, par_cDopes)
        LOCAL loc_cSQL, loc_nResultado, loc_cIdChaves
        loc_cIdChaves = ""

        TRY
            IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_VerificaExistente")
                    USE IN cursor_4c_VerificaExistente
                ENDIF

                loc_cSQL = "SELECT cidchaves FROM SigCdSOp WHERE codigos = " + EscaparSQL(par_cCodigo) + ;
                    " AND dopes = " + EscaparSQL(par_cDopes)

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_VerificaExistente")

                IF loc_nResultado >= 0 AND USED("cursor_4c_VerificaExistente") AND RECCOUNT("cursor_4c_VerificaExistente") > 0
                    loc_cIdChaves = ALLTRIM(cursor_4c_VerificaExistente.cidchaves)
                ENDIF

                IF USED("cursor_4c_VerificaExistente")
                    USE IN cursor_4c_VerificaExistente
                ENDIF
            ENDIF
        CATCH TO loException
            MsgErro("Erro em FormSigAtAop.ObterIdChavesExistente: " + loException.Message, "Erro")
        ENDTRY

        RETURN loc_cIdChaves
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
                "FormSigAtAop.FormatarGridLista")
        ENDTRY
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
    * Destroy - Libera recursos ao fechar o formulario
    *===========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF

        IF USED("cursor_4c_GradeOperacoes")
            USE IN cursor_4c_GradeOperacoes
        ENDIF

        IF USED("cursor_4c_Servicos")
            USE IN cursor_4c_Servicos
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
