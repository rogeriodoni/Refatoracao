*==============================================================================
* FormSIGFITBB.prg - Formulario de Cadastro de Tabela de Tributos
* Migrado de: SIGFITBB.SCX (frmcadastro)
*
* FASE 8/8 - Eventos auxiliares e consolidacao final. BtnBuscarClick/
* BtnEncerrarClick (Page1) + BtnSalvarClick/BtnCancelarClick (Confirmar/
* Cancelar da Page2, cnt_4c_BotoesAcao) + FormParaBO/BOParaForm (todos os
* 4 campos editaveis: imps/ordems/tipos/aliqs) + HabilitarCampos/
* LimparCampos/CarregarLista/AjustarBotoesPorModo - todos completos e
* funcionais (sem stubs). BtnSalvarClick cobre tambem o modo BUSCAR
* (msv_procurar transcrito em ExecutarBuscaExemplo - regra: botao Buscar
* poe o form em modo BUSCAR, confirmar executa a busca por exemplo).
* Form original (SIGFITBB_form_codigo_fonte.txt) NAO possui nenhum lookup
* (sem fwbuscaext/fwBuscaSel/sigacess/classe customizada de busca).
* Integrado ao menu.prg: AbrirFormSIGFITBB (popCadastros, BAR 207).
*==============================================================================

DEFINE CLASS FormSIGFITBB AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Tabela de Tributos"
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
    * InicializarForm - Configura estrutura completa (PageFrame + Paginas)
    * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
    *===========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SIGFITBBBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SIGFITBBBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSIGFITBB.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSIGFITBB:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSIGFITBB.InicializarForm")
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
    * ConfigurarPaginaLista - Page1 completa: cabecalho + 6 botoes CRUD + Grid
    * Cabecalho (regra #11 - faixa cinza nas DUAS paginas, PRIMEIRO AddObject
    * da pagina). Botoes Incluir/Visualizar/Alterar/Excluir/Buscar (Left
    * canonico conforme framework_frmcadastro_layout.md) + Encerrar
    * (cnt_4c_Saida, regra #10) + grd_4c_Lista (dados em CarregarLista).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado) - PRIMEIRO AddObject da pagina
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

        *-- Container Botoes CRUD (Grupo_op no legado: Left=311, Top=-1, Width=415, Height=85)
        *-- Canonico framework_frmcadastro_layout.md: Left=542, Top=29, Width=390, Height=85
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

        *-- Botao Incluir (legado: Inserir, Left=33 dentro de Grupo_op) - canonico Left=5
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

        *-- Botao Visualizar (legado: Consultar, Left=109) - canonico Left=80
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

        *-- Botao Alterar (legado: Alterar, Left=185) - canonico Left=155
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

        *-- Botao Excluir (legado: Excluir, Left=261) - canonico Left=230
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

        *-- Botao Buscar (legado: Procurar, Left=337) - canonico Left=305
        *-- ATENCAO: legado tem PROCEDURE msv_procurar + Get_ordem.plprocurar=.T. =>
        *-- isto eh BUSCA POR EXEMPLO (nao picker FormBuscaAuxiliar) - ver BtnBuscarClick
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

        *-- Grid de listagem (legado: Grade, pColuna imps/ordems/tipos/aliqs)
        *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
        loc_oPagina.grd_4c_Lista.ColumnCount = 4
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
    * ConfigurarPaginaDados - Page2 (Dados): cabecalho + botoes Confirmar/
    * Cancelar (cnt_4c_BotoesAcao) + TODOS os campos
    * Cabecalho completo (regra #11, identico ao da pagina Lista). Campos:
    * Impressora, Ordem, Tipo, Aliquota (sem lookups - o legado nao usa
    * fwbuscaext/fwBuscaSel/sigacess neste form).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Cabecalho cinza (identico ao da pagina Lista) - PRIMEIRO AddObject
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

        *-- Botao Confirmar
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

        *-- Botao Cancelar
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

        *-- Campo Impressora (legado: Say6 Top=149/Left=197 + Cmb_Imp fwcombo
        *-- Top=145/Left=275/Width=105/Height=24, ControlSource=crSigFiTri.imps)
        *-- Compensacao PageFrame +29: Say6 Top=178, Cmb_Imp Top=174
        loc_oPagina.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPagina.lbl_4c_Label6
            .Caption   = "Impressora : "
            .Top       = 178
            .Left      = 197
            .Width     = 74
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        *-- RowSourceType=0 (fwcombo legado nao tem RowSource - itens via
        *-- AddItem no Init do legado; cada item C(10) padded, igual ao legado)
        loc_oPagina.AddObject("cbo_4c_Cmb_Imp", "ComboBox")
        WITH loc_oPagina.cbo_4c_Cmb_Imp
            .Top                = 174
            .Left               = 275
            .Width              = 105
            .Height             = 24
            .FontName           = "Tahoma"
            .FontSize           = 8
            .RowSourceType      = 0
            .DisabledForeColor  = RGB(0, 0, 0)
            .Themes             = .F.
            .Visible            = .T.
            .AddItem("DATAREGIS ")
            .AddItem("SWEDA     ")
            .AddItem("BEMATECH  ")
            .AddItem("BEMA8501  ")
            .AddItem("NDATAREGIS")
            .AddItem("EPSON     ")
            .AddItem("DARUMA    ")
            .AddItem("NSWEDA    ")
            .AddItem("Em Branco ")
        ENDWITH

        *-- Campo Ordem (legado: Say1 Top=174/Left=224 + Get_ordem fwget
        *-- Top=171/Left=275/Width=24, InputMask="99", ControlSource=crSigFiTri.ordems)
        *-- plprocurar=.T. no legado: campo usado na Busca por Exemplo (ver
        *-- BtnBuscarClick/ExecutarBuscaExemplo). Compensacao PageFrame +29.
        loc_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPagina.lbl_4c_Label1
            .Caption   = "Ordem : "
            .Top       = 203
            .Left      = 224
            .Width     = 47
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Ordem", "TextBox")
        WITH loc_oPagina.txt_4c_Ordem
            .Top               = 200
            .Left              = 275
            .Width             = 24
            .Height            = 23
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .InputMask         = "99"
            .Value             = 0
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *-- Campo Tipo (legado: Say2 Top=200/Left=239 + Get_tipo fwget
        *-- Top=197/Left=275/Width=17, Format="M" (regra #24 - M = multiple
        *-- choice, InputMask vira LISTA de valores validos, nao mascara de
        *-- digitacao), InputMask=",T,S,I,F,N", ControlSource=crSigFiTri.tipos.
        *-- Say4 "(T / S / I / N / F)" eh a dica visual ao lado do campo.
        *-- Compensacao PageFrame +29.
        loc_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.lbl_4c_Label2
            .Caption   = "Tipo : "
            .Top       = 229
            .Left      = 239
            .Width     = 32
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Tipo", "TextBox")
        WITH loc_oPagina.txt_4c_Tipo
            .Top               = 226
            .Left              = 275
            .Width             = 17
            .Height            = 23
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "M"
            .InputMask         = ",T,S,I,F,N"
            .Value             = ""
            .ToolTipText       = "T - Tribut" + CHR(225) + "vel / S - Servi" + CHR(231) + "os / I - Isento - / N - N" + CHR(227) + "o Tribut" + CHR(225) + "vel / F - Substitui" + CHR(231) + CHR(227) + "o Tribut" + CHR(225) + "ria"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPagina.lbl_4c_Label4
            .Caption   = "(T / S / I / N / F)"
            .Top       = 229
            .Left      = 300
            .Width     = 140
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        *-- Campo Aliquota (legado: Say3 Top=226/Left=217 + Get_aliquota fwget
        *-- Top=222/Left=275/Width=52, InputMask="999.99",
        *-- ControlSource=crSigFiTri.aliqs; Say5 "%" ao lado. Compensacao +29.
        loc_oPagina.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPagina.lbl_4c_Label3
            .Caption   = "Al" + CHR(237) + "quota : "
            .Top       = 255
            .Left      = 217
            .Width     = 54
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Aliquota", "TextBox")
        WITH loc_oPagina.txt_4c_Aliquota
            .Top               = 251
            .Left              = 275
            .Width             = 52
            .Height            = 23
            .FontName          = "Tahoma"
            .FontSize          = 8
            .InputMask         = "999.99"
            .Value             = 0
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPagina.lbl_4c_Label5
            .Caption   = "%"
            .Top       = 255
            .Left      = 332
            .Width     = 20
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * CarregarLista - Carrega dados no grid da Page1
    * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource
    * OBRIGATORIO: RecordSource/ColumnCount FORA do WITH (Problema 36)
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            IF !THIS.this_oBusinessObject.Buscar("")
                loc_lResultado = .F.
            ELSE
                loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                loc_oGrid.ColumnCount = 4
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.imps"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.ordems"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.tipos"
                loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.aliqs"

                loc_oGrid.Column1.Width = 160
                loc_oGrid.Column2.Width = 80
                loc_oGrid.Column3.Width = 80
                loc_oGrid.Column4.Width = 80

                *-- Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
                loc_oGrid.Column1.Header1.Caption = "Impressora"
                loc_oGrid.Column2.Header1.Caption = "Ordem"
                loc_oGrid.Column3.Header1.Caption = "Tipo"
                loc_oGrid.Column4.Header1.Caption = "Al" + CHR(237) + "quota"

                THIS.FormatarGridLista(loc_oGrid)
                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSIGFITBB.CarregarLista")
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
                "FormSIGFITBB.AlternarPagina")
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
                "FormSIGFITBB.FormatarGridLista")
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
                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do tributo selecionado?", ;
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
    * BtnBuscarClick - Busca por exemplo (NAO picker FormBuscaAuxiliar)
    * Legado: PROCEDURE msv_procurar + Get_ordem.plprocurar=.T. => o botao
    * Procurar poe o form em modo "BUSCAR", limpa a ficha, habilita so o campo
    * de busca (Ordem) e vai para a pagina de Dados. A consulta so eh executada
    * quando o usuario confirma (ver ExecutarBuscaExemplo, chamado pelo
    * Confirmar de Page2 - BtnSalvarClick - quando this_cModoAtual = "BUSCAR").
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        THIS.LimparCampos()
        THIS.this_cModoAtual = "BUSCAR"
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)
    ENDPROC

    *===========================================================================
    * ExecutarBuscaExemplo - Transcricao literal de msv_procurar (legado)
    * Legado:
    *   If .Not.IsEmpty(ThisForm.Pagina.Dados.Get_ordem.Value)
    *       ThisForm.poDataMgr.LocateCursor('crSigFiTri','ordems',Get_ordem.Value)
    *   Endif
    * Chamado pelo Confirmar de Page2 quando this_cModoAtual = "BUSCAR".
    *===========================================================================
    PROTECTED PROCEDURE ExecutarBuscaExemplo()
        LOCAL loc_nOrdem

        TRY
            loc_nOrdem = THIS.pgf_4c_Paginas.Page2.txt_4c_Ordem.Value

            IF !EMPTY(loc_nOrdem) AND USED("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                LOCATE FOR ordems = loc_nOrdem
                IF FOUND()
                    THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao executar busca:" + CHR(13) + loException.Message, ;
                "FormSIGFITBB.ExecutarBuscaExemplo")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Confirma a acao atual de Page2
    * Modo BUSCAR: executa a busca por exemplo (msv_procurar) e volta a Lista
    * Modo INCLUIR/ALTERAR: transfere Form->BO e salva
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        IF THIS.this_cModoAtual == "BUSCAR"
            THIS.ExecutarBuscaExemplo()
            THIS.AlternarPagina(1)
        ELSE
            IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
                THIS.FormParaBO()

                IF THIS.this_oBusinessObject.Salvar()
                    MsgInfo("Registro salvo com sucesso!")
                    THIS.AlternarPagina(1)
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Cancela a acao atual e volta para a Lista
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.AlternarPagina(1)
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere dados do Form para o BO antes de salvar
    * Campos: imps, ordems, tipos, aliqs (todos)
    *===========================================================================
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        THIS.this_oBusinessObject.this_cImps   = ALLTRIM(loc_oPagina.cbo_4c_Cmb_Imp.Value)
        THIS.this_oBusinessObject.this_nOrdems = loc_oPagina.txt_4c_Ordem.Value
        THIS.this_oBusinessObject.this_cTipos  = ALLTRIM(loc_oPagina.txt_4c_Tipo.Value)
        THIS.this_oBusinessObject.this_nAliqs  = loc_oPagina.txt_4c_Aliquota.Value
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere dados do BO para o Form apos carregar registro
    * Campos: imps, ordems, tipos, aliqs (todos)
    *===========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.cbo_4c_Cmb_Imp.Value = ALLTRIM(THIS.this_oBusinessObject.this_cImps)
        loc_oPagina.txt_4c_Ordem.Value   = THIS.this_oBusinessObject.this_nOrdems
        loc_oPagina.txt_4c_Tipo.Value    = THIS.this_oBusinessObject.this_cTipos
        loc_oPagina.txt_4c_Aliquota.Value = THIS.this_oBusinessObject.this_nAliqs
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita ou desabilita campos de edicao da Page2
    * No modo BUSCAR, somente o campo de busca (Ordem - plprocurar=.T. no
    * legado) fica habilitado; os demais ficam desabilitados.
    * Campos: imps, ordems, tipos, aliqs (todos)
    *===========================================================================
    PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPagina, loc_lBuscando
        loc_oPagina   = THIS.pgf_4c_Paginas.Page2
        loc_lBuscando = (THIS.this_cModoAtual == "BUSCAR")

        IF PEMSTATUS(loc_oPagina, "cbo_4c_Cmb_Imp", 5)
            loc_oPagina.cbo_4c_Cmb_Imp.Enabled = par_lHabilitar AND !loc_lBuscando
        ENDIF
        IF PEMSTATUS(loc_oPagina, "txt_4c_Ordem", 5)
            loc_oPagina.txt_4c_Ordem.Enabled   = par_lHabilitar
        ENDIF
        IF PEMSTATUS(loc_oPagina, "txt_4c_Tipo", 5)
            loc_oPagina.txt_4c_Tipo.Enabled    = par_lHabilitar AND !loc_lBuscando
        ENDIF
        IF PEMSTATUS(loc_oPagina, "txt_4c_Aliquota", 5)
            loc_oPagina.txt_4c_Aliquota.Enabled = par_lHabilitar AND !loc_lBuscando
        ENDIF
    ENDPROC

    *===========================================================================
    * LimparCampos - Limpa todos os campos da Page2 para novo registro/busca
    * Campos: imps, ordems, tipos, aliqs (todos)
    *===========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        IF PEMSTATUS(loc_oPagina, "cbo_4c_Cmb_Imp", 5)
            loc_oPagina.cbo_4c_Cmb_Imp.Value  = ""
        ENDIF
        IF PEMSTATUS(loc_oPagina, "txt_4c_Ordem", 5)
            loc_oPagina.txt_4c_Ordem.Value    = 0
        ENDIF
        IF PEMSTATUS(loc_oPagina, "txt_4c_Tipo", 5)
            loc_oPagina.txt_4c_Tipo.Value     = ""
        ENDIF
        IF PEMSTATUS(loc_oPagina, "txt_4c_Aliquota", 5)
            loc_oPagina.txt_4c_Aliquota.Value = 0
        ENDIF
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Ajusta estado dos botoes da Page2 conforme modo
    * INCLUIR/ALTERAR/BUSCAR: Confirmar habilitado | VISUALIZAR: desabilitado
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oPagina, loc_lEditando
        loc_oPagina   = THIS.pgf_4c_Paginas.Page2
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

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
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

        DODEFAULT()
    ENDPROC

ENDDEFINE
