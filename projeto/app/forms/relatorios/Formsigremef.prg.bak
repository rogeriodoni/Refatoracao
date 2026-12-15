*==============================================================================
* FORMSIGREMEF.PRG
* Rel. de Movimenta" + CHR(231) + CHR(227) + "o de Estoque p/ Fornecedor
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: sigremef.SCX (frmrelatorio)
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais do form (Width=800, Height=300 - exatos do original)
*   * Init() / InicializarForm() / Destroy()
*   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
*   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Excel/Encerrar)
*   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
*
* FASE 4/8 - Form - Campos de Filtro (Page1)
*   * ConfigurarPaginaLista() - campos de filtro transcritos do SCX legado
*     (Empresa, Periodo, Grupo/Conta do Estoque, Fornecedor, Operacao, Saldo).
*     Top de cada controle = Top original - 85 (PageFrame.Top=85).
*   * AlternarPagina()         - funil de navegacao entre as Pages
*     (PageCount = 1: o legado tem uma unica superficie de filtros)
*   * TabIndex de todos os 21 controles transcrito do SCX legado
*     (ordem de tabulacao identica ao original - PILAR 1)
*
* FASE 5/8 - Form - Campos Principais (sem alteracao de codigo)
*   * SIGREMEF e' REPORT (frmrelatorio FLAT, PageCount=1): nao existe Page2
*     "Dados" como nos forms CRUD. Os 12 controles de entrada do legado
*     (10 TextBox + 2 OptionGroup - Empresa/Periodo/Grupo/Conta do Estoque/
*     Fornecedor/Operacao/Saldo) ja foram 100% transcritos na Fase 4, dentro
*     de ConfigurarPaginaLista(). Criar um ConfigurarPaginaDados() ou uma
*     Page2 so para casar com o layout generico de CRUD inventaria uma
*     superficie que o SCX legado nao tem (viola o PILAR 1).
*
* FASE 6/8 - Form - Lookups (Page1)
*   * ConfigurarEventos()     - BINDEVENT dos 4 campos de codigo com lookup
*     (Empresa/Grupo do Estoque/Conta do Estoque/Fornecedor) e da dependencia
*     Opcao_Operacao -> Opcao_Saldo.
*   * Empresa (SigCdEmp.Cemps/Razas), Grupo do Estoque (SigCdGcr.codigos/
*     descrs), Conta do Estoque e Fornecedor (ambos SigCdCli.Iclis/Rclis,
*     filtrados por SigCdCli.Grupos) - equivalentes a fAcessoEmpresa/
*     fAcessoContab/fAcessoContas do legado, que NAO foram portadas (regra
*     #13/#27): refeitos como SQL direto + FormBuscaAuxiliar, no padrao
*     canonico LostFocus (regra #47) - o legado so valida no Valid (=
*     LostFocus), sem atalho de tecla nos 4 campos.
*   * Conta do Estoque filtra por Grupos = Grupo do Estoque digitado (filtro
*     do proprio Valid legado); Fornecedor filtra por Grupos =
*     this_oRelatorio.this_cGrupoPadraoFornecedor (SigCdPam.grpadfors,
*     carregado no Init do BO - equivalente a "Grupo = CrSigCdPam.grpadfors"
*     do legado). Os dois filtros sao PRESERVADOS tambem no fallback "mostra
*     tudo" do picker - sao filtro de regra de negocio, nao de busca textual
*     (nao confundir com a regra #50 sobre universo vazio).
*   * AjustarDependenciaSaldo() - BINDEVENT InteractiveChange em
*     obj_4c_Opcao_Operacao, equivalente a Option1/2/3.Valid do legado:
*     Operacao <> Ambas desabilita e forca Saldo = Nao; Operacao = Ambas
*     habilita Saldo.
*   * this_lEmLookup - guarda de reentrancia (regra #37): o picker eh MODAL
*     e redispara o proprio LostFocus ao perder/retomar o foco. Corpo real
*     em <Nome>Exec() para sobreviver a RETURN antecipado (campo vazio).
*
* FASE 7/8 - Form - Eventos Principais
*   * BtnVisualizarClick / BtnImprimirClick / BtnEmailClick / BtnEncerrarClick
*     ligados aos Buttons(1..4) do cmg_4c_Botoes, equivalentes aos PROCEDURE
*     visualizacao / impressao / sair do btnReport legado.
*   * FormParaRelatorio() - copia os 12 filtros da tela para o sigremefBO
*     (mesmo bloco de leitura do inicio do PROCEDURE processamento legado).
*
* FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
*   * AtualizarEstadoDescricoes() - os 4 PROCEDURE When do legado
*     (<descricao>.Enabled = EMPTY(<codigo>.Value)), chamados no FUNIL.
*   * ValidarDempresa / ValidarDsGrEstoque / ValidarDsEstoque / ValidarDsForn
*     (+ <Nome>Exec) - reverse lookup pela DESCRICAO, equivalente ao modo 'D'
*     de fAcessoEmpresa / fAcessoContab / fAcessoContas nos Valid dos campos
*     Get_Dempresa / get_Ds_GrEstoque / Get_Ds_Estoque / get_ds_Forn.
*   * AbrirBusca*(par_cValor) - os 4 pickers passam a aceitar o valor de
*     filtro do chamador, para o lookup pela descricao reusar o mesmo picker.
*   * LimparCampos() - restaura os filtros ao estado em que a tela abriu
*     (padroes de SigCdPam vindos de this_cPadrao*, cacheados no
*     InicializarForm antes de qualquer FormParaRelatorio).
*   * FormParaBO() / BOParaForm() - nomes canonicos do contrato do pipeline;
*     FormParaBO delega para FormParaRelatorio e BOParaForm eh o inverso.
*   * HabilitarCampos() - liga/desliga os 12 controles de filtro, reaplicando
*     os estados derivados (When das descricoes e Operacao -> Saldo).
*   * CarregarLista() / AjustarBotoesPorModo() - contrato do pipeline em form
*     FLAT: recarrega o estado derivado da superficie de filtros (sem tocar
*     nos valores digitados) e mantem os 4 botoes do relatorio disponiveis.
*   * BtnBuscarClick / BtnSalvarClick / BtnCancelarClick - nomes canonicos
*     mapeados para o que o legado de fato faz: Visualizar, Imprimir e
*     limpar os filtros.
*==============================================================================

DEFINE CLASS Formsigremef AS FormBase

    *-- Dimensoes e aparencia (Width=800/Height=300 exatos do original - layout.json)
    Height      = 300
    Width       = 800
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
    this_oRelatorio    = .NULL.
    this_cMensagemErro = ""

    *-- Guarda de reentrancia dos lookups (regra #37) - picker modal pode
    *-- redisparar o proprio LostFocus ao perder/retomar o foco
    this_lEmLookup = .F.

    *-- Padroes de SigCdPam lidos pelo Init do BO (Grupo e Conta do Estoque).
    *-- Cacheados no InicializarForm porque FormParaRelatorio() sobrescreve as
    *-- properties do BO com o que o usuario digitou - LimparCampos precisa do
    *-- valor ORIGINAL para restaurar a tela ao estado em que ela abriu.
    this_cPadraoCdGrEstoque = ""
    this_cPadraoDsGrEstoque = ""
    this_cPadraoCdEstoque   = ""
    this_cPadraoDsEstoque   = ""

    *--------------------------------------------------------------------------
    * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura base do formulario de relatorio
    *   1. Define Caption / Picture (fundo)
    *   2. Cria sigremefBO (Init carrega defaults de SigCdPam - Grupo/Conta
    *      do Estoque e Grupo padrao de Fornecedores)
    *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso   = .F.
        loc_lContinuar = .T.
        TRY
            THIS.Caption = "Rel. de Movimenta" + CHR(231) + CHR(227) + "o de " + ;
                           "Estoque p/ Fornecedor"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("sigremefBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar sigremefBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            *-- Validar que o Init do BO carregou os defaults de SigCdPam
            *-- (pula em modo UI sem conexao SQL)
            IF loc_lContinuar AND ;
               (TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI)
                IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Erro")
                    loc_lContinuar = .F.
                ENDIF
            ENDIF

            *-- Cache dos padroes de SigCdPam carregados pelo Init do BO, ANTES de
            *-- qualquer FormParaRelatorio() (que sobrescreve as properties do BO
            *-- com o que o usuario digitar). LimparCampos() restaura a partir daqui.
            IF loc_lContinuar AND VARTYPE(THIS.this_oRelatorio) = "O"
                THIS.this_cPadraoCdGrEstoque = THIS.this_oRelatorio.this_cCdGrEstoque
                THIS.this_cPadraoDsGrEstoque = THIS.this_oRelatorio.this_cDsGrEstoque
                THIS.this_cPadraoCdEstoque   = THIS.this_oRelatorio.this_cCdEstoque
                THIS.this_cPadraoDsEstoque   = THIS.this_oRelatorio.this_cDsEstoque
            ENDIF

            IF loc_lContinuar
                *-- Cabecalho escuro com titulo (equivalente a cntSombra)
                THIS.ConfigurarCabecalho()

                *-- Botoes do relatorio (Visualizar / Imprimir / Excel / Encerrar)
                THIS.ConfigurarBotoes()

                *-- PageFrame com pagina de filtros
                THIS.ConfigurarPageFrame()

                *-- Campos de filtro na Page1 (Empresa/Periodo/Grupo/Conta/
                *-- Fornecedor/Operacao/Saldo)
                THIS.ConfigurarPaginaLista()

                *-- Lookups (Empresa/Grupo do Estoque/Conta do Estoque/
                *-- Fornecedor) e dependencia Opcao_Operacao -> Opcao_Saldo
                THIS.ConfigurarEventos()

                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                *-- Estado derivado da tela, no FUNIL (Fase 8): o When das 4
                *-- descricoes (so aceitam digitacao com o codigo vazio), a
                *-- dependencia Operacao -> Saldo e os botoes do relatorio.
                THIS.AtualizarEstadoDescricoes()
                THIS.AjustarDependenciaSaldo()
                THIS.AjustarBotoesPorModo()

                *-- NUNCA setar THIS.Visible no form raiz aqui: InicializarForm
                *-- roda DENTRO do CREATEOBJECT, antes do Show(), e exibir o form
                *-- neste ponto torna WindowType READ-ONLY - o TestFormWrapper
                *-- falha com "Property WINDOWTYPE is read-only" ao forcar
                *-- WindowType = 0. Quem exibe a tela eh o Show(). Os containers
                *-- internos (cnt_/cmg_/pgf_) sim levam .Visible = .T. explicito,
                *-- porque AddObject os cria invisiveis.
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
    *   Equivalente ao cntSombra do frmrelatorio legado (herdado, nao esta no
    *   dump do SCX especifico do SIGREMEF).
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
                .Caption   = "Rel. de Movimenta" + CHR(231) + CHR(227) + "o de " + ;
                             "Estoque p/ Fornecedor"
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
                .Caption   = "Rel. de Movimenta" + CHR(231) + CHR(227) + "o de " + ;
                             "Estoque p/ Fornecedor"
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
    *   Canonico framework frmrelatorio: Top=0, Left=529, Width=273, Height=80,
    *   ButtonCount=4. Botoes: Visualizar(5), Imprimir(71), Email(137),
    *   Encerrar(203) - W=65. Eventos Click vinculados na Fase 7/8.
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

            *-- Arquivos Email (geracao de planilha - nome interno legado "DocExcel")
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
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
    *   Form REPORT FLAT: controles de filtro sao adicionados em Page1 nas
    *   fases seguintes (4-6). Posicionado logo abaixo do cabecalho.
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
    * AlternarPagina - Funil unico de navegacao entre as Pages do pgf_4c_Paginas
    *   Form REPORT: o legado SIGREMEF tem UMA superficie de filtros, entao o
    *   PageFrame nasce com PageCount = 1 ("Filtros") - nao existe Page de
    *   Dados a alternar, e inventar uma violaria o PILAR 1.
    *   O metodo existe porque eh o funil de navegacao da API de form do
    *   projeto: TesteAutomatico.prg o chama como oForm.AlternarPagina(N) de
    *   FORA da classe, por isso eh PUBLIC (regra #3 - PROTECTED falharia em
    *   runtime com "Property ALTERNARPAGINA is not found").
    *   O limite superior eh lido de PageCount em runtime, nunca fixado em 2:
    *   assim o metodo continua correto se alguma fase seguinte acrescentar
    *   uma Page, e pedido fora de faixa cai de volta na Page1 em vez de
    *   estourar "Invalid subscript reference".
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_nPagina

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF

        loc_nPagina = 1
        IF VARTYPE(par_nPagina) = "N" AND par_nPagina >= 1 AND ;
           par_nPagina <= THIS.pgf_4c_Paginas.PageCount
            loc_nPagina = par_nPagina
        ENDIF

        THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
        THIS.pgf_4c_Paginas.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - Campos de filtro do relatorio (Page1)
    *   Transcrito do SCX legado (sigremef_form_codigo_fonte.txt). Todos os
    *   controles eram filhos diretos do form legado (sem container); aqui
    *   viram filhos de pgf_4c_Paginas.Page1, cujo Top = 85 em relacao ao
    *   form - por isso Top migrado = Top legado - 85.
    *   Grupo/Conta do Estoque sao preenchidos com os defaults que
    *   sigremefBO.Init() ja carregou de SigCdPam (equivalente ao
    *   ThisForm.get_cd_grestoque.Value = cGrupo etc. do Init legado).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina, loc_cCdGrEstoque, loc_cDsGrEstoque, loc_cCdEstoque, loc_cDsEstoque

        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_cCdGrEstoque = ""
        loc_cDsGrEstoque = ""
        loc_cCdEstoque   = ""
        loc_cDsEstoque   = ""
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            loc_cCdGrEstoque = THIS.this_oRelatorio.this_cCdGrEstoque
            loc_cDsGrEstoque = THIS.this_oRelatorio.this_cDsGrEstoque
            loc_cCdEstoque   = THIS.this_oRelatorio.this_cCdEstoque
            loc_cDsEstoque   = THIS.this_oRelatorio.this_cDsEstoque
        ENDIF

        *-- ===== EMPRESA (legado Say3 Top=99->14, Get_Empresa Top=96->11, Get_Dempresa Top=96->11) =====
        loc_oPagina.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPagina.lbl_4c_Label3
            .Top       = 14
            .Left      = 223
            .TabIndex  = 13
            .Width     = 50
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Empresa :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Empresa", "TextBox")
        WITH loc_oPagina.txt_4c_Empresa
            .Top       = 11
            .Left      = 277
            .TabIndex  = 1
            .Width     = 33
            .Height    = 23
            .MaxLength = 3
            .Value     = IIF(TYPE("go_4c_Sistema") = "O", go_4c_Sistema.cCodEmpresa, "")
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Dempresa", "TextBox")
        WITH loc_oPagina.txt_4c_Dempresa
            .Top       = 11
            .Left      = 312
            .TabIndex  = 2
            .Width     = 284
            .Height    = 23
            .Value     = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(90, 90, 90)
            .Enabled   = .F.
            .Visible   = .T.
        ENDWITH

        *-- ===== PERIODO (legado lbl_periodo Top=124->39, get_ldDtIni Top=121->36, get_ldDtFim Top=121->36) =====
        loc_oPagina.AddObject("lbl_4c_Lbl_periodo", "Label")
        WITH loc_oPagina.lbl_4c_Lbl_periodo
            .Top       = 39
            .Left      = 228
            .TabIndex  = 19
            .Width     = 45
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Per" + CHR(237) + "odo :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__ldDtIni", "TextBox")
        WITH loc_oPagina.txt_4c__ldDtIni
            .Top           = 36
            .Left          = 277
            .TabIndex      = 3
            .Width         = 80
            .Height        = 23
            .Value         = DATE()
            .InputMask     = "99/99/9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_Lbl_periodo_a", "Label")
        WITH loc_oPagina.lbl_4c_Lbl_periodo_a
            .Top       = 41
            .Left      = 361
            .TabIndex  = 21
            .Width     = 8
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = CHR(224)
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__ldDtFim", "TextBox")
        WITH loc_oPagina.txt_4c__ldDtFim
            .Top           = 36
            .Left          = 373
            .TabIndex      = 4
            .Width         = 80
            .Height        = 23
            .Value         = DATE()
            .InputMask     = "99/99/9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- ===== FORNECEDOR (legado Say4 Top=149->64, get_cd_Forn Top=146->61, get_ds_Forn Top=146->61) =====
        loc_oPagina.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPagina.lbl_4c_Label4
            .Top       = 64
            .Left      = 209
            .TabIndex  = 17
            .Width     = 64
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Fornecedor :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__cd_Forn", "TextBox")
        WITH loc_oPagina.txt_4c__cd_Forn
            .Top           = 61
            .Left          = 277
            .TabIndex      = 5
            .Width         = 80
            .Height        = 25
            .Value         = ""
            .MaxLength     = 10
            .Format        = "K"
            .Alignment     = 0
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__ds_Forn", "TextBox")
        WITH loc_oPagina.txt_4c__ds_Forn
            .Top           = 61
            .Left          = 359
            .TabIndex      = 6
            .Width         = 290
            .Height        = 25
            .Value         = ""
            .MaxLength     = 40
            .Format        = "K"
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Enabled       = .F.
            .Visible       = .T.
        ENDWITH

        *-- ===== GRUPO DO ESTOQUE (legado Say2 Top=177->92, get_Cd_GrEstoque Top=173->88, get_Ds_GrEstoque Top=173->88) =====
        loc_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.lbl_4c_Label2
            .Top       = 92
            .Left      = 175
            .TabIndex  = 16
            .Width     = 98
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Grupo  do Estoque :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__Cd_GrEstoque", "TextBox")
        WITH loc_oPagina.txt_4c__Cd_GrEstoque
            .Top           = 88
            .Left          = 277
            .TabIndex      = 7
            .Width         = 80
            .Height        = 25
            .Value         = loc_cCdGrEstoque
            .MaxLength     = 10
            .Format        = "K"
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__Ds_GrEstoque", "TextBox")
        WITH loc_oPagina.txt_4c__Ds_GrEstoque
            .Top           = 88
            .Left          = 359
            .TabIndex      = 8
            .Width         = 150
            .Height        = 25
            .Value         = loc_cDsGrEstoque
            .MaxLength     = 20
            .Format        = "K"
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Enabled       = .F.
            .Visible       = .T.
        ENDWITH

        *-- ===== Espacador decorativo (legado Say1 " ", Top=162->77) =====
        loc_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPagina.lbl_4c_Label1
            .Top       = 77
            .Left      = 139
            .TabIndex  = 15
            .Width     = 5
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = " "
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- ===== CONTA DO ESTOQUE (legado Say7 Top=203->118, Get_Cd_Estoque Top=200->115, Get_Ds_Estoque Top=200->115) =====
        loc_oPagina.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPagina.lbl_4c_Label7
            .Top       = 118
            .Left      = 178
            .TabIndex  = 18
            .Width     = 95
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Conta do Estoque :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Cd_Estoque", "TextBox")
        WITH loc_oPagina.txt_4c_Cd_Estoque
            .Top           = 115
            .Left          = 277
            .TabIndex      = 9
            .Width         = 80
            .Height        = 25
            .Value         = loc_cCdEstoque
            .MaxLength     = 10
            .Format        = "K"
            .Alignment     = 0
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Ds_Estoque", "TextBox")
        WITH loc_oPagina.txt_4c_Ds_Estoque
            .Top           = 115
            .Left          = 359
            .TabIndex      = 10
            .Width         = 290
            .Height        = 25
            .Value         = loc_cDsEstoque
            .MaxLength     = 40
            .Format        = "K"
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Enabled       = .F.
            .Visible       = .T.
        ENDWITH

        *-- ===== OPERACAO (legado Say5 "Opcao :" Top=231->146, Opcao_Operacao Top=227->142) =====
        loc_oPagina.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPagina.lbl_4c_Label5
            .Top       = 146
            .Left      = 233
            .TabIndex  = 14
            .Width     = 40
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Op" + CHR(231) + CHR(227) + "o :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_Opcao_Operacao", "OptionGroup")
        WITH loc_oPagina.obj_4c_Opcao_Operacao
            .Top         = 142
            .Left        = 277
            .TabIndex    = 11
            .Width       = 195
            .Height      = 28
            .ButtonCount = 3
            .BackStyle   = 0
            .BorderStyle = 0
            .Themes      = .F.
            .Value       = 1
            WITH .Buttons(1)
                .Caption   = "Entrada"
                .Top       = 5
                .Left      = 5
                .Width     = 65
                .Height    = 17
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
            WITH .Buttons(2)
                .Caption   = "Sa" + CHR(237) + "da"
                .Top       = 5
                .Left      = 72
                .Width     = 55
                .Height    = 17
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
            WITH .Buttons(3)
                .Caption   = "Ambas"
                .Top       = 6
                .Left      = 129
                .Width     = 61
                .Height    = 17
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
                .WordWrap        = .T.
            ENDWITH
            .Visible = .T.
        ENDWITH

        *-- ===== SALDO ANTERIOR (legado Say6 "Saldo :" Top=253->168, Opcao_Saldo Top=247->162) =====
        loc_oPagina.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPagina.lbl_4c_Label6
            .Top       = 168
            .Left      = 238
            .TabIndex  = 20
            .Width     = 35
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Saldo :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_Opcao_Saldo", "OptionGroup")
        WITH loc_oPagina.obj_4c_Opcao_Saldo
            .Top         = 162
            .Left        = 277
            .TabIndex    = 12
            .Width       = 118
            .Height      = 27
            .ButtonCount = 2
            .BackStyle   = 0
            .BorderStyle = 0
            .Themes      = .F.
            .Value       = 2
            .Enabled     = .F.
            WITH .Buttons(1)
                .Caption   = "Sim"
                .Top       = 5
                .Left      = 5
                .Width     = 41
                .Height    = 17
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
            WITH .Buttons(2)
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 5
                .Left      = 72
                .Width     = 41
                .Height    = 17
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
            .Visible = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarEventos - BINDEVENT dos lookups e da dependencia Operacao/Saldo
    *   PUBLIC (sem PROTECTED) - regra #3, BINDEVENT exige metodo alvo PUBLIC.
    *--------------------------------------------------------------------------
    PROCEDURE ConfigurarEventos()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *-- Empresa (SigCdEmp.Cemps/Razas)
        BINDEVENT(loc_oPagina.txt_4c_Empresa, "LostFocus", THIS, "ValidarEmpresa")

        *-- Grupo do Estoque (SigCdGcr.codigos/descrs)
        BINDEVENT(loc_oPagina.txt_4c__Cd_GrEstoque, "LostFocus", THIS, "ValidarGrEstoque")

        *-- Conta do Estoque (SigCdCli.Iclis/Rclis, filtrado por Grupos = Grupo do Estoque)
        BINDEVENT(loc_oPagina.txt_4c_Cd_Estoque, "LostFocus", THIS, "ValidarCdEstoque")

        *-- Fornecedor (SigCdCli.Iclis/Rclis, filtrado por Grupos = grupo padrao de fornecedores)
        BINDEVENT(loc_oPagina.txt_4c__cd_Forn, "LostFocus", THIS, "ValidarCdForn")

        *-- Reverse lookup dos campos de DESCRICAO (Fase 8) - equivalente aos
        *-- PROCEDURE Valid modo 'D' de Get_Dempresa / get_Ds_GrEstoque /
        *-- Get_Ds_Estoque / get_ds_Forn: busca pela descricao e preenche o par.
        BINDEVENT(loc_oPagina.txt_4c_Dempresa, "LostFocus", THIS, "ValidarDempresa")
        BINDEVENT(loc_oPagina.txt_4c__Ds_GrEstoque, "LostFocus", THIS, "ValidarDsGrEstoque")
        BINDEVENT(loc_oPagina.txt_4c_Ds_Estoque, "LostFocus", THIS, "ValidarDsEstoque")
        BINDEVENT(loc_oPagina.txt_4c__ds_Forn, "LostFocus", THIS, "ValidarDsForn")

        *-- Operacao (Entrada/Saida/Ambas) habilita/desabilita Saldo Anterior
        BINDEVENT(loc_oPagina.obj_4c_Opcao_Operacao, "InteractiveChange", THIS, "AjustarDependenciaSaldo")

        *-- Botoes do relatorio (Visualizar/Imprimir/Arquivos Email/Encerrar) -
        *-- BINDEVENT no Buttons(N), nunca no CommandGroup (regra do framework
        *-- frmrelatorio: btnReport eh CommandGroup, cada botao eh um Buttons(N))
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnEmailClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Copia os filtros digitados para o BO de relatorio
    *   Equivalente ao bloco de variaveis lidas do form no inicio do
    *   PROCEDURE processamento do legado (Empresa/ldDtIni/ldDtFim/lnSaldo/
    *   lcOpers/lcForn/lcdForn/lcGrupo/lcConta).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        WITH THIS.this_oRelatorio
            .this_cEmpresa     = ALLTRIM(loc_oPagina.txt_4c_Empresa.Value)
            .this_cDescEmpresa = ALLTRIM(loc_oPagina.txt_4c_Dempresa.Value)
            .this_dDtIni       = loc_oPagina.txt_4c__ldDtIni.Value
            .this_dDtFim       = loc_oPagina.txt_4c__ldDtFim.Value
            .this_cCdGrEstoque = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
            .this_cDsGrEstoque = ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value)
            .this_cCdEstoque   = ALLTRIM(loc_oPagina.txt_4c_Cd_Estoque.Value)
            .this_cDsEstoque   = ALLTRIM(loc_oPagina.txt_4c_Ds_Estoque.Value)
            .this_cCdForn      = ALLTRIM(loc_oPagina.txt_4c__cd_Forn.Value)
            .this_cDsForn      = ALLTRIM(loc_oPagina.txt_4c__ds_Forn.Value)
            .this_nOperacao    = loc_oPagina.obj_4c_Opcao_Operacao.Value
            .this_nSaldo       = loc_oPagina.obj_4c_Opcao_Saldo.Value
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Preview do relatorio na tela
    *   Equivalente ao PROCEDURE visualizacao do legado
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Visualizar()
            IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Visualizar")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Envia o relatorio para a impressora (com dialogo)
    *   Equivalente ao PROCEDURE impressao do legado
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Imprimir()
            IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEmailClick - Gera arquivo (planilha) do relatorio para envio por email
    *--------------------------------------------------------------------------
    PROCEDURE BtnEmailClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.GerarExcel()
            IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Arquivos Email")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Fecha o formulario
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarEmpresa / ValidarEmpresaExec - LostFocus de txt_4c_Empresa
    *   Equivalente a Get_Empresa.Valid (=fAcessoEmpresa(Usuar,'C',...)) do
    *   legado - fAcessoEmpresa NAO foi portada (regra #13), refeito como
    *   SQL exato em SigCdEmp + picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarEmpresa()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarEmpresaExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarEmpresaExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_Empresa.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_Dempresa.Value = ""
            loc_oPagina.txt_4c_Dempresa.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EmpresaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
                SELECT cursor_4c_EmpresaVal
                loc_oPagina.txt_4c_Empresa.Value  = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
                loc_oPagina.txt_4c_Dempresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
            ELSE
                THIS.AbrirBuscaEmpresa()
            ENDIF
            IF USED("cursor_4c_EmpresaVal")
                USE IN cursor_4c_EmpresaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_Empresa.Refresh
        loc_oPagina.txt_4c_Dempresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaEmpresa - picker por Cemps/Razas em SigCdEmp
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaEmpresa(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, ;
              loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        *-- Valor de filtro do picker: o informado pelo chamador (lookup pela
        *-- DESCRICAO, Fase 8) ou, na ausencia dele, o codigo digitado no campo
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c_Empresa.Value))
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Empresa"

        IF USED("cursor_4c_BuscaEmpresa")
            USE IN cursor_4c_BuscaEmpresa
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps"
            ELSE
                loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp " + ;
                           "WHERE Cemps LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(Razas) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY Cemps"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEmpresa")

            *-- Fallback: se o filtro textual nao trouxe nada, mostra a lista completa
            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaEmpresa")
                    USE IN cursor_4c_BuscaEmpresa
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps", ;
                    "cursor_4c_BuscaEmpresa")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0
                MsgAviso("Nenhuma empresa encontrada.", "Empresa")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEmpresa"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpresa")
                        SELECT cursor_4c_BuscaEmpresa
                        loc_oPagina.txt_4c_Empresa.Value  = ALLTRIM(cursor_4c_BuscaEmpresa.Cemps)
                        loc_oPagina.txt_4c_Dempresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Razas)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaEmpresa")
            USE IN cursor_4c_BuscaEmpresa
        ENDIF
        loc_oPagina.txt_4c_Empresa.Refresh
        loc_oPagina.txt_4c_Dempresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarGrEstoque / ValidarGrEstoqueExec - LostFocus de txt_4c__Cd_GrEstoque
    *   Equivalente a get_Cd_GrEstoque.Valid (fAcessoContab(Usuar,'C',...)) do
    *   legado - fAcessoContab NAO foi portada, refeito como SQL exato em
    *   SigCdGcr + picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarGrEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarGrEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarGrEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__Ds_GrEstoque.Value = ""
            loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 codigos, descrs FROM SigCdGcr WHERE codigos = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_GrEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_GrEstoqueVal") AND !EOF("cursor_4c_GrEstoqueVal")
                SELECT cursor_4c_GrEstoqueVal
                loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_GrEstoqueVal.codigos)
                loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_GrEstoqueVal.descrs)
            ELSE
                THIS.AbrirBuscaGrEstoque()
            ENDIF
            IF USED("cursor_4c_GrEstoqueVal")
                USE IN cursor_4c_GrEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
        loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaGrEstoque - picker por codigos/descrs em SigCdGcr
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaGrEstoque(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, ;
              loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        *-- Valor de filtro do picker: o informado pelo chamador (lookup pela
        *-- DESCRICAO, Fase 8) ou, na ausencia dele, o codigo digitado no campo
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value))
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Grupo do Estoque"

        IF USED("cursor_4c_BuscaGrEstoque")
            USE IN cursor_4c_BuscaGrEstoque
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT codigos, descrs FROM SigCdGcr ORDER BY codigos"
            ELSE
                loc_cSQL = "SELECT codigos, descrs FROM SigCdGcr " + ;
                           "WHERE codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY codigos"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGrEstoque")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaGrEstoque") OR RECCOUNT("cursor_4c_BuscaGrEstoque") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaGrEstoque")
                    USE IN cursor_4c_BuscaGrEstoque
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT codigos, descrs FROM SigCdGcr ORDER BY codigos", ;
                    "cursor_4c_BuscaGrEstoque")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaGrEstoque") OR RECCOUNT("cursor_4c_BuscaGrEstoque") = 0
                MsgAviso("Nenhum grupo do estoque encontrado.", "Grupo do Estoque")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaGrEstoque"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrEstoque")
                        SELECT cursor_4c_BuscaGrEstoque
                        loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrEstoque.codigos)
                        loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrEstoque.descrs)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaGrEstoque")
            USE IN cursor_4c_BuscaGrEstoque
        ENDIF
        loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
        loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdEstoque / ValidarCdEstoqueExec - LostFocus de txt_4c_Cd_Estoque
    *   Equivalente a Get_Cd_Estoque.Valid (fAcessoContas(Usuar,Grupo,'C',...),
    *   Grupo = ThisForm.get_cd_grestoque.Value) do legado - fAcessoContas NAO
    *   foi portada, refeito como SQL exato em SigCdCli filtrado por
    *   Grupos = Grupo do Estoque + picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarCdEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarCdEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_Cd_Estoque.Value)
        loc_cGrupo  = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_Ds_Estoque.Value = ""
            loc_oPagina.txt_4c_Ds_Estoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND Iclis = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_CdEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_CdEstoqueVal") AND !EOF("cursor_4c_CdEstoqueVal")
                SELECT cursor_4c_CdEstoqueVal
                loc_oPagina.txt_4c_Cd_Estoque.Value = ALLTRIM(cursor_4c_CdEstoqueVal.Iclis)
                loc_oPagina.txt_4c_Ds_Estoque.Value = ALLTRIM(cursor_4c_CdEstoqueVal.Rclis)
            ELSE
                THIS.AbrirBuscaCdEstoque()
            ENDIF
            IF USED("cursor_4c_CdEstoqueVal")
                USE IN cursor_4c_CdEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_Cd_Estoque.Refresh
        loc_oPagina.txt_4c_Ds_Estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaCdEstoque - picker por Iclis/Rclis em SigCdCli, filtrado por
    *   Grupos = Grupo do Estoque (filtro de regra de negocio - preservado
    *   tambem no fallback "mostra tudo", nunca descartado).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaCdEstoque(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cGrupo, loc_cFiltroGrupo, ;
              loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        *-- Valor de filtro do picker: o informado pelo chamador (lookup pela
        *-- DESCRICAO, Fase 8) ou, na ausencia dele, o codigo digitado no campo
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c_Cd_Estoque.Value))
        loc_cGrupo  = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Conta do Estoque"
        loc_cFiltroGrupo = "Grupos = " + EscaparSQL(loc_cGrupo)

        IF USED("cursor_4c_BuscaCdEstoque")
            USE IN cursor_4c_BuscaCdEstoque
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis"
            ELSE
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli " + ;
                           "WHERE " + loc_cFiltroGrupo + ;
                           " AND (Iclis LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(Rclis) LIKE " + EscaparSQL(loc_cValor + "%") + ") " + ;
                           "ORDER BY Iclis"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCdEstoque")

            *-- Fallback mantem SEMPRE o filtro de Grupos - nao eh busca
            *-- textual, eh regra de negocio (contas pertencem a um grupo)
            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaCdEstoque") OR RECCOUNT("cursor_4c_BuscaCdEstoque") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaCdEstoque")
                    USE IN cursor_4c_BuscaCdEstoque
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis", ;
                    "cursor_4c_BuscaCdEstoque")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaCdEstoque") OR RECCOUNT("cursor_4c_BuscaCdEstoque") = 0
                MsgAviso("Nenhuma conta do estoque encontrada para o grupo informado.", "Conta do Estoque")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaCdEstoque"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCdEstoque")
                        SELECT cursor_4c_BuscaCdEstoque
                        loc_oPagina.txt_4c_Cd_Estoque.Value = ALLTRIM(cursor_4c_BuscaCdEstoque.Iclis)
                        loc_oPagina.txt_4c_Ds_Estoque.Value = ALLTRIM(cursor_4c_BuscaCdEstoque.Rclis)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaCdEstoque")
            USE IN cursor_4c_BuscaCdEstoque
        ENDIF
        loc_oPagina.txt_4c_Cd_Estoque.Refresh
        loc_oPagina.txt_4c_Ds_Estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdForn / ValidarCdFornExec - LostFocus de txt_4c__cd_Forn
    *   Equivalente a get_cd_Forn.Valid (fAcessoContas(Usuar,Grupo,'C',...),
    *   Grupo = CrSigCdPam.grpadfors) do legado - refeito como SQL exato em
    *   SigCdCli filtrado por Grupos = grupo padrao de fornecedores (carregado
    *   no Init do BO) + picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdForn()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarCdFornExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarCdFornExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__cd_Forn.Value)
        loc_cGrupo  = ""
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            loc_cGrupo = ALLTRIM(THIS.this_oRelatorio.this_cGrupoPadraoFornecedor)
        ENDIF

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__ds_Forn.Value = ""
            loc_oPagina.txt_4c__ds_Forn.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND Iclis = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_CdFornVal")
            IF loc_nResult > 0 AND USED("cursor_4c_CdFornVal") AND !EOF("cursor_4c_CdFornVal")
                SELECT cursor_4c_CdFornVal
                loc_oPagina.txt_4c__cd_Forn.Value = ALLTRIM(cursor_4c_CdFornVal.Iclis)
                loc_oPagina.txt_4c__ds_Forn.Value = ALLTRIM(cursor_4c_CdFornVal.Rclis)
            ELSE
                THIS.AbrirBuscaCdForn()
            ENDIF
            IF USED("cursor_4c_CdFornVal")
                USE IN cursor_4c_CdFornVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__cd_Forn.Refresh
        loc_oPagina.txt_4c__ds_Forn.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaCdForn - picker por Iclis/Rclis em SigCdCli, filtrado por
    *   Grupos = grupo padrao de fornecedores (filtro de regra de negocio -
    *   preservado tambem no fallback "mostra tudo", nunca descartado).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaCdForn(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cGrupo, loc_cFiltroGrupo, ;
              loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        *-- Valor de filtro do picker: o informado pelo chamador (lookup pela
        *-- DESCRICAO, Fase 8) ou, na ausencia dele, o codigo digitado no campo
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c__cd_Forn.Value))
        loc_cGrupo  = ""
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            loc_cGrupo = ALLTRIM(THIS.this_oRelatorio.this_cGrupoPadraoFornecedor)
        ENDIF
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Fornecedor"
        loc_cFiltroGrupo = "Grupos = " + EscaparSQL(loc_cGrupo)

        IF USED("cursor_4c_BuscaCdForn")
            USE IN cursor_4c_BuscaCdForn
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis"
            ELSE
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli " + ;
                           "WHERE " + loc_cFiltroGrupo + ;
                           " AND (Iclis LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(Rclis) LIKE " + EscaparSQL(loc_cValor + "%") + ") " + ;
                           "ORDER BY Iclis"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCdForn")

            *-- Fallback mantem SEMPRE o filtro de Grupos - eh o grupo padrao
            *-- de fornecedores (SigCdPam.grpadfors), nao busca textual
            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaCdForn") OR RECCOUNT("cursor_4c_BuscaCdForn") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaCdForn")
                    USE IN cursor_4c_BuscaCdForn
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis", ;
                    "cursor_4c_BuscaCdForn")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaCdForn") OR RECCOUNT("cursor_4c_BuscaCdForn") = 0
                MsgAviso("Nenhum fornecedor encontrado para o grupo padr" + CHR(227) + "o.", "Fornecedor")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaCdForn"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCdForn")
                        SELECT cursor_4c_BuscaCdForn
                        loc_oPagina.txt_4c__cd_Forn.Value = ALLTRIM(cursor_4c_BuscaCdForn.Iclis)
                        loc_oPagina.txt_4c__ds_Forn.Value = ALLTRIM(cursor_4c_BuscaCdForn.Rclis)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaCdForn")
            USE IN cursor_4c_BuscaCdForn
        ENDIF
        loc_oPagina.txt_4c__cd_Forn.Refresh
        loc_oPagina.txt_4c__ds_Forn.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarDependenciaSaldo - InteractiveChange de obj_4c_Opcao_Operacao
    *   Equivalente a Option1.Valid/Option2.Valid (Operacao = Entrada/Saida:
    *   desabilita Saldo e forca Value=2/"Nao") e Option3.Valid (Operacao =
    *   Ambas: habilita Saldo) do legado.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarDependenciaSaldo()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        IF loc_oPagina.obj_4c_Opcao_Operacao.Value = 3
            loc_oPagina.obj_4c_Opcao_Saldo.Enabled = .T.
        ELSE
            loc_oPagina.obj_4c_Opcao_Saldo.Enabled = .F.
            loc_oPagina.obj_4c_Opcao_Saldo.Value   = 2
        ENDIF
    ENDPROC

    *==========================================================================
    * FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
    *
    * Reverse lookup dos 4 campos de DESCRICAO (Get_Dempresa / get_Ds_GrEstoque
    * / Get_Ds_Estoque / get_ds_Forn do legado). Cada um tem no SCX:
    *   - PROCEDURE Valid -> fAcessoEmpresa/fAcessoContab/fAcessoContas no modo
    *     'D' (busca pela DESCRICAO e preenche os dois campos); descricao vazia
    *     LIMPA o campo de codigo.
    *   - PROCEDURE When  -> Return(IsEmpty(<campo de codigo>.Value)), ou seja,
    *     a descricao so aceita digitacao enquanto o CODIGO esta vazio.
    * As tres funcoes f* nao foram portadas (regra #13/#27) e sao refeitas aqui
    * como SQL exato na coluna de descricao + picker no miss (regra #50: miss
    * NAO exibe aviso e NAO apaga o que o usuario digitou - o picker ja eh o
    * feedback e o texto digitado vira o LIKE prefix dele).
    * O When vira AtualizarEstadoDescricoes(), chamado no FUNIL (fim do
    * InicializarForm, depois de cada Validar*, no LimparCampos, no
    * HabilitarCampos e no CarregarLista) - BINDEVENT em "When" nao dispara de
    * forma confiavel em TextBox e o BINDEVENT descarta o retorno do delegate.
    *==========================================================================

    *--------------------------------------------------------------------------
    * AtualizarEstadoDescricoes - equivalente aos 4 PROCEDURE When do legado
    *   <campo de descricao>.Enabled = EMPTY(<campo de codigo>.Value)
    *   PUBLIC: chamado pelos funis de Validar*/LimparCampos/HabilitarCampos.
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarEstadoDescricoes()
        LOCAL loc_oPagina, loc_lProsseguir

        loc_lProsseguir = (VARTYPE(THIS.pgf_4c_Paginas) = "O")
        IF loc_lProsseguir
            loc_oPagina = THIS.pgf_4c_Paginas.Page1

            IF VARTYPE(loc_oPagina.txt_4c_Dempresa) = "O" AND ;
               VARTYPE(loc_oPagina.txt_4c_Empresa) = "O"
                loc_oPagina.txt_4c_Dempresa.Enabled = EMPTY(loc_oPagina.txt_4c_Empresa.Value)
            ENDIF

            IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O" AND ;
               VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
                loc_oPagina.txt_4c__Ds_GrEstoque.Enabled = EMPTY(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
            ENDIF

            IF VARTYPE(loc_oPagina.txt_4c_Ds_Estoque) = "O" AND ;
               VARTYPE(loc_oPagina.txt_4c_Cd_Estoque) = "O"
                loc_oPagina.txt_4c_Ds_Estoque.Enabled = EMPTY(loc_oPagina.txt_4c_Cd_Estoque.Value)
            ENDIF

            IF VARTYPE(loc_oPagina.txt_4c__ds_Forn) = "O" AND ;
               VARTYPE(loc_oPagina.txt_4c__cd_Forn) = "O"
                loc_oPagina.txt_4c__ds_Forn.Enabled = EMPTY(loc_oPagina.txt_4c__cd_Forn.Value)
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDempresa / ValidarDempresaExec - LostFocus de txt_4c_Dempresa
    *   Equivalente a Get_Dempresa.Valid (=fAcessoEmpresa(Usuar,'D',...)):
    *   busca a empresa pela RAZAO SOCIAL e preenche codigo + descricao.
    *   Descricao vazia limpa o codigo (ramo Else do legado).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDempresa()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDempresaExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDempresaExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_Dempresa.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_Empresa.Value = ""
            loc_oPagina.txt_4c_Empresa.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE RTRIM(Razas) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DempresaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DempresaVal") AND !EOF("cursor_4c_DempresaVal")
                SELECT cursor_4c_DempresaVal
                loc_oPagina.txt_4c_Empresa.Value  = ALLTRIM(cursor_4c_DempresaVal.Cemps)
                loc_oPagina.txt_4c_Dempresa.Value = ALLTRIM(cursor_4c_DempresaVal.Razas)
            ELSE
                *-- Miss: abre o picker filtrado pela descricao digitada
                *-- (regra #50 - sem aviso e sem apagar o que foi digitado)
                THIS.AbrirBuscaEmpresa(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DempresaVal")
                USE IN cursor_4c_DempresaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_Empresa.Refresh
        loc_oPagina.txt_4c_Dempresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsGrEstoque / ValidarDsGrEstoqueExec - LostFocus de
    *   txt_4c__Ds_GrEstoque. Equivalente a get_Ds_GrEstoque.Valid
    *   (fAcessoContab(Usuar,'D',...)): busca o grupo do estoque pela
    *   DESCRICAO em SigCdGcr. Descricao vazia limpa o codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsGrEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsGrEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsGrEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__Cd_GrEstoque.Value = ""
            loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 codigos, descrs FROM SigCdGcr WHERE RTRIM(descrs) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsGrEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsGrEstoqueVal") AND !EOF("cursor_4c_DsGrEstoqueVal")
                SELECT cursor_4c_DsGrEstoqueVal
                loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_DsGrEstoqueVal.codigos)
                loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_DsGrEstoqueVal.descrs)
            ELSE
                THIS.AbrirBuscaGrEstoque(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsGrEstoqueVal")
                USE IN cursor_4c_DsGrEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
        loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsEstoque / ValidarDsEstoqueExec - LostFocus de txt_4c_Ds_Estoque
    *   Equivalente a Get_Ds_Estoque.Valid (fAcessoContas(Usuar,Grupo,'D',...),
    *   Grupo = get_Cd_GrEstoque.Value): busca a conta do estoque pela
    *   DESCRICAO em SigCdCli, SEMPRE dentro do grupo do estoque informado
    *   (filtro de regra de negocio, igual ao lookup por codigo).
    *   Descricao vazia limpa o codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_Ds_Estoque.Value)
        loc_cGrupo  = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_Cd_Estoque.Value = ""
            loc_oPagina.txt_4c_Cd_Estoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND RTRIM(Rclis) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsEstoqueVal") AND !EOF("cursor_4c_DsEstoqueVal")
                SELECT cursor_4c_DsEstoqueVal
                loc_oPagina.txt_4c_Cd_Estoque.Value = ALLTRIM(cursor_4c_DsEstoqueVal.Iclis)
                loc_oPagina.txt_4c_Ds_Estoque.Value = ALLTRIM(cursor_4c_DsEstoqueVal.Rclis)
            ELSE
                THIS.AbrirBuscaCdEstoque(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsEstoqueVal")
                USE IN cursor_4c_DsEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_Cd_Estoque.Refresh
        loc_oPagina.txt_4c_Ds_Estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsForn / ValidarDsFornExec - LostFocus de txt_4c__ds_Forn
    *   Equivalente a get_ds_Forn.Valid (fAcessoContas(Usuar,Grupo,'D',...),
    *   Grupo = CrSigCdPam.grpadfors): busca o fornecedor pela DESCRICAO em
    *   SigCdCli, SEMPRE dentro do grupo padrao de fornecedores.
    *   Descricao vazia limpa o codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsForn()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsFornExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsFornExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__ds_Forn.Value)
        loc_cGrupo  = ""
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            loc_cGrupo = ALLTRIM(THIS.this_oRelatorio.this_cGrupoPadraoFornecedor)
        ENDIF

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__cd_Forn.Value = ""
            loc_oPagina.txt_4c__cd_Forn.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND RTRIM(Rclis) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsFornVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsFornVal") AND !EOF("cursor_4c_DsFornVal")
                SELECT cursor_4c_DsFornVal
                loc_oPagina.txt_4c__cd_Forn.Value = ALLTRIM(cursor_4c_DsFornVal.Iclis)
                loc_oPagina.txt_4c__ds_Forn.Value = ALLTRIM(cursor_4c_DsFornVal.Rclis)
            ELSE
                THIS.AbrirBuscaCdForn(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsFornVal")
                USE IN cursor_4c_DsFornVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__cd_Forn.Refresh
        loc_oPagina.txt_4c__ds_Forn.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - Restaura TODOS os filtros para o estado inicial, que eh
    *   exatamente o estado com que ConfigurarPaginaLista() os criou:
    *   Empresa = empresa logada / descricao vazia, Periodo = DATE() nos dois
    *   campos, Grupo e Conta do Estoque = padroes de SigCdPam (cacheados em
    *   this_cPadrao* no InicializarForm, porque FormParaRelatorio() sobrescreve
    *   as properties do BO com o que o usuario digitou), Fornecedor vazio,
    *   Operacao = 1 (Entrada) e Saldo = 2 (Nao).
    *   PROTECTED: FormBase.LimparCampos eh PROTECTED e o escopo da base
    *   prevalece (regra #51) - so se chama com THIS. de dentro da classe.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPagina, loc_lProsseguir

        loc_lProsseguir = (VARTYPE(THIS.pgf_4c_Paginas) = "O")
        IF loc_lProsseguir
            loc_oPagina = THIS.pgf_4c_Paginas.Page1

            IF VARTYPE(loc_oPagina.txt_4c_Empresa) = "O"
                loc_oPagina.txt_4c_Empresa.Value = ;
                    IIF(TYPE("go_4c_Sistema") = "O", go_4c_Sistema.cCodEmpresa, "")
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Dempresa) = "O"
                loc_oPagina.txt_4c_Dempresa.Value = ""
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ldDtIni) = "O"
                loc_oPagina.txt_4c__ldDtIni.Value = DATE()
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ldDtFim) = "O"
                loc_oPagina.txt_4c__ldDtFim.Value = DATE()
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__cd_Forn) = "O"
                loc_oPagina.txt_4c__cd_Forn.Value = ""
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ds_Forn) = "O"
                loc_oPagina.txt_4c__ds_Forn.Value = ""
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
                loc_oPagina.txt_4c__Cd_GrEstoque.Value = THIS.this_cPadraoCdGrEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
                loc_oPagina.txt_4c__Ds_GrEstoque.Value = THIS.this_cPadraoDsGrEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Cd_Estoque) = "O"
                loc_oPagina.txt_4c_Cd_Estoque.Value = THIS.this_cPadraoCdEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Ds_Estoque) = "O"
                loc_oPagina.txt_4c_Ds_Estoque.Value = THIS.this_cPadraoDsEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.obj_4c_Opcao_Operacao) = "O"
                loc_oPagina.obj_4c_Opcao_Operacao.Value = 1
            ENDIF
            IF VARTYPE(loc_oPagina.obj_4c_Opcao_Saldo) = "O"
                loc_oPagina.obj_4c_Opcao_Saldo.Value = 2
            ENDIF

            *-- Estados derivados: o When das descricoes e a dependencia
            *-- Operacao -> Saldo voltam a valer para os novos valores
            THIS.AtualizarEstadoDescricoes()
            THIS.AjustarDependenciaSaldo()
            loc_oPagina.Refresh()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Nome canonico do pipeline CRUD para a transferencia
    *   form -> objeto de negocio. Em form REPORT o objeto de negocio eh o BO
    *   de relatorio, entao delega para FormParaRelatorio(), que eh a
    *   implementacao real (copia os 12 filtros para as properties this_* do
    *   sigremefBO).
    *   PROTECTED: FormBase.FormParaBO eh PROTECTED (regra #51).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - Inverso de FormParaRelatorio(): escreve nos controles os
    *   filtros que estao nas properties do sigremefBO. Serve para quando o
    *   estado do BO muda fora da tela (carga de padroes, repeticao de uma
    *   execucao anterior do relatorio).
    *   NAO eh chamado pelo funil de recarga (CarregarLista): o BO so passa a
    *   refletir a tela depois de FormParaRelatorio(), entao chama-lo num funil
    *   generico apagaria o que o usuario acabou de digitar.
    *   PROTECTED: FormBase.BOParaForm eh PROTECTED (regra #51).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPagina, loc_lProsseguir

        loc_lProsseguir = (VARTYPE(THIS.this_oRelatorio) = "O") AND ;
                          (VARTYPE(THIS.pgf_4c_Paginas) = "O")
        IF loc_lProsseguir
            loc_oPagina = THIS.pgf_4c_Paginas.Page1
            WITH THIS.this_oRelatorio
                IF VARTYPE(loc_oPagina.txt_4c_Empresa) = "O"
                    loc_oPagina.txt_4c_Empresa.Value = .this_cEmpresa
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c_Dempresa) = "O"
                    loc_oPagina.txt_4c_Dempresa.Value = .this_cDescEmpresa
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__ldDtIni) = "O"
                    loc_oPagina.txt_4c__ldDtIni.Value = ;
                        IIF(EMPTY(.this_dDtIni), DATE(), ConverterParaData(.this_dDtIni))
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__ldDtFim) = "O"
                    loc_oPagina.txt_4c__ldDtFim.Value = ;
                        IIF(EMPTY(.this_dDtFim), DATE(), ConverterParaData(.this_dDtFim))
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
                    loc_oPagina.txt_4c__Cd_GrEstoque.Value = .this_cCdGrEstoque
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
                    loc_oPagina.txt_4c__Ds_GrEstoque.Value = .this_cDsGrEstoque
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c_Cd_Estoque) = "O"
                    loc_oPagina.txt_4c_Cd_Estoque.Value = .this_cCdEstoque
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c_Ds_Estoque) = "O"
                    loc_oPagina.txt_4c_Ds_Estoque.Value = .this_cDsEstoque
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__cd_Forn) = "O"
                    loc_oPagina.txt_4c__cd_Forn.Value = .this_cCdForn
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__ds_Forn) = "O"
                    loc_oPagina.txt_4c__ds_Forn.Value = .this_cDsForn
                ENDIF
                IF VARTYPE(loc_oPagina.obj_4c_Opcao_Operacao) = "O"
                    loc_oPagina.obj_4c_Opcao_Operacao.Value = ;
                        IIF(BETWEEN(.this_nOperacao, 1, 3), .this_nOperacao, 1)
                ENDIF
                IF VARTYPE(loc_oPagina.obj_4c_Opcao_Saldo) = "O"
                    loc_oPagina.obj_4c_Opcao_Saldo.Value = ;
                        IIF(BETWEEN(.this_nSaldo, 1, 2), .this_nSaldo, 2)
                ENDIF
            ENDWITH

            THIS.AtualizarEstadoDescricoes()
            THIS.AjustarDependenciaSaldo()
            loc_oPagina.Refresh()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Habilita ou desabilita os 12 controles de filtro
    *   par_lHabilitar: .T. habilita, .F. desabilita. Omitido assume .T.
    *   Ao HABILITAR, os estados derivados do legado voltam a mandar: o When
    *   das 4 descricoes (so entram com o codigo vazio) e a dependencia
    *   Operacao -> Saldo (Saldo so com Operacao = Ambas). Sem isso, reabilitar
    *   tudo exporia campos que o legado mantem fechados.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHab, loc_oPagina, loc_lProsseguir

        *-- par_lHabilitar OMITIDO chega como LOGICO .F. (nao como "ausente"):
        *-- so PCOUNT() distingue "nao passou" de "passou .F.". Sem ele,
        *-- HabilitarCampos() sem argumento DESABILITARIA tudo - medido no VFP9.
        loc_lHab        = IIF(PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .T.)
        loc_lProsseguir = (VARTYPE(THIS.pgf_4c_Paginas) = "O")
        IF loc_lProsseguir
            loc_oPagina = THIS.pgf_4c_Paginas.Page1

            IF VARTYPE(loc_oPagina.txt_4c_Empresa) = "O"
                loc_oPagina.txt_4c_Empresa.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Dempresa) = "O"
                loc_oPagina.txt_4c_Dempresa.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ldDtIni) = "O"
                loc_oPagina.txt_4c__ldDtIni.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ldDtFim) = "O"
                loc_oPagina.txt_4c__ldDtFim.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__cd_Forn) = "O"
                loc_oPagina.txt_4c__cd_Forn.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ds_Forn) = "O"
                loc_oPagina.txt_4c__ds_Forn.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
                loc_oPagina.txt_4c__Cd_GrEstoque.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
                loc_oPagina.txt_4c__Ds_GrEstoque.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Cd_Estoque) = "O"
                loc_oPagina.txt_4c_Cd_Estoque.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Ds_Estoque) = "O"
                loc_oPagina.txt_4c_Ds_Estoque.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.obj_4c_Opcao_Operacao) = "O"
                loc_oPagina.obj_4c_Opcao_Operacao.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.obj_4c_Opcao_Saldo) = "O"
                loc_oPagina.obj_4c_Opcao_Saldo.Enabled = loc_lHab
            ENDIF

            IF loc_lHab
                THIS.AtualizarEstadoDescricoes()
                THIS.AjustarDependenciaSaldo()
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - Nome canonico do pipeline CRUD para "recarregar a tela".
    *   O SIGREMEF eh frmrelatorio FLAT: nao ha grade de lista para repopular
    *   (a unica superficie eh a de filtros). O que se recarrega aqui eh o
    *   ESTADO DERIVADO dessa superficie - o When das 4 descricoes, a
    *   dependencia Operacao -> Saldo e os botoes do relatorio - mais o
    *   repintar da pagina. Os VALORES digitados sao preservados de proposito:
    *   reescreve-los a partir do BO num funil de recarga apagaria o que o
    *   usuario acabou de informar.
    *   PUBLIC: o harness de teste chama THIS.oForm.CarregarLista() de fora.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.
        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            THIS.AtualizarEstadoDescricoes()
            THIS.AjustarDependenciaSaldo()
            THIS.AjustarBotoesPorModo()
            THIS.pgf_4c_Paginas.Page1.Refresh()
            loc_lSucesso = .T.
        ENDIF
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Nome canonico do pipeline CRUD. Form REPORT nao
    *   tem modo (INCLUIR/ALTERAR/EXCLUIR): os 4 botoes do cmg_4c_Botoes
    *   (Visualizar / Imprimir / Arquivos Email / Encerrar) ficam sempre
    *   disponiveis, exatamente como no btnReport do frmrelatorio legado.
    *   PUBLIC: o harness de teste chama THIS.oForm.AjustarBotoesPorModo().
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
            THIS.cmg_4c_Botoes.Enabled            = .T.
            THIS.cmg_4c_Botoes.Buttons(1).Enabled = .T.
            THIS.cmg_4c_Botoes.Buttons(2).Enabled = .T.
            THIS.cmg_4c_Botoes.Buttons(3).Enabled = .T.
            THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnBuscarClick - Nome canonico do pipeline CRUD. Em form REPORT "buscar"
    *   eh consultar o relatorio com os filtros atuais, ou seja, o mesmo que
    *   Visualizar (preview em tela, PROCEDURE visualizacao do legado).
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - Nome canonico do pipeline CRUD. Form REPORT nao grava
    *   registro: o legado tem apenas duas saidas para o resultado - preview
    *   (Report Form SigReMef preview) e impressora (Report Form SigReMef To
    *   Printer Prompt). "Salvar" o resultado eh emiti-lo, entao delega para o
    *   mesmo caminho do botao Imprimir, sem inventar um terceiro
    *   comportamento que o legado nao tem.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Nome canonico do pipeline CRUD. Em form REPORT nao ha
    *   edicao a descartar: "cancelar" eh limpar os filtros, devolvendo a tela
    *   ao estado em que ela abriu, e por o foco no primeiro campo (Empresa,
    *   TabIndex = 1 no SCX legado).
    *   PUBLIC: o harness de teste chama THIS.oForm.BtnCancelarClick() de fora.
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oPagina

        THIS.LimparCampos()

        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            loc_oPagina = THIS.pgf_4c_Paginas.Page1
            IF VARTYPE(loc_oPagina.txt_4c_Empresa) = "O" AND loc_oPagina.txt_4c_Empresa.Enabled
                loc_oPagina.txt_4c_Empresa.SetFocus()
            ENDIF
        ENDIF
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
