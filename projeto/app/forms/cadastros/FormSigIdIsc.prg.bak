*==============================================================================
* FormSigIdIsc.prg - Formulario de Cadastro de Indice de Diluicao de Servicos
* Migrado de: SIGIDISC.SCX (frmcadastro)
* Tabela: SigCdSvc | BO: SigIdIscBO
*
* Fase 4/8: Form - Grid e Botoes CRUD (Page1 completa: cabecalho + 5 botoes
* CRUD + cnt_4c_Saida/Encerrar [regra #10] + grd_4c_Lista [pColuna legado:
* ccats/grupos/contas/coefs/cmoeds/bases] + CarregarLista/AlternarPagina)
* Fase 5/8: Form - Campos Principais Page2 PARTE 1 (Categoria, cabecalho de
* secao "Processo : Grupo / Conta", Grupo, Conta, Moeda, Coeficiente, Base -
* lookups/validacoes ficam para fase de lookups)
*==============================================================================

DEFINE CLASS FormSigIdIsc AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o de Servi" + CHR(231) + "os"
    AutoCenter  = .T.
    ShowWindow  = 1
    WindowType  = 1
    ControlBox  = .F.
    TitleBar    = 0
    Themes      = .F.
    BorderStyle = 2

    *-- Propriedades de estado
    this_oBusinessObject = .NULL.
    this_cModoAtual       = "LISTA"

    *-- Guardas de reentrancia dos lookups via FormBuscaAuxiliar (regra #37/#47:
    *-- o picker eh MODAL e tira o foco, o que redispara o proprio LostFocus)
    this_lEmLookupCategoria = .F.
    this_lEmLookupMoeda     = .F.
    this_lEmLookupProduto   = .F.
    this_lEmLookupMaterial  = .F.

    *===========================================================================
    * Init - Apenas RETURN DODEFAULT()
    * FormBase.Init() ja chama InicializarForm() - NAO duplicar a chamada!
    *===========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            loc_lResultado = DODEFAULT()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.Init")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * InicializarForm - Configura estrutura completa
    * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
    *===========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigIdIscBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Falha ao criar SigIdIscBO", "Erro")
            ELSE
                THIS.ConfigurarPageFrame()

                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                THIS.pgf_4c_Paginas.Visible   = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual          = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                loc_lResultado = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.InicializarForm")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
    * Top=-29 para esconder abas; controles compensam no Top
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        LOCAL loc_oPgf
        THIS.AddObject("pgf_4c_Paginas", "PageFrame")
        loc_oPgf = THIS.pgf_4c_Paginas

        WITH loc_oPgf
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

        THIS.ConfigurarPaginaLista()
        THIS.ConfigurarPaginaDados()
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaLista - Page1: cabecalho + container de botoes CRUD (vazio)
    * Grid e botoes CRUD sao adicionados na Fase 4
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPg1, loc_oCab, loc_oBotoes
        loc_oPg1 = THIS.pgf_4c_Paginas.Page1

        *-- Faixa do cabecalho DEVE ser o PRIMEIRO AddObject da pagina (CLAUDE.md regra #11)
        loc_oPg1.AddObject("cnt_4c_Cabecalho", "Container")
        loc_oCab = loc_oPg1.cnt_4c_Cabecalho
        WITH loc_oCab
            .Top         = 29
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oCab.AddObject("lbl_4c_Sombra", "Label")
        WITH loc_oCab.lbl_4c_Sombra
            .AutoSize  = .F.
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
            .Visible   = .T.
        ENDWITH

        loc_oCab.AddObject("lbl_4c_Titulo", "Label")
        WITH loc_oCab.lbl_4c_Titulo
            .AutoSize  = .F.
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
            .Visible   = .T.
        ENDWITH

        *-- Container de botoes CRUD (canonico: Top=29, Left=542, Width=390)
        *-- TRANSPARENTE (BackStyle=0)
        loc_oPg1.AddObject("cnt_4c_Botoes", "Container")
        loc_oBotoes = loc_oPg1.cnt_4c_Botoes
        WITH loc_oBotoes
            .Top         = 29
            .Left        = 542
            .Width       = 390
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Incluir (legado: Grupo_op, Left canonico=5)
        loc_oBotoes.AddObject("cmd_4c_Incluir", "CommandButton")
        WITH loc_oBotoes.cmd_4c_Incluir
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
        BINDEVENT(loc_oBotoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")

        *-- Botao Visualizar (canonico Left=80)
        loc_oBotoes.AddObject("cmd_4c_Visualizar", "CommandButton")
        WITH loc_oBotoes.cmd_4c_Visualizar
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
        BINDEVENT(loc_oBotoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")

        *-- Botao Alterar (canonico Left=155)
        loc_oBotoes.AddObject("cmd_4c_Alterar", "CommandButton")
        WITH loc_oBotoes.cmd_4c_Alterar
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
        BINDEVENT(loc_oBotoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")

        *-- Botao Excluir (canonico Left=230)
        loc_oBotoes.AddObject("cmd_4c_Excluir", "CommandButton")
        WITH loc_oBotoes.cmd_4c_Excluir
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
        BINDEVENT(loc_oBotoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")

        *-- Botao Buscar (canonico Left=305)
        *-- ATENCAO: legado tem PROCEDURE msv_procurar (Seek por Categoria+Grupo+
        *-- Conta) => isto eh BUSCA POR EXEMPLO (nao picker FormBuscaAuxiliar)
        loc_oBotoes.AddObject("cmd_4c_Buscar", "CommandButton")
        WITH loc_oBotoes.cmd_4c_Buscar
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
        BINDEVENT(loc_oBotoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")

        *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10, prevalece sobre o legado)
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

        loc_oPg1.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH loc_oPg1.cnt_4c_Saida.cmd_4c_Encerrar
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
        BINDEVENT(loc_oPg1.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")

        *-- Grid de listagem (legado: Grade, pColuna ccats/grupos/contas/coefs/cmoeds/bases)
        *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
        loc_oPg1.AddObject("grd_4c_Lista", "Grid")
        *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
        loc_oPg1.grd_4c_Lista.ColumnCount = 6
        WITH loc_oPg1.grd_4c_Lista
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
        BINDEVENT(loc_oPg1.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")

        THIS.TornarControlesVisiveis(loc_oPg1)
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Page2: cabecalho + container de botoes de acao (vazio)
    * Campos e botoes Confirmar/Cancelar sao adicionados em fases posteriores
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPg2, loc_oCab, loc_oBotoesAcao
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        *-- Faixa do cabecalho DEVE ser o PRIMEIRO AddObject da pagina (CLAUDE.md regra #11)
        loc_oPg2.AddObject("cnt_4c_Cabecalho", "Container")
        loc_oCab = loc_oPg2.cnt_4c_Cabecalho
        WITH loc_oCab
            .Top         = 29
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oCab.AddObject("lbl_4c_Sombra", "Label")
        WITH loc_oCab.lbl_4c_Sombra
            .AutoSize  = .F.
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
            .Visible   = .T.
        ENDWITH

        loc_oCab.AddObject("lbl_4c_Titulo", "Label")
        WITH loc_oCab.lbl_4c_Titulo
            .AutoSize  = .F.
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
            .Visible   = .T.
        ENDWITH

        *-- Container de botoes de acao (Confirmar/Cancelar) - canonico: Top=33, Left=842
        *-- Botoes sao adicionados em fase posterior
        loc_oPg2.AddObject("cnt_4c_BotoesAcao", "Container")
        loc_oBotoesAcao = loc_oPg2.cnt_4c_BotoesAcao
        WITH loc_oBotoesAcao
            .Top         = 33
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Confirmar (legado: Grupo_Salva.Salva, canonico Left=5)
        loc_oBotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH loc_oBotoesAcao.cmd_4c_Confirmar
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
        BINDEVENT(loc_oBotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")

        *-- Botao Cancelar (legado: Grupo_Salva.Cancelar, canonico Left=80)
        loc_oBotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
        WITH loc_oBotoesAcao.cmd_4c_Cancelar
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
        BINDEVENT(loc_oBotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")

        *-- Campos de dados (Fase 5/8 - PRIMEIRA METADE, transcritos do dump
        *-- SIGIDISC.Pagina.Dados.* com compensacao +29 do PageFrame.Top=-29)

        *----------------------------------------------------------------------
        * Categoria (ccats) - Say1.top=164+29=193 left=172 | Get_Ccats.top=161+29=190
        * left=232 width=52 | Get_Desc_Cats.top=161+29=190 left=285 width=115
        * Lookup: fwBuscaExt SigCdCat.cods/descs (implementado em fase de lookups)
        *----------------------------------------------------------------------
        loc_oPg2.AddObject("lbl_4c_Categoria", "Label")
        WITH loc_oPg2.lbl_4c_Categoria
            .Caption   = "Categoria : "
            .Top       = 193
            .Left      = 172
            .Width     = 56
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

        loc_oPg2.AddObject("txt_4c_Categoria", "TextBox")
        WITH loc_oPg2.txt_4c_Categoria
            .Value         = ""
            .Top           = 190
            .Left          = 232
            .Width         = 52
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 6
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        loc_oPg2.AddObject("txt_4c_DescCategoria", "TextBox")
        WITH loc_oPg2.txt_4c_DescCategoria
            .Value         = ""
            .Top           = 190
            .Left          = 285
            .Width         = 115
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 15
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * Label1 "Processo : Grupo / Conta" (cabecalho de secao, classe label
        * com AutoSize=.T. no dump - usar AutoSize=.F. e Width/Height do dump,
        * regra CLAUDE.md #23) - top=187+29=216 left=230 width=141 height=15
        *----------------------------------------------------------------------
        loc_oPg2.AddObject("lbl_4c_ProcessoGrupoConta", "Label")
        WITH loc_oPg2.lbl_4c_ProcessoGrupoConta
            .Caption   = "Processo : Grupo / Conta"
            .Top       = 216
            .Left      = 230
            .Width     = 141
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * Grupo (grupos) - Get_Grupos.top=202+29=231 left=232 width=80
        * Get_Desc_Gru.top=202+29=231 left=314 width=150
        * Lookup/validacao: fAcessoContab (implementado em fase de lookups)
        *----------------------------------------------------------------------
        loc_oPg2.AddObject("txt_4c_Grupo", "TextBox")
        WITH loc_oPg2.txt_4c_Grupo
            .Value         = ""
            .Top           = 231
            .Left          = 232
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 10
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        loc_oPg2.AddObject("txt_4c_DescGrupo", "TextBox")
        WITH loc_oPg2.txt_4c_DescGrupo
            .Value         = ""
            .Top           = 231
            .Left          = 314
            .Width         = 150
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 40
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * Conta (contas) - Get_Contas.top=228+29=257 left=232 width=80
        * Get_Desc_Con.top=228+29=257 left=314 width=252
        * Lookup/validacao: fAcessoContas (implementado em fase de lookups)
        *----------------------------------------------------------------------
        loc_oPg2.AddObject("txt_4c_Conta", "TextBox")
        WITH loc_oPg2.txt_4c_Conta
            .Value         = ""
            .Top           = 257
            .Left          = 232
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 10
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        loc_oPg2.AddObject("txt_4c_DescConta", "TextBox")
        WITH loc_oPg2.txt_4c_DescConta
            .Value         = ""
            .Top           = 257
            .Left          = 314
            .Width         = 252
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 50
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * Moeda (cmoeds) - Say4.top=263+29=292 left=187 | Get_Cmoeds.top=260+29=289
        * left=232 width=31 | Get_Desc_Moe.top=260+29=289 left=266 width=115
        * Lookup: fwBuscaExt SigCdMoe.cmoes/dmoes (implementado em fase de lookups)
        *----------------------------------------------------------------------
        loc_oPg2.AddObject("lbl_4c_Moeda", "Label")
        WITH loc_oPg2.lbl_4c_Moeda
            .Caption   = "Moeda : "
            .Top       = 292
            .Left      = 187
            .Width     = 41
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

        loc_oPg2.AddObject("txt_4c_Moeda", "TextBox")
        WITH loc_oPg2.txt_4c_Moeda
            .Value         = ""
            .Top           = 289
            .Left          = 232
            .Width         = 31
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 3
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        loc_oPg2.AddObject("txt_4c_DescMoeda", "TextBox")
        WITH loc_oPg2.txt_4c_DescMoeda
            .Value         = ""
            .Top           = 289
            .Left          = 266
            .Width         = 115
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 15
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * Coeficiente (coefs numeric(7,4)) - Say5.top=291+29=320 left=165
        * Get_Coefs.top=288+29=317 left=232 width=70 height=23 (dump declara
        * Height=23, Alignment=3, Format="RK", InputMask="999.9999")
        *----------------------------------------------------------------------
        loc_oPg2.AddObject("lbl_4c_Coeficiente", "Label")
        WITH loc_oPg2.lbl_4c_Coeficiente
            .Caption   = "Coeficiente : "
            .Top       = 320
            .Left      = 165
            .Width     = 63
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

        loc_oPg2.AddObject("txt_4c_Coeficiente", "TextBox")
        WITH loc_oPg2.txt_4c_Coeficiente
            .Value         = 0
            .Top           = 317
            .Left          = 232
            .Width         = 70
            .Height        = 23
            .Alignment     = 3
            .InputMask     = "999.9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * Base (bases char(1), lista P/Q/V - Format="M" => InputMask eh a LISTA
        * de valores validos, regra CLAUDE.md #24) - Say6.top=291+29=320 left=466
        * Get_base.top=288+29=317 left=549 width=17
        *----------------------------------------------------------------------
        loc_oPg2.AddObject("lbl_4c_Base", "Label")
        WITH loc_oPg2.lbl_4c_Base
            .Caption   = "Base (P,Q,V) : "
            .Top       = 320
            .Left      = 466
            .Width     = 79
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

        loc_oPg2.AddObject("txt_4c_Base", "TextBox")
        WITH loc_oPg2.txt_4c_Base
            .Value         = ""
            .Top           = 317
            .Left          = 549
            .Width         = 17
            .Height        = 23
            .Format    = "M"
            .InputMask = "P,Q,V"
            .MaxLength     = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * Grupo Financeiro (grufins) - Say8.top=342+29=371 left=138
        * Get_Grufins.top=339+29=368 left=232 width=80
        * Get_Desc_GruFin.top=339+29=368 left=314 width=150
        * Lookup/validacao: fAcessoContab em SigCdGcr (mesma funcao do Grupo)
        *----------------------------------------------------------------------
        loc_oPg2.AddObject("lbl_4c_GrupoFinanceiro", "Label")
        WITH loc_oPg2.lbl_4c_GrupoFinanceiro
            .Caption   = "Grupo Financeiro : "
            .Top       = 371
            .Left      = 138
            .Width     = 90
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

        loc_oPg2.AddObject("txt_4c_GrupoFinanceiro", "TextBox")
        WITH loc_oPg2.txt_4c_GrupoFinanceiro
            .Value         = ""
            .Top           = 368
            .Left          = 232
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 10
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        loc_oPg2.AddObject("txt_4c_DescGrupoFinanceiro", "TextBox")
        WITH loc_oPg2.txt_4c_DescGrupoFinanceiro
            .Value         = ""
            .Top           = 368
            .Left          = 314
            .Width         = 150
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 40
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * Coeficiente de Retrabalho (coefretrs numeric(7,4)) - Say2.top=317+29=346
        * left=136 | Get_CoefR.top=314+29=343 left=232 width=70 height=23
        * Alignment=3, Format="RK", InputMask="999.9999"
        *----------------------------------------------------------------------
        loc_oPg2.AddObject("lbl_4c_CoefRetrabalho", "Label")
        WITH loc_oPg2.lbl_4c_CoefRetrabalho
            .Caption   = "Coef. Retrabalho : "
            .Top       = 346
            .Left      = 136
            .Width     = 92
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

        loc_oPg2.AddObject("txt_4c_CoefRetrabalho", "TextBox")
        WITH loc_oPg2.txt_4c_CoefRetrabalho
            .Value         = 0
            .Top           = 343
            .Left          = 232
            .Width         = 70
            .Height        = 23
            .Alignment     = 3
            .InputMask     = "999.9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * Secao "Mao de Obra" - Label2.top=368+29=397 left=234 width=73
        * Shape5.top=381+29=410 left=232 width=152 height=30 (moldura)
        * Say9 "Item :".top=386+29=415 left=239 | get_Cpros.top=384+29=413
        * left=272 width=108 - Produto (this_cProduto, FK SigCdPro.CPros)
        *----------------------------------------------------------------------
        loc_oPg2.AddObject("shp_4c_MaoDeObra", "Shape")
        WITH loc_oPg2.shp_4c_MaoDeObra
            .Top           = 410
            .Left          = 232
            .Width         = 152
            .Height        = 30
            .BackStyle     = 0
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        loc_oPg2.AddObject("lbl_4c_MaoDeObra", "Label")
        WITH loc_oPg2.lbl_4c_MaoDeObra
            .Caption   = "M" + CHR(227) + "o de Obra"
            .Top       = 397
            .Left      = 234
            .Width     = 73
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPg2.AddObject("lbl_4c_ItemMaoDeObra", "Label")
        WITH loc_oPg2.lbl_4c_ItemMaoDeObra
            .Caption   = "Item : "
            .Top       = 415
            .Left      = 239
            .Width     = 34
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

        loc_oPg2.AddObject("txt_4c_Produto", "TextBox")
        WITH loc_oPg2.txt_4c_Produto
            .Value         = ""
            .Top           = 413
            .Left          = 272
            .Width         = 108
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 14
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * Secao "Material Principal" - Label3.top=368+29=397 left=394 width=100
        * Shape4.top=381+29=410 left=392 width=153 height=30 (moldura)
        * Say3 "Item :".top=386+29=415 left=399 | Get_mat.top=384+29=413
        * left=432 width=108 - Material (this_cMaterial, FK SigCdPro.CPros)
        *----------------------------------------------------------------------
        loc_oPg2.AddObject("shp_4c_MaterialPrincipal", "Shape")
        WITH loc_oPg2.shp_4c_MaterialPrincipal
            .Top           = 410
            .Left          = 392
            .Width         = 153
            .Height        = 30
            .BackStyle     = 0
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        loc_oPg2.AddObject("lbl_4c_MaterialPrincipal", "Label")
        WITH loc_oPg2.lbl_4c_MaterialPrincipal
            .Caption   = "Material Principal"
            .Top       = 397
            .Left      = 394
            .Width     = 100
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPg2.AddObject("lbl_4c_ItemMaterial", "Label")
        WITH loc_oPg2.lbl_4c_ItemMaterial
            .Caption   = "Item : "
            .Top       = 415
            .Left      = 399
            .Width     = 34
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

        loc_oPg2.AddObject("txt_4c_Material", "TextBox")
        WITH loc_oPg2.txt_4c_Material
            .Value         = ""
            .Top           = 413
            .Left          = 432
            .Width         = 108
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 14
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * BINDEVENTs de lookup/validacao (Fase 6/8) - LostFocus eh o handler
        * principal (regra #47 - legado valida no Valid, que dispara ao sair do
        * campo); KeyPress so cobre a tecla de atalho que o proprio legado usa
        * (F4=63 para fwBuscaExt, Enter=13 para fAcessoContab/fAcessoContas).
        *----------------------------------------------------------------------
        BINDEVENT(loc_oPg2.txt_4c_Categoria,     "LostFocus", THIS, "ValidarCategoria")
        BINDEVENT(loc_oPg2.txt_4c_Categoria,     "KeyPress",  THIS, "CategoriaKeyPress")
        BINDEVENT(loc_oPg2.txt_4c_DescCategoria, "LostFocus", THIS, "ValidarDescCategoria")
        BINDEVENT(loc_oPg2.txt_4c_DescCategoria, "KeyPress",  THIS, "DescCategoriaKeyPress")

        BINDEVENT(loc_oPg2.txt_4c_Grupo,         "LostFocus", THIS, "ValidarGrupo")
        BINDEVENT(loc_oPg2.txt_4c_Grupo,         "KeyPress",  THIS, "GrupoKeyPress")
        BINDEVENT(loc_oPg2.txt_4c_DescGrupo,     "LostFocus", THIS, "ValidarDescGrupo")
        BINDEVENT(loc_oPg2.txt_4c_DescGrupo,     "KeyPress",  THIS, "DescGrupoKeyPress")

        BINDEVENT(loc_oPg2.txt_4c_Conta,         "LostFocus", THIS, "ValidarConta")
        BINDEVENT(loc_oPg2.txt_4c_Conta,         "KeyPress",  THIS, "ContaKeyPress")
        BINDEVENT(loc_oPg2.txt_4c_DescConta,     "LostFocus", THIS, "ValidarDescConta")
        BINDEVENT(loc_oPg2.txt_4c_DescConta,     "KeyPress",  THIS, "DescContaKeyPress")

        BINDEVENT(loc_oPg2.txt_4c_Moeda,         "LostFocus", THIS, "ValidarMoeda")
        BINDEVENT(loc_oPg2.txt_4c_Moeda,         "KeyPress",  THIS, "MoedaKeyPress")
        BINDEVENT(loc_oPg2.txt_4c_DescMoeda,     "LostFocus", THIS, "ValidarDescMoeda")
        BINDEVENT(loc_oPg2.txt_4c_DescMoeda,     "KeyPress",  THIS, "DescMoedaKeyPress")

        BINDEVENT(loc_oPg2.txt_4c_GrupoFinanceiro,     "LostFocus", THIS, "ValidarGrupoFinanceiro")
        BINDEVENT(loc_oPg2.txt_4c_GrupoFinanceiro,     "KeyPress",  THIS, "GrupoFinanceiroKeyPress")
        BINDEVENT(loc_oPg2.txt_4c_DescGrupoFinanceiro, "LostFocus", THIS, "ValidarDescGrupoFinanceiro")
        BINDEVENT(loc_oPg2.txt_4c_DescGrupoFinanceiro, "KeyPress",  THIS, "DescGrupoFinanceiroKeyPress")

        BINDEVENT(loc_oPg2.txt_4c_Produto,  "LostFocus", THIS, "ValidarProduto")
        BINDEVENT(loc_oPg2.txt_4c_Produto,  "KeyPress",  THIS, "ProdutoKeyPress")

        BINDEVENT(loc_oPg2.txt_4c_Material, "LostFocus", THIS, "ValidarMaterial")
        BINDEVENT(loc_oPg2.txt_4c_Material, "KeyPress",  THIS, "MaterialKeyPress")

        THIS.TornarControlesVisiveis(loc_oPg2)
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * Itera Pages de PageFrames e Controls de Containers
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
    * CarregarLista - Carrega dados no grid da Page1
    * Grid espelha o pColuna do legado (ccats/grupos/contas/coefs/cmoeds/bases)
    * - NAO o Say do SCX (CLAUDE.md regra #35b)
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            IF !THIS.this_oBusinessObject.Buscar("")
                loc_lResultado = .F.
            ELSE
                loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                loc_oGrid.ColumnCount  = 6
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.ccats"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.grupos"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.contas"
                loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.coefs"
                loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.cmoeds"
                loc_oGrid.Column6.ControlSource = "cursor_4c_Dados.bases"

                loc_oGrid.Column1.Width = 52
                loc_oGrid.Column2.Width = 80
                loc_oGrid.Column3.Width = 80
                loc_oGrid.Column4.Width = 80
                loc_oGrid.Column5.Width = 30
                loc_oGrid.Column6.Width = 30

                *-- Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
                loc_oGrid.Column1.Header1.Caption = "Categoria"
                loc_oGrid.Column2.Header1.Caption = "Grupo"
                loc_oGrid.Column3.Header1.Caption = "Conta"
                loc_oGrid.Column4.Header1.Caption = "Valor"
                loc_oGrid.Column5.Header1.Caption = "Moeda"
                loc_oGrid.Column6.Header1.Caption = "Base"

                THIS.FormatarGridLista(loc_oGrid)

                *-- Legado fecha toda carga com Go Top + Grade.Refresh: popular o
                *-- cursor NAO repinta a grade sozinho (regra #21a). Sem isto a
                *-- lista fica visualmente vazia/velha apos Incluir e Excluir.
                IF USED("cursor_4c_Dados")
                    GO TOP IN cursor_4c_Dados
                ENDIF
                loc_oGrid.Refresh()

                THIS.AjustarBotoesPorModo()
                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigIdIsc.CarregarLista")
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
                "FormSigIdIsc.AlternarPagina")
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
                "FormSigIdIsc.FormatarGridLista")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Abre Page2 para incluir novo registro
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        THIS.this_oBusinessObject.NovoRegistro()
        THIS.LimparCampos()
        THIS.this_cModoAtual = "INCLUIR"
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)
        THIS.AtivarFichaDados()
    ENDPROC

    *===========================================================================
    * BtnVisualizarClick - Abre Page2 em modo somente leitura
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_cCidchaves
        loc_cCidchaves = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
        ENDIF

        IF EMPTY(loc_cCidchaves)
            MsgAviso("Selecione um registro para visualizar.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
                THIS.this_cModoAtual = "VISUALIZAR"
                THIS.BOParaForm()
                THIS.HabilitarCampos(.F.)
                THIS.AjustarBotoesPorModo()
                THIS.AlternarPagina(2)
                THIS.AtivarFichaDados()
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnAlterarClick - Abre Page2 para alterar registro selecionado
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_cCidchaves
        loc_cCidchaves = ""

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
                THIS.BOParaForm()
                THIS.HabilitarCampos(.T.)
                THIS.AjustarBotoesPorModo()
                THIS.AlternarPagina(2)
                THIS.AtivarFichaDados()
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnExcluirClick - Exclui registro selecionado com confirmacao
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cCidchaves
        loc_cCidchaves = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
        ENDIF

        IF EMPTY(loc_cCidchaves)
            MsgAviso("Selecione um registro para excluir.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do " + CHR(237) + ;
                    "ndice selecionado?", "Confirmar Exclus" + CHR(227) + "o")
                    IF THIS.this_oBusinessObject.Excluir()
                        MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
                        THIS.CarregarLista()
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - Busca por exemplo (NAO picker FormBuscaAuxiliar)
    * Legado: PROCEDURE msv_procurar => o botao Procurar poe o form em modo
    * "BUSCAR", limpa a ficha, habilita so os campos de busca (Categoria/Grupo/
    * Conta) e vai para a pagina de Dados. A consulta so eh executada quando o
    * usuario confirma (ver ExecutarBuscaExemplo, chamado pelo Confirmar de
    * Page2 - BtnSalvarClick - quando this_cModoAtual = "BUSCAR").
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        THIS.LimparCampos()
        THIS.this_cModoAtual = "BUSCAR"
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)
        THIS.AtivarFichaDados()
    ENDPROC

    *===========================================================================
    * AtivarFichaDados - Bloco final do Grupo_op.Click do legado, executado
    * DEPOIS de a pagina de Dados estar ativa (Refresh em pagina oculta nao
    * pinta - regra #46):
    *   Do Case
    *     Case Inlist(pcEscolha,'INSERIR','PROCURAR','ALTERAR')
    *          thisform.pagina.dados.get_CCats.setfocus
    *     Case Inlist(pcEscolha,'CONSULTAR','EXCLUIR')
    *          thisform.pagina.dados.grupo_salva.salva.setfocus
    *   Endcase
    *   ThisForm.Pagina.Dados.Refresh
    *
    * Duas adaptacoes necessarias (documentadas por serem desvio consciente):
    * 1) No legado o Get_Ccats tem When = .F. em ALTERAR, entao o SetFocus cai
    *    no proximo campo da ordem de tabulacao. Aqui o campo esta
    *    Enabled = .F. e SetFocus em controle desabilitado ESTOURA em runtime -
    *    por isso a varredura procura o primeiro campo habilitado E visivel.
    * 2) Em VISUALIZAR o Confirmar fica desabilitado (padrao do projeto para o
    *    modo consulta), logo o foco vai para o Cancelar, que eh a unica saida
    *    habilitada da ficha.
    *===========================================================================
    PROTECTED PROCEDURE AtivarFichaDados()
        LOCAL loc_oPg2, loc_oAlvo, loc_nI
        LOCAL ARRAY loc_aCampos[3]

        TRY
            loc_oPg2  = THIS.pgf_4c_Paginas.Page2
            loc_oAlvo = .NULL.

            IF THIS.this_cModoAtual = "VISUALIZAR"
                IF PEMSTATUS(loc_oPg2.cnt_4c_BotoesAcao, "cmd_4c_Cancelar", 5)
                    loc_oAlvo = loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Cancelar
                ENDIF
            ELSE
                *-- Ordem de tabulacao do legado na ficha: Categoria, Grupo, Conta
                loc_aCampos[1] = "txt_4c_Categoria"
                loc_aCampos[2] = "txt_4c_Grupo"
                loc_aCampos[3] = "txt_4c_Conta"

                FOR loc_nI = 1 TO ALEN(loc_aCampos)
                    IF PEMSTATUS(loc_oPg2, loc_aCampos[loc_nI], 5)
                        *-- Membro por NOME: EVALUATE para LEITURA (regras #15/#34);
                        *-- Controls("nome") nao existe - Controls eh indexado por numero
                        loc_oAlvo = EVALUATE("loc_oPg2." + loc_aCampos[loc_nI])
                        IF VARTYPE(loc_oAlvo) = "O" AND loc_oAlvo.Enabled AND loc_oAlvo.Visible
                            EXIT
                        ENDIF
                        loc_oAlvo = .NULL.
                    ENDIF
                ENDFOR
            ENDIF

            *-- Legado: ThisForm.Pagina.Dados.Refresh (ANTES do foco, para o
            *-- campo focado ja aparecer com o valor recem-carregado)
            loc_oPg2.Refresh()

            IF VARTYPE(loc_oAlvo) = "O" AND loc_oAlvo.Enabled AND loc_oAlvo.Visible
                loc_oAlvo.SetFocus()
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.AtivarFichaDados")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ExecutarBuscaExemplo - Transcricao literal de msv_procurar (legado)
    * Legado:
    *   Chave = Get_Ccats.Value + Get_Grupos.Value + Get_Contas.Value
    *   Select crSigCdSvc
    *   Index On ccats+grupos+contas tag CcGruCon
    *   Set Order To CcGruCon
    *   Seek Chave
    * Chamado pelo Confirmar de Page2 quando this_cModoAtual = "BUSCAR".
    *===========================================================================
    PROTECTED PROCEDURE ExecutarBuscaExemplo()
        LOCAL loc_cChave, loc_oPagina

        TRY
            *-- Chave POSICIONAL (regra #42): ccats char(6) + grupos char(10) +
            *-- contas char(10) - PADR, nunca ALLTRIM nas partes, para casar com
            *-- a concatenacao de colunas fixas do cursor no LOCATE abaixo
            loc_oPagina = THIS.pgf_4c_Paginas.Page2
            loc_cChave  = PADR(loc_oPagina.txt_4c_Categoria.Value, 6) + ;
                          PADR(loc_oPagina.txt_4c_Grupo.Value, 10) + ;
                          PADR(loc_oPagina.txt_4c_Conta.Value, 10)

            IF !EMPTY(loc_cChave) AND USED("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                LOCATE FOR ccats + grupos + contas = loc_cChave
                IF FOUND()
                    THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao executar busca:" + CHR(13) + loException.Message, ;
                "FormSigIdIsc.ExecutarBuscaExemplo")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere valores de Page2 para o Business Object
    *===========================================================================
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oPg2
        TRY
            loc_oPg2 = THIS.pgf_4c_Paginas.Page2

            THIS.this_oBusinessObject.this_cCategoria             = ALLTRIM(loc_oPg2.txt_4c_Categoria.Value)
            THIS.this_oBusinessObject.this_cGrupo                 = ALLTRIM(loc_oPg2.txt_4c_Grupo.Value)
            THIS.this_oBusinessObject.this_cConta                 = ALLTRIM(loc_oPg2.txt_4c_Conta.Value)
            THIS.this_oBusinessObject.this_nCoeficiente           = loc_oPg2.txt_4c_Coeficiente.Value
            THIS.this_oBusinessObject.this_cMoeda                 = ALLTRIM(loc_oPg2.txt_4c_Moeda.Value)
            THIS.this_oBusinessObject.this_cBase                  = ALLTRIM(loc_oPg2.txt_4c_Base.Value)
            THIS.this_oBusinessObject.this_cGrupoFinanceiro       = ALLTRIM(loc_oPg2.txt_4c_GrupoFinanceiro.Value)
            THIS.this_oBusinessObject.this_nCoeficienteRetrabalho = loc_oPg2.txt_4c_CoefRetrabalho.Value
            THIS.this_oBusinessObject.this_cProduto               = ALLTRIM(loc_oPg2.txt_4c_Produto.Value)
            THIS.this_oBusinessObject.this_cMaterial              = ALLTRIM(loc_oPg2.txt_4c_Material.Value)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.FormParaBO")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere valores do Business Object para Page2 e
    * recalcula as descricoes (transcricao do legado: PROCEDURE iniciadesc)
    *===========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPg2
        TRY
            loc_oPg2 = THIS.pgf_4c_Paginas.Page2

            loc_oPg2.txt_4c_Categoria.Value         = ALLTRIM(THIS.this_oBusinessObject.this_cCategoria)
            loc_oPg2.txt_4c_Grupo.Value              = ALLTRIM(THIS.this_oBusinessObject.this_cGrupo)
            loc_oPg2.txt_4c_Conta.Value               = ALLTRIM(THIS.this_oBusinessObject.this_cConta)
            loc_oPg2.txt_4c_Coeficiente.Value         = THIS.this_oBusinessObject.this_nCoeficiente
            loc_oPg2.txt_4c_Moeda.Value                = ALLTRIM(THIS.this_oBusinessObject.this_cMoeda)
            loc_oPg2.txt_4c_Base.Value                 = ALLTRIM(THIS.this_oBusinessObject.this_cBase)
            loc_oPg2.txt_4c_GrupoFinanceiro.Value      = ALLTRIM(THIS.this_oBusinessObject.this_cGrupoFinanceiro)
            loc_oPg2.txt_4c_CoefRetrabalho.Value       = THIS.this_oBusinessObject.this_nCoeficienteRetrabalho
            loc_oPg2.txt_4c_Produto.Value              = ALLTRIM(THIS.this_oBusinessObject.this_cProduto)
            loc_oPg2.txt_4c_Material.Value             = ALLTRIM(THIS.this_oBusinessObject.this_cMaterial)

            THIS.AtualizarDescricoes()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.BOParaForm")
        ENDTRY
    ENDPROC

    *===========================================================================
    * AtualizarDescricoes - Transcricao literal do legado (PROCEDURE iniciadesc)
    * Preenche os TextBox de descricao a partir dos codigos ja carregados.
    * Legado chama isto em Grupo_op.Click quando pcEscolha <> 'INSERIR'
    * (ou seja: ao Visualizar/Alterar/Excluir, nunca ao Incluir).
    *===========================================================================
    PROTECTED PROCEDURE AtualizarDescricoes()
        LOCAL loc_oPg2, loc_cSQL, loc_nResultado

        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            *-- Categoria (SigCdCat.cods/descs)
            IF !EMPTY(ALLTRIM(loc_oPg2.txt_4c_Categoria.Value))
                loc_cSQL = "SELECT descs FROM SigCdCat WHERE cods = " + ;
                    EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Categoria.Value))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescCat")
                IF loc_nResultado >= 0 AND USED("cursor_4c_DescCat") AND RECCOUNT("cursor_4c_DescCat") > 0
                    loc_oPg2.txt_4c_DescCategoria.Value = ALLTRIM(cursor_4c_DescCat.descs)
                ELSE
                    loc_oPg2.txt_4c_DescCategoria.Value = ""
                ENDIF
                IF USED("cursor_4c_DescCat")
                    USE IN cursor_4c_DescCat
                ENDIF
            ELSE
                loc_oPg2.txt_4c_DescCategoria.Value = ""
            ENDIF

            *-- Grupo (SigCdGcr.Codigos/Descrs)
            IF !EMPTY(ALLTRIM(loc_oPg2.txt_4c_Grupo.Value))
                loc_cSQL = "SELECT Descrs FROM SigCdGcr WHERE Codigos = " + ;
                    EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Grupo.Value))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescGru")
                IF loc_nResultado >= 0 AND USED("cursor_4c_DescGru") AND RECCOUNT("cursor_4c_DescGru") > 0
                    loc_oPg2.txt_4c_DescGrupo.Value = ALLTRIM(cursor_4c_DescGru.Descrs)
                ELSE
                    loc_oPg2.txt_4c_DescGrupo.Value = ""
                ENDIF
                IF USED("cursor_4c_DescGru")
                    USE IN cursor_4c_DescGru
                ENDIF
            ELSE
                loc_oPg2.txt_4c_DescGrupo.Value = ""
            ENDIF

            *-- Grupo Financeiro (SigCdGcr.Codigos/Descrs)
            IF !EMPTY(ALLTRIM(loc_oPg2.txt_4c_GrupoFinanceiro.Value))
                loc_cSQL = "SELECT Descrs FROM SigCdGcr WHERE Codigos = " + ;
                    EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_GrupoFinanceiro.Value))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescGruFin")
                IF loc_nResultado >= 0 AND USED("cursor_4c_DescGruFin") AND RECCOUNT("cursor_4c_DescGruFin") > 0
                    loc_oPg2.txt_4c_DescGrupoFinanceiro.Value = ALLTRIM(cursor_4c_DescGruFin.Descrs)
                ELSE
                    loc_oPg2.txt_4c_DescGrupoFinanceiro.Value = ""
                ENDIF
                IF USED("cursor_4c_DescGruFin")
                    USE IN cursor_4c_DescGruFin
                ENDIF
            ELSE
                loc_oPg2.txt_4c_DescGrupoFinanceiro.Value = ""
            ENDIF

            *-- Conta (SigCdCli.iclis/rclis)
            IF !EMPTY(ALLTRIM(loc_oPg2.txt_4c_Conta.Value))
                loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + ;
                    EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Conta.Value))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescCon")
                IF loc_nResultado >= 0 AND USED("cursor_4c_DescCon") AND RECCOUNT("cursor_4c_DescCon") > 0
                    loc_oPg2.txt_4c_DescConta.Value = ALLTRIM(cursor_4c_DescCon.rclis)
                ELSE
                    loc_oPg2.txt_4c_DescConta.Value = ""
                ENDIF
                IF USED("cursor_4c_DescCon")
                    USE IN cursor_4c_DescCon
                ENDIF
            ELSE
                loc_oPg2.txt_4c_DescConta.Value = ""
            ENDIF

            *-- Moeda (SigCdMoe.cmoes/dmoes)
            IF !EMPTY(ALLTRIM(loc_oPg2.txt_4c_Moeda.Value))
                loc_cSQL = "SELECT dmoes FROM SigCdMoe WHERE cmoes = " + ;
                    EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Moeda.Value))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescMoe")
                IF loc_nResultado >= 0 AND USED("cursor_4c_DescMoe") AND RECCOUNT("cursor_4c_DescMoe") > 0
                    loc_oPg2.txt_4c_DescMoeda.Value = ALLTRIM(cursor_4c_DescMoe.dmoes)
                ELSE
                    loc_oPg2.txt_4c_DescMoeda.Value = ""
                ENDIF
                IF USED("cursor_4c_DescMoe")
                    USE IN cursor_4c_DescMoe
                ENDIF
            ELSE
                loc_oPg2.txt_4c_DescMoeda.Value = ""
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.AtualizarDescricoes")
        ENDTRY
    ENDPROC

    *===========================================================================
    * LimparCampos - Limpa valores dos campos de Page2
    *===========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPg2
        TRY
            loc_oPg2 = THIS.pgf_4c_Paginas.Page2

            loc_oPg2.txt_4c_Categoria.Value            = ""
            loc_oPg2.txt_4c_DescCategoria.Value        = ""
            loc_oPg2.txt_4c_Grupo.Value                 = ""
            loc_oPg2.txt_4c_DescGrupo.Value              = ""
            loc_oPg2.txt_4c_Conta.Value                   = ""
            loc_oPg2.txt_4c_DescConta.Value                = ""
            loc_oPg2.txt_4c_Moeda.Value                     = ""
            loc_oPg2.txt_4c_DescMoeda.Value                  = ""
            loc_oPg2.txt_4c_Coeficiente.Value                 = 0
            loc_oPg2.txt_4c_Base.Value                          = ""
            loc_oPg2.txt_4c_GrupoFinanceiro.Value                = ""
            loc_oPg2.txt_4c_DescGrupoFinanceiro.Value             = ""
            loc_oPg2.txt_4c_CoefRetrabalho.Value                   = 0
            loc_oPg2.txt_4c_Produto.Value                            = ""
            loc_oPg2.txt_4c_Material.Value                           = ""
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.LimparCampos")
        ENDTRY
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita os campos editaveis de Page2
    * Categoria eh parte da identidade do registro: legado (Get_Ccats.When)
    * so permite digitar em INCLUIR/BUSCAR ('INSERIR'/'PROCURAR'), nunca em
    * ALTERAR - os demais campos aceitam edicao nos 3 modos.
    *===========================================================================
    PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPg2, loc_lCategoriaEditavel
        TRY
            loc_oPg2 = THIS.pgf_4c_Paginas.Page2
            loc_lCategoriaEditavel = par_lHabilitar AND INLIST(THIS.this_cModoAtual, "INCLUIR", "BUSCAR")

            loc_oPg2.txt_4c_Categoria.Enabled            = loc_lCategoriaEditavel
            loc_oPg2.txt_4c_DescCategoria.Enabled        = loc_lCategoriaEditavel
            loc_oPg2.txt_4c_Grupo.Enabled                 = par_lHabilitar
            loc_oPg2.txt_4c_DescGrupo.Enabled              = par_lHabilitar
            loc_oPg2.txt_4c_Conta.Enabled                   = par_lHabilitar
            loc_oPg2.txt_4c_DescConta.Enabled                = par_lHabilitar
            loc_oPg2.txt_4c_Moeda.Enabled                     = par_lHabilitar
            loc_oPg2.txt_4c_DescMoeda.Enabled                  = par_lHabilitar
            loc_oPg2.txt_4c_Coeficiente.Enabled                 = par_lHabilitar
            loc_oPg2.txt_4c_Base.Enabled                          = par_lHabilitar
            loc_oPg2.txt_4c_GrupoFinanceiro.Enabled                = par_lHabilitar
            loc_oPg2.txt_4c_DescGrupoFinanceiro.Enabled             = par_lHabilitar
            loc_oPg2.txt_4c_CoefRetrabalho.Enabled                   = par_lHabilitar
            loc_oPg2.txt_4c_Produto.Enabled                            = par_lHabilitar
            loc_oPg2.txt_4c_Material.Enabled                            = par_lHabilitar

            IF PEMSTATUS(loc_oPg2.cnt_4c_BotoesAcao, "cmd_4c_Confirmar", 5)
                loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = par_lHabilitar
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.HabilitarCampos")
        ENDTRY
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Habilita/desabilita Visualizar/Alterar/Excluir
    * de Page1 conforme a existencia de registro selecionado na grade
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oBotoes, loc_lTemRegistro
        TRY
            loc_oBotoes      = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
            loc_lTemRegistro = USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")

            IF PEMSTATUS(loc_oBotoes, "cmd_4c_Visualizar", 5)
                loc_oBotoes.cmd_4c_Visualizar.Enabled = loc_lTemRegistro
            ENDIF
            IF PEMSTATUS(loc_oBotoes, "cmd_4c_Alterar", 5)
                loc_oBotoes.cmd_4c_Alterar.Enabled = loc_lTemRegistro
            ENDIF
            IF PEMSTATUS(loc_oBotoes, "cmd_4c_Excluir", 5)
                loc_oBotoes.cmd_4c_Excluir.Enabled = loc_lTemRegistro
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ValidarDadosPage2 - Transcricao literal do legado (Grupo_Salva.Salva.Click)
    * Validacoes feitas SOMENTE em INCLUIR/ALTERAR ('INSERIR'/'ALTERAR' no legado)
    *===========================================================================
    PROCEDURE ValidarDadosPage2()
        LOCAL loc_oPg2, loc_cCategoria, loc_cGrupoFin, loc_nCoef, loc_nCoefR, loc_cMoeda
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            RETURN .T.
        ENDIF

        loc_cCategoria = ALLTRIM(loc_oPg2.txt_4c_Categoria.Value)
        loc_cGrupoFin  = ALLTRIM(loc_oPg2.txt_4c_GrupoFinanceiro.Value)
        loc_nCoef      = loc_oPg2.txt_4c_Coeficiente.Value
        loc_nCoefR     = loc_oPg2.txt_4c_CoefRetrabalho.Value
        loc_cMoeda     = ALLTRIM(loc_oPg2.txt_4c_Moeda.Value)

        IF EMPTY(loc_cCategoria)
            MsgAviso("Obrigat" + CHR(243) + "rio informar a categoria.", "Aviso")
            loc_oPg2.txt_4c_Categoria.SetFocus()
            RETURN .F.
        ENDIF

        IF EMPTY(loc_cGrupoFin)
            MsgAviso("Obrigat" + CHR(243) + "rio informar o grupo financeiro.", "Aviso")
            loc_oPg2.txt_4c_GrupoFinanceiro.SetFocus()
            RETURN .F.
        ENDIF

        IF (loc_nCoef <> 0 OR loc_nCoefR <> 0) AND EMPTY(loc_cMoeda)
            MsgAviso("Obrigat" + CHR(243) + "rio informar a Moeda.", "Aviso")
            loc_oPg2.txt_4c_Moeda.SetFocus()
            RETURN .F.
        ENDIF

        RETURN .T.
    ENDPROC

    *===========================================================================
    * ExisteCategoriaGrupoConta - Transcricao literal do legado (TmpPesqSer):
    * ao INCLUIR, verifica se a combinacao Categoria+Grupo+Conta ja existe
    *===========================================================================
    PROCEDURE ExisteCategoriaGrupoConta()
        LOCAL loc_oPg2, loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.
        loc_oPg2    = THIS.pgf_4c_Paginas.Page2

        TRY
            loc_cSQL = "SELECT ccats FROM SigCdSvc WHERE ccats = " + ;
                EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Categoria.Value)) + ;
                " AND grupos = " + EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Grupo.Value)) + ;
                " AND contas = " + EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Conta.Value))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Duplicado")
            IF loc_nResultado >= 0 AND USED("cursor_4c_Duplicado")
                loc_lExiste = (RECCOUNT("cursor_4c_Duplicado") > 0)
            ENDIF
            IF USED("cursor_4c_Duplicado")
                USE IN cursor_4c_Duplicado
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.ExisteCategoriaGrupoConta")
        ENDTRY

        RETURN loc_lExiste
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Confirmar: salva o registro OU executa a busca por
    * exemplo quando this_cModoAtual = "BUSCAR" (ver BtnBuscarClick)
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF THIS.this_cModoAtual = "BUSCAR"
            *-- A volta para a lista TEM de vir ANTES do Seek: AlternarPagina(1)
            *-- chama CarregarLista, que refaz a consulta e reposiciona o cursor
            *-- no topo - rodando o Seek primeiro, o posicionamento da busca eh
            *-- descartado e a grade volta na 1a linha (o legado indexa e da Seek
            *-- sobre o cursor JA montado, sem recarregar).
            THIS.AlternarPagina(1)
            THIS.ExecutarBuscaExemplo()
            RETURN .T.
        ENDIF

        IF !THIS.ValidarDadosPage2()
            RETURN loc_lResultado
        ENDIF

        IF THIS.this_cModoAtual = "INCLUIR" AND THIS.ExisteCategoriaGrupoConta()
            MsgAviso("J" + CHR(225) + " existe um registro com esta categoria, grupo e conta.", "Aviso")
            THIS.pgf_4c_Paginas.Page2.txt_4c_Categoria.SetFocus()
            RETURN loc_lResultado
        ENDIF

        TRY
            THIS.FormParaBO()
            IF THIS.this_oBusinessObject.Salvar()
                MsgInfo("Registro salvo com sucesso!", "Sucesso")
                THIS.AlternarPagina(1)
                loc_lResultado = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "FormSigIdIsc.BtnSalvarClick")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Descarta alteracoes e volta para a lista
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.AlternarPagina(1)
    ENDPROC

    *===========================================================================
    * Categoria - lookup FormBuscaAuxiliar em SigCdCat (cods/descs)
    * Legado: Get_Ccats.Valid (forward) / Get_Desc_Cats.Valid (reverso)
    *===========================================================================
    PROCEDURE ValidarCategoria()
        IF THIS.this_lEmLookupCategoria
            RETURN
        ENDIF
        THIS.this_lEmLookupCategoria = .T.
        THIS.ValidarCategoriaExec()
        THIS.this_lEmLookupCategoria = .F.
    ENDPROC

    PROCEDURE ValidarCategoriaExec()
        LOCAL loc_oPg2, loc_cValor
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg2.txt_4c_Categoria.Value)

        IF EMPTY(loc_cValor)
            loc_oPg2.txt_4c_DescCategoria.Value = ""
        ELSE
            THIS.AbrirBuscaCategoria("cods", loc_cValor)
        ENDIF
    ENDPROC

    PROCEDURE CategoriaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3   && F4 (medido no VFP9: F4=-3, NAO 28 nem 115)
            THIS.ValidarCategoria()
        ENDIF
    ENDPROC

    PROCEDURE ValidarDescCategoria()
        IF THIS.this_lEmLookupCategoria
            RETURN
        ENDIF
        THIS.this_lEmLookupCategoria = .T.
        THIS.ValidarDescCategoriaExec()
        THIS.this_lEmLookupCategoria = .F.
    ENDPROC

    PROCEDURE ValidarDescCategoriaExec()
        LOCAL loc_oPg2, loc_cValor
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg2.txt_4c_DescCategoria.Value)

        IF EMPTY(loc_cValor)
            loc_oPg2.txt_4c_Categoria.Value = ""
        ELSE
            THIS.AbrirBuscaCategoria("descs", loc_cValor)
        ENDIF
    ENDPROC

    PROCEDURE DescCategoriaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3   && F4 (medido no VFP9: F4=-3, NAO 28 nem 115)
            THIS.ValidarDescCategoria()
        ENDIF
    ENDPROC

    PROCEDURE AbrirBuscaCategoria(par_cCampo, par_cValor)
        LOCAL loc_oBusca, loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdCat", "cursor_4c_BuscaCat", par_cCampo, par_cValor, "Categorias")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("cods",  "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("descs", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCat")
                    loc_oPg2.txt_4c_Categoria.Value     = ALLTRIM(cursor_4c_BuscaCat.cods)
                    loc_oPg2.txt_4c_DescCategoria.Value = ALLTRIM(cursor_4c_BuscaCat.descs)
                ELSE
                    loc_oPg2.txt_4c_Categoria.Value     = ""
                    loc_oPg2.txt_4c_DescCategoria.Value = ""
                ENDIF

                IF USED("cursor_4c_BuscaCat")
                    USE IN cursor_4c_BuscaCat
                ENDIF

                loc_oBusca.Release()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.AbrirBuscaCategoria")
        ENDTRY
    ENDPROC

    *===========================================================================
    * Grupo - fAcessoContab em SigCdGcr (Codigos/Descrs)
    * Legado: Get_Grupos.Valid (forward, 'C') / Get_Desc_Gru.Valid (reverso, 'D')
    * fAcessoContab (utils\functions.prg) ja faz o SEEK/browse e grava .Value
    * diretamente nos textbox recebidos - o legado NAO confere o retorno.
    *===========================================================================
    PROCEDURE ValidarGrupo()
        LOCAL loc_oPg2, loc_cGrupo
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cGrupo = ALLTRIM(loc_oPg2.txt_4c_Grupo.Value)

        TRY
            IF EMPTY(loc_cGrupo)
                loc_oPg2.txt_4c_DescGrupo.Value = ""
            ELSE
                fAcessoContab(Usuar, "C", loc_cGrupo, loc_oPg2.txt_4c_Grupo, loc_oPg2.txt_4c_DescGrupo)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.ValidarGrupo")
        ENDTRY
    ENDPROC

    PROCEDURE GrupoKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13
            THIS.ValidarGrupo()
        ENDIF
    ENDPROC

    PROCEDURE ValidarDescGrupo()
        LOCAL loc_oPg2, loc_cDesc
        loc_oPg2  = THIS.pgf_4c_Paginas.Page2
        loc_cDesc = ALLTRIM(loc_oPg2.txt_4c_DescGrupo.Value)

        TRY
            IF EMPTY(loc_cDesc)
                loc_oPg2.txt_4c_Grupo.Value = ""
            ELSE
                fAcessoContab(Usuar, "D", loc_cDesc, loc_oPg2.txt_4c_Grupo, loc_oPg2.txt_4c_DescGrupo)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.ValidarDescGrupo")
        ENDTRY
    ENDPROC

    PROCEDURE DescGrupoKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13
            THIS.ValidarDescGrupo()
        ENDIF
    ENDPROC

    *===========================================================================
    * Conta - fAcessoContas em SigCdCli (iclis/rclis), filtrado pelo Grupo
    * Legado: Get_Contas.Valid (forward, 'C') / Get_Desc_Con.Valid (reverso, 'D')
    * fAcessoContas DEVOLVE .F. em acesso negado - o legado confere e limpa.
    *===========================================================================
    PROCEDURE ValidarConta()
        LOCAL loc_oPg2, loc_cConta, loc_cGrupo
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cConta = ALLTRIM(loc_oPg2.txt_4c_Conta.Value)
        loc_cGrupo = ALLTRIM(loc_oPg2.txt_4c_Grupo.Value)

        TRY
            IF EMPTY(loc_cConta)
                loc_oPg2.txt_4c_DescConta.Value = ""
            ELSE
                IF !fAcessoContas(Usuar, loc_cGrupo, "C", loc_cConta, ;
                                  loc_oPg2.txt_4c_Conta, loc_oPg2.txt_4c_DescConta)
                    MsgAviso("Acesso Negado !!", "")
                    loc_oPg2.txt_4c_Conta.Value     = ""
                    loc_oPg2.txt_4c_DescConta.Value = ""
                ENDIF
                loc_oPg2.txt_4c_Conta.Refresh
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.ValidarConta")
        ENDTRY
    ENDPROC

    PROCEDURE ContaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13
            THIS.ValidarConta()
        ENDIF
    ENDPROC

    PROCEDURE ValidarDescConta()
        LOCAL loc_oPg2, loc_cDesc, loc_cGrupo
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cDesc  = ALLTRIM(loc_oPg2.txt_4c_DescConta.Value)
        loc_cGrupo = ALLTRIM(loc_oPg2.txt_4c_Grupo.Value)

        TRY
            IF EMPTY(loc_cDesc)
                loc_oPg2.txt_4c_Conta.Value = ""
            ELSE
                IF !fAcessoContas(Usuar, loc_cGrupo, "D", loc_cDesc, ;
                                  loc_oPg2.txt_4c_Conta, loc_oPg2.txt_4c_DescConta)
                    MsgAviso("Acesso Negado !!", "")
                    loc_oPg2.txt_4c_Conta.Value     = ""
                    loc_oPg2.txt_4c_DescConta.Value = ""
                ENDIF
                loc_oPg2.txt_4c_DescConta.Refresh
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.ValidarDescConta")
        ENDTRY
    ENDPROC

    PROCEDURE DescContaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13
            THIS.ValidarDescConta()
        ENDIF
    ENDPROC

    *===========================================================================
    * Moeda - lookup FormBuscaAuxiliar em SigCdMoe (cmoes/dmoes)
    * Legado: Get_Cmoeds.Valid (forward) / Get_Desc_Moe.Valid (reverso)
    *===========================================================================
    PROCEDURE ValidarMoeda()
        IF THIS.this_lEmLookupMoeda
            RETURN
        ENDIF
        THIS.this_lEmLookupMoeda = .T.
        THIS.ValidarMoedaExec()
        THIS.this_lEmLookupMoeda = .F.
    ENDPROC

    PROCEDURE ValidarMoedaExec()
        LOCAL loc_oPg2, loc_cValor
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg2.txt_4c_Moeda.Value)

        IF EMPTY(loc_cValor)
            loc_oPg2.txt_4c_DescMoeda.Value = ""
        ELSE
            THIS.AbrirBuscaMoeda("cmoes", loc_cValor)
        ENDIF
    ENDPROC

    PROCEDURE MoedaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3   && F4 (medido no VFP9: F4=-3, NAO 28 nem 115)
            THIS.ValidarMoeda()
        ENDIF
    ENDPROC

    PROCEDURE ValidarDescMoeda()
        IF THIS.this_lEmLookupMoeda
            RETURN
        ENDIF
        THIS.this_lEmLookupMoeda = .T.
        THIS.ValidarDescMoedaExec()
        THIS.this_lEmLookupMoeda = .F.
    ENDPROC

    PROCEDURE ValidarDescMoedaExec()
        LOCAL loc_oPg2, loc_cValor
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg2.txt_4c_DescMoeda.Value)

        IF EMPTY(loc_cValor)
            loc_oPg2.txt_4c_Moeda.Value = ""
        ELSE
            THIS.AbrirBuscaMoeda("dmoes", loc_cValor)
        ENDIF
    ENDPROC

    PROCEDURE DescMoedaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3   && F4 (medido no VFP9: F4=-3, NAO 28 nem 115)
            THIS.ValidarDescMoeda()
        ENDIF
    ENDPROC

    PROCEDURE AbrirBuscaMoeda(par_cCampo, par_cValor)
        LOCAL loc_oBusca, loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdMoe", "cursor_4c_BuscaMoe", par_cCampo, par_cValor, "Moedas")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("cmoes", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("dmoes", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaMoe")
                    loc_oPg2.txt_4c_Moeda.Value     = ALLTRIM(cursor_4c_BuscaMoe.cmoes)
                    loc_oPg2.txt_4c_DescMoeda.Value = ALLTRIM(cursor_4c_BuscaMoe.dmoes)
                ELSE
                    loc_oPg2.txt_4c_Moeda.Value     = ""
                    loc_oPg2.txt_4c_DescMoeda.Value = ""
                ENDIF

                IF USED("cursor_4c_BuscaMoe")
                    USE IN cursor_4c_BuscaMoe
                ENDIF

                loc_oBusca.Release()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.AbrirBuscaMoeda")
        ENDTRY
    ENDPROC

    *===========================================================================
    * Grupo Financeiro - fAcessoContab em SigCdGcr (mesma funcao do Grupo)
    * Legado: Get_Grufins.Valid (forward, 'C') / Get_Desc_GruFin.Valid (reverso, 'D')
    *===========================================================================
    PROCEDURE ValidarGrupoFinanceiro()
        LOCAL loc_oPg2, loc_cGrupo
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cGrupo = ALLTRIM(loc_oPg2.txt_4c_GrupoFinanceiro.Value)

        TRY
            IF EMPTY(loc_cGrupo)
                loc_oPg2.txt_4c_DescGrupoFinanceiro.Value = ""
            ELSE
                fAcessoContab(Usuar, "C", loc_cGrupo, loc_oPg2.txt_4c_GrupoFinanceiro, loc_oPg2.txt_4c_DescGrupoFinanceiro)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.ValidarGrupoFinanceiro")
        ENDTRY
    ENDPROC

    PROCEDURE GrupoFinanceiroKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13
            THIS.ValidarGrupoFinanceiro()
        ENDIF
    ENDPROC

    PROCEDURE ValidarDescGrupoFinanceiro()
        LOCAL loc_oPg2, loc_cDesc
        loc_oPg2  = THIS.pgf_4c_Paginas.Page2
        loc_cDesc = ALLTRIM(loc_oPg2.txt_4c_DescGrupoFinanceiro.Value)

        TRY
            IF EMPTY(loc_cDesc)
                loc_oPg2.txt_4c_GrupoFinanceiro.Value = ""
            ELSE
                fAcessoContab(Usuar, "D", loc_cDesc, loc_oPg2.txt_4c_GrupoFinanceiro, loc_oPg2.txt_4c_DescGrupoFinanceiro)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.ValidarDescGrupoFinanceiro")
        ENDTRY
    ENDPROC

    PROCEDURE DescGrupoFinanceiroKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13
            THIS.ValidarDescGrupoFinanceiro()
        ENDIF
    ENDPROC

    *===========================================================================
    * Produto ("Item" da secao Mao de Obra) - lookup FormBuscaAuxiliar em
    * SigCdPro (CPros/DPros). Legado: get_Cpros.Valid - fwBuscaExt, forward only
    *===========================================================================
    PROCEDURE ValidarProduto()
        IF THIS.this_lEmLookupProduto
            RETURN
        ENDIF
        THIS.this_lEmLookupProduto = .T.
        THIS.ValidarProdutoExec()
        THIS.this_lEmLookupProduto = .F.
    ENDPROC

    PROCEDURE ValidarProdutoExec()
        LOCAL loc_oPg2, loc_cValor, loc_oBusca
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg2.txt_4c_Produto.Value)

        IF EMPTY(loc_cValor)
            RETURN
        ENDIF

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdPro", "cursor_4c_BuscaProduto", "CPros", loc_cValor, "Produtos")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("CPros", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("DPros", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaProduto")
                    loc_oPg2.txt_4c_Produto.Value = ALLTRIM(cursor_4c_BuscaProduto.CPros)
                ELSE
                    loc_oPg2.txt_4c_Produto.Value = ""
                ENDIF

                IF USED("cursor_4c_BuscaProduto")
                    USE IN cursor_4c_BuscaProduto
                ENDIF

                loc_oBusca.Release()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.ValidarProdutoExec")
        ENDTRY
    ENDPROC

    PROCEDURE ProdutoKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3   && F4 (medido no VFP9: F4=-3, NAO 28 nem 115)
            THIS.ValidarProduto()
        ENDIF
    ENDPROC

    *===========================================================================
    * Material ("Item" da secao Material Principal) - lookup FormBuscaAuxiliar
    * em SigCdPro (CPros/DPros). Legado: Get_mat.Valid - fwBuscaExt, forward only
    *===========================================================================
    PROCEDURE ValidarMaterial()
        IF THIS.this_lEmLookupMaterial
            RETURN
        ENDIF
        THIS.this_lEmLookupMaterial = .T.
        THIS.ValidarMaterialExec()
        THIS.this_lEmLookupMaterial = .F.
    ENDPROC

    PROCEDURE ValidarMaterialExec()
        LOCAL loc_oPg2, loc_cValor, loc_oBusca
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg2.txt_4c_Material.Value)

        IF EMPTY(loc_cValor)
            RETURN
        ENDIF

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdPro", "cursor_4c_BuscaMaterial", "CPros", loc_cValor, "Produtos")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("CPros", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("DPros", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaMaterial")
                    loc_oPg2.txt_4c_Material.Value = ALLTRIM(cursor_4c_BuscaMaterial.CPros)
                ELSE
                    loc_oPg2.txt_4c_Material.Value = ""
                ENDIF

                IF USED("cursor_4c_BuscaMaterial")
                    USE IN cursor_4c_BuscaMaterial
                ENDIF

                loc_oBusca.Release()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsc.ValidarMaterialExec")
        ENDTRY
    ENDPROC

    PROCEDURE MaterialKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3   && F4 (medido no VFP9: F4=-3, NAO 28 nem 115)
            THIS.ValidarMaterial()
        ENDIF
    ENDPROC

    *===========================================================================
    * Destroy - Libera recursos ao fechar o formulario
    *===========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
