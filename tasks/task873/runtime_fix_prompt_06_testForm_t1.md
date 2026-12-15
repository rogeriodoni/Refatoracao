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
[2026-12-15 08:24:57] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-15 08:24:57] [INFO] Config FPW: (nao fornecido)
[2026-12-15 08:24:57] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-15 08:24:57] [INFO] Timeout: 300 segundos
[2026-12-15 08:24:57] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_fvp1lb1z.prg
[2026-12-15 08:24:57] [INFO] Conteudo do wrapper:
[2026-12-15 08:24:57] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'Formsigremef', 'C:\4c\tasks\task873\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'Formsigremef', 'C:\4c\tasks\task873\logs\06_testForm.log'
QUIT

[2026-12-15 08:24:57] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_fvp1lb1z.prg
[2026-12-15 08:24:57] [INFO] VFP output esperado em: C:\4c\tasks\task873\vfp_output.txt
[2026-12-15 08:24:57] [INFO] Executando Visual FoxPro 9...
[2026-12-15 08:24:57] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_fvp1lb1z.prg
[2026-12-15 08:24:57] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_fvp1lb1z.prg
[2026-12-15 08:24:57] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: Formsigremef
Inicio: 15/12/2026 08:24:57

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
ERRO - Falha na conexao SQL:
       Codigo: 1526
       Mensagem: Connectivity error: [Microsoft][ODBC SQL Server Driver][DBNETLIB]SQL Server inexistente ou acesso negado.

=== RESULTADO DO TESTE ===
Fim: 15/12/2026 08:26:10
Duracao: 73 segundos
Return Code: 1
Status: ERRO AO CRIAR OBJETO

===========================
[2026-12-15 08:26:10] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-15 08:26:10] [INFO] VFP9 finalizado em 73.0349703 segundos
[2026-12-15 08:26:10] [INFO] Exit Code: 
[2026-12-15 08:26:10] [INFO] 
[2026-12-15 08:26:10] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-15 08:26:10] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_fvp1lb1z.prg
[2026-12-15 08:26:10] [INFO] 
[2026-12-15 08:26:10] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-15 08:26:10] [INFO] * Auto-generated wrapper for parameters
[2026-12-15 08:26:10] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-15 08:26:10] [INFO] * Parameters: 'Formsigremef', 'C:\4c\tasks\task873\logs\06_testForm.log'
[2026-12-15 08:26:10] [INFO] 
[2026-12-15 08:26:10] [INFO] * Anti-dialog protections for unattended execution
[2026-12-15 08:26:10] [INFO] SET SAFETY OFF
[2026-12-15 08:26:10] [INFO] SET RESOURCE OFF
[2026-12-15 08:26:10] [INFO] SET TALK OFF
[2026-12-15 08:26:10] [INFO] SET NOTIFY OFF
[2026-12-15 08:26:10] [INFO] SYS(2335, 0)
[2026-12-15 08:26:10] [INFO] 
[2026-12-15 08:26:10] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'Formsigremef', 'C:\4c\tasks\task873\logs\06_testForm.log'
[2026-12-15 08:26:10] [INFO] QUIT
[2026-12-15 08:26:10] [INFO] 
[2026-12-15 08:26:10] [INFO] === Fim do Wrapper.prg ===
[2026-12-15 08:26:10] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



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

### FORM (C:\4c\projeto\app\forms\relatorios\Formsigremef.prg):
*==============================================================================
* FORMSIGREMEF.PRG
* Rel. de Movimenta" + CHR(231) + CHR(227) + "o de Estoque p/ Fornecedor
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: sigremef.SCX (frmrelatorio)
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais do form (Width=800, Height=300 - exatos do original)
*   * Init() / InicializarForm() / Destroy()
*   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
*   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Excel/Encerrar)
*   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
*
* FASE 4/8 - Form - Campos de Filtro (Page1)
*   * ConfigurarPaginaLista() - campos de filtro transcritos do SCX legado
*     (Empresa, Periodo, Grupo/Conta do Estoque, Fornecedor, Operacao, Saldo).
*     Top de cada controle = Top original - 85 (PageFrame.Top=85).
*   * AlternarPagina()         - funil de navegacao entre as Pages
*     (PageCount = 1: o legado tem uma unica superficie de filtros)
*   * TabIndex de todos os 21 controles transcrito do SCX legado
*     (ordem de tabulacao identica ao original - PILAR 1)
*
* FASE 5/8 - Form - Campos Principais (sem alteracao de codigo)
*   * SIGREMEF e' REPORT (frmrelatorio FLAT, PageCount=1): nao existe Page2
*     "Dados" como nos forms CRUD. Os 12 controles de entrada do legado
*     (10 TextBox + 2 OptionGroup - Empresa/Periodo/Grupo/Conta do Estoque/
*     Fornecedor/Operacao/Saldo) ja foram 100% transcritos na Fase 4, dentro
*     de ConfigurarPaginaLista(). Criar um ConfigurarPaginaDados() ou uma
*     Page2 so para casar com o layout generico de CRUD inventaria uma
*     superficie que o SCX legado nao tem (viola o PILAR 1).
*
* FASE 6/8 - Form - Lookups (Page1)
*   * ConfigurarEventos()     - BINDEVENT dos 4 campos de codigo com lookup
*     (Empresa/Grupo do Estoque/Conta do Estoque/Fornecedor) e da dependencia
*     Opcao_Operacao -> Opcao_Saldo.
*   * Empresa (SigCdEmp.Cemps/Razas), Grupo do Estoque (SigCdGcr.codigos/
*     descrs), Conta do Estoque e Fornecedor (ambos SigCdCli.Iclis/Rclis,
*     filtrados por SigCdCli.Grupos) - equivalentes a fAcessoEmpresa/
*     fAcessoContab/fAcessoContas do legado, que NAO foram portadas (regra
*     #13/#27): refeitos como SQL direto + FormBuscaAuxiliar, no padrao
*     canonico LostFocus (regra #47) - o legado so valida no Valid (=
*     LostFocus), sem atalho de tecla nos 4 campos.
*   * Conta do Estoque filtra por Grupos = Grupo do Estoque digitado (filtro
*     do proprio Valid legado); Fornecedor filtra por Grupos =
*     this_oRelatorio.this_cGrupoPadraoFornecedor (SigCdPam.grpadfors,
*     carregado no Init do BO - equivalente a "Grupo = CrSigCdPam.grpadfors"
*     do legado). Os dois filtros sao PRESERVADOS tambem no fallback "mostra
*     tudo" do picker - sao filtro de regra de negocio, nao de busca textual
*     (nao confundir com a regra #50 sobre universo vazio).
*   * AjustarDependenciaSaldo() - BINDEVENT InteractiveChange em
*     obj_4c_Opcao_Operacao, equivalente a Option1/2/3.Valid do legado:
*     Operacao <> Ambas desabilita e forca Saldo = Nao; Operacao = Ambas
*     habilita Saldo.
*   * this_lEmLookup - guarda de reentrancia (regra #37): o picker eh MODAL
*     e redispara o proprio LostFocus ao perder/retomar o foco. Corpo real
*     em <Nome>Exec() para sobreviver a RETURN antecipado (campo vazio).
*
* FASE 7/8 - Form - Eventos Principais
*   * BtnVisualizarClick / BtnImprimirClick / BtnEmailClick / BtnEncerrarClick
*     ligados aos Buttons(1..4) do cmg_4c_Botoes, equivalentes aos PROCEDURE
*     visualizacao / impressao / sair do btnReport legado.
*   * FormParaRelatorio() - copia os 12 filtros da tela para o sigremefBO
*     (mesmo bloco de leitura do inicio do PROCEDURE processamento legado).
*
* FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
*   * AtualizarEstadoDescricoes() - os 4 PROCEDURE When do legado
*     (<descricao>.Enabled = EMPTY(<codigo>.Value)), chamados no FUNIL.
*   * ValidarDempresa / ValidarDsGrEstoque / ValidarDsEstoque / ValidarDsForn
*     (+ <Nome>Exec) - reverse lookup pela DESCRICAO, equivalente ao modo 'D'
*     de fAcessoEmpresa / fAcessoContab / fAcessoContas nos Valid dos campos
*     Get_Dempresa / get_Ds_GrEstoque / Get_Ds_Estoque / get_ds_Forn.
*   * AbrirBusca*(par_cValor) - os 4 pickers passam a aceitar o valor de
*     filtro do chamador, para o lookup pela descricao reusar o mesmo picker.
*   * LimparCampos() - restaura os filtros ao estado em que a tela abriu
*     (padroes de SigCdPam vindos de this_cPadrao*, cacheados no
*     InicializarForm antes de qualquer FormParaRelatorio).
*   * FormParaBO() / BOParaForm() - nomes canonicos do contrato do pipeline;
*     FormParaBO delega para FormParaRelatorio e BOParaForm eh o inverso.
*   * HabilitarCampos() - liga/desliga os 12 controles de filtro, reaplicando
*     os estados derivados (When das descricoes e Operacao -> Saldo).
*   * CarregarLista() / AjustarBotoesPorModo() - contrato do pipeline em form
*     FLAT: recarrega o estado derivado da superficie de filtros (sem tocar
*     nos valores digitados) e mantem os 4 botoes do relatorio disponiveis.
*   * BtnBuscarClick / BtnSalvarClick / BtnCancelarClick - nomes canonicos
*     mapeados para o que o legado de fato faz: Visualizar, Imprimir e
*     limpar os filtros.
*==============================================================================

DEFINE CLASS Formsigremef AS FormBase

    *-- Dimensoes e aparencia (Width=800/Height=300 exatos do original - layout.json)
    Height      = 300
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

    *-- Guarda de reentrancia dos lookups (regra #37) - picker modal pode
    *-- redisparar o proprio LostFocus ao perder/retomar o foco
    this_lEmLookup = .F.

    *-- Padroes de SigCdPam lidos pelo Init do BO (Grupo e Conta do Estoque).
    *-- Cacheados no InicializarForm porque FormParaRelatorio() sobrescreve as
    *-- properties do BO com o que o usuario digitou - LimparCampos precisa do
    *-- valor ORIGINAL para restaurar a tela ao estado em que ela abriu.
    this_cPadraoCdGrEstoque = ""
    this_cPadraoDsGrEstoque = ""
    this_cPadraoCdEstoque   = ""
    this_cPadraoDsEstoque   = ""

    *--------------------------------------------------------------------------
    * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura base do formulario de relatorio
    *   1. Define Caption / Picture (fundo)
    *   2. Cria sigremefBO (Init carrega defaults de SigCdPam - Grupo/Conta
    *      do Estoque e Grupo padrao de Fornecedores)
    *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso   = .F.
        loc_lContinuar = .T.
        TRY
            THIS.Caption = "Rel. de Movimenta" + CHR(231) + CHR(227) + "o de " + ;
                           "Estoque p/ Fornecedor"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("sigremefBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar sigremefBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            *-- Validar que o Init do BO carregou os defaults de SigCdPam
            *-- (pula em modo UI sem conexao SQL)
            IF loc_lContinuar AND ;
               (TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI)
                IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Erro")
                    loc_lContinuar = .F.
                ENDIF
            ENDIF

            *-- Cache dos padroes de SigCdPam carregados pelo Init do BO, ANTES de
            *-- qualquer FormParaRelatorio() (que sobrescreve as properties do BO
            *-- com o que o usuario digitar). LimparCampos() restaura a partir daqui.
            IF loc_lContinuar AND VARTYPE(THIS.this_oRelatorio) = "O"
                THIS.this_cPadraoCdGrEstoque = THIS.this_oRelatorio.this_cCdGrEstoque
                THIS.this_cPadraoDsGrEstoque = THIS.this_oRelatorio.this_cDsGrEstoque
                THIS.this_cPadraoCdEstoque   = THIS.this_oRelatorio.this_cCdEstoque
                THIS.this_cPadraoDsEstoque   = THIS.this_oRelatorio.this_cDsEstoque
            ENDIF

            IF loc_lContinuar
                *-- Cabecalho escuro com titulo (equivalente a cntSombra)
                THIS.ConfigurarCabecalho()

                *-- Botoes do relatorio (Visualizar / Imprimir / Excel / Encerrar)
                THIS.ConfigurarBotoes()

                *-- PageFrame com pagina de filtros
                THIS.ConfigurarPageFrame()

                *-- Campos de filtro na Page1 (Empresa/Periodo/Grupo/Conta/
                *-- Fornecedor/Operacao/Saldo)
                THIS.ConfigurarPaginaLista()

                *-- Lookups (Empresa/Grupo do Estoque/Conta do Estoque/
                *-- Fornecedor) e dependencia Opcao_Operacao -> Opcao_Saldo
                THIS.ConfigurarEventos()

                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                *-- Estado derivado da tela, no FUNIL (Fase 8): o When das 4
                *-- descricoes (so aceitam digitacao com o codigo vazio), a
                *-- dependencia Operacao -> Saldo e os botoes do relatorio.
                THIS.AtualizarEstadoDescricoes()
                THIS.AjustarDependenciaSaldo()
                THIS.AjustarBotoesPorModo()

                *-- NUNCA setar THIS.Visible no form raiz aqui: InicializarForm
                *-- roda DENTRO do CREATEOBJECT, antes do Show(), e exibir o form
                *-- neste ponto torna WindowType READ-ONLY - o TestFormWrapper
                *-- falha com "Property WINDOWTYPE is read-only" ao forcar
                *-- WindowType = 0. Quem exibe a tela eh o Show(). Os containers
                *-- internos (cnt_/cmg_/pgf_) sim levam .Visible = .T. explicito,
                *-- porque AddObject os cria invisiveis.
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
    *   Equivalente ao cntSombra do frmrelatorio legado (herdado, nao esta no
    *   dump do SCX especifico do SIGREMEF).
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
                .Caption   = "Rel. de Movimenta" + CHR(231) + CHR(227) + "o de " + ;
                             "Estoque p/ Fornecedor"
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
                .Caption   = "Rel. de Movimenta" + CHR(231) + CHR(227) + "o de " + ;
                             "Estoque p/ Fornecedor"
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
    *   Canonico framework frmrelatorio: Top=0, Left=529, Width=273, Height=80,
    *   ButtonCount=4. Botoes: Visualizar(5), Imprimir(71), Email(137),
    *   Encerrar(203) - W=65. Eventos Click vinculados na Fase 7/8.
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

            *-- Arquivos Email (geracao de planilha - nome interno legado "DocExcel")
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
    * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
    *   Form REPORT FLAT: controles de filtro sao adicionados em Page1 nas
    *   fases seguintes (4-6). Posicionado logo abaixo do cabecalho.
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
    * AlternarPagina - Funil unico de navegacao entre as Pages do pgf_4c_Paginas
    *   Form REPORT: o legado SIGREMEF tem UMA superficie de filtros, entao o
    *   PageFrame nasce com PageCount = 1 ("Filtros") - nao existe Page de
    *   Dados a alternar, e inventar uma violaria o PILAR 1.
    *   O metodo existe porque eh o funil de navegacao da API de form do
    *   projeto: TesteAutomatico.prg o chama como oForm.AlternarPagina(N) de
    *   FORA da classe, por isso eh PUBLIC (regra #3 - PROTECTED falharia em
    *   runtime com "Property ALTERNARPAGINA is not found").
    *   O limite superior eh lido de PageCount em runtime, nunca fixado em 2:
    *   assim o metodo continua correto se alguma fase seguinte acrescentar
    *   uma Page, e pedido fora de faixa cai de volta na Page1 em vez de
    *   estourar "Invalid subscript reference".
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_nPagina

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF

        loc_nPagina = 1
        IF VARTYPE(par_nPagina) = "N" AND par_nPagina >= 1 AND ;
           par_nPagina <= THIS.pgf_4c_Paginas.PageCount
            loc_nPagina = par_nPagina
        ENDIF

        THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
        THIS.pgf_4c_Paginas.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - Campos de filtro do relatorio (Page1)
    *   Transcrito do SCX legado (sigremef_form_codigo_fonte.txt). Todos os
    *   controles eram filhos diretos do form legado (sem container); aqui
    *   viram filhos de pgf_4c_Paginas.Page1, cujo Top = 85 em relacao ao
    *   form - por isso Top migrado = Top legado - 85.
    *   Grupo/Conta do Estoque sao preenchidos com os defaults que
    *   sigremefBO.Init() ja carregou de SigCdPam (equivalente ao
    *   ThisForm.get_cd_grestoque.Value = cGrupo etc. do Init legado).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina, loc_cCdGrEstoque, loc_cDsGrEstoque, loc_cCdEstoque, loc_cDsEstoque

        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_cCdGrEstoque = ""
        loc_cDsGrEstoque = ""
        loc_cCdEstoque   = ""
        loc_cDsEstoque   = ""
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            loc_cCdGrEstoque = THIS.this_oRelatorio.this_cCdGrEstoque
            loc_cDsGrEstoque = THIS.this_oRelatorio.this_cDsGrEstoque
            loc_cCdEstoque   = THIS.this_oRelatorio.this_cCdEstoque
            loc_cDsEstoque   = THIS.this_oRelatorio.this_cDsEstoque
        ENDIF

        *-- ===== EMPRESA (legado Say3 Top=99->14, Get_Empresa Top=96->11, Get_Dempresa Top=96->11) =====
        loc_oPagina.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPagina.lbl_4c_Label3
            .Top       = 14
            .Left      = 223
            .TabIndex  = 13
            .Width     = 50
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Empresa :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Empresa", "TextBox")
        WITH loc_oPagina.txt_4c_Empresa
            .Top       = 11
            .Left      = 277
            .TabIndex  = 1
            .Width     = 33
            .Height    = 23
            .MaxLength = 3
            .Value     = IIF(TYPE("go_4c_Sistema") = "O", go_4c_Sistema.cCodEmpresa, "")
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Dempresa", "TextBox")
        WITH loc_oPagina.txt_4c_Dempresa
            .Top       = 11
            .Left      = 312
            .TabIndex  = 2
            .Width     = 284
            .Height    = 23
            .Value     = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(90, 90, 90)
            .Enabled   = .F.
            .Visible   = .T.
        ENDWITH

        *-- ===== PERIODO (legado lbl_periodo Top=124->39, get_ldDtIni Top=121->36, get_ldDtFim Top=121->36) =====
        loc_oPagina.AddObject("lbl_4c_Lbl_periodo", "Label")
        WITH loc_oPagina.lbl_4c_Lbl_periodo
            .Top       = 39
            .Left      = 228
            .TabIndex  = 19
            .Width     = 45
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Per" + CHR(237) + "odo :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__ldDtIni", "TextBox")
        WITH loc_oPagina.txt_4c__ldDtIni
            .Top           = 36
            .Left          = 277
            .TabIndex      = 3
            .Width         = 80
            .Height        = 23
            .Value         = DATE()
            .InputMask     = "99/99/9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_Lbl_periodo_a", "Label")
        WITH loc_oPagina.lbl_4c_Lbl_periodo_a
            .Top       = 41
            .Left      = 361
            .TabIndex  = 21
            .Width     = 8
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = CHR(224)
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__ldDtFim", "TextBox")
        WITH loc_oPagina.txt_4c__ldDtFim
            .Top           = 36
            .Left          = 373
            .TabIndex      = 4
            .Width         = 80
            .Height        = 23
            .Value         = DATE()
            .InputMask     = "99/99/9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- ===== FORNECEDOR (legado Say4 Top=149->64, get_cd_Forn Top=146->61, get_ds_Forn Top=146->61) =====
        loc_oPagina.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPagina.lbl_4c_Label4
            .Top       = 64
            .Left      = 209
            .TabIndex  = 17
            .Width     = 64
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Fornecedor :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__cd_Forn", "TextBox")
        WITH loc_oPagina.txt_4c__cd_Forn
            .Top           = 61
            .Left          = 277
            .TabIndex      = 5
            .Width         = 80
            .Height        = 25
            .Value         = ""
            .MaxLength     = 10
            .Format        = "K"
            .Alignment     = 0
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__ds_Forn", "TextBox")
        WITH loc_oPagina.txt_4c__ds_Forn
            .Top           = 61
            .Left          = 359
            .TabIndex      = 6
            .Width         = 290
            .Height        = 25
            .Value         = ""
            .MaxLength     = 40
            .Format        = "K"
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Enabled       = .F.
            .Visible       = .T.
        ENDWITH

        *-- ===== GRUPO DO ESTOQUE (legado Say2 Top=177->92, get_Cd_GrEstoque Top=173->88, get_Ds_GrEstoque Top=173->88) =====
        loc_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.lbl_4c_Label2
            .Top       = 92
            .Left      = 175
            .TabIndex  = 16
            .Width     = 98
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Grupo  do Estoque :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__Cd_GrEstoque", "TextBox")
        WITH loc_oPagina.txt_4c__Cd_GrEstoque
            .Top           = 88
            .Left          = 277
            .TabIndex      = 7
            .Width         = 80
            .Height        = 25
            .Value         = loc_cCdGrEstoque
            .MaxLength     = 10
            .Format        = "K"
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__Ds_GrEstoque", "TextBox")
        WITH loc_oPagina.txt_4c__Ds_GrEstoque
            .Top           = 88
            .Left          = 359
            .TabIndex      = 8
            .Width         = 150
            .Height        = 25
            .Value         = loc_cDsGrEstoque
            .MaxLength     = 20
            .Format        = "K"
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Enabled       = .F.
            .Visible       = .T.
        ENDWITH

        *-- ===== Espacador decorativo (legado Say1 " ", Top=162->77) =====
        loc_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPagina.lbl_4c_Label1
            .Top       = 77
            .Left      = 139
            .TabIndex  = 15
            .Width     = 5
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = " "
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- ===== CONTA DO ESTOQUE (legado Say7 Top=203->118, Get_Cd_Estoque Top=200->115, Get_Ds_Estoque Top=200->115) =====
        loc_oPagina.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPagina.lbl_4c_Label7
            .Top       = 118
            .Left      = 178
            .TabIndex  = 18
            .Width     = 95
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Conta do Estoque :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Cd_Estoque", "TextBox")
        WITH loc_oPagina.txt_4c_Cd_Estoque
            .Top           = 115
            .Left          = 277
            .TabIndex      = 9
            .Width         = 80
            .Height        = 25
            .Value         = loc_cCdEstoque
            .MaxLength     = 10
            .Format        = "K"
            .Alignment     = 0
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Ds_Estoque", "TextBox")
        WITH loc_oPagina.txt_4c_Ds_Estoque
            .Top           = 115
            .Left          = 359
            .TabIndex      = 10
            .Width         = 290
            .Height        = 25
            .Value         = loc_cDsEstoque
            .MaxLength     = 40
            .Format        = "K"
            .SpecialEffect = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Enabled       = .F.
            .Visible       = .T.
        ENDWITH

        *-- ===== OPERACAO (legado Say5 "Opcao :" Top=231->146, Opcao_Operacao Top=227->142) =====
        loc_oPagina.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPagina.lbl_4c_Label5
            .Top       = 146
            .Left      = 233
            .TabIndex  = 14
            .Width     = 40
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Op" + CHR(231) + CHR(227) + "o :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_Opcao_Operacao", "OptionGroup")
        WITH loc_oPagina.obj_4c_Opcao_Operacao
            .Top         = 142
            .Left        = 277
            .TabIndex    = 11
            .Width       = 195
            .Height      = 28
            .ButtonCount = 3
            .BackStyle   = 0
            .BorderStyle = 0
            .Themes      = .F.
            .Value       = 1
            WITH .Buttons(1)
                .Caption   = "Entrada"
                .Top       = 5
                .Left      = 5
                .Width     = 65
                .Height    = 17
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
            WITH .Buttons(2)
                .Caption   = "Sa" + CHR(237) + "da"
                .Top       = 5
                .Left      = 72
                .Width     = 55
                .Height    = 17
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
            WITH .Buttons(3)
                .Caption   = "Ambas"
                .Top       = 6
                .Left      = 129
                .Width     = 61
                .Height    = 17
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
                .WordWrap        = .T.
            ENDWITH
            .Visible = .T.
        ENDWITH

        *-- ===== SALDO ANTERIOR (legado Say6 "Saldo :" Top=253->168, Opcao_Saldo Top=247->162) =====
        loc_oPagina.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPagina.lbl_4c_Label6
            .Top       = 168
            .Left      = 238
            .TabIndex  = 20
            .Width     = 35
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Saldo :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_Opcao_Saldo", "OptionGroup")
        WITH loc_oPagina.obj_4c_Opcao_Saldo
            .Top         = 162
            .Left        = 277
            .TabIndex    = 12
            .Width       = 118
            .Height      = 27
            .ButtonCount = 2
            .BackStyle   = 0
            .BorderStyle = 0
            .Themes      = .F.
            .Value       = 2
            .Enabled     = .F.
            WITH .Buttons(1)
                .Caption   = "Sim"
                .Top       = 5
                .Left      = 5
                .Width     = 41
                .Height    = 17
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
            WITH .Buttons(2)
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 5
                .Left      = 72
                .Width     = 41
                .Height    = 17
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
            .Visible = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarEventos - BINDEVENT dos lookups e da dependencia Operacao/Saldo
    *   PUBLIC (sem PROTECTED) - regra #3, BINDEVENT exige metodo alvo PUBLIC.
    *--------------------------------------------------------------------------
    PROCEDURE ConfigurarEventos()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *-- Empresa (SigCdEmp.Cemps/Razas)
        BINDEVENT(loc_oPagina.txt_4c_Empresa, "LostFocus", THIS, "ValidarEmpresa")

        *-- Grupo do Estoque (SigCdGcr.codigos/descrs)
        BINDEVENT(loc_oPagina.txt_4c__Cd_GrEstoque, "LostFocus", THIS, "ValidarGrEstoque")

        *-- Conta do Estoque (SigCdCli.Iclis/Rclis, filtrado por Grupos = Grupo do Estoque)
        BINDEVENT(loc_oPagina.txt_4c_Cd_Estoque, "LostFocus", THIS, "ValidarCdEstoque")

        *-- Fornecedor (SigCdCli.Iclis/Rclis, filtrado por Grupos = grupo padrao de fornecedores)
        BINDEVENT(loc_oPagina.txt_4c__cd_Forn, "LostFocus", THIS, "ValidarCdForn")

        *-- Reverse lookup dos campos de DESCRICAO (Fase 8) - equivalente aos
        *-- PROCEDURE Valid modo 'D' de Get_Dempresa / get_Ds_GrEstoque /
        *-- Get_Ds_Estoque / get_ds_Forn: busca pela descricao e preenche o par.
        BINDEVENT(loc_oPagina.txt_4c_Dempresa, "LostFocus", THIS, "ValidarDempresa")
        BINDEVENT(loc_oPagina.txt_4c__Ds_GrEstoque, "LostFocus", THIS, "ValidarDsGrEstoque")
        BINDEVENT(loc_oPagina.txt_4c_Ds_Estoque, "LostFocus", THIS, "ValidarDsEstoque")
        BINDEVENT(loc_oPagina.txt_4c__ds_Forn, "LostFocus", THIS, "ValidarDsForn")

        *-- Operacao (Entrada/Saida/Ambas) habilita/desabilita Saldo Anterior
        BINDEVENT(loc_oPagina.obj_4c_Opcao_Operacao, "InteractiveChange", THIS, "AjustarDependenciaSaldo")

        *-- Botoes do relatorio (Visualizar/Imprimir/Arquivos Email/Encerrar) -
        *-- BINDEVENT no Buttons(N), nunca no CommandGroup (regra do framework
        *-- frmrelatorio: btnReport eh CommandGroup, cada botao eh um Buttons(N))
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnEmailClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Copia os filtros digitados para o BO de relatorio
    *   Equivalente ao bloco de variaveis lidas do form no inicio do
    *   PROCEDURE processamento do legado (Empresa/ldDtIni/ldDtFim/lnSaldo/
    *   lcOpers/lcForn/lcdForn/lcGrupo/lcConta).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        WITH THIS.this_oRelatorio
            .this_cEmpresa     = ALLTRIM(loc_oPagina.txt_4c_Empresa.Value)
            .this_cDescEmpresa = ALLTRIM(loc_oPagina.txt_4c_Dempresa.Value)
            .this_dDtIni       = loc_oPagina.txt_4c__ldDtIni.Value
            .this_dDtFim       = loc_oPagina.txt_4c__ldDtFim.Value
            .this_cCdGrEstoque = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
            .this_cDsGrEstoque = ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value)
            .this_cCdEstoque   = ALLTRIM(loc_oPagina.txt_4c_Cd_Estoque.Value)
            .this_cDsEstoque   = ALLTRIM(loc_oPagina.txt_4c_Ds_Estoque.Value)
            .this_cCdForn      = ALLTRIM(loc_oPagina.txt_4c__cd_Forn.Value)
            .this_cDsForn      = ALLTRIM(loc_oPagina.txt_4c__ds_Forn.Value)
            .this_nOperacao    = loc_oPagina.obj_4c_Opcao_Operacao.Value
            .this_nSaldo       = loc_oPagina.obj_4c_Opcao_Saldo.Value
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Preview do relatorio na tela
    *   Equivalente ao PROCEDURE visualizacao do legado
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Visualizar()
            IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Visualizar")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Envia o relatorio para a impressora (com dialogo)
    *   Equivalente ao PROCEDURE impressao do legado
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Imprimir()
            IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEmailClick - Gera arquivo (planilha) do relatorio para envio por email
    *--------------------------------------------------------------------------
    PROCEDURE BtnEmailClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.GerarExcel()
            IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Arquivos Email")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Fecha o formulario
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarEmpresa / ValidarEmpresaExec - LostFocus de txt_4c_Empresa
    *   Equivalente a Get_Empresa.Valid (=fAcessoEmpresa(Usuar,'C',...)) do
    *   legado - fAcessoEmpresa NAO foi portada (regra #13), refeito como
    *   SQL exato em SigCdEmp + picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarEmpresa()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarEmpresaExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarEmpresaExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_Empresa.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_Dempresa.Value = ""
            loc_oPagina.txt_4c_Dempresa.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EmpresaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
                SELECT cursor_4c_EmpresaVal
                loc_oPagina.txt_4c_Empresa.Value  = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
                loc_oPagina.txt_4c_Dempresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
            ELSE
                THIS.AbrirBuscaEmpresa()
            ENDIF
            IF USED("cursor_4c_EmpresaVal")
                USE IN cursor_4c_EmpresaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_Empresa.Refresh
        loc_oPagina.txt_4c_Dempresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaEmpresa - picker por Cemps/Razas em SigCdEmp
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaEmpresa(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, ;
              loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        *-- Valor de filtro do picker: o informado pelo chamador (lookup pela
        *-- DESCRICAO, Fase 8) ou, na ausencia dele, o codigo digitado no campo
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c_Empresa.Value))
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Empresa"

        IF USED("cursor_4c_BuscaEmpresa")
            USE IN cursor_4c_BuscaEmpresa
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps"
            ELSE
                loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp " + ;
                           "WHERE Cemps LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(Razas) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY Cemps"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEmpresa")

            *-- Fallback: se o filtro textual nao trouxe nada, mostra a lista completa
            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaEmpresa")
                    USE IN cursor_4c_BuscaEmpresa
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps", ;
                    "cursor_4c_BuscaEmpresa")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0
                MsgAviso("Nenhuma empresa encontrada.", "Empresa")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEmpresa"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpresa")
                        SELECT cursor_4c_BuscaEmpresa
                        loc_oPagina.txt_4c_Empresa.Value  = ALLTRIM(cursor_4c_BuscaEmpresa.Cemps)
                        loc_oPagina.txt_4c_Dempresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Razas)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaEmpresa")
            USE IN cursor_4c_BuscaEmpresa
        ENDIF
        loc_oPagina.txt_4c_Empresa.Refresh
        loc_oPagina.txt_4c_Dempresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarGrEstoque / ValidarGrEstoqueExec - LostFocus de txt_4c__Cd_GrEstoque
    *   Equivalente a get_Cd_GrEstoque.Valid (fAcessoContab(Usuar,'C',...)) do
    *   legado - fAcessoContab NAO foi portada, refeito como SQL exato em
    *   SigCdGcr + picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarGrEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarGrEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarGrEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__Ds_GrEstoque.Value = ""
            loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 codigos, descrs FROM SigCdGcr WHERE codigos = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_GrEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_GrEstoqueVal") AND !EOF("cursor_4c_GrEstoqueVal")
                SELECT cursor_4c_GrEstoqueVal
                loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_GrEstoqueVal.codigos)
                loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_GrEstoqueVal.descrs)
            ELSE
                THIS.AbrirBuscaGrEstoque()
            ENDIF
            IF USED("cursor_4c_GrEstoqueVal")
                USE IN cursor_4c_GrEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
        loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaGrEstoque - picker por codigos/descrs em SigCdGcr
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaGrEstoque(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, ;
              loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        *-- Valor de filtro do picker: o informado pelo chamador (lookup pela
        *-- DESCRICAO, Fase 8) ou, na ausencia dele, o codigo digitado no campo
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value))
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Grupo do Estoque"

        IF USED("cursor_4c_BuscaGrEstoque")
            USE IN cursor_4c_BuscaGrEstoque
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT codigos, descrs FROM SigCdGcr ORDER BY codigos"
            ELSE
                loc_cSQL = "SELECT codigos, descrs FROM SigCdGcr " + ;
                           "WHERE codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY codigos"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGrEstoque")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaGrEstoque") OR RECCOUNT("cursor_4c_BuscaGrEstoque") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaGrEstoque")
                    USE IN cursor_4c_BuscaGrEstoque
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT codigos, descrs FROM SigCdGcr ORDER BY codigos", ;
                    "cursor_4c_BuscaGrEstoque")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaGrEstoque") OR RECCOUNT("cursor_4c_BuscaGrEstoque") = 0
                MsgAviso("Nenhum grupo do estoque encontrado.", "Grupo do Estoque")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaGrEstoque"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrEstoque")
                        SELECT cursor_4c_BuscaGrEstoque
                        loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrEstoque.codigos)
                        loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrEstoque.descrs)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaGrEstoque")
            USE IN cursor_4c_BuscaGrEstoque
        ENDIF
        loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
        loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdEstoque / ValidarCdEstoqueExec - LostFocus de txt_4c_Cd_Estoque
    *   Equivalente a Get_Cd_Estoque.Valid (fAcessoContas(Usuar,Grupo,'C',...),
    *   Grupo = ThisForm.get_cd_grestoque.Value) do legado - fAcessoContas NAO
    *   foi portada, refeito como SQL exato em SigCdCli filtrado por
    *   Grupos = Grupo do Estoque + picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarCdEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarCdEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_Cd_Estoque.Value)
        loc_cGrupo  = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_Ds_Estoque.Value = ""
            loc_oPagina.txt_4c_Ds_Estoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND Iclis = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_CdEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_CdEstoqueVal") AND !EOF("cursor_4c_CdEstoqueVal")
                SELECT cursor_4c_CdEstoqueVal
                loc_oPagina.txt_4c_Cd_Estoque.Value = ALLTRIM(cursor_4c_CdEstoqueVal.Iclis)
                loc_oPagina.txt_4c_Ds_Estoque.Value = ALLTRIM(cursor_4c_CdEstoqueVal.Rclis)
            ELSE
                THIS.AbrirBuscaCdEstoque()
            ENDIF
            IF USED("cursor_4c_CdEstoqueVal")
                USE IN cursor_4c_CdEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_Cd_Estoque.Refresh
        loc_oPagina.txt_4c_Ds_Estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaCdEstoque - picker por Iclis/Rclis em SigCdCli, filtrado por
    *   Grupos = Grupo do Estoque (filtro de regra de negocio - preservado
    *   tambem no fallback "mostra tudo", nunca descartado).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaCdEstoque(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cGrupo, loc_cFiltroGrupo, ;
              loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        *-- Valor de filtro do picker: o informado pelo chamador (lookup pela
        *-- DESCRICAO, Fase 8) ou, na ausencia dele, o codigo digitado no campo
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c_Cd_Estoque.Value))
        loc_cGrupo  = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Conta do Estoque"
        loc_cFiltroGrupo = "Grupos = " + EscaparSQL(loc_cGrupo)

        IF USED("cursor_4c_BuscaCdEstoque")
            USE IN cursor_4c_BuscaCdEstoque
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis"
            ELSE
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli " + ;
                           "WHERE " + loc_cFiltroGrupo + ;
                           " AND (Iclis LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(Rclis) LIKE " + EscaparSQL(loc_cValor + "%") + ") " + ;
                           "ORDER BY Iclis"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCdEstoque")

            *-- Fallback mantem SEMPRE o filtro de Grupos - nao eh busca
            *-- textual, eh regra de negocio (contas pertencem a um grupo)
            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaCdEstoque") OR RECCOUNT("cursor_4c_BuscaCdEstoque") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaCdEstoque")
                    USE IN cursor_4c_BuscaCdEstoque
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis", ;
                    "cursor_4c_BuscaCdEstoque")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaCdEstoque") OR RECCOUNT("cursor_4c_BuscaCdEstoque") = 0
                MsgAviso("Nenhuma conta do estoque encontrada para o grupo informado.", "Conta do Estoque")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaCdEstoque"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCdEstoque")
                        SELECT cursor_4c_BuscaCdEstoque
                        loc_oPagina.txt_4c_Cd_Estoque.Value = ALLTRIM(cursor_4c_BuscaCdEstoque.Iclis)
                        loc_oPagina.txt_4c_Ds_Estoque.Value = ALLTRIM(cursor_4c_BuscaCdEstoque.Rclis)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaCdEstoque")
            USE IN cursor_4c_BuscaCdEstoque
        ENDIF
        loc_oPagina.txt_4c_Cd_Estoque.Refresh
        loc_oPagina.txt_4c_Ds_Estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdForn / ValidarCdFornExec - LostFocus de txt_4c__cd_Forn
    *   Equivalente a get_cd_Forn.Valid (fAcessoContas(Usuar,Grupo,'C',...),
    *   Grupo = CrSigCdPam.grpadfors) do legado - refeito como SQL exato em
    *   SigCdCli filtrado por Grupos = grupo padrao de fornecedores (carregado
    *   no Init do BO) + picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdForn()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarCdFornExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarCdFornExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__cd_Forn.Value)
        loc_cGrupo  = ""
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            loc_cGrupo = ALLTRIM(THIS.this_oRelatorio.this_cGrupoPadraoFornecedor)
        ENDIF

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__ds_Forn.Value = ""
            loc_oPagina.txt_4c__ds_Forn.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND Iclis = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_CdFornVal")
            IF loc_nResult > 0 AND USED("cursor_4c_CdFornVal") AND !EOF("cursor_4c_CdFornVal")
                SELECT cursor_4c_CdFornVal
                loc_oPagina.txt_4c__cd_Forn.Value = ALLTRIM(cursor_4c_CdFornVal.Iclis)
                loc_oPagina.txt_4c__ds_Forn.Value = ALLTRIM(cursor_4c_CdFornVal.Rclis)
            ELSE
                THIS.AbrirBuscaCdForn()
            ENDIF
            IF USED("cursor_4c_CdFornVal")
                USE IN cursor_4c_CdFornVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__cd_Forn.Refresh
        loc_oPagina.txt_4c__ds_Forn.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaCdForn - picker por Iclis/Rclis em SigCdCli, filtrado por
    *   Grupos = grupo padrao de fornecedores (filtro de regra de negocio -
    *   preservado tambem no fallback "mostra tudo", nunca descartado).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaCdForn(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cGrupo, loc_cFiltroGrupo, ;
              loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        *-- Valor de filtro do picker: o informado pelo chamador (lookup pela
        *-- DESCRICAO, Fase 8) ou, na ausencia dele, o codigo digitado no campo
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c__cd_Forn.Value))
        loc_cGrupo  = ""
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            loc_cGrupo = ALLTRIM(THIS.this_oRelatorio.this_cGrupoPadraoFornecedor)
        ENDIF
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Fornecedor"
        loc_cFiltroGrupo = "Grupos = " + EscaparSQL(loc_cGrupo)

        IF USED("cursor_4c_BuscaCdForn")
            USE IN cursor_4c_BuscaCdForn
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis"
            ELSE
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli " + ;
                           "WHERE " + loc_cFiltroGrupo + ;
                           " AND (Iclis LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(Rclis) LIKE " + EscaparSQL(loc_cValor + "%") + ") " + ;
                           "ORDER BY Iclis"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCdForn")

            *-- Fallback mantem SEMPRE o filtro de Grupos - eh o grupo padrao
            *-- de fornecedores (SigCdPam.grpadfors), nao busca textual
            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaCdForn") OR RECCOUNT("cursor_4c_BuscaCdForn") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaCdForn")
                    USE IN cursor_4c_BuscaCdForn
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis", ;
                    "cursor_4c_BuscaCdForn")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaCdForn") OR RECCOUNT("cursor_4c_BuscaCdForn") = 0
                MsgAviso("Nenhum fornecedor encontrado para o grupo padr" + CHR(227) + "o.", "Fornecedor")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaCdForn"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCdForn")
                        SELECT cursor_4c_BuscaCdForn
                        loc_oPagina.txt_4c__cd_Forn.Value = ALLTRIM(cursor_4c_BuscaCdForn.Iclis)
                        loc_oPagina.txt_4c__ds_Forn.Value = ALLTRIM(cursor_4c_BuscaCdForn.Rclis)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaCdForn")
            USE IN cursor_4c_BuscaCdForn
        ENDIF
        loc_oPagina.txt_4c__cd_Forn.Refresh
        loc_oPagina.txt_4c__ds_Forn.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarDependenciaSaldo - InteractiveChange de obj_4c_Opcao_Operacao
    *   Equivalente a Option1.Valid/Option2.Valid (Operacao = Entrada/Saida:
    *   desabilita Saldo e forca Value=2/"Nao") e Option3.Valid (Operacao =
    *   Ambas: habilita Saldo) do legado.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarDependenciaSaldo()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        IF loc_oPagina.obj_4c_Opcao_Operacao.Value = 3
            loc_oPagina.obj_4c_Opcao_Saldo.Enabled = .T.
        ELSE
            loc_oPagina.obj_4c_Opcao_Saldo.Enabled = .F.
            loc_oPagina.obj_4c_Opcao_Saldo.Value   = 2
        ENDIF
    ENDPROC

    *==========================================================================
    * FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
    *
    * Reverse lookup dos 4 campos de DESCRICAO (Get_Dempresa / get_Ds_GrEstoque
    * / Get_Ds_Estoque / get_ds_Forn do legado). Cada um tem no SCX:
    *   - PROCEDURE Valid -> fAcessoEmpresa/fAcessoContab/fAcessoContas no modo
    *     'D' (busca pela DESCRICAO e preenche os dois campos); descricao vazia
    *     LIMPA o campo de codigo.
    *   - PROCEDURE When  -> Return(IsEmpty(<campo de codigo>.Value)), ou seja,
    *     a descricao so aceita digitacao enquanto o CODIGO esta vazio.
    * As tres funcoes f* nao foram portadas (regra #13/#27) e sao refeitas aqui
    * como SQL exato na coluna de descricao + picker no miss (regra #50: miss
    * NAO exibe aviso e NAO apaga o que o usuario digitou - o picker ja eh o
    * feedback e o texto digitado vira o LIKE prefix dele).
    * O When vira AtualizarEstadoDescricoes(), chamado no FUNIL (fim do
    * InicializarForm, depois de cada Validar*, no LimparCampos, no
    * HabilitarCampos e no CarregarLista) - BINDEVENT em "When" nao dispara de
    * forma confiavel em TextBox e o BINDEVENT descarta o retorno do delegate.
    *==========================================================================

    *--------------------------------------------------------------------------
    * AtualizarEstadoDescricoes - equivalente aos 4 PROCEDURE When do legado
    *   <campo de descricao>.Enabled = EMPTY(<campo de codigo>.Value)
    *   PUBLIC: chamado pelos funis de Validar*/LimparCampos/HabilitarCampos.
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarEstadoDescricoes()
        LOCAL loc_oPagina, loc_lProsseguir

        loc_lProsseguir = (VARTYPE(THIS.pgf_4c_Paginas) = "O")
        IF loc_lProsseguir
            loc_oPagina = THIS.pgf_4c_Paginas.Page1

            IF VARTYPE(loc_oPagina.txt_4c_Dempresa) = "O" AND ;
               VARTYPE(loc_oPagina.txt_4c_Empresa) = "O"
                loc_oPagina.txt_4c_Dempresa.Enabled = EMPTY(loc_oPagina.txt_4c_Empresa.Value)
            ENDIF

            IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O" AND ;
               VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
                loc_oPagina.txt_4c__Ds_GrEstoque.Enabled = EMPTY(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
            ENDIF

            IF VARTYPE(loc_oPagina.txt_4c_Ds_Estoque) = "O" AND ;
               VARTYPE(loc_oPagina.txt_4c_Cd_Estoque) = "O"
                loc_oPagina.txt_4c_Ds_Estoque.Enabled = EMPTY(loc_oPagina.txt_4c_Cd_Estoque.Value)
            ENDIF

            IF VARTYPE(loc_oPagina.txt_4c__ds_Forn) = "O" AND ;
               VARTYPE(loc_oPagina.txt_4c__cd_Forn) = "O"
                loc_oPagina.txt_4c__ds_Forn.Enabled = EMPTY(loc_oPagina.txt_4c__cd_Forn.Value)
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDempresa / ValidarDempresaExec - LostFocus de txt_4c_Dempresa
    *   Equivalente a Get_Dempresa.Valid (=fAcessoEmpresa(Usuar,'D',...)):
    *   busca a empresa pela RAZAO SOCIAL e preenche codigo + descricao.
    *   Descricao vazia limpa o codigo (ramo Else do legado).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDempresa()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDempresaExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDempresaExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_Dempresa.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_Empresa.Value = ""
            loc_oPagina.txt_4c_Empresa.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE RTRIM(Razas) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DempresaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DempresaVal") AND !EOF("cursor_4c_DempresaVal")
                SELECT cursor_4c_DempresaVal
                loc_oPagina.txt_4c_Empresa.Value  = ALLTRIM(cursor_4c_DempresaVal.Cemps)
                loc_oPagina.txt_4c_Dempresa.Value = ALLTRIM(cursor_4c_DempresaVal.Razas)
            ELSE
                *-- Miss: abre o picker filtrado pela descricao digitada
                *-- (regra #50 - sem aviso e sem apagar o que foi digitado)
                THIS.AbrirBuscaEmpresa(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DempresaVal")
                USE IN cursor_4c_DempresaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_Empresa.Refresh
        loc_oPagina.txt_4c_Dempresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsGrEstoque / ValidarDsGrEstoqueExec - LostFocus de
    *   txt_4c__Ds_GrEstoque. Equivalente a get_Ds_GrEstoque.Valid
    *   (fAcessoContab(Usuar,'D',...)): busca o grupo do estoque pela
    *   DESCRICAO em SigCdGcr. Descricao vazia limpa o codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsGrEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsGrEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsGrEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__Cd_GrEstoque.Value = ""
            loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 codigos, descrs FROM SigCdGcr WHERE RTRIM(descrs) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsGrEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsGrEstoqueVal") AND !EOF("cursor_4c_DsGrEstoqueVal")
                SELECT cursor_4c_DsGrEstoqueVal
                loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_DsGrEstoqueVal.codigos)
                loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_DsGrEstoqueVal.descrs)
            ELSE
                THIS.AbrirBuscaGrEstoque(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsGrEstoqueVal")
                USE IN cursor_4c_DsGrEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
        loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsEstoque / ValidarDsEstoqueExec - LostFocus de txt_4c_Ds_Estoque
    *   Equivalente a Get_Ds_Estoque.Valid (fAcessoContas(Usuar,Grupo,'D',...),
    *   Grupo = get_Cd_GrEstoque.Value): busca a conta do estoque pela
    *   DESCRICAO em SigCdCli, SEMPRE dentro do grupo do estoque informado
    *   (filtro de regra de negocio, igual ao lookup por codigo).
    *   Descricao vazia limpa o codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_Ds_Estoque.Value)
        loc_cGrupo  = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_Cd_Estoque.Value = ""
            loc_oPagina.txt_4c_Cd_Estoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND RTRIM(Rclis) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsEstoqueVal") AND !EOF("cursor_4c_DsEstoqueVal")
                SELECT cursor_4c_DsEstoqueVal
                loc_oPagina.txt_4c_Cd_Estoque.Value = ALLTRIM(cursor_4c_DsEstoqueVal.Iclis)
                loc_oPagina.txt_4c_Ds_Estoque.Value = ALLTRIM(cursor_4c_DsEstoqueVal.Rclis)
            ELSE
                THIS.AbrirBuscaCdEstoque(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsEstoqueVal")
                USE IN cursor_4c_DsEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_Cd_Estoque.Refresh
        loc_oPagina.txt_4c_Ds_Estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsForn / ValidarDsFornExec - LostFocus de txt_4c__ds_Forn
    *   Equivalente a get_ds_Forn.Valid (fAcessoContas(Usuar,Grupo,'D',...),
    *   Grupo = CrSigCdPam.grpadfors): busca o fornecedor pela DESCRICAO em
    *   SigCdCli, SEMPRE dentro do grupo padrao de fornecedores.
    *   Descricao vazia limpa o codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsForn()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsFornExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsFornExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__ds_Forn.Value)
        loc_cGrupo  = ""
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            loc_cGrupo = ALLTRIM(THIS.this_oRelatorio.this_cGrupoPadraoFornecedor)
        ENDIF

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__cd_Forn.Value = ""
            loc_oPagina.txt_4c__cd_Forn.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND RTRIM(Rclis) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsFornVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsFornVal") AND !EOF("cursor_4c_DsFornVal")
                SELECT cursor_4c_DsFornVal
                loc_oPagina.txt_4c__cd_Forn.Value = ALLTRIM(cursor_4c_DsFornVal.Iclis)
                loc_oPagina.txt_4c__ds_Forn.Value = ALLTRIM(cursor_4c_DsFornVal.Rclis)
            ELSE
                THIS.AbrirBuscaCdForn(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsFornVal")
                USE IN cursor_4c_DsFornVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__cd_Forn.Refresh
        loc_oPagina.txt_4c__ds_Forn.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - Restaura TODOS os filtros para o estado inicial, que eh
    *   exatamente o estado com que ConfigurarPaginaLista() os criou:
    *   Empresa = empresa logada / descricao vazia, Periodo = DATE() nos dois
    *   campos, Grupo e Conta do Estoque = padroes de SigCdPam (cacheados em
    *   this_cPadrao* no InicializarForm, porque FormParaRelatorio() sobrescreve
    *   as properties do BO com o que o usuario digitou), Fornecedor vazio,
    *   Operacao = 1 (Entrada) e Saldo = 2 (Nao).
    *   PROTECTED: FormBase.LimparCampos eh PROTECTED e o escopo da base
    *   prevalece (regra #51) - so se chama com THIS. de dentro da classe.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPagina, loc_lProsseguir

        loc_lProsseguir = (VARTYPE(THIS.pgf_4c_Paginas) = "O")
        IF loc_lProsseguir
            loc_oPagina = THIS.pgf_4c_Paginas.Page1

            IF VARTYPE(loc_oPagina.txt_4c_Empresa) = "O"
                loc_oPagina.txt_4c_Empresa.Value = ;
                    IIF(TYPE("go_4c_Sistema") = "O", go_4c_Sistema.cCodEmpresa, "")
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Dempresa) = "O"
                loc_oPagina.txt_4c_Dempresa.Value = ""
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ldDtIni) = "O"
                loc_oPagina.txt_4c__ldDtIni.Value = DATE()
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ldDtFim) = "O"
                loc_oPagina.txt_4c__ldDtFim.Value = DATE()
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__cd_Forn) = "O"
                loc_oPagina.txt_4c__cd_Forn.Value = ""
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ds_Forn) = "O"
                loc_oPagina.txt_4c__ds_Forn.Value = ""
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
                loc_oPagina.txt_4c__Cd_GrEstoque.Value = THIS.this_cPadraoCdGrEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
                loc_oPagina.txt_4c__Ds_GrEstoque.Value = THIS.this_cPadraoDsGrEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Cd_Estoque) = "O"
                loc_oPagina.txt_4c_Cd_Estoque.Value = THIS.this_cPadraoCdEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Ds_Estoque) = "O"
                loc_oPagina.txt_4c_Ds_Estoque.Value = THIS.this_cPadraoDsEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.obj_4c_Opcao_Operacao) = "O"
                loc_oPagina.obj_4c_Opcao_Operacao.Value = 1
            ENDIF
            IF VARTYPE(loc_oPagina.obj_4c_Opcao_Saldo) = "O"
                loc_oPagina.obj_4c_Opcao_Saldo.Value = 2
            ENDIF

            *-- Estados derivados: o When das descricoes e a dependencia
            *-- Operacao -> Saldo voltam a valer para os novos valores
            THIS.AtualizarEstadoDescricoes()
            THIS.AjustarDependenciaSaldo()
            loc_oPagina.Refresh()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Nome canonico do pipeline CRUD para a transferencia
    *   form -> objeto de negocio. Em form REPORT o objeto de negocio eh o BO
    *   de relatorio, entao delega para FormParaRelatorio(), que eh a
    *   implementacao real (copia os 12 filtros para as properties this_* do
    *   sigremefBO).
    *   PROTECTED: FormBase.FormParaBO eh PROTECTED (regra #51).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - Inverso de FormParaRelatorio(): escreve nos controles os
    *   filtros que estao nas properties do sigremefBO. Serve para quando o
    *   estado do BO muda fora da tela (carga de padroes, repeticao de uma
    *   execucao anterior do relatorio).
    *   NAO eh chamado pelo funil de recarga (CarregarLista): o BO so passa a
    *   refletir a tela depois de FormParaRelatorio(), entao chama-lo num funil
    *   generico apagaria o que o usuario acabou de digitar.
    *   PROTECTED: FormBase.BOParaForm eh PROTECTED (regra #51).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPagina, loc_lProsseguir

        loc_lProsseguir = (VARTYPE(THIS.this_oRelatorio) = "O") AND ;
                          (VARTYPE(THIS.pgf_4c_Paginas) = "O")
        IF loc_lProsseguir
            loc_oPagina = THIS.pgf_4c_Paginas.Page1
            WITH THIS.this_oRelatorio
                IF VARTYPE(loc_oPagina.txt_4c_Empresa) = "O"
                    loc_oPagina.txt_4c_Empresa.Value = .this_cEmpresa
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c_Dempresa) = "O"
                    loc_oPagina.txt_4c_Dempresa.Value = .this_cDescEmpresa
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__ldDtIni) = "O"
                    loc_oPagina.txt_4c__ldDtIni.Value = ;
                        IIF(EMPTY(.this_dDtIni), DATE(), ConverterParaData(.this_dDtIni))
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__ldDtFim) = "O"
                    loc_oPagina.txt_4c__ldDtFim.Value = ;
                        IIF(EMPTY(.this_dDtFim), DATE(), ConverterParaData(.this_dDtFim))
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
                    loc_oPagina.txt_4c__Cd_GrEstoque.Value = .this_cCdGrEstoque
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
                    loc_oPagina.txt_4c__Ds_GrEstoque.Value = .this_cDsGrEstoque
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c_Cd_Estoque) = "O"
                    loc_oPagina.txt_4c_Cd_Estoque.Value = .this_cCdEstoque
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c_Ds_Estoque) = "O"
                    loc_oPagina.txt_4c_Ds_Estoque.Value = .this_cDsEstoque
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__cd_Forn) = "O"
                    loc_oPagina.txt_4c__cd_Forn.Value = .this_cCdForn
                ENDIF
                IF VARTYPE(loc_oPagina.txt_4c__ds_Forn) = "O"
                    loc_oPagina.txt_4c__ds_Forn.Value = .this_cDsForn
                ENDIF
                IF VARTYPE(loc_oPagina.obj_4c_Opcao_Operacao) = "O"
                    loc_oPagina.obj_4c_Opcao_Operacao.Value = ;
                        IIF(BETWEEN(.this_nOperacao, 1, 3), .this_nOperacao, 1)
                ENDIF
                IF VARTYPE(loc_oPagina.obj_4c_Opcao_Saldo) = "O"
                    loc_oPagina.obj_4c_Opcao_Saldo.Value = ;
                        IIF(BETWEEN(.this_nSaldo, 1, 2), .this_nSaldo, 2)
                ENDIF
            ENDWITH

            THIS.AtualizarEstadoDescricoes()
            THIS.AjustarDependenciaSaldo()
            loc_oPagina.Refresh()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Habilita ou desabilita os 12 controles de filtro
    *   par_lHabilitar: .T. habilita, .F. desabilita. Omitido assume .T.
    *   Ao HABILITAR, os estados derivados do legado voltam a mandar: o When
    *   das 4 descricoes (so entram com o codigo vazio) e a dependencia
    *   Operacao -> Saldo (Saldo so com Operacao = Ambas). Sem isso, reabilitar
    *   tudo exporia campos que o legado mantem fechados.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHab, loc_oPagina, loc_lProsseguir

        *-- par_lHabilitar OMITIDO chega como LOGICO .F. (nao como "ausente"):
        *-- so PCOUNT() distingue "nao passou" de "passou .F.". Sem ele,
        *-- HabilitarCampos() sem argumento DESABILITARIA tudo - medido no VFP9.
        loc_lHab        = IIF(PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .T.)
        loc_lProsseguir = (VARTYPE(THIS.pgf_4c_Paginas) = "O")
        IF loc_lProsseguir
            loc_oPagina = THIS.pgf_4c_Paginas.Page1

            IF VARTYPE(loc_oPagina.txt_4c_Empresa) = "O"
                loc_oPagina.txt_4c_Empresa.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Dempresa) = "O"
                loc_oPagina.txt_4c_Dempresa.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ldDtIni) = "O"
                loc_oPagina.txt_4c__ldDtIni.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ldDtFim) = "O"
                loc_oPagina.txt_4c__ldDtFim.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__cd_Forn) = "O"
                loc_oPagina.txt_4c__cd_Forn.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ds_Forn) = "O"
                loc_oPagina.txt_4c__ds_Forn.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
                loc_oPagina.txt_4c__Cd_GrEstoque.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
                loc_oPagina.txt_4c__Ds_GrEstoque.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Cd_Estoque) = "O"
                loc_oPagina.txt_4c_Cd_Estoque.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c_Ds_Estoque) = "O"
                loc_oPagina.txt_4c_Ds_Estoque.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.obj_4c_Opcao_Operacao) = "O"
                loc_oPagina.obj_4c_Opcao_Operacao.Enabled = loc_lHab
            ENDIF
            IF VARTYPE(loc_oPagina.obj_4c_Opcao_Saldo) = "O"
                loc_oPagina.obj_4c_Opcao_Saldo.Enabled = loc_lHab
            ENDIF

            IF loc_lHab
                THIS.AtualizarEstadoDescricoes()
                THIS.AjustarDependenciaSaldo()
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - Nome canonico do pipeline CRUD para "recarregar a tela".
    *   O SIGREMEF eh frmrelatorio FLAT: nao ha grade de lista para repopular
    *   (a unica superficie eh a de filtros). O que se recarrega aqui eh o
    *   ESTADO DERIVADO dessa superficie - o When das 4 descricoes, a
    *   dependencia Operacao -> Saldo e os botoes do relatorio - mais o
    *   repintar da pagina. Os VALORES digitados sao preservados de proposito:
    *   reescreve-los a partir do BO num funil de recarga apagaria o que o
    *   usuario acabou de informar.
    *   PUBLIC: o harness de teste chama THIS.oForm.CarregarLista() de fora.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.
        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            THIS.AtualizarEstadoDescricoes()
            THIS.AjustarDependenciaSaldo()
            THIS.AjustarBotoesPorModo()
            THIS.pgf_4c_Paginas.Page1.Refresh()
            loc_lSucesso = .T.
        ENDIF
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Nome canonico do pipeline CRUD. Form REPORT nao
    *   tem modo (INCLUIR/ALTERAR/EXCLUIR): os 4 botoes do cmg_4c_Botoes
    *   (Visualizar / Imprimir / Arquivos Email / Encerrar) ficam sempre
    *   disponiveis, exatamente como no btnReport do frmrelatorio legado.
    *   PUBLIC: o harness de teste chama THIS.oForm.AjustarBotoesPorModo().
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
            THIS.cmg_4c_Botoes.Enabled            = .T.
            THIS.cmg_4c_Botoes.Buttons(1).Enabled = .T.
            THIS.cmg_4c_Botoes.Buttons(2).Enabled = .T.
            THIS.cmg_4c_Botoes.Buttons(3).Enabled = .T.
            THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnBuscarClick - Nome canonico do pipeline CRUD. Em form REPORT "buscar"
    *   eh consultar o relatorio com os filtros atuais, ou seja, o mesmo que
    *   Visualizar (preview em tela, PROCEDURE visualizacao do legado).
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - Nome canonico do pipeline CRUD. Form REPORT nao grava
    *   registro: o legado tem apenas duas saidas para o resultado - preview
    *   (Report Form SigReMef preview) e impressora (Report Form SigReMef To
    *   Printer Prompt). "Salvar" o resultado eh emiti-lo, entao delega para o
    *   mesmo caminho do botao Imprimir, sem inventar um terceiro
    *   comportamento que o legado nao tem.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Nome canonico do pipeline CRUD. Em form REPORT nao ha
    *   edicao a descartar: "cancelar" eh limpar os filtros, devolvendo a tela
    *   ao estado em que ela abriu, e por o foco no primeiro campo (Empresa,
    *   TabIndex = 1 no SCX legado).
    *   PUBLIC: o harness de teste chama THIS.oForm.BtnCancelarClick() de fora.
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oPagina

        THIS.LimparCampos()

        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            loc_oPagina = THIS.pgf_4c_Paginas.Page1
            IF VARTYPE(loc_oPagina.txt_4c_Empresa) = "O" AND loc_oPagina.txt_4c_Empresa.Enabled
                loc_oPagina.txt_4c_Empresa.SetFocus()
            ENDIF
        ENDIF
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


### BO (C:\4c\projeto\app\classes\sigremefBO.prg):
*==============================================================================
* SIGREMEFBO.PRG
* Business Object para Relatorio de Movimentacao de Estoque p/ Fornecedor (SIGREMEF)
* Herda de RelatorioBase
*
* Tabelas principais: SigMvHst (historico de movimentacao de estoque)
*                      SigCdPro (produtos, para localizar a unidade/fornecedor)
*
* Filtros:
*   - Empresa        (codigo + descricao - Cemps/Razas de SigCdEmp)
*   - Periodo         (data inicial / data final)
*   - Grupo do Estoque (codigo + descricao - Codigos/Descrs de SigCdGcr)
*   - Conta do Estoque (codigo + descricao - Iclis/Rclis de SigCdCli, filtrado por Grupos)
*   - Fornecedor       (codigo + descricao - Iclis/Rclis de SigCdCli, filtrado por grpadfors)
*   - Operacao         (OptionGroup: 1=Entrada, 2=Saida, 3=Ambas)
*   - Saldo Anterior   (OptionGroup: 1=Sim, 2=Nao - habilitado so quando Operacao=Ambas)
*==============================================================================

DEFINE CLASS sigremefBO AS RelatorioBase

    *-- Filtro: empresa (Get_Empresa/Get_Dempresa do legado)
    this_cEmpresa       = ""
    this_cDescEmpresa   = ""

    *-- Filtro: periodo (get_ldDtIni/get_ldDtFim do legado)
    this_dDtIni         = {}
    this_dDtFim         = {}

    *-- Filtro: grupo do estoque (get_Cd_GrEstoque/get_Ds_GrEstoque do legado)
    this_cCdGrEstoque   = ""
    this_cDsGrEstoque   = ""

    *-- Filtro: conta do estoque (Get_Cd_Estoque/Get_Ds_Estoque do legado)
    this_cCdEstoque     = ""
    this_cDsEstoque     = ""

    *-- Filtro: fornecedor (get_cd_Forn/get_ds_Forn do legado)
    this_cCdForn        = ""
    this_cDsForn        = ""

    *-- Filtro: operacao (Opcao_Operacao do legado - 1=Entrada, 2=Saida, 3=Ambas)
    this_nOperacao      = 1

    *-- Filtro: saldo anterior (Opcao_Saldo do legado - 1=Sim, 2=Nao)
    this_nSaldo         = 2

    *-- Nome do cursor de saida populado por PrepararDados()
    *-- Deve bater com o cursor que o FRX legado (SigReMef.frx) espera -
    *-- no legado, o Select Tempo / Go Top imediatamente antes do Report Form.
    this_cCursorDados   = "Tempo"

    *-- Nome-base do FRX legado (gc_4c_CaminhoReports + this_cArquivoRelatorio)
    this_cArquivoRelatorio = "SigReMef"
    this_cTituloRelatorio  = ""

    *-- Grupo padrao de fornecedores (SigCdPam.grpadfors) - usado pelo Form no
    *-- lookup/validacao do campo Fornecedor (Get_cd_Forn/get_ds_Forn do legado
    *-- usam "Grupo = CrSigCdPam.grpadfors").
    this_cGrupoPadraoFornecedor = ""

    *--------------------------------------------------------------------------
    * Init - Configura BO do relatorio de movimentacao de estoque por fornecedor
    * Carrega os padroes de Grupo/Conta do Estoque e o Grupo padrao de
    * Fornecedores a partir de SigCdPam (equivalente ao PROCEDURE Init do SCX
    * legado, que fazia o mesmo SqlExecute e preenchia os TextBox direto).
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_nResult, loc_oErro

        loc_lSucesso = .F.

        THIS.this_cTabela          = "SigMvHst"
        THIS.this_cCampoChave      = ""
        THIS.this_cTituloRelatorio = "Movimenta" + CHR(231) + CHR(227) + "o de Estoque"

        TRY
            IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                loc_lSucesso = .T.
            ELSE
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT grupoests, contaests, grpadfors FROM SigCdPam", ;
                    "cursor_4c_SigremefPam")

                IF loc_nResult < 1
                    THIS.this_cMensagemErro = "Favor reinicializar o processo."
                ELSE
                    SELECT cursor_4c_SigremefPam
                    GO TOP
                    IF !EOF()
                        THIS.this_cCdGrEstoque           = ALLTRIM(NVL(grupoests, ""))
                        THIS.this_cCdEstoque             = ALLTRIM(NVL(contaests, ""))
                        THIS.this_cGrupoPadraoFornecedor = ALLTRIM(NVL(grpadfors, ""))
                    ENDIF
                    USE IN cursor_4c_SigremefPam

                    *-- Descricao do grupo de estoque padrao (SigCdGcr.descrs)
                    IF !EMPTY(THIS.this_cCdGrEstoque)
                        loc_nResult = SQLEXEC(gnConnHandle, ;
                            "SELECT descrs FROM SigCdGcr WHERE codigos = " + EscaparSQL(THIS.this_cCdGrEstoque), ;
                            "cursor_4c_SigremefGcr")
                        IF loc_nResult > 0
                            SELECT cursor_4c_SigremefGcr
                            GO TOP
                            IF !EOF()
                                THIS.this_cDsGrEstoque = ALLTRIM(NVL(descrs, ""))
                            ENDIF
                            USE IN cursor_4c_SigremefGcr
                        ENDIF
                    ENDIF

                    *-- Descricao da conta do estoque padrao (SigCdCli.rclis),
                    *-- filtrada pelo grupo padrao - equivalente ao TmpCli do legado
                    IF !EMPTY(THIS.this_cCdGrEstoque) AND !EMPTY(THIS.this_cCdEstoque)
                        loc_nResult = SQLEXEC(gnConnHandle, ;
                            "SELECT rclis FROM SigCdCli WHERE grupos = " + EscaparSQL(THIS.this_cCdGrEstoque) + ;
                            " AND iclis = " + EscaparSQL(THIS.this_cCdEstoque), ;
                            "cursor_4c_SigremefCli")
                        IF loc_nResult > 0
                            SELECT cursor_4c_SigremefCli
                            GO TOP
                            IF !EOF()
                                THIS.this_cDsEstoque = ALLTRIM(NVL(rclis, ""))
                            ENDIF
                            USE IN cursor_4c_SigremefCli
                        ENDIF
                    ENDIF

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigremefBO.Init")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        *-- Cursores de trabalho usados por PrepararDados() - criados uma unica
        *-- vez (equivalente aos Create Cursor do Init legado). PrepararDados os
        *-- ZAPa a cada execucao, porque Visualizar/Imprimir/GerarExcel podem
        *-- rodar mais de uma vez no mesmo BO (regra #52 - TABLEREVERT/USE IN
        *-- so em cursor com buffering; aqui so ZAP, sem TABLEREVERT).
        IF !USED("CsTotUnis")
            CREATE CURSOR CsTotUnis (cunis C(3), TEQtds N(12,3), TSQtds N(12,3), SaldAnt N(12,3), SaldFin N(12,3))
            INDEX ON cunis TAG cunis
        ENDIF
        IF !USED("csResumo")
            CREATE CURSOR csResumo (Titulo1 M(4), Titulo2 M(4), Titulo3 M(4), Titulo4 M(4), Titulo5 M(4), ;
                                     Campo1 M(4), Campo2 M(4), Campo3 M(4), Campo4 M(4), Campo5 M(4))
        ENDIF
        IF !USED("Tempo")
            CREATE CURSOR Tempo (datas D, dopes C(20), qtds N(10,3), saldos N(10,3), opers C(1), ;
                                  emps C(3), numes N(6), ifors C(10), cunis C(3))
            INDEX ON cunis TAG grunids
            INDEX ON ifors + cunis TAG congrunids
            INDEX ON datas TAG datas
        ENDIF

        IF !loc_lSucesso
            RETURN .F.
        ENDIF

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta os cursores Tempo/csResumo/csCabecalho consultados
    * pelo FRX legado (SigReMef.frx), a partir dos filtros do form.
    * Equivalente ao PROCEDURE processamento do SCX legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cEmpresa, loc_dDtIni, loc_dDtFim, loc_nSaldo, loc_nOperacao
        LOCAL loc_cForn, loc_cDForn, loc_cGrupo, loc_cConta
        LOCAL loc_dDtIniEf, loc_dDtFimEf, loc_dDtAntEf, loc_dDtIniT, loc_dDtFimT, loc_dDtAntT
        LOCAL loc_cSQL, loc_cWhere, loc_nResult
        LOCAL loc_cNomeEmpresa, loc_cTitulo, loc_cPeriodo, loc_cFornecedor
        LOCAL loc_cGruIni, loc_cCntIni, loc_cWherePro, loc_cCodPro, loc_cChaveGruConta
        LOCAL loc_nArray, loc_lCabec, loc_nVez, loc_nSaldoAnt

        loc_lSucesso = .F.

        TRY
            loc_cEmpresa  = ALLTRIM(THIS.this_cEmpresa)
            loc_dDtIni    = THIS.this_dDtIni
            loc_dDtFim    = THIS.this_dDtFim
            loc_nSaldo    = THIS.this_nSaldo
            loc_nOperacao = THIS.this_nOperacao
            loc_cForn     = ALLTRIM(THIS.this_cCdForn)
            loc_cDForn    = ALLTRIM(THIS.this_cDsForn)
            loc_cGrupo    = ALLTRIM(THIS.this_cCdGrEstoque)
            loc_cConta    = ALLTRIM(THIS.this_cCdEstoque)

            *-- Limpa cursores de execucoes anteriores (equivalente aos Zap In do legado)
            SELECT CsTotUnis
            ZAP
            SELECT csResumo
            ZAP
            SELECT Tempo
            ZAP
            IF USED("csCabecalho")
                USE IN csCabecalho
            ENDIF
            IF USED("cursor_4c_SigremefEmp")
                USE IN cursor_4c_SigremefEmp
            ENDIF
            IF USED("CrSigCdPro")
                USE IN CrSigCdPro
            ENDIF
            IF USED("CrSigMvHst")
                USE IN CrSigMvHst
            ENDIF
            IF USED("TmpHisP")
                USE IN TmpHisP
            ENDIF
            IF USED("TmpHisM")
                USE IN TmpHisM
            ENDIF

            *-- Limites do periodo em datetime 00:00:00/23:59:59 - equivalente
            *-- aos {^...000000}/{^...235959} do legado (com o mesmo guard de
            *-- data minima 01/01/1900)
            loc_dDtIniEf = MAX(loc_dDtIni, CTOD("01/01/1900"))
            loc_dDtFimEf = MAX(loc_dDtFim, CTOD("01/01/1900"))
            loc_dDtAntEf = MAX(loc_dDtIni - 1, CTOD("01/01/1900"))

            loc_dDtIniT = DATETIME(YEAR(loc_dDtIniEf), MONTH(loc_dDtIniEf), DAY(loc_dDtIniEf), 0, 0, 0)
            loc_dDtFimT = DATETIME(YEAR(loc_dDtFimEf), MONTH(loc_dDtFimEf), DAY(loc_dDtFimEf), 23, 59, 59)
            loc_dDtAntT = DATETIME(YEAR(loc_dDtAntEf), MONTH(loc_dDtAntEf), DAY(loc_dDtAntEf), 23, 59, 59)

            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(loc_cEmpresa), ;
                "cursor_4c_SigremefEmp")

            IF loc_nResult < 1
                THIS.this_cMensagemErro = "Falha ao buscar dados da empresa."
            ELSE
                SELECT cursor_4c_SigremefEmp
                GO TOP

                loc_cNomeEmpresa = IIF(!EMPTY(NVL(razas, "")), ALLTRIM(razas), "")
                loc_cTitulo      = THIS.this_cTituloRelatorio
                loc_cPeriodo     = "Per" + CHR(237) + "odo: " + DTOC(loc_dDtIniEf) + " " + CHR(224) + " " + DTOC(loc_dDtFimEf)
                loc_cFornecedor  = "Fornecedor : " + IIF(!EMPTY(loc_cForn), loc_cForn + " - " + loc_cDForn, "Todos")

                USE IN cursor_4c_SigremefEmp

                loc_lSucesso = .T.

                *-- Saldo Anterior - equivalente ao bloco "If lnSaldo = 1" do legado
                IF loc_nSaldo = 1

                    loc_cGruIni = IIF(!EMPTY(loc_cGrupo), loc_cGrupo, "")
                    loc_cCntIni = IIF(!EMPTY(loc_cConta), loc_cConta, "")

                    *-- empgruests = emps(3) + grupoests(10) + contaests(10) -
                    *-- chave POSICIONAL (regra #42): PADR explicito em cada
                    *-- parte, nunca ALLTRIM, senao a consulta nunca casa e
                    *-- devolve zero linhas em silencio.
                    loc_cChaveGruConta = PADR(loc_cEmpresa, 3) + PADR(loc_cGruIni, 10) + PADR(loc_cCntIni, 10)

                    loc_cWherePro = "cpros Between " + EscaparSQL(SPACE(14)) + " And " + EscaparSQL(REPLICATE(CHR(254), 14))
                    IF !EMPTY(loc_cForn)
                        loc_cWherePro = loc_cWherePro + " And ifors = " + EscaparSQL(loc_cForn)
                    ENDIF

                    loc_nResult = SQLEXEC(gnConnHandle, ;
                        "SELECT cpros, dpros, ifors, cunis FROM SigCdPro WHERE " + loc_cWherePro + " ORDER BY cpros", ;
                        "CrSigCdPro")

                    IF loc_nResult < 1
                        THIS.this_cMensagemErro = "Falha ao buscar produtos para o c" + CHR(225) + "lculo do saldo anterior."
                        loc_lSucesso = .F.
                    ELSE
                        SELECT CrSigCdPro
                        GO TOP
                        SCAN
                            loc_cCodPro = CrSigCdPro.cpros

                            IF USED("CrSigMvHst")
                                USE IN CrSigMvHst
                            ENDIF

                            loc_nResult = SQLEXEC(gnConnHandle, ;
                                "SELECT TOP 1 sqtds FROM SigMvHst WHERE empgruests = " + EscaparSQL(loc_cChaveGruConta) + ;
                                " AND cpros = " + EscaparSQL(loc_cCodPro) + " AND sqtds <> 0 AND datas <= " + FormatarDataSQL(loc_dDtAntT) + ;
                                " ORDER BY cidchaves DESC", ;
                                "CrSigMvHst")

                            IF loc_nResult < 0
                                THIS.this_cMensagemErro = "Falha ao buscar saldo anterior do produto " + ALLTRIM(loc_cCodPro) + "."
                                loc_lSucesso = .F.
                                EXIT
                            ENDIF

                            SELECT CrSigMvHst
                            GO TOP

                            IF !EOF()
                                SELECT Tempo
                                IF EMPTY(loc_cForn)
                                    SET ORDER TO grunids
                                    =SEEK(CrSigCdPro.cunis, "Tempo", "grunids")
                                ELSE
                                    SET ORDER TO congrunids
                                    =SEEK(loc_cForn + CrSigCdPro.cunis, "Tempo", "congrunids")
                                ENDIF
                                IF EOF()
                                    INSERT INTO Tempo (datas, dopes, emps, cunis, ifors) VALUES ;
                                        (loc_dDtIniEf - 1, "Saldo Anterior", loc_cEmpresa, CrSigCdPro.cunis, loc_cForn)
                                ENDIF
                                REPLACE Tempo.qtds WITH Tempo.qtds + CrSigMvHst.sqtds
                            ENDIF

                            SELECT CrSigCdPro
                        ENDSCAN

                        IF USED("CrSigMvHst")
                            USE IN CrSigMvHst
                        ENDIF
                        IF USED("CrSigCdPro")
                            USE IN CrSigCdPro
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF

            IF loc_lSucesso

                *-- Movimentacao do periodo (SigMvHst JOIN SigCdPro)
                loc_cWhere = "a.emps = " + EscaparSQL(loc_cEmpresa) + ;
                    " And a.datas Between " + FormatarDataSQL(loc_dDtIniT) + " And " + FormatarDataSQL(loc_dDtFimT)
                IF !EMPTY(loc_cForn)
                    loc_cWhere = loc_cWhere + " And b.ifors = " + EscaparSQL(loc_cForn)
                ENDIF
                DO CASE
                    CASE loc_nOperacao = 1
                        loc_cWhere = loc_cWhere + " And a.opers = 'E'"
                    CASE loc_nOperacao = 2
                        loc_cWhere = loc_cWhere + " And a.opers = 'S'"
                ENDCASE

                loc_cSQL = "SELECT a.emps, a.dopes, a.numes, a.datas, a.qtds, a.opers, b.cunis, b.ifors " + ;
                    "FROM SigMvHst a INNER JOIN SigCdPro b ON a.cpros = b.cpros " + ;
                    "WHERE " + loc_cWhere

                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "TmpHisP")

                IF loc_nResult < 0
                    THIS.this_cMensagemErro = "Falha ao buscar movimenta" + CHR(231) + CHR(227) + "o de estoque."
                    loc_lSucesso = .F.
                ELSE

                    *-- Agregacao local (equivalente ao Select...Group By...Having do legado)
                    SELECT emps, dopes, numes, MAX(datas) AS datas, ;
                        SUM(qtds * IIF(opers = "S", -1, 1)) AS qtds, cunis, ifors ;
                        FROM TmpHisP ;
                        GROUP BY 1, 2, 3, 6, 7 ;
                        HAVING SUM(qtds * IIF(opers = "S", -1, 1)) <> 0 ;
                        INTO CURSOR TmpHisM READWRITE ;
                        ORDER BY 4

                    USE IN TmpHisP

                    SELECT TmpHisM
                    GO TOP
                    SCAN
                        SCATTER MEMVAR
                        SELECT Tempo
                        APPEND BLANK
                        GATHER MEMVAR
                        REPLACE Tempo.opers WITH IIF(TmpHisM.qtds < 0, "S", "E")
                        REPLACE Tempo.qtds  WITH ABS(TmpHisM.qtds)
                        IF !SEEK(TmpHisM.cunis, "CsTotUnis", "cunis")
                            INSERT INTO CsTotUnis (cunis, TEQtds, TSQtds, SaldAnt) VALUES (TmpHisM.cunis, 0, 0, 0)
                        ENDIF
                        SELECT CsTotUnis
                        REPLACE CsTotUnis.TEQtds WITH CsTotUnis.TEQtds + IIF(TmpHisM.qtds > 0, TmpHisM.qtds, 0)
                        REPLACE CsTotUnis.TSQtds WITH CsTotUnis.TSQtds + IIF(TmpHisM.qtds < 0, ABS(TmpHisM.qtds), 0)

                        SELECT TmpHisM
                    ENDSCAN

                    USE IN TmpHisM

                    IF loc_nSaldo = 1
                        SELECT Tempo
                        SCAN
                            IF !SEEK(Tempo.cunis, "CsTotUnis", "cunis")
                                IF Tempo.dopes = PADR("Saldo Anterior", 20)
                                    INSERT INTO CsTotUnis (cunis, TEQtds, TSQtds, SaldAnt, SaldFin) ;
                                        VALUES (Tempo.cunis, 0, 0, Tempo.qtds, Tempo.qtds)
                                ENDIF
                            ELSE
                                IF Tempo.dopes = PADR("Saldo Anterior", 20)
                                    REPLACE CsTotUnis.SaldAnt WITH CsTotUnis.SaldAnt + Tempo.qtds
                                    REPLACE CsTotUnis.SaldFin WITH (CsTotUnis.SaldFin + (CsTotUnis.SaldAnt + CsTotUnis.TEQtds)) - CsTotUnis.TSQtds
                                ENDIF
                            ENDIF
                            SELECT Tempo
                        ENDSCAN
                    ENDIF

                    SELECT Tempo
                    GO TOP

                    IF !EOF("Tempo")
                        loc_nVez      = 0
                        loc_nSaldoAnt = 0
                        SELECT Tempo
                        SET ORDER TO datas
                        SCAN
                            IF loc_nVez = 0
                                REPLACE Tempo.saldos WITH loc_nSaldoAnt + IIF(Tempo.opers = "S", -1, 1) * Tempo.qtds
                                loc_nVez = 1
                            ELSE
                                IF Tempo.opers = "E"
                                    REPLACE Tempo.saldos WITH loc_nSaldoAnt + Tempo.qtds
                                ELSE
                                    REPLACE Tempo.saldos WITH loc_nSaldoAnt - Tempo.qtds
                                ENDIF
                            ENDIF
                            loc_nSaldoAnt = Tempo.saldos
                        ENDSCAN

                        IF USED("csCabecalho")
                            USE IN csCabecalho
                        ENDIF
                        CREATE CURSOR csCabecalho (NomeEmpresa C(80), Titulo C(80), Periodo C(80), Fornecedor C(80))
                        INSERT INTO csCabecalho (NomeEmpresa, Titulo, Periodo, Fornecedor) VALUES ;
                            (loc_cNomeEmpresa, loc_cTitulo, loc_cPeriodo, loc_cFornecedor)

                        loc_nArray = IIF(loc_nOperacao = 3 AND loc_nSaldo = 1, 4, ;
                                         IIF(loc_nOperacao = 3, 2, 1))

                        loc_lCabec = .T.
                        SELECT CsTotUnis
                        SCAN
                            SELECT csResumo
                            DO CASE
                                CASE loc_nArray = 4
                                    IF loc_lCabec
                                        loc_lCabec = .F.
                                        INSERT INTO csResumo (Titulo1) VALUES ("Unidade")
                                        REPLACE csResumo.Titulo2 WITH "Saldo Anterior"
                                        REPLACE csResumo.Titulo3 WITH "Total Entradas"
                                        REPLACE csResumo.Titulo4 WITH " Total Sa" + CHR(237) + "das "
                                        REPLACE csResumo.Titulo5 WITH "    Saldo     "
                                    ENDIF
                                    REPLACE csResumo.Campo1 WITH csResumo.Campo1 + CsTotUnis.cunis + CHR(13) + CHR(10), ;
                                            csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.SaldAnt, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo3 WITH csResumo.Campo3 + ALLTRIM(TRANSFORM(CsTotUnis.TEQtds, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo4 WITH csResumo.Campo4 + ALLTRIM(TRANSFORM(CsTotUnis.TSQtds, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo5 WITH csResumo.Campo5 + ALLTRIM(TRANSFORM(CsTotUnis.SaldFin, "9999,999.999")) + CHR(13) + CHR(10)
                                CASE loc_nArray = 2
                                    IF loc_lCabec
                                        loc_lCabec = .F.
                                        INSERT INTO csResumo (Titulo1) VALUES ("Unidade")
                                        REPLACE csResumo.Titulo2 WITH "Total Entradas"
                                        REPLACE csResumo.Titulo3 WITH " Total Sa" + CHR(237) + "das "
                                    ENDIF
                                    REPLACE csResumo.Campo1 WITH csResumo.Campo1 + CsTotUnis.cunis + CHR(13) + CHR(10), ;
                                            csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.TEQtds, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo3 WITH csResumo.Campo3 + ALLTRIM(TRANSFORM(CsTotUnis.TSQtds, "9999,999.999")) + CHR(13) + CHR(10)
                                OTHERWISE
                                    IF loc_lCabec
                                        loc_lCabec = .F.
                                        INSERT INTO csResumo (Titulo1) VALUES ("Unidade")
                                        IF loc_nOperacao = 1
                                            REPLACE csResumo.Titulo2 WITH "Total Entradas"
                                        ELSE
                                            REPLACE csResumo.Titulo2 WITH " Total Sa" + CHR(237) + "das "
                                        ENDIF
                                    ENDIF
                                    REPLACE csResumo.Campo1 WITH csResumo.Campo1 + CsTotUnis.cunis + CHR(13) + CHR(10)
                                    IF loc_nOperacao = 1
                                        REPLACE csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.TEQtds, "9999,999.999")) + CHR(13) + CHR(10)
                                    ELSE
                                        REPLACE csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.TSQtds, "9999,999.999")) + CHR(13) + CHR(10)
                                    ENDIF
                            ENDCASE

                            SELECT CsTotUnis
                        ENDSCAN
                    ENDIF

                    SELECT Tempo
                    GO TOP

                    *-- Cursor-empty guard: sem isto, loc_lSucesso = .T. com
                    *-- Tempo vazio abriria preview em branco sem avisar o
                    *-- usuario (regra do Pattern #167).
                    IF RECCOUNT("Tempo") = 0
                        THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                        loc_lSucesso = .F.
                    ELSE
                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela
    * Equivalente ao PROCEDURE visualizacao do legado
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PREVIEW")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio com dialogo de selecao de impressora
    * Equivalente ao PROCEDURE impressao do legado
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER_PROMPT")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio para planilha (REPORT FORM ... ASCII)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = SYS(5) + CURDIR() + "SigReMef_" + ;
                               STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "ASCII", loc_cArquivo)
                IF FILE(loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a ultima mensagem de erro
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Identificador do relatorio (filtros atuais), usado
    * para fins de auditoria/depuracao.
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave
        loc_cChave = "RELMEF|" + ;
                     ALLTRIM(THIS.this_cEmpresa) + "|" + ;
                     IIF(EMPTY(THIS.this_dDtIni), "        ", DTOS(THIS.this_dDtIni)) + "|" + ;
                     IIF(EMPTY(THIS.this_dDtFim), "        ", DTOS(THIS.this_dDtFim)) + "|" + ;
                     ALLTRIM(THIS.this_cCdGrEstoque) + "|" + ;
                     ALLTRIM(THIS.this_cCdEstoque) + "|" + ;
                     ALLTRIM(THIS.this_cCdForn) + "|" + ;
                     TRANSFORM(THIS.this_nOperacao) + "|" + ;
                     TRANSFORM(THIS.this_nSaldo)
        RETURN loc_cChave
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera os cursores de trabalho do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("Tempo")
            USE IN Tempo
        ENDIF
        IF USED("csResumo")
            USE IN csResumo
        ENDIF
        IF USED("CsTotUnis")
            USE IN CsTotUnis
        ENDIF
        IF USED("csCabecalho")
            USE IN csCabecalho
        ENDIF
        IF USED("cursor_4c_SigremefPam")
            USE IN cursor_4c_SigremefPam
        ENDIF
        IF USED("cursor_4c_SigremefGcr")
            USE IN cursor_4c_SigremefGcr
        ENDIF
        IF USED("cursor_4c_SigremefCli")
            USE IN cursor_4c_SigremefCli
        ENDIF
        IF USED("cursor_4c_SigremefEmp")
            USE IN cursor_4c_SigremefEmp
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE

