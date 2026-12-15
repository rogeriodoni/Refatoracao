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
[2026-12-08 18:53:17] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-08 18:53:17] [INFO] Config FPW: (nao fornecido)
[2026-12-08 18:53:17] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-08 18:53:17] [INFO] Timeout: 300 segundos
[2026-12-08 18:53:17] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_03p2vqlg.prg
[2026-12-08 18:53:17] [INFO] Conteudo do wrapper:
[2026-12-08 18:53:17] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'FormSigAtCrt', 'C:\4c\tasks\task837\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSigAtCrt', 'C:\4c\tasks\task837\logs\06_testForm.log'
QUIT

[2026-12-08 18:53:17] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_03p2vqlg.prg
[2026-12-08 18:53:17] [INFO] VFP output esperado em: C:\4c\tasks\task837\vfp_output.txt
[2026-12-08 18:53:17] [INFO] Executando Visual FoxPro 9...
[2026-12-08 18:53:17] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_03p2vqlg.prg
[2026-12-08 18:53:17] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_03p2vqlg.prg
[2026-12-08 18:53:17] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: FormSigAtCrt
Inicio: 08/12/2026 18:53:17

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
OK - Conectado ao banco (Handle: 1)

[ETAPA 2] Criando objeto do formulario...
OK - Objeto criado com sucesso
     Tipo: O
     Classe: Formsigatcrt

[ETAPA 3] Mostrando formulario (nao-modal)...
ERRO - Excecao ao mostrar formulario:
     Mensagem: Property WINDOWTYPE is read-only.

=== RESULTADO DO TESTE ===
Fim: 08/12/2026 18:53:38
Duracao: 21 segundos
Return Code: 2
Status: ERRO AO MOSTRAR FORM

===========================
[2026-12-08 18:53:38] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-08 18:53:38] [INFO] VFP9 finalizado em 21.2224676 segundos
[2026-12-08 18:53:38] [INFO] Exit Code: 
[2026-12-08 18:53:38] [INFO] 
[2026-12-08 18:53:38] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-08 18:53:38] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_03p2vqlg.prg
[2026-12-08 18:53:38] [INFO] 
[2026-12-08 18:53:38] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-08 18:53:38] [INFO] * Auto-generated wrapper for parameters
[2026-12-08 18:53:38] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-08 18:53:38] [INFO] * Parameters: 'FormSigAtCrt', 'C:\4c\tasks\task837\logs\06_testForm.log'
[2026-12-08 18:53:38] [INFO] 
[2026-12-08 18:53:38] [INFO] * Anti-dialog protections for unattended execution
[2026-12-08 18:53:38] [INFO] SET SAFETY OFF
[2026-12-08 18:53:38] [INFO] SET RESOURCE OFF
[2026-12-08 18:53:38] [INFO] SET TALK OFF
[2026-12-08 18:53:38] [INFO] SET NOTIFY OFF
[2026-12-08 18:53:38] [INFO] SYS(2335, 0)
[2026-12-08 18:53:38] [INFO] 
[2026-12-08 18:53:38] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSigAtCrt', 'C:\4c\tasks\task837\logs\06_testForm.log'
[2026-12-08 18:53:38] [INFO] QUIT
[2026-12-08 18:53:38] [INFO] 
[2026-12-08 18:53:38] [INFO] === Fim do Wrapper.prg ===
[2026-12-08 18:53:38] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSigAtCrt.prg):
*==============================================================================
* FORMSIGATCRT.PRG
* Relat" + CHR(243) + "rio de Atendimentos
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: SigAtCrt.SCX (frmrelatorio - classe SIGATCRT)
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais do form (Width=578, Height=362 - exato do original)
*   * Init() / InicializarForm() / Destroy()
*   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
*   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Email/Encerrar)
*   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
*
* FASE 4/8 - Form - Campos de Filtro na Page1
*   Este form eh frmrelatorio (REPORT): NAO tem Grid nem botoes CRUD - os
*   filtros do proprio legado (Cliente, Atendente, Classificacao, Periodo,
*   Ordem, Sintetico/Analitico) vao direto na Page1 via ConfigurarPaginaDados.
*   * ConfigurarPaginaDados() (campos de filtro, Top = original - 85)
*   * AlternarPagina()        (pagina unica - garante PageFrame visivel)
*
* FASE 5/8 - Form - Campos Principais / Funil de Filtros
*   Form REPORT FLAT: os "campos" sao os FILTROS, que moram em
*   ConfigurarPaginaDados (nome canonico do projeto para forms REPORT - 103
*   dos 110 forms de relatorios\ usam esse metodo para os filtros da Page1).
*   Nesta fase entram a transferencia Form -> BO e o estado inicial do legado:
*   * FormParaRelatorio()            (transfere os 8 filtros ao SigAtCrtBO)
*   * LimparCampos()                 (defaults do Init legado - mes anterior)
*   * CarregarGrupoPadraoCliente()   (crSigCdPam.grpadclis do Init legado)
*   * AjustarDependenciaSintetico()  (regra do OptOrdem.Valid legado)
*
* FASE 6/8 - Form - Lookups dos Campos de Filtro
*   Os 4 campos com lookup no legado (getTecnico/getCliente/getNomCli/getClass
*   Valid) disparam por LostFocus (= Valid, regra #47), com F4 e DblClick como
*   atalhos adicionais. fAcessoContas() do legado (getCliente/getNomCli) foi
*   substituida pelo padrao canonico Enter/Tab exato + FormBuscaAuxiliar.
*   * ValidarTecnico()/AbrirBuscaTecnico()  (SigCdUsu.Usuarios - coluna unica)
*   * ValidarCliente()/AbrirBuscaCliente()  (SigCdCli.Iclis/Rclis por codigo,
*                                            filtrado por this_cGrupoPadraoCli)
*   * ValidarNomCli()/AbrirBuscaNomCli()    (SigCdCli.Rclis/Iclis por nome -
*                                            so habilitado quando Cliente vazio)
*   * ValidarClass()/AbrirBuscaClass()      (SigCdSCl.Codigos/Descs)
*
* FASE 7/8 - Form - Eventos Principais dos Botoes
*   Form REPORT: a barra do legado eh o btnReport do frmrelatorio (Visualiza /
*   Imprime / DocExcel / Sair) - NAO existe barra CRUD (o SCX nao tem
*   frmcadastro nem Grupo_Op), entao os eventos principais sao os 4 botoes do
*   cmg_4c_Botoes, ligados por BINDEVENT em ConfigurarBotoes.
*   * ValidarFiltros()       (guard do topo do processamento legado - datas)
*   * BtnVisualizarClick()   (visualizacao: REPORT FORM ... PREVIEW)
*   * BtnImprimirClick()     (impressao:   REPORT FORM ... TO PRINTER PROMPT)
*   * BtnExcelClick()        (DocumentoExcel: COPY TO ... TYPE XL5)
*   * BtnEncerrarClick()     (ThisForm.Release)
*
* FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
*   Adaptadores do contrato do pipeline multi-fase para um form sem CRUD, cada
*   um ligado a um comportamento REAL do legado (padrao canonico de
*   Formsigrecrf / FormSigReAac):
*   * CarregarLista()        (sem grid: reconsolida a pagina de filtros)
*   * HabilitarCampos()      (os 8 filtros, com as regras When do legado)
*   * AjustarBotoesPorModo() (barra do relatorio - sempre habilitada)
*   * FormParaBO()           (delega ao funil FormParaRelatorio)
*   * BOParaForm()           (espelha os 8 filtros do BO de volta na tela)
*   * BtnBuscarClick()       (= Visualizar: Report Form ... Preview)
*   * BtnSalvarClick()       (= SigAtCrt.documento: To Printer NoConsole)
*   * BtnCancelarClick()     (descarta os filtros: LimparCampos + foco)
*==============================================================================

DEFINE CLASS FormSigAtCrt AS FormBase

    *-- Dimensoes e aparencia (Width=578, Height=362 exatos do SIGATCRT original)
    Height      = 362
    Width       = 578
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

    *-- Grupo padrao de clientes (crSigCdPam.grpadclis do Init legado) usado
    *   pelos lookups de Cliente / Nome do Cliente
    this_cGrupoPadraoCli = ""

    *-- Guarda de reentrancia dos lookups (regra #47): o picker eh MODAL e
    *   tira o foco, o que pode redisparar o proprio LostFocus do campo.
    this_lEmLookup = .F.

    *--------------------------------------------------------------------------
    * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura base do formulario de relatorio
    *   1. Define Caption / Picture (fundo)
    *   2. Cria SigAtCrtBO
    *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso   = .F.
        loc_lContinuar = .T.
        TRY
            THIS.Caption = "Relat" + CHR(243) + "rio de Atendimentos"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("SigAtCrtBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar SigAtCrtBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            IF loc_lContinuar
                *-- Cabecalho escuro com titulo (equivalente a cntSombra)
                THIS.ConfigurarCabecalho()

                *-- Botoes do relatorio (Visualizar / Imprimir / Email / Encerrar)
                THIS.ConfigurarBotoes()

                *-- PageFrame com pagina de filtros
                THIS.ConfigurarPageFrame()

                *-- Campos de filtro na Page1 (Cliente/Atendente/Classificacao/Periodo/Ordem)
                THIS.ConfigurarPaginaDados()

                *-- Grupo padrao de clientes lido no Init legado (crSigCdPam)
                THIS.CarregarGrupoPadraoCliente()

                *-- Dependencia Ordem x Sintetico/Analitico (OptOrdem.Valid legado)
                BINDEVENT(THIS.pgf_4c_Paginas.Page1.obj_4c_OptOrdem, ;
                    "InteractiveChange", THIS, "AjustarDependenciaSintetico")

                *-- Valores padrao dos filtros (periodo = mes anterior, igual ao Init legado)
                THIS.LimparCampos()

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
                .Caption   = "Relat" + CHR(243) + "rio de Atendimentos"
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
                .Caption   = "Relat" + CHR(243) + "rio de Atendimentos"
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
    *   Original SCX: btnReport.Top=-2, Left=269, Width=313, Height=85
    *   Botoes: Visualiza(5), Imprime(81), DOCEXCEL(157), Sair(233) - W=75 H=75
    *   Buttons(3) segue o canonico "Arquivos Email" (CLAUDE.md regra de icones
    *   de REPORT), nao o nome legado "DOCEXCEL".
    *   Eventos Click vinculados em ConfigurarPaginaDados (Fase 7/8).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        WITH THIS.cmg_4c_Botoes
            .Top         = -2
            .Left        = 269
            .Width       = 313
            .Height      = 85
            .ButtonCount = 4
            .BackStyle   = 0
            .BorderStyle = 0
            .Themes      = .F.
            .Visible     = .T.

            *-- Visualizar (preview em tela)
            WITH .Buttons(1)
                .Top             = 5
                .Left            = 5
                .Width           = 75
                .Height          = 75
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
                .Left            = 81
                .Width           = 75
                .Height          = 75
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

            *-- Email (canonico - "Arquivos Email", nao "Excel"/"DocExcel")
            WITH .Buttons(3)
                .Top             = 5
                .Left            = 157
                .Width           = 75
                .Height          = 75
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
                .Left            = 233
                .Width           = 75
                .Height          = 75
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

        *-- Eventos dos botoes (btnReport.Click do frmrelatorio legado).
        *   BINDEVENT exige metodo PUBLIC (regra #3): os Btn*Click abaixo nao
        *   levam PROTECTED. Buttons(N) <= ButtonCount = 4.
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
    *   Form REPORT FLAT: os controles de filtro vao em Page1, via
    *   THIS.ConfigurarPaginaDados() (chamado em InicializarForm). Posicionado
    *   logo abaixo do cabecalho.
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
    * ConfigurarPaginaDados - Campos de filtro na Page1 ("Filtros")
    *   Original SCX (coordenadas ABSOLUTAS no form): Say4/getDtInicial/Say5/
    *   getDtFinal (periodo), Say2/getCliente/getNomCli (cliente), Say3/
    *   getTecnico (atendente), Say1/getClass (classificacao), Say6/OptOrdem
    *   (ordem dos grupos) e optSintetico (Sintetico/Analitico).
    *   PageFrame.Top = 85 -> Top migrado = Top original - 85 (regra do
    *   ConfigurarPaginaDados em forms REPORT).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *----------------------------------------------------------------
        *-- Linha 1: Periodo (Data Inicial a Data Final)
        *   Original: Say4.top=116 getDtInicial.top=113 Say5.top=116 getDtFinal.top=113
        *----------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPagina.lbl_4c_Label4
            .Top       = 31
            .Left      = 47
            .Width     = 55
            .Height    = 15
            .Caption   = "Per" + CHR(237) + "odo :"
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_DtInicial", "TextBox")
        WITH loc_oPagina.txt_4c_DtInicial
            .Top           = 28
            .Left          = 98
            .Width         = 80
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

        loc_oPagina.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPagina.lbl_4c_Label5
            .Top       = 31
            .Left      = 187
            .Width     = 15
            .Height    = 15
            .Caption   = CHR(224)
            .Alignment = 1
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_DtFinal", "TextBox")
        WITH loc_oPagina.txt_4c_DtFinal
            .Top           = 28
            .Left          = 201
            .Width         = 80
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

        *----------------------------------------------------------------
        *-- Linha 2: Cliente - codigo + nome (lookup F4 na Fase 6)
        *   Original: Say2.top=139 getCliente.top=136 getNomCli.top=136
        *----------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.lbl_4c_Label2
            .Top       = 54
            .Left      = 50
            .Width     = 42
            .Height    = 15
            .Caption   = "Cliente :"
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Cliente", "TextBox")
        WITH loc_oPagina.txt_4c_Cliente
            .Top           = 51
            .Left          = 98
            .Width         = 80
            .Height        = 23
            .Value         = ""
            .MaxLength     = 10
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_NomCli", "TextBox")
        WITH loc_oPagina.txt_4c_NomCli
            .Top           = 51
            .Left          = 178
            .Width         = 360
            .Height        = 23
            .Value         = ""
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------
        *-- Linha 3: Atendente (lookup F4 na Fase 6)
        *   Original: Say3.top=162 getTecnico.top=159
        *----------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPagina.lbl_4c_Label3
            .Top       = 77
            .Left      = 29
            .Width     = 63
            .Height    = 15
            .Caption   = "Atendente : "
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Tecnico", "TextBox")
        WITH loc_oPagina.txt_4c_Tecnico
            .Top           = 74
            .Left          = 98
            .Width         = 80
            .Height        = 23
            .Value         = ""
            .MaxLength     = 10
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------
        *-- Linha 4: Classificacao (lookup F4 na Fase 6)
        *   Original: Say1.top=185 getClass.top=182
        *----------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPagina.lbl_4c_Label1
            .Top       = 100
            .Left      = 22
            .Width     = 70
            .Height    = 15
            .Caption   = "Classifica" + CHR(231) + CHR(227) + "o :"
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Class", "TextBox")
        WITH loc_oPagina.txt_4c_Class
            .Top           = 97
            .Left          = 98
            .Width         = 150
            .Height        = 23
            .Value         = ""
            .MaxLength     = 20
            .Format        = "K"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------
        *-- Linha 5: Ordem (OptOrdem, ButtonCount=6, ControlSource numerico
        *   1-based) + Sintetico/Analitico (optSintetico)
        *   Original: Say6.top=209 OptOrdem.top=211 optSintetico.top=210
        *----------------------------------------------------------------
        loc_oPagina.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPagina.lbl_4c_Label6
            .Top       = 124
            .Left      = 51
            .Width     = 45
            .Height    = 15
            .Caption   = "Ordem :"
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_OptOrdem", "OptionGroup")
        WITH loc_oPagina.obj_4c_OptOrdem
            .Top           = 126
            .Left          = 99
            .Width         = 208
            .Height        = 115
            .ButtonCount   = 6
            .BackStyle     = 0
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .Value         = 1
            .Visible       = .T.

            WITH .Buttons(1)
                .Top       = 5
                .Left      = 5
                .Width     = 73
                .Height    = 15
                .Caption   = " Por Cliente"
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(2)
                .Top       = 23
                .Left      = 5
                .Width     = 148
                .Height    = 15
                .Caption   = " Por Cliente + Classifica" + CHR(231) + CHR(227) + "o"
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(3)
                .Top       = 41
                .Left      = 5
                .Width     = 166
                .Height    = 15
                .Caption   = " Por Atendente + Classifica" + CHR(231) + CHR(227) + "o"
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .WordWrap        = .T.
            ENDWITH

            WITH .Buttons(4)
                .Top       = 59
                .Left      = 5
                .Width     = 101
                .Height    = 15
                .Caption   = " Por Classifica" + CHR(231) + CHR(227) + "o"
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .WordWrap        = .T.
            ENDWITH

            WITH .Buttons(5)
                .Top       = 77
                .Left      = 5
                .Width     = 91
                .Height    = 15
                .Caption   = " Por Atendente"
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
            ENDWITH

            WITH .Buttons(6)
                .Top       = 95
                .Left      = 5
                .Width     = 198
                .Height    = 15
                .Caption   = " Por Classifica" + CHR(231) + CHR(227) + "o + Sub-Classifica" + CHR(231) + CHR(227) + "o"
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
        ENDWITH

        loc_oPagina.AddObject("obj_4c_OptSintetico", "OptionGroup")
        WITH loc_oPagina.obj_4c_OptSintetico
            .Top         = 125
            .Left        = 349
            .Width       = 181
            .Height      = 27
            .ButtonCount = 2
            .AutoSize    = .F.
            .BackStyle   = 0
            .Value       = 1
            .Visible     = .T.

            WITH .Buttons(1)
                .Top    = 5
                .Left   = 6
                .Width  = 65
                .Height = 17
                .Style  = 0
                .Caption  = "Sint" + CHR(233) + "tico"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
            ENDWITH

            WITH .Buttons(2)
                .Top    = 5
                .Left   = 97
                .Width  = 65
                .Height = 17
                .Style  = 0
                .Caption  = "Anal" + CHR(237) + "tico"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
            ENDWITH
        ENDWITH

        *----------------------------------------------------------------
        *-- Lookups (Fase 6/8): Atendente, Cliente/Nome do Cliente e
        *   Classificacao. O legado dispara tudo no Valid (= LostFocus,
        *   regra #47); F4/DblClick sao atalhos adicionais que chamam o
        *   MESMO handler guardado. F4 real = -3 no VFP9 (medido - NUNCA
        *   28 nem 115, que sao F1 e a letra "s").
        *----------------------------------------------------------------
        BINDEVENT(loc_oPagina.txt_4c_Tecnico, "LostFocus", THIS, "ValidarTecnico")
        BINDEVENT(loc_oPagina.txt_4c_Tecnico, "KeyPress",  THIS, "TecnicoKeyPress")
        BINDEVENT(loc_oPagina.txt_4c_Tecnico, "DblClick",  THIS, "ValidarTecnico")

        BINDEVENT(loc_oPagina.txt_4c_Cliente, "LostFocus", THIS, "ValidarCliente")
        BINDEVENT(loc_oPagina.txt_4c_Cliente, "KeyPress",  THIS, "ClienteKeyPress")
        BINDEVENT(loc_oPagina.txt_4c_Cliente, "DblClick",  THIS, "ValidarCliente")

        BINDEVENT(loc_oPagina.txt_4c_NomCli, "LostFocus", THIS, "ValidarNomCli")
        BINDEVENT(loc_oPagina.txt_4c_NomCli, "KeyPress",  THIS, "NomCliKeyPress")
        BINDEVENT(loc_oPagina.txt_4c_NomCli, "DblClick",  THIS, "ValidarNomCli")

        BINDEVENT(loc_oPagina.txt_4c_Class, "LostFocus", THIS, "ValidarClass")
        BINDEVENT(loc_oPagina.txt_4c_Class, "KeyPress",  THIS, "ClassKeyPress")
        BINDEVENT(loc_oPagina.txt_4c_Class, "DblClick",  THIS, "ValidarClass")
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarGrupoPadraoCliente - Grupo padrao de clientes dos lookups
    *   Reproduz o Init legado:
    *       .AddCursor('SigCdPam','Pk_IdChave','crSigCdPam','cIdChave',.f.,
    *                  [Select GrPadClis From SigCdPam])
    *   lido depois em getCliente.Valid / getNomCli.Valid como
    *       lcGrupo = crSigCdPam.grpadclis
    *   SigCdPam eh tabela de parametros de LINHA UNICA - sem WHERE (o legado
    *   tambem faz GO TOP e le o primeiro registro).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarGrupoPadraoCliente()
        LOCAL loc_lSucesso, loc_lProsseguir, loc_nResultado, loc_oErro
        loc_lSucesso    = .F.
        loc_lProsseguir = .T.

        *-- Validacao de UI e teste automatizado rodam sem conexao SQL
        IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
            loc_lProsseguir = .F.
        ENDIF
        IF TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
            loc_lProsseguir = .F.
        ENDIF

        *-- VFP9 nao faz short-circuit em OR: testar o TYPE em IF separado
        IF loc_lProsseguir
            IF TYPE("gnConnHandle") != "N"
                loc_lProsseguir = .F.
            ELSE
                IF gnConnHandle <= 0
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF
        ENDIF

        IF loc_lProsseguir
            TRY
                IF USED("cursor_4c_GrupoPadrao")
                    IF CURSORGETPROP("Buffering", "cursor_4c_GrupoPadrao") > 1
                        TABLEREVERT(.T., "cursor_4c_GrupoPadrao")
                    ENDIF
                    USE IN cursor_4c_GrupoPadrao
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, ;
                    "SELECT grpadclis FROM SigCdPam", ;
                    "cursor_4c_GrupoPadrao")

                IF loc_nResultado > 0
                    SELECT cursor_4c_GrupoPadrao
                    GO TOP
                    IF !EOF()
                        THIS.this_cGrupoPadraoCli = ;
                            ALLTRIM(TratarNulo(cursor_4c_GrupoPadrao.grpadclis, ""))
                        loc_lSucesso = .T.
                    ENDIF
                ELSE
                    MsgErro("Erro ao carregar o grupo padr" + CHR(227) + "o de clientes:" + ;
                        CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF

                IF USED("cursor_4c_GrupoPadrao")
                    USE IN cursor_4c_GrupoPadrao
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "CarregarGrupoPadraoCliente")
            ENDTRY
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - Estado inicial dos filtros, igual ao Init legado
    *   Legado (PROCEDURE Init do SIGATCRT), transcrito literalmente:
    *       vData = [01/] + Padl(Alltrim(str(month(gomonth(date(),-1)),2)),2,[0])
    *               + [/] + Padl(str(year(gomonth(date(),-1)),4),4,[0])
    *       getDtInicial.value = Ctod(vData)
    *       vData = [01/] + Padl(Alltrim(str(month(date()),2)),2,[0])
    *               + [/] + Padl(str(year(date()),4),4,[0])
    *       getDtFinal.value   = Ctod(vData) - 1
    *   Resultado: 1o dia do mes ANTERIOR ate o ULTIMO dia do mes anterior.
    *   OptOrdem nasce em 1 (SCX: Value = 1) e optSintetico em 1 (default do
    *   OptionGroup, que o OptOrdem.Valid legado tambem forca na ordem 6).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPg, loc_cData, loc_oErro
        TRY
            loc_oPg = THIS.pgf_4c_Paginas.Page1

            *-- Periodo: 1o dia do mes anterior
            loc_cData = "01/" + PADL(ALLTRIM(STR(MONTH(GOMONTH(DATE(), -1)), 2)), 2, "0") + "/" + ;
                        PADL(STR(YEAR(GOMONTH(DATE(), -1)), 4), 4, "0")
            loc_oPg.txt_4c_DtInicial.Value = CTOD(loc_cData)

            *-- Periodo: 1o dia do mes corrente - 1 = ultimo dia do mes anterior
            loc_cData = "01/" + PADL(ALLTRIM(STR(MONTH(DATE()), 2)), 2, "0") + "/" + ;
                        PADL(STR(YEAR(DATE()), 4), 4, "0")
            loc_oPg.txt_4c_DtFinal.Value = CTOD(loc_cData) - 1

            *-- Filtros opcionais nascem vazios (sem filtro = todos)
            loc_oPg.txt_4c_Cliente.Value = ""
            loc_oPg.txt_4c_NomCli.Value  = ""
            loc_oPg.txt_4c_Tecnico.Value = ""
            loc_oPg.txt_4c_Class.Value   = ""

            *-- getNomCli.When legado: so digitavel quando Cliente esta vazio
            *   (busca por codigo OU por nome, nunca os dois ao mesmo tempo)
            loc_oPg.txt_4c_NomCli.Enabled = .T.

            *-- Ordem e Sintetico/Analitico nos valores declarados no SCX
            loc_oPg.obj_4c_OptOrdem.Value     = 1
            loc_oPg.obj_4c_OptSintetico.Value = 1

            *-- Aplica a dependencia Ordem x Sintetico ao estado inicial
            THIS.AjustarDependenciaSintetico()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "LimparCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarDependenciaSintetico - Regra do OptOrdem.Valid legado
    *   Legado:
    *       If (This.Value = 6)
    *           ThisForm.optsintetico.Value = 1
    *       EndIf
    *       ThisForm.optsintetico.Option1.Enabled = (This.Value <> 6)
    *       ThisForm.optsintetico.Option2.Enabled = (This.Value <> 6)
    *       ThisForm.optsintetico.Enabled         = (This.Value <> 6)
    *   Ordem 6 (Classificacao + Sub-Classificacao) sai SEMPRE sintetica.
    *   PUBLIC (sem PROTECTED) porque eh alvo de BINDEVENT - metodo PROTECTED
    *   falha em silencio no BINDEVENT (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE AjustarDependenciaSintetico()
        LOCAL loc_oPg, loc_lHabilita

        loc_oPg = THIS.pgf_4c_Paginas.Page1

        IF loc_oPg.obj_4c_OptOrdem.Value = 6
            loc_oPg.obj_4c_OptSintetico.Value = 1
        ENDIF

        loc_lHabilita = (loc_oPg.obj_4c_OptOrdem.Value != 6)

        loc_oPg.obj_4c_OptSintetico.Buttons(1).Enabled = loc_lHabilita
        loc_oPg.obj_4c_OptSintetico.Buttons(2).Enabled = loc_lHabilita
        loc_oPg.obj_4c_OptSintetico.Enabled            = loc_lHabilita
    ENDPROC

    *--------------------------------------------------------------------------
    * TecnicoKeyPress / ClienteKeyPress / NomCliKeyPress / ClassKeyPress
    *   F4 (medido no VFP9 = -3, NUNCA 28 nem 115) chama o MESMO handler do
    *   LostFocus - o legado so dispara no Valid, F4 eh atalho adicional.
    *   PUBLIC (sem PROTECTED) e com LPARAMETERS - regras #3 e #47.
    *--------------------------------------------------------------------------
    PROCEDURE TecnicoKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.ValidarTecnico()
        ENDIF
    ENDPROC

    PROCEDURE ClienteKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.ValidarCliente()
        ENDIF
    ENDPROC

    PROCEDURE NomCliKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.ValidarNomCli()
        ENDIF
    ENDPROC

    PROCEDURE ClassKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.ValidarClass()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarTecnico - Atendente (SigCdUsu.Usuarios, coluna UNICA - codigo e
    *   descricao sao o mesmo campo, igual ao legado getTecnico.Valid que usa
    *   fwBuscaExt com uma unica mAddColuna('Usuarios', ...)).
    *   Wrapper fino guardado - corpo em ValidarTecnicoExec (regra #47: corpo
    *   com RETURN antecipado nao pode ser o metodo que seta a flag).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarTecnico()
        LOCAL loc_oErro
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        TRY
            THIS.ValidarTecnicoExec()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "ValidarTecnico")
        ENDTRY
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE ValidarTecnicoExec()
        LOCAL loc_oPg, loc_cValor, loc_nResultado
        loc_oPg    = THIS.pgf_4c_Paginas.Page1
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_Tecnico.Value)

        IF EMPTY(loc_cValor)
            RETURN
        ENDIF

        IF USED("cursor_4c_ValTecnico")
            USE IN cursor_4c_ValTecnico
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, ;
            "SELECT Usuarios FROM SigCdUsu WHERE Usuarios = " + EscaparSQL(loc_cValor), ;
            "cursor_4c_ValTecnico")

        IF loc_nResultado > 0 AND USED("cursor_4c_ValTecnico") AND !EOF("cursor_4c_ValTecnico")
            loc_oPg.txt_4c_Tecnico.Value = ALLTRIM(cursor_4c_ValTecnico.Usuarios)
        ELSE
            THIS.AbrirBuscaTecnico()
        ENDIF

        IF USED("cursor_4c_ValTecnico")
            USE IN cursor_4c_ValTecnico
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaTecnico - Picker de Atendente (SigCdUsu.Usuarios)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AbrirBuscaTecnico()
        LOCAL loc_oPg, loc_oBusca
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
            "SigCdUsu", "cursor_4c_BuscaTecnico", "Usuarios", ;
            ALLTRIM(loc_oPg.txt_4c_Tecnico.Value), "Selecionar Atendente")

        IF VARTYPE(loc_oBusca) = "O"
            IF !loc_oBusca.this_lAchouRegistro
                loc_oBusca.mAddColuna("Usuarios", "", "Usu" + CHR(225) + "rios")
                loc_oBusca.Show()
            ENDIF
            IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaTecnico")
                SELECT cursor_4c_BuscaTecnico
                loc_oPg.txt_4c_Tecnico.Value = ALLTRIM(cursor_4c_BuscaTecnico.Usuarios)
            ENDIF
            IF USED("cursor_4c_BuscaTecnico")
                USE IN cursor_4c_BuscaTecnico
            ENDIF
            loc_oBusca.Release()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCliente - Codigo do Cliente (SigCdCli.Iclis/Rclis), filtrado
    *   pelo grupo padrao do Init legado (this_cGrupoPadraoCli / SigCdCli.Grupos).
    *   Substitui fAcessoContas (PROIBIDO - auto-carrega 1o match parcial sem
    *   selecao explicita) pelo padrao canonico Enter/Tab exato + picker.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCliente()
        LOCAL loc_oErro
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        TRY
            THIS.ValidarClienteExec()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "ValidarCliente")
        ENDTRY
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE ValidarClienteExec()
        LOCAL loc_oPg, loc_cValor, loc_cSQL, loc_nResultado
        loc_oPg    = THIS.pgf_4c_Paginas.Page1
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_Cliente.Value)

        IF EMPTY(loc_cValor)
            loc_oPg.txt_4c_NomCli.Value   = ""
            loc_oPg.txt_4c_NomCli.Enabled = .T.
            RETURN
        ENDIF

        IF USED("cursor_4c_ValCliente")
            USE IN cursor_4c_ValCliente
        ENDIF

        loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE Iclis = " + EscaparSQL(loc_cValor)
        IF !EMPTY(THIS.this_cGrupoPadraoCli)
            loc_cSQL = loc_cSQL + " AND Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli)
        ENDIF
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ValCliente")

        IF loc_nResultado > 0 AND USED("cursor_4c_ValCliente") AND !EOF("cursor_4c_ValCliente")
            loc_oPg.txt_4c_NomCli.Value = ALLTRIM(cursor_4c_ValCliente.Rclis)
        ELSE
            THIS.AbrirBuscaCliente()
        ENDIF

        IF USED("cursor_4c_ValCliente")
            USE IN cursor_4c_ValCliente
        ENDIF

        *-- getNomCli.When legado: reabilita a busca por nome SO se Cliente ficou vazio
        loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaCliente - Picker de Cliente por CODIGO (SigCdCli.Iclis)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AbrirBuscaCliente()
        LOCAL loc_oPg, loc_oBusca, loc_cFiltro
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        loc_cFiltro = IIF(!EMPTY(THIS.this_cGrupoPadraoCli), ;
            "Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli), "")

        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
            "SigCdCli", "cursor_4c_BuscaCliente", "Iclis", ;
            ALLTRIM(loc_oPg.txt_4c_Cliente.Value), "Selecionar Cliente", ;
            .F., .T., loc_cFiltro)

        IF VARTYPE(loc_oBusca) = "O"
            IF !loc_oBusca.this_lAchouRegistro
                loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna("Rclis", "", "Nome")
                loc_oBusca.Show()
            ENDIF
            IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCliente")
                SELECT cursor_4c_BuscaCliente
                loc_oPg.txt_4c_Cliente.Value = ALLTRIM(cursor_4c_BuscaCliente.Iclis)
                loc_oPg.txt_4c_NomCli.Value  = ALLTRIM(cursor_4c_BuscaCliente.Rclis)
            ENDIF
            IF USED("cursor_4c_BuscaCliente")
                USE IN cursor_4c_BuscaCliente
            ENDIF
            loc_oBusca.Release()
        ENDIF

        loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarNomCli - Nome do Cliente (SigCdCli.Rclis), busca reversa so
    *   habilitada quando o Cliente (codigo) esta vazio (getNomCli.When legado).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarNomCli()
        LOCAL loc_oErro
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        TRY
            THIS.ValidarNomCliExec()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "ValidarNomCli")
        ENDTRY
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE ValidarNomCliExec()
        LOCAL loc_oPg, loc_cValor, loc_cSQL, loc_nResultado
        loc_oPg    = THIS.pgf_4c_Paginas.Page1

        IF !loc_oPg.txt_4c_NomCli.Enabled
            RETURN
        ENDIF

        loc_cValor = ALLTRIM(loc_oPg.txt_4c_NomCli.Value)

        IF EMPTY(loc_cValor)
            RETURN
        ENDIF

        IF USED("cursor_4c_ValNomCli")
            USE IN cursor_4c_ValNomCli
        ENDIF

        loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE Rclis = " + EscaparSQL(loc_cValor)
        IF !EMPTY(THIS.this_cGrupoPadraoCli)
            loc_cSQL = loc_cSQL + " AND Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli)
        ENDIF
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ValNomCli")

        IF loc_nResultado > 0 AND USED("cursor_4c_ValNomCli") AND !EOF("cursor_4c_ValNomCli")
            loc_oPg.txt_4c_Cliente.Value = ALLTRIM(cursor_4c_ValNomCli.Iclis)
            loc_oPg.txt_4c_NomCli.Value  = ALLTRIM(cursor_4c_ValNomCli.Rclis)
        ELSE
            THIS.AbrirBuscaNomCli()
        ENDIF

        IF USED("cursor_4c_ValNomCli")
            USE IN cursor_4c_ValNomCli
        ENDIF

        loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaNomCli - Picker de Cliente por NOME (SigCdCli.Rclis)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AbrirBuscaNomCli()
        LOCAL loc_oPg, loc_oBusca, loc_cFiltro
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        loc_cFiltro = IIF(!EMPTY(THIS.this_cGrupoPadraoCli), ;
            "Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli), "")

        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
            "SigCdCli", "cursor_4c_BuscaCliente", "Rclis", ;
            ALLTRIM(loc_oPg.txt_4c_NomCli.Value), "Selecionar Cliente", ;
            .F., .T., loc_cFiltro)

        IF VARTYPE(loc_oBusca) = "O"
            IF !loc_oBusca.this_lAchouRegistro
                loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna("Rclis", "", "Nome")
                loc_oBusca.Show()
            ENDIF
            IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCliente")
                SELECT cursor_4c_BuscaCliente
                loc_oPg.txt_4c_Cliente.Value = ALLTRIM(cursor_4c_BuscaCliente.Iclis)
                loc_oPg.txt_4c_NomCli.Value  = ALLTRIM(cursor_4c_BuscaCliente.Rclis)
            ENDIF
            IF USED("cursor_4c_BuscaCliente")
                USE IN cursor_4c_BuscaCliente
            ENDIF
            loc_oBusca.Release()
        ENDIF

        loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarClass - Classificacao (SigCdSCl.Codigos/Descs). O legado so
    *   exibe o CODIGO no campo (sem textbox de descricao separado na tela).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarClass()
        LOCAL loc_oErro
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        TRY
            THIS.ValidarClassExec()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "ValidarClass")
        ENDTRY
        THIS.this_lEmLookup = .F.
    ENDPROC

    PROTECTED PROCEDURE ValidarClassExec()
        LOCAL loc_oPg, loc_cValor, loc_nResultado
        loc_oPg    = THIS.pgf_4c_Paginas.Page1
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_Class.Value)

        IF EMPTY(loc_cValor)
            RETURN
        ENDIF

        IF USED("cursor_4c_ValClass")
            USE IN cursor_4c_ValClass
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, ;
            "SELECT Codigos FROM SigCdSCl WHERE Codigos = " + EscaparSQL(loc_cValor), ;
            "cursor_4c_ValClass")

        IF loc_nResultado > 0 AND USED("cursor_4c_ValClass") AND !EOF("cursor_4c_ValClass")
            loc_oPg.txt_4c_Class.Value = ALLTRIM(cursor_4c_ValClass.Codigos)
        ELSE
            THIS.AbrirBuscaClass()
        ENDIF

        IF USED("cursor_4c_ValClass")
            USE IN cursor_4c_ValClass
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaClass - Picker de Classificacao (SigCdSCl.Codigos/Descs)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AbrirBuscaClass()
        LOCAL loc_oPg, loc_oBusca
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
            "SigCdSCl", "cursor_4c_BuscaClass", "Codigos", ;
            ALLTRIM(loc_oPg.txt_4c_Class.Value), "Selecionar Classifica" + CHR(231) + CHR(227) + "o")

        IF VARTYPE(loc_oBusca) = "O"
            IF !loc_oBusca.this_lAchouRegistro
                loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna("Descs", "", "Descri" + CHR(231) + CHR(227) + "o")
                loc_oBusca.Show()
            ENDIF
            IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaClass")
                SELECT cursor_4c_BuscaClass
                loc_oPg.txt_4c_Class.Value = ALLTRIM(cursor_4c_BuscaClass.Codigos)
            ENDIF
            IF USED("cursor_4c_BuscaClass")
                USE IN cursor_4c_BuscaClass
            ENDIF
            loc_oBusca.Release()
        ENDIF
    ENDPROC

    *==========================================================================
    * EVENTOS PRINCIPAIS DOS BOTOES - cmg_4c_Botoes (btnReport do frmrelatorio)
    *
    * Form REPORT: o legado NAO tem barra CRUD (nem frmcadastro nem Grupo_Op no
    * SCX). Os botoes vem do framework (frmrelatorio.btnReport) e o Click dele
    * (docs/FRAMEWORK_class_codigo_fonte.txt) faz:
    *     If This.Value = 4            -> ThisForm.Release            (Encerrar)
    *     llRet = ThisForm.Processamento()
    *     If llRet And (Used() And Not Eof())
    *         Case This.Value = 1      -> ThisForm.Visualizacao()
    *         Case This.Value = 2      -> ThisForm.Impressao()
    *         Case This.Value = 3      -> ThisForm.DocumentoExcel()
    * No migrado: Processamento = SigAtCrtBO.PrepararDados (chamado dentro de
    * Visualizar()/Imprimir()), Visualizacao = REPORT FORM PREVIEW e Impressao =
    * REPORT FORM TO PRINTER PROMPT (SigAtCrtBO.Visualizar/Imprimir, que ja
    * fazem o guard de cursor vazio e o isolamento de locale dos FRX legados).
    * A validacao do TOPO do processamento legado vira THIS.ValidarFiltros().
    *==========================================================================

    *--------------------------------------------------------------------------
    * ValidarFiltros - Transcricao literal do guard do processamento legado:
    *       If Empty(getDtInicial.value) .OR. Empty(getDtFinal.value)
    *           MessageBox("Data inicial e final devem ser informadas", 64)
    *           getDtInicial.SetFocus / Return .f.
    *       If (getDtFinal.value < getDtInicial.value)
    *           MessageBox("Data final nao pode ser menor que a inicial", 64)
    *           getDtInicial.SetFocus / Return .f.
    *   MessageBox(...,64) = MsgInfo (messages.prg); o foco volta SEMPRE para a
    *   data inicial, como no legado.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ValidarFiltros()
        LOCAL loc_oPg, loc_lValido, loc_dInicial, loc_dFinal

        loc_lValido  = .F.
        loc_oPg      = THIS.pgf_4c_Paginas.Page1
        loc_dInicial = ConverterParaData(loc_oPg.txt_4c_DtInicial.Value)
        loc_dFinal   = ConverterParaData(loc_oPg.txt_4c_DtFinal.Value)

        DO CASE
            CASE EMPTY(loc_dInicial) OR EMPTY(loc_dFinal)
                MsgInfo("Data inicial e final devem ser informadas", THIS.Caption)
                loc_oPg.txt_4c_DtInicial.SetFocus()
            CASE loc_dFinal < loc_dInicial
                MsgInfo("Data final n" + CHR(227) + "o pode ser menor que a inicial", THIS.Caption)
                loc_oPg.txt_4c_DtInicial.SetFocus()
            OTHERWISE
                loc_lValido = .T.
        ENDCASE

        RETURN loc_lValido
    ENDFUNC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - btnReport.Visualiza (This.Value = 1)
    *   Processamento + "Report Form SigAtCrt Preview" (SigAtCrt.visualizacao)
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_oErro
        TRY
            *-- Guards ANINHADOS: cada um tem a propria mensagem e saida
            IF THIS.ValidarFiltros()
                IF THIS.FormParaRelatorio()
                    IF !THIS.this_oRelatorio.Visualizar()
                        IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                            MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Visualizar")
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Visualizar")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - btnReport.Imprime (This.Value = 2)
    *   Processamento + "Report Form SigAtCrt To Printer Prompt Noconsole"
    *   (SigAtCrt.impressao)
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        LOCAL loc_oErro
        TRY
            *-- Guards ANINHADOS: cada um tem a propria mensagem e saida
            IF THIS.ValidarFiltros()
                IF THIS.FormParaRelatorio()
                    IF !THIS.this_oRelatorio.Imprimir()
                        IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                            MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Imprimir")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnExcelClick - btnReport.DocExcel (This.Value = 3, "Arquivos Email")
    *   O framework legado roda Processamento(), pede o nome do arquivo e chama
    *   DocumentoExcel(), que exporta o cursor CORRENTE do relatorio:
    *       If Lower(JustExt(arq)) = [xls] -> Copy To (arq) Type Xl5
    *       Else                           -> Copy To (arq) Delimited ... [;]
    *   Aqui o cursor eh o this_cCursorDados do BO (dbRelatorio), o mesmo que o
    *   FRX consome (campos Detalhe/Tipo).
    *--------------------------------------------------------------------------
    PROCEDURE BtnExcelClick()
        LOCAL loc_oErro, loc_cArquivo, loc_cCursor, loc_lProsseguir

        loc_lProsseguir = .T.
        loc_cCursor     = ""
        TRY
            *-- Um guard por IF (sem RETURN dentro de TRY - regra #1)
            IF !THIS.ValidarFiltros()
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                IF !THIS.FormParaRelatorio()
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                IF !THIS.this_oRelatorio.PrepararDados()
                    IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                        MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Arquivos Email")
                    ENDIF
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                loc_cCursor = THIS.this_oRelatorio.this_cCursorDados
                IF !USED(loc_cCursor) OR RECCOUNT(loc_cCursor) = 0
                    MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                        "Arquivos Email")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                loc_cArquivo = PUTFILE("Arquivo de Sa" + CHR(237) + "da", "SigAtCrt.xls", "xls")
                IF EMPTY(loc_cArquivo)
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                SELECT (loc_cCursor)
                GO TOP
                IF LOWER(ALLTRIM(JUSTEXT(loc_cArquivo))) == "xls"
                    COPY TO (loc_cArquivo) TYPE XL5
                ELSE
                    COPY TO (loc_cArquivo) DELIMITED WITH "" WITH CHARACTER ";"
                ENDIF
                MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Arquivos Email")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Arquivos Email")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - btnReport.Sair (This.Value = 4 -> ThisForm.Release)
    *   Cancel = .T. no Buttons(4): o ESC tambem cai aqui.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Funil UNICO de transferencia dos filtros ao BO
    *   Espelha o bloco de leitura do processamento legado:
    *       lcDtInicial   = ThisForm.getDtInicial.value
    *       lcDtFinal     = ThisForm.getDtFinal.value
    *       lcCliente     = Alltrim(ThisForm.getCliente.value)
    *       lcTecnico     = Alltrim(ThisForm.getTecnico.value)
    *       lcClassifica  = Alltrim(ThisForm.getClass.value)
    *       lcSintetico   = (ThisForm.optSintetico.value = 1)
    *       iTipo         = ThisForm.OptOrdem.Value
    *   As datas passam por ConverterParaData (regra #16: TTOD() estoura
    *   erro 11 com DATE, e o TextBox nasce com .Value = {}).
    *   OptOrdem/optSintetico tem ControlSource numerico 1-based: o Value do
    *   OptionGroup EH o valor esperado pelo BO - sem +1/-1.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oPg, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            loc_oPg = THIS.pgf_4c_Paginas.Page1

            WITH THIS.this_oRelatorio
                .this_dDtInicial = ConverterParaData(loc_oPg.txt_4c_DtInicial.Value)
                .this_dDtFinal   = ConverterParaData(loc_oPg.txt_4c_DtFinal.Value)
                .this_cCliente   = ALLTRIM(loc_oPg.txt_4c_Cliente.Value)
                .this_cNomCli    = ALLTRIM(loc_oPg.txt_4c_NomCli.Value)
                .this_cTecnico   = ALLTRIM(loc_oPg.txt_4c_Tecnico.Value)
                .this_cClass     = ALLTRIM(loc_oPg.txt_4c_Class.Value)
                .this_nOrdem     = loc_oPg.obj_4c_OptOrdem.Value
                .this_nSintetico = loc_oPg.obj_4c_OptSintetico.Value
            ENDWITH

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormParaRelatorio")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Form REPORT tem pagina unica de filtros; garante que
    *   o PageFrame esteja visivel e com a Page1 ativa.
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            THIS.pgf_4c_Paginas.Visible    = .T.
            THIS.pgf_4c_Paginas.ActivePage = 1
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera referencia ao BO de relatorio (NUNCA .Release() em
    *   objeto Custom/BO - apenas em objetos Form)
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.this_oRelatorio = .NULL.
        ENDIF
        DODEFAULT()
    ENDPROC

    *==========================================================================
    *  FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
    *
    *  Form REPORT (frmrelatorio): nao existe Grid de lista, nao existem modos
    *  CRUD (INCLUIR/ALTERAR/EXCLUIR) e nao existe gravacao - o legado SIGATCRT
    *  so FILTRA e EMITE. Os metodos de nome CRUD abaixo sao os ADAPTADORES do
    *  contrato do pipeline multi-fase, cada um mapeado a um comportamento REAL
    *  do legado (mesmo padrao canonico de Formsigrecrf / FormSigReAac):
    *     CarregarLista        -> recarrega o estado da pagina de filtros
    *     HabilitarCampos      -> habilita/desabilita os 8 filtros
    *     AjustarBotoesPorModo -> botoes do relatorio (sempre habilitados)
    *     FormParaBO           -> delega ao funil FormParaRelatorio()
    *     BOParaForm           -> espelha os filtros do BO de volta na tela
    *     BtnBuscarClick       -> Visualizar (preview em tela)
    *     BtnSalvarClick       -> impressao DIRETA (SigAtCrt.documento legado:
    *                             "Report Form SigAtCrt To Printer NoConsole")
    *     BtnCancelarClick     -> descarta os filtros digitados (LimparCampos)
    *
    *  CarregarLista / HabilitarCampos / AjustarBotoesPorModo / Btn*Click sao
    *  PUBLIC porque o TesteAutomatico.prg os chama de FORA da classe (regra
    *  #3). FormParaBO / BOParaForm levam PROTECTED EXPLICITO: FormBase ja os
    *  declara PROTECTED e VFP9 nao deixa a subclasse ALARGAR o escopo - omitir
    *  o modificador mente para quem le, o metodo continua protegido.
    *==========================================================================

    *--------------------------------------------------------------------------
    * CarregarLista - Recarrega o estado da pagina de filtros
    *   Form REPORT nao tem grid de lista para repopular; o equivalente eh
    *   deixar a pagina de filtros consistente: grupo padrao de clientes lido
    *   (os lookups de Cliente/Nome dependem dele e o Init pode ter pulado a
    *   leitura por falta de conexao), dependencia Ordem x Sintetico aplicada,
    *   regra do getNomCli.When legado reposta e a pagina repintada.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        LOCAL loc_oPg, loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        TRY
            IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
                loc_oPg = THIS.pgf_4c_Paginas.Page1
            ENDIF

            IF VARTYPE(loc_oPg) = "O"
                *-- crSigCdPam.grpadclis do Init legado - sem ele os lookups de
                *   Cliente / Nome do Cliente ficam sem o filtro de grupo
                IF EMPTY(THIS.this_cGrupoPadraoCli)
                    THIS.CarregarGrupoPadraoCliente()
                ENDIF

                *-- Regra do OptOrdem.Valid legado (ordem 6 = sempre sintetico)
                THIS.AjustarDependenciaSintetico()

                *-- getNomCli.When legado: Return(IsEmpty(getCliente.value))
                loc_oPg.txt_4c_NomCli.Enabled = ;
                    EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))

                loc_oPg.Refresh()
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "CarregarLista")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Habilita / desabilita os 8 campos de filtro
    *   par_lHabilitar ausente ou de tipo invalido assume .T. (habilitar).
    *   Ao HABILITAR, as duas regras do legado continuam valendo e sao
    *   reaplicadas: getNomCli.When (so digitavel com Cliente vazio) e
    *   OptOrdem.Valid (optSintetico desabilitado na ordem 6).
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHab, loc_oPg

        loc_lHab = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .T.)

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPg = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPg) != "O"
            RETURN
        ENDIF

        IF VARTYPE(loc_oPg.txt_4c_DtInicial) = "O"
            loc_oPg.txt_4c_DtInicial.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPg.txt_4c_DtFinal) = "O"
            loc_oPg.txt_4c_DtFinal.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPg.txt_4c_Cliente) = "O"
            loc_oPg.txt_4c_Cliente.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPg.txt_4c_Tecnico) = "O"
            loc_oPg.txt_4c_Tecnico.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPg.txt_4c_Class) = "O"
            loc_oPg.txt_4c_Class.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPg.obj_4c_OptOrdem) = "O"
            loc_oPg.obj_4c_OptOrdem.Enabled = loc_lHab
        ENDIF
        IF VARTYPE(loc_oPg.obj_4c_OptSintetico) = "O"
            loc_oPg.obj_4c_OptSintetico.Enabled = loc_lHab
        ENDIF

        *-- getNomCli.When legado: ao desabilitar tudo o campo tambem fecha;
        *   ao habilitar, so abre se o codigo do Cliente estiver vazio
        IF VARTYPE(loc_oPg.txt_4c_NomCli) = "O"
            IF loc_lHab
                loc_oPg.txt_4c_NomCli.Enabled = ;
                    EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
            ELSE
                loc_oPg.txt_4c_NomCli.Enabled = .F.
            ENDIF
        ENDIF

        *-- OptOrdem.Valid legado: na ordem 6 o optSintetico fica desabilitado
        *   mesmo com a tela toda habilitada
        IF loc_lHab
            THIS.AjustarDependenciaSintetico()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Botoes da barra do relatorio
    *   Form REPORT nao tem modos CRUD: os 4 botoes herdados do btnReport
    *   legado (Visualizar / Imprimir / Arquivos Email / Encerrar) estao
    *   sempre disponiveis, como no frmrelatorio.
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
    * FormParaBO - Transferencia Form -> BO (hook do pipeline)
    *   Delega ao funil UNICO FormParaRelatorio(), que copia os 8 filtros para
    *   as propriedades this_* do SigAtCrtBO. Fonte unica: NAO duplicar aqui a
    *   leitura dos controles.
    *   PROTECTED EXPLICITO - FormBase ja declara este hook como PROTECTED.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION FormParaBO()
        RETURN THIS.FormParaRelatorio()
    ENDFUNC

    *--------------------------------------------------------------------------
    * BOParaForm - Transferencia BO -> Form (hook do pipeline)
    *   Espelha os 8 filtros guardados no SigAtCrtBO de volta nos controles da
    *   pagina de filtros - os MESMOS campos que o FormParaRelatorio envia,
    *   nenhum de fora.
    *   Guard de BO VIRGEM: se nenhum filtro e nenhuma data estao preenchidos
    *   no BO, o metodo NAO toca na tela - espelhar o vazio APAGARIA o que o
    *   usuario acabou de digitar.
    *   OptOrdem / optSintetico tem ControlSource numerico 1-based: o valor do
    *   BO EH o Value do OptionGroup, sem +1/-1; valor fora da faixa cai no
    *   default 1 (nunca 0, que deixaria o grupo sem nenhum botao marcado).
    *   PROTECTED EXPLICITO - FormBase ja declara este hook como PROTECTED.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION BOParaForm()
        LOCAL loc_oPg, loc_oBO, loc_lSucesso, loc_lProsseguir, loc_oErro

        loc_lSucesso    = .F.
        loc_lProsseguir = .T.

        IF VARTYPE(THIS.this_oRelatorio) != "O"
            loc_lProsseguir = .F.
        ENDIF
        IF loc_lProsseguir
            IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
                loc_lProsseguir = .F.
            ENDIF
        ENDIF

        IF loc_lProsseguir
            loc_oBO = THIS.this_oRelatorio
            loc_oPg = THIS.pgf_4c_Paginas.Page1
            IF VARTYPE(loc_oPg) != "O"
                loc_lProsseguir = .F.
            ENDIF
        ENDIF

        *-- BO virgem (nunca passou pelo FormParaRelatorio): nao mexer na tela
        IF loc_lProsseguir
            IF EMPTY(loc_oBO.this_dDtInicial) AND EMPTY(loc_oBO.this_dDtFinal) ;
                    AND EMPTY(loc_oBO.this_cCliente) AND EMPTY(loc_oBO.this_cNomCli) ;
                    AND EMPTY(loc_oBO.this_cTecnico) AND EMPTY(loc_oBO.this_cClass)
                loc_lProsseguir = .F.
            ENDIF
        ENDIF

        IF loc_lProsseguir
            TRY
                *-- Periodo (regra #16: ConverterParaData normaliza DATE/DATETIME)
                loc_oPg.txt_4c_DtInicial.Value = ConverterParaData(loc_oBO.this_dDtInicial)
                loc_oPg.txt_4c_DtFinal.Value   = ConverterParaData(loc_oBO.this_dDtFinal)

                *-- Cliente (codigo + nome), Atendente e Classificacao
                loc_oPg.txt_4c_Cliente.Value = loc_oBO.this_cCliente
                loc_oPg.txt_4c_NomCli.Value  = loc_oBO.this_cNomCli
                loc_oPg.txt_4c_Tecnico.Value = loc_oBO.this_cTecnico
                loc_oPg.txt_4c_Class.Value   = loc_oBO.this_cClass

                *-- Ordem (6 opcoes) e Sintetico/Analitico (2 opcoes) - 1-based
                loc_oPg.obj_4c_OptOrdem.Value = ;
                    IIF(BETWEEN(loc_oBO.this_nOrdem, 1, 6), loc_oBO.this_nOrdem, 1)
                loc_oPg.obj_4c_OptSintetico.Value = ;
                    IIF(BETWEEN(loc_oBO.this_nSintetico, 1, 2), loc_oBO.this_nSintetico, 1)

                *-- Regras do legado dependentes dos valores recem-carregados
                THIS.AjustarDependenciaSintetico()
                loc_oPg.txt_4c_NomCli.Enabled = ;
                    EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))

                loc_lSucesso = .T.
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "BOParaForm")
            ENDTRY
        ENDIF

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * BtnBuscarClick - Em form REPORT, "Buscar" = Visualizar
    *   Nao existe lista para buscar: a consulta do legado eh o proprio
    *   Processamento() + "Report Form SigAtCrt Preview". Delega ao handler do
    *   botao Visualizar (fonte unica de validacao + emissao).
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - Em form REPORT, "Salvar" = impressao DIRETA
    *   Reproduz o terceiro caminho de emissao do legado (SigAtCrt.documento):
    *       Report Form SigAtCrt To Printer NoConsole
    *   isto eh, SEM o dialogo de selecao de impressora que o botao Imprimir
    *   usa. Mesmos guards aninhados dos outros botoes: filtros validos ->
    *   filtros no BO -> emissao.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        LOCAL loc_oErro
        TRY
            IF THIS.ValidarFiltros()
                IF THIS.FormParaRelatorio()
                    IF !THIS.this_oRelatorio.ImprimirSilencioso()
                        IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                            MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Imprimir")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Em form REPORT, "Cancelar" = descartar os filtros
    *   Nao existe edicao de registro para abandonar: o equivalente eh devolver
    *   a tela ao estado do Init legado (periodo = mes anterior, demais filtros
    *   vazios, ordem 1) e por o foco na data inicial, pronta para nova
    *   consulta. NAO fecha o form - quem fecha eh o Encerrar (Buttons(4)).
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oPg

        THIS.LimparCampos()

        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            loc_oPg = THIS.pgf_4c_Paginas.Page1
            IF VARTYPE(loc_oPg) = "O"
                loc_oPg.Refresh()
                IF VARTYPE(loc_oPg.txt_4c_DtInicial) = "O"
                    IF loc_oPg.txt_4c_DtInicial.Enabled
                        loc_oPg.txt_4c_DtInicial.SetFocus()
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC


ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigAtCrtBO.prg):
*==============================================================================
* SIGATCRTBO.PRG
* Business Object do Relatorio de Atendimentos (SigAtCrt / SIGCDSOS)
*
* Herda de RelatorioBase
*==============================================================================

DEFINE CLASS SigAtCrtBO AS RelatorioBase

    *-- Filtros do relatorio (espelham os controles de FormSigAtCrt)
    this_cCliente       = ""
    this_cNomCli        = ""
    this_cTecnico       = ""
    this_cClass         = ""
    this_dDtInicial     = {}
    this_dDtFinal       = {}
    this_nSintetico     = 1
    this_nOrdem         = 1

    *-- Cursor principal consumido pelo FRX apos PrepararDados (dbRelatorio.Detalhe)
    this_cCursorDados   = "dbRelatorio"

    *--------------------------------------------------------------------------
    * Init - Inicializa propriedades padrao do RelatorioBase
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cTabela      = "SigCdSOs"
        THIS.this_cCampoChave  = "Numos"

        THIS.this_cCliente     = ""
        THIS.this_cNomCli      = ""
        THIS.this_cTecnico     = ""
        THIS.this_cClass       = ""
        THIS.this_dDtInicial   = {}
        THIS.this_dDtFinal     = {}
        THIS.this_nSintetico   = 1
        THIS.this_nOrdem       = 1
        THIS.this_cCursorDados = "dbRelatorio"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta os cursores dbCabecalho/dbCabeca/dbRelatorio
    * consumidos pelo FRX, replicando literalmente a logica original de
    * SigAtCrt.processamento (6 ordens de agrupamento x Sintetico/Analitico)
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cCliente, loc_cTecnico, loc_cClassifica, loc_lSintetico, loc_nTipo
        LOCAL loc_dDtFinalT, loc_cEmpresa, loc_cTitulo, loc_cSubTit, loc_cFiltros
        LOCAL loc_cCond, loc_cQuery, loc_nResult, loc_nTotal
        LOCAL loc_cVGira, loc_nVSoma, loc_lJaPassou, loc_cSClasse
        LOCAL loc_cVDetalhe, loc_cVCabeca, loc_cVTipo, loc_cTotal

        loc_lSucesso = .F.
        TRY
            *-- Validacao obrigatoria (fiel ao processamento original)
            IF EMPTY(THIS.this_dDtInicial) OR EMPTY(THIS.this_dDtFinal)
                THIS.this_cMensagemErro = "Data inicial e final devem ser informadas"
                loc_lSucesso = .F.
            ELSE
                IF THIS.this_dDtFinal < THIS.this_dDtInicial
                    THIS.this_cMensagemErro = "Data final n" + CHR(227) + "o pode ser menor que a inicial"
                    loc_lSucesso = .F.
                ELSE
                    *-- Inicializacao das variaveis (fiel ao processamento original)
                    loc_cCliente    = ALLTRIM(THIS.this_cCliente)
                    loc_cTecnico    = ALLTRIM(THIS.this_cTecnico)
                    loc_cClassifica = ALLTRIM(THIS.this_cClass)
                    loc_lSintetico  = (THIS.this_nSintetico = 1)
                    loc_nTipo       = THIS.this_nOrdem

                    *-- Dtaberts eh datetime - fim do periodo cobre o dia inteiro
                    loc_dDtFinalT = DATETIME(YEAR(THIS.this_dDtFinal), MONTH(THIS.this_dDtFinal), ;
                                              DAY(THIS.this_dDtFinal), 23, 59, 59)

                    *-- Cabecalho: nome da empresa (go_4c_Sistema.cCodEmpresa, NUNCA _EMPR)
                    IF USED("crSigCdEmp")
                        USE IN crSigCdEmp
                    ENDIF
                    loc_cQuery = "SELECT Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa)
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crSigCdEmp")
                    IF loc_nResult > 0 AND USED("crSigCdEmp") AND !EOF("crSigCdEmp")
                        loc_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa) + " - " + ALLTRIM(NVL(crSigCdEmp.Razas, ""))
                    ELSE
                        loc_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa)
                    ENDIF

                    loc_cTitulo = "SAC - Relat" + CHR(243) + "rio de Atendimento - " + ;
                                  IIF(loc_lSintetico, "Sint" + CHR(233) + "tico", "Anal" + CHR(237) + "tico")
                    loc_cTitulo = ALLTRIM(loc_cTitulo)

                    DO CASE
                        CASE loc_nTipo = 1
                            loc_cSubTit = "Por Cliente"
                        CASE loc_nTipo = 2
                            loc_cSubTit = "Por Cliente / Classifica" + CHR(231) + CHR(227) + "o"
                        CASE loc_nTipo = 3
                            loc_cSubTit = "Por Atendente"
                        CASE loc_nTipo = 4
                            loc_cSubTit = "Por Classifica" + CHR(231) + CHR(227) + "o"
                        CASE loc_nTipo = 5
                            loc_cSubTit = "Por Atendente"
                        CASE loc_nTipo = 6
                            loc_cSubTit = "Por Classifica" + CHR(231) + CHR(227) + "o / Sub-Classifica" + CHR(231) + CHR(227) + "o"
                    ENDCASE
                    loc_cSubTit = loc_cSubTit + " - Per" + CHR(237) + "odo : " + DTOC(THIS.this_dDtInicial) + " a " + DTOC(THIS.this_dDtFinal)

                    loc_cFiltros = "" + ;
                        IIF(!EMPTY(loc_cCliente), " Cliente : " + loc_cCliente, "") + ;
                        IIF(!EMPTY(loc_cTecnico), " Atendente : " + loc_cTecnico, "") + ;
                        IIF(!EMPTY(loc_cClassifica), " Classifica" + CHR(231) + CHR(227) + "o : " + loc_cClassifica, "")

                    *-- Cria os cursores de cabecalho e detalhe do relatorio
                    IF USED("dbCabecalho")
                        USE IN dbCabecalho
                    ENDIF
                    CREATE CURSOR dbCabecalho (Empresa C(80), Titulo C(80), SubTit C(80), Filtros C(80))
                    INSERT INTO dbCabecalho (Empresa, Titulo, SubTit, Filtros) ;
                        VALUES (loc_cEmpresa, loc_cTitulo, loc_cSubTit, loc_cFiltros)

                    IF USED("dbCabeca")
                        USE IN dbCabeca
                    ENDIF
                    CREATE CURSOR dbCabeca (Cabeca C(100))

                    IF USED("dbRelatorio")
                        USE IN dbRelatorio
                    ENDIF
                    CREATE CURSOR dbRelatorio (Detalhe C(200), Cabeca C(100), Tipo C(1))

                    *-- Monta a condicao do periodo + filtros (fiel ao processamento original)
                    loc_cCond = "a.Dtaberts BETWEEN " + FormatarDataSQL(THIS.this_dDtInicial) + ;
                                " AND " + FormatarDataSQL(loc_dDtFinalT)
                    IF !EMPTY(loc_cCliente)
                        loc_cCond = loc_cCond + " AND a.Codclis = " + EscaparSQL(loc_cCliente)
                    ENDIF
                    IF !EMPTY(loc_cTecnico)
                        loc_cCond = loc_cCond + " AND a.Atends = " + EscaparSQL(loc_cTecnico)
                    ENDIF
                    IF !EMPTY(loc_cClassifica)
                        loc_cCond = loc_cCond + " AND a.Class = " + EscaparSQL(loc_cClassifica)
                    ENDIF

                    *-- Monta a ordem para os grupos (cursor Tempo - estrutura padrao 1..5)
                    IF USED("Tempo")
                        USE IN Tempo
                    ENDIF
                    CREATE CURSOR Tempo (Numos N(10), Ocors C(40), Codclis C(10), Class C(20), ;
                                         Atends C(10), NomCli C(50), Total N(10), Tipo C(1), PorCem C(5))

                    IF USED("crTmpSac")
                        USE IN crTmpSac
                    ENDIF

                    IF loc_nTipo >= 1 AND loc_nTipo <= 5
                        loc_cQuery = "SELECT a.Numos, a.Obss AS Ocors, a.Codclis, a.Class, a.Atends, b.Rclis AS NomCli" + ;
                                     " FROM SigCdSOs a, SigCdCli b" + ;
                                     " WHERE " + loc_cCond + " AND a.Codclis = b.Iclis"
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crTmpSac")

                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (crTmpSac)"
                            loc_lSucesso = .F.
                        ELSE
                            loc_lSucesso = .T.

                            DO CASE
                                CASE loc_nTipo = 1
                                    IF USED("cTempo1")
                                        USE IN cTempo1
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Codclis, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "1" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Tipo ;
                                          INTO CURSOR cTempo1 READWRITE
                                    ELSE
                                        SELECT Codclis, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "1" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Numos, Tipo ;
                                          INTO CURSOR cTempo1 READWRITE
                                    ENDIF

                                    SELECT cTempo1
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 2
                                    IF USED("cTempo2")
                                        USE IN cTempo2
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Codclis, Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "2" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Class, Tipo ;
                                          INTO CURSOR cTempo2 READWRITE
                                    ELSE
                                        SELECT Codclis, Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "2" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Class, Numos, Tipo ;
                                          INTO CURSOR cTempo2 READWRITE
                                    ENDIF

                                    SELECT cTempo2
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 3
                                    IF USED("cTempo3")
                                        USE IN cTempo3
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Atends, Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(NomCli) AS NomCli, "3" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Class, Tipo ;
                                          INTO CURSOR cTempo3 READWRITE
                                    ELSE
                                        SELECT Atends, Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(NomCli) AS NomCli, "3" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Class, Numos, Tipo ;
                                          INTO CURSOR cTempo3 READWRITE
                                    ENDIF

                                    SELECT cTempo3
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 4
                                    IF USED("cTempo4")
                                        USE IN cTempo4
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "4" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Class, Tipo ;
                                          INTO CURSOR cTempo4 READWRITE
                                    ELSE
                                        SELECT Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "4" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Class, Numos, Tipo ;
                                          INTO CURSOR cTempo4 READWRITE
                                    ENDIF

                                    SELECT cTempo4
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 5
                                    IF USED("cTempo5")
                                        USE IN cTempo5
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Atends, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Class) AS Class, MAX(NomCli) AS NomCli, ;
                                               "5" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Tipo ;
                                          INTO CURSOR cTempo5 READWRITE
                                    ELSE
                                        SELECT Atends, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, MAX(Codclis) AS Codclis, ;
                                               MAX(Class) AS Class, MAX(NomCli) AS NomCli, "5" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Numos, Tipo ;
                                          INTO CURSOR cTempo5 READWRITE
                                    ENDIF

                                    SELECT cTempo5
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN
                            ENDCASE
                        ENDIF
                    ELSE
                        *-- loc_nTipo = 6: Por Classificacao + Sub-Classificacao (SigCdSOI)
                        loc_cQuery = "SELECT a.Numos, a.Obss AS Ocors, a.Codclis, a.Class, a.Atends, b.Csubclas" + ;
                                     " FROM SigCdSOs a, SigCdSOI b" + ;
                                     " WHERE " + loc_cCond + " AND a.Numos = b.Numos"
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crTmpSac")

                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (crTmpSac)"
                            loc_lSucesso = .F.
                        ELSE
                            IF USED("cTempo6")
                                USE IN cTempo6
                            ENDIF
                            SELECT Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, Codclis, Class, Atends, Csubclas, ;
                                   SUM(1) AS Total, "6" AS Tipo ;
                              FROM crTmpSac ;
                             GROUP BY Numos, Codclis, Class, Atends, Csubclas, Tipo ;
                             ORDER BY Class, Csubclas ;
                              INTO CURSOR cTempo6

                            IF USED("Tempo")
                                USE IN Tempo
                            ENDIF
                            SELECT Class, Csubclas, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                   MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(Numos) AS Numos_SubClass, ;
                                   MAX(Total) AS Total, MAX(Tipo) AS Tipo, COUNT(Csubclas) AS TotcSubClas ;
                              FROM cTempo6 ;
                             GROUP BY Class, Csubclas ;
                             ORDER BY Class, Csubclas ;
                              INTO CURSOR Tempo

                            IF USED("crTotcSubClas")
                                USE IN crTotcSubClas
                            ENDIF
                            SELECT Class, SUM(TotcSubClas) AS TotalClass ;
                              FROM Tempo ;
                             GROUP BY Class ;
                              INTO CURSOR crTotcSubClas
                            INDEX ON Class TAG Class

                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF

                    *-- Monta o detalhe do relatorio (SCAN sobre Tempo) - fiel ao original
                    IF loc_lSucesso
                        loc_cVGira    = ""
                        loc_nVSoma    = 0
                        loc_lJaPassou = .F.

                        SELECT Tempo
                        GO TOP

                        IF !EOF()
                            loc_cSClasse = ""
                            DO WHILE !EOF("Tempo")
                                loc_cVTipo = Tempo.Tipo
                                DO CASE
                                    CASE loc_cVTipo = "1"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            " Cliente                Nome                 Total    %", ;
                                            " Cliente                Nome                 O.S.                   Descri" + CHR(231) + CHR(227) + "o                  Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "2"
                                        IF loc_cVGira <> Tempo.Codclis
                                            loc_cVGira = Tempo.Codclis
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ELSE
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                SPACE(42) + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                SPACE(42) + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ENDIF
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            " Cliente              Nome                     Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            " Cliente              Nome                     Classifica" + CHR(231) + CHR(227) + "o        O.S.      Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "3"
                                        IF loc_cVGira <> Tempo.Atends
                                            loc_cVGira = Tempo.Atends
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                "   " + Tempo.Atends + "   " + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                "   " + Tempo.Atends + "   " + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ELSE
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                SPACE(16) + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                SPACE(16) + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ENDIF
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "  Atendente          Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            "  Atendente          Classifica" + CHR(231) + CHR(227) + "o        O.S.      Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "4"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "     Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            "     Classifica" + CHR(231) + CHR(227) + "o        O.S.                      Descri" + CHR(231) + CHR(227) + "o                Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "5"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            "   " + Tempo.Atends + "   " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            "   " + Tempo.Atends + "      " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "  Atendente          Total    %", ;
                                            "  Atendente          O.S.                      Descri" + CHR(231) + CHR(227) + "o                Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "6"
                                        loc_cTotal = PADL(ALLTRIM(STR(Tempo.TotcSubClas, 8)), 8)
                                        IF loc_cSClasse <> Tempo.Class
                                            loc_cSClasse = Tempo.Class
                                            loc_cVCabeca = IIF(loc_lSintetico, ;
                                                "  Classifica" + CHR(231) + CHR(227) + "o" + CHR(9) + CHR(9) + "    Sub-Classifica" + CHR(231) + CHR(227) + "o " + CHR(9) + CHR(9) + CHR(9) + CHR(9) + "                  Total", ;
                                                "  Classifica" + CHR(231) + CHR(227) + "o         Sub-Classifica" + CHR(231) + CHR(227) + "o                                 Total")
                                            IF !loc_lJaPassou
                                                INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                                loc_lJaPassou = .T.
                                            ENDIF
                                            IF SEEK(Tempo.Class, "crTotcSubClas", "Class")
                                                loc_cTotal = PADL(ALLTRIM(STR(crTotcSubClas.TotalClass, 8)), 8)
                                            ENDIF

                                            loc_cVDetalhe = ALLTRIM(Tempo.Class) + SPACE(66 - LEN(ALLTRIM(Tempo.Class))) + loc_cTotal
                                            SELECT dbRelatorio
                                            APPEND BLANK
                                            REPLACE Tipo WITH "C"
                                            SELECT Tempo
                                            INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, "C")
                                            loc_cVCabeca = ""
                                            loc_cTotal = PADL(ALLTRIM(STR(Tempo.TotcSubClas, 8)), 8)
                                        ENDIF
                                        loc_cVDetalhe = "  " + IIF(EMPTY(loc_cVCabeca), SPACE(10), ALLTRIM(Tempo.Class)) + SPACE(12) + SUBSTR(Tempo.Csubclas, 1, 40) + SPACE(2) + loc_cTotal
                                        INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                        loc_cVCabeca = ""
                                        SELECT Tempo
                                        SKIP
                                        LOOP
                                ENDCASE

                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                loc_nVSoma = loc_nVSoma + Tempo.Total
                                SELECT Tempo
                                SKIP
                                IF loc_cVTipo <> Tempo.Tipo
                                    DO CASE
                                        CASE loc_cVTipo = "1"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(35), SPACE(84)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "2"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(15), SPACE(70)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "3"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(20), SPACE(30)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "4"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(4), SPACE(55)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "5"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(9), SPACE(60)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                    ENDCASE
                                    loc_cVCabeca = ""
                                    INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                    loc_nVSoma = 0
                                ENDIF
                            ENDDO

                            SELECT dbCabeca
                            GO TOP

                            SELECT dbRelatorio
                            IF loc_cVTipo = "6"
                                GO BOTTOM
                                IF USED("crTotalGeral")
                                    USE IN crTotalGeral
                                ENDIF
                                SELECT SPACE(1) AS Agrupar, SUM(TotcSubClas) AS TotalGeral FROM Tempo INTO CURSOR crTotalGeral GROUP BY 1
                                loc_cTotal = PADL(ALLTRIM(STR(crTotalGeral.TotalGeral, 8)), 8)
                                loc_cVDetalhe = "Total Geral" + SPACE(66 - LEN(ALLTRIM("Total Geral"))) + loc_cTotal
                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES ("", "", "C")
                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, "", "C")
                                SELECT dbRelatorio
                            ENDIF

                            GO TOP IN dbRelatorio
                        ENDIF

                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * EmitirRelatorio - Funil UNICO dos tres modos de saida do relatorio.
    *   Reproduz a ORDEM do btnReport.Click do frmrelatorio legado:
    *       llRet = ThisForm.Processamento()
    *       If llRet And (Used() And Not Eof()) -> Visualizacao / Impressao
    *   Os tres guards abaixo sao o "Used() And Not Eof()" do legado mais o que
    *   o REPORT FORM exige para nao falhar em silencio:
    *     1. o FRX existe em reports\ (senao o VFP estoura "File does not
    *        exist" sem dizer qual arquivo);
    *     2. o cursor do relatorio esta populado (senao o preview abre EM
    *        BRANCO, sem nenhuma mensagem);
    *     3. o alias CORRENTE eh o this_cCursorDados, posicionado no topo - o
    *        FRX SigAtCrt le Detalhe e Tipo SEM qualificar o alias (contrato de
    *        alias do FRX legado; dbCabecalho/dbCabeca sao qualificados).
    *   par_cModo: "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION EmitirRelatorio(par_cModo)
        LOCAL loc_lSucesso, loc_lProsseguir, loc_cFRX, loc_oErro

        loc_lSucesso    = .F.
        loc_lProsseguir = .T.
        loc_cFRX        = FULLPATH(gc_4c_CaminhoReports + "SigAtCrt.frx")

        *-- Mensagem de erro de execucao anterior nao pode vazar para esta
        THIS.this_cMensagemErro = ""

        TRY
            IF !FILE(loc_cFRX)
                THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + ;
                    CHR(227) + "o encontrado: " + loc_cFRX
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                *-- Processamento() do legado: monta dbCabecalho/dbCabeca/dbRelatorio
                IF !THIS.PrepararDados()
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                IF !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
                    *-- Aviso exibido aqui; this_cMensagemErro fica VAZIA de
                    *   proposito para o form nao repetir a mensagem
                    MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                        "Relat" + CHR(243) + "rio de Atendimentos")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                SELECT (THIS.this_cCursorDados)
                GO TOP
                THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe relatorio em preview na tela (SigAtCrt.visualizacao -
    * "Report Form SigAtCrt Preview")
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        RETURN THIS.EmitirRelatorio("PREVIEW")
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime relatorio com dialogo de selecao de impressora
    * (SigAtCrt.impressao - "Report Form SigAtCrt To Printer Prompt Noconsole")
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        RETURN THIS.EmitirRelatorio("PRINTER_PROMPT")
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirSilencioso - Imprime relatorio sem dialogo de impressora
    * (SigAtCrt.documento - "Report Form SigAtCrt To Printer NoConsole")
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirSilencioso()
        RETURN THIS.EmitirRelatorio("PRINTER")
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna mensagem do ultimo erro ocorrido
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Nao aplicavel para relatorio (sem CRUD)
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        RETURN ""
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio ao destruir o objeto
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("crSigCdEmp")
            USE IN crSigCdEmp
        ENDIF
        IF USED("dbCabecalho")
            USE IN dbCabecalho
        ENDIF
        IF USED("dbCabeca")
            USE IN dbCabeca
        ENDIF
        IF USED("dbRelatorio")
            USE IN dbRelatorio
        ENDIF
        IF USED("crTmpSac")
            USE IN crTmpSac
        ENDIF
        IF USED("Tempo")
            USE IN Tempo
        ENDIF
        IF USED("cTempo1")
            USE IN cTempo1
        ENDIF
        IF USED("cTempo2")
            USE IN cTempo2
        ENDIF
        IF USED("cTempo3")
            USE IN cTempo3
        ENDIF
        IF USED("cTempo4")
            USE IN cTempo4
        ENDIF
        IF USED("cTempo5")
            USE IN cTempo5
        ENDIF
        IF USED("cTempo6")
            USE IN cTempo6
        ENDIF
        IF USED("crTotcSubClas")
            USE IN crTotcSubClas
        ENDIF
        IF USED("crTotalGeral")
            USE IN crTotalGeral
        ENDIF
        DODEFAULT()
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
                    loc_cArquivo = SYS(5) + CURDIR() + "SigAtCrt_" + ;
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

