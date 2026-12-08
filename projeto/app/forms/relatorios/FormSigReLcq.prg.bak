*==============================================================================
* FORMSIGRELCQ.PRG
* Parametros de Impressao - Movimentacao de Cheques (dialogo de relatorio)
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: SIGRELCQ.SCX (frmrelatorio)
*
* ATENCAO: frmrelatorio - NAO e um cadastro CRUD. O PageFrame tem UMA pagina
* ("Filtros"), nao as Pages de Lista/Dados do frmcadastro.
* No legado este dialogo e aberto pela tela de Lote de
* Cheques (SigChLcq/Formlch) passando o form pai (LPARAMETERS loForm1); a
* nova arquitetura substitui essa dependencia implicita de DataSession
* compartilhada pelo lote na property THIS.this_nNumLote, que guarda o valor
* de SigChLcq.numlotes e que o BO consulta por SQLEXEC.
*
* CONTRATO COM O FORM CHAMADOR (duas formas equivalentes):
*   loForm = CREATEOBJECT("FormSigReLcq", THISFORM, <SigChLcq.numlotes>)
*   -- ou --
*   loForm = CREATEOBJECT("FormSigReLcq")
*   loForm.this_nNumLote = <SigChLcq.numlotes>
* Passar o form pai eh OPCIONAL e serve para ele ser desabilitado enquanto
* o dialogo esta aberto e REABILITADO no Destroy (legado: FormParent).
* O Show() fica FORA do TRY que cria o objeto (regra #29).
*
* Filtros do formulario (SIGRELCQ.cntMvt1):
*   - cmbOrdem    -> Ordem de impressao: "Vencimento" / "Empresa/Vencimento"
*   - chkImprimir -> Imprimir CMC7
*   - chkEmissor  -> Imprimir Destino/Emissor
*
* Botoes (btnReport, 4 botoes: Visualizar/Imprimir/DocExcel/Sair):
*   - Visualiza -> visualizacao() -> REPORT FORM SigMvChq PREVIEW
*   - Imprime   -> impressao()    -> REPORT FORM SigMvChq TO PRINTER PROMPT
*   - DocExcel  -> documento()    -> REPORT FORM SigMvChq TO PRINTER (sem dialogo)
*                 ATENCAO: no legado de hoje o Click do btnReport NAO chama
*                 documento() - ver nota em ConfigurarBotoes e BtnDocExcelClick
*   - sair      -> fecha o dialogo
*==============================================================================

DEFINE CLASS FormSigReLcq AS FormBase

    *-- Dimensoes e aparencia (EXATAS do original SIGRELCQ: Width=800, Height=200)
    Height      = 200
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
    this_oRelatorio     = .NULL.
    this_cMensagemErro  = ""

    *-- Referencia ao form CHAMADOR (legado: ThisForm.FormParent / poForm1,
    *-- gravados no Init a partir do LPARAMETERS loForm1). Usada APENAS para
    *-- devolver o foco/Enabled ao pai no Destroy - a nova arquitetura NAO
    *-- compartilha DataSession com ele (PILAR 3; ver nota de arquitetura do BO).
    this_oFormPai       = .NULL.

    *-- Parametro obrigatorio vindo do form chamador (SigChLcq.numlotes).
    *-- Pode chegar pelo 2o argumento do Init ou por atribuicao direta da
    *-- property ANTES de THIS.Show() - as duas formas sao suportadas.
    this_nNumLote       = 0

    *--------------------------------------------------------------------------
    * Init - Recebe o form CHAMADOR e o lote, depois delega para FormBase.Init()
    *        (que chama THIS.InicializarForm()).
    *
    *   Legado (SIGRELCQ.Init): LPARAMETERS loForm1 + ThisForm.FormParent =
    *   Iif(Type('m.loForm1')=='O', m.loForm1, .f.) + .poForm1 = m.loForm1.
    *   O legado guarda o pai por DOIS motivos: compartilhar a DataSession (que
    *   esta arquitetura substitui pela consulta propria do BO - PILAR 3) e
    *   devolver o Enabled ao pai no Destroy, que continua valendo e esta
    *   reproduzido aqui.
    *
    *   Os DOIS parametros sao OPCIONAIS: CREATEOBJECT("FormSigReLcq") sem
    *   argumento continua valido (o harness de teste instancia assim), e a
    *   atribuicao direta de THIS.this_nNumLote antes do Show() segue suportada.
    *   VFP9 nao reclama de argumento AUSENTE, mas o parametro chega como
    *   Logico (.F.) - por isso o teste eh VARTYPE, nunca EMPTY.
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_oFormPai, par_nNumLote)
        IF VARTYPE(par_oFormPai) = "O"
            THIS.this_oFormPai = par_oFormPai
        ENDIF

        IF VARTYPE(par_nNumLote) = "N" AND par_nNumLote > 0
            THIS.this_nNumLote = par_nNumLote
        ENDIF

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura visual do formulario de relatorio
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso   = .F.
        loc_lContinuar = .T.
        TRY
            *-- LockScreen durante a montagem: o Init legado abre com
            *-- .LockScreen = .t. e fecha com .f. depois de popular o combo.
            *-- Ha um unico ponto de destravamento (logo apos o IF), para que
            *-- a falha na criacao do BO nao deixe a tela travada.
            THIS.LockScreen = .T.

            THIS.Caption = "Par" + CHR(226) + "metros de Impress" + CHR(227) + "o"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            IF TYPE("gc_4c_CaminhoReports") = "U"
                gc_4c_CaminhoReports = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("SigReLcqBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar SigReLcqBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            IF loc_lContinuar
                *-- Form pai desabilitado enquanto este dialogo esta aberto.
                *-- No legado o dialogo eh NAO-modal (WindowType = 0) e quem
                *-- desabilitava o pai era o chamador - o Destroy do SIGRELCQ so
                *-- reabilita (ThisForm.FormParent.Enabled = .t.). Aqui o par
                *-- desabilita/reabilita fica NO FILHO, padrao canonico do projeto
                *-- para dialogo com form pai (FormFPP/FormJUS), para o chamador
                *-- nao poder esquecer metade do par e travar a tela de origem.
                IF VARTYPE(THIS.this_oFormPai) = "O"
                    THIS.this_oFormPai.Enabled = .F.
                ENDIF

                THIS.ConfigurarCabecalho()
                THIS.ConfigurarBotoes()

                *-- PageFrame com a pagina unica de filtros (canonico REPORT)
                THIS.ConfigurarPageFrame()
                THIS.ConfigurarPaginaLista()
                THIS.ConfigurarPaginaDados()

                *-- Vincular eventos Click dos botoes do relatorio
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnDocExcelClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnSairClick")

                THIS.LimparCampos()

                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                *-- NAO forcar THIS.Visible = .T. aqui: diferente dos forms REPORT
                *-- abertos direto do menu (que se auto-exibem no Init), este dialogo
                *-- e' filho de SigChLcq/Formlch e o CONTRATO documentado no cabecalho
                *-- do arquivo exige THIS.Show() FORA do TRY que cria o objeto (regra
                *-- #29). Setar Visible=.T. aqui exibe a janela ANTES do caller chamar
                *-- Show() e torna WindowType READ-ONLY a partir desse ponto (medido no
                *-- VFP9): THIS.Show() do caller, que faz loForm.WindowType = 0 antes de
                *-- mostrar (padrao do harness de teste nao-modal), estoura "Property
                *-- WINDOWTYPE is read-only." Quem exibe o form e' o Show() do caller.
                loc_lSucesso = .T.
            ENDIF

            THIS.LockScreen = .F.
        CATCH TO loc_oErro
            THIS.LockScreen = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCabecalho - Container escuro superior com titulo do dialogo
    *   Equivalente ao cntSombra do frmrelatorio legado.
    *   Largura total do form (Width) para cobrir toda a faixa superior.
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

            .AddObject("lbl_4c_Sombra", "Label")
            WITH .lbl_4c_Sombra
                .Top       = 22
                .Left      = 22
                .Width     = THIS.Width
                .Height    = 30
                .Caption   = "Par" + CHR(226) + "metros de Impress" + CHR(227) + "o"
                .FontName  = "Tahoma"
                .FontSize  = 14
                .FontBold  = .T.
                .ForeColor = RGB(0, 0, 0)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Top       = 20
                .Left      = 20
                .Width     = THIS.Width
                .Height    = 30
                .Caption   = "Par" + CHR(226) + "metros de Impress" + CHR(227) + "o"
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
    * Destroy - Libera a referencia ao BO (Custom, NUNCA .Release())
    *--------------------------------------------------------------------------

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - PageFrame com pagina unica de filtros
    *   Canonico dos forms REPORT do projeto (98 dos 105 em forms\relatorios):
    *   os controles de filtro do frmrelatorio ficam embrulhados em
    *   pgf_4c_Paginas.Page1, abaixo da faixa do cabecalho (Top = 85).
    *   NAO ha Page de Lista nem de Dados - o frmrelatorio nao eh CRUD.
    *
    *   CONSEQUENCIA para as fases seguintes: os Top ABSOLUTOS do SCX legado
    *   (cntMvt1.Top = 87) sao relativos ao FORM; dentro da Page1 eles tem de
    *   ser transcritos SUBTRAINDO o Top do PageFrame -> 87 - 85 = 2.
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

        *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta;
        *-- Page.Width/Height sao READ-ONLY em runtime, o PageFrame as controla)
        loc_oPgf.Page1.Caption   = "Filtros"
        loc_oPgf.Page1.FontName  = "Tahoma"
        loc_oPgf.Page1.FontSize  = 8
        loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
        loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
        loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)

        *-- AddObject cria com Visible = .F.
        loc_oPgf.Visible    = .T.
        loc_oPgf.ActivePage = 1
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera o BO e DEVOLVE o Enabled ao form chamador
    *
    *   Legado (SIGRELCQ.Destroy):
    *       If Type(ThisForm.FormParent) = O
    *           ThisForm.FormParent.Enabled = .t.
    *       Endif
    *
    *   Sem este passe o form chamador fica DESABILITADO para sempre depois de
    *   fechar o dialogo - nao estoura, nao entra em log e so se ve usando.
    *   A referencia eh zerada DEPOIS de reabilitar, nunca antes.
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.this_oRelatorio = .NULL.
        ENDIF

        IF VARTYPE(THIS.this_oFormPai) = "O"
            THIS.this_oFormPai.Enabled = .T.
        ENDIF
        THIS.this_oFormPai = .NULL.

        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes - CommandGroup com 4 botoes de relatorio (btnReport)
    *
    *   GEOMETRIA TRANSCRITA DO SCX, nao o default do framework: o SIGRELCQ
    *   SOBRESCREVE btnReport (20 linhas de override no dump) e override do
    *   SCX PRECEDE o default do frmrelatorio - usar o default quebra o
    *   PILAR 1. Valores do dump (SECAO 2, PROPRIEDADES DE: SIGRELCQ):
    *     btnReport.Top=-2  Left=494  Width=310  Height=85  AutoSize=.T.
    *     Visualiza/Imprime/DocExcel/sair -> Top=5, Width=75, Height=75,
    *     Left=5/80/155/230
    *   (o default do framework seria Top=0/Left=529/Width=273/Height=80 com
    *   botoes 65x70 em 5/71/137/203 - NAO eh o caso deste form.)
    *
    *   AutoSize=.T. do dump NAO eh transcrito como propriedade: 310x85 JA EH
    *   o resultado do auto-size para 4 botoes de 75x75 (5 + 4*75 + 5 = 310 de
    *   largura; 5 + 75 + 5 = 85 de altura), entao fixar os numeros reproduz o
    *   mesmo layout de forma deterministica (regra #23 - AutoSize em controle
    *   criado por AddObject nao eh confiavel). Buttons(4) termina em
    *   494 + 230 + 75 = 799, dentro dos 800 de largura do form.
    *
    *   BOTAO 3 ("DocExcel") - o que o legado REALMENTE faz: o Click do
    *   btnReport (framework.vcx, frmrelatorio) NAO chama o PROCEDURE
    *   documento do SCX. Para This.Value = 3 ele roda
    *   "Do form SigPrPdf With thisform" e depois DocumentoExcel()
    *   (Copy To ... Type Xl5 / delimitado) ou fGerPDFCreator(). As unicas
    *   citacoes de ThisForm.Documento() no framework estao COMENTADAS (*!*,
    *   bloco antigo do PDFCreator) - ou seja, o PROCEDURE documento do
    *   SIGRELCQ ficou ORFAO quando aquele bloco foi desativado.
    *   Este form mantem o handler ligado a SigReLcqBO.Documento (impressao
    *   silenciosa, transcricao literal do PROCEDURE documento): divergencia
    *   CONHECIDA e registrada aqui, nao descuido - trocar por exportacao de
    *   arquivo eh decisao de produto, nao de migracao.
    *   Caption/Picture seguem o canonico do projeto (CLAUDE.md - icones
    *   REPORT).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        WITH THIS.cmg_4c_Botoes
            .Top           = -2
            .Left          = 494
            .Width         = 310
            .Height        = 85
            .ButtonCount   = 4
            .BackStyle     = 0
            .BorderStyle   = 0
            .BorderColor   = RGB(136, 189, 188)
            .SpecialEffect = 1
            .Themes        = .F.
            .Visible       = .T.

            WITH .Buttons(1)
                .Top             = 5
                .Left            = 5
                .Width           = 75
                .Height          = 75
                .Caption         = "Visualizar"
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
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

            WITH .Buttons(2)
                .Top             = 5
                .Left            = 80
                .Width           = 75
                .Height          = 75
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

            WITH .Buttons(3)
                .Top             = 5
                .Left            = 155
                .Width           = 75
                .Height          = 75
                .Caption         = "Arquivos Email"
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

            WITH .Buttons(4)
                .Top             = 5
                .Left            = 230
                .Width           = 75
                .Height          = 75
                .Caption         = "Encerrar"
                .Cancel          = .T.
                .WordWrap        = .T.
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
    * ConfigurarPaginaLista - Adiciona o bloco de filtros (SIGRELCQ.cntMvt1)
    * na Page1 unica do PageFrame.
    *
    * Posicao relativa ao PageFrame.Top=85 (cntMvt1.Top original=87):
    *   cnt_4c_Mvt1.Top = 87 - 85 = 2
    * Os controles internos ao container mantem Top/Left do dump sem ajuste,
    * pois sao relativos ao proprio container (cnt_4c_Mvt1), nao ao PageFrame.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        loc_oPg.AddObject("cnt_4c_Mvt1", "Container")
        WITH loc_oPg.cnt_4c_Mvt1
            .Top         = 2
            .Left        = 202
            .Width       = 395
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.

            .AddObject("lbl_4c_Label1", "Label")
            WITH .lbl_4c_Label1
                .Top       = 23
                .Left      = 25
                .Width     = 46
                .Height    = 15
                .Caption   = "Ordem :"
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            *-- Ordem de impressao: "Vencimento" / "Empresa/Vencimento" -
            *-- combo desacoplado de coluna de banco (sem RowSource), .Value
            *-- guarda o texto do item escolhido (igual ao cmbOrdem legado)
            .AddObject("cbo_4c_CmbOrdem", "ComboBox")
            WITH .cbo_4c_CmbOrdem
                .Top           = 19
                .Left          = 73
                .Width         = 171
                .Height        = 24
                .Style         = 2
                *-- RowSourceType = 1 transcrito do SCX (o Init legado faz
                *-- Clear + AddItem sobre ele, igual ao bloco abaixo)
                .RowSourceType = 1
                .FontName      = "Tahoma"
                .FontSize      = 8
                .BackColor     = RGB(255, 255, 255)
                .ForeColor     = RGB(90, 90, 90)
                .Visible       = .T.
                .AddItem("Vencimento")
                .AddItem("Empresa/Vencimento")
                .ListIndex     = 1
            ENDWITH

            .AddObject("chk_4c_ChkImprimir", "CheckBox")
            WITH .chk_4c_ChkImprimir
                .Top       = 61
                .Left      = 25
                .Width     = 108
                .Height    = 15
                .Caption   = "Imprimir CMC7 :"
                .Value     = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            .AddObject("chk_4c_ChkEmissor", "CheckBox")
            WITH .chk_4c_ChkEmissor
                .Top       = 61
                .Left      = 159
                .Width     = 173
                .Height    = 15
                .Caption   = "Imprimir Destino/Emissor : "
                .Value     = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - Finaliza as propriedades dos controles de filtro
    *
    *   Form REPORT eh FLAT: o frmrelatorio legado NAO tem "Page2 de Dados"
    *   (o SIGRELCQ tem UM container de filtros, cntMvt1, direto no form).
    *   Esta fase aplica sobre os MESMOS controles da Page1 as propriedades de
    *   UI fidelity que o dump do SCX declara e que ConfigurarPaginaLista()
    *   nao definiu - padrao canonico dos forms de relatorio do projeto
    *   (ver FormSigReCtc.ConfigurarPaginaDados).
    *
    *   Transcrito de tasks\task826\SigReLcq_form_codigo_fonte.txt:
    *     cntMvt1     : SpecialEffect = 0           TabIndex = 1
    *     cmbOrdem    :                             TabIndex = 1
    *     chkImprimir : FontBold = .T.  AutoSize = .T.  Alignment = 1
    *                   RightToLeft = .F.           TabIndex = 2
    *     chkEmissor  : FontBold = .T.  AutoSize = .T.  Alignment = 1
    *                   RightToLeft = .F.           TabIndex = 3
    *     Say1        : FontBold = .T.  AutoSize = .T.  TabIndex = 4
    *
    *   AutoSize vira .F. DE PROPOSITO (regra #23): em Label e em CheckBox
    *   criados por AddObject o AutoSize eh no-op enquanto o controle esta
    *   invisivel, entao declarar .T. mente sobre a geometria efetiva. O
    *   Width/Height transcritos do SCX (em ConfigurarPaginaLista) JA SAO o
    *   auto-size que o Form Designer calculou - fixa-los eh reproducao fiel.
    *
    *   Say1 NAO recebe Alignment: a classe say do Framework eh Alignment = 0
    *   (texto da esquerda) e o SCX nao declara outro valor - inventar
    *   Alignment = 1 jogaria a legenda para dentro do campo vizinho (#23).
    *
    *   ZOrderSet = 2 do Say1 NAO eh transcrito: eh bookkeeping do Form
    *   Designer e nao existe em runtime (regra #33) - o equivalente eh o
    *   metodo ZOrder(), que o legado nao chama.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1

        *-- cntMvt1: container de filtros sem efeito 3D (BackStyle = 0 e
        *-- BorderWidth = 0 ja aplicados em ConfigurarPaginaLista)
        loc_oCnt.SpecialEffect = 0

        *-- Say1 ("Ordem :"): negrito do dump
        WITH loc_oCnt.lbl_4c_Label1
            .FontBold = .T.
            .AutoSize = .F.
        ENDWITH

        *-- chkImprimir: Alignment = 1 (caixa a DIREITA do texto) eh DECLARADO
        *-- no SCX - transcricao, nao invencao
        WITH loc_oCnt.chk_4c_ChkImprimir
            .FontBold    = .T.
            .AutoSize    = .F.
            .Alignment   = 1
            .RightToLeft = .F.
        ENDWITH

        *-- chkEmissor: idem chkImprimir
        WITH loc_oCnt.chk_4c_ChkEmissor
            .FontBold    = .T.
            .AutoSize    = .F.
            .Alignment   = 1
            .RightToLeft = .F.
        ENDWITH

        *-- Ordem de tabulacao: SEMPRE depois de TODOS os AddObject
        THIS.AplicarOrdemTabulacao()
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarOrdemTabulacao - Reproduz a ordem de foco do SCX legado
    *
    *   TabIndex eh GRAVAVEL em runtime e tem de ser atribuido em ordem
    *   ASCENDENTE, DEPOIS de todos os AddObject: com AddObject o VFP9 numera
    *   pela ordem de CRIACAO, que nao tem relacao com a ordem do legado -
    *   divergencia sem erro, sem log e invisivel em screenshot.
    *
    *   O TabIndex eh relativo aos IRMAOS de cada container e o VFP CLAMPA o
    *   literal do SCX no load pela contagem de irmaos existentes NAQUELE
    *   instante; por isso a ordem-alvo vem da SIMULACAO do load, container a
    *   container, nunca da leitura crua do dump.
    *
    *   cntMvt1 (ordem dos registros do SCX / literal / efetivo):
    *     1o cmbOrdem     lit. 1  cabe (1 irmao)  -> 1
    *     2o chkImprimir  lit. 2  cabe (2)        -> 2
    *     3o Say1         lit. 4  NAO cabe (3)    -> clampa para 3
    *     4o chkEmissor   lit. 3  cabe (4)        -> 3 (empurra Say1 para 4)
    *   Efetivo: cmbOrdem 1, chkImprimir 2, chkEmissor 3, Say1 4 - igual aos
    *   literais entre os focalizaveis. Label NAO tem TabStop, logo o TabIndex
    *   dele eh inerte e so ocupa a ultima posicao.
    *
    *   Nivel do FORM: o legado declara cntMvt1.TabIndex = 1 e
    *   btnReport.TabIndex = 2 - os FILTROS vem ANTES dos botoes. No migrado o
    *   container de filtros mora dentro de pgf_4c_Paginas.Page1, entao quem
    *   recebe o 1 eh o PageFrame. Sem este passe a ordem de criacao
    *   (cabecalho, botoes, pageframe) poria o btnReport na posicao 2 e o Tab
    *   entraria pelos botoes em vez do campo Ordem.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarOrdemTabulacao()
        LOCAL loc_oCnt, loc_oErro
        TRY
            *-- Nivel do form (ascendente)
            THIS.pgf_4c_Paginas.TabIndex   = 1   && legado: cntMvt1.TabIndex   = 1
            THIS.cmg_4c_Botoes.TabIndex    = 2   && legado: btnReport.TabIndex = 2
            THIS.cnt_4c_Cabecalho.TabIndex = 3   && so labels dentro: nao para o Tab

            *-- Dentro de cnt_4c_Mvt1 (ascendente)
            loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
            loc_oCnt.cbo_4c_CmbOrdem.TabIndex    = 1   && SCX: cmbOrdem    = 1
            loc_oCnt.chk_4c_ChkImprimir.TabIndex = 2   && SCX: chkImprimir = 2
            loc_oCnt.chk_4c_ChkEmissor.TabIndex  = 3   && SCX: chkEmissor  = 3
            loc_oCnt.lbl_4c_Label1.TabIndex      = 4   && SCX: Say1 = 4 (clamp -> 4)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Copia valores dos filtros para o BO de relatorio
    *
    *   FUNIL UNICO dos tres botoes de geracao (Visualizar/Imprimir/DocExcel),
    *   por isso eh aqui que a mensagem de erro do BO eh ZERADA: o form NAO
    *   fecha entre um acionamento e outro, e o BO so ESCREVE
    *   this_cMensagemErro (nunca limpa). Sem o reset, a mensagem da primeira
    *   falha (ex.: "Lote de Cheques nao encontrado.") fica guardada e volta a
    *   ser exibida num acionamento seguinte que falhe por outro motivo sem
    *   preencher a propria mensagem - o usuario le um diagnostico que nao tem
    *   mais relacao com o que acabou de fazer. Mesmo raciocinio do reset de
    *   flag de sessao no funil de chamadas (regra #31/#32).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
        WITH THIS.this_oRelatorio
            .this_cMensagemErro   = ""
            .this_nNumLote        = THIS.this_nNumLote
            .this_cOrdem          = ALLTRIM(loc_oCnt.cbo_4c_CmbOrdem.Value)
            .this_lImprimeCmc7    = (loc_oCnt.chk_4c_ChkImprimir.Value = 1)
            .this_lImprimeEmissor = (loc_oCnt.chk_4c_ChkEmissor.Value = 1)
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - Restaura os filtros para os valores padrao do legado
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oCnt, loc_oErro
        TRY
            loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
            loc_oCnt.cbo_4c_CmbOrdem.ListIndex = 1
            loc_oCnt.chk_4c_ChkImprimir.Value  = 0
            loc_oCnt.chk_4c_ChkEmissor.Value   = 0
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Mantem a unica pagina (Filtros) ativa.
    *   Contrato exigido pelo pipeline de migracao; form REPORT so tem 1 Page.
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_nPagina, loc_oErro
        TRY
            loc_nPagina = IIF(VARTYPE(par_nPagina) = "N", par_nPagina, 1)
            IF loc_nPagina < 1 OR loc_nPagina > THIS.pgf_4c_Paginas.PageCount
                loc_nPagina = 1
            ENDIF
            THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarFiltros - Confere o parametro obrigatorio (Lote de Cheques)
    *   O legado abre este dialogo a partir da tela de Lote de Cheques, que
    *   ja garante o lote preenchido (LPARAMETERS loForm1); nesta arquitetura
    *   o form CHAMADOR deve preencher THIS.this_nNumLote ANTES de THIS.Show()
    *   (ver cabecalho do arquivo).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ValidarFiltros()
        IF THIS.this_nNumLote <= 0
            MsgAviso("Lote de Cheques n" + CHR(227) + "o informado.", ;
                "Filtro Obrigat" + CHR(243) + "rio")
            RETURN .F.
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Visualiza o relatorio em preview (legado: visualiza())
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_oErro
        TRY
            IF THIS.ValidarFiltros()
                THIS.FormParaRelatorio()
                IF !THIS.this_oRelatorio.Visualizar()
                    IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                        MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Visualizar")
                    ENDIF
                ELSE
                    THIS.this_oRelatorio.RegistrarAuditoria("VISUALIZAR")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Imprime com dialogo de impressora (legado: impressao())
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        LOCAL loc_oErro
        TRY
            IF THIS.ValidarFiltros()
                THIS.FormParaRelatorio()
                IF !THIS.this_oRelatorio.Imprimir()
                    IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                        MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
                    ENDIF
                ELSE
                    THIS.this_oRelatorio.RegistrarAuditoria("IMPRIMIR")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnDocExcelClick - Imprime direto, sem dialogo (SIGRELCQ.documento())
    *
    *   MEDIDO no framework.vcx (frmrelatorio.btnReport.Click): para
    *   This.Value = 3 o legado de hoje roda "Do form SigPrPdf With thisform"
    *   e depois DocumentoExcel() (Copy To ... Type Xl5 / delimitado) ou
    *   fGerPDFCreator() - ele NAO chama ThisForm.Documento(). As unicas
    *   citacoes de ThisForm.Documento() no framework estao COMENTADAS (*!*),
    *   no bloco desativado do PDFCreator: o PROCEDURE documento do SIGRELCQ
    *   ficou ORFAO quando esse bloco saiu do ar.
    *   Este handler segue ligado a SigReLcqBO.Documento, que eh a
    *   transcricao literal do PROCEDURE documento do SCX. Divergencia
    *   CONHECIDA (o botao imprime em silencio em vez de gerar arquivo) e
    *   registrada aqui - trocar o comportamento eh decisao de produto, nao
    *   de migracao, e depende de SigPrPdf/fGerPDFCreator, que nao foram
    *   portados.
    *--------------------------------------------------------------------------
    PROCEDURE BtnDocExcelClick()
        LOCAL loc_oErro
        TRY
            IF THIS.ValidarFiltros()
                THIS.FormParaRelatorio()
                IF !THIS.this_oRelatorio.Documento()
                    IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                        MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Documento")
                    ENDIF
                ELSE
                    THIS.this_oRelatorio.RegistrarAuditoria("DOCUMENTO")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSairClick - Encerra o dialogo (legado: sair())
    *--------------------------------------------------------------------------
    PROCEDURE BtnSairClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
    *
    * Este form eh frmrelatorio: NAO tem registro persistido, NAO tem Page2 de
    * Dados e NAO tem grade de lista. Os nomes abaixo (BtnBuscarClick,
    * BtnSalvarClick, BtnCancelarClick, BtnEncerrarClick, HabilitarCampos,
    * CarregarLista, AjustarBotoesPorModo, FormParaBO, BOParaForm) sao a API
    * GENERICA do framework/pipeline, compartilhada com os forms CRUD. Aqui
    * cada um mapeia para a operacao EQUIVALENTE do relatorio, em vez de
    * inventar CRUD que o SIGRELCQ nao tem (PILAR 1):
    *
    *   Buscar    -> Visualizar (gerar o preview)
    *   Salvar    -> Imprimir   (materializar o resultado)
    *   Cancelar  -> descartar os filtros digitados (LimparCampos)
    *   Encerrar  -> fechar o dialogo (legado: sair())
    *   FormParaBO / BOParaForm -> ida e volta dos FILTROS entre tela e BO
    *
    * Padrao canonico dos forms de relatorio do projeto (FormSigReCtc,
    * Formsigrecrf). Nenhum destes metodos acrescenta comportamento novo ao
    * que o usuario ja alcanca pelos 4 botoes do btnReport.
    *==========================================================================

    *--------------------------------------------------------------------------
    * BtnBuscarClick - Em form REPORT equivale a Visualizar (preview em tela)
    *   Delega para o funil unico, que ja valida o filtro obrigatorio, copia
    *   os filtros para o BO e trata a mensagem de erro.
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - Em form REPORT equivale a Imprimir
    *   Nome CANONICO do pipeline, nao o do objeto legado: o SIGRELCQ nao tem
    *   botao de gravar nenhum (nao ha registro a persistir), e "materializar
    *   o relatorio" eh a impressao. Delega ao mesmo handler do botao 2.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Em form REPORT equivale a descartar os filtros
    *   Em CRUD o Cancelar abandona a edicao do registro; aqui a "edicao" sao
    *   os tres filtros, entao o equivalente eh devolve-los ao padrao do
    *   legado e por o foco de volta no primeiro campo (Ordem).
    *
    *   NAO fecha o form: quem fecha eh o botao 4 (Encerrar/ESC), que eh a
    *   UNICA saida deste dialogo (TitleBar = 0, ControlBox = .F.) - juntar as
    *   duas coisas num botao so tiraria do usuario a chance de recomecar os
    *   filtros sem reabrir a tela.
    *
    *   SetFocus so com o controle habilitado E visivel: em controle
    *   desabilitado o SetFocus estoura erro de runtime, e HabilitarCampos(.F.)
    *   deixa exatamente esse estado.
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oCnt, loc_oErro
        TRY
            THIS.LimparCampos()
            IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
                loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
                IF VARTYPE(loc_oCnt) = "O"
                    IF loc_oCnt.cbo_4c_CmbOrdem.Enabled AND loc_oCnt.cbo_4c_CmbOrdem.Visible
                        loc_oCnt.cbo_4c_CmbOrdem.SetFocus()
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Nome canonico do botao de saida do projeto
    *   Delega para BtnSairClick, que eh o handler ligado por BINDEVENT ao
    *   Buttons(4) e transcreve o PROCEDURE sair() do legado. FONTE UNICA de
    *   proposito: duplicar o THIS.Release() faria as duas copias divergirem
    *   no primeiro passe de limpeza que alguem acrescentasse a saida.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.BtnSairClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Habilita/desabilita os campos de filtro e os botoes de
    *   geracao do relatorio.
    *
    *   Form REPORT nao tem modo de edicao: o estado normal eh TUDO habilitado,
    *   e por isso o default do parametro ausente eh .T. - obtido com PCOUNT(),
    *   NUNCA so com VARTYPE. Em VFP9 parametro logico NAO passado chega como
    *   .F. LOGICO, entao VARTYPE(par_lHabilitar) = "L" eh verdade tambem na
    *   chamada SEM argumento e o .F. do ausente venceria o default: a chamada
    *   HabilitarCampos() (a que o harness faz) DESABILITARIA a tela inteira,
    *   sem erro e sem log.
    *
    *   Buttons(4) (Encerrar/ESC) fica FORA do chaveamento: ele eh a unica
    *   saida do dialogo (TitleBar = 0, ControlBox = .F.) e desabilita-lo
    *   trancaria o usuario na tela.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHab, loc_oCnt, loc_oErro
        TRY
            loc_lHab = .T.
            IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
                loc_lHab = par_lHabilitar
            ENDIF

            IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
                loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
                IF VARTYPE(loc_oCnt) = "O"
                    loc_oCnt.cbo_4c_CmbOrdem.Enabled    = loc_lHab
                    loc_oCnt.chk_4c_ChkImprimir.Enabled = loc_lHab
                    loc_oCnt.chk_4c_ChkEmissor.Enabled  = loc_lHab
                ENDIF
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
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - Repinta a pagina de filtros
    *   Form REPORT nao tem grade de lista (o dump do SIGRELCQ nao tem Grid
    *   nenhum), entao nao ha cursor a recarregar: o equivalente eh repintar
    *   os controles de filtro, que eh o que o pipeline espera depois de uma
    *   operacao generica. Devolve .T./.F. para o chamador saber se a pagina
    *   de filtros existia.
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
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Estado dos 4 botoes do btnReport
    *   Os tres botoes que GERAM o relatorio (Visualizar/Imprimir/DocExcel)
    *   dependem do BO: sem ele os handlers nao teriam a quem delegar. Como o
    *   BO eh criado no InicializarForm e so eh zerado no Destroy, na pratica
    *   os tres ficam sempre habilitados - igual ao legado, que nao chaveia
    *   botao nenhum (PILAR 1).
    *   Buttons(4) (Encerrar/ESC) sempre habilitado: unica saida do dialogo.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_lHabilitado, loc_oErro
        TRY
            loc_lHabilitado = (VARTYPE(THIS.this_oRelatorio) = "O")
            IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
                THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lHabilitado
                THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lHabilitado
                THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lHabilitado
                THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Tela -> BO. Em REPORT sao os FILTROS, nao campos de registro
    *   FONTE UNICA: delega para FormParaRelatorio(), que eh o funil usado
    *   pelos tres botoes de geracao. Duplicar as atribuicoes aqui faria as
    *   duas copias divergirem no primeiro filtro novo.
    *
    *   PROTECTED EXPLICITO: FormBase declara FormParaBO como PROTECTED e em
    *   VFP9 a subclasse NAO alarga escopo herdado - omitir o modificador nao
    *   tornaria o metodo publico, so esconderia que ele continua protegido.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - BO -> tela. Recoloca nos controles os filtros guardados no
    *   BO (contrapartida exata de FormParaRelatorio).
    *
    *   cmbOrdem guarda o TEXTO do item escolhido (o cmbOrdem legado nao tem
    *   ControlSource), entao a volta eh uma BUSCA pelo item correspondente -
    *   atribuir .Value as cegas deixaria o combo em BRANCO se o texto do BO
    *   nao casasse item nenhum, sem erro e sem log. Nao achando, cai no item
    *   1 ("Vencimento"), que eh o default do Init legado (ListIndex = 1).
    *
    *   CheckBox.Value eh NUMERICO (0/1) e a property do BO eh LOGICA: a
    *   conversao vai EXPLICITA nos dois sentidos, nunca por atribuicao direta.
    *
    *   PROTECTED EXPLICITO pelo mesmo motivo de FormParaBO.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oBO, loc_oCnt, loc_cOrdem, loc_nI, loc_nIndice, loc_oErro
        TRY
            loc_oBO = THIS.this_oRelatorio
            IF VARTYPE(loc_oBO) = "O" AND VARTYPE(THIS.pgf_4c_Paginas) = "O"
                loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
                IF VARTYPE(loc_oCnt) = "O"
                    *-- Lote de cheques: o BO eh quem recebeu o valor efetivo,
                    *-- entao a volta mantem as duas pontas em sincronia
                    IF loc_oBO.this_nNumLote > 0
                        THIS.this_nNumLote = loc_oBO.this_nNumLote
                    ENDIF

                    loc_cOrdem  = UPPER(ALLTRIM(loc_oBO.this_cOrdem))
                    loc_nIndice = 0
                    FOR loc_nI = 1 TO loc_oCnt.cbo_4c_CmbOrdem.ListCount
                        IF UPPER(ALLTRIM(loc_oCnt.cbo_4c_CmbOrdem.List(loc_nI))) == loc_cOrdem
                            loc_nIndice = loc_nI
                            EXIT
                        ENDIF
                    ENDFOR
                    loc_oCnt.cbo_4c_CmbOrdem.ListIndex = IIF(loc_nIndice > 0, loc_nIndice, 1)

                    loc_oCnt.chk_4c_ChkImprimir.Value = IIF(loc_oBO.this_lImprimeCmc7, 1, 0)
                    loc_oCnt.chk_4c_ChkEmissor.Value  = IIF(loc_oBO.this_lImprimeEmissor, 1, 0)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

ENDDEFINE
