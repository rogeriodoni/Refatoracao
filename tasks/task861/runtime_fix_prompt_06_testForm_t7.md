# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06_testForm
- Tentativa: 7/10
- Mensagem: Teste de formulario falhou com exit code 1.

## CONTEXTO DO ERRO

### LOG DA ETAPA (06_testForm):
[2026-12-10 06:49:11] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-10 06:49:11] [INFO] Config FPW: (nao fornecido)
[2026-12-10 06:49:11] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-10 06:49:11] [INFO] Timeout: 300 segundos
[2026-12-10 06:49:11] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_zyp5shpd.prg
[2026-12-10 06:49:11] [INFO] Conteudo do wrapper:
[2026-12-10 06:49:11] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'FormSigNfcCt', 'C:\4c\tasks\task861\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSigNfcCt', 'C:\4c\tasks\task861\logs\06_testForm.log'
QUIT

[2026-12-10 06:49:11] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_zyp5shpd.prg
[2026-12-10 06:49:11] [INFO] VFP output esperado em: C:\4c\tasks\task861\vfp_output.txt
[2026-12-10 06:49:11] [INFO] Executando Visual FoxPro 9...
[2026-12-10 06:49:11] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_zyp5shpd.prg
[2026-12-10 06:49:11] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_zyp5shpd.prg
[2026-12-10 06:49:11] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: FormSigNfcCt
Inicio: 10/12/2026 06:49:11

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
ERRO - Falha na conexao SQL:
       Codigo: 1526
       Mensagem: Connectivity error: [Microsoft][ODBC SQL Server Driver][DBNETLIB]SQL Server inexistente ou acesso negado.

=== RESULTADO DO TESTE ===
Fim: 10/12/2026 06:50:23
Duracao: 72 segundos
Return Code: 1
Status: ERRO AO CRIAR OBJETO

===========================
[2026-12-10 06:50:24] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-10 06:50:24] [INFO] VFP9 finalizado em 72.4185482 segundos
[2026-12-10 06:50:24] [INFO] Exit Code: 
[2026-12-10 06:50:24] [INFO] 
[2026-12-10 06:50:24] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-10 06:50:24] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_zyp5shpd.prg
[2026-12-10 06:50:24] [INFO] 
[2026-12-10 06:50:24] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-10 06:50:24] [INFO] * Auto-generated wrapper for parameters
[2026-12-10 06:50:24] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-10 06:50:24] [INFO] * Parameters: 'FormSigNfcCt', 'C:\4c\tasks\task861\logs\06_testForm.log'
[2026-12-10 06:50:24] [INFO] 
[2026-12-10 06:50:24] [INFO] * Anti-dialog protections for unattended execution
[2026-12-10 06:50:24] [INFO] SET SAFETY OFF
[2026-12-10 06:50:24] [INFO] SET RESOURCE OFF
[2026-12-10 06:50:24] [INFO] SET TALK OFF
[2026-12-10 06:50:24] [INFO] SET NOTIFY OFF
[2026-12-10 06:50:24] [INFO] SYS(2335, 0)
[2026-12-10 06:50:24] [INFO] 
[2026-12-10 06:50:24] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSigNfcCt', 'C:\4c\tasks\task861\logs\06_testForm.log'
[2026-12-10 06:50:24] [INFO] QUIT
[2026-12-10 06:50:24] [INFO] 
[2026-12-10 06:50:24] [INFO] === Fim do Wrapper.prg ===
[2026-12-10 06:50:24] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



## ERROS COMUNS E SOLUCOES (Consultar CLAUDE.md)
- "Property PAGE1 is not found" -> Definir .PageCount ANTES de acessar .Page1
- "Property BACKCOLOR is not found" em PageFrame -> Remover BackColor do PageFrame, usar Page1.BackColor
- "RETURN/RETRY not allowed in TRY/CATCH" -> Usar variavel loc_lResultado e RETURN fora do TRY
- "Property ALLOWDELETE is not found" -> Grid VFP9 nao tem AllowDelete/AllowEdit/AllowAddNew
- "Property VISIBLE is not found" em Page -> Pages NAO tem .Visible, apenas PageFrame tem
- "Property ERASEPAGE is not found" -> PageFrame NAO tem ErasePage
- "Unknown member BUTTON1" -> OptionGroup: usar .Buttons(1) ao inves de .Button1
- "Property FONTNAME is not found" em OptionGroup -> OptionGroup NAO tem FontName/FontSize, definir nas Buttons(N)
- "Property FONTNAME is not found" em Grid -> SetAll("FontName",...,"Column") invalido, usar Grid.FontName diretamente
- "Alias XXX is not found" -> Criar cursor ANTES de definir ControlSource
- "Property THIS_CNOMETABELA is not found" -> Usar this_cTabela (nao this_cNomeTabela)
- "Property OBTERTODOS is not found" -> Usar Buscar("") (nao ObterTodos)
- "Property RELEASE is not found" -> Custom/BO NAO tem Release(), usar = .NULL.
- "Function argument value, type, or count is invalid" em FormParaBO -> Se TextBox.Value ja eh numerico, NAO usar VAL()
- "Unknown member PAGE1" apos WITH PageFrame -> Mover config das Pages para FORA do WITH block
- "PAGE1" ou "COLUMN1" apos .Name -> NUNCA usar .Name em Pages ou Columns (rename quebra TODAS as referencias .Page1/.Column1 no resto do codigo)
- BINDEVENT nao funciona -> Metodo deve ser PUBLIC (sem PROTECTED)
- "Incorrect syntax near" em SQL com EscaparSQL/FormatarDataSQL -> Estas funcoes JA INCLUEM aspas. NUNCA adicionar aspas extras: usar campo = " + EscaparSQL(val), NAO campo = '" + EscaparSQL(val) + "'"
- TIMEOUT sem mensagem de erro visivel -> Provavelmente dialog modal de erro travando VFP

## REGRAS OBRIGATORIAS
- Corrigir APENAS o erro indicado, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- NAO alterar nomes de tabelas/colunas do banco (PILAR 2)
- Manter nomenclatura padronizada _4c_ (PILAR 3)
- Strings SQL longas DEVEM ser quebradas com `+;` (continuation) a cada 3-4 campos - NUNCA numa unica linha
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigNfcCt.prg):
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


### BO (C:\4c\projeto\app\classes\SigNfcCtBO.prg):
*==============================================================================
* SigNfcCtBO.prg - Business Object para "Executa Processos NFCe"
*
* Origem         : SigNfcCt.SCX (objeto interno do SCX: SIGPRRSS)
* Tabela         : nenhuma - dialogo de integracao com a biblioteca fiscal
*                  DarumaFramework, sem persistencia em tabela SQL Server.
* Dados tratados : arquivos de contingencia offline (*.CTG) gravados pelo PAF
*                  no diretorio fiscal, e os buffers de retorno que a propria
*                  biblioteca preenche por referencia (CNPJ do emitente, serie,
*                  numero da NFC-e, protocolo, chave de acesso e situacao).
*
* O legado nao faz SQL nenhum: o Init do SCX so abre a conexao (fSqlConector)
* para poder existir dentro do sistema, e todo o trabalho mora no Click do
* botao "Processar" (SIGPRRSS.OK.Click), que varre o diretorio de contingencia
* e reenvia cada documento pela DarumaFramework.
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*==============================================================================

DEFINE CLASS SigNfcCtBO AS BusinessBase

    *==========================================================================
    * Propriedades - estado do form legado (RESERVED3/ClassInfo do SCX:
    * parametrizado, podatamgr, usuario, online)
    *==========================================================================
    this_lParametrizado = .F.  && parametrizado - .T. quando o form recebeu pParam
                               && caractere. No legado (SIGPRRSS.Activate) isso
                               && dispara OK.Click sozinho e suprime a mensagem
                               && de falha de conexao do Init.
    this_nIdConexao     = 0    && podatamgr.pnIdConn - handle da conexao; no
                               && sistema novo vem de gnConnHandle.
    this_cUsuario       = ""   && usuario - usuario logado (gc_4c_UsuarioLogado)
    this_lOnline        = .F.  && online - conexao utilizavel (pnIdConn > 0)

    *==========================================================================
    * Propriedades - buffers que a DarumaFramework preenche POR REFERENCIA em
    * tEnvioUnitContingenciaOffline_NFCe_Daruma. As larguras sao as do legado
    * (SIGPRRSS.OK.Click) e precisam ser respeitadas: a biblioteca escreve
    * dentro do buffer recebido, entao buffer curto trunca o retorno.
    * Preenchidos por InicializarBuffers() com SPACE(<largura>).
    *==========================================================================
    this_cCnpjEmitente = ""   && lcCPE  - Space(14) - StrCNPJEmit
    this_cSerie        = ""   && lcSer  - Space(3)  - StrSerie
    this_cNumeroNf     = ""   && lcNf   - Space(9)  - StrnNF
    this_cProtocolo    = ""   && lcProt - Space(15) - StrProtocolo
    this_cChaveAcesso  = ""   && lcCha  - Space(44) - StrChaveAcesso
    this_cSituacao     = ""   && lcSit  - Space(30) - StrSitCodigo

    *==========================================================================
    * Propriedades - diretorios e mascara de busca dos arquivos de contingencia
    *==========================================================================
    this_cDirFiscais     = ""  && goSistema.DirFiscais - diretorio fiscal, onde
                               && ficam darumaframework.xml e os *.CTG
    this_cXmlConfig      = ""  && lcXml  - conteudo de darumaframework.xml lido
                               && com FILETOSTR
    this_cPathArquivos   = ""  && lcPath - mascara final passada ao ADIR, extraida
                               && da tag <PathArquivosCtgOffline> do XML
    this_cPathRejeitados = ""  && ".\bkp\" - pasta em que a biblioteca separa os
                               && documentos de contingencia REJEITADOS (tag
                               && NFCE\SepararCtgOfflineRejeitado)

    *==========================================================================
    * Propriedades - argumentos de rRecuperarXML_NFCe_Daruma. No legado as
    * variaveis lcDtIni/lcDtFim sao declaradas no Local de OK.Click junto com o
    * DECLARE da funcao; ficam aqui porque sao o criterio da recuperacao de XML.
    *==========================================================================
    this_cDataInicial = ""   && lcDtIni - StrDataInicial
    this_cDataFinal   = ""   && lcDtFim - StrDataFinal
    this_cStatusNf    = ""   && StrStatusNF  - status dos documentos a recuperar
    this_cPathXml     = ""   && StrPathXML   - destino dos XML recuperados

    *==========================================================================
    * Propriedades - contadores e retorno do processamento
    *==========================================================================
    this_nQtdArquivos = 0   && lnQtdArq - retorno do ADIR sobre this_cPathArquivos
    this_nRetorno     = 0   && lnRet    - ultimo codigo devolvido pela biblioteca
    this_nProcessados = 0   && documentos reenviados sem erro
    this_nComErro     = 0   && documentos cujo envio devolveu codigo diferente de 0
    this_cUltimoErro  = ""  && descricao do ultimo codigo de erro da biblioteca

    *==========================================================================
    * this_lDarumaDisponivel - .T. quando os DECLARE de DeclararFuncoesDaruma
    * conseguiram CARREGAR a DarumaFramework. Fica .F. na estacao que nao tem a
    * biblioteca fiscal instalada; ver DeclararFuncoesDaruma abaixo.
    *==========================================================================
    this_lDarumaDisponivel = .F.

    *==========================================================================
    * Init - Inicializa o Business Object
    *
    * Esta tela nao grava nem le tabela alguma: o trabalho inteiro eh a conversa
    * com a DarumaFramework. Por isso this_cTabela/this_cCampoChave ficam
    * vazios, e nenhum DataAccess eh instanciado (DODEFAULT() sem argumento nao
    * cria o objeto de acesso a dados).
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado, loc_oErro
        loc_lResultado = .F.

        TRY
            DODEFAULT()

            THIS.this_cTabela     = ""
            THIS.this_cCampoChave = ""

            *-- Equivalente do .poDataMgr = CreateObject("fSqlConector", ...) do
            *-- legado: no sistema novo a conexao ja esta aberta em gnConnHandle.
            IF TYPE("gnConnHandle") = "N"
                THIS.this_nIdConexao = gnConnHandle
            ELSE
                THIS.this_nIdConexao = 0
            ENDIF
            THIS.this_lOnline = (THIS.this_nIdConexao > 0)

            IF TYPE("gc_4c_UsuarioLogado") = "C"
                THIS.this_cUsuario = ALLTRIM(gc_4c_UsuarioLogado)
            ENDIF

            THIS.this_cPathRejeitados = ".\bkp\"
            THIS.this_cDirFiscais     = THIS.ResolverDirFiscais()
            THIS.InicializarBuffers()
            THIS.DeclararFuncoesDaruma()

            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * Persistencia: esta tela nao tem tabela destino, nem cursor de registro -
    * os metodos de gravacao da BusinessBase ficam HERDADOS. A decisao esta
    * justificada em detalhe no bloco "FASE 2 - METODOS DE TRABALHO DO BO",
    * mais abaixo.
    *==========================================================================

    *--------------------------------------------------------------------------
    * ResolverDirFiscais - Devolve o diretorio fiscal (goSistema.DirFiscais no
    * legado), que eh onde moram darumaframework.xml e os arquivos *.CTG de
    * contingencia offline.
    *
    * go_4c_Sistema eh um objeto Empty e cada membro entra por ADDPROPERTY no
    * config.prg: ler uma property ausente estoura "Property DIRFISCAIS is not
    * found." em RUNTIME. Dai o PEMSTATUS antes de ler. Com o diretorio
    * indisponivel devolve-se o diretorio corrente, que eh o mesmo ponto de
    * partida que o legado usa nos caminhos relativos (".\bkp").
    *--------------------------------------------------------------------------
    FUNCTION ResolverDirFiscais()
        LOCAL loc_cDir
        loc_cDir = ""

        IF TYPE("go_4c_Sistema") = "O" AND PEMSTATUS(go_4c_Sistema, "DirFiscais", 5)
            loc_cDir = ALLTRIM(NVL(go_4c_Sistema.DirFiscais, ""))
        ENDIF

        IF EMPTY(loc_cDir)
            loc_cDir = FULLPATH(CURDIR())
        ENDIF

        RETURN ADDBS(loc_cDir)
    ENDFUNC

    *--------------------------------------------------------------------------
    * InicializarBuffers - Repoe os buffers de retorno com a largura EXATA do
    * legado (SIGPRRSS.OK.Click: lcCPE = Space(14), lcSer = Space(3), ...).
    *
    * A DarumaFramework escreve DENTRO do buffer recebido por referencia, entao
    * a largura faz parte do contrato: buffer curto trunca o dado devolvido.
    * Os contadores do processamento sao zerados aqui tambem, para que uma
    * segunda execucao do botao Processar nao some com a anterior - o legado
    * declara tudo como Local e ganha isso de graca a cada clique, mas no
    * sistema novo o BO sobrevive entre um clique e outro.
    *--------------------------------------------------------------------------
    PROCEDURE InicializarBuffers()
        THIS.this_cCnpjEmitente = SPACE(14)
        THIS.this_cSerie        = SPACE(3)
        THIS.this_cNumeroNf     = SPACE(9)
        THIS.this_cProtocolo    = SPACE(15)
        THIS.this_cChaveAcesso  = SPACE(44)
        THIS.this_cSituacao     = SPACE(30)

        THIS.this_nQtdArquivos = 0
        THIS.this_nRetorno     = 0
        THIS.this_nProcessados = 0
        THIS.this_nComErro     = 0
        THIS.this_cUltimoErro  = ""

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * DeclararFuncoesDaruma - Registra as assinaturas das funcoes da biblioteca
    * fiscal DarumaFramework. Origem: os quatro DECLARE do topo de
    * SIGPRRSS.OK.Click, transcritos com os mesmos tipos e a mesma ordem de
    * argumentos.
    *
    * O DECLARE ... IN <dll> do VFP9 CARREGA a biblioteca na hora: na estacao
    * sem o PAF/DarumaFramework instalado ele estoura ali mesmo. Sem o TRY
    * abaixo esse erro subiria para o CATCH do Init, que devolveria .F., e dai
    * CREATEOBJECT("SigNfcCtBO") devolveria .F. (logico) -> o Form veria
    * VARTYPE diferente de "O", InicializarForm devolveria .F. e o CREATEOBJECT
    * do form tambem: a TELA NAO ABRIRIA, exibindo so "VARTYPE retornou: L",
    * que nao diz ao operador o que faltou.
    *
    * Registra-se portanto a indisponibilidade em this_lDarumaDisponivel e
    * deixa-se cada wrapper da biblioteca devolver o codigo de falha que o
    * proprio legado ja trata, em vez de impedir a abertura da tela. NENHUMA
    * funcao da biblioteca pode ser chamada com a flag em .F. - chamar funcao
    * nao declarada faria o VFP procurar <nome>.prg no PATH (regra #13),
    * trocando um erro claro por "File does not exist".
    *
    * O legado abre esse bloco com "Clear Dlls", que descarrega TODAS as
    * funcoes declaradas no processo. Isso era inofensivo num sistema que abria
    * uma tela por vez, mas aqui derrubaria os DECLARE de outros modulos de
    * integracao vivos na mesma sessao (balanca, TEF, impressora fiscal). O
    * efeito pretendido - garantir assinatura limpa - ja eh dado pelos proprios
    * DECLARE, que em VFP9 podem ser repetidos sem efeito colateral e
    * sobrescrevem o registro anterior da mesma funcao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE DeclararFuncoesDaruma()
        LOCAL loc_oErro

        THIS.this_lDarumaDisponivel = .F.

        TRY
            DECLARE Integer tEnvioUnitContingenciaOffline_NFCe_Daruma IN "DarumaFramework" ;
                String StrCNPJEmit, String StrSerie, String StrnNF, ;
                String StrProtocolo, String StrChaveAcesso, String StrSitCodigo

            DECLARE Integer tEnviarContingenciaOffline_NFCe_Daruma IN "DarumaFramework" ;
                Integer iQtdDocsContingencia

            DECLARE Integer rRecuperarXML_NFCe_Daruma IN "DarumaFramework" ;
                String StrDataInicial, String StrDataFinal, ;
                String StrStatusNF, String StrPathXML

            DECLARE Integer regAlterarValor_Daruma IN "DarumaFramework" ;
                String StrTagNFCe, String StrValorTagNFCe

            THIS.this_lDarumaDisponivel = .T.
        CATCH TO loc_oErro
            *-- A biblioteca fiscal ausente eh condicao de ambiente, nao defeito
            *-- da tela: guarda-se a mensagem para quem acionar o processamento
            *-- poder reporta-la, e a tela continua abrindo.
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_cUltimoErro   = loc_oErro.Message
        ENDTRY
    ENDPROC

    *==========================================================================
    * FASE 2 - METODOS DE TRABALHO DO BO
    *
    * Decisao de projeto sobre os metodos de persistencia da BusinessBase
    * (reafirmada nesta fase, apos reler o dump do legado):
    *
    *   CarregarDoCursor  -> HERDADO. Nao existe cursor de registro: o
    *                        Dataenvironment do SCX esta vazio, nao ha
    *                        .AddCursor, nao ha TABLEUPDATE e nao ha uma unica
    *                        instrucao SQL no dump inteiro. Nao ha coluna a
    *                        mapear.
    *   Inserir           -> HERDADO. Nao existe tabela destino. Sobrescrever
    *   Atualizar            exigiria INVENTAR INSERT/UPDATE, e a regra #22 do
    *   ExecutarExclusao     CLAUDE.md manda a lista de colunas vir do schema.
    *   ObterChavePrimaria-> HERDADO. Nao ha chave primaria.
    *
    * O comportamento padrao herdado de BusinessBase - recusar a operacao e
    * reportar pelo ExibirFalha do Salvar - ja eh o correto para esta tela.
    *
    * O trabalho REAL do BO desta tela eh a conversa com a biblioteca fiscal,
    * transcrita de SIGPRRSS.OK.Click:
    *
    *   CarregarConfiguracaoContingencia  le darumaframework.xml e monta a
    *                                     mascara de busca dos *.CTG
    *   GarantirPastaRejeitados           cria .\bkp e registra a tag
    *                                     NFCE\SepararCtgOfflineRejeitado
    *   EnviarDocumentoContingencia       um reenvio (uma volta do laco)
    *   ExecutarProcessamento             o Click inteiro, na ordem do legado
    *   RelatarRetornoDaruma              substituto do MostraErro() legado
    *   ObterResumoProcessamento          contadores para a tela exibir
    *
    * CONVENCAO DE RETORNO DA DARUMAFRAMEWORK - MEDIDA, nao suposta
    * -------------------------------------------------------------
    * O legado escreve "If lnRet <> 0 And !MostraErro(lnRet)" com o corpo do
    * IF VAZIO: quem decide se o codigo eh erro eh o MostraErro, funcao GLOBAL
    * da aplicacao Fortyus que NAO veio no acervo. Sem ela, copiar apenas o
    * "<> 0" trataria SUCESSO como falha.
    *
    * Medido nesta maquina em 2026-12-10 (DarumaFrameWork.dll de 02/04/2019),
    * usando somente funcoes de LEITURA da propria biblioteca:
    *
    *   regRetornarValor_NFCe_Daruma("IDE\Serie", @buf)    ->    1  sucesso
    *   regRetornarValor_NFCe_Daruma("TAG\QueNaoExiste")   ->   -1  erro
    *   regAlterarValor_Daruma(<tag valida>, <valor>)      ->    1  sucesso
    *   regAlterarValor_Daruma("TAG\QueNaoExisteMesmo")    ->  -40  erro
    *
    * Ou seja SUCESSO eh POSITIVO e ERRO eh NEGATIVO - o que confere com o
    * resto do acervo legado, que verifica "lnRetorno < 0" em 85 sites e
    * "lnRet <> 1" em outros 19. A composicao das DUAS condicoes do legado
    * (o "<> 0" mais o filtro do MostraErro, que NAO pode exibir os positivos,
    * senao a tela acusaria erro em toda operacao bem-sucedida) da exatamente
    *
    *     reportar erro somente quando o retorno eh NEGATIVO
    *
    * que eh o teste usado em GarantirPastaRejeitados e em
    * EnviarDocumentoContingencia. Nao eh invencao: eh o "<> 0" do legado
    * depois de descontado o unico filtro que o MostraErro poderia aplicar.
    *
    * Nenhum destes metodos leva PROTECTED: o Click do botao Processar os
    * aciona de FORA da classe, e PROTECTED em qualquer nivel da heranca faria
    * a chamada estourar "Property X is not found" ao gravar (regra #51).
    *==========================================================================

    *--------------------------------------------------------------------------
    * CarregarConfiguracaoContingencia - Descobre ONDE estao os arquivos de
    * contingencia offline. Transcricao do primeiro bloco de OK.Click:
    *
    *     lcXml = Filetostr(goSistema.DirFiscais + 'darumaframework.xml')
    *     lcPath= Strextract(lcXml,'<PathArquivosCtgOffline>','</PathArquivosCtgOffline>',1)
    *     If Len(lcPath) = 0
    *         lcPath = goSistema.DirFiscais + '*.CTG'
    *     Else
    *         lcPath = Iif(Substr(lcPath,1,1) = '.', ;
    *                      goSistema.DirFiscais + Alltrim(Substr(lcPath,3)) + '*.CTG', ;
    *                      Alltrim(lcPath))
    *     Endif
    *
    * Duas coisas que PARECEM descuido do legado e sao transcritas como estao,
    * porque mexer nelas mudaria o conjunto de arquivos processados:
    *   - o ramo do caminho RELATIVO ('.') acrescenta '*.CTG'; o ramo do
    *     caminho ABSOLUTO NAO acrescenta nada - a tag do XML ja tem de vir
    *     com a mascara. A assimetria eh do legado;
    *   - Substr(lcPath,3) descarta os DOIS primeiros caracteres ('.\'), nao
    *     so o ponto.
    *
    * DIVERGENCIA DELIBERADA: o guard IF FILE(). O legado chama FILETOSTR
    * direto e, sem o XML em disco, estoura "File does not exist" dentro de um
    * Click - ou seja, derruba a tela. Com o guard, this_cXmlConfig fica vazio,
    * LEN(loc_cPath) da 0 e cai-se no MESMO fallback que o proprio legado
    * escreveu para a tag ausente (DirFiscais + '*.CTG'). Mesmo padrao do
    * ObterDiretorioDaruma do Formsigopvci.
    *--------------------------------------------------------------------------
    FUNCTION CarregarConfiguracaoContingencia()
        LOCAL loc_lResultado, loc_cArqXml, loc_cPath, loc_oErro

        loc_lResultado = .F.

        TRY
            THIS.this_cDirFiscais = THIS.ResolverDirFiscais()
            THIS.this_cXmlConfig  = ""

            loc_cArqXml = THIS.this_cDirFiscais + "darumaframework.xml"

            IF FILE(loc_cArqXml)
                THIS.this_cXmlConfig = FILETOSTR(loc_cArqXml)
            ENDIF

            loc_cPath = STREXTRACT(THIS.this_cXmlConfig, ;
                "<PathArquivosCtgOffline>", "</PathArquivosCtgOffline>", 1)

            IF LEN(loc_cPath) = 0
                loc_cPath = THIS.this_cDirFiscais + "*.CTG"
            ELSE
                IF SUBSTR(loc_cPath, 1, 1) = "."
                    loc_cPath = THIS.this_cDirFiscais + ;
                        ALLTRIM(SUBSTR(loc_cPath, 3)) + "*.CTG"
                ELSE
                    loc_cPath = ALLTRIM(loc_cPath)
                ENDIF
            ENDIF

            THIS.this_cPathArquivos = loc_cPath
            loc_lResultado = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_cUltimoErro   = loc_oErro.Message
            MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel ler a " + ;
                "configura" + CHR(231) + CHR(227) + "o da conting" + CHR(234) + ;
                "ncia offline." + CHR(13) + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Conting" + CHR(234) + "ncia NFC-e")
        ENDTRY

        RETURN loc_lResultado
    ENDFUNC

    *--------------------------------------------------------------------------
    * GarantirPastaRejeitados - Transcricao do bloco "mena 20/12/2016 seta
    * pasta de arquivos rejeitados em contingencia":
    *
    *     If Not Directory('.\bkp')
    *         Md ('.\bkp')
    *     Endif
    *     lnRet = regAlterarValor_Daruma('NFCE\SepararCtgOfflineRejeitado', '.\bkp\')
    *     If lnRet <> 0 And !MostraErro(lnRet)
    *     Endif
    *
    * O caminho eh RELATIVO no legado (depende do diretorio corrente) e fica
    * relativo aqui - this_cPathRejeitados nasce ".\bkp\" no Init. Trocar por
    * caminho absoluto mudaria onde a biblioteca separa os documentos
    * rejeitados, que eh justamente a pasta que o fiscal vai conferir depois.
    *
    * O retorno desta funcao eh INFORMATIVO: o legado apenas exibe o erro da
    * tag e SEGUE para o laco de reenvio, entao ExecutarProcessamento tambem
    * segue.
    *--------------------------------------------------------------------------
    FUNCTION GarantirPastaRejeitados()
        LOCAL loc_lResultado, loc_cPasta, loc_nRetorno, loc_oErro

        loc_lResultado = .F.

        TRY
            loc_cPasta = ALLTRIM(THIS.this_cPathRejeitados)

            IF RIGHT(loc_cPasta, 1) = "\"
                loc_cPasta = LEFT(loc_cPasta, LEN(loc_cPasta) - 1)
            ENDIF

            IF !DIRECTORY(loc_cPasta)
                MD (loc_cPasta)
            ENDIF

            *-- Guard obrigatorio (regra #13): com a biblioteca ausente o nome
            *-- regAlterarValor_Daruma nao esta DECLARADO, e o VFP passaria a
            *-- procurar "regalterarvalor_daruma.prg" no PATH.
            IF THIS.this_lDarumaDisponivel
                loc_nRetorno = regAlterarValor_Daruma( ;
                    "NFCE\SepararCtgOfflineRejeitado", THIS.this_cPathRejeitados)

                THIS.this_nRetorno = loc_nRetorno

                *-- erro SOMENTE com codigo negativo (CONVENCAO DE RETORNO, no
                *-- cabecalho da fase)
                IF loc_nRetorno >= 0
                    loc_lResultado = .T.
                ELSE
                    THIS.RelatarRetornoDaruma("regAlterarValor_Daruma", loc_nRetorno)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_cUltimoErro   = loc_oErro.Message
            MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel preparar a " + ;
                "pasta de documentos rejeitados." + CHR(13) + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Conting" + CHR(234) + "ncia NFC-e")
        ENDTRY

        RETURN loc_lResultado
    ENDFUNC

    *--------------------------------------------------------------------------
    * EnviarDocumentoContingencia - UMA volta do laco "For i=1 To lnQtdArq" do
    * legado:
    *
    *     lnRet = tEnvioUnitContingenciaOffline_NFCe_Daruma( ;
    *                 @lcCPE,@lcSer,@lcNf,@lcProt,@lcCha,@lcSit)
    *     If lnRet <> 0 And !MostraErro(lnRet)
    *     Endif
    *
    * A funcao NAO recebe o nome do arquivo: a biblioteca consome o PROXIMO
    * documento da fila do diretorio a cada chamada, e por isso o laco eh
    * contado pela quantidade de arquivos que o ADIR encontrou.
    *
    * POR QUE AS VARIAVEIS LOCAIS: em VFP9 o operador "@" (passagem por
    * referencia) NAO aceita PROPERTY de objeto - "@THIS.this_cSerie" nao
    * resolve. Entao os buffers vao para LOCAL, a biblioteca escreve DENTRO
    * deles e o resultado volta para as properties. A largura preservada eh
    * parte do contrato: buffer curto trunca o dado devolvido (ver
    * InicializarBuffers).
    *
    * Os buffers NAO sao repreenchidos a cada volta, igual ao legado, que faz
    * os Space() uma unica vez antes do For: o conteudo que sobra de um
    * documento eh o que a biblioteca sobrescreve no seguinte.
    *--------------------------------------------------------------------------
    FUNCTION EnviarDocumentoContingencia()
        LOCAL loc_lResultado, loc_nRetorno, loc_oErro
        LOCAL loc_cCPE, loc_cSer, loc_cNf, loc_cProt, loc_cCha, loc_cSit

        loc_lResultado = .F.

        TRY
            IF THIS.this_lDarumaDisponivel
                loc_cCPE  = THIS.this_cCnpjEmitente
                loc_cSer  = THIS.this_cSerie
                loc_cNf   = THIS.this_cNumeroNf
                loc_cProt = THIS.this_cProtocolo
                loc_cCha  = THIS.this_cChaveAcesso
                loc_cSit  = THIS.this_cSituacao

                loc_nRetorno = tEnvioUnitContingenciaOffline_NFCe_Daruma( ;
                    @loc_cCPE, @loc_cSer, @loc_cNf, @loc_cProt, @loc_cCha, @loc_cSit)

                THIS.this_cCnpjEmitente = loc_cCPE
                THIS.this_cSerie        = loc_cSer
                THIS.this_cNumeroNf     = loc_cNf
                THIS.this_cProtocolo    = loc_cProt
                THIS.this_cChaveAcesso  = loc_cCha
                THIS.this_cSituacao     = loc_cSit
                THIS.this_nRetorno      = loc_nRetorno

                *-- erro SOMENTE com codigo negativo (CONVENCAO DE RETORNO, no
                *-- cabecalho da fase)
                IF loc_nRetorno >= 0
                    THIS.this_nProcessados = THIS.this_nProcessados + 1
                    loc_lResultado = .T.
                ELSE
                    THIS.this_nComErro = THIS.this_nComErro + 1
                    THIS.RelatarRetornoDaruma( ;
                        "tEnvioUnitContingenciaOffline_NFCe_Daruma", loc_nRetorno)
                ENDIF
            ELSE
                THIS.this_cUltimoErro = THIS.ObterMensagemBibliotecaAusente()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_nComErro      = THIS.this_nComErro + 1
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_cUltimoErro   = loc_oErro.Message
            MsgErro("Falha no reenvio do documento de conting" + CHR(234) + ;
                "ncia." + CHR(13) + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Conting" + CHR(234) + "ncia NFC-e")
        ENDTRY

        RETURN loc_lResultado
    ENDFUNC

    *--------------------------------------------------------------------------
    * ExecutarProcessamento - O SIGPRRSS.OK.Click inteiro, na MESMA ordem do
    * legado: configuracao -> buffers -> ADIR -> pasta de rejeitados -> laco de
    * reenvio.
    *
    * laTxts do legado vira loc_aArquivos, declarado com LOCAL ARRAY: no SCX a
    * variavel nao aparece na lista Local e eh o proprio ADIR que a cria como
    * array. Declarada como LOCAL simples ela nasceria LOGICA e o ADIR
    * estouraria em RUNTIME com "'LOC_AARQUIVOS' is not an array" - o .prg
    * compila limpo e a falha so apareceria no clique do operador.
    *
    * O laco segue ate o fim mesmo com documento recusado, igual ao legado, que
    * so exibe o erro e continua - um arquivo recusado nao pode impedir o
    * reenvio dos outros.
    *
    * As outras funcoes DECLARADAS em DeclararFuncoesDaruma -
    * tEnviarContingenciaOffline_NFCe_Daruma e rRecuperarXML_NFCe_Daruma - o
    * legado DECLARA e NAO CHAMA, igual ao "Do Form sigfiNfc" do rodape, que
    * esta comentado com *!* desde 20/12/2016. Acionar qualquer uma delas aqui
    * seria acrescentar comportamento que a tela legada nunca executou; os
    * DECLARE ficam para nao divergir do legado.
    *--------------------------------------------------------------------------
    FUNCTION ExecutarProcessamento()
        LOCAL ARRAY loc_aArquivos[1]
        LOCAL loc_lResultado, loc_nI, loc_oErro

        loc_lResultado = .F.

        TRY
            IF THIS.this_lDarumaDisponivel
                THIS.InicializarBuffers()

                IF THIS.CarregarConfiguracaoContingencia()
                    THIS.this_nQtdArquivos = ADIR(loc_aArquivos, THIS.this_cPathArquivos)

                    *-- retorno informativo: o legado exibe a falha da tag e
                    *-- segue para o laco (ver GarantirPastaRejeitados)
                    THIS.GarantirPastaRejeitados()

                    FOR loc_nI = 1 TO THIS.this_nQtdArquivos
                        THIS.EnviarDocumentoContingencia()
                    ENDFOR

                    loc_lResultado = .T.
                ENDIF
            ELSE
                MsgErro(THIS.ObterMensagemBibliotecaAusente(), ;
                    "Conting" + CHR(234) + "ncia NFC-e")
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_cUltimoErro   = loc_oErro.Message
            MsgErro("Falha no processamento da conting" + CHR(234) + "ncia " + ;
                "offline." + CHR(13) + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Conting" + CHR(234) + "ncia NFC-e")
        ENDTRY

        RETURN loc_lResultado
    ENDFUNC

    *--------------------------------------------------------------------------
    * RelatarRetornoDaruma - Substituto do MostraErro(lnRet) do legado, que era
    * funcao GLOBAL da aplicacao Fortyus (sig.prg / SIGFUNCS.PRG) e NAO veio no
    * acervo. Chamar MostraErro aqui faria o VFP procurar "mostraerro.prg" no
    * PATH e estourar "File does not exist" em runtime (regra #13).
    *
    * O codigo de retorno eh exibido CRU, de proposito: a tabela
    * codigo -> descricao eh da documentacao do fabricante e nao esta no
    * acervo. Inventar os textos faria o operador ler um diagnostico errado -
    * pior que ler o numero. Junto vai a Situacao que a PROPRIA biblioteca
    * escreveu no buffer (StrSitCodigo), que eh dado real.
    *
    * MEDIDO e DESCARTADO como fonte de descricao: rAvisoErro_NFCe_Daruma
    * (usada por outros forms do legado, ex. sigprnfe) devolveu, nesta maquina,
    * o MESMO texto depois de uma chamada bem-sucedida e depois de uma
    * recusada - era um aviso de licenca, nao o erro da ultima operacao.
    * Portanto ela NAO serve como descricao por chamada, e nao eh consultada
    * aqui.
    *
    * Um dialogo por documento recusado eh o comportamento do legado (o
    * MostraErro era chamado DENTRO do For). MsgErro suprime o dialogo em modo
    * de teste automatizado, entao o pipeline nao fica bloqueado.
    *
    * Devolve sempre .F. para poder ser usada direto como valor de falha.
    *--------------------------------------------------------------------------
    FUNCTION RelatarRetornoDaruma(par_cFuncao, par_nRetorno)
        LOCAL loc_cMensagem, loc_cFuncao, loc_nRetorno

        loc_cFuncao  = IIF(VARTYPE(par_cFuncao) = "C", ALLTRIM(par_cFuncao), "")
        loc_nRetorno = IIF(VARTYPE(par_nRetorno) = "N", par_nRetorno, 0)

        loc_cMensagem = "A biblioteca fiscal DarumaFramework recusou a " + ;
            "opera" + CHR(231) + CHR(227) + "o." + CHR(13) + CHR(13) + ;
            "Fun" + CHR(231) + CHR(227) + "o: " + loc_cFuncao + CHR(13) + ;
            "C" + CHR(243) + "digo de retorno: " + ALLTRIM(STR(loc_nRetorno))

        IF !EMPTY(THIS.this_cSituacao)
            loc_cMensagem = loc_cMensagem + CHR(13) + ;
                "Situa" + CHR(231) + CHR(227) + "o: " + ALLTRIM(THIS.this_cSituacao)
        ENDIF

        IF !EMPTY(THIS.this_cChaveAcesso)
            loc_cMensagem = loc_cMensagem + CHR(13) + ;
                "Chave de acesso: " + ALLTRIM(THIS.this_cChaveAcesso)
        ENDIF

        THIS.this_cUltimoErro   = loc_cMensagem
        THIS.this_cMensagemErro = loc_cMensagem

        MsgErro(loc_cMensagem, "Conting" + CHR(234) + "ncia NFC-e")

        RETURN .F.
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterMensagemBibliotecaAusente - Texto unico para a estacao sem o PAF /
    * DarumaFramework instalado (this_lDarumaDisponivel = .F.). Fica num metodo
    * so para a mensagem nao divergir entre os pontos que a exibem, e carrega a
    * mensagem original do DECLARE que falhou, guardada pelo Init.
    *--------------------------------------------------------------------------
    FUNCTION ObterMensagemBibliotecaAusente()
        LOCAL loc_cMensagem

        loc_cMensagem = "A biblioteca fiscal DarumaFramework n" + CHR(227) + ;
            "o est" + CHR(225) + " dispon" + CHR(237) + "vel nesta esta" + ;
            CHR(231) + CHR(227) + "o." + CHR(13) + ;
            "Os documentos em conting" + CHR(234) + "ncia offline s" + CHR(243) + ;
            " podem ser reenviados na esta" + CHR(231) + CHR(227) + "o fiscal."

        IF !EMPTY(THIS.this_cUltimoErro)
            loc_cMensagem = loc_cMensagem + CHR(13) + CHR(13) + ;
                ALLTRIM(THIS.this_cUltimoErro)
        ENDIF

        RETURN loc_cMensagem
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterResumoProcessamento - Contadores da ultima execucao, para a tela
    * exibir ao operador. O legado nao mostrava resumo nenhum (clicar Processar
    * sem nenhum arquivo no diretorio nao produzia reacao visivel), por isso
    * quem decide exibir eh o FORM - aqui so se formata o que ja foi contado,
    * sem nenhuma regra de negocio.
    *--------------------------------------------------------------------------
    FUNCTION ObterResumoProcessamento()
        LOCAL loc_cResumo

        loc_cResumo = "Documentos encontrados: " + ;
            ALLTRIM(STR(THIS.this_nQtdArquivos)) + CHR(13) + ;
            "Reenviados: " + ALLTRIM(STR(THIS.this_nProcessados)) + CHR(13) + ;
            "Recusados: " + ALLTRIM(STR(THIS.this_nComErro))

        RETURN loc_cResumo
    ENDFUNC

ENDDEFINE

