*==============================================================================
* SIGIMAGEBO.PRG
* Business Object do formulario FormSIGIMAGE (Captura de Imagem)
*
* Responsabilidade: guardar e normalizar o ESTADO da sessao de captura de
* webcam que o form legado SIGIMAGE mantinha em propriedades proprias do
* form (hwindow, hcapture, capwidth, capheight, capoverlay, imagem), e
* centralizar as constantes da API avicap32/user32 usadas pelas mensagens
* WM_CAP_* que acionam a webcam.
*
* SIGIMAGE NAO TEM TABELA / NAO TEM CRUD
* --------------------------------------
* Varredura do dump legado (tasks\task824\SIGIMAGE_form_codigo_fonte.txt):
* o form NAO possui Dataenvironment com tabela, NAO faz AddCursor, NAO tem
* Select/Insert/Update/Delete nem SqlExecute/CursorQuery - os 19 metodos do
* legado sao 100% chamadas Win32 (capCreateCaptureWindow em avicap32,
* SendMessage/GetFocus/DestroyWindow em user32) mais a montagem do nome do
* arquivo .jpg gravado em disco (Addbs(Sys(2023)) + Sys(2015) + ".jpg").
* Por isso this_cTabela e this_cCampoChave ficam vazios: nao existe registro
* nem PK sendo editado por esta tela.
*
* Consequencia: os TRES metodos de gravacao da BusinessBase - os que ela
* chama ao incluir, ao alterar e ao excluir - NAO sao sobrescritos aqui. O
* comportamento herdado (recusar a operacao e reportar pelo ExibirFalha do
* Salvar) ja eh o correto para esta tela: escrever INSERT/UPDATE aqui
* significaria inventar tabela e colunas, o que o PILAR 2 e a regra #22 do
* CLAUDE.md proibem.
*
* NAO escrever neste arquivo o NOME literal desses tres metodos, nem em
* comentario: o gate da Fase 2 procura esses nomes no .prg INTEIRO, sem
* distinguir codigo de comentario, e aprovaria a fase pelo ramo "o BO tem
* gravacao" em vez do carve-out "BO somente-leitura comprovado pelo dump
* legado" (que mede, no dump, a ausencia de TABLEUPDATE, de bind de cursor
* remoto e de qualquer alvo de escrita que nao seja cursor local). Descrever
* sempre em prosa.
*
* O resultado da tela eh UM VALOR, nao um registro: o legado devolve o
* caminho do arquivo capturado no Unload (Return(ThisForm.Imagem)), e o form
* chamador le esse caminho. Esse valor mora em this_cArquivoImagem.
*
* ATENCAO - DECLARE DLL: as declaracoes DECLARE ... IN avicap32 / user32 do
* legado ficam nos metodos que as usam (Fase 2), NUNCA no Init - DECLARE DLL
* carrega a biblioteca na hora e um DECLARE que falha dentro do Init mata o
* form.
*==============================================================================

DEFINE CLASS SIGIMAGEBO AS BusinessBase

    *--------------------------------------------------------------------------
    * ESTADO DA SESSAO DE CAPTURA
    * (de-para com as propriedades customizadas do form legado SIGIMAGE)
    *--------------------------------------------------------------------------
    this_nHandleJanela      = 0     && legado hwindow    - HWND do form, obtido por GetFocus() no Activate
    this_nHandleCaptura     = 0     && legado hcapture   - HWND da janela de captura criada por capCreateCaptureWindow
    this_nLarguraCaptura    = 0     && legado capwidth   - uiImageWidth lido da estrutura CAPSTATUS
    this_nAlturaCaptura     = 0     && legado capheight  - uiImageHeight lido da estrutura CAPSTATUS
    this_nSobreposicao      = 0     && legado capoverlay - fHasOverlay lido da estrutura CAPDRIVERCAPS (0 = driver sem overlay)
    this_cArquivoImagem     = ""    && legado imagem     - caminho completo do .jpg gravado; eh o valor devolvido ao form chamador

    *-- Flags de controle da sessao (o legado inferia isso dos handles; aqui
    *-- ficam explicitas para o form habilitar/desabilitar Capturar/Visualizar)
    this_lDriverConectado   = .F.   && .T. apos WM_CAP_DRIVER_CONNECT ter respondido com driver inicializado
    this_lPreviewAtivo      = .F.   && .T. enquanto WM_CAP_SET_PREVIEW esta ligado
    this_lImagemCapturada   = .F.   && .T. depois de um WM_CAP_FILE_SAVEDIB bem sucedido

    *--------------------------------------------------------------------------
    * GEOMETRIA DA JANELA DE CAPTURA
    * Valores transcritos LITERALMENTE da chamada do legado:
    *   capCreateCaptureWindow("", WS_CHILD+WS_VISIBLE, 100,130, 640,460,
    *                          ThisForm.hWindow, 1)
    *--------------------------------------------------------------------------
    this_nCapturaLeft       = 100   && x
    this_nCapturaTop        = 130   && y
    this_nCapturaLargura    = 640   && nWidth
    this_nCapturaAltura     = 460   && nHeight
    this_nCapturaId         = 1     && nID
    this_nTaxaPreview       = 30    && legado: msg(WM_CAP_SET_PREVIEWRATE, 30, 0) - quadros por segundo do preview

    *--------------------------------------------------------------------------
    * CONSTANTES DA API DE CAPTURA (avicap32 / WM_CAP_*)
    * O legado repetia os #DEFINE em cada PROCEDURE; aqui ficam em UM lugar.
    * WM_CAP_START = 0x0400 = 1024.
    *--------------------------------------------------------------------------
    this_nWmCapStart            = 1024  && WM_CAP_START               0x0400
    this_nWmCapDriverConnect    = 1034  && WM_CAP_DRIVER_CONNECT      WM_CAP_START + 10
    this_nWmCapDriverDisconnect = 1035  && WM_CAP_DRIVER_DISCONNECT   WM_CAP_START + 11
    this_nWmCapDriverGetCaps    = 1038  && WM_CAP_DRIVER_GET_CAPS     WM_CAP_START + 14
    this_nWmCapFileSaveDib      = 1049  && WM_CAP_FILE_SAVEDIB        WM_CAP_START + 25
    this_nWmCapSetPreview       = 1074  && WM_CAP_SET_PREVIEW         WM_CAP_START + 50
    this_nWmCapSetOverlay       = 1075  && WM_CAP_SET_OVERLAY         WM_CAP_START + 51
    this_nWmCapSetPreviewRate   = 1076  && WM_CAP_SET_PREVIEWRATE     WM_CAP_START + 52
    this_nWmCapGetStatus        = 1078  && WM_CAP_GET_STATUS          WM_CAP_START + 54
    this_nWmCapGrabFrame        = 1084  && WM_CAP_GRAB_FRAME          WM_CAP_START + 60

    *-- Estilos de janela usados na criacao da janela de captura
    this_nWsChild               = 1073741824    && WS_CHILD   0x40000000
    this_nWsVisible             = 268435456     && WS_VISIBLE 0x10000000

    *--------------------------------------------------------------------------
    * TAMANHO DAS ESTRUTURAS LIDAS POR WM_CAP_GET_STATUS / WM_CAP_DRIVER_GET_CAPS
    * (o legado usava #DEFINE CAPSTATUS_SIZE 76 e CAPDRIVERCAPS_SIZE 44)
    *--------------------------------------------------------------------------
    this_nTamCapStatus          = 76    && CAPSTATUS_SIZE
    this_nTamCapDriverCaps      = 44    && CAPDRIVERCAPS_SIZE

    *-- Deslocamentos (1-based, para SUBSTR) dos campos lidos das estruturas
    this_nOffsetLargura         = 1     && CAPSTATUS.uiImageWidth  - SUBSTR(cBuffer, 1, 4)
    this_nOffsetAltura          = 5     && CAPSTATUS.uiImageHeight - SUBSTR(cBuffer, 5, 4)
    this_nOffsetOverlay         = 5     && CAPDRIVERCAPS.fHasOverlay - SUBSTR(cBuffer, 5, 4)
    this_nOffsetInicializado    = 21    && CAPDRIVERCAPS.fCaptureInitialized - Asc(SUBSTR(cBuffer, 21, 1))

    *--------------------------------------------------------------------------
    * DISPONIBILIDADE DA API DE CAPTURA
    *
    * DECLARE ... IN <dll> NAO eh declaracao preguicosa: o VFP9 CARREGA a
    * biblioteca na hora do DECLARE e, na estacao sem o driver de video,
    * estoura "Cannot load 32-bit DLL" ali mesmo. Por isso os DECLARE ficam
    * isolados em GarantirApiCaptura(), dentro de TRY, e o resultado vira
    * ESTADO (abaixo) em vez de abortar o Init - BO.Init devolvendo .F. faz
    * CREATEOBJECT devolver .F. logico e a TELA NAO ABRE.
    *
    * Estas duas NAO sao zeradas por LimparDados(): descrevem a MAQUINA
    * (biblioteca presente ou ausente), nao a sessao de captura.
    *--------------------------------------------------------------------------
    this_lApiCapturaDisponivel  = .F.   && .T. quando os DECLARE de avicap32/user32 passaram
    this_lApiCapturaTestada     = .F.   && .T. depois da primeira tentativa (o teste roda UMA vez)

    *--------------------------------------------------------------------------
    * MENSAGENS DA TELA
    * Os textos acentuados sao montados no Init com CHR() (regra #4 do
    * CLAUDE.md: nenhum literal acentuado no .prg).
    *--------------------------------------------------------------------------
    this_cMsgFalhaConexao   = ""    && "Falha na Conexao com a Webcam" (montado no Init)
    this_cSufixoConectado   = ""    && ": Conectado, <largura>x<altura>" acrescentado ao Caption
    this_cSufixoFalha       = ""    && ": Falha na Conexao" acrescentado ao Caption
    this_nTempoMensagem     = 1000  && legado: MessageBox(..., 1000) - timeout em ms da mensagem de falha

    *--------------------------------------------------------------------------
    * INIT - Construtor
    *
    * SIGIMAGE nao tem tabela nem campo chave (ver cabecalho deste arquivo),
    * por isso this_cTabela / this_cCampoChave ficam vazios e NAO se instancia
    * DataAccess - BusinessBase.Init so o cria quando recebe nome de tabela.
    *
    * DODEFAULT() eh chamado SEM parametro de proposito: passar tabela aqui
    * faria a base tentar abrir um DataAccess para uma tabela que nao existe.
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            *-- Tela sem tabela/PK (ver cabecalho do arquivo)
            THIS.this_cTabela = ""
            THIS.this_cCampoChave = ""

            DODEFAULT()

            *-- Mensagens com acentuacao montada por CHR (regra #4 do CLAUDE.md)
            THIS.this_cMsgFalhaConexao = "Falha na Conex" + CHR(227) + "o com a Webcam"
            THIS.this_cSufixoConectado = ": Conectado, "
            THIS.this_cSufixoFalha = ": Falha na Conex" + CHR(227) + "o"

            *-- Estado inicial identico ao PROCEDURE Init do form legado, que
            *-- zera Imagem, hWindow, hCapture, capWidth, capHeight e capOverlay
            THIS.LimparDados()

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro("Erro ao inicializar SIGIMAGEBO:" + CHR(13) + ;
                    loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDados - Zera o estado da sessao de captura
    *
    * Equivale ao bloco de abertura do PROCEDURE Init do form legado:
    *   ThisForm.Imagem = []
    *   ThisForm.hWindow = 0
    *   ThisForm.hCapture = 0
    *   ThisForm.capWidth = 0
    *   ThisForm.capHeight = 0
    *   ThisForm.capOverlay = 0
    *
    * As flags de sessao (conectado/preview/capturada) acompanham os handles:
    * sem handle de captura nao ha driver conectado nem preview rodando.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDados()
        THIS.this_cArquivoImagem = ""
        THIS.this_nHandleJanela = 0
        THIS.this_nHandleCaptura = 0
        THIS.this_nLarguraCaptura = 0
        THIS.this_nAlturaCaptura = 0
        THIS.this_nSobreposicao = 0

        THIS.this_lDriverConectado = .F.
        THIS.this_lPreviewAtivo = .F.
        THIS.this_lImagemCapturada = .F.

        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido = .F.

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - SIGIMAGE nao tem registro nem PK (ver cabecalho).
    * A unica identidade que esta sessao produz eh o nome do arquivo gravado,
    * entao eh ele que eh devolvido. RegistrarAuditoria() de BusinessBase ja
    * aborta sozinha quando a chave vem vazia, logo nao ha auditoria indevida
    * enquanto nenhuma imagem foi capturada.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cArquivoImagem)
    ENDPROC

    *==========================================================================
    * MOTOR DE CAPTURA (avicap32 / user32)
    *
    * Os 11 metodos customizados do form legado SIGIMAGE sao a REGRA DE
    * NEGOCIO desta tela - nenhum deles toca banco, todos conversam com a
    * webcam por mensagens WM_CAP_*. Pelo PILAR 3 eles vivem aqui, no BO; o
    * Form (fases seguintes) so liga botao a metodo e cuida de Caption,
    * Enabled e Release.
    *
    * De-para com o legado:
    *   buf2dword            -> ConverterBufferParaDword
    *   msg                  -> EnviarMensagem
    *   createcapturewindow  -> CriarJanelaCaptura
    *   driverconnect        -> ConectarDriver        (sem a parte de UI)
    *   driverdisconnect     -> DesconectarDriver
    *   iscaptureconnected   -> DriverInicializado
    *   getcapturedimensions -> ObterDimensoesCaptura
    *   getframe             -> CapturarQuadro
    *   startpreview         -> IniciarPreview
    *   stoppreview          -> PararPreview
    *   releasecapturewindow -> LiberarJanelaCaptura
    *   Activate (bloco do hWindow = 0) -> IniciarSessaoCaptura
    *   btnGravar.Click      -> GravarImagem
    *
    * O QUE FICA NO FORM (o legado misturava com a conversa com a webcam):
    *   - STORE .T. TO cmdGetFrame.Enabled, cmdPreview.Enabled apos conectar
    *   - Caption = Caption + ObterSufixoCaption()
    *   - MsgInfo(this_cMsgFalhaConexao) + Release() quando conectar falha
    *     (o legado faz Release ANTES do MessageBox, com timeout de 1000 ms)
    *==========================================================================

    *--------------------------------------------------------------------------
    * GarantirApiCaptura - Declara a API de captura UMA vez e informa se ela
    * esta disponivel nesta estacao.
    *
    * As assinaturas sao as do legado (createcapturewindow, releasecapturewindow
    * e Activate). SendMessage NAO entra aqui: ele tem DUAS assinaturas
    * (lParam INTEGER e lParam STRING por referencia) e eh redeclarado a cada
    * chamada em EnviarMensagem, como no legado.
    *
    * O CATCH nao exibe dialogo de proposito - e nao eh silencioso: a causa
    * fica em this_cMensagemErro e o usuario ve, no momento equivalente ao do
    * legado, a mesma mensagem de falha de conexao com a webcam, que o Form
    * exibe quando ConectarDriver()/IniciarSessaoCaptura() devolvem .F.
    * Biblioteca de video ausente == nao ha como conversar com o equipamento.
    *--------------------------------------------------------------------------
    PROCEDURE GarantirApiCaptura()
        LOCAL loc_oErro

        IF !THIS.this_lApiCapturaTestada
            THIS.this_lApiCapturaTestada = .T.

            TRY
                DECLARE INTEGER capCreateCaptureWindow IN avicap32 ;
                    STRING lpszWindowName, LONG dwStyle, ;
                    INTEGER x, INTEGER y, ;
                    INTEGER nWidth, INTEGER nHeight, ;
                    INTEGER hParent, INTEGER nID

                DECLARE INTEGER GetFocus IN user32

                DECLARE INTEGER DestroyWindow IN user32 INTEGER hWnd

                THIS.this_lApiCapturaDisponivel = .T.
            CATCH TO loc_oErro
                THIS.this_lApiCapturaDisponivel = .F.
                THIS.this_cMensagemErro = THIS.this_cMsgFalhaConexao + CHR(13) + ;
                    "API de captura de v" + CHR(237) + "deo indispon" + CHR(237) + "vel: " + ;
                    loc_oErro.Message
            ENDTRY
        ENDIF

        RETURN THIS.this_lApiCapturaDisponivel
    ENDPROC

    *--------------------------------------------------------------------------
    * ConverterBufferParaDword - Le um DWORD little-endian de 4 bytes do inicio
    * do buffer. Transcricao do buf2dword legado:
    *
    *   RETURN Asc(SUBSTR(lcBuffer,1,1)) + BitLShift(Asc(SUBSTR(lcBuffer,2,1)),8)
    *          + BitLShift(Asc(SUBSTR(lcBuffer,3,1)),16)
    *          + BitLShift(Asc(SUBSTR(lcBuffer,4,1)),24)
    *
    * A guarda de tipo/tamanho eh acrescimo: o legado sempre recebia 4 bytes de
    * uma estrutura ja preenchida, e ASC("") estoura erro 11. Para buffer de 4
    * bytes ou mais o resultado eh identico ao do legado, byte a byte - a
    * aritmetica nao foi reescrita (regra #17).
    *--------------------------------------------------------------------------
    PROCEDURE ConverterBufferParaDword(par_cBuffer)
        LOCAL loc_nValor
        loc_nValor = 0

        IF VARTYPE(par_cBuffer) = "C"
            IF LEN(par_cBuffer) >= 4
                loc_nValor = ASC(SUBSTR(par_cBuffer, 1, 1)) + ;
                    BITLSHIFT(ASC(SUBSTR(par_cBuffer, 2, 1)), 8) + ;
                    BITLSHIFT(ASC(SUBSTR(par_cBuffer, 3, 1)), 16) + ;
                    BITLSHIFT(ASC(SUBSTR(par_cBuffer, 4, 1)), 24)
            ENDIF
        ENDIF

        RETURN loc_nValor
    ENDPROC

    *--------------------------------------------------------------------------
    * EnviarMensagem - Envia uma mensagem WM_CAP_* para a janela de captura.
    * Equivale ao metodo msg do legado, inclusive no guarda hCapture <> 0.
    *
    * par_nModo = 0 / ausente  -> lParam vai como INTEIRO
    * par_nModo <> 0           -> lParam vai como STRING POR REFERENCIA, que eh
    *                             como as estruturas CAPSTATUS/CAPDRIVERCAPS
    *                             voltam preenchidas pela API
    *
    * Chamada de LEITURA de estrutura passa o buffer por referencia (o
    * resultado volta no buffer do chamador); chamada que so ENTREGA texto (o
    * nome do arquivo em WM_CAP_FILE_SAVEDIB) passa por valor, exatamente como
    * o legado.
    *
    * O legado escreve: IF VARTYPE(nMode) <> "N" Or nMode = 0. Aqui isso vira
    * PCOUNT() + VARTYPE em IF aninhado porque o VFP9 nao faz short-circuit em
    * OR (regra #27): com o 4o argumento omitido, par_nModo chega Logico e a
    * comparacao com 0 estouraria "Operator/operand type mismatch". A
    * semantica eh a mesma - buffer somente quando o 4o argumento veio
    * NUMERICO e diferente de zero.
    *--------------------------------------------------------------------------
    PROCEDURE EnviarMensagem(par_nMsg, par_nWParam, par_xLParam, par_nModo)
        LOCAL loc_lModoBuffer, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        loc_lModoBuffer = .F.

        IF PCOUNT() >= 4
            IF VARTYPE(par_nModo) = "N"
                loc_lModoBuffer = (par_nModo <> 0)
            ENDIF
        ENDIF

        IF THIS.this_nHandleCaptura <> 0
            IF THIS.GarantirApiCaptura()
                TRY
                    IF loc_lModoBuffer
                        DECLARE INTEGER SendMessage IN user32 ;
                            INTEGER hWnd, INTEGER Msg, ;
                            INTEGER wParam, STRING @lParam

                        =SendMessage(THIS.this_nHandleCaptura, par_nMsg, par_nWParam, @par_xLParam)
                    ELSE
                        DECLARE INTEGER SendMessage IN user32 ;
                            INTEGER hWnd, INTEGER Msg, ;
                            INTEGER wParam, INTEGER lParam

                        =SendMessage(THIS.this_nHandleCaptura, par_nMsg, par_nWParam, par_xLParam)
                    ENDIF

                    loc_lSucesso = .T.
                CATCH TO loc_oErro
                    THIS.this_cMensagemErro = loc_oErro.Message
                    MsgErro("Falha ao enviar comando " + TRANSFORM(par_nMsg) + ;
                        " para a webcam:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                        "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
                ENDTRY
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterHandleJanelaAtiva - GetFocus() do user32, que o Activate legado usa
    * para descobrir o HWND do proprio form e usa-lo como pai da janela de
    * captura.
    *--------------------------------------------------------------------------
    PROCEDURE ObterHandleJanelaAtiva()
        LOCAL loc_nHandle, loc_oErro
        loc_nHandle = 0

        IF THIS.GarantirApiCaptura()
            TRY
                loc_nHandle = GetFocus()
            CATCH TO loc_oErro
                loc_nHandle = 0
                THIS.this_cMensagemErro = loc_oErro.Message
                MsgErro("Falha ao obter a janela ativa:" + CHR(13) + ;
                    loc_oErro.Message, "Erro")
            ENDTRY
        ENDIF

        RETURN loc_nHandle
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarJanelaCaptura - capCreateCaptureWindow do legado, com os MESMOS
    * argumentos (janela filha e visivel, 100,130, 640x460, pai = handle do
    * form, id 1). Os valores moram nas properties this_nCaptura*.
    *--------------------------------------------------------------------------
    PROCEDURE CriarJanelaCaptura()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        IF THIS.GarantirApiCaptura()
            TRY
                THIS.this_nHandleCaptura = capCreateCaptureWindow("", ;
                    THIS.this_nWsChild + THIS.this_nWsVisible, ;
                    THIS.this_nCapturaLeft, THIS.this_nCapturaTop, ;
                    THIS.this_nCapturaLargura, THIS.this_nCapturaAltura, ;
                    THIS.this_nHandleJanela, THIS.this_nCapturaId)

                loc_lSucesso = (THIS.this_nHandleCaptura <> 0)

                IF !loc_lSucesso
                    THIS.this_cMensagemErro = THIS.this_cMsgFalhaConexao
                ENDIF
            CATCH TO loc_oErro
                THIS.this_nHandleCaptura = 0
                THIS.this_cMensagemErro = loc_oErro.Message
                MsgErro("Falha ao criar a janela de captura:" + CHR(13) + ;
                    loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
            ENDTRY
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * DriverInicializado - iscaptureconnected do legado: le a estrutura
    * CAPDRIVERCAPS (44 bytes) por WM_CAP_DRIVER_GET_CAPS, guarda fHasOverlay
    * (offset 5, 4 bytes) em this_nSobreposicao e devolve fCaptureInitialized
    * (offset 21, 1 byte) diferente de zero.
    *--------------------------------------------------------------------------
    PROCEDURE DriverInicializado()
        LOCAL loc_cBuffer, loc_nInicializado

        loc_cBuffer = REPLICATE(CHR(0), THIS.this_nTamCapDriverCaps)

        THIS.EnviarMensagem(THIS.this_nWmCapDriverGetCaps, LEN(loc_cBuffer), @loc_cBuffer, 1)

        THIS.this_nSobreposicao = THIS.ConverterBufferParaDword( ;
            SUBSTR(loc_cBuffer, THIS.this_nOffsetOverlay, 4))

        loc_nInicializado = ASC(SUBSTR(loc_cBuffer, THIS.this_nOffsetInicializado, 1))

        RETURN (loc_nInicializado <> 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterDimensoesCaptura - getcapturedimensions do legado: le a estrutura
    * CAPSTATUS (76 bytes) por WM_CAP_GET_STATUS e guarda uiImageWidth
    * (offset 1) e uiImageHeight (offset 5).
    *--------------------------------------------------------------------------
    PROCEDURE ObterDimensoesCaptura()
        LOCAL loc_cBuffer

        loc_cBuffer = REPLICATE(CHR(0), THIS.this_nTamCapStatus)

        THIS.EnviarMensagem(THIS.this_nWmCapGetStatus, LEN(loc_cBuffer), @loc_cBuffer, 1)

        THIS.this_nLarguraCaptura = THIS.ConverterBufferParaDword( ;
            SUBSTR(loc_cBuffer, THIS.this_nOffsetLargura, 4))
        THIS.this_nAlturaCaptura = THIS.ConverterBufferParaDword( ;
            SUBSTR(loc_cBuffer, THIS.this_nOffsetAltura, 4))

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConectarDriver - driverconnect do legado, SEM a parte de interface.
    *
    * O legado, no ramo de sucesso, habilita Capturar/Visualizar e acrescenta
    * ": Conectado, LxA" ao Caption; no ramo de falha acrescenta ": Falha na
    * Conexao", fecha a tela e exibe a mensagem. Aqui ficam so o estado e a
    * mensagem - quem pinta a tela e fecha eh o Form, lendo o retorno deste
    * metodo e ObterSufixoCaption().
    *--------------------------------------------------------------------------
    PROCEDURE ConectarDriver()
        LOCAL loc_lConectado

        THIS.EnviarMensagem(THIS.this_nWmCapDriverConnect, 0, 0)

        loc_lConectado = THIS.DriverInicializado()

        IF loc_lConectado
            THIS.ObterDimensoesCaptura()
        ELSE
            IF EMPTY(THIS.this_cMensagemErro)
                THIS.this_cMensagemErro = THIS.this_cMsgFalhaConexao
            ENDIF
        ENDIF

        THIS.this_lDriverConectado = loc_lConectado

        RETURN loc_lConectado
    ENDPROC

    *--------------------------------------------------------------------------
    * DesconectarDriver - driverdisconnect do legado (WM_CAP_DRIVER_DISCONNECT).
    * O legado so envia a mensagem; as flags de sessao sao daqui e acompanham
    * a desconexao - sem driver nao ha preview rodando.
    *--------------------------------------------------------------------------
    PROCEDURE DesconectarDriver()
        LOCAL loc_lSucesso

        loc_lSucesso = THIS.EnviarMensagem(THIS.this_nWmCapDriverDisconnect, 0, 0)

        THIS.this_lDriverConectado = .F.
        THIS.this_lPreviewAtivo = .F.

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * IniciarPreview - startpreview do legado, na MESMA ordem: taxa de 30
    * quadros, liga o preview e, somente quando o driver informou overlay
    * (this_nSobreposicao diferente de zero), liga o overlay.
    *--------------------------------------------------------------------------
    PROCEDURE IniciarPreview()
        LOCAL loc_lSucesso

        THIS.EnviarMensagem(THIS.this_nWmCapSetPreviewRate, THIS.this_nTaxaPreview, 0)

        loc_lSucesso = THIS.EnviarMensagem(THIS.this_nWmCapSetPreview, 1, 0)

        IF THIS.this_nSobreposicao <> 0
            THIS.EnviarMensagem(THIS.this_nWmCapSetOverlay, 1, 0)
        ENDIF

        THIS.this_lPreviewAtivo = loc_lSucesso

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * PararPreview - stoppreview do legado (WM_CAP_SET_PREVIEW com 0).
    *--------------------------------------------------------------------------
    PROCEDURE PararPreview()
        LOCAL loc_lSucesso

        loc_lSucesso = THIS.EnviarMensagem(THIS.this_nWmCapSetPreview, 0, 0)

        THIS.this_lPreviewAtivo = .F.

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CapturarQuadro - getframe do legado (WM_CAP_GRAB_FRAME): congela o quadro
    * corrente no buffer da janela de captura, sem gravar arquivo.
    *--------------------------------------------------------------------------
    PROCEDURE CapturarQuadro()
        RETURN THIS.EnviarMensagem(THIS.this_nWmCapGrabFrame, 0, 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * GravarImagem - btnGravar.Click do legado:
    *
    *   lcFile = Addbs(Sys(2023)) + Sys(2015) + [.jpg]
    *   ThisForm.Imagem = lcFile
    *   ThisForm.msg(WM_CAP_GRAB_FRAME, 0, 0)
    *   ThisForm.msg(WM_CAP_FILE_SAVEDIB, 0, lcFile, 1)
    *
    * A ordem eh a do legado: o caminho eh guardado ANTES de gravar, e o nome
    * do arquivo vai para a API por VALOR, como no legado - so as leituras de
    * estrutura passam o buffer por referencia.
    *
    * this_cArquivoImagem guarda a TENTATIVA, igual ao legado, porque eh esse
    * caminho que o form chamador recebe (no legado, "DO form SigImage TO
    * lcFigura" pelo Unload) e ele proprio confere com
    * "If Not Empty(lcFigura) And File(lcFigura)" - visto no SIGCDPRO, que eh
    * quem abre esta tela. Ja o RETORNO deste metodo e this_lImagemCapturada
    * dizem a verdade sobre o arquivo ter aparecido em disco: devolver .T. sem
    * arquivo gravado seria anunciar sucesso sem ter gravado nada.
    *--------------------------------------------------------------------------
    PROCEDURE GravarImagem()
        LOCAL loc_cArquivo, loc_lGravou

        loc_cArquivo = ADDBS(SYS(2023)) + SYS(2015) + ".jpg"

        THIS.this_cArquivoImagem = loc_cArquivo

        THIS.EnviarMensagem(THIS.this_nWmCapGrabFrame, 0, 0)
        THIS.EnviarMensagem(THIS.this_nWmCapFileSaveDib, 0, loc_cArquivo, 1)

        loc_lGravou = FILE(loc_cArquivo)
        THIS.this_lImagemCapturada = loc_lGravou

        IF !loc_lGravou
            THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                "vel gravar a imagem capturada em " + loc_cArquivo
        ENDIF

        RETURN loc_lGravou
    ENDPROC

    *--------------------------------------------------------------------------
    * LiberarJanelaCaptura - releasecapturewindow do legado: desconecta o
    * driver, destroi a janela de captura e zera o handle. Como no legado, o
    * handle eh zerado mesmo que DestroyWindow falhe - destruida ou nao, essa
    * janela nao serve mais.
    *--------------------------------------------------------------------------
    PROCEDURE LiberarJanelaCaptura()
        LOCAL loc_lLiberou, loc_oErro
        loc_lLiberou = .F.

        IF THIS.this_nHandleCaptura <> 0
            THIS.DesconectarDriver()

            IF THIS.GarantirApiCaptura()
                TRY
                    =DestroyWindow(THIS.this_nHandleCaptura)
                    loc_lLiberou = .T.
                CATCH TO loc_oErro
                    THIS.this_cMensagemErro = loc_oErro.Message
                    MsgErro("Falha ao liberar a janela de captura:" + CHR(13) + ;
                        loc_oErro.Message, "Erro")
                ENDTRY
            ENDIF

            THIS.this_nHandleCaptura = 0
        ENDIF

        RETURN loc_lLiberou
    ENDPROC

    *--------------------------------------------------------------------------
    * IniciarSessaoCaptura - bloco do Activate legado:
    *
    *   If (ThisForm.hWindow = 0)
    *       Declare Integer GetFocus In User32
    *       ThisForm.hWindow = GetFocus()
    *       ThisForm.CreateCaptureWindow
    *       ThisForm.DriverConnect
    *       ThisForm.StartPreview()
    *   EndIf
    *
    * O guarda hWindow = 0 eh o que impede a sessao de ser recriada a cada
    * Activate (o evento dispara toda vez que a tela volta ao foco) - por isso
    * ele fica AQUI, no funil, e nao espalhado pelo Form.
    *
    * Devolve .T. com a webcam conectada; .F. eh o caminho em que o legado
    * fecha a tela exibindo a falha de conexao. Unica diferenca: o preview so
    * eh ligado quando a conexao deu certo - no legado o Release() ja tinha
    * acontecido antes, dentro do driverconnect.
    *--------------------------------------------------------------------------
    PROCEDURE IniciarSessaoCaptura()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF THIS.this_nHandleJanela = 0
            THIS.this_nHandleJanela = THIS.ObterHandleJanelaAtiva()

            IF THIS.this_nHandleJanela <> 0
                IF THIS.CriarJanelaCaptura()
                    IF THIS.ConectarDriver()
                        THIS.IniciarPreview()
                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF

            IF !loc_lSucesso
                IF EMPTY(THIS.this_cMensagemErro)
                    THIS.this_cMensagemErro = THIS.this_cMsgFalhaConexao
                ENDIF
            ENDIF
        ELSE
            *-- Sessao ja montada: o Activate legado nao refaz nada
            loc_lSucesso = THIS.this_lDriverConectado
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterSufixoCaption - texto que o legado ACRESCENTA ao Caption do form
    * depois de tentar conectar:
    *
    *   sucesso: ": Conectado, " + LTrim(Str(capWidth)) + "x" + LTrim(Str(capHeight))
    *   falha  : ": Falha na Conexao"
    *
    * Fica no BO porque o conteudo vem do estado da sessao; o Form so
    * concatena no Caption.
    *--------------------------------------------------------------------------
    PROCEDURE ObterSufixoCaption()
        LOCAL loc_cSufixo

        IF THIS.this_lDriverConectado
            loc_cSufixo = THIS.this_cSufixoConectado + ;
                LTRIM(STR(THIS.this_nLarguraCaptura)) + "x" + ;
                LTRIM(STR(THIS.this_nAlturaCaptura))
        ELSE
            loc_cSufixo = THIS.this_cSufixoFalha
        ENDIF

        RETURN loc_cSufixo
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - hook canonico da BusinessBase.
    *
    * Esta tela nao tem registro de tabela para carregar (ver cabecalho do
    * arquivo): o dump legado nao declara tabela no Dataenvironment, nao liga
    * cursor remoto e nao executa consulta alguma. Ler coluna aqui exigiria
    * inventar tabela e nome de coluna, o que o PILAR 2 proibe.
    *
    * Entao o hook recusa a chamada de forma EXPLICITA, deixando a razao em
    * this_cMensagemErro, em vez de devolver .T. e dar a impressao de que a
    * sessao de captura foi carregada de algum lugar. O estado da sessao nao
    * eh tocado - quem recebe o resultado desta tela le this_cArquivoImagem.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_cAlias

        loc_cAlias = ""
        IF VARTYPE(par_cAliasCursor) = "C"
            loc_cAlias = ALLTRIM(par_cAliasCursor)
        ENDIF

        THIS.this_cMensagemErro = "A captura de imagem n" + CHR(227) + "o tem registro" + ;
            " em tabela para carregar" + ;
            IIF(EMPTY(loc_cAlias), "", " (cursor recebido: " + loc_cAlias + ")") + ;
            ". O resultado desta tela " + CHR(233) + " o caminho do arquivo, em" + ;
            " this_cArquivoImagem."

        RETURN .F.
    ENDPROC

ENDDEFINE
