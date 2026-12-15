# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06b_testeAutomatico
- Tentativa: 1/10
- Mensagem: Testes automaticos: 0% < 100%. Falhas: Teste 'Instanciacao': CREATEOBJECT retornou valor nao-objeto

## CONTEXTO DO ERRO

### ERROS CAPTURADOS EM MODO TESTE (vfp_error_details.txt):
FormBase.Init FALHOU - InicializarForm retornou .F.
Form: Formsigremcd
Erro: Connection handle is invalid.


### LOG DA ETAPA (06b_testeAutomatico):
[2026-12-15 06:50:28] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-15 06:50:28] [INFO] Config FPW: (nao fornecido)
[2026-12-15 06:50:28] [INFO] Script PRG: C:\4c\projeto\app\utils\TesteAutomatico.prg
[2026-12-15 06:50:28] [INFO] Timeout: 300 segundos
[2026-12-15 06:50:28] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_loh3tn5k.prg
[2026-12-15 06:50:28] [INFO] Conteudo do wrapper:
[2026-12-15 06:50:28] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\projeto\app\utils\TesteAutomatico.prg
* Parameters: 'FormSIGREMCD', 'C:\4c\tasks\task872', 'REPORT'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\projeto\app\utils\TesteAutomatico" WITH 'FormSIGREMCD', 'C:\4c\tasks\task872', 'REPORT'
QUIT

[2026-12-15 06:50:28] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_loh3tn5k.prg
[2026-12-15 06:50:28] [INFO] VFP output esperado em: C:\4c\tasks\task872\vfp_output.txt
[2026-12-15 06:50:28] [INFO] Executando Visual FoxPro 9...
[2026-12-15 06:50:28] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_loh3tn5k.prg
[2026-12-15 06:50:28] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_loh3tn5k.prg
[2026-12-15 06:50:28] [INFO] Timeout configurado: 300 segundos
[2026-12-15 06:50:29] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-15 06:50:29] [INFO] VFP9 finalizado em 0.5418262 segundos
[2026-12-15 06:50:29] [INFO] Exit Code: 
[2026-12-15 06:50:29] [INFO] 
[2026-12-15 06:50:29] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-15 06:50:29] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_loh3tn5k.prg
[2026-12-15 06:50:29] [INFO] 
[2026-12-15 06:50:29] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-15 06:50:29] [INFO] * Auto-generated wrapper for parameters
[2026-12-15 06:50:29] [INFO] * Script: C:\4c\projeto\app\utils\TesteAutomatico.prg
[2026-12-15 06:50:29] [INFO] * Parameters: 'FormSIGREMCD', 'C:\4c\tasks\task872', 'REPORT'
[2026-12-15 06:50:29] [INFO] 
[2026-12-15 06:50:29] [INFO] * Anti-dialog protections for unattended execution
[2026-12-15 06:50:29] [INFO] SET SAFETY OFF
[2026-12-15 06:50:29] [INFO] SET RESOURCE OFF
[2026-12-15 06:50:29] [INFO] SET TALK OFF
[2026-12-15 06:50:29] [INFO] SET NOTIFY OFF
[2026-12-15 06:50:29] [INFO] SYS(2335, 0)
[2026-12-15 06:50:29] [INFO] 
[2026-12-15 06:50:29] [INFO] DO "C:\4c\projeto\app\utils\TesteAutomatico" WITH 'FormSIGREMCD', 'C:\4c\tasks\task872', 'REPORT'
[2026-12-15 06:50:29] [INFO] QUIT
[2026-12-15 06:50:29] [INFO] 
[2026-12-15 06:50:29] [INFO] === Fim do Wrapper.prg ===
[2026-12-15 06:50:29] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)


### RESULTADO DOS TESTES (teste_resultado.json):
{
  "formClass": "FormSIGREMCD",
  "timestamp": "20261215065028",
  "testes": [
    {
      "nome": "Instanciacao",
      "passou": false,
      "erro": "CREATEOBJECT retornou valor nao-objeto",
      "detalhes": ""
    }
  ],
  "resumo": {
    "total": 1,
    "passou": 0,
    "falhou": 1,
    "percentual": 0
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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGREMCD.prg):
*==============================================================================
* FORMSIGREMCD.PRG
* Relatorio de Movimentacao de Conta Diario
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: SIGREMCD.SCX (frmrelatorio)
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais do form (Width=800, Height=450 - exato do original)
*   * Init() / InicializarForm() / Destroy()
*   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
*   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Email/Encerrar)
*   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
* FASE 4/8 - Form - Grid e botoes de selecao na Page1 (equivalente da fase
*   CRUD "Grid + Botoes" - este form nao tem CRUD, a grade eh de SELECAO)
*   * ConfigurarPaginaLista() (lbl_4c_Label4 "Grupos :" + grd_4c_Dados +
*     cmd_4c_MarcarDisp/cmd_4c_DesmarcarDisp)
*   * CarregarGrupos() (carrega SigCdGcr via BO e vincula o grid)
*   * AlternarPagina() (funil unico de navegacao do pgf_4c_Paginas)
*   * MarcarDispClick() / DesmarcarDispClick() (Marcar/Desmarcar todos)
* FASE 5/8 - Form - Campos principais parte 1
*   * ConfigurarPaginaDados() (Label2/getDatai/lbl_vencimento_a/getDataf -
*     periodo; lbl_empresa/getCdEmpresa/getDsEmpresa - empresa;
*     lbl_estoque/getCdEstoque/getDsEstoque - conta; primeiros 10 dos 15
*     controles de filtro do SCX, por TabIndex. Os 5 restantes (Label3/
*     optSelecao, lbl_SNA/Op_SNT, chkUnificar) ficam para a Fase 6, junto com
*     os lookups fAcessoEmpresa/fAcessoContas e o gate When dos dois campos
*     de descricao
* FASE 6/8 - Form - Campos restantes e lookups
*   * ConfigurarPaginaDados() completo (Label3/optSelecao - Creditos/Debitos/
*     Ambos; lbl_SNA/Op_SNT - Sim/Nao/Ambos, Visible + legendas via
*     CarregarAcessoContabil/CarregarTitulosOpcaoSNT do BO; chkUnificar)
*   * ValidarDatai (ajusta getDataf quando Inicial > Final)
*   * ValidarCdEmpresa/ValidarDsEmpresa/AbrirBuscaEmpresa (substitui
*     fAcessoEmpresa - funcao legada nao portada, SigCdEmp.Cemps/Razas)
*   * ValidarCdEstoque/ValidarDsEstoque/AbrirBuscaEstoque (substitui
*     fAcessoContas - SigCdCli.IClis/RClis; NAO usa AcessoContas() direto,
*     que auto-popula com 1o match parcial - ver skill facessocontas_lookup_ux)
* FASE 7/8 - Form - Eventos principais
*   * BINDEVENT dos 4 Buttons do cmg_4c_Botoes (btnReport legado)
*   * BtnVisualizarClick / BtnImprimirClick / BtnExcelClick / BtnEncerrarClick
*   * ValidarPreAcao() (guard unico - as 4 checagens do btnReport.Click legado:
*     data inicial, data final, final < inicial e acesso a empresa)
*   * AcessoEmpresaValido() (modo CHECK de fAcessoEmpresa - nao portada)
*   * FormParaRelatorio() (funil unico de filtros da tela -> BO)
*   * ObterGruposSelecionados() (grade de selecao -> this_cGruposSelecionados)
*   * ExibirFalhaRelatorio() (guard !EMPTY contra modal de erro vazio)
* FASE 8/8 - Form - Eventos auxiliares e consolidacao final
*   * AtualizarEstadoOpcaoSNT() (fonte unica da regra de acesso CONTABIL:
*     Op_SNT/lbl_SNA Visible + Value = 3 quando oculto, como o legado assume)
*   * AplicarTitulosOpcaoSNT() (legendas Sim/Nao/Ambos vindas de SigCdPac)
*   * RepintarGradeGrupos() / MarcarTodosGrupos() (corpo unico do "Replace All
*     Marca / Go Top / Refresh" dos botoes Marcar/Desmarcar e do LimparCampos)
*   * AplicarGruposSelecionados() (inverso de ObterGruposSelecionados)
*   * LimparCampos() (defaults do Init legado + todos os grupos marcados)
*   * HabilitarCampos() (painel de filtros inteiro)
*   * CarregarLista() (recarrega acesso + legendas + grade de grupos)
*   * AjustarBotoesPorModo() (4 botoes do btnReport sempre habilitados)
*   * FormParaBO() / BOParaForm() (contrato CRUD <-> filtros do BO)
*   * BtnBuscarClick() / BtnSalvarClick() / BtnCancelarClick() (contrato CRUD)
*==============================================================================

DEFINE CLASS FormSIGREMCD AS FormBase

    *-- Dimensoes e aparencia (Width=800/Height=450 exatos do original)
    Height      = 450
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
    ClipControls = .F.
    Themes      = .F.
    ShowTips    = .T.

    *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
    this_oRelatorio    = .NULL.
    this_cMensagemErro = ""

    *--------------------------------------------------------------------------
    * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura base do formulario de relatorio
    *   1. Define Caption / Picture (fundo)
    *   2. Cria SIGREMCDBO
    *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso   = .F.
        loc_lContinuar = .T.
        TRY
            THIS.Caption = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                           "o de Conta Di" + CHR(225) + "rio"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("SIGREMCDBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar SIGREMCDBO" + CHR(13) + ;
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

                *-- Carregar ANTES de ConfigurarPaginaDados: Op_SNT.Visible e as
                *   legendas Sim/Nao/Ambos (SigCdPac) dependem destes valores
                THIS.this_oRelatorio.CarregarAcessoContabil()
                THIS.this_oRelatorio.CarregarTitulosOpcaoSNT()

                *-- Campos de filtro: periodo / empresa / conta / selecao / opcao
                THIS.ConfigurarPaginaDados()

                *-- Grade de selecao de Grupos + botoes Marcar/Desmarcar Todos
                THIS.ConfigurarPaginaLista()
                THIS.CarregarGrupos()

                *-- Ativa a pagina de filtros pelo funil unico de navegacao
                THIS.AlternarPagina(1)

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
                .Caption   = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                             "o de Conta Di" + CHR(225) + "rio"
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
                .Caption   = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                             "o de Conta Di" + CHR(225) + "rio"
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
    *   Original: btnReport.Top=4, Left=526, ButtonCount=4
    *   Botoes: Visualiza(6), Imprime(72), DocExcel(138), SAIR(204)
    *   Canonico: Left=529, Buttons Width=65/Height=70, Lefts=5/71/137/203
    *   Eventos Click vinculados em fase posterior (Botao3 = "Arquivos Email").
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

            *-- Visualiza (preview em tela)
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

            *-- Imprime (impressora com dialogo)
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

            *-- DocExcel (Arquivos Email - nome interno legado enganoso, ver skill #100)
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

            *-- SAIR (fechar form - Cancel=.T. dispara no ESC)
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

        *-- Eventos principais (Fase 7): cada botao do CommandGroup tem o seu
        *   handler PUBLIC. BINDEVENT em Buttons(N) do grupo, nunca no grupo -
        *   o Click do grupo nao diz qual botao foi acionado sem ler .Value.
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
    *   Form REPORT FLAT: controles de filtro sao adicionados em Page1
    *   em fase posterior. Posicionado logo abaixo do cabecalho.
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

        *-- A pagina ativa eh definida pelo funil THIS.AlternarPagina(1), que o
        *   InicializarForm chama depois de montar a grade (fonte unica).
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - TODOS os campos de filtro do relatorio (15
    * controles do SCX, por TabIndex): Periodo (Label2/getDatai/
    * lbl_vencimento_a/getDataf), Empresa (lbl_empresa/getCdEmpresa/
    * getDsEmpresa), Conta (lbl_estoque/getCdEstoque/getDsEstoque), Selecao
    * (Label3/optSelecao), Unificar DB/CR (chkUnificar) e Opcao (lbl_SNA/
    * Op_SNT) - mais os lookups de Empresa/Conta e o ajuste de periodo.
    *
    * Posicoes: Top original do SCX - 85 (PageFrame.Top=85, regra CLAUDE.md
    * "REPORT ConfigurarPaginaLista - subtrair PageFrame.Top"), igual ao
    * tratamento ja aplicado em ConfigurarPaginaLista.
    *   Label2            Top=100 -> 15,  Left=189
    *   getDatai          Top=96  -> 11,  Left=237, Width=80,  Height=25
    *   lbl_vencimento_a  Top=103 -> 18,  Left=323
    *   getDataf          Top=96  -> 11,  Left=336, Width=80,  Height=25
    *   lbl_empresa       Top=125 -> 40,  Left=184, Width=50
    *   getCdEmpresa      Top=123 -> 38,  Left=237, Width=31,  Height=25
    *   getDsEmpresa      Top=123 -> 38,  Left=270, Width=290, Height=25
    *   lbl_estoque       Top=154 -> 69,  Left=196, Width=38
    *   getCdEstoque      Top=150 -> 65,  Left=237, Width=80,  Height=25
    *   getDsEstoque      Top=150 -> 65,  Left=319, Width=360, Height=25
    *
    * Labels sao classe "say" do legado (AutoSize=.T. no dump) - AutoSize eh
    * NO-OP em Label criado por AddObject (regra CLAUDE.md #23), entao aqui
    * AutoSize=.F. + Width/Height explicitos do dump (quando declarados) +
    * Alignment=0 reproduz fielmente o resultado do Form Designer legado.
    * lbl_vencimento_a nao declara Width/Height no dump (so Caption de 1
    * caractere) - usar caixa minima que caiba o texto.
    *
    * Os valores default (.Value) replicam o PROCEDURE Init do SCX legado:
    * getDataI/getDataF = DATE() (ambas, repetindo o legado), getCdEmpresa/
    * getDsEmpresa/getCdEstoque/getDsEstoque = SPACE(N) com N exato do Space()
    * do legado (3/40/10/40 - nao o MaxLength do dump, que eh so limite de
    * digitacao).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *-- Label "Periodo :"
        loc_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.lbl_4c_Label2
            .Top       = 15
            .Left      = 189
            .AutoSize  = .F.
            .Width     = 45
            .Height    = 15
            .Alignment = 0
            .Caption   = "Per" + CHR(237) + "odo :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Data inicial (getDataI no legado - default DATE(), igual ao Init)
        loc_oPagina.AddObject("txt_4c_Datai", "TextBox")
        WITH loc_oPagina.txt_4c_Datai
            .Top       = 11
            .Left      = 237
            .Width     = 80
            .Height    = 25
            .Value     = DATE()
            .Format    = "K"
            .MaxLength = 10
            .FontName  = "Tahoma"
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *-- Label "a" (separador entre as duas datas - Caption de 1 char no SCX)
        loc_oPagina.AddObject("lbl_4c_Lbl_vencimento_a", "Label")
        WITH loc_oPagina.lbl_4c_Lbl_vencimento_a
            .Top       = 18
            .Left      = 323
            .AutoSize  = .F.
            .Width     = 15
            .Height    = 15
            .Alignment = 0
            .Caption   = CHR(224)
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Data final (getDataF no legado - default DATE(), igual ao Init)
        loc_oPagina.AddObject("txt_4c_Dataf", "TextBox")
        WITH loc_oPagina.txt_4c_Dataf
            .Top       = 11
            .Left      = 336
            .Width     = 80
            .Height    = 25
            .Value     = DATE()
            .Format    = "K"
            .MaxLength = 10
            .FontName  = "Tahoma"
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *-- Label "Empresa :"
        loc_oPagina.AddObject("lbl_4c_Lbl_empresa", "Label")
        WITH loc_oPagina.lbl_4c_Lbl_empresa
            .Top       = 40
            .Left      = 184
            .AutoSize  = .F.
            .Width     = 50
            .Height    = 15
            .Alignment = 0
            .Caption   = "Empresa :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Codigo da empresa (getCdEmpresa no legado - default SPACE(3))
        loc_oPagina.AddObject("txt_4c_CdEmpresa", "TextBox")
        WITH loc_oPagina.txt_4c_CdEmpresa
            .Top       = 38
            .Left      = 237
            .Width     = 31
            .Height    = 25
            .Value     = SPACE(3)
            .Alignment = 0
            .Format    = "K"
            .MaxLength = 3
            .FontName  = "Tahoma"
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *-- Descricao da empresa (getDsEmpresa no legado - default SPACE(40)).
        *   O dump NAO declara ReadOnly: o campo eh EDITAVEL (o usuario acha a
        *   empresa digitando a RAZAO SOCIAL). O gate de entrada ("PROCEDURE
        *   When / Return Empty(ThisForm.getCdEmpresa.Value)") e o lookup
        *   reverso ("PROCEDURE Valid / fAcessoEmpresa(Usuar, (D), ...)") sao
        *   implementados em ValidarDsEmpresa (BINDEVENT KeyPress, no fim deste
        *   metodo) - NAO trocar por ReadOnly = .T., que bloquearia de vez a
        *   busca por nome que o legado oferece (PILAR 1)
        loc_oPagina.AddObject("txt_4c_DsEmpresa", "TextBox")
        WITH loc_oPagina.txt_4c_DsEmpresa
            .Top       = 38
            .Left      = 270
            .Width     = 290
            .Height    = 25
            .Value     = SPACE(40)
            .Format    = "K"
            .MaxLength = 40
            .FontName  = "Tahoma"
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *-- Label "Conta :"
        loc_oPagina.AddObject("lbl_4c_Lbl_estoque", "Label")
        WITH loc_oPagina.lbl_4c_Lbl_estoque
            .Top       = 69
            .Left      = 196
            .AutoSize  = .F.
            .Width     = 38
            .Height    = 15
            .Alignment = 0
            .Caption   = "Conta :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Codigo da conta (getCdEstoque no legado - default SPACE(10))
        loc_oPagina.AddObject("txt_4c_CdEstoque", "TextBox")
        WITH loc_oPagina.txt_4c_CdEstoque
            .Top           = 65
            .Left          = 237
            .Width         = 80
            .Height        = 25
            .Value         = SPACE(10)
            .Alignment     = 0
            .Format        = "K"
            .MaxLength     = 10
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 0
            .FontName      = "Tahoma"
            .FontSize      = 9
            .ForeColor     = RGB(0, 0, 0)
            .Visible       = .T.
        ENDWITH

        *-- Descricao da conta (getDsEstoque no legado - default SPACE(40),
        *   MaxLength 50 conforme o dump). O dump NAO declara ReadOnly: o campo
        *   eh EDITAVEL (o usuario acha a conta digitando a DESCRICAO). O gate
        *   de entrada ("PROCEDURE When / Return
        *   Empty(ThisForm.getCdEstoque.Value)") e o lookup reverso
        *   ("PROCEDURE Valid / fAcessoContas(Usuar,,(D), ...)") sao
        *   implementados em ValidarDsEstoque (BINDEVENT KeyPress, no fim deste
        *   metodo) - NAO trocar por ReadOnly = .T.
        loc_oPagina.AddObject("txt_4c_DsEstoque", "TextBox")
        WITH loc_oPagina.txt_4c_DsEstoque
            .Top       = 65
            .Left      = 319
            .Width     = 360
            .Height    = 25
            .Value     = SPACE(40)
            .Format    = "K"
            .MaxLength = 50
            .FontName  = "Tahoma"
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *-- Label "Selecao :"
        loc_oPagina.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPagina.lbl_4c_Label3
            .Top       = 98
            .Left      = 188
            .AutoSize  = .F.
            .Width     = 46
            .Height    = 15
            .Alignment = 0
            .Caption   = "Sele" + CHR(231) + CHR(227) + "o :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- optSelecao (Creditos/Debitos/Ambos) - ControlSource NUMERICO,
        *   Value = indice 1-based (regra CLAUDE.md #188): Option1=Creditos,
        *   Option2=Debitos, Option3=Ambos(default, Value=1 no SCX legado)
        loc_oPagina.AddObject("obj_4c_OptSelecao", "OptionGroup")
        WITH loc_oPagina.obj_4c_OptSelecao
            .Top         = 94
            .Left        = 233
            .Width       = 249
            .Height      = 27
            .ButtonCount = 3
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 3
            .Visible     = .T.

            WITH .Buttons(1)
                .Caption   = "Cr" + CHR(233) + "ditos"
                .Top       = 5
                .Left      = 5
                .Width     = 63
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            WITH .Buttons(2)
                .Caption   = "D" + CHR(233) + "bitos"
                .Top       = 5
                .Left      = 79
                .Width     = 64
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            WITH .Buttons(3)
                .Caption   = "Ambos"
                .Top       = 5
                .Left      = 162
                .Width     = 58
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .WordWrap        = .T.
            ENDWITH
        ENDWITH

        *-- CheckBox "Unificar DB/CR" (chkUnificar no legado - default .T.)
        loc_oPagina.AddObject("chk_4c_Unificar", "CheckBox")
        WITH loc_oPagina.chk_4c_Unificar
            .Top       = 100
            .Left      = 467
            .AutoSize  = .T.
            .Alignment = 0
            .Caption   = "Unificar DB/CR"
            .Value     = 1
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Label "Opcao :" - Visible segue fChecaAcesso(form,'CONTABIL')
        *   (THIS.this_oRelatorio.this_lOpSntVisivel, ja carregado em
        *   InicializarForm via CarregarAcessoContabil ANTES deste metodo)
        loc_oPagina.AddObject("lbl_4c_Lbl_SNA", "Label")
        WITH loc_oPagina.lbl_4c_Lbl_SNA
            .Top       = 122
            .Left      = 194
            .AutoSize  = .F.
            .Width     = 40
            .Height    = 15
            .Alignment = 0
            .Caption   = "Op" + CHR(231) + CHR(227) + "o :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = THIS.this_oRelatorio.this_lOpSntVisivel
        ENDWITH

        *-- Op_SNT (Sim/Nao/Ambos - NFs em branco) - legendas vem de
        *   SigCdPac.TitOpcS/TitOpcN/TitOpcA (CarregarTitulosOpcaoSNT), com
        *   fallback "Sim"/"Nao"/"Ambos" ja aplicado no BO. Visible idem label.
        loc_oPagina.AddObject("obj_4c_OpSnt", "OptionGroup")
        WITH loc_oPagina.obj_4c_OpSnt
            .Top         = 118
            .Left        = 233
            .Width       = 261
            .Height      = 27
            .ButtonCount = 3
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 3
            .Visible     = THIS.this_oRelatorio.this_lOpSntVisivel

            WITH .Buttons(1)
                .Caption   = THIS.this_oRelatorio.this_cTituloOpcaoSim
                .Top       = 5
                .Left      = 5
                .Width     = 34
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            WITH .Buttons(2)
                .Caption   = THIS.this_oRelatorio.this_cTituloOpcaoNao
                .Top       = 5
                .Left      = 80
                .Width     = 37
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            WITH .Buttons(3)
                .Caption   = THIS.this_oRelatorio.this_cTituloOpcaoAmbos
                .Top       = 5
                .Left      = 162
                .Width     = 50
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .WordWrap        = .T.
            ENDWITH
        ENDWITH

        *-- Lookups (BINDEVENT em KeyPress, nunca em "Valid" - regra CLAUDE.md
        *   #3/#47). getDatai.Valid (ajusta getDataf) tambem via KeyPress.
        BINDEVENT(loc_oPagina.txt_4c_Datai,     "KeyPress", THIS, "ValidarDatai")
        BINDEVENT(loc_oPagina.txt_4c_CdEmpresa, "KeyPress", THIS, "ValidarCdEmpresa")
        BINDEVENT(loc_oPagina.txt_4c_DsEmpresa, "KeyPress", THIS, "ValidarDsEmpresa")
        BINDEVENT(loc_oPagina.txt_4c_CdEstoque, "KeyPress", THIS, "ValidarCdEstoque")
        BINDEVENT(loc_oPagina.txt_4c_DsEstoque, "KeyPress", THIS, "ValidarDsEstoque")
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDatai - KeyPress em txt_4c_Datai (equivalente ao Valid legado:
    *   ThisForm.getDataf.Value = Iif(This.Value>getDataf.Value, This.Value, getDataf.Value)
    * Sem lookup - so normaliza a Data Final quando a Inicial for maior.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDatai(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPagina
        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF loc_oPagina.txt_4c_Datai.Value > loc_oPagina.txt_4c_Dataf.Value
            loc_oPagina.txt_4c_Dataf.Value = loc_oPagina.txt_4c_Datai.Value
            loc_oPagina.txt_4c_Dataf.Refresh
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdEmpresa - KeyPress em txt_4c_CdEmpresa (equivalente ao Valid
    *   legado: fAcessoEmpresa(Usuar, 'C', This.Value, GetCdEmpresa, GetDsEmpresa))
    *   Enter/Tab -> SQL exato em SigCdEmp.Cemps; hit preenche DsEmpresa,
    *   miss abre picker. F4 -> abre picker direto. Campo opcional: vazio
    *   so limpa a descricao (regra CLAUDE.md #50 - nunca travar o campo).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdEmpresa(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        IF par_nKeyCode = 115
            THIS.AbrirBuscaEmpresa()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_cVal = ALLTRIM(loc_oPagina.txt_4c_CdEmpresa.Value)
        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_DsEmpresa.Value = SPACE(40)
            loc_oPagina.txt_4c_DsEmpresa.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EmpresaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
                SELECT cursor_4c_EmpresaVal
                loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
                loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
            ELSE
                THIS.AbrirBuscaEmpresa()
            ENDIF
            IF USED("cursor_4c_EmpresaVal")
                USE IN cursor_4c_EmpresaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPagina.txt_4c_CdEmpresa.Refresh
        loc_oPagina.txt_4c_DsEmpresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaEmpresa - Picker por Cemps/Razas em SigCdEmp (substitui o modo
    *   LOOKUP de fAcessoEmpresa - funcao nao portada, ver skill #110/#217).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaEmpresa()
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = ALLTRIM(loc_oPagina.txt_4c_CdEmpresa.Value)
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

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaEmpresa")
                    USE IN cursor_4c_BuscaEmpresa
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps", "cursor_4c_BuscaEmpresa")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0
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
                        loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Cemps)
                        loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Razas)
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
        loc_oPagina.txt_4c_CdEmpresa.Refresh
        loc_oPagina.txt_4c_DsEmpresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsEmpresa - KeyPress em txt_4c_DsEmpresa (equivalente ao Valid
    *   legado: fAcessoEmpresa(Usuar, 'D', This.Value, GetCdEmpresa, GetDsEmpresa))
    *   Gate do When legado ("Return Empty(getCdEmpresa.Value)"): so processa
    *   quando o Codigo ainda estiver vazio - senao o campo eh so EXIBICAO.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsEmpresa(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        IF !EMPTY(ALLTRIM(loc_oPagina.txt_4c_CdEmpresa.Value))
            RETURN
        ENDIF

        IF par_nKeyCode = 115
            THIS.AbrirBuscaEmpresa()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_cVal = ALLTRIM(loc_oPagina.txt_4c_DsEmpresa.Value)
        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_CdEmpresa.Value = SPACE(3)
            loc_oPagina.txt_4c_CdEmpresa.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE RTRIM(Razas) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EmpresaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
                SELECT cursor_4c_EmpresaVal
                loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
                loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
            ELSE
                THIS.AbrirBuscaEmpresa()
            ENDIF
            IF USED("cursor_4c_EmpresaVal")
                USE IN cursor_4c_EmpresaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPagina.txt_4c_CdEmpresa.Refresh
        loc_oPagina.txt_4c_DsEmpresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdEstoque - KeyPress em txt_4c_CdEstoque (equivalente ao Valid
    *   legado: fAcessoContas(Usuar,,'C',This.Value,GetCdEstoque,GetDsEstoque))
    *   "Conta" no legado eh a tabela SigCdCli (IClis/RClis - ver "processamento":
    *   CursorQuery('SigCdCli','crSigCdCli','IClis',lcCon,'RClis')). NAO usar
    *   fAcessoContas()/AcessoContas() direto (regra CLAUDE.md feedback
    *   facessocontas_lookup_ux - auto-popula com o 1o match parcial); SQL
    *   proprio com match exato + picker com LIKE prefix, como fAcessoEmpresa.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdEstoque(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        IF par_nKeyCode = 115
            THIS.AbrirBuscaEstoque()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_cVal = ALLTRIM(loc_oPagina.txt_4c_CdEstoque.Value)
        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_DsEstoque.Value = SPACE(40)
            loc_oPagina.txt_4c_DsEstoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE IClis = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
                SELECT cursor_4c_EstoqueVal
                loc_oPagina.txt_4c_CdEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
                loc_oPagina.txt_4c_DsEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
            ELSE
                THIS.AbrirBuscaEstoque()
            ENDIF
            IF USED("cursor_4c_EstoqueVal")
                USE IN cursor_4c_EstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPagina.txt_4c_CdEstoque.Refresh
        loc_oPagina.txt_4c_DsEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaEstoque - Picker por IClis/RClis em SigCdCli (F4 direto).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaEstoque()
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = ALLTRIM(loc_oPagina.txt_4c_CdEstoque.Value)
        IF EMPTY(loc_cValor)
            loc_cValor = ALLTRIM(loc_oPagina.txt_4c_DsEstoque.Value)
        ENDIF
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Conta"

        IF USED("cursor_4c_BuscaEstoque")
            USE IN cursor_4c_BuscaEstoque
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis"
            ELSE
                loc_cSQL = "SELECT IClis, RClis FROM SigCdCli " + ;
                           "WHERE IClis LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(RClis) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY IClis"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEstoque")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaEstoque")
                    USE IN cursor_4c_BuscaEstoque
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis", "cursor_4c_BuscaEstoque")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstoque"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("IClis", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("RClis", "", "Nome")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstoque")
                        SELECT cursor_4c_BuscaEstoque
                        loc_oPagina.txt_4c_CdEstoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.IClis)
                        loc_oPagina.txt_4c_DsEstoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.RClis)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaEstoque")
            USE IN cursor_4c_BuscaEstoque
        ENDIF
        loc_oPagina.txt_4c_CdEstoque.Refresh
        loc_oPagina.txt_4c_DsEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsEstoque - KeyPress em txt_4c_DsEstoque (equivalente ao Valid
    *   legado: fAcessoContas(Usuar,,'D',This.Value,GetCdEstoque,GetDsEstoque))
    *   Gate do When legado: so processa quando o Codigo ainda estiver vazio.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsEstoque(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        IF !EMPTY(ALLTRIM(loc_oPagina.txt_4c_CdEstoque.Value))
            RETURN
        ENDIF

        IF par_nKeyCode = 115
            THIS.AbrirBuscaEstoque()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_cVal = ALLTRIM(loc_oPagina.txt_4c_DsEstoque.Value)
        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_CdEstoque.Value = SPACE(10)
            loc_oPagina.txt_4c_CdEstoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE RTRIM(RClis) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
                SELECT cursor_4c_EstoqueVal
                loc_oPagina.txt_4c_CdEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
                loc_oPagina.txt_4c_DsEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
            ELSE
                THIS.AbrirBuscaEstoque()
            ENDIF
            IF USED("cursor_4c_EstoqueVal")
                USE IN cursor_4c_EstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPagina.txt_4c_CdEstoque.Refresh
        loc_oPagina.txt_4c_DsEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - Grade de selecao de Grupos (grd_4c_Dados) e os
    * botoes Marcar/Desmarcar Todos (cmd_4c_MarcarDisp/cmd_4c_DesmarcarDisp).
    * Equivalente, neste form de RELATORIO, a fase CRUD "Grid + Botoes" - nao
    * ha CRUD aqui, a grade serve para o usuario ESCOLHER quais grupos entram
    * no relatorio (coluna Marca, Column1, com CheckBox).
    *
    * Posicoes: Top original do SCX - 85 (PageFrame.Top=85, regra CLAUDE.md
    * "REPORT ConfigurarPaginaLista - subtrair PageFrame.Top").
    *   Label4         Top=231 -> 146, Left=191
    *   grdGrupos      Top=234 -> 149, Left=237, Width=278, Height=184
    *   MarcarDisp     Top=282 -> 197, Left=523, Width=40,  Height=40
    *   DesmarcarDisp  Top=322 -> 237, Left=523, Width=40,  Height=40
    *
    * A Column2/Column3 (Codigos/Descrs) sao somente leitura - no legado o
    * Text1 das duas tem "PROCEDURE When / Return .f." (nunca entra em
    * edicao); aqui o mesmo efeito vem de Column.ReadOnly = .T. A Column1
    * (Marca) fica editavel via CheckBox (CurrentControl), sem overrides no
    * legado - o toggle nativo do VFP9 ja funciona com ControlSource numerico
    * + Sparse=.F. + ReadOnly=.F.
    *
    * O ControlSource/RecordSource sao vinculados depois, em CarregarGrupos,
    * porque o cursor ainda nao existe aqui (regra CLAUDE.md #41).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *-- Label "Grupos :" - o SCX declara AutoSize = .T. COM Width/Height
        *   (43 x 15, ja calculados pelo Form Designer). AutoSize eh NO-OP em
        *   Label criado por AddObject (regra CLAUDE.md #23): sem Width/Height
        *   explicitos a caixa ficaria nos 100 do default e invadiria a area da
        *   grade (191 + 100 = 291 > grd.Left = 237). Por isso AutoSize = .F. +
        *   os valores do dump - eh reproducao fiel, nao desvio do PILAR 1.
        loc_oPagina.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPagina.lbl_4c_Label4
            .Top       = 146
            .Left      = 191
            .AutoSize  = .F.
            .Width     = 43
            .Height    = 15
            .Alignment = 0
            .Caption   = "Grupos :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Grade de selecao (ColumnCount=3: Marca/Codigos/Descrs)
        loc_oPagina.AddObject("grd_4c_Dados", "Grid")
        WITH loc_oPagina.grd_4c_Dados
            .Top                = 149
            .Left               = 237
            .Width              = 278
            .Height             = 184
            .ColumnCount        = 3
            .FontName           = "Tahoma"
            .FontSize           = 8
            .ForeColor          = RGB(90, 90, 90)
            .BackColor          = RGB(255, 255, 255)
            .GridLineColor      = RGB(238, 238, 238)
            .HighlightBackColor = RGB(255, 255, 255)
            .HighlightForeColor = RGB(15, 41, 104)
            .HighlightStyle     = 2
            .AllowHeaderSizing  = .F.
            .AllowRowSizing     = .F.
            .HeaderHeight       = 0
            .RowHeight          = 18
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .ScrollBars         = 2
            .Themes             = .F.

            *-- Column1: CheckBox de selecao (Marca)
            WITH .Column1
                .Width  = 15
                .Sparse = .F.
                .Header1.Caption = ""
                .Header1.ForeColor = RGB(90, 90, 90)
                .AddObject("Check1", "CheckBox")
                WITH .Check1
                    *-- AutoSize eh NO-OP em CheckBox criado por AddObject;
                    *   o dump declara .T. JUNTO com 19x16, entao fixar a
                    *   geometria do dump reproduz o resultado do Designer.
                    .Top       = 9
                    .Left      = 2
                    .Height    = 16
                    .Width     = 19
                    .AutoSize  = .F.
                    .Alignment = 0
                    .FontName  = "Tahoma"
                    .Caption   = ""
                    .ReadOnly  = .F.
                    .Visible   = .T.
                ENDWITH
                .CurrentControl = "Check1"
                .ReadOnly       = .F.
                .Visible        = .T.
            ENDWITH

            *-- Column2: Codigos (somente leitura - legado nega edicao no When)
            *   Text1: Margin/BorderStyle/ForeColor transcritos do dump.
            WITH .Column2
                .Width = 80
                .ReadOnly = .T.
                .Header1.Caption   = ""
                .Header1.ForeColor = RGB(90, 90, 90)
                WITH .Text1
                    .Margin      = 0
                    .BorderStyle = 1
                    .ForeColor   = RGB(0, 0, 0)
                    .Visible     = .T.
                ENDWITH
                .Visible = .T.
            ENDWITH

            *-- Column3: Descrs (somente leitura - legado nega edicao no When)
            WITH .Column3
                .Width = 160
                .ReadOnly = .T.
                .Header1.Caption   = ""
                .Header1.ForeColor = RGB(90, 90, 90)
                .Text1.Margin      = 0
                .Visible = .T.
            ENDWITH

            .Visible = .T.
        ENDWITH

        *-- Botao Marcar Todos (icone fiel ao legado: geral_sel_pasta_26.jpg)
        loc_oPagina.AddObject("cmd_4c_MarcarDisp", "CommandButton")
        WITH loc_oPagina.cmd_4c_MarcarDisp
            .Top          = 197
            .Left         = 523
            .Width        = 40
            .Height       = 40
            .Caption      = ""
            .WordWrap     = .T.
            .Picture      = gc_4c_CaminhoIcones + "geral_sel_pasta_26.jpg"
            .ToolTipText  = "Selecionar Todos os Grupos"
            .FontName     = "Verdana"
            .FontSize     = 8
            .ForeColor    = RGB(36, 84, 155)
            .BackColor    = RGB(255, 255, 255)
            .Themes       = .F.
            .SpecialEffect = 0
            .MousePointer = 15
            .Visible      = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_MarcarDisp, "Click", THIS, "MarcarDispClick")

        *-- Botao Desmarcar Todos (icone fiel ao legado: geral_pasta_26.jpg)
        loc_oPagina.AddObject("cmd_4c_DesmarcarDisp", "CommandButton")
        WITH loc_oPagina.cmd_4c_DesmarcarDisp
            .Top          = 237
            .Left         = 523
            .Width        = 40
            .Height       = 40
            .Caption      = ""
            .WordWrap     = .T.
            .Picture      = gc_4c_CaminhoIcones + "geral_pasta_26.jpg"
            .ToolTipText  = "Desmarcar Todos os Grupos"
            .FontName     = "Verdana"
            .FontSize     = 8
            .ForeColor    = RGB(36, 84, 155)
            .BackColor    = RGB(255, 255, 255)
            .Themes       = .F.
            .SpecialEffect = 0
            .MousePointer = 15
            .Visible      = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_DesmarcarDisp, "Click", THIS, "DesmarcarDispClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarGrupos - Popula o cursor de grupos (SigCdGcr.TpCads=2) via BO e
    * vincula o grid grd_4c_Dados.
    *
    * SQLEXEC produz cursor SOMENTE LEITURA (regra CLAUDE.md #184); como a
    * Column1 precisa de REPLACE (toggle do CheckBox) e os botoes Marcar/
    * Desmarcar Todos fazem REPLACE ALL, o cursor do BO (cursor_4c_SigRemcd
    * Grupos) eh convertido aqui para cursor_4c_Grupos READWRITE antes do
    * bind - sem alterar o BO, que permanece somente-leitura por padrao.
    *
    * Em modo de validacao de UI (gb_4c_ValidandoUI), evita o SQLEXEC e cria
    * um cursor vazio com a mesma estrutura (regra "Connection handle is
    * invalid" - Problema 4 do FORMCOR_LICOES).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarGrupos()
        LOCAL loc_oGrid, loc_lSucesso
        loc_lSucesso = .F.

        IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
            IF !USED("cursor_4c_Grupos")
                SET NULL ON
                CREATE CURSOR cursor_4c_Grupos (marca N(1), codigos C(10), descrs C(40))
                SET NULL OFF
            ENDIF
            loc_lSucesso = .T.
        ELSE
            IF VARTYPE(THIS.this_oRelatorio) = "O" AND THIS.this_oRelatorio.CarregarGruposEstoque()
                IF USED("cursor_4c_Grupos")
                    USE IN cursor_4c_Grupos
                ENDIF
                SELECT * FROM cursor_4c_SigRemcdGrupos INTO CURSOR cursor_4c_Grupos READWRITE
                IF USED("cursor_4c_SigRemcdGrupos")
                    USE IN cursor_4c_SigRemcdGrupos
                ENDIF
                loc_lSucesso = .T.
            ELSE
                IF VARTYPE(THIS.this_oRelatorio) = "O"
                    IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Grupos")
                    ENDIF
                ENDIF
            ENDIF
        ENDIF

        IF loc_lSucesso AND USED("cursor_4c_Grupos")
            loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Dados

            loc_oGrid.RecordSource = ""
            loc_oGrid.ColumnCount = 3
            loc_oGrid.RecordSource = "cursor_4c_Grupos"
            loc_oGrid.Column1.ControlSource = "cursor_4c_Grupos.marca"
            loc_oGrid.Column2.ControlSource = "cursor_4c_Grupos.codigos"
            loc_oGrid.Column3.ControlSource = "cursor_4c_Grupos.descrs"

            *-- RecordSource reseta Width/CurrentControl/Sparse/ReadOnly - repor
            loc_oGrid.Column1.Width          = 15
            loc_oGrid.Column1.Sparse         = .F.
            loc_oGrid.Column1.ReadOnly        = .F.

            *-- Fechar o alias ligado a grade DESTROI o que foi posto na Column
            *   por AddObject; sem este guard o CurrentControl abaixo estouraria
            *   "Unknown member CHECK1" numa recarga.
            IF !PEMSTATUS(loc_oGrid.Column1, "Check1", 5)
                loc_oGrid.Column1.AddObject("Check1", "CheckBox")
                WITH loc_oGrid.Column1.Check1
                    .Top       = 9
                    .Left      = 2
                    .Height    = 16
                    .Width     = 19
                    .AutoSize  = .F.
                    .Alignment = 0
                    .FontName  = "Tahoma"
                    .Caption   = ""
                    .ReadOnly  = .F.
                    .Visible   = .T.
                ENDWITH
            ENDIF
            loc_oGrid.Column1.CurrentControl = "Check1"
            loc_oGrid.Column2.Width          = 80
            loc_oGrid.Column2.ReadOnly        = .T.
            loc_oGrid.Column3.Width          = 160
            loc_oGrid.Column3.ReadOnly        = .T.

            SELECT cursor_4c_Grupos
            GO TOP
            loc_oGrid.Refresh()
        ENDIF
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Funil UNICO de navegacao do pgf_4c_Paginas.
    *
    * Este form de RELATORIO tem uma unica Page ("Filtros"), entao o funil
    * existe para NORMALIZAR o destino: todo chamador (handlers de botao,
    * retorno de lookup, caminho de erro de validacao) passa por aqui e o
    * metodo garante que a pagina ativa fique sempre dentro do range real do
    * PageFrame - evitando que um ActivePage fora de faixa estoure em runtime
    * quando as Fases 5-8 acrescentarem os campos de filtro e seus handlers.
    *
    * Nao eh um adaptador vazio: valida o parametro (inclusive AUSENTE, via
    * PCOUNT), limita ao PageCount corrente e repinta - Refresh em pagina
    * recem-ativada eh obrigatorio porque Refresh em pagina OCULTA nao pinta
    * (regra CLAUDE.md #21/#46).
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_nDestino, loc_oPgf

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPgf = THIS.pgf_4c_Paginas

        *-- Parametro ausente ou nao-numerico cai na pagina de filtros (1)
        IF PCOUNT() = 0 OR VARTYPE(par_nPagina) != "N"
            loc_nDestino = 1
        ELSE
            loc_nDestino = INT(par_nPagina)
        ENDIF

        *-- Limitar ao range real do PageFrame
        IF loc_nDestino < 1
            loc_nDestino = 1
        ENDIF
        IF loc_nDestino > loc_oPgf.PageCount
            loc_nDestino = loc_oPgf.PageCount
        ENDIF

        *-- Trocar a pagina ANTES de repintar (pagina oculta nao pinta)
        loc_oPgf.ActivePage = loc_nDestino
        loc_oPgf.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * MarcarDispClick - Marca (seleciona) todos os grupos da grade.
    * Equivalente ao legado: Select crGrdGccr / Replace All Marca With 1 /
    * Go Top / ThisForm.Refresh. Metodo PUBLIC - BINDEVENT exige (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE MarcarDispClick()
        *-- Corpo unico em MarcarTodosGrupos (Fase 8): o mesmo "Replace All
        *   Marca With <n> / Go Top / Refresh" serve aos dois botoes e ao
        *   LimparCampos - duas copias divergiriam em silencio.
        THIS.MarcarTodosGrupos(.T.)
    ENDPROC

    *--------------------------------------------------------------------------
    * DesmarcarDispClick - Desmarca todos os grupos da grade.
    * Equivalente ao legado: Select crGrdGccr / Replace All Marca With 0 /
    * Go Top / ThisForm.Refresh. Metodo PUBLIC - BINDEVENT exige (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE DesmarcarDispClick()
        *-- Corpo unico em MarcarTodosGrupos (Fase 8) - ver MarcarDispClick.
        THIS.MarcarTodosGrupos(.F.)
    ENDPROC

    *==========================================================================
    *  FASE 7/8 - EVENTOS PRINCIPAIS DOS BOTOES DO RELATORIO
    *
    *  Os "eventos principais" deste form sao os 4 botoes do cmg_4c_Botoes
    *  (Visualizar / Imprimir / Arquivos Email / Encerrar), que no legado sao
    *  o CommandGroup "btnReport" herdado do frmrelatorio - com o override
    *  SIGREMCD.btnReport.Click que valida os filtros ANTES de delegar para
    *  frmrelatorio::btnReport.Click.
    *
    *  Nao existe aqui a trinca de handlers de barra CRUD (Incluir / Alterar /
    *  Excluir): o SCX legado nao tem barra CRUD nenhuma - nao herda de
    *  frmcadastro, nao tem Grupo_Op, nao tem pcEscolha e nao tem nenhum botao
    *  desses tres verbos. Cria-los aqui exigiria INVENTAR botoes que o legado
    *  nao tem (viola o PILAR 1) ou deixar metodos vazios (proibido pela regra
    *  de completude). Os unicos botoes que o SCX declara - MarcarDisp /
    *  DesmarcarDisp - ja tem handler desde a Fase 4.
    *==========================================================================

    *--------------------------------------------------------------------------
    * ObterGruposSelecionados - Monta a lista (separada por virgula) dos codigos
    * de grupo marcados na grade, no formato que o BO espera em
    * this_cGruposSelecionados.
    *
    * Equivalente ao "Select crGrdGccr / Scan / If (crGrdGccr.Marca = 1)" do
    * PROCEDURE processamento legado: a selecao da grade eh o filtro de Grupos.
    *
    * Repoe a area de trabalho e o registro corrente ao terminar - varrer o
    * cursor da grade sem repor o RECNO deixaria a grade posicionada no fim
    * depois de cada clique.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterGruposSelecionados()
        LOCAL loc_cLista, loc_nAreaAnt, loc_nRecAnt, loc_cCodigo

        loc_cLista = ""
        IF !USED("cursor_4c_Grupos")
            RETURN loc_cLista
        ENDIF

        loc_nAreaAnt = SELECT()
        SELECT cursor_4c_Grupos
        loc_nRecAnt = RECNO("cursor_4c_Grupos")

        SCAN
            IF cursor_4c_Grupos.marca = 1
                loc_cCodigo = ALLTRIM(cursor_4c_Grupos.codigos)
                IF !EMPTY(loc_cCodigo)
                    loc_cLista = loc_cLista + IIF(EMPTY(loc_cLista), "", ",") + loc_cCodigo
                ENDIF
            ENDIF
        ENDSCAN

        *-- Repor o registro corrente da grade (apos o SCAN o ponteiro fica em
        *   RECCOUNT+1 / EOF)
        IF BETWEEN(loc_nRecAnt, 1, RECCOUNT("cursor_4c_Grupos"))
            GO loc_nRecAnt IN cursor_4c_Grupos
        ELSE
            GO TOP IN cursor_4c_Grupos
        ENDIF
        SELECT (loc_nAreaAnt)

        RETURN loc_cLista
    ENDFUNC

    *--------------------------------------------------------------------------
    * AcessoEmpresaValido - Reproduz o modo CHECK de fAcessoEmpresa(Usuar,'C',
    * <codigo>) do legado (funcao global nao portada - ver skill #110).
    *
    * Semantica do legado (Framework\sigacess.PRG:732):
    *   llRet = Empty(pChv)
    *   If llRet  -> (sem objetos de retorno) llRet = llRst
    *   Else      -> llRet = achou o codigo entre as empresas acessiveis
    * onde llRst = (usuario sem registros em SigCdAcE) Or (usuario = 4CONTROL).
    *
    * Ou seja: codigo VAZIO eh aceito APENAS para usuario irrestrito - por isso
    * nao basta chamar VerificarAcessoEmpresa(), que devolve .F. para codigo
    * vazio e barraria o caso DEFAULT deste relatorio (empresa em branco =
    * "todas as empresas", conforme o PrepararDados do BO).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION AcessoEmpresaValido(par_cCodEmpresa)
        LOCAL loc_cCod, loc_cUsuario, loc_lAcesso, loc_nResult, loc_oErro

        loc_cCod     = ALLTRIM(IIF(VARTYPE(par_cCodEmpresa) = "C", par_cCodEmpresa, ""))
        loc_cUsuario = ALLTRIM(IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, ""))

        *-- Codigo informado: delega para o helper canonico do projeto
        IF !EMPTY(loc_cCod)
            RETURN VerificarAcessoEmpresa(loc_cUsuario, loc_cCod)
        ENDIF

        *-- Codigo vazio: so passa se o usuario for irrestrito
        IF UPPER(loc_cUsuario) == "4CONTROL"
            RETURN .T.
        ENDIF

        loc_lAcesso = .F.
        TRY
            IF USED("cursor_4c_AcessoEmpTot")
                USE IN cursor_4c_AcessoEmpTot
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT COUNT(*) AS nReg FROM SigCdAcE WHERE Usuarios = " + EscaparSQL(loc_cUsuario), ;
                "cursor_4c_AcessoEmpTot")
            IF loc_nResult >= 1 AND USED("cursor_4c_AcessoEmpTot")
                SELECT cursor_4c_AcessoEmpTot
                GO TOP
                *-- Sem nenhum vinculo em SigCdAcE = acesso irrestrito
                IF VARTYPE(cursor_4c_AcessoEmpTot.nReg) = "L"
                    loc_lAcesso = !cursor_4c_AcessoEmpTot.nReg
                ELSE
                    loc_lAcesso = (NVL(cursor_4c_AcessoEmpTot.nReg, 0) = 0)
                ENDIF
            ENDIF
            IF USED("cursor_4c_AcessoEmpTot")
                USE IN cursor_4c_AcessoEmpTot
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Acesso de Empresa")
            loc_lAcesso = .F.
        ENDTRY

        RETURN loc_lAcesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * ValidarPreAcao - Guard UNICO dos botoes de acao do relatorio.
    *
    * Transcricao literal do topo do btnReport.Click legado (as 4 checagens, na
    * mesma ordem, com as mesmas mensagens e o mesmo SetFocus):
    *   1. Data Inicial vazia
    *   2. Data Final vazia
    *   3. Data Final < Data Inicial
    *   4. fAcessoEmpresa(Usuar, 'C', GetCdEmpresa.Value)
    *
    * Como o legado guarda essas regras no Click do GRUPO de botoes, elas valem
    * para TODAS as opcoes de acao - por isso moram num metodo unico chamado
    * por BtnVisualizarClick / BtnImprimirClick / BtnExcelClick (regra "Guard
    * do Click do CommandGroup vale para todas as opcoes").
    *
    * DIVERGENCIA DELIBERADA do legado, documentada: o SCX escreve
    * "If (This.Value <> 3)" com o comentario "&& Se Nao Clicou em Saida", mas
    * no btnReport ATUAL a Saida eh o botao 4 (Visualiza=1, Imprime=2,
    * DocExcel=3, SAIR=4 - o proprio framework testa "This.Value = 4" para
    * encerrar). O "3" eh residuo de uma versao do framework com 3 botoes, de
    * antes do DocExcel: mantido literalmente, o guard rodaria no Encerrar (e
    * impediria FECHAR a tela com uma data em branco) e seria pulado justo na
    * geracao do arquivo de email, que roda o MESMO processamento. Aqui o guard
    * roda nos botoes 1/2/3 e nao roda no 4, que eh a intencao escrita no
    * proprio comentario do legado.
    *
    * Nenhum RETURN dentro de TRY/CATCH (regra #1): este metodo nao abre TRY -
    * a unica parte que precisa dele eh AcessoEmpresaValido, que tem o seu.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ValidarPreAcao()
        LOCAL loc_oPagina, loc_dDataI, loc_dDataF

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN .F.
        ENDIF

        loc_dDataI = ConverterParaData(loc_oPagina.txt_4c_Datai.Value)
        loc_dDataF = ConverterParaData(loc_oPagina.txt_4c_Dataf.Value)

        *-- 1. Data Inicial Invalida!!!
        IF EMPTY(loc_dDataI)
            MsgAviso("Data Inicial Inv" + CHR(225) + "lida!!!", "")
            loc_oPagina.txt_4c_Datai.SetFocus()
            RETURN .F.
        ENDIF

        *-- 2. Data Final Invalida!!!
        IF EMPTY(loc_dDataF)
            MsgAviso("Data Final Inv" + CHR(225) + "lida!!!", "")
            loc_oPagina.txt_4c_Dataf.SetFocus()
            RETURN .F.
        ENDIF

        *-- 3. A Data Final Nao Pode Ser Menor Que a Inicial!!!
        IF loc_dDataF < loc_dDataI
            MsgAviso("A Data Final N" + CHR(227) + "o Pode Ser Menor Que a Inicial!!!", "")
            loc_oPagina.txt_4c_Dataf.SetFocus()
            RETURN .F.
        ENDIF

        *-- 4. Empresa Invalida!!! (acesso do usuario a empresa filtrada)
        IF !THIS.AcessoEmpresaValido(loc_oPagina.txt_4c_CdEmpresa.Value)
            MsgAviso("Empresa Inv" + CHR(225) + "lida!!!", "")
            loc_oPagina.txt_4c_CdEmpresa.SetFocus()
            RETURN .F.
        ENDIF

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Funil UNICO de transferencia dos filtros da tela para
    * o BO. Chamado por BtnVisualizarClick / BtnImprimirClick / BtnExcelClick.
    *
    * Espelha o inicio do PROCEDURE processamento legado:
    *   lcEmp   = Padr(getCdEmpresa.Value, 3)
    *   lcCon   = Padr(getCdEstoque.Value, 10)
    *   llSNA   = Iif(Op_SNT.Visible, Op_SNT.Value, 3)
    *   ldDtIni = getDataI.Value / ldDtFin = getDataF.Value
    *   lcDbCr  = Iif(optSelecao.Value=1,'C', Iif(optSelecao.Value=2,'D',''))
    *   llUni   = (ChkUnificar.Value = 1)
    * O PADR fica no BO (que ja faz PADR(ALLTRIM(...), 3/10)); aqui vai o valor
    * da tela. Op_SNT.Visible vai em this_lOpSntVisivel, que eh exatamente o
    * Iif do llSNA - o BO resolve o "3" quando o grupo esta oculto.
    *
    * CheckBox.Value eh NUMERICO: converter para logico ANTES de atribuir em
    * this_lUnificar (property logica) - sem isso a property vira numerica e
    * estoura no IIF() do BO.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        WITH THIS.this_oRelatorio
            .this_dDataI              = ConverterParaData(loc_oPagina.txt_4c_Datai.Value)
            .this_dDataF              = ConverterParaData(loc_oPagina.txt_4c_Dataf.Value)
            .this_cCdEmpresa          = ALLTRIM(loc_oPagina.txt_4c_CdEmpresa.Value)
            .this_cDsEmpresa          = ALLTRIM(loc_oPagina.txt_4c_DsEmpresa.Value)
            .this_cCdEstoque          = ALLTRIM(loc_oPagina.txt_4c_CdEstoque.Value)
            .this_cDsEstoque          = ALLTRIM(loc_oPagina.txt_4c_DsEstoque.Value)
            .this_nOptSelecao         = loc_oPagina.obj_4c_OptSelecao.Value
            .this_nOpSnt              = loc_oPagina.obj_4c_OpSnt.Value
            .this_lOpSntVisivel       = loc_oPagina.obj_4c_OpSnt.Visible
            .this_lUnificar           = (loc_oPagina.chk_4c_Unificar.Value = 1)
            .this_cGruposSelecionados = THIS.ObterGruposSelecionados()
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ExibirFalhaRelatorio - Exibe a mensagem de erro do BO, quando houver.
    *
    * O BO ja exibe o proprio MsgErro/MsgAviso nos caminhos que conhece (CATCH,
    * cursor vazio, nenhum grupo selecionado); este metodo so cobre o que ele
    * devolveu SEM exibir - por isso o guard !EMPTY, que evita o segundo modal
    * VAZIO (so com o X vermelho) do anti-padrao MsgErro("").
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ExibirFalhaRelatorio()
        LOCAL loc_cMsg
        IF VARTYPE(THIS.this_oRelatorio) != "O"
            RETURN
        ENDIF
        loc_cMsg = THIS.this_oRelatorio.ObterMensagemErro()
        IF VARTYPE(loc_cMsg) = "C" AND !EMPTY(ALLTRIM(loc_cMsg))
            MsgErro(loc_cMsg, "Relat" + CHR(243) + "rio")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Botao 1 (Visualiza): preview do relatorio na tela.
    * Equivalente ao "Case (This.Value = 1)" do btnReport.Click do framework,
    * que chama ThisForm.Processamento() e depois ThisForm.Visualizacao()
    * (= Do SigReMcd With ... 'PREVIEW' ...).
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        IF !THIS.ValidarPreAcao()
            RETURN
        ENDIF
        IF VARTYPE(THIS.this_oRelatorio) != "O"
            MsgErro("Objeto de relat" + CHR(243) + "rio n" + CHR(227) + "o dispon" + ;
                CHR(237) + "vel.", "Relat" + CHR(243) + "rio")
            RETURN
        ENDIF
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Visualizar()
            THIS.ExibirFalhaRelatorio()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Botao 2 (Imprime): envia o relatorio para a impressora.
    * Equivalente ao "Case (This.Value = 2)" do framework, que chama
    * ThisForm.Processamento() e depois ThisForm.Impressao()
    * (= Do SigReMcd With ... 'PRINT' ...).
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        IF !THIS.ValidarPreAcao()
            RETURN
        ENDIF
        IF VARTYPE(THIS.this_oRelatorio) != "O"
            MsgErro("Objeto de relat" + CHR(243) + "rio n" + CHR(227) + "o dispon" + ;
                CHR(237) + "vel.", "Relat" + CHR(243) + "rio")
            RETURN
        ENDIF
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Imprimir()
            THIS.ExibirFalhaRelatorio()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnExcelClick - Botao 3 (DocExcel / "Arquivos Email"): gera o arquivo do
    * relatorio em disco. Equivalente ao "Case (This.Value = 3)" do framework,
    * que roda o mesmo Processamento() e depois DocumentoExcel() - aqui
    * GerarExcel(), que chama o mesmo motor Cross-Table com saida em arquivo.
    *--------------------------------------------------------------------------
    PROCEDURE BtnExcelClick()
        IF !THIS.ValidarPreAcao()
            RETURN
        ENDIF
        IF VARTYPE(THIS.this_oRelatorio) != "O"
            MsgErro("Objeto de relat" + CHR(243) + "rio n" + CHR(227) + "o dispon" + ;
                CHR(237) + "vel.", "Relat" + CHR(243) + "rio")
            RETURN
        ENDIF
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.GerarExcel()
            THIS.ExibirFalhaRelatorio()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Botao 4 (SAIR, Cancel=.T. - responde ao ESC): fecha a
    * tela. Equivalente ao "If (This.Value = 4) ... ThisForm.Release" do
    * btnReport.Click do framework. SEM o guard de filtros - encerrar nunca
    * pode ficar bloqueado por data/empresa invalida.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    *  FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
    *
    *  Dois grupos de metodos:
    *
    *  (a) ESTADO DA TELA - o que o Init legado faz ALEM de desenhar: repor os
    *      defaults dos filtros (Space(03)/Space(40)/Space(10)/Space(40)/
    *      Date()/Date()), reaplicar a visibilidade da opcao Sim/Nao/Ambos
    *      (que segue fChecaAcesso(...,'CONTABIL')), reaplicar as legendas
    *      dessa opcao (SigCdPac) e recarregar a grade de grupos.
    *
    *  (b) CONTRATO CRUD DO PIPELINE - este form eh REPORT (frmrelatorio): nao
    *      tem Page2 de Dados, nem registro, nem Salvar/Cancelar. Os nomes do
    *      contrato existem aqui mapeados para o equivalente REPORT, com corpo
    *      REAL (nao stub): FormParaBO -> FormParaRelatorio; BOParaForm -> repoe
    *      nos controles os filtros guardados no BO; CarregarLista -> recarrega
    *      a unica "lista" da tela (a grade de SELECAO de grupos);
    *      BtnSalvarClick -> Imprimir (acao definitiva); BtnBuscarClick ->
    *      Visualizar (preview); BtnCancelarClick -> repoe os filtros.
    *==========================================================================

    *--------------------------------------------------------------------------
    * AtualizarEstadoOpcaoSNT - Reaplica na tela a regra de acesso CONTABIL.
    *
    * Equivalente ao Init legado:
    *   llChecar = fChecaAcesso(ThisForm.Name,'CONTABIL')
    *   .Op_SNT.Visible  = llChecar
    *   .lbl_SNA.Visible = llChecar
    * e ao uso do grupo no PROCEDURE processamento:
    *   llSNA = Iif(ThisForm.Op_SNT.Visible, ThisForm.Op_SNT.Value, 3)
    *
    * Por isso, quando o grupo fica OCULTO, o Value volta para 3 (Ambos): eh
    * exatamente o valor que o legado assume nesse caso, e assim a tela e o BO
    * nunca divergem - o BO le this_nOpSnt junto com this_lOpSntVisivel.
    *
    * FONTE UNICA desta regra: chamado por LimparCampos, HabilitarCampos,
    * CarregarLista, BOParaForm e AjustarBotoesPorModo - a visibilidade pode
    * mudar a cada recarga do acesso, nao so na abertura da tela.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AtualizarEstadoOpcaoSNT()
        LOCAL loc_oPagina, loc_lVisivel

        IF VARTYPE(THIS.this_oRelatorio) != "O" OR VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN
        ENDIF

        loc_lVisivel = ConverterParaLogico(THIS.this_oRelatorio.this_lOpSntVisivel)

        IF PEMSTATUS(loc_oPagina, "lbl_4c_Lbl_SNA", 5)
            loc_oPagina.lbl_4c_Lbl_SNA.Visible = loc_lVisivel
        ENDIF
        IF PEMSTATUS(loc_oPagina, "obj_4c_OpSnt", 5)
            loc_oPagina.obj_4c_OpSnt.Visible = loc_lVisivel
            IF !loc_lVisivel
                loc_oPagina.obj_4c_OpSnt.Value = 3
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarTitulosOpcaoSNT - Repoe nas legendas do Op_SNT os titulos vindos de
    * SigCdPac (TitOpcS/TitOpcN/TitOpcA), ja com o fallback Sim/Nao/Ambos
    * resolvido no BO. Equivalente ao bloco final do Init legado:
    *   With ThisForm.Op_Snt
    *     .option1.Caption = Iif(Not Empty(LocalParac.TitOpcs), LocalParac.TitOpcS, [Sim])
    *     .option2.Caption = Iif(Not Empty(LocalParac.TitOpcn), LocalParac.TitOpcN, [Nao])
    *     .option3.Caption = Iif(Not Empty(LocalParac.TitOpcA), LocalParac.TitOpcA, [Ambos])
    *   EndWith
    *
    * Separado de ConfigurarPaginaDados para que CarregarLista possa reaplicar
    * as legendas depois de reler o parametro, sem recriar os controles.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarTitulosOpcaoSNT()
        LOCAL loc_oPagina

        IF VARTYPE(THIS.this_oRelatorio) != "O" OR VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN
        ENDIF
        IF !PEMSTATUS(loc_oPagina, "obj_4c_OpSnt", 5)
            RETURN
        ENDIF

        WITH loc_oPagina.obj_4c_OpSnt
            .Buttons(1).Caption = THIS.this_oRelatorio.this_cTituloOpcaoSim
            .Buttons(2).Caption = THIS.this_oRelatorio.this_cTituloOpcaoNao
            .Buttons(3).Caption = THIS.this_oRelatorio.this_cTituloOpcaoAmbos
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * RepintarGradeGrupos - Repinta a grade de grupos. Equivalente ao
    * "Go Top / ThisForm.Refresh" que fecha TODO metodo do legado que mexe no
    * cursor crGrdGccr (MarcarDisp.Click, DesmarcarDisp.Click).
    *
    * Centralizado para que todo caminho que altera o cursor passe pelo mesmo
    * ponto - regra CLAUDE.md #21a: popular/alterar cursor NAO repinta a grade
    * sozinho, e sem isto a grade fica visualmente inalterada com o cursor ja
    * mudado (o sintoma manda o diagnostico para SQL/cursor).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE RepintarGradeGrupos()
        LOCAL loc_oPagina

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) = "O" AND PEMSTATUS(loc_oPagina, "grd_4c_Dados", 5)
            loc_oPagina.grd_4c_Dados.Refresh()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * MarcarTodosGrupos - Liga (.T.) ou desliga (.F.) a coluna Marca de TODAS as
    * linhas da grade de grupos.
    *
    * Corpo unico do "Select crGrdGccr / Replace All Marca With <0|1> / Go Top /
    * ThisForm.Refresh" que o legado repete em MarcarDisp.Click e
    * DesmarcarDisp.Click, e tambem do trecho de LimparCampos que repoe o
    * default do Init legado - cuja query ja nasce com TUDO marcado:
    *   Select 1 as Marca, Codigos, Descrs From SigCdGcr Where TpCads = 2
    *
    * Repoe a area de trabalho corrente ao sair (o SELECT aqui nao pode vazar
    * para o chamador) e repinta pelo funil unico.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE MarcarTodosGrupos(par_lMarcar)
        LOCAL loc_nMarca, loc_nAreaAnt

        IF !USED("cursor_4c_Grupos")
            RETURN
        ENDIF

        loc_nMarca   = IIF(ConverterParaLogico(par_lMarcar), 1, 0)
        loc_nAreaAnt = SELECT()

        SELECT cursor_4c_Grupos
        REPLACE ALL marca WITH loc_nMarca
        GO TOP

        SELECT (loc_nAreaAnt)
        THIS.RepintarGradeGrupos()
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarGruposSelecionados - Caminho INVERSO de ObterGruposSelecionados:
    * recebe a lista de codigos separada por virgula (o formato que o BO consome
    * em this_cGruposSelecionados) e repoe a coluna Marca da grade.
    *
    * Lista VAZIA nao limpa a grade: ela significa "o BO ainda nao recebeu
    * selecao nenhuma", nao "nenhum grupo marcado" - apagar a marcacao nesse
    * caso destruiria o default do legado (todos marcados) sem o usuario pedir.
    *
    * A busca compara o codigo CERCADO por virgulas: sem as virgulas das pontas,
    * o codigo "1" casaria dentro de "11" e marcaria grupo que nao foi escolhido.
    *
    * Repoe area de trabalho e registro corrente - varrer o cursor da grade sem
    * repor o RECNO deixaria a grade posicionada no fim (mesmo cuidado de
    * ObterGruposSelecionados).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarGruposSelecionados(par_cLista)
        LOCAL loc_cLista, loc_nAreaAnt, loc_nRecAnt, loc_cCodigo

        loc_cLista = ALLTRIM(IIF(VARTYPE(par_cLista) = "C", par_cLista, ""))
        IF EMPTY(loc_cLista) OR !USED("cursor_4c_Grupos")
            RETURN
        ENDIF
        loc_cLista = "," + STRTRAN(loc_cLista, " ", "") + ","

        loc_nAreaAnt = SELECT()
        SELECT cursor_4c_Grupos
        loc_nRecAnt = RECNO("cursor_4c_Grupos")

        SCAN
            loc_cCodigo = ALLTRIM(cursor_4c_Grupos.codigos)
            IF !EMPTY(loc_cCodigo) AND ("," + loc_cCodigo + ",") $ loc_cLista
                REPLACE marca WITH 1
            ELSE
                REPLACE marca WITH 0
            ENDIF
        ENDSCAN

        IF BETWEEN(loc_nRecAnt, 1, RECCOUNT("cursor_4c_Grupos"))
            GO loc_nRecAnt IN cursor_4c_Grupos
        ELSE
            GO TOP IN cursor_4c_Grupos
        ENDIF
        SELECT (loc_nAreaAnt)

        THIS.RepintarGradeGrupos()
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - Repoe TODOS os filtros nos defaults do Init legado:
    *   .getCdEmpresa.Value = Space(03)   .getDsEmpresa.Value = Space(40)
    *   .getCdEstoque.Value = Space(10)   .getDsEstoque.Value = Space(40)
    *   .getDataI.Value     = Date()      .getDataF.Value     = Date()
    * mais os defaults que o SCX declara nos controles de opcao
    * (optSelecao.Value = 3 "Ambos", Op_SNT.Value = 3 "Ambos",
    * chkUnificar.Value = 1 "Unificar DB/CR" marcado) e a marcacao de TODOS os
    * grupos na grade (o legado monta a coluna com "1 as Marca").
    *
    * PROTECTED igual a FormBase.LimparCampos: declarar sem modificador NAO
    * tornaria o metodo publico - PROTECTED na classe base prevalece (regra
    * CLAUDE.md #51) -, entao o modificador aqui eh explicito para nao enganar
    * quem fosse chamar de fora.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPagina

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN
        ENDIF

        WITH loc_oPagina
            .txt_4c_Datai.Value      = DATE()
            .txt_4c_Dataf.Value      = DATE()
            .txt_4c_CdEmpresa.Value  = SPACE(3)
            .txt_4c_DsEmpresa.Value  = SPACE(40)
            .txt_4c_CdEstoque.Value  = SPACE(10)
            .txt_4c_DsEstoque.Value  = SPACE(40)
            .obj_4c_OptSelecao.Value = 3
            .obj_4c_OpSnt.Value      = 3
            .chk_4c_Unificar.Value   = 1
        ENDWITH

        *-- Grade de grupos volta ao default do legado: todos marcados
        THIS.MarcarTodosGrupos(.T.)

        *-- A opcao Sim/Nao/Ambos pode estar OCULTA (sem acesso CONTABIL):
        *   reaplicar DEPOIS de repor o Value acima, nunca antes
        THIS.AtualizarEstadoOpcaoSNT()

        loc_oPagina.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Habilita (.T.) ou congela (.F.) o painel de filtros
    * inteiro: os 6 campos de digitacao (ReadOnly), os 2 grupos de opcao, o
    * CheckBox, a grade de grupos e os dois botoes Marcar/Desmarcar Todos.
    *
    * Em CRUD este nome alterna os campos conforme o modo INCLUIR/ALTERAR/
    * VISUALIZAR. Aqui NAO existe modo de edicao: o painel fica sempre
    * editavel, como no legado - que nunca desabilita filtro nenhum, porque o
    * btnReport valida no momento do clique (ValidarPreAcao). O metodo existe
    * para dar UM ponto unico a qualquer caminho que precise devolver o painel
    * ao estado utilizavel; eh o que BtnCancelarClick usa depois de limpar.
    *
    * Ao HABILITAR, reaplica a regra de acesso CONTABIL: sem isso um
    * HabilitarCampos(.T.) deixaria editavel a opcao Sim/Nao/Ambos que o
    * usuario sem permissao nem pode ver.
    *
    * O default so pode ser decidido por PCOUNT(): parametro LOGICO omitido
    * chega como .F., indistinguivel de uma chamada HabilitarCampos(.F.) - com
    * IIF(VARTYPE(par_lHabilitar) = "L", ...) o "sem argumento" CONGELARIA o
    * painel em vez de liberar. Medido no VFP9 em 2026-12-15.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPagina, loc_lHab

        IF PCOUNT() = 0 OR VARTYPE(par_lHabilitar) != "L"
            loc_lHab = .T.
        ELSE
            loc_lHab = par_lHabilitar
        ENDIF

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN
        ENDIF

        WITH loc_oPagina
            .txt_4c_Datai.ReadOnly     = !loc_lHab
            .txt_4c_Dataf.ReadOnly     = !loc_lHab
            .txt_4c_CdEmpresa.ReadOnly = !loc_lHab
            .txt_4c_DsEmpresa.ReadOnly = !loc_lHab
            .txt_4c_CdEstoque.ReadOnly = !loc_lHab
            .txt_4c_DsEstoque.ReadOnly = !loc_lHab

            .obj_4c_OptSelecao.Enabled    = loc_lHab
            .obj_4c_OpSnt.Enabled         = loc_lHab
            .chk_4c_Unificar.Enabled      = loc_lHab
            .grd_4c_Dados.Enabled         = loc_lHab
            .cmd_4c_MarcarDisp.Enabled    = loc_lHab
            .cmd_4c_DesmarcarDisp.Enabled = loc_lHab
        ENDWITH

        IF loc_lHab
            THIS.AtualizarEstadoOpcaoSNT()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - Recarrega TUDO o que o Init legado le do banco para montar
    * a tela: o acesso CONTABIL (visibilidade da opcao Sim/Nao/Ambos), as
    * legendas dessa opcao (SigCdPac) e a grade de grupos (SigCdGcr.TpCads = 2).
    *
    * Em CRUD, "lista" eh a grade de registros da Page1. Aqui a unica grade do
    * form eh a de SELECAO de grupos - entao recarrega-la EH recarregar a lista.
    * Nao recria controle nenhum (so repoe dados e legendas), por isso pode ser
    * chamado quantas vezes for preciso.
    *
    * PUBLIC: o harness de teste automatico chama este metodo direto, de FORA da
    * classe (regra CLAUDE.md #3 - PEMSTATUS devolve .T. para metodo PROTECTED e
    * a chamada real falharia em runtime).
    *
    * Em validacao de UI nao ha conexao: CarregarGrupos ja trata esse caso
    * criando o cursor vazio, e as duas leituras de parametro ficam de fora para
    * nao estourar com gnConnHandle = -1.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        LOCAL loc_lSucesso, loc_lValidandoUI

        loc_lValidandoUI = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)

        IF VARTYPE(THIS.this_oRelatorio) = "O" AND !loc_lValidandoUI
            THIS.this_oRelatorio.CarregarAcessoContabil()
            THIS.this_oRelatorio.CarregarTitulosOpcaoSNT()
            THIS.AplicarTitulosOpcaoSNT()
        ENDIF

        loc_lSucesso = THIS.CarregarGrupos()
        THIS.AtualizarEstadoOpcaoSNT()

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Em CRUD, alterna os botoes da barra conforme o modo
    * (LISTA/INCLUIR/ALTERAR/VISUALIZAR). Aqui nao existe modo de edicao: os 4
    * botoes do cmg_4c_Botoes (Visualizar/Imprimir/Arquivos Email/Encerrar)
    * ficam SEMPRE habilitados, exatamente como no legado - o btnReport nunca
    * desabilita botao, ele valida no Click (ValidarPreAcao). Desabilita-los por
    * estado de filtro seria INVENTAR comportamento que o legado nao tem (PILAR
    * 1), e ainda esconderia o icone dos botoes (icone nao desenha com
    * Enabled = .F.).
    *
    * Alem de garantir os 4 habilitados, o metodo reaplica o UNICO estado
    * condicional que esta tela tem: a visibilidade da opcao Sim/Nao/Ambos
    * conforme o acesso CONTABIL.
    *
    * PUBLIC: o harness de teste automatico chama este metodo direto, de FORA da
    * classe (regra CLAUDE.md #3).
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_nI

        IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
            FOR loc_nI = 1 TO THIS.cmg_4c_Botoes.ButtonCount
                THIS.cmg_4c_Botoes.Buttons(loc_nI).Enabled = .T.
            ENDFOR
        ENDIF

        THIS.AtualizarEstadoOpcaoSNT()
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Nome do contrato CRUD para o funil de transferencia dos
    * filtros da tela para o BO. Em REPORT, "levar o form para o BO" eh
    * exatamente FormParaRelatorio, ja chamado pelos tres botoes de acao antes
    * de PrepararDados. FONTE UNICA: delega, nao duplica o mapeamento - duas
    * copias divergiriam em silencio no primeiro filtro novo.
    *
    * PROTECTED igual a FormBase.FormParaBO (regra CLAUDE.md #51).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - Caminho inverso de FormParaBO: repoe nos controles os filtros
    * guardados nas propriedades do BO.
    *
    * Em CRUD este nome exibe o registro carregado; em REPORT nao ha registro -
    * o que o BO guarda sao os filtros da ultima execucao, entao restaura-los eh
    * o equivalente fiel (e eh o que permite reexibir a tela exatamente com a
    * selecao que gerou o relatorio).
    *
    * Tres cuidados:
    *   - os dois OptionGroup sao 1-based (regra CLAUDE.md #188): valor fora de
    *     1..3 cairia em 0 e desmarcaria tudo, por isso o BETWEEN;
    *   - CheckBox.Value eh NUMERICO, nunca logico - e a property do BO eh
    *     logica, dai o IIF (que exige condicao LOGICA no 1o argumento, por isso
    *     o ConverterParaLogico antes);
    *   - a lista de grupos so eh reaplicada quando NAO esta vazia (ver
    *     AplicarGruposSelecionados).
    *
    * PROTECTED igual a FormBase.BOParaForm (regra CLAUDE.md #51).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPagina, loc_nSel, loc_nSnt, loc_cGrupos

        IF VARTYPE(THIS.this_oRelatorio) != "O" OR VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN
        ENDIF

        WITH THIS.this_oRelatorio
            loc_nSel    = .this_nOptSelecao
            loc_nSnt    = .this_nOpSnt
            loc_cGrupos = .this_cGruposSelecionados

            loc_oPagina.txt_4c_Datai.Value     = ConverterParaData(.this_dDataI)
            loc_oPagina.txt_4c_Dataf.Value     = ConverterParaData(.this_dDataF)
            loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(TratarNulo(.this_cCdEmpresa, ""))
            loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(TratarNulo(.this_cDsEmpresa, ""))
            loc_oPagina.txt_4c_CdEstoque.Value = ALLTRIM(TratarNulo(.this_cCdEstoque, ""))
            loc_oPagina.txt_4c_DsEstoque.Value = ALLTRIM(TratarNulo(.this_cDsEstoque, ""))
            loc_oPagina.chk_4c_Unificar.Value  = IIF(ConverterParaLogico(.this_lUnificar), 1, 0)
        ENDWITH

        loc_oPagina.obj_4c_OptSelecao.Value = IIF(VARTYPE(loc_nSel) = "N" AND BETWEEN(loc_nSel, 1, 3), loc_nSel, 3)
        loc_oPagina.obj_4c_OpSnt.Value      = IIF(VARTYPE(loc_nSnt) = "N" AND BETWEEN(loc_nSnt, 1, 3), loc_nSnt, 3)

        *-- Marcacao da grade conforme a lista que o BO recebeu
        THIS.AplicarGruposSelecionados(loc_cGrupos)

        *-- Depois de repor os Values: a opcao pode estar oculta por acesso
        THIS.AtualizarEstadoOpcaoSNT()

        loc_oPagina.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnBuscarClick - Nome do contrato CRUD ("Buscar/Consultar"). Em CRUD abre
    * a consulta de um registro; em REPORT o equivalente de "consultar com os
    * filtros atuais" eh a PREVIEW na tela, que eh o botao 1 do btnReport.
    * Delega para BtnVisualizarClick, que ja aplica ValidarPreAcao.
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - Nome do contrato CRUD ("Salvar/Confirmar"). Em CRUD
    * persiste o registro; em REPORT a acao definitiva da tela eh gerar o
    * relatorio impresso, que eh o botao 2 do btnReport. Delega para
    * BtnImprimirClick, que ja aplica ValidarPreAcao.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Nome do contrato CRUD ("Cancelar"). Em CRUD descarta a
    * edicao e volta para a lista; em REPORT nao ha edicao para descartar - o
    * equivalente eh devolver o painel de filtros ao estado inicial SEM fechar a
    * tela (fechar eh o Encerrar, botao 4, em BtnEncerrarClick).
    *
    * PUBLIC: o harness de teste automatico chama este metodo direto, de FORA da
    * classe (regra CLAUDE.md #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oPagina

        THIS.LimparCampos()
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) = "O" AND PEMSTATUS(loc_oPagina, "txt_4c_Datai", 5)
            IF loc_oPagina.txt_4c_Datai.Visible AND loc_oPagina.txt_4c_Datai.Enabled
                loc_oPagina.txt_4c_Datai.SetFocus()
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera referencia ao BO de relatorio e o cursor da grade
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("cursor_4c_Grupos")
            USE IN cursor_4c_Grupos
        ENDIF
        THIS.this_oRelatorio = .NULL.
        DODEFAULT()
    ENDPROC

ENDDEFINE


### BO (C:\4c\projeto\app\classes\SIGREMCDBO.prg):
*==============================================================================
* SIGREMCDBO.PRG
* Business Object para Relatorio de Movimentacao de Conta Diario
*
* Herda de: RelatorioBase
* Form: FormSIGREMCD.prg
* Relatorio original: SIGREMCD.SCX (frmrelatorio) - impressao via
*   "Do SigReMcd With ThisForm.Campo, ThisForm.Titulo, ThisForm.SubTit,
*    <saida>, 0, ThisForm.Empresa, .t."
*
* O relatorio original NAO usa um .FRX estatico: "SigReMcd" eh uma rotina
* generica de impressao Cross-Table (Doug Hennig / Stonefield Systems, 1996)
* que MONTA um FRX em tempo de execucao a partir do cursor corrente (3
* campos: linha/coluna/celula), compila, imprime e apaga o FRX. Essa rotina
* foi portada para utils\sigremcd.prg (chamada aqui via DO sigremcd WITH).
*
* Este BO eh SOMENTE LEITURA (sem Inserir/Atualizar/ExecutarExclusao/Buscar/
* CarregarPorCodigo - o relatorio original so consulta SigMvCcr e grava nada).
*==============================================================================

DEFINE CLASS SIGREMCDBO AS RelatorioBase

    *-- Identificacao do relatorio
    this_cArquivoRelatorio = "SigReMcd"
    this_cTituloRelatorio  = ""
    this_cSubTituloRelatorio = ""
    this_cCampoCabecalho    = ""
    this_cNomeEmpresaTopo   = ""

    *-- Filtros de parametro do formulario (getCdEmpresa/getDsEmpresa)
    this_cCdEmpresa        = ""
    this_cDsEmpresa        = ""

    *-- Filtros de parametro do formulario (getCdEstoque/getDsEstoque - Conta)
    this_cCdEstoque        = ""
    this_cDsEstoque        = ""

    *-- Filtros de periodo (getDatai/getDataf)
    this_dDataI            = {}
    this_dDataF            = {}

    *-- Selecao (optSelecao: 1=Creditos, 2=Debitos, 3=Ambos)
    this_nOptSelecao       = 3

    *-- Opcao Sim/Nao/Ambos (Op_SNT: 1=Sim, 2=Nao, 3=Ambos) - visivel apenas com acesso CONTABIL
    this_nOpSnt            = 3
    this_lOpSntVisivel     = .T.
    this_cTituloOpcaoSim   = "Sim"
    this_cTituloOpcaoNao   = ""
    this_cTituloOpcaoAmbos = "Ambos"

    *-- Unificar Debito/Credito (chkUnificar)
    this_lUnificar         = .T.

    *-- Grupos selecionados na grade (grdGrupos.Marca) - lista de codigos
    *   separados por virgula, preenchida pelo Form antes de PrepararDados()
    this_cGruposSelecionados = ""

    *-- Cursor principal gerado por PrepararDados (campos: Datas, Contas, Valors)
    this_cCursorDados      = "csMovimento"

    *--------------------------------------------------------------------------
    * Init - Define identificacao do relatorio e valores padrao dos filtros
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = DODEFAULT()

        THIS.this_cTabela           = ""
        THIS.this_cCampoChave       = ""
        THIS.this_cArquivoRelatorio = "SigReMcd"
        THIS.this_cTituloRelatorio  = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + ;
            CHR(227) + "o Di" + CHR(225) + "ria Por Grupo"
        THIS.this_cCampoCabecalho   = "   DATA"
        THIS.this_cCursorDados      = "csMovimento"
        THIS.this_cTituloOpcaoNao   = "N" + CHR(227) + "o"
        THIS.this_dDataI            = DATE()
        THIS.this_dDataF            = DATE()

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("cursor_4c_SigRemcdGrupos")
            USE IN cursor_4c_SigRemcdGrupos
        ENDIF
        IF USED("cursor_4c_SigRemcdPac")
            USE IN cursor_4c_SigRemcdPac
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdEmp")
            USE IN cursor_4c_SigRemcdSigCdEmp
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdEmp2")
            USE IN cursor_4c_SigRemcdSigCdEmp2
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdCli")
            USE IN cursor_4c_SigRemcdSigCdCli
        ENDIF
        IF USED("cursor_4c_SigRemcdTmpCli")
            USE IN cursor_4c_SigRemcdTmpCli
        ENDIF
        IF USED("csSelecao")
            USE IN csSelecao
        ENDIF
        IF USED("csSelecao1")
            USE IN csSelecao1
        ENDIF
        IF USED("csContas")
            USE IN csContas
        ENDIF
        IF USED(THIS.this_cCursorDados)
            USE IN (THIS.this_cCursorDados)
        ENDIF
        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna mensagem de erro do ultimo processamento
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarAcessoContabil - Define se a opcao Sim/Nao/Ambos (NFs em branco)
    * fica visivel no form. Equivalente ao Init legado:
    *   llChecar = fChecaAcesso(ThisForm.Name, 'CONTABIL')
    *   .Op_SNT.Visible = llChecar
    * A chave de permissao usada eh o nome do form LEGADO ("SIGREMCD"), pois
    * eh esse o valor gravado em SigCdPrg - o PILAR 3 renomeia a classe, mas
    * nao a chave de permissao.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarAcessoContabil()
        THIS.this_lOpSntVisivel = fChecaAcesso("SIGREMCD", "CONTABIL")
        RETURN THIS.this_lOpSntVisivel
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarTitulosOpcaoSNT - Carrega as legendas da opcao Sim/Nao/Ambos a
    * partir dos parametros do sistema (SigCdPac.TitOpcS/TitOpcN/TitOpcA).
    * Mantem os defaults "Sim"/"Nao"/"Ambos" quando o parametro esta vazio ou
    * a tabela nao pode ser lida - equivalente ao:
    *   .option1.Caption = Iif(Not Empty(LocalParac.TitOpcs), LocalParac.TitOpcS, [Sim])
    *--------------------------------------------------------------------------
    PROCEDURE CarregarTitulosOpcaoSNT()
        LOCAL loc_nResult

        IF USED("cursor_4c_SigRemcdPac")
            USE IN cursor_4c_SigRemcdPac
        ENDIF

        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT TOP 1 titopcs, titopcn, titopca FROM SigCdPac", ;
            "cursor_4c_SigRemcdPac")

        IF loc_nResult >= 1
            SELECT cursor_4c_SigRemcdPac
            GO TOP
            IF !EOF()
                IF !EMPTY(titopcs)
                    THIS.this_cTituloOpcaoSim = ALLTRIM(titopcs)
                ENDIF
                IF !EMPTY(titopcn)
                    THIS.this_cTituloOpcaoNao = ALLTRIM(titopcn)
                ENDIF
                IF !EMPTY(titopca)
                    THIS.this_cTituloOpcaoAmbos = ALLTRIM(titopca)
                ENDIF
            ENDIF
            USE IN cursor_4c_SigRemcdPac
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarGruposEstoque - Carrega os grupos contabeis (SigCdGcr.TpCads = 2)
    * para a grade de selecao do form, com a coluna de marcacao pre-ligada
    * (marca = 1, todos selecionados por padrao - igual ao legado).
    * Equivalente ao:
    *   Select 1 as Marca, Codigos, Descrs From SigCdGcr Where TpCads = 2
    *--------------------------------------------------------------------------
    PROCEDURE CarregarGruposEstoque()
        LOCAL loc_lSucesso, loc_nResult
        loc_lSucesso = .F.

        IF USED("cursor_4c_SigRemcdGrupos")
            USE IN cursor_4c_SigRemcdGrupos
        ENDIF

        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT 1 AS marca, codigos, descrs FROM SigCdGcr " + ;
            "WHERE tpcads = 2 ORDER BY codigos", ;
            "cursor_4c_SigRemcdGrupos")

        IF loc_nResult >= 1
            SELECT cursor_4c_SigRemcdGrupos
            GO TOP
            loc_lSucesso = .T.
        ELSE
            THIS.this_cMensagemErro = "Falha ao carregar os grupos cont" + CHR(225) + "beis."
        ENDIF
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Coordena o processamento completo dos dados do relatorio.
    * Equivalente ao procedimento "processamento" do formulario original:
    *   - monta o filtro (empresa/conta/periodo/debito-credito/NFs em branco)
    *   - para CADA grupo marcado na grade (this_cGruposSelecionados), busca
    *     SigMvCcr no periodo e acumula em csSelecao
    *   - agrega csSelecao por Datas x (Contas+Operacao) em csMovimento
    *     (cursor consumido pelo Cross-Table em GerarRelatorioMatriz)
    *   - carrega a descricao das contas referenciadas (cursor_4c_SigRemcdSigCdCli)
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cEmp, loc_cCon, loc_nSNA, loc_dDtIni, loc_dDtFin, loc_cDbCr, loc_lUni
        LOCAL loc_tDtI, loc_tDtF, loc_cBrc, loc_cGru, loc_cQuery, loc_nResult
        LOCAL loc_cEmpAtual, loc_cNomeEmp, loc_cDsConta, loc_cDsEmpFiltro
        LOCAL loc_nTotalGrupos, loc_nI, loc_oBarra

        loc_lSucesso        = .F.
        THIS.this_cMensagemErro = ""

        loc_cEmp   = PADR(ALLTRIM(THIS.this_cCdEmpresa), 3)
        loc_cCon   = PADR(ALLTRIM(THIS.this_cCdEstoque), 10)
        loc_nSNA   = IIF(THIS.this_lOpSntVisivel, THIS.this_nOpSnt, 3)
        loc_dDtIni = THIS.this_dDataI
        loc_dDtFin = THIS.this_dDataF
        loc_cDbCr  = IIF(THIS.this_nOptSelecao = 1, "C", IIF(THIS.this_nOptSelecao = 2, "D", ""))
        loc_lUni   = THIS.this_lUnificar

        TRY
            *-- Limpar cursores de execucao anterior
            IF USED("csSelecao")
                USE IN csSelecao
            ENDIF
            IF USED("csSelecao1")
                USE IN csSelecao1
            ENDIF
            IF USED("csContas")
                USE IN csContas
            ENDIF
            IF USED(THIS.this_cCursorDados)
                USE IN (THIS.this_cCursorDados)
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdCli")
                USE IN cursor_4c_SigRemcdSigCdCli
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdEmp")
                USE IN cursor_4c_SigRemcdSigCdEmp
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdEmp2")
                USE IN cursor_4c_SigRemcdSigCdEmp2
            ENDIF

            *-- Nome da empresa logada (vai para o cabecalho do Cross-Table)
            loc_cEmpAtual = ALLTRIM(go_4c_Sistema.cCodEmpresa)
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(loc_cEmpAtual), ;
                "cursor_4c_SigRemcdSigCdEmp")
            loc_cNomeEmp = loc_cEmpAtual
            IF loc_nResult >= 1
                SELECT cursor_4c_SigRemcdSigCdEmp
                GO TOP
                IF !EOF()
                    loc_cNomeEmp = loc_cEmpAtual + " - " + ALLTRIM(razas)
                ENDIF
            ENDIF
            THIS.this_cNomeEmpresaTopo = loc_cNomeEmp

            THIS.this_cTituloRelatorio = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + ;
                CHR(227) + "o Di" + CHR(225) + "ria Por Grupo" + ;
                IIF(loc_cDbCr = "C", " - (Cr" + CHR(233) + "ditos)", ;
                    IIF(loc_cDbCr = "D", " - (D" + CHR(233) + "bitos)", ""))

            *-- Descricao da conta filtrada (para o subtitulo)
            loc_cDsConta = ""
            IF !EMPTY(ALLTRIM(loc_cCon))
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT iclis, rclis FROM SigCdCli WHERE iclis = " + EscaparSQL(ALLTRIM(loc_cCon)), ;
                    "cursor_4c_SigRemcdSigCdCli0")
                IF loc_nResult >= 1
                    SELECT cursor_4c_SigRemcdSigCdCli0
                    GO TOP
                    IF !EOF()
                        loc_cDsConta = ALLTRIM(rclis)
                    ENDIF
                    USE IN cursor_4c_SigRemcdSigCdCli0
                ENDIF
            ENDIF

            *-- Descricao da empresa filtrada (para o subtitulo) - pode ser
            *   diferente da empresa logada
            loc_cDsEmpFiltro = ""
            IF !EMPTY(ALLTRIM(loc_cEmp))
                IF ALLTRIM(loc_cEmp) == loc_cEmpAtual AND USED("cursor_4c_SigRemcdSigCdEmp")
                    SELECT cursor_4c_SigRemcdSigCdEmp
                    GO TOP
                    IF !EOF()
                        loc_cDsEmpFiltro = ALLTRIM(razas)
                    ENDIF
                ELSE
                    loc_nResult = SQLEXEC(gnConnHandle, ;
                        "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(ALLTRIM(loc_cEmp)), ;
                        "cursor_4c_SigRemcdSigCdEmp2")
                    IF loc_nResult >= 1
                        SELECT cursor_4c_SigRemcdSigCdEmp2
                        GO TOP
                        IF !EOF()
                            loc_cDsEmpFiltro = ALLTRIM(razas)
                        ENDIF
                        USE IN cursor_4c_SigRemcdSigCdEmp2
                    ENDIF
                ENDIF
            ENDIF

            THIS.this_cSubTituloRelatorio = "Per" + CHR(237) + "odo: " + DTOC(loc_dDtIni) + " a " + DTOC(loc_dDtFin) + ;
                IIF(!EMPTY(ALLTRIM(loc_cCon)), " - Conta: " + ALLTRIM(loc_cCon) + " - " + loc_cDsConta, "") + ;
                IIF(!EMPTY(ALLTRIM(loc_cEmp)), " - Empresa: " + ALLTRIM(loc_cEmp) + " - " + loc_cDsEmpFiltro, "")

            *-- Cursor de referencia de contas (usado pelo Cross-Table para
            *   mostrar o nome da conta no lugar do codigo, quando encontrado).
            *   SET NULL ON antes do CREATE CURSOR: RClis/Razaos podem vir NULL
            *   do SQL Server (EMPTY(.NULL.) devolve .F. - regra CLAUDE.md #27 -
            *   entao o IIF abaixo pode escolher o valor NULL), e sem suporte a
            *   NULL no campo o INSERT INTO estoura 'Field RCLIS does not accept
            *   null values'.
            SET NULL ON
            CREATE CURSOR cursor_4c_SigRemcdSigCdCli (IClis c(10), RClis c(50))
            SET NULL OFF
            INDEX ON IClis TAG IClis

            loc_tDtI = fDtoSQL(loc_dDtIni)
            loc_tDtF = fDtoSQL(loc_dDtFin, "23:59:59")
            loc_cBrc = SPACE(10)

            *-- Cursor acumulador de selecao, com a mesma estrutura de SigMvCcr
            loc_cQuery = "SELECT Datas, cIdChaves, Contas, Opers, Valors, Cotacaos " + ;
                         "FROM SigMvCcr WHERE 0 = 1"
            loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "csSelecao")
            IF loc_nResult < 1
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csSelecao)."
            ELSE
                *-- Grupos marcados na grade (lista separada por virgula, vinda do Form)
                loc_nTotalGrupos = 0
                IF !EMPTY(ALLTRIM(THIS.this_cGruposSelecionados))
                    loc_nTotalGrupos = OCCURS(",", ALLTRIM(THIS.this_cGruposSelecionados) + ",")
                ENDIF

                IF loc_nTotalGrupos = 0
                    THIS.this_cMensagemErro = "Nenhum grupo selecionado."
                ELSE
                    loc_oBarra = CREATEOBJECT("fwprogressbar", ;
                        "Selecionando movimenta" + CHR(231) + CHR(245) + "es...", loc_nTotalGrupos)
                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Show()
                    ENDIF

                    FOR loc_nI = 1 TO loc_nTotalGrupos
                        loc_cGru = ALLTRIM(GETWORDNUM(THIS.this_cGruposSelecionados, loc_nI, ","))
                        IF EMPTY(loc_cGru)
                            LOOP
                        ENDIF
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Update(.T.)
                        ENDIF

                        loc_cQuery = "SELECT Datas, cIdChaves, Contas, Opers, Valors, Cotacaos " + ;
                                     "FROM SigMvCcr " + ;
                                     "WHERE Datas BETWEEN ?loc_tDtI AND ?loc_tDtF " + ;
                                     "AND Grupos = " + EscaparSQL(loc_cGru) + ;
                                     IIF(EMPTY(ALLTRIM(loc_cEmp)), "", " AND Emps = " + EscaparSQL(ALLTRIM(loc_cEmp))) + ;
                                     IIF(EMPTY(ALLTRIM(loc_cCon)), "", " AND Contas = " + EscaparSQL(ALLTRIM(loc_cCon))) + ;
                                     IIF(EMPTY(loc_cDbCr), "", " AND Opers = " + EscaparSQL(loc_cDbCr)) + ;
                                     IIF(loc_nSNA = 1, " AND NOT NFs = ?loc_cBrc", ;
                                         IIF(loc_nSNA = 2, " AND NFs = ?loc_cBrc", "")) + ;
                                     " ORDER BY Datas, cIdChaves, Contas, Opers, Valors, Cotacaos"

                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "csSelecao1")
                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csSelecao1)."
                            EXIT
                        ENDIF

                        SELECT csSelecao1
                        SCAN
                            SCATTER MEMVAR MEMO
                            INSERT INTO csSelecao FROM MEMVAR
                        ENDSCAN
                        IF USED("csSelecao1")
                            USE IN csSelecao1
                        ENDIF
                    ENDFOR

                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Complete()
                    ENDIF

                    IF !EMPTY(THIS.this_cMensagemErro)
                        loc_lSucesso = .F.
                    ELSE
                        UPDATE csSelecao SET Datas = NVL(csSelecao.Datas, CTOD(""))

                        SELECT DTOS(NVL(Datas, CTOD(""))) AS Datas, ;
                               PADR(Contas, 10, "_") + IIF(loc_lUni, "D", Opers) AS Contas, ;
                               SUM((Valors * Cotacaos) * IIF(Opers = "D", 1, -1)) AS Valors ;
                          FROM csSelecao a ;
                         GROUP BY 2, 1 ;
                          INTO CURSOR (THIS.this_cCursorDados) READWRITE

                        SELECT DISTINCT Contas ;
                          FROM csSelecao ;
                          INTO CURSOR csContas READWRITE

                        SELECT csContas
                        GO TOP
                        loc_oBarra = CREATEOBJECT("fwprogressbar", ;
                            "Processando contas...", RECCOUNT("csContas") + 1)
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Show()
                        ENDIF
                        SCAN
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Update(.T.)
                            ENDIF
                            IF USED("cursor_4c_SigRemcdTmpCli")
                                USE IN cursor_4c_SigRemcdTmpCli
                            ENDIF
                            loc_nResult = SQLEXEC(gnConnHandle, ;
                                "SELECT iclis, rclis, razaos FROM SigCdCli WHERE iclis = " + ;
                                EscaparSQL(ALLTRIM(LEFT(csContas.Contas, 10))), ;
                                "cursor_4c_SigRemcdTmpCli")
                            IF loc_nResult >= 1
                                SELECT cursor_4c_SigRemcdTmpCli
                                GO TOP
                                IF !EOF()
                                    INSERT INTO cursor_4c_SigRemcdSigCdCli (IClis, RClis) ;
                                        VALUES (iclis, IIF(EMPTY(razaos), rclis, razaos))
                                ENDIF
                                USE IN cursor_4c_SigRemcdTmpCli
                            ENDIF
                            SELECT csContas
                        ENDSCAN
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Complete()
                        ENDIF

                        SELECT (THIS.this_cCursorDados)
                        GO TOP

                        *-- Cursor-empty guard: sem isto, loc_lSucesso=.T. com o
                        *   cursor vazio abriria preview em branco sem avisar o
                        *   usuario (padrao #167 dos demais BOs REPORT)
                        IF RECCOUNT(THIS.this_cCursorDados) = 0
                            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                            loc_lSucesso = .F.
                        ELSE
                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio Cross-Table em preview na tela
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.GerarRelatorioMatriz("PREVIEW")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio Cross-Table com dialogo de impressora
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.GerarRelatorioMatriz("PRINT")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio Cross-Table para um arquivo texto
    * (equivalente ao "Otherwise" do legado SigReMcd: tcOutput vira um caminho
    * de arquivo e a saida do REPORT FORM vai "TO FILE ... ASCII NOCONSOLE")
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = SYS(5) + CURDIR() + "SigReMcd_" + ;
                               STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                loc_lSucesso = THIS.GerarRelatorioMatriz(loc_cArquivo)
                IF loc_lSucesso AND FILE(loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarRelatorioMatriz - Chama o motor de impressao Cross-Table (utils\
    * sigremcd.prg), que monta um FRX dinamico a partir de this_cCursorDados
    * (campos Datas/Contas/Valors) e imprime/visualiza/exporta.
    * par_cSaida: "PREVIEW" | "PRINT" | caminho de arquivo (export)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE GerarRelatorioMatriz(par_cSaida)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF !USED(THIS.this_cCursorDados)
                THIS.this_cMensagemErro = "Dados do relat" + CHR(243) + "rio n" + CHR(227) + "o preparados."
            ELSE
                SELECT (THIS.this_cCursorDados)
                GO TOP
                DO sigremcd WITH THIS.this_cCampoCabecalho, THIS.this_cTituloRelatorio, ;
                    THIS.this_cSubTituloRelatorio, par_cSaida, 0, THIS.this_cNomeEmpresaTopo, .T.
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarRelatorioMatriz")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Retorna identificador do relatorio (composto pelos
    * filtros) para fins de auditoria.
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave
        loc_cChave = "RELMCD|" + ;
                     IIF(EMPTY(THIS.this_dDataI), "        ", DTOS(THIS.this_dDataI)) + "|" + ;
                     IIF(EMPTY(THIS.this_dDataF), "        ", DTOS(THIS.this_dDataF)) + "|" + ;
                     ALLTRIM(THIS.this_cCdEmpresa) + "|" + ;
                     ALLTRIM(THIS.this_cCdEstoque) + "|" + ;
                     TRANSFORM(THIS.this_nOptSelecao) + "|" + ;
                     TRANSFORM(THIS.this_nOpSnt) + "|" + ;
                     ALLTRIM(THIS.this_cGruposSelecionados)
        RETURN loc_cChave
    ENDPROC

ENDDEFINE

