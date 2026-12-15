# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06_testForm
- Tentativa: 3/10
- Mensagem: Teste de formulario falhou com exit code 1.

## CONTEXTO DO ERRO

### LOG DA ETAPA (06_testForm):
[2026-12-15 03:40:22] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-15 03:40:22] [INFO] Config FPW: (nao fornecido)
[2026-12-15 03:40:22] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-15 03:40:22] [INFO] Timeout: 300 segundos
[2026-12-15 03:40:22] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_p4buow3i.prg
[2026-12-15 03:40:22] [INFO] Conteudo do wrapper:
[2026-12-15 03:40:22] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'Formsigrem3s', 'C:\4c\tasks\task871\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'Formsigrem3s', 'C:\4c\tasks\task871\logs\06_testForm.log'
QUIT

[2026-12-15 03:40:22] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_p4buow3i.prg
[2026-12-15 03:40:22] [INFO] VFP output esperado em: C:\4c\tasks\task871\vfp_output.txt
[2026-12-15 03:40:22] [INFO] Executando Visual FoxPro 9...
[2026-12-15 03:40:22] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_p4buow3i.prg
[2026-12-15 03:40:22] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_p4buow3i.prg
[2026-12-15 03:40:22] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: Formsigrem3s
Inicio: 15/12/2026 03:40:23

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
ERRO - Falha na conexao SQL:
       Codigo: 1526
       Mensagem: Connectivity error: [Microsoft][ODBC SQL Server Driver][DBNETLIB]SQL Server inexistente ou acesso negado.

=== RESULTADO DO TESTE ===
Fim: 15/12/2026 03:41:33
Duracao: 70 segundos
Return Code: 1
Status: ERRO AO CRIAR OBJETO

===========================
[2026-12-15 03:41:33] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-15 03:41:33] [INFO] VFP9 finalizado em 71.0156885 segundos
[2026-12-15 03:41:33] [INFO] Exit Code: 
[2026-12-15 03:41:33] [INFO] 
[2026-12-15 03:41:33] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-15 03:41:33] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_p4buow3i.prg
[2026-12-15 03:41:33] [INFO] 
[2026-12-15 03:41:33] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-15 03:41:33] [INFO] * Auto-generated wrapper for parameters
[2026-12-15 03:41:33] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-15 03:41:33] [INFO] * Parameters: 'Formsigrem3s', 'C:\4c\tasks\task871\logs\06_testForm.log'
[2026-12-15 03:41:33] [INFO] 
[2026-12-15 03:41:33] [INFO] * Anti-dialog protections for unattended execution
[2026-12-15 03:41:33] [INFO] SET SAFETY OFF
[2026-12-15 03:41:33] [INFO] SET RESOURCE OFF
[2026-12-15 03:41:33] [INFO] SET TALK OFF
[2026-12-15 03:41:33] [INFO] SET NOTIFY OFF
[2026-12-15 03:41:33] [INFO] SYS(2335, 0)
[2026-12-15 03:41:33] [INFO] 
[2026-12-15 03:41:33] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'Formsigrem3s', 'C:\4c\tasks\task871\logs\06_testForm.log'
[2026-12-15 03:41:33] [INFO] QUIT
[2026-12-15 03:41:33] [INFO] 
[2026-12-15 03:41:33] [INFO] === Fim do Wrapper.prg ===
[2026-12-15 03:41:33] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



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

### FORM (C:\4c\projeto\app\forms\relatorios\Formsigrem3s.prg):
*==============================================================================
* FORMSIGREM3S.PRG
* Impressao da Ficha Modelo 3
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: sigrem3s.SCX (frmrelatorio - classe SIGREM3S)
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais do form (Width=800, Height=400)
*   * Init() / InicializarForm() / Destroy()
*   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
*   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Excel/Encerrar)
*   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
* FASE 4/8 - Form - Filtros na Page1 (equivalente da fase CRUD "Grid + Botoes")
*   * ConfigurarPaginaLista() (bloco INFERIOR dos filtros do SIGREM3S)
*       Em forms CRUD esta fase adiciona o grid e botoes na Page1 (Lista).
*       Forms REPORT NAO tem grid CRUD nem botoes Incluir/Alterar/Excluir.
*       O equivalente eh a pagina unica de filtros - mantido nome padrao
*       (ConfigurarPaginaLista) para compatibilidade com pipeline multi-fase.
*       Containers: DataInicial/DataFinal (periodo), Ficha. Campos diretos:
*       get_cd_estoque/get_ds_estoque (linha "Conta"). Botao ImpModP3
*       (Modelo P3 - form auxiliar SigReM3p, nao portado nesta fase).
*   * AlternarPagina()        (stub - form REPORT tem pagina unica)
* FASE 5/8 - Form - Campos Principais (Parte 1)
*   * ConfigurarPaginaDados() (bloco SUPERIOR dos filtros do SIGREM3S)
*       Forms REPORT nao tem Page2 de Dados (frmrelatorio eh FLAT); o nome eh
*       mantido por compatibilidade com o pipeline (validador da Fase 5 exige
*       este nome) e carrega a PRIMEIRA metade dos campos do legado:
*       Containers MatInicial/MatFinal (Produto Inicial/Final: codigo +
*       descricao) e a linha "Grupo" (get_Cd_GrEstoque/get_Ds_GrEstoque),
*       com os BINDEVENT de lookup desses seis campos.
* FASE 6/8 - Form - Campos Restantes e Lookups
*   Os 27 objetos do layout.json ja estavam criados nas Fases 4 e 5 (o SCX
*   legado nao tem mais nenhum campo alem desses) - esta fase COMPLETA os
*   lookups dos quatro pares codigo/descricao:
*     Produto Inicial / Produto Final -> SigCdPro (CPros/DPros)
*     Grupo de Estoque                -> SigCdGcr (codigos/descrs)
*     Conta de Estoque                -> SigCdCli (iclis/rclis), SEMPRE
*                                        restrita ao Grupo de Estoque
*   * ResolverPar() / AbrirPicker()   - corpo unico de validacao e de picker
*   * DescricaoBloqueada()            - reproduz o PROCEDURE When do legado:
*                                       com o CODIGO preenchido a descricao eh
*                                       apenas exibicao
*   * FiltroContaPorGrupo()           - vinculo Grupo -> Conta do legado
*                                       (fAcessoContas: a.Grupos = grupo)
*   * LimparContaForaDoGrupo()        - troca de Grupo invalida a Conta
*   * Picker PROPRIO para o lado DESCRICAO de cada par (o legado consulta pela
*     coluna de descricao e inverte a ordem das colunas do browse)
*   * this_lEmLookup                  - guarda de reentrancia (regra #37)
*
* FASE 7/8 - Form - Eventos Principais
*   Form REPORT nao tem botoes Incluir/Alterar/Visualizar/Excluir (esses sao
*   do padrao CRUD) - BtnVisualizarClick/BtnImprimirClick/BtnEncerrarClick
*   ja foram implementados na Fase 3 (sao o equivalente REPORT dos eventos
*   principais). Esta fase cobre o unico evento de botao que faltava:
*   * BtnImpModP3Click() - equivale ao ImpModP3.Click do legado (ThisForm.
*     Processamento + Do Form SigReM3p). SigReM3p (SIGREM3P.scx no acervo
*     legado) NAO foi migrado - fora do escopo de task871 (que cobre so
*     SIGREM3S) - o handler avisa o usuario em vez de tentar abrir uma
*     classe inexistente ou ficar em silencio.
*
* FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
*   Metodos de suporte, com o comportamento EQUIVALENTE de REPORT para cada
*   nome da convencao CRUD do pipeline (detalhe de cada um na secao final):
*   * LimparCampos()         - repoe os 11 filtros nos valores do SCX legado
*                              (datas {} e Ficha 0 - o legado NAO pre-preenche
*                              periodo), chamado tambem no InicializarForm
*   * HabilitarCampos()      - trava/destrava os campos de filtro
*   * CarregarLista()        - nao ha grade; reposiciona/repinta os filtros
*   * AjustarBotoesPorModo() - repoe o estado do cmg_4c_Botoes (Buttons(3)
*                              segue oculto/desabilitado como no legado)
*   * FormParaBO()           - funil unico, delega a FormParaRelatorio()
*   * BOParaForm()           - inverso: devolve os 11 filtros do BO a tela
*   * BtnBuscarClick()       - "buscar" em REPORT eh Visualizar (preview)
*   * BtnSalvarClick()       - "gravar o resultado" eh Imprimir
*   * BtnCancelarClick()     - descartar eh limpar os filtros e refocar
*   Nesta fase tambem saiu o THIS.Visible = .T. do InicializarForm (exibia o
*   form ainda dentro do CREATEOBJECT e tornava WindowType read-only).
*==============================================================================

DEFINE CLASS Formsigrem3s AS FormBase

    *-- Dimensoes e aparencia (Width=800 exato do original, Height=400 exato do original)
    Height      = 400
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

    *-- Guarda de reentrancia dos lookups (regra #37): FormBuscaAuxiliar eh
    *-- MODAL, tira o foco do campo e pode redisparar o evento que o abriu -
    *-- sem esta flag dois pickers sobem empilhados.
    this_lEmLookup     = .F.

    *--------------------------------------------------------------------------
    * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura base do formulario de relatorio
    *   1. Define Caption / Picture (fundo)
    *   2. Cria sigrem3sBO
    *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso   = .F.
        loc_lContinuar = .T.
        TRY
            THIS.Caption = "Impress" + CHR(227) + "o da Ficha Modelo 3"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("sigrem3sBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar sigrem3sBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            IF loc_lContinuar
                *-- Cabecalho escuro com titulo (equivalente a cntSombra)
                THIS.ConfigurarCabecalho()

                *-- Botoes do relatorio (Visualizar / Imprimir / Excel / Encerrar)
                THIS.ConfigurarBotoes()

                *-- PageFrame com pagina de filtros
                THIS.ConfigurarPageFrame()

                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                *-- Filtros nos valores declarados no SCX e botoes no estado
                *-- do legado (funis unicos da Fase 8 - ver secao final)
                THIS.LimparCampos()
                THIS.AjustarBotoesPorModo()

                *-- NAO atribuir THIS.Visible aqui: InicializarForm roda DENTRO
                *-- do Init(), ou seja ainda dentro do CREATEOBJECT, antes de
                *-- qualquer Show(). Exibir o form nesse ponto torna WindowType
                *-- READ-ONLY e o harness de teste (TestFormWrapper), que faz
                *-- oForm.WindowType = 0 antes do Show() para nao bloquear em
                *-- modal, falha com "Property WINDOWTYPE is read-only".
                *-- Quem exibe a tela eh o Show() do menu.prg. Os containers e
                *-- o PageFrame internos continuam com .Visible = .T. explicito
                *-- (AddObject cria todo controle com Visible = .F.).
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
    *   Equivalente ao cntSombra do frmrelatorio legado (SIGREM3S nao
    *   sobrescreve Top/Left/Width/Height de cntSombra - usa os defaults da
    *   classe, identicos ao canonico). Largura = Width do form.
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
                .Caption   = "Impress" + CHR(227) + "o da Ficha Modelo 3"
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
                .Caption   = "Impress" + CHR(227) + "o da Ficha Modelo 3"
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
    *   Original: btnReport.Top=0, Left=529, Width=273, Height=80, ButtonCount=4
    *   Botoes: Visualiza(Left=5), Imprime(Left=71), DocExcel(Left=137,
    *   Enabled=.F./Visible=.F. - legado mantem desabilitado/oculto, lacexcel=.F.),
    *   SAIR(Left=203). Eventos Click vinculados em fase posterior (BINDEVENT).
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

            *-- Excel/DocExcel - legado mantem Enabled=.F./Visible=.F. (lacexcel=.F.)
            *   Metodo GerarExcel existe no BO por completude mas nao e exposto.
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
                .Enabled         = .F.
                .Visible         = .F.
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

        *-- BINDEVENTs: Buttons(3) permanece Enabled=.F./Visible=.F. (lacexcel=.F.
        *-- no legado) - sem BINDEVENT, nao e alcancavel pela UI.
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
    *   Form REPORT FLAT: controles de filtro sao adicionados em Page1
    *   na fase seguinte (4). Posicionado logo abaixo do cabecalho.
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

        *-- Adicionar controles de filtro na Page1.
        *-- Ordem de chamada = ordem visual do legado (topo primeiro):
        *--   ConfigurarPaginaDados -> Produto Inicial/Final + Grupo de Estoque
        *--   ConfigurarPaginaLista -> Conta de Estoque + Datas + Ficha + P3
        THIS.ConfigurarPaginaDados()
        THIS.ConfigurarPaginaLista()

        loc_oPgf.Visible    = .T.
        loc_oPgf.ActivePage = 1
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - Segundo bloco de filtros do relatorio
    *   FORM REPORT: a "Page1" eh a unica pagina e contem todos os filtros.
    *   Nome do metodo mantem padrao "ConfigurarPaginaLista" para compatibilidade
    *   com o pipeline multi-fase (validador da Fase 4 exige este nome). Em forms
    *   CRUD esta seria a pagina de Lista; aqui eh a pagina de Filtros do REPORT.
    *
    *   Carrega o bloco INFERIOR do form legado (o bloco superior - Produto
    *   Inicial/Final e Grupo de Estoque - fica em ConfigurarPaginaDados):
    *     - Container DataInicial / DataFinal (periodo)
    *     - Container Ficha                   (Ficha Inicial)
    *     - Linha "Conta"                     (Conta de Estoque: codigo + desc.)
    *     - Botao ImpModP3                    (Modelo P3)
    *
    *   Migrado do layout flat do SIGREM3S (form de 800x400).
    *   Posicoes top = original - 85 (PageFrame.Top=85). Controles DENTRO de
    *   containers (DataInicial/DataFinal/Ficha) mantem o Top/Left relativo ao
    *   proprio container (sem o offset).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *--------------------------------------------------------------------
        *-- Container DataInicial - Data Inicial do periodo
        *   Original: DataInicial.Top=295 Left=168 Width=94 Height=43
        *--------------------------------------------------------------------
        loc_oPagina.AddObject("cnt_4c_DataInicial", "Container")
        WITH loc_oPagina.cnt_4c_DataInicial
            .Top           = 210
            .Left          = 168
            .Width         = 94
            .Height        = 43
            .BackStyle     = 0
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.

            .AddObject("lbl_4c_Say_envelope", "Label")
            WITH .lbl_4c_Say_envelope
                .Top       = 2
                .Left      = 6
                .Width     = 62
                .Caption   = "Data Inicial :"
                .FontName  = "Tahoma"
                .FontSize  = 8
                .Alignment = 0
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            .AddObject("txt_4c_Data", "TextBox")
            WITH .txt_4c_Data
                .Top           = 16
                .Left          = 6
                .Width         = 81
                .Height        = 23
                .Value         = {}
                .Alignment     = 3
                .Format        = "K"
                .FontName      = "Tahoma"
                .FontSize      = 8
                .ForeColor     = RGB(0, 0, 0)
                .BackColor     = RGB(255, 255, 255)
                .SpecialEffect = 1
                .Visible       = .T.
            ENDWITH
        ENDWITH

        *--------------------------------------------------------------------
        *-- Container DataFinal - Data Final do periodo
        *   Original: DataFinal.Top=295 Left=281 Width=94 Height=43
        *--------------------------------------------------------------------
        loc_oPagina.AddObject("cnt_4c_DataFinal", "Container")
        WITH loc_oPagina.cnt_4c_DataFinal
            .Top           = 210
            .Left          = 281
            .Width         = 94
            .Height        = 43
            .BackStyle     = 0
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.

            .AddObject("lbl_4c_Say_envelope", "Label")
            WITH .lbl_4c_Say_envelope
                .Top       = 2
                .Left      = 6
                .Width     = 57
                .Caption   = "Data Final :"
                .FontName  = "Tahoma"
                .FontSize  = 8
                .Alignment = 0
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            .AddObject("txt_4c_Data", "TextBox")
            WITH .txt_4c_Data
                .Top           = 16
                .Left          = 6
                .Width         = 81
                .Height        = 23
                .Value         = {}
                .Alignment     = 3
                .Format        = "K"
                .FontName      = "Tahoma"
                .FontSize      = 8
                .ForeColor     = RGB(0, 0, 0)
                .BackColor     = RGB(255, 255, 255)
                .SpecialEffect = 1
                .Visible       = .T.
            ENDWITH
        ENDWITH

        *--------------------------------------------------------------------
        *-- Container Ficha - Ficha Inicial (numerico, 6 digitos)
        *   Original: Ficha.Top=295 Left=394 Width=93 Height=43
        *   Get_Ficha.InputMask = "999999" (numerico, 6 digitos)
        *--------------------------------------------------------------------
        loc_oPagina.AddObject("cnt_4c_Ficha", "Container")
        WITH loc_oPagina.cnt_4c_Ficha
            .Top           = 210
            .Left          = 394
            .Width         = 93
            .Height        = 43
            .BackStyle     = 0
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.

            .AddObject("lbl_4c_Say_envelope", "Label")
            WITH .lbl_4c_Say_envelope
                .Top       = 2
                .Left      = 8
                .Width     = 64
                .Caption   = "Ficha Inicial :"
                .FontName  = "Tahoma"
                .FontSize  = 8
                .Alignment = 0
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            .AddObject("txt_4c_Ficha", "TextBox")
            WITH .txt_4c_Ficha
                .Top           = 16
                .Left          = 6
                .Width         = 55
                .Height        = 23
                .Value         = 0
                .Alignment     = 3
                .Format        = "K"
                .InputMask     = "999999"
                .FontName      = "Tahoma"
                .FontSize      = 8
                .ForeColor     = RGB(0, 0, 0)
                .BackColor     = RGB(255, 255, 255)
                .SpecialEffect = 1
                .Visible       = .T.
            ENDWITH
        ENDWITH

        *--------------------------------------------------------------------
        *-- Linha "Conta" - label + Conta de Estoque (codigo + descricao)
        *   Original: Say1.Top=254 Left=174 Width=38 Caption="Conta :"
        *   get_cd_estoque.Top=269 Left=173 Width=80  MaxLength=10
        *   get_ds_estoque.Top=269 Left=255 Width=313 MaxLength=40
        *--------------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPagina.lbl_4c_Label1
            .Top       = 169
            .Left      = 174
            .Width     = 38
            .Caption   = "Conta :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__cd_estoque", "TextBox")
        WITH loc_oPagina.txt_4c__cd_estoque
            .Top           = 184
            .Left          = 173
            .Width         = 80
            .Height        = 25
            .Value         = ""
            .Alignment     = 0
            .FontName      = "Tahoma"
            .FontSize      = 9
            .FontBold      = .F.
            .FontItalic    = .F.
            .FontUnderline = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Format        = "K"
            .InputMask     = ""
            .MaxLength     = 10
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__ds_estoque", "TextBox")
        WITH loc_oPagina.txt_4c__ds_estoque
            .Top           = 184
            .Left          = 255
            .Width         = 313
            .Height        = 25
            .Value         = ""
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .BackStyle     = 1
            .Format        = "K"
            .MaxLength     = 40
            .Visible       = .T.
        ENDWITH

        *--------------------------------------------------------------------
        *-- ImpModP3 - Botao auxiliar "Modelo P3" (Do Form SigReM3p)
        *   Original: Top=96 Left=696 Width=75 Height=75, icone sem caption.
        *   Legado: ThisForm.Processamento + Do Form SigReM3p With
        *   ThisForm.DataSessionId, DataInicial, DataFinal, poDataMgr.
        *   SigReM3p (SIGREM3P.scx no acervo legado) NAO foi migrado nesta
        *   task (fora do escopo de task871, que cobre apenas SIGREM3S) -
        *   BtnImpModP3Click avisa o usuario em vez de ficar mudo ou tentar
        *   chamar uma classe inexistente.
        *--------------------------------------------------------------------
        loc_oPagina.AddObject("cmd_4c_ImpModP3", "CommandButton")
        WITH loc_oPagina.cmd_4c_ImpModP3
            .Top             = 11
            .Left            = 696
            .Width           = 75
            .Height          = 75
            .Caption         = ""
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Picture         = gc_4c_CaminhoIcones + "geral_impressora_60.jpg"
            .ToolTipText     = "Modelo P3"
            .Themes          = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_ImpModP3, "Click", THIS, "BtnImpModP3Click")

        *-- BINDEVENTs dos filtros criados NESTE metodo (Conta de Estoque).
        *-- F4(115) abre o picker, Enter(13)/Tab(9) valida o codigo/descricao
        *-- digitado contra o banco (equivalente ao Valid do legado - regra #47
        *-- CLAUDE.md: o handler testa par_nKeyCode antes de abrir o picker).
        BINDEVENT(loc_oPagina.txt_4c__cd_estoque, "KeyPress", THIS, "TeclaCdEstoque")
        BINDEVENT(loc_oPagina.txt_4c__cd_estoque, "DblClick", THIS, "AbrirBuscaEstoque")
        BINDEVENT(loc_oPagina.txt_4c__ds_estoque, "KeyPress", THIS, "TeclaDsEstoque")
        BINDEVENT(loc_oPagina.txt_4c__ds_estoque, "DblClick", THIS, "AbrirBuscaEstoqueDesc")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - Primeiro bloco de filtros do relatorio
    *   FORM REPORT: nao existe "Page2 de Dados" no legado (frmrelatorio eh
    *   FLAT, pagina unica). O nome ConfigurarPaginaDados eh mantido por
    *   compatibilidade com o pipeline multi-fase (o validador da Fase 5 exige
    *   este nome) e aqui ele carrega o PRIMEIRO bloco de campos do SIGREM3S,
    *   na ordem visual de cima para baixo do form legado:
    *     - Container MatInicial  (Produto Inicial: codigo + descricao)
    *     - Container MatFinal    (Produto Final:   codigo + descricao)
    *     - Linha "Grupo"         (Grupo de Estoque: codigo + descricao)
    *   O bloco restante (Conta de Estoque, Data Inicial/Final, Ficha e o botao
    *   Modelo P3) fica em ConfigurarPaginaLista. Chamado ANTES dela em
    *   ConfigurarPageFrame para que a ordem de AddObject siga a ordem visual
    *   do legado (controles do topo criados primeiro).
    *
    *   Posicoes top = original - 85 (PageFrame.Top=85). Controles DENTRO de
    *   containers (MatInicial/MatFinal) mantem o Top/Left relativo ao proprio
    *   container (sem o offset).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *--------------------------------------------------------------------
        *-- Container MatInicial - Produto Inicial (codigo + descricao)
        *   Original: MatInicial.Top=132 Left=168 Width=477 Height=44
        *--------------------------------------------------------------------
        loc_oPagina.AddObject("cnt_4c_MatInicial", "Container")
        WITH loc_oPagina.cnt_4c_MatInicial
            .Top           = 47
            .Left          = 168
            .Width         = 477
            .Height        = 44
            .BackStyle     = 0
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.

            .AddObject("lbl_4c__Produto", "Label")
            WITH .lbl_4c__Produto
                .Top       = 2
                .Left      = 6
                .Width     = 80
                .Caption   = "Produto Inicial : "
                .FontName  = "Tahoma"
                .FontSize  = 8
                .Alignment = 0
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            .AddObject("txt_4c_Produto", "TextBox")
            WITH .txt_4c_Produto
                .Top           = 16
                .Left          = 4
                .Width         = 108
                .Height        = 23
                .Value         = ""
                .FontName      = "Tahoma"
                .FontSize      = 8
                .ForeColor     = RGB(0, 0, 0)
                .BackColor     = RGB(255, 255, 255)
                .SpecialEffect = 1
                .Visible       = .T.
            ENDWITH

            .AddObject("txt_4c_Dproduto", "TextBox")
            WITH .txt_4c_Dproduto
                .Top           = 16
                .Left          = 114
                .Width         = 362
                .Height        = 23
                .Value         = ""
                .FontName      = "Tahoma"
                .FontSize      = 8
                .ForeColor     = RGB(0, 0, 0)
                .BackColor     = RGB(255, 255, 255)
                .SpecialEffect = 1
                .Visible       = .T.
            ENDWITH
        ENDWITH

        *--------------------------------------------------------------------
        *-- Container MatFinal - Produto Final (codigo + descricao)
        *   Original: MatFinal.Top=172 Left=168 Width=477 Height=44
        *--------------------------------------------------------------------
        loc_oPagina.AddObject("cnt_4c_MatFinal", "Container")
        WITH loc_oPagina.cnt_4c_MatFinal
            .Top           = 87
            .Left          = 168
            .Width         = 477
            .Height        = 44
            .BackStyle     = 0
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.

            .AddObject("lbl_4c__Produto", "Label")
            WITH .lbl_4c__Produto
                .Top       = 2
                .Left      = 6
                .Width     = 75
                .Caption   = "Produto Final : "
                .FontName  = "Tahoma"
                .FontSize  = 8
                .Alignment = 0
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            .AddObject("txt_4c_Produto", "TextBox")
            WITH .txt_4c_Produto
                .Top           = 16
                .Left          = 4
                .Width         = 108
                .Height        = 23
                .Value         = ""
                .FontName      = "Tahoma"
                .FontSize      = 8
                .ForeColor     = RGB(0, 0, 0)
                .BackColor     = RGB(255, 255, 255)
                .SpecialEffect = 1
                .Visible       = .T.
            ENDWITH

            .AddObject("txt_4c_Dproduto", "TextBox")
            WITH .txt_4c_Dproduto
                .Top           = 16
                .Left          = 114
                .Width         = 362
                .Height        = 23
                .Value         = ""
                .FontName      = "Tahoma"
                .FontSize      = 8
                .ForeColor     = RGB(0, 0, 0)
                .BackColor     = RGB(255, 255, 255)
                .SpecialEffect = 1
                .Visible       = .T.
            ENDWITH
        ENDWITH

        *--------------------------------------------------------------------
        *-- Linha "Grupo" - label + Grupo de Estoque (codigo + descricao)
        *   Original: Say_Produto.Top=214 Left=176 Width=41 Caption="Grupo : "
        *   get_Cd_GrEstoque.Top=229 Left=173 Width=80  MaxLength=10
        *   get_Ds_GrEstoque.Top=229 Left=255 Width=150 MaxLength=20
        *--------------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c__Produto", "Label")
        WITH loc_oPagina.lbl_4c__Produto
            .Top       = 129
            .Left      = 176
            .Width     = 41
            .Caption   = "Grupo : "
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__Cd_GrEstoque", "TextBox")
        WITH loc_oPagina.txt_4c__Cd_GrEstoque
            .Top           = 144
            .Left          = 173
            .Width         = 80
            .Height        = 25
            .Value         = ""
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .BackStyle     = 1
            .Format        = "K"
            .MaxLength     = 10
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__Ds_GrEstoque", "TextBox")
        WITH loc_oPagina.txt_4c__Ds_GrEstoque
            .Top           = 144
            .Left          = 255
            .Width         = 150
            .Height        = 25
            .Value         = ""
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .BackStyle     = 1
            .Format        = "K"
            .MaxLength     = 20
            .Visible       = .T.
        ENDWITH

        *-- BINDEVENTs dos filtros criados NESTE metodo (Produto Inicial,
        *-- Produto Final e Grupo de Estoque). F4(115) abre o picker,
        *-- Enter(13)/Tab(9) valida o codigo/descricao digitado contra o banco
        *-- (equivalente ao Valid do legado - regra #47 CLAUDE.md: o handler
        *-- testa par_nKeyCode antes de abrir o picker).
        BINDEVENT(loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto,  "KeyPress", THIS, "TeclaProdInicialCod")
        BINDEVENT(loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto,  "DblClick", THIS, "AbrirBuscaProdInicial")
        BINDEVENT(loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto, "KeyPress", THIS, "TeclaProdInicialDesc")
        BINDEVENT(loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto, "DblClick", THIS, "AbrirBuscaProdInicialDesc")

        BINDEVENT(loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto,    "KeyPress", THIS, "TeclaProdFinalCod")
        BINDEVENT(loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto,    "DblClick", THIS, "AbrirBuscaProdFinal")
        BINDEVENT(loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto,   "KeyPress", THIS, "TeclaProdFinalDesc")
        BINDEVENT(loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto,   "DblClick", THIS, "AbrirBuscaProdFinalDesc")

        BINDEVENT(loc_oPagina.txt_4c__Cd_GrEstoque, "KeyPress", THIS, "TeclaCdGrEstoque")
        BINDEVENT(loc_oPagina.txt_4c__Cd_GrEstoque, "DblClick", THIS, "AbrirBuscaGrEstoque")
        BINDEVENT(loc_oPagina.txt_4c__Ds_GrEstoque, "KeyPress", THIS, "TeclaDsGrEstoque")
        BINDEVENT(loc_oPagina.txt_4c__Ds_GrEstoque, "DblClick", THIS, "AbrirBuscaGrEstoqueDesc")
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Navegacao de paginas (form REPORT tem pagina unica)
    *   Mantido para compatibilidade com pipeline multi-fase.
    *   Para forms REPORT o PageFrame permanece sempre em ActivePage=1.
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            THIS.pgf_4c_Paginas.Visible    = .T.
            THIS.pgf_4c_Paginas.ActivePage = 1
        ENDIF
    ENDPROC

    *==========================================================================
    *  TRANSFERENCIA DE DADOS - Form -> BO
    *==========================================================================

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Transfere os filtros do form para o BO de relatorio
    *   Equivale a leitura inicial do PROCEDURE processamento do legado
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oPagina, loc_oErro
        TRY
            loc_oPagina = THIS.pgf_4c_Paginas.Page1
            WITH THIS.this_oRelatorio
                .this_cProdutoInicial   = ALLTRIM(loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Value)
                .this_cDsProdutoInicial = ALLTRIM(loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto.Value)
                .this_cProdutoFinal     = ALLTRIM(loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto.Value)
                .this_cDsProdutoFinal   = ALLTRIM(loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto.Value)
                .this_dDataInicial      = loc_oPagina.cnt_4c_DataInicial.txt_4c_Data.Value
                .this_dDataFinal        = loc_oPagina.cnt_4c_DataFinal.txt_4c_Data.Value
                .this_cCdGrEstoque      = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
                .this_cDsGrEstoque      = ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value)
                .this_cCdEstoque        = ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value)
                .this_cDsEstoque        = ALLTRIM(loc_oPagina.txt_4c__ds_estoque.Value)
                .this_nFicha            = loc_oPagina.cnt_4c_Ficha.txt_4c_Ficha.Value
            ENDWITH
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
    ENDPROC

    *==========================================================================
    *  ACOES DOS BOTOES DO RELATORIO
    *==========================================================================

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Abre preview do relatorio na tela
    *   Equivale ao btnReport.Visualiza.Click do legado (PROCEDURE visualizacao)
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_oErro
        TRY
            THIS.FormParaRelatorio()
            IF !THIS.this_oRelatorio.Visualizar() AND !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Relat" + CHR(243) + "rio")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Envia relatorio para impressora
    *   Equivale ao btnReport.Imprime.Click do legado (PROCEDURE impressao)
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        LOCAL loc_oErro
        TRY
            THIS.FormParaRelatorio()
            IF !THIS.this_oRelatorio.Imprimir() AND !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
                MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Relat" + CHR(243) + "rio")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Fecha o formulario de relatorio
    *   Equivale ao btnReport.SAIR (Cancel=.T. no framework, ESC tambem fecha)
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImpModP3Click - Equivale ao ImpModP3.Click do legado
    *   Legado: ThisForm.Processamento + Do Form SigReM3p With
    *   ThisForm.DataSessionId, DataInicial, DataFinal, poDataMgr (abre o
    *   relatorio "Modelo P3" - Livro de Registro de Controle da Producao e
    *   do Estoque, RCPE). SigReM3p nao foi migrado (fora do escopo desta
    *   task) - avisar o usuario em vez de tentar DO FORM numa classe
    *   inexistente ou ficar em silencio.
    *--------------------------------------------------------------------------
    PROCEDURE BtnImpModP3Click()
        MsgAviso("A impress" + CHR(227) + "o do Modelo P3 (Livro de Registro de " + ;
            "Controle da Produ" + CHR(231) + CHR(227) + "o e do Estoque - RCPE) depende do " + ;
            "formul" + CHR(225) + "rio SigReM3p, que ainda n" + CHR(227) + "o foi migrado " + ;
            "para o novo sistema." + CHR(13) + CHR(13) + ;
            "Esta funcionalidade ser" + CHR(225) + " disponibilizada em uma pr" + CHR(243) + ;
            "xima tarefa de migra" + CHR(231) + CHR(227) + "o.", "Modelo P3")
    ENDPROC

    *==========================================================================
    *  LOOKUPS - INFRAESTRUTURA COMUM
    *
    *  O legado resolve cada par codigo/descricao de duas formas:
    *    - campo de CODIGO    -> Valid consulta pela coluna de codigo
    *    - campo de DESCRICAO -> Valid consulta pela coluna de descricao, e so
    *                            eh alcancavel quando o PROCEDURE When devolve
    *                            .T. (ou seja, com o campo de codigo VAZIO)
    *  Produto : CreateObject("fwBuscaExt", ..., "SigCdPro", "CPros"/"DPros")
    *  Grupo   : fAcessoContab(Usuar, "C"/"D", ...)        -> SigCdGcr
    *  Conta   : fAcessoContas(Usuar, Grupo, "C"/"D", ...) -> SigCdCli
    *            FILTRADO pelo Grupo de Estoque (a.Grupos = PADR(grupo, 10)),
    *            que eh o vinculo real Grupo Contabil -> Conta (ver
    *            utils\functions.prg, fAcessoContas: Inner Join SigCdGcr b
    *            On a.Grupos = b.Codigos And a.Grupos = <grupo>).
    *==========================================================================

    *--------------------------------------------------------------------------
    * DescricaoBloqueada - Reproduz o PROCEDURE When dos campos de DESCRICAO
    *   Legado: "Return Empty(<campo de codigo>.Value)" em
    *   MatInicial.Get_dproduto, MatFinal.Get_dproduto, get_Ds_GrEstoque e
    *   get_ds_estoque. Com o codigo preenchido a descricao eh apenas
    *   EXIBICAO: nao valida e nao abre picker.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION DescricaoBloqueada(par_oTxtCod)
        LOCAL loc_lBloqueada
        loc_lBloqueada = .F.
        IF VARTYPE(par_oTxtCod) = "O"
            loc_lBloqueada = !EMPTY(ALLTRIM(par_oTxtCod.Value))
        ENDIF
        RETURN loc_lBloqueada
    ENDFUNC

    *--------------------------------------------------------------------------
    * ResolverPar - Busca EXATA e preenchimento do par codigo/descricao
    *   par_oTxtCod / par_oTxtDesc : os dois TextBox do par (por REFERENCIA,
    *       nunca por nome - regras #15/#34: Controls/EVALUATE servem para
    *       quando nao ha referencia disponivel, e aqui ha).
    *   par_cCampoBusca : coluna pela qual procurar (codigo OU descricao)
    *   par_cValor      : valor digitado pelo usuario
    *   par_cFiltro     : condicao extra do legado (vinculo Grupo -> Conta)
    *   Retorno: .T. achou e preencheu / .F. nao achou (o chamador abre o picker)
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ResolverPar(par_oTxtCod, par_oTxtDesc, par_cTabela, ;
            par_cColCod, par_cColDesc, par_cCampoBusca, par_cValor, ;
            par_cFiltro, par_cCursor)
        LOCAL loc_cSQL, loc_nResult, loc_lAchou, loc_cWhere, loc_oErro
        loc_lAchou = .F.
        loc_cWhere = ""
        IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
            loc_cWhere = " AND (" + par_cFiltro + ")"
        ENDIF

        TRY
            IF USED(par_cCursor)
                USE IN (par_cCursor)
            ENDIF

            loc_cSQL = "SELECT TOP 1 " + par_cColCod + ", " + par_cColDesc + ;
                       " FROM " + par_cTabela + ;
                       " WHERE " + par_cCampoBusca + " = " + EscaparSQL(par_cValor) + ;
                       loc_cWhere
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)

            IF loc_nResult > 0 AND USED(par_cCursor) AND RECCOUNT(par_cCursor) > 0
                SELECT (par_cCursor)
                GO TOP
                par_oTxtCod.Value  = ALLTRIM(EVALUATE(par_cCursor + "." + par_cColCod))
                par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCursor + "." + par_cColDesc))
                *-- O legado fecha todo Valid com Refresh nos dois campos do par
                par_oTxtCod.Refresh()
                par_oTxtDesc.Refresh()
                loc_lAchou = .T.
            ENDIF

            IF USED(par_cCursor)
                USE IN (par_cCursor)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lAchou
    ENDFUNC

    *--------------------------------------------------------------------------
    * AbrirPicker - Corpo unico dos pickers (FormBuscaAuxiliar)
    *   Equivale ao CreateObject("fwBuscaExt", ...) e ao browse interno de
    *   fAcessoContab / fAcessoContas.
    *   par_lDescPrimeiro reproduz a ORDEM das colunas do legado: o Valid do
    *   campo de codigo lista Codigo/Descricao; o do campo de descricao lista
    *   Descricao/Codigo.
    *   ATENCAO (regra #36): o 9o argumento do Init eh par_cFiltro - passar o
    *   filtro na 7a posicao cai em par_lBuscaExata e eh DESCARTADO em silencio.
    *   ATENCAO (regra #37): com match exato o Init ja resolve o valor sozinho
    *   e marca this_lAchouRegistro - nesse caso o dialogo NAO deve ser exibido.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AbrirPicker(par_oTxtCod, par_oTxtDesc, par_cTabela, ;
            par_cColCod, par_cColDesc, par_cCapCod, par_cCapDesc, ;
            par_cCampoBusca, par_cValor, par_cTitulo, par_cFiltro, ;
            par_cCursor, par_lDescPrimeiro)
        LOCAL loc_oBusca, loc_oErro
        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                par_cTabela, par_cCursor, par_cCampoBusca, par_cValor, ;
                par_cTitulo, .F., .T., par_cFiltro)

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    IF par_lDescPrimeiro
                        loc_oBusca.mAddColuna(par_cColDesc, "", par_cCapDesc)
                        loc_oBusca.mAddColuna(par_cColCod,  "", par_cCapCod)
                    ELSE
                        loc_oBusca.mAddColuna(par_cColCod,  "", par_cCapCod)
                        loc_oBusca.mAddColuna(par_cColDesc, "", par_cCapDesc)
                    ENDIF
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED(par_cCursor)
                    SELECT (par_cCursor)
                    par_oTxtCod.Value  = ALLTRIM(EVALUATE(par_cCursor + "." + par_cColCod))
                    par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCursor + "." + par_cColDesc))
                    par_oTxtCod.Refresh()
                    par_oTxtDesc.Refresh()
                ENDIF

                loc_oBusca.Release()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY

        IF USED(par_cCursor)
            USE IN (par_cCursor)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * FiltroContaPorGrupo - Vinculo Grupo de Estoque -> Conta de Estoque
    *   O legado passa o Grupo a fAcessoContas, que restringe SigCdCli por
    *   a.Grupos = PADR(grupo, 10). Grupo vazio = sem restricao.
    *   SigCdCli.grupos eh char(10) (docs/schema.sql) - o PADR reproduz o
    *   padding que fAcessoContas aplica.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION FiltroContaPorGrupo()
        LOCAL loc_cGrupo, loc_cFiltro
        loc_cFiltro = ""
        loc_cGrupo  = ALLTRIM(THIS.pgf_4c_Paginas.Page1.txt_4c__Cd_GrEstoque.Value)
        IF !EMPTY(loc_cGrupo)
            loc_cFiltro = "grupos = " + EscaparSQL(PADR(loc_cGrupo, 10))
        ENDIF
        RETURN loc_cFiltro
    ENDFUNC

    *==========================================================================
    *  HANDLERS DE TECLADO
    *  F4(115) abre o picker; Enter(13)/Tab(9) valida o que foi digitado
    *  (equivalente ao Valid do legado). Regra #47: handler ligado a "KeyPress"
    *  SEMPRE testa par_nKeyCode antes de abrir o dialogo - sem esse teste o
    *  picker subiria a cada tecla digitada.
    *==========================================================================

    PROCEDURE TeclaProdInicialCod(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.AbrirBuscaProdInicial()
        ENDIF
        IF par_nKeyCode = 13 OR par_nKeyCode = 9
            THIS.ValidarProdInicialCod()
        ENDIF
    ENDPROC

    PROCEDURE TeclaProdInicialDesc(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.AbrirBuscaProdInicialDesc()
        ENDIF
        IF par_nKeyCode = 13 OR par_nKeyCode = 9
            THIS.ValidarProdInicialDesc()
        ENDIF
    ENDPROC

    PROCEDURE TeclaProdFinalCod(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.AbrirBuscaProdFinal()
        ENDIF
        IF par_nKeyCode = 13 OR par_nKeyCode = 9
            THIS.ValidarProdFinalCod()
        ENDIF
    ENDPROC

    PROCEDURE TeclaProdFinalDesc(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.AbrirBuscaProdFinalDesc()
        ENDIF
        IF par_nKeyCode = 13 OR par_nKeyCode = 9
            THIS.ValidarProdFinalDesc()
        ENDIF
    ENDPROC

    PROCEDURE TeclaCdGrEstoque(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.AbrirBuscaGrEstoque()
        ENDIF
        IF par_nKeyCode = 13 OR par_nKeyCode = 9
            THIS.ValidarCdGrEstoque()
        ENDIF
    ENDPROC

    PROCEDURE TeclaDsGrEstoque(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.AbrirBuscaGrEstoqueDesc()
        ENDIF
        IF par_nKeyCode = 13 OR par_nKeyCode = 9
            THIS.ValidarDsGrEstoque()
        ENDIF
    ENDPROC

    PROCEDURE TeclaCdEstoque(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.AbrirBuscaEstoque()
        ENDIF
        IF par_nKeyCode = 13 OR par_nKeyCode = 9
            THIS.ValidarCdEstoque()
        ENDIF
    ENDPROC

    PROCEDURE TeclaDsEstoque(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.AbrirBuscaEstoqueDesc()
        ENDIF
        IF par_nKeyCode = 13 OR par_nKeyCode = 9
            THIS.ValidarDsEstoque()
        ENDIF
    ENDPROC

    *==========================================================================
    *  PRODUTO INICIAL (SigCdPro - CPros/DPros, container MatInicial)
    *==========================================================================

    *--------------------------------------------------------------------------
    * ValidarProdInicialCod - MatInicial.Get_produto.Valid do legado
    *--------------------------------------------------------------------------
    PROCEDURE ValidarProdInicialCod()
        LOCAL loc_oCnt, loc_cCodigo
        loc_oCnt    = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatInicial
        loc_cCodigo = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)

        IF EMPTY(loc_cCodigo)
            *-- Legado: codigo vazio limpa o par inteiro e da Refresh nos dois
            loc_oCnt.txt_4c_Produto.Value  = ""
            loc_oCnt.txt_4c_Dproduto.Value = ""
            loc_oCnt.txt_4c_Produto.Refresh()
            loc_oCnt.txt_4c_Dproduto.Refresh()
        ELSE
            IF !THIS.ResolverPar(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
                    "SigCdPro", "CPros", "DPros", "CPros", loc_cCodigo, "", ;
                    "cursor_4c_ProdIniVal")
                *-- Regras #50/#114: sem MsgAviso e SEM apagar o que foi digitado -
                *-- o picker JA eh o feedback, e o valor vira prefixo do LIKE
                THIS.AbrirBuscaProdInicial()
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarProdInicialDesc - MatInicial.Get_dproduto.Valid do legado
    *   Protegido pelo When do legado: so age com o CODIGO vazio.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarProdInicialDesc()
        LOCAL loc_oCnt, loc_cDescricao
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatInicial

        IF THIS.DescricaoBloqueada(loc_oCnt.txt_4c_Produto)
            RETURN
        ENDIF

        loc_cDescricao = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)
        IF EMPTY(loc_cDescricao)
            loc_oCnt.txt_4c_Produto.Value  = ""
            loc_oCnt.txt_4c_Dproduto.Value = ""
            loc_oCnt.txt_4c_Produto.Refresh()
            loc_oCnt.txt_4c_Dproduto.Refresh()
        ELSE
            IF !THIS.ResolverPar(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
                    "SigCdPro", "CPros", "DPros", "DPros", loc_cDescricao, "", ;
                    "cursor_4c_ProdIniVal")
                THIS.AbrirBuscaProdInicialDesc()
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaProdInicial - Picker pela coluna CPros (lado CODIGO)
    *   Wrapper fino com a guarda de reentrancia (regra #37): o picker eh
    *   MODAL, tira o foco e pode redisparar o evento que o abriu. A flag eh
    *   liberada no WRAPPER, nunca no corpo - corpo com RETURN antecipado
    *   deixaria a flag presa e MATARIA o lookup pelo resto da vida do form.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaProdInicial()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaProdInicialExec(.F.)
        THIS.this_lEmLookup = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaProdInicialDesc - Picker pela coluna DPros (lado DESCRICAO)
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaProdInicialDesc()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        IF THIS.DescricaoBloqueada(THIS.pgf_4c_Paginas.Page1.cnt_4c_MatInicial.txt_4c_Produto)
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaProdInicialExec(.T.)
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE AbrirBuscaProdInicialExec(par_lPorDescricao)
        LOCAL loc_oCnt, loc_cValor
        loc_oCnt   = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatInicial
        loc_cValor = IIF(par_lPorDescricao, ;
            ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value), ;
            ALLTRIM(loc_oCnt.txt_4c_Produto.Value))

        THIS.AbrirPicker(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
            "SigCdPro", "CPros", "DPros", ;
            "C" + CHR(243) + "digo", "Descri" + CHR(231) + CHR(227) + "o", ;
            IIF(par_lPorDescricao, "DPros", "CPros"), loc_cValor, ;
            "Sele" + CHR(231) + CHR(227) + "o", "", ;
            "cursor_4c_ProdIniBusca", par_lPorDescricao)
    ENDPROC

    *==========================================================================
    *  PRODUTO FINAL (SigCdPro - CPros/DPros, container MatFinal)
    *==========================================================================

    *--------------------------------------------------------------------------
    * ValidarProdFinalCod - MatFinal.Get_produto.Valid do legado
    *--------------------------------------------------------------------------
    PROCEDURE ValidarProdFinalCod()
        LOCAL loc_oCnt, loc_cCodigo
        loc_oCnt    = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatFinal
        loc_cCodigo = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)

        IF EMPTY(loc_cCodigo)
            loc_oCnt.txt_4c_Produto.Value  = ""
            loc_oCnt.txt_4c_Dproduto.Value = ""
            loc_oCnt.txt_4c_Produto.Refresh()
            loc_oCnt.txt_4c_Dproduto.Refresh()
        ELSE
            IF !THIS.ResolverPar(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
                    "SigCdPro", "CPros", "DPros", "CPros", loc_cCodigo, "", ;
                    "cursor_4c_ProdFimVal")
                THIS.AbrirBuscaProdFinal()
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarProdFinalDesc - MatFinal.Get_dproduto.Valid do legado
    *   Protegido pelo When do legado: so age com o CODIGO vazio.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarProdFinalDesc()
        LOCAL loc_oCnt, loc_cDescricao
        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatFinal

        IF THIS.DescricaoBloqueada(loc_oCnt.txt_4c_Produto)
            RETURN
        ENDIF

        loc_cDescricao = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)
        IF EMPTY(loc_cDescricao)
            loc_oCnt.txt_4c_Produto.Value  = ""
            loc_oCnt.txt_4c_Dproduto.Value = ""
            loc_oCnt.txt_4c_Produto.Refresh()
            loc_oCnt.txt_4c_Dproduto.Refresh()
        ELSE
            IF !THIS.ResolverPar(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
                    "SigCdPro", "CPros", "DPros", "DPros", loc_cDescricao, "", ;
                    "cursor_4c_ProdFimVal")
                THIS.AbrirBuscaProdFinalDesc()
            ENDIF
        ENDIF
    ENDPROC

    PROCEDURE AbrirBuscaProdFinal()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaProdFinalExec(.F.)
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE AbrirBuscaProdFinalDesc()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        IF THIS.DescricaoBloqueada(THIS.pgf_4c_Paginas.Page1.cnt_4c_MatFinal.txt_4c_Produto)
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaProdFinalExec(.T.)
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE AbrirBuscaProdFinalExec(par_lPorDescricao)
        LOCAL loc_oCnt, loc_cValor
        loc_oCnt   = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatFinal
        loc_cValor = IIF(par_lPorDescricao, ;
            ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value), ;
            ALLTRIM(loc_oCnt.txt_4c_Produto.Value))

        THIS.AbrirPicker(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
            "SigCdPro", "CPros", "DPros", ;
            "C" + CHR(243) + "digo", "Descri" + CHR(231) + CHR(227) + "o", ;
            IIF(par_lPorDescricao, "DPros", "CPros"), loc_cValor, ;
            "Sele" + CHR(231) + CHR(227) + "o", "", ;
            "cursor_4c_ProdFimBusca", par_lPorDescricao)
    ENDPROC

    *==========================================================================
    *  GRUPO DE ESTOQUE (SigCdGcr - codigos/descrs)
    *  Equivale a fAcessoContab(Usuar, "C"/"D", ...) do legado
    *==========================================================================

    *--------------------------------------------------------------------------
    * ValidarCdGrEstoque - get_Cd_GrEstoque.Valid do legado
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdGrEstoque()
        LOCAL loc_oPagina, loc_cCodigo
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cCodigo = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)

        IF EMPTY(loc_cCodigo)
            *-- Legado: ThisForm.get_Ds_GrEstoque.Value = "" + Refresh
            loc_oPagina.txt_4c__Ds_GrEstoque.Value = ""
            loc_oPagina.txt_4c__Ds_GrEstoque.Refresh()
        ELSE
            IF !THIS.ResolverPar(loc_oPagina.txt_4c__Cd_GrEstoque, ;
                    loc_oPagina.txt_4c__Ds_GrEstoque, ;
                    "SigCdGcr", "codigos", "descrs", "codigos", loc_cCodigo, "", ;
                    "cursor_4c_Sigrem3sGcrVal")
                THIS.AbrirBuscaGrEstoque()
            ENDIF
        ENDIF
        THIS.LimparContaForaDoGrupo()
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsGrEstoque - get_Ds_GrEstoque.Valid do legado
    *   Protegido pelo When do legado: so age com o CODIGO vazio.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsGrEstoque()
        LOCAL loc_oPagina, loc_cDescricao
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        IF THIS.DescricaoBloqueada(loc_oPagina.txt_4c__Cd_GrEstoque)
            RETURN
        ENDIF

        loc_cDescricao = ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value)
        IF EMPTY(loc_cDescricao)
            *-- Legado: ThisForm.get_Cd_GrEstoque.Value = "" + Refresh
            loc_oPagina.txt_4c__Cd_GrEstoque.Value = ""
            loc_oPagina.txt_4c__Cd_GrEstoque.Refresh()
        ELSE
            IF !THIS.ResolverPar(loc_oPagina.txt_4c__Cd_GrEstoque, ;
                    loc_oPagina.txt_4c__Ds_GrEstoque, ;
                    "SigCdGcr", "codigos", "descrs", "descrs", loc_cDescricao, "", ;
                    "cursor_4c_Sigrem3sGcrVal")
                THIS.AbrirBuscaGrEstoqueDesc()
            ENDIF
        ENDIF
        THIS.LimparContaForaDoGrupo()
    ENDPROC

    PROCEDURE AbrirBuscaGrEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaGrEstoqueExec(.F.)
        THIS.this_lEmLookup = .F.
        THIS.LimparContaForaDoGrupo()
    ENDPROC

    PROCEDURE AbrirBuscaGrEstoqueDesc()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        IF THIS.DescricaoBloqueada(THIS.pgf_4c_Paginas.Page1.txt_4c__Cd_GrEstoque)
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaGrEstoqueExec(.T.)
        THIS.this_lEmLookup = .F.
        THIS.LimparContaForaDoGrupo()
    ENDPROC

    PROTECTED PROCEDURE AbrirBuscaGrEstoqueExec(par_lPorDescricao)
        LOCAL loc_oPagina, loc_cValor
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = IIF(par_lPorDescricao, ;
            ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value), ;
            ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value))

        THIS.AbrirPicker(loc_oPagina.txt_4c__Cd_GrEstoque, ;
            loc_oPagina.txt_4c__Ds_GrEstoque, ;
            "SigCdGcr", "codigos", "descrs", ;
            "C" + CHR(243) + "digo", "Descri" + CHR(231) + CHR(227) + "o", ;
            IIF(par_lPorDescricao, "descrs", "codigos"), loc_cValor, ;
            "Sele" + CHR(231) + CHR(227) + "o", "", ;
            "cursor_4c_Sigrem3sGcrBusca", par_lPorDescricao)
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparContaForaDoGrupo - Conta que nao pertence mais ao Grupo corrente
    *   O legado valida a Conta SEMPRE contra o Grupo (fAcessoContas recebe o
    *   Grupo); trocado o Grupo, a Conta ja escolhida pode deixar de pertencer
    *   a ele. Em vez de deixar o par incoerente em silencio, conferir e
    *   limpar - mesma consequencia pratica do "Acesso Negado!!!" do legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparContaForaDoGrupo()
        LOCAL loc_oPagina, loc_cConta, loc_cFiltro, loc_cSQL, loc_nResult
        LOCAL loc_lValida, loc_lConferir, loc_oErro
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cConta  = ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value)
        loc_cFiltro = THIS.FiltroContaPorGrupo()

        *-- Sem conta escolhida, ou sem grupo restringindo: nada a conferir
        loc_lConferir = (!EMPTY(loc_cConta) AND !EMPTY(loc_cFiltro))
        loc_lValida   = .T.

        IF loc_lConferir
            TRY
                IF USED("cursor_4c_Sigrem3sCliChk")
                    USE IN cursor_4c_Sigrem3sCliChk
                ENDIF
                loc_cSQL = "SELECT TOP 1 iclis FROM SigCdCli WHERE iclis = " + ;
                           EscaparSQL(loc_cConta) + " AND (" + loc_cFiltro + ")"
                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Sigrem3sCliChk")
                IF loc_nResult > 0 AND USED("cursor_4c_Sigrem3sCliChk")
                    loc_lValida = (RECCOUNT("cursor_4c_Sigrem3sCliChk") > 0)
                ENDIF
                IF USED("cursor_4c_Sigrem3sCliChk")
                    USE IN cursor_4c_Sigrem3sCliChk
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro")
            ENDTRY

            IF !loc_lValida
                loc_oPagina.txt_4c__cd_estoque.Value = ""
                loc_oPagina.txt_4c__ds_estoque.Value = ""
                loc_oPagina.txt_4c__cd_estoque.Refresh()
                loc_oPagina.txt_4c__ds_estoque.Refresh()
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    *  CONTA DE ESTOQUE (SigCdCli - iclis/rclis)
    *  Equivale a fAcessoContas(Usuar, Grupo, "C"/"D", ...) do legado -
    *  SEMPRE restrita ao Grupo de Estoque (grupos = PADR(grupo, 10))
    *==========================================================================

    *--------------------------------------------------------------------------
    * ValidarCdEstoque - get_cd_estoque.Valid do legado
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdEstoque()
        LOCAL loc_oPagina, loc_cCodigo
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cCodigo = ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value)

        IF EMPTY(loc_cCodigo)
            *-- Legado: ThisForm.get_ds_estoque.Value = "" + Refresh + Return .t.
            loc_oPagina.txt_4c__ds_estoque.Value = ""
            loc_oPagina.txt_4c__ds_estoque.Refresh()
        ELSE
            IF !THIS.ResolverPar(loc_oPagina.txt_4c__cd_estoque, ;
                    loc_oPagina.txt_4c__ds_estoque, ;
                    "SigCdCli", "iclis", "rclis", "iclis", loc_cCodigo, ;
                    THIS.FiltroContaPorGrupo(), "cursor_4c_Sigrem3sCliVal")
                THIS.AbrirBuscaEstoque()
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsEstoque - get_ds_estoque.Valid do legado
    *   Protegido pelo When do legado: so age com o CODIGO vazio.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsEstoque()
        LOCAL loc_oPagina, loc_cDescricao
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        IF THIS.DescricaoBloqueada(loc_oPagina.txt_4c__cd_estoque)
            RETURN
        ENDIF

        loc_cDescricao = ALLTRIM(loc_oPagina.txt_4c__ds_estoque.Value)
        IF EMPTY(loc_cDescricao)
            *-- Legado: ThisForm.get_cd_estoque.Value = "" + Refresh + Return .t.
            loc_oPagina.txt_4c__cd_estoque.Value = ""
            loc_oPagina.txt_4c__cd_estoque.Refresh()
        ELSE
            IF !THIS.ResolverPar(loc_oPagina.txt_4c__cd_estoque, ;
                    loc_oPagina.txt_4c__ds_estoque, ;
                    "SigCdCli", "iclis", "rclis", "rclis", loc_cDescricao, ;
                    THIS.FiltroContaPorGrupo(), "cursor_4c_Sigrem3sCliVal")
                THIS.AbrirBuscaEstoqueDesc()
            ENDIF
        ENDIF
    ENDPROC

    PROCEDURE AbrirBuscaEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaEstoqueExec(.F.)
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE AbrirBuscaEstoqueDesc()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        IF THIS.DescricaoBloqueada(THIS.pgf_4c_Paginas.Page1.txt_4c__cd_estoque)
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaEstoqueExec(.T.)
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE AbrirBuscaEstoqueExec(par_lPorDescricao)
        LOCAL loc_oPagina, loc_cValor
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = IIF(par_lPorDescricao, ;
            ALLTRIM(loc_oPagina.txt_4c__ds_estoque.Value), ;
            ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value))

        THIS.AbrirPicker(loc_oPagina.txt_4c__cd_estoque, ;
            loc_oPagina.txt_4c__ds_estoque, ;
            "SigCdCli", "iclis", "rclis", ;
            "C" + CHR(243) + "digo", "Nome", ;
            IIF(par_lPorDescricao, "rclis", "iclis"), loc_cValor, ;
            "Sele" + CHR(231) + CHR(227) + "o", THIS.FiltroContaPorGrupo(), ;
            "cursor_4c_Sigrem3sCliBusca", par_lPorDescricao)
    ENDPROC

    *==========================================================================
    *  FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
    *
    *  Os nomes desta secao (LimparCampos / HabilitarCampos / CarregarLista /
    *  AjustarBotoesPorModo / FormParaBO / BOParaForm / BtnBuscarClick /
    *  BtnSalvarClick / BtnCancelarClick) sao a convencao do pipeline
    *  multi-fase, herdada do padrao CRUD. Form REPORT (frmrelatorio) NAO tem
    *  grade de Lista nem os modos INCLUIR/ALTERAR/EXCLUIR - cada metodo abaixo
    *  entrega o comportamento EQUIVALENTE no contexto de uma tela de filtros,
    *  sem inventar botao nenhum que o SigReM3s.SCX nao tenha (PILAR 1):
    *     LimparCampos         -> repoe os filtros nos valores do SCX legado
    *     HabilitarCampos      -> trava/destrava os filtros (processamento)
    *     CarregarLista        -> nao existe grade; reposiciona e repinta a
    *                             pagina unica de filtros
    *     AjustarBotoesPorModo -> repoe o estado dos botoes do cmg_4c_Botoes
    *     FormParaBO           -> funil unico: delega a FormParaRelatorio
    *     BOParaForm           -> devolve os filtros guardados no BO para a tela
    *     BtnBuscarClick       -> "buscar" em REPORT eh Visualizar (preview)
    *     BtnSalvarClick       -> "gravar o resultado" eh Imprimir
    *     BtnCancelarClick     -> descartar a edicao eh limpar os filtros
    *==========================================================================

    *--------------------------------------------------------------------------
    * LimparCampos - Repoe TODOS os filtros nos valores declarados no SCX legado
    *   As datas voltam para {} e a Ficha para 0 porque eh EXATAMENTE o que o
    *   sigrem3s.SCX declara (DataInicial.Get_Data e DataFinal.Get_Data com
    *   "Value = {}", Ficha.Get_Ficha com "Value = 0"). Pre-preencher as datas
    *   com DATE() transformaria o filtro padrao num periodo de UM unico dia e
    *   o relatorio sairia vazio sem erro nenhum - o legado deixa o campo vazio
    *   e exige que o usuario informe o periodo (sigrem3sBO.PrepararDados
    *   recusa periodo em branco com mensagem propria).
    *   Tambem zera a guarda de reentrancia dos lookups: LimparCampos eh o
    *   funil de reset da tela, e flag presa em .T. mataria todos os pickers.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCampos()
        LOCAL loc_oPagina

        THIS.this_lEmLookup = .F.

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN
        ENDIF

        *-- Produto Inicial / Produto Final (codigo + descricao)
        IF VARTYPE(loc_oPagina.cnt_4c_MatInicial) = "O"
            loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Value  = ""
            loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto.Value = ""
        ENDIF
        IF VARTYPE(loc_oPagina.cnt_4c_MatFinal) = "O"
            loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto.Value  = ""
            loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto.Value = ""
        ENDIF

        *-- Grupo de Estoque (SigCdGcr) e Conta de Estoque (SigCdCli)
        IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
            loc_oPagina.txt_4c__Cd_GrEstoque.Value = ""
        ENDIF
        IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
            loc_oPagina.txt_4c__Ds_GrEstoque.Value = ""
        ENDIF
        IF VARTYPE(loc_oPagina.txt_4c__cd_estoque) = "O"
            loc_oPagina.txt_4c__cd_estoque.Value = ""
        ENDIF
        IF VARTYPE(loc_oPagina.txt_4c__ds_estoque) = "O"
            loc_oPagina.txt_4c__ds_estoque.Value = ""
        ENDIF

        *-- Periodo: vazio EXATAMENTE como o SCX legado declara
        IF VARTYPE(loc_oPagina.cnt_4c_DataInicial) = "O"
            loc_oPagina.cnt_4c_DataInicial.txt_4c_Data.Value = {}
        ENDIF
        IF VARTYPE(loc_oPagina.cnt_4c_DataFinal) = "O"
            loc_oPagina.cnt_4c_DataFinal.txt_4c_Data.Value = {}
        ENDIF

        *-- Ficha Inicial (numerico, Value = 0 no SCX)
        IF VARTYPE(loc_oPagina.cnt_4c_Ficha) = "O"
            loc_oPagina.cnt_4c_Ficha.txt_4c_Ficha.Value = 0
        ENDIF

        loc_oPagina.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Habilita/desabilita os campos de filtro da tela
    *   par_lHabilitar: .T. habilita, .F. desabilita. Ausente assume .T. - o
    *   estado natural de uma tela de relatorio eh "filtros liberados".
    *   O default depende de PCOUNT(), nao de VARTYPE: parametro LOGICO omitido
    *   chega ao metodo como .F. (e nao como "U"), entao VARTYPE(par) = "L"
    *   tambem no caso ausente - medido em 2026-12-15 com o probe
    *   automation\InstantiateCheckM3sF8.prg, onde HabilitarCampos() sem
    *   argumento DESABILITAVA os 11 campos em vez de habilitar.
    *   O botao cmd_4c_ImpModP3 NAO entra nesta lista: ele eh icone-only
    *   (Caption = "" no legado) e CommandButton icone-only com Enabled = .F.
    *   deixa de desenhar o icone, virando um retangulo vazio na tela.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHab, loc_oPagina
        loc_lHab = .T.
        IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
            loc_lHab = par_lHabilitar
        ENDIF

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN
        ENDIF

        IF VARTYPE(loc_oPagina.cnt_4c_MatInicial) = "O"
            loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Enabled  = loc_lHab
            loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPagina.cnt_4c_MatFinal) = "O"
            loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto.Enabled  = loc_lHab
            loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
            loc_oPagina.txt_4c__Cd_GrEstoque.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
            loc_oPagina.txt_4c__Ds_GrEstoque.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPagina.txt_4c__cd_estoque) = "O"
            loc_oPagina.txt_4c__cd_estoque.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPagina.txt_4c__ds_estoque) = "O"
            loc_oPagina.txt_4c__ds_estoque.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPagina.cnt_4c_DataInicial) = "O"
            loc_oPagina.cnt_4c_DataInicial.txt_4c_Data.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPagina.cnt_4c_DataFinal) = "O"
            loc_oPagina.cnt_4c_DataFinal.txt_4c_Data.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPagina.cnt_4c_Ficha) = "O"
            loc_oPagina.cnt_4c_Ficha.txt_4c_Ficha.Enabled = loc_lHab
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - Equivalente REPORT da recarga da grade de Lista
    *   O sigrem3s.SCX nao tem grade nenhuma (frmrelatorio eh FLAT, pagina
    *   unica de filtros): o que existe para "recarregar" eh a propria pagina
    *   de filtros, que volta a ser a pagina ativa e eh repintada.
    *   Retorno: .T. quando a pagina de filtros foi alcancada.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            THIS.pgf_4c_Paginas.Visible    = .T.
            THIS.pgf_4c_Paginas.ActivePage = 1
            IF VARTYPE(THIS.pgf_4c_Paginas.Page1) = "O"
                THIS.pgf_4c_Paginas.Page1.Refresh()
                loc_lSucesso = .T.
            ENDIF
        ENDIF
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Repoe o estado dos botoes do cmg_4c_Botoes
    *   Form REPORT nao tem modo CRUD: Visualizar/Imprimir/Encerrar ficam
    *   SEMPRE habilitados. O Buttons(3) (DocExcel / Arquivos Email) permanece
    *   Enabled = .F. / Visible = .F. porque eh assim que o legado entrega
    *   este relatorio (lacexcel = .F. no sigrem3s.SCX) - reabilita-lo aqui
    *   exporia na tela um botao que o usuario nunca teve (PILAR 1).
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
            THIS.cmg_4c_Botoes.Enabled            = .T.
            THIS.cmg_4c_Botoes.Buttons(1).Enabled = .T.
            THIS.cmg_4c_Botoes.Buttons(2).Enabled = .T.
            THIS.cmg_4c_Botoes.Buttons(3).Enabled = .F.
            THIS.cmg_4c_Botoes.Buttons(3).Visible = .F.
            THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Transferencia Form -> BO (funil unico)
    *   Delega para FormParaRelatorio(), que eh quem copia os ONZE filtros da
    *   tela para as propriedades this_* do sigrem3sBO. FONTE UNICA de
    *   proposito: duplicar o mapeamento aqui faria as duas copias divergirem
    *   em silencio no primeiro filtro novo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - Transferencia BO -> Form (inverso de FormParaRelatorio)
    *   Devolve para a tela os ONZE filtros guardados no sigrem3sBO - TODAS as
    *   propriedades de filtro do BO, na mesma ordem de FormParaRelatorio:
    *     this_cProdutoInicial / this_cDsProdutoInicial -> cnt_4c_MatInicial
    *     this_cProdutoFinal   / this_cDsProdutoFinal   -> cnt_4c_MatFinal
    *     this_dDataInicial    / this_dDataFinal        -> cnt_4c_Data*
    *     this_cCdGrEstoque    / this_cDsGrEstoque      -> txt_4c__*_GrEstoque
    *     this_cCdEstoque      / this_cDsEstoque        -> txt_4c__*_estoque
    *     this_nFicha                                   -> cnt_4c_Ficha
    *   Datas vazias no BO voltam vazias para a tela (mesmo motivo de
    *   LimparCampos: o legado nao pre-preenche periodo); ConverterParaData
    *   normaliza DATE/DATETIME porque o TextBox nasce com {} (DATE) e a
    *   property pode ter recebido DATETIME de coluna do SQL Server.
    *   As propriedades this_cGrupoEstPadrao / this_cContaEstPadrao NAO entram:
    *   sao o fallback de SigCdPam que o BO aplica internamente quando o
    *   usuario deixa Grupo/Conta em branco, e nao campos da tela - escreve-las
    *   nos TextBox faria o filtro padrao virar filtro digitado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPagina
        IF VARTYPE(THIS.this_oRelatorio) != "O" OR VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN
        ENDIF

        WITH THIS.this_oRelatorio
            IF VARTYPE(loc_oPagina.cnt_4c_MatInicial) = "O"
                loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Value  = .this_cProdutoInicial
                loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto.Value = .this_cDsProdutoInicial
            ENDIF
            IF VARTYPE(loc_oPagina.cnt_4c_MatFinal) = "O"
                loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto.Value  = .this_cProdutoFinal
                loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto.Value = .this_cDsProdutoFinal
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
                loc_oPagina.txt_4c__Cd_GrEstoque.Value = .this_cCdGrEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
                loc_oPagina.txt_4c__Ds_GrEstoque.Value = .this_cDsGrEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__cd_estoque) = "O"
                loc_oPagina.txt_4c__cd_estoque.Value = .this_cCdEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.txt_4c__ds_estoque) = "O"
                loc_oPagina.txt_4c__ds_estoque.Value = .this_cDsEstoque
            ENDIF
            IF VARTYPE(loc_oPagina.cnt_4c_DataInicial) = "O"
                loc_oPagina.cnt_4c_DataInicial.txt_4c_Data.Value = ;
                    IIF(EMPTY(.this_dDataInicial), {}, ConverterParaData(.this_dDataInicial))
            ENDIF
            IF VARTYPE(loc_oPagina.cnt_4c_DataFinal) = "O"
                loc_oPagina.cnt_4c_DataFinal.txt_4c_Data.Value = ;
                    IIF(EMPTY(.this_dDataFinal), {}, ConverterParaData(.this_dDataFinal))
            ENDIF
            IF VARTYPE(loc_oPagina.cnt_4c_Ficha) = "O"
                loc_oPagina.cnt_4c_Ficha.txt_4c_Ficha.Value = ;
                    IIF(VARTYPE(.this_nFicha) = "N", .this_nFicha, 0)
            ENDIF
        ENDWITH

        loc_oPagina.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnBuscarClick - Equivalente REPORT do "Buscar" do padrao CRUD
    *   Em tela de relatorio o resultado de uma busca eh o proprio relatorio na
    *   tela: funil unico para BtnVisualizarClick (preview), que ja faz
    *   FormParaRelatorio + Visualizar + reporte da mensagem do BO.
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - Equivalente REPORT do "Salvar" do padrao CRUD
    *   Relatorio nao grava registro nenhum; o que o usuario leva do
    *   processamento eh a impressao. Funil unico para BtnImprimirClick, que
    *   abre o dialogo de impressora (TO PRINTER PROMPT), exatamente como o
    *   PROCEDURE impressao do legado.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Equivalente REPORT do "Cancelar" do padrao CRUD
    *   Descartar a edicao de uma tela de filtros eh devolver os filtros ao
    *   estado inicial e repor o foco no primeiro campo (Produto Inicial, que
    *   eh o TabIndex 1 do bloco de filtros do legado).
    *   NAO fecha a tela: quem encerra eh o Buttons(4) / ESC
    *   (BtnEncerrarClick), igual ao legado.
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oPagina
        THIS.LimparCampos()
        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            loc_oPagina = THIS.pgf_4c_Paginas.Page1
            IF VARTYPE(loc_oPagina) = "O"
                IF VARTYPE(loc_oPagina.cnt_4c_MatInicial) = "O"
                    IF loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Enabled AND ;
                       loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Visible
                        loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.SetFocus()
                    ENDIF
                ENDIF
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


### BO (C:\4c\projeto\app\classes\sigrem3sBO.prg):
*==============================================================================
* SIGREM3SBO.PRG
* Business Object para Impressao da Ficha Modelo 3 (RCPE)
*
* Herda de: RelatorioBase
* Form: Formsigrem3s.prg
* Relatorio original: sigrem3s.SCX / SigReM3s.FRX
*==============================================================================

DEFINE CLASS sigrem3sBO AS RelatorioBase

    *-- Identificacao do relatorio
    this_cArquivoRelatorio   = "SigReM3s"
    this_cTituloRelatorio    = ""

    *-- Filtros de parametro do formulario (SIGREM3S.MatInicial / MatFinal)
    this_cProdutoInicial     = ""
    this_cDsProdutoInicial   = ""
    this_cProdutoFinal       = ""
    this_cDsProdutoFinal     = ""

    *-- Filtros de parametro do formulario (SIGREM3S.DataInicial / DataFinal)
    this_dDataInicial        = {}
    this_dDataFinal          = {}

    *-- Filtros de parametro do formulario (SIGREM3S.get_Cd_GrEstoque / get_Ds_GrEstoque)
    this_cCdGrEstoque        = ""
    this_cDsGrEstoque        = ""

    *-- Filtros de parametro do formulario (SIGREM3S.get_cd_estoque / get_ds_estoque)
    this_cCdEstoque          = ""
    this_cDsEstoque          = ""

    *-- Filtro de parametro do formulario (SIGREM3S.Ficha.Get_Ficha)
    this_nFicha              = 0

    *-- Estado / controle - carregado de SigCdPam no Init, usado como fallback
    *-- quando this_cCdGrEstoque/this_cCdEstoque nao sao informados pelo usuario
    this_cGrupoEstPadrao     = ""
    this_cContaEstPadrao     = ""

    *-- Cursor principal gerado por PrepararDados - mesmo nome do legado
    *-- (TmpRelat), porque SigReM3s.FRX consome essas colunas diretamente
    this_cCursorDados        = "TmpRelat"

    *--------------------------------------------------------------------------
    * Init - Carrega GrupoEsts/ContaEsts de SigCdPam (fallback de filtro)
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_nResult, loc_oErro

        THIS.this_cTabela          = ""
        THIS.this_cCampoChave      = ""
        THIS.this_cTituloRelatorio = "Impress" + CHR(227) + "o da Ficha Modelo 3"

        TRY
            IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT TOP 1 grupoests, contaests FROM SigCdPam", ;
                    "cursor_4c_Sigrem3sPam")

                IF loc_nResult > 0
                    SELECT cursor_4c_Sigrem3sPam
                    IF !EOF()
                        THIS.this_cGrupoEstPadrao = ALLTRIM(grupoests)
                        THIS.this_cContaEstPadrao = ALLTRIM(contaests)
                    ENDIF
                    USE IN cursor_4c_Sigrem3sPam
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            *-- Falha ao buscar o parametro padrao nao e fatal: o filtro informado
            *-- pelo usuario (this_cCdGrEstoque/this_cCdEstoque) continua valendo
            MsgErro(loc_oErro.Message, "sigrem3sBO.Init")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Equivalente ao PROCEDURE processamento do legado.
    * Monta o cursor TmpRelat (mesmo nome/estrutura do legado, consumido
    * diretamente pelo SigReM3s.FRX) com o historico de movimentacao
    * (SigMvHst) do produto, encadeando Nota Fiscal/CFOP/IPI por operacao.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION PrepararDados()
        LOCAL loc_lSucesso, loc_cProdI, loc_cProdF, loc_dDataI, loc_dDataF
        LOCAL loc_cGrupo, loc_cConta, loc_nFicha, loc_cEmpresa, loc_cChave
        LOCAL loc_cSQL, loc_nResultado, loc_oBarra
        LOCAL loc_cCFis, loc_cSerie, loc_cEspecie, loc_cNota, loc_cEdn
        LOCAL loc_nTotal, loc_nTotCi, loc_nIpi, loc_nDig, loc_nNdp
        LOCAL loc_tLimiteAnt, loc_tDatFim

        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        loc_cProdI  = THIS.this_cProdutoInicial
        loc_cProdF  = THIS.this_cProdutoFinal
        loc_dDataI  = THIS.this_dDataInicial
        loc_dDataF  = THIS.this_dDataFinal
        loc_cGrupo  = THIS.this_cCdGrEstoque
        loc_cConta  = THIS.this_cCdEstoque
        loc_nFicha  = THIS.this_nFicha
        loc_cEmpresa = PADR(ALLTRIM(go_4c_Sistema.cCodEmpresa), 3)

        IF EMPTY(loc_dDataI) OR EMPTY(loc_dDataF)
            THIS.this_cMensagemErro = "Informe o per" + CHR(237) + "odo (Data Inicial e Data Final)."
            RETURN .F.
        ENDIF

        *-- Dados da empresa (cursor "SigCdEmp" - mesmo alias que o legado usa
        *-- e que o FRX consulta diretamente no cabecalho: Cgcs/Faxs/RazSocs/Tel1s)
        IF USED("SigCdEmp")
            USE IN SigCdEmp
        ENDIF
        loc_cSQL = "SELECT Cemps, Cgcs, Faxs, RazSocs, Tel1s FROM SigCdEmp" + ;
            " WHERE Cemps = " + EscaparSQL(loc_cEmpresa)
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "SigCdEmp")
        IF loc_nResultado < 0
            THIS.this_cMensagemErro = "Erro ao carregar dados da empresa."
            RETURN .F.
        ENDIF

        *-- Cursor principal - mesma estrutura/indice do legado (TmpRelat)
        IF USED("TmpRelat")
            USE IN TmpRelat
        ENDIF
        CREATE CURSOR TmpRelat (Ordem N(1), Cpros C(14), Dpros C(40), Datas D, Observa C(50), ;
            Qtds N(12,3), Opers C(1), SQtds N(12,3), Notas C(6), CFis C(5), ;
            Series C(3), Valor N(14,6), CUnis C(3), Ficha N(6), Ipi N(12,2), ;
            Especie C(6), Prod C(2), ImpFicha L, Quebra C(6), Peso N(12,2))
        SELECT TmpRelat
        INDEX ON Cpros + STR(Ordem, 1) + DTOS(Datas) TAG Ordem

        *-- Chave de busca (Empresa+Grupo+Conta) - cai no padrao do SigCdPam
        *-- quando Grupo/Conta nao sao informados pelo usuario (fallback do Init)
        IF !EMPTY(loc_cGrupo + loc_cConta)
            loc_cChave = loc_cEmpresa + PADR(loc_cGrupo, 10) + PADR(loc_cConta, 10)
        ELSE
            loc_cChave = loc_cEmpresa + PADR(THIS.this_cGrupoEstPadrao, 10) + ;
                PADR(THIS.this_cContaEstPadrao, 10)
        ENDIF

        *-- Produtos da faixa informada
        IF USED("crSigCdPro")
            USE IN crSigCdPro
        ENDIF
        loc_cSQL = "SELECT CPros, DPros, CUnis, ClFiscals, AliqIpis FROM SigCdPro" + ;
            " WHERE CPros BETWEEN " + EscaparSQL(loc_cProdI) + ;
            " AND " + EscaparSQL(loc_cProdF) + ;
            " ORDER BY CPros"
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdPro")
        IF loc_nResultado < 1
            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdPro)")
            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdPro)"
            RETURN .F.
        ENDIF

        SELECT crSigCdPro
        loc_oBarra = CREATEOBJECT("fwprogressbar", "Processando Dados do Cursor...", RECCOUNT())
        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Show()
        ENDIF

        SCAN
            IF VARTYPE(loc_oBarra) = "O"
                loc_oBarra.Update(.T.)
            ENDIF

            *-- 1) Saldo de transporte - ultimo registro ANTES do periodo
            loc_tLimiteAnt = DATETIME(YEAR(loc_dDataI - 1), MONTH(loc_dDataI - 1), ;
                DAY(loc_dDataI - 1), 23, 59, 59)

            IF USED("crSigMvHst")
                USE IN crSigMvHst
            ENDIF
            loc_cSQL = "SELECT TOP 1 EmpGruEsts, Cpros, cIdChaves, Sqtds FROM SigMvHst" + ;
                " WHERE EmpGruEsts = " + EscaparSQL(loc_cChave) + ;
                " AND CPros = " + EscaparSQL(crSigCdPro.CPros) + ;
                " AND Datas < " + FormatarDataSQL(loc_tLimiteAnt) + ;
                " ORDER BY EmpGruEsts ASC, Cpros ASC, cIdChaves DESC"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvHst")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvHst)")
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvHst)"
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                RETURN .F.
            ENDIF

            SELECT crSigMvHst
            GO TOP
            IF !EOF("crSigMvHst")
                INSERT INTO TmpRelat (Ordem, Cpros, DPros, Datas, SQtds, Observa, Cunis, Ficha, ImpFicha) ;
                    VALUES (1, crSigMvHst.Cpros, crSigCdPro.DPros, loc_dDataI - 1, crSigMvHst.SQtds, ;
                        "Saldo de Transporte", crSigCdPro.Cunis, loc_nFicha, .F.)
            ENDIF

            *-- 2) Movimentos DENTRO do periodo
            loc_tDatFim = DATETIME(YEAR(loc_dDataF), MONTH(loc_dDataF), DAY(loc_dDataF), 23, 59, 59)

            IF USED("crSigMvHst")
                USE IN crSigMvHst
            ENDIF
            loc_cSQL = "SELECT EmpGruEsts, Cpros, cIdChaves, EmpOs, Dopes, Numes," + ;
                " UnitMeds, Qtds, Units, MoedMeds, Datas, Opers, SQtds FROM SigMvHst" + ;
                " WHERE EmpGruEsts = " + EscaparSQL(loc_cChave) + ;
                " AND CPros = " + EscaparSQL(crSigCdPro.CPros) + ;
                " AND Datas BETWEEN " + FormatarDataSQL(loc_dDataI) + ;
                " AND " + FormatarDataSQL(loc_tDatFim) + ;
                " ORDER BY EmpGruEsts, Cpros, cIdChaves"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvHst")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvHst)")
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvHst)"
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                RETURN .F.
            ENDIF

            SELECT crSigMvHst
            SCAN
                loc_cCFis    = ""
                loc_cSerie   = ""
                loc_cEspecie = ""
                loc_cNota    = ""

                *-- Documento (EmpOs+Dopes+Numes) que originou o movimento
                loc_cEdn = PADR(crSigMvHst.EmpOs, 3) + PADR(crSigMvHst.Dopes, 20) + STR(crSigMvHst.Numes, 6)

                IF USED("crSigMvCab")
                    USE IN crSigMvCab
                ENDIF
                loc_cSQL = "SELECT Emps, Dopes, Numes, Notas FROM SigMvCab" + ;
                    " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvCab")
                IF loc_nResultado < 0
                    MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvCab)")
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvCab)"
                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Release()
                    ENDIF
                    RETURN .F.
                ENDIF

                SELECT crSigMvCab
                GO TOP
                IF !EOF("crSigMvCab")
                    IF !EMPTY(crSigMvCab.Notas)
                        loc_cNota = crSigMvCab.Notas
                    ELSE
                        *-- Operacao com subnivel: busca a Nota Fiscal do subnivel
                        loc_cEdn = PADR(crSigMvCab.Emps, 3) + PADR(crSigMvCab.Dopes, 20) + STR(crSigMvCab.Numes, 6)

                        IF USED("crSigMvPec")
                            USE IN crSigMvPec
                        ENDIF
                        loc_cSQL = "SELECT Codigos, Numes FROM SigMvPec" + ;
                            " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvPec")
                        IF loc_nResultado < 0
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvPec)")
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvPec)"
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Release()
                            ENDIF
                            RETURN .F.
                        ENDIF

                        loc_nNdp = INT(VAL(SUBSTR(crSigMvPec.Codigos, 1, 4)))

                        IF USED("crSigCdOpe")
                            USE IN crSigCdOpe
                        ENDIF
                        loc_cSQL = "SELECT Dopes FROM SigCdOpe WHERE NDopes = " + FormatarNumeroSQL(loc_nNdp, 0)
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdOpe")
                        IF loc_nResultado < 0
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdOpe)")
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdOpe)"
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Release()
                            ENDIF
                            RETURN .F.
                        ENDIF

                        loc_cEdn = PADR(crSigMvCab.Emps, 3) + PADR(crSigCdOpe.Dopes, 20) + ;
                            STR(VAL(SUBSTR(STR(crSigMvPec.Numes, 10), 5)), 6)

                        IF USED("crSigMvCab")
                            USE IN crSigMvCab
                        ENDIF
                        loc_cSQL = "SELECT Emps, Dopes, Numes, Notas FROM SigMvCab" + ;
                            " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvCab")
                        IF loc_nResultado < 0
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvCab)")
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvCab)"
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Release()
                            ENDIF
                            RETURN .F.
                        ENDIF

                        loc_cNota = crSigMvCab.Notas
                    ENDIF
                ENDIF

                IF !EMPTY(loc_cNota)
                    loc_cEdn = PADR(crSigMvCab.Emps, 3) + PADR(crSigMvCab.Dopes, 20) + STR(crSigMvCab.Numes, 6)

                    IF USED("crSigMvNfi")
                        USE IN crSigMvNfi
                    ENDIF
                    loc_cSQL = "SELECT Cfis, Series, EspecieNfs FROM SigMvNfi" + ;
                        " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvNfi")
                    IF loc_nResultado < 0
                        MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvNfi)")
                        THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvNfi)"
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Release()
                        ENDIF
                        RETURN .F.
                    ENDIF

                    SELECT crSigMvNfi
                    IF !EOF("crSigMvNfi")
                        loc_cCFis    = crSigMvNfi.CFis
                        loc_cSerie   = crSigMvNfi.Series
                        loc_cEspecie = crSigMvNfi.EspecieNfs
                    ENDIF
                ELSE
                    IF USED("crSigCdOpe")
                        USE IN crSigCdOpe
                    ENDIF
                    loc_cSQL = "SELECT Dopes, Abrevs FROM SigCdOpe WHERE Dopes = " + ;
                        EscaparSQL(crSigMvHst.Dopes)
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdOpe")
                    IF loc_nResultado < 0
                        MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdOpe)")
                        THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdOpe)"
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Release()
                        ENDIF
                        RETURN .F.
                    ENDIF

                    SELECT crSigCdOpe
                    IF !EOF("crSigCdOpe")
                        loc_cCFis    = ""
                        loc_cSerie   = ""
                        loc_cEspecie = crSigCdOpe.Abrevs
                        loc_cNota    = STR(crSigMvCab.Numes, 6)
                    ELSE
                        loc_cCFis    = ""
                        loc_cSerie   = ""
                        loc_cEspecie = SUBSTR(crSigMvHst.Dopes, 1, 2)
                        loc_cNota    = STR(crSigMvHst.Numes, 6)
                    ENDIF
                ENDIF

                loc_nTotal = crSigMvHst.UnitMeds * crSigMvHst.Qtds
                loc_nTotCi = crSigMvHst.Units * crSigMvHst.Qtds
                loc_nTotal = loc_nTotal * THIS.CarregarCambio(crSigMvHst.MoedMeds, crSigMvHst.Datas)
                loc_nIpi   = 0

                IF USED("crSigCdCfo")
                    USE IN crSigCdCfo
                ENDIF
                loc_cSQL = "SELECT Codigos, Ipis, Ndigitos FROM SigCdCfo WHERE Codigos = " + ;
                    EscaparSQL(loc_cCFis)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdCfo")
                IF loc_nResultado < 0
                    MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdCfo)")
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdCfo)"
                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Release()
                    ENDIF
                    RETURN .F.
                ENDIF

                SELECT crSigCdCfo
                IF !EOF("crSigCdCfo") AND crSigCdCfo.Ipis == "S"
                    IF USED("crSigCdClf")
                        USE IN crSigCdClf
                    ENDIF
                    loc_cSQL = "SELECT Codigos, AIpis FROM SigCdClf WHERE Codigos = " + ;
                        EscaparSQL(crSigCdPro.ClFiscals)
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdClf")
                    IF loc_nResultado < 0
                        MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdClf)")
                        THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdClf)"
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Release()
                        ENDIF
                        RETURN .F.
                    ENDIF

                    SELECT crSigCdClf
                    IF !EOF("crSigCdClf")
                        loc_nIpi = loc_nTotCi * IIF(crSigCdPro.AliqIpis > 0, crSigCdPro.AliqIpis, crSigCdClf.AIpis) / 100
                    ENDIF
                ENDIF
                loc_nDig = crSigCdCfo.Ndigitos

                INSERT INTO TmpRelat (Ordem, Cpros, DPros, Datas, Qtds, Opers, SQtds, Notas, CFis, ;
                        Series, Valor, CUnis, Ficha, IPI, ImpFicha, Especie) ;
                    VALUES (2, crSigMvHst.Cpros, crSigCdPro.DPros, crSigMvHst.Datas, crSigMvHst.Qtds, ;
                        crSigMvHst.Opers, crSigMvHst.SQtds, loc_cNota, ;
                        LEFT(loc_cCFis, IIF(loc_nDig < 5, 5, loc_nDig)), loc_cSerie, ;
                        loc_nTotal, crSigCdPro.CUnis, loc_nFicha, loc_nIpi, .F., loc_cEspecie)

                SELECT crSigMvHst
            ENDSCAN

            SELECT crSigCdPro
        ENDSCAN

        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Complete(.T.)
            loc_oBarra.Release()
        ENDIF

        SELECT TmpRelat
        GO TOP

        *-- Cursor-empty guard (Pattern #167 auto): sem esse guard, loc_lSucesso=.T.
        *   com TmpRelat vazio faria REPORT FORM renderizar preview branco
        *   sem mensagem para o usuario (BtnVisualizarClick espera .F.+MsgErro).
        IF RECCOUNT("TmpRelat") = 0
            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
            loc_lSucesso = .F.
        ELSE
            loc_lSucesso = .T.
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * CarregarCambio - Retorna cotacao da moeda na data informada.
    * Equivalente a fBuscarCotacao(moeda, data, poDataMgr) do legado (nao
    * portado). Usa cursores crSigCdCot + crSigCdMoe, carregados sob demanda.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarCambio(par_cMoeda, par_dData)
        LOCAL loc_nCotacao, loc_cMoeda, loc_dData, loc_cSQL, loc_nResultado, loc_oErro
        loc_nCotacao = 0
        loc_cMoeda   = ALLTRIM(par_cMoeda)
        loc_dData    = IIF(EMPTY(par_dData), DATE(), par_dData)

        IF EMPTY(loc_cMoeda)
            RETURN 1
        ENDIF

        TRY
            IF !USED("crSigCdMoe")
                loc_cSQL = "SELECT CMoes, Cotas FROM SigCdMoe"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdMoe")
                IF loc_nResultado > 0
                    SELECT crSigCdMoe
                    INDEX ON CMoes TAG CMoes
                ENDIF
            ENDIF

            IF !USED("crSigCdCot")
                loc_cSQL = "SELECT CMoes, Datas, Valos FROM SigCdCot"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdCot")
                IF loc_nResultado > 0
                    SELECT crSigCdCot
                    INDEX ON CMoes + DTOS(Datas) TAG CMoeData
                ENDIF
            ENDIF

            IF USED("crSigCdMoe")
                SELECT crSigCdMoe
                SET ORDER TO CMoes
                IF SEEK(loc_cMoeda) AND crSigCdMoe.Cotas <> 0
                    IF USED("crSigCdCot")
                        SELECT crSigCdCot
                        SET ORDER TO CMoeData DESCENDING
                        SET NEAR ON
                        SEEK loc_cMoeda + DTOS(loc_dData)
                        SET NEAR OFF
                        IF !EOF() AND ALLTRIM(crSigCdCot.CMoes) = loc_cMoeda
                            loc_nCotacao = crSigCdCot.Valos
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            SET NEAR OFF
        ENDTRY

        RETURN IIF(loc_nCotacao = 0, 1, loc_nCotacao)
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela
    *--------------------------------------------------------------------------
    FUNCTION Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PREVIEW")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio com dialogo de selecao de impressora
    *--------------------------------------------------------------------------
    FUNCTION Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER_PROMPT")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio para arquivo ASCII (.xls)
    * Nota: o legado mantem este botao (DocExcel) Enabled=.F./Visible=.F. no
    * SigReM3s.SCX - o metodo existe por completude/consistencia com o
    * restante dos BOs REPORT, mas nao e exposto na tela (fidelidade PILAR 1).
    *--------------------------------------------------------------------------
    FUNCTION GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "SigReM3s_" + ;
                        STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                    THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "ASCII", loc_cArquivo)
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
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a mensagem do ultimo erro ocorrido
    *--------------------------------------------------------------------------
    FUNCTION ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDFUNC

    *--------------------------------------------------------------------------
    * Destroy - Fecha todos os cursores abertos pelo relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_aCursores, loc_nI
        loc_aCursores = "SigCdEmp,TmpRelat,crSigCdPro,crSigMvHst,crSigMvCab," + ;
            "crSigMvPec,crSigCdOpe,crSigMvNfi,crSigCdCfo,crSigCdClf," + ;
            "crSigCdCot,crSigCdMoe"
        FOR loc_nI = 1 TO GETWORDCOUNT(loc_aCursores, ",")
            IF USED(GETWORDNUM(loc_aCursores, loc_nI, ","))
                USE IN (GETWORDNUM(loc_aCursores, loc_nI, ","))
            ENDIF
        ENDFOR
        DODEFAULT()
    ENDPROC


    *--------------------------------------------------------------------------
    * Visualizar - Exibe relatorio em preview na tela (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        PREVIEW NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime relatorio com dialogo de impressora (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO PRINTER PROMPT NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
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
                    loc_cArquivo = SYS(5) + CURDIR() + "sigrem3s_" + ;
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

