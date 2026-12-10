*==============================================================================
* FormSigIdIsp.prg - Formulario de Cadastro de Indice de Diluicao de
*                    Servicos Polidor
* Migrado de: SIGIDISP.SCX (frmcadastro)
* Tabela: SigCdSpl | BO: SigIdIspBO
*
* Fase 4/8 - Page1: Grid de listagem + botoes CRUD (Incluir/Visualizar/Alterar/
*                   Excluir/Buscar/Encerrar) + CarregarLista/AlternarPagina
* Fase 5/8 - Page2: Campos principais parte 1 (Processo: Grupo/Conta + Moeda)
* Fase 6/8 - Page2: Campos restantes (Coeficiente, Coef.Retrabalho, Grupo
*                   Financeiro), botoes Confirmar/Cancelar e os 4 lookups
*                   (Grupo, Conta, Moeda, Grupo Financeiro) nos DOIS sentidos
*                   (codigo -> descricao e descricao -> codigo)
* Fase 7/8 - Eventos principais dos botoes CRUD da Page1: BtnIncluirClick,
*                   BtnAlterarClick, BtnVisualizarClick, BtnExcluirClick.
*                   Dependem de BOParaForm/HabilitarCampos/LimparCampos/
*                   AjustarBotoesPorModo (Fase 8/8).
*==============================================================================

DEFINE CLASS FormSigIdIsp AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Cadastro de Servi" + CHR(231) + "os Polidor"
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

    *-- Guarda de reentrancia dos lookups (regra #37/#47): todo picker usado
    *-- nesta tela eh MODAL (FormBuscaAuxiliar e o browse interno de
    *-- fAcessoContab/fAcessoContas), tira o foco do campo e redispara o
    *-- proprio LostFocus - sem a guarda abririam DOIS dialogos empilhados.
    this_lEmLookup       = .F.

    *--------------------------------------------------------------------------
    * Init - Apenas retorna DODEFAULT (FormBase.Init() ja chama InicializarForm)
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Configura estrutura completa
    * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigIdIspBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Erro ao criar SigIdIspBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigIdIsp.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()

                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                THIS.pgf_4c_Paginas.Visible   = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                loc_lResultado = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inicializar FormSigIdIsp:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                "FormSigIdIsp.InicializarForm")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
    * Top=-29 para esconder abas; controles internos compensam +29 no Top
    *--------------------------------------------------------------------------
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
            .Page1.BackColor = RGB(255, 255, 255)
            .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            .Page2.Caption   = "Dados"
            .Page2.BackColor = RGB(255, 255, 255)
            .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
        ENDWITH

        THIS.ConfigurarPaginaLista()
        THIS.ConfigurarPaginaDados()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - Page1: cabecalho + botoes CRUD + grid de listagem
    * Legado: Grupo_op (Inserir/Consultar/Alterar/Excluir/procurar) + Grupo_Saida (SAIR)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPg1, loc_oCab
        loc_oPg1 = THIS.pgf_4c_Paginas.Page1

        *-- Container cabecalho cinza (Top legado = 2; compensacao +29 = 31)
        loc_oPg1.AddObject("cnt_4c_Cabecalho", "Container")
        loc_oCab = loc_oPg1.cnt_4c_Cabecalho
        WITH loc_oCab
            .Top         = 31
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

        *-- Container de botoes CRUD (canonico: Top=29, Left=542, Width=390, Height=85)
        *-- Legado: Grupo_op.Left=341, Grupo_op.Top=-1 (Inserir/Consultar/Alterar/Excluir/procurar)
        loc_oPg1.AddObject("cnt_4c_Botoes", "Container")
        WITH loc_oPg1.cnt_4c_Botoes
            .Top         = 29
            .Left        = 542
            .Width       = 390
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Incluir (legado: Inserir, Left=5)
        loc_oPg1.cnt_4c_Botoes.AddObject("cmd_4c_Incluir", "CommandButton")
        WITH loc_oPg1.cnt_4c_Botoes.cmd_4c_Incluir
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
        BINDEVENT(loc_oPg1.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")

        *-- Botao Visualizar (legado: Consultar, Left=80)
        loc_oPg1.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
        WITH loc_oPg1.cnt_4c_Botoes.cmd_4c_Visualizar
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
        BINDEVENT(loc_oPg1.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")

        *-- Botao Alterar (legado: Alterar, Left=155)
        loc_oPg1.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
        WITH loc_oPg1.cnt_4c_Botoes.cmd_4c_Alterar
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
        BINDEVENT(loc_oPg1.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")

        *-- Botao Excluir (legado: Excluir, Left=230)
        loc_oPg1.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
        WITH loc_oPg1.cnt_4c_Botoes.cmd_4c_Excluir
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
        BINDEVENT(loc_oPg1.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")

        *-- Botao Buscar (legado: procurar, Left=305)
        loc_oPg1.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
        WITH loc_oPg1.cnt_4c_Botoes.cmd_4c_Buscar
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
        BINDEVENT(loc_oPg1.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")

        *-- Container Saida - PADRAO CANONICO (prevalece sobre legado, CLAUDE.md regra #10)
        *-- Legado: Grupo_Saida.SAIR, Left=5 (dentro do grupo). Canonico: Left=917, Top=29, Width=90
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

        *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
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

        *-- Grid de listagem (legado: Grade.Top=119, Left=29; colunas via pColuna no Init)
        *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
        loc_oPg1.AddObject("grd_4c_Lista", "Grid")
        *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
        loc_oPg1.grd_4c_Lista.ColumnCount = 6
        WITH loc_oPg1.grd_4c_Lista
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
        BINDEVENT(loc_oPg1.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")

        THIS.TornarControlesVisiveis(loc_oPg1)
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - Carrega dados no grid da Page1
    * Legado: pColuna('grupos','','','Grupo',80,.t.) / ('contas',...,'Conta',80,.t.) /
    *   ('GruFins',...,'Grupo Fin',80) / ('cmoeDs',...,'Moe',30) /
    *   ('Coefs',...,'Coef.',70) / ('CoefretRs',...,'Coef.Retrab.',70)
    * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
    *--------------------------------------------------------------------------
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

                    *-- RecordSource ANTES de ControlSource (FORA do WITH, Problema 36)
                    loc_oGrid.ColumnCount  = 6
                    loc_oGrid.RecordSource = "cursor_4c_Dados"

                    *-- ControlSource APOS RecordSource (auto-bind seria sobrescrito, Problema 48)
                    loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.grupos"
                    loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.contas"
                    loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.grufins"
                    loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.cmoeds"
                    loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.coefs"
                    loc_oGrid.Column6.ControlSource = "cursor_4c_Dados.coefretrs"

                    loc_oGrid.Column1.Width = 80
                    loc_oGrid.Column2.Width = 80
                    loc_oGrid.Column3.Width = 80
                    loc_oGrid.Column4.Width = 30
                    loc_oGrid.Column5.Width = 70
                    loc_oGrid.Column6.Width = 70

                    *-- Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
                    loc_oGrid.Column1.Header1.Caption = "Grupo"
                    loc_oGrid.Column2.Header1.Caption = "Conta"
                    loc_oGrid.Column3.Header1.Caption = "Grupo Fin"
                    loc_oGrid.Column4.Header1.Caption = "Moe"
                    loc_oGrid.Column5.Header1.Caption = "Coef."
                    loc_oGrid.Column6.Header1.Caption = "Coef.Retrab."

                    THIS.FormatarGridLista(loc_oGrid)
                    loc_lResultado = .T.
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigIdIsp.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
    * Ao voltar para Page1, recarrega a lista
    *--------------------------------------------------------------------------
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
                "FormSigIdIsp.AlternarPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        TRY
            WITH par_oGrid
                .FontName = "Tahoma"
                .FontSize = 8
            ENDWITH
        CATCH TO loException
            MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
                "FormSigIdIsp.FormatarGridLista")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Abre Page2 para incluir novo registro
    * Legado: Grupo_op.Click Case Inlist(pcEscolha,'INSERIR','PROCURAR','ALTERAR')
    *   -> foco em Get_Grupos; no migrado equivale a abrir a ficha em branco
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        THIS.this_oBusinessObject.NovoRegistro()
        THIS.LimparCampos()
        THIS.this_cModoAtual = "INCLUIR"
        THIS.HabilitarCampos(.T.)
        THIS.AtualizarEstadoDescricoes()
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)
    ENDPROC

    *===========================================================================
    * BtnVisualizarClick - Abre Page2 em modo somente leitura com o registro
    * selecionado na grade (cidchaves = PK, coluna oculta do cursor_4c_Dados)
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
                THIS.AtualizarEstadoDescricoes()
                THIS.AjustarBotoesPorModo()
                THIS.AlternarPagina(2)
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnAlterarClick - Abre Page2 para alterar o registro selecionado na grade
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
                THIS.AtualizarEstadoDescricoes()
                THIS.AjustarBotoesPorModo()
                THIS.AlternarPagina(2)
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnExcluirClick - Exclui o registro selecionado na grade, com confirmacao
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cChave, loc_cGrupo, loc_cConta
        loc_cChave = ""
        loc_cGrupo = ""
        loc_cConta = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
            loc_cGrupo = ALLTRIM(cursor_4c_Dados.grupos)
            loc_cConta = ALLTRIM(cursor_4c_Dados.contas)
        ENDIF

        IF EMPTY(loc_cChave)
            MsgAviso("Selecione um registro para excluir.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do " + CHR(237) + ;
                        "ndice Grupo [" + loc_cGrupo + "] / Conta [" + loc_cConta + "]?", ;
                        "Confirmar Exclus" + CHR(227) + "o")
                    IF THIS.this_oBusinessObject.Excluir()
                        MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
                        THIS.CarregarLista()
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * Percorre Pages (PageFrame) e Controls (Container) recursivamente
    *--------------------------------------------------------------------------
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

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - Page2: cabecalho + campos principais (parte 1) +
    *   container de botoes de acao (vazio)
    * Fase 5/8: bloco "Processo: Grupo/Conta" + bloco "Moeda" (txt_4c_Grupo,
    *   txt_4c_Desc_Gru, txt_4c_Contas, txt_4c_Desc_Con, txt_4c_Cmoeds,
    *   txt_4c_Desc_Moe). Fases 6-8/8 completam os campos restantes
    *   (Coeficiente, Coef.Retrabalho, Grupo Financeiro), lookups e o
    *   container cnt_4c_BotoesAcao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPg2, loc_oCab
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        *-- Container cabecalho cinza (Top legado = 2; compensacao +29 = 31)
        loc_oPg2.AddObject("cnt_4c_Cabecalho", "Container")
        loc_oCab = loc_oPg2.cnt_4c_Cabecalho
        WITH loc_oCab
            .Top         = 31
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

        *-- ===================================================================
        *-- CAMPOS DA FICHA (Fase 5/8 - parte 1; Fase 6/8 - parte 2)
        *-- Bloco "Processo : Grupo / Conta" + "Moeda" + "Coeficiente" +
        *-- "Coef. Retrabalho" + "Grupo Financeiro"
        *-- Posicoes = dump do SCX (SIGIDISP.Pagina.Dados) + 29 de compensacao
        *-- do PageFrame.Top=-29. TabIndex transcritos do dump.
        *-- Os campos Get_Desc_* NAO sao readonly no legado: cada um tem Valid
        *-- proprio que faz o lookup RECIPROCO (digita a descricao, resolve o
        *-- codigo). O legado controla o acesso a eles pelo When (so com o
        *-- campo de codigo VAZIO) - reproduzido em AtualizarEstadoDescricoes().
        *-- ===================================================================

        *-- Label1 "Processo : Grupo / Conta" -> lbl_4c_Label1 (original Top=136,Left=217,W=141,H=15)
        loc_oPg2.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPg2.lbl_4c_Label1
            .Top       = 165
            .Left      = 217
            .Width     = 141
            .Height    = 15
            .Caption   = "Processo : Grupo / Conta"
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .TabIndex  = 12
            .Visible   = .T.
        ENDWITH

        *-- Get_Grupos -> txt_4c_Grupo (original Top=152,Left=219,W=80)
        loc_oPg2.AddObject("txt_4c_Grupo", "TextBox")
        WITH loc_oPg2.txt_4c_Grupo
            .Top           = 181
            .Left          = 219
            .Width         = 80
            .Height        = 23
            .Value         = ""
            .MaxLength     = 10
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .SpecialEffect = 1
            .TabIndex      = 1
            .Visible       = .T.
        ENDWITH

        *-- Get_Desc_Gru -> txt_4c_Desc_Gru (original Top=152,Left=301,W=150)
        *-- Lookup reciproco de grupo (SigCdGcr.descrs char(40))
        loc_oPg2.AddObject("txt_4c_Desc_Gru", "TextBox")
        WITH loc_oPg2.txt_4c_Desc_Gru
            .Top           = 181
            .Left          = 301
            .Width         = 150
            .Height        = 23
            .Value         = ""
            .MaxLength     = 40
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .SpecialEffect = 1
            .TabIndex      = 2
            .Visible       = .T.
        ENDWITH

        *-- Get_Contas -> txt_4c_Contas (original Top=178,Left=219,W=80)
        loc_oPg2.AddObject("txt_4c_Contas", "TextBox")
        WITH loc_oPg2.txt_4c_Contas
            .Top           = 207
            .Left          = 219
            .Width         = 80
            .Height        = 23
            .Value         = ""
            .MaxLength     = 10
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .SpecialEffect = 1
            .TabIndex      = 3
            .Visible       = .T.
        ENDWITH

        *-- Get_Desc_Con -> txt_4c_Desc_Con (original Top=178,Left=301,W=252)
        *-- Lookup reciproco de conta (SigCdCli.rclis char(50))
        loc_oPg2.AddObject("txt_4c_Desc_Con", "TextBox")
        WITH loc_oPg2.txt_4c_Desc_Con
            .Top           = 207
            .Left          = 301
            .Width         = 252
            .Height        = 23
            .Value         = ""
            .MaxLength     = 50
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .SpecialEffect = 1
            .TabIndex      = 4
            .Visible       = .T.
        ENDWITH

        *-- Say4 "Moeda : " -> lbl_4c_Label4 (classe say pura, sem Width/Alignment no
        *-- dump original -> regra #23: Alignment=0, Width calculada p/ caber o texto)
        loc_oPg2.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPg2.lbl_4c_Label4
            .Top       = 246
            .Left      = 170
            .Width     = 45
            .Height    = 15
            .Caption   = "Moeda : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .TabIndex  = 13
            .Visible   = .T.
        ENDWITH

        *-- Get_Cmoeds -> txt_4c_Cmoeds (original Top=214,Left=217,W=31)
        loc_oPg2.AddObject("txt_4c_Cmoeds", "TextBox")
        WITH loc_oPg2.txt_4c_Cmoeds
            .Top           = 243
            .Left          = 217
            .Width         = 31
            .Height        = 23
            .Value         = ""
            .MaxLength     = 3
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .SpecialEffect = 1
            .TabIndex      = 5
            .Visible       = .T.
        ENDWITH

        *-- Get_Desc_Moe -> txt_4c_Desc_Moe (original Top=214,Left=251,W=115)
        *-- Lookup reciproco de moeda (SigCdMoe.dmoes char(15))
        loc_oPg2.AddObject("txt_4c_Desc_Moe", "TextBox")
        WITH loc_oPg2.txt_4c_Desc_Moe
            .Top           = 243
            .Left          = 251
            .Width         = 115
            .Height        = 23
            .Value         = ""
            .MaxLength     = 15
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .SpecialEffect = 1
            .TabIndex      = 6
            .Visible       = .T.
        ENDWITH

        *-- Say5 "Coeficiente : " -> lbl_4c_Label5 (classe say pura: o dump declara
        *-- so Caption/Left/Top/Height -> regra #23: Alignment=0 e Width que caiba
        *-- o texto sem invadir o campo em Left=217)
        loc_oPg2.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPg2.lbl_4c_Label5
            .Top       = 273
            .Left      = 148
            .Width     = 66
            .Height    = 15
            .Caption   = "Coeficiente : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .TabIndex  = 14
            .Visible   = .T.
        ENDWITH

        *-- Get_Coefs -> txt_4c_Coefs (original Top=242,Left=217,W=70,H=23)
        *-- Numerico: coefs numeric(7,4). Format/InputMask/Alignment do dump.
        loc_oPg2.AddObject("txt_4c_Coefs", "TextBox")
        WITH loc_oPg2.txt_4c_Coefs
            .Top           = 271
            .Left          = 217
            .Width         = 70
            .Height        = 23
            .Value         = 0
            .Format        = "RK"
            .InputMask     = "999.9999"
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .SpecialEffect = 1
            .TabIndex      = 7
            .Visible       = .T.
        ENDWITH

        *-- Say2 "Coef. Retrabalho : " -> lbl_4c_Label2 (original Top=271,Left=119,H=15)
        loc_oPg2.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPg2.lbl_4c_Label2
            .Top       = 300
            .Left      = 119
            .Width     = 96
            .Height    = 15
            .Caption   = "Coef. Retrabalho : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .TabIndex  = 15
            .Visible   = .T.
        ENDWITH

        *-- Get_CoefR -> txt_4c_CoefR (original Top=268,Left=217,W=70,H=23)
        *-- Numerico: coefretrs numeric(7,4)
        loc_oPg2.AddObject("txt_4c_CoefR", "TextBox")
        WITH loc_oPg2.txt_4c_CoefR
            .Top           = 297
            .Left          = 217
            .Width         = 70
            .Height        = 23
            .Value         = 0
            .Format        = "RK"
            .InputMask     = "999.9999"
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .SpecialEffect = 1
            .TabIndex      = 8
            .Visible       = .T.
        ENDWITH

        *-- Say8 "Grupo Financeiro : " -> lbl_4c_Label8 (original Top=296,Left=121,H=15)
        loc_oPg2.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oPg2.lbl_4c_Label8
            .Top       = 325
            .Left      = 121
            .Width     = 94
            .Height    = 15
            .Caption   = "Grupo Financeiro : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .TabIndex  = 16
            .Visible   = .T.
        ENDWITH

        *-- Get_Grufins -> txt_4c_Grufins (original Top=293,Left=217,W=80)
        loc_oPg2.AddObject("txt_4c_Grufins", "TextBox")
        WITH loc_oPg2.txt_4c_Grufins
            .Top           = 322
            .Left          = 217
            .Width         = 80
            .Height        = 23
            .Value         = ""
            .MaxLength     = 10
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .SpecialEffect = 1
            .TabIndex      = 9
            .Visible       = .T.
        ENDWITH

        *-- Get_Desc_GruFin -> txt_4c_Desc_GruFin (original Top=293,Left=299,W=150)
        *-- Lookup reciproco de grupo financeiro (SigCdGcr.descrs char(40))
        loc_oPg2.AddObject("txt_4c_Desc_GruFin", "TextBox")
        WITH loc_oPg2.txt_4c_Desc_GruFin
            .Top           = 322
            .Left          = 299
            .Width         = 150
            .Height        = 23
            .Value         = ""
            .MaxLength     = 40
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .SpecialEffect = 1
            .TabIndex      = 10
            .Visible       = .T.
        ENDWITH

        *-- Container de botoes Confirmar/Cancelar (canonico: Top=33, Left=842, Width=160, Height=85)
        *-- Legado: Grupo_Salva.Salva.Left=5 / Cancelar.Left=80, ambos Top=5, TabIndex=11
        loc_oPg2.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPg2.cnt_4c_BotoesAcao
            .Top         = 33
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .TabIndex    = 11
            .Visible     = .T.
        ENDWITH

        *-- Botao Confirmar (legado: Grupo_Salva.Salva)
        loc_oPg2.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar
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
        BINDEVENT(loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")

        *-- Botao Cancelar (legado: Grupo_Salva.Cancelar)
        loc_oPg2.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
        WITH loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Cancelar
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
        BINDEVENT(loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")

        *-- ===================================================================
        *-- BINDEVENTs de lookup / validacao (Fase 6/8)
        *-- O legado valida no Valid de cada campo, ou seja ao SAIR dele -> o
        *-- handler do picker vai em "LostFocus" (regra #47). Em "KeyPress" o
        *-- dialogo subiria a CADA tecla e o usuario nao conseguiria terminar
        *-- de digitar o codigo. O KeyPress existe so como atalho (F4), e por
        *-- isso TESTA par_nKeyCode.
        *-- ===================================================================
        BINDEVENT(loc_oPg2.txt_4c_Grupo,        "LostFocus", THIS, "ValidarGrupo")
        BINDEVENT(loc_oPg2.txt_4c_Grupo,        "KeyPress",  THIS, "GrupoKeyPress")
        BINDEVENT(loc_oPg2.txt_4c_Desc_Gru,     "LostFocus", THIS, "ValidarDescGrupo")
        BINDEVENT(loc_oPg2.txt_4c_Desc_Gru,     "KeyPress",  THIS, "DescGrupoKeyPress")

        BINDEVENT(loc_oPg2.txt_4c_Contas,       "LostFocus", THIS, "ValidarConta")
        BINDEVENT(loc_oPg2.txt_4c_Contas,       "KeyPress",  THIS, "ContaKeyPress")
        BINDEVENT(loc_oPg2.txt_4c_Desc_Con,     "LostFocus", THIS, "ValidarDescConta")
        BINDEVENT(loc_oPg2.txt_4c_Desc_Con,     "KeyPress",  THIS, "DescContaKeyPress")

        BINDEVENT(loc_oPg2.txt_4c_Cmoeds,       "LostFocus", THIS, "ValidarMoeda")
        BINDEVENT(loc_oPg2.txt_4c_Cmoeds,       "KeyPress",  THIS, "MoedaKeyPress")
        BINDEVENT(loc_oPg2.txt_4c_Desc_Moe,     "LostFocus", THIS, "ValidarDescMoeda")
        BINDEVENT(loc_oPg2.txt_4c_Desc_Moe,     "KeyPress",  THIS, "DescMoedaKeyPress")

        BINDEVENT(loc_oPg2.txt_4c_Grufins,      "LostFocus", THIS, "ValidarGrupoFinanceiro")
        BINDEVENT(loc_oPg2.txt_4c_Grufins,      "KeyPress",  THIS, "GrupoFinanceiroKeyPress")
        BINDEVENT(loc_oPg2.txt_4c_Desc_GruFin,  "LostFocus", THIS, "ValidarDescGrupoFinanceiro")
        BINDEVENT(loc_oPg2.txt_4c_Desc_GruFin,  "KeyPress",  THIS, "DescGrupoFinanceiroKeyPress")

        *-- OBRIGATORIO: AddObject cria os controles com Visible = .F.
        THIS.TornarControlesVisiveis(loc_oPg2)

        *-- Estado inicial dos campos de descricao (equivalente ao When do legado)
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarEstadoDescricoes - Equivalente em runtime ao When dos campos
    * Get_Desc_* do legado: a descricao so aceita digitacao (lookup reciproco)
    * enquanto o campo de CODIGO correspondente esta VAZIO, e so nos modos de
    * edicao.
    *   Get_Desc_Gru.When    = IsEmpty(get_grupos)  AND INSERIR/ALTERAR/PROCURAR
    *   Get_Desc_Con.When    = IsEmpty(get_contas)  AND INSERIR/ALTERAR/PROCURAR
    *   Get_Desc_GruFin.When = IsEmpty(get_gruFins) AND INSERIR/ALTERAR/PROCURAR
    *   Get_Desc_Moe.When    = IsEmpty(get_CMoeds)  AND INSERIR/ALTERAR  (sem PROCURAR)
    * PUBLIC: chamado pelos handlers de lookup e pelos metodos de modo.
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarEstadoDescricoes()
        LOCAL loc_oPg2, loc_lEditavel, loc_lEditavelMoeda

        TRY
            loc_oPg2 = THIS.pgf_4c_Paginas.Page2

            loc_lEditavel      = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "BUSCAR")
            loc_lEditavelMoeda = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")

            loc_oPg2.txt_4c_Desc_Gru.Enabled = loc_lEditavel AND ;
                EMPTY(ALLTRIM(loc_oPg2.txt_4c_Grupo.Value))

            loc_oPg2.txt_4c_Desc_Con.Enabled = loc_lEditavel AND ;
                EMPTY(ALLTRIM(loc_oPg2.txt_4c_Contas.Value))

            loc_oPg2.txt_4c_Desc_GruFin.Enabled = loc_lEditavel AND ;
                EMPTY(ALLTRIM(loc_oPg2.txt_4c_Grufins.Value))

            loc_oPg2.txt_4c_Desc_Moe.Enabled = loc_lEditavelMoeda AND ;
                EMPTY(ALLTRIM(loc_oPg2.txt_4c_Cmoeds.Value))
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsp.AtualizarEstadoDescricoes")
        ENDTRY
    ENDPROC

    *==========================================================================
    * LOOKUP: GRUPO (Processo) - SigCdGcr (Codigos / Descrs)
    * Legado: Get_Grupos.Valid    -> fAcessoContab(Usuar,'C',valor,This,Get_Desc_Gru)
    *         Get_Desc_Gru.Valid  -> fAcessoContab(Usuar,'D',valor,Get_Grupos,This)
    * fAcessoContab (utils\functions.prg) faz o SEEK, abre o browse quando nao
    * acha exato e grava .Value nos DOIS textbox recebidos - o legado NAO
    * confere o retorno nesta familia.
    * PUBLIC: BINDEVENT exige metodo publico (regra #3).
    *==========================================================================
    PROCEDURE ValidarGrupo()
        *-- Wrapper fino: a flag eh liberada AQUI, entao RETURN antecipado
        *-- dentro do Exec nao deixa o lookup travado (regra #47)
        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        THIS.this_lEmLookup = .T.
        THIS.ValidarGrupoExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarGrupoExec()
        LOCAL loc_oPg2, loc_cGrupo
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cGrupo = ALLTRIM(loc_oPg2.txt_4c_Grupo.Value)

        TRY
            IF EMPTY(loc_cGrupo)
                *-- Legado: codigo vazio limpa SO a descricao
                loc_oPg2.txt_4c_Desc_Gru.Value = ""
            ELSE
                fAcessoContab(Usuar, "C", loc_cGrupo, ;
                    loc_oPg2.txt_4c_Grupo, loc_oPg2.txt_4c_Desc_Gru)
            ENDIF

            THIS.AtualizarEstadoDescricoes()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsp.ValidarGrupoExec")
        ENDTRY
    ENDPROC

    PROCEDURE GrupoKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        *-- F4 = -3 no VFP9 (medido; NAO 28 nem 115). Sem testar a tecla o
        *-- picker abriria a cada caractere digitado (regra #47).
        IF par_nKeyCode = -3
            THIS.ValidarGrupo()
        ENDIF
    ENDPROC

    PROCEDURE ValidarDescGrupo()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        THIS.this_lEmLookup = .T.
        THIS.ValidarDescGrupoExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarDescGrupoExec()
        LOCAL loc_oPg2, loc_cDescricao
        loc_oPg2       = THIS.pgf_4c_Paginas.Page2
        loc_cDescricao = ALLTRIM(loc_oPg2.txt_4c_Desc_Gru.Value)

        TRY
            IF EMPTY(loc_cDescricao)
                *-- Legado: descricao vazia limpa o codigo
                loc_oPg2.txt_4c_Grupo.Value = ""
            ELSE
                fAcessoContab(Usuar, "D", loc_cDescricao, ;
                    loc_oPg2.txt_4c_Grupo, loc_oPg2.txt_4c_Desc_Gru)
            ENDIF

            THIS.AtualizarEstadoDescricoes()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsp.ValidarDescGrupoExec")
        ENDTRY
    ENDPROC

    PROCEDURE DescGrupoKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.ValidarDescGrupo()
        ENDIF
    ENDPROC

    *==========================================================================
    * LOOKUP: CONTA (Processo) - SigCdCli (iclis / rclis), pelo Grupo
    * Legado: Get_Contas.Valid   -> fAcessoContas(Usuar,grupo,'C',valor,This,Get_Desc_Con)
    *         Get_Desc_Con.Valid -> fAcessoContas(Usuar,grupo,'D',valor,Get_Contas,This)
    * fAcessoContas DEVOLVE .F. em acesso negado - o legado avisa
    * "Acesso Negado !!" e limpa os DOIS campos. Transcricao literal.
    *==========================================================================
    PROCEDURE ValidarConta()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        THIS.this_lEmLookup = .T.
        THIS.ValidarContaExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarContaExec()
        LOCAL loc_oPg2, loc_cConta, loc_cGrupo
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cConta = ALLTRIM(loc_oPg2.txt_4c_Contas.Value)
        loc_cGrupo = ALLTRIM(loc_oPg2.txt_4c_Grupo.Value)

        TRY
            IF EMPTY(loc_cConta)
                loc_oPg2.txt_4c_Desc_Con.Value = ""
            ELSE
                IF !fAcessoContas(Usuar, loc_cGrupo, "C", loc_cConta, ;
                        loc_oPg2.txt_4c_Contas, loc_oPg2.txt_4c_Desc_Con)
                    MsgAviso("Acesso Negado !!", "")
                    loc_oPg2.txt_4c_Contas.Value   = ""
                    loc_oPg2.txt_4c_Desc_Con.Value = ""
                ENDIF
                loc_oPg2.txt_4c_Contas.Refresh
                loc_oPg2.txt_4c_Desc_Con.Refresh
            ENDIF

            THIS.AtualizarEstadoDescricoes()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsp.ValidarContaExec")
        ENDTRY
    ENDPROC

    PROCEDURE ContaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.ValidarConta()
        ENDIF
    ENDPROC

    PROCEDURE ValidarDescConta()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        THIS.this_lEmLookup = .T.
        THIS.ValidarDescContaExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarDescContaExec()
        LOCAL loc_oPg2, loc_cDescricao, loc_cGrupo
        loc_oPg2       = THIS.pgf_4c_Paginas.Page2
        loc_cDescricao = ALLTRIM(loc_oPg2.txt_4c_Desc_Con.Value)
        loc_cGrupo     = ALLTRIM(loc_oPg2.txt_4c_Grupo.Value)

        TRY
            IF EMPTY(loc_cDescricao)
                loc_oPg2.txt_4c_Contas.Value = ""
            ELSE
                IF !fAcessoContas(Usuar, loc_cGrupo, "D", loc_cDescricao, ;
                        loc_oPg2.txt_4c_Contas, loc_oPg2.txt_4c_Desc_Con)
                    MsgAviso("Acesso Negado !!", "")
                    loc_oPg2.txt_4c_Contas.Value   = ""
                    loc_oPg2.txt_4c_Desc_Con.Value = ""
                ENDIF
                loc_oPg2.txt_4c_Desc_Con.Refresh
                loc_oPg2.txt_4c_Contas.Refresh
            ENDIF

            THIS.AtualizarEstadoDescricoes()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsp.ValidarDescContaExec")
        ENDTRY
    ENDPROC

    PROCEDURE DescContaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.ValidarDescConta()
        ENDIF
    ENDPROC

    *==========================================================================
    * LOOKUP: MOEDA - SigCdMoe (cmoes / dmoes)
    * Legado: Get_Cmoeds.Valid   -> fwBuscaExt(..., 'SigCdMoe', ..., 'CMOES', ...)
    *         Get_Desc_Moe.Valid -> fwBuscaExt(..., 'SigCdMoe', ..., 'DMOES', ...)
    * No novo sistema o picker unificado eh FormBuscaAuxiliar. O 1o argumento
    * do Init eh o HANDLE da conexao (regra #36), e o Show() so eh chamado
    * quando o match exato NAO resolveu (regra #37).
    *==========================================================================
    PROCEDURE ValidarMoeda()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        THIS.this_lEmLookup = .T.
        THIS.ValidarMoedaExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarMoedaExec()
        LOCAL loc_oPg2, loc_cValor
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg2.txt_4c_Cmoeds.Value)

        IF EMPTY(loc_cValor)
            loc_oPg2.txt_4c_Desc_Moe.Value = ""
            THIS.AtualizarEstadoDescricoes()
        ELSE
            THIS.AbrirBuscaMoeda("cmoes", loc_cValor)
        ENDIF
    ENDPROC

    PROCEDURE MoedaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.ValidarMoeda()
        ENDIF
    ENDPROC

    PROCEDURE ValidarDescMoeda()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        THIS.this_lEmLookup = .T.
        THIS.ValidarDescMoedaExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarDescMoedaExec()
        LOCAL loc_oPg2, loc_cValor
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cValor = ALLTRIM(loc_oPg2.txt_4c_Desc_Moe.Value)

        IF EMPTY(loc_cValor)
            loc_oPg2.txt_4c_Cmoeds.Value = ""
            THIS.AtualizarEstadoDescricoes()
        ELSE
            THIS.AbrirBuscaMoeda("dmoes", loc_cValor)
        ENDIF
    ENDPROC

    PROCEDURE DescMoedaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.ValidarDescMoeda()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaMoeda - Funil dos dois sentidos do lookup de moeda
    * par_cCampo = "cmoes" (digitou o codigo) ou "dmoes" (digitou a descricao)
    * Legado: ESC (Lastkey()=27) limpa os dois campos; selecionando, grava
    * codigo E descricao.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaMoeda(par_cCampo, par_cValor)
        LOCAL loc_oBusca, loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdMoe", "cursor_4c_BuscaMoe", par_cCampo, par_cValor, ;
                "Sele" + CHR(231) + CHR(227) + "o de Moeda")

            IF VARTYPE(loc_oBusca) = "O"
                *-- Show SO quando o Init nao resolveu o match exato (regra #37)
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("cmoes", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("dmoes", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaMoe")
                    SELECT cursor_4c_BuscaMoe
                    loc_oPg2.txt_4c_Cmoeds.Value   = ALLTRIM(cursor_4c_BuscaMoe.cmoes)
                    loc_oPg2.txt_4c_Desc_Moe.Value = ALLTRIM(cursor_4c_BuscaMoe.dmoes)
                ELSE
                    *-- Legado (Lastkey()=27): desistindo da selecao, limpa o par
                    loc_oPg2.txt_4c_Cmoeds.Value   = ""
                    loc_oPg2.txt_4c_Desc_Moe.Value = ""
                ENDIF

                IF USED("cursor_4c_BuscaMoe")
                    USE IN cursor_4c_BuscaMoe
                ENDIF

                loc_oBusca.Release()
            ENDIF

            loc_oPg2.txt_4c_Cmoeds.Refresh
            loc_oPg2.txt_4c_Desc_Moe.Refresh
            THIS.AtualizarEstadoDescricoes()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsp.AbrirBuscaMoeda")

            IF USED("cursor_4c_BuscaMoe")
                USE IN cursor_4c_BuscaMoe
            ENDIF
        ENDTRY
    ENDPROC

    *==========================================================================
    * LOOKUP: GRUPO FINANCEIRO - SigCdGcr (Codigos / Descrs)
    * Legado: Get_Grufins.Valid      -> fAcessoContab(Usuar,'C',valor,This,Get_Desc_GruFin)
    *         Get_Desc_GruFin.Valid  -> fAcessoContab(Usuar,'D',valor,Get_Grufins,This)
    * Mesma funcao do lookup de Grupo, outro par de campos.
    *==========================================================================
    PROCEDURE ValidarGrupoFinanceiro()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        THIS.this_lEmLookup = .T.
        THIS.ValidarGrupoFinanceiroExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarGrupoFinanceiroExec()
        LOCAL loc_oPg2, loc_cGrupo
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cGrupo = ALLTRIM(loc_oPg2.txt_4c_Grufins.Value)

        TRY
            IF EMPTY(loc_cGrupo)
                loc_oPg2.txt_4c_Desc_GruFin.Value = ""
            ELSE
                fAcessoContab(Usuar, "C", loc_cGrupo, ;
                    loc_oPg2.txt_4c_Grufins, loc_oPg2.txt_4c_Desc_GruFin)
            ENDIF

            THIS.AtualizarEstadoDescricoes()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsp.ValidarGrupoFinanceiroExec")
        ENDTRY
    ENDPROC

    PROCEDURE GrupoFinanceiroKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.ValidarGrupoFinanceiro()
        ENDIF
    ENDPROC

    PROCEDURE ValidarDescGrupoFinanceiro()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        THIS.this_lEmLookup = .T.
        THIS.ValidarDescGrupoFinanceiroExec()
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarDescGrupoFinanceiroExec()
        LOCAL loc_oPg2, loc_cDescricao
        loc_oPg2       = THIS.pgf_4c_Paginas.Page2
        loc_cDescricao = ALLTRIM(loc_oPg2.txt_4c_Desc_GruFin.Value)

        TRY
            IF EMPTY(loc_cDescricao)
                loc_oPg2.txt_4c_Grufins.Value = ""
            ELSE
                fAcessoContab(Usuar, "D", loc_cDescricao, ;
                    loc_oPg2.txt_4c_Grufins, loc_oPg2.txt_4c_Desc_GruFin)
            ENDIF

            THIS.AtualizarEstadoDescricoes()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsp.ValidarDescGrupoFinanceiroExec")
        ENDTRY
    ENDPROC

    PROCEDURE DescGrupoFinanceiroKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.ValidarDescGrupoFinanceiro()
        ENDIF
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere valores dos campos da Page2 para o BO (Confirmar)
    *===========================================================================
    PROCEDURE FormParaBO()
        LOCAL loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        WITH THIS.this_oBusinessObject
            .this_cGrupo                 = ALLTRIM(loc_oPg2.txt_4c_Grupo.Value)
            .this_cConta                 = ALLTRIM(loc_oPg2.txt_4c_Contas.Value)
            .this_cGrupoFinanceiro       = ALLTRIM(loc_oPg2.txt_4c_Grufins.Value)
            .this_cMoeda                 = ALLTRIM(loc_oPg2.txt_4c_Cmoeds.Value)
            .this_nCoeficiente           = loc_oPg2.txt_4c_Coefs.Value
            .this_nCoeficienteRetrabalho = loc_oPg2.txt_4c_CoefR.Value
        ENDWITH
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere valores do BO para os campos da Page2 (Alterar/
    * Visualizar) e recarrega as descricoes reciprocas (equivalente ao
    * "iniciadesc" do legado)
    *===========================================================================
    PROCEDURE BOParaForm()
        LOCAL loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        WITH THIS.this_oBusinessObject
            loc_oPg2.txt_4c_Grupo.Value   = .this_cGrupo
            loc_oPg2.txt_4c_Contas.Value  = .this_cConta
            loc_oPg2.txt_4c_Grufins.Value = .this_cGrupoFinanceiro
            loc_oPg2.txt_4c_Cmoeds.Value  = .this_cMoeda
            loc_oPg2.txt_4c_Coefs.Value   = .this_nCoeficiente
            loc_oPg2.txt_4c_CoefR.Value   = .this_nCoeficienteRetrabalho
        ENDWITH

        THIS.CarregarDescricoes()
    ENDPROC

    *---------------------------------------------------------------------------
    * CarregarDescricoes - Equivalente ao "iniciadesc" do legado: resolve a
    * descricao de Grupo/Grupo Financeiro (SigCdGcr.Codigos/Descrs), Conta
    * (SigCdCli.Iclis/Rclis) e Moeda (SigCdMoe.CMoes/DMoes) a partir dos
    * codigos atualmente nos campos. Chamado por BOParaForm().
    *---------------------------------------------------------------------------
    PROCEDURE CarregarDescricoes()
        LOCAL loc_oPg2, loc_cSQL, loc_nResultado

        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        TRY
            *-- Grupo (SigCdGcr.Codigos/Descrs)
            IF EMPTY(ALLTRIM(loc_oPg2.txt_4c_Grupo.Value))
                loc_oPg2.txt_4c_Desc_Gru.Value = ""
            ELSE
                loc_cSQL = "SELECT descrs FROM SigCdGcr WHERE codigos = " + ;
                    EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Grupo.Value))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Desc")
                IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Desc") > 0
                    loc_oPg2.txt_4c_Desc_Gru.Value = ALLTRIM(cursor_4c_Desc.descrs)
                ELSE
                    loc_oPg2.txt_4c_Desc_Gru.Value = ""
                ENDIF
                IF USED("cursor_4c_Desc")
                    USE IN cursor_4c_Desc
                ENDIF
            ENDIF

            *-- Grupo Financeiro (SigCdGcr.Codigos/Descrs)
            IF EMPTY(ALLTRIM(loc_oPg2.txt_4c_Grufins.Value))
                loc_oPg2.txt_4c_Desc_GruFin.Value = ""
            ELSE
                loc_cSQL = "SELECT descrs FROM SigCdGcr WHERE codigos = " + ;
                    EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Grufins.Value))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Desc")
                IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Desc") > 0
                    loc_oPg2.txt_4c_Desc_GruFin.Value = ALLTRIM(cursor_4c_Desc.descrs)
                ELSE
                    loc_oPg2.txt_4c_Desc_GruFin.Value = ""
                ENDIF
                IF USED("cursor_4c_Desc")
                    USE IN cursor_4c_Desc
                ENDIF
            ENDIF

            *-- Conta (SigCdCli.Iclis/Rclis)
            IF EMPTY(ALLTRIM(loc_oPg2.txt_4c_Contas.Value))
                loc_oPg2.txt_4c_Desc_Con.Value = ""
            ELSE
                loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + ;
                    EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Contas.Value))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Desc")
                IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Desc") > 0
                    loc_oPg2.txt_4c_Desc_Con.Value = ALLTRIM(cursor_4c_Desc.rclis)
                ELSE
                    loc_oPg2.txt_4c_Desc_Con.Value = ""
                ENDIF
                IF USED("cursor_4c_Desc")
                    USE IN cursor_4c_Desc
                ENDIF
            ENDIF

            *-- Moeda (SigCdMoe.CMoes/DMoes)
            IF EMPTY(ALLTRIM(loc_oPg2.txt_4c_Cmoeds.Value))
                loc_oPg2.txt_4c_Desc_Moe.Value = ""
            ELSE
                loc_cSQL = "SELECT dmoes FROM SigCdMoe WHERE cmoes = " + ;
                    EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Cmoeds.Value))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Desc")
                IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Desc") > 0
                    loc_oPg2.txt_4c_Desc_Moe.Value = ALLTRIM(cursor_4c_Desc.dmoes)
                ELSE
                    loc_oPg2.txt_4c_Desc_Moe.Value = ""
                ENDIF
                IF USED("cursor_4c_Desc")
                    USE IN cursor_4c_Desc
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsp.CarregarDescricoes")

            IF USED("cursor_4c_Desc")
                USE IN cursor_4c_Desc
            ENDIF
        ENDTRY
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita os campos editaveis da Page2.
    * Em modo BUSCAR (msv_procurar), so Grupo/Conta sao uteis para a pesquisa -
    * os demais ficam desabilitados (o Confirmar em BUSCAR nao os le).
    * Os campos de descricao (lookup reciproco) tem regra propria, reaplicada
    * por AtualizarEstadoDescricoes().
    *===========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPg2, loc_lBusca
        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_lBusca = (THIS.this_cModoAtual == "BUSCAR")

        WITH loc_oPg2
            .txt_4c_Grupo.Enabled   = par_lHabilitar
            .txt_4c_Contas.Enabled  = par_lHabilitar
            .txt_4c_Cmoeds.Enabled  = par_lHabilitar AND !loc_lBusca
            .txt_4c_Grufins.Enabled = par_lHabilitar AND !loc_lBusca
            .txt_4c_Coefs.Enabled   = par_lHabilitar AND !loc_lBusca
            .txt_4c_CoefR.Enabled   = par_lHabilitar AND !loc_lBusca
        ENDWITH

        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    *===========================================================================
    * LimparCampos - Limpa todos os campos da Page2 (ficha em branco)
    *===========================================================================
    PROCEDURE LimparCampos()
        LOCAL loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        WITH loc_oPg2
            .txt_4c_Grupo.Value       = ""
            .txt_4c_Desc_Gru.Value    = ""
            .txt_4c_Contas.Value      = ""
            .txt_4c_Desc_Con.Value    = ""
            .txt_4c_Cmoeds.Value      = ""
            .txt_4c_Desc_Moe.Value    = ""
            .txt_4c_Coefs.Value       = 0
            .txt_4c_CoefR.Value       = 0
            .txt_4c_Grufins.Value     = ""
            .txt_4c_Desc_GruFin.Value = ""
        ENDWITH
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Confirmar so habilitado em modo de edicao/busca
    * (INCLUIR/ALTERAR/BUSCAR); em VISUALIZAR fica desabilitado (somente
    * leitura). Cancelar sempre habilitado (unico jeito de voltar a Lista).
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
    * BtnBuscarClick - Abre Page2 em modo BUSCAR (busca por exemplo). O
    * legado (Grupo_op.Click, Case 'PROCURAR') leva o foco para Get_Grupos tal
    * como INSERIR/ALTERAR; quem executa a pesquisa eh o Confirmar
    * (msv_procurar), nao este botao.
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        THIS.LimparCampos()
        THIS.this_cModoAtual = "BUSCAR"
        THIS.HabilitarCampos(.T.)
        THIS.AtualizarEstadoDescricoes()
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * BtnSalvarClick (Confirmar) - Despacha para gravacao (INCLUIR/ALTERAR) ou
    * para a pesquisa (BUSCAR), conforme o modo atual.
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        IF THIS.this_cModoAtual == "BUSCAR"
            THIS.ExecutarBusca()
        ELSE
            THIS.ConfirmarGravacao()
        ENDIF
    ENDPROC

    *---------------------------------------------------------------------------
    * ConfirmarGravacao - Grava o registro (INSERT ou UPDATE, decidido pelo
    * BusinessBase). Validacoes (Grupo Financeiro obrigatorio, duplicidade de
    * Grupo+Conta no INCLUIR) estao em SigIdIspBO.ValidarDados() - falha de
    * gravacao nunca eh muda (regra #20), por isso nao ha ELSE aqui.
    *---------------------------------------------------------------------------
    PROCEDURE ConfirmarGravacao()
        THIS.FormParaBO()

        IF THIS.this_oBusinessObject.Salvar()
            MsgInfo("Registro salvo com sucesso!", "Confirmar")
            THIS.AlternarPagina(1)
        ENDIF
    ENDPROC

    *---------------------------------------------------------------------------
    * ExecutarBusca - Equivalente ao "msv_procurar" do legado: monta a chave
    * Grupo+Conta digitada e posiciona o cursor da lista no registro mais
    * proximo (Set Near On + Seek na tag grupos+contas) - NAO filtra a lista,
    * so posiciona.
    *---------------------------------------------------------------------------
    PROCEDURE ExecutarBusca()
        LOCAL loc_oPg2, loc_cChave

        loc_oPg2   = THIS.pgf_4c_Paginas.Page2
        loc_cChave = ALLTRIM(loc_oPg2.txt_4c_Grupo.Value) + ALLTRIM(loc_oPg2.txt_4c_Contas.Value)

        THIS.AlternarPagina(1)

        TRY
            IF !EMPTY(loc_cChave) AND USED("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                LOCATE FOR ALLTRIM(grupos) + ALLTRIM(contas) >= loc_cChave
                IF !FOUND()
                    GO TOP IN cursor_4c_Dados
                ENDIF
                THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsp.ExecutarBusca")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Cancela a edicao/busca e volta para a Lista
    * PUBLIC: BINDEVENT requer metodo publico (regra #3)
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.this_oBusinessObject.CancelarEdicao()
        THIS.AlternarPagina(1)
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera recursos do formulario
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject = .NULL.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsp.Destroy")
        ENDTRY

        DODEFAULT()
    ENDPROC

ENDDEFINE
