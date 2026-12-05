# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06_testForm
- Tentativa: 1/10
- Mensagem: Teste de formulario falhou com exit code 1.

## CONTEXTO DO ERRO

### LOG DA ETAPA (06_testForm):
[2026-12-04 22:30:21] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-04 22:30:21] [INFO] Config FPW: (nao fornecido)
[2026-12-04 22:30:21] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-04 22:30:21] [INFO] Timeout: 300 segundos
[2026-12-04 22:30:21] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_yhwyuzcg.prg
[2026-12-04 22:30:21] [INFO] Conteudo do wrapper:
[2026-12-04 22:30:21] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'Formsigrepca', 'C:\4c\tasks\task828\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'Formsigrepca', 'C:\4c\tasks\task828\logs\06_testForm.log'
QUIT

[2026-12-04 22:30:21] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_yhwyuzcg.prg
[2026-12-04 22:30:21] [INFO] VFP output esperado em: C:\4c\tasks\task828\vfp_output.txt
[2026-12-04 22:30:21] [INFO] Executando Visual FoxPro 9...
[2026-12-04 22:30:21] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_yhwyuzcg.prg
[2026-12-04 22:30:21] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_yhwyuzcg.prg
[2026-12-04 22:30:21] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: Formsigrepca
Inicio: 04/12/2026 22:30:21

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
OK - Conectado ao banco (Handle: 1)

[ETAPA 2] Criando objeto do formulario...
OK - Objeto criado com sucesso
     Tipo: O
     Classe: Formsigrepca

[ETAPA 3] Mostrando formulario (nao-modal)...
ERRO - Excecao ao mostrar formulario:
     Mensagem: Property WINDOWTYPE is read-only.

=== RESULTADO DO TESTE ===
Fim: 04/12/2026 22:30:43
Duracao: 22 segundos
Return Code: 2
Status: ERRO AO MOSTRAR FORM

===========================
[2026-12-04 22:30:43] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-04 22:30:43] [INFO] VFP9 finalizado em 21.968062 segundos
[2026-12-04 22:30:43] [INFO] Exit Code: 
[2026-12-04 22:30:43] [INFO] 
[2026-12-04 22:30:43] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-04 22:30:43] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_yhwyuzcg.prg
[2026-12-04 22:30:43] [INFO] 
[2026-12-04 22:30:43] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-04 22:30:43] [INFO] * Auto-generated wrapper for parameters
[2026-12-04 22:30:43] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-04 22:30:43] [INFO] * Parameters: 'Formsigrepca', 'C:\4c\tasks\task828\logs\06_testForm.log'
[2026-12-04 22:30:43] [INFO] 
[2026-12-04 22:30:43] [INFO] * Anti-dialog protections for unattended execution
[2026-12-04 22:30:43] [INFO] SET SAFETY OFF
[2026-12-04 22:30:43] [INFO] SET RESOURCE OFF
[2026-12-04 22:30:43] [INFO] SET TALK OFF
[2026-12-04 22:30:43] [INFO] SET NOTIFY OFF
[2026-12-04 22:30:43] [INFO] SYS(2335, 0)
[2026-12-04 22:30:43] [INFO] 
[2026-12-04 22:30:43] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'Formsigrepca', 'C:\4c\tasks\task828\logs\06_testForm.log'
[2026-12-04 22:30:43] [INFO] QUIT
[2026-12-04 22:30:43] [INFO] 
[2026-12-04 22:30:43] [INFO] === Fim do Wrapper.prg ===
[2026-12-04 22:30:43] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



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

### FORM (C:\4c\projeto\app\forms\relatorios\Formsigrepca.prg):
*==============================================================================
* FORMSIGREPCA.PRG
* Impressoes (Etiquetas / Composicao de Produto)
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: sigrepca.SCX (frmrelatorio)
*
* ATENCAO: Este form e aberto por OUTRA tela (selecao de produtos para
*   impressao), que passa Operacao/Numero/Empresa via parametros do Init()
*   e deixa o cursor CrImagens (produtos marcados) ja populado. Por isso o
*   form usa DataSession = 1 (sessao corrente) - DataSession = 2 (privada)
*   tornaria o CrImagens do chamador invisivel para este form/BO.
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais do form (Width=800, Height=300 - exatos do SCX)
*   * Init(par_cOperacao, par_nNumero, par_cEmpresa) / InicializarForm() / Destroy()
*   * ConfigurarCabecalho()  (cntSombra do legado: titulo "Impress?es")
*   * ConfigurarBotoes()     (btnReport do legado: Visualiza/Imprime/DocExcel/sair)
*   * ConfigurarPageFrame()  (PageFrame com 1 pagina - equivalente flat do legado,
*       que nao tem PageFrame nenhum; mantido por compatibilidade com o pipeline
*       multi-fase, que espera ConfigurarPaginaLista() nas fases seguintes)
* FASE 4/8 - Form - Pagina de opcoes de impressao
*   * ConfigurarPaginaLista() - 9 checkboxes de opcoes (chkImpVenda..chk_compo),
*       propriedades transcritas do dump do SCX (Top do layout.json - 85 do
*       pgf_4c_Paginas, Left/Width/Height/Font/Alignment/BackStyle/Caption/
*       ForeColor/SpecialEffect/Style/TabIndex exatos)
*   * AlternarPagina() - funil unico de Visible + ActivePage do PageFrame
* FASE 5/8 - Form - OptionGroup OpcRel (10 opcoes de relatorio)
*   * ConfigurarPaginaLista() - acrescenta obj_4c_OpcRel (OptionGroup,
*       ButtonCount=10), com Top/Left/Width/Height/Caption/TabIndex de cada
*       Buttons(N) transcritos do dump do SCX (Top do layout.json - 85 do
*       pgf_4c_Paginas). Value inicial = 9 ("Imagem c/ Codigo de Barra"),
*       fiel ao legado - NUNCA setar ButtonsValue direto (regra
*       CLAUDE.md "OptionGroup Value type mismatch"), selecao via .Value
*       do grupo
* FASE 6/8 - Form - BINDEVENT + OpcRelInteractiveChange (fiel ao OpcRel.InteractiveChange
*   do legado: visibilidade dos 9 checkboxes conforme a opcao de relatorio escolhida,
*   gated por fChecaAcesso, e selecao automatica de chkImpVenda/ChkPeso na opcao 10).
*   Chamado uma vez no setup (equivalente ao ".OpcRel.InteractiveChange()" do Init legado)
*   e a cada troca interativa de opcao via BINDEVENT. Sem lookups/campos adicionais nesta
*   fase - layout.json/comportamento.json nao tem outros campos (form flat so com
*   checkboxes + OptionGroup, ja completos nas Fases 4-5)
* FASE 7/8 - Form - Eventos principais (os 4 ramos do btnReport.Click legado)
*   * ConfigurarEventosBotoes() - BINDEVENT dos 4 botoes do cmg_4c_Botoes +
*       controle de acesso do btnReport.Init (lAcImprimir / lAcExcel via
*       fChecaAcesso, que desabilita Imprimir / Arquivos Email)
*   * FormParaRelatorio()  - fonte unica da copia dos filtros da tela para o
*       BO (OpcRel.Value -> this_nTipoRelatorio e os 9 checkboxes -> as 9
*       properties logicas), equivalente ao bloco de leitura de controles do
*       "processamento" legado
*   * BtnVisualizarClick() - ramo This.Value = 1 (fInibirBtn + Visualizar)
*   * BtnImprimirClick()   - ramo This.Value = 2 (gated por lAcImprimir)
*   * BtnDocumentoClick()  - ramo This.Value = 3 (gated por lAcExcel;
*       PUTFILE no lugar do form SigPrPdf + guarda "Used() And Not Eof()")
*   * DocumentoExcel()     - porte de frmrelatorio.DocumentoExcel
*       (fVerificaPasta + COPY TO Xl5 / delimitado por ";")
*   * BtnEncerrarClick()   - ramo This.Value = 4 (ThisForm.Release)
*   NAO liga o botao 3 ao "PROCEDURE documento" do SCX: esse metodo eh codigo
*   ORFAO (o btnReport.Click do framework so o chama em linhas comentadas) -
*   ver o bloco de divergencias deliberadas junto dos handlers
* FASE 8/8 - Form - Eventos auxiliares e consolidacao final
*   Os nomes desta fase sao CONTRATO DO PIPELINE (convencao de form CRUD), nao
*   objetos do SCX: o SIGREPCA eh frmrelatorio FLAT, sem pagina de Lista, sem
*   grade, sem registro em edicao e sem botao de gravar. Cada um eh o
*   equivalente funcional do nome neste tipo de tela, sem inventar botao, campo
*   ou lista que o legado nao tem (PILAR 1):
*   * BtnBuscarClick()       -> delega a BtnVisualizarClick (em REPORT, "buscar"
*       eh gerar o resultado na tela)
*   * BtnSalvarClick()       -> delega a BtnImprimirClick (nada a persistir;
*       materializar o relatorio eh imprimi-lo)
*   * BtnCancelarClick()     -> descarta o residuo da tentativa anterior
*       (mensagem de erro no form E no BO, arquivo de saida), repinta e
*       reposiciona o foco. NAO apaga as opcoes escolhidas (regra #50) e NAO
*       fecha o form - a saida eh o botao 4
*   * HabilitarCampos()      -> chaveia os 9 CheckBox + o OptionGroup + os tres
*       botoes de geracao; default do parametro AUSENTE por PCOUNT() (sem ele a
*       chamada sem argumento desabilitaria a tela inteira), Buttons(2)/(3)
*       limitados por lAcImprimir/lAcExcel e Buttons(4) sempre habilitado
*   * LimparCampos()         -> reproduz o fim do Init legado (OpcRel.Value = 9
*       seguido do InteractiveChange) e devolve as opcoes do BO ao default
*   * CarregarLista()        -> repinta a pagina (o form nao tem grade)
*   * AjustarBotoesPorModo() -> estado dos 4 botoes do btnReport
*   * FormParaBO()           -> delega a FormParaRelatorio (fonte unica)
*   * BOParaForm()           -> volta exata de FormParaRelatorio; OpcRel.Value,
*       depois OpcRelInteractiveChange (que ZERA os CheckBox) e so entao os
*       valores - invertido, apagaria o que acabou de restaurar
*   Verificado no VFP9 em 2026-12-04: COMPILE sem .ERR (com controle negativo),
*   CREATEOBJECT do form OK, CarregarLista/AjustarBotoesPorModo/HabilitarCampos/
*   BtnCancelarClick chamados de FORA da classe (PEMSTATUS attr 2 = .F.),
*   LimparCampos/FormParaBO/BOParaForm protegidos, ida-e-volta FormParaBO ->
*   BOParaForm preservando opcao 3 + chkImpCusto, HabilitarCampos() sem
*   argumento religando a tela e BtnCancelarClick preservando a opcao escolhida
*   sem liberar o form
*==============================================================================

DEFINE CLASS Formsigrepca AS FormBase

    *-- Dimensoes e aparencia (Width=800/Height=300 exatos do SCX original)
    Height      = 300
    Width       = 800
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

    *-- Parametros recebidos no Init (Lparameters pOpe, pNum, pEmp do legado)
    this_cOperacaoRecebida = ""
    this_nNumeroRecebido   = 0
    this_cEmpresaRecebida  = ""

    *-- Controle de acesso dos botoes Imprimir/DocExcel (lAcImprimir/lAcExcel
    *   do frmrelatorio legado, resolvidos em ConfigurarEventosBotoes)
    this_lAcImprimir = .F.
    this_lAcExcel    = .F.

    *-- Arquivo de saida do botao "Arquivos Email" (pcArqEmail do legado)
    this_cArqEmail   = ""

    *--------------------------------------------------------------------------
    * Init - Recebe os parametros de filtro vindos do form chamador (tela de
    *   selecao de produtos) e delega para FormBase.Init() -> InicializarForm().
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_cOperacao, par_nNumero, par_cEmpresa)
        THIS.this_cOperacaoRecebida = IIF(TYPE("par_cOperacao") = "C", par_cOperacao, "")
        THIS.this_nNumeroRecebido   = IIF(TYPE("par_nNumero") = "N", par_nNumero, 0)
        THIS.this_cEmpresaRecebida  = IIF(TYPE("par_cEmpresa") = "C", par_cEmpresa, "")
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura base do formulario de relatorio
    *   1. Define Caption / Picture (fundo)
    *   2. Cria sigrepcaBO com os parametros recebidos no Init
    *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso   = .F.
        loc_lContinuar = .T.
        TRY
            THIS.Caption = "Impress" + CHR(245) + "es"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio com os parametros recebidos no Init
            THIS.this_oRelatorio = CREATEOBJECT("sigrepcaBO", ;
                THIS.this_cOperacaoRecebida, THIS.this_nNumeroRecebido, THIS.this_cEmpresaRecebida)
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar sigrepcaBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            IF loc_lContinuar
                *-- Cabecalho escuro com titulo (equivalente a cntSombra)
                THIS.ConfigurarCabecalho()

                *-- Botoes do relatorio (Visualizar / Imprimir / Arquivos Email / Encerrar)
                THIS.ConfigurarBotoes()

                *-- Eventos Click dos 4 botoes + controle de acesso (Fase 7/8)
                THIS.ConfigurarEventosBotoes()

                *-- PageFrame com pagina unica de opcoes de impressao
                THIS.ConfigurarPageFrame()

                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                THIS.Visible = .T.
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
    *   Equivalente ao cntSombra do frmrelatorio legado (sem overrides no SCX,
    *   usa os valores de classe do framework: Top=0, Left=-1, Height=80).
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
                .Caption   = "Impress" + CHR(245) + "es"
                .FontName  = "Tahoma"
                .FontSize  = 16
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
                .Caption   = "Impress" + CHR(245) + "es"
                .FontName  = "Tahoma"
                .FontSize  = 16
                .FontBold  = .T.
                .ForeColor = RGB(255, 255, 255)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes - CommandGroup com botoes de relatorio (btnReport legado)
    *   Overrides EXATOS do SCX: btnReport Top=-2, Left=495, Width=310, Height=85;
    *   botoes Width=75, Height=75, Lefts=5/80/155/230 (SCX precede os defaults
    *   do framework - regra CLAUDE.md "REPORT btnReport geometria").
    *   Eventos Click e controle de acesso vinculados em
    *   ConfigurarEventosBotoes() (Fase 7/8).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        WITH THIS.cmg_4c_Botoes
            .Top           = -2
            .Left          = 495
            .Width         = 310
            .Height        = 85
            .ButtonCount   = 4
            .BackStyle     = 0
            .BorderStyle   = 0
            .BorderColor   = RGB(136, 189, 188)
            .SpecialEffect = 1
            .Themes        = .F.
            .Visible       = .T.

            *-- Visualiza (preview em tela)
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

            *-- Imprime (impressora com dialogo)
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

            *-- DocExcel (impressao direta, sem dialogo - this_oRelatorio.ImprimirSemDialogo)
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

            *-- Sair (Encerrar - Cancel=.T. dispara no ESC)
            WITH .Buttons(4)
                .Top             = 5
                .Left            = 230
                .Width           = 75
                .Height          = 75
                .Caption         = "Encerrar"
                .WordWrap        = .T.
                .Cancel          = .T.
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
    * ConfigurarPageFrame - PageFrame com 1 pagina ("Op" + CHR(231) + CHR(245) + "es")
    *   O SCX legado NAO tem PageFrame (checkboxes/OpcRel ficam direto no form) -
    *   o PageFrame unico aqui existe so por compatibilidade com o pipeline
    *   multi-fase (que espera ConfigurarPaginaLista() nas fases seguintes),
    *   com Tabs = .F. para nao exibir nenhuma aba (fiel ao layout flat do legado).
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
        loc_oPgf.Page1.Caption   = "Op" + CHR(231) + CHR(245) + "es"
        loc_oPgf.Page1.FontName  = "Tahoma"
        loc_oPgf.Page1.FontSize  = 8
        loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
        loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
        loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)

        *-- Checkboxes de opcoes de impressao e OptionGroup OpcRel (Fases 4-6)
        THIS.ConfigurarPaginaLista()

        *-- Exibe a pagina de opcoes pelo funil unico (AlternarPagina)
        THIS.AlternarPagina(1)

        *-- Equivalente ao ".OpcRel.InteractiveChange()" chamado no Init do
        *   legado - aplica a visibilidade inicial dos checkboxes conforme
        *   a opcao padrao (Value = 9, "Imagem c/ Codigo de Barra")
        THIS.OpcRelInteractiveChange()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - Adiciona os checkboxes de opcoes de impressao
    *   na Page1 (Fase 4/8). O OptionGroup OpcRel entra na Fase 5/8. Nome
    *   mantido por compatibilidade com o pipeline multi-fase (validador da
    *   Fase 4 exige este nome). Em forms CRUD esta seria a pagina de Lista;
    *   aqui eh a pagina unica de opcoes de impressao do REPORT.
    *   Posicoes: Top do layout.json (coordenadas do form) - 85 (Top do
    *   pgf_4c_Paginas), Left mantido igual ao layout.json.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *-- chkImpVenda (form Top=209 -> page Top=124)
        loc_oPagina.AddObject("chk_4c_ChkImpVenda", "CheckBox")
        WITH loc_oPagina.chk_4c_ChkImpVenda
            .Top       = 124
            .Left      = 187
            .Width     = 78
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .SpecialEffect = 0
            .Style     = 0
            .TabIndex  = 3
            .BackStyle = 0
            .Caption   = "Pre" + CHR(231) + "o Ve\<nda"
            .ForeColor = RGB(90, 90, 90)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- chkImpCompo (form Top=209 -> page Top=124)
        loc_oPagina.AddObject("chk_4c_ChkImpCompo", "CheckBox")
        WITH loc_oPagina.chk_4c_ChkImpCompo
            .Top       = 124
            .Left      = 285
            .Width     = 105
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .SpecialEffect = 0
            .Style     = 0
            .TabIndex  = 4
            .BackStyle = 0
            .Caption   = "Pre" + CHR(231) + "o C\<omposi" + CHR(231) + CHR(227) + "o"
            .ForeColor = RGB(90, 90, 90)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- chkImpCusto (form Top=209 -> page Top=124)
        loc_oPagina.AddObject("chk_4c_ChkImpCusto", "CheckBox")
        WITH loc_oPagina.chk_4c_ChkImpCusto
            .Top       = 124
            .Left      = 416
            .Width     = 76
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .SpecialEffect = 0
            .Style     = 0
            .TabIndex  = 5
            .BackStyle = 0
            .Caption   = "Pre" + CHR(231) + "o \<Custo"
            .ForeColor = RGB(90, 90, 90)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- chkImpRef (form Top=209 -> page Top=124)
        loc_oPagina.AddObject("chk_4c_ChkImpRef", "CheckBox")
        WITH loc_oPagina.chk_4c_ChkImpRef
            .Top       = 124
            .Left      = 525
            .Width     = 93
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .SpecialEffect = 0
            .Style     = 0
            .TabIndex  = 6
            .BackStyle = 0
            .Caption   = "\<Ref Fornecedor"
            .ForeColor = RGB(90, 90, 90)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- ChkDesc (form Top=226 -> page Top=141)
        loc_oPagina.AddObject("chk_4c_ChkDesc", "CheckBox")
        WITH loc_oPagina.chk_4c_ChkDesc
            .Top       = 141
            .Left      = 187
            .Width     = 64
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .SpecialEffect = 0
            .Style     = 0
            .TabIndex  = 7
            .BackStyle = 0
            .Caption   = "\<Descri" + CHR(231) + CHR(227) + "o"
            .ForeColor = RGB(90, 90, 90)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- ChkPeso (form Top=226 -> page Top=141)
        loc_oPagina.AddObject("chk_4c_ChkPeso", "CheckBox")
        WITH loc_oPagina.chk_4c_ChkPeso
            .Top       = 141
            .Left      = 285
            .Width     = 41
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .SpecialEffect = 0
            .Style     = 0
            .TabIndex  = 8
            .BackStyle = 0
            .Caption   = "\<Peso"
            .ForeColor = RGB(90, 90, 90)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- chkImpFor (form Top=226 -> page Top=141)
        loc_oPagina.AddObject("chk_4c_ChkImpFor", "CheckBox")
        WITH loc_oPagina.chk_4c_ChkImpFor
            .Top       = 141
            .Left      = 416
            .Width     = 73
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .SpecialEffect = 0
            .Style     = 0
            .TabIndex  = 9
            .BackStyle = 0
            .Caption   = "\<Fornecedor"
            .ForeColor = RGB(90, 90, 90)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- chkImpObs (form Top=227 -> page Top=142)
        loc_oPagina.AddObject("chk_4c_ChkImpObs", "CheckBox")
        WITH loc_oPagina.chk_4c_ChkImpObs
            .Top       = 142
            .Left      = 525
            .Width     = 81
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .SpecialEffect = 0
            .Style     = 0
            .TabIndex  = 10
            .BackStyle = 0
            .Caption   = "O\<bs. Compra"
            .ForeColor = RGB(90, 90, 90)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- chk_compo (form Top=243 -> page Top=158)
        loc_oPagina.AddObject("chk_4c_Chk_compo", "CheckBox")
        WITH loc_oPagina.chk_4c_Chk_compo
            .Top       = 158
            .Left      = 187
            .Width     = 75
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .SpecialEffect = 0
            .Style     = 0
            .TabIndex  = 11
            .BackStyle = 0
            .Caption   = "Composi" + CHR(231) + CHR(227) + "o"
            .ForeColor = RGB(90, 90, 90)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- OpcRel (form Top=108/Left=182/Width=388/Height=96 -> page Top=23)
        *   10 opcoes de tipo de relatorio (Value = indice 1-based do botao,
        *   NUNCA setar ButtonsValue direto - regra CLAUDE.md "OptionGroup
        *   Value type mismatch" - selecao inicial via .Value do GRUPO no final)
        loc_oPagina.AddObject("obj_4c_OpcRel", "OptionGroup")
        WITH loc_oPagina.obj_4c_OpcRel
            .Top         = 23
            .Left        = 182
            .Width       = 388
            .Height      = 96
            .ButtonCount = 10
            .BackStyle   = 0
            .TabIndex    = 1
            .Visible     = .T.

            *-- Buttons(1): Relacao de Pecas
            WITH .Buttons(1)
                .Top       = 5
                .Left      = 5
                .TabIndex  = 1
                .AutoSize  = .T.
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Rela" + CHR(231) + CHR(227) + "o de Pe" + CHR(231) + "as"
            ENDWITH

            *-- Buttons(2): Composicao Completa
            WITH .Buttons(2)
                .Top       = 22
                .Left      = 5
                .TabIndex  = 2
                .AutoSize  = .T.
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Composi" + CHR(231) + CHR(227) + "o Completa"
            ENDWITH

            *-- Buttons(3): Composicao Simplificada
            WITH .Buttons(3)
                .Top       = 40
                .Left      = 5
                .Width     = 133
                .Height    = 15
                .TabIndex  = 4
                .AutoSize  = .T.
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Composi" + CHR(231) + CHR(227) + "o Simplificada"
                .WordWrap        = .T.
            ENDWITH

            *-- Buttons(4): Composicao pela Observacao
            WITH .Buttons(4)
                .Top       = 58
                .Left      = 5
                .Width     = 159
                .Height    = 15
                .TabIndex  = 5
                .AutoSize  = .T.
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Composi" + CHR(231) + CHR(227) + "o pela Observa" + CHR(231) + CHR(227) + "o"
                .WordWrap        = .T.
            ENDWITH

            *-- Buttons(5): Relacao Simplificada
            WITH .Buttons(5)
                .Top       = 76
                .Left      = 5
                .Width     = 114
                .Height    = 15
                .TabIndex  = 6
                .AutoSize  = .T.
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Rela" + CHR(231) + CHR(227) + "o Simplificada"
            ENDWITH

            *-- Buttons(6): Relacao com Pedras
            WITH .Buttons(6)
                .Top       = 5
                .Left      = 235
                .Width     = 114
                .Height    = 15
                .TabIndex  = 7
                .AutoSize  = .T.
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Rela" + CHR(231) + CHR(227) + "o com Pedras"
            ENDWITH

            *-- Buttons(7): Impressao de Imagens
            WITH .Buttons(7)
                .Top       = 22
                .Left      = 235
                .Width     = 127
                .Height    = 15
                .TabIndex  = 8
                .AutoSize  = .T.
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Impress" + CHR(227) + "o de Imagens"
            ENDWITH

            *-- Buttons(8): 1 Imagem por Folha
            WITH .Buttons(8)
                .Top       = 40
                .Left      = 235
                .Width     = 113
                .Height    = 15
                .TabIndex  = 9
                .AutoSize  = .T.
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "1 Imagem por Folha"
            ENDWITH

            *-- Buttons(9): Imagem c/ Codigo de Barra (selecao padrao do legado)
            WITH .Buttons(9)
                .Top       = 58
                .Left      = 235
                .Width     = 148
                .Height    = 15
                .TabIndex  = 3
                .AutoSize  = .T.
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Imagem c/ C" + CHR(243) + "digo de Barra"
            ENDWITH

            *-- Buttons(10): Descritivo de Composicao
            WITH .Buttons(10)
                .Top       = 75
                .Left      = 235
                .Width     = 140
                .Height    = 15
                .AutoSize  = .T.
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Descritivo de Composi" + CHR(231) + CHR(227) + "o"
            ENDWITH

            *-- Valor inicial (legado: OpcRel.Value = 9 "Imagem c/ Codigo de Barra")
            .Value = 9
        ENDWITH

        *-- InteractiveChange do OpcRel (visibilidade dos checkboxes por opcao)
        BINDEVENT(loc_oPagina.obj_4c_OpcRel, "InteractiveChange", THIS, "OpcRelInteractiveChange")
    ENDPROC

    *--------------------------------------------------------------------------
    * OpcRelInteractiveChange - Equivalente ao InteractiveChange do OpcRel
    *   no legado: a opcao de relatorio escolhida determina quais checkboxes
    *   ficam visiveis (e permitidos por fChecaAcesso) e zera o Value de
    *   TODOS os checkboxes da pagina, religando apenas chkImpVenda/ChkPeso
    *   quando a opcao eh 10 ("Descritivo de Composicao").
    *   PUBLIC de proposito: ligado via BINDEVENT ao obj_4c_OpcRel (regra
    *   CLAUDE.md #3 - BINDEVENT exige metodo PUBLIC).
    *--------------------------------------------------------------------------
    PROCEDURE OpcRelInteractiveChange()
        LOCAL loc_oPg, loc_nValor

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPg = THIS.pgf_4c_Paginas.Page1
        IF !PEMSTATUS(loc_oPg, "obj_4c_OpcRel", 5)
            RETURN
        ENDIF
        loc_nValor = loc_oPg.obj_4c_OpcRel.Value

        loc_oPg.chk_4c_ChkImpVenda.Visible = INLIST(loc_nValor, 2, 3, 4, 6, 10) AND fChecaAcesso("SigRePca", "VVENDA")
        loc_oPg.chk_4c_ChkImpCompo.Visible = INLIST(loc_nValor, 3, 4)          AND fChecaAcesso("SigRePca", "VCOMPO")
        loc_oPg.chk_4c_ChkImpCusto.Visible = INLIST(loc_nValor, 3)             AND fChecaAcesso("SigRePca", "VCUSTO")
        loc_oPg.chk_4c_ChkImpRef.Visible   = INLIST(loc_nValor, 3, 5)          AND fChecaAcesso("SigRePca", "REFFOR")
        loc_oPg.chk_4c_ChkDesc.Visible     = INLIST(loc_nValor, 1, 7)          AND fChecaAcesso("SigRePca", "DESCRI")
        loc_oPg.chk_4c_ChkPeso.Visible     = INLIST(loc_nValor, 1, 10)         AND fChecaAcesso("SigRePca", "PESOS")
        loc_oPg.chk_4c_ChkImpFor.Visible   = INLIST(loc_nValor, 3)             AND fChecaAcesso("SigRePca", "FORNEC")
        loc_oPg.chk_4c_ChkImpObs.Visible   = INLIST(loc_nValor, 1, 3, 7)       AND fChecaAcesso("SigRePca", "OBSCOM")
        loc_oPg.chk_4c_Chk_compo.Visible   = INLIST(loc_nValor, 6)

        THIS.SetAll("Value", 0, "Checkbox")

        loc_oPg.chk_4c_ChkImpVenda.Value = IIF(loc_nValor = 10 AND loc_oPg.chk_4c_ChkImpVenda.Visible, 1, 0)
        loc_oPg.chk_4c_ChkPeso.Value     = IIF(loc_nValor = 10 AND loc_oPg.chk_4c_ChkPeso.Visible, 1, 0)
    ENDPROC

    *==========================================================================
    * FASE 7/8 - EVENTOS PRINCIPAIS DOS BOTOES (btnReport.Click do legado)
    *
    * No legado o Click eh UNICO (CommandGroup btnReport do frmrelatorio) e
    * despacha por This.Value:
    *   1 Visualizar -> fInibirBtn + Processamento() + Visualizacao()
    *   2 Imprimir   -> Processamento() + Impressao()        (gated lAcImprimir)
    *   3 DocExcel   -> SigPrPdf (nome do arquivo) + DocumentoExcel()
    *                                                        (gated lAcExcel)
    *   4 Encerrar   -> ThisForm.Release
    * Aqui cada ramo virou um handler proprio, vinculado por BINDEVENT em
    * ConfigurarEventosBotoes() - um Click por botao eh o padrao do projeto
    * (ref: FormSIGMVDOC, Formsigredcu) e dispensa o DO CASE sobre This.Value.
    *
    * DIVERGENCIAS DELIBERADAS em relacao ao btnReport.Click legado:
    *  (a) O botao 3 NAO chama o "PROCEDURE documento" do SCX. O
    *      btnReport.Click do framework NUNCA o chama - as duas unicas
    *      ocorrencias de "ThisForm.Documento()" no framework estao COMENTADAS
    *      (*!*), no bloco desativado do PDFCreator - logo aquele PROCEDURE eh
    *      codigo ORFAO. O que o ramo 3 roda de verdade eh DocumentoExcel()
    *      (exportacao do cursor para XLS / delimitado por ";"), portado logo
    *      abaixo. Ligar o botao no "documento" faria o icone de envelope
    *      rotulado "Arquivos Email" IMPRIMIR em silencio.
    *  (b) "Do form SigPrPdf With thisform" (dialogo legado que pedia o nome do
    *      arquivo e gravava em ThisForm.pcArqEmail) nao foi portado - no lugar
    *      dele entra PUTFILE(), que cumpre o mesmo papel. O ramo PDF do legado
    *      (fGerPDFCreator) continua ausente de proposito: o wrapper
    *      utils\fgerpdfcreator.prg existe mas nao gera PDF, e extensao
    *      diferente de XLS/TXT avisa em vez de gravar arquivo errado.
    *  (c) "Set Sysmenu Off / Define Window Visualizar / Set Sysmenu On" em
    *      volta do preview NAO foi portado: RelatorioBase.ReportFormIsolado
    *      ja refaz o _MSYSMENU depois do PREVIEW (SET SYSMENU TO DEFAULT +
    *      CriarMenuPrincipal) e desligar o menu aqui brigaria com isso.
    *      fInibirBtn() segue sendo chamado (wrapper no-op documentado).
    *==========================================================================

    *--------------------------------------------------------------------------
    * ConfigurarEventosBotoes - Liga os 4 botoes do cmg_4c_Botoes aos handlers
    *   e aplica o controle de acesso do btnReport.Init legado:
    *       With .DocExcel / ThisForm.lAcExcel    = fChecaAcesso(pAce,[EXCEL])
    *                        .Enabled = ThisForm.lAcExcel
    *       With .Imprime  / ThisForm.lAcImprimir = fChecaAcesso(pAce,[IMPRIMIR])
    *                        .Enabled = ThisForm.lAcImprimir
    *   pAce no legado eh ThisForm.Name - aqui "SigRePca", a mesma grafia que o
    *   OpcRel.InteractiveChange do SCX usa nos 8 fChecaAcesso dele.
    *   Visualizar (1) e Encerrar (4) nao tem controle de acesso no legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarEventosBotoes()
        THIS.this_lAcImprimir = fChecaAcesso("SigRePca", "IMPRIMIR")
        THIS.this_lAcExcel    = fChecaAcesso("SigRePca", "EXCEL")

        THIS.cmg_4c_Botoes.Buttons(2).Enabled = THIS.this_lAcImprimir
        THIS.cmg_4c_Botoes.Buttons(3).Enabled = THIS.this_lAcExcel

        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnDocumentoClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Copia os filtros da tela para o BO de relatorio.
    *   Fonte unica usada pelos tres handlers de saida (Visualizar / Imprimir /
    *   Documento), equivalente ao bloco de leitura de controles no inicio do
    *   "PROCEDURE processamento" do legado:
    *       lnTpR        = Thisform.OpcRel.Value
    *       lnOpcPreco   = ThisForm.chkImpVenda.Value
    *       lnOpcCusto   = ThisForm.chkImpCusto.Value
    *       lnOpcCompo   = ThisForm.chkImpCompo.Value
    *       lnOpcRefFor  = ThisForm.chkImpRef.Value
    *       llImpDesc    = (ThisForm.ChkDesc.Value    = 1)
    *       llImpPeso    = (ThisForm.ChkPeso.Value    = 1)
    *       llImpObsComp = (Thisform.ChkImpObs.Value  = 1)
    *   CheckBox.Value eh NUMERICO (0/1) e as properties do BO sao LOGICAS -
    *   a comparacao "= 1" eh obrigatoria (sem ela a property vira numerica e
    *   o "AND" seguinte dentro do BO estoura "Data type mismatch").
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oPag

        IF VARTYPE(THIS.this_oRelatorio) != "O"
            RETURN
        ENDIF

        loc_oPag = THIS.pgf_4c_Paginas.Page1

        WITH THIS.this_oRelatorio
            .this_nTipoRelatorio = loc_oPag.obj_4c_OpcRel.Value

            .this_lImpVenda = (loc_oPag.chk_4c_ChkImpVenda.Value = 1)
            .this_lImpCompo = (loc_oPag.chk_4c_ChkImpCompo.Value = 1)
            .this_lImpCusto = (loc_oPag.chk_4c_ChkImpCusto.Value = 1)
            .this_lImpRef   = (loc_oPag.chk_4c_ChkImpRef.Value   = 1)
            .this_lDesc     = (loc_oPag.chk_4c_ChkDesc.Value     = 1)
            .this_lPeso     = (loc_oPag.chk_4c_ChkPeso.Value     = 1)
            .this_lImpFor   = (loc_oPag.chk_4c_ChkImpFor.Value   = 1)
            .this_lImpObs   = (loc_oPag.chk_4c_ChkImpObs.Value   = 1)
            .this_lCompo    = (loc_oPag.chk_4c_Chk_compo.Value   = 1)
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Buttons(1), ramo "This.Value = 1" do btnReport.Click
    *   legado: fInibirBtn + Processamento() + Visualizacao().
    *   PrepararDados (o Processamento) roda DENTRO de
    *   this_oRelatorio.Visualizar(), que ja encadeia preparo -> REPORT FORM
    *   PREVIEW -> limpeza dos JPG temporarios.
    *   PUBLIC de proposito: ligado por BINDEVENT (regra CLAUDE.md #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_oErro

        TRY
            IF VARTYPE(go_4c_Sistema) = "O" AND PEMSTATUS(go_4c_Sistema, "ControlaImp", 5)
                go_4c_Sistema.ControlaImp = .F.
            ENDIF

            *-- Legado: =fInibirBtn(ThisForm.btnReport.Imprime.Enabled)
            =fInibirBtn(THIS.cmg_4c_Botoes.Buttons(2).Enabled)

            THIS.FormParaRelatorio()

            IF !THIS.this_oRelatorio.Visualizar()
                IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                    MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Visualizar")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Formsigrepca.BtnVisualizarClick")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Buttons(2), ramo "This.Value = 2" do btnReport.Click
    *   legado: Processamento() + Impressao() (Report Form ... To PRINTER Prompt),
    *   gated por ThisForm.lAcImprimir - o legado desabilita o botao no Init E
    *   repete a checagem no Click ("If ((This.Value = 2) And Not
    *   ThisForm.lAcImprimir) ... Return"), por isso a guarda vem aqui tambem.
    *   PUBLIC de proposito: ligado por BINDEVENT (regra CLAUDE.md #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        LOCAL loc_oErro, loc_lProsseguir

        loc_lProsseguir = .T.

        TRY
            IF !THIS.this_lAcImprimir
                MsgAviso("Acesso negado " + CHR(224) + " opera" + CHR(231) + CHR(227) + ;
                    "o Imprimir.", "Acesso")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                IF VARTYPE(go_4c_Sistema) = "O" AND PEMSTATUS(go_4c_Sistema, "ControlaImp", 5)
                    go_4c_Sistema.ControlaImp = .F.
                ENDIF

                THIS.FormParaRelatorio()

                IF !THIS.this_oRelatorio.Imprimir()
                    IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                        MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Imprimir")
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Formsigrepca.BtnImprimirClick")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnDocumentoClick - Buttons(3) ("Arquivos Email"), ramo "This.Value = 3"
    *   do btnReport.Click legado:
    *       lcTabela = Alias()
    *       Thisform.pcArqEmail = []
    *       Do form SigPrPdf With thisform        -> aqui: PUTFILE()
    *       Select (lcTabela)
    *       If !Empty(Thisform.pcArqEmail)
    *           If File(...) And Messagebox([Ja existe o arquivo ...],4+32+256) = 7
    *               Return .f.
    *           Endif
    *           If Inlist(Lower(Alltrim(JustExt(...))),[xls],[txt])
    *               ThisForm.DocumentoExcel()
    *           Else
    *               lPrintPDFCreator = fGerPDFCreator(ThisForm)
    *           Endif
    *       Endif
    *   O preparo dos dados vem antes (o Processamento do legado roda para os
    *   tres ramos), e aqui ele eh explicito porque a exportacao acontece no
    *   FORM e nao no BO - DocumentoExcel eh metodo do frmrelatorio, nao do
    *   relatorio em si.
    *   PUBLIC de proposito: ligado por BINDEVENT (regra CLAUDE.md #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnDocumentoClick()
        LOCAL loc_oErro, loc_lProsseguir, loc_cCursor, loc_cExt

        loc_lProsseguir = .T.
        loc_cCursor     = ""

        TRY
            IF !THIS.this_lAcExcel
                MsgAviso("Acesso negado " + CHR(224) + " opera" + CHR(231) + CHR(227) + ;
                    "o Arquivos Email.", "Acesso")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                IF VARTYPE(go_4c_Sistema) = "O" AND PEMSTATUS(go_4c_Sistema, "ControlaImp", 5)
                    go_4c_Sistema.ControlaImp = .F.
                ENDIF

                THIS.FormParaRelatorio()

                *-- Equivalente ao Processamento() que o legado roda antes de
                *   qualquer um dos tres ramos de saida
                IF !THIS.this_oRelatorio.PrepararDados()
                    IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                        MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Arquivos Email")
                    ENDIF
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            *-- Legado: "If (Used() And Not Eof())" antes de usar o cursor
            IF loc_lProsseguir
                loc_cCursor = THIS.this_oRelatorio.this_cCursorDados
                IF EMPTY(loc_cCursor) OR !USED(loc_cCursor) OR RECCOUNT(loc_cCursor) = 0
                    MsgAviso("Nenhum registro encontrado para as op" + CHR(231) + CHR(245) + ;
                        "es informadas.", "Arquivos Email")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                SELECT (loc_cCursor)
                GO TOP

                *-- Legado: Thisform.pcArqEmail = [] + Do form SigPrPdf
                THIS.this_cArqEmail = PUTFILE("Salvar como...", "SigRePca", "XLS")

                IF EMPTY(THIS.this_cArqEmail)
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                IF FILE(THIS.this_cArqEmail)
                    IF !MsgConfirma("J" + CHR(225) + " existe o arquivo " + ;
                            ALLTRIM(THIS.this_cArqEmail) + ". Deseja continuar?", ;
                            "Gera" + CHR(231) + CHR(227) + "o Arquivo")
                        loc_lProsseguir = .F.
                    ENDIF
                ENDIF
            ENDIF

            IF loc_lProsseguir
                loc_cExt = LOWER(ALLTRIM(JUSTEXT(THIS.this_cArqEmail)))
                IF INLIST(loc_cExt, "xls", "txt")
                    SELECT (loc_cCursor)
                    IF THIS.DocumentoExcel()
                        MsgInfo("Arquivo gerado:" + CHR(13) + ALLTRIM(THIS.this_cArqEmail), ;
                            "Arquivos Email")
                        THIS.this_oRelatorio.RegistrarAuditoria("ARQUIVO")
                    ELSE
                        MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel gravar o arquivo " + ;
                            ALLTRIM(THIS.this_cArqEmail) + ".", "Arquivos Email")
                    ENDIF
                ELSE
                    *-- Ramo fGerPDFCreator do legado: o wrapper
                    *   utils\fgerpdfcreator.prg NAO gera PDF (o PDFCreator nao
                    *   foi portado). Avisar eh melhor que gravar arquivo com
                    *   conteudo errado em silencio - a ausencia fica VISIVEL.
                    MsgAviso("Gera" + CHR(231) + CHR(227) + "o de PDF n" + CHR(227) + ;
                        "o dispon" + CHR(237) + "vel." + CHR(13) + ;
                        "Informe um arquivo com extens" + CHR(227) + "o XLS ou TXT.", ;
                        "Arquivos Email")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Formsigrepca.BtnDocumentoClick")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * DocumentoExcel - Porte do frmrelatorio.DocumentoExcel (framework.vcx):
    *       lcExl = thisform.pcarqemail
    *       If fVerificaPasta(lcExl, 2)
    *           If (Lower(Alltrim(JustExt(lcExl))) = [xls])
    *               Copy To (lcExl) Type Xl5
    *           Else
    *               Copy To (lcExl) Delimited With '' With Character ';'
    *           EndIf
    *       Else
    *           llErr = .t.
    *       EndIf
    *   O "On Error llErr = .t." que cercava o Copy To no legado virou o
    *   TRY/CATCH daqui (TRY tem precedencia sobre ON ERROR - regra #29).
    *   Grava a area de trabalho CORRENTE, que o chamador deixa selecionada.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION DocumentoExcel()
        LOCAL loc_cArquivo, loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        loc_cArquivo = ALLTRIM(THIS.this_cArqEmail)

        TRY
            IF fVerificaPasta(loc_cArquivo, 2)
                IF LOWER(ALLTRIM(JUSTEXT(loc_cArquivo))) == "xls"
                    COPY TO (loc_cArquivo) TYPE XL5
                ELSE
                    COPY TO (loc_cArquivo) DELIMITED WITH '' WITH CHARACTER ';'
                ENDIF
                loc_lSucesso = FILE(loc_cArquivo)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Arquivo: " + loc_cArquivo, "Formsigrepca.DocumentoExcel")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Buttons(4), ramo "This.Value = 4" do btnReport.Click
    *   legado ("ThisForm.Release"). O botao ja tem Cancel = .T., entao o ESC
    *   chega aqui pelo mesmo caminho.
    *   PUBLIC de proposito: ligado por BINDEVENT (regra CLAUDE.md #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
    *
    * Os nomes desta secao sao CONTRATO DO PIPELINE (convencao dos forms CRUD),
    * nao objetos do SCX legado: o SIGREPCA eh um frmrelatorio FLAT, sem pagina
    * de Lista, sem grade, sem registro em edicao e sem botao de gravar - a
    * SECAO 1 do dump declara apenas os 9 CheckBox e o OptionGroup OpcRel
    * (cntSombra e btnReport vem da classe). Por isso cada metodo aqui eh o
    * EQUIVALENTE FUNCIONAL do que o nome significa neste tipo de tela, e
    * nenhum deles inventa botao, campo ou lista que o legado nao tem (PILAR 1).
    *
    * FONTE UNICA em todos: os que tem equivalente exato DELEGAM ao handler ja
    * portado nas fases anteriores em vez de duplicar o corpo - duas copias
    * divergiriam no primeiro ajuste de opcao (CLAUDE.md #44, item 6).
    *==========================================================================

    *--------------------------------------------------------------------------
    * BtnBuscarClick - Em form REPORT, "buscar" eh GERAR o resultado na tela
    *   O legado nao tem botao de busca, e nao teria o que filtrar por
    *   digitacao: os produtos chegam marcados no CrImagens do form chamador e
    *   as opcoes de saida sao os CheckBox / OptionGroup desta pagina. O
    *   equivalente funcional eh o botao 1 do btnReport, que roda o
    *   Processamento e exibe o resultado em preview.
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - Em form REPORT equivale a Imprimir
    *   O SIGREPCA nao persiste registro nenhum: le SigCdPam / SigCdEmp /
    *   SigMv* e monta cursores de impressao. "Materializar" o relatorio eh
    *   imprimi-lo, entao delega ao handler do botao 2, que ja respeita o
    *   controle de acesso lAcImprimir do btnReport.Init legado.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Abandona a GERACAO em curso, sem apagar as opcoes
    *
    *   Em CRUD o Cancelar abandona a edicao do registro; aqui nao existe
    *   registro em edicao. O que ele descarta eh o RESIDUO da tentativa
    *   anterior: a mensagem de erro no form E no BO (senao uma falha antiga
    *   reaparece num acionamento seguinte que falhe sem preencher a propria
    *   mensagem) e o nome do arquivo de saida escolhido no botao 3.
    *
    *   NAO chama LimparCampos(): as opcoes de impressao sao a escolha que o
    *   usuario acabou de fazer, e zera-las no Cancelar devolveria a tela ao
    *   default (opcao 9, CheckBox todos desmarcados) sem que ele pedisse -
    *   mesmo raciocinio da regra #50, nunca descartar o que o usuario
    *   informou. Quem reseta eh LimparCampos, no reuso da instancia.
    *
    *   NAO fecha o form: a saida eh o botao 4 (Encerrar / ESC), UNICA saida
    *   desta tela (TitleBar = 0, ControlBox = .F.) - juntar as duas coisas
    *   tiraria do usuario a chance de tentar de novo.
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oErro

        TRY
            THIS.this_cMensagemErro = ""
            THIS.this_cArqEmail     = ""
            IF VARTYPE(THIS.this_oRelatorio) = "O"
                THIS.this_oRelatorio.this_cMensagemErro = ""
            ENDIF

            THIS.CarregarLista()
            THIS.AjustarBotoesPorModo()

            *-- SetFocus so com o controle habilitado E visivel: em controle
            *   desabilitado o SetFocus estoura erro de runtime, e
            *   HabilitarCampos(.F.) deixa exatamente esse estado
            IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
                IF THIS.cmg_4c_Botoes.Buttons(1).Enabled AND ;
                   THIS.cmg_4c_Botoes.Buttons(1).Visible
                    THIS.cmg_4c_Botoes.Buttons(1).SetFocus()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Formsigrepca.BtnCancelarClick")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Chaveia as opcoes de impressao e os botoes de geracao
    *
    *   "Campos" desta tela sao os 9 CheckBox e o OptionGroup OpcRel; junto com
    *   eles chaveiam os tres botoes que GERAM o relatorio.
    *
    *   O default do parametro AUSENTE eh .T. e vem de PCOUNT(), NUNCA so de
    *   VARTYPE: em VFP9 parametro logico nao passado chega como .F. LOGICO,
    *   entao VARTYPE(par_lHabilitar) = "L" eh verdade tambem na chamada sem
    *   argumento e o .F. do ausente venceria o default - HabilitarCampos()
    *   (a chamada que o harness de teste faz) DESABILITARIA a tela inteira,
    *   sem erro e sem log.
    *
    *   Mexe em Enabled, NUNCA em Visible: a visibilidade dos CheckBox eh
    *   regra de negocio do OpcRel.InteractiveChange legado (cada opcao de
    *   relatorio expoe um subconjunto, gated por fChecaAcesso) e
    *   OpcRelInteractiveChange eh a fonte unica dela.
    *
    *   Buttons(2) / Buttons(3) ficam limitados pelo controle de acesso
    *   resolvido em ConfigurarEventosBotoes (lAcImprimir / lAcExcel do
    *   btnReport.Init legado): religa-los aqui sem o AND burlaria o
    *   fChecaAcesso. Buttons(4) (Encerrar / ESC) fica FORA do chaveamento -
    *   eh a unica saida do dialogo e desabilita-lo trancaria o usuario na tela.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHab, loc_oPag, loc_oErro

        TRY
            loc_lHab = .T.
            IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
                loc_lHab = par_lHabilitar
            ENDIF

            THIS.SetAll("Enabled", loc_lHab, "Checkbox")

            IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
                loc_oPag = THIS.pgf_4c_Paginas.Page1
                IF PEMSTATUS(loc_oPag, "obj_4c_OpcRel", 5)
                    loc_oPag.obj_4c_OpcRel.Enabled = loc_lHab
                ENDIF
            ENDIF

            IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
                THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lHab
                THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lHab AND THIS.this_lAcImprimir
                THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lHab AND THIS.this_lAcExcel
                THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Formsigrepca.HabilitarCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - Devolve a tela ao estado de RECEM-ABERTA
    *
    *   Reproduz o fim do Init legado: OpcRel.Value = 9 ("Imagem c/ Codigo de
    *   Barra", valor declarado no SCX) seguido de ".OpcRel.InteractiveChange()",
    *   que eh quem zera os CheckBox (SetAll "Value", 0) e recalcula quais
    *   ficam visiveis. Chamar o InteractiveChange em vez de desmarcar um a um
    *   mantem essa regra num lugar so.
    *
    *   Zera tambem a mensagem de erro e o arquivo de saida, no form e no BO, e
    *   devolve as opcoes do BO ao default - assim a instancia pode ser REUSADA
    *   pelo chamador sem herdar a escolha do acionamento anterior.
    *
    *   PROTECTED EXPLICITO: FormBase declara LimparCampos como PROTECTED e em
    *   VFP9 a subclasse NAO alarga escopo herdado (regra #51) - omitir o
    *   modificador nao tornaria o metodo publico, so esconderia que ele
    *   continua protegido.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPag, loc_oErro

        TRY
            THIS.this_cMensagemErro = ""
            THIS.this_cArqEmail     = ""

            IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
                loc_oPag = THIS.pgf_4c_Paginas.Page1
                IF PEMSTATUS(loc_oPag, "obj_4c_OpcRel", 5)
                    loc_oPag.obj_4c_OpcRel.Value = 9
                    THIS.OpcRelInteractiveChange()
                ENDIF
            ENDIF

            IF VARTYPE(THIS.this_oRelatorio) = "O"
                WITH THIS.this_oRelatorio
                    .this_cMensagemErro  = ""
                    .this_nTipoRelatorio = 9
                    .this_lImpVenda      = .F.
                    .this_lImpCompo      = .F.
                    .this_lImpCusto      = .F.
                    .this_lImpRef        = .F.
                    .this_lDesc          = .F.
                    .this_lPeso          = .F.
                    .this_lImpFor        = .F.
                    .this_lImpObs        = .F.
                    .this_lCompo         = .F.
                ENDWITH
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Formsigrepca.LimparCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - Repinta a pagina de opcoes de impressao
    *   Este form nao tem grade de lista (o dump do SIGREPCA nao declara Grid
    *   nenhum - frmrelatorio FLAT de 800x300), entao nao ha cursor de lista a
    *   recarregar: o equivalente eh repintar a pagina, que eh o que o pipeline
    *   espera depois de uma operacao generica. Devolve .T. / .F. para o
    *   chamador saber se a pagina existia.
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
                "Procedure: " + loc_oErro.Procedure, "Formsigrepca.CarregarLista")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Estado dos 4 botoes do btnReport
    *   Form REPORT nao tem modo de edicao (nao ha INCLUIR / ALTERAR / EXCLUIR
    *   nesta tela), entao o que define o estado eh (a) existir BO a quem
    *   delegar e (b) o controle de acesso lAcImprimir / lAcExcel do
    *   btnReport.Init legado. Como o BO eh criado no InicializarForm e so eh
    *   zerado no Destroy, na pratica o estado reproduz o do legado, que nao
    *   chaveia botao nenhum depois do Init (PILAR 1).
    *   Buttons(4) (Encerrar / ESC) sempre habilitado: unica saida do dialogo.
    *
    *   PUBLIC pelo mesmo motivo de CarregarLista (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_lTemBO, loc_oErro

        TRY
            loc_lTemBO = (VARTYPE(THIS.this_oRelatorio) = "O")
            IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
                THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lTemBO
                THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lTemBO AND THIS.this_lAcImprimir
                THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lTemBO AND THIS.this_lAcExcel
                THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Formsigrepca.AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Tela -> BO. Em REPORT sao as OPCOES, nao campos de registro
    *   FONTE UNICA: delega para FormParaRelatorio(), que eh o funil usado
    *   pelos tres botoes de geracao (Visualizar / Imprimir / Arquivos Email) e
    *   transcreve o bloco de leitura de controles do "processamento" legado.
    *   Duplicar as atribuicoes aqui faria as duas copias divergirem na
    *   primeira opcao nova.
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
    *   Recoloca nos controles as opcoes guardadas no BO: this_nTipoRelatorio
    *   volta para o OpcRel e as 9 properties logicas voltam para os CheckBox
    *   correspondentes. Serve para manter as duas pontas em sincronia quando o
    *   BO normaliza alguma opcao, e eh a volta exata do que FormParaRelatorio
    *   levou.
    *
    *   ORDEM OBRIGATORIA: OpcRel.Value primeiro, depois
    *   OpcRelInteractiveChange() (que recalcula a visibilidade e ZERA todos os
    *   CheckBox) e so entao os valores dos CheckBox - invertido, o
    *   InteractiveChange apagaria o que acabou de ser restaurado.
    *
    *   CheckBox INVISIVEL na opcao corrente recebe 0, nunca o valor guardado:
    *   o legado trata invisivel como "nao se aplica a esta opcao", e o proprio
    *   InteractiveChange dele so religa chkImpVenda / ChkPeso quando estao
    *   visiveis. CheckBox.Value eh NUMERICO (0/1) e as properties do BO sao
    *   LOGICAS, por isso o IIF devolve 1/0 e nao .T. / .F.
    *
    *   PROTECTED EXPLICITO pelo mesmo motivo de FormParaBO.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oBO, loc_oPag, loc_nTipo, loc_oErro

        TRY
            loc_oBO = THIS.this_oRelatorio
            IF VARTYPE(loc_oBO) = "O" AND VARTYPE(THIS.pgf_4c_Paginas) = "O"
                loc_oPag = THIS.pgf_4c_Paginas.Page1

                IF PEMSTATUS(loc_oPag, "obj_4c_OpcRel", 5)
                    *-- OptionGroup eh 1-based: valor fora de 1..ButtonCount
                    *   volta ao default do legado (9)
                    loc_nTipo = loc_oBO.this_nTipoRelatorio
                    IF !BETWEEN(loc_nTipo, 1, loc_oPag.obj_4c_OpcRel.ButtonCount)
                        loc_nTipo = 9
                    ENDIF
                    loc_oPag.obj_4c_OpcRel.Value = loc_nTipo

                    *-- Recalcula a visibilidade (e zera os CheckBox) ANTES de
                    *   restaurar os valores
                    THIS.OpcRelInteractiveChange()
                ENDIF

                WITH loc_oPag
                    .chk_4c_ChkImpVenda.Value = IIF(.chk_4c_ChkImpVenda.Visible AND loc_oBO.this_lImpVenda, 1, 0)
                    .chk_4c_ChkImpCompo.Value = IIF(.chk_4c_ChkImpCompo.Visible AND loc_oBO.this_lImpCompo, 1, 0)
                    .chk_4c_ChkImpCusto.Value = IIF(.chk_4c_ChkImpCusto.Visible AND loc_oBO.this_lImpCusto, 1, 0)
                    .chk_4c_ChkImpRef.Value   = IIF(.chk_4c_ChkImpRef.Visible   AND loc_oBO.this_lImpRef,   1, 0)
                    .chk_4c_ChkDesc.Value     = IIF(.chk_4c_ChkDesc.Visible     AND loc_oBO.this_lDesc,     1, 0)
                    .chk_4c_ChkPeso.Value     = IIF(.chk_4c_ChkPeso.Visible     AND loc_oBO.this_lPeso,     1, 0)
                    .chk_4c_ChkImpFor.Value   = IIF(.chk_4c_ChkImpFor.Visible   AND loc_oBO.this_lImpFor,   1, 0)
                    .chk_4c_ChkImpObs.Value   = IIF(.chk_4c_ChkImpObs.Visible   AND loc_oBO.this_lImpObs,   1, 0)
                    .chk_4c_Chk_compo.Value   = IIF(.chk_4c_Chk_compo.Visible   AND loc_oBO.this_lCompo,    1, 0)
                ENDWITH

                THIS.this_cMensagemErro = loc_oBO.this_cMensagemErro
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Formsigrepca.BOParaForm")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Funil unico de ativacao de pagina do PageFrame.
    *   O legado eh FLAT (frmrelatorio sem PageFrame nenhum), entao o
    *   pgf_4c_Paginas deste form tem PageCount = 1 e toda pagina valida
    *   resolve para a Page1 de opcoes de impressao. Concentrar aqui o
    *   Visible + ActivePage garante que a pagina fique pintada em cada
    *   caminho que troca de pagina (ConfigurarPageFrame e os handlers das
    *   fases seguintes), em vez de cada chamador repetir o par.
    *   PUBLIC de proposito: o harness de teste automatico chama
    *   THIS.oForm.AlternarPagina() de fora da classe (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_nPagina, loc_nTotal

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF

        loc_nTotal  = THIS.pgf_4c_Paginas.PageCount
        loc_nPagina = IIF(VARTYPE(par_nPagina) = "N", par_nPagina, 1)
        IF loc_nPagina < 1 OR loc_nPagina > loc_nTotal
            loc_nPagina = 1
        ENDIF

        THIS.pgf_4c_Paginas.Visible    = .T.
        THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera a referencia ao BO (Custom - NUNCA .Release(), regra #1)
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.this_oRelatorio = .NULL.
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE


### BO (C:\4c\projeto\app\classes\sigrepcaBO.prg):
*==============================================================================
* SIGREPCABO.PRG
* Business Object para Relatorio de Impressoes (Etiquetas/Composicao de Produto)
*
* Herda de: RelatorioBase
* Form: Formsigrepca.prg
* Relatorio original: sigrepca.SCX / SigRePca.FRX (+ SigRePcd/Pcs/Pcb/Pcr/Pcz/
*   Pcg/Pcx/Pcy/Pc3.FRX, conforme a opcao escolhida em this_nTipoRelatorio)
*==============================================================================

DEFINE CLASS sigrepcaBO AS RelatorioBase

    *-- Identificacao do relatorio
    this_cTituloRelatorio   = ""

    *-- Parametros de entrada (Init legado: Lparameters pOpe, pNum, pEmp)
    this_cOperacao          = ""
    this_nNumero            = 0
    this_cEmpresa           = ""

    *-- Cursor de filtro (crCab5 no legado - preservado p/ as queries de SigMv*)
    this_cCursorFiltro      = "crCab5"

    *-- Opcao de relatorio (OpcRel.Value: 1 a 10)
    this_nTipoRelatorio     = 9

    *-- Checkboxes de opcoes de impressao (ThisForm.chkXxx.Value)
    this_lImpVenda          = .F.
    this_lImpCusto          = .F.
    this_lImpCompo          = .F.
    this_lImpRef            = .F.
    this_lDesc              = .F.
    this_lPeso              = .F.
    this_lImpFor            = .F.
    this_lImpObs            = .F.
    this_lCompo             = .F.

    *-- Cursor principal gerado por PrepararDados (varia conforme this_nTipoRelatorio)
    this_cCursorDados       = ""

    *-- Parametros carregados de SigCdPam/SigCdEmp (CarregarParametrosEtiqueta)
    this_cMoedaEtiqueta     = ""
    this_cNomeEmpresa       = ""

    *--------------------------------------------------------------------------
    * Init - Recebe os parametros de filtro (Operacao/Numero/Empresa) e monta
    *   o cursor crCab5, preservando o nome e as colunas do legado para as
    *   queries de SigMvCab/SigMvItn feitas nas fases seguintes.
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_cOperacao, par_nNumero, par_cEmpresa)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        THIS.this_cTabela          = ""
        THIS.this_cCampoChave      = ""
        THIS.this_cTituloRelatorio = "Impress" + CHR(245) + "es"

        THIS.this_cOperacao = IIF(TYPE("par_cOperacao") = "C", par_cOperacao, "")
        THIS.this_nNumero   = IIF(TYPE("par_nNumero") = "N", par_nNumero, 0)
        THIS.this_cEmpresa  = IIF(TYPE("par_cEmpresa") = "C", par_cEmpresa, "")

        TRY
            IF USED(THIS.this_cCursorFiltro)
                USE IN (THIS.this_cCursorFiltro)
            ENDIF

            CREATE CURSOR (THIS.this_cCursorFiltro) (Emps C(3), Dopes C(20), Numes N(6))

            INSERT INTO (THIS.this_cCursorFiltro) (Dopes, Numes, Emps) ;
                VALUES (THIS.this_cOperacao, THIS.this_nNumero, THIS.this_cEmpresa)

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigrepcaBO.Init")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        IF !loc_lSucesso
            RETURN .F.
        ENDIF

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera o cursor de filtro e todos os cursores de processamento
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED(THIS.this_cCursorFiltro)
            USE IN (THIS.this_cCursorFiltro)
        ENDIF
        IF !EMPTY(THIS.this_cCursorDados) AND USED(THIS.this_cCursorDados)
            USE IN (THIS.this_cCursorDados)
        ENDIF
        THIS.FecharCursoresProcessamento()
        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * FecharCursoresProcessamento - Fecha todos os cursores intermediarios
    * abertos por ExecutarProcessamento/MontarComposicao/MontarRelacaoSimplificada.
    * CrImagens NAO eh fechado aqui - pertence ao chamador (tela que seleciona
    * os produtos e abre este relatorio), nao a este BO.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FecharCursoresProcessamento()
        LOCAL loc_aCursores, loc_nI

        loc_aCursores = "crMemo,CsCabecalho,Tmp_Imgs,Tmp_Compos,CrCompo,CrCompo1,CrCompo2," + ;
            "CrBranco,crImpressao,crTmpGru,LocalLin,LocalGru,LocalEestI,LocalEest,LocalOpe," + ;
            "crSigCdProObs,cursor_4c_SigRepCaPam,cursor_4c_SigRepCaEmp,cursor_4c_SigRepCaCot"

        FOR loc_nI = 1 TO GETWORDCOUNT(loc_aCursores, ",")
            IF USED(GETWORDNUM(loc_aCursores, loc_nI, ","))
                USE IN (GETWORDNUM(loc_aCursores, loc_nI, ","))
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarParametrosEtiqueta - Le SigCdPam.moedetqs (moeda das etiquetas,
    * equivalente a crSigCdPam.MoedEtqs no legado) e SigCdEmp.razas (nome da
    * empresa informada no Init). SigCdPam e tabela de UMA linha, sem filtro
    * de empresa.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarParametrosEtiqueta()
        LOCAL loc_nResultado

        IF USED("cursor_4c_SigRepCaPam")
            USE IN cursor_4c_SigRepCaPam
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, "SELECT moedetqs FROM SigCdPam", "cursor_4c_SigRepCaPam")

        IF loc_nResultado >= 0 AND USED("cursor_4c_SigRepCaPam") AND RECCOUNT("cursor_4c_SigRepCaPam") > 0
            SELECT cursor_4c_SigRepCaPam
            GO TOP
            THIS.this_cMoedaEtiqueta = ALLTRIM(TratarNulo(moedetqs, ""))
            USE IN cursor_4c_SigRepCaPam
        ELSE
            THIS.this_cMensagemErro = "Par" + CHR(226) + "metros do sistema (SigCdPam) n" + CHR(227) + "o encontrados."
            RETURN .F.
        ENDIF

        THIS.this_cNomeEmpresa = ""
        IF !EMPTY(THIS.this_cEmpresa)
            IF USED("cursor_4c_SigRepCaEmp")
                USE IN cursor_4c_SigRepCaEmp
            ENDIF
            SQLEXEC(gnConnHandle, "SELECT razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(THIS.this_cEmpresa), "cursor_4c_SigRepCaEmp")
            IF USED("cursor_4c_SigRepCaEmp") AND RECCOUNT("cursor_4c_SigRepCaEmp") > 0
                SELECT cursor_4c_SigRepCaEmp
                GO TOP
                THIS.this_cNomeEmpresa = ALLTRIM(TratarNulo(razas, ""))
            ENDIF
            IF USED("cursor_4c_SigRepCaEmp")
                USE IN cursor_4c_SigRepCaEmp
            ENDIF
        ENDIF

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterCotacao - Cotacao da moeda, na data informada, em SigCdCot.
    * Equivalente a fBuscarCotacao(par_cMoeda, par_dData, poDataMgr) do legado.
    * Retorna 0 quando nao ha cotacao lancada - quem consome (ConverterValorMoeda)
    * e' responsavel por neutralizar o zero antes de dividir.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterCotacao(par_cMoeda, par_dData)
        LOCAL loc_nCotacao, loc_cMoeda, loc_dData, loc_cSQL, loc_nResultado
        loc_nCotacao = 0
        loc_cMoeda   = ALLTRIM(NVL(par_cMoeda, ""))
        loc_dData    = IIF(EMPTY(par_dData), DATE(), par_dData)

        IF EMPTY(loc_cMoeda)
            RETURN loc_nCotacao
        ENDIF

        IF USED("cursor_4c_SigRepCaCot")
            USE IN cursor_4c_SigRepCaCot
        ENDIF

        loc_cSQL = "SELECT valos, datas FROM SigCdCot WHERE cmoes = " + EscaparSQL(loc_cMoeda) + ;
            " AND datas <= " + FormatarDataSQL(loc_dData) + " ORDER BY datas DESC, horas DESC"

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRepCaCot")

        IF loc_nResultado > 0 AND USED("cursor_4c_SigRepCaCot") AND RECCOUNT("cursor_4c_SigRepCaCot") > 0
            SELECT cursor_4c_SigRepCaCot
            GO TOP
            loc_nCotacao = NVL(valos, 0)
        ENDIF

        IF USED("cursor_4c_SigRepCaCot")
            USE IN cursor_4c_SigRepCaCot
        ENDIF

        RETURN loc_nCotacao
    ENDFUNC

    *--------------------------------------------------------------------------
    * ConverterValorMoeda - Transcricao de Checagemvda (dump, linha 468-487).
    * Sem moeda de etiqueta configurada, devolve o valor/moeda original; com
    * moeda configurada, converte pela cotacao do dia. par_lRetornaValor = .T.
    * devolve o VALOR convertido; .F. devolve a MOEDA resultante.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ConverterValorMoeda(par_nValor, par_cMoedaOrigem, par_lRetornaValor)
        LOCAL loc_nValor, loc_cMoeda, loc_nCotacao, loc_nCotVen

        IF EMPTY(THIS.this_cMoedaEtiqueta)
            loc_nValor = par_nValor
            loc_cMoeda = par_cMoedaOrigem
        ELSE
            loc_nCotacao = THIS.ObterCotacao(THIS.this_cMoedaEtiqueta, DATE())
            loc_nCotVen  = THIS.ObterCotacao(par_cMoedaOrigem, DATE())
            loc_nValor = ROUND(par_nValor * IIF(loc_nCotVen = 0, 1, loc_nCotVen) / ;
                IIF(loc_nCotacao = 0, 1, loc_nCotacao), 2)
            loc_cMoeda = THIS.this_cMoedaEtiqueta
        ENDIF

        IF par_lRetornaValor
            RETURN loc_nValor
        ELSE
            RETURN loc_cMoeda
        ENDIF
    ENDFUNC

    *--------------------------------------------------------------------------
    * CursorQueryLocal - Equivalente a poDataMgr.CursorQuery(tabela, cursor,
    * campoFiltro, valorFiltro, campos). par_cCampoFiltro = .F. significa SEM
    * filtro (traz todas as linhas da tabela).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CursorQueryLocal(par_cTabela, par_cCursor, par_cCampoFiltro, par_uValorFiltro, par_cCampos)
        LOCAL loc_cSQL, loc_nResultado

        IF USED(par_cCursor)
            USE IN (par_cCursor)
        ENDIF

        IF VARTYPE(par_cCampoFiltro) = "L"
            loc_cSQL = "SELECT " + par_cCampos + " FROM " + par_cTabela
        ELSE
            DO CASE
            CASE VARTYPE(par_uValorFiltro) = "N"
                loc_cSQL = "SELECT " + par_cCampos + " FROM " + par_cTabela + ;
                    " WHERE " + par_cCampoFiltro + " = " + FormatarNumeroSQL(par_uValorFiltro, 0)
            OTHERWISE
                loc_cSQL = "SELECT " + par_cCampos + " FROM " + par_cTabela + ;
                    " WHERE " + par_cCampoFiltro + " = " + EscaparSQL(ALLTRIM(par_uValorFiltro))
            ENDCASE
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)

        RETURN (loc_nResultado >= 0 AND USED(par_cCursor))
    ENDFUNC

    *--------------------------------------------------------------------------
    * MontarCabecalho - Transcricao do bloco inicial de "processamento" (dump,
    * linha 576-602): cria crMemo (sempre vazio no legado - nunca populado) e
    * CsCabecalho, com o titulo/empresa/flags de impressao do cabecalho.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarCabecalho()
        LOCAL loc_cTitulo

        IF USED("crMemo")
            USE IN crMemo
        ENDIF
        CREATE CURSOR crMemo (CPros C(14), ObsCompr M(4))

        IF USED("CsCabecalho")
            USE IN CsCabecalho
        ENDIF
        CREATE CURSOR CsCabecalho (cb_empresa C(80), cb_titulo C(80), ImpDesc L, ImpPeso L, Dopes C(20), ;
            Numes N(6), IClis C(10), RClis C(50), Conjuges C(50), Emps C(3), ;
            Obses M(4), ImpObsC L, ImpReff L)

        loc_cTitulo = IIF(THIS.this_nTipoRelatorio = 10, "Descritivo de Composi" + CHR(231) + CHR(227) + "o", "")

        INSERT INTO CsCabecalho (cb_empresa, cb_titulo, ImpDesc, ImpPeso, Emps, Dopes, Numes, ImpObsC, ImpReff) ;
            VALUES (THIS.this_cNomeEmpresa, loc_cTitulo, THIS.this_lDesc, THIS.this_lPeso, THIS.this_cEmpresa, ;
                    THIS.this_cOperacao, THIS.this_nNumero, THIS.this_lImpObs, THIS.this_lImpRef)

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * MontarCursorImagens - Transcricao do bloco Tmp_Imgs (dump, linha 604-627).
    * CrImagens e' cursor EXTERNO (populado por quem abre este relatorio, com
    * os produtos selecionados e Flag = 1) - este BO so' le.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarCursorImagens()
        IF USED("Tmp_Imgs")
            USE IN Tmp_Imgs
        ENDIF

        SELECT a.cpros, a.dpros, a.linhas, a.colecoes, a.pvens, a.moevs, a.pesoms, a.moepvs, a.fvendas, a.pcuss, a.moecs, a.cbars, ;
               a.reffs, a.ifors, a.datas, a.cgrus, a.cunis, a.figjpgs, a.flag, a.tconvs, a.mconvs, a.imppreco, a.custofs, a.moecusfs, a.tpconvs, ;
               a.mpconvs, a.impcusto, a.impcompo, a.impreffor, a.ImpFor, a.dFors, 9999999999.99 AS Estoque, b.ObsCompr, 99999 AS pNum ;
          FROM CrImagens a LEFT JOIN crMemo b ON a.CPros = b.CPros ;
         WHERE a.flag = 1 ;
          INTO CURSOR Tmp_Imgs READWRITE

        SELECT Tmp_Imgs
        GO TOP
        IF EOF()
            USE IN Tmp_Imgs

            SELECT a.cpros, a.dpros, a.linhas, a.colecoes, a.pvens, a.moevs, a.pesoms, a.moepvs, a.fvendas, a.pcuss, a.moecs, a.cbars, ;
                   a.reffs, a.ifors, a.datas, a.cgrus, a.cunis, a.figjpgs, a.flag, a.tconvs, a.mconvs, a.imppreco, a.custofs, a.moecusfs, a.tpconvs, ;
                   a.mpconvs, a.impcusto, a.impcompo, a.impreffor, a.ImpFor, a.dFors, 9999999999.99 AS Estoque, b.ObsCompr, 99999 AS pNum ;
              FROM CrImagens a LEFT JOIN crMemo b ON a.CPros = b.CPros ;
              INTO CURSOR Tmp_Imgs READWRITE
        ENDIF

        UPDATE Tmp_Imgs SET Estoque = 0

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * MontarComposicao - Transcricao do DO CASE de composicao (dump, linha
    * 640-806): monta Tmp_Compos (SigPrCpo) e, conforme this_nTipoRelatorio,
    * a coluna CpComps/uni1..uni4 de crCompo. Indexa e relaciona com Tmp_Imgs.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarComposicao()
        LOCAL loc_cPro, loc_cQtd, loc_nI, loc_cCpro, loc_nQtd, loc_cQtdIdx, ;
              loc_cUni1, loc_cUni2, loc_cUni3

        IF USED("Tmp_Compos")
            USE IN Tmp_Compos
        ENDIF
        IF USED("CrCompo")
            USE IN CrCompo
        ENDIF

        IF SQLEXEC(gnConnHandle, "SELECT a.cpros, a.unicompos, a.etiqs, a.qtds, a.qtscons, a.mats, a.obscompos, a.DCompos " + ;
                "FROM SigPrCpo a", "Tmp_Compos") < 0
            THIS.this_cMensagemErro = "Erro ao carregar composi" + CHR(231) + CHR(227) + "o (SigPrCpo)."
            RETURN .F.
        ENDIF

        DO CASE
        CASE THIS.this_nTipoRelatorio = 10
            SELECT p.CPros, c.DCompos, c.UniCompos, SUM(c.Qtds) AS Qtds ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.CPros = c.CPros AND c.Etiqs = "S" ;
             ORDER BY p.CPros, c.DCompos ;
             GROUP BY p.CPros, c.DCompos, c.UniCompos ;
              INTO CURSOR crCompo1

            CREATE CURSOR crCompo (CPros C(14), CpComps M(4))

            loc_cPro = REPLICATE(CHR(254), 14)
            SELECT crCompo1
            SCAN
                IF (loc_cPro <> crCompo1.CPros)
                    loc_cPro = crCompo1.CPros
                    INSERT INTO crCompo (CPros) VALUES (loc_cPro)
                ENDIF

                loc_cQtd = ALLTRIM(STR(crCompo1.Qtds, 9, 3))
                FOR loc_nI = 1 TO 2
                    IF (RIGHT(loc_cQtd, 1) = "0")
                        loc_cQtd = SUBSTR(loc_cQtd, 1, LEN(loc_cQtd) - 1)
                    ENDIF
                ENDFOR

                REPLACE CpComps WITH CpComps + PADR(loc_cQtd + " " + ALLTRIM(crCompo1.UniCompos) + ;
                    " - " + ALLTRIM(crCompo1.DCompos), 45) + CHR(13) IN crCompo
            ENDSCAN

            IF USED("crCompo1")
                USE IN crCompo1
            ENDIF

        CASE INLIST(THIS.this_nTipoRelatorio, 1, 2, 3, 7, 8, 9)
            SELECT c.unicompos, SUM(c.qtds) AS qtd, p.cpros, 000.000 AS qtd1, 000.000 AS qtd2, ;
                   000.000 AS qtd3, c.unicompos AS uni1, c.unicompos AS uni2, c.unicompos AS uni3 ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.cpros = c.cpros AND c.etiqs = "S" ;
             ORDER BY p.cpros ;
             GROUP BY 1, 3, 7, 8, 9 ;
              INTO CURSOR CrCompo2 READWRITE

            SELECT CrCompo2
            GO TOP

            loc_cCpro   = CrCompo2.cpros
            loc_nQtd    = 1
            loc_cQtdIdx = STR(loc_nQtd, 1)
            SCAN
                IF loc_cCpro <> CrCompo2.cpros
                    loc_nQtd    = 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                IF loc_nQtd < 4
                    REPLACE CrCompo2.qtd&loc_cQtdIdx WITH CrCompo2.qtd
                    REPLACE CrCompo2.uni&loc_cQtdIdx WITH CrCompo2.unicompos
                    IF loc_nQtd = 1
                        loc_cUni1 = CrCompo2.unicompos
                    ENDIF
                    IF loc_nQtd = 2
                        loc_cUni2 = CrCompo2.unicompos
                        REPLACE CrCompo2.uni1 WITH loc_cUni1
                    ENDIF
                    IF loc_nQtd = 3
                        loc_cUni3 = CrCompo2.unicompos
                        REPLACE CrCompo2.uni2 WITH loc_cUni2
                    ENDIF
                    loc_nQtd    = loc_nQtd + 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                loc_cCpro = CrCompo2.cpros
            ENDSCAN

            SELECT c.cpros, uni1, uni2, uni3, SUM(c.qtd1) AS qtd1, SUM(c.qtd2) AS qtd2, SUM(c.qtd3) AS qtd3 ;
              FROM CrCompo2 c ;
             GROUP BY 1, 2, 3, 4 ;
              INTO CURSOR CrCompo
            USE IN CrCompo2

        CASE INLIST(THIS.this_nTipoRelatorio, 4, 5)
            SELECT c.unicompos, SUM(c.qtds) AS qtds, p.colecoes AS obscompos, SUM(c.qtscons) AS qtscons, p.cpros, ;
                   SPACE(40) AS uni1, SPACE(40) AS uni2, SPACE(40) AS uni3 ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.cpros = c.cpros AND c.etiqs = "S" AND !EMPTY(p.colecoes) ;
             ORDER BY p.cpros ;
             GROUP BY 1, 3, 5 ;
              INTO CURSOR CrCompo1
            USE DBF("CrCompo1") ALIAS CrCompo2 AGAIN IN 0
            USE IN CrCompo1
            SELECT CrCompo2
            GO TOP

            loc_cCpro   = CrCompo2.cpros
            loc_nQtd    = 1
            loc_cQtdIdx = STR(loc_nQtd, 1)
            SCAN
                IF loc_cCpro <> CrCompo2.cpros
                    loc_nQtd    = 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                IF loc_nQtd < 4
                    REPLACE CrCompo2.uni&loc_cQtdIdx WITH (PADR(CrCompo2.obscompos, 10) + " " + ;
                        TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + " " + PADR(CrCompo2.unicompos, 3) + " " + ;
                        TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                    IF loc_nQtd = 1
                        loc_cUni1 = (PADR(CrCompo2.obscompos, 10) + " " + TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + ;
                            " " + PADR(CrCompo2.unicompos, 3) + " " + TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                    ENDIF
                    IF loc_nQtd = 2
                        loc_cUni2 = (PADR(CrCompo2.obscompos, 10) + " " + TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + ;
                            " " + PADR(CrCompo2.unicompos, 3) + " " + TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                        REPLACE CrCompo2.uni1 WITH loc_cUni1
                    ENDIF
                    IF loc_nQtd = 3
                        loc_cUni3 = (PADR(CrCompo2.obscompos, 10) + " " + TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + ;
                            " " + PADR(CrCompo2.unicompos, 3) + " " + TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                        REPLACE CrCompo2.uni2 WITH loc_cUni2
                    ENDIF
                    loc_nQtd    = loc_nQtd + 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                loc_cCpro = CrCompo2.cpros
            ENDSCAN

            SELECT c.cpros, c.uni1, c.uni2, c.uni3 ;
              FROM CrCompo2 c ;
             GROUP BY 1, 2, 3, 4 ;
              INTO CURSOR CrCompo
            USE IN CrCompo2

        CASE THIS.this_nTipoRelatorio = 6
            SELECT c.unicompos, SUM(c.qtds) AS qtds, c.mats AS obscompos, SUM(c.qtscons) AS qtscons, p.cpros, ;
                   SPACE(40) AS uni1, SPACE(40) AS uni2, SPACE(40) AS uni3, SPACE(40) AS uni4 ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.cpros = c.cpros AND c.etiqs = "S" ;
             ORDER BY p.cpros ;
             GROUP BY 1, 3, 5 ;
              INTO CURSOR CrCompo1

            CREATE CURSOR CrCompo2 (cpros C(14), Unicompos C(3), qtds N(8,3), uni1 C(40), ;
                Uni2 C(40), Uni3 C(40), uni4 C(40), qtscons N(8,3))
            INDEX ON cpros TAG cpros

            SELECT CrCompo1
            GO TOP
            loc_cCpro   = "  "
            loc_nQtd    = 1
            loc_cQtdIdx = STR(loc_nQtd, 1)
            SCAN
                IF loc_cCpro <> CrCompo1.cpros
                    loc_nQtd    = 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                    INSERT INTO CrCompo2 (cpros) VALUES (CrCompo1.Cpros)
                ENDIF
                IF loc_nQtd < 5 AND THIS.this_lCompo
                    REPLACE CrCompo2.uni&loc_cQtdIdx WITH (PADR(CrCompo1.obscompos, 10) + " " + ;
                        TRANSFORM(CrCompo1.qtds, "@Z 9999.999") + " " + PADR(CrCompo1.unicompos, 3) + " " + ;
                        TRANSFORM(CrCompo1.qtscons, "@Z 9999"))
                    loc_nQtd    = loc_nQtd + 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                loc_cCpro = CrCompo1.cpros
            ENDSCAN

            SELECT c.cpros, c.uni1, c.uni2, c.uni3, c.Uni4 ;
              FROM CrCompo2 c ;
             GROUP BY 1, 2, 3, 4, 5 ;
              INTO CURSOR CrCompo
            USE IN CrCompo2
            USE IN CrCompo1
        ENDCASE

        SELECT CrCompo
        INDEX ON Cpros TAG Cpros

        SELECT Tmp_Imgs
        SET RELATION TO cpros INTO CrCompo
        GO TOP

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * GerarImagensTemporarias - Transcricao do loop final de "processamento"
    * (dump, linha 811-849): converte valores/moeda de cada linha e grava a
    * foto (ou a imagem em branco) em Sys(2023)+"\TemprN.jpg", que o FRX
    * referencia pelo numero de sequencia (Tmp_Imgs.pNum).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE GerarImagensTemporarias()
        LOCAL loc_cFigJpg, loc_nNum, loc_cArquivo1, loc_nTConvs, loc_nTPConvs, ;
              loc_cMConvs, loc_cMPConvs, loc_cFoto

        loc_cFigJpg = gc_4c_CaminhoIcones + "brjpg.jpg"

        IF USED("CrBranco")
            USE IN CrBranco
        ENDIF
        CREATE CURSOR CrBranco (Branco M)
        SELECT CrBranco
        APPEND BLANK
        IF FILE(loc_cFigJpg)
            APPEND MEMO Branco FROM (loc_cFigJpg) OVERWRITE
        ENDIF

        SELECT Tmp_Imgs
        GO TOP
        loc_nNum = 1
        SCAN
            SELECT Tmp_Imgs
            loc_nTConvs  = THIS.ConverterValorMoeda(Tmp_Imgs.pvens, Tmp_Imgs.moevs, .T.)
            loc_nTPConvs = THIS.ConverterValorMoeda(Tmp_Imgs.custofs, Tmp_Imgs.moecusfs, .T.)
            loc_cMConvs  = THIS.ConverterValorMoeda(Tmp_Imgs.pvens, Tmp_Imgs.moevs, .F.)
            loc_cMPConvs = THIS.ConverterValorMoeda(Tmp_Imgs.custofs, Tmp_Imgs.moecusfs, .F.)

            SELECT Tmp_Imgs
            REPLACE Tmp_Imgs.tconvs    WITH loc_nTConvs ;
                    Tmp_Imgs.mconvs    WITH loc_cMConvs ;
                    Tmp_Imgs.tpconvs   WITH loc_nTPConvs ;
                    Tmp_Imgs.mpconvs   WITH loc_cMPConvs ;
                    Tmp_Imgs.imppreco  WITH IIF(THIS.this_lImpVenda, 1, 0) ;
                    Tmp_Imgs.impcusto  WITH IIF(THIS.this_lImpCusto, 1, 0) ;
                    Tmp_Imgs.impcompo  WITH IIF(THIS.this_lImpCompo, 1, 0) ;
                    Tmp_Imgs.impreffor WITH IIF(THIS.this_lImpRef, 1, 0) ;
                    Tmp_Imgs.ImpFor    WITH IIF(THIS.this_lImpFor, 1, 0) ;
                    Tmp_Imgs.pNum      WITH loc_nNum

            loc_cArquivo1 = SYS(2023) + "\Tempr" + ALLTRIM(STR(loc_nNum, 4)) + ".jpg"

            IF !EMPTY(Tmp_Imgs.figjpgs) AND !ISNULL(Tmp_Imgs.figjpgs) AND (LEN(ALLTRIM(Tmp_Imgs.figjpgs)) > 10)
                CLEAR RESOURCES
                loc_cFoto = STRCONV(STRTRAN(STRTRAN(STRTRAN(Tmp_Imgs.FigJpgs, ;
                    "data:image/png;base64,", ""), "data:image/jpeg;base64,", ""), "data:image/jpg;base64,", ""), 14)
                STRTOFILE(loc_cFoto, loc_cArquivo1)
            ELSE
                CLEAR RESOURCES
                IF USED("CrBranco")
                    COPY MEMO CrBranco.Branco TO (loc_cArquivo1)
                ENDIF
            ENDIF
            loc_nNum = loc_nNum + 1
        ENDSCAN
    ENDPROC

    *--------------------------------------------------------------------------
    * MontarRelacaoSimplificada - Transcricao do bloco "If (lnTpR = 5)" (dump,
    * linha 851-950): monta crImpressao enriquecido com Linha/Grande Grupo
    * (SigCdPro+SigCdLin+SigCdGrp) e, quando ha Operacao/Numero, com estoque
    * do pedido (SigMvItn) e cliente/conjuge (SigMvCab+SigCdCli).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarRelacaoSimplificada()
        LOCAL loc_cQuery, loc_nResultado, loc_cEdn, loc_nTip, loc_nTvs, loc_cMvs

        IF USED("crImpressao")
            USE IN crImpressao
        ENDIF

        SELECT SPACE(10) AS Linhas, SPACE(40) AS DLinhas, SPACE(3) AS CGrus, SPACE(20) AS DGrus, SPACE(40) AS Reffs, ;
               a.CPros, a.DPros, 000000000.00 AS TConvs, SPACE(3) AS MConvs, 000000000.00 AS Qtds, b.ObsCompr ;
          FROM Tmp_Imgs a LEFT JOIN crMemo b ON a.CPros = b.CPros ;
         ORDER BY a.DPros ;
          INTO CURSOR crImpressao READWRITE

        SELECT crImpressao
        SCAN
            loc_cQuery = "SELECT a.Linhas, b.Descs AS DLinhas, a.PVens, a.MoeVs, a.Reffs " + ;
                "FROM SigCdPro a LEFT JOIN SigCdLin b ON a.Linhas = b.Linhas " + ;
                "WHERE a.CPros = " + EscaparSQL(crImpressao.CPros) + " ORDER BY a.Linhas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalLin")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalLin)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalLin
            IF !EOF("LocalLin")
                loc_nTvs = THIS.ConverterValorMoeda(LocalLin.PVens, LocalLin.Moevs, .T.)
                loc_cMvs = THIS.ConverterValorMoeda(LocalLin.PVens, LocalLin.Moevs, .F.)

                REPLACE Linhas  WITH LocalLin.Linhas, ;
                        DLinhas WITH NVL(LocalLin.DLinhas, ""), ;
                        TConvs  WITH loc_nTvs, ;
                        MConvs  WITH loc_cMvs IN crImpressao
            ENDIF

            loc_cQuery = "SELECT a.CGrus, a.Reffs, b.DGrus " + ;
                "FROM SigCdPro a, SigCdGrp b " + ;
                "WHERE a.CPros = " + EscaparSQL(crImpressao.CPros) + " AND a.CGrus = b.CGrus ORDER BY a.CGrus"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalGru")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalGru)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalGru
            IF !EOF("LocalGru")
                REPLACE CGrus WITH LocalGru.CGrus, ;
                        DGrus WITH LocalGru.DGrus, ;
                        Reffs WITH LocalGru.Reffs IN crImpressao
            ENDIF
        ENDSCAN

        IF !EMPTY(THIS.this_cOperacao) AND THIS.this_nNumero <> 0
            loc_cEdn = PADR(THIS.this_cEmpresa, 3) + PADR(THIS.this_cOperacao, 20) + STR(THIS.this_nNumero, 6)

            loc_cQuery = "SELECT CPros, Qtds - QtBaixas AS Qtds FROM SigMvItn WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalEestI")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalEestI)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalEestI

            IF USED("LocalEestI") AND !EOF("LocalEestI")
                SELECT LocalEestI
                SCAN
                    SELECT crImpressao
                    GO TOP
                    LOCATE FOR CPros = LocalEestI.CPros
                    IF !EOF("crImpressao")
                        REPLACE Qtds WITH LocalEestI.Qtds IN crImpressao
                    ENDIF
                ENDSCAN
            ENDIF

            loc_nTip = 1
            IF !THIS.CursorQueryLocal("SigCdOpe", "LocalOpe", "Dopes", THIS.this_cOperacao, "Caixas, Opers, COpers")
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalOpe)", "Erro")
                RETURN .F.
            ENDIF
            IF (LocalOpe.Caixas = 1 AND LocalOpe.COpers = 1) OR ;
               (LocalOpe.Caixas <> 1 AND LocalOpe.Opers <> 1)
                loc_nTip = 2
            ENDIF

            loc_cQuery = "SELECT c.RClis, c.Conjuges, a." + IIF(loc_nTip = 1, "ContaOs", "ContaDs") + " AS Contas, a.Obses " + ;
                "FROM SigMvCab a, SigCdCli c " + ;
                "WHERE a.EmpDopNums = " + EscaparSQL(loc_cEdn) + " AND a." + IIF(loc_nTip = 1, "ContaOs", "ContaDs") + ;
                " = c.IClis ORDER BY c.RClis"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalEest")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalEest)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalEest
            IF !EOF("LocalEest")
                REPLACE IClis    WITH LocalEest.Contas, ;
                        RClis    WITH LocalEest.RClis, ;
                        Conjuges WITH LocalEest.Conjuges, ;
                        Obses    WITH NVL(LocalEest.Obses, "") IN csCabecalho
            ENDIF
        ENDIF

        SELECT crImpressao
        INDEX ON Linhas + CGrus + DPros TAG Ordem

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * AplicarAgrupamentoGrandeGrupo - Transcricao do bloco "If (lnTpR = 9)"
    * (dump, linha 957-961): acrescenta a descricao do Grande Grupo (dGrus)
    * ao cursor final via INNER JOIN com SigCdGrp.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION AplicarAgrupamentoGrandeGrupo(par_cAlias)
        IF !THIS.CursorQueryLocal("SigCdGrp", "crTmpGru", .F., .F., "cGrus, dGrus")
            THIS.this_cMensagemErro = "Erro ao carregar Grande Grupo (SigCdGrp)."
            RETURN .F.
        ENDIF

        SELECT a.*, b.dGrus FROM &par_cAlias a INNER JOIN crTmpGru b ON b.cGrus = a.cGrus INTO CURSOR &par_cAlias READWRITE
        SELECT (par_cAlias)
        INDEX ON dGrus + dPros TAG Ordem

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * AplicarObservacoesCompra - Transcricao do bloco final de "processamento"
    * (dump, linha 963-976): le SigCdPro.ObsCompras linha a linha. A permissao
    * (fChecaAcesso/Visible) e' preocupacao do Form (PILAR 3); aqui so' o
    * criterio de dado (this_lImpObs) decide se o enriquecimento roda.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION AplicarObservacoesCompra(par_cAlias)
        LOCAL loc_cCprosObs

        SELECT (par_cAlias)
        SCAN
            loc_cCprosObs = EVALUATE(par_cAlias + ".Cpros")

            IF !THIS.CursorQueryLocal("SigCdPro", "crSigCdProObs", "cPros", loc_cCprosObs, "ObsCompras")
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - crSigCdProObs)", "Erro")
                RETURN .F.
            ENDIF

            SELECT (par_cAlias)
            REPLACE ObsCompr WITH NVL(crSigCdProObs.ObsCompras, "")
        ENDSCAN

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * ExecutarProcessamento - Orquestra a transcricao de "processamento"
    * (dump, linha 575-981). CrImagens tem de existir - e' populado por quem
    * abre este relatorio (tela de selecao de produtos), nao por este BO.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ExecutarProcessamento()
        LOCAL loc_cAliasFinal

        IF !USED("CrImagens")
            THIS.this_cMensagemErro = "Cursor CrImagens n" + CHR(227) + "o encontrado. Esta tela deve ser " + ;
                "aberta a partir da sele" + CHR(231) + CHR(227) + "o de produtos para impress" + CHR(227) + "o."
            RETURN .F.
        ENDIF

        IF !THIS.MontarCabecalho()
            RETURN .F.
        ENDIF

        IF !THIS.MontarCursorImagens()
            RETURN .F.
        ENDIF

        IF !THIS.MontarComposicao()
            RETURN .F.
        ENDIF

        THIS.GerarImagensTemporarias()

        IF THIS.this_nTipoRelatorio = 5
            IF !THIS.MontarRelacaoSimplificada()
                RETURN .F.
            ENDIF
            loc_cAliasFinal = "crImpressao"
        ELSE
            loc_cAliasFinal = "Tmp_Imgs"
        ENDIF

        IF THIS.this_nTipoRelatorio = 9
            IF !THIS.AplicarAgrupamentoGrandeGrupo(loc_cAliasFinal)
                RETURN .F.
            ENDIF
        ENDIF

        IF THIS.this_lImpObs
            IF !THIS.AplicarObservacoesCompra(loc_cAliasFinal)
                RETURN .F.
            ENDIF
        ENDIF

        SELECT (loc_cAliasFinal)
        GO TOP

        THIS.this_cCursorDados = loc_cAliasFinal
        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * PrepararDados - Override de RelatorioBase. Carrega os parametros de
    * moeda/empresa e executa o processamento completo (Checagemvda+Processamento
    * do legado), deixando o cursor final em THIS.this_cCursorDados.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF THIS.CarregarParametrosEtiqueta()
                loc_lSucesso = THIS.ExecutarProcessamento()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em PrepararDados")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterNomeFRX - FRX varia conforme a opcao de relatorio (OpcRel.Value no
    * legado, this_nTipoRelatorio aqui). Transcricao 1:1 dos Do Case de
    * documento/impressao/visualizacao (dump, linha 493-514/524-545/987-1008).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterNomeFRX()
        DO CASE
        CASE THIS.this_nTipoRelatorio = 1
            RETURN "SigRePca"
        CASE THIS.this_nTipoRelatorio = 2
            RETURN "SigRePcd"
        CASE THIS.this_nTipoRelatorio = 3
            RETURN "SigRePcs"
        CASE THIS.this_nTipoRelatorio = 4
            RETURN "SigRePcb"
        CASE THIS.this_nTipoRelatorio = 5
            RETURN "SigRePcr"
        CASE THIS.this_nTipoRelatorio = 6
            RETURN "SigRePcz"
        CASE THIS.this_nTipoRelatorio = 7
            RETURN "SigRePcg"
        CASE THIS.this_nTipoRelatorio = 8
            RETURN "SigRePcx"
        CASE THIS.this_nTipoRelatorio = 9
            RETURN "SigRePcy"
        CASE THIS.this_nTipoRelatorio = 10
            RETURN "SigRePc3"
        ENDCASE
        RETURN "SigRePcy"
    ENDFUNC

    *--------------------------------------------------------------------------
    * LimparArquivosTemporarios - Transcricao de "DelArq = Sys(2023)+'\Tempr*.jpg'
    * / Delete File &DelArq", repetido nas 3 rotinas de saida do legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparArquivosTemporarios()
        LOCAL loc_cPadrao
        loc_cPadrao = SYS(2023) + "\Tempr*.jpg"
        TRY
            DELETE FILE (loc_cPadrao)
        CATCH
            *-- nao ha arquivos temporarios a remover - ignora (mesmo criterio
            *   silencioso de RelatorioBase.ReportFormIsolado)
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarSaida - Funil unico das tres saidas (PREVIEW / PRINTER_PROMPT /
    * PRINTER). Reproduz o que o btnReport.Click do frmrelatorio faz ANTES de
    * chamar Visualizacao/Impressao: "llRet = ThisForm.Processamento()" e, so
    * se deu certo, "If (Used() And Not Eof())". Sem a guarda de cursor o
    * preview abre em branco e a impressora cospe pagina vazia, sem aviso.
    * O FRX vai com CAMINHO COMPLETO (gc_4c_CaminhoReports): os .frx vivem em
    * projeto\app\reports e "REPORT FORM SigRePcy" (nome nu) procura no
    * diretorio corrente, que eh projeto\app\start.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ExecutarSaida(par_cModo)
        LOCAL loc_lSucesso, loc_cFRX, loc_cCursor

        loc_lSucesso = .F.

        IF THIS.PrepararDados()
            loc_cCursor = THIS.this_cCursorDados

            IF EMPTY(loc_cCursor) OR !USED(loc_cCursor) OR RECCOUNT(loc_cCursor) = 0
                MsgAviso("Nenhum registro encontrado para as op" + CHR(231) + CHR(245) + ;
                    "es informadas.", THIS.this_cTituloRelatorio)
            ELSE
                loc_cFRX = FULLPATH(gc_4c_CaminhoReports + THIS.ObterNomeFRX() + ".frx")

                IF !FILE(loc_cFRX)
                    THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + ;
                        "rio n" + CHR(227) + "o encontrado: " + loc_cFRX
                ELSE
                    SELECT (loc_cCursor)
                    GO TOP
                    loc_lSucesso = THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                ENDIF
            ENDIF
        ENDIF

        THIS.LimparArquivosTemporarios()

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Transcricao de "visualizacao" (dump, linha 986-1012):
    * prepara os dados e exibe o relatorio em preview.
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        RETURN THIS.ExecutarSaida("PREVIEW")
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Transcricao de "impressao" (dump, linha 521-549): prepara os
    * dados e imprime com a caixa de dialogo de selecao de impressora.
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        RETURN THIS.ExecutarSaida("PRINTER_PROMPT")
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirSemDialogo - Transcricao de "documento" (dump, linha 490-518):
    * prepara os dados e imprime direto na impressora padrao, sem dialogo.
    * ATENCAO: no legado esse "PROCEDURE documento" eh codigo ORFAO - o
    * btnReport.Click do frmrelatorio so o chama em linhas COMENTADAS (*!*, no
    * bloco desativado do PDFCreator), e o botao 3 ("Arquivos Email") roda
    * DocumentoExcel. Por isso o form migrado NAO liga botao nenhum aqui; o
    * metodo fica disponivel para impressao direta programatica.
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirSemDialogo()
        RETURN THIS.ExecutarSaida("PRINTER")
    ENDPROC


    *--------------------------------------------------------------------------
    * GerarExcel - Exporta relatorio para arquivo ASCII (Excel) (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "sigrepca_" + ;
                                   STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO FILE (loc_cArquivo) NOCONSOLE ASCII
                    IF FILE(loc_cArquivo)
                        MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                    ENDIF
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

