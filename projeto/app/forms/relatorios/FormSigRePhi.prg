*==============================================================================
* FORMSIGREPHI.PRG
* An" + CHR(225) + "lise de OP (Hist" + CHR(243) + "rico da O.P.)
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: SIGREPHI.SCX (frmrelatorio)
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais do form (Width=800, Height=151 - exato do original)
*   * Init() / InicializarForm() / Destroy()
*   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
*   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Excel/Encerrar)
*   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
* FASE 4/8 - Form - Filtros na Page1 (equivalente da fase CRUD "Grid + Botoes")
*   * ConfigurarPaginaLista() (controles de filtro do SIGREPHI)
*       Forms REPORT NAO tem grid CRUD nem botoes Incluir/Alterar/Excluir.
*       O equivalente eh a pagina unica de filtros - mantido nome padrao
*       (ConfigurarPaginaLista) para compatibilidade com pipeline multi-fase.
*   * AlternarPagina()        (stub - form REPORT tem pagina unica)
* FASE 5/8 - Form - Campos principais
*   * ConfigurarPaginaDados() - 2o bloco de filtros na Page1 (Tipo de O.P.):
*       lbl_4c_Label5 + txt_4c_TpGOp, MOVIDOS de ConfigurarPaginaLista.
*       Form REPORT tem Page UNICA: os dois metodos preenchem a mesma Page1,
*       como FormSigReAac/FormSIGRECTP - ConfigurarPaginaLista fica com o 1o
*       bloco (O.P.) e ConfigurarPaginaDados com o 2o. Nao se DUPLICA o
*       AddObject (daria "member object already exists") nem se inventa uma
*       Page2 que o legado nao tem (PILAR 1).
*   * Auditoria propriedade-a-propriedade contra o dump do SCX: a Fase 4 criou
*     os 4 controles de uma vez e derrubou as propriedades "pequenas".
*     Acrescentadas (todas presentes no dump / na classe do Framework):
*       Get_Op     -> Alignment=3, Format="K", SpecialEffect=1 (dump) +
*                     Themes=.F., DisabledBackColor, DisabledForeColor (fwget)
*       Get_TpGOp  -> MaxLength=10, Margin=2, SpecialEffect=1 (dump)
*       lbl_operacao -> Height=15 (classe "say"; estava 17 chutado)
*     NAO transcritos: Get_Op.InputMask="" e Get_TpGOp.ControlSource="" sao
*     override VAZIO do Form Designer (regra #49). Get_TpGOp e' classe
*     "textbox" PURA (nao fwget): nao leva Format nem Themes.
*     TabIndex NAO eh transcrito: o dump da TabIndex=1 nos DOIS textboxes
*     (duplicado) e 3/10 nos labels - valor duplicado ou fora da faixa eh
*     DESCARTADO em silencio pelo VFP, e Label nao tem TabStop. A ordem
*     efetiva eh a de criacao (Op -> TpGOp), que ja bate com o legado.
* FASE 6/8 - Form - Lookups
*   * CarregarTiposGeracaoOP() - transcricao do Init legado (dump linha
*     270-300): popula cursor_4c_TmpTpGop a partir de SigInTgo, marca Acesso=1 via
*     fChecaAcesso('SIGPRGLOT', Codigos) e filtra para cursor_4c_CrTmpTpGop (cursor
*     local, indexado em Codigos). Chamada DEPOIS de ConfigurarPaginaDados
*     (precisa do txt_4c_TpGOp ja criado).
*   * ConfigurarLookups() - BINDEVENT de LostFocus/DblClick do txt_4c_TpGOp,
*     chamado DEPOIS de todos os AddObject (nao reabrir ConfigurarPaginaDados,
*     que pertence a Fase 5). Lookup em LostFocus, nao KeyPress (regra #47):
*     o legado valida no Valid (ao sair do campo), e o campo eh fwget/textbox
*     comum sem teste de tecla no legado.
*   * ValidarTpGOp (LostFocus) / TpGOpDblClick / AbrirBuscaTpGOp - transcricao
*     do Valid legado (Seek sobre crTmpTpGop; se nao achar, abre o picker).
*     FormBuscaAuxiliar Pattern A (DefinirCursor+Mostrar) porque a fonte eh um
*     CURSOR LOCAL ja filtrado por acesso, nao uma tabela do SQL Server
*     (regra sobre FormBuscaAuxiliar Pattern B/Init-com-params nao se aplica).
*   * O When do legado (Return Reccount('cursor_4c_CrTmpTpGop') > 1) eh reproduzido como
*     txt_4c_TpGOp.Enabled = (RECCOUNT > 1): com 0/1 tipo acessivel o campo
*     fica desabilitado (0 = nada para escolher; 1 = ja preenchido
*     automaticamente pelo Init, igual ao legado).
* FASE 7/8 - Form - Eventos principais
*   * BtnVisualizarClick() - preview em tela (REPORT FORM ... PREVIEW)
*   * BtnImprimirClick()   - impressora com dialogo (REPORT FORM ... TO PRINTER PROMPT)
*   * BtnExcelClick()      - exportar para Excel (RelatorioBase.GerarExcel)
*   * BtnEncerrarClick()   - fechar formulario
* FASE 8/8 - Form - Eventos auxiliares e consolidacao final
*   * CarregarLista()        - stub compatibilidade pipeline (REPORT sem grid CRUD)
*   * HabilitarCampos()      - habilita/desabilita os filtros do form
*   * AjustarBotoesPorModo() - stub compatibilidade pipeline (REPORT sem modos CRUD)
*   * FormParaBO()           - wrapper de compatibilidade -> delega FormParaRelatorio()
*   * BOParaForm()           - carrega propriedades do BO de volta nos controles
*   * BtnBuscarClick()       - REPORT: dispara Visualizar (preview)
*   * BtnSalvarClick()       - REPORT: dispara Imprimir (imprime sem dialogo)
*   * BtnCancelarClick()     - REPORT: limpa todos os filtros (LimparCampos)
*==============================================================================

DEFINE CLASS FormSigRePhi AS FormBase

    *-- Dimensoes e aparencia (Width=800 / Height=151 exatos do original)
    Height      = 151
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

    *-- Guarda de reentrancia do lookup de Tipo de O.P. (regra #47 - o picker
    *-- eh modal e pode redisparar o proprio LostFocus ao fechar).
    this_lEmLookupTpGOp = .F.

    *-- Guarda de valor-nao-mudou: o Valid legado so dispara quando o valor
    *-- MUDA, mas LostFocus (BINDEVENT) dispara SEMPRE que o campo perde o
    *-- foco, mesmo sem edicao - sem isto o picker reabriria a cada Tab/clique
    *-- fora do campo com o mesmo codigo ja validado.
    this_cUltimoValidarTpGOpValidado = ""

    *--------------------------------------------------------------------------
    * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura base do formulario de relatorio
    *   1. Define Caption / Picture (fundo)
    *   2. Cria SigRePhiBO
    *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso   = .F.
        loc_lContinuar = .T.
        TRY
            THIS.Caption = "An" + CHR(225) + "lise de OP"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("SigRePhiBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar SigRePhiBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            IF loc_lContinuar
                *-- Cabecalho escuro com titulo (equivalente a cntSombra)
                THIS.ConfigurarCabecalho()

                *-- Botoes do relatorio (Visualizar / Imprimir / Excel / Encerrar)
                THIS.ConfigurarBotoes()

                *-- BINDEVENT dos 4 botoes do cmg_4c_Botoes aos handlers (Fase 7/8)
                THIS.ConfigurarEventosBotoes()

                *-- PageFrame com pagina de filtros
                THIS.ConfigurarPageFrame()

                *-- Controles de filtro na pagina unica (equivalente ao CRUD Page1)
                *-- 1o bloco: O.P. / 2o bloco: Tipo de O.P. (ambos na Page1,
                *-- pois o form REPORT tem pagina unica)
                THIS.ConfigurarPaginaLista()
                THIS.ConfigurarPaginaDados()

                *-- Cursor cursor_4c_CrTmpTpGop (tipos de O.P. acessiveis ao usuario) +
                *-- lookup F4/DblClick/LostFocus do filtro Tipo de O.P.
                THIS.CarregarTiposGeracaoOP()
                THIS.ConfigurarLookups()

                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                *-- NUNCA atribuir THIS.Visible = .T. aqui (dentro de Init/
                *-- InicializarForm): exibir a janela torna WindowType
                *-- READ-ONLY a partir desse ponto (medido no VFP9). Quem
                *-- chama THIS.Show() de fora (menu.prg / harness de teste,
                *-- que faz loForm.WindowType = 0 antes de mostrar em modo
                *-- nao-modal) precisa encontrar WindowType ainda gravavel -
                *-- senao estoura "Property WINDOWTYPE is read-only."
                *-- Mesmo padrao de Formsigrepca/Formsigremre/FormSigReLcq.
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
                .Caption   = "An" + CHR(225) + "lise de OP"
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
                .Caption   = "An" + CHR(225) + "lise de OP"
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
    *   Layout canonico: Top=0, Left=529, ButtonCount=4
    *   Botoes: Visualizar(5), Imprimir(71), Arquivos Email(137), Encerrar(203)
    *   Eventos Click vinculados em ConfigurarEventosBotoes (Fase 7/8).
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

            *-- Excel (documento)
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
    * ConfigurarEventosBotoes - Liga os 4 botoes do cmg_4c_Botoes aos handlers
    *   (Fase 7/8). Um Click por botao eh o padrao do projeto para
    *   CommandGroup de relatorio (Formsigrepca/Formsigremre/FormSigReLcq).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarEventosBotoes()
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
    *   Form REPORT FLAT: controles de filtro sao adicionados em Page1
    *   na Fase 4/8. Posicionado logo abaixo do cabecalho.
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
    * ConfigurarPaginaLista - Controles de filtro do SIGREPHI na pagina unica
    *   (equivalente da fase CRUD "Grid + Botoes" para forms REPORT: aqui nao
    *   ha grid nem botoes de Incluir/Alterar/Excluir, apenas os filtros).
    *   Posicoes = Top absoluto do legado - PageFrame.Top (85), conforme
    *   layout.json (lbl_operacao Top=94->9 / Get_Op Top=90->5).
    *   O 2o bloco de filtros (Tipo de O.P.) fica em ConfigurarPaginaDados
    *   (Fase 5/8) e o lookup de Get_TpGOp (fwbuscasel sobre cursor_4c_CrTmpTpGop) na
    *   Fase 6/8.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page1

        *-- Label "O.P. :" (SIGREPHI.lbl_operacao, classe "say" do Framework)
        *-- Dump declara AutoSize=.T. -> vira .AutoSize = .F. + Width/Height
        *-- explicitos (regra #23: AutoSize eh no-op em Label por AddObject).
        *-- Height nao esta no dump: eh o 15 da classe "say".
        loc_oPag.AddObject("lbl_4c_Lbl_operacao", "Label")
        WITH loc_oPag.lbl_4c_Lbl_operacao
            .Top       = 9
            .Left      = 338
            .Width     = 31
            .Height    = 15
            .Caption   = "O.P. :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- TextBox numero da O.P. (SIGREPHI.Get_Op, classe "fwget")
        *-- -> SigRePhiBO.this_nOp (numeric; .Value = 0 como no dump).
        *-- Alignment/Format/SpecialEffect vem do dump; Themes e os
        *-- DisabledBackColor/DisabledForeColor vem da classe fwget.
        *-- InputMask = "" do dump eh override VAZIO: nao transcrito (regra #49).
        loc_oPag.AddObject("txt_4c_Op", "TextBox")
        WITH loc_oPag.txt_4c_Op
            .Top               = 5
            .Left              = 372
            .Width             = 80
            .Height            = 23
            .Value             = 0
            .Alignment         = 3
            .Format            = "K"
            .SpecialEffect     = 1
            .FontName          = "Tahoma"
            .FontSize          = 8
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - 2o bloco de filtros do SIGREPHI (Tipo de O.P.)
    *
    *   Form REPORT (frmrelatorio) tem Page UNICA: nao existe "Page2 de Dados"
    *   no legado. Por isso os dois metodos preenchem a MESMA Page1 e o
    *   contrato do pipeline (ConfigurarPaginaLista + ConfigurarPaginaDados)
    *   eh honrado dividindo os filtros em blocos - mesmo padrao de
    *   FormSigReAac e FormSIGRECTP. Inventar uma Page2 violaria o PILAR 1.
    *
    *   Posicoes = Top absoluto do legado - PageFrame.Top (85):
    *     Label5    Top_original=120 -> Page1.Top=35
    *     Get_TpGOp Top_original=116 -> Page1.Top=31
    *   Os dois controles usam o MESMO offset do bloco anterior - o +/-85 vai
    *   em CADA Top dos dois metodos (regra #39: pagina preenchida por dois
    *   metodos em que um esquece o offset fica com texto sobre texto).
    *
    *   O lookup (fwbuscasel sobre cursor_4c_CrTmpTpGop) e o When do legado
    *   (Return Reccount('cursor_4c_CrTmpTpGop') > 1) entram na Fase 6/8.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page1

        *-- Label "Tipo de O.P.:" (SIGREPHI.Label5, classe "label" PURA)
        *-- Dump declara AutoSize=.T. + Width=66 + Height=15 -> AutoSize=.F.
        *-- com os dois valores transcritos (regra #23).
        loc_oPag.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPag.lbl_4c_Label5
            .Top       = 35
            .Left      = 303
            .Width     = 66
            .Height    = 15
            .Caption   = "Tipo de O.P.:"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- TextBox tipo de geracao de O.P. (SIGREPHI.Get_TpGOp)
        *-- -> SigRePhiBO.this_cTpGOp (char; FK SigInTgo.codigos char(10)).
        *-- MaxLength = 10 vem do dump E bate com a largura da coluna no
        *-- schema (regra #19: MaxLength eh caractere, nunca o Width em pixel).
        *-- Margin/SpecialEffect vem do dump (regra #54: caixa pequena leva
        *-- Margin + SpecialEffect junto com o Height, senao o texto corta).
        *-- Classe eh "textbox" PURA, nao fwget: NAO leva Format nem Themes.
        *-- ControlSource = "" do dump eh override VAZIO: nao transcrito.
        loc_oPag.AddObject("txt_4c_TpGOp", "TextBox")
        WITH loc_oPag.txt_4c_TpGOp
            .Top           = 31
            .Left          = 372
            .Width         = 80
            .Height        = 23
            .Value         = ""
            .MaxLength     = 10
            .Margin        = 2
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarTiposGeracaoOP - Transcricao do Init legado (dump linha 270-300)
    *   1. cursor_4c_TmpTpGop = SELECT 0 AS Acesso, * FROM SigInTgo
    *   2. SCAN marcando Acesso=1 onde fChecaAcesso('SIGPRGLOT', Codigos)
    *   3. cursor_4c_CrTmpTpGop = SELECT * FROM cursor_4c_TmpTpGop WHERE Acesso = 1 (READWRITE,
    *      indexado em Codigos) - cursor local consumido pelo lookup
    *   4. Reccount = 1 -> auto-preenche txt_4c_TpGOp (igual ao legado)
    *      Reccount <= 1 -> desabilita o campo (equivalente ao When legado:
    *      Return Reccount('cursor_4c_CrTmpTpGop') > 1)
    *   Pulado em modo de teste/validacao de UI (sem conexao real - regra
    *   gnConnHandle/gb_4c_ModoTeste): sem isso SQLEXEC com handle invalido
    *   dispara excecao dentro do TRY local, que so' loga e segue (nao quebra
    *   o Init), mas evitar a tentativa e' mais limpo e mais rapido no harness.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarTiposGeracaoOP()
        LOCAL loc_lPular, loc_cSQL, loc_nResultado, loc_oErro

        loc_lPular = (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
                     (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)

        IF !loc_lPular
            TRY
                IF USED("cursor_4c_TmpTpGop")
                    USE IN cursor_4c_TmpTpGop
                ENDIF

                loc_cSQL = "SELECT 0 AS Acesso, * FROM SigInTgo"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TmpTpGop")

                IF loc_nResultado < 1
                    MsgErro("Favor Reinicializar o Processo!!!" + CHR(13) + CapturarErroSQL(), ;
                        "Falha na Conex" + CHR(227) + "o (cursor_4c_TmpTpGop)")
                ELSE
                    SELECT cursor_4c_TmpTpGop
                    SCAN
                        IF fChecaAcesso("SIGPRGLOT", ALLTRIM(cursor_4c_TmpTpGop.Codigos))
                            REPLACE Acesso WITH 1 IN cursor_4c_TmpTpGop
                        ENDIF
                    ENDSCAN

                    IF USED("cursor_4c_CrTmpTpGop")
                        USE IN cursor_4c_CrTmpTpGop
                    ENDIF
                    SELECT * FROM cursor_4c_TmpTpGop WHERE Acesso = 1 INTO CURSOR cursor_4c_CrTmpTpGop READWRITE
                    SELECT cursor_4c_CrTmpTpGop
                    INDEX ON Codigos TAG Codigos
                    GO TOP

                    IF RECCOUNT("cursor_4c_CrTmpTpGop") = 1
                        THIS.pgf_4c_Paginas.Page1.txt_4c_TpGOp.Value = cursor_4c_CrTmpTpGop.Codigos
                    ENDIF
                    THIS.pgf_4c_Paginas.Page1.txt_4c_TpGOp.Enabled = (RECCOUNT("cursor_4c_CrTmpTpGop") > 1)

                    IF USED("cursor_4c_TmpTpGop")
                        USE IN cursor_4c_TmpTpGop
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro ao carregar Tipos de O.P.")
            ENDTRY
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarLookups - BINDEVENTs de lookup do filtro Tipo de O.P.
    *   Lookup em LostFocus (regra #47 - ao sair do campo, igual ao Valid
    *   legado), DblClick abre o picker direto (sem precisar sair do campo).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarLookups()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page1

        BINDEVENT(loc_oPag.txt_4c_TpGOp, "LostFocus", THIS, "ValidarTpGOp")
        BINDEVENT(loc_oPag.txt_4c_TpGOp, "DblClick", THIS, "TpGOpDblClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarTpGOp - Transcricao do Valid legado do Get_TpGOp:
    *   If Not Empty(This.Value) And Not Seek(This.Value,'crTmpTpGop','Codigos')
    *       abre o picker
    *   Sem parametros (BINDEVENT em "LostFocus" nao passa nenhum). PUBLIC
    *   porque BINDEVENT exige metodo publico (regra #3).
    *   Guarda de valor-nao-mudou: o Valid legado so dispara quando o valor
    *   MUDA; LostFocus dispara SEMPRE que o foco sai do campo, inclusive sem
    *   edicao (Tab/clique fora), reabrindo o picker a cada saida do campo
    *   sem necessidade. this_cUltimoValidarTpGOpValidado guarda o valor
    *   atualizado apos cada passagem (com ou sem picker).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarTpGOp()
        LOCAL loc_oPag, loc_cValor

        IF THIS.this_lEmLookupTpGOp
            RETURN
        ENDIF

        loc_oPag   = THIS.pgf_4c_Paginas.Page1
        loc_cValor = ALLTRIM(loc_oPag.txt_4c_TpGOp.Value)

        IF loc_cValor == THIS.this_cUltimoValidarTpGOpValidado
            RETURN
        ENDIF

        IF !EMPTY(loc_cValor) AND USED("cursor_4c_CrTmpTpGop") AND !SEEK(loc_cValor, "cursor_4c_CrTmpTpGop", "Codigos")
            THIS.AbrirBuscaTpGOp()
        ENDIF

        THIS.this_cUltimoValidarTpGOpValidado = ALLTRIM(loc_oPag.txt_4c_TpGOp.Value)
    ENDPROC

    *--------------------------------------------------------------------------
    * TpGOpDblClick - Abre o picker direto no duplo-clique do campo.
    *--------------------------------------------------------------------------
    PROCEDURE TpGOpDblClick()
        THIS.AbrirBuscaTpGOp()
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaTpGOp - Funil unico do picker de Tipo de O.P. (FormBuscaAuxiliar
    *   Pattern A - DefinirCursor/Mostrar sobre o cursor LOCAL cursor_4c_CrTmpTpGop, ja
    *   filtrado por acesso em CarregarTiposGeracaoOP). Guarda de reentrancia
    *   this_lEmLookupTpGOp (regra #47): o Show() eh modal e pode redisparar o
    *   LostFocus do campo ao fechar.
    *   Colunas do browse = mAddColuna do legado: Codigos/Descs.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaTpGOp()
        LOCAL loc_oPag, loc_oBusca, loc_oErro

        IF THIS.this_lEmLookupTpGOp
            RETURN
        ENDIF
        THIS.this_lEmLookupTpGOp = .T.

        loc_oPag = THIS.pgf_4c_Paginas.Page1

        TRY
            IF USED("cursor_4c_CrTmpTpGop")
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                loc_oBusca.DefinirCursor("cursor_4c_CrTmpTpGop", "Codigos", "Descs", ;
                    "Tipos de gera" + CHR(231) + CHR(227) + "o de O.P.")
                IF loc_oBusca.Mostrar()
                    loc_oPag.txt_4c_TpGOp.Value = loc_oBusca.cCodigoSelecionado
                ENDIF
                loc_oBusca.Release()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro ao abrir busca de Tipo de O.P.")
        ENDTRY

        THIS.this_lEmLookupTpGOp = .F.
    ENDPROC

    *==========================================================================
    * FASE 7/8 - FORM - EVENTOS PRINCIPAIS
    *==========================================================================

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Copia os filtros da tela para o BO de relatorio.
    *   Fonte unica usada pelos tres handlers de saida (Visualizar / Imprimir /
    *   Excel), equivalente ao bloco de leitura de controles no inicio do
    *   "PROCEDURE processamento" do legado:
    *       pNop = ThisForm.Get_Op.Value
    *   (lcTpGOp = thisform.get_TpGOp.Value e' lido mas usado so para montar o
    *   titulo/filtro de acesso dentro do proprio PrepararDados do BO).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page1

        WITH THIS.this_oRelatorio
            .this_nOp    = loc_oPag.txt_4c_Op.Value
            .this_cTpGOp = ALLTRIM(loc_oPag.txt_4c_TpGOp.Value)
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Transcricao do botao Visualizar (dump "Procedure"
    *   linha 1-2: Report Form SigRePhi Preview NoConsole, disparado via
    *   SigRePhiBO.Visualizar -> PrepararDados + REPORT FORM PREVIEW).
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_oErro

        TRY
            THIS.FormParaRelatorio()

            IF !THIS.this_oRelatorio.Visualizar()
                IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                    MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Visualizar")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Visualizar")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Transcricao do botao Imprimir (dump "Procedure" linha
    *   1-2: Report Form SigRePhi To Printer Prompt NoConsole, disparado via
    *   SigRePhiBO.Imprimir -> PrepararDados + REPORT FORM TO PRINTER PROMPT).
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        LOCAL loc_oErro

        TRY
            THIS.FormParaRelatorio()

            IF !THIS.this_oRelatorio.Imprimir()
                IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                    MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Imprimir")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Imprimir")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnExcelClick - Botao 3 do cmg_4c_Botoes (canonico "Arquivos Email" -
    *   CLAUDE.md regra REPORT Buttons(3)). O legado SIGREPHI nao tem 4o modo
    *   de saida (so Preview/To Printer Prompt/To Printer no dump); o BO
    *   expoe GerarExcel() porque RelatorioBase nao fornece o trio
    *   Visualizar/Imprimir/GerarExcel (regra #167) e o botao precisa de uma
    *   acao. GerarExcel() ja mostra MsgInfo/MsgAviso/MsgErro internamente -
    *   nao duplicar mensagem aqui.
    *--------------------------------------------------------------------------
    PROCEDURE BtnExcelClick()
        LOCAL loc_oErro

        TRY
            THIS.FormParaRelatorio()
            THIS.this_oRelatorio.GerarExcel()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Gerar Excel")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Fecha o formulario (botao 4, Cancel=.T. / [Esc]).
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Ativa a pagina pedida do pgf_4c_Paginas.
    *   Form REPORT (frmrelatorio) tem pagina UNICA de filtros: nao ha
    *   alternancia Lista/Dados como nos forms CRUD. O metodo existe porque o
    *   harness e o pipeline o chamam de fora (por isso PUBLIC - regra #3), e
    *   o comportamento correto aqui eh garantir a Page1 ativa.
    *   O clamp em 1..PageCount nao eh enfeite: ActivePage fora da faixa eh
    *   erro de runtime, e o chamador generico pode passar 2 (o indice da
    *   "pagina Dados" que so existe nos forms CRUD).
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_nPagina
        loc_nPagina = IIF(VARTYPE(par_nPagina) = "N", par_nPagina, 1)
        IF loc_nPagina < 1 OR loc_nPagina > THIS.pgf_4c_Paginas.PageCount
            loc_nPagina = 1
        ENDIF
        THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
    ENDPROC

    *==========================================================================
    * FASE 8/8 - FORM - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
    *==========================================================================

    *--------------------------------------------------------------------------
    * CarregarLista - Stub de compatibilidade com o pipeline (forms REPORT nao
    *   tem grid CRUD). O harness/TesteAutomatico chama THIS.oForm.CarregarLista()
    *   direto de fora (regra TesteAutoprotec) - aqui o equivalente util eh
    *   apenas repintar a pagina de filtros.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        TRY
            IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
                THIS.pgf_4c_Paginas.Pages(1).Refresh()
                THIS.pgf_4c_Paginas.Refresh()
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.CarregarLista")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Habilita/desabilita os filtros e os 3 primeiros botoes
    *   do relatorio (Encerrar fica sempre habilitado - eh a unica saida desta
    *   tela, TitleBar=0/ControlBox=.F.). txt_4c_TpGOp respeita tambem o When
    *   do legado (Return Reccount('cursor_4c_CrTmpTpGop') > 1): com 0/1 tipo acessivel
    *   o campo permanece desabilitado mesmo com par_lHabilitar = .T.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHab, loc_oPag, loc_oErro

        TRY
            loc_lHab = .T.
            IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
                loc_lHab = par_lHabilitar
            ENDIF

            IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
                loc_oPag = THIS.pgf_4c_Paginas.Page1
                loc_oPag.txt_4c_Op.Enabled    = loc_lHab
                loc_oPag.txt_4c_TpGOp.Enabled = loc_lHab AND USED("cursor_4c_CrTmpTpGop") AND (RECCOUNT("cursor_4c_CrTmpTpGop") > 1)
            ENDIF

            IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
                THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lHab
                THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lHab
                THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lHab
                THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.HabilitarCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Estado dos 4 botoes do cmg_4c_Botoes
    *   Form REPORT nao tem modo de edicao (INCLUIR/ALTERAR/EXCLUIR): os 3
    *   primeiros botoes ficam habilitados sempre que o BO de relatorio existe
    *   (SIGREPHI nao tem flag de acesso por botao no legado - so' o filtro de
    *   Tipo de O.P., ja tratado em CarregarTiposGeracaoOP/ValidarTpGOp).
    *   Encerrar (botao 4) fica sempre habilitado.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_lTemBO, loc_oErro

        TRY
            loc_lTemBO = (VARTYPE(THIS.this_oRelatorio) = "O")
            IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
                THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lTemBO
                THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lTemBO
                THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lTemBO
                THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Wrapper de compatibilidade com o pipeline. FONTE UNICA:
    *   delega para FormParaRelatorio() (Fase 7/8), ja usado pelos 3 handlers
    *   de saida (Visualizar/Imprimir/Excel) - nao duplicar a leitura aqui.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - BO -> tela (contrapartida exata de FormParaRelatorio).
    *   Usado para re-sincronizar a tela quando o BO normaliza algum filtro.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oBO, loc_oPag, loc_oErro

        TRY
            loc_oBO = THIS.this_oRelatorio
            IF VARTYPE(loc_oBO) = "O" AND VARTYPE(THIS.pgf_4c_Paginas) = "O"
                loc_oPag = THIS.pgf_4c_Paginas.Page1
                loc_oPag.txt_4c_Op.Value    = loc_oBO.this_nOp
                loc_oPag.txt_4c_TpGOp.Value = loc_oBO.this_cTpGOp
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.BOParaForm")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - Restaura os filtros ao estado inicial do Init legado:
    *   O.P. em branco (0) e Tipo de O.P. reauto-preenchido quando so' ha 1
    *   tipo acessivel (RECCOUNT(cursor_4c_CrTmpTpGop)=1), ou vazio quando ha mais de 1 -
    *   exatamente o que CarregarTiposGeracaoOP fez na abertura do form.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPag, loc_oErro

        TRY
            THIS.this_cMensagemErro = ""
            IF VARTYPE(THIS.this_oRelatorio) = "O"
                THIS.this_oRelatorio.this_cMensagemErro = ""
            ENDIF

            IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
                loc_oPag = THIS.pgf_4c_Paginas.Page1

                loc_oPag.txt_4c_Op.Value = 0

                IF USED("cursor_4c_CrTmpTpGop") AND RECCOUNT("cursor_4c_CrTmpTpGop") = 1
                    SELECT cursor_4c_CrTmpTpGop
                    GO TOP
                    loc_oPag.txt_4c_TpGOp.Value = cursor_4c_CrTmpTpGop.Codigos
                ELSE
                    loc_oPag.txt_4c_TpGOp.Value = ""
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.LimparCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnBuscarClick - REPORT: equivalente a "buscar" eh gerar o preview.
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - REPORT: nao ha registro para persistir, "salvar" eh
    *   imprimir com o dialogo de selecao de impressora (botao 2).
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Limpa os filtros (O.P. e Tipo de O.P.) e repinta a
    *   pagina. Nao fecha o form - a unica saida desta tela e' o botao 4
    *   (Encerrar / [Esc]), coerente com TitleBar=0 + ControlBox=.F.
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oErro

        TRY
            THIS.LimparCampos()
            THIS.CarregarLista()
            THIS.AjustarBotoesPorModo()

            IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
                IF THIS.pgf_4c_Paginas.Page1.txt_4c_Op.Enabled AND ;
                   THIS.pgf_4c_Paginas.Page1.txt_4c_Op.Visible
                    THIS.pgf_4c_Paginas.Page1.txt_4c_Op.SetFocus()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.BtnCancelarClick")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera BO de relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("cursor_4c_CrTmpTpGop")
            USE IN cursor_4c_CrTmpTpGop
        ENDIF
        IF USED("cursor_4c_TmpTpGop")
            USE IN cursor_4c_TmpTpGop
        ENDIF
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.this_oRelatorio = .NULL.
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE
