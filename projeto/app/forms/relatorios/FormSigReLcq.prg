*==============================================================================
* FORMSIGRELCQ.PRG
* Parametros de Impressao - Movimentacao de Cheques (dialogo de relatorio)
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: SIGRELCQ.SCX (frmrelatorio)
*
* ATENCAO: frmrelatorio - NAO eh um cadastro CRUD. O PageFrame tem UMA pagina
* ("Filtros"), nao as Pages de Lista/Dados do frmcadastro.
*
* No legado este dialogo eh aberto pela tela de Lote de Cheques
* (SigChLcq / Formlch) passando o form pai (LPARAMETERS loForm1), de quem o
* SIGRELCQ herdava a DataSessionId para enxergar os cursores privados do
* chamador (TempChq / xPar). A nova arquitetura substitui essa dependencia
* implicita pelas properties de contexto abaixo, que o SigReLcqBO consulta
* por SQLEXEC (PILAR 3 - ver nota de arquitetura no cabecalho do BO).
*
* CONTRATO COM O FORM CHAMADOR (duas formas equivalentes):
*   loForm = CREATEOBJECT("FormSigReLcq", THISFORM, <SigChLcq.numlotes>, ;
*                         <SigChLcq.codigos>, <SigChLcq.numlotefps>)
*   -- ou --
*   loForm = CREATEOBJECT("FormSigReLcq")
*   loForm.this_nNumLotes   = <SigChLcq.numlotes>
*   loForm.this_cCodigos    = <SigChLcq.codigos>
*   loForm.this_nNumLoteFPs = <SigChLcq.numlotefps>
* TODOS os argumentos sao OPCIONAIS. Passar o form pai serve para ele ser
* desabilitado enquanto o dialogo esta aberto e REABILITADO no Destroy
* (legado: ThisForm.FormParent). O THIS.Show() do chamador fica FORA do TRY
* que cria o objeto (regra #29).
*
* Filtros do formulario (SIGRELCQ.cntMvt1 -> pgf_4c_Paginas.Page1.cnt_4c_Mvt1):
*   - cmbOrdem    -> cbo_4c_CmbOrdem    : "Vencimento" / "Empresa/Vencimento"
*   - Say1        -> lbl_4c_Label1      : rotulo "Ordem :"
*   - chkImprimir -> chk_4c_ChkImprimir : Imprimir CMC7
*   - chkEmissor  -> chk_4c_ChkEmissor  : Imprimir Destino/Emissor
*
* Botoes (btnReport -> cmg_4c_Botoes, CommandGroup de 4 botoes):
*   - Buttons(1) Visualiza -> visualizacao() -> REPORT FORM SigMvChq PREVIEW
*   - Buttons(2) Imprime   -> impressao()    -> ... TO PRINTER PROMPT
*   - Buttons(3) DocExcel  -> documento()    -> ... TO PRINTER (impressao
*                 SILENCIOSA - neste form o legado NAO gera planilha Excel)
*   - Buttons(4) sair      -> fecha o dialogo (Cancel = .T. -> ESC)
* Cada botao eh ligado por BINDEVENT ao handler Btn*Click correspondente, que
* chama FormParaRelatorio() e delega ao metodo equivalente do SigReLcqBO.
*
* CAMPOS E LOOKUPS - auditoria contra o dump do legado
*   O SCX tem QUATRO controles de entrada, todos ja criados (cmbOrdem, Say1,
*   chkImprimir, chkEmissor): nao ha campo restante a acrescentar. O dump NAO
*   tem lookup algum - zero fwBuscaExt / fwBuscaSel / fwBuscaInt / mAddColuna /
*   sigacess / fAcesso* - e os UNICOS metodos do SCX sao Destroy, documento,
*   impressao, Init, processamento e visualizacao, nenhum deles com Valid ou
*   KeyPress de campo. Nenhum controle referencia outra tabela, entao NAO ha
*   FormBuscaAuxiliar a ligar: criar um aqui inventaria tabela de lookup que o
*   legado nao tem (viola o PILAR 1) ou deixaria metodo vazio. Pelo mesmo
*   motivo nao existe cnt_4c_BotoesAcao com Confirmar/Cancelar - isso eh
*   superficie de frmcadastro (CRUD); em frmrelatorio quem age sao os quatro
*   botoes do btnReport acima. O que existe com nome de CRUD, no fim do
*   arquivo, sao METODOS adaptadores exigidos pelo pipeline (Fase 8), que
*   delegam para esses mesmos quatro botoes - nao ha BOTAO novo na tela.
*
* MEMBROS DO LEGADO DELIBERADAMENTE NAO MIGRADOS (nao sao esquecimento)
*   - REGISTRY1 (frmrelatorio.REGISTRY1, classe "registry", com Top/Left
*     sobrescritos pelo SCX): helper NAO-VISUAL de leitura do registro do
*     Windows, usado SO pelo bloco PDFCreator do framework, que esta INTEIRO
*     comentado (*!*) no proprio framework.vcx. Nenhum caminho vivo deste form
*     o alcanca.
*   - lacemail = .f. / lAcPdf = .t. (propriedades do frmrelatorio setadas no
*     Init legado): governam o dialogo SigPrPdf de e-mail/PDF, que este form
*     nunca abre - o 3o botao aqui imprime direto (ver Buttons(3)). As duas
*     flags que o framework de fato consulta no Click sao lAcImprimir/lAcExcel,
*     e o SCX do SIGRELCQ nao mexe em nenhuma delas.
*==============================================================================

DEFINE CLASS FormSigReLcq AS FormBase

    *-- Dimensoes e aparencia (EXATAS do original SIGRELCQ: Width=800, Height=200)
    *-- WindowType: o SCX declara 0 (modeless, default do baseclass). O canonico
    *-- do projeto eh 1 - com 0 o Show() retorna na hora, a ultima referencia do
    *-- chamador cai e o dialogo pisca e some, sem erro e sem log (medido no
    *-- VFP9). As propriedades que de fato trancam a tela (TitleBar = 0 /
    *-- ControlBox = .F.) seguem transcritas do framework frmrelatorio.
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
    *-- devolver o Enabled ao pai no Destroy - esta arquitetura NAO compartilha
    *-- DataSession com ele (PILAR 3).
    this_oFormPai       = .NULL.

    *-- Contexto do lote cujos cheques serao impressos, recebido do form
    *-- chamador. Os nomes espelham as properties equivalentes do SigReLcqBO
    *-- (this_nNumLotes / this_cCodigos / this_nNumLoteFPs), para o par
    *-- Form <-> BO nao divergir.
    this_nNumLotes      = 0    && SigChLcq.NumLotes   - lote corrente
    this_cCodigos       = ""   && SigChLcq.Codigos    - codigo da Operacao
    this_nNumLoteFPs    = 0    && SigChLcq.NumLoteFPs - lote de parcelas vinculado

    *--------------------------------------------------------------------------
    * Init - Recebe o form CHAMADOR e o contexto do lote, depois delega para
    *        FormBase.Init() (que chama THIS.InicializarForm()).
    *
    *   Legado (SIGRELCQ.Init): LPARAMETERS loForm1 + ThisForm.FormParent =
    *   Iif(Type(m.loForm1)==O, m.loForm1, .f.) + .poForm1 = m.loForm1.
    *   O legado guarda o pai por DOIS motivos: compartilhar a DataSession (que
    *   esta arquitetura substitui pela consulta propria do BO - PILAR 3) e
    *   devolver o Enabled ao pai no Destroy, que continua valendo e esta
    *   reproduzido aqui.
    *
    *   TODOS os parametros sao OPCIONAIS: CREATEOBJECT("FormSigReLcq") sem
    *   argumento continua valido (o harness de teste instancia assim) e a
    *   atribuicao direta das properties antes do Show() segue suportada.
    *   VFP9 nao reclama de argumento AUSENTE, mas o parametro chega como
    *   Logico (.F.) - por isso o teste eh VARTYPE, nunca EMPTY.
    *
    *   O DODEFAULT() eh obrigatorio: eh FormBase.Init() quem chama
    *   InicializarForm() e quem repoe SET DATE BRITISH / SET CENTURY ON na
    *   datasession privada deste form (DataSession = 2).
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_oFormPai, par_nNumLotes, par_cCodigos, par_nNumLoteFPs)
        IF VARTYPE(par_oFormPai) = "O"
            THIS.this_oFormPai = par_oFormPai
        ENDIF

        IF VARTYPE(par_nNumLotes) = "N" AND par_nNumLotes > 0
            THIS.this_nNumLotes = par_nNumLotes
        ENDIF

        IF VARTYPE(par_cCodigos) = "C"
            THIS.this_cCodigos = ALLTRIM(par_cCodigos)
        ENDIF

        IF VARTYPE(par_nNumLoteFPs) = "N" AND par_nNumLoteFPs > 0
            THIS.this_nNumLoteFPs = par_nNumLoteFPs
        ENDIF

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria a estrutura base do formulario de relatorio:
    *   BO de relatorio + faixa do cabecalho + PageFrame da pagina de filtros.
    *
    *   Nenhum RETURN dentro do TRY/CATCH (regra #1): o resultado viaja na flag
    *   loc_lSucesso e ha um unico RETURN, depois do ENDTRY.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso   = .F.
        loc_lContinuar = .T.

        TRY
            *-- LockScreen durante a montagem: o Init legado abre com
            *-- .LockScreen = .t. e fecha com .f. ao terminar. Ha um unico ponto
            *-- de destravamento (logo apos o IF) mais o do CATCH, para que a
            *-- falha na criacao do BO nao deixe a tela travada.
            THIS.LockScreen = .T.

            THIS.Caption = "Par" + CHR(226) + "metros de Impress" + CHR(227) + "o"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            IF TYPE("gc_4c_CaminhoReports") = "U"
                gc_4c_CaminhoReports = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar o BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("SigReLcqBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar SigReLcqBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            IF loc_lContinuar
                *-- Contexto do lote: o BO consulta SIGCHE / SigCdOpt por estas
                *-- tres properties, no lugar dos cursores privados que o legado
                *-- enxergava pela DataSession compartilhada com o chamador.
                THIS.this_oRelatorio.this_nNumLotes   = THIS.this_nNumLotes
                THIS.this_oRelatorio.this_cCodigos    = THIS.this_cCodigos
                THIS.this_oRelatorio.this_nNumLoteFPs = THIS.this_nNumLoteFPs

                *-- Form pai desabilitado enquanto este dialogo esta aberto.
                *-- No legado o dialogo eh NAO-modal e quem desabilitava o pai
                *-- era o chamador - o Destroy do SIGRELCQ so reabilita
                *-- (ThisForm.FormParent.Enabled = .t.). Aqui o par
                *-- desabilita/reabilita fica NO FILHO, padrao canonico do
                *-- projeto para dialogo com form pai, para o chamador nao poder
                *-- esquecer metade do par e travar a tela de origem.
                IF VARTYPE(THIS.this_oFormPai) = "O"
                    THIS.this_oFormPai.Enabled = .F.
                ENDIF

                *-- Faixa do cabecalho ANTES de qualquer outra superficie: os
                *-- controles que a sobrepoem (a barra de botoes do relatorio)
                *-- precisam ser criados DEPOIS dela para desenhar por cima.
                THIS.ConfigurarCabecalho()

                *-- Barra de botoes do relatorio (btnReport legado). Criada
                *-- DEPOIS do cabecalho porque ela o SOBREPOE: o grupo ocupa
                *-- Top -2..83 e a faixa cinza vai ate 80 - invertendo a ordem,
                *-- o cabecalho cobriria Visualizar/Imprimir/Encerrar.
                THIS.ConfigurarBotoes()

                *-- PageFrame com a pagina unica de filtros (canonico REPORT)
                THIS.ConfigurarPageFrame()

                *-- Controles de filtro do legado (cntMvt1) dentro da Page1,
                *-- em dois blocos: o container mais a linha de ORDEM
                *-- (rotulo + ComboBox, Top 19..38 do SCX) e, em seguida, a
                *-- linha das OPCOES DE IMPRESSAO (os dois CheckBox, Top 61).
                *-- A chamada vem na mesma sequencia em que o SCX registra os
                *-- controles, porque AddObject empilha o ultimo objeto por
                *-- cima e a ordem de criacao eh o que o VFP9 usa de base para
                *-- numerar o TabIndex.
                THIS.ConfigurarPaginaLista()
                THIS.ConfigurarPaginaDados()

                *-- Ordem de tabulacao do SCX - DEPOIS de todos os AddObject,
                *-- porque o VFP9 numera o TabIndex pela ordem de criacao
                THIS.AplicarOrdemTabulacao()

                *-- Click dos 4 botoes do relatorio. O BINDEVENT VALIDA o
                *-- delegate na hora do bind: cada um dos quatro handlers
                *-- referenciados abaixo existe e eh PUBLIC - sem isso o Init
                *-- estouraria aqui e a tela NAO abriria.
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")

                *-- Estado inicial dos filtros: os padroes do Init legado
                *-- (cmbOrdem.ListIndex = 1 e os dois CheckBox em 0) moram em
                *-- LimparCampos, que eh tambem o que o Cancelar reaplica -
                *-- FONTE UNICA, para os dois caminhos nao divergirem.
                THIS.LimparCampos()
                THIS.AjustarBotoesPorModo()

                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                *-- NAO forcar THIS.Visible = .T. aqui: InicializarForm roda
                *-- DENTRO do CREATEOBJECT, antes de qualquer Show(). Exibir o
                *-- form neste ponto torna WindowType READ-ONLY a partir dali
                *-- (medido no VFP9) e faz estourar "Property WINDOWTYPE is
                *-- read-only." no chamador que ajusta WindowType antes de
                *-- mostrar. Quem exibe este dialogo eh o Show() do chamador.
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
    * ConfigurarCabecalho - Container escuro superior com o titulo do dialogo
    *   Equivalente ao cntSombra do frmrelatorio legado (Top = 0, largura total
    *   do form para cobrir toda a faixa superior).
    *   Os dois Labels ficam sobrepostos (sombra preta atras, titulo branco na
    *   frente) e usam AutoSize = .F. com Width explicita - AutoSize eh no-op em
    *   Label criado por AddObject e caption longo invadiria a area dos botoes
    *   do relatorio (regra #23).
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

            *-- Sombra (deslocada 2px para dar profundidade ao texto branco)
            .AddObject("lbl_4c_Sombra", "Label")
            WITH .lbl_4c_Sombra
                .Top       = 22
                .Left      = 22
                .Width     = THIS.Width
                .Height    = 30
                .AutoSize  = .F.
                .Caption   = "Par" + CHR(226) + "metros de Impress" + CHR(227) + "o"
                .FontName  = "Tahoma"
                .FontSize  = 14
                .FontBold  = .T.
                .ForeColor = RGB(0, 0, 0)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            *-- Titulo branco (sobre a sombra preta, dentro do container OPACO
            *-- escuro - unico contexto em que ForeColor branco eh correto)
            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Top       = 20
                .Left      = 20
                .Width     = THIS.Width
                .Height    = 30
                .AutoSize  = .F.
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
    * ConfigurarPageFrame - PageFrame com a pagina unica de filtros
    *   Canonico dos forms REPORT do projeto: os controles de filtro do
    *   frmrelatorio ficam embrulhados em pgf_4c_Paginas.Page1, logo abaixo da
    *   faixa do cabecalho (Top = 85). NAO ha Page de Lista nem de Dados - o
    *   frmrelatorio nao eh CRUD.
    *
    *   Geometria: Form Height = 200 e cabecalho Height = 80, entao o PageFrame
    *   ocupa Height = 200 - 85 = 115. O Left = -1 com Width = Width + 2 esconde
    *   a borda lateral do controle, deixando a textura do fundo continua.
    *
    *   CONSEQUENCIA para os controles de filtro: os Top ABSOLUTOS do SCX legado
    *   sao relativos ao FORM; dentro da Page1 eles sao transcritos SUBTRAINDO o
    *   Top do PageFrame (cntMvt1.Top = 87 -> 87 - 85 = 2).
    *
    *   Cor e textura vao na PAGE, nunca no PageFrame: medido no VFP9, PageFrame
    *   nao tem ForeColor, BackColor nem BackStyle (regra #33). Page.Width e
    *   Page.Height sao READ-ONLY em runtime - quem as controla eh o PageFrame
    *   (regra #9.2).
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

        loc_oPgf.Page1.Caption   = "Filtros"
        loc_oPgf.Page1.FontName  = "Tahoma"
        loc_oPgf.Page1.FontSize  = 8
        loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
        loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
        loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)

        *-- AddObject cria o controle com Visible = .F.
        loc_oPgf.Visible    = .T.
        loc_oPgf.ActivePage = 1
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes - Barra de botoes do relatorio (btnReport do legado)
    *
    *   O frmrelatorio do framework.vcx entrega UM CommandGroup com 4 botoes
    *   (Visualiza / Imprime / DocExcel / sair) - NUNCA quatro CommandButton
    *   soltos. O SCX do SIGRELCQ sobrescreve a GEOMETRIA desse grupo, e os
    *   overrides do SCX PRECEDEM os defaults do framework:
    *
    *     btnReport : Top = -2, Left = 494, Width = 310, Height = 85
    *     Visualiza : Top = 5, Left = 5,   Width = 75, Height = 75
    *     Imprime   : Top = 5, Left = 80,  Width = 75, Height = 75
    *     DocExcel  : Top = 5, Left = 155, Width = 75, Height = 75
    *     sair      : Top = 5, Left = 230, Width = 75, Height = 75
    *
    *   Top = -2 eh o valor LITERAL do SCX (os botoes ficam em 3..78 na tela, ou
    *   seja nada eh recortado) - transcrito em vez do 0 de outros forms REPORT.
    *   O SCX tambem declara btnReport.AutoSize = .T.; nao o transcrevemos porque
    *   a geometria explicita acima JA EH o resultado desse auto-size
    *   (5 + 75 + 5 = 85 de altura; 230 + 75 + 5 = 310 de largura) e, em objeto
    *   criado por AddObject, AutoSize eh adiado ate o controle ficar visivel -
    *   declara-lo deixaria a geometria indeterminada durante a montagem.
    *   Buttons(4).Left + Width = 305 <= 310: nenhum botao transborda o grupo.
    *
    *   Caption/Picture NAO sao sobrescritos pelo SCX, entao valem os canonicos
    *   do framework; os BINDEVENT de Click sao feitos em InicializarForm.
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

            *-- HOTKEY \< nos tres primeiros botoes: o framework legado
            *-- declara btnReport.Command1.Caption = "\<Video",
            *-- Command2 = "\<Impressora" e Command3 = "\<Arquivos Email"
            *-- (docs/FRAMEWORK_class_codigo_fonte.txt) e o SCX do SIGRELCQ NAO
            *-- sobrescreve Caption algum - so Top/Left/Height/Width. Sem a BARRA
            *-- INVERTIDA o VFP9 desenha um "<" literal no botao E perde o
            *-- Alt+letra, isto eh, o unico caminho de TECLADO para o Click.
            *-- O texto segue o canonico do projeto (Visualizar/Imprimir, nao
            *-- Video/Impressora); o que entra aqui eh so o acelerador.
            *-- Buttons(4) fica SEM \<: o framework tambem o declara sem
            *-- (Command4.Caption = "Encerrar") e quem o aciona pelo teclado eh
            *-- o Cancel = .T. (ESC), transcrito logo abaixo.

            *-- Visualiza -> PROCEDURE visualizacao (Report Form ... Preview)
            WITH .Buttons(1)
                .Top             = 5
                .Left            = 5
                .Width           = 75
                .Height          = 75
                .Caption         = "\<Visualizar"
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

            *-- Imprime -> PROCEDURE impressao (To Printer Prompt NoConsole)
            WITH .Buttons(2)
                .Top             = 5
                .Left            = 80
                .Width           = 75
                .Height          = 75
                .Caption         = "\<Imprimir"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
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

            *-- DocExcel -> PROCEDURE documento. ATENCAO: neste form o legado
            *-- NAO gera planilha - "Report Form SigMvChq To Printer NoConsole",
            *-- isto eh, impressao SILENCIOSA (sem dialogo de impressora). Por
            *-- isso o handler chama Documento() do BO, e nao GerarExcel().
            *-- Caption/Picture seguem o canonico do framework (o SCX nao os
            *-- sobrescreve); so o COMPORTAMENTO eh o do legado.
            WITH .Buttons(3)
                .Top             = 5
                .Left            = 155
                .Width           = 75
                .Height          = 75
                .Caption         = "\<Arquivos Email"
                .WordWrap        = .T.
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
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

            *-- sair -> fecha o dialogo (Cancel = .T. faz o ESC acionar)
            WITH .Buttons(4)
                .Top             = 5
                .Left            = 230
                .Width           = 75
                .Height          = 75
                .Caption         = "Encerrar"
                .Cancel          = .T.
                .WordWrap        = .T.
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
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
    * ConfigurarPaginaLista - Controles de FILTRO na Page1 (cntMvt1 do legado)
    *
    *   Em form REPORT a Page1 nao hospeda grade de registros nenhuma: o
    *   frmrelatorio nao eh CRUD. O que o SIGRELCQ tem de superficie propria eh
    *   UM container (cntMvt1) com quatro controles - o ComboBox de ordem, o
    *   rotulo dele e os dois CheckBox de opcoes de impressao.
    *
    *   Em form REPORT a Page UNICA hospeda TODOS os filtros, e a montagem fica
    *   repartida em dois metodos - canonico dos relatorios do projeto (ver
    *   FormSigReAac). Aqui a divisao acompanha as DUAS LINHAS que o proprio
    *   SCX desenha dentro do cntMvt1:
    *     - linha de ORDEM (Top 19..38): o container, o rotulo e o ComboBox,
    *       montados POR ESTE metodo;
    *     - linha das OPCOES DE IMPRESSAO (Top 61): os dois CheckBox, no
    *       metodo irmao chamado logo a seguir.
    *   Os dois rodam na mesma ordem em que o SCX registra os controles, entao
    *   repartir nao muda nem o empilhamento nem a numeracao do TabIndex.
    *
    *   COMPENSACAO DO PAGEFRAME: o Top do container no SCX eh ABSOLUTO em
    *   relacao ao FORM (87) e aqui ele nasce dentro da Page1, que comeca em
    *   pgf_4c_Paginas.Top = 85 -> 87 - 85 = 2. Os FILHOS do container NAO
    *   levam compensacao alguma: Top/Left de filho sao relativos ao PAI, e o
    *   pai (o container) ja foi deslocado.
    *
    *   Geometria transcrita do dump (SIGRELCQ.cntMvt1 e filhos):
    *     cntMvt1     : Top=87->2  Left=202 Width=395 Height=85 BackStyle=0
    *     Say1        : Top=23     Left=25  Width=46  Height=15  "Ordem :"
    *     cmbOrdem    : Top=19     Left=73  Width=171 Height=24
    *     chkImprimir : Top=61     Left=25  Width=108 Height=15
    *     chkEmissor  : Top=61     Left=159 Width=173 Height=15
    *
    *   O LABEL eh criado ANTES dos demais controles de proposito: AddObject
    *   empilha o ultimo objeto por cima, entao criar rotulo depois do campo
    *   deixaria a caixa do rotulo bloqueando o clique no vizinho.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPg, loc_oCnt
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        *-- Container dos filtros (legado: cntMvt1 - transparente, o fundo vem
        *-- da textura da Page; BorderWidth/SpecialEffect zerados no SCX)
        loc_oPg.AddObject("cnt_4c_Mvt1", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Mvt1
        WITH loc_oCnt
            .Top           = 2
            .Left          = 202
            .Width         = 395
            .Height        = 85
            .BackStyle     = 0
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- Rotulo "Ordem :" (legado: Say1, classe say)
        *-- AutoSize = .F. com Width/Height EXPLICITOS: AutoSize eh no-op em
        *-- Label criado por AddObject enquanto invisivel, e os 46x15 do SCX JA
        *-- SAO o auto-size que o Form Designer calculou. Alignment fica em 0
        *-- (a classe say alinha a esquerda e nao declara Alignment no dump):
        *-- o texto termina em 25+46 = 71, dois pixels antes do ComboBox (73).
        *-- ZOrderSet = 2 do dump NAO eh transcrito - eh bookkeeping do Form
        *-- Designer e nao existe como propriedade em runtime.
        loc_oCnt.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oCnt.lbl_4c_Label1
            .Top       = 23
            .Left      = 25
            .Width     = 46
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Ordem :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- ComboBox de ordem de impressao (legado: cmbOrdem)
        *-- O Init legado monta a lista em RUNTIME, nao por RowSource:
        *--   .cmbOrdem.Clear + .AddItem("Vencimento")
        *--   + .AddItem("Empresa/Vencimento") + .ListIndex = 1
        *-- Transcrito literalmente, inclusive o RowSourceType = 1 do SCX (que
        *-- eh o unico tipo, alem de 0, que aceita AddItem).
        *-- .Value = "" ANTES dos itens fixa o tipo CARACTERE do controle - eh o
        *-- que o legado compara em processamento (cmbOrdem.Value = Vencimento).
        *-- Style NAO eh declarado no SCX, entao fica no default 0 (Dropdown
        *-- Combo, aceita digitacao) - nao inventamos Style = 2 aqui.
        *-- ComboBox NAO tem BackStyle (medido nas base classes): so BackColor.
        loc_oCnt.AddObject("cbo_4c_CmbOrdem", "ComboBox")
        WITH loc_oCnt.cbo_4c_CmbOrdem
            .Top           = 19
            .Left          = 73
            .Width         = 171
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(90, 90, 90)
            .RowSourceType = 1
            .Value         = ""
            .Visible       = .T.
            .Clear()
            .AddItem("Vencimento")
            .AddItem("Empresa/Vencimento")
            .ListIndex     = 1
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - Linha das OPCOES DE IMPRESSAO (2o bloco do cntMvt1)
    *
    *   Continuacao direta do metodo anterior: os dois CheckBox que o SCX poe
    *   na SEGUNDA linha do container de filtros (ambos em Top = 61), que no
    *   legado governam o conteudo impresso de cada cheque -
    *   "Imprimir CMC7 :" e "Imprimir Destino/Emissor : ".
    *
    *   O PAI eh o MESMO container montado no metodo anterior
    *   (pgf_4c_Paginas.Page1.cnt_4c_Mvt1), nao uma segunda Page: o
    *   frmrelatorio tem a Page unica de filtros, e os quatro controles do
    *   SIGRELCQ sao irmaos dentro do cntMvt1. Por isso aqui NAO ha AddObject
    *   de container nem de PageFrame: criar outro agrupamento duplicaria uma
    *   superficie que o legado nao tem.
    *
    *   NENHUMA compensacao de Top: os dois sao FILHOS do container, e Top/Left
    *   de filho sao relativos ao PAI - o container ja foi deslocado dos 87
    *   absolutos do SCX para os 2 relativos a Page (ver o metodo anterior).
    *
    *   Geometria e aparencia transcritas do dump (SIGRELCQ.cntMvt1.chkImprimir
    *   e .chkEmissor), que declaram as duas EXATAMENTE com as mesmas
    *   propriedades - so Left, Width e Caption diferem:
    *     chkImprimir : Top=61 Left=25  Width=108 Height=15
    *     chkEmissor  : Top=61 Left=159 Width=173 Height=15
    *     ambos       : FontBold=.T. FontName=Tahoma FontSize=8 Alignment=1
    *                   BackStyle=0 Value=0 ForeColor=90,90,90 RightToLeft=.F.
    *
    *   O TabIndex dos dois (2 e 3 no SCX) NAO eh atribuido aqui e sim no
    *   metodo proprio chamado depois de TODOS os AddObject: o VFP9 limita o
    *   valor pela contagem de irmaos existentes no instante da atribuicao,
    *   entao numerar antes do container estar completo trocaria os controles
    *   de lugar.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1

        *-- CheckBox "Imprimir CMC7 :" (legado: chkImprimir)
        *-- .Value = 0 NUMERICO (CheckBox nasce numerico e assume o tipo do que
        *-- for atribuido; o legado compara com "= 1"). Alignment = 1 eh do
        *-- dump e eh legitimo - poe a caixa de marcacao a DIREITA da legenda,
        *-- que eh o que faz a legenda terminar em " :". AutoSize = .F. com
        *-- Width/Height do SCX: em CheckBox criado por AddObject o AutoSize eh
        *-- no-op enquanto o controle esta invisivel, entao declarar .T. mentiria
        *-- sobre a geometria efetiva - e os 108x15 do dump JA SAO o auto-size
        *-- que o Form Designer calculou (regra #23).
        loc_oCnt.AddObject("chk_4c_ChkImprimir", "CheckBox")
        WITH loc_oCnt.chk_4c_ChkImprimir
            .Top         = 61
            .Left        = 25
            .Width       = 108
            .Height      = 15
            .AutoSize    = .F.
            .Alignment   = 1
            .Caption     = "Imprimir CMC7 :"
            .Value       = 0
            .FontName    = "Tahoma"
            .FontSize    = 8
            .FontBold    = .T.
            .ForeColor   = RGB(90, 90, 90)
            .BackStyle   = 0
            .RightToLeft = .F.
            .Visible     = .T.
        ENDWITH

        *-- CheckBox "Imprimir Destino/Emissor : " (legado: chkEmissor)
        *-- O espaco no fim do Caption eh do dump - transcrito literalmente.
        loc_oCnt.AddObject("chk_4c_ChkEmissor", "CheckBox")
        WITH loc_oCnt.chk_4c_ChkEmissor
            .Top         = 61
            .Left        = 159
            .Width       = 173
            .Height      = 15
            .AutoSize    = .F.
            .Alignment   = 1
            .Caption     = "Imprimir Destino/Emissor : "
            .Value       = 0
            .FontName    = "Tahoma"
            .FontSize    = 8
            .FontBold    = .T.
            .ForeColor   = RGB(90, 90, 90)
            .BackStyle   = 0
            .RightToLeft = .F.
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarOrdemTabulacao - Ordem de tabulacao transcrita do SCX
    *
    *   Chamado DEPOIS de todos os AddObject: com AddObject o VFP9 numera o
    *   TabIndex pela ordem de CRIACAO, que nao tem relacao com a do legado, e
    *   o TabIndex eh gravavel em runtime.
    *
    *   O clamp do TabIndex eh POR PAI, entao a ordem-alvo foi apurada simulando
    *   o load de cada container separadamente:
    *
    *   Nivel da FORM - o SCX declara cntMvt1.TabIndex = 1 e btnReport.TabIndex
    *   = 2, isto eh, os FILTROS vem antes da barra de botoes. No migrado o
    *   container de filtros mora DENTRO da Page1, entao quem carrega a posicao
    *   1 eh o proprio PageFrame.
    *
    *   Nivel do CONTAINER - literais do SCX: cmbOrdem = 1, chkImprimir = 2,
    *   chkEmissor = 3 e Say1 = 4. Aqui nenhum deles eh clampado: este metodo
    *   roda depois dos QUATRO AddObject, entao o teto do clamp ja eh 4 e cada
    *   controle recebe o literal do dump. Label nao tem TabStop, logo o numero
    *   do Say1 eh inerte: entra so para a sequencia dos focalizaveis
    *   (ComboBox -> CMC7 -> Destino/Emissor) sair identica a do legado.
    *
    *   Por isso repartir a montagem do container em dois metodos nao mexe em
    *   nada deste bloco: o que importa eh que TODOS os irmaos existam quando a
    *   numeracao comeca, e nao em qual metodo cada um foi criado.
    *
    *   Atribuicao em ordem ASCENDENTE - descendente TROCA controles de lugar.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarOrdemTabulacao()
        LOCAL loc_oCnt

        THIS.pgf_4c_Paginas.TabIndex = 1    && SCX: cntMvt1.TabIndex   = 1
        THIS.cmg_4c_Botoes.TabIndex  = 2    && SCX: btnReport.TabIndex = 2

        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
        loc_oCnt.cbo_4c_CmbOrdem.TabIndex    = 1    && SCX: cmbOrdem    = 1
        loc_oCnt.chk_4c_ChkImprimir.TabIndex = 2    && SCX: chkImprimir = 2
        loc_oCnt.chk_4c_ChkEmissor.TabIndex  = 3    && SCX: chkEmissor  = 3
        loc_oCnt.lbl_4c_Label1.TabIndex      = 4    && SCX: Say1        = 4
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Ativa a pagina do PageFrame
    *
    *   Form REPORT: pgf_4c_Paginas tem UMA pagina (Filtros), ao contrario dos
    *   forms CRUD que alternam entre Page1 (Lista) e Page2 (Dados). Qualquer
    *   indice fora de 1..PageCount volta para 1.
    *
    *   PUBLIC porque o harness de teste automatizado chama
    *   THIS.oForm.AlternarPagina() de FORA da classe - metodo PROTECTED
    *   passaria no PEMSTATUS e estouraria na chamada real.
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_nPagina
        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            loc_nPagina = IIF(VARTYPE(par_nPagina) = "N", par_nPagina, 1)
            IF !BETWEEN(loc_nPagina, 1, THIS.pgf_4c_Paginas.PageCount)
                loc_nPagina = 1
            ENDIF
            THIS.pgf_4c_Paginas.Visible    = .T.
            THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Transfere os filtros da Page1 para o BO
    *
    *   Espelha as leituras da PROCEDURE processamento do legado:
    *     If Thisform.cntMvt1.cmbOrdem.Value = Vencimento -> Set Order To vencs
    *     Else                                           -> Set Order To vencs_emps
    *     m.Imprime  = Iif(cntMvt1.chkImprimir.value = 1,.t.,.f.)
    *     m.Imprime2 = Iif(cntMvt1.chkEmissor.value  = 1,.t.,.f.)
    *
    *   A decisao de ORDEM do legado eh BINARIA e le o .Value (o TEXTO): so
    *   "Vencimento" vai para o indice de vencimento, TODO o resto cai no ELSE.
    *   Transcrita aqui com a MESMA expressao do legado (regra #17), em vez de
    *   deduzida do ListIndex.
    *
    *   O ComboBox eh Style = 0 (o SCX nao declara Style e o default do VFP9 eh
    *   Dropdown Combo), entao o usuario PODE digitar texto fora da lista. Medido
    *   no VFP9 em 2026-12-14 com RowSourceType = 1 + AddItem e SET EXACT ON,
    *   que eh a configuracao exata deste controle - o VFP SINCRONIZA o
    *   ListIndex com o .Value, inclusive com espaco sobrando no fim:
    *
    *     .Value             ListIndex   legado (=)   este metodo (ALLTRIM ==)
    *     "Vencimento"           1          .T.                .T.
    *     "Vencimento "          1          .T.                .T.
    *     "vencimento"           0          .F.                .F.
    *     "Venc"                 0          .F.                .F.
    *     ""                     0          .F.                .F.
    *
    *   Ou seja: ler o ListIndex daria HOJE o mesmo resultado em todos os casos
    *   - nao ha defeito corrigido aqui, e nao ha regressao. O motivo de ler o
    *   .Value eh nao depender dessa sincronizacao implicita: ela eh que torna
    *   os dois criterios equivalentes, e quem mexesse em Style, RowSourceType
    *   ou trocasse AddItem por RowSource a perderia em silencio. A expressao do
    *   legado continua valendo sozinha.
    *
    *   O resultado eh colapsado nas DUAS strings canonicas antes de ir ao BO:
    *   a regra binaria fica num lugar so (aqui, como no legado) e o BO nunca
    *   recebe texto fora da lista.
    *
    *   VARTYPE antes de ALLTRIM: o .Value nasce CARACTERE (".Value = """ no
    *   ConfigurarPaginaLista) e a digitacao o mantem assim (medido: VARTYPE
    *   segue "C"), mas ALLTRIM sobre valor nao-caractere estouraria erro 11 em
    *   runtime - o guard custa nada. A comparacao eh case-sensitive, como o
    *   "=" do legado (medido: "vencimento" recusado pelos dois).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oCnt, loc_cOrdem, loc_uValor
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1

        loc_uValor = loc_oCnt.cbo_4c_CmbOrdem.Value
        loc_cOrdem = "Empresa/Vencimento"
        IF VARTYPE(loc_uValor) = "C"
            IF ALLTRIM(loc_uValor) == "Vencimento"
                loc_cOrdem = "Vencimento"
            ENDIF
        ENDIF

        WITH THIS.this_oRelatorio
            *-- Zerar a mensagem ANTES de cada acao: o BO so a PREENCHE,
            *-- nunca a limpa, entao sem este reset a mensagem de uma falha
            *-- anterior seria reexibida num acionamento seguinte que falhe
            *-- por outro motivo sem preencher a propria - o usuario leria um
            *-- diagnostico sem relacao com o que acabou de fazer.
            .this_cMensagemErro = ""

            .this_cOrdem = loc_cOrdem

            *-- CheckBox.Value eh NUMERICO (0/1) e as properties do BO sao
            *-- LOGICAS: comparar explicitamente. Atribuir o numero direto
            *-- transformaria a property em numerica e o proximo AND dentro do
            *-- BO estouraria "Data type mismatch".
            .this_lImprimirCmc7           = (loc_oCnt.chk_4c_ChkImprimir.Value = 1)
            .this_lImprimirDestinoEmissor = (loc_oCnt.chk_4c_ChkEmissor.Value = 1)

            *-- Contexto do lote: nao vem de controle da tela e sim do form
            *-- CHAMADOR. Reenviado a cada acao porque as properties do form
            *-- sao publicas por contrato e o chamador pode te-las alterado
            *-- depois do CREATEOBJECT.
            .this_nNumLotes   = THIS.this_nNumLotes
            .this_cCodigos    = THIS.this_cCodigos
            .this_nNumLoteFPs = THIS.this_nNumLoteFPs
        ENDWITH
    ENDPROC

    *==========================================================================
    * HANDLERS DOS BOTOES DO RELATORIO (PUBLIC - contrato BINDEVENT)
    *   Os quatro BINDEVENT sao feitos em InicializarForm. Em VFP9 o BINDEVENT
    *   VALIDA o delegate na hora do bind: sem estes metodos o Init estouraria
    *   "Property BTNVISUALIZARCLICK is not found" e a tela NAO ABRIRIA.
    *
    *   O guard IF !EMPTY(ObterMensagemErro()) existe porque o proprio BO ja
    *   avisa o usuario em varios caminhos (cursor sem registro, FRX ausente);
    *   sem ele apareceria um SEGUNDO dialogo com o corpo VAZIO.
    *==========================================================================

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Legado: PROCEDURE visualizacao
    *   (Report Form SigMvChq Preview)
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_oErro
        TRY
            THIS.FormParaRelatorio()
            IF !THIS.this_oRelatorio.Visualizar()
                IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Visualizar")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Visualizar")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Legado: PROCEDURE impressao
    *   (Report Form SigMvChq To Printer Prompt NoConsole)
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        LOCAL loc_oErro
        TRY
            THIS.FormParaRelatorio()
            IF !THIS.this_oRelatorio.Imprimir()
                IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Imprimir")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnExcelClick - 3o botao do btnReport (DocExcel no framework generico).
    *   No SIGRELCQ o legado liga esse botao a PROCEDURE documento, que faz
    *   "Report Form SigMvChq To Printer NoConsole" - impressao SILENCIOSA, sem
    *   dialogo de impressora. Por isso chama Documento() do BO, e NAO
    *   GerarExcel(): transcricao literal do legado.
    *--------------------------------------------------------------------------
    PROCEDURE BtnExcelClick()
        LOCAL loc_oErro
        TRY
            THIS.FormParaRelatorio()
            IF !THIS.this_oRelatorio.Documento()
                IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Documento")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Gerar Documento")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Encerra o dialogo (Buttons(4).Cancel = .T. -> ESC)
    *   A liberacao do BO e a devolucao do Enabled ao form chamador moram no
    *   Destroy, que roda em QUALQUER caminho de fechamento (botao, ESC ou
    *   Release externo) - duplicar aqui deixaria os dois pontos divergindo.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * CONTRATO DE METODOS DO PIPELINE (FASE 8)
    *   O pipeline de migracao cobra de TODO form, qualquer que seja o tipo, o
    *   mesmo conjunto de nomes canonicos do frmcadastro. Em form REPORT eles
    *   nao tem registro a editar nem grade a listar, entao cada um eh mapeado
    *   no equivalente que ESTA tela de fato tem - sem inventar superficie que
    *   o legado nao possui (PILAR 1) e sem metodo vazio:
    *
    *     BtnBuscarClick       -> Visualizar (preview em tela)
    *     BtnSalvarClick       -> Imprimir (materializar o relatorio)
    *     BtnCancelarClick     -> devolver os FILTROS ao padrao do legado
    *     HabilitarCampos      -> chavear os filtros e os botoes de geracao
    *     LimparCampos         -> reset dos filtros (ListIndex = 1, CheckBox 0)
    *     CarregarLista        -> repintar a pagina de filtros (nao ha grade)
    *     AjustarBotoesPorModo -> estado dos 4 botoes do btnReport
    *     FormParaBO/BOParaForm-> ida e volta dos FILTROS entre tela e BO
    *
    *   Padrao canonico dos forms de relatorio do projeto (FormSigReAac,
    *   FormSigReCtc, Formsigrecrf). Nenhum deles acrescenta comportamento que
    *   o usuario ja nao alcance pelos 4 botoes do btnReport: todos DELEGAM
    *   para o funil unico de cada acao, para as duas copias nao divergirem no
    *   primeiro filtro novo.
    *==========================================================================

    *--------------------------------------------------------------------------
    * BtnBuscarClick - Em form REPORT equivale a Visualizar (preview em tela)
    *   Delega para o funil unico, que ja chama FormParaRelatorio e trata a
    *   mensagem de erro do BO.
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - Em form REPORT equivale a Imprimir
    *   Nome CANONICO do pipeline, nao o de um objeto do legado: o SIGRELCQ nao
    *   tem botao de gravar nenhum (nao ha registro a persistir - o dump nao tem
    *   Insert/Update/Delete em tabela alguma), e "materializar o relatorio" eh
    *   a impressao. Delega ao mesmo handler do Buttons(2).
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Em form REPORT equivale a descartar os filtros
    *   Em CRUD o Cancelar abandona a edicao do registro; aqui a "edicao" sao
    *   os tres filtros (Ordem mais os dois CheckBox), entao o equivalente eh
    *   devolve-los ao padrao do legado e por o foco de volta no primeiro campo.
    *
    *   NAO fecha o form: quem fecha eh o Buttons(4) (Encerrar/ESC), que eh a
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
    * LimparCampos - Restaura os filtros para os valores padrao do legado
    *
    *   Padroes TRANSCRITOS do legado, nao escolhidos aqui: o Init do SIGRELCQ
    *   fecha com ".cntMvt1.cmbOrdem.ListIndex = 1" (isto eh "Vencimento", o
    *   primeiro item) e o SCX declara os dois CheckBox com Value = 0.
    *
    *   FONTE UNICA dos defaults: o InicializarForm chama este metodo depois de
    *   montar os controles, entao o estado inicial da tela e o do Cancelar saem
    *   sempre do MESMO lugar - repetir os valores nos dois pontos faria as
    *   copias divergirem no primeiro ajuste.
    *
    *   PROTECTED EXPLICITO: FormBase declara LimparCampos como PROTECTED e em
    *   VFP9 a subclasse NAO alarga escopo herdado (regra #51) - omitir o
    *   modificador nao tornaria o metodo publico, so esconderia que ele
    *   continua protegido. Nenhum chamador de fora o usa: quem o aciona sao o
    *   InicializarForm e o BtnCancelarClick, ambos de dentro da classe.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oCnt, loc_oErro
        TRY
            IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
                loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
                IF VARTYPE(loc_oCnt) = "O"
                    loc_oCnt.cbo_4c_CmbOrdem.ListIndex = 1
                    loc_oCnt.chk_4c_ChkImprimir.Value  = 0
                    loc_oCnt.chk_4c_ChkEmissor.Value   = 0
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Habilita/desabilita os filtros e os botoes de geracao
    *
    *   Form REPORT nao tem modo de edicao: o estado normal eh TUDO habilitado,
    *   e por isso o default do parametro AUSENTE eh .T. - obtido com PCOUNT(),
    *   NUNCA so com VARTYPE. Em VFP9 parametro logico nao passado chega como
    *   .F. LOGICO, entao VARTYPE(par_lHabilitar) = "L" eh verdade tambem na
    *   chamada SEM argumento e o .F. do ausente venceria o default: a chamada
    *   HabilitarCampos() DESABILITARIA a tela inteira, sem erro e sem log.
    *
    *   Enabled, e nao ReadOnly: ComboBox e CheckBox tem as duas propriedades,
    *   mas ReadOnly em CheckBox deixa a caixa com aparencia de ativa e sem
    *   responder ao clique - o usuario clica e nada acontece.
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
    *   Form REPORT nao tem grade de lista - o dump do SIGRELCQ nao declara
    *   Grid algum e o BO nao alimenta cursor de listagem -, entao nao ha
    *   cursor a recarregar: o equivalente eh repintar os controles de filtro,
    *   que eh o que o pipeline espera depois de uma operacao generica.
    *
    *   O Refresh vai na PAGE e no PageFrame: Refresh de PageFrame so atualiza
    *   a pagina ATIVA, e repintar a pagina diretamente nao depende de qual
    *   esteja ativa no momento.
    *
    *   Devolve .T./.F. para o chamador saber se a pagina de filtros existia.
    *   PUBLIC porque o harness de teste automatizado chama
    *   THIS.oForm.CarregarLista() de FORA da classe (regra #3).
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
    *   Os tres botoes que GERAM o relatorio (Visualizar/Imprimir/Documento)
    *   dependem do BO: sem ele os handlers nao teriam a quem delegar. Como o
    *   BO eh criado no InicializarForm e so eh zerado no Destroy, na pratica
    *   os tres ficam sempre habilitados - igual ao legado, que nao chaveia
    *   botao nenhum (PILAR 1).
    *   Buttons(4) (Encerrar/ESC) sempre habilitado: unica saida do dialogo.
    *
    *   PUBLIC porque o harness de teste automatizado chama
    *   THIS.oForm.AjustarBotoesPorModo() de FORA da classe (regra #3).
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
    *   FONTE UNICA: delega para FormParaRelatorio(), que eh o funil usado pelos
    *   tres botoes de geracao. Repetir as atribuicoes aqui faria as duas copias
    *   divergirem no primeiro filtro novo.
    *
    *   PROTECTED EXPLICITO: FormBase declara FormParaBO como PROTECTED e em
    *   VFP9 a subclasse NAO alarga escopo herdado (regra #51) - omitir o
    *   modificador nao tornaria o metodo publico, so esconderia que ele
    *   continua protegido.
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
    *   atribuir .Value as cegas deixaria o combo em BRANCO se o texto do BO nao
    *   casasse item nenhum, sem erro e sem log. Nao achando, cai no item 1
    *   ("Vencimento"), que eh o default do Init legado (ListIndex = 1).
    *
    *   CheckBox.Value eh NUMERICO (0/1) e as duas properties do BO sao LOGICAS:
    *   a conversao vai EXPLICITA nos dois sentidos, nunca por atribuicao direta
    *   - CheckBox assume o tipo do que for atribuido, e o "= 1" seguinte do
    *   FormParaRelatorio passaria a comparar Logico com Numerico.
    *
    *   O contexto do LOTE tambem volta: quem recebeu o valor efetivo foi o BO
    *   (InicializarForm e FormParaRelatorio o reenviam), entao devolve-lo as
    *   properties do form mantem as duas pontas em sincronia. So sobrescreve
    *   quando o BO tem valor util, para a volta nunca ZERAR o que o form
    *   chamador acabou de preencher.
    *
    *   PROTECTED EXPLICITO pelo mesmo motivo de FormParaBO.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oBO, loc_oCnt, loc_cOrdem, loc_nI, loc_nIndice, loc_oErro
        TRY
            loc_oBO = THIS.this_oRelatorio
            IF VARTYPE(loc_oBO) = "O" AND VARTYPE(THIS.pgf_4c_Paginas) = "O"
                *-- Contexto do lote: nao tem controle na tela, vem do chamador
                IF loc_oBO.this_nNumLotes > 0
                    THIS.this_nNumLotes = loc_oBO.this_nNumLotes
                ENDIF
                IF !EMPTY(loc_oBO.this_cCodigos)
                    THIS.this_cCodigos = ALLTRIM(loc_oBO.this_cCodigos)
                ENDIF
                IF loc_oBO.this_nNumLoteFPs > 0
                    THIS.this_nNumLoteFPs = loc_oBO.this_nNumLoteFPs
                ENDIF

                loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
                IF VARTYPE(loc_oCnt) = "O"
                    loc_cOrdem  = UPPER(ALLTRIM(loc_oBO.this_cOrdem))
                    loc_nIndice = 0
                    FOR loc_nI = 1 TO loc_oCnt.cbo_4c_CmbOrdem.ListCount
                        IF UPPER(ALLTRIM(loc_oCnt.cbo_4c_CmbOrdem.List(loc_nI))) == loc_cOrdem
                            loc_nIndice = loc_nI
                            EXIT
                        ENDIF
                    ENDFOR
                    loc_oCnt.cbo_4c_CmbOrdem.ListIndex = IIF(loc_nIndice > 0, loc_nIndice, 1)

                    loc_oCnt.chk_4c_ChkImprimir.Value = IIF(loc_oBO.this_lImprimirCmc7, 1, 0)
                    loc_oCnt.chk_4c_ChkEmissor.Value  = IIF(loc_oBO.this_lImprimirDestinoEmissor, 1, 0)
                ENDIF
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
    *   Legado (SIGRELCQ.Destroy):
    *       If Type(ThisForm.FormParent) = O
    *           ThisForm.FormParent.Enabled = .t.
    *       Endif
    *
    *   Sem este passe o form chamador fica DESABILITADO para sempre depois de
    *   fechar o dialogo - nao estoura, nao entra em log e so se ve usando.
    *   A referencia ao pai eh zerada DEPOIS de reabilitar, nunca antes.
    *
    *   O BO eh Custom (RelatorioBase): libera-se atribuindo .NULL., NUNCA com
    *   .Release(), que so existe em Form.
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
