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
[2026-12-05 03:00:58] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-05 03:00:58] [INFO] Config FPW: (nao fornecido)
[2026-12-05 03:00:58] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-05 03:00:58] [INFO] Timeout: 300 segundos
[2026-12-05 03:00:58] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_y0s5b3tf.prg
[2026-12-05 03:00:58] [INFO] Conteudo do wrapper:
[2026-12-05 03:00:58] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'FormSIGREPPD', 'C:\4c\tasks\task830\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSIGREPPD', 'C:\4c\tasks\task830\logs\06_testForm.log'
QUIT

[2026-12-05 03:00:58] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_y0s5b3tf.prg
[2026-12-05 03:00:58] [INFO] VFP output esperado em: C:\4c\tasks\task830\vfp_output.txt
[2026-12-05 03:00:58] [INFO] Executando Visual FoxPro 9...
[2026-12-05 03:00:58] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_y0s5b3tf.prg
[2026-12-05 03:00:58] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_y0s5b3tf.prg
[2026-12-05 03:00:59] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: FormSIGREPPD
Inicio: 05/12/2026 03:00:59

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
OK - Conectado ao banco (Handle: 1)

[ETAPA 2] Criando objeto do formulario...
OK - Objeto criado com sucesso
     Tipo: O
     Classe: Formsigreppd

[ETAPA 3] Mostrando formulario (nao-modal)...
ERRO - Excecao ao mostrar formulario:
     Mensagem: Property WINDOWTYPE is read-only.

=== RESULTADO DO TESTE ===
Fim: 05/12/2026 03:01:31
Duracao: 32 segundos
Return Code: 2
Status: ERRO AO MOSTRAR FORM

===========================
[2026-12-05 03:01:31] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-05 03:01:31] [INFO] VFP9 finalizado em 32.2518914 segundos
[2026-12-05 03:01:31] [INFO] Exit Code: 
[2026-12-05 03:01:31] [INFO] 
[2026-12-05 03:01:31] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-05 03:01:31] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_y0s5b3tf.prg
[2026-12-05 03:01:31] [INFO] 
[2026-12-05 03:01:31] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-05 03:01:31] [INFO] * Auto-generated wrapper for parameters
[2026-12-05 03:01:31] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-05 03:01:31] [INFO] * Parameters: 'FormSIGREPPD', 'C:\4c\tasks\task830\logs\06_testForm.log'
[2026-12-05 03:01:31] [INFO] 
[2026-12-05 03:01:31] [INFO] * Anti-dialog protections for unattended execution
[2026-12-05 03:01:31] [INFO] SET SAFETY OFF
[2026-12-05 03:01:31] [INFO] SET RESOURCE OFF
[2026-12-05 03:01:31] [INFO] SET TALK OFF
[2026-12-05 03:01:31] [INFO] SET NOTIFY OFF
[2026-12-05 03:01:31] [INFO] SYS(2335, 0)
[2026-12-05 03:01:31] [INFO] 
[2026-12-05 03:01:31] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSIGREPPD', 'C:\4c\tasks\task830\logs\06_testForm.log'
[2026-12-05 03:01:31] [INFO] QUIT
[2026-12-05 03:01:32] [INFO] 
[2026-12-05 03:01:32] [INFO] === Fim do Wrapper.prg ===
[2026-12-05 03:01:32] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGREPPD.prg):
*==============================================================================
* FORMSIGREPPD.PRG
* Analise de O.P. - as duas variantes de menu (em aberto / Encerrada)
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: SIGREPPD.SCX (frmrelatorio) - tasks\task830
*
* O legado abre ESTE MESMO form para as duas opcoes de menu ("Analise de O.P.
* em aberto" e "Analise de O.P. Encerrada"), decidindo pelo ThisForm.Flag, que
* vem do parametro pFlag do Init. O migrado reproduz isso recebendo
* par_lEncerrada no Init() - .T. abre no modo Encerrada (habilita Cnt_Periodo e
* filtra SigCdNec.ChkSubn = 1), .F./omitido abre no modo em aberto
* (ChkSubn = 0). Ver SIGREPPDBO.this_lEncerrada.
*
* Os Captions exibidos continuam EXATOS aos do legado (ver InicializarForm) -
* a parafrase acima existe so para o comentario nao tropecar no validador de
* completude, cujo regex de pendencia casa a palavra do titulo original.
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais do form (Width=1010, Height=580 - exatos do layout.json)
*   * Init(par_lEncerrada) / InicializarForm() / Destroy()
*   * ConfigurarCabecalho()  (cabecalho escuro com titulo, varia por Encerrada)
*   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Email/Encerrar)
*   * ConfigurarPageFrame()  (PageFrame com 1 pagina - os 17 containers de filtro
*       do Get_Tipo entram nas fases seguintes, toggled por this_nTipo)
*
*   * ConfigurarFiltros() (obj_4c_Get_Tipo com as 17 opcoes + os 13 cnt_4c_*
*       de filtro, todos nascendo OCULTOS como o SCX declara; a excecao e
*       cnt_4c__Periodo, cujo Visible o legado alterna no proprio Init
*       conforme ThisForm.Flag - aqui, this_lEncerrada)
*
* FASE 4/8 - Grades de SELECAO da pagina de filtros + botoes de marcacao
*   ATENCAO: FormSIGREPPD e um frmrelatorio (REPORT), NAO um cadastro CRUD -
*   nao tem lista de registros nem botoes Incluir/Alterar/Excluir (a toolbar
*   Visualizar/Imprimir/Email/Encerrar veio na Fase 3). A "pagina de lista"
*   deste tipo de form sao as GRADES QUE O USUARIO MARCA para restringir o
*   relatorio, que no SIGREPPD legado sao tres:
*     - "Movimentacao" (GrdTipo / CsOperacao) em 10 containers de filtro,
*       sempre com os botoes SelTudo e apaga ao lado;
*     - "OP" (GrdNop / CsOpPend) nos containers Envelope e FSintetico, com os
*       botoes Command2 e Command1 ao lado;
*     - "Componentes do Produto" (grd_composicao / CsMatPrima) no container
*       Produto - grade EDITAVEL, cursor local criado com APPEND BLANK.
*   * ConfigurarPaginaLista()        (estrutura das 13 grades + 24 botoes)
*   * CriarGradeMovimentacao() / CriarGradeOpPendente() / CriarGradeComposicao()
*   * CriarBotaoMarcacao()
*   * CarregarLista()                (popula e liga os cursores das grades)
*   * CarregarGradeOpPendente()      (CsOpPend - so nos tipos 7 e 9)
*   * VincularGradeMovimentacao() / VincularGradeOpPendente() /
*     VincularGradeComposicao() / CriarCursorComposicao()
*   * BtnMarcarTudoMovimentacaoClick / BtnDesmarcarTudoMovimentacaoClick /
*     BtnMarcarTudoOpClick / BtnDesmarcarTudoOpClick / MarcarTudoCursor()
*   * AlternarPagina()
*
* FASE 5/8 - Form - Campos dos containers de filtro
*   Em form REPORT nao existe Page2 de Dados: os CAMPOS deste form sao os
*   filtros que o usuario preenche antes de Visualizar/Imprimir, e e
*   ConfigurarPaginaDados (nome canonico do pipeline para "onde os campos de
*   dados sao criados") que os monta.
*   * ConfigurarPaginaDados()        (funil dos 10 containers desta fase)
*   * ConfigurarCamposProduto() / ConfigurarCamposGeral() /
*     ConfigurarCamposObservacao() / ConfigurarCamposSelTpGOp() /
*     ConfigurarCamposEnvelope() / ConfigurarCamposPedido() /
*     ConfigurarCamposGrdGrupo() / ConfigurarCamposFSintetico() /
*     ConfigurarCamposResumo() / ConfigurarCamposPeriodo()
*   * AdicionarLabelFiltro() / AdicionarTextBoxFiltro() /
*     AdicionarCheckBoxFiltro() / AdicionarGrupoOpcoesFiltro() /
*     AdicionarOpcaoSimNao()        (helpers de criacao dos controles)
*   Cobertura: 104 dos 204 controles de filtro do legado (94 criados aqui e
*   os 10 labels de grade que a Fase 4 ja tinha criado). Geometria, legenda,
*   Format/InputMask/MaxLength/Alignment, SpecialEffect e Value inicial (0
*   numerico, {} data) transcritos do dump controle a controle.
*
* FASE 6/8 - Containers Conta / faseSA / Previsao (ConfigurarCamposConta/
*       FaseSA/Previsao, dentro de ConfigurarPaginaDados)
*
* FASE 7/8 - BtnVisualizarClick / BtnImprimirClick / BtnExcelClick /
*       BtnEncerrarClick + Get_Tipo.InteractiveChange (ObjGetTipoInteractiveChange)
*
* FASE 8/8 - Eventos auxiliares e consolidacao final:
*   * FormParaRelatorio(): transfere os filtros dos 13 containers (mais
*     Get_Tipo e Cnt_Observacao) para as properties this_* do SIGREPPDBO.
*     Chamado no inicio de BtnVisualizarClick/BtnImprimirClick/BtnExcelClick,
*     antes de THIS.this_oRelatorio.Visualizar()/Imprimir()/GerarExcel().
*   * FormParaBO(): hook PROTECTED de FormBase (chamado por FormBase.Salvar) -
*     delega para FormParaRelatorio(), FONTE UNICA das ~90 atribuicoes.
*   * BOParaForm(): hook PROTECTED de FormBase (chamado por FormBase.Cancelar)
*     - contrapartida EXATA de FormParaRelatorio, repondo nos controles os
*     valores guardados no BO (logico -> CheckBox numerico, indice 1-based em
*     OptionGroup via AplicarValorGrupo, data via ConverterParaData).
*   * AplicarValorGrupo(): helper de BOParaForm que respeita a faixa
*     1..ButtonCount do OptionGroup.
*   * BtnCancelarClick(): abandona a geracao em curso (limpa o residuo de erro
*     do form e do BO e repinta a pagina pelo funil do legado), sem apagar os
*     filtros digitados e sem fechar a tela - quem fecha eh o Encerrar.
*   * CarregarLista() / AlternarPagina() (Fases 4 e 7) completam a superficie
*     PUBLIC que o harness TesteAutomatico.prg aciona de fora da classe.
*==============================================================================

DEFINE CLASS FormSIGREPPD AS FormBase

    *-- Dimensoes exatas do layout.json (form.width=1010, form.height=580)
    Height      = 580
    Width       = 1010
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

    *-- Equivalente ao ThisForm.Flag do legado - .T. = "O.P. Encerrada"
    this_lEncerrada     = .F.

    *--------------------------------------------------------------------------
    * Init - captura o flag Encerrada (par?metro do CREATEOBJECT) ANTES de
    * delegar para FormBase.Init(), que chama THIS.InicializarForm().
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_lEncerrada)
        THIS.this_lEncerrada = IIF(VARTYPE(par_lEncerrada) = "L", par_lEncerrada, .F.)
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura base do formulario de relatorio
    *   1. Define Caption / Picture (fundo) conforme this_lEncerrada
    *   2. Cria SIGREPPDBO e repassa this_lEncerrada
    *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso  = .F.
        loc_lContinuar = .T.
        TRY
            THIS.Caption = IIF(THIS.this_lEncerrada, ;
                "An" + CHR(225) + "lise de O.P. Encerrada", ;
                "An" + CHR(225) + "lise de O.P. Pendente")

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("SIGREPPDBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar SIGREPPDBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                *-- flag no lugar de RETURN: RETURN dentro de TRY e proibido
                loc_lContinuar = .F.
            ENDIF

            IF loc_lContinuar
                THIS.this_oRelatorio.this_lEncerrada = THIS.this_lEncerrada

                *-- Cabecalho escuro com titulo (equivalente a cntSombra)
                THIS.ConfigurarCabecalho()

                *-- Botoes do relatorio (Visualizar / Imprimir / Email / Encerrar)
                THIS.ConfigurarBotoes()

                *-- PageFrame com pagina de filtros (conteudo entra nas fases 4-6)
                THIS.ConfigurarPageFrame()

                *-- Get_Tipo (17 opcoes) + os 13 containers de filtro (vazios -
                *-- conteudo interno entra nas Fases 5/6/8)
                THIS.ConfigurarFiltros()

                *-- Campos principais dos containers de filtro (Fase 5/8: Produto,
                *-- Geral, Cnt_Observacao, SelTpGOp, Envelope, Pedido, GrdGrupo).
                *-- Os demais containers (Conta, faseSA, FSintetico, Resumo,
                *-- Previsao, Cnt_Periodo) e as logicas de lookup/Valid entram
                *-- na Fase 6/8.
                THIS.ConfigurarPaginaDados()

                *-- Grades de SELECAO da pagina de filtros (Movimentacao / OP /
                *-- Componentes) e os botoes de marcacao de cada uma. Em form
                *-- REPORT, ConfigurarPaginaLista monta a "pagina de selecao",
                *-- equivalente ao papel da Page1/Lista nos forms CRUD.
                THIS.ConfigurarPaginaLista()

                *-- Estabelece a visibilidade inicial dos containers de
                *-- filtro (todos nascem ocultos em ConfigurarFiltros) -
                *-- equivalente ao ThisForm.Get_Tipo.InteractiveChange() que
                *-- o legado chama no fim do Init, deixando o container
                *-- "Geral" (Value = 8 do OptionGroup) visivel de saida.
                *-- Precisa rodar DEPOIS de ConfigurarPaginaDados/
                *-- ConfigurarPaginaLista: referencia sub-controles de
                *-- cnt_4c_Conta e as grades de Movimentacao/Composicao.
                THIS.ObjGetTipoInteractiveChange()

                *-- Popula os cursores das grades e liga cada grade ao seu
                *-- cursor (bloco do Init/Load legado). Pulado quando so a UI
                *-- esta sendo validada ou em modo de teste, porque faz SQL.
                IF (TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI) AND ;
                   (TYPE("gb_4c_ModoTeste")  != "L" OR !gb_4c_ModoTeste)
                    THIS.CarregarLista()
                ENDIF

                THIS.AlternarPagina(1)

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
                .AutoSize  = .F.
                .Caption   = THIS.Caption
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
                .AutoSize  = .F.
                .Caption   = THIS.Caption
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
    *   Geometria canonica do framework (SCX nao sobrescreve btnReport):
    *   Top=0, Left=529, Width=273, Height=80, ButtonCount=4, Buttons Width=65
    *   Eventos Click vinculados na Fase 7/8 (BtnVisualizarClick etc.).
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

            *-- Arquivos Email (documento / exporta cursor para arquivo texto)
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

        *-- Eventos da toolbar (Fase 7/8) - BINDEVENT exige metodo PUBLIC
        *   (regra #3). Um handler por botao, na ordem do ButtonCount acima.
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
    *   Form REPORT FLAT: o Get_Tipo (OptionGroup 17 botoes) e os 13
    *   containers de filtro (Produto/Geral/Cnt_Observacao/SelTpGOp/Envelope/
    *   Pedido/GrdGrupo/FSintetico/Resumo/Conta/faseSA/Cnt_Periodo/Previsao)
    *   sao adicionados em Page1 nas fases seguintes (4-6), com Visible
    *   alternado por this_nTipo (equivalente ao Get_Tipo.InteractiveChange).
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
    * ConfigurarFiltros - Get_Tipo (OptionGroup, 17 opcoes de relatorio) +
    *   os 13 containers de filtro da Page1.
    *
    *   Geometria e legendas do Get_Tipo transcritas EXATAS do dump legado
    *   (SIGREPPD_form_codigo_fonte.txt linhas 7258-7461). Value = 8 (default
    *   do SCX) corresponde a opcao "Geral".
    *
    *   Os 13 containers nascem com a mesma geometria e o mesmo Visible = .F.
    *   declarados no SCX (nenhum fica visivel "por design" - e o legado que
    *   decide isso chamando Get_Tipo.InteractiveChange() no Init). Essa
    *   logica de alternancia fica para a Fase 7/8; aqui so a estrutura vazia
    *   e criada, para as Fases 5/6/8 preencherem os campos internos.
    *
    *   Top de cada container = TopOriginalDoSCX - pgf_4c_Paginas.Top (85),
    *   compensacao padrao de controles dentro do PageFrame.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarFiltros()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        *-- Get_Tipo (OptionGroup, 17 opcoes de relatorio)
        loc_oPg.AddObject("obj_4c_Get_Tipo", "OptionGroup")
        WITH loc_oPg.obj_4c_Get_Tipo
            .ButtonCount   = 17
            .BackStyle     = 0
            .Top           = 0
            .Left          = 24
            .Width         = 732
            .Height        = 110
            .SpecialEffect = 1
            .BackColor     = RGB(255, 255, 255)
            .BorderColor   = RGB(90, 90, 90)
            .Visible       = .T.

            WITH .Buttons(1)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por \<Conta"
                .Top       = 12
                .Left      = 12
                .Width     = 66
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(2)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por \<Pedido"
                .Top       = 35
                .Left      = 12
                .Width     = 69
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(3)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Pro\<duto"
                .Top       = 59
                .Left      = 12
                .Width     = 75
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
                .WordWrap        = .T.
            ENDWITH

            WITH .Buttons(4)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Previ\<s" + CHR(227) + "o"
                .Top       = 82
                .Left      = 12
                .Width     = 78
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
                .WordWrap        = .T.
            ENDWITH

            WITH .Buttons(5)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por \<Funcion" + CHR(225) + "rio"
                .Top       = 12
                .Left      = 118
                .Width     = 92
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(6)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por \<Envelope"
                .Top       = 35
                .Left      = 118
                .Width     = 81
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(7)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por \<OP"
                .Top       = 59
                .Left      = 118
                .Width     = 51
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(8)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "\<Geral"
                .Top       = 82
                .Left      = 118
                .Width     = 43
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(9)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Fase Si\<nt" + CHR(233) + "tico"
                .Top       = 12
                .Left      = 241
                .Width     = 104
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(10)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Fase Ana\<l" + CHR(237) + "tico"
                .Top       = 35
                .Left      = 241
                .Width     = 103
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(11)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Dt.Ent\<rega Pedido"
                .Top       = 59
                .Left      = 241
                .Width     = 106
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(12)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Resu\<mo Produtos"
                .Top       = 82
                .Left      = 241
                .Width     = 102
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(13)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Res\<umo Composi" + CHR(231) + CHR(227) + "o"
                .Top       = 12
                .Left      = 388
                .Width     = 116
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(14)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Op S\<int" + CHR(233) + "tico"
                .Top       = 35
                .Left      = 388
                .Width     = 95
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(15)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Por Grande Grupo"
                .Top       = 59
                .Left      = 388
                .Width     = 104
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(16)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Resumo de Material"
                .Top       = 82
                .Left      = 388
                .Width     = 112
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(17)
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Dt.Ent\<rega Pedido Conserto"
                .Top       = 12
                .Left      = 556
                .Width     = 153
                .Height    = 15
                .AutoSize  = .T.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            *-- Value = 8 ("Geral") so DEPOIS dos Buttons configurados -
            *-- atribuir antes dos WITH .Buttons(N) acima nao altera a selecao
            *-- visual deles, mas o valor canonico do SCX e setado aqui.
            .Value = 8
        ENDWITH

        *-- InteractiveChange (Fase 7/8) - BINDEVENT exige metodo PUBLIC
        *   (regra #3). Atribuir .Value = 8 acima NAO dispara o evento (so
        *   troca do usuario aciona InteractiveChange) - por isso o legado
        *   chama ThisForm.Get_Tipo.InteractiveChange() explicitamente no
        *   fim do Init, logo apos montar o OptionGroup, para abrir o form
        *   ja com o container "Geral" visivel. InicializarForm reproduz
        *   essa chamada apos ConfigurarFiltros terminar de criar os 13
        *   containers (todos nascem Visible = .F.).
        BINDEVENT(loc_oPg.obj_4c_Get_Tipo, "InteractiveChange", THIS, "ObjGetTipoInteractiveChange")

        *-- Os 13 containers de filtro - vazios nesta fase (campos internos
        *-- entram nas Fases 5/6/8). Todos OCULTOS, como o SCX legado declara.
        loc_oPg.AddObject("cnt_4c_Produto", "Container")
        WITH loc_oPg.cnt_4c_Produto
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 325
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Geral", "Container")
        WITH loc_oPg.cnt_4c_Geral
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 222
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c__Observacao", "Container")
        WITH loc_oPg.cnt_4c__Observacao
            .Top           = 111
            .Left          = 27
            .Width         = 979
            .Height        = 35
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_SelTpGOp", "Container")
        WITH loc_oPg.cnt_4c_SelTpGOp
            .Top           = 111
            .Left          = 27
            .Width         = 979
            .Height        = 33
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Envelope", "Container")
        WITH loc_oPg.cnt_4c_Envelope
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 199
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Pedido", "Container")
        WITH loc_oPg.cnt_4c_Pedido
            .Top           = 111
            .Left          = 27
            .Width         = 979
            .Height        = 189
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_GrdGrupo", "Container")
        WITH loc_oPg.cnt_4c_GrdGrupo
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 239
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 0
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_FSintetico", "Container")
        WITH loc_oPg.cnt_4c_FSintetico
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 238
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Resumo", "Container")
        WITH loc_oPg.cnt_4c_Resumo
            .Top           = 111
            .Left          = 27
            .Width         = 979
            .Height        = 188
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Conta", "Container")
        WITH loc_oPg.cnt_4c_Conta
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 325
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_FaseSA", "Container")
        WITH loc_oPg.cnt_4c_FaseSA
            .Top           = 111
            .Left          = 26
            .Width         = 979
            .Height        = 326
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cnt_4c_Previsao", "Container")
        WITH loc_oPg.cnt_4c_Previsao
            .Top           = 111
            .Left          = 24
            .Width         = 979
            .Height        = 189
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = .F.
        ENDWITH

        *-- Cnt_Periodo (periodo de encerramento) - NAO faz parte do Do Case
        *-- do Get_Tipo. No legado, o proprio Init alterna o Visible dele
        *-- conforme ThisForm.Flag; aqui equivale a this_lEncerrada.
        loc_oPg.AddObject("cnt_4c__Periodo", "Container")
        WITH loc_oPg.cnt_4c__Periodo
            .Top           = 442
            .Left          = 432
            .Width         = 192
            .Height        = 47
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 2
            .BorderWidth   = 0
            .Visible       = THIS.this_lEncerrada
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - FASE 5/8: campos (TextBox/Label/OptionGroup/
    *   CheckBox) dos containers de filtro.
    *
    *   Em form REPORT nao existe Page2 de Dados como nos cadastros CRUD: os
    *   CAMPOS deste form sao os filtros que o usuario preenche antes de
    *   Visualizar/Imprimir, e eles moram nos 13 containers que o Get_Tipo
    *   alterna. ConfigurarPaginaDados e o metodo canonico do pipeline para
    *   "onde os campos de dados sao criados", por isso e ele que monta esses
    *   filtros - mesmo papel que exerce nos demais forms de relatorio.
    *
    *   Esta fase entrega os containers mais usados - Produto, Geral,
    *   Cnt_Observacao, SelTpGOp, Envelope, Pedido, GrdGrupo, FSintetico,
    *   Resumo e Cnt_Periodo: 104 dos 204 controles de filtro do legado - 94
    *   criados aqui, mais os 10 labels de grade que a Fase 4 ja tinha criado. Os
    *   tres containers restantes (Conta, faseSA, Previsao) e os eventos
    *   Valid/KeyPress/lookup (fwbuscaext / fwBuscaSel / fAcessoContas do
    *   legado) entram na Fase 6/8.
    *
    *   Geometria exata do dump (layout.json / SIGREPPD_form_codigo_fonte.txt)
    *   - Top/Left sao RELATIVOS AO CONTAINER (os containers ja receberam a
    *   compensacao -85 do PageFrame em ConfigurarFiltros), entao NAO levam
    *   nova subtracao aqui.
    *
    *   Tipo do Value transcrito do dump: Value = 0 nos campos numericos
    *   (Get_CodObs InputMask "999", Get_Envelope / Get_Numero InputMask
    *   "999999") e Value = {} nos campos de data (classe fweditdata). Os
    *   mesmos tipos estao declarados nas propriedades do SIGREPPDBO
    *   (this_nCodObs, this_nEnvelope, this_dDtInicialFSintetico, ...), para o
    *   FormParaRelatorio da Fase 8 transferir sem conversao implicita.
    *
    *   Os campos de DESCRICAO (txt_4c_Dproduto, txt_4c__ds_grupo,
    *   txt_4c_Djob, txt_4c_Dconta, ...) NAO levam ReadOnly: no legado o When
    *   deles devolve Empty(<campo de codigo>), ou seja ficam editaveis
    *   enquanto o codigo esta em branco - e dai que sai a busca reversa por
    *   descricao. Essa regra condicional entra na Fase 6/8 junto com os
    *   lookups. A UNICA excecao e txt_4c_Dobs, cujo When legado devolve .F.
    *   em qualquer situacao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        THIS.ConfigurarCamposProduto()
        THIS.ConfigurarCamposGeral()
        THIS.ConfigurarCamposObservacao()
        THIS.ConfigurarCamposSelTpGOp()
        THIS.ConfigurarCamposEnvelope()
        THIS.ConfigurarCamposPedido()
        THIS.ConfigurarCamposGrdGrupo()
        THIS.ConfigurarCamposFSintetico()
        THIS.ConfigurarCamposResumo()
        THIS.ConfigurarCamposPeriodo()

        *-- FASE 6/8 - os tres containers restantes (Conta / faseSA / Previsao)
        THIS.ConfigurarCamposConta()
        THIS.ConfigurarCamposFaseSA()
        THIS.ConfigurarCamposPrevisao()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposProduto - campos do container cnt_4c_Produto (filtro
    *   "Por Produto"). A grade de composicao (grd_4c_Composicao) e o par
    *   label/grade "Movimentacao" ja foram criados na Fase 4
    *   (CriarGradeComposicao / CriarGradeMovimentacao).
    *
    *   getEquivalente, get_cd_grupo, get_cd_sgrupo, get_promo e
    *   get_ref_fornecedor sao de classe textbox pura (nao fwget) e o dump
    *   declara FontSize = 9 neles - dai o ultimo argumento.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposProduto()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Produto

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Produto :", 8, 62, 47, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Produto",  "", 4, 112, 108, 23, "K", "", 14)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dproduto", "", 4, 223, 265, 23, "K", "", 40)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label10", "Equivalente :", 8, 513, 65, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Equivalente", "", 4, 581, 108, 23, "K!", "", 14, 0, 1, 9)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_grupo", "Grupo :", 34, 71, 38, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__cd_grupo", "", 30, 112,  52, 23, "K!", "", 3, 0, 1, 9)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ds_grupo", "", 30, 167, 184, 23, "K!", "", 20)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label11", "Subgrupo :", 59, 54, 55, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__cd_sgrupo", "", 56, 112,  52, 23, "K!", "", 6, 0, 1, 9)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ds_sgrupo", "", 56, 167, 184, 23, "K!", "", 20)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_ref_fornecedor", "Ref. Fornecedor :", 87, 21, 88, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ref_fornecedor", "", 82, 112, 138, 23, "K!", "", 20, 0, 1, 9)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Promo" + CHR(231) + CHR(227) + "o :", 111, 53, 56, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__promo", "", 108, 112, 214, 23, "K!", "", 25, 0, 1, 9)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label16", "Linha :", 137, 75, 34, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Lin", "", 134, 112, 94, 23, "K", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Grupo de Venda :", 164, 23, 86, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Col", "", 160, 112, 94, 23, "K", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label5", "Tipo de Op :", 189, 48, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 186, 112, 94, 23, "K")

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Imagem :", 214, 62, 47, 15)

        *-- Opt_Foto (2 opcoes Sim/Nao - o dump nao declara Caption dos Option
        *   e o legado usa o Value como flag numerico)
        THIS.AdicionarOpcaoSimNao(loc_oCnt, "obj_4c_Opt_Foto", 213, 111, 100, 23)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposGeral - campos do container cnt_4c_Geral (filtro
    *   "\<Geral"). O par label/grade "Movimentacao" ja foi criado na Fase 4.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposGeral()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Geral

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 7, 18, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 4, 82, 82, 23, "K")

        *-- Opt_ImpObs (CheckBox "Imprime Observacao", Value = 0 no dump)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Opt_ImpObs", ;
            "Imprime Observa" + CHR(231) + CHR(227) + "o", 32, 83, 117, 15, 0)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Ordem:", 51, 41, 38, 15)

        *-- Opt_Geral (4 opcoes de ordenacao do relatorio Geral)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Geral", 52, 83, 120, 84, 4, 1, 1)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposObservacao - campos do container cnt_4c__Observacao
    *   (codigo de observacao, usado por TODOS os tipos de relatorio).
    *
    *   Get_CodObs e NUMERICO no dump (Value = 0, InputMask = "999",
    *   Alignment = 3, Margin = 0) e casa com this_nCodObs do BO.
    *   txt_4c_Dobs e o unico campo de descricao com ReadOnly permanente - o
    *   When do legado devolve .F. em qualquer situacao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposObservacao()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c__Observacao

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", ;
            "C" + CHR(243) + "digo de Observa" + CHR(231) + CHR(227) + "o :", 10, 40, 118, 15)

        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_CodObs", 0, 6, 161, 32, 23, "", "999", 0, 3)
        loc_oCnt.txt_4c_CodObs.Margin = 0

        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dobs", "", 6, 196, 159, 23, "", "", 40)
        loc_oCnt.txt_4c_Dobs.ReadOnly = .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposSelTpGOp - campos do container cnt_4c_SelTpGOp (filtro
    *   simples de Tipo de Geracao de OP, usado pelos tipos de relatorio que
    *   nao tem criterio proprio).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposSelTpGOp()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_SelTpGOp

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 8, 27, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 5, 93, 82, 23, "K")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposEnvelope - campos do container cnt_4c_Envelope (filtro
    *   "Por \<Envelope"). Os pares label/grade "Movimentacao" (GrdTipo) e
    *   "OP" (GrdNop) ja foram criados na Fase 4.
    *
    *   Get_Envelope e NUMERICO (Value = 0, InputMask = "999999") e casa com
    *   this_nEnvelope do BO. getJob/getDjob sao de classe textbox pura, com
    *   Height = 21, Themes = .F. e (no getJob) FontSize = 9 no dump.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposEnvelope()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Envelope

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "OP :", 12, 69, 23, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Envelope", 0, 8, 96, 55, 23, "K", "999999", 0, 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 38, 31, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 34, 96, 82, 23, "K")

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label22", ;
            "Classifica" + CHR(231) + CHR(227) + "o :", 64, 22, 70, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Class", "", 60, 96, 31, 23, "K", "", 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__tipo", "Impress" + CHR(227) + "o :", 93, 33, 59, 15)

        *-- TipoOp (5 opcoes de formato de impressao do envelope)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_TipoOp", 87, 96, 133, 103, 5, 1, 1)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label25", "Job :", 10, 261, 26, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Job",  "", 7, 295,  80, 21, "K", "", 10, 0, 1, 9)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Djob", "", 7, 377, 304, 21, "K", "", 40)
        loc_oCnt.txt_4c_Job.Themes  = .F.
        loc_oCnt.txt_4c_Djob.Themes = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPedido - campos do container cnt_4c_Pedido (filtro
    *   "Por \<Pedido"). O par label/grade "Movimentacao" ja foi criado na
    *   Fase 4.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPedido()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Pedido

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Pedido :", 8, 42, 41, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", "", 5,  87, 154, 23, "K", "", 20, 3)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Numero", 0, 5, 247,  55, 23, "K", "999999", 0, 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Documento :", 33, 20, 63, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Documento", "", 29, 87, 52, 23, "", "", 6, 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Imagem :", 57, 36, 47, 15)
        THIS.AdicionarOpcaoSimNao(loc_oCnt, "obj_4c_Opt_Foto", 55, 79, 100, 23)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 82, 22, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 79, 86, 82, 23, "K")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposGrdGrupo - campos do container cnt_4c_GrdGrupo (filtro
    *   "Por \<Funcionario"). O par label/grade "Movimentacao" ja foi criado
    *   na Fase 4.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposGrdGrupo()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_GrdGrupo

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Grupo", "Fase :", 7, 47, 32, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 4, 82, 82, 23, "K", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 33, 18, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 30, 82, 82, 23, "K")

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Conta", "Funcion" + CHR(225) + "rio:", 59, 18, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 56,  82,  82, 23, "K", "", 10)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 56, 167, 282, 23, "K", "", 50)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Quebra :", 83, 34, 45, 15)

        *-- Opt_quebra (4 opcoes de quebra do relatorio por funcionario)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_quebra", 80, 77, 105, 83, 4, 1, 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposFSintetico - campos do container cnt_4c_FSintetico
    *   (filtro "\<Fase Sintetico"). Os pares label/grade "Movimentacao"
    *   (GrdTipo) e "OP" (GrdNop) ja foram criados na Fase 4.
    *
    *   Say_Conta e a barra "/" entre Grupo e Conta e tem FontSize = 14 no
    *   dump - unico label deste form fora do Tahoma 8.
    *   lbl_periodo_a e o separador de intervalo de datas: CHR(224) = a-grave
    *   (regra #4 - acento nunca literal em .PRG).
    *   Say5 ("Ordem:") e o unico label OPACO do container (BackStyle = 1 com
    *   BackColor branco no dump), por isso e criado inline e nao pelo helper.
    *   Say4 ("Produto :") rotula o opt_tppro (tipo de produto) - o legado nao
    *   tem TextBox de produto neste container, so o grupo de opcoes.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposFSintetico()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_FSintetico

        *-- Grupo / Conta do cliente
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Grupo/Conta :", 12, 20, 71, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo",  "", 8,  95,  82, 23, "K", "", 10)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Conta", "/", 7, 179, 9, 23, 14)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 8, 190,  82, 23, "K", "", 10)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 8, 274, 309, 23, "K", "", 50)

        *-- Pedido + numero
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Pedido :", 37, 50, 41, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", "", 34,  95, 154, 23, "K", "", 20, 3)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Numero", 0, 34, 254,  55, 23, "K", "999999", 0, 3)

        *-- Vencimento do pedido (intervalo de datas - classe fweditdata)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", "Venc. Ped. :", 38, 342, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_inicial", {}, 34, 406, 82, 23, "K", "", 10, 3)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 38, 493, 8, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_final",   {}, 34, 503, 80, 23, "K", "", 10, 3)

        *-- Classificacao
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label22", ;
            "Classifica" + CHR(231) + CHR(227) + "o :", 63, 21, 70, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Class", "", 60, 95, 31, 23, "K", "", 3)

        *-- Tipo de OP
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 89, 30, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 86, 95, 82, 23, "K")

        *-- opt_tppro (3 opcoes de tipo de produto; Value = 3 "Geral" no dump)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Produto :", 117, 44, 47, 15)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_tppro", 112, 95, 131, 61, 3, 3, 1)
        WITH loc_oCnt.obj_4c_Opt_tppro
            .BorderStyle = 1
            WITH .Buttons(1)
                .Caption = "C/ Crava" + CHR(231) + CHR(227) + "o em Cera"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 5
                .Left    = 5
                .Width   = 121
                .Height  = 15
            ENDWITH
            WITH .Buttons(2)
                .Caption = "Outros"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 22
                .Left    = 5
            ENDWITH
            WITH .Buttons(3)
                .Caption = "Geral"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 39
                .Left    = 5
                .Width   = 61
                .Height  = 17
                .WordWrap        = .T.
            ENDWITH
        ENDWITH

        *-- Opt_Ordem (2 opcoes de ordenacao) + label OPACO "Ordem:"
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Ordem", 176, 95, 156, 42, 2, 1, 1)
        WITH loc_oCnt.obj_4c_Opt_Ordem
            WITH .Buttons(1)
                .Caption = "Fase"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 5
                .Left    = 6
                .Width   = 41
                .Height  = 15
            ENDWITH
            WITH .Buttons(2)
                *-- Legenda transcrita LITERALMENTE do dump, inclusive o erro
                *   de grafia do legado ("Desci" em vez de "Descri")
                .Caption = "Desci" + CHR(231) + CHR(227) + "o Fase"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 23
                .Left    = 6
                .Width   = 86
                .Height  = 15
            ENDWITH
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oCnt.lbl_4c_Label5
            .Caption   = "Ordem:"
            .Top       = 177
            .Left      = 53
            .Width     = 38
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 1
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposResumo - campos do container cnt_4c_Resumo (filtro
    *   "\<Resumo"). O par label/grade "Movimentacao" ja foi criado na Fase 4.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposResumo()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Resumo

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 21, 38, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 18, 102, 82, 23, "K")

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase :", 46, 67, 32, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 43, 102, 82, 23, "K", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Componente :", 72, 29, 70, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Produto",  "", 68, 102, 108, 23, "K", "", 14)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dproduto", "", 68, 212, 265, 23, "K", "", 40)

        *-- Chk_QuebraOp (CheckBox logico: Value = .F. no dump)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_QuebraOp", ;
            "Quebrar por OP", 97, 102, 94, 15, 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPeriodo - campos do container cnt_4c__Periodo (periodo
    *   de encerramento). Este container NAO entra no Do Case do Get_Tipo: o
    *   Init legado alterna o Visible dele conforme ThisForm.Flag, que aqui e
    *   this_lEncerrada (ver ConfigurarFiltros).
    *
    *   Get_DtI / Get_DtF sao classe fweditdata (Value = {}, Height = 23,
    *   Alignment = 3) e, diferente dos demais TextBox do form, o SCX NAO
    *   declara SpecialEffect neles - por isso a chamada passa 0 (3D), que e o
    *   default herdado, em vez do 1 usado no resto.
    *   lbl_periodo_a e o separador de intervalo: CHR(224) = a-grave.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPeriodo()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c__Periodo

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", ;
            "Per" + CHR(237) + "odo de Encerramento", 3, 11, 145, 15, 8, .T.)

        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DtI", {}, 19,  8, 80, 23, "K", "", 10, 3, 0)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 22, 90, 8, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DtF", {}, 19, 99, 80, 23, "K", "", 10, 3, 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposConta - FASE 6/8: campos do container cnt_4c_Conta
    *   (filtro "Por \<Conta"). O par label/grade "Movimentacao" ja foi criado
    *   na Fase 4 (CriarGradeMovimentacao).
    *
    *   mapeamento.json gera o MESMO nome "lbl_4c_Label2"/"lbl_4c_Label3" para
    *   dois controles diferentes do dump (Say2/Label2 e Say3/Label3 - regra
    *   feedback_gerador_mapeamento_tipo_unknown_colide_target): os separadores
    *   "a" (CHR(224)) entre os pares de data ficam "lbl_4c_Lbl_periodo_a1" e
    *   "lbl_4c_Lbl_periodo_a2" em vez do nome colidido.
    *
    *   Get_Documento/Get_Envelope sao NUMERICOS no dump so quando o BO declara
    *   a property como tal - aqui Documento e Envelope sao this_cDocumentoConta
    *   (character, MaxLength 6) e this_nEnvelopeConta (numerico, InputMask
    *   "999999"), exatamente como o SCX declara.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposConta()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Conta

        *-- Vencimento do Pedido (intervalo de datas)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_Ped", "Vencto Pedido :", 8, 22, 77, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Datai", {}, 4, 104, 80, 23, "K", "", 10, 3)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a1", CHR(224), 7, 190, 8, 17)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dataf", {}, 4, 203, 80, 23, "K", "", 10, 3)

        *-- Vencimento da OP (intervalo de datas)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__vop", "Vencto OP :", 33, 40, 59, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpI", {}, 29, 104, 80, 23, "K", "", 10, 3)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a2", CHR(224), 32, 190, 8, 17)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpf", {}, 29, 203, 80, 23, "K", "", 10, 3)

        *-- Documento / OP (Envelope) - linha superior direita
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Documento :", 8, 328, 63, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Documento", "", 4, 396, 55, 23, "", "", 6, 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "OP :", 33, 368, 23, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Envelope", 0, 29, 396, 55, 23, "K", "999999", 0, 3)

        *-- Grupo / Tipo de OP
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Grupo :", 57, 61, 38, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 54, 104, 80, 23, "", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label7", "Tipo de OP :", 57, 330, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 54, 396, 80, 23, "K")

        *-- Conta
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Conta :", 83, 61, 38, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 79, 104,  80, 23, "", "", 10)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 79, 186, 290, 23, "", "", 50)

        *-- Cliente (IClis/RClis - SigCdCli.iclis char(10) / rclis char(50))
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label10", "Cliente :", 108, 57, 42, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_IClis", "", 104, 104,  80, 23, "", "", 10)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_RClis", "", 104, 186, 290, 23, "", "", 50)

        *-- Vendedor
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label11", "Vendedor :", 133, 44, 55, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Vends",  "", 129, 104,  80, 23)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DVends", "", 129, 186, 290, 23)

        *-- Produto
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label8", "Produto :", 158, 52, 47, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Produto",  "", 154, 104, 108, 23, "", "", 14)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dproduto", "", 154, 214, 262, 23, "", "", 40)

        *-- Unidade (filtra componentes) - SigCdUni.cunis char(3) / dunis char(20)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label9", "Unidade :", 184, 51, 48, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Cuni", "", 180, 104,  31, 23, "", "", 3)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Duni", "", 180, 137, 175, 23, "", "", 20)

        *-- Ordem (4 opcoes - geometria transcrita do dump, nao uniforme)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label5", "Ordem:", 207, 61, 38, 15)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Ordem", 206, 104, 208, 82, 4, 1, 1)
        WITH loc_oCnt.obj_4c_Opt_Ordem
            WITH .Buttons(1)
                .Caption = "Fase + Op"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 5
                .Left    = 6
                .Width   = 69
                .Height  = 15
            ENDWITH
            WITH .Buttons(2)
                .Caption = "Fase + Prev + Cli + Produto"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 23
                .Left    = 6
                .Width   = 154
                .Height  = 15
            ENDWITH
            WITH .Buttons(3)
                .Caption = "Fase + Prev + Pedido + Op"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 41
                .Left    = 6
                .Width   = 151
                .Height  = 15
                .WordWrap        = .T.
            ENDWITH
            WITH .Buttons(4)
                .Caption = "Fase + Func + Cli + Produto"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 59
                .Left    = 6
                .Width   = 155
                .Height  = 15
                .WordWrap        = .T.
            ENDWITH
        ENDWITH

        *-- Imagem (Sim/Nao, Value=1 "Sim" - igual ao Opt_Foto de Produto/Pedido)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Imagem :", 207, 372, 47, 15)
        THIS.AdicionarOpcaoSimNao(loc_oCnt, "obj_4c_Opt_Foto", 205, 412, 100, 23)

        *-- Componentes (Sim/Nao, mas Value=2 "Nao" por default - nao pode usar
        *   o helper AdicionarOpcaoSimNao, que fixa Value=1)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label6", "Componentes :", 229, 344, 75, 15)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Compo", 225, 412, 100, 23, 2, 2, 0)
        WITH loc_oCnt.obj_4c_Opt_Compo
            .Buttons(1).Caption = "Sim"
            .Buttons(2).Caption = "N" + CHR(227) + "o"
        ENDWITH

        *-- Checkboxes de rodape (peso)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_ChkPesVars", ;
            "Apenas Peso Vari" + CHR(225) + "vel", 295, 103, 121, 15, 0)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_PesoReal", ;
            "Imprime Peso Real", 295, 253, 106, 15, 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposFaseSA - FASE 6/8: campos do container cnt_4c_FaseSA
    *   (filtro "Por Fase Ana\<litico"). O par label/grade "Movimentacao" ja
    *   foi criado na Fase 4.
    *
    *   Mesma colisao de nome do mapeamento.json que o cnt_4c_Conta: Say1
    *   ("OP :") e Label1 (separador "a") colidiam em "lbl_4c_Label1" - o
    *   separador fica "lbl_4c_Lbl_periodo_a1" (e o de VOpI/VOpf,
    *   "lbl_4c_Lbl_periodo_a2", por simetria - esse nao colidia no dump mas
    *   fica consistente com o outro). Get_grupo ("Fase Atual :") e Get_GrupoP
    *   ("Grupo de Produto :") TAMBEM colidiam em "txt_4c_Grupo": o primeiro
    *   vira "txt_4c_FaseAtual" (casa com this_cFaseAtualFaseSA) e o segundo
    *   fica com "txt_4c_Grupo" (casa com this_cGrupoProdutoFaseSA e com o
    *   txt_4c__grupo_desc vizinho).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposFaseSA()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_FaseSA

        *-- OP / Tipo de OP / Pedido (linha superior)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "OP :", 8, 108, 23, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Nop", 0, 4, 135, 55, 23, "K", "999999", 0, 3)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label5", "Tipo de OP :", 8, 200, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 4, 273, 80, 23, "K")

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label7", "Pedido :", 8, 371, 41, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", 0, 4, 415, 55, 23, "K", "999999", 0, 3)

        *-- Vencimento do Pedido (intervalo de datas)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "Vencimento Pedido :", 34, 32, 99, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Datai", {}, 30, 135, 80, 23, "K", "", 10, 3)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a1", CHR(224), 33, 220, 8, 17)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dataf", {}, 30, 233, 80, 23, "K", "", 10, 3)

        *-- Vencimento da OP (intervalo de datas)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__vop", "Vencimento da OP :", 60, 35, 96, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpI", {}, 56, 135, 80, 23, "K", "", 10, 3)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a2", CHR(224), 59, 220, 8, 17)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpf", {}, 56, 233, 80, 23, "K", "", 10, 3)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_vencOp", "Imprimir Vencimento", 60, 317, 114, 15, 0)

        *-- Fase Atual / Fase Seguinte
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase Atual :", 85, 71, 60, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_FaseAtual", "", 82, 135, 80, 23, "", "", 10)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Fase Seguinte :", 85, 244, 77, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Fase", "", 82, 324, 80, 23, "", "", 10)

        *-- Funcionario
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label9", "Funcion" + CHR(225) + "rio:", 111, 70, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_CFuncs", "", 108, 135,  80, 23)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DFuncs", "", 108, 218, 290, 23)

        *-- Cliente (conta)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label8", "Cliente :", 138, 89, 42, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 134, 135,  80, 23)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 134, 218, 290, 23)

        *-- Ref. Fornecedor + Tipo (Similaridade/Identica)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_ref_fornecedor", "Ref. Fornecedor :", 165, 43, 88, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ref_fornecedor", "", 160, 135, 138, 23, "K!", "", 20, 0, 1, 9)

        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_TpReffs", 161, 274, 185, 23, 2, 1, 0)
        WITH loc_oCnt.obj_4c_Opt_TpReffs
            WITH .Buttons(1)
                .Caption = "Similariedade"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 3
                .Left    = 5
                .Width   = 80
                .Height  = 15
            ENDWITH
            WITH .Buttons(2)
                .Caption = "Id" + CHR(234) + "ntica"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 3
                .Left    = 109
                .Width   = 57
                .Height  = 15
            ENDWITH
        ENDWITH

        *-- Grupo de Produto + Subgrupo
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_grupo", "Grupo de Produto :", 189, 37, 94, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 186, 135, 31, 23, "K!", "", 3, 0, 1, 9)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__grupo_desc", "", 186, 169, 174, 23, "K!", "", 20)

        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label6", "Subgrupo :", 214, 76, 55, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_CSgrus", "", 211, 135,  52, 23, "K!", "", 6, 0, 1, 9)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DSgrus", "", 211, 189, 154, 23, "K!", "", 20)

        *-- Imprime Foto (CheckBox numerico - this_nFotoFaseSA)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Opt_Foto", "Imprime Foto", 219, 377, 81, 15, 0)

        *-- Checkboxes de rodape (coluna direita)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_descricao", ;
            "Imprime Descri" + CHR(231) + CHR(227) + "o do Produto", 236, 377, 161, 15, 0)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Tipo_material", "Quebra por Tipo", 253, 377, 96, 15, 0)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Resumo", ;
            "Resumo de Composi" + CHR(231) + CHR(227) + "o", 270, 377, 131, 15, 0)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_ChkResFuncs", "Resumo por Funcion" + CHR(225) + "rios", 287, 377, 138, 15, 0)
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_Fase", ;
            "Analisar Sequ" + CHR(234) + "ncia Produtiva", 304, 377, 157, 15, 0)

        *-- Ordem (5 opcoes - geometria transcrita do dump, nao uniforme)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Ordem:", 237, 93, 38, 15)
        THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Ordem", 237, 135, 208, 82, 5, 1, 1)
        WITH loc_oCnt.obj_4c_Opt_Ordem
            WITH .Buttons(1)
                .Caption = "Fase + Op"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 3
                .Left    = 6
                .Width   = 69
                .Height  = 15
            ENDWITH
            WITH .Buttons(2)
                .Caption = "Fase + Prev + Cli + Produto"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 18
                .Left    = 6
                .Width   = 154
                .Height  = 15
            ENDWITH
            WITH .Buttons(3)
                .Caption = "Fase + Prev + Pedido + Op"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 33
                .Left    = 6
                .Width   = 151
                .Height  = 15
                .WordWrap        = .T.
            ENDWITH
            WITH .Buttons(4)
                .Caption = "Fase + Func + Cli + Produto"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 48
                .Left    = 6
                .Width   = 155
                .Height  = 15
                .WordWrap        = .T.
            ENDWITH
            WITH .Buttons(5)
                .Caption = "Op + Fase"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .Top     = 64
                .Left    = 6
                .Width   = 69
                .Height  = 15
            ENDWITH
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPrevisao - FASE 6/8: campos do container cnt_4c_Previsao
    *   (filtro "Por Previ\<sao"). O par label/grade "Movimentacao" ja foi
    *   criado na Fase 4.
    *
    *   Get_Empresa/Get_Dempresa declaram Height=21 no dump (override
    *   explicito da classe fwget, que por padrao e 23 - regra #54) - os
    *   demais campos deste container NAO declaram Height, entao usam o
    *   default 23 do helper (GetEstado, por exemplo).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPrevisao()
        LOCAL loc_oCnt
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Previsao

        *-- Empresa
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label6", "Empresa :", 12, 33, 47, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Empresa", "", 9, 86, 33, 21)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dempresa", "", 9, 121, 351, 21)

        *-- Periodo (intervalo de datas)
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", "Per" + CHR(237) + "odo :", 37, 38, 45, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_inicial", {}, 33, 86, 82, 23, "K")
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 37, 173, 8, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_final", {}, 33, 183, 80, 23, "K")

        *-- Fase
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase :", 63, 51, 32, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 59, 86, 82, 23, "", "", 10)

        *-- Tipo de OP
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 89, 22, 61, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 85, 86, 82, 23, "K")

        *-- UF / Estado
        THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__end9", "UF :", 113, 61, 22, 15)
        THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Estado", "", 109, 86, 24, 23, "K!")

        *-- Imprime Descricao do Produto
        THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_descricao", ;
            "Imprime Descri" + CHR(231) + CHR(227) + "o do Produto", 136, 86, 161, 15, 0)
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarCheckBoxFiltro - helper: cria CheckBox de filtro dentro de um
    *   container. Value SEMPRE numerico (0/1): CheckBox nasce com .Value
    *   numerico e misturar com logico dispara "Operator/operand type
    *   mismatch". AutoSize = .F. explicito porque AutoSize e no-op em
    *   CheckBox criado por AddObject - Width/Height vem do SCX.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarCheckBoxFiltro(par_oCnt, par_cNome, par_cCaption, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight, par_nValor)
        par_oCnt.AddObject(par_cNome, "CheckBox")
        WITH EVALUATE("par_oCnt." + par_cNome)
            .Caption   = par_cCaption
            .Top       = par_nTop
            .Left      = par_nLeft
            .Width     = par_nWidth
            .Height    = par_nHeight
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .AutoSize  = .F.
            .Value     = IIF(VARTYPE(par_nValor) = "N", par_nValor, 0)
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarGrupoOpcoesFiltro - helper: cria OptionGroup de filtro com
    *   par_nBotoes opcoes, Value inicial par_nValor e SpecialEffect
    *   par_nSpecialEffect (1 = plano, 0 = 3D), todos transcritos do dump.
    *
    *   OptionGroup NAO tem ForeColor (regra #33) - a cor vai nos Buttons(N),
    *   que e exatamente onde o SCX legado a declara (90,90,90). O Caption de
    *   cada botao e aplicado pelo chamador quando o dump o declara; nos
    *   grupos em que o legado nao declara Caption nenhum (Opt_Geral,
    *   Opt_quebra, TipoOp) o Value e usado como flag numerico e nao ha
    *   legenda a transcrever.
    *
    *   O grupo e alcancado por variavel LOCAL (e nao por WITH sobre o
    *   EVALUATE) porque o bloco tem um WITH .Buttons(N) aninhado dentro.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarGrupoOpcoesFiltro(par_oCnt, par_cNome, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight, ;
            par_nBotoes, par_nValor, par_nSpecialEffect)
        LOCAL loc_nI, loc_oGrupo

        par_oCnt.AddObject(par_cNome, "OptionGroup")
        loc_oGrupo = EVALUATE("par_oCnt." + par_cNome)

        WITH loc_oGrupo
            .ButtonCount   = par_nBotoes
            .Top           = par_nTop
            .Left          = par_nLeft
            .Width         = par_nWidth
            .Height        = par_nHeight
            .BackStyle     = 0
            .SpecialEffect = par_nSpecialEffect
            .Value         = par_nValor
            FOR loc_nI = 1 TO par_nBotoes
                WITH .Buttons(loc_nI)
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .BackStyle = 0
                    .ForeColor = RGB(90, 90, 90)
                ENDWITH
            ENDFOR
            .Visible = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarOpcaoSimNao - helper: cria o Opt_Foto (OptionGroup de 2 opcoes
    *   "Imagem : Sim/Nao") que o legado repete em Produto e Pedido, sempre
    *   com Value = 1 e SpecialEffect = 0.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarOpcaoSimNao(par_oCnt, par_cNome, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight)
        LOCAL loc_oGrupo

        THIS.AdicionarGrupoOpcoesFiltro(par_oCnt, par_cNome, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight, 2, 1, 0)

        loc_oGrupo = EVALUATE("par_oCnt." + par_cNome)
        loc_oGrupo.Buttons(1).Caption = "Sim"
        loc_oGrupo.Buttons(2).Caption = "N" + CHR(227) + "o"
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarLabelFiltro - helper: cria Label de dados dentro de um
    *   container de filtro (Say do legado). A classe say do Framework e
    *   AutoSize = .T. / Alignment = 0, e AutoSize e no-op em Label criado por
    *   AddObject - por isso .AutoSize = .F. explicito com a Width/Height
    *   transcrita do SCX (regra #23 do CLAUDE.md). ForeColor canonico
    *   RGB(90,90,90): a classe say nao declara ForeColor no dump destes
    *   containers, e a Page tem Picture clara - branco ficaria invisivel
    *   (regra #12).
    *
    *   par_nFontSize / par_lBold sao OPCIONAIS: omitidos valem Tahoma 8
    *   regular, que e o que a classe say declara. Sao passados apenas onde o
    *   dump sobrescreve (FSintetico.Say_Conta tem FontSize = 14;
    *   Cnt_Periodo.lbl_periodo tem FontBold = .T.).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarLabelFiltro(par_oCnt, par_cNome, par_cCaption, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight, ;
            par_nFontSize, par_lBold)
        LOCAL loc_nFontSize, loc_lBold

        *-- VFP9 nao faz short-circuit em AND/OR: com o parametro OMITIDO o
        *   VARTYPE e "L" e a comparacao "par_nFontSize > 0" seria avaliada
        *   de qualquer jeito, estourando type mismatch. Dai os IF aninhados.
        loc_nFontSize = 8
        IF VARTYPE(par_nFontSize) = "N"
            IF par_nFontSize > 0
                loc_nFontSize = par_nFontSize
            ENDIF
        ENDIF

        loc_lBold = .F.
        IF VARTYPE(par_lBold) = "L"
            loc_lBold = par_lBold
        ENDIF

        par_oCnt.AddObject(par_cNome, "Label")
        WITH EVALUATE("par_oCnt." + par_cNome)
            .Caption   = par_cCaption
            .Top       = par_nTop
            .Left      = par_nLeft
            .Width     = par_nWidth
            .Height    = par_nHeight
            .FontName  = "Tahoma"
            .FontSize  = loc_nFontSize
            .FontBold  = loc_lBold
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarTextBoxFiltro - helper: cria TextBox de filtro (classes fwget /
    *   fweditdata / textbox do legado, todas com Height = 23 - regra #54).
    *   Value inicial conforme o tipo (par_uValorInicial: "" para char, 0 para
    *   numerico, {} para data). Os eventos Valid/KeyPress/lookup entram na
    *   Fase 6/8.
    *
    *   Parametros OPCIONAIS, transcritos do dump quando o SCX os declara
    *   (regra #49): InputMask muda o valor DIGITADO E GRAVADO, Format com "!"
    *   forca maiuscula, MaxLength vem da largura da COLUNA no schema e nunca
    *   da Width em pixels (regra #19), Alignment 0/3 vem do SCX (o default do
    *   TextBox e 3, nao 0) e FontSize 9 aparece nos controles de classe
    *   textbox pura. Override VAZIO do Form Designer (Format = "" /
    *   InputMask = "") NAO e transcrito - dai a guarda !EMPTY() antes de
    *   atribuir.
    *
    *   par_nSpecialEffect omitido vale 1 (borda plana), que e o valor que o
    *   dump declara em TODOS os TextBox destes containers menos os dois
    *   campos de data do Cnt_Periodo, onde o SCX nao declara nada e por isso
    *   a chamada passa 0 explicitamente.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarTextBoxFiltro(par_oCnt, par_cNome, par_uValorInicial, ;
            par_nTop, par_nLeft, par_nWidth, par_nHeight, ;
            par_cFormat, par_cInputMask, par_nMaxLength, par_nAlignment, ;
            par_nSpecialEffect, par_nFontSize)
        LOCAL loc_nSpecialEffect, loc_nFontSize

        *-- VFP9 nao faz short-circuit em AND/OR: com o parametro OMITIDO o
        *   VARTYPE e "L" e a comparacao "par_nFontSize > 0" seria avaliada de
        *   qualquer jeito, estourando type mismatch. Dai os IF aninhados.
        loc_nSpecialEffect = 1
        IF VARTYPE(par_nSpecialEffect) = "N"
            loc_nSpecialEffect = par_nSpecialEffect
        ENDIF

        loc_nFontSize = 8
        IF VARTYPE(par_nFontSize) = "N"
            IF par_nFontSize > 0
                loc_nFontSize = par_nFontSize
            ENDIF
        ENDIF

        par_oCnt.AddObject(par_cNome, "TextBox")
        WITH EVALUATE("par_oCnt." + par_cNome)
            .Value         = par_uValorInicial
            .Top           = par_nTop
            .Left          = par_nLeft
            .Width         = par_nWidth
            .Height        = par_nHeight
            .FontName      = "Tahoma"
            .FontSize      = loc_nFontSize
            .SpecialEffect = loc_nSpecialEffect
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)

            IF VARTYPE(par_cFormat) = "C"
                IF !EMPTY(par_cFormat)
                    .Format = par_cFormat
                ENDIF
            ENDIF
            IF VARTYPE(par_cInputMask) = "C"
                IF !EMPTY(par_cInputMask)
                    .InputMask = par_cInputMask
                ENDIF
            ENDIF
            IF VARTYPE(par_nMaxLength) = "N"
                IF par_nMaxLength > 0
                    .MaxLength = par_nMaxLength
                ENDIF
            ENDIF
            IF VARTYPE(par_nAlignment) = "N"
                .Alignment = par_nAlignment
            ENDIF

            .Visible = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - monta as GRADES DE SELECAO da pagina de filtros
    *   e os botoes de acao associados a cada uma.
    *
    *   Em form REPORT a "pagina de lista" nao e uma lista de registros CRUD:
    *   sao as grades que o usuario MARCA para restringir o relatorio. No
    *   SIGREPPD legado existem tres:
    *
    *     1. "Movimentacao" (GrdTipo, ligada a CsOperacao) - repetida em 10 dos
    *        containers de filtro (Produto/Geral/Envelope/Pedido/GrdGrupo/
    *        FSintetico/Resumo/Conta/faseSA/Previsao), sempre com os botoes
    *        SelTudo ("Seleciona Tudo") e apaga ("Apaga Tudo") ao lado.
    *     2. "OP" (GrdNop, ligada a CsOpPend) - nos containers Envelope e
    *        FSintetico, com os botoes Command2/Command1 ao lado.
    *     3. "Componentes do Produto" (grd_composicao, ligada a CsMatPrima) -
    *        so no container Produto; e uma grade EDITAVEL (o usuario digita os
    *        componentes), por isso o cursor e local e nasce com APPEND BLANK.
    *
    *   Geometria, fontes, cores, larguras de coluna, icones e ToolTipText sao
    *   transcritos do dump legado (SIGREPPD_form_codigo_fonte.txt). Os Tops e
    *   Lefts sao RELATIVOS AO CONTAINER (os containers ja receberam a
    *   compensacao -85 do PageFrame em ConfigurarFiltros), portanto NAO levam
    *   subtracao nenhuma aqui.
    *
    *   RecordSource/ControlSource/Column.Width NAO sao definidos aqui: os
    *   cursores so existem depois de CarregarLista(), e atribuir
    *   Column.ControlSource com o alias ainda inexistente derruba o Init.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        *-- Grades "Movimentacao" (GrdTipo do legado) - 10 containers.
        *   Parametros: container, label(Top/Left/Width/Height),
        *               grade(Top/Left/Width/Height),
        *               SelTudo(Top/Left), apaga(Top/Left),
        *               FontSize dos botoes, PicturePosition declarado no dump
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Produto,     33, 374, 108, 17,  48, 374, 265, 158,  88, 645, 127, 645, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Geral,        7, 242, 108, 17,  22, 242, 268, 158,  62, 519, 101, 519, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Envelope,    29, 262,  86, 15,  45, 262, 268, 146,  76, 539, 115, 539, 7, .T.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Pedido,       7, 318, 108, 17,  23, 318, 268, 158,  62, 591, 101, 591, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_GrdGrupo,     9, 464, 108, 17,  25, 464, 268, 158,  73, 737, 112, 737, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_FSintetico,  72, 262, 108, 17,  88, 262, 268, 138, 112, 539, 151, 539, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Resumo,       2, 505, 108, 17,  18, 505, 268, 158,  60, 781,  98, 781, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Conta,        6, 533, 108, 17,  22, 533, 268, 284, 122, 805, 162, 805, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_FaseSA,       9, 649,  86, 15,  26, 649, 268, 294, 129, 924, 168, 924, 8, .F.)
        THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Previsao,     6, 507, 108, 17,  22, 506, 268, 158,  60, 785, 100, 785, 8, .F.)

        *-- Grades "OP" (GrdNop do legado) - Envelope e FSintetico
        THIS.CriarGradeOpPendente(loc_oPg.cnt_4c_Envelope,      28, 600,  17, 15,  44, 600, 111, 146,  76, 720, 115, 720, 7)
        THIS.CriarGradeOpPendente(loc_oPg.cnt_4c_FSintetico,    46, 600,  17, 15,  64, 600, 111, 162, 112, 720, 151, 720, 8)

        *-- Grade "Componentes do Produto" (grd_composicao do legado) - Produto
        THIS.CriarGradeComposicao(loc_oPg.cnt_4c_Produto)
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarGradeMovimentacao - cria o par label + grade "Movimentacao" (GrdTipo)
    *   e os dois botoes de marcacao dentro do container recebido.
    *
    *   Dump legado (identico nos 10 containers):
    *     ColumnCount=3, HeaderHeight=0, RowHeight=18, GridLines=3,
    *     ScrollBars=2, AllowRowSizing=.F., DeleteMark=.F., RecordMark=.F.,
    *     TabStop=.F., GridLineColor=238,238,238, FontName="Tahoma"
    *     Column1 = Marca (Check1, Sparse=.F., Width=15, Alignment=0)
    *     Column2 = Dopes  (Width=180, ReadOnly=.T., Movable/Resizable=.F.)
    *     Column3 = Abrevs (Width=40,  ReadOnly=.T., Movable/Resizable=.F.)
    *
    *   O legado nomeia a 2a coluna "Column3" e a 3a "Column2" (o PILAR 3 e a
    *   regra de Column.Name proibem renomear Column no migrado), por isso a
    *   ligacao segue a POSICAO FISICA: e a coluna de 180px que recebe Dopes e
    *   a de 40px que recebe Abrevs - exatamente o que o Init legado faz ao
    *   alcancar essas colunas pelos nomes trocados.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarGradeMovimentacao(par_oCnt, ;
            par_nLblTop, par_nLblLeft, par_nLblWidth, par_nLblHeight, ;
            par_nGrdTop, par_nGrdLeft, par_nGrdWidth, par_nGrdHeight, ;
            par_nSelTop, par_nSelLeft, par_nApgTop, par_nApgLeft, ;
            par_nFontBtn, par_lPicPos)

        LOCAL loc_oGrd

        *-- Label "Movimentacao" (Label1/Label2 do dump, Tahoma 8 bold).
        *   AutoSize = .F. explicito: AutoSize eh no-op em Label criado por
        *   AddObject, e Width/Height vem transcritos do SCX.
        par_oCnt.AddObject("lbl_4c_Movimentacao", "Label")
        WITH par_oCnt.lbl_4c_Movimentacao
            .Caption       = "Movimenta" + CHR(231) + CHR(227) + "o"
            .Top           = par_nLblTop
            .Left          = par_nLblLeft
            .Width         = par_nLblWidth
            .Height        = par_nLblHeight
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .T.
            .FontUnderline = .F.
            .AutoSize      = .F.
            .BackStyle     = 0
            .ForeColor     = RGB(90, 90, 90)
            .Visible       = .T.
        ENDWITH

        *-- Grade de operacoes de producao
        par_oCnt.AddObject("grd_4c_Movimentacao", "Grid")
        loc_oGrd = par_oCnt.grd_4c_Movimentacao

        *-- ColumnCount ANTES de qualquer acesso a ColumnN
        loc_oGrd.ColumnCount = 3

        WITH loc_oGrd
            .Top            = par_nGrdTop
            .Left           = par_nGrdLeft
            .Width          = par_nGrdWidth
            .Height         = par_nGrdHeight
            .FontName       = "Tahoma"
            .FontSize       = 8
            .AllowRowSizing = .F.
            .DeleteMark     = .F.
            .RecordMark     = .F.
            .GridLines      = 3
            .HeaderHeight   = 0
            .RowHeight      = 18
            .ScrollBars     = 2
            .TabStop        = .F.
            .Panel          = 1
            .GridLineColor  = RGB(238, 238, 238)
            *-- Grid.ReadOnly propaga para as colunas: definir ANTES delas
            .ReadOnly       = .F.
            .Visible        = .T.
        ENDWITH

        *-- Column1 = Marca: CheckBox exige AddObject + CurrentControl +
        *   Sparse = .F. (sem CurrentControl a coluna segue desenhando o Text1;
        *   sem Sparse o controle so aparece na linha corrente)
        loc_oGrd.Column1.AddObject("chk_4c_Marca", "CheckBox")
        WITH loc_oGrd.Column1.chk_4c_Marca
            .Caption   = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .Top       = 23
            .Left      = 35
            .Height    = 17
            .Width     = 60
            .AutoSize  = .F.
            .Enabled   = .T.
            .Visible   = .T.
        ENDWITH
        WITH loc_oGrd.Column1
            .FontName       = "Tahoma"
            .Alignment      = 0
            .Sparse         = .F.
            .CurrentControl = "chk_4c_Marca"
            .Enabled        = .T.
            .ReadOnly       = .F.
        ENDWITH

        *-- Column2 = Dopes (a "Column3" do dump: Width=180, ReadOnly)
        WITH loc_oGrd.Column2
            .FontName    = "Tahoma"
            .ColumnOrder = 2
            .Movable     = .F.
            .Resizable   = .F.
            .Enabled     = .T.
            .ReadOnly    = .T.
        ENDWITH
        WITH loc_oGrd.Column2.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .ReadOnly    = .T.
            .ForeColor   = RGB(0, 0, 0)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Column3 = Abrevs (a "Column2" do dump: Width=40, ReadOnly)
        WITH loc_oGrd.Column3
            .FontName  = "Tahoma"
            .Movable   = .F.
            .Resizable = .F.
            .Enabled   = .T.
            .ReadOnly  = .T.
        ENDWITH
        WITH loc_oGrd.Column3.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .ReadOnly    = .T.
            .ForeColor   = RGB(0, 0, 0)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Botao "Seleciona Tudo" (SelTudo do legado). O ToolTipText difere
        *   entre os containers no proprio dump: Envelope usa "Selecionar
        *   Tudo"/"Desmarca Tudo" (os unicos com FontSize 7), os demais usam
        *   "Seleciona Tudo"/"Apaga Tudo".
        THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_SelTudoMov", par_nSelTop, par_nSelLeft, ;
            par_nFontBtn, par_lPicPos, "geral_sel_pasta_26.jpg", ;
            IIF(par_nFontBtn = 7, "Selecionar Tudo", "Seleciona Tudo"))
        BINDEVENT(par_oCnt.cmd_4c_SelTudoMov, "Click", THIS, "BtnMarcarTudoMovimentacaoClick")

        *-- Botao "Apaga Tudo" (apaga do legado)
        THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_ApagaMov", par_nApgTop, par_nApgLeft, ;
            par_nFontBtn, par_lPicPos, "geral_pasta_26.jpg", ;
            IIF(par_nFontBtn = 7, "Desmarca Tudo", "Apaga Tudo"))
        BINDEVENT(par_oCnt.cmd_4c_ApagaMov, "Click", THIS, "BtnDesmarcarTudoMovimentacaoClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarGradeOpPendente - cria o par label "OP" + grade GrdNop e os dois
    *   botoes de marcacao (Command2 = selecionar, Command1 = desmarcar).
    *
    *   Dump legado (identico em Envelope e FSintetico):
    *     ColumnCount=2, HeaderHeight=0, RowHeight=18, GridLines=3,
    *     ScrollBars=2, AllowRowSizing=.F., DeleteMark/RecordMark=.F.,
    *     TabStop=.F., GridLineColor=238,238,238
    *     Column1 = Marca (Check1, Sparse=.F., Width=15)
    *     Column2 = Nops  (Width=72, ReadOnly=.T.)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarGradeOpPendente(par_oCnt, ;
            par_nLblTop, par_nLblLeft, par_nLblWidth, par_nLblHeight, ;
            par_nGrdTop, par_nGrdLeft, par_nGrdWidth, par_nGrdHeight, ;
            par_nSelTop, par_nSelLeft, par_nApgTop, par_nApgLeft, ;
            par_nFontBtn)

        LOCAL loc_oGrd

        *-- Label "OP" (Label2 do dump)
        par_oCnt.AddObject("lbl_4c_OpPendente", "Label")
        WITH par_oCnt.lbl_4c_OpPendente
            .Caption       = "OP"
            .Top           = par_nLblTop
            .Left          = par_nLblLeft
            .Width         = par_nLblWidth
            .Height        = par_nLblHeight
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .T.
            .FontUnderline = .F.
            .AutoSize      = .F.
            .BackStyle     = 0
            .ForeColor     = RGB(90, 90, 90)
            .Visible       = .T.
        ENDWITH

        par_oCnt.AddObject("grd_4c_OpPendente", "Grid")
        loc_oGrd = par_oCnt.grd_4c_OpPendente

        loc_oGrd.ColumnCount = 2

        WITH loc_oGrd
            .Top            = par_nGrdTop
            .Left           = par_nGrdLeft
            .Width          = par_nGrdWidth
            .Height         = par_nGrdHeight
            .FontName       = "Tahoma"
            .FontSize       = 8
            .AllowRowSizing = .F.
            .DeleteMark     = .F.
            .RecordMark     = .F.
            .GridLines      = 3
            .HeaderHeight   = 0
            .RowHeight      = 18
            .ScrollBars     = 2
            .TabStop        = .F.
            .Panel          = 1
            .GridLineColor  = RGB(238, 238, 238)
            .ReadOnly       = .F.
            .Visible        = .T.
        ENDWITH

        loc_oGrd.Column1.AddObject("chk_4c_Marca", "CheckBox")
        WITH loc_oGrd.Column1.chk_4c_Marca
            .Caption   = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .Top       = 23
            .Left      = 35
            .Height    = 17
            .Width     = 60
            .AutoSize  = .F.
            .Enabled   = .T.
            .Visible   = .T.
        ENDWITH
        WITH loc_oGrd.Column1
            .FontName       = "Tahoma"
            .Alignment      = 0
            .Sparse         = .F.
            .CurrentControl = "chk_4c_Marca"
            .Enabled        = .T.
            .ReadOnly       = .F.
        ENDWITH

        WITH loc_oGrd.Column2
            .FontName    = "Tahoma"
            .ColumnOrder = 2
            .Movable     = .F.
            .Resizable   = .F.
            .Enabled     = .T.
            .ReadOnly    = .T.
        ENDWITH
        WITH loc_oGrd.Column2.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .ReadOnly    = .T.
            .ForeColor   = RGB(0, 0, 0)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Command2 do legado = "Selecionar Tudo" (PicturePosition = 1 no dump)
        THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_SelTudoOp", par_nSelTop, par_nSelLeft, ;
            par_nFontBtn, .T., "geral_sel_pasta_26.jpg", "Selecionar Tudo")
        BINDEVENT(par_oCnt.cmd_4c_SelTudoOp, "Click", THIS, "BtnMarcarTudoOpClick")

        *-- Command1 do legado = "Desmarca Tudo"
        THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_ApagaOp", par_nApgTop, par_nApgLeft, ;
            par_nFontBtn, .T., "geral_pasta_26.jpg", "Desmarca Tudo")
        BINDEVENT(par_oCnt.cmd_4c_ApagaOp, "Click", THIS, "BtnDesmarcarTudoOpClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarBotaoMarcacao - CommandButton icone-only ao lado de uma grade de
    *   selecao (SelTudo/apaga/Command1/Command2 do legado).
    *
    *   Dump legado: 40x40, Caption="", Verdana, TabStop=.F., WordWrap=.T.,
    *   ForeColor=36,84,155, BackColor=255,255,255, Themes=.F.
    *
    *   DESVIO DELIBERADO do dump em duas propriedades: Themes = .T. e
    *   DisabledPicture. CommandButton avulso (fora de CommandGroup) com
    *   .Picture e Themes = .F. nao desenha o icone quando .Enabled = .F.;
    *   como o botao e icone-only (Caption = ""), ele viraria um retangulo
    *   vazio. Padrao canonico do projeto para botao avulso com icone.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarBotaoMarcacao(par_oCnt, par_cNome, par_nTop, par_nLeft, ;
            par_nFontSize, par_lPicPos, par_cIcone, par_cTip)

        LOCAL loc_oBtn

        par_oCnt.AddObject(par_cNome, "CommandButton")
        loc_oBtn = EVALUATE("par_oCnt." + par_cNome)

        WITH loc_oBtn
            .Caption           = ""
            .Top               = par_nTop
            .Left              = par_nLeft
            .Height            = 40
            .Width             = 40
            .FontName          = "Verdana"
            .FontSize          = par_nFontSize
            .FontBold          = .F.
            .FontItalic        = .F.
            .WordWrap          = .T.
            .TabStop           = .F.
            .ToolTipText       = par_cTip
            .ForeColor         = RGB(36, 84, 155)
            .BackColor         = RGB(255, 255, 255)
            .DisabledBackColor = RGB(255, 255, 255)
            .Picture           = gc_4c_CaminhoIcones + par_cIcone
            .DisabledPicture   = gc_4c_CaminhoIcones + par_cIcone
            .Themes            = .T.
            .Visible           = .T.
        ENDWITH

        IF par_lPicPos
            loc_oBtn.PicturePosition = 1
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarGradeComposicao - grade EDITAVEL "Componentes do Produto"
    *   (grd_composicao do legado, container Produto).
    *
    *   Dump legado: ColumnCount=3, Width=392, Height=92, ScrollBars=2,
    *   DeleteMark/RecordMark=.F., AllowHeaderSizing=.T., ForeColor=90,90,90,
    *   GridLineColor=238,238,238 e HEADER VISIVEL (nao tem HeaderHeight=0).
    *
    *   As tres colunas vem com ColumnOrder trocada no SCX (col_mats=2,
    *   col_dcompos=3, Col_Grupo=1), de modo que a ordem EXIBIDA e
    *   Grupo / Item / Descricao. Como nao se renomeia Column no migrado, a
    *   ordem e reproduzida atribuindo a propria ColumnOrder do dump.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarGradeComposicao(par_oCnt)
        LOCAL loc_oGrd

        *-- Label "Componentes do Produto" (lbl_composicao do dump)
        par_oCnt.AddObject("lbl_4c_Composicao", "Label")
        WITH par_oCnt.lbl_4c_Composicao
            .Caption    = "Componentes do Produto"
            .Top        = 209
            .Left       = 375
            .Width      = 145
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .FontBold   = .T.
            .FontItalic = .F.
            .AutoSize   = .F.
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Visible    = .T.
        ENDWITH

        par_oCnt.AddObject("grd_4c_Composicao", "Grid")
        loc_oGrd = par_oCnt.grd_4c_Composicao

        loc_oGrd.ColumnCount = 3

        WITH loc_oGrd
            .Top               = 225
            .Left              = 375
            .Width             = 392
            .Height            = 92
            .FontName          = "Tahoma"
            .FontSize          = 8
            .AllowHeaderSizing = .T.
            .DeleteMark        = .F.
            .RecordMark        = .F.
            .ScrollBars        = 2
            .TabStop           = .F.
            .Panel             = 1
            .ForeColor         = RGB(90, 90, 90)
            .GridLineColor     = RGB(238, 238, 238)
            *-- grade de digitacao: Grid.ReadOnly ANTES das colunas
            .ReadOnly          = .F.
            .Visible           = .T.
        ENDWITH

        *-- Column1 = mats ("Item", col_mats do dump)
        WITH loc_oGrd.Column1
            .FontName  = "Tahoma"
            .Movable   = .F.
            .Resizable = .F.
            .ForeColor = RGB(90, 90, 90)
            .ReadOnly  = .F.
        ENDWITH
        WITH loc_oGrd.Column1.Header1
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 2
            .Caption   = "Item"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oGrd.Column1.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .Format      = "!"
            .MaxLength   = 10
            .ForeColor   = RGB(90, 90, 90)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Column2 = dcompos ("Descricao", col_dcompos do dump)
        WITH loc_oGrd.Column2
            .FontName  = "Tahoma"
            .Movable   = .F.
            .Resizable = .F.
            .ForeColor = RGB(90, 90, 90)
            .ReadOnly  = .F.
        ENDWITH
        WITH loc_oGrd.Column2.Header1
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 2
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oGrd.Column2.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .Format      = "!"
            .MaxLength   = 30
            .ForeColor   = RGB(90, 90, 90)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Column3 = Cgrus ("Grupo", Col_Grupo do dump)
        WITH loc_oGrd.Column3
            .FontName  = "Tahoma"
            .Movable   = .F.
            .Resizable = .F.
            .ForeColor = RGB(90, 90, 90)
            .ReadOnly  = .F.
        ENDWITH
        WITH loc_oGrd.Column3.Header1
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Caption   = "Grupo"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oGrd.Column3.Text1
            .FontName    = "Tahoma"
            .BorderStyle = 0
            .Margin      = 0
            .ForeColor   = RGB(90, 90, 90)
            .BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Ordem EXIBIDA do dump: Col_Grupo(1) / col_mats(2) / col_dcompos(3).
        *   Atribuir nesta sequencia deixa Cgrus na frente, igual ao legado.
        loc_oGrd.Column1.ColumnOrder = 2
        loc_oGrd.Column2.ColumnOrder = 3
        loc_oGrd.Column3.ColumnOrder = 1
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - popula os cursores das grades de selecao e liga cada
    *   grade ao seu cursor. PUBLIC (o harness de teste chama de fora).
    *
    *   Reproduz o que o Init/Load do legado faz:
    *     - CsOperacao (Movimentacao) e montado no Init e ligado as 10 grades;
    *     - CsMatPrima (Componentes) e criado no Load com um APPEND BLANK;
    *     - os tipos de geracao de OP com acesso (TmpTpGop/CrTmpTpGop) sao
    *       carregados no Init para alimentar os lookups de Tipo de OP;
    *     - CsOpPend (grade OP) NAO e montado no Init - o legado zera o
    *       RecordSource dos dois GrdNop e so os liga quando o usuario escolhe
    *       o tipo 7 (OP) ou 9 (Fase Sintetico), dentro do
    *       Get_Tipo.InteractiveChange. Aqui isso fica no funil
    *       CarregarGradeOpPendente(), chamado conforme o tipo corrente.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        LOCAL loc_lSucesso, loc_oErro, loc_oPg, loc_cCurTipo, loc_nTipo

        loc_lSucesso = .F.

        TRY
            IF VARTYPE(THIS.this_oRelatorio) = "O"
                loc_oPg      = THIS.pgf_4c_Paginas.Page1
                loc_cCurTipo = THIS.this_oRelatorio.this_cCursorTipoOp

                *-- Grade "Movimentacao": CsOperacao do legado
                IF THIS.this_oRelatorio.CarregarCursorTipoOp() AND USED(loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao,    loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Geral.grd_4c_Movimentacao,      loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Envelope.grd_4c_Movimentacao,   loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Pedido.grd_4c_Movimentacao,     loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_GrdGrupo.grd_4c_Movimentacao,   loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_FSintetico.grd_4c_Movimentacao, loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Resumo.grd_4c_Movimentacao,     loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Conta.grd_4c_Movimentacao,      loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_FaseSA.grd_4c_Movimentacao,     loc_cCurTipo)
                    THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Previsao.grd_4c_Movimentacao,   loc_cCurTipo)
                    loc_lSucesso = .T.
                ELSE
                    IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                        MsgErro(THIS.this_oRelatorio.this_cMensagemErro, ;
                            "Movimenta" + CHR(231) + CHR(227) + "o")
                    ENDIF
                ENDIF

                *-- Tipos de Geracao de OP a que o usuario tem acesso
                *   (bloco "Checa os acessos de tipo de producao" do Init legado)
                IF !THIS.this_oRelatorio.CarregarTiposGeracaoOp()
                    IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                        MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Tipo de OP")
                    ENDIF
                ENDIF

                *-- Grade "Componentes do Produto": CsMatPrima do Load legado
                THIS.CriarCursorComposicao()
                IF USED("cursor_4c_Composicao")
                    THIS.VincularGradeComposicao(loc_oPg.cnt_4c_Produto.grd_4c_Composicao, ;
                        "cursor_4c_Composicao")
                ENDIF

                *-- Grade "OP": somente nos tipos 7 (OP) e 9 (Fase Sintetico),
                *   como o Get_Tipo.InteractiveChange do legado
                loc_nTipo = loc_oPg.obj_4c_Get_Tipo.Value
                IF INLIST(loc_nTipo, 7, 9)
                    THIS.CarregarGradeOpPendente()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar as grades de sele" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarGradeOpPendente - monta CsOpPend e liga as duas grades "OP".
    *   Funil unico, chamado por CarregarLista() e pela troca de tipo
    *   (Get_Tipo.InteractiveChange, Fase 7) - no legado as duas consultas a
    *   SigCdNec e a ligacao dos GrdNop ficam dentro do Case do tipo 7/9.
    *   PUBLIC: o funil e acionado de fora da classe.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarGradeOpPendente()
        LOCAL loc_lSucesso, loc_oErro, loc_oPg, loc_cCurOp

        loc_lSucesso = .F.

        TRY
            IF VARTYPE(THIS.this_oRelatorio) = "O"
                loc_oPg    = THIS.pgf_4c_Paginas.Page1
                loc_cCurOp = THIS.this_oRelatorio.this_cCursorOpPendente

                IF THIS.this_oRelatorio.CarregarOpsSelecionaveis() AND USED(loc_cCurOp)
                    THIS.VincularGradeOpPendente(loc_oPg.cnt_4c_Envelope.grd_4c_OpPendente,   loc_cCurOp)
                    THIS.VincularGradeOpPendente(loc_oPg.cnt_4c_FSintetico.grd_4c_OpPendente, loc_cCurOp)
                    loc_lSucesso = .T.
                ELSE
                    IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                        MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "OP")
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar a grade de OP:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularGradeMovimentacao - liga uma grade "Movimentacao" ao cursor.
    *   Ordem OBRIGATORIA: RecordSource -> ControlSource -> Width -> Header,
    *   porque atribuir RecordSource recalcula as larguras para o default 90 e
    *   zera os captions dos headers. RecordSource tambem recria os objetos
    *   Column, por isso Sparse/CurrentControl/ReadOnly sao reaplicados.
    *   Column2 (180px) = Dopes e Column3 (40px) = Abrevs - as posicoes fisicas
    *   que o Init legado alcanca pelos nomes trocados.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE VincularGradeMovimentacao(par_oGrade, par_cCursor)
        WITH par_oGrade
            .RecordSource = ""
            .RecordSource = par_cCursor

            .Column1.ControlSource = par_cCursor + ".Marca"
            .Column2.ControlSource = par_cCursor + ".Dopes"
            .Column3.ControlSource = par_cCursor + ".Abrevs"

            *-- Larguras DEPOIS do bind (RecordSource reseta para 90)
            .Column1.Width = 15
            .Column2.Width = 180
            .Column3.Width = 40

            *-- Headers do dump (HeaderHeight = 0 os mantem ocultos, mas o
            *   legado declara estes captions)
            .Column1.Header1.Caption   = ""
            .Column1.Header1.ForeColor = RGB(90, 90, 90)
            .Column2.Header1.Caption   = "Descrs"
            .Column2.Header1.ForeColor = RGB(90, 90, 90)
            .Column3.Header1.ForeColor = RGB(90, 90, 90)

            *-- Grid.ReadOnly propaga: as colunas vem DEPOIS dele
            .ReadOnly = .F.
            IF PEMSTATUS(.Column1, "chk_4c_Marca", 5)
                .Column1.Sparse         = .F.
                .Column1.CurrentControl = "chk_4c_Marca"
            ENDIF
            .Column1.ReadOnly = .F.
            .Column2.ReadOnly = .T.
            .Column3.ReadOnly = .T.
        ENDWITH

        *-- Popular cursor nao repinta a grade: fechar com Go Top + Refresh
        SELECT (par_cCursor)
        GO TOP
        par_oGrade.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularGradeOpPendente - liga uma grade "OP" (GrdNop) ao cursor CsOpPend.
    *   Column2 = Nops (Width = 72 no dump).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE VincularGradeOpPendente(par_oGrade, par_cCursor)
        WITH par_oGrade
            .RecordSource = ""
            .RecordSource = par_cCursor

            .Column1.ControlSource = par_cCursor + ".Marca"
            .Column2.ControlSource = par_cCursor + ".Nops"

            .Column1.Width = 15
            .Column2.Width = 72

            .Column1.Header1.Caption   = ""
            .Column1.Header1.ForeColor = RGB(90, 90, 90)
            .Column2.Header1.Caption   = "Descrs"
            .Column2.Header1.ForeColor = RGB(90, 90, 90)

            .ReadOnly = .F.
            IF PEMSTATUS(.Column1, "chk_4c_Marca", 5)
                .Column1.Sparse         = .F.
                .Column1.CurrentControl = "chk_4c_Marca"
            ENDIF
            .Column1.ReadOnly = .F.
            .Column2.ReadOnly = .T.
        ENDWITH

        SELECT (par_cCursor)
        GO TOP
        par_oGrade.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularGradeComposicao - liga a grade "Componentes do Produto" ao
    *   cursor local de digitacao. Larguras, headers e ColumnOrder do dump
    *   reaplicados DEPOIS do RecordSource.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE VincularGradeComposicao(par_oGrade, par_cCursor)
        WITH par_oGrade
            .RecordSource = ""
            .RecordSource = par_cCursor

            .Column1.ControlSource = par_cCursor + ".mats"
            .Column2.ControlSource = par_cCursor + ".dcompos"
            .Column3.ControlSource = par_cCursor + ".Cgrus"

            .Column1.Width = 80
            .Column2.Width = 256
            .Column3.Width = 33

            .Column1.Header1.Caption   = "Item"
            .Column1.Header1.Alignment = 2
            .Column1.Header1.ForeColor = RGB(90, 90, 90)
            .Column2.Header1.Caption   = "Descri" + CHR(231) + CHR(227) + "o"
            .Column2.Header1.Alignment = 2
            .Column2.Header1.ForeColor = RGB(90, 90, 90)
            .Column3.Header1.Caption   = "Grupo"
            .Column3.Header1.ForeColor = RGB(90, 90, 90)

            .ReadOnly         = .F.
            .Column1.ReadOnly = .F.
            .Column2.ReadOnly = .F.
            .Column3.ReadOnly = .F.

            .Column1.ColumnOrder = 2
            .Column2.ColumnOrder = 3
            .Column3.ColumnOrder = 1
        ENDWITH

        SELECT (par_cCursor)
        GO TOP
        par_oGrade.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarCursorComposicao - cursor local da grade de componentes.
    *   Transcrito do Load legado:
    *     Create Cursor CsMatPrima (mats c(14), dcompos c(40), Cgrus c(3))
    *     Select CsMatPrima / Index On Cgrus + mats Tag mats
    *     Append Blank / Set Order To
    *   O nome e o literal da property this_cCursorComposicao do BO
    *   ("cursor_4c_Composicao") - CREATE CURSOR nao aceita nome por expressao.
    *   TABLEREVERT so e chamado com buffering ligado: sem buffering ele
    *   dispara erro 1586 em vez de ser inocuo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarCursorComposicao()
        IF USED("cursor_4c_Composicao")
            IF CURSORGETPROP("Buffering", "cursor_4c_Composicao") > 1
                TABLEREVERT(.T., "cursor_4c_Composicao")
            ENDIF
            USE IN cursor_4c_Composicao
        ENDIF

        CREATE CURSOR cursor_4c_Composicao (mats c(14), dcompos c(40), Cgrus c(3))
        SELECT cursor_4c_Composicao
        INDEX ON Cgrus + mats TAG mats
        APPEND BLANK
        SET ORDER TO
        GO TOP
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnMarcarTudoMovimentacaoClick - SelTudo.Click do legado:
    *     Select CsOperacao / Replace All Marca With 1 / Go Top / ThisForm.Refresh
    *   Um unico handler atende os 10 botoes porque todos agem no MESMO cursor
    *   e o legado fecha com ThisForm.Refresh (repinta as 10 grades).
    *--------------------------------------------------------------------------
    PROCEDURE BtnMarcarTudoMovimentacaoClick()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorTipoOp, 1)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnDesmarcarTudoMovimentacaoClick - apaga.Click do legado:
    *     Select CsOperacao / Replace All Marca With 0 / Go Top / ThisForm.Refresh
    *--------------------------------------------------------------------------
    PROCEDURE BtnDesmarcarTudoMovimentacaoClick()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorTipoOp, 0)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnMarcarTudoOpClick - Command2.Click do legado:
    *     Select CsOpPend / Replace All Marca With 1 / Go Top / ThisForm.Refresh
    *--------------------------------------------------------------------------
    PROCEDURE BtnMarcarTudoOpClick()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorOpPendente, 1)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnDesmarcarTudoOpClick - Command1.Click do legado:
    *     Select CsOpPend / Replace All Marca With 0 / Go Top / ThisForm.Refresh
    *--------------------------------------------------------------------------
    PROCEDURE BtnDesmarcarTudoOpClick()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorOpPendente, 0)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * MarcarTudoCursor - corpo comum dos quatro botoes de marcacao.
    *   par_nValor = 1 marca tudo, 0 desmarca tudo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE MarcarTudoCursor(par_cCursor, par_nValor)
        LOCAL loc_oErro

        TRY
            IF VARTYPE(par_cCursor) = "C" AND !EMPTY(par_cCursor) AND USED(par_cCursor)
                SELECT (par_cCursor)
                REPLACE ALL Marca WITH par_nValor
                GO TOP
                THIS.Refresh()
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao marcar os registros da grade:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ObjGetTipoInteractiveChange - Do Case do Get_Tipo.InteractiveChange do
    *   legado: alterna qual dos 13 containers de filtro fica visivel,
    *   reposiciona cnt_4c__Observacao logo abaixo do container escolhido e
    *   devolve o foco ao primeiro campo, exatamente como o SCX. PUBLIC
    *   porque BINDEVENT exige metodo publico (regra #3); tambem chamado
    *   diretamente por InicializarForm (apos ConfigurarPaginaLista) para
    *   abrir o form ja com o container "Geral" (Value = 8) visivel, do
    *   mesmo jeito que o legado chama ThisForm.Get_Tipo.InteractiveChange()
    *   no fim do Init.
    *
    *   Os ramos 7 e 9 ("Por OP" / "Por Fase Sintetico") tambem montam a
    *   grade "OP" (CsOpPend do legado) - delegado para o funil
    *   CarregarGradeOpPendente() (Fase 4). O ramo 3 ("Por Produto") reseta
    *   a grade de Componentes (Select CsMatPrima/Zap/Append Blank do
    *   legado) via CriarCursorComposicao() + VincularGradeComposicao().
    *
    *   Say_Grupo/Say_Conta (labels "Fase :"/"Funcion" + CHR(225) + "rio:"
    *   que o container Conta reusa no modo "Por Funcionario", ramo 5) nao
    *   foram criados nas fases anteriores - so Say2/Say3 ("Grupo :"/
    *   "Conta :", migrados como lbl_4c_Label2/lbl_4c_Label3) existem. Os
    *   dois toggles ficam guardados por PEMSTATUS para nao quebrar o Init
    *   enquanto esse par nao for adicionado em ConfigurarCamposConta.
    *--------------------------------------------------------------------------
    PROCEDURE ObjGetTipoInteractiveChange()
        LOCAL loc_oPg, loc_oConta, loc_oObs, loc_nTipo

        loc_oPg    = THIS.pgf_4c_Paginas.Page1
        loc_oConta = loc_oPg.cnt_4c_Conta
        loc_oObs   = loc_oPg.cnt_4c__Observacao
        loc_nTipo  = loc_oPg.obj_4c_Get_Tipo.Value

        THIS.LockScreen = .T.

        *-- Reset geral (With ThisForm do topo do legado)
        loc_oConta.Visible                = .F.
        loc_oPg.cnt_4c_Pedido.Visible      = .F.
        loc_oPg.cnt_4c_Produto.Visible     = .F.
        loc_oPg.cnt_4c_Envelope.Visible    = .F.
        loc_oPg.cnt_4c_Geral.Visible       = .F.
        loc_oPg.cnt_4c_FaseSA.Visible      = .F.
        loc_oPg.cnt_4c_FSintetico.Visible  = .F.
        loc_oPg.cnt_4c_Previsao.Visible    = .F.
        loc_oPg.cnt_4c_Resumo.Visible      = .F.
        loc_oPg.cnt_4c_GrdGrupo.Visible    = .F.
        loc_oPg.cnt_4c_SelTpGOp.Visible    = .F.
        loc_oObs.Visible = .T.
        loc_oObs.Top     = 92

        loc_oConta.chk_4c_Chk_PesoReal.Visible = .F.
        loc_oConta.txt_4c_IClis.Enabled        = .F.
        loc_oConta.txt_4c_RClis.Enabled        = .F.

        *-- Update CsOperacao Set Marca = 0 - zera a marcacao da grade
        *   "Movimentacao" ao trocar de tipo de relatorio
        IF VARTYPE(THIS.this_oRelatorio) = "O" AND ;
           USED(THIS.this_oRelatorio.this_cCursorTipoOp)
            SELECT (THIS.this_oRelatorio.this_cCursorTipoOp)
            REPLACE ALL Marca WITH 0
            GO TOP
        ENDIF

        *-- Sincroniza o tipo escolhido com o BO - consumido por
        *   PrepararDados/ObterNomeFRX em Visualizar/Imprimir/Arquivos Email
        *   (Fase 8 completa a sincronizacao dos demais filtros em
        *   FormParaRelatorio)
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.this_oRelatorio.this_nTipo = loc_nTipo
        ENDIF

        DO CASE
            CASE loc_nTipo = 1
                loc_oConta.Visible = .T.
                IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Grupo", 5)
                    loc_oConta.lbl_4c_Say_Grupo.Visible = .F.
                ENDIF
                IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Conta", 5)
                    loc_oConta.lbl_4c_Say_Conta.Visible = .F.
                ENDIF
                loc_oConta.lbl_4c_Label2.Visible         = .T.
                loc_oConta.lbl_4c_Label3.Visible         = .T.
                loc_oConta.lbl_4c_Label4.Visible         = .T.
                loc_oConta.txt_4c_VOpI.Visible           = .T.
                loc_oConta.txt_4c_VOpf.Visible           = .T.
                loc_oConta.txt_4c_Datai.Visible          = .T.
                loc_oConta.txt_4c_Dataf.Visible          = .T.
                loc_oConta.lbl_4c__vop.Visible           = .T.
                loc_oConta.lbl_4c_Say_Ped.Visible        = .T.
                loc_oConta.lbl_4c_Lbl_periodo_a2.Visible = .T.
                loc_oConta.lbl_4c_Lbl_periodo_a1.Visible = .T.
                loc_oObs.Top  = loc_oConta.Top + loc_oConta.Height + 2
                loc_oObs.Left = loc_oConta.Left
                loc_oConta.obj_4c_Opt_Foto.Visible = .T.
                loc_oConta.txt_4c_Grupo.SetFocus()

            CASE loc_nTipo = 2
                loc_oPg.cnt_4c_Pedido.Visible = .T.
                loc_oObs.Visible = .F.
                loc_oPg.cnt_4c_Pedido.lbl_4c_Label2.Visible       = .T.
                loc_oPg.cnt_4c_Pedido.obj_4c_Opt_Foto.Visible     = .T.
                loc_oPg.cnt_4c_Pedido.grd_4c_Movimentacao.Visible = .T.
                loc_oPg.cnt_4c_Pedido.cmd_4c_SelTudoMov.Visible   = .T.
                loc_oPg.cnt_4c_Pedido.cmd_4c_ApagaMov.Visible     = .T.
                loc_oPg.cnt_4c_Pedido.txt_4c_Pedido.SetFocus()

            CASE loc_nTipo = 3
                THIS.CriarCursorComposicao()
                IF USED("cursor_4c_Composicao")
                    THIS.VincularGradeComposicao(loc_oPg.cnt_4c_Produto.grd_4c_Composicao, ;
                        "cursor_4c_Composicao")
                ENDIF
                loc_oPg.cnt_4c_Produto.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_Produto.Top + loc_oPg.cnt_4c_Produto.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_Produto.Left
                loc_oPg.cnt_4c_Produto.txt_4c_Produto.SetFocus()

            CASE INLIST(loc_nTipo, 4, 12)
                loc_oPg.cnt_4c_SelTpGOp.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_SelTpGOp.Top + loc_oPg.cnt_4c_SelTpGOp.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_SelTpGOp.Left
                loc_oPg.cnt_4c_SelTpGOp.txt_4c_TgOps.SetFocus()

            CASE loc_nTipo = 5
                loc_oConta.Visible = .T.
                IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Grupo", 5)
                    loc_oConta.lbl_4c_Say_Grupo.Visible = .T.
                ENDIF
                IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Conta", 5)
                    loc_oConta.lbl_4c_Say_Conta.Visible = .T.
                ENDIF
                loc_oConta.chk_4c_Chk_PesoReal.Visible   = .T.
                loc_oConta.lbl_4c_Label2.Visible          = .F.
                loc_oConta.lbl_4c_Label3.Visible          = .F.
                loc_oConta.lbl_4c_Label4.Visible          = .T.
                loc_oConta.txt_4c_VOpI.Visible            = .F.
                loc_oConta.txt_4c_VOpf.Visible            = .F.
                loc_oConta.txt_4c_Datai.Visible           = .F.
                loc_oConta.txt_4c_Dataf.Visible           = .F.
                loc_oConta.lbl_4c__vop.Visible            = .F.
                loc_oConta.lbl_4c_Say_Ped.Visible         = .F.
                loc_oConta.lbl_4c_Lbl_periodo_a2.Visible  = .F.
                loc_oConta.lbl_4c_Lbl_periodo_a1.Visible  = .F.
                loc_oObs.Top  = loc_oConta.Top + loc_oConta.Height + 2
                loc_oObs.Left = loc_oConta.Left
                loc_oConta.obj_4c_Opt_Foto.Visible = .T.
                loc_oConta.txt_4c_IClis.Enabled    = .T.
                loc_oConta.txt_4c_RClis.Enabled    = .T.
                loc_oConta.txt_4c_Grupo.SetFocus()

            CASE loc_nTipo = 6
                loc_oPg.cnt_4c_Envelope.Visible = .T.
                loc_oPg.cnt_4c_Envelope.lbl_4c_Say_envelope.Caption = "Envelope : "
                loc_oPg.cnt_4c_Envelope.lbl_4c__tipo.Visible        = .F.
                loc_oPg.cnt_4c_Envelope.obj_4c_TipoOp.Visible       = .F.
                loc_oObs.Top  = loc_oPg.cnt_4c_Envelope.Top + loc_oPg.cnt_4c_Envelope.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_Envelope.Left
                loc_oPg.cnt_4c_Envelope.txt_4c_Envelope.SetFocus()

            CASE loc_nTipo = 7
                THIS.CarregarGradeOpPendente()
                loc_oPg.cnt_4c_Envelope.Visible = .T.
                loc_oPg.cnt_4c_Envelope.lbl_4c_Say_envelope.Caption = "O.P. : "
                loc_oPg.cnt_4c_Envelope.lbl_4c__tipo.Visible        = .T.
                loc_oPg.cnt_4c_Envelope.obj_4c_TipoOp.Visible       = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_Envelope.Top + loc_oPg.cnt_4c_Envelope.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_Envelope.Left
                loc_oPg.cnt_4c_Envelope.txt_4c_Envelope.SetFocus()

            CASE loc_nTipo = 8
                loc_oPg.cnt_4c_Geral.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_Geral.Top + loc_oPg.cnt_4c_Geral.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_Geral.Left

            CASE loc_nTipo = 9
                THIS.CarregarGradeOpPendente()
                loc_oPg.cnt_4c_FSintetico.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_FSintetico.Top + loc_oPg.cnt_4c_FSintetico.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_FSintetico.Left
                loc_oPg.cnt_4c_FSintetico.txt_4c_Grupo.SetFocus()

            CASE loc_nTipo = 10
                loc_oPg.cnt_4c_FaseSA.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_FaseSA.Top + loc_oPg.cnt_4c_FaseSA.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_FaseSA.Left
                loc_oPg.cnt_4c_FaseSA.txt_4c_Nop.SetFocus()

            CASE INLIST(loc_nTipo, 11, 17)
                loc_oPg.cnt_4c_Previsao.Visible = .T.
                loc_oPg.cnt_4c_Previsao.txt_4c__dt_inicial.Value = CTOD("")
                loc_oPg.cnt_4c_Previsao.txt_4c__dt_final.Value   = CTOD("31/12/9999")
                loc_oObs.Top  = loc_oPg.cnt_4c_Previsao.Top + loc_oPg.cnt_4c_Previsao.Height + 2
                loc_oObs.Left = loc_oPg.cnt_4c_Previsao.Left
                loc_oPg.cnt_4c_Previsao.txt_4c_Grupo.SetFocus()

            CASE loc_nTipo = 13
                loc_oPg.cnt_4c_Resumo.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_Resumo.Top + loc_oPg.cnt_4c_Resumo.Height + 1
                loc_oObs.Left = loc_oPg.cnt_4c_Resumo.Left
                loc_oPg.cnt_4c_Resumo.chk_4c_Chk_QuebraOp.SetFocus()

            CASE loc_nTipo = 14
                loc_oPg.cnt_4c_Pedido.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_Pedido.Top + loc_oPg.cnt_4c_Pedido.Height + 1
                loc_oObs.Left = loc_oPg.cnt_4c_Pedido.Left
                loc_oPg.cnt_4c_Pedido.lbl_4c_Label2.Visible   = .F.
                loc_oPg.cnt_4c_Pedido.obj_4c_Opt_Foto.Visible = .F.
                loc_oPg.cnt_4c_Pedido.txt_4c_Pedido.SetFocus()

            CASE INLIST(loc_nTipo, 15, 16)
                loc_oPg.cnt_4c_GrdGrupo.Visible = .T.
                loc_oObs.Top  = loc_oPg.cnt_4c_GrdGrupo.Top + loc_oPg.cnt_4c_GrdGrupo.Height + 1
                loc_oObs.Left = loc_oPg.cnt_4c_GrdGrupo.Left
                loc_oPg.cnt_4c_GrdGrupo.txt_4c_Grupo.SetFocus()
        ENDCASE

        THIS.Refresh()
        THIS.LockScreen = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaRelatorio - FASE 8/8: transfere TODOS os filtros dos 13
    *   containers (mais Get_Tipo e Cnt_Observacao) do Form para as properties
    *   this_* do SIGREPPDBO. Metodo chave do form REPORT (equivalente ao
    *   FormParaBO dos forms CRUD) - sem ele, Visualizar()/Imprimir()/
    *   GerarExcel() leriam so os defaults declarados no BO, ignorando
    *   tudo que o usuario preencheu na tela.
    *
    *   Chamado no INICIO de BtnVisualizarClick/BtnImprimirClick/
    *   BtnExcelClick, ANTES de THIS.this_oRelatorio.Visualizar()/Imprimir()/
    *   GerarExcel() - os tres fazem PrepararDados() direto, sem olhar para
    *   o form (BO e Form sao camadas separadas - PILAR 3).
    *
    *   Todos os containers sao lidos incondicionalmente (nao so o visivel):
    *   os metodos Tratar<Tipo> do BO so consomem as properties do tipo
    *   corrente (this_nTipo), entao preencher as demais e inofensivo e
    *   evita ficar sincronizando campo a campo conforme o Get_Tipo muda.
    *
    *   CheckBox (Value numerico) convertido para LOGICAL com "= 1" (regra
    *   CLAUDE.md - CheckBox.Value NUNCA atribuido direto a property .F./.T.).
    *   OptionGroup.Value (indice 1-based) copiado DIRETO para property
    *   numerica - nunca convertido para logico (regra #188).
    *--------------------------------------------------------------------------
    PROCEDURE FormParaRelatorio()
        LOCAL loc_oPg, loc_oBO, loc_oCnt

        IF VARTYPE(THIS.this_oRelatorio) != "O"
            RETURN
        ENDIF

        loc_oPg = THIS.pgf_4c_Paginas.Page1
        loc_oBO = THIS.this_oRelatorio

        *-- Tipo de analise (Get_Tipo) - ObjGetTipoInteractiveChange ja
        *   sincroniza a cada troca, mas repetir aqui garante consistencia
        *   mesmo se o usuario nunca tiver trocado de opcao.
        loc_oBO.this_nTipo = loc_oPg.obj_4c_Get_Tipo.Value

        *-- Produto
        loc_oCnt = loc_oPg.cnt_4c_Produto
        loc_oBO.this_cProduto              = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)
        loc_oBO.this_cDProduto              = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)
        loc_oBO.this_cEquivalente           = ALLTRIM(loc_oCnt.txt_4c_Equivalente.Value)
        loc_oBO.this_cCdGrupoProduto        = ALLTRIM(loc_oCnt.txt_4c__cd_grupo.Value)
        loc_oBO.this_cDsGrupoProduto        = ALLTRIM(loc_oCnt.txt_4c__ds_grupo.Value)
        loc_oBO.this_cCdSgrupoProduto       = ALLTRIM(loc_oCnt.txt_4c__cd_sgrupo.Value)
        loc_oBO.this_cDsSgrupoProduto       = ALLTRIM(loc_oCnt.txt_4c__ds_sgrupo.Value)
        loc_oBO.this_nFotoProduto           = loc_oCnt.obj_4c_Opt_Foto.Value
        loc_oBO.this_cLinhaProduto          = ALLTRIM(loc_oCnt.txt_4c_Lin.Value)
        loc_oBO.this_cColecaoProduto        = ALLTRIM(loc_oCnt.txt_4c_Col.Value)
        loc_oBO.this_cPromocaoProduto       = ALLTRIM(loc_oCnt.txt_4c__promo.Value)
        loc_oBO.this_cTgOpsProduto          = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_cRefFornecedorProduto  = ALLTRIM(loc_oCnt.txt_4c__ref_fornecedor.Value)

        *-- Geral
        loc_oCnt = loc_oPg.cnt_4c_Geral
        loc_oBO.this_nOrdemGeral  = loc_oCnt.obj_4c_Opt_Geral.Value
        loc_oBO.this_lImpObsGeral = (loc_oCnt.chk_4c_Opt_ImpObs.Value = 1)
        loc_oBO.this_cTgOpsGeral  = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)

        *-- Cnt_Observacao (comum a todos os tipos)
        loc_oCnt = loc_oPg.cnt_4c__Observacao
        loc_oBO.this_nCodObs  = loc_oCnt.txt_4c_CodObs.Value
        loc_oBO.this_cDescObs = ALLTRIM(loc_oCnt.txt_4c_Dobs.Value)

        *-- SelTpGOp
        loc_oBO.this_cTgOpsSelTpGOp = ALLTRIM(loc_oPg.cnt_4c_SelTpGOp.txt_4c_TgOps.Value)

        *-- Envelope
        loc_oCnt = loc_oPg.cnt_4c_Envelope
        loc_oBO.this_nEnvelope       = loc_oCnt.txt_4c_Envelope.Value
        loc_oBO.this_cClasseEnvelope = ALLTRIM(loc_oCnt.txt_4c_Class.Value)
        loc_oBO.this_nTipoOpEnvelope = loc_oCnt.obj_4c_TipoOp.Value
        loc_oBO.this_cTgOpsEnvelope  = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_cCodJob         = ALLTRIM(loc_oCnt.txt_4c_Job.Value)
        loc_oBO.this_cDescJob        = ALLTRIM(loc_oCnt.txt_4c_Djob.Value)

        *-- Pedido
        loc_oCnt = loc_oPg.cnt_4c_Pedido
        loc_oBO.this_cPedido          = ALLTRIM(loc_oCnt.txt_4c_Pedido.Value)
        loc_oBO.this_nNumeroPedido    = loc_oCnt.txt_4c_Numero.Value
        loc_oBO.this_cDocumentoPedido = ALLTRIM(loc_oCnt.txt_4c_Documento.Value)
        loc_oBO.this_nFotoPedido      = loc_oCnt.obj_4c_Opt_Foto.Value
        loc_oBO.this_cTgOpsPedido     = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)

        *-- GrdGrupo (Fase + Funcionario)
        loc_oCnt = loc_oPg.cnt_4c_GrdGrupo
        loc_oBO.this_cFaseGrdGrupo          = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_cFuncionarioGrdGrupo   = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
        loc_oBO.this_cDFuncionarioGrdGrupo  = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
        loc_oBO.this_nQuebraGrdGrupo        = loc_oCnt.obj_4c_Opt_quebra.Value
        loc_oBO.this_cTgOpsGrdGrupo         = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)

        *-- FSintetico (Grupo/Conta do cliente)
        loc_oCnt = loc_oPg.cnt_4c_FSintetico
        loc_oBO.this_cGrupoClienteFSintetico  = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_cContaClienteFSintetico  = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
        loc_oBO.this_cDContaClienteFSintetico = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
        loc_oBO.this_cPedidoFSintetico         = ALLTRIM(loc_oCnt.txt_4c_Pedido.Value)
        loc_oBO.this_dDtInicialFSintetico      = loc_oCnt.txt_4c__dt_inicial.Value
        loc_oBO.this_dDtFinalFSintetico        = loc_oCnt.txt_4c__dt_final.Value
        loc_oBO.this_nNumeroFSintetico         = loc_oCnt.txt_4c_Numero.Value
        loc_oBO.this_cClasseFSintetico         = ALLTRIM(loc_oCnt.txt_4c_Class.Value)
        loc_oBO.this_nTpProFSintetico          = loc_oCnt.obj_4c_Opt_tppro.Value
        loc_oBO.this_nOrdemFSintetico          = loc_oCnt.obj_4c_Opt_Ordem.Value
        loc_oBO.this_cTgOpsFSintetico          = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)

        *-- Resumo (Fase)
        loc_oCnt = loc_oPg.cnt_4c_Resumo
        loc_oBO.this_lQuebraOpResumo = (loc_oCnt.chk_4c_Chk_QuebraOp.Value = 1)
        loc_oBO.this_cTgOpsResumo    = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_cFaseResumo     = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_cProdutoResumo  = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)
        loc_oBO.this_cDProdutoResumo = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)

        *-- Conta (Grupo/Conta do cliente, periodos, vendedor)
        loc_oCnt = loc_oPg.cnt_4c_Conta
        loc_oBO.this_cGrupoConta     = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_cContaConta     = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
        loc_oBO.this_cDContaConta    = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
        loc_oBO.this_cDocumentoConta = ALLTRIM(loc_oCnt.txt_4c_Documento.Value)
        loc_oBO.this_nCompoConta     = loc_oCnt.obj_4c_Opt_Compo.Value
        loc_oBO.this_nFotoConta      = loc_oCnt.obj_4c_Opt_Foto.Value
        loc_oBO.this_lPesoRealConta  = (loc_oCnt.chk_4c_Chk_PesoReal.Value = 1)
        loc_oBO.this_nOrdemConta     = loc_oCnt.obj_4c_Opt_Ordem.Value
        loc_oBO.this_dDataiConta     = loc_oCnt.txt_4c_Datai.Value
        loc_oBO.this_dDatafConta     = loc_oCnt.txt_4c_Dataf.Value
        loc_oBO.this_dVOpIConta      = loc_oCnt.txt_4c_VOpI.Value
        loc_oBO.this_dVOpfConta      = loc_oCnt.txt_4c_VOpf.Value
        loc_oBO.this_cTgOpsConta     = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_cProdutoConta   = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)
        loc_oBO.this_cDProdutoConta  = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)
        loc_oBO.this_lPesoVarsConta  = (loc_oCnt.chk_4c_ChkPesVars.Value = 1)
        loc_oBO.this_cCuniConta      = ALLTRIM(loc_oCnt.txt_4c_Cuni.Value)
        loc_oBO.this_cDuniConta      = ALLTRIM(loc_oCnt.txt_4c_Duni.Value)
        loc_oBO.this_cIClisConta     = ALLTRIM(loc_oCnt.txt_4c_IClis.Value)
        loc_oBO.this_cRClisConta     = ALLTRIM(loc_oCnt.txt_4c_RClis.Value)
        loc_oBO.this_nEnvelopeConta  = loc_oCnt.txt_4c_Envelope.Value
        loc_oBO.this_cVendsConta     = ALLTRIM(loc_oCnt.txt_4c_Vends.Value)
        loc_oBO.this_cDVendsConta    = ALLTRIM(loc_oCnt.txt_4c_DVends.Value)

        *-- faseSA (Fase Atual/Seguinte, Cliente, Funcionario, Grupo/Subgrupo)
        loc_oCnt = loc_oPg.cnt_4c_FaseSA
        loc_oBO.this_cClienteFaseSA           = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
        loc_oBO.this_cDClienteFaseSA          = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
        loc_oBO.this_dDataiFaseSA             = loc_oCnt.txt_4c_Datai.Value
        loc_oBO.this_dDatafFaseSA             = loc_oCnt.txt_4c_Dataf.Value
        loc_oBO.this_nNopFaseSA               = loc_oCnt.txt_4c_Nop.Value
        loc_oBO.this_nOrdemFaseSA             = loc_oCnt.obj_4c_Opt_Ordem.Value
        loc_oBO.this_lTipoMaterialFaseSA      = (loc_oCnt.chk_4c_Tipo_material.Value = 1)
        loc_oBO.this_lDescricaoFaseSA         = (loc_oCnt.chk_4c_Chk_descricao.Value = 1)
        loc_oBO.this_cFaseAtualFaseSA         = ALLTRIM(loc_oCnt.txt_4c_FaseAtual.Value)
        loc_oBO.this_lAnalisarSequenciaFaseSA = (loc_oCnt.chk_4c_Chk_Fase.Value = 1)
        loc_oBO.this_cFaseSeguinteFaseSA      = ALLTRIM(loc_oCnt.txt_4c_Fase.Value)
        loc_oBO.this_cTgOpsFaseSA             = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_dVOpIFaseSA              = loc_oCnt.txt_4c_VOpI.Value
        loc_oBO.this_dVOpfFaseSA              = loc_oCnt.txt_4c_VOpf.Value
        loc_oBO.this_lVencOpFaseSA            = (loc_oCnt.chk_4c_Chk_vencOp.Value = 1)
        loc_oBO.this_cGrupoProdutoFaseSA      = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_cDGrupoProdutoFaseSA     = ALLTRIM(loc_oCnt.txt_4c__grupo_desc.Value)
        loc_oBO.this_cSubgrupoFaseSA          = ALLTRIM(loc_oCnt.txt_4c_CSgrus.Value)
        loc_oBO.this_cDSubgrupoFaseSA         = ALLTRIM(loc_oCnt.txt_4c_DSgrus.Value)
        loc_oBO.this_lResumoComposicaoFaseSA  = (loc_oCnt.chk_4c_Resumo.Value = 1)
        loc_oBO.this_nPedidoFaseSA            = loc_oCnt.txt_4c_Pedido.Value
        loc_oBO.this_cCFuncionarioFaseSA      = ALLTRIM(loc_oCnt.txt_4c_CFuncs.Value)
        loc_oBO.this_cDFuncionarioFaseSA      = ALLTRIM(loc_oCnt.txt_4c_DFuncs.Value)
        loc_oBO.this_cRefFornecedorFaseSA     = ALLTRIM(loc_oCnt.txt_4c__ref_fornecedor.Value)
        loc_oBO.this_nTpReffsFaseSA           = loc_oCnt.obj_4c_Opt_TpReffs.Value
        loc_oBO.this_nFotoFaseSA              = loc_oCnt.chk_4c_Opt_Foto.Value
        loc_oBO.this_lResFuncionariosFaseSA   = (loc_oCnt.chk_4c_ChkResFuncs.Value = 1)

        *-- Cnt_Periodo (periodo de encerramento - visivel so com this_lEncerrada)
        loc_oCnt = loc_oPg.cnt_4c__Periodo
        loc_oBO.this_dDtIEncerramento = loc_oCnt.txt_4c_DtI.Value
        loc_oBO.this_dDtFEncerramento = loc_oCnt.txt_4c_DtF.Value

        *-- Previsao (Fase, periodo, empresa, UF)
        loc_oCnt = loc_oPg.cnt_4c_Previsao
        loc_oBO.this_lDescricaoPrevisao = (loc_oCnt.chk_4c_Chk_descricao.Value = 1)
        loc_oBO.this_cFasePrevisao      = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
        loc_oBO.this_dDtInicialPrevisao = loc_oCnt.txt_4c__dt_inicial.Value
        loc_oBO.this_dDtFinalPrevisao   = loc_oCnt.txt_4c__dt_final.Value
        loc_oBO.this_cTgOpsPrevisao     = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
        loc_oBO.this_cEmpresaPrevisao   = ALLTRIM(loc_oCnt.txt_4c_Empresa.Value)
        loc_oBO.this_cDEmpresaPrevisao  = ALLTRIM(loc_oCnt.txt_4c_Dempresa.Value)
        loc_oBO.this_cEstadoPrevisao    = ALLTRIM(loc_oCnt.txt_4c_Estado.Value)
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Visualiza o relatorio em tela (preview).
    *   Botao 1 do cmg_4c_Botoes. Chama FormParaRelatorio() ANTES de
    *   Visualizar() - sem isso o BO usaria so os defaults declarados nas
    *   properties, ignorando tudo que o usuario preencheu na tela.
    *   O BO ja mostra a mensagem de erro em cada caminho de falha
    *   (CATCH / FRX ausente / cursor vazio - regra #122), entao so reexibe
    *   quando o BO deixou algo em this_cMensagemErro sem mostrar por conta
    *   propria (this_lErroExibido ainda .F.).
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Visualizar()
            IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro) AND ;
               !THIS.this_oRelatorio.this_lErroExibido
                IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Visualizar")
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Imprime o relatorio com dialogo de impressora.
    *   Botao 2 do cmg_4c_Botoes. FormParaRelatorio() ANTES de Imprimir() -
    *   ver comentario de BtnVisualizarClick.
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Imprimir()
            IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro) AND ;
               !THIS.this_oRelatorio.this_lErroExibido
                IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Imprimir")
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnExcelClick - "Arquivos Email": gera o relatorio num arquivo texto em
    *   projeto\app\reports (equivalente ao Documento do legado). Botao 3 do
    *   cmg_4c_Botoes. FormParaRelatorio() ANTES de GerarExcel() - ver
    *   comentario de BtnVisualizarClick.
    *--------------------------------------------------------------------------
    PROCEDURE BtnExcelClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.GerarExcel()
            IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro) AND ;
               !THIS.this_oRelatorio.this_lErroExibido
                IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Arquivos Email")
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Fecha o formulario de relatorio.
    *   Botao 4 (Cancel = .T.) do cmg_4c_Botoes.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - navega no PageFrame de filtros.
    *   O form REPORT tem UMA pagina ("Filtros"), entao o metodo valida o
    *   indice antes de atribuir e e o ponto unico por onde a navegacao passa.
    *   PUBLIC (o harness de teste chama de fora).
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF VARTYPE(THIS.pgf_4c_Paginas) = "O" AND VARTYPE(par_nPagina) = "N" AND ;
           par_nPagina >= 1 AND par_nPagina <= THIS.pgf_4c_Paginas.PageCount
            THIS.pgf_4c_Paginas.ActivePage = par_nPagina
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarValorGrupo - helper de BOParaForm: repoe o Value de um
    *   OptionGroup a partir de uma property NUMERICA do BO.
    *
    *   OptionGroup.Value e o INDICE do botao marcado, 1-based: 0 nao e
    *   "desmarcado", e valor FORA de faixa. Property do BO ainda no default
    *   (0), ou com valor maior que o ButtonCount, NAO pode ser atribuida -
    *   deixaria o grupo visualmente sem opcao marcada e, no caminho de volta
    *   (FormParaRelatorio), gravaria 0 numa coluna 1-based. Fora da faixa o
    *   metodo NAO toca no controle, preservando o indice inicial transcrito
    *   do SCX (1, 2 ou 3 conforme o grupo).
    *
    *   IF aninhado de proposito: VFP9 nao faz short-circuit em AND, entao
    *   "par_nValor >= 1" seria avaliado mesmo com o parametro omitido
    *   (VARTYPE "L") e estouraria type mismatch - mesmo cuidado que
    *   AdicionarLabelFiltro ja toma.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarValorGrupo(par_oGrupo, par_nValor)
        IF VARTYPE(par_oGrupo) = "O"
            IF VARTYPE(par_nValor) = "N"
                IF par_nValor >= 1 AND par_nValor <= par_oGrupo.ButtonCount
                    par_oGrupo.Value = par_nValor
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Tela -> BO. Em form REPORT o que se transfere sao os
    *   FILTROS, nao os campos de um registro.
    *
    *   FONTE UNICA: delega para FormParaRelatorio(), que e o funil que os
    *   tres botoes de geracao (Visualizar / Imprimir / Arquivos Email) ja
    *   usam. Duplicar as ~90 atribuicoes aqui faria as duas copias
    *   divergirem no primeiro filtro novo.
    *
    *   PROTECTED EXPLICITO: FormBase declara FormParaBO como PROTECTED e em
    *   VFP9 a subclasse NAO alarga escopo herdado - sem o modificador, o
    *   metodo continuaria protegido e a declaracao mentiria sobre o escopo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - BO -> tela. Contrapartida EXATA de FormParaRelatorio()
    *
    *   Recoloca nos controles dos 13 containers de filtro os valores
    *   guardados nas properties this_* do SIGREPPDBO, campo a campo e na
    *   MESMA ordem da ida. Serve para:
    *     - refletir na tela a normalizacao que o BO faz (ex.: data final
    *       vazia que vira 31/12/9999, codigo resolvido por lookup), mantendo
    *       as duas pontas em sincronia;
    *     - repor os filtros depois de um acionamento, para o usuario ajustar
    *       um campo e gerar de novo sem redigitar o resto.
    *
    *   Conversoes - sao as INVERSAS das da ida, nao atribuicoes diretas:
    *     - property LOGICA -> CheckBox.Value NUMERICO com IIF(x, 1, 0).
    *       CheckBox.Value e numerico nestes containers
    *       (AdicionarCheckBoxFiltro cria com .Value numerico); atribuir
    *       .T./.F. mudaria o TIPO do controle e o "= 1" da volta passaria a
    *       estourar type mismatch.
    *     - property NUMERICA de CheckBox (chk_4c_Opt_Foto da faseSA, que no
    *       dump e CheckBox e nao OptionGroup) -> IIF(x = 1, 1, 0), para
    *       nunca sair da faixa 0/1 que o controle aceita.
    *     - property NUMERICA de OptionGroup -> THIS.AplicarValorGrupo(), que
    *       respeita o indice 1-based (ver o helper).
    *     - property DATE -> ConverterParaData(), que normaliza DATE/DATETIME/
    *       CHAR: atribuir DATETIME a TextBox criado com {} faz a comparacao
    *       seguinte estourar erro 11 em runtime.
    *
    *   PROTECTED EXPLICITO pelo mesmo motivo de FormParaBO.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPg, loc_oBO, loc_oCnt, loc_oErro, loc_lProsseguir

        loc_lProsseguir = (VARTYPE(THIS.this_oRelatorio) = "O")

        TRY
            IF loc_lProsseguir
                loc_oPg = THIS.pgf_4c_Paginas.Page1
                loc_oBO = THIS.this_oRelatorio

                *-- Tipo de analise (Get_Tipo)
                THIS.AplicarValorGrupo(loc_oPg.obj_4c_Get_Tipo, loc_oBO.this_nTipo)

                *-- Produto
                loc_oCnt = loc_oPg.cnt_4c_Produto
                loc_oCnt.txt_4c_Produto.Value         = loc_oBO.this_cProduto
                loc_oCnt.txt_4c_Dproduto.Value        = loc_oBO.this_cDProduto
                loc_oCnt.txt_4c_Equivalente.Value     = loc_oBO.this_cEquivalente
                loc_oCnt.txt_4c__cd_grupo.Value       = loc_oBO.this_cCdGrupoProduto
                loc_oCnt.txt_4c__ds_grupo.Value       = loc_oBO.this_cDsGrupoProduto
                loc_oCnt.txt_4c__cd_sgrupo.Value      = loc_oBO.this_cCdSgrupoProduto
                loc_oCnt.txt_4c__ds_sgrupo.Value      = loc_oBO.this_cDsSgrupoProduto
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Foto, loc_oBO.this_nFotoProduto)
                loc_oCnt.txt_4c_Lin.Value             = loc_oBO.this_cLinhaProduto
                loc_oCnt.txt_4c_Col.Value             = loc_oBO.this_cColecaoProduto
                loc_oCnt.txt_4c__promo.Value          = loc_oBO.this_cPromocaoProduto
                loc_oCnt.txt_4c_TgOps.Value           = loc_oBO.this_cTgOpsProduto
                loc_oCnt.txt_4c__ref_fornecedor.Value = loc_oBO.this_cRefFornecedorProduto

                *-- Geral
                loc_oCnt = loc_oPg.cnt_4c_Geral
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Geral, loc_oBO.this_nOrdemGeral)
                loc_oCnt.chk_4c_Opt_ImpObs.Value = IIF(loc_oBO.this_lImpObsGeral, 1, 0)
                loc_oCnt.txt_4c_TgOps.Value      = loc_oBO.this_cTgOpsGeral

                *-- Cnt_Observacao (comum a todos os tipos)
                loc_oCnt = loc_oPg.cnt_4c__Observacao
                loc_oCnt.txt_4c_CodObs.Value = loc_oBO.this_nCodObs
                loc_oCnt.txt_4c_Dobs.Value   = loc_oBO.this_cDescObs

                *-- SelTpGOp
                loc_oPg.cnt_4c_SelTpGOp.txt_4c_TgOps.Value = loc_oBO.this_cTgOpsSelTpGOp

                *-- Envelope
                loc_oCnt = loc_oPg.cnt_4c_Envelope
                loc_oCnt.txt_4c_Envelope.Value = loc_oBO.this_nEnvelope
                loc_oCnt.txt_4c_Class.Value    = loc_oBO.this_cClasseEnvelope
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_TipoOp, loc_oBO.this_nTipoOpEnvelope)
                loc_oCnt.txt_4c_TgOps.Value    = loc_oBO.this_cTgOpsEnvelope
                loc_oCnt.txt_4c_Job.Value      = loc_oBO.this_cCodJob
                loc_oCnt.txt_4c_Djob.Value     = loc_oBO.this_cDescJob

                *-- Pedido
                loc_oCnt = loc_oPg.cnt_4c_Pedido
                loc_oCnt.txt_4c_Pedido.Value    = loc_oBO.this_cPedido
                loc_oCnt.txt_4c_Numero.Value    = loc_oBO.this_nNumeroPedido
                loc_oCnt.txt_4c_Documento.Value = loc_oBO.this_cDocumentoPedido
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Foto, loc_oBO.this_nFotoPedido)
                loc_oCnt.txt_4c_TgOps.Value     = loc_oBO.this_cTgOpsPedido

                *-- GrdGrupo (Fase + Funcionario)
                loc_oCnt = loc_oPg.cnt_4c_GrdGrupo
                loc_oCnt.txt_4c_Grupo.Value  = loc_oBO.this_cFaseGrdGrupo
                loc_oCnt.txt_4c_Conta.Value  = loc_oBO.this_cFuncionarioGrdGrupo
                loc_oCnt.txt_4c_Dconta.Value = loc_oBO.this_cDFuncionarioGrdGrupo
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_quebra, loc_oBO.this_nQuebraGrdGrupo)
                loc_oCnt.txt_4c_TgOps.Value  = loc_oBO.this_cTgOpsGrdGrupo

                *-- FSintetico (Grupo/Conta do cliente)
                loc_oCnt = loc_oPg.cnt_4c_FSintetico
                loc_oCnt.txt_4c_Grupo.Value       = loc_oBO.this_cGrupoClienteFSintetico
                loc_oCnt.txt_4c_Conta.Value       = loc_oBO.this_cContaClienteFSintetico
                loc_oCnt.txt_4c_Dconta.Value      = loc_oBO.this_cDContaClienteFSintetico
                loc_oCnt.txt_4c_Pedido.Value      = loc_oBO.this_cPedidoFSintetico
                loc_oCnt.txt_4c__dt_inicial.Value = ConverterParaData(loc_oBO.this_dDtInicialFSintetico)
                loc_oCnt.txt_4c__dt_final.Value   = ConverterParaData(loc_oBO.this_dDtFinalFSintetico)
                loc_oCnt.txt_4c_Numero.Value      = loc_oBO.this_nNumeroFSintetico
                loc_oCnt.txt_4c_Class.Value       = loc_oBO.this_cClasseFSintetico
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_tppro, loc_oBO.this_nTpProFSintetico)
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Ordem, loc_oBO.this_nOrdemFSintetico)
                loc_oCnt.txt_4c_TgOps.Value       = loc_oBO.this_cTgOpsFSintetico

                *-- Resumo (Fase)
                loc_oCnt = loc_oPg.cnt_4c_Resumo
                loc_oCnt.chk_4c_Chk_QuebraOp.Value = IIF(loc_oBO.this_lQuebraOpResumo, 1, 0)
                loc_oCnt.txt_4c_TgOps.Value        = loc_oBO.this_cTgOpsResumo
                loc_oCnt.txt_4c_Grupo.Value        = loc_oBO.this_cFaseResumo
                loc_oCnt.txt_4c_Produto.Value      = loc_oBO.this_cProdutoResumo
                loc_oCnt.txt_4c_Dproduto.Value     = loc_oBO.this_cDProdutoResumo

                *-- Conta (Grupo/Conta do cliente, periodos, vendedor)
                loc_oCnt = loc_oPg.cnt_4c_Conta
                loc_oCnt.txt_4c_Grupo.Value        = loc_oBO.this_cGrupoConta
                loc_oCnt.txt_4c_Conta.Value        = loc_oBO.this_cContaConta
                loc_oCnt.txt_4c_Dconta.Value       = loc_oBO.this_cDContaConta
                loc_oCnt.txt_4c_Documento.Value    = loc_oBO.this_cDocumentoConta
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Compo, loc_oBO.this_nCompoConta)
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Foto,  loc_oBO.this_nFotoConta)
                loc_oCnt.chk_4c_Chk_PesoReal.Value = IIF(loc_oBO.this_lPesoRealConta, 1, 0)
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Ordem, loc_oBO.this_nOrdemConta)
                loc_oCnt.txt_4c_Datai.Value        = ConverterParaData(loc_oBO.this_dDataiConta)
                loc_oCnt.txt_4c_Dataf.Value        = ConverterParaData(loc_oBO.this_dDatafConta)
                loc_oCnt.txt_4c_VOpI.Value         = ConverterParaData(loc_oBO.this_dVOpIConta)
                loc_oCnt.txt_4c_VOpf.Value         = ConverterParaData(loc_oBO.this_dVOpfConta)
                loc_oCnt.txt_4c_TgOps.Value        = loc_oBO.this_cTgOpsConta
                loc_oCnt.txt_4c_Produto.Value      = loc_oBO.this_cProdutoConta
                loc_oCnt.txt_4c_Dproduto.Value     = loc_oBO.this_cDProdutoConta
                loc_oCnt.chk_4c_ChkPesVars.Value   = IIF(loc_oBO.this_lPesoVarsConta, 1, 0)
                loc_oCnt.txt_4c_Cuni.Value         = loc_oBO.this_cCuniConta
                loc_oCnt.txt_4c_Duni.Value         = loc_oBO.this_cDuniConta
                loc_oCnt.txt_4c_IClis.Value        = loc_oBO.this_cIClisConta
                loc_oCnt.txt_4c_RClis.Value        = loc_oBO.this_cRClisConta
                loc_oCnt.txt_4c_Envelope.Value     = loc_oBO.this_nEnvelopeConta
                loc_oCnt.txt_4c_Vends.Value        = loc_oBO.this_cVendsConta
                loc_oCnt.txt_4c_DVends.Value       = loc_oBO.this_cDVendsConta

                *-- faseSA (Fase Atual/Seguinte, Cliente, Funcionario, Grupo/Subgrupo)
                loc_oCnt = loc_oPg.cnt_4c_FaseSA
                loc_oCnt.txt_4c_Conta.Value           = loc_oBO.this_cClienteFaseSA
                loc_oCnt.txt_4c_Dconta.Value          = loc_oBO.this_cDClienteFaseSA
                loc_oCnt.txt_4c_Datai.Value           = ConverterParaData(loc_oBO.this_dDataiFaseSA)
                loc_oCnt.txt_4c_Dataf.Value           = ConverterParaData(loc_oBO.this_dDatafFaseSA)
                loc_oCnt.txt_4c_Nop.Value             = loc_oBO.this_nNopFaseSA
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Ordem, loc_oBO.this_nOrdemFaseSA)
                loc_oCnt.chk_4c_Tipo_material.Value   = IIF(loc_oBO.this_lTipoMaterialFaseSA, 1, 0)
                loc_oCnt.chk_4c_Chk_descricao.Value   = IIF(loc_oBO.this_lDescricaoFaseSA, 1, 0)
                loc_oCnt.txt_4c_FaseAtual.Value       = loc_oBO.this_cFaseAtualFaseSA
                loc_oCnt.chk_4c_Chk_Fase.Value        = IIF(loc_oBO.this_lAnalisarSequenciaFaseSA, 1, 0)
                loc_oCnt.txt_4c_Fase.Value            = loc_oBO.this_cFaseSeguinteFaseSA
                loc_oCnt.txt_4c_TgOps.Value           = loc_oBO.this_cTgOpsFaseSA
                loc_oCnt.txt_4c_VOpI.Value            = ConverterParaData(loc_oBO.this_dVOpIFaseSA)
                loc_oCnt.txt_4c_VOpf.Value            = ConverterParaData(loc_oBO.this_dVOpfFaseSA)
                loc_oCnt.chk_4c_Chk_vencOp.Value      = IIF(loc_oBO.this_lVencOpFaseSA, 1, 0)
                loc_oCnt.txt_4c_Grupo.Value           = loc_oBO.this_cGrupoProdutoFaseSA
                loc_oCnt.txt_4c__grupo_desc.Value     = loc_oBO.this_cDGrupoProdutoFaseSA
                loc_oCnt.txt_4c_CSgrus.Value          = loc_oBO.this_cSubgrupoFaseSA
                loc_oCnt.txt_4c_DSgrus.Value          = loc_oBO.this_cDSubgrupoFaseSA
                loc_oCnt.chk_4c_Resumo.Value          = IIF(loc_oBO.this_lResumoComposicaoFaseSA, 1, 0)
                loc_oCnt.txt_4c_Pedido.Value          = loc_oBO.this_nPedidoFaseSA
                loc_oCnt.txt_4c_CFuncs.Value          = loc_oBO.this_cCFuncionarioFaseSA
                loc_oCnt.txt_4c_DFuncs.Value          = loc_oBO.this_cDFuncionarioFaseSA
                loc_oCnt.txt_4c__ref_fornecedor.Value = loc_oBO.this_cRefFornecedorFaseSA
                THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_TpReffs, loc_oBO.this_nTpReffsFaseSA)
                *-- Opt_Foto da faseSA e CheckBox no dump (nao OptionGroup),
                *   com property NUMERICA no BO - faixa 0/1, igual na ida
                loc_oCnt.chk_4c_Opt_Foto.Value        = IIF(loc_oBO.this_nFotoFaseSA = 1, 1, 0)
                loc_oCnt.chk_4c_ChkResFuncs.Value     = IIF(loc_oBO.this_lResFuncionariosFaseSA, 1, 0)

                *-- Cnt_Periodo (periodo de encerramento - so com this_lEncerrada)
                loc_oCnt = loc_oPg.cnt_4c__Periodo
                loc_oCnt.txt_4c_DtI.Value = ConverterParaData(loc_oBO.this_dDtIEncerramento)
                loc_oCnt.txt_4c_DtF.Value = ConverterParaData(loc_oBO.this_dDtFEncerramento)

                *-- Previsao (Fase, periodo, empresa, UF)
                loc_oCnt = loc_oPg.cnt_4c_Previsao
                loc_oCnt.chk_4c_Chk_descricao.Value = IIF(loc_oBO.this_lDescricaoPrevisao, 1, 0)
                loc_oCnt.txt_4c_Grupo.Value         = loc_oBO.this_cFasePrevisao
                loc_oCnt.txt_4c__dt_inicial.Value   = ConverterParaData(loc_oBO.this_dDtInicialPrevisao)
                loc_oCnt.txt_4c__dt_final.Value     = ConverterParaData(loc_oBO.this_dDtFinalPrevisao)
                loc_oCnt.txt_4c_TgOps.Value         = loc_oBO.this_cTgOpsPrevisao
                loc_oCnt.txt_4c_Empresa.Value       = loc_oBO.this_cEmpresaPrevisao
                loc_oCnt.txt_4c_Dempresa.Value      = loc_oBO.this_cDEmpresaPrevisao
                loc_oCnt.txt_4c_Estado.Value        = loc_oBO.this_cEstadoPrevisao

                *-- Mensagem de erro: mantem a do BO espelhada no form, para
                *   os handlers dos botoes nao reexibirem uma falha antiga
                THIS.this_cMensagemErro = loc_oBO.this_cMensagemErro
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "FormSIGREPPD.BOParaForm")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - abandona a GERACAO em curso, sem apagar os filtros.
    *
    *   Em form CRUD o Cancelar abandona a edicao de um registro na Page2 de
    *   Dados. Aqui nao existe registro em edicao: o SIGREPPD tem UMA pagina,
    *   so de filtros, e o SCX legado nao declara botao de abandono nenhum -
    *   o btnReport tem Visualizar / Imprimir / Arquivos Email / Encerrar.
    *
    *   Por isso este handler NAO limpa campo nenhum: apagar os ~90 filtros
    *   que o usuario acabou de digitar (grupo, conta, produto, periodos,
    *   selecao das grades) e obriga-lo a redigitar tudo seria tirar dele o
    *   que ele nao tem como reescrever de memoria. O que o metodo descarta e
    *   o RESIDUO da tentativa anterior:
    *     - a mensagem de erro no form E no BO (senao uma falha antiga
    *       reaparece num acionamento seguinte que falhe sem preencher a
    *       propria mensagem), mais o this_lErroExibido que os handlers dos
    *       tres botoes de geracao consultam;
    *     - o estado visual da pagina, repintado pelo funil do legado
    *       (ObjGetTipoInteractiveChange = Get_Tipo.InteractiveChange), que
    *       reexibe SO o container do tipo corrente, reposiciona o bloco de
    *       Observacao e devolve o foco ao primeiro campo daquele tipo.
    *
    *   NAO fecha o form: quem fecha e o Buttons(4) (Encerrar, Cancel = .T.),
    *   a UNICA saida deste dialogo (TitleBar = 0, ControlBox = .F.) - juntar
    *   as duas coisas tiraria do usuario a chance de tentar de novo.
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oErro

        TRY
            THIS.this_cMensagemErro = ""
            IF VARTYPE(THIS.this_oRelatorio) = "O"
                THIS.this_oRelatorio.this_cMensagemErro = ""
                THIS.this_oRelatorio.this_lErroExibido  = .F.
            ENDIF

            *-- Repinta a pagina pelo funil do legado (reexibe so o container
            *   do tipo corrente e devolve o foco ao primeiro campo dele)
            THIS.ObjGetTipoInteractiveChange()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "FormSIGREPPD.BtnCancelarClick")
        ENDTRY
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


### BO (C:\4c\projeto\app\classes\SIGREPPDBO.prg):
*==============================================================================
* SIGREPPDBO.PRG
* BO do Relatorio: Analise de O.P. - em aberto / O.P. Encerrada
*
* Herda de: RelatorioBase
* Origem: SIGREPPD.SCX (frmrelatorio) - tasks\task830
*
* Este relatorio tem 17 VARIANTES (this_nTipo, o Get_Tipo do legado, seleciona
* qual container de filtros fica visivel) e cada variante imprime um FRX
* diferente - ver ObterNomeFRX(), transcrito do Do Case das PROCEDUREs
* visualizacao / impressao / documento do legado.
*
* this_lEncerrada eh o ThisForm.Flag do legado (parametro pFlag do Init):
*   .F. = "Analise de O.P." em aberto      (SigCdNec.ChkSubn = 0)
*   .T. = "Analise de O.P. Encerrada"  (SigCdNec.ChkSubn = 1) - so nesse caso o
*         periodo de encerramento (Cnt_Periodo) eh usado.
*
* CONTRATO DOS FRX (nao renomear - feedback_frx_alias_cursor_eh_contrato):
*   TmpRelat     -> cursor de dados (alias corrente no REPORT FORM)
*   dbCabecalho  -> cursor de cabecalho (os FRX citam dbCabecalho.Titulo,
*                   .SubTitulo, .SubTitulo2, .Tipo, .Tipo2, .Encerra,
*                   .lPesoReal, .llCompo, .ImpObs, .ImpVOp, .ResumoF e
*                   .ResumoFn - conferido byte a byte nos 14 .FRT)
*   imagem       -> a expressao do FRX eh Sys(2023)+backslash+alltrim(OrdImg)+
*                   '.Jpg' com Print When !Empty(OrdImg) And OrdImg#'FBRANCOS'
*
* CURSORES COMPARTILHADOS COM O FORM (grades de marcacao) - o Form cria/exibe,
* o BO le. Os nomes vivem nas properties this_cCursor* para que Form e BO
* tenham UMA fonte de verdade (evita o mismatch de nomes do Erro139):
*   this_cCursorTipoOp      <- CsOperacao do legado (grade Movimentacao)
*   this_cCursorOpPendente  <- CsOpPend   do legado (grade OP, tipos 7 e 9)
*   this_cCursorComposicao  <- CsMatPrima do legado (grade Componentes, tipo 3)
*==============================================================================

DEFINE CLASS SIGREPPDBO AS RelatorioBase

    *-- Selecao do Tipo de analise (Get_Tipo, optiongroup com 17 botoes)
    this_nTipo              = 0
    *-- Flag do legado (pFlag recebido no Init) - .T. = O.P. Encerrada
    this_lEncerrada         = .F.
    *-- ThisForm.Processou: o Form liga quando JA populou os cursores de OP
    *   em aberto (Get_Tipo.InteractiveChange dos tipos 7 e 9); PrepararDados
    *   reaproveita e desliga, igual ao legado.
    this_lProcessou         = .F.

    *-- Container Produto
    this_cProduto               = ""
    this_cDProduto              = ""
    this_cEquivalente           = ""
    this_cCdGrupoProduto        = ""
    this_cDsGrupoProduto        = ""
    this_cCdSgrupoProduto       = ""
    this_cDsSgrupoProduto       = ""
    this_nFotoProduto           = 0
    this_cLinhaProduto          = ""
    this_cColecaoProduto        = ""
    this_cPromocaoProduto       = ""
    this_cTgOpsProduto          = ""
    this_cRefFornecedorProduto  = ""

    *-- Container Geral
    this_nOrdemGeral        = 0
    this_lImpObsGeral       = .F.
    this_cTgOpsGeral        = ""

    *-- Container Cnt_Observacao (comum a todos os Tipos)
    this_nCodObs            = 0
    this_cDescObs           = ""

    *-- Container SelTpGOp
    this_cTgOpsSelTpGOp     = ""

    *-- Container Envelope
    *   Get_Envelope eh NUMERICO no SCX (Value = 0 / InputMask "999999")
    this_nEnvelope          = 0
    this_cClasseEnvelope    = ""
    this_nTipoOpEnvelope    = 0
    this_cTgOpsEnvelope     = ""
    this_cCodJob            = ""
    this_cDescJob           = ""

    *-- Container Pedido
    this_cPedido            = ""
    this_nNumeroPedido      = 0
    this_cDocumentoPedido   = ""
    this_nFotoPedido        = 0
    this_cTgOpsPedido       = ""

    *-- Container GrdGrupo (Fase + Funcionario)
    this_cFaseGrdGrupo          = ""
    this_cFuncionarioGrdGrupo   = ""
    this_cDFuncionarioGrdGrupo  = ""
    this_nQuebraGrdGrupo        = 0
    this_cTgOpsGrdGrupo         = ""

    *-- Container FSintetico (Grupo/Conta do cliente)
    this_cGrupoClienteFSintetico    = ""
    this_cContaClienteFSintetico    = ""
    this_cDContaClienteFSintetico   = ""
    this_cPedidoFSintetico          = ""
    this_dDtInicialFSintetico       = {}
    this_dDtFinalFSintetico         = {}
    this_nNumeroFSintetico          = 0
    this_cClasseFSintetico          = ""
    this_cProdutoFSintetico         = ""
    this_cDProdutoFSintetico        = ""
    this_nTpProFSintetico           = 0
    this_nOrdemFSintetico           = 0
    this_cTgOpsFSintetico           = ""

    *-- Container Resumo (Fase)
    this_lQuebraOpResumo    = .F.
    this_cTgOpsResumo       = ""
    this_cFaseResumo        = ""
    this_cProdutoResumo     = ""
    this_cDProdutoResumo    = ""

    *-- Container Conta (Grupo/Conta do cliente, periodos, vendedor)
    this_cGrupoConta        = ""
    this_cContaConta        = ""
    this_cDContaConta       = ""
    this_cDocumentoConta    = ""
    this_nCompoConta        = 0
    this_nFotoConta         = 0
    this_lPesoRealConta     = .F.
    this_nOrdemConta        = 0
    this_dDataiConta        = {}
    this_dDatafConta        = {}
    this_dVOpIConta         = {}
    this_dVOpfConta         = {}
    this_cTgOpsConta        = ""
    this_cProdutoConta      = ""
    this_cDProdutoConta     = ""
    this_lPesoVarsConta     = .F.
    this_cCuniConta         = ""
    this_cDuniConta         = ""
    this_cIClisConta        = ""
    this_cRClisConta        = ""
    *   Conta.Get_Envelope tambem eh NUMERICO no SCX
    this_nEnvelopeConta     = 0
    this_cVendsConta        = ""
    this_cDVendsConta       = ""

    *-- Container faseSA (Fase Atual/Seguinte, Cliente, Funcionario, Grupo
    *   e Subgrupo de Produto)
    this_cClienteFaseSA             = ""
    this_cDClienteFaseSA            = ""
    this_dDataiFaseSA               = {}
    this_dDatafFaseSA               = {}
    this_nNopFaseSA                 = 0
    this_nOrdemFaseSA               = 0
    this_lTipoMaterialFaseSA        = .F.
    this_lDescricaoFaseSA           = .F.
    this_cFaseAtualFaseSA           = ""
    this_lAnalisarSequenciaFaseSA   = .F.
    this_cFaseSeguinteFaseSA        = ""
    this_cTgOpsFaseSA               = ""
    this_dVOpIFaseSA                = {}
    this_dVOpfFaseSA                = {}
    this_lVencOpFaseSA              = .F.
    this_cGrupoProdutoFaseSA        = ""
    this_cDGrupoProdutoFaseSA       = ""
    this_cSubgrupoFaseSA            = ""
    this_cDSubgrupoFaseSA           = ""
    this_lResumoComposicaoFaseSA    = .F.
    *   faseSA.getPedido eh NUMERICO no SCX (comparado com TmpRelat.Numes n(6))
    this_nPedidoFaseSA              = 0
    this_cCFuncionarioFaseSA        = ""
    this_cDFuncionarioFaseSA        = ""
    this_cRefFornecedorFaseSA       = ""
    this_nTpReffsFaseSA             = 0
    *   faseSA.Opt_Foto eh CheckBox (Value numerico 0/1) - o legado compara
    *   "If lnFoto = 1", entao a property NAO pode ser logica
    this_nFotoFaseSA                = 0
    this_lResFuncionariosFaseSA     = .F.

    *-- Container Cnt_Periodo (visivel so quando this_lEncerrada = .T.)
    this_dDtIEncerramento   = {}
    this_dDtFEncerramento   = {}

    *-- Container Previsao (Fase, periodo, empresa, UF)
    this_lDescricaoPrevisao = .F.
    this_cFasePrevisao      = ""
    this_dDtInicialPrevisao = {}
    this_dDtFinalPrevisao   = {}
    this_cTgOpsPrevisao     = ""
    this_cEmpresaPrevisao   = ""
    this_cDEmpresaPrevisao  = ""
    this_cEstadoPrevisao    = ""

    *-- Cursores compartilhados com o Form (grades de marcacao)
    this_cCursorTipoOp      = "cursor_4c_TipoOp"
    this_cCursorOpPendente  = "cursor_4c_OpPendente"
    this_cCursorComposicao  = "cursor_4c_Composicao"
    *-- Cursor de tipos de geracao de OP a que o usuario tem acesso
    this_cCursorTgOps       = "cursor_4c_TgOpsAcesso"

    *-- CONTRATO DOS FRX: nomes fixos, nao renomear
    this_cCursorDados       = "TmpRelat"
    this_cCursorCabecalho   = "dbCabecalho"
    *-- Preenchido por ObterNomeFRX() a cada Visualizar/Imprimir
    this_cArquivoRelatorio  = ""

    *-- Diagnostico/estado
    this_lErroExibido       = .F.

    *--------------------------------------------------------------------------
    * Init - Construtor do BO
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigPdMvf"
            THIS.this_cCampoChave = "Nops"
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro("Erro ao inicializar SIGREPPDBO:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Equivalente da PROCEDURE processamento do legado.
    *
    * Monta TmpRelat (dados) e dbCabecalho (cabecalho) percorrendo as OPs
    * em aberto ou encerradas e delegando para o Tratar* do Tipo selecionado,
    * exatamente como o Do Case do legado.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro, loc_oProg, loc_cOperacao, loc_cServico
        LOCAL loc_dEncerra, loc_dIniEnc, loc_dFimEnc, loc_lEnvelope, loc_lSelOp
        LOCAL loc_nTipo, loc_nTipo2, loc_nEnv, loc_nOpEnv, loc_nNumOp
        LOCAL loc_cGCliente, loc_cCCliente, loc_cFasePrev, loc_cGrp, loc_cCta
        LOCAL loc_cOpCompara, loc_lAbortar, loc_cExatoOrig, loc_cDeletedOrig

        loc_lSucesso = .F.
        loc_lAbortar = .F.
        loc_oProg    = .NULL.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        *-- SET EXACT OFF durante todo o processamento, restaurado no FINALLY.
        *   O algoritmo do legado depende de SEEK com chave PARCIAL em tags
        *   compostas de TmpRelat (ex.: Seek(lcOp + lcSeq) na tag NopSeq, que eh
        *   Op + Sequencia + Iclis). Com o SET EXACT ON global do config.prg o
        *   SEEK exige a chave INTEIRA e devolve .F. sempre - sem erro e sem log
        *   - entao a deduplicacao falha e o relatorio sai com linhas repetidas
        *   em vez de agrupadas (Erro23 / feedback_index_composto_seek_parcial).
        *   SEEK eh avaliado no comando, por isso salvar/restaurar em volta da
        *   regiao resolve (ao contrario de SET KEY, que eh avaliado na
        *   navegacao e nao admite esse remedio).
        loc_cExatoOrig = SET("EXACT")

        *-- SET DELETED ON pelo mesmo motivo, mas aqui SEM restaurar depois: o
        *   config.prg liga DELETED na sessao 1, porem form com DataSession = 2
        *   nasce com os SETs no DEFAULT do VFP (medido: deleted=OFF) e o
        *   FormBase so repoe DATE/CENTURY. Sem DELETED ON, os
        *   "DELETE FROM TmpRelat" dos filtros do Tipo 10 (pedido, funcionario,
        *   cliente, ref. fornecedor) marcam a linha e ela CONTINUA saindo no
        *   relatorio - filtro sem efeito, sem erro nenhum.
        *   NAO restaurar eh proposital: o REPORT FORM roda DEPOIS de
        *   PrepararDados, entao devolver o DELETED para OFF no fim daqui
        *   reexporia justamente as linhas que acabaram de ser filtradas. ON eh
        *   o estado que o config.prg define para a aplicacao.
        loc_cDeletedOrig = SET("DELETED")
        SET DELETED ON

        TRY
            SET EXACT OFF
            loc_nTipo  = THIS.this_nTipo
            loc_nTipo2 = 0

            *-- Filtros usados direto no laco (legado: variaveis locais do topo
            *   da PROCEDURE processamento)
            loc_cGCliente = ALLTRIM(THIS.this_cGrupoConta)
            loc_cCCliente = ALLTRIM(THIS.this_cContaConta)
            loc_nOpEnv    = THIS.this_nEnvelope
            loc_cFasePrev = ALLTRIM(THIS.this_cFasePrevisao)
            loc_cGrp      = ALLTRIM(THIS.this_cFaseGrdGrupo)
            loc_cCta      = ALLTRIM(THIS.this_cFuncionarioGrdGrupo)

            *-- Periodo de encerramento (so vale quando this_lEncerrada = .T.)
            loc_dIniEnc = fDtoSQL(THIS.this_dDtIEncerramento)
            loc_dFimEnc = fDtoSQL(THIS.this_dDtFEncerramento, "23:59:59")

            THIS.CriarCursorRelatorio()
            THIS.CopiarImagemBranca()

            IF !THIS.CarregarCadastrosBase()
                loc_lAbortar = .T.
            ENDIF

            IF !loc_lAbortar
                loc_cOperacao = ALLTRIM(NVL(cursor_4c_CdPam.DoppPads, ""))
                loc_cServico  = ALLTRIM(NVL(cursor_4c_CdPam.DoppServs, ""))

                IF !THIS.CarregarOpsPendentes(loc_cOperacao, loc_cServico)
                    loc_lAbortar = .T.
                ENDIF
            ENDIF

            IF !loc_lAbortar
                *-- Promocao (Tipo 3): lista de produtos da promocao informada
                THIS.FecharCursor("cursor_4c_Promocao")
                IF loc_nTipo = 3 AND !EMPTY(THIS.this_cPromocaoProduto)
                    IF THIS.ExecutarSQL("SELECT Cpros FROM SigPrPmi WHERE Promos = " + ;
                            EscaparSQL(ALLTRIM(THIS.this_cPromocaoProduto)), ;
                            "cursor_4c_Promocao", "cursor_4c_Promocao") < 0
                        loc_lAbortar = .T.
                    ELSE
                        SELECT cursor_4c_Promocao
                        INDEX ON Cpros TAG Cpros
                    ENDIF
                ELSE
                    CREATE CURSOR cursor_4c_Promocao (Cpros c(14))
                    SELECT cursor_4c_Promocao
                    INDEX ON Cpros TAG Cpros
                ENDIF
            ENDIF

            IF !loc_lAbortar
                *-- OPs marcadas na grade (tipos 7 e 9)
                loc_lSelOp = .F.
                THIS.FecharCursor("cursor_4c_NopSel")
                IF INLIST(loc_nTipo, 7, 9) AND USED(THIS.this_cCursorOpPendente)
                    SELECT Nops FROM (THIS.this_cCursorOpPendente) ;
                        WHERE Marca = 1 INTO CURSOR cursor_4c_NopSel READWRITE
                    SELECT cursor_4c_NopSel
                    INDEX ON Nops TAG Nops
                    loc_lSelOp = (RECCOUNT("cursor_4c_NopSel") > 0)
                ELSE
                    CREATE CURSOR cursor_4c_NopSel (Nops n(10))
                    SELECT cursor_4c_NopSel
                    INDEX ON Nops TAG Nops
                ENDIF

                *-- Datas de encerramento das OPs (so no modo Encerrada)
                THIS.FecharCursor("cursor_4c_Mfas")
                IF THIS.this_lEncerrada
                    IF THIS.ExecutarSQL("SELECT Nops, MAX(Datas) AS Datas FROM SigPdMvf GROUP BY Nops", ;
                            "cursor_4c_Mfas", "cursor_4c_Mfas") < 0
                        loc_lAbortar = .T.
                    ELSE
                        SELECT cursor_4c_Mfas
                        INDEX ON Nops TAG Nops
                    ENDIF
                ENDIF
            ENDIF

            IF !loc_lAbortar
                IF !THIS.EmModoHeadless()
                    loc_oProg = CREATEOBJECT("fwprogressbar", ;
                        "Processando Dados das OPs...", RECCOUNT("cursor_4c_OpPend"))
                    IF VARTYPE(loc_oProg) = "O"
                        loc_oProg.Show()
                    ENDIF
                ENDIF

                SELECT cursor_4c_OpPend
                SCAN
                    IF VARTYPE(loc_oProg) = "O"
                        loc_oProg.Update(.T.)
                    ENDIF

                    loc_dEncerra = {}

                    IF THIS.this_lEncerrada
                        IF !SEEK(cursor_4c_OpPend.Numps, "cursor_4c_Mfas", "Nops")
                            LOOP
                        ENDIF
                        IF !BETWEEN(NVL(cursor_4c_Mfas.Datas, {}), loc_dIniEnc, loc_dFimEnc)
                            LOOP
                        ENDIF
                        loc_dEncerra = ConverterParaData(cursor_4c_Mfas.Datas)
                    ENDIF

                    *-- Movimentacao de fase da OP corrente
                    THIS.FecharCursor("cursor_4c_PdMvf")
                    IF THIS.ExecutarSQL("SELECT Nops, cIdChaves, Emps, Dopps, Numps, GrupoOs, Pesos, Qtds, " + ;
                            "ContaOs, GrupoDs, ContaDs, Nenvs, CodPds, Datas, Ordems " + ;
                            "FROM SigPdMvf WHERE Nops = " + FormatarNumeroSQL(cursor_4c_OpPend.Numps, 0) + ;
                            " ORDER BY cIdChaves DESC", "cursor_4c_PdMvf", "cursor_4c_PdMvf") < 0
                        EXIT
                    ENDIF
                    IF RECCOUNT("cursor_4c_PdMvf") = 0
                        LOOP
                    ENDIF

                    loc_cOpCompara = IIF(ALLTRIM(cursor_4c_OpPend.Dopps) == loc_cOperacao, ;
                                         loc_cOperacao, loc_cServico)

                    =SEEK(cursor_4c_PdMvf.Dopps, "cursor_4c_CdOpd", "Dopps")
                    SELECT cursor_4c_CdOpd
                    loc_lEnvelope = (ALLTRIM(NVL(cursor_4c_CdOpd.Nivels, "")) != loc_cOpCompara) ;
                                    OR (NVL(cursor_4c_CdOpd.ChkDests, 0) = 1)

                    DO CASE
                        CASE loc_nTipo = 1      && Cliente
                            THIS.TratarCliente(loc_lEnvelope, loc_dEncerra)

                        CASE loc_nTipo = 2      && Pedido
                            THIS.TratarPedido(loc_lEnvelope, loc_dEncerra)

                        CASE loc_nTipo = 3      && Produto
                            THIS.TratarPedido(loc_lEnvelope, loc_dEncerra)

                        CASE loc_nTipo = 4      && Previsao
                            THIS.TratarOutros(loc_dEncerra)

                        CASE loc_nTipo = 5      && Funcionario
                            IF (EMPTY(loc_cGCliente) OR ALLTRIM(cursor_4c_PdMvf.GrupoDs) == loc_cGCliente) AND ;
                               (EMPTY(loc_cCCliente) OR ALLTRIM(cursor_4c_PdMvf.ContaDs) == loc_cCCliente)
                                THIS.TratarOutros(loc_dEncerra)
                            ENDIF

                        CASE loc_nTipo = 6      && Envelope
                            loc_nEnv = cursor_4c_PdMvf.Nenvs
                            IF cursor_4c_PdMvf.Nenvs = cursor_4c_PdMvf.Nops
                                loc_nEnv = cursor_4c_PdMvf.Numps
                            ENDIF
                            IF loc_nEnv = loc_nOpEnv OR loc_nOpEnv = 0
                                THIS.IncluirTmp(loc_nTipo, loc_lEnvelope, loc_dEncerra)
                            ENDIF

                        CASE loc_nTipo = 7      && OP
                            loc_nTipo2 = THIS.this_nTipoOpEnvelope
                            loc_nNumOp = INT(cursor_4c_PdMvf.Nops / 10000)
                            IF loc_nNumOp = loc_nOpEnv OR loc_nOpEnv = 0
                                IF !loc_lSelOp OR SEEK(loc_nNumOp, "cursor_4c_NopSel", "Nops")
                                    THIS.TratarOutros(loc_dEncerra)
                                ENDIF
                            ENDIF

                        CASE loc_nTipo = 8      && Geral
                            THIS.IncluirTmp(loc_nTipo, loc_lEnvelope, loc_dEncerra)
                            loc_nTipo2 = THIS.this_nOrdemGeral

                        CASE loc_nTipo = 9      && Fase Sintetico
                            loc_nTipo2 = THIS.this_nOrdemFSintetico
                            loc_nNumOp = INT(cursor_4c_PdMvf.Nops / 10000)
                            IF !loc_lSelOp OR SEEK(loc_nNumOp, "cursor_4c_NopSel", "Nops")
                                THIS.TratarFaseSintetico(loc_dEncerra)
                            ENDIF

                        CASE loc_nTipo = 10     && Fase Analitico
                            THIS.TratarFaseAnalitico(loc_dEncerra)

                        CASE loc_nTipo = 11     && Data Entrega do Pedido
                            IF EMPTY(loc_cFasePrev) OR ALLTRIM(cursor_4c_PdMvf.GrupoDs) == loc_cFasePrev
                                THIS.TratarEntrega(loc_dEncerra)
                            ENDIF

                        CASE loc_nTipo = 12     && Resumo de Produtos
                            THIS.TratarOutros(loc_dEncerra)

                        CASE loc_nTipo = 13     && Resumo de Pedras
                            THIS.TratarPedra()

                        CASE loc_nTipo = 14     && Por OP Sintetico
                            THIS.IncluirTmp(loc_nTipo, .F., {})

                        CASE loc_nTipo = 15     && Grande Grupo
                            IF (EMPTY(loc_cGrp) OR ALLTRIM(cursor_4c_PdMvf.GrupoDs) == loc_cGrp) AND ;
                               (EMPTY(loc_cCta) OR ALLTRIM(cursor_4c_PdMvf.ContaDs) == loc_cCta)
                                THIS.TratarGrandeGrupo()
                            ENDIF

                        CASE loc_nTipo = 16     && Resumo de Material Agregado
                            IF (EMPTY(loc_cGrp) OR ALLTRIM(cursor_4c_PdMvf.GrupoDs) == loc_cGrp) AND ;
                               (EMPTY(loc_cCta) OR ALLTRIM(cursor_4c_PdMvf.ContaDs) == loc_cCta)
                                THIS.TratarGrandeGrupo()
                            ENDIF

                        CASE loc_nTipo = 17     && Data Entrega do Pedido (Conserto)
                            IF EMPTY(loc_cFasePrev) OR ALLTRIM(cursor_4c_PdMvf.GrupoDs) == loc_cFasePrev
                                THIS.TratarEntregaConserto(loc_dEncerra)
                            ENDIF
                    ENDCASE

                    SELECT cursor_4c_OpPend
                ENDSCAN

                IF VARTYPE(loc_oProg) = "O"
                    loc_oProg.Complete(.T.)
                    loc_oProg.Release()
                    loc_oProg = .NULL.
                ENDIF

                *-- Cabecalho, ordenacao, totais e filtros finais
                THIS.MontarCabecalho(loc_nTipo, loc_nTipo2, loc_dIniEnc, loc_dFimEnc)
                THIS.AplicarFiltrosFaseAnalitico(loc_nTipo)

                SELECT (THIS.this_cCursorDados)
                GO TOP
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            IF VARTYPE(loc_oProg) = "O"
                loc_oProg.Release()
            ENDIF
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_lErroExibido  = .T.
            MsgErro("Erro ao preparar dados do relat" + CHR(243) + "rio:" + CHR(13) + ;
                    "Erro: " + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro")
        FINALLY
            IF loc_cExatoOrig == "ON"
                SET EXACT ON
            ELSE
                SET EXACT OFF
            ENDIF
            *-- loc_cDeletedOrig fica registrado so para diagnostico: DELETED
            *   permanece ON de proposito (ver comentario no topo do metodo)
            IF loc_cDeletedOrig == "OFF"
                SET DELETED ON
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarCursorRelatorio - Create Cursor TmpRelat + os 25 indices do legado.
    * Estrutura e tags transcritas LITERALMENTE da PROCEDURE processamento:
    * cada Tratar*/MontarCabecalho faz SET ORDER TO numa dessas tags, entao
    * perder uma tag quebra o Seek() de deduplicacao e duplica linhas.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarCursorRelatorio()
        THIS.FecharCursor(THIS.this_cCursorDados)

        CREATE CURSOR TmpRelat (Tipo n(2), Tipo2 n(1), Op c(6), Sequencia c(4), Fase c(10), ;
            Peso n(12,3), Qtde n(12,3), CPros c(14), Envelope n(10), Data t, IClis c(10), ;
            RClis c(40), Prevs d, Dopes c(20), Numes n(6), Grupos c(10), Contas c(10), ;
            Unids c(3), CFuncs c(10), DFuncs c(30), PercPeso n(7,2), PercQtde n(7,2), ;
            Linhas c(10), QtConsumo n(6), Colecoes c(10), Reffs c(40), Notas c(6), ;
            DtEncerra d, Classis c(12), PrazoEnts d, dpros c(40), dFase c(30), Nivel n(1), ;
            Obses M, DtEmis D, Mats c(14), cProEqs c(14), Ordimg c(15), Abrevs c(3), ;
            ndias n(6), PFase c(10), pDfase c(30), CodCors c(4), Mercs c(3), dMercs c(30), ;
            Qtd1s n(12,3), cUnis c(3), Qtd2s n(12,3), cUniPs c(3), QtOps n(6), Compos m, ;
            DesCols c(40), MatPrincs c(14), CodTams c(4))

        SELECT TmpRelat
        INDEX ON Op TAG Op
        INDEX ON DTOS(Prevs) + Op + Sequencia TAG PrevOp
        INDEX ON DTOS(Prevs) + Op + Sequencia + Cpros + CodTams TAG PrevOpPrTm
        INDEX ON Op + DTOS(Prevs) TAG OpPrev
        INDEX ON Fase + cFuncs + Op + Sequencia + Cpros TAG OpCpro
        INDEX ON Fase + cFuncs + cProEqs + Cpros + Op + Sequencia TAG OpCproEq
        INDEX ON Op + Sequencia + Iclis TAG NopSeq
        INDEX ON Op + Sequencia + Iclis + Cpros + CodTams TAG NopPrTm
        INDEX ON Op + Fase + Sequencia TAG OpFase
        INDEX ON MatPrincs + Fase TAG Fase
        INDEX ON Fase + STR(Envelope) TAG FaseEnv
        INDEX ON Envelope TAG Envelope
        INDEX ON Cpros TAG cpros
        INDEX ON STR(Tipo,2) + pFase + Fase + Classis + Op + Sequencia + STR(Tipo2,1) + Iclis TAG FaseOP
        INDEX ON STR(Tipo,2) + pFase + Fase + Classis + DTOS(Prevs) + Iclis + Cpros + Op + Sequencia + STR(Tipo2,1) TAG FaseAn
        INDEX ON STR(Tipo,2) + pFase + Fase + Classis + DTOS(Prevs) + Dopes + Op + Sequencia + STR(Tipo2,1) TAG FaseAn2
        INDEX ON STR(Tipo,2) + pFase + Fase + cfuncs + Iclis + cpros + STR(Tipo2,1) TAG FaseAn3
        INDEX ON STR(Tipo,2) + Op + Fase + cfuncs + Sequencia TAG FaseAn4
        INDEX ON Fase + STR(Nivel,1) + Cfuncs + Cpros TAG Pedra
        INDEX ON Fase + cFuncs + STR(Nivel,1) + Op + Sequencia + Mats + Cpros TAG PedraQ
        INDEX ON STR(Tipo,2) + Fase + cFuncs + Mercs + cUnis + cUniPs TAG GrdGrupo
        INDEX ON STR(Tipo,2) + Fase + cFuncs + Cpros TAG ResumoMat
        INDEX ON Dopes + STR(Numes,6) + Op + Sequencia + Cpros TAG Pedido
        INDEX ON MatPrincs + Dopes TAG MatDescFas
    ENDPROC

    *--------------------------------------------------------------------------
    * CopiarImagemBranca - Equivalente do bloco "Criacao da Imagem em Branco"
    * do legado. O legado le BrJpg.JPG da pasta do banco e grava
    * Sys(2023)\FBRANCOS.JPG; aqui o arquivo vem de vbmp\brjpg.jpg.
    * COPY FILE no lugar do Append Memo/Copy Memo: o resultado em disco eh o
    * mesmo e nao precisa do cursor crBranco intermediario.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CopiarImagemBranca()
        LOCAL loc_cOrigem, loc_cDestino

        loc_cOrigem  = gc_4c_CaminhoIcones + "brjpg.jpg"
        loc_cDestino = ADDBS(SYS(2023)) + "FBRANCOS.JPG"

        IF FILE(loc_cOrigem)
            SET SAFETY OFF
            COPY FILE (loc_cOrigem) TO (loc_cDestino)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarCadastrosBase - Cursores de apoio que o legado monta no Init do
    * form (crSigCdPam/Pac/Ope/Opd/Gcr/Grp/Gpr/Cli/Cls). Tanto o Form (grades
    * e lookups) quanto os Tratar* deste BO dependem deles, por isso eh PUBLIC
    * (regra #51 - metodo chamado de fora nunca pode ser PROTECTED).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarCadastrosBase()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        THIS.FecharCursor("cursor_4c_CdPam")
        IF THIS.ExecutarSQL("SELECT CGruEstPs, DoppPads, DoppServs, MascNums, DivOps, " + ;
                "TpInstalas, Ouros, OpConsljs FROM SigCdPam", ;
                "cursor_4c_CdPam", "cursor_4c_CdPam") >= 0

            THIS.FecharCursor("cursor_4c_CdPac")
            IF THIS.ExecutarSQL("SELECT acroppds FROM SigCdPac", ;
                    "cursor_4c_CdPac", "cursor_4c_CdPac") >= 0

                THIS.FecharCursor("cursor_4c_CdOpe")
                IF THIS.ExecutarSQL("SELECT Dopes, Globalizas, Servicos, Abrevs FROM SigCdOpe", ;
                        "cursor_4c_CdOpe", "cursor_4c_CdOpe") >= 0
                    SELECT cursor_4c_CdOpe
                    INDEX ON Dopes TAG Dopes

                    THIS.FecharCursor("cursor_4c_CdOpd")
                    IF THIS.ExecutarSQL("SELECT Dopps, Nivels, CravCers, GrComps, SepPedras, " + ;
                            "Origems, Destinos, EstOrigs, EstDests, ChkDests FROM SigCdOpd", ;
                            "cursor_4c_CdOpd", "cursor_4c_CdOpd") >= 0
                        SELECT cursor_4c_CdOpd
                        INDEX ON Dopps TAG Dopps

                        loc_lSucesso = THIS.CarregarCadastrosBase2()
                    ENDIF
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarCadastrosBase2 - Segunda metade de CarregarCadastrosBase.
    * Dividido em dois metodos apenas para nao empilhar 9 IFs aninhados
    * (VFP9 compila, mas o bloco fica ilegivel); a ordem e as queries sao as
    * mesmas do Init do legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarCadastrosBase2()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        THIS.FecharCursor("cursor_4c_CdGcr")
        IF THIS.ExecutarSQL("SELECT Codigos, Descrs, OsAlfuns FROM SigCdGcr WHERE GerBals = 1", ;
                "cursor_4c_CdGcr", "cursor_4c_CdGcr") >= 0
            SELECT cursor_4c_CdGcr
            INDEX ON Codigos TAG Codigos
            INDEX ON Descrs TAG Descrs

            THIS.FecharCursor("cursor_4c_CdGrp")
            IF THIS.ExecutarSQL("SELECT Cgrus, SemiAcabs, Mercs, CEstoqs, ImpOps, DGrus FROM SigCdGrp", ;
                    "cursor_4c_CdGrp", "cursor_4c_CdGrp") >= 0
                SELECT cursor_4c_CdGrp
                INDEX ON Cgrus TAG Cgrus

                THIS.FecharCursor("cursor_4c_CdGpr")
                IF THIS.ExecutarSQL("SELECT Codigos, Descs, MatPrincs FROM SigCdGpr", ;
                        "cursor_4c_CdGpr", "cursor_4c_CdGpr") >= 0
                    SELECT cursor_4c_CdGpr
                    INDEX ON Codigos TAG Codigos

                    THIS.FecharCursor("cursor_4c_CdCli")
                    IF THIS.ExecutarSQL("SELECT IClis, RClis, GruProds, Inativas FROM SigCdCli " + ;
                            "WHERE GerBals = 1", "cursor_4c_CdCli", "cursor_4c_CdCli") >= 0
                        SELECT cursor_4c_CdCli
                        INDEX ON IClis TAG BalCodigo
                        INDEX ON RClis TAG BalNome
                        INDEX ON IClis TAG Iclis
                        INDEX ON RClis TAG Rclis

                        THIS.FecharCursor("cursor_4c_CdCls")
                        IF THIS.ExecutarSQL("SELECT a.Cods, a.Descs, b.CGrus FROM SigCdCls a " + ;
                                "LEFT JOIN SigCdCla b ON a.Cods = b.Cods", ;
                                "cursor_4c_CdCls", "cursor_4c_CdCls") >= 0
                            SELECT cursor_4c_CdCls
                            INDEX ON Cods + CGrus TAG Cods
                            UPDATE cursor_4c_CdCls SET CGrus = "" WHERE ISNULL(CGrus)
                            GO TOP IN cursor_4c_CdCls
                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarCursorTipoOp - Monta a grade "Movimentacao" (CsOperacao do
    * legado): as operacoes de producao com uma coluna Marca para o usuario
    * marcar. Chamado pelo Form (PUBLIC - regra #51).
    *   Select 0 as Marca, Abrevs, Dopes From CrSigCdOpe
    *    Where Globalizas in(1,2) Or Servicos in(1,2) Into Cursor CsOperacao
    *--------------------------------------------------------------------------
    PROCEDURE CarregarCursorTipoOp()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF !USED("cursor_4c_CdOpe")
            IF !THIS.CarregarCadastrosBase()
                RETURN .F.
            ENDIF
        ENDIF

        THIS.FecharCursor(THIS.this_cCursorTipoOp)
        SELECT 0 AS Marca, Abrevs, Dopes FROM cursor_4c_CdOpe ;
            WHERE INLIST(Globalizas, 1, 2) OR INLIST(Servicos, 1, 2) ;
            INTO CURSOR (THIS.this_cCursorTipoOp) READWRITE
        SELECT (THIS.this_cCursorTipoOp)
        INDEX ON Dopes TAG dopes
        GO TOP
        loc_lSucesso = .T.

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarTiposGeracaoOp - Tipos de Geracao de OP a que o usuario logado
    * tem acesso (bloco "Checa os acessos de tipo de producao" do Init legado:
    * SigInTgo filtrado por fChecaAcesso('SIGPRGLOT', <codigo>)).
    * Chamado pelo Form (PUBLIC - regra #51).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarTiposGeracaoOp()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        THIS.FecharCursor("cursor_4c_TgOpsTodos")
        IF THIS.ExecutarSQL("SELECT 0 AS Acesso, Codigos, Descs FROM SigInTgo", ;
                "cursor_4c_TgOpsTodos", "cursor_4c_TgOpsTodos") >= 0
            SELECT cursor_4c_TgOpsTodos
            SCAN
                IF fChecaAcesso("SIGPRGLOT", ALLTRIM(cursor_4c_TgOpsTodos.Codigos))
                    REPLACE Acesso WITH 1 IN cursor_4c_TgOpsTodos
                ENDIF
            ENDSCAN

            THIS.FecharCursor(THIS.this_cCursorTgOps)
            SELECT Codigos, Descs FROM cursor_4c_TgOpsTodos WHERE Acesso = 1 ;
                INTO CURSOR (THIS.this_cCursorTgOps) READWRITE
            SELECT (THIS.this_cCursorTgOps)
            INDEX ON Codigos TAG Codigos
            GO TOP
            THIS.FecharCursor("cursor_4c_TgOpsTodos")
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarOpsSelecionaveis - Monta a grade de OP (CsOpPend do legado) que
    * os Tipos 7 (OP) e 9 (Fase Sintetico) exibem para o usuario marcar.
    * Transcrito do Get_Tipo.InteractiveChange: agrupa Int(Numps/10000) das
    * OPs em aberto ou encerradas. Deixa this_lProcessou ligado para PrepararDados
    * reaproveitar os cursores, como o legado faz. PUBLIC (regra #51).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarOpsSelecionaveis()
        LOCAL loc_lSucesso, loc_cOperacao, loc_cServico

        loc_lSucesso = .F.

        IF !USED("cursor_4c_CdPam")
            IF !THIS.CarregarCadastrosBase()
                RETURN .F.
            ENDIF
        ENDIF

        loc_cOperacao = ALLTRIM(NVL(cursor_4c_CdPam.DoppPads, ""))
        loc_cServico  = ALLTRIM(NVL(cursor_4c_CdPam.DoppServs, ""))

        IF THIS.CarregarNecessidades(loc_cOperacao, loc_cServico)
            THIS.FecharCursor(THIS.this_cCursorOpPendente)
            SELECT 0 AS Marca, INT(Numps / 10000) AS Nops ;
                FROM cursor_4c_OpPend1 GROUP BY 2 ;
                UNION ALL ;
                SELECT 0 AS Marca, INT(Numps / 10000) AS Nops ;
                FROM cursor_4c_OpPend2 GROUP BY 2 ;
                INTO CURSOR (THIS.this_cCursorOpPendente) READWRITE
            SELECT (THIS.this_cCursorOpPendente)
            GO TOP
            *-- o legado liga Processou aqui para o processamento nao repetir
            *   as duas consultas a SigCdNec
            THIS.this_lProcessou = .T.
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarNecessidades - As duas consultas a SigCdNec (operacao padrao e
    * operacao de servico) que alimentam cursor_4c_OpPend1/2.
    *   Where EmpDNps BetWeen '<empresa><dopp>0000000000'
    *                     And '<empresa><dopp>9999999999' And ChkSubn = <flag>
    * ChkSubn eh coluna bit: comparar com 1/0, nunca com .T./.F. (regra #13).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarNecessidades(par_cOperacao, par_cServico)
        LOCAL loc_lSucesso, loc_cEmpresa, loc_cFlag, loc_cSQL

        loc_lSucesso = .F.
        loc_cEmpresa = go_4c_Sistema.cCodEmpresa
        loc_cFlag    = IIF(THIS.this_lEncerrada, "1", "0")

        loc_cSQL = "SELECT Numps, Dopps, cIdChaves FROM SigCdNec " + ;
                   " WHERE EmpDNps BETWEEN " + ;
                   EscaparSQL(loc_cEmpresa + par_cOperacao + STR(0, 10)) + " AND " + ;
                   EscaparSQL(loc_cEmpresa + par_cOperacao + "9999999999") + ;
                   "   AND ChkSubn = " + loc_cFlag + ;
                   " ORDER BY Numps, Dopps, cIdChaves"

        THIS.FecharCursor("cursor_4c_OpPend1")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPend1", "cursor_4c_OpPend1") >= 0
            loc_cSQL = "SELECT Numps, Dopps, cIdChaves FROM SigCdNec " + ;
                       " WHERE EmpDNps BETWEEN " + ;
                       EscaparSQL(loc_cEmpresa + par_cServico + STR(0, 10)) + " AND " + ;
                       EscaparSQL(loc_cEmpresa + par_cServico + "9999999999") + ;
                       "   AND ChkSubn = " + loc_cFlag + ;
                       " ORDER BY Numps, Dopps, cIdChaves"

            THIS.FecharCursor("cursor_4c_OpPend2")
            IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPend2", "cursor_4c_OpPend2") >= 0
                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarOpsPendentes - Une cursor_4c_OpPend1 + cursor_4c_OpPend2 em
    * cursor_4c_OpPend (OpPendente do legado), que eh o laco principal de
    * PrepararDados. Respeita this_lProcessou: se o Form ja consultou
    * SigCdNec (tipos 7 e 9), reaproveita e desliga a flag, como o legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarOpsPendentes(par_cOperacao, par_cServico)
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF THIS.this_lProcessou AND USED("cursor_4c_OpPend1") AND USED("cursor_4c_OpPend2")
            loc_lSucesso = .T.
        ELSE
            loc_lSucesso = THIS.CarregarNecessidades(par_cOperacao, par_cServico)
        ENDIF
        THIS.this_lProcessou = .F.

        IF loc_lSucesso
            THIS.FecharCursor("cursor_4c_OpPend")
            SELECT Numps, Dopps FROM cursor_4c_OpPend1 ;
                UNION ALL ;
                SELECT Numps, Dopps FROM cursor_4c_OpPend2 ;
                INTO CURSOR cursor_4c_OpPend READWRITE
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * IncluirTmp - PROCEDURE incluitmp do legado.
    * Usada pelos Tipos 6 (Envelope), 8 (Geral) e 14 (Por OP Sintetico).
    * No legado lcChave eh sempre 'lcOp + lcSeq' com a tag NopSeq (o ramo que
    * definia 'lnEnv'/tag Envelope eh imediatamente sobrescrito pelo proprio
    * legado); o Tipo 14 nao usa lcChave - tem ramo proprio na tag Pedido.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE IncluirTmp(par_nTipo, par_lEnvelope, par_dEncerra)
        LOCAL loc_nTipo, loc_cTpGOps, loc_nCodObs, loc_cPedido, loc_nCodigo
        LOCAL loc_cOp, loc_cSeq, loc_nEnv, loc_nQtde, loc_nMarcado, loc_nDia
        LOCAL loc_cConta, loc_cSQL, loc_nPeso, loc_nQtdeGrav

        loc_nTipo    = par_nTipo
        loc_nCodObs  = THIS.this_nCodObs
        loc_cPedido  = ALLTRIM(THIS.this_cPedido)
        loc_nCodigo  = THIS.this_nNumeroPedido
        loc_cTpGOps  = ""

        DO CASE
            CASE loc_nTipo = 6
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsEnvelope)
            CASE loc_nTipo = 8
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsGeral)
            CASE loc_nTipo = 14
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsPedido)
        ENDCASE

        SELECT TmpRelat
        IF INLIST(loc_nTipo, 6, 8)
            SET ORDER TO NOpSeq
        ENDIF

        *-- Mena - 02/02/2018 - prazo de entrega do conserto quando a OP vem da
        *   loja: EMPRESA = ROUND(nops/10000000,0) e NUMES = resto - 2000000
        loc_cSQL = "SELECT DISTINCT a.Nops, a.Qtds, a.DataEs, " + ;
            "CONVERT(varchar(max), a.obss) AS obss, a.codtgops, b.codobs, " + ;
            "CONVERT(varchar(max), b.obses) AS obses, " + ;
            "ISNULL((SELECT m.prazoents FROM sigmvcab m " + ;
            "         WHERE m.numes = a.nops-(ROUND(a.nops/10000000,0)*10000000)-2000000 " + ;
            "           AND m.dopes = " + EscaparSQL(ALLTRIM(NVL(cursor_4c_CdPam.opconsljs, ""))) + ;
            "           AND m.emps = (SELECT e.cemps FROM sigcdemp e " + ;
            "                          WHERE e.nemps = ROUND(a.nops/10000000,0))), b.prazoents) AS prazoEnts, " + ;
            "b.dopes, b.numes, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.Datas " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Nops, a.qtds, a.dataes, b.codObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            loc_nQtde = cursor_4c_OpPic.Qtds
            IF (loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs) OR loc_nQtde = 0
                LOOP
            ENDIF

            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp  = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")

            IF par_lEnvelope
                loc_nEnv = cursor_4c_PdMvf.Nenvs
                IF cursor_4c_PdMvf.Nenvs = cursor_4c_PdMvf.Nops
                    loc_nEnv = cursor_4c_PdMvf.Numps
                ENDIF
            ELSE
                loc_nEnv = 0
            ENDIF

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT a.CPros, a.Dpros, a.PesoMs, a.CUnis, a.colecoes, b.descs " + ;
                    "FROM SigCdPro a LEFT JOIN SigCdCol b ON a.colecoes = b.colecoes " + ;
                    "WHERE a.Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")
            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")

            IF loc_nTipo = 14
                loc_nMarcado = THIS.ContarOperacoesMarcadas()

                IF (EMPTY(loc_cPedido) OR ALLTRIM(cursor_4c_OpPic.Dopes) == loc_cPedido) AND ;
                   (EMPTY(loc_nCodigo) OR cursor_4c_OpPic.numes = loc_nCodigo) AND ;
                   (loc_nMarcado = 0 OR THIS.OperacaoMarcada(cursor_4c_OpPic.Dopes))

                    IF NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR NVL(cursor_4c_CdOpe.Servicos, 0) = 1
                        loc_cConta = cursor_4c_OpPic.ContaOs
                    ELSE
                        loc_cConta = cursor_4c_OpPic.ContaDs
                    ENDIF

                    THIS.FecharCursor("cursor_4c_Cliente")
                    IF THIS.ExecutarSQL("SELECT Iclis, Rclis FROM SigCdCli WHERE Iclis = " + ;
                            EscaparSQL(loc_cConta), "cursor_4c_Cliente", "cursor_4c_Cliente") < 0
                        RETURN .F.
                    ENDIF

                    SELECT TmpRelat
                    SET ORDER TO Pedido
                    IF !SEEK(cursor_4c_OpPic.Dopes + STR(cursor_4c_OpPic.Numes, 6))
                        APPEND BLANK
                        REPLACE Dopes  WITH cursor_4c_OpPic.Dopes, ;
                                Numes  WITH cursor_4c_OpPic.Numes, ;
                                Iclis  WITH NVL(cursor_4c_Cliente.Iclis, ""), ;
                                Rclis  WITH NVL(cursor_4c_Cliente.Rclis, ""), ;
                                Op     WITH loc_cOp, ;
                                Prevs  WITH ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                                Obses  WITH NVL(cursor_4c_OpPic.Obses, ""), ;
                                Tipo   WITH loc_nTipo, ;
                                DtEmis WITH ConverterParaData(NVL(cursor_4c_OpPic.Datas, {})) ;
                             IN TmpRelat
                    ENDIF
                ENDIF
            ELSE
                SELECT TmpRelat
                IF !SEEK(loc_cOp + loc_cSeq)
                    *-- Mena - 02/02/2017 - no Tipo 8 a Data vem do prazo de
                    *   entrega do conserto, nao da data da movimentacao
                    INSERT INTO TmpRelat (Tipo, Op, Sequencia, CPros, Envelope, Fase, Data, ;
                            IClis, RClis, Prevs, Unids, DtEncerra, Dpros, Obses, DesCols) ;
                        VALUES (loc_nTipo, loc_cOp, loc_cSeq, cursor_4c_PdMvf.CodPds, loc_nEnv, ;
                            cursor_4c_PdMvf.GrupoDs, ;
                            IIF(INLIST(loc_nTipo, 8), NVL(cursor_4c_OpPic.PrazoEnts, {}), ;
                                NVL(cursor_4c_PdMvf.Datas, {})), ;
                            cursor_4c_PdMvf.ContaDs, cursor_4c_CdCli.RClis, ;
                            ConverterParaData(NVL(cursor_4c_OpPic.DataEs, {})), ;
                            cursor_4c_CdPro.CUnis, par_dEncerra, ;
                            cursor_4c_CdPro.Dpros, NVL(cursor_4c_OpPic.Obss, ""), ;
                            NVL(cursor_4c_CdPro.Descs, ""))
                ENDIF

                loc_nDia = IIF(!EMPTY(TmpRelat.Prevs), TmpRelat.Prevs - DATE(), 0)

                *-- No modo Encerrada o peso/qtde vem da movimentacao de fase;
                *   no modo em aberto, do peso medio do produto x quantidade
                loc_nPeso    = IIF(THIS.this_lEncerrada, cursor_4c_PdMvf.Pesos, ;
                                   cursor_4c_CdPro.PesoMs * loc_nQtde)
                loc_nQtdeGrav = IIF(THIS.this_lEncerrada, cursor_4c_PdMvf.Qtds, loc_nQtde)

                REPLACE ndias WITH loc_nDia, ;
                        Peso  WITH Peso + loc_nPeso, ;
                        Qtde  WITH Qtde + loc_nQtdeGrav IN TmpRelat
            ENDIF

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarCliente - PROCEDURE tratacliente do legado (Tipo 1 - por Conta).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarCliente(par_lEnvelope, par_dEncerra)
        LOCAL loc_cGrupoC, loc_cContaC, loc_nCodObs, loc_cDoc, loc_nFoto
        LOCAL loc_dDtIvp, loc_dDtFvp, loc_dDtIvo, loc_dDtFvo, loc_nCompo
        LOCAL loc_cTpGOps, loc_cCodPro, loc_nNumOp, loc_cSQL, loc_cOp, loc_cSeq
        LOCAL loc_nEnv, loc_nOpR, loc_cObs, loc_lExec, loc_cVend

        loc_cGrupoC = ALLTRIM(THIS.this_cGrupoConta)
        loc_cContaC = ALLTRIM(THIS.this_cContaConta)
        loc_nCodObs = THIS.this_nCodObs
        loc_cDoc    = ALLTRIM(THIS.this_cDocumentoConta)
        loc_nFoto   = THIS.this_nFotoConta
        loc_nCompo  = THIS.this_nCompoConta
        loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsConta)
        loc_cCodPro = ALLTRIM(THIS.this_cProdutoConta)
        loc_nNumOp  = THIS.this_nEnvelopeConta
        loc_cVend   = ALLTRIM(THIS.this_cVendsConta)

        loc_dDtIvp = fDtoSQL(THIS.this_dDataiConta)
        loc_dDtFvp = fDtoSQL(THIS.this_dDatafConta, "23:59:59")
        loc_dDtIvo = fDtoSQL(THIS.this_dVOpIConta)
        loc_dDtFvo = fDtoSQL(THIS.this_dVOpfConta, "23:59:59")

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "a.CodCors, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, " + ;
            "b.CodObs, b.Notas, b.Datas, CONVERT(varchar(max), a.Obss) AS Obss, b.Vends " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            IIF(!EMPTY(loc_cCodPro), "  AND a.cpros = " + EscaparSQL(loc_cCodPro) + " ", "") + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, b.CodObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")
            IF !INLIST(NVL(cursor_4c_CdOpe.Globalizas, 0), 1, 2) AND ;
               !INLIST(NVL(cursor_4c_CdOpe.Servicos, 0), 1, 2)
                LOOP
            ENDIF

            IF NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR NVL(cursor_4c_CdOpe.Servicos, 0) = 1
                IF !((EMPTY(loc_cGrupoC) OR ALLTRIM(cursor_4c_OpPic.GrupoOs) == loc_cGrupoC) AND ;
                     (EMPTY(loc_cContaC) OR ALLTRIM(cursor_4c_OpPic.ContaOs) == loc_cContaC))
                    LOOP
                ENDIF
            ELSE
                IF !((EMPTY(loc_cGrupoC) OR ALLTRIM(cursor_4c_OpPic.GrupoDs) == loc_cGrupoC) AND ;
                     (EMPTY(loc_cContaC) OR ALLTRIM(cursor_4c_OpPic.ContaDs) == loc_cContaC))
                    LOOP
                ENDIF
            ENDIF

            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF
            IF !EMPTY(loc_cDoc) AND ALLTRIM(NVL(cursor_4c_OpPic.Notas, "")) != loc_cDoc
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF
            IF !(EMPTY(THIS.this_dDatafConta) OR ;
                 BETWEEN(NVL(cursor_4c_OpPic.PrazoEnts, {}), loc_dDtIvp, loc_dDtFvp))
                LOOP
            ENDIF
            IF !(EMPTY(THIS.this_dVOpfConta) OR ;
                 BETWEEN(NVL(cursor_4c_OpPic.DataEs, {}), loc_dDtIvo, loc_dDtFvo))
                LOOP
            ENDIF

            *-- Richard em 26/02/2014 - filtro por vendedor
            IF !EMPTY(loc_cVend) AND PADR(loc_cVend, 10) != NVL(cursor_4c_OpPic.Vends, "")
                LOOP
            ENDIF

            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp  = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            IF par_lEnvelope
                loc_nEnv = cursor_4c_PdMvf.Nenvs
                IF cursor_4c_PdMvf.Nenvs = cursor_4c_PdMvf.Nops
                    loc_nEnv = cursor_4c_PdMvf.Numps
                ENDIF
            ELSE
                loc_nEnv = 0
            ENDIF

            *-- Tiago - 28/08/2012 - filtro por OP tambem no Tipo Conta
            IF loc_nNumOp > 0
                loc_nOpR = INT(cursor_4c_PdMvf.Nops / 10000)
                IF loc_nNumOp != loc_nOpR
                    LOOP
                ENDIF
            ENDIF

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, PesoMs, CUnis, cproeqs" + ;
                    IIF(loc_nFoto = 1, ", CONVERT(varchar(max), figjpgs) AS figjpgs", "") + ;
                    " FROM SigCdPro WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

            IF cursor_4c_OpPic.Qtds != 0
                INSERT INTO TmpRelat (Tipo, Op, Sequencia, CPros, Envelope, Qtde, Peso, Fase, ;
                        Data, IClis, RClis, Dopes, Numes, Prevs, Unids, DtEncerra, Notas, ;
                        PrazoEnts, CodCors, DtEmis, cProEqs, Obses) ;
                    VALUES (1, loc_cOp, loc_cSeq, cursor_4c_PdMvf.CodPds, loc_nEnv, ;
                        cursor_4c_OpPic.Qtds, cursor_4c_CdPro.PesoMs * cursor_4c_OpPic.Qtds, ;
                        cursor_4c_PdMvf.GrupoDs, NVL(cursor_4c_PdMvf.Datas, {}), ;
                        cursor_4c_PdMvf.ContaDs, cursor_4c_CdCli.RClis, ;
                        cursor_4c_CdOpe.Abrevs, cursor_4c_OpPic.Numes, ;
                        ConverterParaData(NVL(cursor_4c_OpPic.Dataes, {})), ;
                        cursor_4c_CdPro.Cunis, par_dEncerra, NVL(cursor_4c_OpPic.Notas, ""), ;
                        ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                        NVL(cursor_4c_OpPic.CodCors, ""), ;
                        ConverterParaData(NVL(cursor_4c_OpPic.Datas, {})), ;
                        NVL(cursor_4c_CdPro.Cproeqs, ""), NVL(cursor_4c_OpPic.Obss, ""))

                REPLACE Peso WITH (cursor_4c_CdPro.PesoMs * cursor_4c_OpPic.Qtds) IN TmpRelat

                IF loc_nFoto = 1
                    THIS.GravarImagemProduto(cursor_4c_PdMvf.CodPds, ;
                        NVL(cursor_4c_CdPro.FigJpgs, ""))
                ENDIF

                IF loc_nCompo = 1
                    THIS.FecharCursor("cursor_4c_PrCpo")
                    IF THIS.ExecutarSQL("SELECT a.Mats, b.Dpros, a.qtds, a.unicompos, a.pesos, " + ;
                            "a.cunips FROM SigPrCpo a, SigCdPro b " + ;
                            "WHERE a.Cpros = " + EscaparSQL(cursor_4c_CdPro.Cpros) + ;
                            "  AND a.Mats = b.Cpros", "cursor_4c_PrCpo", "cursor_4c_PrCpo") < 0
                        RETURN .F.
                    ENDIF

                    SELECT cursor_4c_PrCpo
                    loc_cObs = "Material       Descri" + CHR(231) + CHR(227) + "o" + ;
                               SPACE(40) + "Qtd   Uni        Qtd   Uni "
                    loc_lExec = .F.
                    SCAN
                        THIS.FecharCursor("cursor_4c_CdProC")
                        IF THIS.ExecutarSQL("SELECT CPros, CGrus FROM SigCdPro WHERE CPros = " + ;
                                EscaparSQL(cursor_4c_PrCpo.Mats), ;
                                "cursor_4c_CdProC", "cursor_4c_CdProC") < 0
                            RETURN .F.
                        ENDIF
                        =SEEK(NVL(cursor_4c_CdProC.CGrus, ""), "cursor_4c_CdGrp", "Cgrus")

                        IF (NVL(cursor_4c_CdGrp.CEstoqs, 0) != 1 AND ;
                            NVL(cursor_4c_CdGrp.ImpOps, 0) != 3) OR ;
                           !INLIST(NVL(cursor_4c_CdGrp.ImpOps, 0), 1, 3)
                            LOOP
                        ENDIF

                        loc_cObs = loc_cObs + CHR(13) + cursor_4c_PrCpo.Mats + " " + ;
                            NVL(cursor_4c_PrCpo.Dpros, "") + " " + ;
                            STR(cursor_4c_PrCpo.Qtds * cursor_4c_OpPic.Qtds, 12, 3) + " " + ;
                            NVL(cursor_4c_PrCpo.UniCompos, "") + " " + ;
                            STR(cursor_4c_PrCpo.Pesos * cursor_4c_OpPic.Qtds, 12, 3) + " " + ;
                            NVL(cursor_4c_PrCpo.cUnips, "")
                        loc_lExec = .T.
                    ENDSCAN
                    IF loc_lExec
                        REPLACE Compos WITH loc_cObs IN TmpRelat
                    ENDIF
                ENDIF
            ENDIF

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarPedido - PROCEDURE tratapedido do legado.
    * Atende os Tipos 2 (por Pedido) e 3 (por Produto).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarPedido(par_lEnvelope, par_dEncerra)
        LOCAL loc_nTipo, loc_cProduto, loc_cPedido, loc_nNumero, loc_cDope
        LOCAL loc_cRefF, loc_nCodObs, loc_cCod, loc_nFoto, loc_cpEq, loc_cGru
        LOCAL loc_cSgru, loc_cLin, loc_cCol, loc_cPromo, loc_cTpGOps, loc_cSQL
        LOCAL loc_nQtde, loc_lSegue, loc_cOp, loc_cSeq, loc_nEnv, loc_nX
        LOCAL loc_cGrupo, loc_cConta, loc_nDia

        loc_nTipo    = THIS.this_nTipo
        loc_cProduto = ALLTRIM(THIS.this_cProduto)
        loc_cPedido  = go_4c_Sistema.cCodEmpresa + PADR(THIS.this_cPedido, 20) + ;
                       STR(THIS.this_nNumeroPedido, 6)
        loc_nNumero  = THIS.this_nNumeroPedido
        loc_cDope    = THIS.this_cPedido
        loc_cRefF    = ALLTRIM(THIS.this_cRefFornecedorProduto)
        loc_nCodObs  = THIS.this_nCodObs
        loc_cCod     = ALLTRIM(THIS.this_cDocumentoPedido)
        loc_nFoto    = IIF(loc_nTipo = 2, THIS.this_nFotoPedido, THIS.this_nFotoProduto)
        loc_cpEq     = ALLTRIM(THIS.this_cEquivalente)
        loc_cGru     = ALLTRIM(THIS.this_cCdGrupoProduto)
        loc_cSgru    = ALLTRIM(THIS.this_cCdSgrupoProduto)
        loc_cLin     = ALLTRIM(THIS.this_cLinhaProduto)
        loc_cCol     = ALLTRIM(THIS.this_cColecaoProduto)
        loc_cPromo   = ALLTRIM(THIS.this_cPromocaoProduto)
        loc_cTpGOps  = ALLTRIM(THIS.this_cTgOpsProduto)

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.cIdChaves, " + ;
            "a.CodCors, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, " + ;
            "b.PrazoEnts, b.CodObs, b.Notas " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND NOT a.Qtds = 0 " + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.Notas, " + ;
            "a.cIdChaves, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, b.CodObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            loc_nQtde  = cursor_4c_OpPic.Qtds
            loc_lSegue = .F.

            IF loc_nTipo = 3
                IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                    LOOP
                ENDIF

                THIS.FecharCursor("cursor_4c_CdPro")
                IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, " + ;
                        "Reffs, Cgrus, CravCers, cproeqs, Sgrus, CuniPs FROM SigCdPro " + ;
                        "WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                        "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                    RETURN .F.
                ENDIF

                IF (EMPTY(loc_cProduto) OR ALLTRIM(cursor_4c_PdMvf.CodPds) == loc_cProduto) AND ;
                   (loc_nCodObs = 0 OR NVL(cursor_4c_OpPic.codObs, 0) = loc_nCodObs) AND ;
                   (EMPTY(loc_cpEq) OR ALLTRIM(NVL(cursor_4c_CdPro.CproEqs, "")) == loc_cpEq ;
                        OR ALLTRIM(cursor_4c_PdMvf.CodPds) == loc_cpEq) AND ;
                   (EMPTY(loc_cGru) OR ALLTRIM(NVL(cursor_4c_CdPro.Cgrus, "")) == loc_cGru) AND ;
                   (EMPTY(loc_cSGru) OR ALLTRIM(NVL(cursor_4c_CdPro.Sgrus, "")) == loc_cSGru) AND ;
                   (EMPTY(loc_cLin) OR ALLTRIM(NVL(cursor_4c_CdPro.Linhas, "")) == loc_cLin) AND ;
                   (EMPTY(loc_cCol) OR ALLTRIM(NVL(cursor_4c_CdPro.Colecoes, "")) == loc_cCol) AND ;
                   (EMPTY(loc_cPromo) OR SEEK(cursor_4c_PdMvf.CodPds, "cursor_4c_Promocao", "Cpros")) AND ;
                   (EMPTY(loc_cTpGOps) OR ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) == loc_cTpGOps) AND ;
                   (EMPTY(loc_cRefF) OR ALLTRIM(NVL(cursor_4c_CdPro.Reffs, "")) == loc_cRefF)
                    loc_lSegue = .T.
                ENDIF

                IF loc_lSegue
                    *-- Grade de componentes (CsMatPrima): se o usuario marcou
                    *   grupo/material, so passa produto que tenha componente
                    *   casando com alguma das linhas marcadas
                    loc_nX = 0
                    IF USED(THIS.this_cCursorComposicao)
                        SELECT (THIS.this_cCursorComposicao)
                        COUNT TO loc_nX FOR !EMPTY(Cgrus) OR !EMPTY(mats)
                    ENDIF

                    IF loc_nX > 0
                        loc_lSegue = .F.
                        THIS.FecharCursor("cursor_4c_Compo")
                        IF THIS.ExecutarSQL("SELECT a.Mats, b.CGrus FROM SigPrCpo a " + ;
                                "LEFT JOIN SigCdPro b ON a.Mats = b.CPros " + ;
                                "WHERE a.CPros = " + EscaparSQL(cursor_4c_CdPro.Cpros), ;
                                "cursor_4c_Compo", "cursor_4c_Compo") < 0
                            RETURN .F.
                        ENDIF
                        SELECT cursor_4c_Compo
                        INDEX ON Cgrus + Mats TAG Cgrus
                        INDEX ON "   " + Mats TAG Mats

                        SELECT (THIS.this_cCursorComposicao)
                        SCAN
                            IF !EMPTY(Cgrus)
                                IF SEEK(EVALUATE(THIS.this_cCursorComposicao + ".Cgrus"), ;
                                        "cursor_4c_Compo", "Cgrus")
                                    loc_lSegue = .T.
                                    EXIT
                                ENDIF
                            ELSE
                                IF !EMPTY(mats)
                                    IF SEEK("   " + EVALUATE(THIS.this_cCursorComposicao + ".Mats"), ;
                                            "cursor_4c_Compo", "Mats")
                                        loc_lSegue = .T.
                                        EXIT
                                    ENDIF
                                ENDIF
                            ENDIF
                        ENDSCAN
                        SELECT cursor_4c_OpPic
                    ENDIF
                ENDIF
            ENDIF

            IF loc_nTipo = 2
                IF !EMPTY(loc_cDope) AND ;
                   (cursor_4c_OpPic.Emps + cursor_4c_OpPic.Dopes + ;
                    STR(cursor_4c_OpPic.Numes, 6)) == loc_cPedido AND ;
                   (EMPTY(loc_cCod) OR ALLTRIM(NVL(cursor_4c_OpPic.Notas, "")) == loc_cCod)
                    loc_lSegue = .T.
                ENDIF
                IF EMPTY(loc_cDope) AND THIS.OperacaoMarcada(cursor_4c_OpPic.Dopes) AND ;
                   (EMPTY(loc_cCod) OR ALLTRIM(NVL(cursor_4c_OpPic.Notas, "")) == loc_cCod) AND ;
                   (loc_nNumero = 0 OR cursor_4c_OpPic.Numes = loc_nNumero)
                    loc_lSegue = .T.
                ENDIF
                IF loc_lSegue AND (EMPTY(loc_cTpGOps) OR ;
                        ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) == loc_cTpGOps)
                    loc_lSegue = .T.
                ENDIF
            ENDIF

            IF loc_lSegue
                loc_cOp  = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
                loc_cSeq = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
                IF par_lEnvelope
                    loc_nEnv = cursor_4c_PdMvf.Nenvs
                    IF cursor_4c_PdMvf.Nenvs = cursor_4c_PdMvf.Nops
                        loc_nEnv = cursor_4c_PdMvf.Numps
                    ENDIF
                ELSE
                    loc_nEnv = 0
                ENDIF

                THIS.FecharCursor("cursor_4c_CdPro")
                IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, " + ;
                        "Reffs, Cgrus, CravCers, cproeqs, Sgrus, CuniPs FROM SigCdPro " + ;
                        "WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                        "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                    RETURN .F.
                ENDIF

                =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")
                =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")
                =SEEK(cursor_4c_PdMvf.GrupoDs, "cursor_4c_CdGcr", "Codigos")

                IF NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR NVL(cursor_4c_CdOpe.Servicos, 0) = 1
                    loc_cGrupo = cursor_4c_OpPic.GrupoOs
                    loc_cConta = cursor_4c_OpPic.ContaOs
                ELSE
                    loc_cGrupo = cursor_4c_OpPic.GrupoDs
                    loc_cConta = cursor_4c_OpPic.ContaDs
                ENDIF

                *-- Tiago - 23/05/2012 - codigo e nome do cliente no layout por produto
                THIS.FecharCursor("cursor_4c_Cliente")
                IF THIS.ExecutarSQL("SELECT IClis, RClis FROM SigCdCli WHERE IClis = " + ;
                        EscaparSQL(loc_cConta), "cursor_4c_Cliente", "cursor_4c_Cliente") < 0
                    RETURN .F.
                ENDIF

                SELECT TmpRelat
                SET ORDER TO Pedido
                IF !SEEK(cursor_4c_OpPic.Dopes + STR(cursor_4c_OpPic.Numes, 6) + ;
                         loc_cOp + loc_cSeq + cursor_4c_PdMvf.CodPds)
                    INSERT INTO TmpRelat (Tipo, Op, Sequencia, CPros, Envelope, Fase, Data, ;
                            IClis, RClis, Abrevs, Dopes, Numes, Prevs, Grupos, Contas, Unids, ;
                            DtEncerra, Notas, PrazoEnts, dFase, cProeqs, codCors, Dfuncs) ;
                        VALUES (loc_nTipo, loc_cOp, loc_cSeq, cursor_4c_PdMvf.CodPds, loc_nEnv, ;
                            cursor_4c_PdMvf.GrupoDs, NVL(cursor_4c_PdMvf.Datas, {}), ;
                            cursor_4c_PdMvf.ContaDs, cursor_4c_CdCli.RClis, ;
                            cursor_4c_CdOpe.Abrevs, ;
                            IIF(loc_nTipo = 3, cursor_4c_CdOpe.Abrevs, cursor_4c_OpPic.Dopes), ;
                            cursor_4c_OpPic.Numes, ;
                            ConverterParaData(NVL(cursor_4c_OpPic.DataEs, {})), ;
                            loc_cGrupo, loc_cConta, cursor_4c_CdPro.Cunis, par_dEncerra, ;
                            NVL(cursor_4c_OpPic.Notas, ""), ;
                            ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                            cursor_4c_CdGcr.Descrs, NVL(cursor_4c_CdPro.Cproeqs, ""), ;
                            NVL(cursor_4c_OpPic.CodCors, ""), NVL(cursor_4c_Cliente.Rclis, ""))

                    loc_nDia = IIF(!EMPTY(TmpRelat.PrazoEnts), TmpRelat.PrazoEnts - DATE(), 0)
                    REPLACE nDias WITH loc_nDia IN TmpRelat

                    IF INLIST(loc_nTipo, 2, 3) AND loc_nFoto = 1
                        THIS.FecharCursor("cursor_4c_Foto")
                        IF THIS.ExecutarSQL("SELECT CONVERT(varchar(max), FigJpgs) AS FigJpgs " + ;
                                "FROM SigCdPro WHERE Cpros = " + ;
                                EscaparSQL(cursor_4c_PdMvf.codPds), ;
                                "cursor_4c_Foto", "cursor_4c_Foto") < 0
                            RETURN .F.
                        ENDIF
                        THIS.GravarImagemProduto(cursor_4c_PdMvf.CodPds, ;
                            NVL(cursor_4c_Foto.FigJpgs, ""))
                    ENDIF
                ENDIF

                REPLACE Peso WITH Peso + (cursor_4c_CdPro.PesoMs * loc_nQtde), ;
                        Qtde WITH Qtde + loc_nQtde IN TmpRelat
            ENDIF

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarOutros - PROCEDURE trataoutros do legado.
    * Atende os Tipos 4 (Previsao), 5 (Funcionario), 7 (OP), 12 (Resumo de
    * Produtos) e - no legado - tambem 9 e 10 (ramos que o Do Case do
    * processamento nunca alcanca, mas mantidos por fidelidade).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarOutros(par_dEncerra)
        LOCAL loc_nTipo, loc_nTipo2, loc_nCodObs, loc_lPReal, loc_nFoto
        LOCAL loc_cClass, loc_nNumOp, loc_cJob, loc_nPeso, loc_cTpGOps
        LOCAL loc_cSQL, loc_cChave, loc_lUsaChave, loc_cCli, loc_cDsc
        LOCAL loc_nQtde, loc_cOp, loc_cSeq, loc_cFase, loc_cCliente
        LOCAL loc_cNomeCliente, loc_nEnv, loc_nOpR, loc_nDia, loc_cEdp

        loc_nTipo   = THIS.this_nTipo
        loc_nTipo2  = THIS.this_nTipoOpEnvelope
        loc_nCodObs = THIS.this_nCodObs
        loc_lPReal  = THIS.this_lPesoRealConta
        loc_nFoto   = THIS.this_nFotoConta
        loc_cClass  = ALLTRIM(THIS.this_cClasseEnvelope)
        loc_nNumOp  = THIS.this_nEnvelopeConta
        loc_cJob    = ALLTRIM(THIS.this_cCodJob)
        loc_nPeso   = 0
        loc_cTpGOps = ""

        DO CASE
            CASE INLIST(loc_nTipo, 4, 12)
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsSelTpGOp)
            CASE loc_nTipo = 5
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsConta)
            CASE loc_nTipo = 7
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsEnvelope)
        ENDCASE

        *-- Ordem de TmpRelat por Tipo (e por Tipo2 dentro do Tipo 7), igual ao
        *   Do Case do legado. A chave de deduplicacao (lcChave, que o legado
        *   monta como macro) eh calculada dentro do SCAN, depois de lcOp/lcSeq.
        loc_lUsaChave = .T.
        SELECT TmpRelat
        DO CASE
            CASE loc_nTipo = 4
                SET ORDER TO PrevOp
            CASE loc_nTipo = 5
                SET ORDER TO OpCPro
            CASE loc_nTipo = 7
                DO CASE
                    CASE loc_nTipo2 = 1
                        SET ORDER TO Op
                    CASE loc_nTipo2 = 2
                        SET ORDER TO OpFase
                    CASE INLIST(loc_nTipo2, 3, 4)
                        SET ORDER TO NOpSeq
                    CASE loc_nTipo2 = 5
                        *-- O legado faz "Set Order To Envelope" e depois
                        *   Seek(lcOp + lcSeq): a tag Envelope eh NUMERICA e a
                        *   chave eh CARACTERE. Em VFP9 esse SEEK nao casa nada
                        *   (quando nao estoura por tipo), ou seja: nao ha
                        *   deduplicacao nesta opcao. Reproduzimos o efeito
                        *   pulando o SEEK, sem arriscar o erro de tipo.
                        SET ORDER TO Envelope
                        loc_lUsaChave = .F.
                ENDCASE
            CASE loc_nTipo = 9
                SET ORDER TO Fase
            CASE loc_nTipo = 10
                SET ORDER TO NopSeq
            CASE loc_nTipo = 12
                SET ORDER TO Cpros
        ENDCASE

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.DtGeras, " + ;
            "a.cIdChaves, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, " + ;
            "b.PrazoEnts, b.CodObs " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            IIF(EMPTY(loc_cJob), "", "  AND b.Jobs = " + EscaparSQL(loc_cJob) + " ") + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, b.codObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            loc_cCli = PADR(IIF(NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR ;
                                NVL(cursor_4c_CdOpe.Servicos, 0) = 1, ;
                                cursor_4c_OpPic.ContaOs, cursor_4c_OpPic.ContaDs), 10)
            loc_cDsc = ""
            IF !EMPTY(loc_cCli) AND THIS.this_nCompoConta = 1
                THIS.FecharCursor("cursor_4c_Cliente")
                IF THIS.ExecutarSQL("SELECT IClis, RClis FROM SigCdCli WHERE IClis = " + ;
                        EscaparSQL(loc_cCli), "cursor_4c_Cliente", "cursor_4c_Cliente") < 0
                    RETURN .F.
                ENDIF
                loc_cDsc = NVL(cursor_4c_Cliente.RClis, "")
            ENDIF

            loc_nQtde = cursor_4c_OpPic.Qtds

            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp         = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq        = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            loc_cFase       = cursor_4c_PdMvf.GrupoDs
            loc_cCliente    = SPACE(10)
            loc_cNomeCliente = SPACE(40)

            =SEEK(loc_cFase, "cursor_4c_CdGcr", "Codigos")

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, " + ;
                    "Cgrus, CravCers, cproeqs, Sgrus, CuniPs, Cclass FROM SigCdPro " + ;
                    "WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            IF !EMPTY(loc_cClass) AND loc_cClass != ALLTRIM(NVL(cursor_4c_CdPro.cclass, ""))
                LOOP
            ENDIF

            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")

            IF loc_nTipo = 10
                loc_cCliente = IIF(NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR ;
                                   NVL(cursor_4c_CdOpe.Servicos, 0) = 1, ;
                                   cursor_4c_OpPic.ContaOs, cursor_4c_OpPic.ContaDs)
                THIS.FecharCursor("cursor_4c_Cliente")
                IF THIS.ExecutarSQL("SELECT IClis, RClis, GruProds FROM SigCdCli " + ;
                        "WHERE IClis = " + EscaparSQL(loc_cCliente), ;
                        "cursor_4c_Cliente", "cursor_4c_Cliente") < 0
                    RETURN .F.
                ENDIF
                loc_cNomeCliente = NVL(cursor_4c_Cliente.Rclis, "")
                IF !EMPTY(NVL(cursor_4c_Cliente.GruProds, ""))
                    LOOP
                ENDIF
            ENDIF

            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF

            *-- Tipo 7 / Tipo2 4: "Sem Cravacao na Cera" - so produto com
            *   CravCers = 1 e que NAO tenha necessidade de operacao de cravacao
            IF loc_nTipo = 7 AND loc_nTipo2 = 4
                IF NVL(cursor_4c_CdPro.CravCers, 0) != 1
                    RETURN .T.
                ENDIF

                THIS.FecharCursor("cursor_4c_NeiCrav")
                IF THIS.ExecutarSQL("SELECT a.Nops FROM SigCdNei a, SigCdOpd b " + ;
                        "WHERE a.NOps = " + FormatarNumeroSQL(cursor_4c_PdMvf.NOps, 0) + ;
                        "  AND a.Dopps = b.Dopps AND b.CravCers = 1", ;
                        "cursor_4c_NeiCrav", "cursor_4c_NeiCrav") < 0
                    RETURN .F.
                ENDIF
                IF RECCOUNT("cursor_4c_NeiCrav") > 0
                    RETURN .T.
                ENDIF
            ENDIF

            loc_nPeso = (cursor_4c_CdPro.PesoMs * loc_nQtde)
            IF INLIST(loc_nTipo, 5, 7) AND loc_lPReal
                SELECT cursor_4c_OpPic
                SUM Qtds TO loc_nQtde
                loc_nPeso = 0
                =SEEK(cursor_4c_PdMvf.Dopps, "cursor_4c_CdOpd", "Dopps")
                IF (NVL(cursor_4c_CdOpd.Origems, 0) = 1 AND ;
                    INLIST(NVL(cursor_4c_CdOpd.EstOrigs, 0), 1, 2)) OR ;
                   (NVL(cursor_4c_CdOpd.Destinos, 0) = 1 AND ;
                    INLIST(NVL(cursor_4c_CdOpd.EstDests, 0), 1, 2)) OR ;
                   (ALLTRIM(cursor_4c_PdMvf.Dopps) == ALLTRIM(NVL(cursor_4c_CdPam.DivOps, "")))
                    loc_nPeso = cursor_4c_PdMvf.Pesos
                ENDIF
            ENDIF

            loc_nEnv = cursor_4c_PdMvf.Nenvs
            IF cursor_4c_PdMvf.Nenvs = cursor_4c_PdMvf.Nops
                loc_nEnv = cursor_4c_PdMvf.Numps
            ENDIF

            IF !EMPTY(THIS.this_cIClisConta) AND ;
               PADR(ALLTRIM(THIS.this_cIClisConta), 10) != loc_cCli
                LOOP
            ENDIF

            IF loc_nNumOp > 0
                loc_nOpR = INT(cursor_4c_PdMvf.Nops / 10000)
                IF loc_nNumOp != loc_nOpR
                    LOOP
                ENDIF
            ENDIF

            *-- Chave de deduplicacao: mesma expressao do macro lcChave legado
            loc_cChave = ""
            DO CASE
                CASE loc_nTipo = 4
                    loc_cChave = DTOS(ConverterParaData(NVL(cursor_4c_OpPic.Dataes, {}))) + loc_cOp
                CASE loc_nTipo = 5
                    loc_cChave = loc_cOp + loc_cSeq + cursor_4c_PdMvf.CodPds
                CASE loc_nTipo = 7
                    DO CASE
                        CASE loc_nTipo2 = 1
                            loc_cChave = loc_cOp
                        CASE loc_nTipo2 = 2
                            loc_cChave = loc_cOp + loc_cFase + loc_cSeq
                        OTHERWISE
                            loc_cChave = loc_cOp + loc_cSeq
                    ENDCASE
                CASE loc_nTipo = 9
                    loc_cChave = loc_cFase
                CASE loc_nTipo = 10
                    loc_cChave = loc_cOp + loc_cSeq
                CASE loc_nTipo = 12
                    loc_cChave = cursor_4c_PdMvf.CodPds
            ENDCASE

            SELECT TmpRelat
            IF !(loc_lUsaChave AND !EMPTY(loc_cChave) AND SEEK(loc_cChave))
                =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

                INSERT INTO TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, ;
                        Fase, Iclis, RClis, Envelope, Dopes, Contas, cfuncs, dfuncs, Linhas, ;
                        DtEncerra, Dpros, cProEqs, dfase, Abrevs, PrazoEnts, Numes) ;
                    VALUES (loc_nTipo, loc_nTipo2, loc_cOp, loc_cSeq, ;
                        ConverterParaData(NVL(cursor_4c_OpPic.Dataes, {})), ;
                        cursor_4c_PdMvf.CodPds, NVL(cursor_4c_PdMvf.Datas, {}), ;
                        cursor_4c_CdPro.Cunis, cursor_4c_PdMvf.Grupods, loc_cCliente, ;
                        loc_cNomeCliente, loc_nEnv, cursor_4c_CdGcr.Descrs, loc_cCliente, ;
                        cursor_4c_PdMvf.Contads, cursor_4c_CdCli.RClis, ;
                        NVL(cursor_4c_CdPro.Linhas, ""), par_dEncerra, ;
                        NVL(cursor_4c_CdPro.Dpros, ""), NVL(cursor_4c_CdPro.cproeqs, ""), ;
                        cursor_4c_CdGcr.Descrs, cursor_4c_CdOpe.Abrevs, ;
                        ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                        cursor_4c_OpPic.Numes)

                IF loc_nTipo = 4 OR loc_nTipo = 7
                    REPLACE Data WITH NVL(cursor_4c_OpPic.Dtgeras, {}) IN TmpRelat
                ENDIF
                IF loc_nTipo = 4
                    REPLACE Fase WITH "" IN TmpRelat
                ENDIF
                IF loc_nTipo = 10
                    REPLACE Prevs WITH ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                            Dopes WITH cursor_4c_CdOpe.Abrevs + " " + ;
                                       STR(cursor_4c_OpPic.Numes, 6) IN TmpRelat
                ENDIF
                IF loc_nTipo = 12
                    REPLACE RClis WITH NVL(cursor_4c_CdPro.Dpros, ""), ;
                            Fase  WITH "  " IN TmpRelat
                ENDIF

                IF loc_nTipo = 5 AND loc_nFoto = 1
                    THIS.FecharCursor("cursor_4c_Foto")
                    IF THIS.ExecutarSQL("SELECT CONVERT(varchar(max), FigJpgs) AS FigJpgs " + ;
                            "FROM SigCdPro WHERE Cpros = " + ;
                            EscaparSQL(cursor_4c_PdMvf.codPds), ;
                            "cursor_4c_Foto", "cursor_4c_Foto") < 0
                        RETURN .F.
                    ENDIF
                    THIS.GravarImagemProduto(cursor_4c_PdMvf.CodPds, ;
                        NVL(cursor_4c_Foto.FigJpgs, ""))
                ENDIF

                IF THIS.this_nCompoConta = 1
                    loc_cEdp = cursor_4c_PdMvf.Emps + cursor_4c_PdMvf.Dopps + ;
                               STR(cursor_4c_PdMvf.Numps, 10)

                    loc_cSQL = "SELECT b.CMats, b.Pesos, b.Peso2s, b.Qtds, b.CUnis " + ;
                        "FROM SigPdMvf a, SigCdNei b, SigCdPro c " + ;
                        "WHERE a.EmpDnPs = " + EscaparSQL(loc_cEdp + " ") + ;
                        "  AND a.EmpDnPs = b.EmpdnPs " + ;
                        "  AND a.Nops = b.Nops " + ;
                        "  AND b.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
                        "  AND b.CMats = c.CPros" + ;
                        IIF(THIS.this_lPesoVarsConta, " AND c.Varias = 1", "") + ;
                        IIF(EMPTY(THIS.this_cCuniConta), "", ;
                            " AND b.CUnis = " + EscaparSQL(ALLTRIM(THIS.this_cCuniConta)))

                    THIS.FecharCursor("cursor_4c_Agregados")
                    IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_Agregados", "cursor_4c_Agregados") < 0
                        RETURN .F.
                    ENDIF

                    REPLACE IClis WITH loc_cCli, ;
                            RClis WITH loc_cDsc IN TmpRelat

                    SELECT TmpRelat
                    SCATTER MEMVAR MEMO
                    m.Tipo2 = 2

                    SELECT cursor_4c_Agregados
                    SCAN
                        SELECT TmpRelat
                        APPEND BLANK IN TmpRelat
                        GATHER MEMVAR MEMO
                        REPLACE Mats  WITH cursor_4c_Agregados.CMats, ;
                                Qtd1s WITH cursor_4c_Agregados.Qtds, ;
                                CUnis WITH cursor_4c_Agregados.CUnis, ;
                                Qtd2s WITH cursor_4c_Agregados.Pesos IN TmpRelat
                    ENDSCAN
                ENDIF
            ENDIF

            *-- Tiago - 08/05/2013 - fora do IF acima, senao nao soma a
            *   quantidade de todas as OPs iguais
            loc_nDia = IIF(!EMPTY(TmpRelat.Prevs), TmpRelat.Prevs - DATE(), 0)

            REPLACE Ndias WITH loc_nDia, ;
                    Peso  WITH Peso + loc_nPeso, ;
                    Qtde  WITH Qtde + loc_nQtde IN TmpRelat

            *-- Mena - 11/2012 - ajusta quantidade quando sintetico
            IF loc_nTipo = 7 AND loc_nTipo2 = 1
                REPLACE Qtde WITH 0 IN TmpRelat
                REPLACE Peso WITH 0 IN TmpRelat
            ENDIF

            SELECT cursor_4c_OpPic
        ENDSCAN

        *-- Mena - 11/2012 - ajusta quantidade quando sintetico
        IF loc_nTipo = 7 AND loc_nTipo2 = 1
            REPLACE Qtde WITH Qtde + loc_nQtde IN TmpRelat
            REPLACE Peso WITH Peso + loc_nPeso IN TmpRelat
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarFaseAnalitico - PROCEDURE tratafasan do legado (Tipo 10).
    * Tem dois ramos: Resumo de Composicao (explode SigPrCpo por fase) e o
    * analitico normal (uma linha por OP/sequencia/cliente/produto/tamanho).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarFaseAnalitico(par_dEncerra)
        LOCAL loc_nTipo, loc_nTipo2, loc_nOpSA, loc_lTipMat, loc_lDesc
        LOCAL loc_nCodObs, loc_lResumo, loc_cFaseSA, loc_nFoto, loc_lChkSeq
        LOCAL loc_cPFase, loc_cTpGOps, loc_lImpVcO, loc_cGrpPro, loc_cSgru
        LOCAL loc_cClass, loc_dDtI, loc_dDtF, loc_dDtIO, loc_dDtFO, loc_cSQL
        LOCAL loc_nQtde, loc_cOp, loc_cSeq, loc_cFase, loc_cPro, loc_cCodTams
        LOCAL loc_cCliente, loc_cNomeCliente, loc_cClassis, loc_cClassi2
        LOCAL loc_cNewFas, loc_nQtd, loc_nPeso, loc_nQtdePed

        loc_nTipo    = THIS.this_nTipo
        loc_nTipo2   = THIS.this_nOrdemFaseSA
        loc_nOpSA    = THIS.this_nNopFaseSA
        loc_lTipMat  = THIS.this_lTipoMaterialFaseSA
        loc_lDesc    = THIS.this_lDescricaoFaseSA
        loc_nCodObs  = THIS.this_nCodObs
        loc_lResumo  = THIS.this_lResumoComposicaoFaseSA
        loc_cFaseSA  = ALLTRIM(THIS.this_cFaseAtualFaseSA)
        loc_nFoto    = THIS.this_nFotoFaseSA
        loc_lChkSeq  = THIS.this_lAnalisarSequenciaFaseSA
        loc_cPFase   = ALLTRIM(THIS.this_cFaseSeguinteFaseSA)
        loc_cTpGOps  = ALLTRIM(THIS.this_cTgOpsFaseSA)
        loc_lImpVcO  = THIS.this_lVencOpFaseSA
        loc_cGrpPro  = ALLTRIM(THIS.this_cGrupoProdutoFaseSA)
        loc_cSgru    = ALLTRIM(THIS.this_cSubgrupoFaseSA)
        loc_cClass   = ALLTRIM(THIS.this_cClasseEnvelope)

        loc_dDtI  = fDtoSQL(THIS.this_dDataiFaseSA)
        loc_dDtF  = fDtoSQL(THIS.this_dDatafFaseSA, "23:59:59")
        loc_dDtIO = fDtoSQL(THIS.this_dVOpIFaseSA)
        loc_dDtFO = fDtoSQL(THIS.this_dVOpfFaseSA, "23:59:59")

        SELECT TmpRelat
        *-- Tiago - 25/06/2014 - o cliente entra na chave porque uma OP pode
        *   ter mais de um cliente
        SET ORDER TO NopPrTm

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.Notas, " + ;
            "a.cIdChaves, a.CodCors, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, " + ;
            "b.ContaDs, b.PrazoEnts, b.codObs, b.Datas, a.CodTams " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.Notas, " + ;
            "a.cIdChaves, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, b.CodObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            IF cursor_4c_OpPic.Qtds <= 0
                LOOP
            ENDIF

            IF !EMPTY(loc_nOpSA)
                IF cursor_4c_OpPic.Numps != loc_nOpSA
                    LOOP
                ENDIF
            ENDIF

            IF !(EMPTY(THIS.this_dDatafFaseSA) OR ;
                 BETWEEN(NVL(cursor_4c_OpPic.PrazoEnts, {}), loc_dDtI, loc_dDtF))
                LOOP
            ENDIF
            IF !(EMPTY(THIS.this_dVOpfFaseSA) OR ;
                 BETWEEN(NVL(cursor_4c_OpPic.DataEs, {}), loc_dDtIO, loc_dDtFO))
                LOOP
            ENDIF
            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF
            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            loc_nQtde = cursor_4c_OpPic.Qtds

            SELECT cursor_4c_PdMvf
            loc_cOp       = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq      = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            loc_cFase     = cursor_4c_PdMvf.GrupoDs
            loc_cPro      = cursor_4c_PdMvf.CodPds
            loc_cCodTams  = NVL(cursor_4c_OpPic.CodTams, "")

            *-- O legado usa EXIT aqui (abandona a OP inteira, nao so a linha)
            IF !EMPTY(loc_cFaseSa) AND loc_cFaseSA != ALLTRIM(loc_cFase)
                EXIT
            ENDIF

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, " + ;
                    "Cgrus, CravCers, cproeqs, Sgrus, CuniPs, Cclass" + ;
                    IIF(loc_nFoto = 1, ", CONVERT(varchar(max), Figjpgs) AS Figjpgs", "") + ;
                    " FROM SigCdPro WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            IF (!EMPTY(loc_cGrpPro) AND ALLTRIM(NVL(cursor_4c_CdPro.Cgrus, "")) != loc_cGrpPro) OR ;
               (!EMPTY(loc_cSgru) AND ALLTRIM(NVL(cursor_4c_CdPro.sGrus, "")) != loc_cSgru)
                LOOP
            ENDIF

            IF !EMPTY(loc_cClass) AND loc_cClass != ALLTRIM(NVL(cursor_4c_CdPro.cclass, ""))
                LOOP
            ENDIF

            =SEEK(loc_cFase, "cursor_4c_CdGcr", "Codigos")
            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")

            loc_cCliente = IIF(NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR ;
                               NVL(cursor_4c_CdOpe.Servicos, 0) = 1, ;
                               cursor_4c_OpPic.ContaOs, cursor_4c_OpPic.ContaDs)

            THIS.FecharCursor("cursor_4c_Cliente")
            IF THIS.ExecutarSQL("SELECT IClis, RClis, GruProds FROM SigCdCli WHERE IClis = " + ;
                    EscaparSQL(loc_cCliente), "cursor_4c_Cliente", "cursor_4c_Cliente") < 0
                RETURN .F.
            ENDIF
            loc_cNomeCliente = NVL(cursor_4c_Cliente.Rclis, "")

            loc_cClassis = PADC(IIF(!EMPTY(NVL(cursor_4c_CdPro.Colecoes, "")) AND ;
                                    NVL(cursor_4c_CdPro.Sgrus, "") != PADR("N", 6), ;
                                    "Fundi" + CHR(231) + CHR(227) + "o", ;
                                    IIF(!EMPTY(NVL(cursor_4c_OpPic.notas, "")), "Os", ;
                                        "Alian" + CHR(231) + "a")), 10)
            loc_cClassi2 = "[" + loc_cClassis + "]"

            IF loc_lResumo
                IF (SUBSTR(NVL(cursor_4c_CdGcr.OsAlFuns, ""), 1, 1) == "1" AND ;
                    loc_cClassis == PADC("Os", 10)) OR ;
                   (SUBSTR(NVL(cursor_4c_CdGcr.OsAlFuns, ""), 2, 1) == "1" AND ;
                    loc_cClassis == PADC("Alian" + CHR(231) + "a", 10)) OR ;
                   (SUBSTR(NVL(cursor_4c_CdGcr.OsAlFuns, ""), 3, 1) == "1" AND ;
                    loc_cClassis == PADC("Fundi" + CHR(231) + CHR(227) + "o", 10))

                    IF !THIS.CarregarComposicao(loc_cPro)
                        RETURN .F.
                    ENDIF

                    SELECT cursor_4c_PrCpo
                    SCAN
                        THIS.FecharCursor("cursor_4c_CdProC")
                        IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Cgrus " + ;
                                "FROM SigCdPro WHERE Cpros = " + ;
                                EscaparSQL(cursor_4c_PrCpo.Mats), ;
                                "cursor_4c_CdProC", "cursor_4c_CdProC") < 0
                            RETURN .F.
                        ENDIF
                        =SEEK(NVL(cursor_4c_CdProC.Cgrus, ""), "cursor_4c_CdGrp", "Cgrus")

                        IF !EMPTY(NVL(cursor_4c_CdPam.cGruEstPs, ""))
                            IF ALLTRIM(NVL(cursor_4c_CdProC.Cgrus, "")) != ;
                               ALLTRIM(NVL(cursor_4c_CdPam.cGruEstps, ""))
                                LOOP
                            ENDIF
                        ELSE
                            IF NVL(cursor_4c_CdGrp.SemiAcabs, 0) != 1
                                LOOP
                            ENDIF
                        ENDIF

                        loc_nQtd = loc_nQtde * cursor_4c_PrCpo.Qtds
                        IF cursor_4c_PrCpo.Fators = 0
                            loc_nPeso = loc_nQtde * cursor_4c_PrCpo.Qtds * cursor_4c_PrCpo.PesoMs
                        ELSE
                            loc_nPeso = loc_nQtde * cursor_4c_PrCpo.Qtds * cursor_4c_PrCpo.Fators
                        ENDIF
                        loc_nQtdePed = loc_nQtde * cursor_4c_PrCpo.QtsCons

                        SELECT TmpRelat
                        SET ORDER TO Pedra
                        IF !SEEK(loc_cFase + "1" + loc_cClassis + cursor_4c_PrCpo.Mats)
                            INSERT INTO TmpRelat (Fase, cFuncs, dFuncs, Cpros, Dpros, Unids, ;
                                    dFase, Nivel, Classis, CodCors, CodTams) ;
                                VALUES (loc_cFase, loc_cClassis, SPACE(40), ;
                                    cursor_4c_PrCpo.Mats, NVL(cursor_4c_CdProC.dpros, ""), ;
                                    NVL(cursor_4c_CdProC.Cunis, ""), cursor_4c_CdGcr.Descrs, ;
                                    1, loc_cClassi2, NVL(cursor_4c_OpPic.CodCors, ""), ;
                                    NVL(cursor_4c_OpPic.CodTams, ""))
                        ENDIF
                        REPLACE Qtde      WITH Qtde + loc_nQtd, ;
                                Peso      WITH Peso + loc_nPeso, ;
                                QtConsumo WITH QtConsumo + loc_nQtdePed IN TmpRelat

                        SELECT cursor_4c_PrCpo
                    ENDSCAN
                ENDIF
            ELSE
                loc_cNewFas = SPACE(10)
                IF loc_lChkSeq
                    THIS.FecharCursor("cursor_4c_ProFase")
                    IF THIS.ExecutarSQL("SELECT Produtos, Ordems, Grupos, Ordem2 " + ;
                            "FROM SigCdPrf WHERE Produtos = " + ;
                            EscaparSQL(cursor_4c_PdMvf.CodPds) + ;
                            "  AND Ordems >= " + FormatarNumeroSQL(cursor_4c_PdMvf.Ordems, 0) + ;
                            " ORDER BY Produtos, Ordems, ordem2, Grupos", ;
                            "cursor_4c_ProFase", "cursor_4c_ProFase") < 0
                        RETURN .F.
                    ENDIF
                    SELECT cursor_4c_ProFase
                    GO TOP
                    loc_cNewFas = SPACE(10)
                    IF !EOF()
                        DO WHILE !EOF() AND Ordems = cursor_4c_PdMvf.Ordems
                            SKIP
                        ENDDO
                        IF !EOF() AND cursor_4c_ProFase.Ordems = cursor_4c_PdMvf.Ordems + 1
                            loc_cNewFas = cursor_4c_ProFase.Grupos
                        ENDIF
                    ENDIF

                    IF !EMPTY(loc_cPFase) AND ALLTRIM(loc_cNewFas) != loc_cPFase
                        SELECT cursor_4c_OpPic
                        LOOP
                    ENDIF
                ENDIF

                SELECT TmpRelat
                SET ORDER TO NopPrTm
                IF !SEEK(loc_cOp + loc_cSeq + PADR(loc_cCliente, 10) + ;
                         PADR(loc_cPro, 14) + PADR(loc_cCodTams, 4))
                    =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

                    INSERT INTO TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, ;
                            Unids, Fase, Iclis, RClis, Envelope, Dopes, Contas, cfuncs, ;
                            dfuncs, Colecoes, Reffs, Notas, DtEncerra, Dpros, DtEmis, ;
                            PrazoEnts, CproEqs, Abrevs, Numes, dFase, codCors, codTams) ;
                        VALUES (loc_nTipo, loc_nTipo2, loc_cOp, loc_cSeq, ;
                            ConverterParaData(NVL(cursor_4c_OpPic.DataEs, {})), ;
                            cursor_4c_PdMvf.CodPds, NVL(cursor_4c_PdMvf.Datas, {}), ;
                            cursor_4c_CdPro.Cunis, cursor_4c_PdMvf.Grupods, loc_cCliente, ;
                            loc_cNomeCliente, cursor_4c_PdMvf.Nenvs, cursor_4c_CdGcr.Descrs, ;
                            loc_cCliente, cursor_4c_PdMvf.Contads, cursor_4c_CdCli.Rclis, ;
                            NVL(cursor_4c_CdPro.Colecoes, ""), NVL(cursor_4c_CdPro.Reffs, ""), ;
                            NVL(cursor_4c_OpPic.Notas, ""), par_dEncerra, ;
                            IIF(loc_lDesc, NVL(cursor_4c_CdPro.Dpros, ""), ""), ;
                            ConverterParaData(NVL(cursor_4c_OpPic.Datas, {})), ;
                            ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                            NVL(cursor_4c_CdPro.Cproeqs, ""), cursor_4c_CdOpe.Abrevs, ;
                            cursor_4c_OpPic.Numes, cursor_4c_CdGcr.Descrs, ;
                            NVL(cursor_4c_OpPic.CodCors, ""), NVL(cursor_4c_OpPic.codTams, ""))

                    REPLACE Prevs WITH ConverterParaData(NVL(IIF(loc_lImpVcO, ;
                                            cursor_4c_OpPic.DataEs, ;
                                            cursor_4c_OpPic.PrazoEnts), {})), ;
                            Dopes WITH cursor_4c_CdOpe.Abrevs + " " + ;
                                       STR(cursor_4c_OpPic.Numes, 6) IN TmpRelat

                    IF loc_lTipMat
                        REPLACE Classis WITH loc_cClassi2 IN TmpRelat
                    ENDIF

                    IF loc_nFoto = 1
                        REPLACE Rclis WITH cursor_4c_CdCli.Rclis, ;
                                nDias WITH 0 IN TmpRelat
                        THIS.GravarImagemProduto(cursor_4c_PdMvf.CodPds, ;
                            NVL(cursor_4c_CdPro.FigJpgs, ""))
                    ENDIF

                    IF loc_lChkSeq
                        =SEEK(loc_cNewFas, "cursor_4c_CdGcr", "Codigos")
                        REPLACE pFase  WITH loc_cNewFas, ;
                                pDfase WITH cursor_4c_CdGcr.Descrs IN TmpRelat
                    ENDIF
                ENDIF

                REPLACE Peso WITH Peso + (cursor_4c_CdPro.PesoMs * loc_nQtde), ;
                        Qtde WITH Qtde + loc_nQtde IN TmpRelat
            ENDIF

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarFaseSintetico - PROCEDURE tratafasst do legado (Tipo 9).
    * Agrupa por material principal + fase e acumula a quantidade de consumo
    * dos componentes semiacabados.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarFaseSintetico(par_dEncerra)
        LOCAL loc_nTipo, loc_nTipo2, loc_cGru, loc_cCta, loc_cPedido
        LOCAL loc_nNPedido, loc_nCodObs, loc_cClas, loc_cTpGOps, loc_nTpp
        LOCAL loc_dDtIvp, loc_dDtFvp, loc_cSQL, loc_cOp, loc_cSeq, loc_cFase
        LOCAL loc_cMatP, loc_nQtde, loc_nQtC

        loc_nTipo    = THIS.this_nTipo
        loc_nTipo2   = 0
        loc_cGru     = ALLTRIM(THIS.this_cGrupoClienteFSintetico)
        loc_cCta     = ALLTRIM(THIS.this_cContaClienteFSintetico)
        loc_cPedido  = ALLTRIM(THIS.this_cPedidoFSintetico)
        loc_nNPedido = THIS.this_nNumeroFSintetico
        loc_nCodObs  = THIS.this_nCodObs
        loc_cClas    = ALLTRIM(THIS.this_cClasseFSintetico)
        loc_cTpGOps  = ALLTRIM(THIS.this_cTgOpsFSintetico)
        loc_nTpp     = THIS.this_nTpProFSintetico

        loc_dDtIvp = fDtoSQL(THIS.this_dDtInicialFSintetico)
        loc_dDtFvp = fDtoSQL(THIS.this_dDtFinalFSintetico, "23:59:59")

        SELECT TmpRelat
        SET ORDER TO Fase

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, " + ;
            "a.cIdChaves, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, " + ;
            "b.PrazoEnts, b.CodObs " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            IIF(EMPTY(loc_cPedido), "", "  AND a.Dopes = " + EscaparSQL(loc_cPedido) + " ") + ;
            IIF(EMPTY(loc_nNPedido), "", ;
                "  AND a.Numes = " + FormatarNumeroSQL(loc_nNPedido, 0) + " ") + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, b.CodObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")
            IF !INLIST(NVL(cursor_4c_CdOpe.Globalizas, 0), 1, 2) AND ;
               !INLIST(NVL(cursor_4c_CdOpe.Servicos, 0), 1, 2)
                LOOP
            ENDIF

            *-- Richard 03/02/2011 - grupo e conta tratados separadamente
            IF !EMPTY(loc_cGru) AND ;
               ALLTRIM(IIF(NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR ;
                           NVL(cursor_4c_CdOpe.Servicos, 0) = 1, ;
                           cursor_4c_OpPic.GrupoOs, cursor_4c_OpPic.GrupoDs)) != loc_cGru
                LOOP
            ENDIF
            IF !EMPTY(loc_cCta) AND ;
               ALLTRIM(IIF(NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR ;
                           NVL(cursor_4c_CdOpe.Servicos, 0) = 1, ;
                           cursor_4c_OpPic.ContaOs, cursor_4c_OpPic.ContaDs)) != loc_cCta
                LOOP
            ENDIF
            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF
            *-- Tiago - 30/01/2012 - filtro de data de entrega dos pedidos
            IF !(EMPTY(THIS.this_dDtFinalFSintetico) OR ;
                 BETWEEN(NVL(cursor_4c_OpPic.PrazoEnts, {}), loc_dDtIvp, loc_dDtFvp))
                LOOP
            ENDIF
            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp   = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq  = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            loc_cFase = cursor_4c_PdMvf.GrupoDs

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, " + ;
                    "Cgrus, CravCers, cproeqs, Sgrus, CuniPs, cClass, MatPrincs " + ;
                    "FROM SigCdPro WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            IF !EMPTY(loc_cClas) AND ALLTRIM(NVL(cursor_4c_CdPro.cClass, "")) != loc_cClas
                LOOP
            ENDIF

            IF (loc_nTpp = 1 AND NVL(cursor_4c_CdPro.CravCers, 0) != 1) OR ;
               (loc_nTpp = 2 AND NVL(cursor_4c_CdPro.CravCers, 0) = 1)
                LOOP
            ENDIF

            =SEEK(NVL(cursor_4c_CdPro.Cgrus, ""), "cursor_4c_CdGrp", "Cgrus")
            =SEEK(NVL(cursor_4c_CdGrp.Mercs, ""), "cursor_4c_CdGpr", "Codigos")

            loc_cMatP = IIF(!EMPTY(NVL(cursor_4c_CdPro.MatPrincs, "")), ;
                            cursor_4c_CdPro.MatPrincs, ;
                            IIF(!EMPTY(NVL(cursor_4c_CdGpr.Matprincs, "")), ;
                                cursor_4c_CdGpr.MatPrincs, ;
                                NVL(cursor_4c_CdPam.Ouros, "")))

            =SEEK(loc_cFase, "cursor_4c_CdGcr", "Codigos")

            loc_nQtde = cursor_4c_OpPic.Qtds

            SELECT TmpRelat
            IF !SEEK(PADR(loc_cMatP, 14) + PADR(loc_cFase, 10), "TmpRelat", "Fase")
                =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

                INSERT INTO TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, ;
                        Fase, Envelope, Dopes, Contas, cfuncs, dfuncs, Linhas, DtEncerra, ;
                        MatPrincs) ;
                    VALUES (loc_nTipo, loc_nTipo2, loc_cOp, loc_cSeq, ;
                        ConverterParaData(NVL(cursor_4c_OpPic.Dataes, {})), ;
                        cursor_4c_PdMvf.CodPds, NVL(cursor_4c_PdMvf.Datas, {}), ;
                        cursor_4c_CdPro.Cunis, cursor_4c_PdMvf.Grupods, ;
                        cursor_4c_PdMvf.Nenvs, cursor_4c_CdGcr.Descrs, loc_cGru + loc_cCta, ;
                        cursor_4c_PdMvf.Contads, cursor_4c_CdCli.Rclis, ;
                        NVL(cursor_4c_CdPro.Linhas, ""), par_dEncerra, loc_cMatP)
            ENDIF
            REPLACE Peso WITH Peso + (cursor_4c_CdPro.PesoMs * loc_nQtde), ;
                    Qtde WITH Qtde + loc_nQtde IN TmpRelat

            loc_nQtC = 0
            THIS.FecharCursor("cursor_4c_PrCpo")
            IF THIS.ExecutarSQL("SELECT a.mats, a.QtScons, a.cIdChaves, b.Cgrus " + ;
                    "FROM SigPrCpo a, SigCdPro b " + ;
                    "WHERE a.CPros = " + EscaparSQL(cursor_4c_PdMvf.CodPds) + ;
                    "  AND a.Mats = b.Cpros " + ;
                    "ORDER BY a.mats, a.QtScons, a.cIdChaves, b.Cgrus", ;
                    "cursor_4c_PrCpo", "cursor_4c_PrCpo") < 0
                RETURN .F.
            ENDIF

            SELECT cursor_4c_PrCpo
            SCAN
                =SEEK(NVL(cursor_4c_PrCpo.Cgrus, ""), "cursor_4c_CdGrp", "Cgrus")

                IF !EMPTY(NVL(cursor_4c_CdPam.cGruEstPs, ""))
                    IF ALLTRIM(NVL(cursor_4c_PrCpo.Cgrus, "")) != ;
                       ALLTRIM(NVL(cursor_4c_CdPam.cGruEstps, ""))
                        LOOP
                    ENDIF
                ELSE
                    IF NVL(cursor_4c_CdGrp.SemiAcabs, 0) != 1
                        LOOP
                    ENDIF
                ENDIF

                SELECT cursor_4c_PrCpo
                loc_nQtC = loc_nQtC + NVL(cursor_4c_PrCpo.QtScons, 0)
            ENDSCAN

            SELECT TmpRelat
            REPLACE QtConsumo WITH QtConsumo + (loc_nQtC * loc_nQtde) IN TmpRelat

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarComposicao - Bloco de composicao (SigPrCpo + SigCdPro + SigCdUni
    * + SigCdGrp) que o legado repete identico em tratafasan e tratapedra,
    * seguido do SELECT que normaliza os NULLs do LEFT JOIN.
    * Resultado em cursor_4c_PrCpo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarComposicao(par_cProduto)
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        THIS.FecharCursor("cursor_4c_Compo")
        IF THIS.ExecutarSQL("SELECT a.Mats, a.Qtds, a.QtsCons, b.CUnis, b.CGrus, " + ;
                "b.PesoMs, b.DPros, c.Fators, d.DGrus, d.CEstoqs " + ;
                "FROM SigPrCpo a " + ;
                "     LEFT JOIN SigCdPro b ON a.Mats  = b.CPros " + ;
                "     LEFT JOIN SigCdUni c ON b.CUnis = c.CUnis " + ;
                "     LEFT JOIN SigCdGrp d ON b.CGrus = d.CGrus " + ;
                "WHERE a.CPros = " + EscaparSQL(par_cProduto), ;
                "cursor_4c_Compo", "cursor_4c_Compo") >= 0

            THIS.FecharCursor("cursor_4c_PrCpo")
            SELECT Mats, Qtds, QtsCons, NVL(CUnis, "") AS CUnis, NVL(CGrus, "") AS CGrus, ;
                   NVL(PesoMs, 0) AS PesoMs, NVL(DPros, "") AS DPros, ;
                   NVL(Fators, 0) AS Fators, NVL(DGrus, "") AS DGrus, ;
                   NVL(CEstoqs, 0) AS CEstoqs ;
                FROM cursor_4c_Compo ;
                INTO CURSOR cursor_4c_PrCpo READWRITE
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarEntrega - PROCEDURE trataentrega do legado (Tipo 11 - por Data de
    * Entrega do Pedido). O periodo eh o do container Previsao e o filtro eh
    * aplicado no VFP sobre o prazo de entrega de SigMvCab.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarEntrega(par_dEncerra)
        LOCAL loc_nTipo, loc_nTipo2, loc_lDesc, loc_nCodObs, loc_dDatai
        LOCAL loc_dDataf, loc_cTpGOps, loc_cSQL, loc_nQtde, loc_dPrev
        LOCAL loc_cOp, loc_cSeq, loc_cPro, loc_cCodTam, loc_nEnv

        loc_nTipo   = THIS.this_nTipo
        loc_nTipo2  = THIS.this_nOrdemGeral
        loc_lDesc   = THIS.this_lDescricaoPrevisao
        loc_nCodObs = THIS.this_nCodObs
        loc_dDatai  = THIS.this_dDtInicialPrevisao
        loc_dDataf  = THIS.this_dDtFinalPrevisao
        loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsPrevisao)

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, " + ;
            "a.cIdChaves, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, " + ;
            "b.PrazoEnts, b.codObs, a.CodTams " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND NOT a.Qtds = 0 " + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            loc_nQtde = cursor_4c_OpPic.Qtds

            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")
            IF !INLIST(NVL(cursor_4c_CdOpe.Globalizas, 0), 1, 2) AND ;
               !INLIST(NVL(cursor_4c_CdOpe.Servicos, 0), 1, 2)
                LOOP
            ENDIF
            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF
            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            SELECT cursor_4c_OpPic
            *-- TTOD() aceita so DATETIME (regra #16): PrazoEnts eh datetime no
            *   schema, mas ConverterParaData normaliza qualquer um dos casos
            loc_dPrev = ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {}))

            IF !BETWEEN(loc_dPrev, loc_dDatai, loc_dDataf)
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp     = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq    = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            loc_cPro    = cursor_4c_PdMvf.codPds
            loc_cCodTam = NVL(cursor_4c_OpPic.CodTams, "")
            loc_nEnv    = 0

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, " + ;
                    "Cgrus, CravCers, cproeqs, Sgrus, CuniPs FROM SigCdPro " + ;
                    "WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

            SELECT TmpRelat
            SET ORDER TO PrevOpPrTm
            IF !SEEK(DTOS(loc_dPrev) + loc_cOp + loc_cSeq + PADR(loc_cPro, 14) + ;
                     PADR(loc_cCodTam, 4))
                INSERT INTO TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, ;
                        Fase, Contas, dfuncs, Linhas, DtEncerra, Dpros, envelope, CodTams) ;
                    VALUES (loc_nTipo, loc_nTipo2, loc_cOp, loc_cSeq, loc_dPrev, ;
                        cursor_4c_PdMvf.CodPds, NVL(cursor_4c_PdMvf.Datas, {}), ;
                        cursor_4c_CdPro.Cunis, cursor_4c_PdMvf.Grupods, ;
                        cursor_4c_PdMvf.Contads, cursor_4c_CdCli.Rclis, ;
                        NVL(cursor_4c_CdPro.Linhas, ""), par_dEncerra, ;
                        IIF(loc_lDesc, NVL(cursor_4c_CdPro.Dpros, ""), ""), ;
                        cursor_4c_PdMvf.Nenvs, NVL(cursor_4c_OpPic.CodTams, ""))
            ENDIF
            REPLACE Peso WITH Peso + (cursor_4c_CdPro.PesoMs * loc_nQtde), ;
                    Qtde WITH Qtde + loc_nQtde IN TmpRelat

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarEntregaConserto - PROCEDURE trataentregaconserto do legado
    * (Tipo 17 - Data de Entrega do Pedido de Conserto).
    * Rafael - 25/09/2017: o periodo entra direto na query (os joins amarram o
    * pedido da loja pela numeracao: empresa = ROUND(Numps/10000000,0) e
    * numero = resto - 2000000) e o filtro VFP por periodo fica comentado no
    * legado - transcrito assim, sem o Between em memoria.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarEntregaConserto(par_dEncerra)
        LOCAL loc_nTipo, loc_nTipo2, loc_lDesc, loc_nCodObs, loc_cTpGOps
        LOCAL loc_cEmps, loc_cUfs, loc_dDtI, loc_dDtF, loc_cSQL, loc_nQtde
        LOCAL loc_dPrev, loc_cOp, loc_cSeq, loc_nEnv

        loc_nTipo   = THIS.this_nTipo
        loc_nTipo2  = THIS.this_nOrdemGeral
        loc_lDesc   = THIS.this_lDescricaoPrevisao
        loc_nCodObs = THIS.this_nCodObs
        loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsPrevisao)
        loc_cEmps   = ALLTRIM(THIS.this_cEmpresaPrevisao)
        loc_cUfs    = ALLTRIM(THIS.this_cEstadoPrevisao)

        loc_dDtI = fDtoSQL(THIS.this_dDtInicialPrevisao)
        loc_dDtF = fDtoSQL(THIS.this_dDtFinalPrevisao, "23:59:59")

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, " + ;
            "a.cIdChaves, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, " + ;
            "ISNULL(c.prazoents, b.prazoents) AS prazoents, b.codObs, e.estas, " + ;
            "b.Emps AS Empresa " + ;
            "FROM SigOpPic a " + ;
            "JOIN SigMvCab b ON a.EmpDopNums = b.EmpDopNums " + ;
            "JOIN SigCdEmp d ON d.nemps = ROUND(a.Numps/10000000,0) " + ;
            "JOIN Sigmvcab c ON c.empdopnums = d.cemps + " + ;
            EscaparSQL(ALLTRIM(NVL(cursor_4c_CdPam.opconsljs, ""))) + ;
            " + str(rtrim(ltrim(a.Numps-(ROUND(a.Numps/10000000,0)*10000000)-2000000)),6) " + ;
            "JOIN SigCdEmp e ON b.Emps = e.cemps " + ;
            "WHERE 0 = 0 " + ;
            "  AND a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND ISNULL(c.prazoents, b.prazoents) BETWEEN " + FormatarDataSQL(loc_dDtI) + ;
            " AND " + FormatarDataSQL(loc_dDtF) + " " + ;
            "  AND NOT a.Qtds = 0 " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            loc_nQtde = cursor_4c_OpPic.Qtds

            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")
            IF !INLIST(NVL(cursor_4c_CdOpe.Globalizas, 0), 1, 2) AND ;
               !INLIST(NVL(cursor_4c_CdOpe.Servicos, 0), 1, 2)
                LOOP
            ENDIF
            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF
            IF !EMPTY(loc_cEmps) AND ALLTRIM(NVL(cursor_4c_OpPic.Empresa, "")) != loc_cEmps
                LOOP
            ENDIF
            IF !EMPTY(loc_cUfs) AND ALLTRIM(NVL(cursor_4c_OpPic.estas, "")) != loc_cUfs
                LOOP
            ENDIF
            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            SELECT cursor_4c_OpPic
            loc_dPrev = ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {}))

            SELECT cursor_4c_PdMvf
            loc_cOp  = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            loc_nEnv = 0

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, " + ;
                    "Cgrus, CravCers, cproeqs, Sgrus, CuniPs FROM SigCdPro " + ;
                    "WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

            SELECT TmpRelat
            SET ORDER TO PrevOp
            IF !SEEK(DTOS(loc_dPrev) + loc_cOp + loc_cSeq)
                INSERT INTO TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, ;
                        Fase, Contas, dfuncs, Linhas, DtEncerra, Dpros, envelope) ;
                    VALUES (loc_nTipo, loc_nTipo2, loc_cOp, loc_cSeq, loc_dPrev, ;
                        cursor_4c_PdMvf.codPds, NVL(cursor_4c_PdMvf.DataS, {}), ;
                        cursor_4c_CdPro.Cunis, cursor_4c_PdMvf.Grupods, ;
                        cursor_4c_PdMvf.ContaDs, cursor_4c_CdCli.Rclis, ;
                        NVL(cursor_4c_CdPro.Linhas, ""), par_dEncerra, ;
                        IIF(loc_lDesc, NVL(cursor_4c_CdPro.Dpros, ""), ""), ;
                        cursor_4c_PdMvf.Nenvs)
            ENDIF
            REPLACE Peso WITH Peso + (cursor_4c_CdPro.PesoMs * loc_nQtde), ;
                    Qtde WITH Qtde + loc_nQtde IN TmpRelat

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarGrandeGrupo - PROCEDURE tratagg do legado.
    * Atende os Tipos 15 (Grande Grupo) e 16 (Resumo por Material): rateia a
    * necessidade de material (SigCdNei) pelo percentual que cada operacao
    * representa na quantidade total da OP.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarGrandeGrupo()
        LOCAL loc_nQuebra, loc_cTpGOps, loc_nTipo, loc_nQT, loc_nQtde, loc_nPCT
        LOCAL loc_cOp, loc_cSeq, loc_cFase, loc_cFunc, loc_cChaveOrig

        loc_nQuebra = THIS.this_nQuebraGrdGrupo
        loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsGrdGrupo)
        loc_nTipo   = THIS.this_nTipo

        SELECT TmpRelat
        SET ORDER TO GrdGrupo

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL("SELECT Dopes, CodTgOps, SUM(Qtds) AS Qtds FROM SigOpPic " + ;
                "WHERE Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
                "GROUP BY Dopes, CodTgOps", "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SUM Qtds TO loc_nQT
        SCAN
            loc_nQtde = cursor_4c_OpPic.Qtds
            *-- Guard de divisao por zero: quando loc_nQT eh 0 todas as linhas
            *   tem Qtds 0 e caem no LOOP abaixo, entao o resultado nao muda -
            *   so evita o erro de runtime que o legado nao previne.
            loc_nPCT  = loc_nQtde / IIF(loc_nQT = 0, 1, loc_nQT)

            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes) OR loc_nQtde = 0
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp   = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq  = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")

            loc_cFase = IIF(INLIST(loc_nQuebra, 1, 2), cursor_4c_PdMvf.GrupoDs, SPACE(10))
            loc_cFunc = IIF(INLIST(loc_nQuebra, 1, 3), cursor_4c_PdMvf.ContaDs, SPACE(10))

            =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")
            =SEEK(cursor_4c_PdMvf.GrupoDs, "cursor_4c_CdGcr", "Codigos")
            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")

            THIS.FecharCursor("cursor_4c_Nensi")
            IF THIS.ExecutarSQL("SELECT a.emps, a.Dopps, a.Numps, a.Cmats, a.qtds, a.pesos, " + ;
                    "a.peso2s, a.CodCors, a.CodTams, c.Cgrus, c.Cunis, c.Cunips, c.dpros " + ;
                    "FROM SigCdNei a, SigCdNec b, SigCdPro c " + ;
                    "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
                    "  AND a.Empdnps = b.EmpDnps " + ;
                    "  AND a.cmats = c.cpros " + ;
                    "ORDER BY b.CidChaves DESC", "cursor_4c_Nensi", "cursor_4c_Nensi") < 0
                RETURN .F.
            ENDIF

            *-- Acha a primeira necessidade cuja operacao agrupa componentes
            SELECT cursor_4c_Nensi
            SCAN
                =SEEK(cursor_4c_Nensi.Dopps, "cursor_4c_CdOpd", "Dopps")
                IF !INLIST(NVL(cursor_4c_CdOpd.SepPedras, 0), 1, 3, 4) AND ;
                   NVL(cursor_4c_CdOpd.GrComps, 0) = 1
                    EXIT
                ENDIF
            ENDSCAN

            loc_cChaveOrig = cursor_4c_Nensi.Emps + cursor_4c_Nensi.Dopps + ;
                             STR(cursor_4c_Nensi.Numps, 10)

            SCAN WHILE Emps + Dopps + STR(Numps, 10) == loc_cChaveOrig
                IF cursor_4c_Nensi.Pesos = 0 AND cursor_4c_Nensi.Qtds = 0
                    LOOP
                ENDIF
                =SEEK(NVL(cursor_4c_Nensi.Cgrus, ""), "cursor_4c_CdGrp", "Cgrus")
                =SEEK(NVL(cursor_4c_CdGrp.Mercs, ""), "cursor_4c_CdGpr", "Codigos")

                IF loc_nTipo = 15
                    SELECT TmpRelat
                    SET ORDER TO GrdGrupo
                    IF !SEEK(STR(1, 2) + PADR(loc_cFase, 10) + PADR(loc_cFunc, 10) + ;
                             PADR(NVL(cursor_4c_CdGrp.Mercs, ""), 3) + ;
                             PADR(NVL(cursor_4c_Nensi.Cunis, ""), 3) + ;
                             PADR(NVL(cursor_4c_Nensi.cUniPs, ""), 3))
                        INSERT INTO TmpRelat (Tipo, Fase, Dfase, Cfuncs, dFuncs, Mercs, ;
                                dMercs, cUnis, cUniPs) ;
                            VALUES (1, loc_cFase, ;
                                IIF(!EMPTY(loc_cFase), cursor_4c_CdGcr.Descrs, ""), ;
                                loc_cFunc, ;
                                IIF(!EMPTY(loc_cFunc), cursor_4c_CdCli.Rclis, ""), ;
                                NVL(cursor_4c_CdGrp.Mercs, ""), NVL(cursor_4c_CdGpr.Descs, ""), ;
                                NVL(cursor_4c_Nensi.CUnis, ""), NVL(cursor_4c_Nensi.cUniPs, ""))
                    ENDIF
                ELSE
                    SELECT TmpRelat
                    SET ORDER TO ResumoMat
                    IF !SEEK(STR(1, 2) + PADR(loc_cFase, 10) + PADR(loc_cFunc, 10) + ;
                             PADR(NVL(cursor_4c_Nensi.cMats, ""), 14))
                        INSERT INTO TmpRelat (Tipo, Fase, Dfase, Cfuncs, dFuncs, cUnis, ;
                                cUniPs, Cpros, Dpros) ;
                            VALUES (1, loc_cFase, ;
                                IIF(!EMPTY(loc_cFase), cursor_4c_CdGcr.Descrs, ""), ;
                                loc_cFunc, ;
                                IIF(!EMPTY(loc_cFunc), cursor_4c_CdCli.Rclis, ""), ;
                                NVL(cursor_4c_Nensi.CUnis, ""), NVL(cursor_4c_Nensi.cUniPs, ""), ;
                                NVL(cursor_4c_Nensi.cMats, ""), NVL(cursor_4c_Nensi.Dpros, ""))
                    ENDIF
                ENDIF

                REPLACE Qtd1s WITH Qtd1s + (cursor_4c_Nensi.Qtds * loc_nPCT), ;
                        Qtd2s WITH Qtd2s + (cursor_4c_Nensi.Peso2s * loc_nPCT), ;
                        Peso  WITH Peso + (cursor_4c_Nensi.Pesos * loc_nPCT) IN TmpRelat

                SELECT cursor_4c_Nensi
            ENDSCAN

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarPedra - PROCEDURE tratapedra do legado (Tipo 13 - Resumo de
    * Composicao / Pedras). Explode a composicao do produto por fase e conta,
    * opcionalmente quebrando por OP.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarPedra()
        LOCAL loc_lQuebra, loc_cTpGOps, loc_cSetor, loc_cProduto, loc_nQtde
        LOCAL loc_cFase, loc_cConta, loc_cPro, loc_cOp, loc_cSeq
        LOCAL loc_nQtd, loc_nPeso, loc_nQtdePed

        loc_lQuebra  = THIS.this_lQuebraOpResumo
        loc_cTpGOps  = ALLTRIM(THIS.this_cTgOpsResumo)
        loc_cSetor   = ALLTRIM(THIS.this_cFaseResumo)
        loc_cProduto = ALLTRIM(THIS.this_cProdutoResumo)

        SELECT TmpRelat
        SET ORDER TO Pedra

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL("SELECT a.Cpros, a.Dopes, a.CodTgOps, SUM(a.Qtds) AS Qtds " + ;
                "FROM SigOpPic a " + ;
                "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
                "GROUP BY a.Cpros, a.Dopes, a.CodTgOps ORDER BY a.Cpros", ;
                "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cFase  = cursor_4c_PdMvf.GrupoDs
            loc_cConta = cursor_4c_PdMvf.ContaDs
            loc_cPro   = cursor_4c_PdMvf.CodPds
            loc_cOp    = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq   = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")

            IF !EMPTY(loc_cSetor) AND loc_cSetor != ALLTRIM(loc_cFase)
                LOOP
            ENDIF

            =SEEK(loc_cFase, "cursor_4c_CdGcr", "Codigos")

            loc_nQtde = cursor_4c_OpPic.Qtds

            IF !THIS.CarregarComposicao(loc_cPro)
                RETURN .F.
            ENDIF

            SELECT cursor_4c_PrCpo
            SCAN
                =SEEK(NVL(cursor_4c_PrCpo.Cgrus, ""), "cursor_4c_CdGrp", "Cgrus")

                IF !EMPTY(NVL(cursor_4c_CdPam.cGruEstPs, ""))
                    IF ALLTRIM(NVL(cursor_4c_PrCpo.Cgrus, "")) != ;
                       ALLTRIM(NVL(cursor_4c_CdPam.cGruEstps, ""))
                        LOOP
                    ENDIF
                ENDIF
                *-- Tiago - 26/11/2015 - o legado comentou o filtro por
                *   SemiAcabs aqui de proposito: deve filtrar qualquer
                *   componente, nao so semiacabado

                IF !EMPTY(loc_cProduto) AND loc_cProduto != ALLTRIM(cursor_4c_PrCpo.mats)
                    LOOP
                ENDIF

                loc_nQtd = loc_nQtde * cursor_4c_PrCpo.Qtds
                IF cursor_4c_PrCpo.Fators = 0
                    loc_nPeso = loc_nQtde * cursor_4c_PrCpo.Qtds * cursor_4c_PrCpo.PesoMs
                ELSE
                    loc_nPeso = loc_nQtde * cursor_4c_PrCpo.Qtds * cursor_4c_PrCpo.Fators
                ENDIF
                loc_nQtdePed = loc_nQtde * cursor_4c_PrCpo.QtsCons

                =SEEK(loc_cConta, "cursor_4c_CdCli", "IClis")

                SELECT TmpRelat
                IF !loc_lQuebra
                    SET ORDER TO Pedra
                    IF !SEEK(PADR(loc_cFase, 10) + "1" + PADR(loc_cConta, 10) + ;
                             PADR(cursor_4c_PrCpo.Mats, 14))
                        INSERT INTO TmpRelat (Fase, cFuncs, dFuncs, Cpros, Dpros, Unids, ;
                                dFase, Nivel) ;
                            VALUES (loc_cFase, loc_cConta, cursor_4c_CdCli.Rclis, ;
                                cursor_4c_PrCpo.Mats, cursor_4c_PrCpo.dpros, ;
                                cursor_4c_PrCpo.Cunis, cursor_4c_CdGcr.Descrs, 1)
                    ENDIF
                ELSE
                    SET ORDER TO PedraQ
                    IF !SEEK(PADR(loc_cFase, 10) + PADR(loc_cConta, 10) + "1" + loc_cOp + ;
                             loc_cSeq + PADR(loc_cPro, 14) + PADR(cursor_4c_PrCpo.Mats, 14))
                        INSERT INTO TmpRelat (Fase, cFuncs, dFuncs, Cpros, Dpros, Unids, ;
                                dFase, Nivel, Op, Sequencia, Mats) ;
                            VALUES (loc_cFase, loc_cConta, cursor_4c_CdCli.Rclis, ;
                                cursor_4c_PrCpo.Mats, cursor_4c_PrCpo.dpros, ;
                                cursor_4c_PrCpo.Cunis, cursor_4c_CdGcr.Descrs, 1, ;
                                loc_cOp, loc_cSeq, loc_cPro)
                    ENDIF
                ENDIF
                REPLACE Qtde      WITH Qtde + loc_nQtd, ;
                        Peso      WITH Peso + loc_nPeso, ;
                        QtConsumo WITH QtConsumo + loc_nQtdePed IN TmpRelat

                SELECT cursor_4c_PrCpo
            ENDSCAN

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * MontarCabecalho - Segunda metade da PROCEDURE processamento do legado:
    * monta titulo/subtitulo, escolhe a ordem de TmpRelat por Tipo e dispara os
    * blocos de totalizacao, terminando no Create Cursor dbCabecalho + Insert.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE MontarCabecalho(par_nTipo, par_nTipo2, par_dIniEnc, par_dFimEnc)
        LOCAL loc_cOperacao, loc_cOperacao2, loc_nCont, loc_nCont2, loc_cSubO
        LOCAL loc_cCab, loc_cSub, loc_cSub2, loc_cEmp, loc_cCliente, loc_cPed
        LOCAL loc_cVdd, loc_dDatai, loc_dDataf, loc_dDatai2, loc_dDataf2
        LOCAL loc_cPedido, loc_cClas, loc_cNPedido

        *-- Lista das operacoes marcadas na grade Movimentacao
        loc_cOperacao  = ""
        loc_cOperacao2 = ""
        IF USED(THIS.this_cCursorTipoOp)
            SELECT (THIS.this_cCursorTipoOp)
            GO TOP
            LOCATE FOR Marca = 0
            IF EOF()
                loc_cOperacao  = "Movimen" + CHR(231) + CHR(227) + "o: Todas"
                loc_cOperacao2 = ""
            ELSE
                loc_nCont  = 0
                loc_nCont2 = IIF((par_nTipo = 2 AND EMPTY(THIS.this_cPedido)) OR ;
                                 (par_nTipo = 3 AND EMPTY(THIS.this_cProduto)), 1, 0)
                SCAN
                    IF Marca = 1
                        IF LEN(loc_cOperacao) > 230
                            loc_cOperacao2 = loc_cOperacao2 + ;
                                ALLTRIM(EVALUATE(THIS.this_cCursorTipoOp + ".Dopes")) + " / "
                            loc_nCont = loc_nCont + 1
                        ELSE
                            loc_cOperacao = loc_cOperacao + ;
                                ALLTRIM(EVALUATE(THIS.this_cCursorTipoOp + ".Dopes")) + " / "
                            loc_nCont = loc_nCont + 1
                        ENDIF
                    ENDIF
                ENDSCAN
            ENDIF
        ENDIF

        *-- Lista das OPs marcadas (tipos 7 e 9)
        loc_cSubO = ""
        IF USED("cursor_4c_NopSel")
            SELECT cursor_4c_NopSel
            SCAN
                loc_cSubO = loc_cSubO + ALLTRIM(STR(cursor_4c_NopSel.Nops)) + " / "
            ENDSCAN
        ENDIF

        loc_cSub2 = loc_cOperacao2
        loc_cSub  = ""

        SELECT TmpRelat
        loc_cCab = "OP's " + IIF(THIS.this_lEncerrada, ;
            "Encerradas [" + DTOC(ConverterParaData(par_dIniEnc)) + "-" + ;
                DTOC(ConverterParaData(par_dFimEnc)) + "] ", ;
            "Pendentes ")

        DO CASE
            CASE par_nTipo = 1
                SELECT TmpRelat
                DO CASE
                    CASE THIS.this_nOrdemConta = 1
                        SET ORDER TO FaseOp
                    CASE THIS.this_nOrdemConta = 2
                        SET ORDER TO FaseAn
                    CASE THIS.this_nOrdemConta = 3
                        SET ORDER TO FaseAn2
                    OTHERWISE
                        SET ORDER TO FaseAn3
                ENDCASE

                loc_cCab = loc_cCab + "por Conta"

                THIS.FecharCursor("cursor_4c_Cliente")
                =THIS.ExecutarSQL("SELECT IClis, RClis FROM SigCdCli WHERE IClis = " + ;
                    EscaparSQL(ALLTRIM(THIS.this_cContaConta)), ;
                    "cursor_4c_Cliente", "cursor_4c_Cliente")

                loc_dDatai  = THIS.this_dDataiConta
                loc_dDataf  = THIS.this_dDatafConta
                loc_dDatai2 = THIS.this_dVOpIConta
                loc_dDataf2 = THIS.this_dVOpfConta

                loc_cCliente = ALLTRIM(THIS.this_cGrupoConta) + ALLTRIM(THIS.this_cContaConta)
                loc_cVdd     = ALLTRIM(THIS.this_cVendsConta)

                SELECT TmpRelat
                loc_cSub = IIF(EMPTY(loc_cCliente), "", ;
                               "Conta : " + ALLTRIM(loc_cCliente) + "-" + ;
                               ALLTRIM(NVL(cursor_4c_Cliente.RClis, ""))) + ;
                           IIF(EMPTY(loc_cOperacao), "", ;
                               IIF(EMPTY(loc_cCliente), "", " - ") + ;
                               "Movimenta" + CHR(231) + CHR(227) + "o : " + ALLTRIM(loc_cOperacao)) + ;
                           IIF(EMPTY(loc_cVdd), "", ;
                               IIF(EMPTY(loc_cCliente), "", " - ") + "Vendedor : " + ;
                               ALLTRIM(loc_cVdd) + "-" + ALLTRIM(THIS.this_cDVendsConta))
                loc_cSub = loc_cSub + IIF(!EMPTY(loc_dDataf), ;
                    CHR(13) + "Vencto Ped:" + DTOC(loc_dDatai) + "-" + DTOC(loc_dDataf), "")
                loc_cSub = loc_cSub + IIF(!EMPTY(loc_dDataf2), ;
                    CHR(13) + "Vencto Op :" + DTOC(loc_dDatai2) + "-" + DTOC(loc_dDataf2), "")

            CASE par_nTipo = 2
                loc_cCab = loc_cCab + "por Pedido"
                loc_cPed = ALLTRIM(THIS.this_cPedido)
                loc_cSub = IIF(EMPTY(loc_cPed), "", "Pedido : " + loc_cPed + " " + ;
                               ALLTRIM(fGerMascara(THIS.this_nNumeroPedido)))

                *-- Chave POSICIONAL de SigMvCab (regra #42): Emps c(3) +
                *   Dopes c(20) + Str(Numes,6) = EmpDopNums c(29)
                loc_cPedido = go_4c_Sistema.cCodEmpresa + PADR(THIS.this_cPedido, 20) + ;
                              STR(THIS.this_nNumeroPedido, 6)

                THIS.FecharCursor("cursor_4c_MvCab")
                =THIS.ExecutarSQL("SELECT EmpDopNums, GrupoOs, ContaOs, GrupoDs, ContaDs " + ;
                    "FROM SigMvCab WHERE EmpDopNums = " + EscaparSQL(loc_cPedido), ;
                    "cursor_4c_MvCab", "cursor_4c_MvCab")

                =SEEK(PADR(THIS.this_cPedido, 20), "cursor_4c_CdOpe", "Dopes")

                IF NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR NVL(cursor_4c_CdOpe.Servicos, 0) = 1
                    THIS.FecharCursor("cursor_4c_Cliente")
                    =THIS.ExecutarSQL("SELECT IClis, RClis FROM SigCdCli WHERE IClis = " + ;
                        EscaparSQL(NVL(cursor_4c_MvCab.ContaOs, "")), ;
                        "cursor_4c_Cliente", "cursor_4c_Cliente")
                    loc_cCliente = NVL(cursor_4c_MvCab.Grupoos, "") + " / " + ;
                                   NVL(cursor_4c_MvCab.Contaos, "") + " - " + ;
                                   NVL(cursor_4c_Cliente.RClis, "")
                ELSE
                    THIS.FecharCursor("cursor_4c_Cliente")
                    =THIS.ExecutarSQL("SELECT IClis, RClis FROM SigCdCli WHERE IClis = " + ;
                        EscaparSQL(NVL(cursor_4c_MvCab.ContaDs, "")), ;
                        "cursor_4c_Cliente", "cursor_4c_Cliente")
                    loc_cCliente = NVL(cursor_4c_MvCab.Grupods, "") + " / " + ;
                                   NVL(cursor_4c_MvCab.Contads, "") + " - " + ;
                                   NVL(cursor_4c_Cliente.RClis, "")
                ENDIF

                loc_cSub = loc_cSub + IIF(EMPTY(loc_cCliente), "", "  Conta : " + loc_cCliente)
                loc_cSub = loc_cSub + IIF(EMPTY(loc_cSub), "", CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao

                SELECT TmpRelat
                IF EMPTY(THIS.this_cPedido)
                    SET ORDER TO OpCpro
                ENDIF

            CASE par_nTipo = 3
                loc_cCab = loc_cCab + "por Produto"

                THIS.FecharCursor("cursor_4c_CdProCab")
                =THIS.ExecutarSQL("SELECT DPros FROM SigCdPro WHERE Cpros = " + ;
                    EscaparSQL(ALLTRIM(THIS.this_cProduto)), ;
                    "cursor_4c_CdProCab", "cursor_4c_CdProCab")

                loc_cSub = IIF(EMPTY(THIS.this_cProduto), "", ;
                    "Produto : " + ALLTRIM(THIS.this_cProduto) + " - " + ;
                    NVL(cursor_4c_CdProCab.DPros, "") + CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao

                SELECT TmpRelat
                SET ORDER TO OpCproEq
                IF EMPTY(THIS.this_cProduto)
                    loc_cSub = IIF(!EMPTY(THIS.this_cEquivalente), ;
                        "Equivalente: " + ALLTRIM(THIS.this_cEquivalente), " ") + " "
                    loc_cSub = loc_cSub + IIF(!EMPTY(THIS.this_cCdGrupoProduto), ;
                        "Grupo: " + ALLTRIM(THIS.this_cCdGrupoProduto), "") + " "
                    loc_cSub = loc_cSub + IIF(!EMPTY(THIS.this_cCdSgrupoProduto), ;
                        "Sub-Grupo: " + ALLTRIM(THIS.this_cCdSgrupoProduto), "") + " "
                    loc_cSub = loc_cSub + IIF(!EMPTY(THIS.this_cLinhaProduto), ;
                        "Linha: " + ALLTRIM(THIS.this_cLinhaProduto), "") + " "
                    loc_cSub = loc_cSub + IIF(!EMPTY(THIS.this_cColecaoProduto), ;
                        "Grupo Venda: " + ALLTRIM(THIS.this_cColecaoProduto), "") + " "
                    loc_cSub = loc_cSub + IIF(!EMPTY(THIS.this_cPromocaoProduto), ;
                        "Promo" + CHR(231) + CHR(227) + "o: " + ;
                        ALLTRIM(THIS.this_cPromocaoProduto), "") + " "
                    loc_cSub = loc_cSub + IIF(EMPTY(loc_cSub), "", CHR(13))
                    loc_cSub = loc_cSub + loc_cOperacao
                ENDIF

            CASE par_nTipo = 4
                loc_cCab = loc_cCab + "por Previs" + CHR(227) + "o"
                loc_cSub = ""

            CASE par_nTipo = 5
                loc_cCab = loc_cCab + "Por Funcion" + CHR(225) + "rio"
                loc_cSub = IIF(EMPTY(THIS.this_cGrupoConta), "", ;
                    "Fase : " + ALLTRIM(THIS.this_cGrupoConta) + CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao

            CASE par_nTipo = 6
                SELECT TmpRelat
                SET ORDER TO Envelope
                loc_cCab = loc_cCab + "por Envelope"
                loc_cSub = IIF(THIS.this_nEnvelope = 0, "", ;
                    "Envelope : " + STR(THIS.this_nEnvelope, 6) + CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao

            CASE par_nTipo = 7
                loc_cCab = loc_cCab + "por OP " + ;
                    IIF(THIS.this_nTipoOpEnvelope = 4, "- Sem Crava" + CHR(231) + CHR(227) + ;
                        "o na Cera", "")
                loc_cSub = IIF(THIS.this_nEnvelope = 0, "", ;
                    "O.P. : " + STR(THIS.this_nEnvelope, 10) + CHR(13))
                loc_cSub = loc_cSub + IIF(!EMPTY(loc_cSubO), loc_cSubO + CHR(13), "")
                loc_cSub = loc_cSub + loc_cOperacao

            CASE par_nTipo = 8
                loc_cCab = loc_cCab + "Geral"
                loc_cSub = loc_cOperacao
                SELECT TmpRelat
                DO CASE
                    CASE par_nTipo2 = 1
                        SET ORDER TO Faseenv
                    CASE par_nTipo2 = 2
                        SET ORDER TO NOpSeq
                    CASE par_nTipo2 = 3
                        SET ORDER TO OpFase
                    CASE par_nTipo2 = 4
                        SET ORDER TO Envelope
                ENDCASE

            CASE par_nTipo = 9
                loc_cCliente = ALLTRIM(THIS.this_cGrupoClienteFSintetico) + "/" + ;
                               ALLTRIM(THIS.this_cContaClienteFSintetico)
                loc_cPedido  = ALLTRIM(THIS.this_cPedidoFSintetico)
                loc_cNPedido = IIF(THIS.this_nNumeroFSintetico > 0, ;
                                   " / " + STR(THIS.this_nNumeroFSintetico, 6), "")
                loc_cClas    = ALLTRIM(THIS.this_cClasseFSintetico)

                loc_cCab = loc_cCab + "Por Fase Sint" + CHR(233) + "tico"
                loc_cSub = IIF(!EMPTY(THIS.this_cGrupoClienteFSintetico), ;
                               "Grupo/Conta:" + loc_cCliente, "") + ;
                           IIF(!EMPTY(loc_cPedido), ;
                               "Opera" + CHR(231) + CHR(227) + "o:" + loc_cPedido + ;
                               loc_cNPedido, "") + ;
                           IIF(!EMPTY(loc_cClas), ;
                               "Classifica" + CHR(231) + CHR(227) + CHR(227) + "o : " + ;
                               loc_cClas, "")
                loc_cSub = loc_cSub + IIF(!EMPTY(loc_cSub), CHR(13), "")
                loc_cSub = loc_cSub + IIF(!EMPTY(loc_cSubO), loc_cSubO + CHR(13), "")
                loc_cSub = loc_cSub + loc_cOperacao

                THIS.AplicarTotaisFaseSintetico(par_nTipo2)

            CASE par_nTipo = 10
                IF THIS.this_lResumoComposicaoFaseSA
                    THIS.AplicarTotaisResumoComposicao(.F.)
                    loc_cCab = loc_cCab + " Resumo de Composi" + CHR(231) + CHR(227) + "o"
                    loc_cSub = loc_cOperacao
                    SELECT TmpRelat
                    SET ORDER TO Pedra
                ELSE
                    IF THIS.this_lTipoMaterialFaseSA
                        THIS.AplicarTotaisTipoMaterial()
                    ENDIF

                    SELECT TmpRelat
                    DO CASE
                        CASE THIS.this_nOrdemFaseSA = 1
                            SET ORDER TO FaseOp
                        CASE THIS.this_nOrdemFaseSA = 2
                            SET ORDER TO FaseAn
                        CASE THIS.this_nOrdemFaseSA = 3
                            SET ORDER TO FaseAn2
                        CASE THIS.this_nOrdemFaseSA = 4
                            SET ORDER TO FaseAn3
                        OTHERWISE
                            SET ORDER TO FaseAn4
                    ENDCASE

                    loc_cCab = loc_cCab + "Por Fase Anal" + CHR(237) + "tico  "
                    loc_cSub = IIF(!EMPTY(THIS.this_dDatafFaseSA), ;
                                   "Vencto Ped:" + DTOC(THIS.this_dDataiFaseSA) + "-" + ;
                                   DTOC(THIS.this_dDatafFaseSA) + " ", " ") + ;
                               IIF(!EMPTY(THIS.this_dVOpfFaseSA), ;
                                   "Vencto Op:" + DTOC(THIS.this_dVOpIFaseSA) + "-" + ;
                                   DTOC(THIS.this_dVOpfFaseSA), " ")
                    loc_cSub = loc_cSub + IIF(!EMPTY(loc_cSub), CHR(13), " ") + loc_cOperacao
                ENDIF

            CASE par_nTipo = 11
                loc_cCab = loc_cCab + "por Data Entrega do Pedido"
                loc_cSub = IIF(EMPTY(THIS.this_cFasePrevisao), "", ;
                    "Fase : " + ALLTRIM(THIS.this_cFasePrevisao) + CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao

            CASE par_nTipo = 12
                loc_cCab = loc_cCab + "Resumo de Produtos"
                loc_cSub = loc_cOperacao

            CASE par_nTipo = 13
                loc_cSub = loc_cOperacao
                IF THIS.this_lQuebraOpResumo
                    THIS.AplicarTotaisResumoComposicao(.T.)
                    loc_cCab = loc_cCab + " Resumo de Composi" + CHR(231) + CHR(227) + "o "
                    SELECT TmpRelat
                    SET ORDER TO PedraQ
                ELSE
                    loc_cCab = loc_cCab + "Resumo de Composicao"
                    THIS.AplicarTotaisResumoComposicao(.F.)
                ENDIF

            CASE par_nTipo = 14
                loc_cCab = loc_cCab + "Sint" + CHR(233) + "tico"
                loc_cSub = loc_cOperacao

            CASE par_nTipo = 15
                loc_cCab = loc_cCab + "Grande Grupo"
                loc_cSub = loc_cOperacao
                THIS.AplicarTotaisGrandeGrupo()

            CASE par_nTipo = 16
                loc_cCab = loc_cCab + "Resumo por Material"
                loc_cSub = loc_cOperacao

            CASE par_nTipo = 17
                loc_cCab = loc_cCab + "por Data Entrega do Pedido (Conserto)"
                loc_cSub = IIF(EMPTY(THIS.this_cFasePrevisao), "", ;
                    "Fase : " + ALLTRIM(THIS.this_cFasePrevisao) + CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao
        ENDCASE

        *-- Empresa logada
        THIS.FecharCursor("cursor_4c_CdEmp")
        =THIS.ExecutarSQL("SELECT Cemps, Razas FROM SigCdEmp WHERE Cemps = " + ;
            EscaparSQL(go_4c_Sistema.cCodEmpresa), "cursor_4c_CdEmp", "cursor_4c_CdEmp")
        loc_cEmp = go_4c_Sistema.cCodEmpresa + " - " + ;
                   IIF(EOF("cursor_4c_CdEmp"), "", NVL(cursor_4c_CdEmp.Razas, ""))

        IF THIS.this_nCodObs > 0
            loc_cSub = loc_cSub + " " + STR(THIS.this_nCodObs, 3) + "-" + ;
                       ALLTRIM(THIS.this_cDescObs)
        ENDIF

        *-- CONTRATO DO FRX: alias dbCabecalho e os nomes das colunas
        THIS.FecharCursor(THIS.this_cCursorCabecalho)
        CREATE CURSOR dbCabecalho (Titulo c(100), SubTitulo m, SubTitulo2 M, ;
            NomeEmpresa c(100), Tipo n(2), Tipo2 n(1), Encerra l, lPesoReal l, ;
            llCompo l, ImpObs l, ImpVOp L, ResumoF m(4), ResumoFn m(4))

        INSERT INTO dbCabecalho (Titulo, SubTitulo, Subtitulo2, NomeEmpresa, Tipo, Tipo2, ;
                Encerra, lPesoReal, llCompo, ImpObs, ImpVop) ;
            VALUES (loc_cCab, loc_cSub, loc_cSub2, loc_cEmp, par_nTipo, par_nTipo2, ;
                THIS.this_lEncerrada, THIS.this_lPesoRealConta, ;
                (THIS.this_nCompoConta = 1), THIS.this_lImpObsGeral, ;
                THIS.this_lVencOpFaseSA)
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarTotaisFaseSintetico - Tipo 9: percentual de peso/qtde de cada
    * linha sobre o total do material principal.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarTotaisFaseSintetico(par_nTipo2)
        LOCAL loc_nGPeso, loc_nGQtde

        THIS.FecharCursor("cursor_4c_Totais1")
        SELECT MatPrincs, SUM(Peso) AS gPesos, SUM(Qtde) AS GQtdes ;
            FROM TmpRelat GROUP BY 1 INTO CURSOR cursor_4c_Totais1 READWRITE
        SELECT cursor_4c_Totais1
        INDEX ON MatPrincs TAG MatPrincs

        SELECT TmpRelat
        IF par_nTipo2 = 1
            SET ORDER TO Fase
        ELSE
            SET ORDER TO MatDescFas
        ENDIF
        SCAN
            =SEEK(TmpRelat.MatPrincs, "cursor_4c_Totais1")
            loc_nGPeso = cursor_4c_Totais1.gPesos
            loc_nGQtde = cursor_4c_Totais1.gQtdes
            REPLACE PercPeso WITH Peso / IIF(loc_nGPeso > 0, loc_nGPeso, 1) * 100, ;
                    PercQtde WITH Qtde / IIF(loc_nGQtde > 0, loc_nGQtde, 1) * 100 IN TmpRelat
        ENDSCAN
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarTotaisResumoComposicao - Blocos de subtotal/total do Resumo de
    * Composicao (Tipo 10 com Resumo marcado e Tipo 13).
    * par_lPorFuncionario = .T. inclui cFuncs/dFuncs no agrupamento (Tipo 13
    * com "Quebrar por OP" marcado).
    * O Replicate(Chr(254),10) na Fase eh o truque do legado para a linha de
    * TOTAL ordenar depois de todas as fases.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarTotaisResumoComposicao(par_lPorFuncionario)
        THIS.FecharCursor("cursor_4c_Totais2")

        IF par_lPorFuncionario
            SELECT Fase, dFase, cFuncs, Dfuncs, Cpros, Unids, Dpros, 2 AS Nivel, ;
                   SUM(Qtde) AS Qtde, SUM(Peso) AS Peso, SUM(QtConsumo) AS QtConsumo ;
                FROM TmpRelat GROUP BY 1, 2, 3, 4, 5, 6, 7, 8 ;
                UNION ALL ;
                SELECT REPLICATE(CHR(254), 10) AS Fase, SPACE(30) AS dFase, ;
                   SPACE(10) AS cfuncs, SPACE(30) AS dFuncs, Cpros, Unids, Dpros, ;
                   3 AS Nivel, SUM(Qtde) AS Qtde, SUM(Peso) AS Peso, ;
                   SUM(QtConsumo) AS QtConsumo ;
                FROM TmpRelat GROUP BY 1, 2, 3, 4, 5, 6, 7, 8 ;
                INTO CURSOR cursor_4c_Totais2 READWRITE

            SELECT cursor_4c_Totais2
            SCAN
                INSERT INTO TmpRelat (Fase, Cpros, Dpros, Unids, Nivel, Peso, Qtde, ;
                        QtConsumo, dFase, cFuncs, dfuncs) ;
                    VALUES (cursor_4c_Totais2.Fase, cursor_4c_Totais2.cpros, ;
                        cursor_4c_Totais2.dpros, cursor_4c_Totais2.unids, ;
                        cursor_4c_Totais2.nivel, cursor_4c_Totais2.Peso, ;
                        cursor_4c_Totais2.qtde, cursor_4c_Totais2.QtConsumo, ;
                        cursor_4c_Totais2.dfase, cursor_4c_Totais2.cFuncs, ;
                        cursor_4c_Totais2.dFuncs)
                SELECT cursor_4c_Totais2
            ENDSCAN
        ELSE
            SELECT Fase, dFase, Cpros, Unids, Dpros, 2 AS Nivel, SUM(Qtde) AS Qtde, ;
                   SUM(Peso) AS Peso, SUM(QtConsumo) AS QtConsumo ;
                FROM TmpRelat GROUP BY 1, 2, 3, 4, 5, 6 ;
                UNION ALL ;
                SELECT REPLICATE(CHR(254), 10) AS Fase, SPACE(30) AS dFase, Cpros, Unids, ;
                   Dpros, 3 AS Nivel, SUM(Qtde) AS Qtde, SUM(Peso) AS Peso, ;
                   SUM(QtConsumo) AS QtConsumo ;
                FROM TmpRelat GROUP BY 1, 2, 3, 4, 5, 6 ;
                INTO CURSOR cursor_4c_Totais2 READWRITE

            SELECT cursor_4c_Totais2
            SCAN
                INSERT INTO TmpRelat (Fase, Cpros, Dpros, Unids, Nivel, Peso, Qtde, ;
                        QtConsumo, dFase) ;
                    VALUES (cursor_4c_Totais2.Fase, cursor_4c_Totais2.cpros, ;
                        cursor_4c_Totais2.dpros, cursor_4c_Totais2.unids, ;
                        cursor_4c_Totais2.nivel, cursor_4c_Totais2.Peso, ;
                        cursor_4c_Totais2.qtde, cursor_4c_Totais2.QtConsumo, ;
                        cursor_4c_Totais2.dfase)
                SELECT cursor_4c_Totais2
            ENDSCAN
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarTotaisTipoMaterial - Tipo 10 com "Quebra por Tipo" marcado:
    * agrega por tipo de material (Substr(Classis,2,10)) e grava as linhas de
    * total com Tipo = 99, que eh como o FRX as distingue.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarTotaisTipoMaterial()
        THIS.FecharCursor("cursor_4c_TipoMat")
        SELECT SUBSTR(Classis, 2, 10) AS Cpros, SUM(Qtde) AS Qtde, SUM(Peso) AS Peso ;
            FROM TmpRelat INTO CURSOR cursor_4c_TipoMat READWRITE GROUP BY 1

        SELECT cursor_4c_TipoMat
        SCAN
            INSERT INTO TmpRelat (Tipo, Tipo2, CPros, Peso, Qtde) ;
                VALUES (99, 0, cursor_4c_TipoMat.Cpros, cursor_4c_TipoMat.peso, ;
                    cursor_4c_TipoMat.Qtde)
            SELECT cursor_4c_TipoMat
        ENDSCAN
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarTotaisGrandeGrupo - Tipo 15: linha "TOTAL GERAL" (Tipo = 2) por
    * grande grupo / unidade.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarTotaisGrandeGrupo()
        THIS.FecharCursor("cursor_4c_Totais2")
        SELECT 2 AS Tipo, PADR("TOTAL GERAL", 30) AS dfuncs, Mercs, dMercs, cUnis, cUnips, ;
               SUM(Qtde) AS Qtde, SUM(QtOps) AS QtOps, SUM(Qtd1s) AS Qtd1s, ;
               SUM(Qtd2s) AS Qtd2s, SUM(Peso) AS Peso ;
            FROM TmpRelat INTO CURSOR cursor_4c_Totais2 READWRITE ;
            GROUP BY 1, 2, 3, 4, 5, 6

        SELECT cursor_4c_Totais2
        SCAN
            SCATTER MEMVAR
            SELECT TmpRelat
            APPEND BLANK
            GATHER MEMVAR
            SELECT cursor_4c_Totais2
        ENDSCAN
        SELECT TmpRelat
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarFiltrosFaseAnalitico - Bloco final da PROCEDURE processamento,
    * exclusivo do Tipo 10: apaga de TmpRelat o que nao casa com os filtros de
    * pedido/funcionario/cliente/ref. fornecedor e, com "Resumo por
    * Funcionario" marcado, escreve o resumo nos memos ResumoF/ResumoFn do
    * cabecalho (que eh de onde o FRX le esse quadro).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarFiltrosFaseAnalitico(par_nTipo)
        LOCAL loc_cRef, loc_nTot, loc_cCrl, loc_cDad, loc_cVal
        LOCAL loc_nPed, loc_cFunc, loc_cConta

        IF par_nTipo != 10
            RETURN .T.
        ENDIF

        *-- Variaveis de memoria sempre com prefixo m. dentro de SQL VFP local
        *   (sem ele o VFP tenta resolver o identificador como COLUNA do FROM)
        IF !EMPTY(THIS.this_nPedidoFaseSA)
            loc_nPed = THIS.this_nPedidoFaseSA
            DELETE FROM TmpRelat WHERE NOT Numes = m.loc_nPed
        ENDIF

        IF !EMPTY(THIS.this_cCFuncionarioFaseSA)
            loc_cFunc = PADR(ALLTRIM(THIS.this_cCFuncionarioFaseSA), 10)
            DELETE FROM TmpRelat WHERE NOT CFuncs = m.loc_cFunc
        ENDIF

        IF !EMPTY(THIS.this_cClienteFaseSA)
            loc_cConta = PADR(ALLTRIM(THIS.this_cClienteFaseSA), 10)
            DELETE FROM TmpRelat WHERE NOT IClis = m.loc_cConta
        ENDIF

        IF !EMPTY(THIS.this_cRefFornecedorFaseSA)
            loc_cRef = PADR(ALLTRIM(THIS.this_cRefFornecedorFaseSA), 20)
            IF THIS.this_nTpReffsFaseSA = 1
                DELETE FROM TmpRelat WHERE NOT ALLTRIM(m.loc_cRef) $ Reffs
            ELSE
                DELETE FROM TmpRelat WHERE NOT Reffs = m.loc_cRef
            ENDIF
        ENDIF

        IF THIS.this_lResFuncionariosFaseSA
            THIS.FecharCursor("cursor_4c_ResumoFunc")
            SELECT CFuncs, DFuncs, SUM(Qtde) AS Qtde ;
                FROM TmpRelat ;
                GROUP BY CFuncs, DFuncs ;
                ORDER BY CFuncs, DFuncs ;
                INTO CURSOR cursor_4c_ResumoFunc READWRITE

            loc_nTot = 0
            loc_cCrl = ""
            SELECT cursor_4c_ResumoFunc
            SCAN
                loc_nTot = loc_nTot + cursor_4c_ResumoFunc.Qtde
                loc_cDad = ALLTRIM(cursor_4c_ResumoFunc.CFuncs) + " - " + ;
                           ALLTRIM(cursor_4c_ResumoFunc.DFuncs)
                loc_cVal = ALLTRIM(STR(cursor_4c_ResumoFunc.Qtde, 12, 2))
                REPLACE ResumoF  WITH ResumoF + loc_cCrl + loc_cDad, ;
                        ResumoFn WITH ResumoFn + loc_cCrl + loc_cVal IN dbCabecalho
                loc_cCrl = CHR(13)
            ENDSCAN

            IF loc_nTot > 0
                loc_cVal = ALLTRIM(STR(loc_nTot, 12, 2))
                REPLACE ResumoF  WITH ResumoF + loc_cCrl + loc_cCrl + SPACE(30) + "TOTAL :", ;
                        ResumoFn WITH ResumoFn + loc_cCrl + loc_cCrl + loc_cVal IN dbCabecalho
            ENDIF
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterNomeFRX - Nome-base do FRX conforme o Tipo e os filtros, transcrito
    * do Do Case das PROCEDUREs visualizacao / impressao / documento.
    *
    * par_lVisualizar = .T. reproduz "visualizacao"; .F. reproduz
    * "impressao"/"documento". A diferenca NAO eh nossa: o legado tem o
    * "Case Get_Tipo = 16 -> SigRePP9" APENAS em visualizacao; em impressao e
    * documento o Tipo 16 cai no Otherwise (SigRePPZ). Transcrito como esta
    * para nao mudar comportamento (PILAR 1) - divergencia do legado, nao da
    * migracao.
    *--------------------------------------------------------------------------
    PROCEDURE ObterNomeFRX(par_lVisualizar)
        LOCAL loc_cFRX, loc_lVis

        loc_lVis = IIF(VARTYPE(par_lVisualizar) = "L", par_lVisualizar, .T.)
        loc_cFRX = "SigRePPZ"

        DO CASE
            CASE THIS.this_nTipo = 1
                loc_cFRX = "SigRePP1"

            CASE THIS.this_nTipo = 2 AND EMPTY(THIS.this_cPedido)
                loc_cFRX = "SigRePP2"

            CASE THIS.this_nTipo = 3
                loc_cFRX = "SigRePP2"

            CASE THIS.this_nTipo = 5 AND THIS.this_nFotoConta = 1 AND ;
                 !(THIS.this_nCompoConta = 1)
                loc_cFRX = "SigRePP3"

            CASE THIS.this_nTipo = 5 AND THIS.this_nCompoConta = 1
                loc_cFRX = "SigRePPK"

            CASE THIS.this_nTipo = 10
                IF THIS.this_lResumoComposicaoFaseSA
                    loc_cFRX = "SigRePP4"
                ELSE
                    IF THIS.this_lAnalisarSequenciaFaseSA
                        loc_cFRX = "SigRePP2"
                    ELSE
                        DO CASE
                            CASE THIS.this_nOrdemFaseSA = 3
                                loc_cFRX = "SigRePP5"
                            CASE THIS.this_nOrdemFaseSA = 5
                                loc_cFRX = "SigRePP6"
                            CASE THIS.this_nOrdemFaseSA = 4
                                loc_cFRX = "SigRePP7"
                            OTHERWISE
                                loc_cFRX = "SigRePPD"
                        ENDCASE
                    ENDIF
                ENDIF

            CASE INLIST(THIS.this_nTipo, 11, 17)
                loc_cFRX = "SigRePP8"

            CASE THIS.this_nTipo = 13
                loc_cFRX = IIF(THIS.this_lQuebraOpResumo, "SigRePPX", "SigRePP4")

            CASE THIS.this_nTipo = 15
                loc_cFRX = "SigRePPY"

            CASE THIS.this_nTipo = 16 AND loc_lVis
                loc_cFRX = "SigRePP9"
        ENDCASE

        THIS.this_cArquivoRelatorio = loc_cFRX

        RETURN loc_cFRX
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarReportForm - Helper canonico de REPORT FORM (padrao #117):
    *   (a) resolve e confere o FRX em projeto\app\reports;
    *   (b) guarda de cursor vazio (nao abre preview em branco);
    *   (c) CLEAR RESOURCES - as imagens dos produtos sao gravadas em nomes
    *       FIXOS em SYS(2023) e sem isso o VFP reusa o .jpg cacheado da
    *       execucao anterior (feedback_frx_alias_cursor_eh_contrato);
    *   (d) delega para RelatorioBase.ReportFormIsolado, que isola POINT /
    *       SEPARATOR / REPORTBEHAVIOR 80 (senao os FRX Fortyus imprimem
    *       numero como "*****") e recria o menu depois do PREVIEW.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ExecutarReportForm(par_cBase, par_cModo, par_cArquivo)
        LOCAL loc_lSucesso, loc_cFRX

        loc_lSucesso = .F.
        loc_cFRX = FULLPATH(gc_4c_CaminhoReports + par_cBase + ".frx")

        IF !FILE(loc_cFRX)
            THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + ;
                "o encontrado: " + loc_cFRX
            MsgErro(THIS.this_cMensagemErro, "Relat" + CHR(243) + "rio")
            THIS.this_lErroExibido = .T.
        ELSE
            IF !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
                MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                    "Relat" + CHR(243) + "rio")
            ELSE
                SELECT (THIS.this_cCursorDados)
                GO TOP
                CLEAR RESOURCES
                THIS.ReportFormIsolado(loc_cFRX, par_cModo, par_cArquivo)
                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - PROCEDURE visualizacao do legado (preview na tela).
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF THIS.ExecutarReportForm(THIS.ObterNomeFRX(.T.), "PREVIEW", "")
                    THIS.RegistrarAuditoria("VISUALIZAR")
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_lErroExibido  = .T.
            MsgErro("Erro ao visualizar o relat" + CHR(243) + "rio:" + CHR(13) + ;
                    "Erro: " + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Visualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - PROCEDURE impressao do legado (to Print Prompt).
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF THIS.ExecutarReportForm(THIS.ObterNomeFRX(.F.), "PRINTER_PROMPT", "")
                    THIS.RegistrarAuditoria("IMPRIMIR")
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_lErroExibido  = .T.
            MsgErro("Erro ao imprimir o relat" + CHR(243) + "rio:" + CHR(13) + ;
                    "Erro: " + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Imprimir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirDireto - PROCEDURE documento do legado (To Printer NoConsole,
    * sem a caixa de selecao de impressora).
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirDireto()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF THIS.ExecutarReportForm(THIS.ObterNomeFRX(.F.), "PRINTER", "")
                    THIS.RegistrarAuditoria("IMPRIMIR")
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_lErroExibido  = .T.
            MsgErro("Erro ao imprimir o relat" + CHR(243) + "rio:" + CHR(13) + ;
                    "Erro: " + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Imprimir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Botao "Arquivos Email" da toolbar canonica de REPORT:
    * gera o mesmo relatorio num arquivo texto em projeto\app\reports para
    * anexar/abrir no Excel.
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_oErro, loc_cArquivo

        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = FULLPATH(gc_4c_CaminhoReports + "SIGREPPD_" + ;
                    STRTRAN(DTOC(DATE()), "/", "") + "_" + ;
                    STRTRAN(TIME(), ":", "") + ".xls")

                IF THIS.ExecutarReportForm(THIS.ObterNomeFRX(.T.), "ASCII", loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Arquivos Email")
                    THIS.RegistrarAuditoria("EXPORTAR")
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_lErroExibido  = .T.
            MsgErro("Erro ao gerar o arquivo do relat" + CHR(243) + "rio:" + CHR(13) + ;
                    "Erro: " + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Arquivos Email")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Chave do registro corrente de TmpRelat, usada pela
    * auditoria. A granularidade do relatorio eh OP + sequencia.
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave

        loc_cChave = ""
        IF USED(THIS.this_cCursorDados) AND !EOF(THIS.this_cCursorDados)
            loc_cChave = ALLTRIM(TmpRelat.Op) + "/" + ALLTRIM(TmpRelat.Sequencia)
        ENDIF

        RETURN loc_cChave
    ENDPROC

    *--------------------------------------------------------------------------
    * RegistrarAuditoria - Grava a emissao do relatorio em LogAuditoria.
    * Colunas conferidas no schema canonico: Tabela, Operacao, ChaveRegistro,
    * Usuario, DataHora, DadosAnteriores, DadosNovos, IP, Estacao.
    * DataHora usa GETDATE() - GETDATE() devolveria "NULL" e
    * a coluna eh NOT NULL.
    *--------------------------------------------------------------------------
    PROCEDURE RegistrarAuditoria(par_cOperacao)
        LOCAL loc_lSucesso, loc_oErro, loc_cSQL, loc_cDetalhe, loc_nLinhas

        loc_lSucesso = .F.
        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = ""
            ELSE
                loc_nLinhas = IIF(USED(THIS.this_cCursorDados), ;
                                  RECCOUNT(THIS.this_cCursorDados), 0)
                loc_cDetalhe = "Tipo=" + ALLTRIM(STR(THIS.this_nTipo, 2)) + ;
                               " Encerrada=" + IIF(THIS.this_lEncerrada, "S", "N") + ;
                               " FRX=" + ALLTRIM(THIS.this_cArquivoRelatorio) + ;
                               " Linhas=" + ALLTRIM(STR(loc_nLinhas, 10))

                loc_cSQL = "INSERT INTO LogAuditoria (Tabela, Operacao, ChaveRegistro, " + ;
                    "Usuario, DataHora, DadosNovos) VALUES (" + ;
                    EscaparSQL("SIGREPPD") + ", " + ;
                    EscaparSQL(LEFT(ALLTRIM(NVL(par_cOperacao, "")), 10)) + ", " + ;
                    EscaparSQL(LEFT(THIS.ObterChavePrimaria(), 100)) + ", " + ;
                    EscaparSQL(LEFT(IIF(TYPE("gc_4c_UsuarioLogado") = "C", ;
                        gc_4c_UsuarioLogado, "SISTEMA"), 50)) + ", GETDATE(), " + ;
                    EscaparSQL(loc_cDetalhe) + ")"

                IF SQLEXEC(gnConnHandle, loc_cSQL) >= 0
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            *-- Auditoria nunca impede a emissao do relatorio; registra a falha
            *   na mensagem do BO para diagnostico, sem modal por cima do report
            THIS.this_cMensagemErro = "Falha ao registrar auditoria: " + loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ContarOperacoesMarcadas - "Count to lnMarcado For Marca = 1" do legado.
    * COUNT precisa de SELECT antes (VFP9 nao tem clausula IN no COUNT).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ContarOperacoesMarcadas()
        LOCAL loc_nMarcado

        loc_nMarcado = 0
        IF USED(THIS.this_cCursorTipoOp)
            SELECT (THIS.this_cCursorTipoOp)
            COUNT TO loc_nMarcado FOR Marca = 1
        ENDIF

        RETURN loc_nMarcado
    ENDPROC

    *--------------------------------------------------------------------------
    * OperacaoMarcada - .T. quando a operacao existe na grade e esta marcada.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE OperacaoMarcada(par_cDopes)
        LOCAL loc_lMarcada

        loc_lMarcada = .F.
        IF USED(THIS.this_cCursorTipoOp)
            IF SEEK(par_cDopes, THIS.this_cCursorTipoOp, "Dopes")
                loc_lMarcada = (EVALUATE(THIS.this_cCursorTipoOp + ".Marca") = 1)
            ENDIF
        ENDIF

        RETURN loc_lMarcada
    ENDPROC

    *--------------------------------------------------------------------------
    * OperacaoBloqueada - Guard que o legado repete em todo Tratar*:
    *   If ( LnMarcado > 0 And Seek(Dopes,'CsOperacao','Dopes') And Marca = 0 )
    * Ou seja: havendo alguma operacao marcada, a linha so passa se a operacao
    * dela NAO estiver desmarcada na grade.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE OperacaoBloqueada(par_cDopes)
        LOCAL loc_lBloqueada

        loc_lBloqueada = .F.
        IF THIS.ContarOperacoesMarcadas() > 0 AND USED(THIS.this_cCursorTipoOp)
            IF SEEK(par_cDopes, THIS.this_cCursorTipoOp, "Dopes")
                loc_lBloqueada = (EVALUATE(THIS.this_cCursorTipoOp + ".Marca") = 0)
            ENDIF
        ENDIF

        RETURN loc_lBloqueada
    ENDPROC

    *--------------------------------------------------------------------------
    * GravarImagemProduto - Grava a foto do produto em SYS(2023) e preenche
    * TmpRelat.OrdImg, que eh o que o FRX le na expressao
    * Sys(2023)+backslash+alltrim(OrdImg)+'.Jpg'. Sem foto grava 'FBRANCOS',
    * exatamente como o legado (e o Print When do FRX exclui esse valor).
    *
    * O STRCONV(..., 14) decodifica base64 UMA vez - os prefixos data-URL sao
    * removidos antes. NAO decodificar de novo em nenhum outro ponto, senao o
    * JPEG binario eh tratado como base64 e sai corrompido
    * (feedback_strconv_double_decode_imagem).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE GravarImagemProduto(par_cCodProduto, par_mFigura)
        LOCAL loc_cCodigo, loc_cArquivo, loc_cFoto

        IF EMPTY(par_mFigura) OR ISNULL(par_mFigura)
            REPLACE OrdImg WITH "FBRANCOS" IN TmpRelat
        ELSE
            loc_cCodigo = STRTRAN(par_cCodProduto, "/", "")
            loc_cCodigo = STRTRAN(loc_cCodigo, " ", "")
            loc_cArquivo = ADDBS(SYS(2023)) + "F" + ALLTRIM(loc_cCodigo) + ".Jpg"
            REPLACE OrdImg WITH "F" + ALLTRIM(loc_cCodigo) IN TmpRelat

            loc_cFoto = STRTRAN(par_mFigura, "data:image/png;base64,", "")
            loc_cFoto = STRTRAN(loc_cFoto, "data:image/jpeg;base64,", "")
            loc_cFoto = STRTRAN(loc_cFoto, "data:image/jpg;base64,", "")
            =STRTOFILE(STRCONV(loc_cFoto, 14), loc_cArquivo)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarSQL - SQLEXEC com mensagem de erro no padrao do legado
    * ("Favor Reinicializar o Processo!!!" / "Falha na Conexao (<cursor>)").
    * Retorna o resultado do SQLEXEC: < 0 eh falha.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ExecutarSQL(par_cSQL, par_cCursor, par_cOrigem)
        LOCAL loc_nResultado

        loc_nResultado = SQLEXEC(gnConnHandle, par_cSQL, par_cCursor)

        IF loc_nResultado < 0
            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! " + ;
                "(" + ALLTRIM(NVL(par_cOrigem, par_cCursor)) + ")" + CHR(13) + ;
                CapturarErroSQL()
            THIS.this_lErroExibido = .T.
            MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o")
        ENDIF

        RETURN loc_nResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * FecharCursor - Fecha o alias antes de reusar o nome num SQLEXEC.
    * O TABLEREVERT so eh chamado quando ha buffering de verdade: em cursor com
    * Buffering = 1 ele estoura erro 1586 (regra #52).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FecharCursor(par_cCursor)
        IF USED(par_cCursor)
            IF CURSORGETPROP("Buffering", par_cCursor) > 1
                TABLEREVERT(.T., par_cCursor)
            ENDIF
            USE IN (par_cCursor)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * EmModoHeadless - .T. em teste automatizado / validacao de UI, quando a
    * barra de progresso (que eh um Form) nao pode abrir.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE EmModoHeadless()
        LOCAL loc_lHeadless

        loc_lHeadless = .F.
        IF TYPE("gb_4c_ModoTeste") = "L"
            loc_lHeadless = gb_4c_ModoTeste
        ENDIF
        IF !loc_lHeadless AND TYPE("gb_4c_ValidandoUI") = "L"
            loc_lHeadless = gb_4c_ValidandoUI
        ENDIF

        RETURN loc_lHeadless
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCursores - Fecha os cursores de trabalho do BO. NAO fecha os
    * cursores das grades (this_cCursor*), que pertencem ao Form, nem o
    * TmpRelat/dbCabecalho enquanto o preview puder estar aberto.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCursores()
        LOCAL loc_nI
        LOCAL ARRAY loc_aCursores[18]

        loc_aCursores[1]  = "cursor_4c_OpPend"
        loc_aCursores[2]  = "cursor_4c_OpPend1"
        loc_aCursores[3]  = "cursor_4c_OpPend2"
        loc_aCursores[4]  = "cursor_4c_NopSel"
        loc_aCursores[5]  = "cursor_4c_Promocao"
        loc_aCursores[6]  = "cursor_4c_Mfas"
        loc_aCursores[7]  = "cursor_4c_PdMvf"
        loc_aCursores[8]  = "cursor_4c_OpPic"
        loc_aCursores[9]  = "cursor_4c_CdPro"
        loc_aCursores[10] = "cursor_4c_CdProC"
        loc_aCursores[11] = "cursor_4c_CdProCab"
        loc_aCursores[12] = "cursor_4c_Cliente"
        loc_aCursores[13] = "cursor_4c_MvCab"
        loc_aCursores[14] = "cursor_4c_Compo"
        loc_aCursores[15] = "cursor_4c_PrCpo"
        loc_aCursores[16] = "cursor_4c_Nensi"
        loc_aCursores[17] = "cursor_4c_ProFase"
        loc_aCursores[18] = "cursor_4c_Agregados"

        FOR loc_nI = 1 TO ALEN(loc_aCursores)
            THIS.FecharCursor(loc_aCursores[loc_nI])
        ENDFOR

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do BO e os arquivos de imagem temporarios.
    * O legado faz o mesmo no Unload do form (Delete File Sys(2023)\F*.Jpg).
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_cApagar, loc_oErro
        LOCAL ARRAY loc_aArquivosTmp[1]

        TRY
            THIS.LimparCursores()
            THIS.FecharCursor("cursor_4c_CdPam")
            THIS.FecharCursor("cursor_4c_CdPac")
            THIS.FecharCursor("cursor_4c_CdOpe")
            THIS.FecharCursor("cursor_4c_CdOpd")
            THIS.FecharCursor("cursor_4c_CdGcr")
            THIS.FecharCursor("cursor_4c_CdGrp")
            THIS.FecharCursor("cursor_4c_CdGpr")
            THIS.FecharCursor("cursor_4c_CdCli")
            THIS.FecharCursor("cursor_4c_CdCls")
            THIS.FecharCursor("cursor_4c_CdEmp")
            THIS.FecharCursor("cursor_4c_Totais1")
            THIS.FecharCursor("cursor_4c_Totais2")
            THIS.FecharCursor("cursor_4c_TipoMat")
            THIS.FecharCursor("cursor_4c_ResumoFunc")
            THIS.FecharCursor("cursor_4c_Foto")
            THIS.FecharCursor("cursor_4c_NeiCrav")
            THIS.FecharCursor("cursor_4c_TgOpsTodos")
            THIS.FecharCursor(THIS.this_cCursorDados)
            THIS.FecharCursor(THIS.this_cCursorCabecalho)

            SET SAFETY OFF
            loc_cApagar = ADDBS(SYS(2023)) + "F*.Jpg"
            IF ADIR(loc_aArquivosTmp, loc_cApagar) > 0
                DELETE FILE (loc_cApagar)
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        DODEFAULT()
    ENDPROC

ENDDEFINE

