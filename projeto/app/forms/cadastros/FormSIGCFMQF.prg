*==============================================================================
* FormSIGCFMQF.prg - Formulario de Cadastro de Maquina de Fundicao
* Migrado de: SIGCFMQF.SCX (frmcadastro)
*
* FASE 4/8 - Page1 (Lista) completa: cabecalho, grid (Codigos/Tubos,
* espelhando o AddCursor/pColuna do legado) e os 6 botoes CRUD
* (Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar). CarregarLista()
* e AlternarPagina() implementados.
*
* FASE 5/8 - Page2 (Dados): cabecalho (faixa cinza, regra #11) +
* campo Codigo (lbl_4c_Codigo/txt_4c_Codigo).
*
* FASE 6/8 - Page2 (Dados) completa: campo Qtde. Tubos
* (lbl_4c_Tubos/spn_4c_Tubos, classe Spinner - espelha o Get_Tubo do
* legado). NAO ha lookups neste form: comportamento.json/analise.json
* confirmam ausencia de fwbuscaext/fwBuscaSel/sigacess em todos os
* metodos extraidos - a unica validacao de codigo e o ChkRegister
* (duplicidade), ja coberto por SIGCFMQFBO.ContarPorCodigo() e tratado
* no Click de Confirmar (Fase 8).
*
* FASE 7/8 - Eventos principais da pagina Lista: BtnIncluirClick,
* BtnVisualizarClick, BtnAlterarClick, BtnExcluirClick, BtnBuscarClick e
* BtnEncerrarClick, com os auxiliares BOParaForm / LimparCampos /
* HabilitarCampos / AjustarBotoesPorModo / PosicionarFocoPorModo e o
* LocalizarNaLista (msv_procurar -> LocateCursor do legado). Os modos
* espelham o pcEscolha do frmcadastro: INCLUIR='INSERIR',
* VISUALIZAR='CONSULTAR', ALTERAR='ALTERAR', BUSCAR='PROCURAR'.
* Confirmar/Cancelar da pagina Dados (Grupo_Salva legado), FormParaBO,
* BtnSalvarClick e BtnCancelarClick entram na Fase 8.
*
* FASE 8/8 - Consolidacao: cmd_4c_Confirmar/cmd_4c_Cancelar criados dentro
* de cnt_4c_BotoesAcao (Page2), FormParaBO (espelho do BOParaForm),
* BtnSalvarClick (validacoes TRANSCRITAS do Grupo_Salva.Salva.Click
* legado, incluindo a duplicidade do ChkRegister via
* SIGCFMQFBO.ContarPorCodigo) e BtnCancelarClick (Cancelar.Click ->
* CancelarEdicao + mAtivapagina1). No modo BUSCAR o Confirmar nao grava:
* reproduz o msv_procurar (AlternarPagina(1) + LocalizarNaLista).
*==============================================================================

DEFINE CLASS FormSIGCFMQF AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Cadastro de M" + CHR(225) + "quina de Fundi" + CHR(231) + CHR(227) + "o"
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
            THIS.this_oBusinessObject = CREATEOBJECT("SIGCFMQFBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SIGCFMQFBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSIGCFMQF.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Visible    = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                *-- Estado inicial dos botoes (modo LISTA): Confirmar da
                *-- pagina Dados nasce DESABILITADO. Os dois botoes do
                *-- cnt_4c_BotoesAcao ja existem aqui - ConfigurarPaginaDados
                *-- roda dentro de ConfigurarPageFrame, acima.
                THIS.AjustarBotoesPorModo()

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSIGCFMQF:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSIGCFMQF.InicializarForm")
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
    * ConfigurarPaginaLista - Page1 (Lista)
    * FASE 4: Grid de listagem + botoes CRUD (Incluir/Visualizar/Alterar/
    * Excluir/Buscar/Encerrar), seguindo o padrao canonico de FormCor.prg.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado)
        *-- Original: Top=1. Com compensacao +29: Top=31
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

        *-- Container Botoes CRUD (Grupo_op no legado: Left=312, Top=-1, Width=425, Height=85)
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

        *-- Botao Incluir (legado: Inserir, Left=32 dentro do Grupo_op)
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

        *-- Botao Visualizar (legado: Consultar, Left=108 dentro do Grupo_op)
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

        *-- Botao Alterar (legado: Alterar, Left=184 dentro do Grupo_op)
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

        *-- Botao Excluir (legado: Excluir, Left=260 dentro do Grupo_op)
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

        *-- Botao Buscar (legado: procurar, Left=336 dentro do Grupo_op)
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
        *-- Legado: Grupo_Saida.Left=719, Top=-1. Canonico: Left=917, Top=29, Width=90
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

        *-- Botao Encerrar (legado: SAIR) - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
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

        *-- Grid de listagem (legado: Grade, FontName="Tahoma", FontSize=8,
        *-- RowHeight=16, ForeColor=90,90,90; colunas do AddCursor/pColuna:
        *-- Codigos [80] + Tubos [80], regra 190/35b do CLAUDE.md)
        *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
        loc_oPagina.grd_4c_Lista.ColumnCount = 2
        WITH loc_oPagina.grd_4c_Lista
            .Top                = 117
            .Left               = 26
            .Width              = 880
            .Height             = 498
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
        BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Page2 (Dados)
    * FASE 5: cabecalho (faixa cinza, regra #11 do CLAUDE.md - identica a
    * Page1) + campo Codigo (lbl_4c_Codigo/txt_4c_Codigo).
    * FASE 6: campo Qtde. Tubos (lbl_4c_Tubos/spn_4c_Tubos).
    * FASE 8: botoes Confirmar/Cancelar dentro do cnt_4c_BotoesAcao
    * (Grupo_Salva do legado).
    * Fase 4 (cnt_4c_BotoesAcao, ja existente).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (regra #11 CLAUDE.md: faixa nas DUAS paginas,
        *-- identico ao cnt_4c_Cabecalho de Page1). DEVE ser o PRIMEIRO
        *-- AddObject da pagina - cnt_4c_BotoesAcao (Top=29..33) desenha
        *-- por cima dela.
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

        *-- Container BotoesAcao (Grupo_Salva legado: Left=819, Top=9, Width=160, Height=85)
        *-- Com compensacao PageFrame +29: Top=33 (4+29), Left=842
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

        *-- Botao Confirmar (legado: Grupo_Salva.Salva, Top=5/Left=5)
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
            .TabIndex        = 3
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")

        *-- Botao Cancelar (legado: Grupo_Salva.Cancelar, Top=5/Left=88).
        *-- Left canonico 80 (framework_frmcadastro_layout.md): com 88 o botao
        *-- de 75px terminaria em 163 e seria RECORTADO pelo container de 160
        *-- (regra #30 CLAUDE.md - controle fora da area do pai some).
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
            .TabIndex        = 4
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")

        *-- Campo Codigo (legado: Say1 "Codigo : " Left=255/Top=179 + get_Cod
        *-- Left=309/Top=176/Width=80, classe fwget sem Height no dump -> 23
        *-- (regra #54 CLAUDE.md). Compensacao PageFrame +29.
        *-- codigos eh char(10) no schema (regra #19: MaxLength do SCHEMA, nao do Width em pixels)
        loc_oPagina.AddObject("lbl_4c_Codigo", "Label")
        WITH loc_oPagina.lbl_4c_Codigo
            .Caption   = "C" + CHR(243) + "digo : "
            .Top       = 208
            .Left      = 255
            .Width     = 50
            .Height    = 17
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Codigo", "TextBox")
        WITH loc_oPagina.txt_4c_Codigo
            .Top       = 205
            .Left      = 309
            .Width     = 80
            .Height    = 23
            .MaxLength = 10
            .FontName  = "Tahoma"
            .FontSize  = 8
            .TabIndex  = 1
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Campo Qtde. Tubos (legado: Say2 "Qtde. Tubos : " Left=226/Top=206 +
        *-- Get_Tubo (spinner) Left=309/Top=202/Width=46/Height=25. Compensacao
        *-- PageFrame +29. tubos eh numeric(2,0) no schema.
        loc_oPagina.AddObject("lbl_4c_Tubos", "Label")
        WITH loc_oPagina.lbl_4c_Tubos
            .Caption   = "Qtde. Tubos : "
            .Top       = 235
            .Left      = 226
            .Width     = 79
            .Height    = 17
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("spn_4c_Tubos", "Spinner")
        WITH loc_oPagina.spn_4c_Tubos
            .Top             = 231
            .Left            = 309
            .Width           = 46
            .Height          = 25
            .FontName        = "Tahoma"
            .FontSize        = 8
            *-- Limites/mascara/cor TRANSCRITOS do SCX (regra #49: Format e
            *-- InputMask do dump nao se descartam; os limites 1..24 sao
            *-- REGRA DE NEGOCIO do legado, nao palpite - regra #17)
            .SpinnerLowValue   = 1
            .SpinnerHighValue  = 24
            .KeyboardLowValue  = 1
            .KeyboardHighValue = 24
            .InputMask       = "99"
            .Format          = "K"
            .ForeColor       = RGB(0, 0, 160)
            .Increment       = 1
            .TabIndex        = 2
            .Value           = 1
            .Visible         = .T.
        ENDWITH

        THIS.TornarControlesVisiveis(loc_oPagina)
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
                loc_oGrid.ColumnCount = 2
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.codigos"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.tubos"

                loc_oGrid.Column1.Width = 80
                loc_oGrid.Column2.Width = 80

                *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
                loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digos"
                loc_oGrid.Column2.Header1.Caption = "Tubos"

                THIS.FormatarGridLista(loc_oGrid)
                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSIGCFMQF.CarregarLista")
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

                *-- REGRA #40: quem desabilita botao tem de REABILITAR no FUNIL
                *-- de volta. O modo eh normalizado AQUI (acima), e nao em cada
                *-- caller, senao a reabilitacao depende de cada botao lembrar
                *-- de trocar antes - e a Lista volta com os 5 botoes cinza.
                THIS.AjustarBotoesPorModo()

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
                "FormSIGCFMQF.AlternarPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Modo INCLUIR (legado: pcEscolha = 'INSERIR')
    * Prepara o BO para INSERT, limpa a ficha e vai para a pagina de Dados.
    * Legado (Pagina.Lista.Grupo_op.Click):
    *   Case Inlist(pcEscolha,'INSERIR','PROCURAR') -> Get_Cod.SetFocus
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        LOCAL loc_lResultado, loc_oErro
        loc_lResultado = .F.

        TRY
            *-- OBRIGATORIO: prepara o BO para INSERT (this_lNovoRegistro = .T.)
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.LimparCampos()

            *-- PROBLEMA 19: this_cModoAtual ANTES de HabilitarCampos - eh ele
            *-- que decide se o campo da chave (codigos) fica digitavel.
            THIS.this_cModoAtual = "INCLUIR"
            THIS.HabilitarCampos(.T.)
            THIS.AlternarPagina(2)
            THIS.PosicionarFocoPorModo()

            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro("Erro ao iniciar inclus" + CHR(227) + "o:" + CHR(13) + ;
                loc_oErro.Message, "FormSIGCFMQF.BtnIncluirClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnVisualizarClick - Modo VISUALIZAR (legado: pcEscolha = 'CONSULTAR')
    * Carrega o registro selecionado na grade e exibe a ficha SOMENTE LEITURA.
    * Legado (When do get_Cod): em CONSULTAR a chave nao eh digitavel.
    *===========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_cCodigo, loc_lResultado, loc_oErro
        loc_lResultado = .F.

        *-- Validacoes FORA do TRY (regra #1: RETURN nunca dentro de TRY/CATCH)
        IF !USED("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0 OR EOF("cursor_4c_Dados")
            MsgAviso("Selecione uma m" + CHR(225) + "quina de fundi" + CHR(231) + CHR(227) + ;
                "o para visualizar!", "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        TRY
            SELECT cursor_4c_Dados
            loc_cCodigo = ALLTRIM(TratarNulo(cursor_4c_Dados.codigos, ""))

            IF EMPTY(loc_cCodigo)
                MsgAviso("Registro selecionado sem c" + CHR(243) + "digo!", ;
                    "Aten" + CHR(231) + CHR(227) + "o")
            ELSE
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                    THIS.this_cModoAtual = "VISUALIZAR"
                    THIS.BOParaForm()
                    THIS.HabilitarCampos(.F.)
                    THIS.AlternarPagina(2)
                    THIS.PosicionarFocoPorModo()
                    loc_lResultado = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao visualizar registro:" + CHR(13) + ;
                loc_oErro.Message, "FormSIGCFMQF.BtnVisualizarClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnAlterarClick - Modo ALTERAR (legado: pcEscolha = 'ALTERAR')
    * Carrega o registro selecionado e libera a edicao. A chave (codigos) NAO
    * eh alterada: no legado o get_Cod fica bloqueado em ALTERAR (PROCEDURE
    * When) e o UPDATE do BO so grava "tubos".
    * Legado (Grupo_op.Click): Case pcEscolha = 'ALTERAR' -> Get_Tubo.SetFocus
    *===========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_cCodigo, loc_lResultado, loc_oErro
        loc_lResultado = .F.

        IF !USED("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0 OR EOF("cursor_4c_Dados")
            MsgAviso("Selecione uma m" + CHR(225) + "quina de fundi" + CHR(231) + CHR(227) + ;
                "o para alterar!", "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        TRY
            SELECT cursor_4c_Dados
            loc_cCodigo = ALLTRIM(TratarNulo(cursor_4c_Dados.codigos, ""))

            IF EMPTY(loc_cCodigo)
                MsgAviso("Registro selecionado sem c" + CHR(243) + "digo!", ;
                    "Aten" + CHR(231) + CHR(227) + "o")
            ELSE
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                    *-- OBRIGATORIO: prepara o BO para UPDATE
                    THIS.this_oBusinessObject.EditarRegistro()
                    THIS.this_cModoAtual = "ALTERAR"
                    THIS.BOParaForm()
                    THIS.HabilitarCampos(.T.)
                    THIS.AlternarPagina(2)
                    THIS.PosicionarFocoPorModo()
                    loc_lResultado = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao alterar registro:" + CHR(13) + ;
                loc_oErro.Message, "FormSIGCFMQF.BtnAlterarClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnExcluirClick - Exclui o registro selecionado na grade (legado:
    * pcEscolha = 'EXCLUIR'). Confirma, carrega o registro no BO (para o
    * DELETE e a auditoria usarem a chave certa) e chama Excluir() - PUBLIC
    * da BusinessBase, que internamente chama ExecutarExclusao() (regra #51).
    * NAO precisa de ELSE: a BusinessBase ja reporta a falha (regra #20).
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cCodigo, loc_nTubos, loc_lResultado, loc_oErro
        loc_lResultado = .F.

        IF !USED("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0 OR EOF("cursor_4c_Dados")
            MsgAviso("Selecione uma m" + CHR(225) + "quina de fundi" + CHR(231) + CHR(227) + ;
                "o para excluir!", "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        SELECT cursor_4c_Dados
        loc_cCodigo = ALLTRIM(TratarNulo(cursor_4c_Dados.codigos, ""))
        loc_nTubos  = TratarNulo(cursor_4c_Dados.tubos, 0)

        IF EMPTY(loc_cCodigo)
            MsgAviso("Registro selecionado sem c" + CHR(243) + "digo!", ;
                "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        *-- MsgConfirma retorna LOGICAL (regra #7) - NUNCA comparar com 6
        IF !MsgConfirma("Confirma a exclus" + CHR(227) + "o da m" + CHR(225) + ;
                "quina de fundi" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
                loc_cCodigo + "  (" + ALLTRIM(TRANSFORM(loc_nTubos)) + " tubos)", ;
                "Excluir M" + CHR(225) + "quina de Fundi" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        TRY
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                IF THIS.this_oBusinessObject.Excluir()
                    MsgInfo("M" + CHR(225) + "quina de fundi" + CHR(231) + CHR(227) + ;
                        "o exclu" + CHR(237) + "da com sucesso!", "Excluir")
                    THIS.this_cModoAtual = "LISTA"
                    THIS.CarregarLista()
                    loc_lResultado = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir registro:" + CHR(13) + ;
                loc_oErro.Message, "FormSIGCFMQF.BtnExcluirClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - Modo BUSCAR (legado: pcEscolha = 'PROCURAR')
    * BUSCA POR EXEMPLO, NAO picker: o legado tem PROCEDURE msv_procurar e o
    * Grupo_op.Click trata 'PROCURAR' junto com 'INSERIR' (vai para a pagina
    * de Dados com foco no Get_Cod). Quem EXECUTA a consulta eh o Confirmar
    * (msv_procurar -> LocateCursor('csSigCfMqf','Codigos',Get_Cod.Value) e
    * depois Grade.Column1.SetFocus), reproduzido em LocalizarNaLista().
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        LOCAL loc_lResultado, loc_oErro
        loc_lResultado = .F.

        TRY
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.LimparCampos()
            THIS.this_cModoAtual = "BUSCAR"
            THIS.HabilitarCampos(.T.)
            THIS.AlternarPagina(2)
            THIS.PosicionarFocoPorModo()
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro("Erro ao iniciar a busca:" + CHR(13) + ;
                loc_oErro.Message, "FormSIGCFMQF.BtnBuscarClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * LocalizarNaLista - Posiciona a grade da Lista no codigo informado.
    * Equivale ao LocateCursor('csSigCfMqf','Codigos', ...) do msv_procurar.
    * Tem de rodar DEPOIS da lista estar recarregada (CarregarLista refaz o
    * cursor e perderia o posicionamento), e repinta a grade no fim - popular
    * ou reposicionar cursor NAO repinta sozinho (regra #21).
    *===========================================================================
    PROCEDURE LocalizarNaLista(par_cCodigo)
        LOCAL loc_cCodigo, loc_lAchou, loc_oGrid, loc_oErro
        loc_lAchou = .F.

        IF VARTYPE(par_cCodigo) != "C" OR EMPTY(par_cCodigo)
            RETURN .F.
        ENDIF

        IF !USED("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
            RETURN .F.
        ENDIF

        TRY
            loc_cCodigo = UPPER(ALLTRIM(par_cCodigo))

            SELECT cursor_4c_Dados
            LOCATE FOR UPPER(ALLTRIM(TratarNulo(cursor_4c_Dados.codigos, ""))) == loc_cCodigo

            IF !FOUND()
                *-- O legado usa SEEK com SET NEAR ON (casa pelo PREFIXO) -
                *-- por isso a 2a passada aceita o codigo parcial digitado.
                SELECT cursor_4c_Dados
                LOCATE FOR UPPER(ALLTRIM(TratarNulo(cursor_4c_Dados.codigos, ""))) = loc_cCodigo
            ENDIF

            loc_lAchou = FOUND()

            loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
            loc_oGrid.Refresh()

            *-- Legado: ThisForm.Pagina.Lista.Grade.Column1.SetFocus
            IF THIS.pgf_4c_Paginas.ActivePage = 1 AND loc_oGrid.Visible AND loc_oGrid.Enabled
                loc_oGrid.SetFocus()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao localizar na lista:" + CHR(13) + ;
                loc_oErro.Message, "FormSIGCFMQF.LocalizarNaLista")
            loc_lAchou = .F.
        ENDTRY

        RETURN loc_lAchou
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario (legado: Grupo_Saida.SAIR)
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Confirmar da pagina Dados
    * (legado: Pagina.Dados.Grupo_Salva.Salva.Click)
    *
    * Validacoes TRANSCRITAS do legado, na MESMA ordem e com as MESMAS
    * condicoes que as cercam (regra #21b CLAUDE.md):
    *   If pcEscolha = 'INSERIR'
    *       IsEmpty(Get_Cod.Value)                 -> 'Codigo nao pode ficar em branco!'
    *       ChkRegister('SigCfMqf','codigos',...)  -> 'Maquina de Fundicao ja Cadastrada !'
    *   If pcEscolha = 'INSERIR' or 'ALTERAR'
    *       Empty(Get_Tubo.Value)                  -> 'O campo TUBO nao pode estar vazio.'
    *   =DoDefault()        -> grava
    *   mAtivapagina1       -> volta para a Lista
    *
    * No modo BUSCAR ('PROCURAR' do legado) o Confirmar NAO grava: o
    * DoDefault do frmcadastro cai no msv_procurar, que faz
    * LocateCursor('csSigCfMqf','Codigos',Get_Cod.Value) e manda o foco para
    * a grade - reproduzido por AlternarPagina(1) + LocalizarNaLista().
    *
    * Validacoes FORA do TRY e sem RETURN dentro dele (regra #1).
    * Sem ELSE no IF Salvar(): a BusinessBase ja exibe a falha (regra #20).
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_oPagina, loc_cCodigo, loc_nTubos, loc_nQtde, loc_lResultado, loc_oErro
        loc_lResultado = .F.

        loc_oPagina = THIS.pgf_4c_Paginas.Page2
        loc_cCodigo = ALLTRIM(loc_oPagina.txt_4c_Codigo.Value)
        loc_nTubos  = loc_oPagina.spn_4c_Tubos.Value

        *-- Modo BUSCAR: nao grava nada, so localiza na lista (msv_procurar)
        IF THIS.this_cModoAtual = "BUSCAR"
            THIS.AlternarPagina(1)

            *-- Legado: If Not Empty(Get_Cod.Value) ... LocateCursor
            IF !EMPTY(loc_cCodigo)
                THIS.LocalizarNaLista(loc_cCodigo)
            ENDIF

            RETURN .T.
        ENDIF

        *-- Validacao 1 (so em INCLUIR): codigo obrigatorio
        IF THIS.this_cModoAtual = "INCLUIR" AND EMPTY(loc_cCodigo)
            MsgAviso("C" + CHR(243) + "digo n" + CHR(227) + "o pode ficar em branco!", ;
                "Aten" + CHR(231) + CHR(227) + "o")

            IF loc_oPagina.txt_4c_Codigo.Enabled AND loc_oPagina.txt_4c_Codigo.Visible
                loc_oPagina.txt_4c_Codigo.SetFocus()
            ENDIF

            RETURN .F.
        ENDIF

        *-- Validacao 2 (so em INCLUIR): duplicidade (ChkRegister do legado).
        *-- ContarPorCodigo devolve -1 quando a consulta FALHA - nesse caso
        *-- nao se pode afirmar que o codigo esta livre, entao aborta.
        IF THIS.this_cModoAtual = "INCLUIR"
            loc_nQtde = THIS.this_oBusinessObject.ContarPorCodigo(loc_cCodigo)

            IF loc_nQtde != 0
                IF loc_nQtde > 0
                    MsgAviso("M" + CHR(225) + "quina de Fundi" + CHR(231) + CHR(227) + ;
                        "o j" + CHR(225) + " Cadastrada !", "Aten" + CHR(231) + CHR(227) + "o")
                ENDIF

                IF loc_oPagina.txt_4c_Codigo.Enabled AND loc_oPagina.txt_4c_Codigo.Visible
                    loc_oPagina.txt_4c_Codigo.SetFocus()
                ENDIF

                RETURN .F.
            ENDIF
        ENDIF

        *-- Validacao 3 (INCLUIR e ALTERAR): Qtde. Tubos obrigatoria
        IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR") AND EMPTY(loc_nTubos)
            MsgAviso("O campo TUBO n" + CHR(227) + "o pode estar vazio.", ;
                "Aten" + CHR(231) + CHR(227) + "o")

            IF loc_oPagina.spn_4c_Tubos.Enabled AND loc_oPagina.spn_4c_Tubos.Visible
                loc_oPagina.spn_4c_Tubos.SetFocus()
            ENDIF

            RETURN .F.
        ENDIF

        TRY
            THIS.FormParaBO()

            IF THIS.this_oBusinessObject.Salvar()
                MsgInfo("M" + CHR(225) + "quina de fundi" + CHR(231) + CHR(227) + ;
                    "o salva com sucesso!", "Confirmar")

                *-- mAtivapagina1 do legado: volta para a Lista (AlternarPagina
                *-- normaliza o modo, recarrega a grade e reabilita os botoes
                *-- CRUD - regra #40) e reposiciona no registro gravado.
                THIS.AlternarPagina(1)
                THIS.LocalizarNaLista(loc_cCodigo)
                loc_lResultado = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao gravar a m" + CHR(225) + "quina de fundi" + CHR(231) + ;
                CHR(227) + "o:" + CHR(13) + loc_oErro.Message, ;
                "FormSIGCFMQF.BtnSalvarClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Cancelar da pagina Dados
    * (legado: Pagina.Dados.Grupo_Salva.Cancelar.Click -> DoDefault +
    * If plCancelar -> mAtivapagina1). O frmcadastro faz o TableRevert/
    * CancelarEdicao e, confirmado o cancelamento, volta para a pagina 1.
    * Aqui: CancelarEdicao() do BO + AlternarPagina(1), que normaliza o modo,
    * recarrega a grade e reabilita os botoes CRUD (regra #40).
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        LOCAL loc_lResultado, loc_oErro
        loc_lResultado = .F.

        TRY
            THIS.this_oBusinessObject.CancelarEdicao()
            THIS.LimparCampos()
            THIS.this_cModoAtual = "LISTA"
            THIS.AlternarPagina(1)
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro("Erro ao cancelar:" + CHR(13) + loc_oErro.Message, ;
                "FormSIGCFMQF.BtnCancelarClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere os controles da pagina Dados para o BO
    * (espelho exato do BOParaForm: codigos char(10) e tubos numeric(2,0))
    *===========================================================================
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        THIS.this_oBusinessObject.this_cCodigo = LEFT(ALLTRIM(loc_oPagina.txt_4c_Codigo.Value), 10)
        THIS.this_oBusinessObject.this_nTubos  = INT(loc_oPagina.spn_4c_Tubos.Value)
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere os dados do BO para os controles da pagina Dados
    *===========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Codigo.Value = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cCodigo, ""))
        loc_oPagina.spn_4c_Tubos.Value  = NVL(THIS.this_oBusinessObject.this_nTubos, 0)
    ENDPROC

    *===========================================================================
    * LimparCampos - Limpa os campos da pagina Dados
    * spn_4c_Tubos volta para 1: eh o Value declarado no SCX legado para o
    * Get_Tubo (e o SpinnerLowValue/KeyboardLowValue tambem sao 1).
    *===========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Codigo.Value = ""
        loc_oPagina.spn_4c_Tubos.Value  = 1
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita os campos conforme o modo atual
    * par_lHabilitar: .T. = edicao (INCLUIR/ALTERAR/BUSCAR), .F. = leitura
    *===========================================================================
    PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPagina, loc_lCodigo, loc_lTubos
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        *-- Legado (PROCEDURE When do get_Cod):
        *--   RETURN !Inlist(pcEscolha,'ALTERAR','CONSULTAR','EXCLUIR')
        *-- ou seja: a chave eh digitavel em INSERIR e em PROCURAR, nunca nos
        *-- demais modos - por isso NAO segue o par_lHabilitar.
        loc_lCodigo = INLIST(THIS.this_cModoAtual, "INCLUIR", "BUSCAR")

        *-- Qtde. Tubos: na busca por exemplo so o Codigo participa do
        *-- LocateCursor do msv_procurar, entao fica fora do modo BUSCAR.
        loc_lTubos = par_lHabilitar AND THIS.this_cModoAtual != "BUSCAR"

        loc_oPagina.txt_4c_Codigo.Enabled = loc_lCodigo
        loc_oPagina.spn_4c_Tubos.Enabled  = loc_lTubos
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Estado dos botoes conforme o modo atual.
    * Chamado pelo FUNIL AlternarPagina() (regra #40), que eh por onde passam
    * tanto a ida para a ficha quanto a volta para a Lista.
    * placinserir/placalterar/placexcluir = .T. no dump legado: os tres verbos
    * estao liberados neste cadastro, nao ha permissao a filtrar.
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oPg1, loc_oPg2, loc_lLista, loc_lPodeConfirmar
        loc_oPg1   = THIS.pgf_4c_Paginas.Page1
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_lLista = (THIS.this_cModoAtual = "LISTA")

        WITH loc_oPg1.cnt_4c_Botoes
            .cmd_4c_Incluir.Enabled    = loc_lLista
            .cmd_4c_Visualizar.Enabled = loc_lLista
            .cmd_4c_Alterar.Enabled    = loc_lLista
            .cmd_4c_Excluir.Enabled    = loc_lLista
            .cmd_4c_Buscar.Enabled     = loc_lLista
        ENDWITH

        *-- Confirmar habilitado em INCLUIR/ALTERAR/BUSCAR; em VISUALIZAR fica
        *-- DESABILITADO e so o Cancelar responde (padrao canonico do projeto).
        loc_lPodeConfirmar = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "BUSCAR")

        WITH loc_oPg2.cnt_4c_BotoesAcao
            .cmd_4c_Confirmar.Enabled = loc_lPodeConfirmar
            .cmd_4c_Cancelar.Enabled  = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * PosicionarFocoPorModo - Reproduz o Do Case do Grupo_op.Click legado:
    *   Inlist(pcEscolha,'INSERIR','PROCURAR') -> Get_Cod.SetFocus
    *   pcEscolha = 'ALTERAR'                  -> Get_Tubo.SetFocus
    *   Other                                  -> Grupo_Salva.Salva.SetFocus
    * No ramo Other o canonico DESABILITA o Confirmar em VISUALIZAR, e
    * SetFocus em controle desabilitado estoura - por isso o foco vai para o
    * Cancelar, que permanece habilitado.
    *===========================================================================
    PROTECTED PROCEDURE PosicionarFocoPorModo()
        LOCAL loc_oPagina, loc_oBotao
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        DO CASE
            CASE INLIST(THIS.this_cModoAtual, "INCLUIR", "BUSCAR")
                IF loc_oPagina.txt_4c_Codigo.Enabled AND loc_oPagina.txt_4c_Codigo.Visible
                    loc_oPagina.txt_4c_Codigo.SetFocus()
                ENDIF

            CASE THIS.this_cModoAtual = "ALTERAR"
                IF loc_oPagina.spn_4c_Tubos.Enabled AND loc_oPagina.spn_4c_Tubos.Visible
                    loc_oPagina.spn_4c_Tubos.SetFocus()
                ENDIF

            OTHERWISE
                loc_oBotao = loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
                IF loc_oBotao.Enabled AND loc_oBotao.Visible
                    loc_oBotao.SetFocus()
                ENDIF
        ENDCASE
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
                "FormSIGCFMQF.FormatarGridLista")
        ENDTRY
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna visiveis recursivamente os controles de
    * um container, incluindo Pages de PageFrames aninhados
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

        DODEFAULT()
    ENDPROC

ENDDEFINE
