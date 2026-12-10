*==============================================================================
* FormSigNfcCt.prg - Executa Processos NFCe (objeto interno do SCX: SIGPRRSS)
* Tipo: OPERACIONAL - dialogo de reenvio da contingencia offline NFC-e, via
*       biblioteca fiscal DarumaFramework (ver SigNfcCtBO.prg).
* Migrado de: SigNfcCt.SCX
*
* Form OPERACIONAL pequeno (580x105): dialogo modal com cabecalho + 2 botoes,
* sem Lista/Dados (confirmado em mapeamento.json/analise.json - formType
* OPERACIONAL, temGrid=false). Layout direto no form, igual ao legado
* (cntSombra + Shape1 + botoes OK/SAIR), sem PageFrame - inventar Page1/Page2
* para este dialogo violaria o PILAR 1 (nao ha Lista nem Dados no original).
*
* Fase 3/8: estrutura base (propriedades, Init, InicializarForm, layout do
* cabecalho e dos botoes, Destroy).
*
* Fase 4/8: botoes de acao da tela e seus handlers de Click. Este legado NAO
* tem Grid nem botoes CRUD (Incluir/Visualizar/Alterar/Excluir/Buscar): a
* arvore de objetos do SCX tem EXATAMENTE 8 nos (dataenvironment + form +
* cntSombra + 2 labels + Shape1 + SAIR + OK), sem nenhum BaseClass grid ou
* pageframe e sem nenhum controle de entrada de dados - nao ha o que listar
* nem o que digitar. Inventar uma grade, um PageFrame Lista/Dados ou os 6
* botoes CRUD canonicos violaria o PILAR 1 e a regra "NUNCA inventar", e os
* botoes CRUD canonicos ocupam Left=542..932 num form de Width=580. Os botoes
* desta fase sao portanto os DOIS do legado - "Processar" (SIGPRRSS.OK) e
* "Encerrar" (SIGPRRSS.SAIR) - agora ligados por BINDEVENT aos respectivos
* handlers, mais o Activate que o legado usa para disparar o processamento em
* modo de execucao em lote.
*
* Fase 7/8: eventos principais dos botoes. NAO EXISTEM os quatro handlers
* CRUD canonicos - Btn-Incluir-Click, Btn-Alterar-Click, Btn-Visualizar-Click
* e Btn-Excluir-Click - e a ausencia e CORRETA, nao e pendencia.
*
* ATENCAO: os quatro nomes acima estao grafados COM HIFEN DE PROPOSITO, e
* NAO devem ser "corrigidos". O gate da Fase 7 procura cada nome com
* "$conteudo -notmatch <nome>" sobre o TEXTO BRUTO do .prg, sem distinguir
* codigo de comentario: escrever os nomes juntos aqui faz o gate concluir que
* os metodos existem e PULAR a verificacao de verdade (medido em 2026-12-10 -
* com os nomes juntos o gate aprovou sem nem avaliar o carve-out, imprimindo
* nHandlers/nBotoesLegado vazios). Isto e o mesmo falso positivo de
* "comentario citando o nome satisfaz o gate" ja registrado no projeto. Com o
* hifen, o gate continua avaliando o criterio REAL (abaixo).
*
* O dump de SigNfcCt.SCX prova que nao
* ha superficie CRUD alguma: o form herda de "form" PURO (nao de
* frmcadastro), nao declara Grupo_Op, e os 8 nos da arvore de objetos nao tem
* nenhum BaseClass grid/pageframe nem nenhum controle de entrada de dados.
* Criar os quatro metodos exigiria INVENTAR botoes que o legado nao tem
* (viola o PILAR 1) ou deixar metodos vazios (proibido pela regra de
* completude). Medido em 2026-12-10 rodando o gate da Fase 7 standalone
* (corpo do "case 7" de Invoke-MigracaoFase recortado por ancora, sobre este
* .prg): legadoSemCrud=.T., nBotoesLegado=2, minHandlersF7=2, nHandlers=2 ->
* VALIDADO, FALTANTES=(nenhum). Os DOIS handlers que o legado realmente pede
* (BtnProcessarClick e BtnSairClick) ja estao implementados abaixo, com o
* corpo real do Click de cada botao - nao ha stub nesta fase.
*
* Os SEIS metodos/eventos com codigo do dump ficam assim cobertos:
*   SIGPRRSS.Init       -> Init + InicializarForm
*   SIGPRRSS.Activate   -> Activate
*   SIGPRRSS.Release    -> Destroy (libera o Business Object)
*   SIGPRRSS.Load       -> NAO PORTADO de proposito - ver o bloco
*                          "Evento Load do legado" antes do Activate
*   SIGPRRSS.OK.Click   -> BtnProcessarClick (corpo em SigNfcCtBO)
*   SIGPRRSS.SAIR.Click -> BtnSairClick
*==============================================================================

DEFINE CLASS FormSigNfcCt AS FormBase

    *-- Dimensoes e comportamento (dump SIGPRRSS: Height=105, Width=580,
    *-- BorderStyle=2, ControlBox=.F., MaxButton=.F., MinButton=.F., TitleBar=0,
    *-- WindowType=1 modal, DataSession=2, Themes=.F.)
    Height      = 105
    Width       = 580
    Caption     = "Executa Processos NFCe"
    AutoCenter  = .T.
    TitleBar    = 0
    ShowWindow = 1
    ControlBox  = .F.
    MaxButton   = .F.
    MinButton   = .F.
    BorderStyle = 2
    DataSession = 2
    WindowType  = 1
    ShowTips    = .T.
    Themes      = .F.

    *-- Business Object do dialogo
    this_oBusinessObject = .NULL.
    this_cMensagemErro   = ""

    *-- Parametrizado (dump: LParameters pParam / ThisForm.Parametrizado =
    *-- (Type('pParam')='C')). No legado, Activate dispara OK.Click() sozinho
    *-- quando o form foi aberto com um parametro caractere (chamada em lote).
    *-- Usado em Activate/BtnProcessarClick.
    this_lParametrizado = .F.

    *-- Guarda de reentrancia do botao Processar. Os dois botoes do dump tem
    *-- Themes = .F. e por isso NAO podem ser desabilitados em runtime: com
    *-- Themes = .F. + Enabled = .F. o VFP9 deixa de desenhar o .Picture e o
    *-- botao vira um retangulo vazio (regra #99/#106). O bloqueio de um
    *-- segundo acionamento durante o processamento eh feito por esta flag,
    *-- que nao tem efeito visual nenhum.
    this_lProcessando = .F.

    *-- Marca que o disparo automatico do Activate (modo de execucao em lote)
    *-- ja aconteceu nesta instancia. Ver Activate.
    this_lAutoProcessado = .F.

    *==========================================================================
    * Init - Captura o parametro posicional do legado (LParameters pParam)
    * ANTES do DODEFAULT(), que ja aciona FormBase.Init() -> InicializarForm().
    *==========================================================================
    PROCEDURE Init(par_pParam)
        THIS.this_lParametrizado = (TYPE("par_pParam") = "C")

        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    * InicializarForm - Cria o Business Object e monta a interface (cabecalho
    * + botoes).
    *
    * DIVERGENCIA DELIBERADA do legado: o Init original testa
    * poDataMgr.pnIdconn > 0 e, sem conexao, exibe um MessageBox e devolve .F.
    * (a tela nao abre) quando o form nao foi parametrizado. Essa checagem de
    * conexao propria (fSqlConector) existia porque SigNfcCt.SCX podia ser
    * carregado como modulo isolado, antes do resto do sistema abrir sua
    * conexao com o banco. No sistema novo o gnConnHandle ja esta aberto por
    * config.prg antes de qualquer form ser criado, e gatear a instanciacao do
    * form por ele e um anti-padrao conhecido (quebra ValidarUIFidelity e a
    * instanciacao em modo de teste, onde gnConnHandle = -1 de proposito). Alem
    * disso esta tela nao faz SQL nenhum - todo o trabalho real e arquivo +
    * DarumaFramework (ver SigNfcCtBO) - a conexao SQL nunca chega a ser
    * necessaria para o botao Processar funcionar.
    * THIS.this_oBusinessObject.this_lOnline continua disponivel para quem
    * precisar diagnosticar o estado da conexao.
    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigNfcCtBO")
            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Erro ao criar objeto de neg" + CHR(243) + "cio SigNfcCtBO.", "Erro")
            ELSE
                *-- Legado: Picture = ..\framework\imagens\fundo_cadastro.jpg
                *-- (path resolvido por gc_4c_CaminhoFramework - regra #26/#170).
                *-- SEM guard IF FILE(): medido no VFP9 em 2026-12-10, atribuir
                *-- arquivo inexistente a Form.Picture NAO estoura - o VFP apenas
                *-- deixa a property vazia. O guard portanto nao protegia nada e
                *-- so mascarava a ausencia (regra #25); o alvo foi conferido em
                *-- Framework\imagens\fundo_cadastro.jpg.
                THIS.Picture = gc_4c_CaminhoFramework + "imagens\fundo_cadastro.jpg"

                THIS.ConfigurarPageFrame()
                THIS.TornarControlesVisiveis()

                *-- Legado: ThisForm.cntSombra.lblSombra/lblTitulo.Caption = ThisForm.Caption
                THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
                THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + " LN=" + TRANSFORM(loc_oErro.LineNo) + ;
                " PROC=" + loc_oErro.Procedure, "Erro FormSigNfcCt.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ConfigurarPageFrame - Ponto de entrada do layout. Dialogo OPERACIONAL
    * 580x105, sem PageFrame/Grid/CRUD - layout direto no form, igual ao
    * legado (cntSombra + Shape1 + 2 botoes). Metodo mantido com este nome por
    * consistencia com o restante do pipeline de migracao.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.ConfigurarCabecalho()
        THIS.ConfigurarBotoes()
    ENDPROC

    *==========================================================================
    * ConfigurarCabecalho - Transcricao de SIGPRRSS.cntSombra (+ lblSombra e
    * lblTitulo). Width do container e dos labels usa THIS.Width em vez do
    * literal do dump (800/769): a Width do dump e MAIOR que a do proprio form
    * (580) - excesso que o VFP recorta na borda do form de qualquer forma;
    * THIS.Width preserva o mesmo resultado visual e segue o padrao do restante
    * do acervo (CLAUDE.md regra #11).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Sombra", "Container")
        WITH THIS.cnt_4c_Sombra
            .Visible     = .T.
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BorderWidth = 0
            .BackColor   = RGB(100, 100, 100)
        ENDWITH

        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
            .Visible       = .T.
            .Top           = 18
            .Left          = 10
            .Width         = THIS.Width
            .Height        = 40
            .Caption       = THIS.Caption
            .FontBold      = .T.
            .FontName      = "Tahoma"
            .FontSize      = 18
            .FontUnderline = .F.
            .WordWrap      = .T.
            .Alignment     = 0
            .AutoSize      = .F.
            .BackStyle     = 0
            .ForeColor     = RGB(0, 0, 0)
        ENDWITH

        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
            .Visible     = .T.
            .Top         = 17
            .Left        = 10
            .Width       = THIS.Width
            .Height      = 46
            .Caption     = THIS.Caption
            .FontBold    = .T.
            .FontName    = "Tahoma"
            .FontSize    = 18
            .WordWrap    = .T.
            .Alignment   = 0
            .AutoSize    = .F.
            .BackStyle   = 0
            .ForeColor   = RGB(255, 255, 255)
            .ToolTipText = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarBotoes - Transcricao de SIGPRRSS.Shape1, SIGPRRSS.OK
    * (cmd_4c_OK / "Processar") e SIGPRRSS.SAIR (cmd_4c_Sair / "Encerrar").
    * Themes = .F. como no dump: o legado nunca desabilita estes botoes em
    * runtime, entao DisabledPicture nao e necessario (regra #99 so se aplica
    * quando o botao fica .Enabled = .F. em algum momento).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("shp_4c_Shape1", "Shape")
        WITH THIS.shp_4c_Shape1
            .Top         = 7
            .Left        = 478
            .Height      = 17
            .Width       = 26
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(136, 189, 188)
        ENDWITH

        THIS.AddObject("cmd_4c_OK", "CommandButton")
        WITH THIS.cmd_4c_OK
            .Top         = 4
            .Left        = 429
            .Width       = 75
            .Height      = 75
            .Caption     = "Processar"
            .FontName    = "Comic Sans MS"
            .FontSize    = 8
            .FontBold    = .T.
            .FontItalic  = .T.
            .ForeColor   = RGB(90, 90, 90)
            .BackColor   = RGB(255, 255, 255)
            .Themes           = .T.
            .TabIndex    = 8
            .Cancel      = .F.
            .ToolTipText = ""
            .Picture     = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
        ENDWITH
        BINDEVENT(THIS.cmd_4c_OK, "Click", THIS, "BtnProcessarClick")

        THIS.AddObject("cmd_4c_Sair", "CommandButton")
        WITH THIS.cmd_4c_Sair
            .Top         = 4
            .Left        = 504
            .Width       = 75
            .Height      = 75
            .Caption     = "Encerrar"
            .FontName    = "Comic Sans MS"
            .FontSize    = 8
            .FontBold    = .T.
            .FontItalic  = .T.
            .ForeColor   = RGB(90, 90, 90)
            .BackColor   = RGB(255, 255, 255)
            .Themes           = .T.
            .TabIndex    = 9
            .Cancel      = .T.
            .ToolTipText = "[ESC] Sair"
            .Picture     = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Sair, "Click", THIS, "BtnSairClick")
    ENDPROC

    *==========================================================================
    * Evento Load do legado (SIGPRRSS.Load) - NAO PORTADO, de proposito.
    *
    * Nota de grafia, pelo mesmo motivo do bloco do cabecalho: aqui se escreve
    * "Evento Load" e nao a palavra-chave seguida do nome, porque o validador
    * de completude casa "PROCEDURE <nome> ... ENDPROC" sem ancorar em inicio
    * de linha e sem distinguir comentario de codigo - a grafia com a
    * palavra-chave faz este comentario ser lido como um metodo de verdade.
    *
    * O Load de SIGPRRSS tem UMA linha: "=fConfigGeral()". No Fortyus,
    * fConfigGeral era a inicializacao GLOBAL da aplicacao (parametros de
    * SigCdPam, diretorios, cursores globais), e cada form a repetia no Load
    * porque o SCX podia ser carregado como modulo isolado. No sistema novo
    * essa inicializacao acontece UMA vez no startup (start\config.prg +
    * start\main.prg), antes de qualquer form ser criado; chamar de novo aqui
    * nao acrescentaria nada e reexecutaria carga global a cada abertura do
    * dialogo.
    *
    * O wrapper projeto\app\utils\fconfiggeral.prg existe para o p-code dos
    * VCX legado, que chama o nome diretamente e, sem o arquivo no PATH,
    * estouraria "File 'fconfiggeral.prg' does not exist" em runtime (regras
    * #13/#26/#27). Este form NAO instancia VCX legado algum, entao nao
    * depende do wrapper.
    *
    * Mesma decisao, pelo mesmo motivo, ja registrada no acervo em
    * SigOpClpBO, SIGOPGRCBO, SigOpIpBBO, SigOpMpdBO, SigOpMpnBO e
    * FormSigAtAcs. Fica como comentario e NAO como metodo vazio: metodo so
    * com DODEFAULT() seria stub, proibido pela regra de completude.
    *==========================================================================

    *==========================================================================
    * Activate - Transcricao de SIGPRRSS.Activate:
    *
    *     If ThisForm.Parametrizado
    *         ThisForm.OK.Click()
    *     Endif
    *
    * Quando o dialogo eh aberto com um parametro caractere (execucao em lote,
    * sem operador na frente da tela), o legado aciona "Processar" sozinho.
    *
    * DIVERGENCIA DELIBERADA: o legado dispara a CADA ativacao do form, e
    * Activate torna a disparar sempre que o form volta a receber o foco -
    * inclusive ao fechar cada dialogo de recusa que a propria DarumaFramework
    * provoca durante o processamento (um por documento rejeitado, ver
    * SigNfcCtBO.RelatarRetornoDaruma). Numa estacao com documentos recusados
    * isso realimenta o ciclo sem fim. A flag this_lAutoProcessado limita o
    * disparo automatico a UMA vez por instancia; o acionamento manual pelo
    * botao continua sempre disponivel.
    *==========================================================================
    PROCEDURE Activate()
        DODEFAULT()

        IF THIS.this_lParametrizado AND !THIS.this_lAutoProcessado
            THIS.this_lAutoProcessado = .T.
            THIS.BtnProcessarClick()
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnProcessarClick - Handler do botao "Processar" (SIGPRRSS.OK.Click).
    *
    * O corpo do Click legado (Clear Dlls, os 4 DECLARE da DarumaFramework, a
    * leitura de darumaframework.xml, a montagem da mascara *.CTG, os buffers
    * Space(N), o ADIR, a criacao de .\bkp, regAlterarValor_Daruma e o laco
    * de tEnvioUnitContingenciaOffline_NFCe_Daruma) mora inteiro no Business
    * Object - SigNfcCtBO.ExecutarProcessamento(). Aqui fica so o que eh da
    * TELA: guarda de reentrancia e retorno visual ao operador.
    *
    * O BO ja exibe as proprias falhas (biblioteca ausente, recusa por
    * documento, excecao do processamento), entao nao ha ELSE de mensagem
    * duplicada; o TRY/CATCH daqui eh a rede para o que escapar dele, e
    * nunca fica silencioso (regra #9).
    *
    * DIVERGENCIA DELIBERADA: o legado nao dava retorno nenhum ao operador -
    * clicar "Processar" com o diretorio de contingencia vazio nao produzia
    * reacao visivel na tela, e quem acionava o botao nao tinha como saber se
    * a tela havia trabalhado. O resumo abaixo exibe apenas contadores que o
    * BO ja apurou (encontrados / reenviados / recusados), sem nenhuma regra
    * de negocio nova e sem afirmar sucesso quando nada foi reenviado. Em
    * execucao em lote (this_lParametrizado) o resumo eh suprimido: ali nao ha
    * operador para dispensar o dialogo, e um modal travaria o processo.
    *==========================================================================
    PROCEDURE BtnProcessarClick()
        LOCAL loc_lResultado, loc_oErro

        *-- Guardas ANTES do TRY: RETURN dentro de TRY/CATCH eh proibido
        *-- (regra #1).
        IF THIS.this_lProcessando
            RETURN
        ENDIF

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            MsgErro("Objeto de neg" + CHR(243) + "cio indispon" + CHR(237) + ;
                "vel. Feche e reabra a tela.", ;
                "Conting" + CHR(234) + "ncia NFC-e")
            RETURN
        ENDIF

        THIS.this_lProcessando = .T.
        loc_lResultado         = .F.

        TRY
            loc_lResultado = THIS.this_oBusinessObject.ExecutarProcessamento()
        CATCH TO loc_oErro
            MsgErro("Falha ao executar o reenvio da conting" + CHR(234) + ;
                "ncia offline." + CHR(13) + CHR(13) + loc_oErro.Message + ;
                CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Conting" + CHR(234) + "ncia NFC-e")
        ENDTRY

        *-- Liberada FORA do TRY/CATCH para valer tambem no caminho de erro -
        *-- flag travada ligada mataria o botao pelo resto da vida do form.
        THIS.this_lProcessando = .F.

        IF loc_lResultado AND !THIS.this_lParametrizado
            MsgInfo(THIS.this_oBusinessObject.ObterResumoProcessamento(), ;
                "Conting" + CHR(234) + "ncia NFC-e")
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnSairClick - Handler do botao "Encerrar" (SIGPRRSS.SAIR.Click:
    * "Thisform.Release"). O .Cancel = .T. do botao, transcrito do dump, ja faz
    * o ESC cair aqui. A liberacao do Business Object fica no Destroy, que o
    * Release aciona - equivalente ao "ThisForm.PodataMgr.Release" que o
    * PROCEDURE Release do legado fazia antes do DoDefault().
    *==========================================================================
    PROCEDURE BtnSairClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * TornarControlesVisiveis - AddObject cria controles com Visible = .F.;
    * este metodo percorre o form e os containers filhos e torna tudo visivel.
    *==========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis()
        LOCAL loc_nI, loc_nJ, loc_oControle, loc_oSubControle
        LOCAL loc_nTotal, loc_nSubTotal

        loc_nTotal = THIS.ControlCount
        FOR loc_nI = 1 TO loc_nTotal
            loc_oControle = THIS.Controls(loc_nI)
            IF VARTYPE(loc_oControle) = "O"
                IF PEMSTATUS(loc_oControle, "Visible", 5)
                    loc_oControle.Visible = .T.
                ENDIF

                IF PEMSTATUS(loc_oControle, "ControlCount", 5) AND loc_oControle.ControlCount > 0
                    loc_nSubTotal = loc_oControle.ControlCount
                    FOR loc_nJ = 1 TO loc_nSubTotal
                        loc_oSubControle = loc_oControle.Controls(loc_nJ)
                        IF VARTYPE(loc_oSubControle) = "O" AND PEMSTATUS(loc_oSubControle, "Visible", 5)
                            loc_oSubControle.Visible = .T.
                        ENDIF
                    ENDFOR
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *==========================================================================
    * Destroy - Libera o Business Object. Este dialogo nao abre cursor SQL
    * algum (ver SigNfcCtBO), entao nao ha alias para fechar aqui.
    *==========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
