# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06_testForm
- Tentativa: 8/10
- Mensagem: Teste de formulario falhou com exit code 1.

## CONTEXTO DO ERRO

### LOG DA ETAPA (06_testForm):
[2026-12-09 22:48:36] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-09 22:48:36] [INFO] Config FPW: (nao fornecido)
[2026-12-09 22:48:36] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-09 22:48:36] [INFO] Timeout: 300 segundos
[2026-12-09 22:48:36] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_zgl22vng.prg
[2026-12-09 22:48:36] [INFO] Conteudo do wrapper:
[2026-12-09 22:48:36] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'FormSigMdMll', 'C:\4c\tasks\task857\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSigMdMll', 'C:\4c\tasks\task857\logs\06_testForm.log'
QUIT

[2026-12-09 22:48:36] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_zgl22vng.prg
[2026-12-09 22:48:36] [INFO] VFP output esperado em: C:\4c\tasks\task857\vfp_output.txt
[2026-12-09 22:48:36] [INFO] Executando Visual FoxPro 9...
[2026-12-09 22:48:36] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_zgl22vng.prg
[2026-12-09 22:48:36] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_zgl22vng.prg
[2026-12-09 22:48:36] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: FormSigMdMll
Inicio: 09/12/2026 22:48:36

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
ERRO - Falha na conexao SQL:
       Codigo: 1526
       Mensagem: Connectivity error: [Microsoft][ODBC SQL Server Driver][DBNETLIB]SQL Server inexistente ou acesso negado.

=== RESULTADO DO TESTE ===
Fim: 09/12/2026 22:49:46
Duracao: 70 segundos
Return Code: 1
Status: ERRO AO CRIAR OBJETO

===========================
[2026-12-09 22:49:46] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-09 22:49:46] [INFO] VFP9 finalizado em 70.5003123 segundos
[2026-12-09 22:49:46] [INFO] Exit Code: 
[2026-12-09 22:49:46] [INFO] 
[2026-12-09 22:49:46] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-09 22:49:46] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_zgl22vng.prg
[2026-12-09 22:49:46] [INFO] 
[2026-12-09 22:49:46] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-09 22:49:46] [INFO] * Auto-generated wrapper for parameters
[2026-12-09 22:49:46] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-09 22:49:46] [INFO] * Parameters: 'FormSigMdMll', 'C:\4c\tasks\task857\logs\06_testForm.log'
[2026-12-09 22:49:46] [INFO] 
[2026-12-09 22:49:46] [INFO] * Anti-dialog protections for unattended execution
[2026-12-09 22:49:46] [INFO] SET SAFETY OFF
[2026-12-09 22:49:46] [INFO] SET RESOURCE OFF
[2026-12-09 22:49:46] [INFO] SET TALK OFF
[2026-12-09 22:49:46] [INFO] SET NOTIFY OFF
[2026-12-09 22:49:46] [INFO] SYS(2335, 0)
[2026-12-09 22:49:46] [INFO] 
[2026-12-09 22:49:46] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSigMdMll', 'C:\4c\tasks\task857\logs\06_testForm.log'
[2026-12-09 22:49:46] [INFO] QUIT
[2026-12-09 22:49:46] [INFO] 
[2026-12-09 22:49:46] [INFO] === Fim do Wrapper.prg ===
[2026-12-09 22:49:46] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigMdMll.prg):
*==============================================================================
* FormSigMdMll.prg - Formulario de Selecao Manual de Mailing
* Migrado de: SigMdMll.SCX (frmcadastro)
*==============================================================================

DEFINE CLASS FormSigMdMll AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Sele" + CHR(231) + CHR(227) + "o Manual de Mailing"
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
    this_nOrdemGrade     = 1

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
            THIS.this_oBusinessObject = CREATEOBJECT("SigMdMllBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SigMdMllBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigMdMll.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSigMdMll:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigMdMll.InicializarForm")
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
    * ConfigurarPaginaLista - Configura Page1 (lista de criterios de mailing)
    * Cabecalho (regra CLAUDE.md #11), botoes CRUD (Grupo_op/Grupo_Saida no
    * legado - regra #10) e grid de listagem. Dados carregados por CarregarLista().
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina, loc_oGrid
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado) - PRIMEIRO AddObject da pagina
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top         = 29
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
        WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
            .Caption   = THIS.Caption
            .Top       = 15
            .Left      = 10
            .Width     = 769
            .Height    = 40
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
        WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
            .Caption   = THIS.Caption
            .Top       = 18
            .Left      = 10
            .Width     = 769
            .Height    = 46
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(255, 255, 255)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- Container Botoes CRUD (Grupo_op no legado: Left=536, Top=-1, Width=390, Height=85)
        *-- Canonico: Left=542, Top=29 (compensacao PageFrame).
        *-- Grupo_op legado: Inserir/Consultar/Alterar/Excluir/procurar -> Incluir/Visualizar/Alterar/Excluir/Buscar
        loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
        WITH loc_oPagina.cnt_4c_Botoes
            .Top         = 29
            .Left        = 542
            .Width       = 390
            .Height      = 85
            .BackStyle = 1
            .BackColor = RGB(255, 255, 255)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Incluir", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir
            .Caption         = "Incluir"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")

        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
            .Caption         = "Visualizar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")

        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
            .Caption         = "Alterar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 155
            .Width           = 75
            .Height          = 75
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")

        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
            .Caption         = "Excluir"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 230
            .Width           = 75
            .Height          = 75
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")

        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
            .Caption         = "Buscar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 305
            .Width           = 75
            .Height          = 75
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")

        *-- Container Encerrar (padrao canonico CLAUDE.md #10 - prevalece sobre o SCX legado)
        *-- Grupo_Saida legado: SAIR -> Encerrar
        loc_oPagina.AddObject("cnt_4c_Saida", "Container")
        WITH loc_oPagina.cnt_4c_Saida
            .Top         = 29
            .Left        = 917
            .Width       = 90
            .Height      = 85
            .BackStyle = 1
            .BackColor = RGB(255, 255, 255)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")

        *-- Grid de listagem (Grade no legado: Top=108, Left=18, Width=959, Height=470)
        *-- Compensacao PageFrame: Top = 108+29 = 137. Dados carregados por CarregarLista().
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        loc_oGrid = loc_oPagina.grd_4c_Lista
        WITH loc_oGrid
            .Top                = 137
            .Left               = 18
            .Width              = 959
            .Height             = 470
            .FontName           = "Verdana"
            .FontSize           = 8
            .ForeColor          = RGB(90, 90, 90)
            .BackColor          = RGB(255, 255, 255)
            .GridLineColor      = RGB(238, 238, 238)
            .GridLines          = 3
            .HighlightBackColor = RGB(255, 255, 255)
            .HighlightForeColor = RGB(15, 41, 104)
            .HighlightStyle     = 2
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .RowHeight          = 16
            .ScrollBars         = 2
            .Visible            = .T.
        ENDWITH
        BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GridListaAfterRowColChange")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Configura Page2 (grade de clientes da selecao):
    * cabecalho (regra CLAUDE.md #11), container de botoes de acao, campos
    * Say2/Get_descs, Say1/Get_icli/Get_dicli, getCpf, shape, botoes
    * Limpa/Exclui e GridC. Lookups/validacoes dos campos ficam em
    * ValidarIcliLostFocus/ValidarDicliLostFocus/ValidarCpfLostFocus.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (regra CLAUDE.md #11 - faixa nas DUAS paginas)
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top         = 29
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
        WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
            .Caption   = THIS.Caption
            .Top       = 15
            .Left      = 10
            .Width     = 769
            .Height    = 40
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
        WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
            .Caption   = THIS.Caption
            .Top       = 18
            .Left      = 10
            .Width     = 769
            .Height    = 46
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(255, 255, 255)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- Container Botoes de Acao (Grupo_Salva no legado: Left=814, Top=13, Width=160, Height=85)
        *-- Canonico: Left=842, Top=33 (4+29 compensacao).
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 33
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle = 1
            .BackColor = RGB(255, 255, 255)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botoes Confirmar/Cancelar (Salva/Cancelar no legado).
        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            .Caption         = "Confirmar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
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
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")

        *-- Label Descricao (Say2 no legado) - visivel so no modo PROCURAR
        *-- (Grupo_op.Click troca Say1/Get_icli/Get_dicli <-> Say2/Get_descs)
        loc_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.lbl_4c_Label2
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o : "
            .Top       = 46
            .Left      = 85
            .Width     = 65
            .Height    = 17
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .F.
        ENDWITH

        *-- TextBox Descricao (Get_descs no legado) - idem, modo PROCURAR
        loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
        WITH loc_oPagina.txt_4c_Descricao
            .Top           = 43
            .Left          = 154
            .Width         = 220
            .Height        = 23
            .SpecialEffect = 1
            .Value         = ""
            .Visible       = .F.
        ENDWITH

        *-- Label Procura (Say1 no legado) - barra de busca de cliente
        loc_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPagina.lbl_4c_Label1
            .Caption   = "Procura :"
            .Top       = 571
            .Left      = 31
            .Width     = 70
            .Height    = 17
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Alignment = 0
            .Visible   = .T.
        ENDWITH

        *-- TextBox Codigo Cliente (Get_icli no legado) - busca por codigo (IClis)
        *-- plprocurar=.T. no legado: campo de busca por exemplo (msv_procurar)
        loc_oPagina.AddObject("txt_4c_Icli", "TextBox")
        WITH loc_oPagina.txt_4c_Icli
            .Top           = 567
            .Left          = 95
            .Width         = 81
            .Height        = 23
            .Format        = "K"
            .SpecialEffect = 1
            .Value         = ""
            .Visible       = .T.
        ENDWITH

        *-- TextBox Nome Cliente (Get_dicli no legado) - busca por nome (RClis)
        *-- plprocurar=.T. no legado: campo de busca por exemplo (msv_procurar)
        loc_oPagina.AddObject("txt_4c_Dicli", "TextBox")
        WITH loc_oPagina.txt_4c_Dicli
            .Top           = 567
            .Left          = 177
            .Width         = 360
            .Height        = 23
            .Format        = "K"
            .SpecialEffect = 1
            .Value         = ""
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_Icli,  "LostFocus", THIS, "ValidarIcliLostFocus")
        BINDEVENT(loc_oPagina.txt_4c_Dicli, "LostFocus", THIS, "ValidarDicliLostFocus")

        *-- TextBox CPF/CNPJ (getCpf no legado) - busca/inclusao por CPF ou CNPJ
        *-- plprocurar=.T. no legado: campo de busca por exemplo (msv_procurar)
        loc_oPagina.AddObject("txt_4c_Cpf", "TextBox")
        WITH loc_oPagina.txt_4c_Cpf
            .Top               = 567
            .Left              = 538
            .Width             = 140
            .Height            = 23
            .Format            = "K"
            .SpecialEffect     = 1
            .DisabledBackColor = RGB(255, 255, 255)
            .Value             = ""
            .Visible           = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.txt_4c_Cpf, "LostFocus", THIS, "ValidarCpfLostFocus")

        *-- Shape decorativo do bloco Limpa Selecao/Exclui Conta (shpLimpaSelecao
        *-- no legado). So aparece junto dos botoes, nos modos INCLUIR/ALTERAR
        *-- (ver Grupo_op.Click no legado - toggle fica no funil de modo, Fase 7/8)
        loc_oPagina.AddObject("shp_4c_ShpLimpaSelecao", "Shape")
        WITH loc_oPagina.shp_4c_ShpLimpaSelecao
            .Top           = 42
            .Left          = 718
            .Width         = 91
            .Height        = 110
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .BorderColor   = RGB(136, 189, 188)
            .Visible       = .F.
        ENDWITH

        *-- Botao Limpa Selecao (btnLimpaSelecao no legado) - apaga TODOS os
        *-- clientes selecionados para o criterio de mailing atual
        loc_oPagina.AddObject("cmd_4c_BtnLimpaSelecao", "CommandButton")
        WITH loc_oPagina.cmd_4c_BtnLimpaSelecao
            .Caption         = "Limpa Sele" + CHR(231) + CHR(227) + "o"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
            .PicturePosition = 13
            .ToolTipText     = "Limpa Sele" + CHR(231) + CHR(227) + "o"
            .Top             = 47
            .Left            = 744
            .Width           = 75
            .Height          = 75
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .F.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_BtnLimpaSelecao, "Click", THIS, "BtnLimpaSelecaoClick")

        *-- Botao Exclui Conta (btnExcluiConta no legado) - exclui so o cliente
        *-- selecionado na grade (grd_4c_Dados)
        loc_oPagina.AddObject("cmd_4c_BtnExcluiConta", "CommandButton")
        WITH loc_oPagina.cmd_4c_BtnExcluiConta
            .Caption         = ""
            .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
            .PicturePosition = 13
            .ToolTipText     = "Exclui Conta"
            .Top             = 524
            .Left            = 701
            .Width           = 75
            .Height          = 75
            .BackColor       = RGB(255, 255, 255)
            .ForeColor       = RGB(90, 90, 90)
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .F.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_BtnExcluiConta, "Click", THIS, "BtnExcluiContaClick")

        *-- Grade de clientes selecionados (GridC no legado: Top=45, Left=85,
        *-- Width=613, Height=490). RecordSource/ControlSource ficam para
        *-- CarregarGradeSelecao() - o cursor ainda nao existe aqui (regra #41).
        loc_oPagina.AddObject("grd_4c_Dados", "Grid")
        WITH loc_oPagina.grd_4c_Dados
            .Top                = 74
            .Left               = 85
            .Width              = 613
            .Height             = 490
            .ColumnCount        = 3
            .FontName           = "Tahoma"
            .FontSize           = 8
            .ForeColor          = RGB(0, 0, 0)
            .GridLineColor      = RGB(238, 238, 238)
            .AllowHeaderSizing  = .F.
            .AllowRowSizing     = .F.
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .ScrollBars         = 2
            .ReadOnly           = .T.
            .Visible            = .T.

            .Column1.Width      = 80
            .Column1.Movable    = .F.
            .Column1.Resizable  = .F.
            .Column1.ReadOnly   = .T.
            .Column1.FontName   = "Tahoma"
            .Column1.ForeColor  = RGB(0, 0, 0)
            .Column1.Header1.FontName   = "Tahoma"
            .Column1.Header1.FontSize   = 8
            .Column1.Header1.Alignment  = 2
            .Column1.Header1.BackColor  = RGB(220, 255, 220)
            .Column1.Header1.Caption    = "Conta"

            .Column2.Width      = 360
            .Column2.Movable    = .F.
            .Column2.Resizable  = .F.
            .Column2.ReadOnly   = .T.
            .Column2.FontName   = "Tahoma"
            .Column2.ForeColor  = RGB(0, 0, 0)
            .Column2.Header1.FontName   = "Tahoma"
            .Column2.Header1.FontSize   = 8
            .Column2.Header1.Alignment  = 2
            .Column2.Header1.BackColor  = RGB(240, 240, 240)
            .Column2.Header1.Caption    = "Nome"

            .Column3.Width      = 140
            .Column3.Movable    = .F.
            .Column3.Resizable  = .F.
            .Column3.ReadOnly   = .T.
            .Column3.FontName   = "Tahoma"
            .Column3.ForeColor  = RGB(0, 0, 0)
            .Column3.Header1.FontName   = "Tahoma"
            .Column3.Header1.FontSize   = 8
            .Column3.Header1.Alignment  = 2
            .Column3.Header1.BackColor  = RGB(240, 240, 240)
            .Column3.Header1.Caption    = "CPF / CNPJ"
        ENDWITH
        BINDEVENT(loc_oPagina.grd_4c_Dados.Column1.Header1, "Click", THIS, "HeaderContaClick")
        BINDEVENT(loc_oPagina.grd_4c_Dados.Column2.Header1, "Click", THIS, "HeaderNomeClick")
        BINDEVENT(loc_oPagina.grd_4c_Dados.Column3.Header1, "Click", THIS, "HeaderCpfClick")
        BINDEVENT(loc_oPagina.grd_4c_Dados.Column1.Text1, "KeyPress", THIS, "GradeSelecaoKeyPress")
        BINDEVENT(loc_oPagina.grd_4c_Dados.Column2.Text1, "KeyPress", THIS, "GradeSelecaoKeyPress")
        BINDEVENT(loc_oPagina.grd_4c_Dados.Column3.Text1, "KeyPress", THIS, "GradeSelecaoKeyPress")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * CarregarLista - Carrega cursor de SigMlItn (criterios de mailing) no grid
    * da Page1. Colunas e titulos conforme pColuna() do Init legado.
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF
                CREATE CURSOR cursor_4c_Dados (codigos C(10), descs C(30), usuins C(10), datins T, nregis N(8,0))
                INSERT INTO cursor_4c_Dados VALUES ("0000000001", "Mailing Teste", "teste", DATETIME(), 0)
                loc_lResultado = .T.
            ELSE
                IF THIS.this_oBusinessObject.Buscar("")
                    IF PEMSTATUS(THIS.pgf_4c_Paginas.Page1, "grd_4c_Lista", 5)
                        loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                        loc_oGrid.ColumnCount  = 5
                        loc_oGrid.RecordSource = "cursor_4c_Dados"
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

                        loc_oGrid.Column1.ReadOnly = .T.
                        loc_oGrid.Column2.ReadOnly = .T.
                        loc_oGrid.Column3.ReadOnly = .T.
                        loc_oGrid.Column4.ReadOnly = .T.
                        loc_oGrid.Column5.ReadOnly = .T.

                        loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
                        loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
                        loc_oGrid.Column3.Header1.Caption = "Usu" + CHR(225) + "rio"
                        loc_oGrid.Column4.Header1.Caption = "Data Entrada"
                        loc_oGrid.Column5.Header1.Caption = "N" + CHR(186) + " Registros"

                        THIS.FormatarGridLista(loc_oGrid)
                        THIS.AjustarBotoesModo()
                    ENDIF
                    loc_lResultado = .T.
                ELSE
                    loc_lResultado = .F.
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro(loException, "FormSigMdMll.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * AlternarPagina - Alterna entre Page1 (Lista) e Page2 (Dados)
    *===========================================================================
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_lResultado, loc_oBotaoConfirmar
        loc_lResultado = .F.

        TRY
            IF VARTYPE(par_nPagina) = "N" AND par_nPagina >= 1 AND par_nPagina <= 2
                THIS.pgf_4c_Paginas.ActivePage = par_nPagina

                IF par_nPagina = 1
                    THIS.this_cModoAtual = "LISTA"

                    *-- funil de volta: desfaz o Caption "Ok" deixado pelo
                    *-- modo BUSCAR (legado: loGBotaosalva.Salva.Caption = '\<Ok')
                    *-- e limpa os campos de busca da Page2 (regra CLAUDE.md #40)
                    loc_oBotaoConfirmar = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar
                    IF VARTYPE(loc_oBotaoConfirmar) = "O"
                        loc_oBotaoConfirmar.Caption = "Confirmar"
                    ENDIF
                    THIS.LimparCampos()

                    THIS.CarregarLista()
                ENDIF

                loc_lResultado = .T.
            ENDIF
        CATCH TO loException
            MostrarErro(loException, "FormSigMdMll.AlternarPagina")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * GridListaAfterRowColChange - Reavalia estado dos botoes ao mudar de linha
    *===========================================================================
    PROCEDURE GridListaAfterRowColChange(par_nColIndex)
        THIS.AjustarBotoesModo()
    ENDPROC

    *===========================================================================
    * AjustarBotoesModo - Habilita Visualizar/Alterar/Excluir so com registro
    * selecionado na grade (legado: Grupo_op.Click testa Eof('crSigMlItn'))
    *===========================================================================
    PROTECTED PROCEDURE AjustarBotoesModo()
        LOCAL loc_lTemRegistro, loc_oBotoes

        loc_lTemRegistro = USED("cursor_4c_Dados") AND ;
            RECCOUNT("cursor_4c_Dados") > 0 AND ;
            !EOF("cursor_4c_Dados")

        loc_oBotoes = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes

        IF VARTYPE(loc_oBotoes) = "O"
            IF PEMSTATUS(loc_oBotoes, "cmd_4c_Visualizar", 5)
                loc_oBotoes.cmd_4c_Visualizar.Enabled = loc_lTemRegistro
            ENDIF
            IF PEMSTATUS(loc_oBotoes, "cmd_4c_Alterar", 5)
                loc_oBotoes.cmd_4c_Alterar.Enabled = loc_lTemRegistro
            ENDIF
            IF PEMSTATUS(loc_oBotoes, "cmd_4c_Excluir", 5)
                loc_oBotoes.cmd_4c_Excluir.Enabled = loc_lTemRegistro
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Grupo_op.Click(1)/Inserir no legado. Prepara novo
    * criterio de mailing (Replace Codigos/Ativos/UsuIns/DatIns/.../Espelhos)
    * e navega para Page2 ja com a grade de selecao (vazia) montada.
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject.NovoRegistro()

            *-- legado: Replace Codigos/Ativos/UsuIns/DatIns/DatAlts/Ults/DtEnts/
            *-- Unificas/Espelhos In crSigMlItn (Grupo_op.Click, pcEscolha='INSERIR')
            THIS.this_oBusinessObject.this_cCodigo            = SUBSTR(SYS(2015), 3, 10)
            THIS.this_oBusinessObject.this_cDescricao         = ""
            THIS.this_oBusinessObject.this_lAtivo             = .T.
            THIS.this_oBusinessObject.this_cUsuarioInsercao   = gc_4c_UsuarioLogado
            THIS.this_oBusinessObject.this_dDataInsercao      = DATETIME()
            THIS.this_oBusinessObject.this_cUsuarioAlteracao  = ""
            THIS.this_oBusinessObject.this_dDataAlteracao     = {}
            THIS.this_oBusinessObject.this_dUltimaAtualizacao = {}
            THIS.this_oBusinessObject.this_dDataEntrada       = {}
            THIS.this_oBusinessObject.this_cUnificado         = ""
            THIS.this_oBusinessObject.this_cEspelho           = "SigMdMll"
            THIS.this_oBusinessObject.this_nNumeroRegistros   = 0

            THIS.this_cModoAtual  = "INCLUIR"
            THIS.this_nOrdemGrade = 2

            *-- regra CLAUDE.md #21: trocar a pagina ANTES de popular a grade
            THIS.AlternarPagina(2)

            THIS.AjustarVisibilidadeBusca(.F.)
            THIS.AjustarBotoesEdicaoSelecao(.T.)
            THIS.HabilitarCampos(.T.)
            THIS.LimparCampos()
            THIS.BOParaForm()
            THIS.CarregarGradeSelecao()

            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "FormSigMdMll.BtnIncluirClick")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * BtnAlterarClick/BtnVisualizarClick/BtnExcluirClick - Grupo_op.Click(3)/
    * Alterar, Click(2)/Consultar e Click(4)/Excluir no legado. As tres apenas
    * navegam para Page2 com o criterio carregado - a gravacao/exclusao de
    * fato fica no Confirmar (Grupo_Salva.Salva.Click), implementado em
    * BtnSalvarClick.
    *===========================================================================
    PROCEDURE BtnAlterarClick()
        RETURN THIS.PrepararModoExistente("ALTERAR")
    ENDPROC

    PROCEDURE BtnVisualizarClick()
        RETURN THIS.PrepararModoExistente("VISUALIZAR")
    ENDPROC

    PROCEDURE BtnExcluirClick()
        RETURN THIS.PrepararModoExistente("EXCLUIR")
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - Pagina.Lista.btnBuscar.Click no legado. Abre a Page2
    * em modo BUSCAR (legado: pcEscolha='PROCURAR', Buscar=.T., GridOrder=1/
    * IClis) sobre o criterio selecionado na Lista, sem alterar SigMlCab -
    * os handlers de Icli/Dicli/Cpf passam a LOCALIZAR (nao incluir) na
    * grade quando this_cModoAtual == "BUSCAR" (ver ValidarIcliLostFocus).
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        LOCAL loc_lSucesso, loc_oBotaoConfirmar
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                THIS.this_oBusinessObject.CarregarDoCursor("cursor_4c_Dados")
            ENDIF

            THIS.this_nOrdemGrade = 1
            THIS.this_cModoAtual  = "BUSCAR"

            THIS.AlternarPagina(2)

            *-- legado: loGBotaosalva.Salva.Caption = '\<Ok'
            loc_oBotaoConfirmar = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            IF VARTYPE(loc_oBotaoConfirmar) = "O"
                loc_oBotaoConfirmar.Caption = "Ok"
            ENDIF

            THIS.AjustarVisibilidadeBusca(.F.)
            THIS.AjustarBotoesEdicaoSelecao(.F.)
            THIS.HabilitarCampos(.T.)
            THIS.LimparCampos()
            THIS.BOParaForm()
            THIS.CarregarGradeSelecao()

            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "FormSigMdMll.BtnBuscarClick")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - cnt_4c_Saida.cmd_4c_Encerrar (botao canonico do
    * projeto, CLAUDE.md regra #10 - nao existe equivalente no SCX legado).
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Grupo_Salva.Salva.Click (Confirmar) no legado. Modo
    * BUSCAR: so fecha (as inclusoes/exclusoes de clientes ja foram gravadas
    * direto pelos handlers de Icli/Dicli/Cpf/btnExcluiConta/btnLimpaSelecao).
    * Modo EXCLUIR: efetiva a exclusao do criterio + clientes (SigMlItn +
    * SigMlCab). Modos INCLUIR/ALTERAR: grava a descricao do criterio.
    * VISUALIZAR: so fecha. O form NAO precisa de ELSE (regra CLAUDE.md #20 -
    * Salvar()/Excluir() ja exibem a falha quando this_lErroExibido = .F.).
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            DO CASE
            CASE THIS.this_cModoAtual == "BUSCAR"
                loc_lSucesso = .T.

            CASE THIS.this_cModoAtual == "EXCLUIR"
                loc_lSucesso = THIS.this_oBusinessObject.Excluir()

            CASE INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
                THIS.FormParaBO()
                loc_lSucesso = THIS.this_oBusinessObject.Salvar()

            OTHERWISE
                *-- VISUALIZAR/CONSULTAR: Confirmar so fecha, sem gravar
                loc_lSucesso = .T.
            ENDCASE

            IF loc_lSucesso
                THIS.AlternarPagina(1)
            ENDIF
        CATCH TO loException
            MostrarErro(loException, "FormSigMdMll.BtnSalvarClick")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Grupo_Salva.Cancelar.Click no legado. Desfaz o
    * estado de edicao do BO (regra: EditarRegistro() exige
    * this_lNovoRegistro = .F. - sem este reset, Alterar apos um Incluir
    * cancelado falharia com "Nao ha registro para editar") e volta a Lista.
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.this_oBusinessObject.CancelarEdicao()
        RETURN THIS.AlternarPagina(1)
    ENDPROC

    *===========================================================================
    * PrepararModoExistente - Carrega o criterio selecionado na Lista para o
    * BO (equivalente a operar no registro corrente de crSigMlItn), marca
    * UsuAlts/DatAlts (legado: Inlist(pcEscolha,'CONSULTAR','ALTERAR','EXCLUIR'))
    * e navega para Page2 com a grade de selecao montada.
    *===========================================================================
    PROTECTED PROCEDURE PrepararModoExistente(par_cModo)
        LOCAL loc_lSucesso, loc_lTemSelecao
        loc_lSucesso = .F.

        TRY
            loc_lTemSelecao = USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")

            IF loc_lTemSelecao
                THIS.this_oBusinessObject.CarregarDoCursor("cursor_4c_Dados")
                THIS.this_oBusinessObject.EditarRegistro()

                THIS.this_oBusinessObject.this_cUsuarioAlteracao = gc_4c_UsuarioLogado
                THIS.this_oBusinessObject.this_dDataAlteracao    = DATETIME()

                THIS.this_cModoAtual  = par_cModo
                THIS.this_nOrdemGrade = 2

                *-- regra CLAUDE.md #21: trocar a pagina ANTES de popular a grade
                THIS.AlternarPagina(2)

                THIS.AjustarVisibilidadeBusca(.F.)
                THIS.AjustarBotoesEdicaoSelecao(par_cModo == "ALTERAR")
                THIS.HabilitarCampos(par_cModo == "ALTERAR")
                THIS.LimparCampos()
                THIS.BOParaForm()
                THIS.CarregarGradeSelecao()

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro(loException, "FormSigMdMll.PrepararModoExistente")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * AjustarVisibilidadeBusca - Say1/Get_Icli/Get_Dicli <-> Say2/Get_Descs no
    * legado (Grupo_op.Click: pcEscolha='PROCURAR' usa Say2/Get_Descs; os
    * demais modos usam Say1/Get_Icli/Get_Dicli). Desfaz o estado deixado
    * pelo BtnBuscarClick ao entrar em INCLUIR/ALTERAR/VISUALIZAR/EXCLUIR.
    *===========================================================================
    PROTECTED PROCEDURE AjustarVisibilidadeBusca(par_lModoProcurar)
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.lbl_4c_Label2.Visible    = par_lModoProcurar
        loc_oPagina.txt_4c_Descricao.Visible = par_lModoProcurar
        loc_oPagina.lbl_4c_Label1.Visible    = !par_lModoProcurar
        loc_oPagina.txt_4c_Icli.Visible      = !par_lModoProcurar
        loc_oPagina.txt_4c_Dicli.Visible     = !par_lModoProcurar
    ENDPROC

    *===========================================================================
    * AjustarBotoesEdicaoSelecao - shpLimpaSelecao/btnLimpaSelecao/
    * btnExcluiConta no legado: visiveis so quando llIns =
    * Inlist(pcEscolha,'INSERIR','ALTERAR') (Grupo_op.Click).
    *===========================================================================
    PROTECTED PROCEDURE AjustarBotoesEdicaoSelecao(par_lMostrar)
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.shp_4c_ShpLimpaSelecao.Visible = par_lMostrar
        loc_oPagina.cmd_4c_BtnLimpaSelecao.Visible = par_lMostrar
        loc_oPagina.cmd_4c_BtnExcluiConta.Visible  = par_lMostrar
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere dados do Form para Business Object. Unico campo
    * de dados da entidade exposto na tela (Say2/Get_descs no legado) -
    * este_cCodigo/this_lAtivo/etc sao atribuidos direto em BtnIncluirClick/
    * PrepararModoExistente (nao vem de TextBox).
    *===========================================================================
    PROCEDURE FormParaBO()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        WITH THIS.this_oBusinessObject
            .this_cDescricao = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)
        ENDWITH
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere dados do Business Object para Form
    *===========================================================================
    PROCEDURE BOParaForm()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        WITH THIS.this_oBusinessObject
            loc_oPagina.txt_4c_Descricao.Value = .this_cDescricao
        ENDWITH
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita os campos de busca/inclusao de
    * clientes da Page2 (Get_icli/Get_dicli/getCpf/Get_descs no legado).
    * Legado: Consultar/Excluir mandam o foco para Grupo_Salva.Salva (so
    * fecham), enquanto Incluir/Alterar/Buscar vao para Get_Icli/Get_Descs -
    * so estes ultimos aceitam digitacao.
    *===========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Descricao.ReadOnly = !par_lHabilitar
        loc_oPagina.txt_4c_Icli.ReadOnly      = !par_lHabilitar
        loc_oPagina.txt_4c_Dicli.ReadOnly     = !par_lHabilitar
        loc_oPagina.txt_4c_Cpf.ReadOnly       = !par_lHabilitar
    ENDPROC

    *===========================================================================
    * LimparCampos - Limpa os campos de busca/inclusao de clientes da Page2.
    * txt_4c_Descricao eh limpo via BOParaForm() (reflete this_cDescricao);
    * os demais sao scratch de busca, sem property no BO.
    *===========================================================================
    PROCEDURE LimparCampos()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Icli.Value  = ""
        loc_oPagina.txt_4c_Dicli.Value = ""
        loc_oPagina.txt_4c_Cpf.Value   = ""
    ENDPROC

    *===========================================================================
    * CarregarGradeSelecao - Carrega cursor_4c_Selecao (espelho de SigMlCab
    * filtrado pelo Codigos do criterio atual) e vincula grd_4c_Dados.
    * Equivalente a MontaGrades no legado.
    *===========================================================================
    PROTECTED PROCEDURE CarregarGradeSelecao()
        LOCAL loc_lResultado, loc_oGrid, loc_cCodigo
        loc_lResultado = .F.

        TRY
            IF USED("cursor_4c_Selecao")
                USE IN cursor_4c_Selecao
            ENDIF

            IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                CREATE CURSOR cursor_4c_Selecao (iclis C(10), rclis C(50), cpfs C(20))
                INDEX ON UPPER(iclis) TAG iclis
                INDEX ON UPPER(rclis) TAG rclis
                INDEX ON UPPER(cpfs)  TAG cpfs
                loc_lResultado = .T.
            ELSE
                loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigo)

                IF SQLEXEC(gnConnHandle, "SELECT * FROM SigMlCab WHERE codigos = " + ;
                        EscaparSQL(loc_cCodigo), "cursor_4c_Selecao") >= 0

                    SELECT cursor_4c_Selecao
                    INDEX ON UPPER(iclis) TAG iclis
                    INDEX ON UPPER(rclis) TAG rclis
                    INDEX ON UPPER(cpfs)  TAG cpfs

                    loc_lResultado = .T.
                ELSE
                    MostrarErro("Erro ao carregar clientes da sele" + CHR(231) + CHR(227) + "o:" + ;
                        CHR(13) + CapturarErroSQL(), "FormSigMdMll.CarregarGradeSelecao")
                ENDIF
            ENDIF

            IF loc_lResultado AND PEMSTATUS(THIS.pgf_4c_Paginas.Page2, "grd_4c_Dados", 5)
                loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Dados
                loc_oGrid.ColumnCount = 3
                loc_oGrid.RecordSource = "cursor_4c_Selecao"
                loc_oGrid.Column1.ControlSource = "cursor_4c_Selecao.iclis"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Selecao.rclis"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Selecao.cpfs"
                loc_oGrid.Column1.Width = 80
                loc_oGrid.Column2.Width = 360
                loc_oGrid.Column3.Width = 140
                loc_oGrid.Column1.Header1.Caption = "Conta"
                loc_oGrid.Column2.Header1.Caption = "Nome"
                loc_oGrid.Column3.Header1.Caption = "CPF / CNPJ"

                THIS.OrdenarGradeSelecao(THIS.this_nOrdemGrade)
            ENDIF
        CATCH TO loException
            MostrarErro(loException, "FormSigMdMll.CarregarGradeSelecao")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * OrdenarGradeSelecao - Troca a ordem ativa da grade (Conta/Nome/CPF) e
    * realca o cabecalho da coluna ativa. Equivalente a AcertaGrades.
    *===========================================================================
    PROTECTED PROCEDURE OrdenarGradeSelecao(par_nColuna)
        LOCAL loc_oGrid, loc_cTag, loc_nI, loc_cNumero

        IF !USED("cursor_4c_Selecao")
            RETURN
        ENDIF

        IF VARTYPE(par_nColuna) != "N" OR par_nColuna < 1 OR par_nColuna > 3
            par_nColuna = 1
        ENDIF

        THIS.this_nOrdemGrade = par_nColuna

        DO CASE
            CASE par_nColuna = 1
                loc_cTag = "iclis"
            CASE par_nColuna = 2
                loc_cTag = "rclis"
            OTHERWISE
                loc_cTag = "cpfs"
        ENDCASE

        SELECT cursor_4c_Selecao
        SET ORDER TO (loc_cTag)
        GO TOP

        IF PEMSTATUS(THIS.pgf_4c_Paginas.Page2, "grd_4c_Dados", 5)
            loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Dados

            FOR loc_nI = 1 TO loc_oGrid.ColumnCount
                loc_cNumero = ALLTRIM(STR(loc_nI))
                IF loc_nI = par_nColuna
                    STORE RGB(220, 255, 220) TO ("loc_oGrid.Column" + loc_cNumero + ".Header1.BackColor")
                ELSE
                    STORE RGB(240, 240, 240) TO ("loc_oGrid.Column" + loc_cNumero + ".Header1.BackColor")
                ENDIF
            ENDFOR

            loc_oGrid.Refresh()
        ENDIF
    ENDPROC

    *===========================================================================
    * LocalizarNaSelecao - Modo BUSCAR: localiza (seek aproximado) um cliente
    * JA selecionado na grade, sem consultar o cadastro mestre de clientes.
    *===========================================================================
    PROTECTED PROCEDURE LocalizarNaSelecao(par_cValor, par_cCampo, par_nColuna)
        IF !USED("cursor_4c_Selecao")
            RETURN
        ENDIF

        SELECT cursor_4c_Selecao
        SET ORDER TO (par_cCampo)
        SET NEAR ON
        SEEK UPPER(ALLTRIM(par_cValor))
        SET NEAR OFF

        IF FOUND()
            WAIT WINDOW "Registro Encontrado!!!" NOWAIT TIMEOUT .2
        ELSE
            WAIT WINDOW "Registro N" + CHR(227) + "O Encontrado!!!" NOWAIT TIMEOUT .2
        ENDIF

        THIS.OrdenarGradeSelecao(par_nColuna)
    ENDPROC

    *===========================================================================
    * ResolverClienteViaBusca - Lookup no cadastro mestre de clientes (SigCdCli)
    * via FormBuscaAuxiliar. Devolve o codigo (IClis) resolvido ou "" se o
    * usuario cancelou/nao encontrou nada.
    *===========================================================================
    PROTECTED PROCEDURE ResolverClienteViaBusca(par_cCampo, par_cValor, par_cTitulo)
        LOCAL loc_oBusca, loc_cResolvido
        loc_cResolvido = ""

        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
            "SigCdCli", "cursor_4c_BuscaCliente", par_cCampo, par_cValor, par_cTitulo)

        IF VARTYPE(loc_oBusca) = "O"
            IF !loc_oBusca.this_lAchouRegistro
                loc_oBusca.mAddColuna("iclis",  "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna("rclis",  "", "Descri" + CHR(231) + CHR(227) + "o")
                loc_oBusca.mAddColuna("grupos", "", "Grupo")
                loc_oBusca.mAddColuna("cpfs",   "", "CPF/CNPJ")
                loc_oBusca.Show()
            ENDIF

            IF (loc_oBusca.this_lAchouRegistro OR loc_oBusca.this_lSelecionou) AND USED("cursor_4c_BuscaCliente")
                loc_cResolvido = ALLTRIM(cursor_4c_BuscaCliente.iclis)
            ENDIF

            loc_oBusca.Release()
        ENDIF

        IF USED("cursor_4c_BuscaCliente")
            USE IN cursor_4c_BuscaCliente
        ENDIF

        RETURN loc_cResolvido
    ENDPROC

    *===========================================================================
    * AdicionarClienteSelecao - Se o cliente (IClis) ja esta na grade, apenas
    * localiza e realca. Senao, confirma com o usuario e inclui uma copia do
    * cadastro do cliente em SigMlCab para o criterio de mailing atual
    * (equivalente ao Scatter/Gather Memvar do legado via Append Blank).
    *===========================================================================
    PROTECTED PROCEDURE AdicionarClienteSelecao(par_cIClis)
        LOCAL loc_lSucesso, loc_lJaExiste, loc_lConfirmou, loc_cCodigo, loc_cSQL, loc_nResultado
        loc_lSucesso  = .F.
        loc_lJaExiste = .F.

        IF EMPTY(par_cIClis)
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_Selecao")
                SELECT cursor_4c_Selecao
                SET ORDER TO iclis
                loc_lJaExiste = SEEK(UPPER(ALLTRIM(par_cIClis)))
            ENDIF

            IF loc_lJaExiste
                THIS.OrdenarGradeSelecao(1)
                loc_lSucesso = .T.
            ELSE
                loc_lConfirmou = MsgConfirma("Cliente n" + CHR(227) + "o localizado. Deseja incluir?", ;
                    "Sele" + CHR(231) + CHR(227) + "o de Mailing")

                IF loc_lConfirmou
                    loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigo)

                    TEXT TO loc_cSQL TEXTMERGE NOSHOW
                        INSERT INTO SigMlCab (
                            bairs, ceps, compls, estas, faxs, grupos, iclis, mes, nums, rclis,
                            tel1s, tel2s, cidas, endes, nascs, profiss, sexos, ultcomps, aptos,
                            opdest, dtncons, conjuges, dtcasas, situas, dataincs, cpfs,
                            cidchaves, codigos, desdtcom, teldtcom
                        )
                        SELECT
                            bairs, ceps, compls, estas, faxs, grupos, iclis,
                            CASE WHEN nascs IS NULL THEN '' ELSE RIGHT('0' + CAST(MONTH(nascs) AS VARCHAR(2)), 2) END,
                            nums, rclis, tel1s, tel2s, cidas, endes, nascs, profiss, sexos, ultcomps, aptos,
                            1, dtncons, conjuges, dtcasas, situas, dataincs, cpfs,
                            <<EscaparSQL(fUniqueIds())>>, <<EscaparSQL(loc_cCodigo)>>, '', ''
                        FROM SigCdCli
                        WHERE iclis = <<EscaparSQL(par_cIClis)>>
                    ENDTEXT

                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                    IF loc_nResultado >= 1
                        THIS.CarregarGradeSelecao()
                        loc_lSucesso = .T.
                    ELSE
                        MsgAviso("Cliente n" + CHR(227) + "o encontrado no cadastro!", "Aten" + CHR(231) + CHR(227) + "o")
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro(loException, "FormSigMdMll.AdicionarClienteSelecao")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * ValidarIcliLostFocus - txt_4c_Icli (Get_icli no legado). Modo BUSCAR:
    * localiza na grade. Demais modos: resolve no cadastro mestre e inclui.
    *===========================================================================
    PROCEDURE ValidarIcliLostFocus()
        LOCAL loc_oPagina, loc_cValor, loc_cResolvido
        loc_oPagina = THIS.pgf_4c_Paginas.Page2
        loc_cValor  = ALLTRIM(loc_oPagina.txt_4c_Icli.Value)

        IF !EMPTY(loc_cValor)
            TRY
                IF THIS.this_cModoAtual == "BUSCAR"
                    THIS.LocalizarNaSelecao(loc_cValor, "iclis", 1)
                ELSE
                    loc_cResolvido = THIS.ResolverClienteViaBusca("iclis", loc_cValor, "Sele" + CHR(231) + CHR(227) + "o")
                    IF !EMPTY(loc_cResolvido)
                        THIS.AdicionarClienteSelecao(loc_cResolvido)
                    ENDIF
                ENDIF
            CATCH TO loException
                MostrarErro(loException, "FormSigMdMll.ValidarIcliLostFocus")
            ENDTRY
        ENDIF

        loc_oPagina.txt_4c_Icli.Value = ""
    ENDPROC

    *===========================================================================
    * ValidarDicliLostFocus - txt_4c_Dicli (Get_dicli no legado). Mesma regra
    * do Icli, buscando/incluindo por nome (RClis).
    *===========================================================================
    PROCEDURE ValidarDicliLostFocus()
        LOCAL loc_oPagina, loc_cValor, loc_cResolvido
        loc_oPagina = THIS.pgf_4c_Paginas.Page2
        loc_cValor  = ALLTRIM(loc_oPagina.txt_4c_Dicli.Value)

        IF !EMPTY(loc_cValor)
            TRY
                IF THIS.this_cModoAtual == "BUSCAR"
                    THIS.LocalizarNaSelecao(loc_cValor, "rclis", 2)
                ELSE
                    loc_cResolvido = THIS.ResolverClienteViaBusca("rclis", loc_cValor, "Sele" + CHR(231) + CHR(227) + "o")
                    IF !EMPTY(loc_cResolvido)
                        THIS.AdicionarClienteSelecao(loc_cResolvido)
                    ENDIF
                ENDIF
            CATCH TO loException
                MostrarErro(loException, "FormSigMdMll.ValidarDicliLostFocus")
            ENDTRY
        ENDIF

        loc_oPagina.txt_4c_Dicli.Value = ""
    ENDPROC

    *===========================================================================
    * ValidarCpfLostFocus - txt_4c_Cpf (getCpf no legado). Normaliza a
    * mascara (CPF 11 digitos / CNPJ 14 digitos), valida o digito verificador
    * e so depois busca/inclui (modo BUSCAR localiza; demais modos incluem).
    *===========================================================================
    PROCEDURE ValidarCpfLostFocus()
        LOCAL loc_oPagina, loc_cValor, loc_cLimpo, loc_cFormatado, loc_lValido, loc_cResolvido
        loc_oPagina = THIS.pgf_4c_Paginas.Page2
        loc_cValor  = ALLTRIM(loc_oPagina.txt_4c_Cpf.Value)

        IF !EMPTY(loc_cValor)
            loc_cLimpo = STRTRAN(STRTRAN(STRTRAN(loc_cValor, ".", ""), "-", ""), "/", "")

            IF !EMPTY(loc_cLimpo)
                loc_cFormatado = TRANSFORM(loc_cLimpo, ;
                    IIF(LEN(loc_cLimpo) != 14, "@R 999.999.999-99", "@R 99.999.999/9999-99"))

                loc_lValido = IIF(LEN(loc_cLimpo) = 14, ValidarCNPJ(loc_cLimpo), ValidarCPF(loc_cLimpo))

                IF !loc_lValido
                    MsgAviso("CPF/CNPJ Inv" + CHR(225) + "lido!!!", "Aten" + CHR(231) + CHR(227) + "o")
                ELSE
                    TRY
                        IF THIS.this_cModoAtual == "BUSCAR"
                            THIS.LocalizarNaSelecao(loc_cFormatado, "cpfs", 3)
                        ELSE
                            loc_cResolvido = THIS.ResolverClienteViaBusca("cpfs", loc_cFormatado, "Sele" + CHR(231) + CHR(227) + "o")
                            IF !EMPTY(loc_cResolvido)
                                THIS.AdicionarClienteSelecao(loc_cResolvido)
                            ELSE
                                MsgAviso("CPF/CNPJ N" + CHR(227) + "o Encontrado!!!", "Aten" + CHR(231) + CHR(227) + "o")
                            ENDIF
                        ENDIF
                    CATCH TO loException
                        MostrarErro(loException, "FormSigMdMll.ValidarCpfLostFocus")
                    ENDTRY
                ENDIF
            ENDIF
        ENDIF

        loc_oPagina.txt_4c_Cpf.Value = ""
    ENDPROC

    *===========================================================================
    * BtnLimpaSelecaoClick - btnLimpaSelecao no legado. Apaga TODOS os
    * clientes selecionados para o criterio de mailing atual.
    *===========================================================================
    PROCEDURE BtnLimpaSelecaoClick()
        LOCAL loc_cCodigo, loc_cSQL, loc_nResultado

        IF MsgConfirma("Deseja Limpar a Sele" + CHR(231) + CHR(227) + "o?", "Sele" + CHR(231) + CHR(227) + "o de Mailing")
            TRY
                loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigo)
                loc_cSQL    = "DELETE FROM SigMlCab WHERE codigos = " + EscaparSQL(loc_cCodigo)

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.CarregarGradeSelecao()
                ELSE
                    MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o")
                ENDIF
            CATCH TO loException
                MostrarErro(loException, "FormSigMdMll.BtnLimpaSelecaoClick")
            ENDTRY
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnExcluiContaClick - btnExcluiConta no legado. Exclui so o cliente
    * selecionado (linha corrente) na grade grd_4c_Dados.
    *===========================================================================
    PROCEDURE BtnExcluiContaClick()
        LOCAL loc_cCodigo, loc_cIClis, loc_cSQL, loc_nResultado

        IF !USED("cursor_4c_Selecao") OR EOF("cursor_4c_Selecao")
            RETURN
        ENDIF

        IF MsgConfirma("Deseja Excluir a Conta Desta Sele" + CHR(231) + CHR(227) + "o?", "Sele" + CHR(231) + CHR(227) + "o de Mailing")
            TRY
                loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigo)
                loc_cIClis  = ALLTRIM(cursor_4c_Selecao.iclis)

                loc_cSQL = "DELETE FROM SigMlCab WHERE iclis = " + EscaparSQL(loc_cIClis) + ;
                    " AND codigos = " + EscaparSQL(loc_cCodigo)

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.CarregarGradeSelecao()
                ELSE
                    MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o")
                ENDIF
            CATCH TO loException
                MostrarErro(loException, "FormSigMdMll.BtnExcluiContaClick")
            ENDTRY
        ENDIF
    ENDPROC

    *===========================================================================
    * HeaderContaClick/HeaderNomeClick/HeaderCpfClick - Header1.Click de cada
    * coluna da grade (Column1/2/3.Header1 no legado) - reordena a grade.
    *===========================================================================
    PROCEDURE HeaderContaClick()
        THIS.OrdenarGradeSelecao(1)
    ENDPROC

    PROCEDURE HeaderNomeClick()
        THIS.OrdenarGradeSelecao(2)
    ENDPROC

    PROCEDURE HeaderCpfClick()
        THIS.OrdenarGradeSelecao(3)
    ENDPROC

    *===========================================================================
    * GradeSelecaoKeyPress - Column.Text1.KeyPress das 3 colunas da grade.
    * Tab (nKeyCode=9) manda o foco para txt_4c_Cpf, igual ao legado.
    *===========================================================================
    PROCEDURE GradeSelecaoKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 9
            THIS.pgf_4c_Paginas.Page2.txt_4c_Cpf.SetFocus()
        ENDIF
    ENDPROC

    *===========================================================================
    * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
    *===========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        TRY
            WITH par_oGrid
                .FontName = "Tahoma"
                .FontSize = 8
            ENDWITH
        CATCH TO loException
            MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
                "FormSigMdMll.FormatarGridLista")
        ENDTRY
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
    *===========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto, loc_nP, loc_cNome

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                loc_cNome = UPPER(loc_oObjeto.Name)

                *-- Campos que o legado mantem ocultos por padrao:
                *-- Say2/Get_descs (lbl_4c_Label2/txt_4c_Descricao) so aparecem
                *-- no modo "PROCURAR"; shpLimpaSelecao/btnLimpaSelecao/
                *-- btnExcluiConta (shp_4c_ShpLimpaSelecao/cmd_4c_BtnLimpaSelecao/
                *-- cmd_4c_BtnExcluiConta) so aparecem em INCLUIR/ALTERAR
                *-- (Grupo_op.Click no legado). Nao forcar Visible=.T. aqui.
                IF INLIST(loc_cNome, "LBL_4C_LABEL2", "TXT_4C_DESCRICAO", ;
                        "SHP_4C_SHPLIMPASELECAO", "CMD_4C_BTNLIMPASELECAO", "CMD_4C_BTNEXCLUICONTA")
                    LOOP
                ENDIF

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
    * Destroy - Libera cursores abertos pelo form
    *===========================================================================
    PROCEDURE Destroy()
        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF
        IF USED("cursor_4c_Selecao")
            USE IN cursor_4c_Selecao
        ENDIF
        IF USED("cursor_4c_BuscaCliente")
            USE IN cursor_4c_BuscaCliente
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigMdMllBO.prg):
*====================================================================
* SigMdMllBO.prg
*
* Business Object para Selecao Manual de Mailing
* Tabela: SigMlItn (cabecalho/criterios da selecao de mailing)
* Herda de: BusinessBase
*
* NOTA: A tabela SigMlItn tem ~90 colunas NOT NULL que nao sao
* expostas na tela deste form (sao criterios de selecao automatica
* de outro fluxo). O legado grava o registro INTEIRO via AddCursor
* (SELECT * + Update do cursor), entao essas colunas sempre foram
* persistidas com os valores BLANK do APPEND BLANK. Inserir() replica
* isso explicitamente (regra CLAUDE.md #22), senao o INSERT inteiro
* eh rejeitado pelo SQL Server (coluna NOT NULL sem valor).
*====================================================================

DEFINE CLASS SigMdMllBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigMlItn)
    this_cCodigo             = ""    && codigos char(10) - PK
    this_cDescricao          = ""    && descs char(30)
    this_lAtivo              = .F.   && ativos bit
    this_cUsuarioInsercao    = ""    && usuins char(10)
    this_dDataInsercao       = {}    && datins datetime
    this_cUsuarioAlteracao   = ""    && usualts char(10)
    this_dDataAlteracao      = {}    && datalts datetime
    this_dUltimaAtualizacao  = {}    && ults datetime
    this_dDataEntrada        = {}    && dtents datetime
    this_cUnificado          = ""    && unificas text
    this_cEspelho            = ""    && espelhos char(8)
    this_nNumeroRegistros    = 0     && nregis numeric(8,0)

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
            MostrarErro(loException, "SigMdMllBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCodigo)
    ENDPROC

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
                THIS.this_cCodigo            = TratarNulo(codigos, "")
                THIS.this_cDescricao         = TratarNulo(descs,   "")
                THIS.this_lAtivo             = ConverterParaLogico(ativos)
                THIS.this_cUsuarioInsercao   = TratarNulo(usuins,  "")
                THIS.this_dDataInsercao      = TratarNulo(datins,  {})
                THIS.this_cUsuarioAlteracao  = TratarNulo(usualts, "")
                THIS.this_dDataAlteracao     = TratarNulo(datalts, {})
                THIS.this_dUltimaAtualizacao = TratarNulo(ults,    {})
                THIS.this_dDataEntrada       = TratarNulo(dtents,  {})
                THIS.this_cUnificado         = TratarNulo(unificas, "")
                THIS.this_cEspelho           = TratarNulo(espelhos, "")
                THIS.this_nNumeroRegistros   = TratarNulo(nregis,   0)
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigMdMllBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigMlItn
    *
    * Cobre TODA coluna NOT NULL da tabela (regra #22): as colunas sem
    * property no BO sao criterios de selecao automatica que este form
    * nao expoe - recebem o mesmo valor BLANK que o legado gravava via
    * AddCursor/Append Blank. cidchaves (NOT NULL, nao-PK) recebe
    * fUniqueIds() porque o legado usa esse padrao para colunas-chave
    * Fortyus sem valor de tela (nunca string vazia, senao colide).
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigMlItn (
                    codigos, descs, ativos, usuins, datins, usualts, datalts, ults, dtents, unificas,
                    espelhos, nregis, anivfs, anivis, cadas, cemps, cepfs, cepis, cidades, ckanis,
                    ckcads, ckceps, ckcids, ckemps, ckests, ckfnoms, cknomes, ckprofs, ckrsocs, cksexs,
                    ckults, demps, destis, ests, faixafs, faixais, nomes, opsexs, optceps, optnrs,
                    optults, profs, rsocs, ckclass, cksituas, classifis, classifss, situas, ckregis, cksitua,
                    opsitua, regifs, regiis, situa, linhas, ckcivils, opanis, ckdtents, cklinhas, tabufs,
                    opcivis, bairs, ckbairs, estados, ckvends, vends, cidchaves, ckidade, idadefs, idadeis,
                    opidade, cparents, ckdtatus, opendes, cktlmk, optlmk, ckncomp, ckultcom, ckpais, paises,
                    ckmov, dopes, endigual, valosf, valosi, ckconjuge, conjuge, ckpubls, cksegs, fpubls,
                    codsegs
                )
                VALUES (
                    <<EscaparSQL(THIS.this_cCodigo)>>, <<EscaparSQL(THIS.this_cDescricao)>>, <<IIF(THIS.this_lAtivo, 1, 0)>>, <<EscaparSQL(THIS.this_cUsuarioInsercao)>>, <<FormatarDataSQL(THIS.this_dDataInsercao)>>, <<EscaparSQL(THIS.this_cUsuarioAlteracao)>>, <<FormatarDataSQL(THIS.this_dDataAlteracao)>>, <<FormatarDataSQL(THIS.this_dUltimaAtualizacao)>>, <<FormatarDataSQL(THIS.this_dDataEntrada)>>, <<IIF(EMPTY(THIS.this_cUnificado), "NULL", EscaparSQL(THIS.this_cUnificado))>>,
                    <<EscaparSQL(THIS.this_cEspelho)>>, <<FormatarNumeroSQL(THIS.this_nNumeroRegistros, 0)>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0,
                    0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                    0, <<EscaparSQL("")>>, 0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, 0,
                    0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, 0,
                    0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, 0, 0, <<EscaparSQL("")>>,
                    0, <<EscaparSQL("")>>, 0, <<EscaparSQL("")>>, 0, <<EscaparSQL("")>>, <<EscaparSQL(fUniqueIds())>>, 0, 0, 0,
                    0, <<EscaparSQL("")>>, 0, 0, 0, 0, 0, 0, 0, <<EscaparSQL("")>>,
                    0, <<EscaparSQL("")>>, 0, <<FormatarNumeroSQL(0, 2)>>, <<FormatarNumeroSQL(0, 2)>>, 0, <<EscaparSQL("")>>, 0, 0, <<EscaparSQL("")>>,
                    <<EscaparSQL("")>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir sele" + CHR(231) + CHR(227) + "o de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigMdMllBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigMlItn
    *
    * Atualiza apenas as colunas editaveis por este form (as mesmas que
    * tem property no BO). codigos (PK), usuins e datins sao definidos
    * so na insercao e nunca retocados no Update, igual ao legado
    * (Replace UsuAlts/DatAlts no Click do Grupo_op; Replace NRegis em
    * mAtivapagina1).
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigMlItn
                SET descs    = <<EscaparSQL(THIS.this_cDescricao)>>,
                    ativos   = <<IIF(THIS.this_lAtivo, 1, 0)>>,
                    usualts  = <<EscaparSQL(THIS.this_cUsuarioAlteracao)>>,
                    datalts  = <<FormatarDataSQL(THIS.this_dDataAlteracao)>>,
                    ults     = <<FormatarDataSQL(THIS.this_dUltimaAtualizacao)>>,
                    dtents   = <<FormatarDataSQL(THIS.this_dDataEntrada)>>,
                    unificas = <<IIF(EMPTY(THIS.this_cUnificado), "NULL", EscaparSQL(THIS.this_cUnificado))>>,
                    espelhos = <<EscaparSQL(THIS.this_cEspelho)>>,
                    nregis   = <<FormatarNumeroSQL(THIS.this_nNumeroRegistros, 0)>>
                WHERE codigos = <<EscaparSQL(THIS.this_cCodigo)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar sele" + CHR(231) + CHR(227) + "o de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigMdMllBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui o criterio de mailing (SigMlItn) e os
    * clientes ja selecionados para ele (SigMlCab). Legado: Grupo_Salva.
    * Salva.Click fazia "Delete From SigMlCab Where Codigos = ?pCod"
    * quando ThisForm.Excluiu, e a classe base do Grupo_op.Click excluia
    * o registro de crSigMlItn via TableUpdate - aqui os dois DELETEs sao
    * explicitos, na mesma ordem (filho antes do pai).
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigMlCab WHERE codigos = " + EscaparSQL(THIS.this_cCodigo)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                loc_cSQL = "DELETE FROM SigMlItn WHERE codigos = " + EscaparSQL(THIS.this_cCodigo)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("DELETE")
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao excluir sele" + CHR(231) + CHR(227) + "o de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ELSE
                MostrarErro("Erro ao excluir clientes da sele" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "SigMdMllBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

