*==============================================================================
* FormSIGIMAGE.prg - Captura de Imagem (Webcam)
*==============================================================================
* Tipo: OPERACIONAL (layout customizado, SEM PageFrame)
* Migrado de: SIGIMAGE.SCX
*
* Pilares:
*   UX   -> layout e comportamento o mais proximo possivel do legado (800x600)
*   BD   -> esta tela NAO toca banco (ver SIGIMAGEBO.prg): o legado nao declara
*           tabela no Dataenvironment, nao abre cursor e nao executa consulta
*   CODE -> arquitetura em camadas (FormBase / SIGIMAGEBO)
*
* NOTA (paridade com o legado): o SIGIMAGE eh um DIALOGO DE CAPTURA de imagem
* por webcam. Ele conversa com o driver de video por mensagens WM_CAP_* da
* avicap32/user32 e entrega ao chamador o caminho do .jpg gravado - no legado
* pelo "Return(ThisForm.Imagem)" do Unload. NAO existe grid de listagem nem os
* 6 botoes CRUD canonicos (Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar):
* o legado (raiz "Class: form" generico, SEM "BaseClass: pageframe" - ver
* tasks\task824\layout.json e SIGIMAGE_form_codigo_fonte.txt) usa layout
* proprio com os controles direto na Form, sem Page1(Lista)/Page2(Dados).
* Inventar PageFrame, grid ou botoes CRUD violaria o PILAR 1 e a regra
* "NUNCA inventar funcionalidade que o legado nao tem".
*
* FASE 3/8 - ESTRUTURA BASE
*   - DEFINE CLASS FormSIGIMAGE AS FormBase com as propriedades visuais
*     TRANSCRITAS do dump do SCX (DataSession 2, 800x600, AutoCenter,
*     BorderStyle 2, Caption, ControlBox .F., ClipControls .F., TitleBar 0,
*     WindowType 1, ShowTips .T.)
*   - propriedades de estado do form: this_cArquivoImagem (equivalente a
*     ThisForm.Imagem do legado, que eh o valor devolvido ao chamador) e
*     this_oFormPai (equivalente a propriedade customizada "parentform" do
*     legado - renomeada pelo PILAR 3 porque "ParentForm" eh propriedade
*     NATIVA de Form no VFP9 e seria sombreada)
*   - Init() / InicializarForm() / Unload() / Destroy() - o ciclo de vida
*   - ConfigurarCabecalho(): a faixa cinza do topo (cnt_4c_Sombra +
*     lbl_4c_LblSombra + lbl_4c_LblTitulo), que eh a unica superficie de
*     agrupamento do legado (SIGIMAGE.cntSombra)
*   - TornarControlesVisiveis(): AddObject nasce com Visible = .F.
*
* As fases 4 a 8 acrescentam, sobre esta casca, os controles que o legado tem
* direto na Form (Shape1, shpEncerrar, cmdGetFrame "Capturar", cmdPreview
* "Visualizar", btnGravar "Gravar", cmdEncerrar "Encerrar") e os eventos
* Activate/Click que acionam o motor de captura ja pronto no SIGIMAGEBO.
*
* FASE 4/8 - SUPERFICIE DE ACAO (os Shapes, os botoes e os Click)
*   - ConfigurarBotoesAcao(): shp_4c_Shape1, shp_4c_ShpEncerrar,
*     cmd_4c_CmdEncerrar "Encerrar", cmd_4c_CmdGetFrame "Capturar",
*     cmd_4c_CmdPreview "Visualizar" e cmd_4c_BtnGravar "Gravar", na MESMA
*     ordem de criacao do SCX (que eh o z-order dos 5px de sobreposicao)
*   - CmdEncerrarClick / CmdGetFrameClick / CmdPreviewClick / BtnGravarClick,
*     cada um ligado por BINDEVENT e delegando ao metodo correspondente do
*     SIGIMAGEBO (DesconectarDriver / CapturarQuadro / IniciarPreview /
*     GravarImagem)
*
*   DESVIO DO ROTEIRO DA FASE, declarado: o roteiro da Fase 4 pede
*   "ConfigurarPaginaLista() com Grid + cnt_4c_Botoes com os 6 botoes CRUD +
*   AlternarPagina()". Este legado NAO TEM nenhuma das tres coisas - o dump
*   (tasks\task824\SIGIMAGE_form_codigo_fonte.txt) tem ZERO
*   "BaseClass: grid", ZERO "BaseClass: pageframe", ZERO AddCursor/pColuna/
*   RecordSource/ControlSource e ZERO controle de entrada; a tela inteira sao
*   os 4 CommandButton acima. Criar PageFrame, Grid e botoes CRUD aqui seria
*   inventar funcionalidade (viola o PILAR 1 e a regra "NUNCA inventar"), e
*   escrever ConfigurarPaginaLista()/AlternarPagina() vazios so para casar com
*   o gate seria o stub disfarcado que a regra de completude proibe. Entregue
*   entao a superficie de acao que o legado DE FATO tem - o mesmo criterio do
*   ramo "layout despachante" da Fase 4 no OrquestradorMigracao.
*
* FASE 7/8 - EVENTOS PRINCIPAIS
*   - Activate(): o evento que LIGA a webcam, pendencia declarada pela Fase 4.
*     Monta a sessao de captura UMA vez ("If (ThisForm.hWindow = 0) /
*     GetFocus() / CreateCaptureWindow / DriverConnect / StartPreview()"),
*     acrescenta ao Caption o sufixo ": Conectado, LxA" ou ": Falha na
*     Conexao", habilita Capturar/Visualizar no sucesso e, na falha, fecha a
*     tela e avisa - a mesma ordem do driverconnect legado. Com ele a tela
*     passa a ter o fluxo completo: conecta ao abrir, Capturar congela,
*     Visualizar religa o preview, Gravar entrega o .jpg, Encerrar desconecta.
*     Consome IniciarSessaoCaptura() e ObterSufixoCaption(), prontos no BO
*     desde a Fase 2.
*   - this_lSessaoIniciada: a trava de uma vez do Activate (o evento dispara a
*     cada foco; sem ela o sufixo do Caption se repetiria a cada volta).
*
*   DESVIO DO ROTEIRO DA FASE, declarado: o roteiro da Fase 7 pede os quatro
*   handlers Btn<Verbo>Click da barra CRUD (os verbos Incluir, Alterar,
*   Visualizar e Excluir). Este legado NAO TEM nenhum desses quatro botoes - o
*   dump tem ZERO "frmcadastro", ZERO "Grupo_Op", ZERO pcEscolha e ZERO
*   cmd<Verbo> correspondente; a tela inteira sao os
*   QUATRO CommandButton Encerrar / Capturar / Visualizar / Gravar, e o
*   "Visualizar" aqui eh o preview AO VIVO da webcam
*   (cmdPreview.Click = "ThisForm.StartPreview()"), nao a visualizacao de um
*   registro. Criar os quatro BtnXxxClick seria inventar CRUD que o legado nao
*   tem (viola o PILAR 1 e a regra "NUNCA inventar") ou escrever quatro
*   metodos vazios (proibido pela regra de completude). Entregues entao os
*   eventos principais que o legado DE FATO tem: os quatro Click (Fase 4) mais
*   o Activate (esta fase) - o mesmo criterio do ramo "legado sem botao CRUD
*   algum" que o gate da Fase 7 do OrquestradorMigracao ja aplica.
*
* FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
*   - FecharDialogo(): o FUNIL UNICO de saida da tela, que fecha com Hide() e
*     NAO com Release(). Antes desta fase os dois caminhos de saida
*     (CmdEncerrarClick e o ramo de falha do Activate) faziam THIS.Release(),
*     transcrevendo o "Thisform.Release" legado ao pe da letra - e isso
*     DESTRUIA o objeto, quebrando o proprio contrato declarado no bloco
*     CHAMADA abaixo: medido no VFP9, depois de Release() a variavel do
*     chamador vira VARTYPE "X" e a leitura seguinte estoura "<var> is not an
*     object". O legado nao tinha esse problema porque entregava o resultado
*     pelo RETURN do Unload ("DO form SigImage TO lcFigura", visto no
*     SIGCDPRO), caminho inalcancavel para quem abre com CREATEOBJECT +
*     Show(). Hide() em form modal tambem devolve o Show(), entao para o
*     usuario a tela fecha igual (PILAR 1 preservado); muda so o tempo de vida
*     do objeto (PILAR 3). Eh o desenho que o projeto JA adota em
*     classes\formbuscaauxiliar.prg.
*   - ConfigurarTimerFechamento() / AgendarFechamentoPorFalha() /
*     TimerFechaPorFalha(): o ramo de FALHA de conexao do Activate nao pode
*     fechar a tela na hora. MEDIDO no VFP9 em 2026-12-04 com form modal
*     sintetico e checkpoints em arquivo (automation\
*     ProbeF8Task824HideActivate.prg e ProbeF8Task824TimerHide.prg):
*       Hide() DENTRO do Activate  -> Show() NAO volta, o laco modal segue
*                                     rodando com a tela invisivel e o
*                                     processo PENDURA (sem erro, sem dialogo);
*       Hide() em Timer armado
*       pelo Activate              -> Show() volta, objeto vivo (VARTYPE "O"),
*                                     Visible = .F.; e um segundo Show() na
*                                     mesma instancia dispara Activate de novo.
*     O legado escapa disso porque usa Release(), que destroi o objeto e
*     encerra o laco - e eh exatamente o Release() que esta tela nao pode dar.
*     Entao o fechamento por falha eh AGENDADO num Timer invisivel
*     (AddObject + BINDEVENT, padrao do FormSigOpZom/Formsigopcgb), e a ordem
*     do legado fica preservada: fecha primeiro, avisa depois. Timer eh
*     MECANISMO, nao superficie - nao desenha nada e nasce desarmado.
*   - QueryUnload(): a OUTRA METADE obrigatoria do contrato de Hide().
*     Closable continua .T. mesmo com TitleBar = 0 + ControlBox = .F.: nao ha
*     [X] para clicar, mas o Alt+F4 fecha - e sem este override o VFP
*     DESTRUIRIA o form por esse caminho, fazendo o Release() do chamador
*     estourar. Leva ao MESMO funil e termina em NODEFAULT, como o
*     formbuscaauxiliar. NODEFAULT nao tranca a tela: Form.Release() nao
*     levanta QueryUnload, vai direto ao Destroy - quem destroi segue sendo
*     quem criou.
*   - O funil tambem ADIANTA o que o Destroy fazia. Com Hide() o Destroy so
*     roda quando o chamador liberar, e o legado libera a webcam ao FECHAR
*     (Destroy = ThisForm.ReleaseCaptureWindow): sem adiantar, a camera
*     ficaria presa ao processo depois de a tela sair da frente. Entao
*     FecharDialogo() espelha o resultado e chama LiberarJanelaCaptura() ANTES
*     do Hide(); o Destroy mantem os dois como rede de seguranca (ambos
*     idempotentes).
*   - LimparCampos(): reset de sessao, override do hook de FormBase. Nao vem
*     do legado - vem da consequencia do Hide(): o form legado eh modal e
*     MORRE a cada uso, o novo sobrevive ao fechamento para o chamador ler o
*     resultado, entao um segundo Show() na MESMA instancia encontraria
*     this_lSessaoIniciada ja ligado, o Activate nao remontaria sessao nenhuma
*     e o preview ficaria preto SEM erro e SEM log. Zera o arquivo, devolve o
*     Caption ao texto base (senao o sufixo ": Conectado, LxA" se acumularia a
*     cada reabertura) e rearma a trava.
*   - BOParaForm(): FONTE UNICA do espelho BO -> Form do caminho do .jpg, que
*     estava duplicado e DIVERGENTE - incondicional no BtnGravarClick e so-se-
*     vazio no Destroy. Agora os tres pontos (Gravar, o funil de saida e o
*     Destroy) passam pela mesma linha.
*   - this_cCaptionBase: o Caption base, guardado antes de o Activate
*     acrescentar o sufixo, para o LimparCampos() ter a que voltar.
*
*   DESVIO DO ROTEIRO DA FASE, declarado: o roteiro da Fase 8 pede
*   BtnBuscarClick / BtnEncerrarClick / BtnSalvarClick / BtnCancelarClick,
*   FormParaBO, HabilitarCampos, CarregarLista e AjustarBotoesPorModo. Nenhum
*   dos oito se aplica a este legado, e o motivo eh o mesmo das Fases 4 e 7 -
*   o dump (tasks\task824\SIGIMAGE_form_codigo_fonte.txt) tem ZERO
*   "BaseClass: grid", ZERO "BaseClass: pageframe", ZERO "frmcadastro", ZERO
*   AddCursor / pColuna / RecordSource / ControlSource e ZERO controle de
*   entrada (os unicos BaseClass sao form, container, label x2, shape x2 e
*   commandbutton x4):
*     - CarregarLista popula a grade da pagina Lista - nao existe lista nem
*       grade nesta tela;
*     - FormParaBO transfere CAMPO da tela para o BO - nao existe um unico
*       campo de entrada, e o BO nao recebe valor digitado nenhum (o caminho
*       do .jpg eh PRODUZIDO pelo BO, por isso so ha o sentido BOParaForm);
*     - BtnCancelarClick eh o Cancelar da Page2 de Dados, e BtnSalvarClick /
*       BtnBuscarClick sao a barra CRUD - a tela nao tem Page2, nem modo de
*       edicao cancelavel, nem busca; os quatro botoes do legado sao Capturar/
*       Visualizar/Gravar/Encerrar e os quatro Click deles estao entregues
*       desde a Fase 4;
*     - BtnEncerrarClick eh o nome canonico do botao de saida, e o deste
*       legado se chama cmdEncerrar: o handler dele eh o CmdEncerrarClick ja
*       entregue, nomeado pelo objeto do dump (PILAR 1);
*     - HabilitarCampos / AjustarBotoesPorModo ligariam e DESLIGARIAM a
*       superficie conforme o modo. O legado so LIGA ("STORE .T. TO
*       cmdGetFrame.Enabled, cmdPreview.Enabled" quando conecta) e, quando a
*       conexao falha, FECHA a tela - nao existe estado em que a tela fique
*       visivel com botao desabilitado. Criar o par obrigaria a inventar esse
*       estado (viola o PILAR 1) e cairia no Pattern #99: CommandButton
*       standalone com .Picture e Themes = .F. NAO desenha o icone com
*       Enabled = .F., e os botoes ficariam sem imagem. As duas linhas de
*       Enabled continuam no Activate, onde o legado as tem, e esse eh o unico
*       ponto que as escreve - funil de um unico call site seria indirecao sem
*       ganho.
*   PROVAS desta fase (reexecutaveis, vfp9.exe -T, checkpoints em arquivo):
*     automation\ProbeF8Task824HideActivate.prg   - Hide() dentro do Activate
*                                                   PENDURA o laco modal
*     automation\ProbeF8Task824TimerHide.prg      - Hide() em Timer devolve o
*                                                   Show(); QueryUnload + Hide +
*                                                   NODEFAULT sob WM_CLOSE
*                                                   mantem o objeto vivo
*     automation\ProbeF8Task824TimerBindevent.prg - AddObject + BINDEVENT no
*                                                   evento "Timer" dispara
*                                                   durante o modal
*     automation\ProbeF8Task824Instanciacao.prg   - Init, escopo dos metodos,
*                                                   Timer nascendo desarmado e o
*                                                   contrato de retorno
*     automation\ProbeF8Task824Fechamento.prg     - os tres caminhos de saida
*                                                   com a tela EXIBIDA (Alt+F4,
*                                                   Encerrar e reabertura)
*     automation\ControleNegativoF8Task824.prg    - subclasse com o QueryUnload
*                                                   DESFEITO: o Alt+F4 destroi o
*                                                   form e tanto a leitura do
*                                                   resultado quanto o Release()
*                                                   do chamador falham com
*                                                   "LOF is not an object"
*
*   Criar qualquer um dos oito seria inventar superficie que o legado nao tem
*   (viola o PILAR 1 e a regra "NUNCA inventar") ou escrever metodo vazio
*   (proibido pela regra de completude). Entregue entao a consolidacao que a
*   tela DE FATO precisa - o funil de saida, o contrato de retorno ao chamador
*   e as duas fontes unicas acima -, o mesmo criterio do ramo "layout
*   despachante" da Fase 8 no OrquestradorMigracao.
*
* O ESTADO DA CAPTURA NAO MORA AQUI: as 6 propriedades customizadas do form
* legado (hwindow, hcapture, capwidth, capheight, capoverlay, imagem) e os 11
* metodos de conversa com a webcam (buf2dword, msg, createcapturewindow,
* driverconnect, driverdisconnect, iscaptureconnected, getcapturedimensions,
* getframe, startpreview, stoppreview, releasecapturewindow) sao REGRA DE
* NEGOCIO e vivem no SIGIMAGEBO (PILAR 3). O Form so liga botao a metodo e
* cuida de Caption, Enabled e Release.
*
* CHAMADA (quem abre eh quem LIBERA - a tela nao se destroi):
*   loForm = CREATEOBJECT("FormSIGIMAGE")            && sem form chamador
*   loForm = CREATEOBJECT("FormSIGIMAGE", THISFORM)  && com form chamador
*   loForm.Show()                                    && modal: so volta ao fechar
*   lcArquivo = loForm.ObterArquivoImagem()          && caminho do .jpg gravado
*
*   A tela fecha com Hide() (ver FecharDialogo, Fase 8), entao o objeto
*   SOBREVIVE ao fechamento DE PROPOSITO: eh a unica forma de o chamador ler o
*   resultado, porque o "Return(ThisForm.Imagem)" do Unload legado so chega a
*   quem abre com "DO FORM ... TO" - forma que o sistema novo nao usa. Sem o
*   Release() final o objeto VAZA, levando consigo a datasession privada. O
*   chamador confere o arquivo como o SIGCDPRO legado confere:
*   "IF !EMPTY(lcArquivo) AND FILE(lcArquivo)".
*==============================================================================

DEFINE CLASS FormSIGIMAGE AS FormBase

    *--------------------------------------------------------------------------
    * PROPRIEDADES VISUAIS - TRANSCRITAS do dump do SCX legado
    * (secao "PROPRIEDADES DE: SIGIMAGE" de
    *  tasks\task824\SIGIMAGE_form_codigo_fonte.txt)
    *
    * ControlBox eh declarado ANTES de TitleBar de proposito: no VFP9 a barra
    * de titulo so pode ser suprimida (TitleBar = 0) com a caixa de controle
    * desligada. Com TitleBar = 0 o form NAO tem [X] - a saida eh o botao
    * Encerrar do legado, exatamente como na tela original.
    *--------------------------------------------------------------------------
    DataSession  = 2
    ShowWindow = 1
    Height       = 600
    Width        = 800
    AutoCenter   = .T.
    BorderStyle  = 2
    ShowTips     = .T.
    ClipControls = .F.
    ControlBox   = .F.
    TitleBar     = 0
    WindowType   = 1
    Caption      = "Captura de Imagem"

    *--------------------------------------------------------------------------
    * ESTADO DO FORM
    *
    * this_cArquivoImagem espelha ThisForm.Imagem do legado. O legado devolve
    * esse valor pelo "Return(ThisForm.Imagem)" do Unload; aqui o Unload faz o
    * mesmo, e ObterArquivoImagem() expoe o valor para o chamador que abre a
    * tela com CREATEOBJECT + Show() (nessa forma o retorno do Unload nao
    * chega a quem chamou). Nao se le o BO depois do fechamento porque o
    * Destroy ja liberou a referencia.
    *
    * this_oFormPai eh a propriedade customizada "parentform" do legado
    * (RESERVED3/ClassInfo do SCX), usada pela linha "ThisForm.ParentForm.
    * Enabled = .t." do cmdEncerrar.Click - que no legado esta COMENTADA.
    * Renomeada pelo PILAR 3: "ParentForm" eh propriedade NATIVA de Form no
    * VFP9 e reusar o nome sombrearia a nativa.
    *--------------------------------------------------------------------------
    this_cArquivoImagem = ""        && legado: ThisForm.Imagem
    this_oFormPai       = .NULL.    && legado: ThisForm.parentform

    *--------------------------------------------------------------------------
    * this_lSessaoIniciada - trava de UMA VEZ do PROCEDURE Activate.
    *
    * O Activate dispara TODA vez que a tela volta ao foco, e o legado se
    * protege disso com o guard "If (ThisForm.hWindow = 0)" - o corpo dele
    * (GetFocus / CreateCaptureWindow / DriverConnect / StartPreview) roda uma
    * unica vez por sessao. O guard equivalente ja existe DENTRO do
    * IniciarSessaoCaptura() do BO, mas ele nao basta para o FORM: o Activate
    * tambem ACRESCENTA o sufixo ao Caption, e sem trava propria o Caption
    * cresceria a cada foco (": Conectado, 640x480: Conectado, 640x480...").
    *--------------------------------------------------------------------------
    this_lSessaoIniciada = .F.      && legado: o guard "If (ThisForm.hWindow = 0)"

    *--------------------------------------------------------------------------
    * this_lSessaoEncerrada - .T. depois de o funil (FecharDialogo) ter fechado
    * uma sessao que estava VIVA.
    *
    * Eh o que separa, no Activate, "o foco apenas voltou dentro do mesmo
    * Show()" de "o chamador deu Show() de novo na MESMA instancia". O legado
    * nao precisa da distincao porque a tela dele eh destruida a cada uso; esta
    * sobrevive ao fechamento de proposito, para o chamador poder ler o
    * resultado (ver o bloco CHAMADA no cabecalho).
    *
    * Fica .T. SO quando havia sessao montada. Fechamento por FALHA de conexao
    * nao liga a flag - se ligasse, o Activate trataria a falha como reabertura
    * e tentaria conectar outra vez dentro do mesmo Show().
    *--------------------------------------------------------------------------
    this_lSessaoEncerrada = .F.

    *--------------------------------------------------------------------------
    * this_cFalhaPendente - mensagem de falha de conexao que o Activate deixa
    * para o Timer exibir.
    *
    * Existe porque o fechamento por falha eh AGENDADO: Hide() chamado de
    * dentro do Activate de um form modal PENDURA o laco modal (medido - ver
    * AgendarFechamentoPorFalha), entao o aviso e o Hide() saem do Activate e
    * vao para o handler do Timer, que precisa de algum lugar por onde receber
    * o texto.
    *--------------------------------------------------------------------------
    this_cFalhaPendente = ""

    *--------------------------------------------------------------------------
    * this_cCaptionBase - o Caption SEM o sufixo que o Activate acrescenta.
    *
    * O legado nao precisa dele: a tela dele morre a cada uso, entao o Caption
    * nasce limpo sempre. Aqui, com Hide(), o LimparCampos() de uma reabertura
    * precisa de um texto base a que voltar - senao o sufixo
    * ": Conectado, 640x480" se acumularia a cada Show() na mesma instancia.
    *
    * Preenchido no InicializarForm, a partir do Caption declarado na classe.
    *--------------------------------------------------------------------------
    this_cCaptionBase = ""

    *==========================================================================
    * Init - Recebe o form chamador (opcional) e repassa para FormBase.Init(),
    * que chama InicializarForm() atraves do DODEFAULT().
    *
    * O Init legado tambem zera Imagem/hWindow/hCapture/capWidth/capHeight/
    * capOverlay e propaga o Caption para os dois labels da faixa. O zeramento
    * eh feito pelo SIGIMAGEBO.Init (que chama LimparDados()) e a propagacao do
    * Caption acontece em ConfigurarCabecalho(), logo abaixo.
    *
    * PCOUNT() guarda a leitura do parametro: argumento omitido nao eh "vazio",
    * eh INEXISTENTE, e VARTYPE sobre ele continua devolvendo "L".
    *==========================================================================
    PROCEDURE Init(par_oFormPai)
        IF PCOUNT() >= 1 AND VARTYPE(par_oFormPai) = "O"
            THIS.this_oFormPai = par_oFormPai
        ELSE
            THIS.this_oFormPai = .NULL.
        ENDIF

        THIS.this_cTituloForm = "Captura de Imagem"

        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    * InicializarForm - Instancia o Business Object, aplica o fundo do legado e
    * cria a estrutura base (faixa do cabecalho).
    *
    * RETORNO: .T. sucesso / .F. falha. Devolver .F. faz o CREATEOBJECT do
    * chamador devolver .F. logico e a tela NAO abrir, por isso so se devolve
    * .F. quando a tela realmente nao tem como funcionar - aqui, sem o BO nao
    * existe motor de captura nenhum.
    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        THIS.this_oBusinessObject = CREATEOBJECT("SIGIMAGEBO")

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            MsgErro("Falha ao criar SIGIMAGEBO - a captura de imagem n" + ;
                CHR(227) + "o pode ser iniciada.", "Erro")
        ELSE
            *-- Caption base ANTES de qualquer sufixo (o Activate concatena
            *-- ": Conectado, LxA" ou ": Falha na Conexao"); eh a ele que o
            *-- LimparCampos() devolve o titulo numa reabertura
            THIS.this_cCaptionBase = THIS.Caption

            *-- Estado inicial da sessao: arquivo vazio e trava rearmada, como
            *-- o "ThisForm.Imagem = []" + zeramento dos handles do Init legado
            THIS.LimparCampos()

            *-- Picture = ..\framework\imagens\new_background.jpg no legado -
            *-- caminho resolvido via gc_4c_CaminhoFramework (CLAUDE.md regra
            *-- #27 / Pattern #170 - NUNCA gc_4c_CaminhoBase + "Framework\...")
            IF TYPE("gc_4c_CaminhoFramework") = "C" AND ;
               FILE(gc_4c_CaminhoFramework + "imagens\new_background.jpg")
                THIS.Picture = gc_4c_CaminhoFramework + "imagens\new_background.jpg"
            ENDIF

            *-- Faixa cinza do topo (SIGIMAGE.cntSombra do legado). Eh o
            *-- PRIMEIRO AddObject da tela: os controles de acao do legado
            *-- ficam em Top = 3..9, DENTRO da area da faixa (Top 0, Height
            *-- 80), e so aparecem se criados DEPOIS dela (CLAUDE.md regra #11)
            THIS.ConfigurarCabecalho()

            *-- Shapes e os quatro botoes de acao que o legado cria DIRETO na
            *-- Form (Capturar / Visualizar / Gravar / Encerrar). DEPOIS do
            *-- cabecalho, de proposito: eles ficam em Top = 3..9, isto eh,
            *-- dentro da area da faixa, e sao criados por ultimo para
            *-- desenhar POR CIMA dela (CLAUDE.md regra #11)
            THIS.ConfigurarBotoesAcao()

            *-- Timer invisivel de fechamento agendado (nao existe no legado -
            *-- eh mecanismo, ver AgendarFechamentoPorFalha)
            THIS.ConfigurarTimerFechamento()

            *-- AddObject cria todo controle com Visible = .F.
            THIS.TornarControlesVisiveis(THIS)

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ConfigurarCabecalho - Faixa cinza do topo, TRANSCRITA do dump do SCX:
    *
    *   cntSombra  Top 0   Left 0  Width 800 Height 80 BackColor 100,100,100
    *                                                  BorderWidth 0
    *   lblSombra  Top 25  Left 10 Width 769 Height 40 ForeColor 0,0,0
    *   lblTitulo  Top 24  Left 10 Width 769 Height 46 ForeColor 255,255,255
    *   ambos      Tahoma 18 bold, Alignment 0, BackStyle 0, WordWrap .T.
    *
    * Os dois labels formam o efeito de sombra: o preto fica 1px MAIS ABAIXO
    * (Top 25) que o branco (Top 24) e eh criado ANTES, para o branco desenhar
    * por cima. O Caption dos dois vem do Caption do form, como no PROCEDURE
    * Init legado ("ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption") -
    * por isso o "Cadastro de Testes" que o SCX traz de design-time nao eh
    * transcrito: no legado ele nunca chega a aparecer.
    *
    * AutoSize = .F. explicito com Width E Height transcritos: AutoSize eh
    * no-op em Label criado por AddObject e, com WordWrap = .T., DESCARTA a
    * Height e corta a segunda linha (CLAUDE.md regra #23 / Pattern #98).
    *
    * O ForeColor branco do lbl_4c_LblTitulo eh legitimo (CLAUDE.md regra #12):
    * o container eh OPACO e escuro (BackStyle = 1 + BackColor 100,100,100).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
        *-- Container da faixa (opaco - eh ele que pinta o cinza)
        THIS.AddObject("cnt_4c_Sombra", "Container")
        WITH THIS.cnt_4c_Sombra
            .Top           = 0
            .Left          = 0
            .Width         = THIS.Width
            .Height        = 80
            .BackStyle     = 1
            .BackColor     = RGB(100, 100, 100)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- Sombra (preta, 1px abaixo do titulo - criada ANTES)
        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
            .AutoSize      = .F.
            .Top           = 25
            .Left          = 10
            .Width         = 769
            .Height        = 40
            .FontName      = "Tahoma"
            .FontSize      = 18
            .FontBold      = .T.
            .FontUnderline = .F.
            .Alignment     = 0
            .BackStyle     = 0
            .WordWrap      = .T.
            .ForeColor     = RGB(0, 0, 0)
            .Caption       = THIS.Caption
            .Visible       = .T.
        ENDWITH

        *-- Titulo (branco sobre o cinza do container opaco)
        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
            .AutoSize    = .F.
            .Top         = 24
            .Left        = 10
            .Width       = 769
            .Height      = 46
            .FontName    = "Tahoma"
            .FontSize    = 18
            .FontBold    = .T.
            .Alignment   = 0
            .BackStyle   = 0
            .WordWrap    = .T.
            .ForeColor   = RGB(255, 255, 255)
            .Caption     = THIS.Caption
            .ToolTipText = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarBotoesAcao - Os controles que o legado tem DIRETO na Form: os
    * dois Shapes decorativos e os quatro botoes de acao.
    *
    * TRANSCRITO do dump do SCX (secao "PROPRIEDADES DE: SIGIMAGE.<objeto>"),
    * com Width/Height vindos da CLASSE fwbtng (framework.vcx) - o SCX legado
    * NAO declara esses dois, e inventar numero aqui seria desvio do PILAR 1
    * (CLAUDE.md regra #54; docs\FRAMEWORK_class_codigo_fonte.txt):
    *
    *   fwbtng : Height 100, Width 80, Comic Sans MS 8 bold italic,
    *            WordWrap .T., MousePointer 15, ForeColor 90,90,90,
    *            BackColor 255,255,255, Themes .F.
    *
    *   Shape1       Top  9  Left 444  253x110  BackStyle 0  BorderStyle 0
    *   shpEncerrar  Top  9  Left 701   90x110  BackStyle 0  BorderStyle 0
    *   cmdGetFrame  Top  3  Left 500  "Capturar"    geral_pasta_60.jpg
    *   cmdPreview   Top  3  Left 575  "Visualizar"  geral_lupa_60.jpg
    *   btnGravar    Top  3  Left 650  "Gravar"      cadastro_salvar_60.jpg
    *   cmdEncerrar  Top  3  Left 725  "Encerrar"    cadastro_sair_60.jpg
    *                                                Cancel .T.  TabIndex 1
    *
    * ORDEM DE CRIACAO = ordem dos objetos no SCX (Shape1, shpEncerrar,
    * cmdEncerrar, cmdGetFrame, cmdPreview, btnGravar). Nao eh detalhe: entre
    * irmaos criados por AddObject o ULTIMO desenha por cima, e os botoes se
    * SOBREPOEM 5px (Left 500/575/650/725 com Width 80 da classe). Mantendo a
    * ordem do legado, o recorte de 5px cai exatamente onde cai na tela
    * original - sobreposicao HERDADA do SCX, que o PILAR 1 manda reproduzir e
    * nao "consertar" (CLAUDE.md regra #28). Pelo mesmo motivo o Encerrar
    * termina em 805 contra Form.Width = 800: o legado tambem perde esses 5px
    * na borda, e o botao continua visivel e clicavel nos outros 75px.
    *
    * Os Shapes vem ANTES dos botoes porque sao a moldura do bloco. Com
    * BackStyle 0 + BorderStyle 0 eles nao pintam nada (o BorderColor
    * 136,189,188 que o SCX declara nao chega a ser desenhado), entao
    * transcreve-los eh fidelidade de ESTRUTURA, nao de pixel - e criados
    * primeiro eles nao ficam por cima capturando o clique dos botoes.
    *
    * Este metodo roda DEPOIS de ConfigurarCabecalho(): os botoes ficam em
    * Top = 3 e os Shapes em Top = 9, isto eh, DENTRO da area da faixa cinza
    * (cnt_4c_Sombra, Top 0 / Height 80). Invertida a ordem, a faixa COBRE os
    * quatro botoes (CLAUDE.md regra #11 / Pattern #195).
    *
    * Themes = .F. eh o valor da classe fwbtng e o canonico do projeto para
    * CommandButton standalone com Picture: medido no VFP9, Themes = .T. NAO
    * faz o icone aparecer em botao desabilitado e ainda IGNORA o BackColor,
    * pintando o botao com o gradiente cinza do tema (erro385).
    *
    * PicturePosition = 13 (icone centralizado ACIMA do caption) eh o
    * rendering canonico dos botoes do Framework (docs\
    * framework_frmcadastro_layout.md; Pattern #92 normaliza para 13). A
    * classe fwbtng nao declara a propriedade e, sem ela, o VFP desenha o
    * icone a ESQUERDA do texto - o que nao cabe em 80px com WordWrap ligado.
    *
    * NAO se aplica aqui o bloco canonico de saida cnt_4c_Saida/Left 917
    * (CLAUDE.md regra #10): ele vale para form CRUD, e 917 ficaria fora de um
    * form de 800px. O Encerrar deste legado eh um CommandButton SOLTO na Form,
    * entao o Left vem do DUMP (725), nunca o 5 relativo ao container
    * (regra #53).
    *
    * Os nomes dos objetos seguem tasks\task824\mapeamento.json - eh dele que o
    * ValidarUIFidelity monta os caminhos do lado migrado.
    *
    * Os Click vao por BINDEVENT para metodos PUBLIC do form: BINDEVENT ignora
    * delegate PROTECTED em silencio (CLAUDE.md regra #3).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesAcao()
        *-- gc_4c_CaminhoIcones resolve vbmp\, onde os quatro .jpg do legado
        *-- existem (conferidos um a um). NUNCA remontar de gc_4c_CaminhoBase
        *-- (CLAUDE.md regra #27 / Pattern #170); e NUNCA chutar o nome do
        *-- arquivo - .Picture inexistente falha em SILENCIO, sem erro de
        *-- compilacao, sem erro de runtime e sem log (regra #25). O caminho eh
        *-- atribuido SEM guard de TYPE()/FILE(), como no canonico (FormCor,
        *-- FormSigOpDoc): guard ali so transforma icone ausente em tela muda -
        *-- e foi o que deixou os 6 botoes do FormSigPrGlp sem icone por meses.

        *----------------------------------------------------------------------
        * Shape1 - moldura do bloco Capturar / Visualizar / Gravar
        *----------------------------------------------------------------------
        THIS.AddObject("shp_4c_Shape1", "Shape")
        WITH THIS.shp_4c_Shape1
            .Top         = 9
            .Left        = 444
            .Width       = 253
            .Height      = 110
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(136, 189, 188)
            .Visible     = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * shpEncerrar - moldura do bloco Encerrar
        *----------------------------------------------------------------------
        THIS.AddObject("shp_4c_ShpEncerrar", "Shape")
        WITH THIS.shp_4c_ShpEncerrar
            .Top         = 9
            .Left        = 701
            .Width       = 90
            .Height      = 110
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(136, 189, 188)
            .Visible     = .T.
        ENDWITH

        *----------------------------------------------------------------------
        * cmdEncerrar - desconecta o driver e fecha a tela.
        * Cancel = .T. faz o ESC acionar este botao, como no legado - e eh a
        * UNICA saida da tela, porque o form nao tem [X] (TitleBar = 0).
        *----------------------------------------------------------------------
        THIS.AddObject("cmd_4c_CmdEncerrar", "CommandButton")
        WITH THIS.cmd_4c_CmdEncerrar
            .Top             = 3
            .Left            = 725
            .Width           = 80
            .Height          = 100
            .FontName        = "Comic Sans MS"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .WordWrap        = .T.
            .AutoSize        = .F.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes           = .T.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .PicturePosition = 13
            .Caption         = "Encerrar"
            .Cancel          = .T.
            .TabIndex        = 1
            .Visible         = .T.
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
        ENDWITH
        BINDEVENT(THIS.cmd_4c_CmdEncerrar, "Click", THIS, "CmdEncerrarClick")

        *----------------------------------------------------------------------
        * cmdGetFrame "Capturar" - congela o quadro corrente da webcam
        * (WM_CAP_GRAB_FRAME), sem gravar arquivo
        *----------------------------------------------------------------------
        THIS.AddObject("cmd_4c_CmdGetFrame", "CommandButton")
        WITH THIS.cmd_4c_CmdGetFrame
            .Top             = 3
            .Left            = 500
            .Width           = 80
            .Height          = 100
            .FontName        = "Comic Sans MS"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .WordWrap        = .T.
            .AutoSize        = .F.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes           = .T.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .PicturePosition = 13
            .Caption         = "Capturar"
            .Visible         = .T.
            .Picture         = gc_4c_CaminhoIcones + "geral_pasta_60.jpg"
        ENDWITH
        BINDEVENT(THIS.cmd_4c_CmdGetFrame, "Click", THIS, "CmdGetFrameClick")

        *----------------------------------------------------------------------
        * cmdPreview "Visualizar" - religa o preview ao vivo da webcam
        *----------------------------------------------------------------------
        THIS.AddObject("cmd_4c_CmdPreview", "CommandButton")
        WITH THIS.cmd_4c_CmdPreview
            .Top             = 3
            .Left            = 575
            .Width           = 80
            .Height          = 100
            .FontName        = "Comic Sans MS"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .WordWrap        = .T.
            .AutoSize        = .F.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes           = .T.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .PicturePosition = 13
            .Caption         = "Visualizar"
            .Visible         = .T.
            .Picture         = gc_4c_CaminhoIcones + "geral_lupa_60.jpg"
        ENDWITH
        BINDEVENT(THIS.cmd_4c_CmdPreview, "Click", THIS, "CmdPreviewClick")

        *----------------------------------------------------------------------
        * btnGravar "Gravar" - grava o quadro em .jpg; eh o botao que produz o
        * valor devolvido ao form chamador
        *----------------------------------------------------------------------
        THIS.AddObject("cmd_4c_BtnGravar", "CommandButton")
        WITH THIS.cmd_4c_BtnGravar
            .Top             = 3
            .Left            = 650
            .Width           = 80
            .Height          = 100
            .FontName        = "Comic Sans MS"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .WordWrap        = .T.
            .AutoSize        = .F.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes           = .T.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .PicturePosition = 13
            .Caption         = "Gravar"
            .Visible         = .T.
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
        ENDWITH
        BINDEVENT(THIS.cmd_4c_BtnGravar, "Click", THIS, "BtnGravarClick")
    ENDPROC

    *==========================================================================
    * TornarControlesVisiveis - Torna visiveis, recursivamente, os controles
    * criados por AddObject (que nascem com Visible = .F.).
    *
    * PEMSTATUS guarda cada atribuicao porque nem toda classe base tem Visible
    * (Column de Grid, por exemplo). A recursao desce em qualquer objeto com
    * ControlCount; nao ha PageFrame nesta tela (layout flat), por isso nao ha
    * laco sobre Pages.
    *==========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto

        IF VARTYPE(par_oContainer) != "O"
            RETURN
        ENDIF

        IF !PEMSTATUS(par_oContainer, "ControlCount", 5)
            RETURN
        ENDIF

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                IF PEMSTATUS(loc_oObjeto, "Visible", 5)
                    loc_oObjeto.Visible = .T.
                ENDIF

                IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                    THIS.TornarControlesVisiveis(loc_oObjeto)
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *==========================================================================
    * Activate - PROCEDURE Activate do legado, que eh o evento que LIGA a
    * webcam. Sem ele os quatro botoes existem e respondem, mas nao ha sessao
    * de captura nenhuma: o preview fica preto e Capturar/Gravar nao produzem
    * imagem.
    *
    *   If (ThisForm.hWindow = 0)
    *       Declare Integer GetFocus In User32
    *       ThisForm.hWindow = GetFocus()
    *       ThisForm.CreateCaptureWindow
    *       ThisForm.DriverConnect
    *       ThisForm.StartPreview()
    *   EndIf
    *
    * As quatro chamadas estao encapsuladas em IniciarSessaoCaptura() do BO,
    * que as faz na MESMA ordem (PILAR 3 - a conversa com a avicap32/user32 eh
    * regra de negocio e nao mora no Form). O que sobra aqui eh so interface, e
    * eh exatamente o que o driverconnect legado fazia de interface:
    *
    *   IF ThisForm.IsCaptureConnected()
    *       STORE .T. TO ThisForm.cmdGetFrame.Enabled, ThisForm.cmdPreview.Enabled
    *       ThisForm.Caption = ThisForm.Caption + ": Conectado, LxA"
    *   ELSE
    *       ThisForm.Caption = ThisForm.Caption + ": Falha na Conexao"
    *       Thisform.Release()
    *       =MessageBox([Falha na Conexao com a Webcam], 0+64, [Atencao], 1000)
    *   ENDIF
    *
    * O Caption eh concatenado nos DOIS ramos e ANTES de decidir fechar, na
    * ordem do legado - ObterSufixoCaption() devolve o sufixo de sucesso ou o
    * de falha conforme o estado da sessao. Os dois labels da faixa NAO sao
    * reatualizados, igual ao legado: eles receberam o Caption no
    * ConfigurarCabecalho (o Init legado) e o sufixo nunca chega a eles - e
    * como TitleBar = 0, ele nao aparece em lugar nenhum da tela. Reatualizar
    * os labels mostraria na faixa um texto que a tela original nao mostra
    * (PILAR 1).
    *
    * O Release FORA do IF de sucesso e ANTES da mensagem reproduz a ordem do
    * legado: a tela se fecha e so depois o aviso aparece. Nao se toca em
    * controle algum nesse ramo - o objeto esta em destruicao.
    *
    * DUAS divergencias deliberadas, ambas na mensagem de falha:
    *   - MsgAviso (icone 48) no lugar do MESSAGEBOX com icone 64: MESSAGEBOX
    *     direto eh proibido no projeto, e MsgAviso eh o canonico para falha
    *     que nao eh excecao tecnica (MsgErro traria "Fechar Aplicacao", que
    *     aqui assustaria sem motivo - webcam ausente nao eh erro do sistema).
    *   - o timeout de 1000 ms do legado se perde: nenhum helper de
    *     messages.prg aceita timeout, entao o aviso espera o OK. O usuario ve
    *     a MESMA mensagem; so nao a ve desaparecer sozinha.
    *
    * NAO ha DODEFAULT(): FormBase nao define Activate, e o Activate nativo de
    * Form nao tem comportamento a preservar (mesmo padrao do FormSigMvExp).
    *
    * As duas linhas de Enabled reproduzem o STORE do legado. Sao no-op nas
    * duas pontas - a classe fwbtng do framework NAO declara Enabled = .F.
    * (conferido em docs\FRAMEWORK_class_codigo_fonte.txt) e os dois botoes
    * tambem nascem habilitados aqui -, e justamente por isso os botoes NAO
    * sao criados desabilitados: fazer isso inventaria um estado que a tela
    * original nao tem e cairia no Pattern #99 (CommandButton standalone com
    * .Picture e Themes = .F. nao desenha o icone quando Enabled = .F., e os
    * botoes ficariam sem imagem ate a webcam conectar).
    *==========================================================================
    PROCEDURE Activate()
        LOCAL loc_lConectado, loc_cFalha, loc_oErro

        *-- Trava de uma vez (o guard "If ThisForm.hWindow = 0" do legado),
        *-- ampliada para o ciclo de vida do Hide(): o legado MORRE a cada uso,
        *-- esta tela sobrevive ao fechamento, entao ha dois casos a separar.
        *--   this_lSessaoEncerrada = .F. -> ainda o MESMO Show(); o foco so
        *--     voltou (ou a conexao falhou e a tela ja esta se fechando). Nada
        *--     a fazer, exatamente como o guard do legado.
        *--   this_lSessaoEncerrada = .T. -> o funil fechou uma sessao que
        *--     estava viva e o chamador deu Show() de novo na MESMA instancia.
        *--     Sem o reset, IniciarSessaoCaptura() veria o hWindow do BO ainda
        *--     preenchido, nao remontaria nada e a tela abriria com preview
        *--     preto, SEM erro e SEM log.
        *-- RETURN bare FORA de qualquer TRY (CLAUDE.md regra #1).
        IF THIS.this_lSessaoIniciada
            IF !THIS.this_lSessaoEncerrada
                RETURN
            ENDIF

            THIS.LimparCampos()
        ENDIF

        *-- Harness headless (TestFormWrapper / ValidarUIFidelity): nao existe
        *-- webcam nem janela com foco, e os DECLARE de avicap32 + o
        *-- SendMessage ao driver PENDURAM o processo sem dialogo para fechar.
        *-- Marca a sessao como ja tentada para o Activate nao reentrar.
        IF (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
           (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)
            THIS.this_lSessaoIniciada = .T.
            RETURN
        ENDIF

        THIS.this_lSessaoIniciada = .T.

        loc_lConectado = .F.
        loc_cFalha     = ""

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                *-- legado: GetFocus + CreateCaptureWindow + DriverConnect +
                *--         StartPreview, nessa ordem
                loc_lConectado = THIS.this_oBusinessObject.IniciarSessaoCaptura()

                *-- legado: ThisForm.Caption = ThisForm.Caption + <sufixo>,
                *-- nos dois ramos do driverconnect
                THIS.Caption = THIS.Caption + ;
                    THIS.this_oBusinessObject.ObterSufixoCaption()

                IF !loc_lConectado
                    loc_cFalha = THIS.this_oBusinessObject.this_cMensagemErro
                ENDIF
            ELSE
                loc_cFalha = "O motor de captura n" + CHR(227) + ;
                    "o est" + CHR(225) + " dispon" + CHR(237) + "vel."
            ENDIF
        CATCH TO loc_oErro
            loc_lConectado = .F.
            loc_cFalha     = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo)
        ENDTRY

        IF loc_lConectado
            *-- legado: STORE .T. TO cmdGetFrame.Enabled, cmdPreview.Enabled
            THIS.cmd_4c_CmdGetFrame.Enabled = .T.
            THIS.cmd_4c_CmdPreview.Enabled  = .T.
        ELSE
            IF EMPTY(loc_cFalha)
                loc_cFalha = "Falha na Conex" + CHR(227) + "o com a Webcam"
            ENDIF

            *-- legado: fecha PRIMEIRO, mensagem DEPOIS - mas o fechamento NAO
            *-- pode acontecer aqui dentro. MEDIDO no VFP9 (2026-12-04,
            *-- automation\ProbeF8Task824HideActivate.prg): Hide() chamado de
            *-- dentro do Activate de um form MODAL nao devolve o Show() - o
            *-- laco modal continua rodando com a tela ja invisivel e o
            *-- processo PENDURA, sem erro e sem dialogo para fechar. O legado
            *-- nao sofre disso porque usa Release(), que destroi o objeto e
            *-- encerra o laco - e eh exatamente o Release() que esta tela nao
            *-- pode dar (ver FecharDialogo).
            *--
            *-- Entao o fechamento eh AGENDADO: o Timer dispara depois de o
            *-- Activate retornar e ali o Hide() funciona normalmente (medido:
            *-- Show() devolve, objeto vivo em VARTYPE "O", Visible = .F.). A
            *-- ordem do legado fica preservada - o handler fecha e so depois
            *-- avisa.
            THIS.this_cFalhaPendente = loc_cFalha
            THIS.AgendarFechamentoPorFalha()
        ENDIF
    ENDPROC

    *==========================================================================
    * CmdEncerrarClick - cmdEncerrar.Click do legado:
    *
    *   *!*  ThisForm.ParentForm.Enabled = .t.
    *   ThisForm.msg(WM_CAP_DRIVER_DISCONNECT, 0, 0)
    *   ThisForm.Release
    *
    * A primeira linha esta COMENTADA no legado (prefixo *!* do Form
    * Designer), por isso nao eh reproduzida: o form chamador continua
    * guardado em this_oFormPai, mas nao se mexe no Enabled dele - fazer isso
    * seria acrescentar comportamento que a tela original nao tem. Quem fecha
    * eh o FormBase/Destroy.
    *
    * O Release fica FORA do TRY: o legado fecha a tela em qualquer caso, e um
    * erro ao desconectar o driver nao pode deixar o usuario preso numa tela
    * sem [X] (TitleBar = 0, a saida eh este botao). LiberarJanelaCaptura() do
    * Destroy roda depois e eh idempotente, entao desconectar aqui nao atropela
    * a liberacao final.
    *
    * PUBLIC de proposito: BINDEVENT ignora delegate PROTECTED em silencio
    * (CLAUDE.md regra #3).
    *==========================================================================
    PROCEDURE CmdEncerrarClick()
        LOCAL loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject.DesconectarDriver()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao desconectar a webcam:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY

        THIS.FecharDialogo()
    ENDPROC

    *==========================================================================
    * CmdGetFrameClick - cmdGetFrame.Click do legado ("ThisForm.GetFrame()"),
    * que eh o WM_CAP_GRAB_FRAME: congela no buffer da janela de captura o
    * quadro que esta na tela, SEM gravar arquivo.
    *
    * Nao exibe mensagem de sucesso, como o legado: o retorno visual eh a
    * propria imagem congelando no preview.
    *==========================================================================
    PROCEDURE CmdGetFrameClick()
        LOCAL loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject.CapturarQuadro()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao capturar o quadro da webcam:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY
    ENDPROC

    *==========================================================================
    * CmdPreviewClick - cmdPreview.Click do legado
    * ("ThisForm.StartPreview()"): religa o preview ao vivo depois de um
    * Capturar ter congelado a imagem.
    *
    * IniciarPreview() do BO reproduz o startpreview legado inteiro -
    * WM_CAP_SET_PREVIEWRATE 30, WM_CAP_SET_PREVIEW 1 e, SO quando o driver
    * informou ter overlay (capOverlay <> 0), WM_CAP_SET_OVERLAY 1.
    *==========================================================================
    PROCEDURE CmdPreviewClick()
        LOCAL loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject.IniciarPreview()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao iniciar o preview da webcam:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnGravarClick - btnGravar.Click do legado:
    *
    *   lcFile = Addbs(Sys(2023)) + Sys(2015) + [.jpg]
    *   ThisForm.Imagem = lcFile
    *   ThisForm.msg(WM_CAP_GRAB_FRAME, 0, 0)
    *   ThisForm.msg(WM_CAP_FILE_SAVEDIB, 0, lcFile, 1)
    *
    * GravarImagem() do BO faz as quatro linhas na MESMA ordem. O form so
    * espelha o caminho resultante em this_cArquivoImagem, porque eh essa
    * propriedade do FORM que Unload()/ObterArquivoImagem() devolvem ao
    * chamador (o Destroy ja liberou o BO quando o Unload roda).
    *
    * O espelhamento eh INCONDICIONAL e vem antes de qualquer teste de
    * sucesso, igual ao legado: o "ThisForm.Imagem = lcFile" dele tambem
    * guarda a TENTATIVA, e o chamador (SIGCDPRO) confere por conta propria
    * com "If Not Empty(lcFigura) And File(lcFigura)". Cada Gravar gera um
    * SYS(2015) novo e sobrescreve o caminho anterior - tambem como no legado.
    *
    * DIVERGENCIA DELIBERADA do legado, e a unica: o aviso quando o arquivo
    * nao apareceu em disco. O legado nao diz nada, entao com a webcam
    * desconectada o usuario clica Gravar, nada acontece e ele nao tem como
    * saber que nao gravou - a falha fica INVISIVEL (CLAUDE.md regras #9 e
    * #20). Avisar nao inventa funcionalidade: nao grava nada a mais, nao
    * muda o valor devolvido ao chamador e nao bloqueia a tela.
    *
    * NAO existe mensagem de SUCESSO: o legado nao tem, e anunciar sucesso
    * sem conferir o arquivo seria justamente o que a regra "NUNCA reportar
    * sucesso quando nao houve o que gravar" proibe.
    *==========================================================================
    PROCEDURE BtnGravarClick()
        LOCAL loc_oErro, loc_lGravou, loc_cFalha
        loc_lGravou = .F.
        loc_cFalha  = ""

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_lGravou = THIS.this_oBusinessObject.GravarImagem()

                *-- legado: ThisForm.Imagem = lcFile (guarda a TENTATIVA) -
                *-- pelo espelho unico, ver BOParaForm
                THIS.BOParaForm()

                loc_cFalha = THIS.this_oBusinessObject.this_cMensagemErro
            ELSE
                loc_cFalha = "O motor de captura n" + CHR(227) + ;
                    "o est" + CHR(225) + " dispon" + CHR(237) + "vel."
            ENDIF
        CATCH TO loc_oErro
            loc_lGravou = .F.
            loc_cFalha  = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo)
        ENDTRY

        IF !loc_lGravou
            IF EMPTY(loc_cFalha)
                loc_cFalha = "A imagem n" + CHR(227) + "o foi gravada."
            ENDIF
            MsgAviso(loc_cFalha, "Aten" + CHR(231) + CHR(227) + "o")
        ENDIF
    ENDPROC

    *==========================================================================
    * ConfigurarTimerFechamento - cria o Timer invisivel que fecha a tela
    * quando a conexao com a webcam falha.
    *
    * NAO existe no legado, e nao muda nada do que o usuario ve: Timer nao
    * desenha, nasce com Interval = 0 / Enabled = .F. e so eh armado no ramo de
    * falha do Activate. Eh MECANISMO, nao superficie - o motivo esta em
    * AgendarFechamentoPorFalha.
    *
    * Padrao do projeto para Timer dinamico: AddObject + BINDEVENT no evento
    * "Timer" apontando para metodo PUBLIC do form (FormSigOpZom, Formsigopcgb,
    * Formsigmvits). O delegate tem de ser PUBLIC - BINDEVENT ignora metodo
    * PROTECTED em silencio (CLAUDE.md regra #3).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarTimerFechamento()
        THIS.AddObject("tmr_4c_FechaFalha", "Timer")
        WITH THIS.tmr_4c_FechaFalha
            .Interval = 0
            .Enabled  = .F.
        ENDWITH

        BINDEVENT(THIS.tmr_4c_FechaFalha, "Timer", THIS, "TimerFechaPorFalha")
    ENDPROC

    *==========================================================================
    * AgendarFechamentoPorFalha - arma o Timer para fechar a tela DEPOIS de o
    * Activate retornar.
    *
    * POR QUE agendar em vez de fechar na hora: MEDIDO no VFP9 em 2026-12-04
    * (automation\ProbeF8Task824HideActivate.prg e ProbeF8Task824TimerHide.prg,
    * form modal sintetico com checkpoints em arquivo):
    *
    *   Hide() DENTRO do Activate  -> Show() NAO volta; o laco modal segue
    *                                 rodando com a tela invisivel e o processo
    *                                 PENDURA (o probe estourou o timeout logo
    *                                 depois do checkpoint "depois do Hide")
    *   Hide() num Timer armado
    *   pelo Activate              -> Show() VOLTA; objeto vivo (VARTYPE "O"),
    *                                 Visible = .F., e um segundo Show() na
    *                                 mesma instancia dispara Activate de novo
    *
    * O legado escapa disso por usar Release(), que destroi o objeto e com isso
    * encerra o laco - e eh justamente o Release() que esta tela nao pode dar,
    * porque o chamador precisa ler o resultado depois do Show() (ver
    * FecharDialogo e o bloco CHAMADA no cabecalho).
    *
    * Interval = 1 ms: o menor atraso que tira a execucao de dentro do
    * Activate. Para o usuario o efeito eh o do legado - a tela nao chega a
    * ficar utilizavel antes de fechar.
    *==========================================================================
    PROTECTED PROCEDURE AgendarFechamentoPorFalha()
        IF !PEMSTATUS(THIS, "tmr_4c_FechaFalha", 5)
            RETURN
        ENDIF

        WITH THIS.tmr_4c_FechaFalha
            .Interval = 1
            .Enabled  = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * TimerFechaPorFalha - o que o ramo de falha do Activate legado faz, agora
    * rodando FORA do Activate:
    *
    *   ThisForm.Caption = ThisForm.Caption + ": Falha na Conexao"   (no Activate)
    *   Thisform.Release()                                           -> funil
    *   =MessageBox([Falha na Conexao com a Webcam], 0+64, [Atencao], 1000)
    *
    * A ordem do legado eh preservada: fecha PRIMEIRO, avisa DEPOIS. O Timer eh
    * desarmado na entrada para nao disparar de novo, e a mensagem eh consumida
    * (zerada) para nao reaparecer numa reabertura.
    *
    * Duas divergencias deliberadas, as mesmas ja declaradas no Activate:
    * MsgAviso no lugar do MESSAGEBOX direto (proibido no projeto) e a perda do
    * timeout de 1000 ms (nenhum helper de messages.prg aceita timeout, entao o
    * aviso espera o OK). O usuario ve a MESMA mensagem; so nao a ve
    * desaparecer sozinha.
    *
    * PUBLIC de proposito: eh alvo de BINDEVENT (CLAUDE.md regra #3).
    *==========================================================================
    PROCEDURE TimerFechaPorFalha()
        LOCAL loc_cFalha

        THIS.tmr_4c_FechaFalha.Enabled = .F.

        loc_cFalha = ALLTRIM(THIS.this_cFalhaPendente)
        THIS.this_cFalhaPendente = ""

        *-- legado: fecha primeiro (la com Release, aqui pelo funil com Hide)
        THIS.FecharDialogo()

        *-- legado: a mensagem vem depois do fechamento
        IF !EMPTY(loc_cFalha)
            MsgAviso(loc_cFalha, "Aten" + CHR(231) + CHR(227) + "o")
        ENDIF
    ENDPROC

    *==========================================================================
    * FecharDialogo - FUNIL UNICO de saida da tela.
    *
    * O legado fecha com "Thisform.Release" (no cmdEncerrar.Click) e
    * "Thisform.Release()" (no ramo de falha do driverconnect). Transcrever
    * isso ao pe da letra DESTROI o objeto - e medido no VFP9, com o chamador
    * segurando a referencia, depois do Release() a variavel vira VARTYPE "X" e
    * a leitura seguinte estoura "<var> is not an object". O legado podia fazer
    * isso porque entregava o resultado pelo RETURN do Unload ("DO form
    * SigImage TO lcFigura", no SIGCDPRO), e esse retorno so chega a quem abre
    * com "DO FORM ... TO" - forma que o sistema novo nao usa. Com
    * CREATEOBJECT + Show(), o resultado TEM de vir de metodo do form
    * (ObterArquivoImagem), e para isso o objeto precisa sobreviver ao
    * fechamento.
    *
    * Entao fecha-se com Hide(), que em form modal tambem devolve o Show(): o
    * usuario ve a tela fechar igual (PILAR 1 preservado), muda so o tempo de
    * vida do objeto (PILAR 3). Quem destroi eh o CHAMADOR, com Release()
    * depois de ler - contrato que o projeto JA adota em
    * classes\formbuscaauxiliar.prg ("Usa Hide() em vez de Release() para
    * permitir leitura de propriedades").
    *
    * A ORDEM aqui nao eh arbitraria:
    *   1. BOParaForm() - espelha o caminho do .jpg ANTES de qualquer coisa,
    *      porque eh o que o chamador vem buscar;
    *   2. LiberarJanelaCaptura() - ADIANTA o Destroy legado
    *      ("ThisForm.ReleaseCaptureWindow"). Com Hide() o Destroy so roda
    *      quando o chamador liberar, e deixar a liberacao para la manteria a
    *      WEBCAM presa ao processo depois de a tela sair da frente;
    *   3. a flag de reabertura, so quando havia sessao viva;
    *   4. Hide() por ultimo.
    *
    * O passo 2 fica dentro de TRY/CATCH porque conversa com a API de video; o
    * Hide() fica FORA, depois do ENDTRY: falha ao liberar o equipamento nao
    * pode deixar o usuario preso numa tela sem [X] (TitleBar = 0 - a saida eh
    * este funil).
    *
    * PUBLIC de proposito: alem dos tres caminhos internos (botao Encerrar, ESC
    * pelo Cancel = .T. e Alt+F4 pelo QueryUnload), o chamador pode precisar
    * fechar a tela por conta propria - e nao pode usar o Fechar() herdado de
    * FormBase, que faz Release() e quebraria o contrato (por isso Fechar()
    * tambem eh redirecionado para ca, logo abaixo).
    *==========================================================================
    PROCEDURE FecharDialogo()
        LOCAL loc_oErro

        *-- Timer de fechamento agendado desarmado: se a saida veio por outro
        *-- caminho (botao, ESC, Alt+F4) ele nao tem mais o que fazer
        IF PEMSTATUS(THIS, "tmr_4c_FechaFalha", 5)
            THIS.tmr_4c_FechaFalha.Enabled = .F.
        ENDIF

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                *-- 1. o resultado, antes de tudo
                THIS.BOParaForm()

                *-- 2. legado: Destroy = ThisForm.ReleaseCaptureWindow,
                *--    adiantado para o FECHAMENTO (ver cabecalho do metodo)
                THIS.this_oBusinessObject.LiberarJanelaCaptura()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao encerrar a captura de imagem:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY

        *-- 3. este Show() terminou. MEDIDO no VFP9 (2026-12-04,
        *--    automation\ProbeF8Task824TimerHide.prg): depois do Hide() o
        *--    Activate NAO dispara outra vez dentro do mesmo Show(), e um
        *--    novo Show() na mesma instancia dispara um Activate NOVO - logo
        *--    marcar aqui nao cria risco de reentrancia e eh o que permite a
        *--    reabertura remontar a sessao.
        THIS.this_lSessaoEncerrada = .T.

        *-- 4. Hide() no lugar do Release legado, e FORA do TRY
        THIS.Hide()
    ENDPROC

    *==========================================================================
    * Fechar - redireciona o Fechar() herdado de FormBase para o funil.
    *
    * FormBase.Fechar() termina em THIS.Release(), que destruiria o objeto e
    * quebraria o contrato de retorno desta tela (ver FecharDialogo). Como
    * Fechar() eh PUBLIC na base, qualquer chamador poderia alcanca-lo sem
    * saber disso - este override fecha esse caminho.
    *
    * Devolve .T. como a base, para quem testa o retorno. Nao ha edicao em
    * andamento a cancelar (a tela nao tem campo nem Page2 de Dados), por isso
    * o ramo this_lEmEdicao da base nao tem o que fazer aqui.
    *==========================================================================
    PROCEDURE Fechar()
        THIS.FecharDialogo()

        RETURN .T.
    ENDPROC

    *==========================================================================
    * QueryUnload - a OUTRA METADE do contrato de Hide().
    *
    * Closable continua .T. mesmo com TitleBar = 0 + ControlBox = .F.: nao ha
    * [X] para clicar, mas o Alt+F4 fecha, e o VFP levanta o QueryUnload nesse
    * caminho. Sem este override valeria o de FormBase, que devolve .T. e deixa
    * o VFP DESTRUIR o form - e o Release() do chamador estouraria "is not an
    * object", com o sintoma aparecendo longe da causa, dentro de quem abriu a
    * tela. Entao Alt+F4 passa pelo MESMO funil dos outros caminhos de saida.
    *
    * NODEFAULT nao tranca a tela: Form.Release() NAO levanta QueryUnload, vai
    * direto ao Destroy - quem destroi segue sendo quem criou. Mesmo par
    * (funil + NODEFAULT) de classes\formbuscaauxiliar.prg.
    *==========================================================================
    PROCEDURE QueryUnload()
        THIS.FecharDialogo()

        NODEFAULT
    ENDPROC

    *==========================================================================
    * LimparCampos - reset de SESSAO (override do hook de FormBase).
    *
    * Reproduz o Init legado, que zera o estado antes de qualquer captura:
    *
    *   ThisForm.Imagem = []
    *   ThisForm.hWindow=0 / hCapture=0 / capWidth=0 / capHeight=0 / capOverlay=0
    *
    * As cinco ultimas linhas sao estado do MOTOR e vivem no BO (PILAR 3) -
    * LimparDados() as faz todas. O que sobra para o Form eh o caminho do
    * arquivo, o Caption e as duas travas de sessao.
    *
    * Chamado em DOIS momentos:
    *   - no InicializarForm, que eh o equivalente do Init legado;
    *   - no Activate, quando ele detecta REABERTURA da mesma instancia. Esse
    *     segundo caso nao existe no legado (a tela dele morre a cada uso) e eh
    *     consequencia direta do Hide(): sem o reset, IniciarSessaoCaptura()
    *     encontraria o hWindow do BO ainda preenchido, nao remontaria sessao
    *     nenhuma e a tela abriria com preview preto - sem erro e sem log.
    *
    * Zerar o caminho do arquivo aqui eh CORRETO e eh o que o legado faz: o
    * chamador le o resultado logo depois de o Show() retornar, e uma
    * reabertura eh uma captura NOVA, que nao deve herdar o .jpg da anterior.
    *
    * PROTECTED porque o hook de FormBase eh PROTECTED - em VFP9 o modificador
    * da classe base PREVALECE, e declarar diferente aqui nao o tornaria
    * alcancavel de fora (CLAUDE.md regra #51). Nao eh chamado de fora.
    *==========================================================================
    PROTECTED PROCEDURE LimparCampos()
        *-- legado: ThisForm.Imagem = []
        THIS.this_cArquivoImagem = ""

        *-- legado: hWindow / hCapture / capWidth / capHeight / capOverlay = 0
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject.LimparDados()
        ENDIF

        *-- Titulo sem o sufixo do Activate (": Conectado, LxA" ou ": Falha na
        *-- Conexao"), senao ele se acumularia a cada reabertura
        IF !EMPTY(THIS.this_cCaptionBase)
            THIS.Caption = THIS.this_cCaptionBase
        ENDIF

        *-- Nenhuma mensagem de falha a avisar, e o Timer de fechamento agendado
        *-- desarmado - a captura nova comeca sem heranca da anterior
        THIS.this_cFalhaPendente = ""
        IF PEMSTATUS(THIS, "tmr_4c_FechaFalha", 5)
            THIS.tmr_4c_FechaFalha.Enabled = .F.
        ENDIF

        *-- Travas rearmadas: o proximo Activate volta a montar a sessao
        THIS.this_lSessaoIniciada  = .F.
        THIS.this_lSessaoEncerrada = .F.
    ENDPROC

    *==========================================================================
    * BOParaForm - FONTE UNICA do espelho BO -> Form do caminho do .jpg
    * (override do hook de FormBase).
    *
    * Eh a linha "ThisForm.Imagem = lcFile" do btnGravar.Click legado. No
    * migrado o caminho eh PRODUZIDO pelo BO (GravarImagem monta
    * ADDBS(SYS(2023)) + SYS(2015) + ".jpg"), e o Form guarda uma copia porque
    * eh a propriedade do FORM que Unload() e ObterArquivoImagem() entregam ao
    * chamador - o Destroy ja liberou o BO quando o Unload roda.
    *
    * Existe como metodo porque o espelho tem TRES pontos de escrita (Gravar,
    * o funil de saida e o Destroy) e estava duplicado e DIVERGENTE: o
    * BtnGravarClick copiava incondicionalmente e o Destroy so quando o Form
    * estava vazio. Fonte unica resolve a divergencia e torna o espelho
    * idempotente, que eh o que o funil e a rede de seguranca do Destroy
    * pressupoem.
    *
    * So copia caminho NAO VAZIO: o BO zera a propriedade em LimparDados(), e
    * um reset depois de uma gravacao nao pode apagar o que o chamador ainda
    * vai ler. Guarda a TENTATIVA, como o legado - quem diz se o arquivo
    * apareceu em disco eh o retorno de GravarImagem() / this_lImagemCapturada,
    * e o chamador confere com FILE() por conta propria.
    *
    * NAO existe FormParaBO nesta tela: o legado nao tem um unico campo de
    * entrada (ver o DESVIO declarado no cabecalho), entao nao ha valor algum
    * indo no sentido Form -> BO.
    *
    * PROTECTED pelo mesmo motivo do LimparCampos (regra #51).
    *==========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_cArquivoBO

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN
        ENDIF

        loc_cArquivoBO = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cArquivoImagem, ""))

        IF !EMPTY(loc_cArquivoBO)
            THIS.this_cArquivoImagem = loc_cArquivoBO
        ENDIF
    ENDPROC

    *==========================================================================
    * ObterArquivoImagem - Caminho do .jpg gravado nesta sessao de captura, ou
    * string vazia se nada foi capturado.
    *
    * Eh o equivalente, para quem abre a tela com CREATEOBJECT + Show(), do
    * "Return(ThisForm.Imagem)" que o Unload legado entrega ao "DO FORM ... TO".
    * PUBLIC de proposito: eh chamado de FORA da classe, pelo form chamador
    * (metodo PROTECTED chamado de fora estoura "Property ... is not found" em
    * runtime - CLAUDE.md regras #3 e #51).
    *==========================================================================
    PROCEDURE ObterArquivoImagem()
        RETURN ALLTRIM(THIS.this_cArquivoImagem)
    ENDPROC

    *==========================================================================
    * Unload - Devolve o caminho do arquivo gravado, como o Unload legado
    * ("Return(ThisForm.Imagem)").
    *
    * Le a propriedade do FORM, nao o BO: o Unload roda DEPOIS do Destroy, que
    * ja liberou a referencia ao Business Object.
    *==========================================================================
    PROCEDURE Unload()
        RETURN ALLTRIM(THIS.this_cArquivoImagem)
    ENDPROC

    *==========================================================================
    * Destroy - Fecha a sessao de captura e libera o Business Object.
    *
    * O Destroy legado eh "ThisForm.ReleaseCaptureWindow": desconecta o driver
    * e destroi a janela de captura. Sem isso a webcam fica presa ao processo.
    * LiberarJanelaCaptura() eh idempotente (nao faz nada com handle zerado),
    * entao rodar depois do Encerrar - que ja desconectou - eh seguro.
    *
    * O caminho do arquivo gravado eh copiado do BO ANTES de solta-lo, para o
    * Unload e o ObterArquivoImagem() do chamador continuarem respondendo.
    *
    * DODEFAULT() por ULTIMO: FormBase.Destroy libera o this_oBusinessObject e
    * restaura os popups do menu principal (sem ele o menu encolhe - Erro58).
    *==========================================================================
    PROCEDURE Destroy()
        LOCAL loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                *-- REDE DE SEGURANCA: o funil (FecharDialogo) ja fez estes
                *-- dois no fechamento da tela, e ambos sao idempotentes -
                *-- BOParaForm so copia caminho nao vazio e LiberarJanelaCaptura
                *-- nao faz nada com o handle zerado. Repetir aqui cobre o
                *-- caminho em que o objeto eh liberado SEM ter passado pelo
                *-- funil (chamador que faz Release() sem nunca ter dado
                *-- Show(), ou falha antes do primeiro Activate).
                THIS.BOParaForm()

                THIS.this_oBusinessObject.LiberarJanelaCaptura()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao encerrar a captura de imagem:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY

        THIS.this_oFormPai = .NULL.

        DODEFAULT()
    ENDPROC

ENDDEFINE
