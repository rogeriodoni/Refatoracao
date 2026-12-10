# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06b_testeAutomatico
- Tentativa: 1/10
- Mensagem: Testes automaticos: 89% < 100%. Falhas: Teste 'BtnIncluirNavegacao': Function argument value, type, or count is invalid. | Detalhes: Linha: 3328, Proc: habilitarcampos

## CONTEXTO DO ERRO

### LOG DA ETAPA (06b_testeAutomatico):
[2026-12-10 04:49:11] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-10 04:49:11] [INFO] Config FPW: (nao fornecido)
[2026-12-10 04:49:11] [INFO] Script PRG: C:\4c\projeto\app\utils\TesteAutomatico.prg
[2026-12-10 04:49:11] [INFO] Timeout: 300 segundos
[2026-12-10 04:49:11] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_lxhsblyp.prg
[2026-12-10 04:49:11] [INFO] Conteudo do wrapper:
[2026-12-10 04:49:11] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\projeto\app\utils\TesteAutomatico.prg
* Parameters: 'FormSigMlMlm', 'C:\4c\tasks\task860', 'CRUD'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\projeto\app\utils\TesteAutomatico" WITH 'FormSigMlMlm', 'C:\4c\tasks\task860', 'CRUD'
QUIT

[2026-12-10 04:49:11] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_lxhsblyp.prg
[2026-12-10 04:49:11] [INFO] VFP output esperado em: C:\4c\tasks\task860\vfp_output.txt
[2026-12-10 04:49:11] [INFO] Executando Visual FoxPro 9...
[2026-12-10 04:49:11] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_lxhsblyp.prg
[2026-12-10 04:49:11] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_lxhsblyp.prg
[2026-12-10 04:49:11] [INFO] Timeout configurado: 300 segundos
[2026-12-10 04:49:12] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-10 04:49:12] [INFO] VFP9 finalizado em 0.6230286 segundos
[2026-12-10 04:49:12] [INFO] Exit Code: 
[2026-12-10 04:49:12] [INFO] 
[2026-12-10 04:49:12] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-10 04:49:12] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_lxhsblyp.prg
[2026-12-10 04:49:12] [INFO] 
[2026-12-10 04:49:12] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-10 04:49:12] [INFO] * Auto-generated wrapper for parameters
[2026-12-10 04:49:12] [INFO] * Script: C:\4c\projeto\app\utils\TesteAutomatico.prg
[2026-12-10 04:49:12] [INFO] * Parameters: 'FormSigMlMlm', 'C:\4c\tasks\task860', 'CRUD'
[2026-12-10 04:49:12] [INFO] 
[2026-12-10 04:49:12] [INFO] * Anti-dialog protections for unattended execution
[2026-12-10 04:49:12] [INFO] SET SAFETY OFF
[2026-12-10 04:49:12] [INFO] SET RESOURCE OFF
[2026-12-10 04:49:12] [INFO] SET TALK OFF
[2026-12-10 04:49:12] [INFO] SET NOTIFY OFF
[2026-12-10 04:49:12] [INFO] SYS(2335, 0)
[2026-12-10 04:49:12] [INFO] 
[2026-12-10 04:49:12] [INFO] DO "C:\4c\projeto\app\utils\TesteAutomatico" WITH 'FormSigMlMlm', 'C:\4c\tasks\task860', 'CRUD'
[2026-12-10 04:49:12] [INFO] QUIT
[2026-12-10 04:49:12] [INFO] 
[2026-12-10 04:49:12] [INFO] === Fim do Wrapper.prg ===
[2026-12-10 04:49:12] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)


### RESULTADO DOS TESTES (teste_resultado.json):
{
  "formClass": "FormSigMlMlm",
  "timestamp": "20261210044912",
  "testes": [
    {
      "nome": "Instanciacao",
      "passou": true,
      "erro": "",
      "detalhes": "Objeto criado com sucesso"
    },
    {
      "nome": "CarregarLista",
      "passou": true,
      "erro": "",
      "detalhes": "0 registros em cursor_4c_Dados"
    },
    {
      "nome": "ModoIncluir",
      "passou": true,
      "erro": "",
      "detalhes": "Page2 ativada com sucesso"
    },
    {
      "nome": "ModoVisualizar",
      "passou": true,
      "erro": "",
      "detalhes": "Modo VISUALIZAR configurado"
    },
    {
      "nome": "BtnIncluirNavegacao",
      "passou": false,
      "erro": "Function argument value, type, or count is invalid.",
      "detalhes": "Linha: 3328, Proc: habilitarcampos"
    },
    {
      "nome": "BtnEncerrarExiste",
      "passou": true,
      "erro": "",
      "detalhes": "Metodo BtnEncerrarClick encontrado"
    },
    {
      "nome": "GridTemDados",
      "passou": true,
      "erro": "",
      "detalhes": "Teste pulado (gb_4c_ValidandoUI = .T., sem conexao ao banco)"
    },
    {
      "nome": "LookupMetodosExistem",
      "passou": true,
      "erro": "",
      "detalhes": "AbrirLookup: 2 (ABRIRLOOKUPCAMPO, ABRIRLOOKUPCANONICO) | KeyPress handlers: 1 (KEYPRESS)"
    },
    {
      "nome": "Fechar",
      "passou": true,
      "erro": "",
      "detalhes": "Formulario fechado com sucesso"
    }
  ],
  "resumo": {
    "total": 9,
    "passou": 8,
    "falhou": 1,
    "percentual": 89
  }
}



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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigMlMlm.prg):
*==============================================================================
* FormSigMlMlm.prg - Formulario de Selecao de Filtro de Mailing
* Migrado de: SIGMLMLM.SCX (frmcadastro)
*==============================================================================

DEFINE CLASS FormSigMlMlm AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Sele" + CHR(231) + CHR(227) + "o de Filtro de Mailing"
    AutoCenter  = .T.
    ShowWindow  = 1
    WindowType  = 1
    ControlBox  = .F.
    TitleBar    = 0
    Themes      = .F.
    BorderStyle = 2

    *-- Propriedades de estado
    this_oBusinessObject = .NULL.
    this_cModoAtual      = "LISTA"
    this_lEmLookup       = .F.

    *===========================================================================
    * Init - Inicializa o formulario
    * REGRA CRITICA: Apenas RETURN DODEFAULT()
    * FormBase.Init() ja chama InicializarForm() - NAO duplicar a chamada!
    *===========================================================================
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *===========================================================================
    * InicializarForm - Configura estrutura completa
    * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
    *===========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigMlMlmBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SigMlMlmBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigMlMlm.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSigMlMlm:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigMlMlm.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
    * Top=-29 para esconder abas; controles compensam +29 no Top
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.AddObject("pgf_4c_Paginas", "PageFrame")

        WITH THIS.pgf_4c_Paginas
            .PageCount = 2
            .Top       = -29
            .Left      = 0
            .Width     = THIS.Width
            .Height    = THIS.Height + 29
            .Tabs      = .F.
            .Visible   = .T.

            .Page1.Caption   = "Lista"
            .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
            .Page1.BackColor = RGB(255, 255, 255)

            .Page2.Caption   = "Dados"
            .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
            .Page2.BackColor = RGB(255, 255, 255)
        ENDWITH

        THIS.ConfigurarPaginaLista()
        THIS.ConfigurarPaginaDados()
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaLista - Estrutura completa da Page1 (Lista)
    * Grid + Container Botoes CRUD (Grupo_op) + Container Saida (Grupo_Saida)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado) - PRIMEIRO AddObject da pagina
        *-- Top=29 (0+29 compensacao PageFrame)
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top         = 29
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.

            .AddObject("lbl_4c_Sombra", "Label")
            WITH .lbl_4c_Sombra
                .Caption   = THIS.Caption
                .Top       = 15
                .Left      = 10
                .Width     = THIS.Width
                .Height    = 40
                .FontName  = "Tahoma"
                .FontSize  = 16
                .FontBold  = .T.
                .ForeColor = RGB(0, 0, 0)
                .BackStyle = 0
                .AutoSize  = .F.
                .Visible   = .T.
            ENDWITH

            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Caption   = THIS.Caption
                .Top       = 18
                .Left      = 10
                .Width     = THIS.Width
                .Height    = 46
                .FontName  = "Tahoma"
                .FontSize  = 16
                .FontBold  = .T.
                .ForeColor = RGB(255, 255, 255)
                .BackStyle = 0
                .AutoSize  = .F.
                .Visible   = .T.
            ENDWITH
        ENDWITH

        *-- Container Botoes CRUD (Grupo_op no legado: Left=534, Top=1, Width=389, Height=85)
        *-- Canonico: Left=542, Top=29 (0+29 compensacao), Width=390, Height=85
        loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
        WITH loc_oPagina.cnt_4c_Botoes
            .Top         = 29
            .Left        = 542
            .Width       = 390
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Incluir (legado: Inserir, Left=5)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Incluir", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir
            .Caption         = "Incluir"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")

        *-- Botao Visualizar (legado: Consultar, Left=81)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
            .Caption         = "Visualizar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")

        *-- Botao Alterar (legado: Alterar, Left=157)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
            .Caption         = "Alterar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 155
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")

        *-- Botao Excluir (legado: Excluir, Left=233)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
            .Caption         = "Excluir"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 230
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")

        *-- Botao Buscar (legado: Procurar, Left=309)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
            .Caption         = "Buscar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 305
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")

        *-- Container Saida - PADRAO CANONICO (prevalece sobre legado - CLAUDE.md regra #10)
        *-- Legado: Grupo_Saida.Left=914, Top=1, Width=85. Canonico: Left=917, Top=29, Width=90
        loc_oPagina.AddObject("cnt_4c_Saida", "Container")
        WITH loc_oPagina.cnt_4c_Saida
            .Top         = 29
            .Left        = 917
            .Width       = 90
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Encerrar (legado: SAIR) - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
        loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")

        *-- Grid de listagem (legado: Grade - Top=120, Left=23, Width=938, Height=470)
        *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
        *-- Width=880: nao sobrepoe cnt_4c_Saida (Left=917), margem de 11px
        loc_oPagina.AddObject("grd_4c_Dados", "Grid")
        *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
        loc_oPagina.grd_4c_Dados.ColumnCount = 5
        WITH loc_oPagina.grd_4c_Dados
            .Top                = 117
            .Left               = 26
            .Width              = 880
            .Height             = 498
            .FontName           = "Verdana"
            .FontSize           = 8
            .ForeColor          = RGB(90, 90, 90)
            .BackColor          = RGB(255, 255, 255)
            .GridLineColor      = RGB(238, 238, 238)
            .HighlightBackColor = RGB(255, 255, 255)
            .HighlightForeColor = RGB(15, 41, 104)
            .HighlightStyle     = 2
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .RowHeight          = 16
            .ScrollBars         = 2
            .GridLines          = 3
            .Visible            = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.grd_4c_Dados, "DblClick", THIS, "BtnVisualizarClick")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * CarregarLista - Carrega dados no grid da Page1
    * Colunas EXATAS do legado (.pfSqlTabela(1).pColuna em SIGMLMLM.Init):
    * Codigos(80), Descs(220), UsuIns(80), DatIns(80), nRegis(80)
    * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
    * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            IF !THIS.this_oBusinessObject.Buscar("")
                loc_lResultado = .F.
            ELSE
                loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Dados

                *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH per Problema 36)
                loc_oGrid.ColumnCount = 5
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.codigos"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.usuins"
                loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.datins"
                loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.nregis"

                loc_oGrid.Column1.Width = 80
                loc_oGrid.Column2.Width = 220
                loc_oGrid.Column3.Width = 80
                loc_oGrid.Column4.Width = 80
                loc_oGrid.Column5.Width = 80

                *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
                loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
                loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
                loc_oGrid.Column3.Header1.Caption = "Usu" + CHR(225) + "rio"
                loc_oGrid.Column4.Header1.Caption = "Data Entrada"
                loc_oGrid.Column5.Header1.Caption = "N" + CHR(186) + " Registros"

                THIS.FormatarGridLista(loc_oGrid)
                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigMlMlm.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
    * Ao voltar para Page1, recarrega a lista
    *===========================================================================
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
                MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + TRANSFORM(par_nPagina))
            ELSE
                THIS.pgf_4c_Paginas.ActivePage = par_nPagina

                IF par_nPagina = 1
                    THIS.this_cModoAtual = "LISTA"
                    THIS.CarregarLista()
                ENDIF

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
                "FormSigMlMlm.AlternarPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
    *===========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        TRY
            WITH par_oGrid
                .FontName = "Verdana"
                .FontSize = 8
            ENDWITH
        CATCH TO loException
            MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
                "FormSigMlMlm.FormatarGridLista")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Estrutura base da Page2 (Dados)
    * Campos e lookups serao adicionados nas Fases 5-6
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Cabecalho cinza (identico ao da pagina Lista) - PRIMEIRO AddObject da pagina
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top         = 29
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.

            .AddObject("lbl_4c_Sombra", "Label")
            WITH .lbl_4c_Sombra
                .Caption   = THIS.Caption
                .Top       = 15
                .Left      = 10
                .Width     = THIS.Width
                .Height    = 40
                .FontName  = "Tahoma"
                .FontSize  = 16
                .FontBold  = .T.
                .ForeColor = RGB(0, 0, 0)
                .BackStyle = 0
                .AutoSize  = .F.
                .Visible   = .T.
            ENDWITH

            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Caption   = THIS.Caption
                .Top       = 18
                .Left      = 10
                .Width     = THIS.Width
                .Height    = 46
                .FontName  = "Tahoma"
                .FontSize  = 16
                .FontBold  = .T.
                .ForeColor = RGB(255, 255, 255)
                .BackStyle = 0
                .AutoSize  = .F.
                .Visible   = .T.
            ENDWITH
        ENDWITH

        *-- Container BotoesAcao (Grupo_Salva no legado)
        *-- Canonico: Top=33, Left=842, Width=160, Height=85
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 33
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle = 1
            .BackColor   = RGB(255, 255, 255)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            .Caption         = "Confirmar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")

        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")

        *-- ===================================================================
        *-- CAMPOS PRINCIPAIS - FASE 5/8 (PARTE 1 de 2)
        *-- OFFSET = +90 em relacao ao Top do SCX legado: +29 (compensacao
        *-- PageFrame.Top=-29, regra #1) + 61 para nao ficar sob a faixa do
        *-- cabecalho (Top 29..109), que o legado NAO tinha em Pagina.Dados e
        *-- foi adicionada por padronizacao (regra #11). Comentarios "legado
        *-- Top=NN" mostram o valor ORIGINAL do dump SIGMLMLM_form_codigo_fonte.txt.
        *-- ===================================================================

        *-- Linha superior: Total / Codigo / Descricao (legado Top=30/34)
        loc_oPagina.AddObject("lbl_4c_Total", "Label")
        WITH loc_oPagina.lbl_4c_Total
            .Caption   = "Total :"
            .Top       = 124
            .Left      = 566
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Regs", "TextBox")
        WITH loc_oPagina.txt_4c_Regs
            .Top               = 120
            .Left              = 607
            .Width             = 66
            .FontBold          = .T.
            .Enabled           = .F.
            .InputMask         = "99999999"
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_Codigo", "Label")
        WITH loc_oPagina.lbl_4c_Codigo
            .Caption   = "C" + CHR(243) + "digo :"
            .Top       = 124
            .Left      = 119
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Codigo", "TextBox")
        WITH loc_oPagina.txt_4c_Codigo
            .Top               = 120
            .Left              = 175
            .Width             = 80
            .FontBold          = .T.
            .Enabled           = .F.
            .Format            = "K!"
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_Descricao", "Label")
        WITH loc_oPagina.lbl_4c_Descricao
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o :"
            .Top       = 124
            .Left      = 267
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
        WITH loc_oPagina.txt_4c_Descricao
            .Top               = 120
            .Left              = 335
            .Width             = 220
            .Format            = "K!"
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        *-- Linha divisoria (legado Top=64)
        loc_oPagina.AddObject("shp_4c_Divisor", "Shape")
        WITH loc_oPagina.shp_4c_Divisor
            .Top         = 154
            .Left        = 8
            .Width       = 708
            .Height      = 1
            .BackStyle   = 0
            .BorderColor = RGB(90, 90, 90)
            .Visible     = .T.
        ENDWITH

        *-- Grupo 1: Empresa (legado Top=75/79)
        loc_oPagina.AddObject("lbl_4c_Empresa", "Label")
        WITH loc_oPagina.lbl_4c_Empresa
            .Caption   = "Empresa :"
            .Top       = 169
            .Left      = 87
            .Width     = 50
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Empresa", "CheckBox")
        WITH loc_oPagina.chk_4c_Empresa
            .Top       = 169
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Empresa, "Click", THIS, "ChkEmpresaClick")

        loc_oPagina.AddObject("txt_4c_CodEmpresa", "TextBox")
        WITH loc_oPagina.txt_4c_CodEmpresa
            .Top               = 165
            .Left              = 159
            .Width             = 31
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Empresa", "TextBox")
        WITH loc_oPagina.txt_4c_Empresa
            .Top               = 165
            .Left              = 192
            .Width             = 290
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
            .MaxLength   = 3
        ENDWITH

        *-- Grupo 2: Grupo de Contas (legado Top=100/104)
        loc_oPagina.AddObject("lbl_4c_GrupoContas", "Label")
        WITH loc_oPagina.lbl_4c_GrupoContas
            .Caption   = "Grupo de Contas :"
            .Top       = 194
            .Left      = 47
            .Width     = 90
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Cadastro", "CheckBox")
        WITH loc_oPagina.chk_4c_Cadastro
            .Top       = 194
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Cadastro, "Click", THIS, "ChkCadastroClick")

        loc_oPagina.AddObject("txt_4c_Cadastro", "TextBox")
        WITH loc_oPagina.txt_4c_Cadastro
            .Top               = 190
            .Left              = 159
            .Width             = 80
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_Cadastro, "LostFocus", THIS, "ValidarCadastro")

        *-- Grupo 3: Representante (legado Top=125/129)
        loc_oPagina.AddObject("lbl_4c_Representante", "Label")
        WITH loc_oPagina.lbl_4c_Representante
            .Caption   = "Representante :"
            .Top       = 219
            .Left      = 56
            .Width     = 81
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Vendedor", "CheckBox")
        WITH loc_oPagina.chk_4c_Vendedor
            .Top       = 219
            .Left      = 139
            .Width     = 19
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Vendedor, "Click", THIS, "ChkVendedorClick")

        loc_oPagina.AddObject("txt_4c_Vendedor", "TextBox")
        WITH loc_oPagina.txt_4c_Vendedor
            .Top               = 215
            .Left              = 159
            .Width             = 80
            .FontName          = "Courier New"
            .Enabled           = .F.
            .Margin            = 2
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        *-- Grupo 4: Classificacao (legado Top=150/154)
        loc_oPagina.AddObject("lbl_4c_Classificacao", "Label")
        WITH loc_oPagina.lbl_4c_Classificacao
            .Caption   = "Classifica" + CHR(231) + CHR(227) + "o :"
            .Top       = 244
            .Left      = 67
            .Width     = 70
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Classificacao", "CheckBox")
        WITH loc_oPagina.chk_4c_Classificacao
            .Top       = 244
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Classificacao, "Click", THIS, "ChkClassificacaoClick")

        loc_oPagina.AddObject("txt_4c_ClassificaI", "TextBox")
        WITH loc_oPagina.txt_4c_ClassificaI
            .Top               = 240
            .Left              = 159
            .Width             = 80
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_ClassificaI, "LostFocus", THIS, "ValidarClassificaI")

        loc_oPagina.AddObject("lbl_4c_ClassificacaoAte", "Label")
        WITH loc_oPagina.lbl_4c_ClassificacaoAte
            .Caption   = "at" + CHR(233)
            .Top       = 244
            .Left      = 249
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_ClassificaF", "TextBox")
        WITH loc_oPagina.txt_4c_ClassificaF
            .Top               = 240
            .Left              = 278
            .Width             = 81
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_ClassificaF, "LostFocus", THIS, "ValidarClassificaF")

        *-- Grupo 5: Profissao (legado Top=175/179)
        loc_oPagina.AddObject("lbl_4c_Profissao", "Label")
        WITH loc_oPagina.lbl_4c_Profissao
            .Caption   = "Profiss" + CHR(227) + "o :"
            .Top       = 269
            .Left      = 84
            .Width     = 53
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Profissao", "CheckBox")
        WITH loc_oPagina.chk_4c_Profissao
            .Top       = 269
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Profissao, "Click", THIS, "ChkProfissaoClick")

        loc_oPagina.AddObject("txt_4c_Profissao", "TextBox")
        WITH loc_oPagina.txt_4c_Profissao
            .Top               = 265
            .Left              = 159
            .Width             = 200
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        *-- Grupo 6: Situacao da Conta (legado Top=200/204)
        loc_oPagina.AddObject("lbl_4c_Situacao", "Label")
        WITH loc_oPagina.lbl_4c_Situacao
            .Caption   = "Situa" + CHR(231) + CHR(227) + "o da Conta :"
            .Top       = 294
            .Left      = 40
            .Width     = 97
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Situacao", "CheckBox")
        WITH loc_oPagina.chk_4c_Situacao
            .Top       = 294
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Situacao, "Click", THIS, "ChkSituacaoClick")

        loc_oPagina.AddObject("txt_4c_Situacao", "TextBox")
        WITH loc_oPagina.txt_4c_Situacao
            .Top               = 290
            .Left              = 159
            .Width             = 31
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_Situacao, "LostFocus", THIS, "ValidarSituacao")

        loc_oPagina.AddObject("obj_4c_OpcaoSituacao", "OptionGroup")
        WITH loc_oPagina.obj_4c_OpcaoSituacao
            .ButtonCount = 2
            .BorderStyle = 0
            .BackStyle   = 0
            .Value       = 1
            .Top         = 290
            .Left        = 196
            .Width       = 130
            .Height      = 25
            .Enabled     = .T.
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.obj_4c_OpcaoSituacao.Buttons(1)
            .Caption   = "Igual"
            .BackStyle = 0
            .Value     = 1
            .Enabled   = .F.
            .Height    = 17
            .Left      = 1
            .Top       = 4
            .Width     = 47
            .ForeColor = RGB(36, 84, 155)
        ENDWITH
        WITH loc_oPagina.obj_4c_OpcaoSituacao.Buttons(2)
            .Caption   = "Diferente"
            .BackStyle = 0
            .Enabled   = .F.
            .Height    = 17
            .Left      = 58
            .Top       = 4
            .Width     = 69
            .ForeColor = RGB(36, 84, 155)
        ENDWITH

        *-- Grupo 7: Sexo (legado Top=225/229)
        loc_oPagina.AddObject("lbl_4c_Sexo", "Label")
        WITH loc_oPagina.lbl_4c_Sexo
            .Caption   = "Sexo :"
            .Top       = 319
            .Left      = 104
            .Width     = 33
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Sexo", "CheckBox")
        WITH loc_oPagina.chk_4c_Sexo
            .Top       = 319
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Sexo, "Click", THIS, "ChkSexoClick")

        loc_oPagina.AddObject("obj_4c_Sexo", "OptionGroup")
        WITH loc_oPagina.obj_4c_Sexo
            .ButtonCount = 2
            .BorderStyle = 0
            .BackStyle   = 0
            .Value       = 1
            .Top         = 315
            .Left        = 154
            .Width       = 153
            .Height      = 25
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.obj_4c_Sexo.Buttons(1)
            .Caption  = "Feminimo"
            .BackStyle = 0
            .Value    = 1
            .Enabled  = .F.
            .Height   = 15
            .Left     = 5
            .Top      = 5
            .Width    = 62
            .AutoSize = .T.
        ENDWITH
        WITH loc_oPagina.obj_4c_Sexo.Buttons(2)
            .Caption  = "Masculino"
            .BackStyle = 0
            .Enabled  = .F.
            .Height   = 15
            .Left     = 84
            .Top      = 5
            .Width    = 64
            .AutoSize = .T.
        ENDWITH

        *-- Grupo 8: Faixa de Nomes (legado Top=249/253)
        loc_oPagina.AddObject("lbl_4c_FaixaNomes", "Label")
        WITH loc_oPagina.lbl_4c_FaixaNomes
            .Caption   = "Faixa de Nomes :"
            .Top       = 343
            .Left      = 52
            .Width     = 85
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_FaixaNomes", "CheckBox")
        WITH loc_oPagina.chk_4c_FaixaNomes
            .Top       = 343
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_FaixaNomes, "Click", THIS, "ChkFaixaNomesClick")

        loc_oPagina.AddObject("txt_4c_FaixaNomesI", "TextBox")
        WITH loc_oPagina.txt_4c_FaixaNomesI
            .Top               = 339
            .Left              = 159
            .Width             = 150
            .FontName          = "Courier New"
            .Enabled           = .F.
            .Format            = "K"
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_FaixaNomesAte", "Label")
        WITH loc_oPagina.lbl_4c_FaixaNomesAte
            .Caption   = "at" + CHR(233)
            .Top       = 342
            .Left      = 317
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_FaixaNomesF", "TextBox")
        WITH loc_oPagina.txt_4c_FaixaNomesF
            .Top               = 339
            .Left              = 343
            .Width             = 150
            .FontName          = "Courier New"
            .Enabled           = .F.
            .Format            = "K"
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        *-- Grupo 9: Nomes (legado Top=274/278)
        loc_oPagina.AddObject("lbl_4c_Nomes", "Label")
        WITH loc_oPagina.lbl_4c_Nomes
            .Caption   = "Nomes :"
            .Top       = 368
            .Left      = 96
            .Width     = 41
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Nomes", "CheckBox")
        WITH loc_oPagina.chk_4c_Nomes
            .Top       = 368
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Nomes, "Click", THIS, "ChkNomesClick")

        loc_oPagina.AddObject("txt_4c_Nomes", "TextBox")
        WITH loc_oPagina.txt_4c_Nomes
            .Top               = 364
            .Left              = 159
            .Width             = 200
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        *-- Grupo 10: Razao Social (legado Top=299/303)
        loc_oPagina.AddObject("lbl_4c_RazaoSocial", "Label")
        WITH loc_oPagina.lbl_4c_RazaoSocial
            .Caption   = "Raz" + CHR(227) + "o Social :"
            .Top       = 393
            .Left      = 68
            .Width     = 69
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_RazaoSocial", "CheckBox")
        WITH loc_oPagina.chk_4c_RazaoSocial
            .Top       = 393
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_RazaoSocial, "Click", THIS, "ChkRazaoSocialClick")

        loc_oPagina.AddObject("txt_4c_RazaoSocial", "TextBox")
        WITH loc_oPagina.txt_4c_RazaoSocial
            .Top               = 389
            .Left              = 159
            .Width             = 200
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        *-- Grupo 11: Pais (legado Top=349/353)
        loc_oPagina.AddObject("lbl_4c_Pais", "Label")
        WITH loc_oPagina.lbl_4c_Pais
            .Caption   = "Pa" + CHR(237) + "s :"
            .Top       = 443
            .Left      = 109
            .Width     = 28
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Pais", "CheckBox")
        WITH loc_oPagina.chk_4c_Pais
            .Top       = 443
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Pais, "Click", THIS, "ChkPaisClick")

        loc_oPagina.AddObject("txt_4c_Pais", "TextBox")
        WITH loc_oPagina.txt_4c_Pais
            .Top               = 439
            .Left              = 159
            .Width             = 200
            .FontName          = "Courier New"
            .Enabled           = .F.
            .Format            = "K!"
            .MaxLength         = 30
            .Margin            = 2
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        *-- Grupo 12: CEP (legado Top=373/374/378)
        loc_oPagina.AddObject("lbl_4c_Cep", "Label")
        WITH loc_oPagina.lbl_4c_Cep
            .Caption   = "CEP :"
            .Top       = 468
            .Left      = 109
            .Width     = 28
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Cep", "CheckBox")
        WITH loc_oPagina.chk_4c_Cep
            .Top       = 468
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Cep, "Click", THIS, "ChkCepClick")

        loc_oPagina.AddObject("txt_4c_CepI", "TextBox")
        WITH loc_oPagina.txt_4c_CepI
            .Top               = 464
            .Left              = 159
            .Width             = 80
            .FontName          = "Courier New"
            .Alignment         = 3
            .Enabled           = .F.
            .InputMask         = "99999"
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_CepAte", "Label")
        WITH loc_oPagina.lbl_4c_CepAte
            .Caption   = "at" + CHR(233)
            .Top       = 468
            .Left      = 249
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_CepF", "TextBox")
        WITH loc_oPagina.txt_4c_CepF
            .Top               = 464
            .Left              = 279
            .Width             = 80
            .FontName          = "Courier New"
            .Alignment         = 3
            .Enabled           = .F.
            .InputMask         = "99999"
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .BorderColor       = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_Cep", "OptionGroup")
        WITH loc_oPagina.obj_4c_Cep
            .ButtonCount = 2
            .BorderStyle = 0
            .BackStyle   = 0
            .Value       = 1
            .Top         = 463
            .Left        = 359
            .Width       = 232
            .Height      = 25
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.obj_4c_Cep.Buttons(1)
            .FontSize  = 8
            .Caption   = "Incluir em Branco"
            .BackStyle = 0
            .Value     = 1
            .Enabled   = .F.
            .Height    = 15
            .Left      = 5
            .Top       = 5
            .Width     = 100
            .AutoSize  = .T.
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oPagina.obj_4c_Cep.Buttons(2)
            .FontSize  = 8
            .Caption   = "Ignorar Brancos"
            .BackStyle = 0
            .Enabled   = .F.
            .Height    = 15
            .Left      = 132
            .Top       = 5
            .Width     = 95
            .AutoSize  = .T.
            .ForeColor = RGB(90, 90, 90)
        ENDWITH

        *-- Grupo 13: Bairro (legado Top=424/428)
        loc_oPagina.AddObject("lbl_4c_Bairro", "Label")
        WITH loc_oPagina.lbl_4c_Bairro
            .Caption   = "Bairro :"
            .Top       = 518
            .Left      = 100
            .Width     = 37
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Bairro", "CheckBox")
        WITH loc_oPagina.chk_4c_Bairro
            .Top       = 518
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Bairro, "Click", THIS, "ChkBairroClick")

        loc_oPagina.AddObject("txt_4c_Bairro", "TextBox")
        WITH loc_oPagina.txt_4c_Bairro
            .Top               = 514
            .Left              = 159
            .Width             = 200
            .FontName          = "Courier New"
            .Enabled           = .F.
            .Margin            = 2
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        *-- Grupo 14: Cidade (legado Top=449/452/453)
        loc_oPagina.AddObject("lbl_4c_Cidade", "Label")
        WITH loc_oPagina.lbl_4c_Cidade
            .Caption   = "Cidade :"
            .Top       = 542
            .Left      = 95
            .Width     = 42
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Cidade", "CheckBox")
        WITH loc_oPagina.chk_4c_Cidade
            .Top       = 543
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Cidade, "Click", THIS, "ChkCidadeClick")

        loc_oPagina.AddObject("txt_4c_Cidade", "TextBox")
        WITH loc_oPagina.txt_4c_Cidade
            .Top               = 539
            .Left              = 159
            .Width             = 200
            .FontName          = "Courier New"
            .Enabled           = .F.
            .Margin            = 2
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        *-- Grupo 15: Regiao (legado Top=399/403)
        loc_oPagina.AddObject("lbl_4c_Regiao", "Label")
        WITH loc_oPagina.lbl_4c_Regiao
            .Caption   = "Regi" + CHR(227) + "o :"
            .Top       = 493
            .Left      = 95
            .Width     = 42
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Regiao", "CheckBox")
        WITH loc_oPagina.chk_4c_Regiao
            .Top       = 493
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Regiao, "Click", THIS, "ChkRegiaoClick")

        loc_oPagina.AddObject("txt_4c_RegiaoI", "TextBox")
        WITH loc_oPagina.txt_4c_RegiaoI
            .Top               = 489
            .Left              = 159
            .Width             = 80
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_RegiaoI, "LostFocus", THIS, "ValidarRegiaoI")

        loc_oPagina.AddObject("lbl_4c_RegiaoAte", "Label")
        WITH loc_oPagina.lbl_4c_RegiaoAte
            .Caption   = "at" + CHR(233)
            .Top       = 493
            .Left      = 249
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_RegiaoF", "TextBox")
        WITH loc_oPagina.txt_4c_RegiaoF
            .Top               = 489
            .Left              = 279
            .Width             = 80
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .BorderColor       = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_RegiaoF, "LostFocus", THIS, "ValidarRegiaoF")

        *-- Grupo 16: UF / Estado (legado Top=474/478)
        loc_oPagina.AddObject("lbl_4c_Uf", "Label")
        WITH loc_oPagina.lbl_4c_Uf
            .Caption   = "UF :"
            .Top       = 568
            .Left      = 112
            .Width     = 22
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Uf", "CheckBox")
        WITH loc_oPagina.chk_4c_Uf
            .Top       = 568
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Uf, "Click", THIS, "ChkUfClick")

        loc_oPagina.AddObject("txt_4c_Uf", "TextBox")
        WITH loc_oPagina.txt_4c_Uf
            .Top               = 564
            .Left              = 159
            .Width             = 24
            .FontName          = "Courier New"
            .Enabled           = .F.
            .Margin            = 2
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_Uf, "LostFocus", THIS, "ValidarEstado")

        *-- Grupo 17: Idade (legado Top=497/499/503)
        loc_oPagina.AddObject("lbl_4c_Idade", "Label")
        WITH loc_oPagina.lbl_4c_Idade
            .Caption   = "Idade / Anos :"
            .Top       = 593
            .Left      = 66
            .Width     = 71
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Idade", "CheckBox")
        WITH loc_oPagina.chk_4c_Idade
            .Top       = 593
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Idade, "Click", THIS, "ChkIdadeClick")

        loc_oPagina.AddObject("txt_4c_IdadeI", "TextBox")
        WITH loc_oPagina.txt_4c_IdadeI
            .Top               = 589
            .Left              = 159
            .Width             = 55
            .Alignment         = 3
            .FontName          = "Courier New"
            .Enabled           = .F.
            .InputMask         = "999"
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_IdadeAte", "Label")
        WITH loc_oPagina.lbl_4c_IdadeAte
            .Caption   = "at" + CHR(233)
            .Top       = 593
            .Left      = 217
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_IdadeF", "TextBox")
        WITH loc_oPagina.txt_4c_IdadeF
            .Top               = 589
            .Left              = 241
            .Width             = 55
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_Idade", "OptionGroup")
        WITH loc_oPagina.obj_4c_Idade
            .ButtonCount = 3
            .BorderStyle = 0
            .BackStyle   = 0
            .Value       = 1
            .Top         = 587
            .Left        = 295
            .Width       = 217
            .Height      = 25
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.obj_4c_Idade.Buttons(1)
            .Caption  = "Cliente"
            .Value    = 1
            .Enabled  = .F.
            .Height   = 15
            .Left     = 5
            .Top      = 5
            .Width    = 51
            .AutoSize = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oPagina.obj_4c_Idade.Buttons(2)
            .Caption  = "C" + CHR(244) + "njuge"
            .Enabled  = .F.
            .Height   = 15
            .Left     = 69
            .Top      = 5
            .Width    = 58
            .AutoSize = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oPagina.obj_4c_Idade.Buttons(3)
            .Caption  = "Casamento"
            .Enabled  = .F.
            .Height   = 15
            .Left     = 140
            .Top      = 5
            .Width    = 72
            .AutoSize = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
        ENDWITH

        *-- Grupo 18: Aniversario (legado Top=523/524/528)
        loc_oPagina.AddObject("lbl_4c_Aniversario", "Label")
        WITH loc_oPagina.lbl_4c_Aniversario
            .Caption   = "Anivers" + CHR(225) + "rio :"
            .Top       = 618
            .Left      = 74
            .Width     = 63
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Aniversario", "CheckBox")
        WITH loc_oPagina.chk_4c_Aniversario
            .Top       = 618
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Aniversario, "Click", THIS, "ChkAniversarioClick")

        loc_oPagina.AddObject("txt_4c_AniversarioI", "TextBox")
        WITH loc_oPagina.txt_4c_AniversarioI
            .Top               = 614
            .Left              = 159
            .Width             = 55
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_AniversarioAte", "Label")
        WITH loc_oPagina.lbl_4c_AniversarioAte
            .Caption   = "at" + CHR(233)
            .Top       = 618
            .Left      = 217
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_AniversarioF", "TextBox")
        WITH loc_oPagina.txt_4c_AniversarioF
            .Top               = 614
            .Left              = 241
            .Width             = 55
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_Aniversario", "OptionGroup")
        WITH loc_oPagina.obj_4c_Aniversario
            .ButtonCount = 3
            .BorderStyle = 0
            .BackStyle   = 0
            .Value       = 1
            .Top         = 613
            .Left        = 295
            .Width       = 217
            .Height      = 25
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.obj_4c_Aniversario.Buttons(1)
            .Caption  = "Cliente"
            .Value    = 1
            .Enabled  = .F.
            .Height   = 15
            .Left     = 5
            .Top      = 5
            .Width    = 51
            .AutoSize = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oPagina.obj_4c_Aniversario.Buttons(2)
            .Caption  = "C" + CHR(244) + "njuge"
            .Enabled  = .F.
            .Height   = 15
            .Left     = 69
            .Top      = 5
            .Width    = 58
            .AutoSize = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oPagina.obj_4c_Aniversario.Buttons(3)
            .Caption  = "Casamento"
            .Enabled  = .F.
            .Height   = 15
            .Left     = 140
            .Top      = 5
            .Width    = 72
            .AutoSize = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
        ENDWITH

        *-- Grupo 19: Ultima Compra (legado Top=547/549/553)
        loc_oPagina.AddObject("lbl_4c_UltimaCompra", "Label")
        WITH loc_oPagina.lbl_4c_UltimaCompra
            .Caption   = CHR(218) + "ltima Compra :"
            .Top       = 643
            .Left      = 59
            .Width     = 78
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_UltimaCompra", "CheckBox")
        WITH loc_oPagina.chk_4c_UltimaCompra
            .Top       = 643
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_UltimaCompra, "Click", THIS, "ChkUltimaCompraClick")

        loc_oPagina.AddObject("txt_4c_UltimaCompra", "TextBox")
        WITH loc_oPagina.txt_4c_UltimaCompra
            .Top               = 639
            .Left              = 159
            .Width             = 80
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_UltimaCompra", "OptionGroup")
        WITH loc_oPagina.obj_4c_UltimaCompra
            .ButtonCount = 2
            .BorderStyle = 0
            .BackStyle   = 0
            .Value       = 1
            .Top         = 637
            .Left        = 239
            .Width       = 236
            .Height      = 25
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.obj_4c_UltimaCompra.Buttons(1)
            .Caption   = "Antes desta Data"
            .BackStyle = 0
            .Value     = 1
            .Enabled   = .F.
            .Height    = 15
            .Left      = 5
            .Top       = 5
            .Width     = 102
            .AutoSize  = .T.
            .ForeColor = RGB(255, 255, 255)
        ENDWITH
        WITH loc_oPagina.obj_4c_UltimaCompra.Buttons(2)
            .Caption   = "Depois desta Data"
            .BackStyle = 0
            .Enabled   = .F.
            .Height    = 15
            .Left      = 125
            .Top       = 5
            .Width     = 106
            .AutoSize  = .T.
            .ForeColor = RGB(255, 255, 255)
        ENDWITH

        *-- Grupo 20: Nome/Razao/Contato/Conjuge (OptionCli, legado Top=272) e Conjuge (legado Top=324/328)
        loc_oPagina.AddObject("obj_4c_TipoNome", "OptionGroup")
        WITH loc_oPagina.obj_4c_TipoNome
            .ButtonCount = 4
            .BorderStyle = 0
            .BackStyle   = 0
            .Value       = 1
            .Top         = 362
            .Left        = 359
            .Width       = 274
            .Height      = 27
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.obj_4c_TipoNome.Buttons(1)
            .Caption   = "Nome"
            .BackStyle = 0
            .Value     = 1
            .Height    = 17
            .Left      = 5
            .Style     = 0
            .Top       = 5
            .Width     = 67
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oPagina.obj_4c_TipoNome.Buttons(2)
            .Caption   = "Raz" + CHR(227) + "o"
            .BackStyle = 0
            .Height    = 17
            .Left      = 66
            .Style     = 0
            .Top       = 5
            .Width     = 67
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oPagina.obj_4c_TipoNome.Buttons(3)
            .Caption   = "Contato"
            .Height    = 17
            .Left      = 132
            .Style     = 0
            .Top       = 5
            .Width     = 67
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oPagina.obj_4c_TipoNome.Buttons(4)
            .Caption   = "C" + CHR(244) + "njuge"
            .Height    = 17
            .Left      = 202
            .Style     = 0
            .Top       = 5
            .Width     = 67
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Conjuge", "CheckBox")
        WITH loc_oPagina.chk_4c_Conjuge
            .Top       = 418
            .Left      = 139
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Conjuge, "Click", THIS, "ChkConjugeClick")

        loc_oPagina.AddObject("txt_4c_Conjuge", "TextBox")
        WITH loc_oPagina.txt_4c_Conjuge
            .Top               = 414
            .Left              = 159
            .Width             = 200
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_Conjuge", "Label")
        WITH loc_oPagina.lbl_4c_Conjuge
            .Caption   = "C" + CHR(244) + "njuge :"
            .Top       = 418
            .Left      = 88
            .Width     = 49
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Grupo 21: Endereco utilizado na mala direta (Opt_Endes, legado Top=348)
        loc_oPagina.AddObject("obj_4c_TipoEndereco", "OptionGroup")
        WITH loc_oPagina.obj_4c_TipoEndereco
            .ButtonCount = 2
            .BorderStyle = 0
            .BackStyle   = 0
            .Value       = 1
            .Top         = 438
            .Left        = 359
            .Width       = 193
            .Height      = 25
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.obj_4c_TipoEndereco.Buttons(1)
            .Caption   = "Endere" + CHR(231) + "o Principal"
            .BackStyle = 0
            .Value     = 1
            .Height    = 15
            .Left      = 5
            .Style     = 0
            .Top       = 5
            .Width     = 105
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oPagina.obj_4c_TipoEndereco.Buttons(2)
            .Caption   = "Entrega"
            .BackStyle = 0
            .Height    = 15
            .Left      = 132
            .Style     = 0
            .Top       = 5
            .Width     = 56
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH

        *-- Grupo 22: Endereco Iguais (Label26/OptEndIgual - OCULTOS no legado,
        *-- transcritos fieis com Visible=.F.)
        loc_oPagina.AddObject("lbl_4c_EnderecosIguais", "Label")
        WITH loc_oPagina.lbl_4c_EnderecosIguais
            .Caption   = "Endere" + CHR(231) + "os Iguais :"
            .Top       = 666
            .Left      = 28
            .Width     = 91
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .F.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_EnderecosIguais", "OptionGroup")
        WITH loc_oPagina.obj_4c_EnderecosIguais
            .ButtonCount = 3
            .BorderStyle = 0
            .BackStyle   = 0
            .Value       = 1
            .Top         = 661
            .Left        = 151
            .Width       = 375
            .Height      = 25
            .Visible     = .F.
        ENDWITH
        WITH loc_oPagina.obj_4c_EnderecosIguais.Buttons(1)
            .Caption   = "Manter Todos"
            .BackStyle = 0
            .Value     = 1
            .Height    = 15
            .Left      = 5
            .Style     = 0
            .Top       = 5
            .Width     = 84
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oPagina.obj_4c_EnderecosIguais.Buttons(2)
            .Caption   = "Apenas Mais Antigo"
            .BackStyle = 0
            .Height    = 15
            .Left      = 111
            .Style     = 0
            .Top       = 5
            .Width     = 112
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .ForeColor = RGB(90, 90, 90)
        ENDWITH
        WITH loc_oPagina.obj_4c_EnderecosIguais.Buttons(3)
            .Caption   = "Apenas Mais Recente"
            .Height    = 15
            .Left      = 249
            .Top       = 5
            .Width     = 121
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
        ENDWITH

        *-- Label duplicado/orfao do legado (Label1 "Profissao :", Top=599 sem
        *-- Visible=.F. no SCX) - transcrito fielmente (regra #30): cai alem do
        *-- rodape da pagina (Top=689 > Page.Height) e fica recortado, igual
        *-- no legado.
        loc_oPagina.AddObject("lbl_4c_ProfissaoOrfao", "Label")
        WITH loc_oPagina.lbl_4c_ProfissaoOrfao
            .Caption   = "Profiss" + CHR(227) + "o :"
            .Top       = 689
            .Left      = 74
            .Width     = 53
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- ===================================================================
        *-- PAINEL DE MOVIMENTACAO (lado direito, legado Top=102..264)
        *-- ===================================================================
        loc_oPagina.AddObject("shp_4c_Movimentacao", "Shape")
        WITH loc_oPagina.shp_4c_Movimentacao
            .Top         = 100
            .Left        = 722
            .Width       = 92
            .Height      = 110
            .BackStyle   = 0
            .BorderColor = RGB(90, 90, 90)
            .Visible     = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_Movimentacao", "Label")
        WITH loc_oPagina.lbl_4c_Movimentacao
            .Caption   = "Movimenta" + CHR(231) + CHR(227) + "o :"
            .Top       = 195
            .Left      = 412
            .Width     = 78
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Mov", "CheckBox")
        WITH loc_oPagina.chk_4c_Mov
            .Top       = 196
            .Left      = 493
            .Width     = 18
            .Height    = 15
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = ""
            .Value     = 0
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.chk_4c_Mov, "Click", THIS, "ChkMovClick")

        loc_oPagina.AddObject("txt_4c_Dopes", "TextBox")
        WITH loc_oPagina.txt_4c_Dopes
            .Top               = 192
            .Left              = 513
            .Width             = 204
            .FontName          = "Courier New"
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_DataMovimentacao", "Label")
        WITH loc_oPagina.lbl_4c_DataMovimentacao
            .Caption   = "Data Movimenta" + CHR(231) + CHR(227) + "o :"
            .Top       = 220
            .Left      = 386
            .Width     = 104
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_DatasI", "TextBox")
        WITH loc_oPagina.txt_4c_DatasI
            .Top               = 216
            .Left              = 513
            .Width             = 82
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_DatasAte", "Label")
        WITH loc_oPagina.lbl_4c_DatasAte
            .Caption   = "at" + CHR(233)
            .Top       = 220
            .Left      = 605
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_DatasF", "TextBox")
        WITH loc_oPagina.txt_4c_DatasF
            .Top               = 216
            .Left              = 635
            .Width             = 82
            .Enabled           = .F.
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_TotalMov", "Label")
        WITH loc_oPagina.lbl_4c_TotalMov
            .Caption   = "Total Mov :"
            .Top       = 244
            .Left      = 434
            .Width     = 56
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_ValosI", "TextBox")
        WITH loc_oPagina.txt_4c_ValosI
            .Top               = 240
            .Left              = 513
            .Width             = 82
            .Enabled           = .F.
            .InputMask         = "99999999.99"
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_ValosAte", "Label")
        WITH loc_oPagina.lbl_4c_ValosAte
            .Caption   = "at" + CHR(233)
            .Top       = 244
            .Left      = 606
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_ValosF", "TextBox")
        WITH loc_oPagina.txt_4c_ValosF
            .Top               = 240
            .Left              = 635
            .Width             = 82
            .Enabled           = .F.
            .InputMask         = "99999999.99"
            .SpecialEffect     = 1
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 253, 179)
            .DisabledForeColor = RGB(36, 84, 155)
            .Visible           = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_TipoMovimentacao", "Label")
        WITH loc_oPagina.lbl_4c_TipoMovimentacao
            .Caption   = "Tipo de Movimenta" + CHR(231) + CHR(227) + "o :"
            .Top       = 271
            .Left      = 374
            .Width     = 116
            .Height    = 15
            .AutoSize  = .T.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Grid de tipos de movimentacao (GrdTipo no legado) - checkbox na
        *-- Column1 (regra #18: CurrentControl/Sparse/ReadOnly). O cursor
        *-- (equivalente a crTpOpe) eh populado no funil de carga da pagina
        *-- de dados, fora do escopo desta fase.
        loc_oPagina.AddObject("grd_4c_TiposMov", "Grid")
        loc_oPagina.grd_4c_TiposMov.ColumnCount = 2
        WITH loc_oPagina.grd_4c_TiposMov
            .Top            = 265
            .Left           = 513
            .Width          = 318
            .Height         = 89
            .FontName       = "Tahoma"
            .FontSize       = 8
            .AllowRowSizing = .F.
            .DeleteMark     = .F.
            .RecordMark     = .F.
            .GridLines      = 3
            .GridLineColor  = RGB(238, 238, 238)
            .HeaderHeight   = 16
            .RowHeight      = 16
            .ScrollBars     = 2
            .Visible        = .T.
        ENDWITH
        *-- Grid.ReadOnly ANTES das colunas (regra #18: senao propaga e
        *-- sobrescreve o ReadOnly especifico da Column2)
        loc_oPagina.grd_4c_TiposMov.ReadOnly = .F.
        loc_oPagina.grd_4c_TiposMov.Column1.AddObject("chk_4c_Marca", "CheckBox")
        WITH loc_oPagina.grd_4c_TiposMov.Column1
            .Width             = 15
            .CurrentControl    = "chk_4c_Marca"
            .Sparse            = .F.
            .ReadOnly          = .F.
            .Header1.Caption   = ""
        ENDWITH
        WITH loc_oPagina.grd_4c_TiposMov.Column2
            .Width             = 280
            .Movable           = .F.
            .Resizable         = .F.
            .ReadOnly          = .T.
            .Header1.Caption   = "Descri" + CHR(231) + CHR(227) + "o"
        ENDWITH

        *-- Botoes Selecionar Tudo / Desmarcar (SelTudo / Apaga no legado)
        loc_oPagina.AddObject("cmd_4c_SelTudo", "CommandButton")
        WITH loc_oPagina.cmd_4c_SelTudo
            .Top           = 265
            .Left           = 833
            .Width          = 45
            .Height         = 45
            .Caption        = ""
            .Picture        = gc_4c_CaminhoIcones + "geral_marcar_26.jpg"
            .ToolTipText    = "Selecionar"
            .FontName       = "Arial"
            .FontSize       = 7
            .ForeColor      = RGB(255, 0, 0)
            .BackColor      = RGB(255, 255, 255)
            .Themes         = .F.
            .TabStop        = .F.
            .Visible        = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_SelTudo, "Click", THIS, "BtnSelTudoClick")

        loc_oPagina.AddObject("cmd_4c_Apaga", "CommandButton")
        WITH loc_oPagina.cmd_4c_Apaga
            .Top           = 309
            .Left           = 833
            .Width          = 45
            .Height         = 45
            .Caption        = ""
            .Picture        = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
            .ToolTipText    = "Desmarcar"
            .FontName       = "Arial"
            .FontSize       = 7
            .ForeColor      = RGB(255, 0, 0)
            .BackColor      = RGB(255, 255, 255)
            .Themes         = .F.
            .TabStop        = .F.
            .Visible        = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_Apaga, "Click", THIS, "BtnApagaClick")

        *-- Botao Limpa Dados (legado Top=15, Left=763)
        loc_oPagina.AddObject("cmd_4c_LimpaDados", "CommandButton")
        WITH loc_oPagina.cmd_4c_LimpaDados
            .Top           = 105
            .Left           = 763
            .Width          = 75
            .Height         = 75
            .Caption        = "Limpa Dados"
            .Picture        = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
            .PicturePosition = 13
            .ToolTipText    = "Limpa Sele" + CHR(231) + CHR(227) + "o"
            .FontName       = "Tahoma"
            .FontBold       = .T.
            .FontItalic     = .T.
            .FontSize       = 8
            .ForeColor      = RGB(90, 90, 90)
            .BackColor      = RGB(255, 255, 255)
            .Themes         = .F.
            .SpecialEffect  = 0
            .MousePointer   = 15
            .WordWrap       = .T.
            .AutoSize       = .F.
            .Visible        = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_LimpaDados, "Click", THIS, "BtnLimpaDadosClick")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * Handlers dos checkboxes de filtro (Grupo 1-16) - habilitam/desabilitam
    * o(s) campo(s) companheiro(s), transcrito do padrao do legado
    * (Thisform.Pagina.Dados.<Campo>.Enabled = This.Value)
    *===========================================================================
    PROCEDURE ChkEmpresaClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_CodEmpresa.Enabled = loc_oPg.chk_4c_Empresa.Value
        loc_oPg.txt_4c_Empresa.Enabled    = loc_oPg.chk_4c_Empresa.Value
    ENDPROC

    PROCEDURE ChkCadastroClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_Cadastro.Enabled = loc_oPg.chk_4c_Cadastro.Value
    ENDPROC

    PROCEDURE ChkVendedorClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_Vendedor.Enabled = loc_oPg.chk_4c_Vendedor.Value
    ENDPROC

    PROCEDURE ChkClassificacaoClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_ClassificaI.Enabled = loc_oPg.chk_4c_Classificacao.Value
        loc_oPg.txt_4c_ClassificaF.Enabled = loc_oPg.chk_4c_Classificacao.Value
    ENDPROC

    PROCEDURE ChkProfissaoClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_Profissao.Enabled = loc_oPg.chk_4c_Profissao.Value
    ENDPROC

    PROCEDURE ChkSituacaoClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_Situacao.Enabled                = loc_oPg.chk_4c_Situacao.Value
        loc_oPg.obj_4c_OpcaoSituacao.Buttons(1).Enabled = loc_oPg.chk_4c_Situacao.Value
        loc_oPg.obj_4c_OpcaoSituacao.Buttons(2).Enabled = loc_oPg.chk_4c_Situacao.Value
    ENDPROC

    PROCEDURE ChkSexoClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.obj_4c_Sexo.SetAll("Enabled", loc_oPg.chk_4c_Sexo.Value)
    ENDPROC

    PROCEDURE ChkFaixaNomesClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_FaixaNomesI.Enabled = loc_oPg.chk_4c_FaixaNomes.Value
        loc_oPg.txt_4c_FaixaNomesF.Enabled = loc_oPg.chk_4c_FaixaNomes.Value
    ENDPROC

    PROCEDURE ChkNomesClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_Nomes.Enabled = loc_oPg.chk_4c_Nomes.Value
    ENDPROC

    PROCEDURE ChkRazaoSocialClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_RazaoSocial.Enabled = loc_oPg.chk_4c_RazaoSocial.Value
    ENDPROC

    PROCEDURE ChkPaisClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_Pais.Enabled = loc_oPg.chk_4c_Pais.Value
    ENDPROC

    PROCEDURE ChkCepClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_CepI.Enabled        = loc_oPg.chk_4c_Cep.Value
        loc_oPg.txt_4c_CepF.Enabled        = loc_oPg.chk_4c_Cep.Value
        loc_oPg.obj_4c_Cep.Buttons(1).Enabled = loc_oPg.chk_4c_Cep.Value
        loc_oPg.obj_4c_Cep.Buttons(2).Enabled = loc_oPg.chk_4c_Cep.Value
    ENDPROC

    PROCEDURE ChkBairroClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_Bairro.Enabled = loc_oPg.chk_4c_Bairro.Value
    ENDPROC

    PROCEDURE ChkCidadeClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_Cidade.Enabled = loc_oPg.chk_4c_Cidade.Value
    ENDPROC

    PROCEDURE ChkRegiaoClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_RegiaoI.Enabled = loc_oPg.chk_4c_Regiao.Value
        loc_oPg.txt_4c_RegiaoF.Enabled = loc_oPg.chk_4c_Regiao.Value
    ENDPROC

    PROCEDURE ChkUfClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_Uf.Enabled = loc_oPg.chk_4c_Uf.Value
    ENDPROC

    PROCEDURE ChkIdadeClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_IdadeI.Enabled = loc_oPg.chk_4c_Idade.Value
        loc_oPg.txt_4c_IdadeF.Enabled = loc_oPg.chk_4c_Idade.Value
        loc_oPg.obj_4c_Idade.SetAll("Enabled", loc_oPg.chk_4c_Idade.Value)
    ENDPROC

    PROCEDURE ChkAniversarioClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_AniversarioI.Enabled = loc_oPg.chk_4c_Aniversario.Value
        loc_oPg.txt_4c_AniversarioF.Enabled = loc_oPg.chk_4c_Aniversario.Value
        loc_oPg.obj_4c_Aniversario.SetAll("Enabled", loc_oPg.chk_4c_Aniversario.Value)
    ENDPROC

    PROCEDURE ChkUltimaCompraClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.obj_4c_UltimaCompra.SetAll("Enabled", loc_oPg.chk_4c_UltimaCompra.Value)
        loc_oPg.txt_4c_UltimaCompra.Enabled = loc_oPg.chk_4c_UltimaCompra.Value
    ENDPROC

    PROCEDURE ChkConjugeClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oPg.txt_4c_Conjuge.Enabled = loc_oPg.chk_4c_Conjuge.Value
    ENDPROC

    *===========================================================================
    * ChkMovClick - Habilita/desabilita o bloco de filtro por Movimentacao
    * (dopes/datas/valores) OU por selecao na grade de tipos - transcrito do
    * legado (SIGMLMLM.Pagina.Dados.ckmov.Click): os dois sao mutuamente
    * exclusivos. Ao LIGAR, desmarca a grade (equivalente a Apaga.Click()).
    *===========================================================================
    PROCEDURE ChkMovClick()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2

        loc_oPg.txt_4c_Dopes.Enabled  = loc_oPg.chk_4c_Mov.Value
        loc_oPg.txt_4c_DatasI.Enabled = loc_oPg.chk_4c_Mov.Value
        loc_oPg.txt_4c_DatasF.Enabled = loc_oPg.chk_4c_Mov.Value
        loc_oPg.txt_4c_ValosI.Enabled = loc_oPg.chk_4c_Mov.Value
        loc_oPg.txt_4c_ValosF.Enabled = loc_oPg.chk_4c_Mov.Value

        IF loc_oPg.chk_4c_Mov.Value
            THIS.BtnApagaClick()
            loc_oPg.grd_4c_TiposMov.Enabled = .F.
        ELSE
            loc_oPg.grd_4c_TiposMov.Enabled = .T.
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnSelTudoClick / BtnApagaClick - marca/desmarca todos os tipos da
    * grade (transcrito de SelTudo.Click / Apaga.Click: Update CrTpOpe Set
    * nMarcas = 1/0). O cursor de tipos de movimentacao eh populado pelo
    * funil de carga da pagina de dados (fora do escopo desta fase) -
    * os metodos sao no-op, sem erro, enquanto o cursor nao existir.
    *===========================================================================
    PROCEDURE BtnSelTudoClick()
        LOCAL loc_nRecno
        IF USED("cursor_4c_TiposMov")
            loc_nRecno = RECNO("cursor_4c_TiposMov")
            UPDATE cursor_4c_TiposMov SET nmarcas = 1
            IF BETWEEN(loc_nRecno, 1, RECCOUNT("cursor_4c_TiposMov"))
                GOTO loc_nRecno IN cursor_4c_TiposMov
            ENDIF
            THIS.pgf_4c_Paginas.Page2.grd_4c_TiposMov.Refresh()
        ENDIF
    ENDPROC

    PROCEDURE BtnApagaClick()
        LOCAL loc_nRecno
        IF USED("cursor_4c_TiposMov")
            loc_nRecno = RECNO("cursor_4c_TiposMov")
            UPDATE cursor_4c_TiposMov SET nmarcas = 0
            IF BETWEEN(loc_nRecno, 1, RECCOUNT("cursor_4c_TiposMov"))
                GOTO loc_nRecno IN cursor_4c_TiposMov
            ENDIF
            THIS.pgf_4c_Paginas.Page2.grd_4c_TiposMov.Refresh()
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnLimpaDadosClick - Limpa a selecao de filtro atual (Limpa.Click no
    * legado): Replace NRegis With 0 + Delete SigMlCab + Commit + Requery.
    * Confirmacao previa, igual ao legado (MessageBox 4+32+256).
    *===========================================================================
    PROCEDURE BtnLimpaDadosClick()
        LOCAL loc_cCodigo, loc_cSQL, loc_nResultado

        IF !MsgConfirma("Deseja Limpar a Sele" + CHR(231) + CHR(227) + "o?", "Confirmar")
            RETURN
        ENDIF

        loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigos)

        IF EMPTY(loc_cCodigo)
            RETURN
        ENDIF

        TRY
            THIS.this_oBusinessObject.this_nNregis = 0

            loc_cSQL = "DELETE FROM SigMlCab WHERE codigos = " + EscaparSQL(loc_cCodigo)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado < 0
                MostrarErro("Erro ao limpar sele" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
                    CapturarErroSQL(), "Erro SQL")
            ELSE
                THIS.pgf_4c_Paginas.Page2.txt_4c_Regs.Value = "0"
                MsgInfo("Sele" + CHR(231) + CHR(227) + "o limpa com sucesso!", "Confirmar")
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao limpar sele" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
                loException.Message, "FormSigMlMlm.BtnLimpaDadosClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * Lookups (FormBuscaAuxiliar) - Padrao A: SQL no caller (prefixo LIKE +
    * fallback show-all), CREATEOBJECT sem parametros + DefinirCursor +
    * Mostrar(). Campo so recebe o CODIGO selecionado (o legado nao tem
    * caixa de descricao companheira para nenhum destes 7 campos).
    *===========================================================================
    PROCEDURE ValidarEstado()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_Uf, ;
            "SigCdUfs", "estados", "descrs", "", ;
            "cursor_4c_BuscaUf", "Sele" + CHR(231) + CHR(227) + "o de UF")
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarCadastro()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        *-- Transcrito do legado (Cadastro.Valid): filtro fixo Tpcads = 1
        THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_Cadastro, ;
            "SigCdGcr", "codigos", "descrs", "tpcads = 1", ;
            "cursor_4c_BuscaGcr", "Sele" + CHR(231) + CHR(227) + "o de Grupo de Contas")
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarClassificaI()
        LOCAL loc_cFiltro
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        *-- Transcrito do legado (Classificai.Valid): Grupos = Cadastro.Value
        loc_cFiltro = "grupos = " + EscaparSQL(PADR(THIS.pgf_4c_Paginas.Page2.txt_4c_Cadastro.Value, 10))
        THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_ClassificaI, ;
            "SigCdClc", "codigos", "descs", loc_cFiltro, ;
            "cursor_4c_BuscaClc", "Sele" + CHR(231) + CHR(227) + "o de Classifica" + CHR(231) + CHR(227) + "o")
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarClassificaF()
        LOCAL loc_cFiltro
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        *-- Transcrito do legado (Classificas.Valid): Grupos = Cadastro.Value
        loc_cFiltro = "grupos = " + EscaparSQL(PADR(THIS.pgf_4c_Paginas.Page2.txt_4c_Cadastro.Value, 10))
        THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_ClassificaF, ;
            "SigCdClc", "codigos", "descs", loc_cFiltro, ;
            "cursor_4c_BuscaClc", "Sele" + CHR(231) + CHR(227) + "o de Classifica" + CHR(231) + CHR(227) + "o")
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarRegiaoI()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_RegiaoI, ;
            "SigCdReg", "regiaos", "descs", "", ;
            "cursor_4c_BuscaReg", "Sele" + CHR(231) + CHR(227) + "o de Regi" + CHR(227) + "o")
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarRegiaoF()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_RegiaoF, ;
            "SigCdReg", "regiaos", "descs", "", ;
            "cursor_4c_BuscaReg", "Sele" + CHR(231) + CHR(227) + "o de Regi" + CHR(227) + "o")
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROCEDURE ValidarSituacao()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_Situacao, ;
            "SigCdCst", "codigos", "descrs", "", ;
            "cursor_4c_BuscaCst", "Sele" + CHR(231) + CHR(227) + "o de Situa" + CHR(231) + CHR(227) + "o da Conta")
        THIS.this_lEmLookup = .F.
    ENDPROC

    *===========================================================================
    * ExecutarLookupCampo - tenta match EXATO no valor digitado; se nao
    * achar, delega para AbrirLookupCampo (picker com prefixo LIKE).
    *===========================================================================
    PROCEDURE ExecutarLookupCampo(par_oTxt, par_cTabela, par_cCampoCod, par_cCampoDesc, par_cFiltro, par_cCursor, par_cTitulo)
        LOCAL loc_cValor, loc_cSQL, loc_nResultado, loc_cWhere

        loc_cValor = ALLTRIM(par_oTxt.Value)
        IF EMPTY(loc_cValor)
            RETURN
        ENDIF

        IF USED(par_cCursor)
            USE IN (par_cCursor)
        ENDIF

        loc_cWhere = par_cCampoCod + " = " + EscaparSQL(loc_cValor)
        IF !EMPTY(par_cFiltro)
            loc_cWhere = loc_cWhere + " AND " + par_cFiltro
        ENDIF
        loc_cSQL = "SELECT " + par_cCampoCod + ", " + par_cCampoDesc + " FROM " + par_cTabela + ;
            " WHERE " + loc_cWhere
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)

        IF loc_nResultado > 0 AND RECCOUNT(par_cCursor) > 0
            par_oTxt.Value = ALLTRIM(EVALUATE(par_cCursor + "." + par_cCampoCod))
            IF USED(par_cCursor)
                USE IN (par_cCursor)
            ENDIF
        ELSE
            IF USED(par_cCursor)
                USE IN (par_cCursor)
            ENDIF
            THIS.AbrirLookupCampo(par_oTxt, par_cTabela, par_cCampoCod, par_cCampoDesc, par_cFiltro, ;
                loc_cValor, par_cCursor, par_cTitulo)
        ENDIF
    ENDPROC

    *===========================================================================
    * AbrirLookupCampo - picker com prefixo LIKE (codigo OU descricao);
    * sem resultado, cai no show-all (regra #37 Pattern A canonico).
    *===========================================================================
    PROCEDURE AbrirLookupCampo(par_oTxt, par_cTabela, par_cCampoCod, par_cCampoDesc, par_cFiltro, par_cValor, par_cCursor, par_cTitulo)
        LOCAL loc_cSQL, loc_nResultado, loc_cWhere, loc_oLookup

        IF USED(par_cCursor)
            USE IN (par_cCursor)
        ENDIF

        loc_cWhere = ""
        IF !EMPTY(par_cValor)
            loc_cWhere = "(" + par_cCampoCod + " LIKE " + EscaparSQL(par_cValor + "%") + ;
                " OR " + par_cCampoDesc + " LIKE " + EscaparSQL(par_cValor + "%") + ")"
        ENDIF
        IF !EMPTY(par_cFiltro)
            IF EMPTY(loc_cWhere)
                loc_cWhere = par_cFiltro
            ELSE
                loc_cWhere = loc_cWhere + " AND " + par_cFiltro
            ENDIF
        ENDIF

        loc_cSQL = "SELECT " + par_cCampoCod + ", " + par_cCampoDesc + " FROM " + par_cTabela
        IF !EMPTY(loc_cWhere)
            loc_cSQL = loc_cSQL + " WHERE " + loc_cWhere
        ENDIF
        loc_cSQL = loc_cSQL + " ORDER BY " + par_cCampoCod
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)

        IF loc_nResultado > 0 AND RECCOUNT(par_cCursor) = 0 AND !EMPTY(par_cValor)
            IF USED(par_cCursor)
                USE IN (par_cCursor)
            ENDIF
            loc_cSQL = "SELECT " + par_cCampoCod + ", " + par_cCampoDesc + " FROM " + par_cTabela
            IF !EMPTY(par_cFiltro)
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF
            loc_cSQL = loc_cSQL + " ORDER BY " + par_cCampoCod
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
        ENDIF

        IF loc_nResultado > 0 AND RECCOUNT(par_cCursor) > 0
            loc_oLookup = CREATEOBJECT("FormBuscaAuxiliar")
            loc_oLookup.DefinirCursor(par_cCursor, par_cCampoCod, par_cCampoDesc, par_cTitulo)
            IF loc_oLookup.Mostrar()
                par_oTxt.Value = loc_oLookup.cCodigoSelecionado
            ENDIF
            loc_oLookup.Release()
        ENDIF

        IF USED(par_cCursor)
            USE IN (par_cCursor)
        ENDIF
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
    *===========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto, loc_nP

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                IF PEMSTATUS(loc_oObjeto, "Visible", 5)
                    loc_oObjeto.Visible = .T.
                ENDIF

                IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
                    FOR loc_nP = 1 TO loc_oObjeto.PageCount
                        THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
                    ENDFOR
                ENDIF

                IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                    THIS.TornarControlesVisiveis(loc_oObjeto)
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Abre Page2 para novo filtro de mailing
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        THIS.this_oBusinessObject.NovoRegistro()
        THIS.LimparCampos()
        THIS.this_cModoAtual = "INCLUIR"
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)
    ENDPROC

    *===========================================================================
    * BtnVisualizarClick - Abre Page2 em modo somente leitura
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *===========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_cCodigo
        loc_cCodigo = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_cCodigo = ALLTRIM(cursor_4c_Dados.codigos)
        ENDIF

        IF EMPTY(loc_cCodigo)
            MsgAviso("Selecione um filtro de mailing para visualizar.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                THIS.this_cModoAtual = "VISUALIZAR"
                THIS.BOParaForm()
                THIS.HabilitarCampos(.F.)
                THIS.AjustarBotoesPorModo()
                THIS.AlternarPagina(2)
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnAlterarClick - Abre Page2 para alterar filtro de mailing selecionado
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *===========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_cCodigo
        loc_cCodigo = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_cCodigo = ALLTRIM(cursor_4c_Dados.codigos)
        ENDIF

        IF EMPTY(loc_cCodigo)
            MsgAviso("Selecione um filtro de mailing para alterar.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                THIS.this_oBusinessObject.EditarRegistro()
                THIS.this_cModoAtual = "ALTERAR"
                THIS.BOParaForm()
                THIS.HabilitarCampos(.T.)
                THIS.AjustarBotoesPorModo()
                THIS.AlternarPagina(2)
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnExcluirClick - Exclui filtro de mailing selecionado com confirmacao
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cCodigo
        loc_cCodigo = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_cCodigo = ALLTRIM(cursor_4c_Dados.codigos)
        ENDIF

        IF EMPTY(loc_cCodigo)
            MsgAviso("Selecione um filtro de mailing para excluir.")
        ELSE
            IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do filtro de mailing [" + loc_cCodigo + "]?", ;
                    "Confirmar Exclus" + CHR(227) + "o")
                    IF THIS.this_oBusinessObject.Excluir()
                        MsgInfo("Filtro de mailing exclu" + CHR(237) + "do com sucesso!")
                        THIS.CarregarLista()
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - "Procurar" do legado (Grupo_op): QUINTO botao do mesmo
    * CommandGroup de Inserir/Consultar/Alterar/Excluir (legado Left=309, logo
    * apos Excluir Left=233 - mesma posicao de cmd_4c_Buscar). Transcrito de
    * Pagina.Lista.Grupo_op.Click: pcEscolha='PROCURAR' cai no MESMO Case de
    * 'INSERIR' (foca Get_Descs) mas NAO entra no Inlist('CONSULTAR','ALTERAR',
    * 'EXCLUIR') que recarrega crSigMlCab, nem no Inlist('INSERIR','ALTERAR')
    * de Pagina.Dados.Grupo_Salva.Salva.Click que grava - ou seja, "Procurar"
    * so abre a pagina de Dados para o usuario montar/ajustar criterios sem
    * persistir; o Confirmar em modo BUSCAR apenas volta para a lista.
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        LOCAL loc_cCodigo
        loc_cCodigo = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
            SELECT cursor_4c_Dados
            loc_cCodigo = ALLTRIM(cursor_4c_Dados.codigos)
        ENDIF

        IF !EMPTY(loc_cCodigo)
            IF !THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                RETURN
            ENDIF
            THIS.BOParaForm()
        ELSE
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.LimparCampos()
        ENDIF

        THIS.this_cModoAtual = "BUSCAR"
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()
        THIS.AlternarPagina(2)
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Pagina.Dados.Grupo_Salva.Salva.Click do legado.
    * O bloco de validacao/gravacao so roda em INSERIR/ALTERAR (regra #37 do
    * legado: Inlist(pcEscolha,'INSERIR','ALTERAR')) - em modo BUSCAR
    * (Procurar) o Confirmar apenas devolve a Lista, sem persistir.
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_oPg

        IF THIS.this_cModoAtual = "BUSCAR"
            THIS.AlternarPagina(1)
            RETURN
        ENDIF

        loc_oPg = THIS.pgf_4c_Paginas.Page2

        IF EMPTY(ALLTRIM(loc_oPg.txt_4c_Descricao.Value))
            MsgAviso("Descri" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_Descricao.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Cadastro.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Cadastro.Value))
            MsgAviso("Grupo inv" + CHR(225) + "lido!!!")
            loc_oPg.txt_4c_Cadastro.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Empresa.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_CodEmpresa.Value))
            MsgAviso("Empresa inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_CodEmpresa.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_FaixaNomes.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_FaixaNomesI.Value)) ;
                AND EMPTY(ALLTRIM(loc_oPg.txt_4c_FaixaNomesF.Value))
            MsgAviso("Faixa inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_FaixaNomesI.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Nomes.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Nomes.Value))
            MsgAviso("Nome inv" + CHR(225) + "lido!!!")
            loc_oPg.txt_4c_Nomes.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_RazaoSocial.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_RazaoSocial.Value))
            MsgAviso("Razao Social inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_RazaoSocial.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Conjuge.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Conjuge.Value))
            MsgAviso("C" + CHR(244) + "njuge inv" + CHR(225) + "lido!!!")
            loc_oPg.txt_4c_Conjuge.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Profissao.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Profissao.Value))
            MsgAviso("Profiss" + CHR(227) + "o inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_Profissao.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Cep.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_CepI.Value)) ;
                AND EMPTY(ALLTRIM(loc_oPg.txt_4c_CepF.Value))
            MsgAviso("CEP inv" + CHR(225) + "lido!!!")
            loc_oPg.txt_4c_CepI.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Pais.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Pais.Value))
            MsgAviso("Pa" + CHR(237) + "s inv" + CHR(225) + "lido!!!")
            loc_oPg.txt_4c_Pais.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Bairro.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Bairro.Value))
            MsgAviso("Bairro inv" + CHR(225) + "lido!!!")
            loc_oPg.txt_4c_Bairro.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Cidade.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Cidade.Value))
            MsgAviso("Cidade inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_Cidade.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Uf.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Uf.Value))
            MsgAviso("UF inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_Uf.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Regiao.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_RegiaoI.Value)) ;
                AND EMPTY(ALLTRIM(loc_oPg.txt_4c_RegiaoF.Value))
            MsgAviso("Regi" + CHR(227) + "o inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_RegiaoI.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Aniversario.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_AniversarioI.Value)) ;
                AND EMPTY(ALLTRIM(loc_oPg.txt_4c_AniversarioF.Value))
            MsgAviso("Data de Anivers" + CHR(225) + "rio inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_AniversarioI.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_UltimaCompra.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_UltimaCompra.Value))
            MsgAviso("Data da Movimenta" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_UltimaCompra.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Situacao.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Situacao.Value))
            MsgAviso("Situa" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_Situacao.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Vendedor.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Vendedor.Value))
            MsgAviso("Representante inv" + CHR(225) + "lido!!!")
            loc_oPg.txt_4c_Vendedor.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Classificacao.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_ClassificaI.Value)) ;
                AND EMPTY(ALLTRIM(loc_oPg.txt_4c_ClassificaF.Value))
            MsgAviso("Classifica" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_ClassificaI.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Mov.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Dopes.Value))
            MsgAviso("Movimenta" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida!!!")
            loc_oPg.txt_4c_Dopes.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Mov.Value AND (EMPTY(ALLTRIM(loc_oPg.txt_4c_DatasI.Value)) ;
                OR EMPTY(ALLTRIM(loc_oPg.txt_4c_DatasF.Value)))
            MsgAviso("Datas Movimenta" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lidas!!!")
            loc_oPg.txt_4c_DatasI.SetFocus()
            RETURN
        ENDIF

        IF loc_oPg.chk_4c_Mov.Value AND (EMPTY(ALLTRIM(loc_oPg.txt_4c_ValosI.Value)) ;
                OR EMPTY(ALLTRIM(loc_oPg.txt_4c_ValosF.Value)))
            MsgAviso("Valores Movimenta" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lidos!!!")
            loc_oPg.txt_4c_ValosI.SetFocus()
            RETURN
        ENDIF

        THIS.FormParaBO()

        IF THIS.this_oBusinessObject.Salvar()
            MsgInfo("Filtro de mailing salvo com sucesso!", "Confirmar")
            THIS.AlternarPagina(1)
        ELSE
            IF !THIS.this_oBusinessObject.this_lErroExibido
                MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel gravar o filtro de mailing.", "Confirmar")
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Pagina.Dados.Grupo_Salva.Cancelar.Click do legado
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.this_oBusinessObject.CancelarEdicao()
        THIS.AlternarPagina(1)
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario
    * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Confirmar fica desabilitado em VISUALIZAR (so
    * leitura); nos demais modos (INCLUIR/ALTERAR/BUSCAR) os dois ficam ativos.
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oPg2
        loc_oPg2 = THIS.pgf_4c_Paginas.Page2

        DO CASE
        CASE THIS.this_cModoAtual = "VISUALIZAR"
            loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = .F.
            loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled  = .T.
        OTHERWISE
            loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = .T.
            loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled  = .T.
        ENDCASE
    ENDPROC

    *===========================================================================
    * HabilitarCampos - par_lHabilitar = .F. forca toda a pagina de Dados para
    * somente leitura (VISUALIZAR). par_lHabilitar = .T. habilita cada
    * checkbox-mestre e, para o(s) campo(s) companheiro(s), reproduz o padrao
    * dos handlers Chk*Click: so fica editavel se o checkbox correspondente
    * JA estiver marcado (preenchido por BOParaForm/LimparCampos antes desta
    * chamada - ver BtnIncluirClick/BtnAlterarClick/BtnVisualizarClick/
    * BtnBuscarClick). txt_4c_Codigo e txt_4c_Regs sao SEMPRE somente leitura
    * (getCodigos/Get_regs tem When retornando .F. no legado, em qualquer modo).
    *===========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2

        loc_oPg.txt_4c_Codigo.Enabled    = .F.
        loc_oPg.txt_4c_Regs.Enabled      = .F.
        loc_oPg.txt_4c_Descricao.Enabled = par_lHabilitar

        loc_oPg.chk_4c_Empresa.Enabled       = par_lHabilitar
        loc_oPg.chk_4c_Cadastro.Enabled      = par_lHabilitar
        loc_oPg.chk_4c_Vendedor.Enabled      = par_lHabilitar
        loc_oPg.chk_4c_Classificacao.Enabled = par_lHabilitar
        loc_oPg.chk_4c_Profissao.Enabled     = par_lHabilitar
        loc_oPg.chk_4c_Situacao.Enabled      = par_lHabilitar
        loc_oPg.chk_4c_Sexo.Enabled          = par_lHabilitar
        loc_oPg.chk_4c_FaixaNomes.Enabled    = par_lHabilitar
        loc_oPg.chk_4c_Nomes.Enabled         = par_lHabilitar
        loc_oPg.chk_4c_RazaoSocial.Enabled   = par_lHabilitar
        loc_oPg.chk_4c_Pais.Enabled          = par_lHabilitar
        loc_oPg.chk_4c_Cep.Enabled           = par_lHabilitar
        loc_oPg.chk_4c_Bairro.Enabled        = par_lHabilitar
        loc_oPg.chk_4c_Cidade.Enabled        = par_lHabilitar
        loc_oPg.chk_4c_Regiao.Enabled        = par_lHabilitar
        loc_oPg.chk_4c_Uf.Enabled            = par_lHabilitar
        loc_oPg.chk_4c_Idade.Enabled         = par_lHabilitar
        loc_oPg.chk_4c_Aniversario.Enabled   = par_lHabilitar
        loc_oPg.chk_4c_UltimaCompra.Enabled  = par_lHabilitar
        loc_oPg.chk_4c_Conjuge.Enabled       = par_lHabilitar
        loc_oPg.chk_4c_Mov.Enabled           = par_lHabilitar

        loc_oPg.txt_4c_CodEmpresa.Enabled    = par_lHabilitar AND loc_oPg.chk_4c_Empresa.Value
        loc_oPg.txt_4c_Empresa.Enabled       = par_lHabilitar AND loc_oPg.chk_4c_Empresa.Value
        loc_oPg.txt_4c_Cadastro.Enabled      = par_lHabilitar AND loc_oPg.chk_4c_Cadastro.Value
        loc_oPg.txt_4c_Vendedor.Enabled      = par_lHabilitar AND loc_oPg.chk_4c_Vendedor.Value
        loc_oPg.txt_4c_ClassificaI.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_Classificacao.Value
        loc_oPg.txt_4c_ClassificaF.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_Classificacao.Value
        loc_oPg.txt_4c_Profissao.Enabled     = par_lHabilitar AND loc_oPg.chk_4c_Profissao.Value
        loc_oPg.txt_4c_Situacao.Enabled      = par_lHabilitar AND loc_oPg.chk_4c_Situacao.Value
        loc_oPg.obj_4c_OpcaoSituacao.Buttons(1).Enabled = par_lHabilitar AND loc_oPg.chk_4c_Situacao.Value
        loc_oPg.obj_4c_OpcaoSituacao.Buttons(2).Enabled = par_lHabilitar AND loc_oPg.chk_4c_Situacao.Value
        loc_oPg.obj_4c_Sexo.SetAll("Enabled", par_lHabilitar AND loc_oPg.chk_4c_Sexo.Value)
        loc_oPg.txt_4c_FaixaNomesI.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_FaixaNomes.Value
        loc_oPg.txt_4c_FaixaNomesF.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_FaixaNomes.Value
        loc_oPg.txt_4c_Nomes.Enabled         = par_lHabilitar AND loc_oPg.chk_4c_Nomes.Value
        loc_oPg.txt_4c_RazaoSocial.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_RazaoSocial.Value
        loc_oPg.txt_4c_Pais.Enabled          = par_lHabilitar AND loc_oPg.chk_4c_Pais.Value
        loc_oPg.txt_4c_CepI.Enabled          = par_lHabilitar AND loc_oPg.chk_4c_Cep.Value
        loc_oPg.txt_4c_CepF.Enabled          = par_lHabilitar AND loc_oPg.chk_4c_Cep.Value
        loc_oPg.obj_4c_Cep.Buttons(1).Enabled = par_lHabilitar AND loc_oPg.chk_4c_Cep.Value
        loc_oPg.obj_4c_Cep.Buttons(2).Enabled = par_lHabilitar AND loc_oPg.chk_4c_Cep.Value
        loc_oPg.txt_4c_Bairro.Enabled        = par_lHabilitar AND loc_oPg.chk_4c_Bairro.Value
        loc_oPg.txt_4c_Cidade.Enabled        = par_lHabilitar AND loc_oPg.chk_4c_Cidade.Value
        loc_oPg.txt_4c_RegiaoI.Enabled       = par_lHabilitar AND loc_oPg.chk_4c_Regiao.Value
        loc_oPg.txt_4c_RegiaoF.Enabled       = par_lHabilitar AND loc_oPg.chk_4c_Regiao.Value
        loc_oPg.txt_4c_Uf.Enabled            = par_lHabilitar AND loc_oPg.chk_4c_Uf.Value
        loc_oPg.txt_4c_IdadeI.Enabled        = par_lHabilitar AND loc_oPg.chk_4c_Idade.Value
        loc_oPg.txt_4c_IdadeF.Enabled        = par_lHabilitar AND loc_oPg.chk_4c_Idade.Value
        loc_oPg.obj_4c_Idade.SetAll("Enabled", par_lHabilitar AND loc_oPg.chk_4c_Idade.Value)
        loc_oPg.txt_4c_AniversarioI.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Aniversario.Value
        loc_oPg.txt_4c_AniversarioF.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Aniversario.Value
        loc_oPg.obj_4c_Aniversario.SetAll("Enabled", par_lHabilitar AND loc_oPg.chk_4c_Aniversario.Value)
        loc_oPg.obj_4c_UltimaCompra.SetAll("Enabled", par_lHabilitar AND loc_oPg.chk_4c_UltimaCompra.Value)
        loc_oPg.txt_4c_UltimaCompra.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_UltimaCompra.Value
        loc_oPg.txt_4c_Conjuge.Enabled       = par_lHabilitar AND loc_oPg.chk_4c_Conjuge.Value

        *-- Bloco de Movimentacao (ckmov): campos simples x grade de tipos sao
        *-- mutuamente exclusivos (transcrito de ChkMovClick)
        loc_oPg.txt_4c_Dopes.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_Mov.Value
        loc_oPg.txt_4c_DatasI.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Mov.Value
        loc_oPg.txt_4c_DatasF.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Mov.Value
        loc_oPg.txt_4c_ValosI.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Mov.Value
        loc_oPg.txt_4c_ValosF.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Mov.Value
        loc_oPg.grd_4c_TiposMov.Enabled = par_lHabilitar AND !loc_oPg.chk_4c_Mov.Value

        *-- OptionGroups sem checkbox proprio (Destino do mailing / Endereco
        *-- usado) - seguem direto o modo geral do formulario
        loc_oPg.obj_4c_TipoNome.SetAll("Enabled", par_lHabilitar)
        loc_oPg.obj_4c_TipoEndereco.SetAll("Enabled", par_lHabilitar)
    ENDPROC

    *===========================================================================
    * LimparCampos - Reseta a pagina de Dados para um registro novo em branco.
    * Os defaults (OptionGroups=1, OptCeps=2, faixa de datas/valores da
    * Movimentacao) reproduzem o bloco "If IsEmpty(...) Replace..." do legado
    * (Pagina.Lista.Grupo_op.Click), que so se aplica quando o registro
    * esta vazio - exatamente o caso de um registro novo.
    *===========================================================================
    PROCEDURE LimparCampos()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page2

        loc_oPg.txt_4c_Codigo.Value    = ""
        loc_oPg.txt_4c_Descricao.Value = ""
        loc_oPg.txt_4c_Regs.Value      = "0"

        loc_oPg.chk_4c_Empresa.Value       = 0
        loc_oPg.chk_4c_Cadastro.Value      = 0
        loc_oPg.chk_4c_Vendedor.Value      = 0
        loc_oPg.chk_4c_Classificacao.Value = 0
        loc_oPg.chk_4c_Profissao.Value     = 0
        loc_oPg.chk_4c_Situacao.Value      = 0
        loc_oPg.chk_4c_Sexo.Value          = 0
        loc_oPg.chk_4c_FaixaNomes.Value    = 0
        loc_oPg.chk_4c_Nomes.Value         = 0
        loc_oPg.chk_4c_RazaoSocial.Value   = 0
        loc_oPg.chk_4c_Pais.Value          = 0
        loc_oPg.chk_4c_Cep.Value           = 0
        loc_oPg.chk_4c_Bairro.Value        = 0
        loc_oPg.chk_4c_Cidade.Value        = 0
        loc_oPg.chk_4c_Regiao.Value        = 0
        loc_oPg.chk_4c_Uf.Value            = 0
        loc_oPg.chk_4c_Idade.Value         = 0
        loc_oPg.chk_4c_Aniversario.Value   = 0
        loc_oPg.chk_4c_UltimaCompra.Value  = 0
        loc_oPg.chk_4c_Conjuge.Value       = 0
        loc_oPg.chk_4c_Mov.Value           = 0

        loc_oPg.txt_4c_CodEmpresa.Value    = ""
        loc_oPg.txt_4c_Empresa.Value       = ""
        loc_oPg.txt_4c_Cadastro.Value      = ""
        loc_oPg.txt_4c_Vendedor.Value      = ""
        loc_oPg.txt_4c_ClassificaI.Value   = ""
        loc_oPg.txt_4c_ClassificaF.Value   = ""
        loc_oPg.txt_4c_Profissao.Value     = ""
        loc_oPg.txt_4c_Situacao.Value      = ""
        loc_oPg.txt_4c_FaixaNomesI.Value   = ""
        loc_oPg.txt_4c_FaixaNomesF.Value   = ""
        loc_oPg.txt_4c_Nomes.Value         = ""
        loc_oPg.txt_4c_RazaoSocial.Value   = ""
        loc_oPg.txt_4c_Pais.Value          = ""
        loc_oPg.txt_4c_CepI.Value          = ""
        loc_oPg.txt_4c_CepF.Value          = ""
        loc_oPg.txt_4c_Bairro.Value        = ""
        loc_oPg.txt_4c_Cidade.Value        = ""
        loc_oPg.txt_4c_RegiaoI.Value       = ""
        loc_oPg.txt_4c_RegiaoF.Value       = ""
        loc_oPg.txt_4c_Uf.Value            = ""
        loc_oPg.txt_4c_IdadeI.Value        = ""
        loc_oPg.txt_4c_IdadeF.Value        = ""
        loc_oPg.txt_4c_AniversarioI.Value  = ""
        loc_oPg.txt_4c_AniversarioF.Value  = ""
        loc_oPg.txt_4c_UltimaCompra.Value  = ""
        loc_oPg.txt_4c_Conjuge.Value       = ""
        loc_oPg.txt_4c_Dopes.Value         = ""

        *-- Defaults do legado (so valem com o registro vazio, como aqui)
        loc_oPg.obj_4c_Sexo.Value            = 1
        loc_oPg.obj_4c_Cep.Value             = 2
        loc_oPg.obj_4c_UltimaCompra.Value    = 1
        loc_oPg.obj_4c_TipoNome.Value        = 1
        loc_oPg.obj_4c_Aniversario.Value     = 1
        loc_oPg.obj_4c_Idade.Value           = 1
        loc_oPg.obj_4c_OpcaoSituacao.Value   = 1
        loc_oPg.obj_4c_TipoEndereco.Value    = 1
        loc_oPg.obj_4c_EnderecosIguais.Value = 1

        loc_oPg.txt_4c_DatasI.Value = DTOC({^1900-01-01})
        loc_oPg.txt_4c_DatasF.Value = DTOC({^2099-12-31})
        loc_oPg.txt_4c_ValosI.Value = "0.01"
        loc_oPg.txt_4c_ValosF.Value = "99999999.99"
    ENDPROC

    *===========================================================================
    * FormParaBO - Copia os campos da pagina de Dados para o BusinessObject.
    * txt_4c_Codigo NUNCA eh lido (getCodigos tem When=.F. no legado - o
    * codigo vem do BO.Inserir() ou do CarregarPorCodigo, nunca da tela).
    *===========================================================================
    PROCEDURE FormParaBO()
        LOCAL loc_oPg, loc_oBO
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oBO = THIS.this_oBusinessObject

        loc_oBO.this_cDescs = ALLTRIM(loc_oPg.txt_4c_Descricao.Value)

        loc_oBO.this_lCkemps = loc_oPg.chk_4c_Empresa.Value
        loc_oBO.this_cCemps  = ALLTRIM(loc_oPg.txt_4c_CodEmpresa.Value)
        loc_oBO.this_cDemps  = ALLTRIM(loc_oPg.txt_4c_Empresa.Value)

        loc_oBO.this_lCkcads = loc_oPg.chk_4c_Cadastro.Value
        loc_oBO.this_cCadas  = ALLTRIM(loc_oPg.txt_4c_Cadastro.Value)

        loc_oBO.this_lCkvends = loc_oPg.chk_4c_Vendedor.Value
        loc_oBO.this_cVends   = ALLTRIM(loc_oPg.txt_4c_Vendedor.Value)

        loc_oBO.this_lCkclass   = loc_oPg.chk_4c_Classificacao.Value
        loc_oBO.this_cClassifis = ALLTRIM(loc_oPg.txt_4c_ClassificaI.Value)
        loc_oBO.this_cClassifss = ALLTRIM(loc_oPg.txt_4c_ClassificaF.Value)

        loc_oBO.this_lCkprofs = loc_oPg.chk_4c_Profissao.Value
        loc_oBO.this_cProfs   = ALLTRIM(loc_oPg.txt_4c_Profissao.Value)

        loc_oBO.this_lCksitua = loc_oPg.chk_4c_Situacao.Value
        loc_oBO.this_cSitua   = ALLTRIM(loc_oPg.txt_4c_Situacao.Value)
        loc_oBO.this_nOpsitua = loc_oPg.obj_4c_OpcaoSituacao.Value

        loc_oBO.this_lCksexs = loc_oPg.chk_4c_Sexo.Value
        loc_oBO.this_nOpsexs = loc_oPg.obj_4c_Sexo.Value

        loc_oBO.this_lCkfnoms = loc_oPg.chk_4c_FaixaNomes.Value
        loc_oBO.this_cFaixais = ALLTRIM(loc_oPg.txt_4c_FaixaNomesI.Value)
        loc_oBO.this_cFaixafs = ALLTRIM(loc_oPg.txt_4c_FaixaNomesF.Value)

        loc_oBO.this_lCknomes = loc_oPg.chk_4c_Nomes.Value
        loc_oBO.this_cNomes   = ALLTRIM(loc_oPg.txt_4c_Nomes.Value)

        loc_oBO.this_lCkrsocs = loc_oPg.chk_4c_RazaoSocial.Value
        loc_oBO.this_cRsocs   = ALLTRIM(loc_oPg.txt_4c_RazaoSocial.Value)

        loc_oBO.this_lCkpais = loc_oPg.chk_4c_Pais.Value
        loc_oBO.this_cPaises = ALLTRIM(loc_oPg.txt_4c_Pais.Value)

        loc_oBO.this_lCkceps  = loc_oPg.chk_4c_Cep.Value
        loc_oBO.this_cCepis   = ALLTRIM(loc_oPg.txt_4c_CepI.Value)
        loc_oBO.this_cCepfs   = ALLTRIM(loc_oPg.txt_4c_CepF.Value)
        loc_oBO.this_nOptceps = loc_oPg.obj_4c_Cep.Value

        loc_oBO.this_lCkbairs = loc_oPg.chk_4c_Bairro.Value
        loc_oBO.this_cBairs   = ALLTRIM(loc_oPg.txt_4c_Bairro.Value)

        loc_oBO.this_lCkcids  = loc_oPg.chk_4c_Cidade.Value
        loc_oBO.this_cCidades = ALLTRIM(loc_oPg.txt_4c_Cidade.Value)

        loc_oBO.this_lCkregis = loc_oPg.chk_4c_Regiao.Value
        loc_oBO.this_cRegiis  = ALLTRIM(loc_oPg.txt_4c_RegiaoI.Value)
        loc_oBO.this_cRegifs  = ALLTRIM(loc_oPg.txt_4c_RegiaoF.Value)

        loc_oBO.this_lCkests = loc_oPg.chk_4c_Uf.Value
        loc_oBO.this_cEsts   = ALLTRIM(loc_oPg.txt_4c_Uf.Value)

        loc_oBO.this_lCkidade = loc_oPg.chk_4c_Idade.Value
        loc_oBO.this_nIdadeis = loc_oPg.txt_4c_IdadeI.Value
        loc_oBO.this_nIdadefs = loc_oPg.txt_4c_IdadeF.Value
        loc_oBO.this_nOpidade = loc_oPg.obj_4c_Idade.Value

        loc_oBO.this_lCkanis = loc_oPg.chk_4c_Aniversario.Value
        loc_oBO.this_cAnivis = ALLTRIM(loc_oPg.txt_4c_AniversarioI.Value)
        loc_oBO.this_cAnivfs = ALLTRIM(loc_oPg.txt_4c_AniversarioF.Value)
        loc_oBO.this_nOpanis = loc_oPg.obj_4c_Aniversario.Value

        loc_oBO.this_lCkults  = loc_oPg.chk_4c_UltimaCompra.Value
        loc_oBO.this_dUlts    = IIF(EMPTY(ALLTRIM(loc_oPg.txt_4c_UltimaCompra.Value)), {}, ;
            CTOD(ALLTRIM(loc_oPg.txt_4c_UltimaCompra.Value)))
        loc_oBO.this_nOptults = loc_oPg.obj_4c_UltimaCompra.Value

        loc_oBO.this_nOptnrs = loc_oPg.obj_4c_TipoNome.Value

        loc_oBO.this_lCkconjuge = loc_oPg.chk_4c_Conjuge.Value
        loc_oBO.this_cConjuge   = ALLTRIM(loc_oPg.txt_4c_Conjuge.Value)

        loc_oBO.this_nOpendes  = loc_oPg.obj_4c_TipoEndereco.Value
        loc_oBO.this_nEndigual = loc_oPg.obj_4c_EnderecosIguais.Value

        loc_oBO.this_lCkmov  = loc_oPg.chk_4c_Mov.Value
        loc_oBO.this_cDopes  = ALLTRIM(loc_oPg.txt_4c_Dopes.Value)
        loc_oBO.this_dDatasi = IIF(EMPTY(ALLTRIM(loc_oPg.txt_4c_DatasI.Value)), {}, ;
            CTOD(ALLTRIM(loc_oPg.txt_4c_DatasI.Value)))
        loc_oBO.this_dDatasf = IIF(EMPTY(ALLTRIM(loc_oPg.txt_4c_DatasF.Value)), {}, ;
            CTOD(ALLTRIM(loc_oPg.txt_4c_DatasF.Value)))
        loc_oBO.this_nValosi = loc_oPg.txt_4c_ValosI.Value
        loc_oBO.this_nValosf = loc_oPg.txt_4c_ValosF.Value
    ENDPROC

    *===========================================================================
    * BOParaForm - Copia as propriedades do BusinessObject para a pagina de
    * Dados (usado por Visualizar/Alterar/Buscar quando ha registro carregado).
    *===========================================================================
    PROCEDURE BOParaForm()
        LOCAL loc_oPg, loc_oBO
        loc_oPg = THIS.pgf_4c_Paginas.Page2
        loc_oBO = THIS.this_oBusinessObject

        loc_oPg.txt_4c_Codigo.Value    = ALLTRIM(loc_oBO.this_cCodigos)
        loc_oPg.txt_4c_Descricao.Value = ALLTRIM(loc_oBO.this_cDescs)
        loc_oPg.txt_4c_Regs.Value      = ALLTRIM(STR(loc_oBO.this_nNregis, 8))

        loc_oPg.chk_4c_Empresa.Value       = loc_oBO.this_lCkemps
        loc_oPg.chk_4c_Cadastro.Value      = loc_oBO.this_lCkcads
        loc_oPg.chk_4c_Vendedor.Value      = loc_oBO.this_lCkvends
        loc_oPg.chk_4c_Classificacao.Value = loc_oBO.this_lCkclass
        loc_oPg.chk_4c_Profissao.Value     = loc_oBO.this_lCkprofs
        loc_oPg.chk_4c_Situacao.Value      = loc_oBO.this_lCksitua
        loc_oPg.chk_4c_Sexo.Value          = loc_oBO.this_lCksexs
        loc_oPg.chk_4c_FaixaNomes.Value    = loc_oBO.this_lCkfnoms
        loc_oPg.chk_4c_Nomes.Value         = loc_oBO.this_lCknomes
        loc_oPg.chk_4c_RazaoSocial.Value   = loc_oBO.this_lCkrsocs
        loc_oPg.chk_4c_Pais.Value          = loc_oBO.this_lCkpais
        loc_oPg.chk_4c_Cep.Value           = loc_oBO.this_lCkceps
        loc_oPg.chk_4c_Bairro.Value        = loc_oBO.this_lCkbairs
        loc_oPg.chk_4c_Cidade.Value        = loc_oBO.this_lCkcids
        loc_oPg.chk_4c_Regiao.Value        = loc_oBO.this_lCkregis
        loc_oPg.chk_4c_Uf.Value            = loc_oBO.this_lCkests
        loc_oPg.chk_4c_Idade.Value         = loc_oBO.this_lCkidade
        loc_oPg.chk_4c_Aniversario.Value   = loc_oBO.this_lCkanis
        loc_oPg.chk_4c_UltimaCompra.Value  = loc_oBO.this_lCkults
        loc_oPg.chk_4c_Conjuge.Value       = loc_oBO.this_lCkconjuge
        loc_oPg.chk_4c_Mov.Value           = loc_oBO.this_lCkmov

        loc_oPg.txt_4c_CodEmpresa.Value   = ALLTRIM(loc_oBO.this_cCemps)
        loc_oPg.txt_4c_Empresa.Value      = ALLTRIM(loc_oBO.this_cDemps)
        loc_oPg.txt_4c_Cadastro.Value     = ALLTRIM(loc_oBO.this_cCadas)
        loc_oPg.txt_4c_Vendedor.Value     = ALLTRIM(loc_oBO.this_cVends)
        loc_oPg.txt_4c_ClassificaI.Value  = ALLTRIM(loc_oBO.this_cClassifis)
        loc_oPg.txt_4c_ClassificaF.Value  = ALLTRIM(loc_oBO.this_cClassifss)
        loc_oPg.txt_4c_Profissao.Value    = ALLTRIM(loc_oBO.this_cProfs)
        loc_oPg.txt_4c_Situacao.Value     = ALLTRIM(loc_oBO.this_cSitua)
        loc_oPg.txt_4c_FaixaNomesI.Value  = ALLTRIM(loc_oBO.this_cFaixais)
        loc_oPg.txt_4c_FaixaNomesF.Value  = ALLTRIM(loc_oBO.this_cFaixafs)
        loc_oPg.txt_4c_Nomes.Value        = ALLTRIM(loc_oBO.this_cNomes)
        loc_oPg.txt_4c_RazaoSocial.Value  = ALLTRIM(loc_oBO.this_cRsocs)
        loc_oPg.txt_4c_Pais.Value         = ALLTRIM(loc_oBO.this_cPaises)
        loc_oPg.txt_4c_CepI.Value         = ALLTRIM(loc_oBO.this_cCepis)
        loc_oPg.txt_4c_CepF.Value         = ALLTRIM(loc_oBO.this_cCepfs)
        loc_oPg.txt_4c_Bairro.Value       = ALLTRIM(loc_oBO.this_cBairs)
        loc_oPg.txt_4c_Cidade.Value       = ALLTRIM(loc_oBO.this_cCidades)
        loc_oPg.txt_4c_RegiaoI.Value      = ALLTRIM(loc_oBO.this_cRegiis)
        loc_oPg.txt_4c_RegiaoF.Value      = ALLTRIM(loc_oBO.this_cRegifs)
        loc_oPg.txt_4c_Uf.Value           = ALLTRIM(loc_oBO.this_cEsts)
        loc_oPg.txt_4c_AniversarioI.Value = ALLTRIM(loc_oBO.this_cAnivis)
        loc_oPg.txt_4c_AniversarioF.Value = ALLTRIM(loc_oBO.this_cAnivfs)
        loc_oPg.txt_4c_Conjuge.Value      = ALLTRIM(loc_oBO.this_cConjuge)
        loc_oPg.txt_4c_Dopes.Value        = ALLTRIM(loc_oBO.this_cDopes)

        loc_oPg.txt_4c_IdadeI.Value = IIF(loc_oBO.this_nIdadeis = 0, "", ALLTRIM(STR(loc_oBO.this_nIdadeis, 3)))
        loc_oPg.txt_4c_IdadeF.Value = IIF(loc_oBO.this_nIdadefs = 0, "", ALLTRIM(STR(loc_oBO.this_nIdadefs, 3)))
        loc_oPg.txt_4c_ValosI.Value = IIF(loc_oBO.this_nValosi = 0, "", ALLTRIM(STR(loc_oBO.this_nValosi, 11, 2)))
        loc_oPg.txt_4c_ValosF.Value = IIF(loc_oBO.this_nValosf = 0, "", ALLTRIM(STR(loc_oBO.this_nValosf, 11, 2)))

        loc_oPg.txt_4c_UltimaCompra.Value = IIF(EMPTY(loc_oBO.this_dUlts), "", DTOC(loc_oBO.this_dUlts))
        loc_oPg.txt_4c_DatasI.Value       = IIF(EMPTY(loc_oBO.this_dDatasi), "", DTOC(loc_oBO.this_dDatasi))
        loc_oPg.txt_4c_DatasF.Value       = IIF(EMPTY(loc_oBO.this_dDatasf), "", DTOC(loc_oBO.this_dDatasf))

        loc_oPg.obj_4c_OpcaoSituacao.Value   = IIF(loc_oBO.this_nOpsitua >= 1, loc_oBO.this_nOpsitua, 1)
        loc_oPg.obj_4c_Sexo.Value            = IIF(loc_oBO.this_nOpsexs >= 1, loc_oBO.this_nOpsexs, 1)
        loc_oPg.obj_4c_Cep.Value             = IIF(loc_oBO.this_nOptceps >= 1, loc_oBO.this_nOptceps, 1)
        loc_oPg.obj_4c_Idade.Value           = IIF(loc_oBO.this_nOpidade >= 1, loc_oBO.this_nOpidade, 1)
        loc_oPg.obj_4c_Aniversario.Value     = IIF(loc_oBO.this_nOpanis >= 1, loc_oBO.this_nOpanis, 1)
        loc_oPg.obj_4c_UltimaCompra.Value    = IIF(loc_oBO.this_nOptults >= 1, loc_oBO.this_nOptults, 1)
        loc_oPg.obj_4c_TipoNome.Value        = IIF(loc_oBO.this_nOptnrs >= 1, loc_oBO.this_nOptnrs, 1)
        loc_oPg.obj_4c_TipoEndereco.Value    = IIF(loc_oBO.this_nOpendes >= 1, loc_oBO.this_nOpendes, 1)
        loc_oPg.obj_4c_EnderecosIguais.Value = IIF(loc_oBO.this_nEndigual >= 1, loc_oBO.this_nEndigual, 1)
    ENDPROC

    *===========================================================================
    * Destroy - Libera recursos ao fechar o formulario
    *===========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigMlMlmBO.prg):
*====================================================================
* SigMlMlmBO.prg
*
* Business Object para SigMlMlm (Selecao de Filtro de Mailing)
* Tabela: SigMlItn (filtro de mailing - a tela "Pagina.Dados" do
*         legado grava neste cursor, crSigMlItn, conforme todos os
*         ControlSource do SIGMLMLM_form_codigo_fonte.txt)
* Chave:  codigos char(10)
*
* OBS: SigMlCab (PK cidchaves) e um cursor SECUNDARIO usado pelo
* legado apenas para gerar a lista de clientes resultante do filtro
* (Insert Into crSigMlCab From Memvar dentro do loop de processamento).
* Nao faz parte do CRUD principal deste formulario - sera tratado em
* metodo proprio nas fases seguintes, fora das propriedades this_*.
*
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigMlMlmBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigMlItn)
    this_cAnivfs        = ""    && anivfs      char(5)  NOT NULL
    this_cAnivis        = ""    && anivis      char(5)  NOT NULL
    this_lAtivos        = .F.   && ativos      bit      NOT NULL
    this_cCadas         = ""    && cadas       char(10) NOT NULL
    this_cCemps         = ""    && cemps       char(3)  NOT NULL
    this_cCepfs         = ""    && cepfs       char(5)  NOT NULL
    this_cCepis         = ""    && cepis       char(5)  NOT NULL
    this_cCidades       = ""    && cidades     char(30) NOT NULL
    this_lCkanis        = .F.   && ckanis      bit      NOT NULL
    this_lCkcads        = .F.   && ckcads      bit      NOT NULL
    this_lCkceps        = .F.   && ckceps      bit      NOT NULL
    this_lCkcids        = .F.   && ckcids      bit      NOT NULL
    this_lCkemps        = .F.   && ckemps      bit      NOT NULL
    this_lCkests        = .F.   && ckests      bit      NOT NULL
    this_lCkfnoms       = .F.   && ckfnoms     bit      NOT NULL
    this_lCknomes       = .F.   && cknomes     bit      NOT NULL
    this_lCkprofs       = .F.   && ckprofs     bit      NOT NULL
    this_lCkrsocs       = .F.   && ckrsocs     bit      NOT NULL
    this_lCksexs        = .F.   && cksexs      bit      NOT NULL
    this_lCkults        = .F.   && ckults      bit      NOT NULL
    this_cCodigos       = ""    && codigos     char(10) NOT NULL - PK
    this_dDatalts       = {}    && datalts     datetime NULL
    this_dDatins        = {}    && datins      datetime NULL
    this_cDemps         = ""    && demps       char(40) NOT NULL
    this_cDescs         = ""    && descs       char(30) NOT NULL
    this_nDestis        = 0     && destis      numeric(1,0) NOT NULL
    this_cEspelhos      = ""    && espelhos    char(8)  NOT NULL
    this_cEsts          = ""    && ests        char(2)  NOT NULL
    this_cFaixafs       = ""    && faixafs     char(20) NOT NULL
    this_cFaixais       = ""    && faixais     char(20) NOT NULL
    this_cNomes         = ""    && nomes       char(30) NOT NULL
    this_nNregis        = 0     && nregis      numeric(8,0) NOT NULL
    this_nOpsexs        = 0     && opsexs      numeric(1,0) NOT NULL
    this_nOptceps       = 0     && optceps     numeric(1,0) NOT NULL
    this_nOptnrs        = 0     && optnrs      numeric(1,0) NOT NULL
    this_nOptults       = 0     && optults     numeric(1,0) NOT NULL
    this_cProfs         = ""    && profs       char(30) NOT NULL
    this_cRsocs         = ""    && rsocs       char(30) NOT NULL
    this_dUlts          = {}    && ults        datetime NULL
    this_cUsualts       = ""    && usualts     char(10) NOT NULL
    this_cUsuins        = ""    && usuins      char(10) NOT NULL
    this_lCkclass       = .F.   && ckclass     bit      NOT NULL
    this_lCksituas      = .F.   && cksituas    bit      NOT NULL
    this_cClassifis     = ""    && classifis   char(10) NOT NULL
    this_cClassifss     = ""    && classifss   char(10) NOT NULL
    this_nSituas        = 0     && situas      numeric(1,0) NOT NULL
    this_lCkregis       = .F.   && ckregis     bit      NOT NULL
    this_lCksitua       = .F.   && cksitua     bit      NOT NULL
    this_nOpsitua       = 0     && opsitua     numeric(1,0) NOT NULL
    this_cRegifs        = ""    && regifs      char(10) NOT NULL
    this_cRegiis        = ""    && regiis      char(10) NOT NULL
    this_cSitua         = ""    && situa       char(3)  NOT NULL
    this_cLinhas        = ""    && linhas      char(10) NOT NULL
    this_lCkcivils      = .F.   && ckcivils    bit      NOT NULL
    this_nOpanis        = 0     && opanis      numeric(1,0) NOT NULL
    this_lCkdtents      = .F.   && ckdtents    bit      NOT NULL
    this_dDtents        = {}    && dtents      datetime NULL
    this_lCklinhas      = .F.   && cklinhas    bit      NOT NULL
    this_cTabufs        = ""    && tabufs      char(8)  NOT NULL
    this_nOpcivis       = 0     && opcivis     numeric(1,0) NOT NULL
    this_cBairs         = ""    && bairs       char(40) NOT NULL
    this_lCkbairs       = .F.   && ckbairs     bit      NOT NULL
    this_cEstados       = ""    && estados     char(60) NOT NULL
    this_cUnificas      = ""    && unificas    text     NULL
    this_lCkvends       = .F.   && ckvends     bit      NOT NULL
    this_cVends         = ""    && vends       char(10) NOT NULL
    this_cCclaemp1s     = ""    && cclaemp1s   char(15) NULL
    this_cCclaemp2s     = ""    && cclaemp2s   char(15) NULL
    this_cCgrpemp1s     = ""    && cgrpemp1s   char(15) NULL
    this_cCgrpemp2s     = ""    && cgrpemp2s   char(15) NULL
    this_cCidchaves     = ""    && cidchaves   char(20) NOT NULL - PK Fortyus
    this_lCkclagemps    = .F.   && ckclagemps  bit      NULL
    this_lCkidade       = .F.   && ckidade     bit      NOT NULL
    this_nIdadefs       = 0     && idadefs     numeric(3,0) NOT NULL
    this_nIdadeis       = 0     && idadeis     numeric(3,0) NOT NULL
    this_nOpidade       = 0     && opidade     numeric(1,0) NOT NULL
    this_cCparents      = ""    && cparents    char(10) NOT NULL
    this_lCkdtatus      = .F.   && ckdtatus    bit      NOT NULL
    this_dDtatus        = {}    && dtatus      datetime NULL
    this_nOpendes       = 0     && opendes     numeric(1,0) NOT NULL
    this_lCktlmk        = .F.   && cktlmk      bit      NOT NULL
    this_nOptlmk        = 0     && optlmk      numeric(1,0) NOT NULL
    this_lCkncomp       = .F.   && ckncomp     bit      NOT NULL
    this_lCkultcom      = .F.   && ckultcom    bit      NOT NULL
    this_dDtultcom      = {}    && dtultcom    datetime NULL
    this_lCkpais        = .F.   && ckpais      bit      NOT NULL
    this_cPaises        = ""    && paises      char(30) NOT NULL
    this_lCkmov         = .F.   && ckmov       bit      NOT NULL
    this_dDatasf        = {}    && datasf      datetime NULL
    this_dDatasi        = {}    && datasi      datetime NULL
    this_cDopes         = ""    && dopes       char(20) NOT NULL
    this_nEndigual      = 0     && endigual    numeric(1,0) NOT NULL
    this_cMtipomovs     = ""    && mtipomovs   text     NULL
    this_nValosf        = 0     && valosf      numeric(11,2) NOT NULL
    this_nValosi        = 0     && valosi      numeric(11,2) NOT NULL
    this_lCkconjuge     = .F.   && ckconjuge   bit      NOT NULL
    this_cConjuge       = ""    && conjuge     char(60) NOT NULL
    this_lCkpubls       = .F.   && ckpubls     bit      NOT NULL
    this_lCksegs        = .F.   && cksegs      bit      NOT NULL
    this_cFpubls        = ""    && fpubls      char(3)  NOT NULL
    this_cCodsegs       = ""    && codsegs     char(10) NOT NULL

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMlItn"
            THIS.this_cCampoChave = "codigos"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigMlMlmBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCodigos)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                THIS.this_cAnivfs       = TratarNulo(anivfs,    "")
                THIS.this_cAnivis       = TratarNulo(anivis,    "")
                THIS.this_lAtivos       = ConverterParaLogico(ativos)
                THIS.this_cCadas        = TratarNulo(cadas,     "")
                THIS.this_cCemps        = TratarNulo(cemps,     "")
                THIS.this_cCepfs        = TratarNulo(cepfs,     "")
                THIS.this_cCepis        = TratarNulo(cepis,     "")
                THIS.this_cCidades      = TratarNulo(cidades,   "")
                THIS.this_lCkanis       = ConverterParaLogico(ckanis)
                THIS.this_lCkcads       = ConverterParaLogico(ckcads)
                THIS.this_lCkceps       = ConverterParaLogico(ckceps)
                THIS.this_lCkcids       = ConverterParaLogico(ckcids)
                THIS.this_lCkemps       = ConverterParaLogico(ckemps)
                THIS.this_lCkests       = ConverterParaLogico(ckests)
                THIS.this_lCkfnoms      = ConverterParaLogico(ckfnoms)
                THIS.this_lCknomes      = ConverterParaLogico(cknomes)
                THIS.this_lCkprofs      = ConverterParaLogico(ckprofs)
                THIS.this_lCkrsocs      = ConverterParaLogico(ckrsocs)
                THIS.this_lCksexs       = ConverterParaLogico(cksexs)
                THIS.this_lCkults       = ConverterParaLogico(ckults)
                THIS.this_cCodigos      = TratarNulo(codigos,   "")
                THIS.this_dDatalts      = ConverterParaData(datalts)
                THIS.this_dDatins       = ConverterParaData(datins)
                THIS.this_cDemps        = TratarNulo(demps,     "")
                THIS.this_cDescs        = TratarNulo(descs,     "")
                THIS.this_nDestis       = TratarNulo(destis,    0)
                THIS.this_cEspelhos     = TratarNulo(espelhos,  "")
                THIS.this_cEsts         = TratarNulo(ests,      "")
                THIS.this_cFaixafs      = TratarNulo(faixafs,   "")
                THIS.this_cFaixais      = TratarNulo(faixais,   "")
                THIS.this_cNomes        = TratarNulo(nomes,     "")
                THIS.this_nNregis       = TratarNulo(nregis,    0)
                THIS.this_nOpsexs       = TratarNulo(opsexs,    0)
                THIS.this_nOptceps      = TratarNulo(optceps,   0)
                THIS.this_nOptnrs       = TratarNulo(optnrs,    0)
                THIS.this_nOptults      = TratarNulo(optults,   0)
                THIS.this_cProfs        = TratarNulo(profs,     "")
                THIS.this_cRsocs        = TratarNulo(rsocs,     "")
                THIS.this_dUlts         = ConverterParaData(ults)
                THIS.this_cUsualts      = TratarNulo(usualts,   "")
                THIS.this_cUsuins       = TratarNulo(usuins,    "")
                THIS.this_lCkclass      = ConverterParaLogico(ckclass)
                THIS.this_lCksituas     = ConverterParaLogico(cksituas)
                THIS.this_cClassifis    = TratarNulo(classifis, "")
                THIS.this_cClassifss    = TratarNulo(classifss, "")
                THIS.this_nSituas       = TratarNulo(situas,    0)
                THIS.this_lCkregis      = ConverterParaLogico(ckregis)
                THIS.this_lCksitua      = ConverterParaLogico(cksitua)
                THIS.this_nOpsitua      = TratarNulo(opsitua,   0)
                THIS.this_cRegifs       = TratarNulo(regifs,    "")
                THIS.this_cRegiis       = TratarNulo(regiis,    "")
                THIS.this_cSitua        = TratarNulo(situa,     "")
                THIS.this_cLinhas       = TratarNulo(linhas,    "")
                THIS.this_lCkcivils     = ConverterParaLogico(ckcivils)
                THIS.this_nOpanis       = TratarNulo(opanis,    0)
                THIS.this_lCkdtents     = ConverterParaLogico(ckdtents)
                THIS.this_dDtents       = ConverterParaData(dtents)
                THIS.this_lCklinhas     = ConverterParaLogico(cklinhas)
                THIS.this_cTabufs       = TratarNulo(tabufs,    "")
                THIS.this_nOpcivis      = TratarNulo(opcivis,   0)
                THIS.this_cBairs        = TratarNulo(bairs,     "")
                THIS.this_lCkbairs      = ConverterParaLogico(ckbairs)
                THIS.this_cEstados      = TratarNulo(estados,   "")
                THIS.this_cUnificas     = TratarNulo(unificas,  "")
                THIS.this_lCkvends      = ConverterParaLogico(ckvends)
                THIS.this_cVends        = TratarNulo(vends,     "")
                THIS.this_cCclaemp1s    = TratarNulo(cclaemp1s, "")
                THIS.this_cCclaemp2s    = TratarNulo(cclaemp2s, "")
                THIS.this_cCgrpemp1s    = TratarNulo(cgrpemp1s, "")
                THIS.this_cCgrpemp2s    = TratarNulo(cgrpemp2s, "")
                THIS.this_cCidchaves    = TratarNulo(cidchaves, "")
                THIS.this_lCkclagemps   = ConverterParaLogico(ckclagemps)
                THIS.this_lCkidade      = ConverterParaLogico(ckidade)
                THIS.this_nIdadefs      = TratarNulo(idadefs,   0)
                THIS.this_nIdadeis      = TratarNulo(idadeis,   0)
                THIS.this_nOpidade      = TratarNulo(opidade,   0)
                THIS.this_cCparents     = TratarNulo(cparents,  "")
                THIS.this_lCkdtatus     = ConverterParaLogico(ckdtatus)
                THIS.this_dDtatus       = ConverterParaData(dtatus)
                THIS.this_nOpendes      = TratarNulo(opendes,   0)
                THIS.this_lCktlmk       = ConverterParaLogico(cktlmk)
                THIS.this_nOptlmk       = TratarNulo(optlmk,    0)
                THIS.this_lCkncomp      = ConverterParaLogico(ckncomp)
                THIS.this_lCkultcom     = ConverterParaLogico(ckultcom)
                THIS.this_dDtultcom     = ConverterParaData(dtultcom)
                THIS.this_lCkpais       = ConverterParaLogico(ckpais)
                THIS.this_cPaises       = TratarNulo(paises,    "")
                THIS.this_lCkmov        = ConverterParaLogico(ckmov)
                THIS.this_dDatasf       = ConverterParaData(datasf)
                THIS.this_dDatasi       = ConverterParaData(datasi)
                THIS.this_cDopes        = TratarNulo(dopes,     "")
                THIS.this_nEndigual     = TratarNulo(endigual,  0)
                THIS.this_cMtipomovs    = TratarNulo(mtipomovs, "")
                THIS.this_nValosf       = TratarNulo(valosf,    0)
                THIS.this_nValosi       = TratarNulo(valosi,    0)
                THIS.this_lCkconjuge    = ConverterParaLogico(ckconjuge)
                THIS.this_cConjuge      = TratarNulo(conjuge,   "")
                THIS.this_lCkpubls      = ConverterParaLogico(ckpubls)
                THIS.this_lCksegs       = ConverterParaLogico(cksegs)
                THIS.this_cFpubls       = TratarNulo(fpubls,    "")
                THIS.this_cCodsegs      = TratarNulo(codsegs,   "")

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigMlMlmBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigMlItn
    * Codigos (PK) e Cidchaves (PK Fortyus) sao gerados aqui, nunca pelo
    * Form - getCodigos tem When=.F. no legado (campo sempre read-only).
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            *-- Transcrito do legado (Grupo_op.Click, Case 'INSERIR'):
            *-- pCod = Substr(Sys(2015),3,10) / Ativos With .T. / UsuIns + DatIns
            THIS.this_cCodigos   = SUBSTR(SYS(2015), 3, 10)
            THIS.this_cCidchaves = fUniqueIds()
            THIS.this_lAtivos    = .T.
            THIS.this_cUsuins    = ALLTRIM(gc_4c_UsuarioLogado)
            THIS.this_dDatins    = DATETIME()

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigMlItn (
                    anivfs, anivis, ativos, cadas, cemps, cepfs, cepis, cidades,
                    ckanis, ckcads, ckceps, ckcids, ckemps, ckests, ckfnoms, cknomes,
                    ckprofs, ckrsocs, cksexs, ckults, codigos, datalts, datins, demps,
                    descs, destis, espelhos, ests, faixafs, faixais, nomes, nregis,
                    opsexs, optceps, optnrs, optults, profs, rsocs, ults, usualts,
                    usuins, ckclass, cksituas, classifis, classifss, situas, ckregis,
                    cksitua, opsitua, regifs, regiis, situa, linhas, ckcivils, opanis,
                    ckdtents, dtents, cklinhas, tabufs, opcivis, bairs, ckbairs,
                    estados, unificas, ckvends, vends, cclaemp1s, cclaemp2s,
                    cgrpemp1s, cgrpemp2s, cidchaves, ckclagemps, ckidade, idadefs,
                    idadeis, opidade, cparents, ckdtatus, dtatus, opendes, cktlmk,
                    optlmk, ckncomp, ckultcom, dtultcom, ckpais, paises, ckmov,
                    datasf, datasi, dopes, endigual, mtipomovs, valosf, valosi,
                    ckconjuge, conjuge, ckpubls, cksegs, fpubls, codsegs
                )
                VALUES (
                    <<EscaparSQL(THIS.this_cAnivfs)>>, <<EscaparSQL(THIS.this_cAnivis)>>,
                    <<IIF(THIS.this_lAtivos, 1, 0)>>, <<EscaparSQL(THIS.this_cCadas)>>,
                    <<EscaparSQL(THIS.this_cCemps)>>, <<EscaparSQL(THIS.this_cCepfs)>>,
                    <<EscaparSQL(THIS.this_cCepis)>>, <<EscaparSQL(THIS.this_cCidades)>>,
                    <<IIF(THIS.this_lCkanis, 1, 0)>>, <<IIF(THIS.this_lCkcads, 1, 0)>>,
                    <<IIF(THIS.this_lCkceps, 1, 0)>>, <<IIF(THIS.this_lCkcids, 1, 0)>>,
                    <<IIF(THIS.this_lCkemps, 1, 0)>>, <<IIF(THIS.this_lCkests, 1, 0)>>,
                    <<IIF(THIS.this_lCkfnoms, 1, 0)>>, <<IIF(THIS.this_lCknomes, 1, 0)>>,
                    <<IIF(THIS.this_lCkprofs, 1, 0)>>, <<IIF(THIS.this_lCkrsocs, 1, 0)>>,
                    <<IIF(THIS.this_lCksexs, 1, 0)>>, <<IIF(THIS.this_lCkults, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cCodigos)>>, <<FormatarDataSQL(THIS.this_dDatalts)>>,
                    <<FormatarDataSQL(THIS.this_dDatins)>>, <<EscaparSQL(THIS.this_cDemps)>>,
                    <<EscaparSQL(THIS.this_cDescs)>>, <<FormatarNumeroSQL(THIS.this_nDestis, 0)>>,
                    <<EscaparSQL(THIS.this_cEspelhos)>>, <<EscaparSQL(THIS.this_cEsts)>>,
                    <<EscaparSQL(THIS.this_cFaixafs)>>, <<EscaparSQL(THIS.this_cFaixais)>>,
                    <<EscaparSQL(THIS.this_cNomes)>>, <<FormatarNumeroSQL(THIS.this_nNregis, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOpsexs, 0)>>, <<FormatarNumeroSQL(THIS.this_nOptceps, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOptnrs, 0)>>, <<FormatarNumeroSQL(THIS.this_nOptults, 0)>>,
                    <<EscaparSQL(THIS.this_cProfs)>>, <<EscaparSQL(THIS.this_cRsocs)>>,
                    <<FormatarDataSQL(THIS.this_dUlts)>>, <<EscaparSQL(THIS.this_cUsualts)>>,
                    <<EscaparSQL(THIS.this_cUsuins)>>, <<IIF(THIS.this_lCkclass, 1, 0)>>,
                    <<IIF(THIS.this_lCksituas, 1, 0)>>, <<EscaparSQL(THIS.this_cClassifis)>>,
                    <<EscaparSQL(THIS.this_cClassifss)>>, <<FormatarNumeroSQL(THIS.this_nSituas, 0)>>,
                    <<IIF(THIS.this_lCkregis, 1, 0)>>, <<IIF(THIS.this_lCksitua, 1, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOpsitua, 0)>>, <<EscaparSQL(THIS.this_cRegifs)>>,
                    <<EscaparSQL(THIS.this_cRegiis)>>, <<EscaparSQL(THIS.this_cSitua)>>,
                    <<EscaparSQL(THIS.this_cLinhas)>>, <<IIF(THIS.this_lCkcivils, 1, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOpanis, 0)>>, <<IIF(THIS.this_lCkdtents, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDtents)>>, <<IIF(THIS.this_lCklinhas, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cTabufs)>>, <<FormatarNumeroSQL(THIS.this_nOpcivis, 0)>>,
                    <<EscaparSQL(THIS.this_cBairs)>>, <<IIF(THIS.this_lCkbairs, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cEstados)>>,
                    <<IIF(EMPTY(THIS.this_cUnificas), "NULL", EscaparSQL(THIS.this_cUnificas))>>,
                    <<IIF(THIS.this_lCkvends, 1, 0)>>, <<EscaparSQL(THIS.this_cVends)>>,
                    <<IIF(EMPTY(THIS.this_cCclaemp1s), "NULL", EscaparSQL(THIS.this_cCclaemp1s))>>,
                    <<IIF(EMPTY(THIS.this_cCclaemp2s), "NULL", EscaparSQL(THIS.this_cCclaemp2s))>>,
                    <<IIF(EMPTY(THIS.this_cCgrpemp1s), "NULL", EscaparSQL(THIS.this_cCgrpemp1s))>>,
                    <<IIF(EMPTY(THIS.this_cCgrpemp2s), "NULL", EscaparSQL(THIS.this_cCgrpemp2s))>>,
                    <<EscaparSQL(THIS.this_cCidchaves)>>, <<IIF(THIS.this_lCkclagemps, 1, 0)>>,
                    <<IIF(THIS.this_lCkidade, 1, 0)>>, <<FormatarNumeroSQL(THIS.this_nIdadefs, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nIdadeis, 0)>>, <<FormatarNumeroSQL(THIS.this_nOpidade, 0)>>,
                    <<EscaparSQL(THIS.this_cCparents)>>, <<IIF(THIS.this_lCkdtatus, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDtatus)>>, <<FormatarNumeroSQL(THIS.this_nOpendes, 0)>>,
                    <<IIF(THIS.this_lCktlmk, 1, 0)>>, <<FormatarNumeroSQL(THIS.this_nOptlmk, 0)>>,
                    <<IIF(THIS.this_lCkncomp, 1, 0)>>, <<IIF(THIS.this_lCkultcom, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDtultcom)>>, <<IIF(THIS.this_lCkpais, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cPaises)>>, <<IIF(THIS.this_lCkmov, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDatasf)>>, <<FormatarDataSQL(THIS.this_dDatasi)>>,
                    <<EscaparSQL(THIS.this_cDopes)>>, <<FormatarNumeroSQL(THIS.this_nEndigual, 0)>>,
                    <<IIF(EMPTY(THIS.this_cMtipomovs), "NULL", EscaparSQL(THIS.this_cMtipomovs))>>,
                    <<FormatarNumeroSQL(THIS.this_nValosf, 2)>>, <<FormatarNumeroSQL(THIS.this_nValosi, 2)>>,
                    <<IIF(THIS.this_lCkconjuge, 1, 0)>>, <<EscaparSQL(THIS.this_cConjuge)>>,
                    <<IIF(THIS.this_lCkpubls, 1, 0)>>, <<IIF(THIS.this_lCksegs, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cFpubls)>>, <<EscaparSQL(THIS.this_cCodsegs)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigMlMlmBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigMlItn
    * cidchaves (PK Fortyus) NUNCA eh alterado apos o Inserir.
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cUsualts = ALLTRIM(gc_4c_UsuarioLogado)
            THIS.this_dDatalts = DATETIME()

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigMlItn
                SET anivfs     = <<EscaparSQL(THIS.this_cAnivfs)>>,
                    anivis      = <<EscaparSQL(THIS.this_cAnivis)>>,
                    ativos      = <<IIF(THIS.this_lAtivos, 1, 0)>>,
                    cadas       = <<EscaparSQL(THIS.this_cCadas)>>,
                    cemps       = <<EscaparSQL(THIS.this_cCemps)>>,
                    cepfs       = <<EscaparSQL(THIS.this_cCepfs)>>,
                    cepis       = <<EscaparSQL(THIS.this_cCepis)>>,
                    cidades     = <<EscaparSQL(THIS.this_cCidades)>>,
                    ckanis      = <<IIF(THIS.this_lCkanis, 1, 0)>>,
                    ckcads      = <<IIF(THIS.this_lCkcads, 1, 0)>>,
                    ckceps      = <<IIF(THIS.this_lCkceps, 1, 0)>>,
                    ckcids      = <<IIF(THIS.this_lCkcids, 1, 0)>>,
                    ckemps      = <<IIF(THIS.this_lCkemps, 1, 0)>>,
                    ckests      = <<IIF(THIS.this_lCkests, 1, 0)>>,
                    ckfnoms     = <<IIF(THIS.this_lCkfnoms, 1, 0)>>,
                    cknomes     = <<IIF(THIS.this_lCknomes, 1, 0)>>,
                    ckprofs     = <<IIF(THIS.this_lCkprofs, 1, 0)>>,
                    ckrsocs     = <<IIF(THIS.this_lCkrsocs, 1, 0)>>,
                    cksexs      = <<IIF(THIS.this_lCksexs, 1, 0)>>,
                    ckults      = <<IIF(THIS.this_lCkults, 1, 0)>>,
                    datalts     = <<FormatarDataSQL(THIS.this_dDatalts)>>,
                    datins      = <<FormatarDataSQL(THIS.this_dDatins)>>,
                    demps       = <<EscaparSQL(THIS.this_cDemps)>>,
                    descs       = <<EscaparSQL(THIS.this_cDescs)>>,
                    destis      = <<FormatarNumeroSQL(THIS.this_nDestis, 0)>>,
                    espelhos    = <<EscaparSQL(THIS.this_cEspelhos)>>,
                    ests        = <<EscaparSQL(THIS.this_cEsts)>>,
                    faixafs     = <<EscaparSQL(THIS.this_cFaixafs)>>,
                    faixais     = <<EscaparSQL(THIS.this_cFaixais)>>,
                    nomes       = <<EscaparSQL(THIS.this_cNomes)>>,
                    nregis      = <<FormatarNumeroSQL(THIS.this_nNregis, 0)>>,
                    opsexs      = <<FormatarNumeroSQL(THIS.this_nOpsexs, 0)>>,
                    optceps     = <<FormatarNumeroSQL(THIS.this_nOptceps, 0)>>,
                    optnrs      = <<FormatarNumeroSQL(THIS.this_nOptnrs, 0)>>,
                    optults     = <<FormatarNumeroSQL(THIS.this_nOptults, 0)>>,
                    profs       = <<EscaparSQL(THIS.this_cProfs)>>,
                    rsocs       = <<EscaparSQL(THIS.this_cRsocs)>>,
                    ults        = <<FormatarDataSQL(THIS.this_dUlts)>>,
                    usualts     = <<EscaparSQL(THIS.this_cUsualts)>>,
                    usuins      = <<EscaparSQL(THIS.this_cUsuins)>>,
                    ckclass     = <<IIF(THIS.this_lCkclass, 1, 0)>>,
                    cksituas    = <<IIF(THIS.this_lCksituas, 1, 0)>>,
                    classifis   = <<EscaparSQL(THIS.this_cClassifis)>>,
                    classifss   = <<EscaparSQL(THIS.this_cClassifss)>>,
                    situas      = <<FormatarNumeroSQL(THIS.this_nSituas, 0)>>,
                    ckregis     = <<IIF(THIS.this_lCkregis, 1, 0)>>,
                    cksitua     = <<IIF(THIS.this_lCksitua, 1, 0)>>,
                    opsitua     = <<FormatarNumeroSQL(THIS.this_nOpsitua, 0)>>,
                    regifs      = <<EscaparSQL(THIS.this_cRegifs)>>,
                    regiis      = <<EscaparSQL(THIS.this_cRegiis)>>,
                    situa       = <<EscaparSQL(THIS.this_cSitua)>>,
                    linhas      = <<EscaparSQL(THIS.this_cLinhas)>>,
                    ckcivils    = <<IIF(THIS.this_lCkcivils, 1, 0)>>,
                    opanis      = <<FormatarNumeroSQL(THIS.this_nOpanis, 0)>>,
                    ckdtents    = <<IIF(THIS.this_lCkdtents, 1, 0)>>,
                    dtents      = <<FormatarDataSQL(THIS.this_dDtents)>>,
                    cklinhas    = <<IIF(THIS.this_lCklinhas, 1, 0)>>,
                    tabufs      = <<EscaparSQL(THIS.this_cTabufs)>>,
                    opcivis     = <<FormatarNumeroSQL(THIS.this_nOpcivis, 0)>>,
                    bairs       = <<EscaparSQL(THIS.this_cBairs)>>,
                    ckbairs     = <<IIF(THIS.this_lCkbairs, 1, 0)>>,
                    estados     = <<EscaparSQL(THIS.this_cEstados)>>,
                    unificas    = <<IIF(EMPTY(THIS.this_cUnificas), "NULL", EscaparSQL(THIS.this_cUnificas))>>,
                    ckvends     = <<IIF(THIS.this_lCkvends, 1, 0)>>,
                    vends       = <<EscaparSQL(THIS.this_cVends)>>,
                    cclaemp1s   = <<IIF(EMPTY(THIS.this_cCclaemp1s), "NULL", EscaparSQL(THIS.this_cCclaemp1s))>>,
                    cclaemp2s   = <<IIF(EMPTY(THIS.this_cCclaemp2s), "NULL", EscaparSQL(THIS.this_cCclaemp2s))>>,
                    cgrpemp1s   = <<IIF(EMPTY(THIS.this_cCgrpemp1s), "NULL", EscaparSQL(THIS.this_cCgrpemp1s))>>,
                    cgrpemp2s   = <<IIF(EMPTY(THIS.this_cCgrpemp2s), "NULL", EscaparSQL(THIS.this_cCgrpemp2s))>>,
                    ckclagemps  = <<IIF(THIS.this_lCkclagemps, 1, 0)>>,
                    ckidade     = <<IIF(THIS.this_lCkidade, 1, 0)>>,
                    idadefs     = <<FormatarNumeroSQL(THIS.this_nIdadefs, 0)>>,
                    idadeis     = <<FormatarNumeroSQL(THIS.this_nIdadeis, 0)>>,
                    opidade     = <<FormatarNumeroSQL(THIS.this_nOpidade, 0)>>,
                    cparents    = <<EscaparSQL(THIS.this_cCparents)>>,
                    ckdtatus    = <<IIF(THIS.this_lCkdtatus, 1, 0)>>,
                    dtatus      = <<FormatarDataSQL(THIS.this_dDtatus)>>,
                    opendes     = <<FormatarNumeroSQL(THIS.this_nOpendes, 0)>>,
                    cktlmk      = <<IIF(THIS.this_lCktlmk, 1, 0)>>,
                    optlmk      = <<FormatarNumeroSQL(THIS.this_nOptlmk, 0)>>,
                    ckncomp     = <<IIF(THIS.this_lCkncomp, 1, 0)>>,
                    ckultcom    = <<IIF(THIS.this_lCkultcom, 1, 0)>>,
                    dtultcom    = <<FormatarDataSQL(THIS.this_dDtultcom)>>,
                    ckpais      = <<IIF(THIS.this_lCkpais, 1, 0)>>,
                    paises      = <<EscaparSQL(THIS.this_cPaises)>>,
                    ckmov       = <<IIF(THIS.this_lCkmov, 1, 0)>>,
                    datasf      = <<FormatarDataSQL(THIS.this_dDatasf)>>,
                    datasi      = <<FormatarDataSQL(THIS.this_dDatasi)>>,
                    dopes       = <<EscaparSQL(THIS.this_cDopes)>>,
                    endigual    = <<FormatarNumeroSQL(THIS.this_nEndigual, 0)>>,
                    mtipomovs   = <<IIF(EMPTY(THIS.this_cMtipomovs), "NULL", EscaparSQL(THIS.this_cMtipomovs))>>,
                    valosf      = <<FormatarNumeroSQL(THIS.this_nValosf, 2)>>,
                    valosi      = <<FormatarNumeroSQL(THIS.this_nValosi, 2)>>,
                    ckconjuge   = <<IIF(THIS.this_lCkconjuge, 1, 0)>>,
                    conjuge     = <<EscaparSQL(THIS.this_cConjuge)>>,
                    ckpubls     = <<IIF(THIS.this_lCkpubls, 1, 0)>>,
                    cksegs      = <<IIF(THIS.this_lCksegs, 1, 0)>>,
                    fpubls      = <<EscaparSQL(THIS.this_cFpubls)>>,
                    codsegs     = <<EscaparSQL(THIS.this_cCodsegs)>>
                WHERE codigos = <<EscaparSQL(THIS.this_cCodigos)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigMlMlmBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui registro de SigMlItn (e SigMlCab, se houver
    * lista resultante gerada - transcrito do legado, que exclui as duas
    * tabelas pelo mesmo Codigos dentro do mesmo metodo de exclusao)
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigMlItn WHERE codigos = " + EscaparSQL(THIS.this_cCodigos)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado < 0
                MostrarErro("Erro ao excluir filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                *-- Transcrito do legado (Delete From SigMlCab Where Codigos = ?pCod)
                loc_cSQL = "DELETE FROM SigMlCab WHERE codigos = " + EscaparSQL(THIS.this_cCodigos)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("DELETE")
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao excluir lista resultante do filtro:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "SigMlMlmBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Busca registros com filtro opcional
    * Retorna cursor_4c_Dados com codigos, descs, usuins, datins, nregis
    * (colunas exigidas pelo Grid da Lista - .pfSqlTabela(1).pColuna do legado)
    * Ordem igual ao legado (.AddCursor('SigMlItn', ..., 'DatIns, Codigos'))
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados (codigos C(10), descs C(30), usuins C(10), datins T, nregis N(8,0))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                loc_cSQL = "SELECT codigos, descs, usuins, datins, nregis FROM SigMlItn"

                IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
                    loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
                ENDIF

                loc_cSQL = loc_cSQL + " ORDER BY datins, codigos"

                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao buscar filtros de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, "SigMlMlmBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega registro pela chave primaria (codigos)
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT anivfs, anivis, ativos, cadas, cemps, cepfs, cepis, cidades,
                    ckanis, ckcads, ckceps, ckcids, ckemps, ckests, ckfnoms, cknomes,
                    ckprofs, ckrsocs, cksexs, ckults, codigos, datalts, datins, demps,
                    descs, destis, espelhos, ests, faixafs, faixais, nomes, nregis,
                    opsexs, optceps, optnrs, optults, profs, rsocs, ults, usualts,
                    usuins, ckclass, cksituas, classifis, classifss, situas, ckregis,
                    cksitua, opsitua, regifs, regiis, situa, linhas, ckcivils, opanis,
                    ckdtents, dtents, cklinhas, tabufs, opcivis, bairs, ckbairs,
                    estados, unificas, ckvends, vends, cclaemp1s, cclaemp2s,
                    cgrpemp1s, cgrpemp2s, cidchaves, ckclagemps, ckidade, idadefs,
                    idadeis, opidade, cparents, ckdtatus, dtatus, opendes, cktlmk,
                    optlmk, ckncomp, ckultcom, dtultcom, ckpais, paises, ckmov,
                    datasf, datasi, dopes, endigual, mtipomovs, valosf, valosi,
                    ckconjuge, conjuge, ckpubls, cksegs, fpubls, codsegs
                FROM SigMlItn
                WHERE codigos = <<EscaparSQL(par_cCodigo)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Carrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                    THIS.this_lNovoRegistro = .F.
                ELSE
                    MsgAviso("Filtro de mailing n" + CHR(227) + "o encontrado!")
                ENDIF

                IF USED("cursor_4c_Carrega")
                    USE IN cursor_4c_Carrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar:" + CHR(13) + loException.Message, "SigMlMlmBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

