*==============================================================================
* FormSigLcNv1.prg - Formulario de Cadastro de Base de Localizacao
* Migrado de: SigLcNv1.SCX (frmcadastro)
*
* FASE 4/8 - Grid e Botoes CRUD (Page1): grd_4c_Lista (2 colunas: Codigo/
* Descricao), 5 botoes CRUD em cnt_4c_Botoes (Incluir/Visualizar/Alterar/
* Excluir/Buscar), cnt_4c_Saida/cmd_4c_Encerrar canonico (CLAUDE.md regra
* #10), CarregarLista() e AlternarPagina().
*
* FASE 5/8 - Campos Principais Page2 (parte 1/2): lbl_4c_Label1/
* txt_4c_Codigo (Say1/getCods do legado - cods char(2), Format="K!").
*
* FASE 6/8 - Campos Restantes Page2 (parte 2/2) e Lookups:
*   - lbl_4c_Label2/txt_4c_Descricao (Say2/getDescs do legado - descs
*     char(20), Format="K!", MaxLength do SCHEMA e nao do Width - regra #19);
*   - cmd_4c_Confirmar/cmd_4c_Cancelar em cnt_4c_BotoesAcao
*     (Grupo_Salva.Salva/Cancelar do legado), ligados por BINDEVENT aos
*     handlers BtnSalvarClick/BtnCancelarClick - o bind vai JUNTO com o
*     handler, nunca adiantado para fase futura;
*   - ExecutarProcurar() (msv_procurar do legado: busca por exemplo, pois
*     getCods tem plprocurar = .T. - o Buscar deste form NAO abre picker);
*   - funis de dados e estado: FormParaBO, BOParaForm, LimparCampos,
*     HabilitarCampos (reproduz o getCods.When do legado), AjustarBotoesPorModo
*     e PosicionarPrimeiroCampo (Do Case de SetFocus do Grupo_op.Click).
*
* LOOKUPS: este form NAO possui nenhum. O dump legado nao tem fwBuscaExt/
* fwBuscaSel/fwBuscaInt, sigacess(), mAddColuna nem Acesso*(); getCods tem
* apenas um When (guarda de modo) e getDescs nao tem metodo algum. Os dois
* campos sao texto livre de SigLcNv1 - nao ha tabela auxiliar a consultar,
* e inventar um picker violaria o PILAR 1 ("NUNCA inventar tabelas de
* lookup que nao existem no original").
*
* FASE 7/8 - Eventos Principais (Page1): BtnIncluirClick/BtnVisualizarClick/
*   BtnAlterarClick/BtnExcluirClick, ligados por BINDEVENT aos botoes
*   cmd_4c_Incluir/Visualizar/Alterar/Excluir em ConfigurarBotoesCrud (bind
*   junto com o handler, mesma regra da Fase 6). A chave lida da grade para
*   CarregarPorCodigo() eh cidchaves (PK tecnica), nao cods (chave de
*   negocio) - cursor_4c_Dados traz cidchaves mesmo sem Column ligada a ela.
*==============================================================================

DEFINE CLASS FormSigLcNv1 AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Cadastro de Base de Localiza" + CHR(231) + CHR(227) + "o"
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
            THIS.this_oBusinessObject = CREATEOBJECT("SigLcNv1BO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SigLcNv1BO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigLcNv1.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Visible   = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                THIS.CarregarLista()

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSigLcNv1:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcNv1.InicializarForm")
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
    * ConfigurarPaginaLista - Configura Page1 completa: cabecalho, Grid
    * (grd_4c_Lista) e os containers de botoes CRUD (cnt_4c_Botoes) e
    * Saida (cnt_4c_Saida).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado)
        *-- Original: Pagina.Lista.cntSombra.Top=1. Com compensacao +29: Top=30 (arredondado p/ 31, padrao do projeto)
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

        *-- Container Botoes CRUD (Grupo_op no legado) - CANONICO (CLAUDE.md regra #10 / layout padrao)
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

        THIS.ConfigurarBotoesCrud(loc_oPagina.cnt_4c_Botoes)

        *-- Container Saida (Grupo_Saida no legado) - PADRAO CANONICO, PREVALECE SOBRE PILAR 1
        *-- (CLAUDE.md regra #10): Left=917, Width=90, Height=85; cmd_4c_Encerrar 75x75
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

        THIS.ConfigurarBotaoEncerrar(loc_oPagina.cnt_4c_Saida)

        *-- Grid de listagem (Grade no legado): colunas conforme Init do SCX
        *-- (pColuna('Cods','','','Codigo',080,.t.) e pColuna('Descs','','','Descricao',150,.t.))
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        loc_oPagina.grd_4c_Lista.ColumnCount = 2

        WITH loc_oPagina.grd_4c_Lista
            .Top               = 117
            .Left              = 26
            .Width             = 890
            .Height            = 498
            .FontName          = "Verdana"
            .FontSize          = 8
            .ForeColor         = RGB(90, 90, 90)
            .BackColor         = RGB(255, 255, 255)
            .GridLineColor     = RGB(238, 238, 238)
            .GridLines         = 3
            .HighlightBackColor = RGB(255, 255, 255)
            .HighlightForeColor = RGB(15, 41, 104)
            .HighlightStyle    = 2
            .DeleteMark        = .F.
            .RecordMark        = .F.
            .RowHeight         = 16
            .ScrollBars        = 2
            .ReadOnly          = .T.
            .Visible           = .T.

            .Column1.Width = 80
            .Column1.Header1.Caption = "C" + CHR(243) + "digo"

            .Column2.Width = 150
            .Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
        ENDWITH

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * ConfigurarBotoesCrud - Cria os 5 botoes CRUD dentro do container
    * cnt_4c_Botoes (Grupo_op no legado). Layout canonico do framework
    * (docs/framework_frmcadastro_layout.md): Left 5/80/155/230/305, 75x75.
    * Click handlers serao vinculados na Fase 7.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesCrud(par_oContainer)
        par_oContainer.AddObject("cmd_4c_Incluir", "CommandButton")
        WITH par_oContainer.cmd_4c_Incluir
            .Top       = 5
            .Left      = 5
            .Width     = 75
            .Height    = 75
            .Caption   = "Incluir"
            .Picture   = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
        ENDWITH
        THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Incluir)
        BINDEVENT(par_oContainer.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")

        par_oContainer.AddObject("cmd_4c_Visualizar", "CommandButton")
        WITH par_oContainer.cmd_4c_Visualizar
            .Top       = 5
            .Left      = 80
            .Width     = 75
            .Height    = 75
            .Caption   = "Visualizar"
            .Picture   = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
        ENDWITH
        THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Visualizar)
        BINDEVENT(par_oContainer.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")

        par_oContainer.AddObject("cmd_4c_Alterar", "CommandButton")
        WITH par_oContainer.cmd_4c_Alterar
            .Top       = 5
            .Left      = 155
            .Width     = 75
            .Height    = 75
            .Caption   = "Alterar"
            .Picture   = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
        ENDWITH
        THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Alterar)
        BINDEVENT(par_oContainer.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")

        par_oContainer.AddObject("cmd_4c_Excluir", "CommandButton")
        WITH par_oContainer.cmd_4c_Excluir
            .Top       = 5
            .Left      = 230
            .Width     = 75
            .Height    = 75
            .Caption   = "Excluir"
            .Picture   = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
        ENDWITH
        THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Excluir)
        BINDEVENT(par_oContainer.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")

        par_oContainer.AddObject("cmd_4c_Buscar", "CommandButton")
        WITH par_oContainer.cmd_4c_Buscar
            .Top       = 5
            .Left      = 305
            .Width     = 75
            .Height    = 75
            .Caption   = "Buscar"
            .Picture   = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
        ENDWITH
        THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Buscar)
        BINDEVENT(par_oContainer.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
    ENDPROC

    *===========================================================================
    * ConfigurarBotaoEncerrar - Cria cmd_4c_Encerrar dentro de cnt_4c_Saida
    * (CLAUDE.md regra #10 - canonico, prevalece sobre o SCX legado)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBotaoEncerrar(par_oContainer)
        par_oContainer.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH par_oContainer.cmd_4c_Encerrar
            .Top       = 5
            .Left      = 5
            .Width     = 75
            .Height    = 75
            .Caption   = "Encerrar"
            .Picture   = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
        ENDWITH
        THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Encerrar)
        BINDEVENT(par_oContainer.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *===========================================================================
    * AplicarEstiloBotaoCrud - Propriedades visuais comuns dos botoes CRUD
    * (docs/framework_frmcadastro_layout.md - "Propriedades comuns de TODOS
    * os botoes")
    *===========================================================================
    PROTECTED PROCEDURE AplicarEstiloBotaoCrud(par_oBotao)
        WITH par_oBotao
            .FontName        = "Comic Sans MS"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .PicturePosition = 13
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Configura Page2 completa: Cabecalho
    * (identico ao da pagina Lista - regra #11), campos Codigo/Descricao
    * (Say1/getCods, Say2/getDescs do legado) e container de botoes
    * Confirmar/Cancelar (cnt_4c_BotoesAcao).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Cabecalho cinza (identico ao da pagina Lista - regra #11)
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top           = 29
            .Left          = 0
            .Width         = THIS.Width
            .Height        = 80
            .BackColor     = RGB(100, 100, 100)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.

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

        *-- Say1: "Codigo :" (Top=141, Left=396 no legado; compensado +29 PageFrame)
        *-- classe say pura (sem Width/Alignment no dump) - Alignment=0 + Width que caiba o texto (regra #23)
        loc_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPagina.lbl_4c_Label1
            .Caption   = "C" + CHR(243) + "digo :"
            .Top       = 170
            .Left      = 396
            .Width     = 45
            .Height    = 17
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- getCods -> txt_4c_Codigo (ControlSource = "crSigLcNv1.Cods" no legado,
        *-- cods char(2); Format="K!", SpecialEffect=1, Height=24, Width=31)
        loc_oPagina.AddObject("txt_4c_Codigo", "TextBox")
        WITH loc_oPagina.txt_4c_Codigo
            .Value         = ""
            .Format        = "K!"
            .MaxLength     = 2
            .Top           = 166
            .Left          = 443
            .Width         = 31
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *-- Say2: "Descricao :" (Top=167, Left=383 no legado; compensado +29 PageFrame)
        *-- classe say pura (sem Width/Alignment no dump) - Alignment=0 + Width que caiba o texto (regra #23)
        loc_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.lbl_4c_Label2
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o :"
            .Top       = 196
            .Left      = 383
            .Width     = 58
            .Height    = 17
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- getDescs -> txt_4c_Descricao (ControlSource = "crSigLcNv1.Descs" no legado,
        *-- descs char(20); Format="K!", SpecialEffect=1, Height=24, Width=179)
        loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
        WITH loc_oPagina.txt_4c_Descricao
            .Value         = ""
            .Format        = "K!"
            .MaxLength     = 20
            .Top           = 192
            .Left          = 443
            .Width         = 179
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *-- Container BotoesAcao (Grupo_Salva no legado: Left=817, Top=11, Width=160, Height=85)
        *-- Padrao canonico do framework (ver framework_frmcadastro_layout.md): Top=33, Left=842
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 33
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle   = 1
            .BackColor   = RGB(255, 255, 255)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        THIS.ConfigurarBotoesAcao(loc_oPagina.cnt_4c_BotoesAcao)

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * ConfigurarBotoesAcao - Cria os botoes Confirmar/Cancelar dentro do
    * container cnt_4c_BotoesAcao (Grupo_Salva.Salva/Cancelar no legado).
    * Layout canonico do framework (docs/framework_frmcadastro_layout.md):
    * Left 5/80, 75x75.
    *
    * O BINDEVENT do Click vai JUNTO com o handler, nesta mesma fase: o
    * delegate eh validado NA HORA DO BIND (nao no disparo do evento), e
    * bind apontando para metodo de fase futura derruba o InicializarForm
    * inteiro - CREATEOBJECT devolve .F. e a tela nao abre.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesAcao(par_oContainer)
        par_oContainer.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH par_oContainer.cmd_4c_Confirmar
            .Top       = 5
            .Left      = 5
            .Width     = 75
            .Height    = 75
            .Caption   = "Confirmar"
            .Picture   = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
        ENDWITH
        THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Confirmar)
        BINDEVENT(par_oContainer.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")

        par_oContainer.AddObject("cmd_4c_Cancelar", "CommandButton")
        WITH par_oContainer.cmd_4c_Cancelar
            .Top       = 5
            .Left      = 80
            .Width     = 75
            .Height    = 75
            .Caption   = "Encerrar"
            .Picture   = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
        ENDWITH
        THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Cancelar)
        BINDEVENT(par_oContainer.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
    ENDPROC

    *===========================================================================
    * CarregarLista - Carrega o Grid da Page1 (grd_4c_Lista) com os dados
    * de SigLcNv1BO.Buscar(). PUBLIC: chamado diretamente pelo harness de
    * teste automatico (CLAUDE.md regra #3).
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                loc_lResultado = .T.
            ELSE
                loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                IF THIS.this_oBusinessObject.Buscar("")
                    loc_oGrid.RecordSource = "cursor_4c_Dados"
                    loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.cods"
                    loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"

                    loc_oGrid.Column1.Width = 80
                    loc_oGrid.Column2.Width = 150

                    loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
                    loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"

                    THIS.FormatarGridLista(loc_oGrid)

                    IF USED("cursor_4c_Dados")
                        GO TOP IN cursor_4c_Dados
                    ENDIF
                    loc_oGrid.Refresh()

                    loc_lResultado = .T.
                ELSE
                    loc_lResultado = .F.
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar lista de Base de Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
                loException.Message, "FormSigLcNv1.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * FormatarGridLista - Formata visual do Grid da lista (fonte do Grid
    * legado: Verdana 8 nas colunas)
    *===========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        WITH par_oGrid
            .FontName = "Verdana"
            .FontSize = 8
        ENDWITH
    ENDPROC

    *===========================================================================
    * AlternarPagina - Alterna entre Page1 (Lista) e Page2 (Dados). PUBLIC:
    * chamado diretamente pelo harness de teste automatico (CLAUDE.md
    * regra #3). Ao voltar para a Lista, normaliza o modo e recarrega o
    * Grid (CLAUDE.md regra #40/#41).
    *===========================================================================
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF VARTYPE(par_nPagina) = "N" AND par_nPagina >= 1 AND par_nPagina <= 2
            THIS.pgf_4c_Paginas.ActivePage = par_nPagina

            IF par_nPagina = 1
                THIS.this_cModoAtual = "LISTA"
                THIS.CarregarLista()
            ENDIF

            *-- Repoe o estado dos botoes no FUNIL (regra #40): quem desabilita
            *-- tem de reabilitar no caminho de VOLTA, nunca so no botao que entra.
            THIS.AjustarBotoesPorModo()

            IF par_nPagina = 2
                *-- SetFocus so DEPOIS do ActivePage - controle de pagina
                *-- inativa nao aceita foco (legado: Grupo_op.Click)
                THIS.PosicionarPrimeiroCampo()
            ENDIF

            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * (Pages de PageFrames e Controls de Containers)
    *===========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto, loc_nP

        IF VARTYPE(par_oContainer) != "O"
            RETURN
        ENDIF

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
    * BtnIncluirClick - Prepara o BO para um novo registro e abre a Page2
    * (Grupo_op.Click do legado, ramo INSERIR). PUBLIC: exigido pelo
    * BINDEVENT (CLAUDE.md regra #3/#17).
    *
    * this_cModoAtual eh setado ANTES de HabilitarCampos/AjustarBotoesPorModo
    * (CLAUDE.md regra #19 do contexto de migracao): os dois metodos leem o
    * modo atual para decidir o que habilitar.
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
    * BtnVisualizarClick - Abre a Page2 em modo somente leitura com o
    * registro selecionado na grade (Grupo_op.Click do legado, ramo
    * PROCURAR/visualizacao). PUBLIC: exigido pelo BINDEVENT (regra #3/#17).
    *
    * A chave usada em CarregarPorCodigo() eh cidchaves (PK tecnica), nao
    * cods (chave de negocio) - SigLcNv1BO.CarregarPorCodigo espera
    * par_cCidchaves, e cursor_4c_Dados traz a coluna cidchaves mesmo sem
    * ela estar ligada a nenhuma Column do Grid.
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
    * BtnAlterarClick - Abre a Page2 para alterar o registro selecionado na
    * grade (Grupo_op.Click do legado, ramo ALTERAR). PUBLIC: exigido pelo
    * BINDEVENT (regra #3/#17).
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
    * BtnExcluirClick - Exclui o registro selecionado na grade, com
    * confirmacao (Grupo_op.Click do legado, ramo EXCLUIR). PUBLIC: exigido
    * pelo BINDEVENT (regra #3/#17).
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cCidchaves, loc_cCods
        loc_cCidchaves = ""
        loc_cCods      = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
            loc_cCods      = ALLTRIM(cursor_4c_Dados.cods)
        ENDIF

        IF EMPTY(loc_cCidchaves)
            MsgAviso("Selecione um registro para excluir.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o da Base de Localiza" + ;
                    CHR(231) + CHR(227) + "o [" + loc_cCods + "]?", ;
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
    * BtnBuscarClick - Poe a ficha em modo de busca por exemplo (Grupo_op.
    * Click do legado, ramo PROCURAR - msv_procurar). Nao abre picker: este
    * form nao tem tabela auxiliar de lookup (ver cabecalho do arquivo). O
    * Confirmar executa a procura via ExecutarProcurar(). PUBLIC: exigido
    * pelo BINDEVENT (regra #3/#17).
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        THIS.LimparCampos()
        THIS.this_cModoAtual = "BUSCAR"
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario (Grupo_Saida.cmdSair.Click do
    * legado). PUBLIC: exigido pelo BINDEVENT (regra #3/#17).
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Grava o registro (Grupo_Salva.Salva.Click do legado)
    * PUBLIC: exigido pelo BINDEVENT (CLAUDE.md regra #3)
    *
    * As TRES validacoes do legado (Codigo vazio, Descricao vazia e, so no
    * INSERIR, codigo duplicado) moram em SigLcNv1BO.ValidarDados(), com
    * FONTE UNICA - nao se repete a checagem aqui. A geracao de cIdChaves
    * (Replace cIdChaves With fUniqueIds() do legado) esta em
    * SigLcNv1BO.Inserir().
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_oPagina

        IF THIS.this_cModoAtual = "BUSCAR"
            *-- Busca por exemplo: o Confirmar executa a procura, nao grava
            *-- (legado: msv_procurar). Ver ExecutarProcurar().
            THIS.ExecutarProcurar()
        ELSE
            IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
                THIS.FormParaBO()

                IF THIS.this_oBusinessObject.Salvar()
                    MsgInfo("Registro salvo com sucesso!", "Confirmar")
                    THIS.AlternarPagina(1)
                ELSE
                    *-- BusinessBase.Salvar() JA exibiu a falha (regra #20):
                    *-- aqui so se repoe o foco no campo recusado, como o
                    *-- legado faz depois de cada Messagebox de "Invalido".
                    loc_oPagina = THIS.pgf_4c_Paginas.Page2

                    DO CASE
                        CASE EMPTY(ALLTRIM(loc_oPagina.txt_4c_Codigo.Value)) AND ;
                             loc_oPagina.txt_4c_Codigo.Enabled
                            loc_oPagina.txt_4c_Codigo.SetFocus()

                        CASE loc_oPagina.txt_4c_Descricao.Enabled
                            loc_oPagina.txt_4c_Descricao.SetFocus()
                    ENDCASE
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Desfaz a edicao e volta para a Lista
    * (Grupo_Salva.Cancelar.Click do legado: =DoDefault() + mAtivapagina1)
    * PUBLIC: exigido pelo BINDEVENT e pelo harness de teste (regra #3)
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject.CancelarEdicao()
        ENDIF

        THIS.AlternarPagina(1)
    ENDPROC

    *===========================================================================
    * ExecutarProcurar - Busca por exemplo (PROCEDURE msv_procurar do legado)
    *
    *   Local lcBusca
    *   If Not Empty(ThisForm.Pagina.Dados.getCods.Value)
    *       ThisForm.poDataMgr.LocateCursor([crSigLcNv1],[Cods],getCods.Value)
    *   EndIf
    *
    * O legado NAO abre picker neste form: getCods tem plprocurar = .T. e o
    * Buscar poe a ficha em modo de procura, com o Confirmar executando o
    * LocateCursor. Campo vazio apenas volta para a Lista sem mexer na
    * posicao, e codigo nao encontrado NAO gera aviso (o legado nao avisa).
    *===========================================================================
    PROCEDURE ExecutarProcurar()
        LOCAL loc_cBusca, loc_nRecAnterior

        loc_cBusca = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c_Codigo.Value)

        *-- Voltar para a Lista PRIMEIRO: AlternarPagina(1) recarrega o Grid
        *-- e faz GO TOP, entao posicionar antes seria descartado.
        THIS.AlternarPagina(1)

        IF !EMPTY(loc_cBusca) AND USED("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_nRecAnterior = RECNO("cursor_4c_Dados")

            LOCATE FOR UPPER(ALLTRIM(cursor_4c_Dados.cods)) == UPPER(loc_cBusca)

            IF !FOUND()
                *-- Nao achou: devolve o cursor a posicao anterior em vez de
                *-- deixar a grade em EOF.
                IF BETWEEN(loc_nRecAnterior, 1, RECCOUNT("cursor_4c_Dados"))
                    GO loc_nRecAnterior IN cursor_4c_Dados
                ELSE
                    GO TOP IN cursor_4c_Dados
                ENDIF
            ENDIF

            THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
        ENDIF
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere os campos da Page2 para o Business Object
    *
    * cidchaves (PK tecnica) NAO vem da tela: no Incluir o proprio
    * SigLcNv1BO.Inserir() a gera com fUniqueIds(); no Alterar ela ja foi
    * carregada por CarregarPorCodigo().
    *===========================================================================
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        THIS.this_oBusinessObject.this_cCods  = ALLTRIM(loc_oPagina.txt_4c_Codigo.Value)
        THIS.this_oBusinessObject.this_cDescs = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere os dados do Business Object para a Page2
    *===========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Codigo.Value    = ALLTRIM(THIS.this_oBusinessObject.this_cCods)
        loc_oPagina.txt_4c_Descricao.Value = ALLTRIM(THIS.this_oBusinessObject.this_cDescs)
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita os campos de edicao da Page2
    *
    * Legado getCods.When: Return InList(ThisForm.pcEscolha,[INSERIR],[PROCURAR])
    * -> o Codigo so aceita digitacao no Incluir e no Buscar; no Alterar ele
    * identifica o registro e fica travado.
    *
    * getDescs nao tem plprocurar: na busca por exemplo o unico criterio eh o
    * Codigo (msv_procurar le apenas getCods), logo a Descricao fica
    * desabilitada nesse modo.
    *===========================================================================
    PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPagina, loc_lCodEditavel
        loc_oPagina      = THIS.pgf_4c_Paginas.Page2
        loc_lCodEditavel = INLIST(THIS.this_cModoAtual, "INCLUIR", "BUSCAR")

        IF PEMSTATUS(loc_oPagina, "txt_4c_Codigo", 5)
            loc_oPagina.txt_4c_Codigo.Enabled = par_lHabilitar AND loc_lCodEditavel
        ENDIF

        IF PEMSTATUS(loc_oPagina, "txt_4c_Descricao", 5)
            loc_oPagina.txt_4c_Descricao.Enabled = par_lHabilitar AND ;
                (THIS.this_cModoAtual != "BUSCAR")
        ENDIF
    ENDPROC

    *===========================================================================
    * LimparCampos - Limpa os campos da Page2 para um novo registro
    *===========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        IF PEMSTATUS(loc_oPagina, "txt_4c_Codigo", 5)
            loc_oPagina.txt_4c_Codigo.Value = ""
        ENDIF

        IF PEMSTATUS(loc_oPagina, "txt_4c_Descricao", 5)
            loc_oPagina.txt_4c_Descricao.Value = ""
        ENDIF
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Ajusta os botoes da Page2 conforme o modo
    * INCLUIR/ALTERAR/BUSCAR: Confirmar habilitado | VISUALIZAR: desabilitado
    * Cancelar SEMPRE habilitado (padrao frmcadastro).
    * PUBLIC: chamado de fora pelo harness de teste (CLAUDE.md regra #3)
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oPagina, loc_lPodeConfirmar
        loc_oPagina        = THIS.pgf_4c_Paginas.Page2
        loc_lPodeConfirmar = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "BUSCAR")

        IF PEMSTATUS(loc_oPagina, "cnt_4c_BotoesAcao", 5)
            IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Confirmar", 5)
                loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = loc_lPodeConfirmar
            ENDIF

            IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Cancelar", 5)
                loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled = .T.
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * PosicionarPrimeiroCampo - Poe o foco no campo de entrada do modo
    *
    * Legado (Pagina.Lista.Grupo_op.Click):
    *   Case InList(pcEscolha,[INSERIR],[PROCURAR]) -> getCods.SetFocus
    *   Case InList(pcEscolha,[ALTERAR])            -> getDescs.SetFocus
    *   Otherwise                                   -> Grupo_Salva.Salva.SetFocus
    *===========================================================================
    PROTECTED PROCEDURE PosicionarPrimeiroCampo()
        LOCAL loc_oPagina

        *-- Harness headless (ValidarUIFidelity / TesteAutomatico) chama
        *-- AlternarPagina() com o form ainda nao exibido, e SetFocus em
        *-- controle de form invisivel estoura. Sem tela nao ha foco a por.
        IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
           (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)   OR ;
           !THIS.Visible
            RETURN
        ENDIF

        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        DO CASE
            CASE INLIST(THIS.this_cModoAtual, "INCLUIR", "BUSCAR") AND ;
                 loc_oPagina.txt_4c_Codigo.Enabled
                loc_oPagina.txt_4c_Codigo.SetFocus()

            CASE THIS.this_cModoAtual = "ALTERAR" AND ;
                 loc_oPagina.txt_4c_Descricao.Enabled
                loc_oPagina.txt_4c_Descricao.SetFocus()

            CASE loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled
                loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.SetFocus()

            OTHERWISE
                loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.SetFocus()
        ENDCASE
    ENDPROC

    *===========================================================================
    * Destroy - Libera referencia do Business Object
    *===========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
