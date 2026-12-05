*==============================================================================
* FORMSIGREMRE.PRG
* Memoria de Calculo de Operacoes (dialogo de relatorio)
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: SIGREMRE.SCX (frmrelatorio)
*
* ATENCAO: frmrelatorio - NAO e um cadastro CRUD. Este dialogo NAO tem NENHUM
* campo de filtro proprio (layout.json/analise.json: campos=[], lookups=[],
* labels=[], grid ausente) - a arvore de objetos do SCX legado so declara
* cntSombra (cabecalho) + btnReport (toolbar) + Registry1, sem Page/PageFrame
* nenhum. Height=130 confirma: so cabecalho (80) + toolbar sobreposta
* (Top=-2..78), sem corpo de pagina.
*
* No legado este dialogo e aberto por OUTRO form (LPARAMETERS _Acesso no
* Init), que ja tem os filtros preenchidos em ThisForm.FormParent.Container1
* (GetcEmp/GetDopes/GetDtI/GetDtF/GetNumes) e, quando GetNumes.Value <> 0, uma
* arvore (.TreeView) ja expandida. A nova arquitetura substitui essa
* dependencia implicita de DataSession compartilhada pelas properties
* this_cEmpresa/this_cOperacao/this_dDataInicial/this_dDataFinal/this_nNumero/
* this_aArvore/this_nQtdArvore (PILAR 3 - ver nota de arquitetura do BO).
*
* CONTRATO COM O FORM CHAMADOR:
*   loForm = CREATEOBJECT("Formsigremre", THISFORM)
*   loForm.this_cEmpresa     = <SigMvCab.Emps do chamador>
*   loForm.this_cOperacao    = <SigMvCab.Dopes do chamador>
*   loForm.this_dDataInicial = <data inicial do filtro>
*   loForm.this_dDataFinal   = <data final do filtro>
*   loForm.this_nNumero      = <GetNumes.Value do chamador - 0 = por filtro>
*   -- se this_nNumero <> 0, preencher tambem a arvore ANTES do Show():
*   DIMENSION loForm.this_aArvore[n, 2]
*   loForm.this_aArvore[i, 1] = <texto do no> / [i, 2] = <nivel do no>
*   loForm.this_nQtdArvore    = n
*   loForm.Show()
* Passar o form pai eh OPCIONAL e serve so para ele ser desabilitado enquanto
* o dialogo esta aberto e REABILITADO no Destroy (legado: FormParent). O
* Show() fica FORA do TRY que cria o objeto (regra #29).
*
* Botoes (btnReport, 4 botoes: Visualizar/Imprimir/DocExcel/Sair) - geometria
* TRANSCRITA do override do SCX (SECAO 2, PROPRIEDADES DE: SIGREMRE):
*   BTNREPORT: Top=-2 Left=396 Width=371 Height=80
*   VISUALIZA/IMPRIME/DOCEXCEL/SAIR: Top=6 Width=75 Height=75
*     Left=55/130/205/280 (incremento 75, sem override de Caption/Picture ->
*     mantem os canonicos do projeto)
*   - Visualiza -> visualizacao() -> REPORT FORM SigReMre PREVIEW
*   - Imprime   -> impressao()    -> REPORT FORM SigReMre TO PRINTER PROMPT
*   - DocExcel  -> documento()    -> REPORT FORM SigReMre TO PRINTER (sem dialogo)
*   - sair      -> fecha o dialogo
*
* FASE 5/8 (Campos Principais - Page2): SEM TRABALHO, medido. A arvore do SCX
* legado (SECAO 1) so declara Dataenvironment + a propria Form - nenhum
* TextBox/Label/OptionGroup proprio; cntSombra/btnReport/Registry1 vem do
* framework.vcx (ClassLoc) e ja foram entregues na Fase 4. analise.json
* confirma campos=[] / lookups=[] / labels=[] / grid ausente. Este dialogo
* nao tem Page2 (ConfigurarPageFrame cria 1 pagina unica sem conteudo, ver
* acima) - os unicos "campos" do fluxo (GetcEmp/GetDopes/GetDtI/GetDtF/
* GetNumes) pertencem ao FORM CHAMADOR e chegam via this_cEmpresa/
* this_cOperacao/this_dDataInicial/this_dDataFinal/this_nNumero (CONTRATO
* documentado acima), nao a controles deste form. Inventar TextBox aqui
* duplicaria o filtro e violaria o PILAR 1 (UX identica ao legado, que nao
* tem esses controles nesta tela).
*
* FASE 6/8 (Campos Restantes e Lookups): SEM TRABALHO, medido - mesma causa
* raiz da Fase 5. analise.json confirma de novo campos=[] / lookups=[] /
* labels=[], e comportamento.json nao marca "temLookup":true em NENHUM dos
* 6 metodos do dump (Procedure/Init/Click) - nao ha CreateObject('fwbuscaext'/
* 'fwBuscaSel'), nem sigacess(), nem PROCEDURE Valid em controle algum, porque
* este dialogo nao tem controle de entrada proprio (ver FASE 5/8 acima). A
* unica funcao externa citada (fDtoSQL, usada por sigremreBO.PrepararDados
* para formatar as datas no WHERE) ja foi portada na Fase 2 e nao e lookup.
* Acrescentar BINDEVENT/AbrirLookupXxx aqui inventaria superficie que o
* legado nao tem, violando o PILAR 1 e o PILAR 2 (consulta a tabela que o
* legado nunca usa).
*
* FASE 7/8 (Eventos Principais): SEM TRABALHO, medido. O template generico
* desta fase pede BtnIncluirClick/BtnAlterarClick/BtnVisualizarClick/
* BtnExcluirClick - nomenclatura de CRUD (frmcadastro), que o SIGREMRE
* (frmrelatorio, SECAO 1 confirma Class: form puro, sem Grupo_Op/pcEscolha)
* nao tem. Os EVENTOS PRINCIPAIS reais deste dialogo sao os 4 botoes do
* btnReport (Visualizar/Imprimir/DocExcel/Sair) - e ja estao implementados
* por completo desde a Fase 4: BtnVisualizarClick/BtnImprimirClick/
* BtnDocExcelClick/BtnSairClick (abaixo), cada um com FormParaRelatorio(),
* TRY/CATCH e RegistrarAuditoria, vinculados via BINDEVENT em
* THIS.cmg_4c_Botoes.Buttons(N) dentro de InicializarForm(). Inventar os 4
* nomes CRUD duplicaria funcionalidade (dois Visualizar) e inventaria
* Incluir/Alterar/Excluir que o legado nunca teve - violando o PILAR 1 (UX
* identica ao legado) e a regra de completude (nao ha o que implementar
* alem do que ja existe).
*==============================================================================

DEFINE CLASS Formsigremre AS FormBase

    *-- Dimensoes e aparencia (EXATAS do original SIGREMRE: Height=130;
    *-- Width=800 e demais propriedades herdadas do default frmrelatorio -
    *-- SIGREMRE nao sobrescreve Width/BorderStyle/TitleBar/ControlBox)
    Height      = 130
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

    *-- Referencia ao form CHAMADOR (legado: ThisForm.FormParent, gravado no
    *-- Init a partir do LPARAMETERS _Acesso). Usada APENAS para devolver o
    *-- foco/Enabled ao pai no Destroy - a nova arquitetura NAO compartilha
    *-- DataSession com ele (PILAR 3; ver nota de arquitetura do BO).
    this_oFormPai       = .NULL.

    *-- Filtros vindos do form chamador (legado: ThisForm.FormParent.
    *-- Container1.GetcEmp/GetDopes/GetDtI/GetDtF/GetNumes). Atribuicao DIRETA
    *-- pelo chamador ANTES de THIS.Show() - este dialogo nao tem campo
    *-- proprio para digitar nenhum deles.
    this_cEmpresa       = ""
    this_cOperacao      = ""
    this_dDataInicial   = {}
    this_dDataFinal     = {}
    this_nNumero        = 0

    *-- Arvore ja montada pelo chamador (legado: .TreeView, usada quando
    *-- this_nNumero <> 0). Cada linha: Texto (NodeText) e Nivel (NodeLevel).
    *-- Preenchida pelo chamador ANTES de THIS.Show(), igual aos filtros acima.
    DIMENSION this_aArvore[1, 2]
    this_nQtdArvore     = 0

    *--------------------------------------------------------------------------
    * Init - Recebe o form CHAMADOR (opcional) e delega para FormBase.Init()
    *        (que chama THIS.InicializarForm()).
    *
    *   Legado (SIGREMRE.Init): LPARAMETERS _Acesso + ThisForm.FormParent =
    *   _Acesso + ThisForm.DataSessionId = _Acesso.DataSessionId +
    *   ThisForm.poDataMgr = _Acesso.poDataMgr. O legado guarda o pai para
    *   compartilhar a DataSession (que esta arquitetura substitui pela
    *   consulta propria do BO via gnConnHandle - PILAR 3) e para devolver o
    *   Enabled ao pai no Destroy, que continua valendo e esta reproduzido.
    *
    *   O parametro eh OPCIONAL: CREATEOBJECT("Formsigremre") sem argumento
    *   continua valido (o harness de teste instancia assim). VFP9 nao
    *   reclama de argumento AUSENTE, mas o parametro chega como Logico (.F.)
    *   - por isso o teste eh VARTYPE, nunca EMPTY.
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_oFormPai)
        IF VARTYPE(par_oFormPai) = "O"
            THIS.this_oFormPai = par_oFormPai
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
            THIS.LockScreen = .T.

            THIS.Caption = "Mem" + CHR(243) + "ria de C" + CHR(225) + ;
                "lculo de Opera" + CHR(231) + CHR(245) + "es"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            IF TYPE("gc_4c_CaminhoReports") = "U"
                gc_4c_CaminhoReports = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("sigremreBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar sigremreBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            IF loc_lContinuar
                *-- Form pai desabilitado enquanto este dialogo esta aberto -
                *-- padrao canonico do projeto para dialogo com form pai
                *-- (FormFPP/FormJUS/FormSigReLcq), reabilitado no Destroy.
                IF VARTYPE(THIS.this_oFormPai) = "O"
                    THIS.this_oFormPai.Enabled = .F.
                ENDIF

                THIS.ConfigurarCabecalho()
                THIS.ConfigurarBotoes()

                *-- PageFrame com a pagina unica (canonico REPORT) - Page1 fica
                *-- SEM conteudo: o SIGREMRE legado nao tem campo de filtro
                *-- proprio (os filtros vem do form chamador).
                THIS.ConfigurarPageFrame()

                *-- Vincular eventos Click dos 4 botoes do relatorio (BINDEVENT
                *-- em THIS.cmg_4c_Botoes.Buttons(N), NUNCA em CommandButtons
                *-- nomeados - regra do projeto para CommandGroup de REPORT)
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnDocExcelClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnSairClick")

                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                *-- NAO forcar THIS.Visible = .T. aqui: este dialogo e filho de
                *-- outro form e o CONTRATO documentado no cabecalho do arquivo
                *-- exige THIS.Show() FORA do TRY que cria o objeto (regra #29).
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
    *   Equivalente ao cntSombra do frmrelatorio legado (framework.vcx):
    *   Top=0, Left=-1, Width=800, Height=80, BackColor=RGB(100,100,100).
    *   SIGREMRE nao sobrescreve cntSombra - usa o default do framework.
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
                .Caption   = "Mem" + CHR(243) + "ria de C" + CHR(225) + ;
                    "lculo de Opera" + CHR(231) + CHR(245) + "es"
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
                .Caption   = "Mem" + CHR(243) + "ria de C" + CHR(225) + ;
                    "lculo de Opera" + CHR(231) + CHR(245) + "es"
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
    * ConfigurarBotoes - CommandGroup com os 4 botoes de relatorio (btnReport)
    *
    *   GEOMETRIA transcrita do override do SCX (SECAO 2, PROPRIEDADES DE:
    *   SIGREMRE): BTNREPORT Top=-2 Left=396 Width=371 Height=80 ButtonCount=4;
    *   Buttons(1..4) Top=6 Width=75 Height=75 Left=55/130/205/280. O SCX NAO
    *   sobrescreve Caption/Picture de nenhum botao - mantem os canonicos do
    *   projeto (icones REPORT): Visualizar/Imprimir/Arquivos Email/Encerrar.
    *
    *   BOTAO 3 ("DocExcel") - aqui, diferente de outros forms REPORT, o
    *   PROCEDURE documento do SCX NAO esta orfao: e o que o botao realmente
    *   chama (transcrito literalmente no BO, ver sigremreBO.Documento -
    *   "Report Form SigReMre to PRINTER noconsole", regra #17). Caption/
    *   Picture seguem o canonico ("Arquivos Email" + envelope) porque o SCX
    *   nao os sobrescreve - a DIVERGENCIA entre nome do icone e acao real
    *   (impressao direta, nao e-mail) e do PROPRIO legado, nao da migracao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        WITH THIS.cmg_4c_Botoes
            .Top           = -2
            .Left          = 396
            .Width         = 371
            .Height        = 80
            .ButtonCount   = 4
            .BackStyle     = 0
            .BorderStyle   = 0
            .BorderColor   = RGB(136, 189, 188)
            .SpecialEffect = 1
            .Themes        = .F.
            .Visible       = .T.

            WITH .Buttons(1)
                .Top             = 6
                .Left            = 55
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
                .Top             = 6
                .Left            = 130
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
                .Top             = 6
                .Left            = 205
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
                .Top             = 6
                .Left            = 280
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
    * ConfigurarPageFrame - PageFrame com pagina unica (canonico REPORT)
    *   Canonico dos forms REPORT do projeto (98 dos 105 em forms\relatorios):
    *   mesmo sem filtro proprio, a Page1 existe para manter a mesma
    *   arquitetura/contrato (AlternarPagina, etc.) dos demais forms REPORT.
    *   Fica SEM conteudo - o SIGREMRE legado nao tem campo de filtro proprio.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        LOCAL loc_oPgf

        THIS.AddObject("pgf_4c_Paginas", "PageFrame")
        loc_oPgf = THIS.pgf_4c_Paginas

        *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
        loc_oPgf.PageCount = 1

        loc_oPgf.Top    = 80
        loc_oPgf.Left   = -1
        loc_oPgf.Width  = THIS.Width + 2
        loc_oPgf.Height = THIS.Height - 80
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
    * FormParaRelatorio - Copia para o BO os filtros recebidos do form
    *   CHAMADOR (ver CONTRATO no cabecalho do arquivo).
    *
    *   Diferente dos demais forms REPORT do projeto, este dialogo NAO le os
    *   filtros de controles proprios (Page1 fica sem conteudo - nao ha UI de
    *   filtro): o form CHAMADOR atribui os valores DIRETO as properties
    *   this_cEmpresa/this_cOperacao/this_dDataInicial/this_dDataFinal/
    *   this_nNumero/this_aArvore/this_nQtdArvore ANTES de THIS.Show(), e este
    *   metodo so transfere o que ja esta em THIS para THIS.this_oRelatorio -
    *   FUNIL UNICO dos tres botoes de geracao (Visualizar/Imprimir/
    *   DocExcel), por isso eh aqui que this_cMensagemErro eh ZERADA (mesmo
    *   raciocinio da regra #31/#32: sem o reset, mensagem de uma falha
    *   anterior volta a aparecer num acionamento seguinte que falhe por
    *   outro motivo sem preencher a propria mensagem).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_nI, loc_nQtd

        loc_nQtd = MAX(THIS.this_nQtdArvore, 1)

        WITH THIS.this_oRelatorio
            .this_cMensagemErro = ""
            .this_cEmpresa      = THIS.this_cEmpresa
            .this_cOperacao     = THIS.this_cOperacao
            .this_dDataInicial  = THIS.this_dDataInicial
            .this_dDataFinal    = THIS.this_dDataFinal
            .this_nNumero       = THIS.this_nNumero

            DIMENSION .this_aArvore[loc_nQtd, 2]
            IF THIS.this_nQtdArvore > 0
                FOR loc_nI = 1 TO THIS.this_nQtdArvore
                    .this_aArvore[loc_nI, 1] = THIS.this_aArvore[loc_nI, 1]
                    .this_aArvore[loc_nI, 2] = THIS.this_aArvore[loc_nI, 2]
                ENDFOR
            ELSE
                .this_aArvore[1, 1] = ""
                .this_aArvore[1, 2] = 0
            ENDIF
            .this_nQtdArvore = THIS.this_nQtdArvore
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Visualiza o relatorio em preview (legado: visualizacao)
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_oErro
        TRY
            THIS.FormParaRelatorio()
            IF !THIS.this_oRelatorio.Visualizar()
                IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Visualizar")
                ENDIF
            ELSE
                THIS.this_oRelatorio.RegistrarAuditoria("VISUALIZAR")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Imprime com dialogo de impressora (legado: impressao)
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        LOCAL loc_oErro
        TRY
            THIS.FormParaRelatorio()
            IF !THIS.this_oRelatorio.Imprimir()
                IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
                ENDIF
            ELSE
                THIS.this_oRelatorio.RegistrarAuditoria("IMPRIMIR")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnDocExcelClick - Imprime direto na impressora padrao, sem dialogo
    *   (legado: PROCEDURE documento - "Report Form SigReMre to PRINTER
    *   noconsole" SEM "Prompt", transcrito literalmente na sigremreBO.Documento)
    *--------------------------------------------------------------------------
    PROCEDURE BtnDocExcelClick()
        LOCAL loc_oErro
        TRY
            THIS.FormParaRelatorio()
            IF !THIS.this_oRelatorio.Documento()
                IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Documento")
                ENDIF
            ELSE
                THIS.this_oRelatorio.RegistrarAuditoria("DOCUMENTO")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSairClick - Encerra o dialogo (legado: Click do botao Sair -
    *   "ThisForm.FormParent.Enabled = .t." + "Thisform.Release"). A
    *   reabilitacao do form pai mora no Destroy() (FONTE UNICA), que roda
    *   tambem quando o dialogo e fechado por outro caminho (ESC/Alt+F4).
    *--------------------------------------------------------------------------
    PROCEDURE BtnSairClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnBuscarClick - Em form REPORT, "Buscar" eh GERAR a consulta na tela
    *   O SIGREMRE legado nao tem botao de busca (frmrelatorio, SECAO 1: so
    *   cntSombra + btnReport + Registry1). O nome eh contrato do pipeline, e
    *   o equivalente funcional eh o botao 1 do btnReport, que monta crImp e
    *   exibe o resultado em preview. FONTE UNICA de proposito: delega, nunca
    *   duplica o corpo - duas copias divergiriam no primeiro ajuste de filtro.
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - Em form REPORT equivale a Imprimir
    *   Nome CANONICO do pipeline, nao o do objeto legado: o SIGREMRE nao tem
    *   botao de gravar nenhum (nao ha registro a persistir - o dialogo so le
    *   SigMvCab/SigMvPec/SigCdOpe e monta o cursor crImp), e "materializar o
    *   relatorio" eh a impressao. Delega ao mesmo handler do botao 2.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Abandona a GERACAO em curso, sem apagar os filtros
    *
    *   Em CRUD o Cancelar abandona a edicao do registro. Aqui nao existe
    *   registro em edicao nem controle de filtro: os filtros chegam do form
    *   CHAMADOR direto nas properties (ver CONTRATO no cabecalho). Por isso
    *   este handler NAO chama LimparCampos():
    *     - nao ha UI nesta tela para redigitar empresa/operacao/datas/numero,
    *       entao apagar deixaria o dialogo inutil, sem saida alem de fechar
    *       e reabrir pelo chamador (mesmo raciocinio da regra #50 - nunca
    *       apagar o que o usuario nao tem como reescrever);
    *     - a arvore (this_aArvore) tambem vem pronta do chamador e nao seria
    *       reconstruivel aqui.
    *   O que ele descarta eh o residuo da tentativa anterior: a mensagem de
    *   erro no form E no BO (senao uma falha antiga reaparece num acionamento
    *   seguinte que falhe sem preencher a propria mensagem - mesmo motivo do
    *   reset feito em FormParaRelatorio) e o estado visual da pagina.
    *
    *   NAO fecha o form: quem fecha eh o botao 4 (Encerrar/ESC), que eh a
    *   UNICA saida deste dialogo (TitleBar = 0, ControlBox = .F.) - juntar as
    *   duas coisas tiraria do usuario a chance de tentar de novo.
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oErro
        TRY
            THIS.this_cMensagemErro = ""
            IF VARTYPE(THIS.this_oRelatorio) = "O"
                THIS.this_oRelatorio.this_cMensagemErro = ""
            ENDIF

            THIS.CarregarLista()
            THIS.AjustarBotoesPorModo()

            *-- Foco no primeiro botao de geracao (SetFocus so com o controle
            *-- habilitado E visivel: em controle desabilitado o SetFocus
            *-- estoura erro de runtime, e HabilitarCampos(.F.) deixa
            *-- exatamente esse estado)
            IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
                IF THIS.cmg_4c_Botoes.Buttons(1).Enabled AND ;
                   THIS.cmg_4c_Botoes.Buttons(1).Visible
                    THIS.cmg_4c_Botoes.Buttons(1).SetFocus()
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
    *   Buttons(4) e transcreve o Click do botao "sair" do legado. FONTE UNICA
    *   de proposito: duplicar o THIS.Release() faria as duas copias
    *   divergirem no primeiro passe de limpeza acrescentado a saida.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.BtnSairClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Chaveia os botoes de geracao do relatorio
    *
    *   Este dialogo nao tem campo de entrada proprio (ver FASE 5/8 no
    *   cabecalho), entao "campos" aqui sao os tres botoes que GERAM o
    *   relatorio - o unico estado desta tela que faz sentido chavear.
    *
    *   Form REPORT nao tem modo de edicao: o estado normal eh TUDO
    *   habilitado, e por isso o default do parametro AUSENTE eh .T., obtido
    *   com PCOUNT(), NUNCA so com VARTYPE. Em VFP9 parametro logico nao
    *   passado chega como .F. LOGICO, entao VARTYPE(par_lHabilitar) = "L" eh
    *   verdade tambem na chamada SEM argumento e o .F. do ausente venceria o
    *   default: HabilitarCampos() (a chamada que o harness faz) DESABILITARIA
    *   a tela inteira, sem erro e sem log.
    *
    *   Buttons(4) (Encerrar/ESC) fica FORA do chaveamento: ele eh a unica
    *   saida do dialogo (TitleBar = 0, ControlBox = .F.) e desabilita-lo
    *   trancaria o usuario na tela.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHab, loc_oErro
        TRY
            loc_lHab = .T.
            IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
                loc_lHab = par_lHabilitar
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
    * LimparCampos - Devolve o dialogo ao estado de RECEM-CRIADO
    *
    *   Os "campos" deste dialogo sao os filtros que o form CHAMADOR atribui
    *   as properties antes do Show() (ver CONTRATO no cabecalho) - esta tela
    *   nao tem TextBox nenhum. Limpar, portanto, eh zerar esses filtros, a
    *   arvore e a mensagem de erro, no FORM e no BO, de modo que a instancia
    *   possa ser REUSADA pelo chamador (que reatribui os filtros antes do
    *   Show() seguinte). Depois deste reset o relatorio nao tem o que gerar
    *   ate que o chamador alimente os filtros de novo - por isso
    *   BtnCancelarClick NAO o chama.
    *
    *   PROTECTED EXPLICITO: FormBase declara LimparCampos como PROTECTED e em
    *   VFP9 a subclasse NAO alarga escopo herdado - omitir o modificador nao
    *   tornaria o metodo publico, so esconderia que ele continua protegido.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oErro
        TRY
            THIS.this_cMensagemErro = ""
            THIS.this_cEmpresa      = ""
            THIS.this_cOperacao     = ""
            THIS.this_dDataInicial  = {}
            THIS.this_dDataFinal    = {}
            THIS.this_nNumero       = 0

            DIMENSION THIS.this_aArvore[1, 2]
            THIS.this_aArvore[1, 1] = ""
            THIS.this_aArvore[1, 2] = 0
            THIS.this_nQtdArvore    = 0

            IF VARTYPE(THIS.this_oRelatorio) = "O"
                WITH THIS.this_oRelatorio
                    .this_cMensagemErro = ""
                    .this_cEmpresa      = ""
                    .this_cOperacao     = ""
                    .this_dDataInicial  = {}
                    .this_dDataFinal    = {}
                    .this_nNumero       = 0

                    DIMENSION .this_aArvore[1, 2]
                    .this_aArvore[1, 1] = ""
                    .this_aArvore[1, 2] = 0
                    .this_nQtdArvore    = 0
                ENDWITH
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - Repinta a pagina do dialogo
    *   Este form nao tem grade de lista (o dump do SIGREMRE nao declara Grid
    *   nenhum - Height=130, so cabecalho + toolbar), entao nao ha cursor a
    *   recarregar: o equivalente eh repintar a pagina, que eh o que o
    *   pipeline espera depois de uma operacao generica. Devolve .T./.F. para
    *   o chamador saber se a pagina existia.
    *
    *   PUBLIC de proposito: TesteAutomatico.prg chama THIS.oForm.CarregarLista()
    *   de FORA da classe (regra #3) - PROTECTED falharia em runtime com
    *   "Property CARREGARLISTA is not found".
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
    *
    *   PUBLIC pelo mesmo motivo de CarregarLista (regra #3).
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
    *   VFP9 a subclasse NAO alarga escopo herdado (regra #51).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - BO -> tela. Contrapartida EXATA de FormParaRelatorio
    *
    *   Recoloca no form os filtros guardados no BO. Como este dialogo nao tem
    *   controle de filtro, o destino sao as properties this_cEmpresa/
    *   this_cOperacao/this_dDataInicial/this_dDataFinal/this_nNumero e o array
    *   this_aArvore/this_nQtdArvore - as mesmas que o chamador alimenta (ver
    *   CONTRATO no cabecalho). Serve para manter as duas pontas em sincronia
    *   quando o BO normaliza algum filtro (ex.: data vazia) e eh a volta
    *   exata do que FormParaRelatorio levou.
    *
    *   O array eh copiado elemento a elemento, com DIMENSION antes: atribuir
    *   array a array nao copia em VFP9, e DIMENSION com 0 nao existe - por
    *   isso o MAX(..., 1), igual ao que FormParaRelatorio faz na ida.
    *
    *   PROTECTED EXPLICITO pelo mesmo motivo de FormParaBO.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oBO, loc_nI, loc_nQtd, loc_oErro
        TRY
            loc_oBO = THIS.this_oRelatorio
            IF VARTYPE(loc_oBO) = "O"
                THIS.this_cEmpresa      = loc_oBO.this_cEmpresa
                THIS.this_cOperacao     = loc_oBO.this_cOperacao
                THIS.this_dDataInicial  = loc_oBO.this_dDataInicial
                THIS.this_dDataFinal    = loc_oBO.this_dDataFinal
                THIS.this_nNumero       = loc_oBO.this_nNumero

                loc_nQtd = MAX(loc_oBO.this_nQtdArvore, 1)
                DIMENSION THIS.this_aArvore[loc_nQtd, 2]
                IF loc_oBO.this_nQtdArvore > 0
                    FOR loc_nI = 1 TO loc_oBO.this_nQtdArvore
                        THIS.this_aArvore[loc_nI, 1] = loc_oBO.this_aArvore[loc_nI, 1]
                        THIS.this_aArvore[loc_nI, 2] = loc_oBO.this_aArvore[loc_nI, 2]
                    ENDFOR
                ELSE
                    THIS.this_aArvore[1, 1] = ""
                    THIS.this_aArvore[1, 2] = 0
                ENDIF
                THIS.this_nQtdArvore = loc_oBO.this_nQtdArvore

                THIS.this_cMensagemErro = loc_oBO.this_cMensagemErro
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera o BO e DEVOLVE o Enabled ao form chamador
    *
    *   Legado (SIGREMRE btnReport.Click, Case Sair):
    *       ThisForm.FormParent.Enabled = .t.
    *       Thisform.Release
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

ENDDEFINE
