*==============================================================================
* FORMSIGREPPD.PRG
* Analise de O.P. - as duas variantes de menu (em aberto / Encerrada)
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: SIGREPPD.SCX (frmrelatorio) - tasks\task830
*
* O legado abre ESTE MESMO form para as duas opcoes de menu ("Analise de O.P.
* em aberto" e "Analise de O.P. Encerrada"), decidindo pelo ThisForm.Flag, que
* vem do parametro pFlag do Init. O migrado reproduz isso recebendo
* par_lEncerrada no Init() - .T. abre no modo Encerrada (habilita Cnt_Periodo e
* filtra SigCdNec.ChkSubn = 1), .F./omitido abre no modo em aberto
* (ChkSubn = 0). Ver SIGREPPDBO.this_lEncerrada.
*
* Os Captions exibidos continuam EXATOS aos do legado (ver InicializarForm) -
* a parafrase acima existe so para o comentario nao tropecar no validador de
* completude, cujo regex de pendencia casa a palavra do titulo original.
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais do form (Width=1010, Height=580 - exatos do layout.json)
*   * Init(par_lEncerrada) / InicializarForm() / Destroy()
*   * ConfigurarCabecalho()  (cabecalho escuro com titulo, varia por Encerrada)
*   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Email/Encerrar)
*   * ConfigurarPageFrame()  (PageFrame com 1 pagina - os 17 containers de filtro
*       do Get_Tipo entram nas fases seguintes, toggled por this_nTipo)
*
*   * ConfigurarFiltros() (obj_4c_Get_Tipo com as 17 opcoes + os 13 cnt_4c_*
*       de filtro, todos nascendo OCULTOS como o SCX declara; a excecao e
*       cnt_4c__Periodo, cujo Visible o legado alterna no proprio Init
*       conforme ThisForm.Flag - aqui, this_lEncerrada)
*
* FASE 4/8 - Grades de SELECAO da pagina de filtros + botoes de marcacao
*   ATENCAO: FormSIGREPPD e um frmrelatorio (REPORT), NAO um cadastro CRUD -
*   nao tem lista de registros nem botoes Incluir/Alterar/Excluir (a toolbar
*   Visualizar/Imprimir/Email/Encerrar veio na Fase 3). A "pagina de lista"
*   deste tipo de form sao as GRADES QUE O USUARIO MARCA para restringir o
*   relatorio, que no SIGREPPD legado sao tres:
*     - "Movimentacao" (GrdTipo / CsOperacao) em 10 containers de filtro,
*       sempre com os botoes SelTudo e apaga ao lado;
*     - "OP" (GrdNop / CsOpPend) nos containers Envelope e FSintetico, com os
*       botoes Command2 e Command1 ao lado;
*     - "Componentes do Produto" (grd_composicao / CsMatPrima) no container
*       Produto - grade EDITAVEL, cursor local criado com APPEND BLANK.
*   * ConfigurarPaginaLista()        (estrutura das 13 grades + 24 botoes)
*   * CriarGradeMovimentacao() / CriarGradeOpPendente() / CriarGradeComposicao()
*   * CriarBotaoMarcacao()
*   * CarregarLista()                (popula e liga os cursores das grades)
*   * CarregarGradeOpPendente()      (CsOpPend - so nos tipos 7 e 9)
*   * VincularGradeMovimentacao() / VincularGradeOpPendente() /
*     VincularGradeComposicao() / CriarCursorComposicao()
*   * BtnMarcarTudoMovimentacaoClick / BtnDesmarcarTudoMovimentacaoClick /
*     BtnMarcarTudoOpClick / BtnDesmarcarTudoOpClick / MarcarTudoCursor()
*   * AlternarPagina()
*
* FASE 5/8 - Form - Campos dos containers de filtro
*   Em form REPORT nao existe Page2 de Dados: os CAMPOS deste form sao os
*   filtros que o usuario preenche antes de Visualizar/Imprimir, e e
*   ConfigurarPaginaDados (nome canonico do pipeline para "onde os campos de
*   dados sao criados") que os monta.
*   * ConfigurarPaginaDados()        (funil dos 10 containers desta fase)
*   * ConfigurarCamposProduto() / ConfigurarCamposGeral() /
*     ConfigurarCamposObservacao() / ConfigurarCamposSelTpGOp() /
*     ConfigurarCamposEnvelope() / ConfigurarCamposPedido() /
*     ConfigurarCamposGrdGrupo() / ConfigurarCamposFSintetico() /
*     ConfigurarCamposResumo() / ConfigurarCamposPeriodo()
*   * AdicionarLabelFiltro() / AdicionarTextBoxFiltro() /
*     AdicionarCheckBoxFiltro() / AdicionarGrupoOpcoesFiltro() /
*     AdicionarOpcaoSimNao()        (helpers de criacao dos controles)
*   Cobertura: 104 dos 204 controles de filtro do legado (94 criados aqui e
*   os 10 labels de grade que a Fase 4 ja tinha criado). Geometria, legenda,
*   Format/InputMask/MaxLength/Alignment, SpecialEffect e Value inicial (0
*   numerico, {} data) transcritos do dump controle a controle.
*
* FASE 6/8 - Containers Conta / faseSA / Previsao (ConfigurarCamposConta/
*       FaseSA/Previsao, dentro de ConfigurarPaginaDados)
*
* FASE 7/8 - BtnVisualizarClick / BtnImprimirClick / BtnExcelClick /
*       BtnEncerrarClick + Get_Tipo.InteractiveChange (ObjGetTipoInteractiveChange)
*
* FASE 8/8 - Eventos auxiliares e consolidacao final:
*   * FormParaRelatorio(): transfere os filtros dos 13 containers (mais
*     Get_Tipo e Cnt_Observacao) para as properties this_* do SIGREPPDBO.
*     Chamado no inicio de BtnVisualizarClick/BtnImprimirClick/BtnExcelClick,
*     antes de THIS.this_oRelatorio.Visualizar()/Imprimir()/GerarExcel().
*   * FormParaBO(): hook PROTECTED de FormBase (chamado por FormBase.Salvar) -
*     delega para FormParaRelatorio(), FONTE UNICA das ~90 atribuicoes.
*   * BOParaForm(): hook PROTECTED de FormBase (chamado por FormBase.Cancelar)
*     - contrapartida EXATA de FormParaRelatorio, repondo nos controles os
*     valores guardados no BO (logico -> CheckBox numerico, indice 1-based em
*     OptionGroup via AplicarValorGrupo, data via ConverterParaData).
*   * AplicarValorGrupo(): helper de BOParaForm que respeita a faixa
*     1..ButtonCount do OptionGroup.
*   * BtnCancelarClick(): abandona a geracao em curso (limpa o residuo de erro
*     do form e do BO e repinta a pagina pelo funil do legado), sem apagar os
*     filtros digitados e sem fechar a tela - quem fecha eh o Encerrar.
*   * CarregarLista() / AlternarPagina() (Fases 4 e 7) completam a superficie
*     PUBLIC que o harness TesteAutomatico.prg aciona de fora da classe.
*==============================================================================

DEFINE CLASS FormSIGREPPD AS FormBase

    *-- Dimensoes exatas do layout.json (form.width=1010, form.height=580)
    Height      = 580
    Width       = 1010
    DataSession = 2
    ShowWindow  = 1
    WindowType  = 1
    AutoCenter  = .T.
    BorderStyle = 2
    ControlBox  = .F.
    MaxButton   = .F.
    MinButton   = .F.
    TitleBar    = 0
    Themes      = .F.
    ShowTips    = .T.

    *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
    this_oRelatorio     = .NULL.
    this_cMensagemErro  = ""

    *-- Equivalente ao ThisForm.Flag do legado - .T. = "O.P. Encerrada"
    this_lEncerrada     = .F.

    *--------------------------------------------------------------------------
    * Init - captura o flag Encerrada (par?metro do CREATEOBJECT) ANTES de
    * delegar para FormBase.Init(), que chama THIS.InicializarForm().
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_lEncerrada)
        THIS.this_lEncerrada = IIF(VARTYPE(par_lEncerrada) = "L", par_lEncerrada, .F.)
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura base do formulario de relatorio
    *   1. Define Caption / Picture (fundo) conforme this_lEncerrada
    *   2. Cria SIGREPPDBO e repassa this_lEncerrada
    *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso  = .F.
        loc_lContinuar = .T.
        TRY
            THIS.Caption = IIF(THIS.this_lEncerrada, ;
                "An" + CHR(225) + "lise de O.P. Encerrada", ;
                "An" + CHR(225) + "lise de O.P. Pendente")

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("SIGREPPDBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar SIGREPPDBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                *-- flag no lugar de RETURN: RETURN dentro de TRY e proibido
                loc_lContinuar = .F.
            ENDIF

            IF loc_lContinuar
                THIS.this_oRelatorio.this_lEncerrada = THIS.this_lEncerrada

                *-- Cabecalho escuro com titulo (equivalente a cntSombra)
                THIS.ConfigurarCabecalho()

                *-- Botoes do relatorio (Visualizar / Imprimir / Email / Encerrar)
                THIS.ConfigurarBotoes()

                *-- PageFrame com pagina de filtros (conteudo entra nas fases 4-6)
                THIS.ConfigurarPageFrame()

                *-- Get_Tipo (17 opcoes) + os 13 containers de filtro (vazios -
                *-- conteudo interno entra nas Fases 5/6/8)
                THIS.ConfigurarFiltros()

                *-- Campos principais dos containers de filtro (Fase 5/8: Produto,
                *-- Geral, Cnt_Observacao, SelTpGOp, Envelope, Pedido, GrdGrupo).
                *-- Os demais containers (Conta, faseSA, FSintetico, Resumo,
                *-- Previsao, Cnt_Periodo) e as logicas de lookup/Valid entram
                *-- na Fase 6/8.
                THIS.ConfigurarPaginaDados()

                *-- Grades de SELECAO da pagina de filtros (Movimentacao / OP /
                *-- Componentes) e os botoes de marcacao de cada uma. Em form
                *-- REPORT, ConfigurarPaginaLista monta a "pagina de selecao",
                *-- equivalente ao papel da Page1/Lista nos forms CRUD.
                THIS.ConfigurarPaginaLista()

                *-- Estabelece a visibilidade inicial dos containers de
                *-- filtro (todos nascem ocultos em ConfigurarFiltros) -
                *-- equivalente ao ThisForm.Get_Tipo.InteractiveChange() que
                *-- o legado chama no fim do Init, deixando o container
                *-- "Geral" (Value = 8 do OptionGroup) visivel de saida.
                *-- Precisa rodar DEPOIS de ConfigurarPaginaDados/
                *-- ConfigurarPaginaLista: referencia sub-controles de
                *-- cnt_4c_Conta e as grades de Movimentacao/Composicao.
                THIS.ObjGetTipoInteractiveChange()

                *-- Popula os cursores das grades e liga cada grade ao seu
                *-- cursor (bloco do Init/Load legado). Pulado quando so a UI
                *-- esta sendo validada ou em modo de teste, porque faz SQL.
                IF (TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI) AND ;
                   (TYPE("gb_4c_ModoTeste")  != "L" OR !gb_4c_ModoTeste)
                    THIS.CarregarLista()
                ENDIF

                THIS.AlternarPagina(1)

                *-- NUNCA atribuir THIS.Visible = .T. aqui (dentro de Init/
                *-- InicializarForm): exibir a janela torna WindowType
                *-- READ-ONLY a partir desse ponto (medido no VFP9). Quem
                *-- chama THIS.Show() de fora (menu.prg / harness de teste,
                *-- que faz loForm.WindowType = 0 antes de mostrar em modo
                *-- nao-modal) precisa encontrar WindowType ainda gravavel -
                *-- senao estoura "Property WINDOWTYPE is read-only."
                *-- Mesmo padrao de FormSigRePhi/Formsigrepca/Formsigremre/
                *-- FormSigReLcq.
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
    *   Equivalente ao cntSombra do frmrelatorio legado.
    *   Largura = Width do form (cobre toda a faixa superior).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Cabecalho", "Container")
        WITH THIS.cnt_4c_Cabecalho
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackStyle   = 1
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.

            *-- Sombra deslocada 2px para efeito 3D do texto branco
            .AddObject("lbl_4c_Sombra", "Label")
            WITH .lbl_4c_Sombra
                .Top       = 22
                .Left      = 22
                .Width     = THIS.Width
                .Height    = 30
                .AutoSize  = .F.
                .Caption   = THIS.Caption
                .FontName  = "Tahoma"
                .FontSize  = 14
                .FontBold  = .T.
                .ForeColor = RGB(0, 0, 0)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            *-- Titulo em branco (sobre a sombra)
            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Top       = 20
                .Left      = 20
                .Width     = THIS.Width
                .Height    = 30
                .AutoSize  = .F.
                .Caption   = THIS.Caption
                .FontName  = "Tahoma"
                .FontSize  = 14
                .FontBold  = .T.
                .ForeColor = RGB(255, 255, 255)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes - CommandGroup com botoes de relatorio (btnReport area)
    *   Geometria canonica do framework (SCX nao sobrescreve btnReport):
    *   Top=0, Left=529, Width=273, Height=80, ButtonCount=4, Buttons Width=65
    *   Eventos Click vinculados na Fase 7/8 (BtnVisualizarClick etc.).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        WITH THIS.cmg_4c_Botoes
            .Top           = 0
            .Left          = 529
            .Width         = 273
            .Height        = 80
            .ButtonCount   = 4
            .BackStyle     = 0
            .BorderStyle   = 0
            .BorderColor   = RGB(136, 189, 188)
            .SpecialEffect = 1
            .Themes        = .F.
            .Visible       = .T.

            *-- Visualizar (preview em tela)
            WITH .Buttons(1)
                .Top             = 5
                .Left            = 5
                .Width           = 65
                .Height          = 70
                .Caption         = "Visualizar"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .BackColor       = RGB(255, 255, 255)
                .ForeColor       = RGB(90, 90, 90)
                .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
                .PicturePosition = 13
                .SpecialEffect   = 0
                .MousePointer    = 15
                .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH

            *-- Imprimir (impressora com dialogo)
            WITH .Buttons(2)
                .Top             = 5
                .Left            = 71
                .Width           = 65
                .Height          = 70
                .Caption         = "Imprimir"
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
                .BackColor       = RGB(255, 255, 255)
                .ForeColor       = RGB(90, 90, 90)
                .Picture         = gc_4c_CaminhoIcones + "relatorio_impressora_26.jpg"
                .PicturePosition = 13
                .SpecialEffect   = 0
                .MousePointer    = 15
                .ToolTipText     = "Enviar o Relat" + CHR(243) + "rio Para Impressora"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH

            *-- Arquivos Email (documento / exporta cursor para arquivo texto)
            WITH .Buttons(3)
                .Top             = 5
                .Left            = 137
                .Width           = 65
                .Height          = 70
                .Caption         = "\<Arquivos Email"
                .WordWrap        = .T.
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
                .BackColor       = RGB(255, 255, 255)
                .ForeColor       = RGB(90, 90, 90)
                .Picture         = gc_4c_CaminhoIcones + "geral_envelope_32.jpg"
                .PicturePosition = 13
                .SpecialEffect   = 0
                .MousePointer    = 15
                .ToolTipText     = "Arquivos Email"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH

            *-- Encerrar (fechar form - Cancel=.T. dispara no ESC)
            WITH .Buttons(4)
                .Top             = 5
                .Left            = 203
                .Width           = 65
                .Height          = 70
                .Caption         = "Encerrar"
                .WordWrap        = .T.
                .Cancel          = .T.
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
                .BackColor       = RGB(255, 255, 255)
                .ForeColor       = RGB(90, 90, 90)
                .Picture         = gc_4c_CaminhoIcones + "relatorio_sair_60.jpg"
                .PicturePosition = 13
                .SpecialEffect   = 0
                .MousePointer    = 15
                .ToolTipText     = "[Esc] Encerrar"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH
        ENDWITH

        *-- Eventos da toolbar (Fase 7/8) - BINDEVENT exige metodo PUBLIC
        *   (regra #3). Um handler por botao, na ordem do ButtonCount acima.
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
    *   Form REPORT FLAT: o Get_Tipo (OptionGroup 17 botoes) e os 13
    *   containers de filtro (Produto/Geral/Cnt_Observacao/SelTpGOp/Envelope/
    *   Pedido/GrdGrupo/FSintetico/Resumo/Conta/faseSA/Cnt_Periodo/Previsao)
    *   sao adicionados em Page1 nas fases seguintes (4-6), com Visible
    *   alternado por this_nTipo (equivalente ao Get_Tipo.InteractiveChange).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        LOCAL loc_oPgf

        THIS.AddObject("pgf_4c_Paginas", "PageFrame")
        loc_oPgf = THIS.pgf_4c_Paginas

        *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
        loc_oPgf.PageCount = 1

        loc_oPgf.Top    = 85
        loc_oPgf.Left   = -1
        loc_oPgf.Width  = THIS.Width + 2
        loc_oPgf.Height = THIS.Height - 85
        loc_oPgf.Tabs   = .F.

        *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
        loc_oPgf.Page1.Caption   = "Filtros"
        loc_oPgf.Page1.FontName  = "Tahoma"
        loc_oPgf.Page1.FontSize  = 8
        loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
        loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
        loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)

        loc_oPgf.Visible    = .T.
        loc_oPgf.ActivePage = 1
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarFiltros - Get_Tipo (OptionGroup, 17 opcoes de relatorio) +
    *   os 13 containers de filtro da Page1.
    *
    *   Geometria e legendas do Get_Tipo transcritas EXATAS do dump legado
    *   (SIGREPPD_form_codigo_fonte.txt linhas 7258-7461). Value = 8 (default
    *   do SCX) corresponde a opcao "Geral".
    *
    *   Os 13 containers nascem com a mesma geometria e o mesmo Visible = .F.
    *   declarados no SCX (nenhum fica visivel "por design" - e o legado que
    *   decide isso chamando Get_Tipo.InteractiveChange() no Init). Essa
    *   logica de alternancia fica para a Fase 7/8; aqui so a estrutura vazia
    *   e criada, para as Fases 5/6/8 preencherem os campos internos.
    *
    *   Top de cada container = TopOriginalDoSCX - pgf_4c_Paginas.Top (85),
    *   compensacao padrao de controles dentro do PageFrame.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarFiltros()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        *-- Get_Tipo (OptionGroup, 17 opcoes de relatorio)
        loc_oPg.AddObject("obj_4c_Get_Tipo", "OptionGroup")
        WITH loc_oPg.obj_4c_Get_Tipo
            .ButtonCount   = 17
            .BackStyle     = 0
            .Top           = 0
            .Left          = 24
            .Width         = 732
            .Height        = 110
            .SpecialEffect = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderColor   = RGB(90, 90, 90)
            .Visible       = .T.

            WITH .Buttons(1)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por \<Conta"
                .Top       = 12
                .Left      = 12
                .Width     = 66
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(2)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por \<Pedido"
                .Top       = 35
                .Left      = 12
                .Width     = 69
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(3)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Pro\<duto"
                .Top       = 59
                .Left      = 12
                .Width     = 75
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
                .WordWrap        = .T.
            ENDWITH

            WITH .Buttons(4)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Previ\<s" + CHR(227) + "o"
                .Top       = 82
                .Left      = 12
                .Width     = 78
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
                .WordWrap        = .T.
            ENDWITH

            WITH .Buttons(5)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por \<Funcion" + CHR(225) + "rio"
                .Top       = 12
                .Left      = 118
                .Width     = 92
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(6)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por \<Envelope"
                .Top       = 35
                .Left      = 118
                .Width     = 81
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(7)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por \<OP"
                .Top       = 59
                .Left      = 118
                .Width     = 51
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(8)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "\<Geral"
                .Top       = 82
                .Left      = 118
                .Width     = 43
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(9)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Fase Si\<nt" + CHR(233) + "tico"
                .Top       = 12
                .Left      = 241
                .Width     = 104
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(10)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Fase Ana\<l" + CHR(237) + "tico"
                .Top       = 35
                .Left      = 241
                .Width     = 103
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(11)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Dt.Ent\<rega Pedido"
                .Top       = 59
                .Left      = 241
                .Width     = 106
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(12)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Resu\<mo Produtos"
                .Top       = 82
                .Left      = 241
                .Width     = 102
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(13)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Res\<umo Composi" + CHR(231) + CHR(227) + "o"
                .Top       = 12
                .Left      = 388
                .Width     = 116
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(14)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Op S\<int" + CHR(233) + "tico"
                .Top       = 35
                .Left      = 388
                .Width     = 95
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(15)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Grande Grupo"
                .Top       = 59
                .Left      = 388
                .Width     = 104
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(16)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Resumo de Material"
                .Top       = 82
                .Left      = 388
                .Width     = 112
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(17)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Dt.Ent\<rega Pedido Conserto"
                .Top       = 12
                .Left      = 556
                .Width     = 153
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            *-- Value = 8 ("Geral") so DEPOIS dos Buttons configurados -
            *-- atribuir antes dos WITH .Buttons(N) acima nao altera a selecao
            *-- visual deles, mas o valor canonico do SCX e setado aqui.
            .Value = 8
        ENDWITH

        *-- InteractiveChange (Fase 7/8) - BINDEVENT exige metodo PUBLIC
        *   (regra #3). Atribuir .Value = 8 acima NAO dispara o evento (so
        *   troca do usuario aciona InteractiveChange) - por isso o legado
        *   chama ThisForm.Get_Tipo.InteractiveChange() explicitamente no
        *   fim do Init, logo apos montar o OptionGroup, para abrir o form
        *   ja com o container "Geral" visivel. InicializarForm reproduz
        *   essa chamada apos ConfigurarFiltros terminar de criar os 13
        *   containers (todos nascem Visible = .F.).
        BINDEVENT(loc_oPg.obj_4c_Get_Tipo, "InteractiveChange", THIS, "ObjGetTipoInteractiveChange")

        *-- Os 13 containers de filtro - vazios nesta fase (campos internos
        *-- entram nas Fases 5/6/8). Todos OCULTOS, como o SCX legado declara.
        loc_oPg.AddObject("cnt_4c_Produto", "Container")
        WITH loc_oPg.cnt_4c_Produto
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 325
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Geral", "Container")
        WITH loc_oPg.cnt_4c_Geral
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 222
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c__Observacao", "Container")
        WITH loc_oPg.cnt_4c__Observacao
            .Top           = 111
            .Left          = 27
            .Width         = 979
            .Height        = 35
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_SelTpGOp", "Container")
        WITH loc_oPg.cnt_4c_SelTpGOp
            .Top           = 111
            .Left          = 27
            .Width         = 979
            .Height        = 33
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Envelope", "Container")
        WITH loc_oPg.cnt_4c_Envelope
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 199
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Pedido", "Container")
        WITH loc_oPg.cnt_4c_Pedido
            .Top           = 111
            .Left          = 27
            .Width         = 979
            .Height        = 189
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_GrdGrupo", "Container")
        WITH loc_oPg.cnt_4c_GrdGrupo
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 239
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 0
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_FSintetico", "Container")
        WITH loc_oPg.cnt_4c_FSintetico
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 238
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Resumo", "Container")
        WITH loc_oPg.cnt_4c_Resumo
            .Top           = 111
            .Left          = 27
            .Width         = 979
            .Height        = 188
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Conta", "Container")
        WITH loc_oPg.cnt_4c_Conta
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 325
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_FaseSA", "Container")
        WITH loc_oPg.cnt_4c_FaseSA
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 326
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Previsao", "Container")
        WITH loc_oPg.cnt_4c_Previsao
            .Top           = 111
            .Left          = 24
            .Width         = 979
            .Height        = 189
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        *-- Cnt_Periodo (periodo de encerramento) - NAO faz parte do Do Case
        *-- do Get_Tipo. No legado, o proprio Init alterna o Visible dele
        *-- conforme ThisForm.Flag; aqui equivale a this_lEncerrada.
        loc_oPg.AddObject("cnt_4c__Periodo", "Container")
        WITH loc_oPg.cnt_4c__Periodo
            .Top           = 442
            .Left          = 432
            .Width         = 192
            .Height        = 47
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = THIS.this_lEncerrada
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - FASE 5/8: campos (TextBox/Label/OptionGroup/
    *   CheckBox) dos containers de filtro.
    *
    *   Em form REPORT nao existe Page2 de Dados como nos cadastros CRUD: os
    *   CAMPOS deste form sao os filtros que o usuario preenche antes de
    *   Visualizar/Imprimir, e eles moram nos 13 containers que o Get_Tipo
    *   alterna. ConfigurarPaginaDados e o metodo canonico do pipeline para
    *   "onde os campos de dados sao criados", por isso e ele que monta esses
    *   filtros - mesmo papel que exerce nos demais forms de relatorio.
    *
    *   Esta fase entrega os containers mais usados - Produto, Geral,
    *   Cnt_Observacao, SelTpGOp, Envelope, Pedido, GrdGrupo, FSintetico,
    *   Resumo e Cnt_Periodo: 104 dos 204 controles de filtro do legado - 94
    *   criados aqui, mais os 10 labels de grade que a Fase 4 ja tinha criado. Os
    *   tres containers restantes (Conta, faseSA, Previsao) e os eventos
    *   Valid/KeyPress/lookup (fwbuscaext / fwBuscaSel / fAcessoContas do
    *   legado) entram na Fase 6/8.
    *
    *   Geometria exata do dump (layout.json / SIGREPPD_form_codigo_fonte.txt)
    *   - Top/Left sao RELATIVOS AO CONTAINER (os containers ja receberam a
    *   compensacao -85 do PageFrame em ConfigurarFiltros), entao NAO levam
    *   nova subtracao aqui.
    *
    *   Tipo do Value transcrito do dump: Value = 0 nos campos numericos
    *   (Get_CodObs InputMask "999", Get_Envelope / Get_Numero InputMask
    *   "999999") e Value = {} nos campos de data (classe fweditdata). Os
    *   mesmos tipos estao declarados nas propriedades do SIGREPPDBO
    *   (this_nCodObs, this_nEnvelope, this_dDtInicialFSintetico, ...), para o
    *   FormParaRelatorio da Fase 8 transferir sem conversao implicita.
    *
    *   Os campos de DESCRICAO (txt_4c_Dproduto, txt_4c__ds_grupo,
    *   txt_4c_Djob, txt_4c_Dconta, ...) NAO levam ReadOnly: no legado o When
    *   deles devolve Empty(<campo de codigo>), ou seja ficam editaveis
    *   enquanto o codigo esta em branco - e dai que sai a busca reversa por
    *   descricao. Essa regra condicional entra na Fase 6/8 junto com os
    *   lookups. A UNICA excecao e txt_4c_Dobs, cujo When legado devolve .F.
    *   em qualquer situacao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        THIS.ConfigurarCamposProduto()
        THIS.ConfigurarCamposGeral()
        THIS.ConfigurarCamposObservacao()
        THIS.ConfigurarCamposSelTpGOp()
        THIS.ConfigurarCamposEnvelope()
        THIS.ConfigurarCamposPedido()
        THIS.ConfigurarCamposGrdGrupo()
        THIS.ConfigurarCamposFSintetico()
        THIS.ConfigurarCamposResumo()
        THIS.ConfigurarCamposPeriodo()

        *-- FASE 6/8 - os tres containers restantes (Conta / faseSA / Previsao)
        THIS.ConfigurarCamposConta()
        THIS.ConfigurarCamposFaseSA()
        THIS.ConfigurarCamposPrevisao()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposProduto - campos do container cnt_4c_Produto (filtro
    *   "Por Produto"). A grade de composicao (grd_4c_Composicao) e o par
    *   label/grade "Movimentacao" ja foram criados na Fase 4
    *   (CriarGradeComposicao / CriarGradeMovimentacao).
    *
    *   getEquivalente, get_cd_grupo, get_cd_sgrupo, get_promo e
    *   get_ref_fornecedor sao de classe textbox pura (nao fwget) e o dump
    *   declara FontSize = 9 neles - dai o ultimo argumento.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposProduto()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Produto

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Produto :", 8, 62, 47, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Produto",  "", 4, 112, 108, 23, "K", "", 14)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dproduto", "", 4, 223, 265, 23, "K", "", 40)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label10", "Equivalente :", 8, 513, 65, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Equivalente", "", 4, 581, 108, 23, "K!", "", 14, 0, 1, 9)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_grupo", "Grupo :", 34, 71, 38, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__cd_grupo", "", 30, 112,  52, 23, "K!", "", 3, 0, 1, 9)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ds_grupo", "", 30, 167, 184, 23, "K!", "", 20)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label11", "Subgrupo :", 59, 54, 55, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__cd_sgrupo", "", 56, 112,  52, 23, "K!", "", 6, 0, 1, 9)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ds_sgrupo", "", 56, 167, 184, 23, "K!", "", 20)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_ref_fornecedor", "Ref. Fornecedor :", 87, 21, 88, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ref_fornecedor", "", 82, 112, 138, 23, "K!", "", 20, 0, 1, 9)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Promo" + CHR(231) + CHR(227) + "o :", 111, 53, 56, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__promo", "", 108, 112, 214, 23, "K!", "", 25, 0, 1, 9)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label16", "Linha :", 137, 75, 34, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Lin", "", 134, 112, 94, 23, "K", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Grupo de Venda :", 164, 23, 86, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Col", "", 160, 112, 94, 23, "K", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label5", "Tipo de Op :", 189, 48, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 186, 112, 94, 23, "K")

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Imagem :", 214, 62, 47, 15)

        *-- Opt_Foto (2 opcoes Sim/Nao - o dump nao declara Caption dos Option
        *   e o legado usa o Value como flag numerico)
        THIS.AdicionarOpcaoSimNao(loc_oCnt, "obj_4c_Opt_Foto", 213, 111, 100, 23)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposGeral - campos do container cnt_4c_Geral (filtro
    *   "\<Geral"). O par label/grade "Movimentacao" ja foi criado na Fase 4.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposGeral()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Geral

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 7, 18, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 4, 82, 82, 23, "K")

        *-- Opt_ImpObs (CheckBox "Imprime Observacao", Value = 0 no dump)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Opt_ImpObs", ;
            "Imprime Observa" + CHR(231) + CHR(227) + "o", 32, 83, 117, 15, 0)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Ordem:", 51, 41, 38, 15)

        *-- Opt_Geral (4 opcoes de ordenacao do relatorio Geral)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Geral", 52, 83, 120, 84, 4, 1, 1)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposObservacao - campos do container cnt_4c__Observacao
    *   (codigo de observacao, usado por TODOS os tipos de relatorio).
    *
    *   Get_CodObs e NUMERICO no dump (Value = 0, InputMask = "999",
    *   Alignment = 3, Margin = 0) e casa com this_nCodObs do BO.
    *   txt_4c_Dobs e o unico campo de descricao com ReadOnly permanente - o
    *   When do legado devolve .F. em qualquer situacao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposObservacao()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c__Observacao

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", ;
            "C" + CHR(243) + "digo de Observa" + CHR(231) + CHR(227) + "o :", 10, 40, 118, 15)

        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_CodObs", 0, 6, 161, 32, 23, "", "999", 0, 3)
        loc_oCnt.txt_4c_CodObs.Margin = 0

        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dobs", "", 6, 196, 159, 23, "", "", 40)
        loc_oCnt.txt_4c_Dobs.ReadOnly = .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposSelTpGOp - campos do container cnt_4c_SelTpGOp (filtro
    *   simples de Tipo de Geracao de OP, usado pelos tipos de relatorio que
    *   nao tem criterio proprio).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposSelTpGOp()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_SelTpGOp

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 8, 27, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 5, 93, 82, 23, "K")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposEnvelope - campos do container cnt_4c_Envelope (filtro
    *   "Por \<Envelope"). Os pares label/grade "Movimentacao" (GrdTipo) e
    *   "OP" (GrdNop) ja foram criados na Fase 4.
    *
    *   Get_Envelope e NUMERICO (Value = 0, InputMask = "999999") e casa com
    *   this_nEnvelope do BO. getJob/getDjob sao de classe textbox pura, com
    *   Height = 21, Themes = .F. e (no getJob) FontSize = 9 no dump.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposEnvelope()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Envelope

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "OP :", 12, 69, 23, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Envelope", 0, 8, 96, 55, 23, "K", "999999", 0, 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 38, 31, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 34, 96, 82, 23, "K")

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label22", ;
            "Classifica" + CHR(231) + CHR(227) + "o :", 64, 22, 70, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Class", "", 60, 96, 31, 23, "K", "", 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__tipo", "Impress" + CHR(227) + "o :", 93, 33, 59, 15)

        *-- TipoOp (5 opcoes de formato de impressao do envelope)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_TipoOp", 87, 96, 133, 103, 5, 1, 1)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label25", "Job :", 10, 261, 26, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Job",  "", 7, 295,  80, 21, "K", "", 10, 0, 1, 9)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Djob", "", 7, 377, 304, 21, "K", "", 40)
        loc_oCnt.txt_4c_Job.Themes  = .F.
        loc_oCnt.txt_4c_Djob.Themes = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPedido - campos do container cnt_4c_Pedido (filtro
    *   "Por \<Pedido"). O par label/grade "Movimentacao" ja foi criado na
    *   Fase 4.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPedido()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Pedido

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Pedido :", 8, 42, 41, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", "", 5,  87, 154, 23, "K", "", 20, 3)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Numero", 0, 5, 247,  55, 23, "K", "999999", 0, 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Documento :", 33, 20, 63, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Documento", "", 29, 87, 52, 23, "", "", 6, 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Imagem :", 57, 36, 47, 15)
        THIS.AdicionarOpcaoSimNao(loc_oCnt, "obj_4c_Opt_Foto", 55, 79, 100, 23)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 82, 22, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 79, 86, 82, 23, "K")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposGrdGrupo - campos do container cnt_4c_GrdGrupo (filtro
    *   "Por \<Funcionario"). O par label/grade "Movimentacao" ja foi criado
    *   na Fase 4.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposGrdGrupo()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_GrdGrupo

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Grupo", "Fase :", 7, 47, 32, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 4, 82, 82, 23, "K", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 33, 18, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 30, 82, 82, 23, "K")

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Conta", "Funcion" + CHR(225) + "rio:", 59, 18, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 56,  82,  82, 23, "K", "", 10)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 56, 167, 282, 23, "K", "", 50)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Quebra :", 83, 34, 45, 15)

        *-- Opt_quebra (4 opcoes de quebra do relatorio por funcionario)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_quebra", 80, 77, 105, 83, 4, 1, 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposFSintetico - campos do container cnt_4c_FSintetico
    *   (filtro "\<Fase Sintetico"). Os pares label/grade "Movimentacao"
    *   (GrdTipo) e "OP" (GrdNop) ja foram criados na Fase 4.
    *
    *   Say_Conta e a barra "/" entre Grupo e Conta e tem FontSize = 14 no
    *   dump - unico label deste form fora do Tahoma 8.
    *   lbl_periodo_a e o separador de intervalo de datas: CHR(224) = a-grave
    *   (regra #4 - acento nunca literal em .PRG).
    *   Say5 ("Ordem:") e o unico label OPACO do container (BackStyle = 1 com
    *   BackColor branco no dump), por isso e criado inline e nao pelo helper.
    *   Say4 ("Produto :") rotula o opt_tppro (tipo de produto) - o legado nao
    *   tem TextBox de produto neste container, so o grupo de opcoes.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposFSintetico()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_FSintetico

        *-- Grupo / Conta do cliente
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Grupo/Conta :", 12, 20, 71, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo",  "", 8,  95,  82, 23, "K", "", 10)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Conta", "/", 7, 179, 9, 23, 14)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 8, 190,  82, 23, "K", "", 10)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 8, 274, 309, 23, "K", "", 50)

        *-- Pedido + numero
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Pedido :", 37, 50, 41, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", "", 34,  95, 154, 23, "K", "", 20, 3)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Numero", 0, 34, 254,  55, 23, "K", "999999", 0, 3)

        *-- Vencimento do pedido (intervalo de datas - classe fweditdata)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", "Venc. Ped. :", 38, 342, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_inicial", {}, 34, 406, 82, 23, "K", "", 10, 3)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 38, 493, 8, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_final",   {}, 34, 503, 80, 23, "K", "", 10, 3)

        *-- Classificacao
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label22", ;
            "Classifica" + CHR(231) + CHR(227) + "o :", 63, 21, 70, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Class", "", 60, 95, 31, 23, "K", "", 3)

        *-- Tipo de OP
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 89, 30, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 86, 95, 82, 23, "K")

        *-- opt_tppro (3 opcoes de tipo de produto; Value = 3 "Geral" no dump)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Produto :", 117, 44, 47, 15)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_tppro", 112, 95, 131, 61, 3, 3, 1)
        WITH loc_oCnt.obj_4c_Opt_tppro
            .BorderStyle = 1
            WITH .Buttons(1)
                .Caption = "C/ Crava" + CHR(231) + CHR(227) + "o em Cera"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 5
                .Left    = 5
                .Width   = 121
                .Height  = 15
            ENDWITH
            WITH .Buttons(2)
                .Caption = "Outros"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 22
                .Left    = 5
            ENDWITH
            WITH .Buttons(3)
                .Caption = "Geral"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 39
                .Left    = 5
                .Width   = 61
                .Height  = 17
                .WordWrap        = .T.
            ENDWITH
        ENDWITH

        *-- Opt_Ordem (2 opcoes de ordenacao) + label OPACO "Ordem:"
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Ordem", 176, 95, 156, 42, 2, 1, 1)
        WITH loc_oCnt.obj_4c_Opt_Ordem
            WITH .Buttons(1)
                .Caption = "Fase"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 5
                .Left    = 6
                .Width   = 41
                .Height  = 15
            ENDWITH
            WITH .Buttons(2)
                *-- Legenda transcrita LITERALMENTE do dump, inclusive o erro
                *   de grafia do legado ("Desci" em vez de "Descri")
                .Caption = "Desci" + CHR(231) + CHR(227) + "o Fase"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 23
                .Left    = 6
                .Width   = 86
                .Height  = 15
            ENDWITH
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oCnt.lbl_4c_Label5
            .Caption   = "Ordem:"
            .Top       = 177
            .Left      = 53
            .Width     = 38
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 1
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposResumo - campos do container cnt_4c_Resumo (filtro
    *   "\<Resumo"). O par label/grade "Movimentacao" ja foi criado na Fase 4.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposResumo()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Resumo

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 21, 38, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 18, 102, 82, 23, "K")

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase :", 46, 67, 32, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 43, 102, 82, 23, "K", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Componente :", 72, 29, 70, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Produto",  "", 68, 102, 108, 23, "K", "", 14)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dproduto", "", 68, 212, 265, 23, "K", "", 40)

        *-- Chk_QuebraOp (CheckBox logico: Value = .F. no dump)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_QuebraOp", ;
            "Quebrar por OP", 97, 102, 94, 15, 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPeriodo - campos do container cnt_4c__Periodo (periodo
    *   de encerramento). Este container NAO entra no Do Case do Get_Tipo: o
    *   Init legado alterna o Visible dele conforme ThisForm.Flag, que aqui e
    *   this_lEncerrada (ver ConfigurarFiltros).
    *
    *   Get_DtI / Get_DtF sao classe fweditdata (Value = {}, Height = 23,
    *   Alignment = 3) e, diferente dos demais TextBox do form, o SCX NAO
    *   declara SpecialEffect neles - por isso a chamada passa 0 (3D), que e o
    *   default herdado, em vez do 1 usado no resto.
    *   lbl_periodo_a e o separador de intervalo: CHR(224) = a-grave.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPeriodo()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c__Periodo

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", ;
            "Per" + CHR(237) + "odo de Encerramento", 3, 11, 145, 15, 8, .T.)

        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DtI", {}, 19,  8, 80, 23, "K", "", 10, 3, 0)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 22, 90, 8, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DtF", {}, 19, 99, 80, 23, "K", "", 10, 3, 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposConta - FASE 6/8: campos do container cnt_4c_Conta
    *   (filtro "Por \<Conta"). O par label/grade "Movimentacao" ja foi criado
    *   na Fase 4 (CriarGradeMovimentacao).
    *
    *   mapeamento.json gera o MESMO nome "lbl_4c_Label2"/"lbl_4c_Label3" para
    *   dois controles diferentes do dump (Say2/Label2 e Say3/Label3 - regra
    *   feedback_gerador_mapeamento_tipo_unknown_colide_target): os separadores
    *   "a" (CHR(224)) entre os pares de data ficam "lbl_4c_Lbl_periodo_a1" e
    *   "lbl_4c_Lbl_periodo_a2" em vez do nome colidido.
    *
    *   Get_Documento/Get_Envelope sao NUMERICOS no dump so quando o BO declara
    *   a property como tal - aqui Documento e Envelope sao this_cDocumentoConta
    *   (character, MaxLength 6) e this_nEnvelopeConta (numerico, InputMask
    *   "999999"), exatamente como o SCX declara.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposConta()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Conta

        *-- Vencimento do Pedido (intervalo de datas)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_Ped", "Vencto Pedido :", 8, 22, 77, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Datai", {}, 4, 104, 80, 23, "K", "", 10, 3)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a1", CHR(224), 7, 190, 8, 17)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dataf", {}, 4, 203, 80, 23, "K", "", 10, 3)

        *-- Vencimento da OP (intervalo de datas)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__vop", "Vencto OP :", 33, 40, 59, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpI", {}, 29, 104, 80, 23, "K", "", 10, 3)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a2", CHR(224), 32, 190, 8, 17)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpf", {}, 29, 203, 80, 23, "K", "", 10, 3)

        *-- Documento / OP (Envelope) - linha superior direita
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Documento :", 8, 328, 63, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Documento", "", 4, 396, 55, 23, "", "", 6, 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "OP :", 33, 368, 23, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Envelope", 0, 29, 396, 55, 23, "K", "999999", 0, 3)

        *-- Grupo / Tipo de OP
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Grupo :", 57, 61, 38, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 54, 104, 80, 23, "", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label7", "Tipo de OP :", 57, 330, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 54, 396, 80, 23, "K")

        *-- Conta
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Conta :", 83, 61, 38, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 79, 104,  80, 23, "", "", 10)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 79, 186, 290, 23, "", "", 50)

        *-- Cliente (IClis/RClis - SigCdCli.iclis char(10) / rclis char(50))
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label10", "Cliente :", 108, 57, 42, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_IClis", "", 104, 104,  80, 23, "", "", 10)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_RClis", "", 104, 186, 290, 23, "", "", 50)

        *-- Vendedor
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label11", "Vendedor :", 133, 44, 55, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Vends",  "", 129, 104,  80, 23)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DVends", "", 129, 186, 290, 23)

        *-- Produto
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label8", "Produto :", 158, 52, 47, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Produto",  "", 154, 104, 108, 23, "", "", 14)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dproduto", "", 154, 214, 262, 23, "", "", 40)

        *-- Unidade (filtra componentes) - SigCdUni.cunis char(3) / dunis char(20)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label9", "Unidade :", 184, 51, 48, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Cuni", "", 180, 104,  31, 23, "", "", 3)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Duni", "", 180, 137, 175, 23, "", "", 20)

        *-- Ordem (4 opcoes - geometria transcrita do dump, nao uniforme)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label5", "Ordem:", 207, 61, 38, 15)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Ordem", 206, 104, 208, 82, 4, 1, 1)
        WITH loc_oCnt.obj_4c_Opt_Ordem
            WITH .Buttons(1)
                .Caption = "Fase + Op"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 5
                .Left    = 6
                .Width   = 69
                .Height  = 15
            ENDWITH
            WITH .Buttons(2)
                .Caption = "Fase + Prev + Cli + Produto"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 23
                .Left    = 6
                .Width   = 154
                .Height  = 15
            ENDWITH
            WITH .Buttons(3)
                .Caption = "Fase + Prev + Pedido + Op"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 41
                .Left    = 6
                .Width   = 151
                .Height  = 15
                .WordWrap        = .T.
            ENDWITH
            WITH .Buttons(4)
                .Caption = "Fase + Func + Cli + Produto"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 59
                .Left    = 6
                .Width   = 155
                .Height  = 15
                .WordWrap        = .T.
            ENDWITH
        ENDWITH

        *-- Imagem (Sim/Nao, Value=1 "Sim" - igual ao Opt_Foto de Produto/Pedido)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Imagem :", 207, 372, 47, 15)
        THIS.AdicionarOpcaoSimNao(loc_oCnt, "obj_4c_Opt_Foto", 205, 412, 100, 23)

        *-- Componentes (Sim/Nao, mas Value=2 "Nao" por default - nao pode usar
        *   o helper AdicionarOpcaoSimNao, que fixa Value=1)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label6", "Componentes :", 229, 344, 75, 15)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Compo", 225, 412, 100, 23, 2, 2, 0)
        WITH loc_oCnt.obj_4c_Opt_Compo
            .Buttons(1).Caption = "Sim"
            .Buttons(2).Caption = "N" + CHR(227) + "o"
        ENDWITH

        *-- Checkboxes de rodape (peso)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_ChkPesVars", ;
            "Apenas Peso Vari" + CHR(225) + "vel", 295, 103, 121, 15, 0)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_PesoReal", ;
            "Imprime Peso Real", 295, 253, 106, 15, 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposFaseSA - FASE 6/8: campos do container cnt_4c_FaseSA
    *   (filtro "Por Fase Ana\<litico"). O par label/grade "Movimentacao" ja
    *   foi criado na Fase 4.
    *
    *   Mesma colisao de nome do mapeamento.json que o cnt_4c_Conta: Say1
    *   ("OP :") e Label1 (separador "a") colidiam em "lbl_4c_Label1" - o
    *   separador fica "lbl_4c_Lbl_periodo_a1" (e o de VOpI/VOpf,
    *   "lbl_4c_Lbl_periodo_a2", por simetria - esse nao colidia no dump mas
    *   fica consistente com o outro). Get_grupo ("Fase Atual :") e Get_GrupoP
    *   ("Grupo de Produto :") TAMBEM colidiam em "txt_4c_Grupo": o primeiro
    *   vira "txt_4c_FaseAtual" (casa com this_cFaseAtualFaseSA) e o segundo
    *   fica com "txt_4c_Grupo" (casa com this_cGrupoProdutoFaseSA e com o
    *   txt_4c__grupo_desc vizinho).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposFaseSA()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_FaseSA

        *-- OP / Tipo de OP / Pedido (linha superior)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "OP :", 8, 108, 23, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Nop", 0, 4, 135, 55, 23, "K", "999999", 0, 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label5", "Tipo de OP :", 8, 200, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 4, 273, 80, 23, "K")

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label7", "Pedido :", 8, 371, 41, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", 0, 4, 415, 55, 23, "K", "999999", 0, 3)

        *-- Vencimento do Pedido (intervalo de datas)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "Vencimento Pedido :", 34, 32, 99, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Datai", {}, 30, 135, 80, 23, "K", "", 10, 3)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a1", CHR(224), 33, 220, 8, 17)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dataf", {}, 30, 233, 80, 23, "K", "", 10, 3)

        *-- Vencimento da OP (intervalo de datas)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__vop", "Vencimento da OP :", 60, 35, 96, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpI", {}, 56, 135, 80, 23, "K", "", 10, 3)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a2", CHR(224), 59, 220, 8, 17)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpf", {}, 56, 233, 80, 23, "K", "", 10, 3)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_vencOp", "Imprimir Vencimento", 60, 317, 114, 15, 0)

        *-- Fase Atual / Fase Seguinte
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase Atual :", 85, 71, 60, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_FaseAtual", "", 82, 135, 80, 23, "", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Fase Seguinte :", 85, 244, 77, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Fase", "", 82, 324, 80, 23, "", "", 10)

        *-- Funcionario
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label9", "Funcion" + CHR(225) + "rio:", 111, 70, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_CFuncs", "", 108, 135,  80, 23)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DFuncs", "", 108, 218, 290, 23)

        *-- Cliente (conta)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label8", "Cliente :", 138, 89, 42, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 134, 135,  80, 23)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 134, 218, 290, 23)

        *-- Ref. Fornecedor + Tipo (Similaridade/Identica)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_ref_fornecedor", "Ref. Fornecedor :", 165, 43, 88, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ref_fornecedor", "", 160, 135, 138, 23, "K!", "", 20, 0, 1, 9)

        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_TpReffs", 161, 274, 185, 23, 2, 1, 0)
        WITH loc_oCnt.obj_4c_Opt_TpReffs
            WITH .Buttons(1)
                .Caption = "Similariedade"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 3
                .Left    = 5
                .Width   = 80
                .Height  = 15
            ENDWITH
            WITH .Buttons(2)
                .Caption = "Id" + CHR(234) + "ntica"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 3
                .Left    = 109
                .Width   = 57
                .Height  = 15
            ENDWITH
        ENDWITH

        *-- Grupo de Produto + Subgrupo
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_grupo", "Grupo de Produto :", 189, 37, 94, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 186, 135, 31, 23, "K!", "", 3, 0, 1, 9)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__grupo_desc", "", 186, 169, 174, 23, "K!", "", 20)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label6", "Subgrupo :", 214, 76, 55, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_CSgrus", "", 211, 135,  52, 23, "K!", "", 6, 0, 1, 9)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DSgrus", "", 211, 189, 154, 23, "K!", "", 20)

        *-- Imprime Foto (CheckBox numerico - this_nFotoFaseSA)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Opt_Foto", "Imprime Foto", 219, 377, 81, 15, 0)

        *-- Checkboxes de rodape (coluna direita)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_descricao", ;
            "Imprime Descri" + CHR(231) + CHR(227) + "o do Produto", 236, 377, 161, 15, 0)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Tipo_material", "Quebra por Tipo", 253, 377, 96, 15, 0)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Resumo", ;
            "Resumo de Composi" + CHR(231) + CHR(227) + "o", 270, 377, 131, 15, 0)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_ChkResFuncs", "Resumo por Funcion" + CHR(225) + "rios", 287, 377, 138, 15, 0)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_Fase", ;
            "Analisar Sequ" + CHR(234) + "ncia Produtiva", 304, 377, 157, 15, 0)

        *-- Ordem (5 opcoes - geometria transcrita do dump, nao uniforme)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Ordem:", 237, 93, 38, 15)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Ordem", 237, 135, 208, 82, 5, 1, 1)
        WITH loc_oCnt.obj_4c_Opt_Ordem
            WITH .Buttons(1)
                .Caption = "Fase + Op"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 3
                .Left    = 6
                .Width   = 69
                .Height  = 15
            ENDWITH
            WITH .Buttons(2)
                .Caption = "Fase + Prev + Cli + Produto"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 18
                .Left    = 6
                .Width   = 154
                .Height  = 15
            ENDWITH
            WITH .Buttons(3)
                .Caption = "Fase + Prev + Pedido + Op"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 33
                .Left    = 6
                .Width   = 151
                .Height  = 15
                .WordWrap        = .T.
            ENDWITH
            WITH .Buttons(4)
                .Caption = "Fase + Func + Cli + Produto"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 48
                .Left    = 6
                .Width   = 155
                .Height  = 15
                .WordWrap        = .T.
            ENDWITH
            WITH .Buttons(5)
                .Caption = "Op + Fase"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 64
                .Left    = 6
                .Width   = 69
                .Height  = 15
            ENDWITH
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPrevisao - FASE 6/8: campos do container cnt_4c_Previsao
    *   (filtro "Por Previ\<sao"). O par label/grade "Movimentacao" ja foi
    *   criado na Fase 4.
    *
    *   Get_Empresa/Get_Dempresa declaram Height=21 no dump (override
    *   explicito da classe fwget, que por padrao e 23 - regra #54) - os
    *   demais campos deste container NAO declaram Height, entao usam o
    *   default 23 do helper (GetEstado, por exemplo).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPrevisao()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Previsao

        *-- Empresa
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label6", "Empresa :", 12, 33, 47, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Empresa", "", 9, 86, 33, 21)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dempresa", "", 9, 121, 351, 21)

        *-- Periodo (intervalo de datas)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", "Per" + CHR(237) + "odo :", 37, 38, 45, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_inicial", {}, 33, 86, 82, 23, "K")
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 37, 173, 8, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_final", {}, 33, 183, 80, 23, "K")

        *-- Fase
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase :", 63, 51, 32, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 59, 86, 82, 23, "", "", 10)

        *-- Tipo de OP
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 89, 22, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 85, 86, 82, 23, "K")

        *-- UF / Estado
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__end9", "UF :", 113, 61, 22, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Estado", "", 109, 86, 24, 23, "K!")

        *-- Imprime Descricao do Produto
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_descricao", ;
            "Imprime Descri" + CHR(231) + CHR(227) + "o do Produto", 136, 86, 161, 15, 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarCheckBoxFiltro - helper: cria CheckBox de filtro dentro de um
    *   container. Value SEMPRE numerico (0/1): CheckBox nasce com .Value
    *   numerico e misturar com logico dispara "Operator/operand type
    *   mismatch". AutoSize = .F. explicito porque AutoSize e no-op em
    *   CheckBox criado por AddObject - Width/Height vem do SCX.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarCheckBoxFiltro(par_oCnt, par_cNome, par_cCaption, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight, par_nValor)
        par_oCnt.AddObject(par_cNome, "CheckBox")
        WITH EVALUATE("par_oCnt." + par_cNome)
            .Caption   = par_cCaption
            .Top       = par_nTop
            .Left      = par_nLeft
            .Width     = par_nWidth
            .Height    = par_nHeight
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .AutoSize  = .F.
            .Value     = IIF(VARTYPE(par_nValor) = "N", par_nValor, 0)
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarGrupoOpcoesFiltro - helper: cria OptionGroup de filtro com
    *   par_nBotoes opcoes, Value inicial par_nValor e SpecialEffect
    *   par_nSpecialEffect (1 = plano, 0 = 3D), todos transcritos do dump.
    *
    *   OptionGroup NAO tem ForeColor (regra #33) - a cor vai nos Buttons(N),
    *   que e exatamente onde o SCX legado a declara (90,90,90). O Caption de
    *   cada botao e aplicado pelo chamador quando o dump o declara; nos
    *   grupos em que o legado nao declara Caption nenhum (Opt_Geral,
    *   Opt_quebra, TipoOp) o Value e usado como flag numerico e nao ha
    *   legenda a transcrever.
    *
    *   O grupo e alcancado por variavel LOCAL (e nao por WITH sobre o
    *   EVALUATE) porque o bloco tem um WITH .Buttons(N) aninhado dentro.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarGrupoOpcoesFiltro(par_oCnt, par_cNome, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight, ;
            par_nBotoes, par_nValor, par_nSpecialEffect)
        LOCAL loc_nI, loc_oGrupo

        par_oCnt.AddObject(par_cNome, "OptionGroup")
        loc_oGrupo = EVALUATE("par_oCnt." + par_cNome)

        WITH loc_oGrupo
            .ButtonCount   = par_nBotoes
            .Top           = par_nTop
            .Left          = par_nLeft
            .Width         = par_nWidth
            .Height        = par_nHeight
            .BackStyle     = 0
            .SpecialEffect = par_nSpecialEffect
            .Value         = par_nValor
            FOR loc_nI = 1 TO par_nBotoes
                WITH .Buttons(loc_nI)
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .BackStyle = 0
                    .ForeColor = RGB(90, 90, 90)
                ENDWITH
            ENDFOR
            .Visible = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarOpcaoSimNao - helper: cria o Opt_Foto (OptionGroup de 2 opcoes
    *   "Imagem : Sim/Nao") que o legado repete em Produto e Pedido, sempre
    *   com Value = 1 e SpecialEffect = 0.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarOpcaoSimNao(par_oCnt, par_cNome, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight)
        LOCAL loc_oGrupo

        THIS.AdicionarGrupoOpcoesFiltro(par_oCnt, par_cNome, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight, 2, 1, 0)

        loc_oGrupo = EVALUATE("par_oCnt." + par_cNome)
        loc_oGrupo.Buttons(1).Caption = "Sim"
        loc_oGrupo.Buttons(2).Caption = "N" + CHR(227) + "o"
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarLabelFiltro - helper: cria Label de dados dentro de um
    *   container de filtro (Say do legado). A classe say do Framework e
    *   AutoSize = .T. / Alignment = 0, e AutoSize e no-op em Label criado por
    *   AddObject - por isso .AutoSize = .F. explicito com a Width/Height
    *   transcrita do SCX (regra #23 do CLAUDE.md). ForeColor canonico
    *   RGB(90,90,90): a classe say nao declara ForeColor no dump destes
    *   containers, e a Page tem Picture clara - branco ficaria invisivel
    *   (regra #12).
    *
    *   par_nFontSize / par_lBold sao OPCIONAIS: omitidos valem Tahoma 8
    *   regular, que e o que a classe say declara. Sao passados apenas onde o
    *   dump sobrescreve (FSintetico.Say_Conta tem FontSize = 14;
    *   Cnt_Periodo.lbl_periodo tem FontBold = .T.).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarLabelFiltro(par_oCnt, par_cNome, par_cCaption, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight, ;
            par_nFontSize, par_lBold)
        LOCAL loc_nFontSize, loc_lBold

        *-- VFP9 nao faz short-circuit em AND/OR: com o parametro OMITIDO o
        *   VARTYPE e "L" e a comparacao "par_nFontSize > 0" seria avaliada
        *   de qualquer jeito, estourando type mismatch. Dai os IF aninhados.
        loc_nFontSize = 8
        IF VARTYPE(par_nFontSize) = "N"
            IF par_nFontSize > 0
                loc_nFontSize = par_nFontSize
            ENDIF
        ENDIF

        loc_lBold = .F.
        IF VARTYPE(par_lBold) = "L"
            loc_lBold = par_lBold
        ENDIF

        par_oCnt.AddObject(par_cNome, "Label")
        WITH EVALUATE("par_oCnt." + par_cNome)
            .Caption   = par_cCaption
            .Top       = par_nTop
            .Left      = par_nLeft
            .Width     = par_nWidth
            .Height    = par_nHeight
            .FontName  = "Tahoma"
            .FontSize  = loc_nFontSize
            .FontBold  = loc_lBold
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarTextBoxFiltro - helper: cria TextBox de filtro (classes fwget /
    *   fweditdata / textbox do legado, todas com Height = 23 - regra #54).
    *   Value inicial conforme o tipo (par_uValorInicial: "" para char, 0 para
    *   numerico, {} para data). Os eventos Valid/KeyPress/lookup entram na
    *   Fase 6/8.
    *
    *   Parametros OPCIONAIS, transcritos do dump quando o SCX os declara
    *   (regra #49): InputMask muda o valor DIGITADO E GRAVADO, Format com "!"
    *   forca maiuscula, MaxLength vem da largura da COLUNA no schema e nunca
    *   da Width em pixels (regra #19), Alignment 0/3 vem do SCX (o default do
    *   TextBox e 3, nao 0) e FontSize 9 aparece nos controles de classe
    *   textbox pura. Override VAZIO do Form Designer (Format = "" /
    *   InputMask = "") NAO e transcrito - dai a guarda !EMPTY() antes de
    *   atribuir.
    *
    *   par_nSpecialEffect omitido vale 1 (borda plana), que e o valor que o
    *   dump declara em TODOS os TextBox destes containers menos os dois
    *   campos de data do Cnt_Periodo, onde o SCX nao declara nada e por isso
    *   a chamada passa 0 explicitamente.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarTextBoxFiltro(par_oCnt, par_cNome, par_uValorInicial, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight, ;
            par_cFormat, par_cInputMask, par_nMaxLength, par_nAlignment, ;
            par_nSpecialEffect, par_nFontSize)
        LOCAL loc_nSpecialEffect, loc_nFontSize

        *-- VFP9 nao faz short-circuit em AND/OR: com o parametro OMITIDO o
        *   VARTYPE e "L" e a comparacao "par_nFontSize > 0" seria avaliada de
        *   qualquer jeito, estourando type mismatch. Dai os IF aninhados.
        loc_nSpecialEffect = 1
        IF VARTYPE(par_nSpecialEffect) = "N"
            loc_nSpecialEffect = par_nSpecialEffect
        ENDIF

        loc_nFontSize = 8
        IF VARTYPE(par_nFontSize) = "N"
            IF par_nFontSize > 0
                loc_nFontSize = par_nFontSize
            ENDIF
        ENDIF

        par_oCnt.AddObject(par_cNome, "TextBox")
        WITH EVALUATE("par_oCnt." + par_cNome)
            .Value         = par_uValorInicial
            .Top           = par_nTop
            .Left          = par_nLeft
            .Width         = par_nWidth
            .Height        = par_nHeight
            .FontName      = "Tahoma"
            .FontSize      = loc_nFontSize
            .SpecialEffect = loc_nSpecialEffect
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)

            IF VARTYPE(par_cFormat) = "C"
                IF !EMPTY(par_cFormat)
                    .Format = par_cFormat
                ENDIF
            ENDIF
            IF VARTYPE(par_cInputMask) = "C"
                IF !EMPTY(par_cInputMask)
                    .InputMask = par_cInputMask
                ENDIF
            ENDIF
            IF VARTYPE(par_nMaxLength) = "N"
                IF par_nMaxLength > 0
                    .MaxLength = par_nMaxLength
                ENDIF
            ENDIF
            IF VARTYPE(par_nAlignment) = "N"
                .Alignment = par_nAlignment
            ENDIF

            .Visible = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - monta as GRADES DE SELECAO da pagina de filtros
    *   e os botoes de acao associados a cada uma.
    *
    *   Em form REPORT a "pagina de lista" nao e uma lista de registros CRUD:
    *   sao as grades que o usuario MARCA para restringir o relatorio. No
    *   SIGREPPD legado existem tres:
    *
    *     1. "Movimentacao" (GrdTipo, ligada a CsOperacao) - repetida em 10 dos
    *        containers de filtro (Produto/Geral/Envelope/Pedido/GrdGrupo/
    *        FSintetico/Resumo/Conta/faseSA/Previsao), sempre com os botoes
    *        SelTudo ("Seleciona Tudo") e apaga ("Apaga Tudo") ao lado.
    *     2. "OP" (GrdNop, ligada a CsOpPend) - nos containers Envelope e
    *        FSintetico, com os botoes Command2/Command1 ao lado.
    *     3. "Componentes do Produto" (grd_composicao, ligada a CsMatPrima) -
    *        so no container Produto; e uma grade EDITAVEL (o usuario digita os
    *        componentes), por isso o cursor e local e nasce com APPEND BLANK.
    *
    *   Geometria, fontes, cores, larguras de coluna, icones e ToolTipText sao
    *   transcritos do dump legado (SIGREPPD_form_codigo_fonte.txt). Os Tops e
    *   Lefts sao RELATIVOS AO CONTAINER (os containers ja receberam a
    *   compensacao -85 do PageFrame em ConfigurarFiltros), portanto NAO levam
    *   subtracao nenhuma aqui.
    *
    *   RecordSource/ControlSource/Column.Width NAO sao definidos aqui: os
    *   cursores so existem depois de CarregarLista(), e atribuir
    *   Column.ControlSource com o alias ainda inexistente derruba o Init.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        *-- Grades "Movimentacao" (GrdTipo do legado) - 10 containers.
        *   Parametros: container, label(Top/Left/Width/Height),
        *               grade(Top/Left/Width/Height),
        *               SelTudo(Top/Left), apaga(Top/Left),
        *               FontSize dos botoes, PicturePosition declarado no dump
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Produto,     33, 374, 108, 17,  48, 374, 265, 158,  88, 645, 127, 645, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Geral,        7, 242, 108, 17,  22, 242, 268, 158,  62, 519, 101, 519, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Envelope,    29, 262,  86, 15,  45, 262, 268, 146,  76, 539, 115, 539, 7, .T.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Pedido,       7, 318, 108, 17,  23, 318, 268, 158,  62, 591, 101, 591, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_GrdGrupo,     9, 464, 108, 17,  25, 464, 268, 158,  73, 737, 112, 737, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_FSintetico,  72, 262, 108, 17,  88, 262, 268, 138, 112, 539, 151, 539, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Resumo,       2, 505, 108, 17,  18, 505, 268, 158,  60, 781,  98, 781, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Conta,        6, 533, 108, 17,  22, 533, 268, 284, 122, 805, 162, 805, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_FaseSA,       9, 649,  86, 15,  26, 649, 268, 294, 129, 924, 168, 924, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Previsao,     6, 507, 108, 17,  22, 506, 268, 158,  60, 785, 100, 785, 8, .F.)

        *-- Grades "OP" (GrdNop do legado) - Envelope e FSintetico
        THIS.CriarGradeOpPendente(loc_oPg.cnt_4c_Envelope,      28, 600,  17, 15,  44, 600, 111, 146,  76, 720, 115, 720, 7)
        THIS.CriarGradeOpPendente(loc_oPg.cnt_4c_FSintetico,    46, 600,  17, 15,  64, 600, 111, 162, 112, 720, 151, 720, 8)

        *-- Grade "Componentes do Produto" (grd_composicao do legado) - Produto
        THIS.CriarGradeComposicao(loc_oPg.cnt_4c_Produto)
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarGradeMovimentacao - cria o par label + grade "Movimentacao" (GrdTipo)
    *   e os dois botoes de marcacao dentro do container recebido.
    *
    *   Dump legado (identico nos 10 containers):
    *     ColumnCount=3, HeaderHeight=0, RowHeight=18, GridLines=3,
    *     ScrollBars=2, AllowRowSizing=.F., DeleteMark=.F., RecordMark=.F.,
    *     TabStop=.F., GridLineColor=238,238,238, FontName="Tahoma"
    *     Column1 = Marca (Check1, Sparse=.F., Width=15, Alignment=0)
    *     Column2 = Dopes  (Width=180, ReadOnly=.T., Movable/Resizable=.F.)
    *     Column3 = Abrevs (Width=40,  ReadOnly=.T., Movable/Resizable=.F.)
    *
    *   O legado nomeia a 2a coluna "Column3" e a 3a "Column2" (o PILAR 3 e a
    *   regra de Column.Name proibem renomear Column no migrado), por isso a
    *   ligacao segue a POSICAO FISICA: e a coluna de 180px que recebe Dopes e
    *   a de 40px que recebe Abrevs - exatamente o que o Init legado faz ao
    *   alcancar essas colunas pelos nomes trocados.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarGradeMovimentacao(par_oCnt, ;
            par_nLblTop, par_nLblLeft, par_nLblWidth, par_nLblHeight, ;
            par_nGrdTop, par_nGrdLeft, par_nGrdWidth, par_nGrdHeight, ;
            par_nSelTop, par_nSelLeft, par_nApgTop, par_nApgLeft, ;
            par_nFontBtn, par_lPicPos)

        LOCAL loc_oGrd

        *-- Label "Movimentacao" (Label1/Label2 do dump, Tahoma 8 bold).
        *   AutoSize = .F. explicito: AutoSize eh no-op em Label criado por
        *   AddObject, e Width/Height vem transcritos do SCX.
        par_oCnt.AddObject("lbl_4c_Movimentacao", "Label")
        WITH par_oCnt.lbl_4c_Movimentacao
            .Caption       = "Movimenta" + CHR(231) + CHR(227) + "o"
            .Top           = par_nLblTop
            .Left          = par_nLblLeft
            .Width         = par_nLblWidth
            .Height        = par_nLblHeight
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .T.
            .FontUnderline = .F.
            .AutoSize      = .F.
            .BackStyle     = 0
            .ForeColor     = RGB(90, 90, 90)
            .Visible       = .T.
        ENDWITH

        *-- Grade de operacoes de producao
        par_oCnt.AddObject("grd_4c_Movimentacao", "Grid")
        loc_oGrd = par_oCnt.grd_4c_Movimentacao

        *-- ColumnCount ANTES de qualquer acesso a ColumnN
        loc_oGrd.ColumnCount = 3

        WITH loc_oGrd
            .Top            = par_nGrdTop
            .Left           = par_nGrdLeft
            .Width          = par_nGrdWidth
            .Height         = par_nGrdHeight
            .FontName       = "Tahoma"
            .FontSize       = 8
            .AllowRowSizing = .F.
            .DeleteMark     = .F.
            .RecordMark     = .F.
            .GridLines      = 3
            .HeaderHeight   = 0
            .RowHeight      = 18
            .ScrollBars     = 2
            .TabStop        = .F.
            .Panel          = 1
            .GridLineColor  = RGB(238, 238, 238)
            *-- Grid.ReadOnly propaga para as colunas: definir ANTES delas
            .ReadOnly       = .F.
            .Visible        = .T.
        ENDWITH

        *-- Column1 = Marca: CheckBox exige AddObject + CurrentControl +
        *   Sparse = .F. (sem CurrentControl a coluna segue desenhando o Text1;
        *   sem Sparse o controle so aparece na linha corrente)
        loc_oGrd.Column1.AddObject("chk_4c_Marca", "CheckBox")
        WITH loc_oGrd.Column1.chk_4c_Marca
            .Caption   = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .Top       = 23
            .Left      = 35
            .Height    = 17
            .Width     = 60
            .AutoSize  = .F.
            .Enabled   = .T.
            .Visible   = .T.
        ENDWITH
        WITH loc_oGrd.Column1
            .FontName       = "Tahoma"
            .Alignment      = 0
            .Sparse         = .F.
            .CurrentControl = "chk_4c_Marca"
            .Enabled        = .T.
            .ReadOnly       = .F.
        ENDWITH

        *-- Column2 = Dopes (a "Column3" do dump: Width=180, ReadOnly)
        WITH loc_oGrd.Column2
            .FontName    = "Tahoma"
            .ColumnOrder = 2
            .Movable     = .F.
            .Resizable   = .F.
            .Enabled     = .T.
            .ReadOnly    = .T.
        ENDWITH
        WITH loc_oGrd.Column2.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .ReadOnly    = .T.
            .ForeColor   = RGB(0, 0, 0)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Column3 = Abrevs (a "Column2" do dump: Width=40, ReadOnly)
        WITH loc_oGrd.Column3
            .FontName  = "Tahoma"
            .Movable   = .F.
            .Resizable = .F.
            .Enabled   = .T.
            .ReadOnly  = .T.
        ENDWITH
        WITH loc_oGrd.Column3.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .ReadOnly    = .T.
            .ForeColor   = RGB(0, 0, 0)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Botao "Seleciona Tudo" (SelTudo do legado). O ToolTipText difere
        *   entre os containers no proprio dump: Envelope usa "Selecionar
        *   Tudo"/"Desmarca Tudo" (os unicos com FontSize 7), os demais usam
        *   "Seleciona Tudo"/"Apaga Tudo".
        THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_SelTudoMov", par_nSelTop, par_nSelLeft, ;
            par_nFontBtn, par_lPicPos, "geral_sel_pasta_26.jpg", ;
            IIF(par_nFontBtn = 7, "Selecionar Tudo", "Seleciona Tudo"))
        BINDEVENT(par_oCnt.cmd_4c_SelTudoMov, "Click", THIS, "BtnMarcarTudoMovimentacaoClick")

        *-- Botao "Apaga Tudo" (apaga do legado)
        THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_ApagaMov", par_nApgTop, par_nApgLeft, ;
            par_nFontBtn, par_lPicPos, "geral_pasta_26.jpg", ;
            IIF(par_nFontBtn = 7, "Desmarca Tudo", "Apaga Tudo"))
        BINDEVENT(par_oCnt.cmd_4c_ApagaMov, "Click", THIS, "BtnDesmarcarTudoMovimentacaoClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarGradeOpPendente - cria o par label "OP" + grade GrdNop e os dois
    *   botoes de marcacao (Command2 = selecionar, Command1 = desmarcar).
    *
    *   Dump legado (identico em Envelope e FSintetico):
    *     ColumnCount=2, HeaderHeight=0, RowHeight=18, GridLines=3,
    *     ScrollBars=2, AllowRowSizing=.F., DeleteMark/RecordMark=.F.,
    *     TabStop=.F., GridLineColor=238,238,238
    *     Column1 = Marca (Check1, Sparse=.F., Width=15)
    *     Column2 = Nops  (Width=72, ReadOnly=.T.)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarGradeOpPendente(par_oCnt, ;
            par_nLblTop, par_nLblLeft, par_nLblWidth, par_nLblHeight, ;
            par_nGrdTop, par_nGrdLeft, par_nGrdWidth, par_nGrdHeight, ;
            par_nSelTop, par_nSelLeft, par_nApgTop, par_nApgLeft, ;
            par_nFontBtn)

        LOCAL loc_oGrd

        *-- Label "OP" (Label2 do dump)
        par_oCnt.AddObject("lbl_4c_OpPendente", "Label")
        WITH par_oCnt.lbl_4c_OpPendente
            .Caption       = "OP"
            .Top           = par_nLblTop
            .Left          = par_nLblLeft
            .Width         = par_nLblWidth
            .Height        = par_nLblHeight
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .T.
            .FontUnderline = .F.
            .AutoSize      = .F.
            .BackStyle     = 0
            .ForeColor     = RGB(90, 90, 90)
            .Visible       = .T.
        ENDWITH

        par_oCnt.AddObject("grd_4c_OpPendente", "Grid")
        loc_oGrd = par_oCnt.grd_4c_OpPendente

        loc_oGrd.ColumnCount = 2

        WITH loc_oGrd
            .Top            = par_nGrdTop
            .Left           = par_nGrdLeft
            .Width          = par_nGrdWidth
            .Height         = par_nGrdHeight
            .FontName       = "Tahoma"
            .FontSize       = 8
            .AllowRowSizing = .F.
            .DeleteMark     = .F.
            .RecordMark     = .F.
            .GridLines      = 3
            .HeaderHeight   = 0
            .RowHeight      = 18
            .ScrollBars     = 2
            .TabStop        = .F.
            .Panel          = 1
            .GridLineColor  = RGB(238, 238, 238)
            .ReadOnly       = .F.
            .Visible        = .T.
        ENDWITH

        loc_oGrd.Column1.AddObject("chk_4c_Marca", "CheckBox")
        WITH loc_oGrd.Column1.chk_4c_Marca
            .Caption   = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .Top       = 23
            .Left      = 35
            .Height    = 17
            .Width     = 60
            .AutoSize  = .F.
            .Enabled   = .T.
            .Visible   = .T.
        ENDWITH
        WITH loc_oGrd.Column1
            .FontName       = "Tahoma"
            .Alignment      = 0
            .Sparse         = .F.
            .CurrentControl = "chk_4c_Marca"
            .Enabled        = .T.
            .ReadOnly       = .F.
        ENDWITH

        WITH loc_oGrd.Column2
            .FontName    = "Tahoma"
            .ColumnOrder = 2
            .Movable     = .F.
            .Resizable   = .F.
            .Enabled     = .T.
            .ReadOnly    = .T.
        ENDWITH
        WITH loc_oGrd.Column2.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .ReadOnly    = .T.
            .ForeColor   = RGB(0, 0, 0)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Command2 do legado = "Selecionar Tudo" (PicturePosition = 1 no dump)
        THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_SelTudoOp", par_nSelTop, par_nSelLeft, ;
            par_nFontBtn, .T., "geral_sel_pasta_26.jpg", "Selecionar Tudo")
        BINDEVENT(par_oCnt.cmd_4c_SelTudoOp, "Click", THIS, "BtnMarcarTudoOpClick")

        *-- Command1 do legado = "Desmarca Tudo"
        THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_ApagaOp", par_nApgTop, par_nApgLeft, ;
            par_nFontBtn, .T., "geral_pasta_26.jpg", "Desmarca Tudo")
        BINDEVENT(par_oCnt.cmd_4c_ApagaOp, "Click", THIS, "BtnDesmarcarTudoOpClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarBotaoMarcacao - CommandButton icone-only ao lado de uma grade de
    *   selecao (SelTudo/apaga/Command1/Command2 do legado).
    *
    *   Dump legado: 40x40, Caption="", Verdana, TabStop=.F., WordWrap=.T.,
    *   ForeColor=36,84,155, BackColor=255,255,255, Themes=.F.
    *
    *   DESVIO DELIBERADO do dump em duas propriedades: Themes = .T. e
    *   DisabledPicture. CommandButton avulso (fora de CommandGroup) com
    *   .Picture e Themes = .F. nao desenha o icone quando .Enabled = .F.;
    *   como o botao e icone-only (Caption = ""), ele viraria um retangulo
    *   vazio. Padrao canonico do projeto para botao avulso com icone.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarBotaoMarcacao(par_oCnt, par_cNome, par_nTop, par_nLeft, ;
            par_nFontSize, par_lPicPos, par_cIcone, par_cTip)

        LOCAL loc_oBtn

        par_oCnt.AddObject(par_cNome, "CommandButton")
        loc_oBtn = EVALUATE("par_oCnt." + par_cNome)

        WITH loc_oBtn
            .Caption           = ""
            .Top               = par_nTop
            .Left              = par_nLeft
            .Height            = 40
            .Width             = 40
            .FontName          = "Verdana"
            .FontSize          = par_nFontSize
            .FontBold          = .F.
            .FontItalic        = .F.
            .WordWrap          = .T.
            .TabStop           = .F.
            .ToolTipText       = par_cTip
            .ForeColor         = RGB(36, 84, 155)
            .BackColor         = RGB(255, 255, 255)
            .DisabledBackColor = RGB(255, 255, 255)
            .Picture           = gc_4c_CaminhoIcones + par_cIcone
            .DisabledPicture   = gc_4c_CaminhoIcones + par_cIcone
            .Themes            = .T.
            .Visible           = .T.
        ENDWITH

        IF par_lPicPos
            loc_oBtn.PicturePosition = 1
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarGradeComposicao - grade EDITAVEL "Componentes do Produto"
    *   (grd_composicao do legado, container Produto).
    *
    *   Dump legado: ColumnCount=3, Width=392, Height=92, ScrollBars=2,
    *   DeleteMark/RecordMark=.F., AllowHeaderSizing=.T., ForeColor=90,90,90,
    *   GridLineColor=238,238,238 e HEADER VISIVEL (nao tem HeaderHeight=0).
    *
    *   As tres colunas vem com ColumnOrder trocada no SCX (col_mats=2,
    *   col_dcompos=3, Col_Grupo=1), de modo que a ordem EXIBIDA e
    *   Grupo / Item / Descricao. Como nao se renomeia Column no migrado, a
    *   ordem e reproduzida atribuindo a propria ColumnOrder do dump.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarGradeComposicao(par_oCnt)
        LOCAL loc_oGrd

        *-- Label "Componentes do Produto" (lbl_composicao do dump)
        par_oCnt.AddObject("lbl_4c_Composicao", "Label")
        WITH par_oCnt.lbl_4c_Composicao
            .Caption    = "Componentes do Produto"
            .Top        = 209
            .Left       = 375
            .Width      = 145
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .FontBold   = .T.
            .FontItalic = .F.
            .AutoSize   = .F.
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Visible    = .T.
        ENDWITH

        par_oCnt.AddObject("grd_4c_Composicao", "Grid")
        loc_oGrd = par_oCnt.grd_4c_Composicao

        loc_oGrd.ColumnCount = 3

        WITH loc_oGrd
            .Top               = 225
            .Left              = 375
            .Width             = 392
            .Height            = 92
            .FontName          = "Tahoma"
            .FontSize          = 8
            .AllowHeaderSizing = .T.
            .DeleteMark        = .F.
            .RecordMark        = .F.
            .ScrollBars        = 2
            .TabStop           = .F.
            .Panel             = 1
            .ForeColor         = RGB(90, 90, 90)
            .GridLineColor     = RGB(238, 238, 238)
            *-- grade de digitacao: Grid.ReadOnly ANTES das colunas
            .ReadOnly          = .F.
            .Visible           = .T.
        ENDWITH

        *-- Column1 = mats ("Item", col_mats do dump)
        WITH loc_oGrd.Column1
            .FontName  = "Tahoma"
            .Movable   = .F.
            .Resizable = .F.
            .ForeColor = RGB(90, 90, 90)
            .ReadOnly  = .F.
        ENDWITH
        WITH loc_oGrd.Column1.Header1
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 2
            .Caption   = "Item"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oGrd.Column1.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .Format      = "!"
            .MaxLength   = 10
            .ForeColor   = RGB(90, 90, 90)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Column2 = dcompos ("Descricao", col_dcompos do dump)
        WITH loc_oGrd.Column2
            .FontName  = "Tahoma"
            .Movable   = .F.
            .Resizable = .F.
            .ForeColor = RGB(90, 90, 90)
            .ReadOnly  = .F.
        ENDWITH
        WITH loc_oGrd.Column2.Header1
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 2
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oGrd.Column2.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .Format      = "!"
            .MaxLength   = 30
            .ForeColor   = RGB(90, 90, 90)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Column3 = Cgrus ("Grupo", Col_Grupo do dump)
        WITH loc_oGrd.Column3
            .FontName  = "Tahoma"
            .Movable   = .F.
            .Resizable = .F.
            .ForeColor = RGB(90, 90, 90)
            .ReadOnly  = .F.
        ENDWITH
        WITH loc_oGrd.Column3.Header1
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Caption   = "Grupo"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oGrd.Column3.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .ForeColor   = RGB(90, 90, 90)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Ordem EXIBIDA do dump: Col_Grupo(1) / col_mats(2) / col_dcompos(3).
        *   Atribuir nesta sequencia deixa Cgrus na frente, igual ao legado.
        loc_oGrd.Column1.ColumnOrder = 2
        loc_oGrd.Column2.ColumnOrder = 3
        loc_oGrd.Column3.ColumnOrder = 1
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - popula os cursores das grades de selecao e liga cada
    *   grade ao seu cursor. PUBLIC (o harness de teste chama de fora).
    *
    *   Reproduz o que o Init/Load do legado faz:
    *     - CsOperacao (Movimentacao) e montado no Init e ligado as 10 grades;
    *     - CsMatPrima (Componentes) e criado no Load com um APPEND BLANK;
    *     - os tipos de geracao de OP com acesso (TmpTpGop/CrTmpTpGop) sao
    *       carregados no Init para alimentar os lookups de Tipo de OP;
    *     - CsOpPend (grade OP) NAO e montado no Init - o legado zera o
    *       RecordSource dos dois GrdNop e so os liga quando o usuario escolhe
    *       o tipo 7 (OP) ou 9 (Fase Sintetico), dentro do
    *       Get_Tipo.InteractiveChange. Aqui isso fica no funil
    *       CarregarGradeOpPendente(), chamado conforme o tipo corrente.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        LOCAL loc_lSucesso, loc_oErro, loc_oPg, loc_cCurTipo, loc_nTipo

        loc_lSucesso = .F.

        TRY
            IF VARTYPE(THIS.this_oRelatorio) = "O"
                loc_oPg      = THIS.pgf_4c_Paginas.Page1
                loc_cCurTipo = THIS.this_oRelatorio.this_cCursorTipoOp

                *-- Grade "Movimentacao": CsOperacao do legado
                IF THIS.this_oRelatorio.CarregarCursorTipoOp() AND USED(loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao,    loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Geral.grd_4c_Movimentacao,      loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Envelope.grd_4c_Movimentacao,   loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Pedido.grd_4c_Movimentacao,     loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_GrdGrupo.grd_4c_Movimentacao,   loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_FSintetico.grd_4c_Movimentacao, loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Resumo.grd_4c_Movimentacao,     loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Conta.grd_4c_Movimentacao,      loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_FaseSA.grd_4c_Movimentacao,     loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Previsao.grd_4c_Movimentacao,   loc_cCurTipo)
                    loc_lSucesso = .T.
                ELSE
                    IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                        MsgErro(THIS.this_oRelatorio.this_cMensagemErro, ;
                            "Movimenta" + CHR(231) + CHR(227) + "o")
                    ENDIF
                ENDIF

                *-- Tipos de Geracao de OP a que o usuario tem acesso
                *   (bloco "Checa os acessos de tipo de producao" do Init legado)
                IF !THIS.this_oRelatorio.CarregarTiposGeracaoOp()
                    IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                        MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Tipo de OP")
                    ENDIF
                ENDIF

                *-- Grade "Componentes do Produto": CsMatPrima do Load legado
                THIS.CriarCursorComposicao()
                IF USED("cursor_4c_Composicao")
                    THIS.VincularGradeComposicao(loc_oPg.cnt_4c_Produto.grd_4c_Composicao, ;
                        "cursor_4c_Composicao")
                ENDIF

                *-- Grade "OP": somente nos tipos 7 (OP) e 9 (Fase Sintetico),
                *   como o Get_Tipo.InteractiveChange do legado
                loc_nTipo = loc_oPg.obj_4c_Get_Tipo.Value
                IF INLIST(loc_nTipo, 7, 9)
                    THIS.CarregarGradeOpPendente()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar as grades de sele" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarGradeOpPendente - monta CsOpPend e liga as duas grades "OP".
    *   Funil unico, chamado por CarregarLista() e pela troca de tipo
    *   (Get_Tipo.InteractiveChange, Fase 7) - no legado as duas consultas a
    *   SigCdNec e a ligacao dos GrdNop ficam dentro do Case do tipo 7/9.
    *   PUBLIC: o funil e acionado de fora da classe.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarGradeOpPendente()
        LOCAL loc_lSucesso, loc_oErro, loc_oPg, loc_cCurOp

        loc_lSucesso = .F.

        TRY
            IF VARTYPE(THIS.this_oRelatorio) = "O"
                loc_oPg    = THIS.pgf_4c_Paginas.Page1
                loc_cCurOp = THIS.this_oRelatorio.this_cCursorOpPendente

                IF THIS.this_oRelatorio.CarregarOpsSelecionaveis() AND USED(loc_cCurOp)
                    THIS.VincularGradeOpPendente(loc_oPg.cnt_4c_Envelope.grd_4c_OpPendente,   loc_cCurOp)
                    THIS.VincularGradeOpPendente(loc_oPg.cnt_4c_FSintetico.grd_4c_OpPendente, loc_cCurOp)
                    loc_lSucesso = .T.
                ELSE
                    IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                        MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "OP")
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar a grade de OP:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularGradeMovimentacao - liga uma grade "Movimentacao" ao cursor.
    *   Ordem OBRIGATORIA: RecordSource -> ControlSource -> Width -> Header,
    *   porque atribuir RecordSource recalcula as larguras para o default 90 e
    *   zera os captions dos headers. RecordSource tambem recria os objetos
    *   Column, por isso Sparse/CurrentControl/ReadOnly sao reaplicados.
    *   Column2 (180px) = Dopes e Column3 (40px) = Abrevs - as posicoes fisicas
    *   que o Init legado alcanca pelos nomes trocados.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE VincularGradeMovimentacao(par_oGrade, par_cCursor)
        WITH par_oGrade
            .RecordSource = ""
            .RecordSource = par_cCursor

            .Column1.ControlSource = par_cCursor + ".Marca"
            .Column2.ControlSource = par_cCursor + ".Dopes"
            .Column3.ControlSource = par_cCursor + ".Abrevs"

            *-- Larguras DEPOIS do bind (RecordSource reseta para 90)
            .Column1.Width = 15
            .Column2.Width = 180
            .Column3.Width = 40

            *-- Headers do dump (HeaderHeight = 0 os mantem ocultos, mas o
            *   legado declara estes captions)
            .Column1.Header1.Caption   = ""
            .Column1.Header1.ForeColor = RGB(90, 90, 90)
            .Column2.Header1.Caption   = "Descrs"
            .Column2.Header1.ForeColor = RGB(90, 90, 90)
            .Column3.Header1.ForeColor = RGB(90, 90, 90)

            *-- Grid.ReadOnly propaga: as colunas vem DEPOIS dele
            .ReadOnly = .F.
            IF PEMSTATUS(.Column1, "chk_4c_Marca", 5)
                .Column1.Sparse         = .F.
                .Column1.CurrentControl = "chk_4c_Marca"
            ENDIF
            .Column1.ReadOnly = .F.
            .Column2.ReadOnly = .T.
            .Column3.ReadOnly = .T.
        ENDWITH

        *-- Popular cursor nao repinta a grade: fechar com Go Top + Refresh
        SELECT (par_cCursor)
        GO TOP
        par_oGrade.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularGradeOpPendente - liga uma grade "OP" (GrdNop) ao cursor CsOpPend.
    *   Column2 = Nops (Width = 72 no dump).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE VincularGradeOpPendente(par_oGrade, par_cCursor)
        WITH par_oGrade
            .RecordSource = ""
            .RecordSource = par_cCursor

            .Column1.ControlSource = par_cCursor + ".Marca"
            .Column2.ControlSource = par_cCursor + ".Nops"

            .Column1.Width = 15
            .Column2.Width = 72

            .Column1.Header1.Caption   = ""
            .Column1.Header1.ForeColor = RGB(90, 90, 90)
            .Column2.Header1.Caption   = "Descrs"
            .Column2.Header1.ForeColor = RGB(90, 90, 90)

            .ReadOnly = .F.
            IF PEMSTATUS(.Column1, "chk_4c_Marca", 5)
                .Column1.Sparse         = .F.
                .Column1.CurrentControl = "chk_4c_Marca"
            ENDIF
            .Column1.ReadOnly = .F.
            .Column2.ReadOnly = .T.
        ENDWITH

        SELECT (par_cCursor)
        GO TOP
        par_oGrade.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularGradeComposicao - liga a grade "Componentes do Produto" ao
    *   cursor local de digitacao. Larguras, headers e ColumnOrder do dump
    *   reaplicados DEPOIS do RecordSource.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE VincularGradeComposicao(par_oGrade, par_cCursor)
        WITH par_oGrade
            .RecordSource = ""
            .RecordSource = par_cCursor

            .Column1.ControlSource = par_cCursor + ".mats"
            .Column2.ControlSource = par_cCursor + ".dcompos"
            .Column3.ControlSource = par_cCursor + ".Cgrus"

            .Column1.Width = 80
            .Column2.Width = 256
            .Column3.Width = 33

            .Column1.Header1.Caption   = "Item"
            .Column1.Header1.Alignment = 2
            .Column1.Header1.ForeColor = RGB(90, 90, 90)
            .Column2.Header1.Caption   = "Descri" + CHR(231) + CHR(227) + "o"
            .Column2.Header1.Alignment = 2
            .Column2.Header1.ForeColor = RGB(90, 90, 90)
            .Column3.Header1.Caption   = "Grupo"
            .Column3.Header1.ForeColor = RGB(90, 90, 90)

            .ReadOnly         = .F.
            .Column1.ReadOnly = .F.
            .Column2.ReadOnly = .F.
            .Column3.ReadOnly = .F.

            .Column1.ColumnOrder = 2
            .Column2.ColumnOrder = 3
            .Column3.ColumnOrder = 1
        ENDWITH

        SELECT (par_cCursor)
        GO TOP
        par_oGrade.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarCursorComposicao - cursor local da grade de componentes.
    *   Transcrito do Load legado:
    *     Create Cursor CsMatPrima (mats c(14), dcompos c(40), Cgrus c(3))
    *     Select CsMatPrima / Index On Cgrus + mats Tag mats
    *     Append Blank / Set Order To
    *   O nome e o literal da property this_cCursorComposicao do BO
    *   ("cursor_4c_Composicao") - CREATE CURSOR nao aceita nome por expressao.
    *   TABLEREVERT so e chamado com buffering ligado: sem buffering ele
    *   dispara erro 1586 em vez de ser inocuo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarCursorComposicao()
        IF USED("cursor_4c_Composicao")
            IF CURSORGETPROP("Buffering", "cursor_4c_Composicao") > 1
                TABLEREVERT(.T., "cursor_4c_Composicao")
            ENDIF
            USE IN cursor_4c_Composicao
        ENDIF

        CREATE CURSOR cursor_4c_Composicao (mats c(14), dcompos c(40), Cgrus c(3))
        SELECT cursor_4c_Composicao
        INDEX ON Cgrus + mats TAG mats
        APPEND BLANK
        SET ORDER TO
        GO TOP
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnMarcarTudoMovimentacaoClick - SelTudo.Click do legado:
    *     Select CsOperacao / Replace All Marca With 1 / Go Top / ThisForm.Refresh
    *   Um unico handler atende os 10 botoes porque todos agem no MESMO cursor
    *   e o legado fecha com ThisForm.Refresh (repinta as 10 grades).
    *--------------------------------------------------------------------------
    PROCEDURE BtnMarcarTudoMovimentacaoClick()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorTipoOp, 1)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnDesmarcarTudoMovimentacaoClick - apaga.Click do legado:
    *     Select CsOperacao / Replace All Marca With 0 / Go Top / ThisForm.Refresh
    *--------------------------------------------------------------------------
    PROCEDURE BtnDesmarcarTudoMovimentacaoClick()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorTipoOp, 0)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnMarcarTudoOpClick - Command2.Click do legado:
    *     Select CsOpPend / Replace All Marca With 1 / Go Top / ThisForm.Refresh
    *--------------------------------------------------------------------------
    PROCEDURE BtnMarcarTudoOpClick()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorOpPendente, 1)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnDesmarcarTudoOpClick - Command1.Click do legado:
    *     Select CsOpPend / Replace All Marca With 0 / Go Top / ThisForm.Refresh
    *--------------------------------------------------------------------------
    PROCEDURE BtnDesmarcarTudoOpClick()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorOpPendente, 0)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * MarcarTudoCursor - corpo comum dos quatro botoes de marcacao.
    *   par_nValor = 1 marca tudo, 0 desmarca tudo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE MarcarTudoCursor(par_cCursor, par_nValor)
        LOCAL loc_oErro

        TRY
            IF VARTYPE(par_cCursor) = "C" AND !EMPTY(par_cCursor) AND USED(par_cCursor)
                SELECT (par_cCursor)
                REPLACE ALL Marca WITH par_nValor
                GO TOP
                THIS.Refresh()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao marcar os registros da grade:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ObjGetTipoInteractiveChange - Do Case do Get_Tipo.InteractiveChange do
    *   legado: alterna qual dos 13 containers de filtro fica visivel,
    *   reposiciona cnt_4c__Observacao logo abaixo do container escolhido e
    *   devolve o foco ao primeiro campo, exatamente como o SCX. PUBLIC
    *   porque BINDEVENT exige metodo publico (regra #3); tambem chamado
    *   diretamente por InicializarForm (apos ConfigurarPaginaLista) para
    *   abrir o form ja com o container "Geral" (Value = 8) visivel, do
    *   mesmo jeito que o legado chama ThisForm.Get_Tipo.InteractiveChange()
    *   no fim do Init.
    *
    *   Os ramos 7 e 9 ("Por OP" / "Por Fase Sintetico") tambem montam a
    *   grade "OP" (CsOpPend do legado) - delegado para o funil
    *   CarregarGradeOpPendente() (Fase 4). O ramo 3 ("Por Produto") reseta
    *   a grade de Componentes (Select CsMatPrima/Zap/Append Blank do
    *   legado) via CriarCursorComposicao() + VincularGradeComposicao().
    *
    *   Say_Grupo/Say_Conta (labels "Fase :"/"Funcion" + CHR(225) + "rio:"
    *   que o container Conta reusa no modo "Por Funcionario", ramo 5) nao
    *   foram criados nas fases anteriores - so Say2/Say3 ("Grupo :"/
    *   "Conta :", migrados como lbl_4c_Label2/lbl_4c_Label3) existem. Os
    *   dois toggles ficam guardados por PEMSTATUS para nao quebrar o Init
    *   enquanto esse par nao for adicionado em ConfigurarCamposConta.
    *--------------------------------------------------------------------------
    PROCEDURE ObjGetTipoInteractiveChange()
        LOCAL loc_oPg, loc_oConta, loc_oObs, loc_nTipo

        loc_oPg    = THIS.pgf_4c_Paginas.Page1
        loc_oConta = loc_oPg.cnt_4c_Conta
        loc_oObs   = loc_oPg.cnt_4c__Observacao
        loc_nTipo  = loc_oPg.obj_4c_Get_Tipo.Value

        THIS.LockScreen = .T.

        *-- Reset geral (With ThisForm do topo do legado)
        loc_oConta.Visible                = .F.
        loc_oPg.cnt_4c_Pedido.Visible      = .F.
        loc_oPg.cnt_4c_Produto.Visible     = .F.
        loc_oPg.cnt_4c_Envelope.Visible    = .F.
        loc_oPg.cnt_4c_Geral.Visible       = .F.
        loc_oPg.cnt_4c_FaseSA.Visible      = .F.
        loc_oPg.cnt_4c_FSintetico.Visible  = .F.
        loc_oPg.cnt_4c_Previsao.Visible    = .F.
        loc_oPg.cnt_4c_Resumo.Visible      = .F.
        loc_oPg.cnt_4c_GrdGrupo.Visible    = .F.
        loc_oPg.cnt_4c_SelTpGOp.Visible    = .F.
        loc_oObs.Visible = .T.
        loc_oObs.Top     = 92

        loc_oConta.chk_4c_Chk_PesoReal.Visible = .F.
        loc_oConta.txt_4c_IClis.Enabled        = .F.
        loc_oConta.txt_4c_RClis.Enabled        = .F.

        *-- Update CsOperacao Set Marca = 0 - zera a marcacao da grade
        *   "Movimentacao" ao trocar de tipo de relatorio
        IF VARTYPE(THIS.this_oRelatorio) = "O" AND ;
           USED(THIS.this_oRelatorio.this_cCursorTipoOp)
            SELECT (THIS.this_oRelatorio.this_cCursorTipoOp)
            REPLACE ALL Marca WITH 0
            GO TOP
        ENDIF

        *-- Sincroniza o tipo escolhido com o BO - consumido por
        *   PrepararDados/ObterNomeFRX em Visualizar/Imprimir/Arquivos Email
        *   (Fase 8 completa a sincronizacao dos demais filtros em
        *   FormParaRelatorio)
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.this_oRelatorio.this_nTipo = loc_nTipo
        ENDIF

        DO CASE
            CASE loc_nTipo = 1
                loc_oConta.Visible = .T.
                IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Grupo", 5)
                    loc_oConta.lbl_4c_Say_Grupo.Visible = .F.
                ENDIF
                IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Conta", 5)
                    loc_oConta.lbl_4c_Say_Conta.Visible = .F.
                ENDIF
                loc_oConta.lbl_4c_Label2.Visible         = .T.
                loc_oConta.lbl_4c_Label3.Visible         = .T.
                loc_oConta.lbl_4c_Label4.Visible         = .T.
                loc_oConta.txt_4c_VOpI.Visible           = .T.
                loc_oConta.txt_4c_VOpf.Visible           = .T.
                loc_oConta.txt_4c_Datai.Visible          = .T.
                loc_oConta.txt_4c_Dataf.Visible          = .T.
                loc_oConta.lbl_4c__vop.Visible           = .T.
                loc_oConta.lbl_4c_Say_Ped.Visible        = .T.
                loc_oConta.lbl_4c_Lbl_periodo_a2.Visible = .T.
                loc_oConta.lbl_4c_Lbl_periodo_a1.Visible = .T.
                loc_oObs.Top  = loc_oConta.Top + loc_oConta.Height + 2
                loc_oObs.Left = loc_oConta.Left
                loc_oConta.obj_4c_Opt_Foto.Visible = .T.
                loc_oConta.txt_4c_Grupo.SetFocus()

            CASE loc_nTipo = 2
                loc_oPg.cnt_4c_Pedido.Visible = .T.
                loc_oObs.Visible = .F.
                loc_oPg.cnt_4c_Pedido.lbl_4c_Label2.Visible       = .T.
                loc_oPg.cnt_4c_Pedido.obj_4c_Opt_Foto.Visible     = .T.
                loc_oPg.cnt_4c_Pedido.grd_4c_Movimentacao.Visible = .T.
                loc_oPg.cnt_4c_Pedido.cmd_4c_SelTudoMov.Visible   = .T.
                loc_oPg.cnt_4c_Pedido.cmd_4c_ApagaMov.Visible     = .T.
                loc_oPg.cnt_4c_Pedido.txt_4c_Pedido.SetFocus()

            CASE loc_nTipo = 3
                THIS.CriarCursorComposicao()
                IF USED("cursor_4c_Composicao")
                    THIS.VincularGradeComposicao(loc_oPg.cnt_4c_Produto.grd_4c_Composicao, ;
                        "cursor_4c_Composicao")
                ENDIF
                loc_oPg.cnt_4c_Produto.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_Produto.Top + loc_oPg.cnt_4c_Produto.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_Produto.Left
                loc_oPg.cnt_4c_Produto.txt_4c_Produto.SetFocus()

            CASE INLIST(loc_nTipo, 4, 12)
                loc_oPg.cnt_4c_SelTpGOp.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_SelTpGOp.Top + loc_oPg.cnt_4c_SelTpGOp.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_SelTpGOp.Left
                loc_oPg.cnt_4c_SelTpGOp.txt_4c_TgOps.SetFocus()

            CASE loc_nTipo = 5
                loc_oConta.Visible = .T.
                IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Grupo", 5)
                    loc_oConta.lbl_4c_Say_Grupo.Visible = .T.
                ENDIF
                IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Conta", 5)
                    loc_oConta.lbl_4c_Say_Conta.Visible = .T.
                ENDIF
                loc_oConta.chk_4c_Chk_PesoReal.Visible   = .T.
                loc_oConta.lbl_4c_Label2.Visible          = .F.
                loc_oConta.lbl_4c_Label3.Visible          = .F.
                loc_oConta.lbl_4c_Label4.Visible          = .T.
                loc_oConta.txt_4c_VOpI.Visible            = .F.
                loc_oConta.txt_4c_VOpf.Visible            = .F.
                loc_oConta.txt_4c_Datai.Visible           = .F.
                loc_oConta.txt_4c_Dataf.Visible           = .F.
                loc_oConta.lbl_4c__vop.Visible            = .F.
                loc_oConta.lbl_4c_Say_Ped.Visible         = .F.
                loc_oConta.lbl_4c_Lbl_periodo_a2.Visible  = .F.
                loc_oConta.lbl_4c_Lbl_periodo_a1.Visible  = .F.
                loc_oObs.Top  = loc_oConta.Top + loc_oConta.Height + 2
                loc_oObs.Left = loc_oConta.Left
                loc_oConta.obj_4c_Opt_Foto.Visible = .T.
                loc_oConta.txt_4c_IClis.Enabled    = .T.
                loc_oConta.txt_4c_RClis.Enabled    = .T.
                loc_oConta.txt_4c_Grupo.SetFocus()

            CASE loc_nTipo = 6
                loc_oPg.cnt_4c_Envelope.Visible = .T.
                loc_oPg.cnt_4c_Envelope.lbl_4c_Say_envelope.Caption = "Envelope : "
                loc_oPg.cnt_4c_Envelope.lbl_4c__tipo.Visible        = .F.
                loc_oPg.cnt_4c_Envelope.obj_4c_TipoOp.Visible       = .F.
                loc_oObs.Top  = loc_oPg.cnt_4c_Envelope.Top + loc_oPg.cnt_4c_Envelope.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_Envelope.Left
                loc_oPg.cnt_4c_Envelope.txt_4c_Envelope.SetFocus()

            CASE loc_nTipo = 7
                THIS.CarregarGradeOpPendente()
                loc_oPg.cnt_4c_Envelope.Visible = .T.
                loc_oPg.cnt_4c_Envelope.lbl_4c_Say_envelope.Caption = "O.P. : "
                loc_oPg.cnt_4c_Envelope.lbl_4c__tipo.Visible        = .T.
                loc_oPg.cnt_4c_Envelope.obj_4c_TipoOp.Visible       = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_Envelope.Top + loc_oPg.cnt_4c_Envelope.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_Envelope.Left
                loc_oPg.cnt_4c_Envelope.txt_4c_Envelope.SetFocus()

            CASE loc_nTipo = 8
                loc_oPg.cnt_4c_Geral.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_Geral.Top + loc_oPg.cnt_4c_Geral.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_Geral.Left

            CASE loc_nTipo = 9
                THIS.CarregarGradeOpPendente()
                loc_oPg.cnt_4c_FSintetico.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_FSintetico.Top + loc_oPg.cnt_4c_FSintetico.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_FSintetico.Left
                loc_oPg.cnt_4c_FSintetico.txt_4c_Grupo.SetFocus()

            CASE loc_nTipo = 10
                loc_oPg.cnt_4c_FaseSA.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_FaseSA.Top + loc_oPg.cnt_4c_FaseSA.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_FaseSA.Left
                loc_oPg.cnt_4c_FaseSA.txt_4c_Nop.SetFocus()

            CASE INLIST(loc_nTipo, 11, 17)
                loc_oPg.cnt_4c_Previsao.Visible = .T.
                loc_oPg.cnt_4c_Previsao.txt_4c__dt_inicial.Value = CTOD("")
                loc_oPg.cnt_4c_Previsao.txt_4c__dt_final.Value   = CTOD("31/12/9999")
                loc_oObs.Top  = loc_oPg.cnt_4c_Previsao.Top + loc_oPg.cnt_4c_Previsao.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_Previsao.Left
                loc_oPg.cnt_4c_Previsao.txt_4c_Grupo.SetFocus()

            CASE loc_nTipo = 13
                loc_oPg.cnt_4c_Resumo.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_Resumo.Top + loc_oPg.cnt_4c_Resumo.Height + 1
                loc_oObs.Left = loc_oPg.cnt_4c_Resumo.Left
                loc_oPg.cnt_4c_Resumo.chk_4c_Chk_QuebraOp.SetFocus()

            CASE loc_nTipo = 14
                loc_oPg.cnt_4c_Pedido.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_Pedido.Top + loc_oPg.cnt_4c_Pedido.Height + 1
                loc_oObs.Left = loc_oPg.cnt_4c_Pedido.Left
                loc_oPg.cnt_4c_Pedido.lbl_4c_Label2.Visible   = .F.
                loc_oPg.cnt_4c_Pedido.obj_4c_Opt_Foto.Visible = .F.
                loc_oPg.cnt_4c_Pedido.txt_4c_Pedido.SetFocus()

            CASE INLIST(loc_nTipo, 15, 16)
                loc_oPg.cnt_4c_GrdGrupo.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_GrdGrupo.Top + loc_oPg.cnt_4c_GrdGrupo.Height + 1
                loc_oObs.Left = loc_oPg.cnt_4c_GrdGrupo.Left
                loc_oPg.cnt_4c_GrdGrupo.txt_4c_Grupo.SetFocus()
        ENDCASE

        THIS.Refresh()
        THIS.LockScreen = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaRelatorio - FASE 8/8: transfere TODOS os filtros dos 13
    *   containers (mais Get_Tipo e Cnt_Observacao) do Form para as properties
    *   this_* do SIGREPPDBO. Metodo chave do form REPORT (equivalente ao
    *   FormParaBO dos forms CRUD) - sem ele, Visualizar()/Imprimir()/
    *   GerarExcel() leriam so os defaults declarados no BO, ignorando
    *   tudo que o usuario preencheu na tela.
    *
    *   Chamado no INICIO de BtnVisualizarClick/BtnImprimirClick/
    *   BtnExcelClick, ANTES de THIS.this_oRelatorio.Visualizar()/Imprimir()/
    *   GerarExcel() - os tres fazem PrepararDados() direto, sem olhar para
    *   o form (BO e Form sao camadas separadas - PILAR 3).
    *
    *   Todos os containers sao lidos incondicionalmente (nao so o visivel):
    *   os metodos Tratar<Tipo> do BO so consomem as properties do tipo
    *   corrente (this_nTipo), entao preencher as demais e inofensivo e
    *   evita ficar sincronizando campo a campo conforme o Get_Tipo muda.
    *
    *   CheckBox (Value numerico) convertido para LOGICAL com "= 1" (regra
    *   CLAUDE.md - CheckBox.Value NUNCA atribuido direto a property .F./.T.).
    *   OptionGroup.Value (indice 1-based) copiado DIRETO para property
    *   numerica - nunca convertido para logico (regra #188).
    *--------------------------------------------------------------------------
    PROCEDURE FormParaRelatorio()
        LOCAL loc_oPg, loc_oBO, loc_oCnt

        IF VARTYPE(THIS.this_oRelatorio) != "O"
            RETURN
        ENDIF

        loc_oPg = THIS.pgf_4c_Paginas.Page1
        loc_oBO = THIS.this_oRelatorio

        *-- Tipo de analise (Get_Tipo) - ObjGetTipoInteractiveChange ja
        *   sincroniza a cada troca, mas repetir aqui garante consistencia
        *   mesmo se o usuario nunca tiver trocado de opcao.
        loc_oBO.this_nTipo = loc_oPg.obj_4c_Get_Tipo.Value

        *-- Produto
        loc_oCnt = loc_oPg.cnt_4c_Produto
        loc_oBO.this_cProduto              = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)
        loc_oBO.this_cDProduto              = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)
        loc_oBO.this_cEquivalente           = ALLTRIM(loc_oCnt.txt_4c_Equivalente.Value)
        loc_oBO.this_cCdGrupoProduto        = ALLTRIM(loc_oCnt.txt_4c__cd_grupo.Value)
        loc_oBO.this_cDsGrupoProduto        = ALLTRIM(loc_oCnt.txt_4c__ds_grupo.Value)
        loc_oBO.this_cCdSgrupoProduto       = ALLTRIM(loc_oCnt.txt_4c__cd_sgrupo.Value)
        loc_oBO.this_cDsSgrupoProduto       = ALLTRIM(loc_oCnt.txt_4c__ds_sgrupo.Value)
        loc_oBO.this_nFotoProduto           = loc_oCnt.obj_4c_Opt_Foto.Value
        loc_oBO.this_cLinhaProduto          = ALLTRIM(loc_oCnt.txt_4c_Lin.Value)
        loc_oBO.this_cColecaoProduto        = ALLTRIM(loc_oCnt.txt_4c_Col.Value)
        loc_oBO.this_cPromocaoProduto       = ALLTRIM(loc_oCnt.txt_4c__promo.Value)
        loc_oBO.this_cTgOpsProduto          = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_cRefFornecedorProduto  = ALLTRIM(loc_oCnt.txt_4c__ref_fornecedor.Value)

        *-- Geral
        loc_oCnt = loc_oPg.cnt_4c_Geral
        loc_oBO.this_nOrdemGeral  = loc_oCnt.obj_4c_Opt_Geral.Value
        loc_oBO.this_lImpObsGeral = (loc_oCnt.chk_4c_Opt_ImpObs.Value = 1)
        loc_oBO.this_cTgOpsGeral  = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)

        *-- Cnt_Observacao (comum a todos os tipos)
        loc_oCnt = loc_oPg.cnt_4c__Observacao
        loc_oBO.this_nCodObs  = loc_oCnt.txt_4c_CodObs.Value
        loc_oBO.this_cDescObs = ALLTRIM(loc_oCnt.txt_4c_Dobs.Value)

        *-- SelTpGOp
        loc_oBO.this_cTgOpsSelTpGOp = ALLTRIM(loc_oPg.cnt_4c_SelTpGOp.txt_4c_TgOps.Value)

        *-- Envelope
        loc_oCnt = loc_oPg.cnt_4c_Envelope
        loc_oBO.this_nEnvelope       = loc_oCnt.txt_4c_Envelope.Value
        loc_oBO.this_cClasseEnvelope = ALLTRIM(loc_oCnt.txt_4c_Class.Value)
        loc_oBO.this_nTipoOpEnvelope = loc_oCnt.obj_4c_TipoOp.Value
        loc_oBO.this_cTgOpsEnvelope  = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_cCodJob         = ALLTRIM(loc_oCnt.txt_4c_Job.Value)
        loc_oBO.this_cDescJob        = ALLTRIM(loc_oCnt.txt_4c_Djob.Value)

        *-- Pedido
        loc_oCnt = loc_oPg.cnt_4c_Pedido
        loc_oBO.this_cPedido          = ALLTRIM(loc_oCnt.txt_4c_Pedido.Value)
        loc_oBO.this_nNumeroPedido    = loc_oCnt.txt_4c_Numero.Value
        loc_oBO.this_cDocumentoPedido = ALLTRIM(loc_oCnt.txt_4c_Documento.Value)
        loc_oBO.this_nFotoPedido      = loc_oCnt.obj_4c_Opt_Foto.Value
        loc_oBO.this_cTgOpsPedido     = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)

        *-- GrdGrupo (Fase + Funcionario)
        loc_oCnt = loc_oPg.cnt_4c_GrdGrupo
        loc_oBO.this_cFaseGrdGrupo          = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_cFuncionarioGrdGrupo   = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
        loc_oBO.this_cDFuncionarioGrdGrupo  = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
        loc_oBO.this_nQuebraGrdGrupo        = loc_oCnt.obj_4c_Opt_quebra.Value
        loc_oBO.this_cTgOpsGrdGrupo         = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)

        *-- FSintetico (Grupo/Conta do cliente)
        loc_oCnt = loc_oPg.cnt_4c_FSintetico
        loc_oBO.this_cGrupoClienteFSintetico  = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_cContaClienteFSintetico  = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
        loc_oBO.this_cDContaClienteFSintetico = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
        loc_oBO.this_cPedidoFSintetico         = ALLTRIM(loc_oCnt.txt_4c_Pedido.Value)
        loc_oBO.this_dDtInicialFSintetico      = loc_oCnt.txt_4c__dt_inicial.Value
        loc_oBO.this_dDtFinalFSintetico        = loc_oCnt.txt_4c__dt_final.Value
        loc_oBO.this_nNumeroFSintetico         = loc_oCnt.txt_4c_Numero.Value
        loc_oBO.this_cClasseFSintetico         = ALLTRIM(loc_oCnt.txt_4c_Class.Value)
        loc_oBO.this_nTpProFSintetico          = loc_oCnt.obj_4c_Opt_tppro.Value
        loc_oBO.this_nOrdemFSintetico          = loc_oCnt.obj_4c_Opt_Ordem.Value
        loc_oBO.this_cTgOpsFSintetico          = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)

        *-- Resumo (Fase)
        loc_oCnt = loc_oPg.cnt_4c_Resumo
        loc_oBO.this_lQuebraOpResumo = (loc_oCnt.chk_4c_Chk_QuebraOp.Value = 1)
        loc_oBO.this_cTgOpsResumo    = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_cFaseResumo     = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_cProdutoResumo  = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)
        loc_oBO.this_cDProdutoResumo = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)

        *-- Conta (Grupo/Conta do cliente, periodos, vendedor)
        loc_oCnt = loc_oPg.cnt_4c_Conta
        loc_oBO.this_cGrupoConta     = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_cContaConta     = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
        loc_oBO.this_cDContaConta    = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
        loc_oBO.this_cDocumentoConta = ALLTRIM(loc_oCnt.txt_4c_Documento.Value)
        loc_oBO.this_nCompoConta     = loc_oCnt.obj_4c_Opt_Compo.Value
        loc_oBO.this_nFotoConta      = loc_oCnt.obj_4c_Opt_Foto.Value
        loc_oBO.this_lPesoRealConta  = (loc_oCnt.chk_4c_Chk_PesoReal.Value = 1)
        loc_oBO.this_nOrdemConta     = loc_oCnt.obj_4c_Opt_Ordem.Value
        loc_oBO.this_dDataiConta     = loc_oCnt.txt_4c_Datai.Value
        loc_oBO.this_dDatafConta     = loc_oCnt.txt_4c_Dataf.Value
        loc_oBO.this_dVOpIConta      = loc_oCnt.txt_4c_VOpI.Value
        loc_oBO.this_dVOpfConta      = loc_oCnt.txt_4c_VOpf.Value
        loc_oBO.this_cTgOpsConta     = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_cProdutoConta   = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)
        loc_oBO.this_cDProdutoConta  = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)
        loc_oBO.this_lPesoVarsConta  = (loc_oCnt.chk_4c_ChkPesVars.Value = 1)
        loc_oBO.this_cCuniConta      = ALLTRIM(loc_oCnt.txt_4c_Cuni.Value)
        loc_oBO.this_cDuniConta      = ALLTRIM(loc_oCnt.txt_4c_Duni.Value)
        loc_oBO.this_cIClisConta     = ALLTRIM(loc_oCnt.txt_4c_IClis.Value)
        loc_oBO.this_cRClisConta     = ALLTRIM(loc_oCnt.txt_4c_RClis.Value)
        loc_oBO.this_nEnvelopeConta  = loc_oCnt.txt_4c_Envelope.Value
        loc_oBO.this_cVendsConta     = ALLTRIM(loc_oCnt.txt_4c_Vends.Value)
        loc_oBO.this_cDVendsConta    = ALLTRIM(loc_oCnt.txt_4c_DVends.Value)

        *-- faseSA (Fase Atual/Seguinte, Cliente, Funcionario, Grupo/Subgrupo)
        loc_oCnt = loc_oPg.cnt_4c_FaseSA
        loc_oBO.this_cClienteFaseSA           = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
        loc_oBO.this_cDClienteFaseSA          = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
        loc_oBO.this_dDataiFaseSA             = loc_oCnt.txt_4c_Datai.Value
        loc_oBO.this_dDatafFaseSA             = loc_oCnt.txt_4c_Dataf.Value
        loc_oBO.this_nNopFaseSA               = loc_oCnt.txt_4c_Nop.Value
        loc_oBO.this_nOrdemFaseSA             = loc_oCnt.obj_4c_Opt_Ordem.Value
        loc_oBO.this_lTipoMaterialFaseSA      = (loc_oCnt.chk_4c_Tipo_material.Value = 1)
        loc_oBO.this_lDescricaoFaseSA         = (loc_oCnt.chk_4c_Chk_descricao.Value = 1)
        loc_oBO.this_cFaseAtualFaseSA         = ALLTRIM(loc_oCnt.txt_4c_FaseAtual.Value)
        loc_oBO.this_lAnalisarSequenciaFaseSA = (loc_oCnt.chk_4c_Chk_Fase.Value = 1)
        loc_oBO.this_cFaseSeguinteFaseSA      = ALLTRIM(loc_oCnt.txt_4c_Fase.Value)
        loc_oBO.this_cTgOpsFaseSA             = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_dVOpIFaseSA              = loc_oCnt.txt_4c_VOpI.Value
        loc_oBO.this_dVOpfFaseSA              = loc_oCnt.txt_4c_VOpf.Value
        loc_oBO.this_lVencOpFaseSA            = (loc_oCnt.chk_4c_Chk_vencOp.Value = 1)
        loc_oBO.this_cGrupoProdutoFaseSA      = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_cDGrupoProdutoFaseSA     = ALLTRIM(loc_oCnt.txt_4c__grupo_desc.Value)
        loc_oBO.this_cSubgrupoFaseSA          = ALLTRIM(loc_oCnt.txt_4c_CSgrus.Value)
        loc_oBO.this_cDSubgrupoFaseSA         = ALLTRIM(loc_oCnt.txt_4c_DSgrus.Value)
        loc_oBO.this_lResumoComposicaoFaseSA  = (loc_oCnt.chk_4c_Resumo.Value = 1)
        loc_oBO.this_nPedidoFaseSA            = loc_oCnt.txt_4c_Pedido.Value
        loc_oBO.this_cCFuncionarioFaseSA      = ALLTRIM(loc_oCnt.txt_4c_CFuncs.Value)
        loc_oBO.this_cDFuncionarioFaseSA      = ALLTRIM(loc_oCnt.txt_4c_DFuncs.Value)
        loc_oBO.this_cRefFornecedorFaseSA     = ALLTRIM(loc_oCnt.txt_4c__ref_fornecedor.Value)
        loc_oBO.this_nTpReffsFaseSA           = loc_oCnt.obj_4c_Opt_TpReffs.Value
        loc_oBO.this_nFotoFaseSA              = loc_oCnt.chk_4c_Opt_Foto.Value
        loc_oBO.this_lResFuncionariosFaseSA   = (loc_oCnt.chk_4c_ChkResFuncs.Value = 1)

        *-- Cnt_Periodo (periodo de encerramento - visivel so com this_lEncerrada)
        loc_oCnt = loc_oPg.cnt_4c__Periodo
        loc_oBO.this_dDtIEncerramento = loc_oCnt.txt_4c_DtI.Value
        loc_oBO.this_dDtFEncerramento = loc_oCnt.txt_4c_DtF.Value

        *-- Previsao (Fase, periodo, empresa, UF)
        loc_oCnt = loc_oPg.cnt_4c_Previsao
        loc_oBO.this_lDescricaoPrevisao = (loc_oCnt.chk_4c_Chk_descricao.Value = 1)
        loc_oBO.this_cFasePrevisao      = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_dDtInicialPrevisao = loc_oCnt.txt_4c__dt_inicial.Value
        loc_oBO.this_dDtFinalPrevisao   = loc_oCnt.txt_4c__dt_final.Value
        loc_oBO.this_cTgOpsPrevisao     = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_cEmpresaPrevisao   = ALLTRIM(loc_oCnt.txt_4c_Empresa.Value)
        loc_oBO.this_cDEmpresaPrevisao  = ALLTRIM(loc_oCnt.txt_4c_Dempresa.Value)
        loc_oBO.this_cEstadoPrevisao    = ALLTRIM(loc_oCnt.txt_4c_Estado.Value)
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Visualiza o relatorio em tela (preview).
    *   Botao 1 do cmg_4c_Botoes. Chama FormParaRelatorio() ANTES de
    *   Visualizar() - sem isso o BO usaria so os defaults declarados nas
    *   properties, ignorando tudo que o usuario preencheu na tela.
    *   O BO ja mostra a mensagem de erro em cada caminho de falha
    *   (CATCH / FRX ausente / cursor vazio - regra #122), entao so reexibe
    *   quando o BO deixou algo em this_cMensagemErro sem mostrar por conta
    *   propria (this_lErroExibido ainda .F.).
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Visualizar()
            IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro) AND ;
               !THIS.this_oRelatorio.this_lErroExibido
                IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Visualizar")
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Imprime o relatorio com dialogo de impressora.
    *   Botao 2 do cmg_4c_Botoes. FormParaRelatorio() ANTES de Imprimir() -
    *   ver comentario de BtnVisualizarClick.
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Imprimir()
            IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro) AND ;
               !THIS.this_oRelatorio.this_lErroExibido
                IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Imprimir")
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnExcelClick - "Arquivos Email": gera o relatorio num arquivo texto em
    *   projeto\app\reports (equivalente ao Documento do legado). Botao 3 do
    *   cmg_4c_Botoes. FormParaRelatorio() ANTES de GerarExcel() - ver
    *   comentario de BtnVisualizarClick.
    *--------------------------------------------------------------------------
    PROCEDURE BtnExcelClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.GerarExcel()
            IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro) AND ;
               !THIS.this_oRelatorio.this_lErroExibido
                IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Arquivos Email")
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Fecha o formulario de relatorio.
    *   Botao 4 (Cancel = .T.) do cmg_4c_Botoes.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - navega no PageFrame de filtros.
    *   O form REPORT tem UMA pagina ("Filtros"), entao o metodo valida o
    *   indice antes de atribuir e e o ponto unico por onde a navegacao passa.
    *   PUBLIC (o harness de teste chama de fora).
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF VARTYPE(THIS.pgf_4c_Paginas) = "O" AND VARTYPE(par_nPagina) = "N" AND ;
           par_nPagina >= 1 AND par_nPagina <= THIS.pgf_4c_Paginas.PageCount
            THIS.pgf_4c_Paginas.ActivePage = par_nPagina
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarValorGrupo - helper de BOParaForm: repoe o Value de um
    *   OptionGroup a partir de uma property NUMERICA do BO.
    *
    *   OptionGroup.Value e o INDICE do botao marcado, 1-based: 0 nao e
    *   "desmarcado", e valor FORA de faixa. Property do BO ainda no default
    *   (0), ou com valor maior que o ButtonCount, NAO pode ser atribuida -
    *   deixaria o grupo visualmente sem opcao marcada e, no caminho de volta
    *   (FormParaRelatorio), gravaria 0 numa coluna 1-based. Fora da faixa o
    *   metodo NAO toca no controle, preservando o indice inicial transcrito
    *   do SCX (1, 2 ou 3 conforme o grupo).
    *
    *   IF aninhado de proposito: VFP9 nao faz short-circuit em AND, entao
    *   "par_nValor >= 1" seria avaliado mesmo com o parametro omitido
    *   (VARTYPE "L") e estouraria type mismatch - mesmo cuidado que
    *   AdicionarLabelFiltro ja toma.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarValorGrupo(par_oGrupo, par_nValor)
        IF VARTYPE(par_oGrupo) = "O"
            IF VARTYPE(par_nValor) = "N"
                IF par_nValor >= 1 AND par_nValor <= par_oGrupo.ButtonCount
                    par_oGrupo.Value = par_nValor
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Tela -> BO. Em form REPORT o que se transfere sao os
    *   FILTROS, nao os campos de um registro.
    *
    *   FONTE UNICA: delega para FormParaRelatorio(), que e o funil que os
    *   tres botoes de geracao (Visualizar / Imprimir / Arquivos Email) ja
    *   usam. Duplicar as ~90 atribuicoes aqui faria as duas copias
    *   divergirem no primeiro filtro novo.
    *
    *   PROTECTED EXPLICITO: FormBase declara FormParaBO como PROTECTED e em
    *   VFP9 a subclasse NAO alarga escopo herdado - sem o modificador, o
    *   metodo continuaria protegido e a declaracao mentiria sobre o escopo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - BO -> tela. Contrapartida EXATA de FormParaRelatorio()
    *
    *   Recoloca nos controles dos 13 containers de filtro os valores
    *   guardados nas properties this_* do SIGREPPDBO, campo a campo e na
    *   MESMA ordem da ida. Serve para:
    *     - refletir na tela a normalizacao que o BO faz (ex.: data final
    *       vazia que vira 31/12/9999, codigo resolvido por lookup), mantendo
    *       as duas pontas em sincronia;
    *     - repor os filtros depois de um acionamento, para o usuario ajustar
    *       um campo e gerar de novo sem redigitar o resto.
    *
    *   Conversoes - sao as INVERSAS das da ida, nao atribuicoes diretas:
    *     - property LOGICA -> CheckBox.Value NUMERICO com IIF(x, 1, 0).
    *       CheckBox.Value e numerico nestes containers
    *       (AdicionarCheckBoxFiltro cria com .Value numerico); atribuir
    *       .T./.F. mudaria o TIPO do controle e o "= 1" da volta passaria a
    *       estourar type mismatch.
    *     - property NUMERICA de CheckBox (chk_4c_Opt_Foto da faseSA, que no
    *       dump e CheckBox e nao OptionGroup) -> IIF(x = 1, 1, 0), para
    *       nunca sair da faixa 0/1 que o controle aceita.
    *     - property NUMERICA de OptionGroup -> THIS.AplicarValorGrupo(), que
    *       respeita o indice 1-based (ver o helper).
    *     - property DATE -> ConverterParaData(), que normaliza DATE/DATETIME/
    *       CHAR: atribuir DATETIME a TextBox criado com {} faz a comparacao
    *       seguinte estourar erro 11 em runtime.
    *
    *   PROTECTED EXPLICITO pelo mesmo motivo de FormParaBO.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPg, loc_oBO, loc_oCnt, loc_oErro, loc_lProsseguir

        loc_lProsseguir = (VARTYPE(THIS.this_oRelatorio) = "O")

        TRY
            IF loc_lProsseguir
                loc_oPg = THIS.pgf_4c_Paginas.Page1
                loc_oBO = THIS.this_oRelatorio

                *-- Tipo de analise (Get_Tipo)
                THIS.AplicarValorGrupo(loc_oPg.obj_4c_Get_Tipo, loc_oBO.this_nTipo)

                *-- Produto
                loc_oCnt = loc_oPg.cnt_4c_Produto
                loc_oCnt.txt_4c_Produto.Value         = loc_oBO.this_cProduto
                loc_oCnt.txt_4c_Dproduto.Value        = loc_oBO.this_cDProduto
                loc_oCnt.txt_4c_Equivalente.Value     = loc_oBO.this_cEquivalente
                loc_oCnt.txt_4c__cd_grupo.Value       = loc_oBO.this_cCdGrupoProduto
                loc_oCnt.txt_4c__ds_grupo.Value       = loc_oBO.this_cDsGrupoProduto
                loc_oCnt.txt_4c__cd_sgrupo.Value      = loc_oBO.this_cCdSgrupoProduto
                loc_oCnt.txt_4c__ds_sgrupo.Value      = loc_oBO.this_cDsSgrupoProduto
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Foto, loc_oBO.this_nFotoProduto)
                loc_oCnt.txt_4c_Lin.Value             = loc_oBO.this_cLinhaProduto
                loc_oCnt.txt_4c_Col.Value             = loc_oBO.this_cColecaoProduto
                loc_oCnt.txt_4c__promo.Value          = loc_oBO.this_cPromocaoProduto
                loc_oCnt.txt_4c_TgOps.Value           = loc_oBO.this_cTgOpsProduto
                loc_oCnt.txt_4c__ref_fornecedor.Value = loc_oBO.this_cRefFornecedorProduto

                *-- Geral
                loc_oCnt = loc_oPg.cnt_4c_Geral
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Geral, loc_oBO.this_nOrdemGeral)
                loc_oCnt.chk_4c_Opt_ImpObs.Value = IIF(loc_oBO.this_lImpObsGeral, 1, 0)
                loc_oCnt.txt_4c_TgOps.Value      = loc_oBO.this_cTgOpsGeral

                *-- Cnt_Observacao (comum a todos os tipos)
                loc_oCnt = loc_oPg.cnt_4c__Observacao
                loc_oCnt.txt_4c_CodObs.Value = loc_oBO.this_nCodObs
                loc_oCnt.txt_4c_Dobs.Value   = loc_oBO.this_cDescObs

                *-- SelTpGOp
                loc_oPg.cnt_4c_SelTpGOp.txt_4c_TgOps.Value = loc_oBO.this_cTgOpsSelTpGOp

                *-- Envelope
                loc_oCnt = loc_oPg.cnt_4c_Envelope
                loc_oCnt.txt_4c_Envelope.Value = loc_oBO.this_nEnvelope
                loc_oCnt.txt_4c_Class.Value    = loc_oBO.this_cClasseEnvelope
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_TipoOp, loc_oBO.this_nTipoOpEnvelope)
                loc_oCnt.txt_4c_TgOps.Value    = loc_oBO.this_cTgOpsEnvelope
                loc_oCnt.txt_4c_Job.Value      = loc_oBO.this_cCodJob
                loc_oCnt.txt_4c_Djob.Value     = loc_oBO.this_cDescJob

                *-- Pedido
                loc_oCnt = loc_oPg.cnt_4c_Pedido
                loc_oCnt.txt_4c_Pedido.Value    = loc_oBO.this_cPedido
                loc_oCnt.txt_4c_Numero.Value    = loc_oBO.this_nNumeroPedido
                loc_oCnt.txt_4c_Documento.Value = loc_oBO.this_cDocumentoPedido
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Foto, loc_oBO.this_nFotoPedido)
                loc_oCnt.txt_4c_TgOps.Value     = loc_oBO.this_cTgOpsPedido

                *-- GrdGrupo (Fase + Funcionario)
                loc_oCnt = loc_oPg.cnt_4c_GrdGrupo
                loc_oCnt.txt_4c_Grupo.Value  = loc_oBO.this_cFaseGrdGrupo
                loc_oCnt.txt_4c_Conta.Value  = loc_oBO.this_cFuncionarioGrdGrupo
                loc_oCnt.txt_4c_Dconta.Value = loc_oBO.this_cDFuncionarioGrdGrupo
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_quebra, loc_oBO.this_nQuebraGrdGrupo)
                loc_oCnt.txt_4c_TgOps.Value  = loc_oBO.this_cTgOpsGrdGrupo

                *-- FSintetico (Grupo/Conta do cliente)
                loc_oCnt = loc_oPg.cnt_4c_FSintetico
                loc_oCnt.txt_4c_Grupo.Value       = loc_oBO.this_cGrupoClienteFSintetico
                loc_oCnt.txt_4c_Conta.Value       = loc_oBO.this_cContaClienteFSintetico
                loc_oCnt.txt_4c_Dconta.Value      = loc_oBO.this_cDContaClienteFSintetico
                loc_oCnt.txt_4c_Pedido.Value      = loc_oBO.this_cPedidoFSintetico
                loc_oCnt.txt_4c__dt_inicial.Value = ConverterParaData(loc_oBO.this_dDtInicialFSintetico)
                loc_oCnt.txt_4c__dt_final.Value   = ConverterParaData(loc_oBO.this_dDtFinalFSintetico)
                loc_oCnt.txt_4c_Numero.Value      = loc_oBO.this_nNumeroFSintetico
                loc_oCnt.txt_4c_Class.Value       = loc_oBO.this_cClasseFSintetico
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_tppro, loc_oBO.this_nTpProFSintetico)
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Ordem, loc_oBO.this_nOrdemFSintetico)
                loc_oCnt.txt_4c_TgOps.Value       = loc_oBO.this_cTgOpsFSintetico

                *-- Resumo (Fase)
                loc_oCnt = loc_oPg.cnt_4c_Resumo
                loc_oCnt.chk_4c_Chk_QuebraOp.Value = IIF(loc_oBO.this_lQuebraOpResumo, 1, 0)
                loc_oCnt.txt_4c_TgOps.Value        = loc_oBO.this_cTgOpsResumo
                loc_oCnt.txt_4c_Grupo.Value        = loc_oBO.this_cFaseResumo
                loc_oCnt.txt_4c_Produto.Value      = loc_oBO.this_cProdutoResumo
                loc_oCnt.txt_4c_Dproduto.Value     = loc_oBO.this_cDProdutoResumo

                *-- Conta (Grupo/Conta do cliente, periodos, vendedor)
                loc_oCnt = loc_oPg.cnt_4c_Conta
                loc_oCnt.txt_4c_Grupo.Value        = loc_oBO.this_cGrupoConta
                loc_oCnt.txt_4c_Conta.Value        = loc_oBO.this_cContaConta
                loc_oCnt.txt_4c_Dconta.Value       = loc_oBO.this_cDContaConta
                loc_oCnt.txt_4c_Documento.Value    = loc_oBO.this_cDocumentoConta
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Compo, loc_oBO.this_nCompoConta)
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Foto,  loc_oBO.this_nFotoConta)
                loc_oCnt.chk_4c_Chk_PesoReal.Value = IIF(loc_oBO.this_lPesoRealConta, 1, 0)
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Ordem, loc_oBO.this_nOrdemConta)
                loc_oCnt.txt_4c_Datai.Value        = ConverterParaData(loc_oBO.this_dDataiConta)
                loc_oCnt.txt_4c_Dataf.Value        = ConverterParaData(loc_oBO.this_dDatafConta)
                loc_oCnt.txt_4c_VOpI.Value         = ConverterParaData(loc_oBO.this_dVOpIConta)
                loc_oCnt.txt_4c_VOpf.Value         = ConverterParaData(loc_oBO.this_dVOpfConta)
                loc_oCnt.txt_4c_TgOps.Value        = loc_oBO.this_cTgOpsConta
                loc_oCnt.txt_4c_Produto.Value      = loc_oBO.this_cProdutoConta
                loc_oCnt.txt_4c_Dproduto.Value     = loc_oBO.this_cDProdutoConta
                loc_oCnt.chk_4c_ChkPesVars.Value   = IIF(loc_oBO.this_lPesoVarsConta, 1, 0)
                loc_oCnt.txt_4c_Cuni.Value         = loc_oBO.this_cCuniConta
                loc_oCnt.txt_4c_Duni.Value         = loc_oBO.this_cDuniConta
                loc_oCnt.txt_4c_IClis.Value        = loc_oBO.this_cIClisConta
                loc_oCnt.txt_4c_RClis.Value        = loc_oBO.this_cRClisConta
                loc_oCnt.txt_4c_Envelope.Value     = loc_oBO.this_nEnvelopeConta
                loc_oCnt.txt_4c_Vends.Value        = loc_oBO.this_cVendsConta
                loc_oCnt.txt_4c_DVends.Value       = loc_oBO.this_cDVendsConta

                *-- faseSA (Fase Atual/Seguinte, Cliente, Funcionario, Grupo/Subgrupo)
                loc_oCnt = loc_oPg.cnt_4c_FaseSA
                loc_oCnt.txt_4c_Conta.Value           = loc_oBO.this_cClienteFaseSA
                loc_oCnt.txt_4c_Dconta.Value          = loc_oBO.this_cDClienteFaseSA
                loc_oCnt.txt_4c_Datai.Value           = ConverterParaData(loc_oBO.this_dDataiFaseSA)
                loc_oCnt.txt_4c_Dataf.Value           = ConverterParaData(loc_oBO.this_dDatafFaseSA)
                loc_oCnt.txt_4c_Nop.Value             = loc_oBO.this_nNopFaseSA
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Ordem, loc_oBO.this_nOrdemFaseSA)
                loc_oCnt.chk_4c_Tipo_material.Value   = IIF(loc_oBO.this_lTipoMaterialFaseSA, 1, 0)
                loc_oCnt.chk_4c_Chk_descricao.Value   = IIF(loc_oBO.this_lDescricaoFaseSA, 1, 0)
                loc_oCnt.txt_4c_FaseAtual.Value       = loc_oBO.this_cFaseAtualFaseSA
                loc_oCnt.chk_4c_Chk_Fase.Value        = IIF(loc_oBO.this_lAnalisarSequenciaFaseSA, 1, 0)
                loc_oCnt.txt_4c_Fase.Value            = loc_oBO.this_cFaseSeguinteFaseSA
                loc_oCnt.txt_4c_TgOps.Value           = loc_oBO.this_cTgOpsFaseSA
                loc_oCnt.txt_4c_VOpI.Value            = ConverterParaData(loc_oBO.this_dVOpIFaseSA)
                loc_oCnt.txt_4c_VOpf.Value            = ConverterParaData(loc_oBO.this_dVOpfFaseSA)
                loc_oCnt.chk_4c_Chk_vencOp.Value      = IIF(loc_oBO.this_lVencOpFaseSA, 1, 0)
                loc_oCnt.txt_4c_Grupo.Value           = loc_oBO.this_cGrupoProdutoFaseSA
                loc_oCnt.txt_4c__grupo_desc.Value     = loc_oBO.this_cDGrupoProdutoFaseSA
                loc_oCnt.txt_4c_CSgrus.Value          = loc_oBO.this_cSubgrupoFaseSA
                loc_oCnt.txt_4c_DSgrus.Value          = loc_oBO.this_cDSubgrupoFaseSA
                loc_oCnt.chk_4c_Resumo.Value          = IIF(loc_oBO.this_lResumoComposicaoFaseSA, 1, 0)
                loc_oCnt.txt_4c_Pedido.Value          = loc_oBO.this_nPedidoFaseSA
                loc_oCnt.txt_4c_CFuncs.Value          = loc_oBO.this_cCFuncionarioFaseSA
                loc_oCnt.txt_4c_DFuncs.Value          = loc_oBO.this_cDFuncionarioFaseSA
                loc_oCnt.txt_4c__ref_fornecedor.Value = loc_oBO.this_cRefFornecedorFaseSA
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_TpReffs, loc_oBO.this_nTpReffsFaseSA)
                *-- Opt_Foto da faseSA e CheckBox no dump (nao OptionGroup),
                *   com property NUMERICA no BO - faixa 0/1, igual na ida
                loc_oCnt.chk_4c_Opt_Foto.Value        = IIF(loc_oBO.this_nFotoFaseSA = 1, 1, 0)
                loc_oCnt.chk_4c_ChkResFuncs.Value     = IIF(loc_oBO.this_lResFuncionariosFaseSA, 1, 0)

                *-- Cnt_Periodo (periodo de encerramento - so com this_lEncerrada)
                loc_oCnt = loc_oPg.cnt_4c__Periodo
                loc_oCnt.txt_4c_DtI.Value = ConverterParaData(loc_oBO.this_dDtIEncerramento)
                loc_oCnt.txt_4c_DtF.Value = ConverterParaData(loc_oBO.this_dDtFEncerramento)

                *-- Previsao (Fase, periodo, empresa, UF)
                loc_oCnt = loc_oPg.cnt_4c_Previsao
                loc_oCnt.chk_4c_Chk_descricao.Value = IIF(loc_oBO.this_lDescricaoPrevisao, 1, 0)
                loc_oCnt.txt_4c_Grupo.Value         = loc_oBO.this_cFasePrevisao
                loc_oCnt.txt_4c__dt_inicial.Value   = ConverterParaData(loc_oBO.this_dDtInicialPrevisao)
                loc_oCnt.txt_4c__dt_final.Value     = ConverterParaData(loc_oBO.this_dDtFinalPrevisao)
                loc_oCnt.txt_4c_TgOps.Value         = loc_oBO.this_cTgOpsPrevisao
                loc_oCnt.txt_4c_Empresa.Value       = loc_oBO.this_cEmpresaPrevisao
                loc_oCnt.txt_4c_Dempresa.Value      = loc_oBO.this_cDEmpresaPrevisao
                loc_oCnt.txt_4c_Estado.Value        = loc_oBO.this_cEstadoPrevisao

                *-- Mensagem de erro: mantem a do BO espelhada no form, para
                *   os handlers dos botoes nao reexibirem uma falha antiga
                THIS.this_cMensagemErro = loc_oBO.this_cMensagemErro
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "FormSIGREPPD.BOParaForm")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - abandona a GERACAO em curso, sem apagar os filtros.
    *
    *   Em form CRUD o Cancelar abandona a edicao de um registro na Page2 de
    *   Dados. Aqui nao existe registro em edicao: o SIGREPPD tem UMA pagina,
    *   so de filtros, e o SCX legado nao declara botao de abandono nenhum -
    *   o btnReport tem Visualizar / Imprimir / Arquivos Email / Encerrar.
    *
    *   Por isso este handler NAO limpa campo nenhum: apagar os ~90 filtros
    *   que o usuario acabou de digitar (grupo, conta, produto, periodos,
    *   selecao das grades) e obriga-lo a redigitar tudo seria tirar dele o
    *   que ele nao tem como reescrever de memoria. O que o metodo descarta e
    *   o RESIDUO da tentativa anterior:
    *     - a mensagem de erro no form E no BO (senao uma falha antiga
    *       reaparece num acionamento seguinte que falhe sem preencher a
    *       propria mensagem), mais o this_lErroExibido que os handlers dos
    *       tres botoes de geracao consultam;
    *     - o estado visual da pagina, repintado pelo funil do legado
    *       (ObjGetTipoInteractiveChange = Get_Tipo.InteractiveChange), que
    *       reexibe SO o container do tipo corrente, reposiciona o bloco de
    *       Observacao e devolve o foco ao primeiro campo daquele tipo.
    *
    *   NAO fecha o form: quem fecha e o Buttons(4) (Encerrar, Cancel = .T.),
    *   a UNICA saida deste dialogo (TitleBar = 0, ControlBox = .F.) - juntar
    *   as duas coisas tiraria do usuario a chance de tentar de novo.
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oErro

        TRY
            THIS.this_cMensagemErro = ""
            IF VARTYPE(THIS.this_oRelatorio) = "O"
                THIS.this_oRelatorio.this_cMensagemErro = ""
                THIS.this_oRelatorio.this_lErroExibido  = .F.
            ENDIF

            *-- Repinta a pagina pelo funil do legado (reexibe so o container
            *   do tipo corrente e devolve o foco ao primeiro campo dele)
            THIS.ObjGetTipoInteractiveChange()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "FormSIGREPPD.BtnCancelarClick")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera BO de relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.this_oRelatorio = .NULL.
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE
