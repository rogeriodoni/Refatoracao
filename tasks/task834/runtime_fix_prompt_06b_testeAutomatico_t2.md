# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06b_testeAutomatico
- Tentativa: 2/10
- Mensagem: Testes automaticos: 89% < 100%. Falhas: Teste 'CarregarDadosReais': Alias 'CURSOR_4C_DADOS' is not found. | Detalhes: Linha: 712, Proc: carregardados

## CONTEXTO DO ERRO

### LOG DA ETAPA (06b_testeAutomatico):
[2026-12-08 15:10:27] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-08 15:10:27] [INFO] Config FPW: (nao fornecido)
[2026-12-08 15:10:27] [INFO] Script PRG: C:\4c\projeto\app\utils\TesteAutomatico.prg
[2026-12-08 15:10:27] [INFO] Timeout: 300 segundos
[2026-12-08 15:10:27] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_utliqhig.prg
[2026-12-08 15:10:27] [INFO] Conteudo do wrapper:
[2026-12-08 15:10:27] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\projeto\app\utils\TesteAutomatico.prg
* Parameters: 'FormSigAtAcs', 'C:\4c\tasks\task834', 'OPERACIONAL'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\projeto\app\utils\TesteAutomatico" WITH 'FormSigAtAcs', 'C:\4c\tasks\task834', 'OPERACIONAL'
QUIT

[2026-12-08 15:10:27] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_utliqhig.prg
[2026-12-08 15:10:27] [INFO] VFP output esperado em: C:\4c\tasks\task834\vfp_output.txt
[2026-12-08 15:10:27] [INFO] Executando Visual FoxPro 9...
[2026-12-08 15:10:27] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_utliqhig.prg
[2026-12-08 15:10:27] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_utliqhig.prg
[2026-12-08 15:10:27] [INFO] Timeout configurado: 300 segundos
[2026-12-08 15:10:28] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-08 15:10:28] [INFO] VFP9 finalizado em 0.48533 segundos
[2026-12-08 15:10:28] [INFO] Exit Code: 
[2026-12-08 15:10:28] [INFO] 
[2026-12-08 15:10:28] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-08 15:10:28] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_utliqhig.prg
[2026-12-08 15:10:28] [INFO] 
[2026-12-08 15:10:28] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-08 15:10:28] [INFO] * Auto-generated wrapper for parameters
[2026-12-08 15:10:28] [INFO] * Script: C:\4c\projeto\app\utils\TesteAutomatico.prg
[2026-12-08 15:10:28] [INFO] * Parameters: 'FormSigAtAcs', 'C:\4c\tasks\task834', 'OPERACIONAL'
[2026-12-08 15:10:28] [INFO] 
[2026-12-08 15:10:28] [INFO] * Anti-dialog protections for unattended execution
[2026-12-08 15:10:28] [INFO] SET SAFETY OFF
[2026-12-08 15:10:28] [INFO] SET RESOURCE OFF
[2026-12-08 15:10:28] [INFO] SET TALK OFF
[2026-12-08 15:10:28] [INFO] SET NOTIFY OFF
[2026-12-08 15:10:28] [INFO] SYS(2335, 0)
[2026-12-08 15:10:28] [INFO] 
[2026-12-08 15:10:28] [INFO] DO "C:\4c\projeto\app\utils\TesteAutomatico" WITH 'FormSigAtAcs', 'C:\4c\tasks\task834', 'OPERACIONAL'
[2026-12-08 15:10:28] [INFO] QUIT
[2026-12-08 15:10:28] [INFO] 
[2026-12-08 15:10:28] [INFO] === Fim do Wrapper.prg ===
[2026-12-08 15:10:28] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)
[2026-12-08 15:12:31] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-08 15:12:31] [INFO] Config FPW: (nao fornecido)
[2026-12-08 15:12:31] [INFO] Script PRG: C:\4c\projeto\app\utils\TesteAutomatico.prg
[2026-12-08 15:12:31] [INFO] Timeout: 300 segundos
[2026-12-08 15:12:31] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_4420azra.prg
[2026-12-08 15:12:31] [INFO] Conteudo do wrapper:
[2026-12-08 15:12:31] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\projeto\app\utils\TesteAutomatico.prg
* Parameters: 'FormSigAtAcs', 'C:\4c\tasks\task834', 'OPERACIONAL'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\projeto\app\utils\TesteAutomatico" WITH 'FormSigAtAcs', 'C:\4c\tasks\task834', 'OPERACIONAL'
QUIT

[2026-12-08 15:12:31] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_4420azra.prg
[2026-12-08 15:12:31] [INFO] VFP output esperado em: C:\4c\tasks\task834\vfp_output.txt
[2026-12-08 15:12:31] [INFO] Executando Visual FoxPro 9...
[2026-12-08 15:12:31] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_4420azra.prg
[2026-12-08 15:12:31] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_4420azra.prg
[2026-12-08 15:12:31] [INFO] Timeout configurado: 300 segundos
[2026-12-08 15:12:52] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-08 15:12:52] [INFO] VFP9 finalizado em 21.0325544 segundos
[2026-12-08 15:12:52] [INFO] Exit Code: 
[2026-12-08 15:12:52] [INFO] 
[2026-12-08 15:12:52] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-08 15:12:52] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_4420azra.prg
[2026-12-08 15:12:52] [INFO] 
[2026-12-08 15:12:52] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-08 15:12:52] [INFO] * Auto-generated wrapper for parameters
[2026-12-08 15:12:52] [INFO] * Script: C:\4c\projeto\app\utils\TesteAutomatico.prg
[2026-12-08 15:12:52] [INFO] * Parameters: 'FormSigAtAcs', 'C:\4c\tasks\task834', 'OPERACIONAL'
[2026-12-08 15:12:52] [INFO] 
[2026-12-08 15:12:52] [INFO] * Anti-dialog protections for unattended execution
[2026-12-08 15:12:52] [INFO] SET SAFETY OFF
[2026-12-08 15:12:52] [INFO] SET RESOURCE OFF
[2026-12-08 15:12:52] [INFO] SET TALK OFF
[2026-12-08 15:12:52] [INFO] SET NOTIFY OFF
[2026-12-08 15:12:52] [INFO] SYS(2335, 0)
[2026-12-08 15:12:52] [INFO] 
[2026-12-08 15:12:52] [INFO] DO "C:\4c\projeto\app\utils\TesteAutomatico" WITH 'FormSigAtAcs', 'C:\4c\tasks\task834', 'OPERACIONAL'
[2026-12-08 15:12:52] [INFO] QUIT
[2026-12-08 15:12:52] [INFO] 
[2026-12-08 15:12:52] [INFO] === Fim do Wrapper.prg ===
[2026-12-08 15:12:52] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)


### RESULTADO DOS TESTES (teste_resultado.json):
{
  "formClass": "FormSigAtAcs",
  "timestamp": "20261208151252",
  "testes": [
    {
      "nome": "Instanciacao",
      "passou": true,
      "erro": "",
      "detalhes": "Objeto criado com sucesso"
    },
    {
      "nome": "ContainersFlutuantes",
      "passou": true,
      "erro": "",
      "detalhes": "Nenhum container flutuante encontrado (OK)"
    },
    {
      "nome": "CarregarDadosReais",
      "passou": false,
      "erro": "Alias 'CURSOR_4C_DADOS' is not found.",
      "detalhes": "Linha: 712, Proc: carregardados"
    },
    {
      "nome": "NavegacaoPaginas",
      "passou": true,
      "erro": "",
      "detalhes": "Nenhum PageFrame encontrado (form sem paginas)"
    },
    {
      "nome": "BtnIncluirNavegacao",
      "passou": true,
      "erro": "",
      "detalhes": "Metodo BtnIncluirClick nao encontrado (OK para REPORT/OPERACIONAL)"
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
      "detalhes": "AbrirLookup: 2 (ABRIRLOOKUPCANONICO, ABRIRLOOKUPCLASSE) | KeyPress handlers: 1 (KEYPRESS)"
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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigAtAcs.prg):
*==============================================================================
* FORMSIGATACS.PRG
* Formulario operacional: Acompanhamento do Sac
* Origem legada: SigAtAcs.SCX (form generico - OPERACIONAL, sem PageFrame)
* Herda de FormBase
*
* Layout do legado: tela unica (sem Page1=Lista/Page2=Dados). Faixa de
* cabecalho (cntSombra) + filtros (Classificacao/OptionGroup/datas) + grade
* de apuracao (Grid1) + barra de botoes (Commandgroup1: Excel/Consulta/
* Encerrar), todos filhos diretos do form. Mapeamento: tasks\task834\
* mapeamento.json.
*
* FASE 3/8 - Estrutura Base: DEFINE CLASS, Init/InicializarForm, container
* de cabecalho.
* FASE 4/8 - Filtros (Classificacao/Situacao/datas), grade de apuracao
* (grd_4c_Dados) e barra de botoes (cmg_4c_Botoes: Excel/Consulta/Encerrar),
* com CarregarDados() bindando as colunas fixas + dinamicas.
* FASE 5/8 - Campos principais: os 5 campos de entrada do legado (getClass +
* as 4 datas) recebem as propriedades da classe fwget do Framework que o
* dump nao repete por serem herdadas (FontName/FontSize Tahoma 8,
* Format = "K", DisabledBackColor 192,192,192, DisabledForeColor 0,0,0,
* Themes = .F. - ver docs\FRAMEWORK_class_codigo_fonte.txt, classe fwget);
* TabIndex de TODOS os controles transcrito do dump (ordem de tabulacao eh
* PILAR 1 e so faz sentido inteira); Caption de Say1/Say6 corrigido para
* CHR(224) (a-grave, o separador "de ... a ..." do legado - estava "a" sem
* acento); AutoSize = .F. nos Label/OptionButton que o dump declara
* AutoSize = .T., com Width/Height do dump (regra #23 - AutoSize eh no-op
* em controle criado por AddObject).
* FASE 6/8 - Lookup de Classificacao completo: o legado (getClass.Valid)
* abre o browse com TRES colunas (Codigos/Descs/Prazos, mascara "99999" no
* Prazo) e zera o campo quando o usuario cancela (This.Value =
* Iif(Lastkey()=27,'',crListaRemota.Codigos)). O helper generico
* AbrirLookupCanonico (2 colunas) nao cobre isto - AbrirLookupClasse() usa
* o Pattern A manual (CREATEOBJECT("FormBuscaAuxiliar") + mAddColuna x3)
* sobre o cursor_4c_Busca que THIS.this_oBusinessObject.ValidarClasse() ja
* deixa populado com a lista completa, e zera THIS.txt_4c_Classe.Value
* quando this_lSelecionou = .F. (equivalente ao ESC do legado).
* FASE 8/8 - Consolidacao final. Legado sem CRUD e sem botao de gravar em
* tabela (os 3 handlers de Commandgroup1 - Excel/Consulta/Encerrar - ja
* foram portados nas fases 6/7); FormParaBO()/BOParaForm() ja cobrem os 6
* filtros da tela. Duas decisoes de porte documentadas aqui:
*   - PROCEDURE Load do legado ("=fConfigGeral()") NAO PORTADA - mesma
*     decisao de FormSIGPRVTX/FormSigPrTar/FormSigMvMen/FormSigMvExp.
*     fConfigGeral era funcao GLOBAL de inicializacao da aplicacao legado;
*     na arquitetura nova esse papel eh de start\config.prg, que roda uma
*     vez no startup. O wrapper utils\fconfiggeral.prg existe so para o
*     p-code dos VCX legado que ainda o chamam (regra #27 CLAUDE.md) -
*     codigo nosso nao o chama de novo por form.
*   - A guarda de conexao do Init legado (".poDatamgr =
*     CreateObject('fSqlConector',...)" + "If Not .poDatamgr.pnIdconn>0")
*     nao tem equivalente por form na arquitetura nova: BusinessBase usa o
*     handle global gnConnHandle, ja validado no startup da aplicacao -
*     mesma decisao de Formsigmvpen.InicializarForm().
*==============================================================================

DEFINE CLASS FormSigAtAcs AS FormBase

    *-- Dimensoes canonicas para tela de apuracao com grade dinamica
    *-- (legado: 684 x 500 - ver analise.json)
    Width        = 1000
    Height       = 600
    Caption      = ""
    AutoCenter   = .T.
    ShowTips     = .T.
    ShowWindow   = 1
    WindowType   = 1
    ControlBox   = .F.
    Closable     = .F.
    MaxButton    = .F.
    MinButton    = .F.
    TitleBar     = 0
    ClipControls = .F.
    Themes       = .F.
    BorderStyle  = 2
    DataSession  = 2

    *-- Titulo do form (legado: SIGATACS.Caption)
    this_cTituloForm = "Acompanhamento do Sac"

    *-- Guarda de reentrancia do lookup de Classificacao (regra #37/#47)
    this_lEmLookupClasse = .F.

    *-- Ultimo valor validado em ValidarClasseLostFocus (guarda de
    *-- valor-nao-mudou: Valid do legado so dispara quando o valor MUDA,
    *-- LostFocus dispara SEMPRE)
    this_cUltimoValidarClasseLostFocusValidado = ""

    *--------------------------------------------------------------------------
    * Init - DODEFAULT() ja chama InicializarForm() atraves de FormBase.Init()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria o Business Object e monta o layout da tela
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigAtAcsBO")

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
                THIS.ConfigurarPageFrame()
                THIS.TornarControlesVisiveis(THIS)
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao criar SigAtAcsBO. VARTYPE retornou: " + ;
                        VARTYPE(THIS.this_oBusinessObject), "Erro")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + " LN=" + TRANSFORM(loc_oErro.LineNo) + ;
                    " PROC=" + loc_oErro.Procedure, "Erro InicializarForm")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - Entry point de layout. Este form OPERACIONAL nao
    * usa PageFrame (tela unica com controles diretos sobre THIS) - os nomes
    * ConfigurarPaginaLista/ConfigurarPaginaDados sao mantidos para
    * homogeneidade com o restante do pipeline de migracao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.ConfigurarPaginaLista()
        THIS.ConfigurarPaginaDados()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - Monta a faixa de cabecalho, os filtros
    * (Classificacao/Situacao/datas), a grade de apuracao (colunas dinamicas,
    * bindadas em CarregarDados apos THIS.this_oBusinessObject.Apurar()) e a
    * barra de botoes (Excel/Consulta/Encerrar - legado: Commandgroup1).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        THIS.ConfigurarCabecalho()
        THIS.ConfigurarFiltros()
        THIS.ConfigurarGrid()
        THIS.ConfigurarBotoes()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - Form operacional de tela unica: nao ha Page2
    * nem campos de edicao de registro. Aqui fica o wiring de eventos
    * (BINDEVENT) dos campos de filtro e dos botoes de acao criados em
    * ConfigurarPaginaLista.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        BINDEVENT(THIS.txt_4c_Classe, "LostFocus", THIS, "ValidarClasseLostFocus")
        BINDEVENT(THIS.obj_4c_Situacao, "InteractiveChange", THIS, "AjustarCamposPorSituacao")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnExcelClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnConsultarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCabecalho - Faixa escura com o titulo (legado: cntSombra)
    * Mapeamento (tasks\task834\mapeamento.json):
    *   SIGATACS.cntSombra            -> cnt_4c_Sombra
    *   SIGATACS.cntSombra.lblSombra  -> lbl_4c_LblSombra
    *   SIGATACS.cntSombra.lblTitulo  -> lbl_4c_LblTitulo
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCabecalho()
        LOCAL loc_oCab

        THIS.AddObject("cnt_4c_Sombra", "Container")
        WITH THIS.cnt_4c_Sombra
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackStyle   = 1
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        loc_oCab = THIS.cnt_4c_Sombra

        loc_oCab.AddObject("lbl_4c_LblSombra", "Label")
        WITH loc_oCab.lbl_4c_LblSombra
            .Top       = 18
            .Left      = 10
            .Width     = loc_oCab.Width - 20
            .Height    = 40
            .AutoSize  = .F.
            .WordWrap  = .T.
            .Alignment = 0
            .BackStyle = 0
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 18
            .ForeColor = RGB(0, 0, 0)
            .Caption   = THIS.Caption
        ENDWITH

        loc_oCab.AddObject("lbl_4c_LblTitulo", "Label")
        WITH loc_oCab.lbl_4c_LblTitulo
            .Top       = 17
            .Left      = 10
            .Width     = loc_oCab.Width - 20
            .Height    = 46
            .AutoSize  = .F.
            .WordWrap  = .T.
            .Alignment = 0
            .BackStyle = 0
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 18
            .ForeColor = RGB(255, 255, 255)
            .Caption   = THIS.Caption
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarFiltros - Campos de filtro da apuracao (legado: filhos
    * diretos de SIGATACS - getClass/Optiongroup1/GetAbInicial/GetAbFinal/
    * GetEnInicial/GetEnFinal + Labels/Say). Posicoes Top/Left EXATAS do dump
    * (este form nao usa PageFrame, entao nao ha compensacao +29).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarFiltros()
        THIS.AddObject("lbl_4c_Label1", "Label")
        WITH THIS.lbl_4c_Label1
            .Top       = 105
            .Left      = 44
            .Width     = 70
            .Height    = 15
            .TabIndex  = 9
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Classifica" + CHR(231) + CHR(227) + "o :"
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_Classe", "TextBox")
        WITH THIS.txt_4c_Classe
            .Top               = 102
            .Left              = 122
            .Width             = 150
            .Height            = 23
            .TabIndex          = 1
            .MaxLength         = 20
            .Value             = ""
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        THIS.AddObject("lbl_4c_Label2", "Label")
        WITH THIS.lbl_4c_Label2
            .Top       = 105
            .Left      = 288
            .Width     = 50
            .Height    = 15
            .TabIndex  = 10
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Situa" + CHR(231) + CHR(227) + "o :"
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("obj_4c_Situacao", "OptionGroup")
        WITH THIS.obj_4c_Situacao
            .Top           = 101
            .Left          = 347
            .Width         = 308
            .Height        = 25
            .TabIndex      = 2
            .ButtonCount   = 3
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .BorderColor   = RGB(136, 189, 188)
            .Value         = 1
            .Visible       = .T.
        ENDWITH

        WITH THIS.obj_4c_Situacao.Buttons(1)
            .Top       = 4
            .Left      = 5
            .Width     = 78
            .Height    = 15
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Comic Sans MS"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "OSs Abertas"
            .Value     = 1
        ENDWITH

        WITH THIS.obj_4c_Situacao.Buttons(2)
            .Top       = 4
            .Left      = 98
            .Width     = 94
            .Height    = 15
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Comic Sans MS"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "OSs Encerradas"
        ENDWITH

        WITH THIS.obj_4c_Situacao.Buttons(3)
            .Top       = 4
            .Left      = 215
            .Width     = 55
            .Height    = 17
            .BackStyle = 0
            .FontName  = "Comic Sans MS"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Todas"
            .WordWrap        = .T.
        ENDWITH

        THIS.AddObject("lbl_4c_Label3", "Label")
        WITH THIS.lbl_4c_Label3
            .Top       = 132
            .Left      = 62
            .Width     = 52
            .Height    = 15
            .TabIndex  = 13
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Abertura :"
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_AbInicial", "TextBox")
        WITH THIS.txt_4c_AbInicial
            .Top               = 129
            .Left              = 122
            .Width             = 80
            .Height            = 23
            .TabIndex          = 3
            .MaxLength         = 10
            .Value             = {}
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *-- Say6 do legado: separador de 1 caractere entre as datas de
        *-- Abertura ("De ... a ..."). Width/Height explicitos (regra #23 -
        *-- AutoSize eh no-op em Label criado por AddObject).
        THIS.AddObject("lbl_4c_Say6", "Label")
        WITH THIS.lbl_4c_Say6
            .Top       = 132
            .Left      = 206
            .Width     = 27
            .Height    = 15
            .TabIndex  = 11
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = CHR(224)
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_AbFinal", "TextBox")
        WITH THIS.txt_4c_AbFinal
            .Top               = 129
            .Left              = 219
            .Width             = 80
            .Height            = 23
            .TabIndex          = 4
            .MaxLength         = 10
            .Value             = {}
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        THIS.AddObject("lbl_4c_Label4", "Label")
        WITH THIS.lbl_4c_Label4
            .Top       = 132
            .Left      = 316
            .Width     = 76
            .Height    = 15
            .TabIndex  = 14
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Encerramento :"
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_EnInicial", "TextBox")
        WITH THIS.txt_4c_EnInicial
            .Top               = 129
            .Left              = 407
            .Width             = 80
            .Height            = 23
            .TabIndex          = 5
            .MaxLength         = 10
            .Value             = {}
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *-- Say1 do legado: separador entre as datas de Encerramento
        THIS.AddObject("lbl_4c_Say1", "Label")
        WITH THIS.lbl_4c_Say1
            .Top       = 132
            .Left      = 491
            .Width     = 27
            .Height    = 15
            .TabIndex  = 12
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = CHR(224)
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_EnFinal", "TextBox")
        WITH THIS.txt_4c_EnFinal
            .Top               = 129
            .Left              = 504
            .Width             = 80
            .Height            = 23
            .TabIndex          = 6
            .MaxLength         = 10
            .Value             = {}
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *-- Legado (When de GetEnInicial/GetEnFinal): campos de Encerramento
        *-- so fazem sentido quando Situacao = Encerradas/Todas (2 ou 3)
        THIS.AjustarCamposPorSituacao()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarGrid - Grade de apuracao (legado: Grid1). ColumnCount nasce
    * em 0 - as colunas sao dinamicas (uma por subclasse com uso, calculadas
    * por THIS.this_oBusinessObject.Apurar()) e sao bindadas em CarregarDados,
    * chamado por BtnConsultarClick apos a apuracao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarGrid()
        THIS.AddObject("grd_4c_Dados", "Grid")
        WITH THIS.grd_4c_Dados
            .Top          = 160
            .Left         = 28
            .Width        = 627
            .Height       = 315
            .TabIndex     = 7
            .ColumnCount  = 0
            .FontName     = "Tahoma"
            .ForeColor    = RGB(90, 90, 90)
            .DeleteMark   = .F.
            .RecordMark   = .F.
            .HeaderHeight = 0
            .Visible      = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes - Barra de botoes (legado: Commandgroup1 - Command1
    * "Excel" / Command2 "Consulta" / CmdSair "Encerrar"). Fica sobreposta a
    * faixa do cabecalho, como no SCX original (Top=-2, Height=85 contra os
    * 80 do cnt_4c_Sombra) - por isso eh criada DEPOIS da faixa.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        WITH THIS.cmg_4c_Botoes
            .Top           = -2
            .Left          = 453
            .Width         = 235
            .Height        = 85
            .TabIndex      = 8
            .ButtonCount   = 3
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .BorderColor   = RGB(136, 189, 188)
            .Value         = 1
            .Visible       = .T.
        ENDWITH

        WITH THIS.cmg_4c_Botoes.Buttons(1)
            .TabIndex        = 2
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .WordWrap        = .T.
            .Picture         = gc_4c_CaminhoIcones + "relatorio_excel_26.jpg"
            .Caption         = "E\<xcel"
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
        ENDWITH

        WITH THIS.cmg_4c_Botoes.Buttons(2)
            .TabIndex        = 1
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .WordWrap        = .T.
            .Picture         = gc_4c_CaminhoIcones + "geral_procura_60.jpg"
            .Caption         = "Consulta"
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
        ENDWITH

        WITH THIS.cmg_4c_Botoes.Buttons(3)
            .TabIndex        = 3
            .Top             = 5
            .Left            = 155
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .WordWrap        = .T.
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .Cancel          = .T.
            .Caption         = "Encerrar"
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarCamposPorSituacao - Replica o When de GetEnInicial/GetEnFinal
    * do legado (Return InList(Thisform.Optiongroup1.Value,2,3)): os campos
    * de data de Encerramento so recebem foco quando a Situacao filtrada eh
    * "OSs Encerradas" ou "Todas". PUBLIC (chamado via BINDEVENT - regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE AjustarCamposPorSituacao()
        LOCAL loc_lHabilita
        loc_lHabilita = INLIST(THIS.obj_4c_Situacao.Value, 2, 3)

        THIS.txt_4c_EnInicial.Enabled = loc_lHabilita
        THIS.txt_4c_EnFinal.Enabled   = loc_lHabilita
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarClasseLostFocus - Lookup de Classificacao (legado: getClass.Valid
    * - Seek exato em crListaRemota; sem match, abre fwBuscaSel). PUBLIC +
    * LostFocus sem parametros (regra #47), com guarda de reentrancia (o
    * picker eh modal e redispara o proprio LostFocus - regra #37).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarClasseLostFocus()
        LOCAL loc_cClasse

        IF THIS.this_lEmLookupClasse
            RETURN
        ENDIF

        loc_cClasse = ALLTRIM(THIS.txt_4c_Classe.Value)

        IF loc_cClasse == THIS.this_cUltimoValidarClasseLostFocusValidado
            RETURN
        ENDIF

        IF EMPTY(loc_cClasse)
            THIS.this_cUltimoValidarClasseLostFocusValidado = loc_cClasse
            RETURN
        ENDIF

        THIS.this_lEmLookupClasse = .T.

        IF !THIS.this_oBusinessObject.ValidarClasse(loc_cClasse)
            THIS.AbrirLookupClasse()
        ENDIF

        THIS.this_lEmLookupClasse = .F.

        THIS.this_cUltimoValidarClasseLostFocusValidado = ALLTRIM(THIS.txt_4c_Classe.Value)
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirLookupClasse - Browse de Classificacao (legado: getClass.Valid ->
    * CreateObject('fwBuscaSel', 'crListaRemota', 'Codigos', This.Value,
    * 'Situacoes') + AddColuna(Codigos/Descs/Prazos) + Show). O helper
    * generico AbrirLookupCanonico so cobre 2 colunas - aqui o legado exibe
    * TRES (Codigos/Descs/Prazos), entao usa-se o Pattern A manual
    * (CREATEOBJECT sem parametros + mAddColuna x3), igual
    * FormMun.ValidarUFIBGES. O cursor_4c_Busca ja esta populado por
    * THIS.this_oBusinessObject.ValidarClasse() -> BuscarClasses() com a
    * lista COMPLETA de classificacoes (o legado nao filtra por prefixo:
    * sempre carrega Select Distinct Codigos, Descs, Prazos From SigCdSCl).
    * Sem selecao (ESC no legado: This.Value = Iif(Lastkey()=27,'',...)) o
    * campo digitado invalido eh ZERADO, nao mantido.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirLookupClasse()
        LOCAL loc_oBusca, loc_cCursor
        loc_cCursor = THIS.this_oBusinessObject.this_cCursorBusca

        IF !USED(loc_cCursor)
            RETURN
        ENDIF

        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")

        IF VARTYPE(loc_oBusca) = "O"
            loc_oBusca.this_cCursorDestino = loc_cCursor
            loc_oBusca.this_cTitulo        = "Sele" + CHR(231) + CHR(227) + "o de Classifica" + CHR(231) + CHR(227) + "o"
            loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
            loc_oBusca.mAddColuna("descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
            loc_oBusca.mAddColuna("prazos",  "99999", "Prazo")
            loc_oBusca.Show()

            IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
                SELECT (loc_cCursor)
                THIS.txt_4c_Classe.Value = ALLTRIM(codigos)
            ELSE
                THIS.txt_4c_Classe.Value = ""
            ENDIF

            loc_oBusca.Release()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDados - Rebinda grd_4c_Dados apos THIS.this_oBusinessObject.
    * Apurar() preencher cursor_4c_Dados. Transcricao literal do bloco de
    * configuracao de colunas do legado (Commandgroup1.Command2.Click): 7
    * colunas fixas + 1 coluna por subclasse com uso (cursor_4c_SubClas.Sel=1)
    * + coluna Total. Column.Width vai por ULTIMO (Problema 48/#41 - RecordSource
    * reseta largura/cabecalho das colunas).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDados()
        LOCAL loc_oGrid, loc_oBO, loc_cCampoDin, loc_cColuna, loc_nColAtual, loc_nColTotal

        loc_oGrid = THIS.grd_4c_Dados
        loc_oBO   = THIS.this_oBusinessObject

        *-- Legado: "ThisForm.LockScreen = .t." envolve todo o rebind da grade
        *-- (ColumnCount + RecordSource + ControlSource/Width de cada coluna),
        *-- que aqui pode passar de 10 colunas. Liberado no fim do metodo.
        THIS.LockScreen = .T.

        *-- this_nColunasGrade so eh calculado dentro de Apurar() (depende de
        *-- SQL real). Chamando CarregarDados() antes disso (ou sem sucesso
        *-- na apuracao) ele vem 0 - sem este piso, ColumnCount = 0 derruba
        *-- as 7 colunas fixas abaixo com "Unknown member COLUMN1".
        loc_nColTotal = loc_oBO.this_nColunasGrade
        IF loc_nColTotal < 8
            loc_nColTotal = 8
        ENDIF

        loc_oGrid.RecordSource = ""
        loc_oGrid.ColumnCount  = loc_nColTotal
        loc_oGrid.RecordSource = loc_oBO.this_cCursorDados

        WITH loc_oGrid
            .HeaderHeight          = 0

            .Column1.ControlSource = loc_oBO.this_cCursorDados + ".Numos"
            .Column1.Movable       = .F.
            .Column1.Resizable     = .F.
            .Column1.Width         = 60

            .Column2.ControlSource = loc_oBO.this_cCursorDados + ".DtAberts"
            .Column2.Movable       = .F.
            .Column2.Resizable     = .F.
            .Column2.Width         = 70

            .Column3.ControlSource = loc_oBO.this_cCursorDados + ".Atendent"
            .Column3.Movable       = .F.
            .Column3.Resizable     = .F.
            .Column3.Width         = 70

            .Column4.ControlSource = loc_oBO.this_cCursorDados + ".DtEncs"
            .Column4.Movable       = .F.
            .Column4.Resizable     = .F.
            .Column4.Width         = 70

            .Column5.ControlSource = loc_oBO.this_cCursorDados + ".UsuarEncs"
            .Column5.Movable       = .F.
            .Column5.Resizable     = .F.
            .Column5.Width         = 70

            .Column6.ControlSource = loc_oBO.this_cCursorDados + ".Dias"
            .Column6.Movable       = .F.
            .Column6.Resizable     = .F.
            .Column6.Width         = 45

            .Column7.ControlSource = loc_oBO.this_cCursorDados + ".TAberts"
            .Column7.Movable       = .F.
            .Column7.Resizable     = .F.
            .Column7.Width         = 75
        ENDWITH

        *-- Colunas dinamicas: uma por subclasse com uso (cursor_4c_SubClas.Sel=1)
        loc_nColAtual = 8
        IF USED(loc_oBO.this_cCursorSubClas)
            SELECT (loc_oBO.this_cCursorSubClas)
            GO TOP
            SCAN
                IF Sel = 1
                    loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nColAtual - 7))
                    loc_cColuna   = "loc_oGrid.Column" + ALLTRIM(STR(loc_nColAtual))

                    STORE loc_oBO.this_cCursorDados + "." + loc_cCampoDin TO (loc_cColuna + ".ControlSource")
                    STORE 2                                           TO (loc_cColuna + ".Alignment")
                    STORE .F.                                         TO (loc_cColuna + ".Movable")
                    STORE .F.                                         TO (loc_cColuna + ".Resizable")
                    STORE LEN(ALLTRIM(csubclas)) * 7 + 25             TO (loc_cColuna + ".Width")

                    loc_nColAtual = loc_nColAtual + 1
                ENDIF
            ENDSCAN
        ENDIF

        *-- Ultima coluna: Total Geral (legado: lcColumn na posicao lnSubc final)
        loc_cColuna = "loc_oGrid.Column" + ALLTRIM(STR(loc_nColAtual))
        STORE loc_oBO.this_cCursorDados + ".Total"      TO (loc_cColuna + ".ControlSource")
        STORE 2                                        TO (loc_cColuna + ".Alignment")
        STORE .F.                                      TO (loc_cColuna + ".Movable")
        STORE .F.                                      TO (loc_cColuna + ".Resizable")
        STORE 85                                       TO (loc_cColuna + ".Width")

        GO TOP IN (loc_oBO.this_cCursorDados)
        loc_oGrid.Refresh()

        *-- Legado: "ThisForm.LockScreen = .f." eh a ultima instrucao do
        *-- Command2.Click, depois de toda a reconfiguracao das colunas.
        THIS.LockScreen = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnExcelClick - legado: Commandgroup1.Command1.Click ("Excel").
    * PUBLIC (BINDEVENT - regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnExcelClick()
        LOCAL loc_cArquivo

        IF !USED(THIS.this_oBusinessObject.this_cCursorDados)
            MsgAviso("N" + CHR(227) + "o h" + CHR(225) + " nenhum dado selecionado!", ;
                     "Aten" + CHR(231) + CHR(227) + "o")
            RETURN
        ENDIF

        loc_cArquivo = PUTFILE("Nome da Planilha", "", "XLS;TXT")

        IF EMPTY(loc_cArquivo)
            RETURN
        ENDIF

        IF THIS.this_oBusinessObject.ExportarExcel(loc_cArquivo)
            MsgInfo("Planilha Gerada Com Sucesso.", "Confirmar")
        ELSE
            MsgErro(THIS.this_oBusinessObject.this_cMensagemErro, "Erro ao Exportar")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnConsultarClick - legado: Commandgroup1.Command2.Click ("Consulta").
    * A propria Apurar() exibe MsgAviso/MsgErro em todo caminho de falha
    * (regra #20/#9) - o form nao precisa de ELSE.
    *--------------------------------------------------------------------------
    PROCEDURE BtnConsultarClick()
        THIS.FormParaBO()

        *-- Legado: a 1a instrucao do Command2.Click eh
        *-- "ThisForm.Grid1.RecordSource = ''" - solta a grade ANTES de a
        *-- apuracao fechar/recriar o cursor que ela exibe (Apurar() faz
        *-- USE IN no this_cCursorDados). CarregarDados() refaz o bind
        *-- completo depois. Sem isto a 2a consulta derruba o alias com a
        *-- grade ainda ligada nele.
        THIS.grd_4c_Dados.RecordSource = ""

        IF THIS.this_oBusinessObject.Apurar()
            THIS.CarregarDados()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - legado: Commandgroup1.CmdSair.Click ("Release Windows")
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * TornarControlesVisiveis - Torna visiveis os controles criados via
    * AddObject (que nascem com Visible = .F.), recursivamente.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oControl, loc_nP

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oControl = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oControl) = "O"
                IF PEMSTATUS(loc_oControl, "Visible", 5)
                    loc_oControl.Visible = .T.
                ENDIF

                IF UPPER(loc_oControl.BaseClass) = "PAGEFRAME"
                    FOR loc_nP = 1 TO loc_oControl.PageCount
                        THIS.TornarControlesVisiveis(loc_oControl.Pages(loc_nP))
                    ENDFOR
                ENDIF

                IF PEMSTATUS(loc_oControl, "ControlCount", 5)
                    IF loc_oControl.ControlCount > 0
                        THIS.TornarControlesVisiveis(loc_oControl)
                    ENDIF
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Transfere dados dos filtros do Form para o Business Object
    *--------------------------------------------------------------------------
    PROCEDURE FormParaBO()
        WITH THIS.this_oBusinessObject
            .this_cClasse    = ALLTRIM(THIS.txt_4c_Classe.Value)
            .this_nSituacao  = THIS.obj_4c_Situacao.Value
            .this_dAbInicial = THIS.txt_4c_AbInicial.Value
            .this_dAbFinal   = THIS.txt_4c_AbFinal.Value
            .this_dEnInicial = THIS.txt_4c_EnInicial.Value
            .this_dEnFinal   = THIS.txt_4c_EnFinal.Value
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - Transfere dados do Business Object para os filtros do Form
    *--------------------------------------------------------------------------
    PROCEDURE BOParaForm()
        WITH THIS.this_oBusinessObject
            THIS.txt_4c_Classe.Value    = .this_cClasse
            THIS.obj_4c_Situacao.Value  = .this_nSituacao
            THIS.txt_4c_AbInicial.Value = .this_dAbInicial
            THIS.txt_4c_AbFinal.Value   = .this_dAbFinal
            THIS.txt_4c_EnInicial.Value = .this_dEnInicial
            THIS.txt_4c_EnFinal.Value   = .this_dEnFinal
        ENDWITH

        THIS.AjustarCamposPorSituacao()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Fecha os cursores proprios desta tela antes de repassar a
    * destruicao para FormBase.Destroy (restauracao do menu - regra #29/#58)
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF
        IF USED("cursor_4c_DadosTmp")
            USE IN cursor_4c_DadosTmp
        ENDIF
        IF USED("cursor_4c_Apuracao")
            USE IN cursor_4c_Apuracao
        ENDIF
        IF USED("cursor_4c_SubClas")
            USE IN cursor_4c_SubClas
        ENDIF
        IF USED("cursor_4c_Os")
            USE IN cursor_4c_Os
        ENDIF
        IF USED("cursor_4c_OsItens")
            USE IN cursor_4c_OsItens
        ENDIF
        IF USED("cursor_4c_Busca")
            USE IN cursor_4c_Busca
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigAtAcsBO.prg):
*==============================================================================
* SIGATACSBO.PRG
* Business Object para Acompanhamento do Sac
* Origem legada: SigAtAcs.SCX (form generico - OPERACIONAL)
* Tipo: OPERACIONAL (consulta/apuracao de tempos de atendimento de O.S. do Sac)
* Herda de BusinessBase
*
* Tabelas envolvidas (nomes EXATOS do schema - PILAR 2):
*   SigCdSOs  Ordens de servico do Sac   (chave numos)
*   SigCdSOi  Itens/atendimentos da O.S. (numos + dtatends + hratends)
*   SigCdSCl  Classificacoes/subclasses  (codigos + csubclas)
*
* Propriedades e Init(). A carga e a apuracao usam os cursores declarados
* abaixo, que reproduzem os cursores do Init/Click do SCX legado.
*==============================================================================

DEFINE CLASS SigAtAcsBO AS BusinessBase

    *==========================================================================
    * PROPRIEDADES DE IDENTIFICACAO DA ENTIDADE
    *==========================================================================
    this_cTabela          = "SigCdSOs"      && Tabela principal (O.S. do Sac)
    this_cCampoChave      = "numos"         && PK de SigCdSOs - numeric(10,0)

    *-- Tabelas auxiliares usadas na apuracao (legado: crSigCdSOi / crSigCdSCl)
    this_cTabelaItens     = "SigCdSOi"      && Itens de atendimento da O.S.
    this_cTabelaClasses   = "SigCdSCl"      && Classificacoes e subclasses

    *==========================================================================
    * PROPRIEDADES DE FILTRO (espelham os controles da tela)
    *   getClass       -> this_cClasse     (SigCdSCl.codigos / SigCdSOs.class)
    *   Optiongroup1   -> this_nSituacao   (indice 1-based do OptionGroup)
    *   GetAbInicial   -> this_dAbInicial  (legado: GetAbInicial.Value = Ctod(""))
    *   GetAbFinal     -> this_dAbFinal
    *   GetEnInicial   -> this_dEnInicial
    *   GetEnFinal     -> this_dEnFinal
    *==========================================================================
    this_cClasse          = ""              && Classificacao - char(20)

    *-- OptionGroup de 3 botoes, com Value = 1 no SCX legado.
    *-- O valor eh o INDICE do botao marcado (1-based), nunca logico:
    *--   1 = OSs Abertas / 2 = OSs Encerradas / 3 = Todas
    this_nSituacao        = 1

    this_dAbInicial       = {}              && Abertura - data inicial
    this_dAbFinal         = {}              && Abertura - data final
    this_dEnInicial       = {}              && Encerramento - data inicial
    this_dEnFinal         = {}              && Encerramento - data final

    *==========================================================================
    * PROPRIEDADES DE DESCRICAO DO LOOKUP DE CLASSIFICACAO
    *   Browse legado (fwBuscaSel) exibe Codigos / Descs / Prazos de SigCdSCl
    *==========================================================================
    this_cDescClasse      = ""              && SigCdSCl.descs  - char(40)
    this_nPrazoClasse     = 0               && SigCdSCl.prazos - numeric(3,0)

    *==========================================================================
    * NOMES DOS CURSORES (PILAR 3 - nomes novos, cursor_4c_*)
    *   crSigCdSCl    -> cursor_4c_SubClas    subclasses + flag de selecao
    *   crSigCdSOs    -> cursor_4c_Os         O.S. selecionadas pelo filtro
    *   crSigCdSOi    -> cursor_4c_OsItens    atendimentos de uma O.S.
    *   TmpSacOs      -> cursor_4c_Apuracao   apuracao NUMERICA (minutos)
    *   TmpSacOsN     -> cursor_4c_Dados      grade exibida (colunas CHAR)
    *   crListaRemota -> cursor_4c_Busca      lookup de classificacao
    *==========================================================================
    this_cCursorDados     = "cursor_4c_Dados"
    this_cCursorApuracao  = "cursor_4c_Apuracao"
    this_cCursorSubClas   = "cursor_4c_SubClas"
    this_cCursorOs        = "cursor_4c_Os"
    this_cCursorOsItens   = "cursor_4c_OsItens"
    this_cCursorBusca     = "cursor_4c_Busca"
    this_cCursorTemp      = "cursor_4c_DadosTmp"

    *==========================================================================
    * ESTRUTURAS DINAMICAS DOS CURSORES DE APURACAO
    * O legado monta a lista de campos em tempo de execucao (lcCampos/lcCampo1),
    * porque o numero de colunas de subclasse depende da classificacao escolhida.
    *==========================================================================
    this_cEstruturaApuracao = ""            && legado: lcCampos (campos numericos)
    this_cEstruturaGrade    = ""            && legado: lcCampo1 (campos char)

    *==========================================================================
    * CONTADORES E TOTALIZADORES DA APURACAO
    *   lnSubc    -> this_nQtdSubClas         subclasses da classificacao
    *   lnSub1    -> this_nQtdSubClasUsadas   subclasses com tempo > 0 (exibidas)
    *   lnTotDias -> this_nTotalDias          soma dos dias entre abertura e encerramento
    *   lnTotGer  -> this_nTotalGeral         soma geral de minutos
    *==========================================================================
    this_nQtdSubClas        = 0
    this_nQtdSubClasUsadas  = 0
    this_nTotalDias         = 0
    this_nTotalGeral        = 0
    this_nQtdOs             = 0             && O.S. apuradas (sem linhas de total)
    this_nColunasGrade      = 0             && ColumnCount da grade: subclasses + 8

    *==========================================================================
    * DETALHE DA O.S. CORRENTE (mapeado por CarregarDoCursor a partir de
    * cursor_4c_Os - SigCdSOs). Usado quando o Form exibe o detalhe de uma
    * O.S. selecionada na grade de apuracao.
    *==========================================================================
    this_nOsNumOs      = 0
    this_cOsClasse     = ""
    this_dOsDtAberts   = {}
    this_cOsHrAberts   = ""
    this_cOsAtends     = ""
    this_dOsDtEncs     = {}
    this_cOsHrEncs     = ""
    this_cOsAtdEncs    = ""

    *==========================================================================
    * INIT - Construtor
    * Nao pode retornar .F. em condicao normal: Init do BO devolvendo falso
    * mata a instanciacao do form inteiro.
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            DODEFAULT()

            *-- Identificacao da entidade (nomes EXATOS do schema)
            THIS.this_cTabela        = "SigCdSOs"
            THIS.this_cCampoChave    = "numos"
            THIS.this_cTabelaItens   = "SigCdSOi"
            THIS.this_cTabelaClasses = "SigCdSCl"

            *-- Cursores usados pela apuracao e pela grade
            THIS.this_cCursorDados    = "cursor_4c_Dados"
            THIS.this_cCursorApuracao = "cursor_4c_Apuracao"
            THIS.this_cCursorSubClas  = "cursor_4c_SubClas"
            THIS.this_cCursorOs       = "cursor_4c_Os"
            THIS.this_cCursorOsItens  = "cursor_4c_OsItens"
            THIS.this_cCursorBusca    = "cursor_4c_Busca"
            THIS.this_cCursorTemp     = "cursor_4c_DadosTmp"

            *-- Filtros nascem vazios, como no Init legado
            *-- (GetAbInicial/GetAbFinal/GetEnInicial/GetEnFinal recebem Ctod(""))
            THIS.this_cClasse      = ""
            THIS.this_nSituacao    = 1
            THIS.this_dAbInicial   = {}
            THIS.this_dAbFinal     = {}
            THIS.this_dEnInicial   = {}
            THIS.this_dEnFinal     = {}

            THIS.this_cDescClasse  = ""
            THIS.this_nPrazoClasse = 0

            *-- Detalhe de O.S. corrente (preenchido por CarregarDoCursor)
            THIS.this_nOsNumOs    = 0
            THIS.this_cOsClasse   = ""
            THIS.this_dOsDtAberts = {}
            THIS.this_cOsHrAberts = ""
            THIS.this_cOsAtends   = ""
            THIS.this_dOsDtEncs   = {}
            THIS.this_cOsHrEncs   = ""
            THIS.this_cOsAtdEncs  = ""

            *-- Estruturas dinamicas e totalizadores zerados
            THIS.this_cEstruturaApuracao = ""
            THIS.this_cEstruturaGrade    = ""
            THIS.this_nQtdSubClas        = 0
            THIS.this_nQtdSubClasUsadas  = 0
            THIS.this_nTotalDias         = 0
            THIS.this_nTotalGeral        = 0
            THIS.this_nQtdOs             = 0
            THIS.this_nColunasGrade      = 0

            *-- Tela de consulta: nao entra em modo de edicao de registro
            THIS.this_lEmEdicao       = .F.
            THIS.this_lNovoRegistro   = .F.
            THIS.this_lDadosAlterados = .F.
            THIS.this_cMensagemErro   = ""
            THIS.this_lErroExibido    = .F.

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro("Erro ao inicializar SigAtAcsBO:" + CHR(13) + ;
                    loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
            THIS.this_lErroExibido = .T.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BO SOMENTE-LEITURA: o legado (Commandgroup1.Click) nunca grava em
    * SigCdSOs/SigCdSOi/SigCdSCl - toda escrita do SCX eh "Replace ... In"
    * sobre os cursores LOCAIS TmpSacOs/TmpSacOsN (aqui cursor_4c_Apuracao/
    * cursor_4c_Dados), nunca TABLEUPDATE nem .AddCursor remoto. Por isso
    * Inserir()/Atualizar()/ExecutarExclusao() nao sao sobrescritos aqui: o
    * comportamento padrao herdado de BusinessBase ja eh o correto.
    *==========================================================================

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Mapeia o registro corrente de cursor_4c_Os
    * (SigCdSOs) para as propriedades this_nOs*/this_cOs*/this_dOs*. Usado
    * quando o Form exibe o detalhe de uma O.S. selecionada na grade.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF !EMPTY(par_cAliasCursor) AND USED(par_cAliasCursor) AND !EOF(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_nOsNumOs    = NVL(numos, 0)
            THIS.this_cOsClasse   = TratarNulo(class, "C")
            THIS.this_dOsDtAberts = IIF(!EMPTY(dtaberts), TTOD(dtaberts), {})
            THIS.this_cOsHrAberts = TratarNulo(hraberts, "C")
            THIS.this_cOsAtends   = TratarNulo(atends, "C")
            THIS.this_dOsDtEncs   = IIF(!EMPTY(dtencs), TTOD(dtencs), {})
            THIS.this_cOsHrEncs   = TratarNulo(hrencs, "C")
            THIS.this_cOsAtdEncs  = TratarNulo(atdencs, "C")
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Chave da O.S. atualmente mapeada por
    * CarregarDoCursor (SigCdSOs.numos)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN TRANSFORM(THIS.this_nOsNumOs)
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarClasses - Carrega cursor_4c_Busca com as classificacoes
    * distintas de SigCdSCl.
    * Legado (getClass.Valid):
    *   Select Distinct Codigos, Descs, Prazos From SigCdSCl
    *   Order By Codigos, Descs, Prazos
    *--------------------------------------------------------------------------
    FUNCTION BuscarClasses()
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        TRY
            IF USED(THIS.this_cCursorBusca)
                USE IN (THIS.this_cCursorBusca)
            ENDIF

            loc_cSQL = "SELECT DISTINCT codigos, descs, prazos FROM SigCdScl" + ;
                       " ORDER BY codigos, descs, prazos"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorBusca)

            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao buscar classifica" + CHR(231) + CHR(245) + "es:" + ;
                    CHR(13) + CapturarErroSQL()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro SQL")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * ValidarClasse - Confere se a classificacao digitada existe em
    * SigCdSCl (legado: getClass.Valid -> Seek(This.Value, 'crListaRemota',
    * 'Codigos')). Em caso de match exato, preenche this_cDescClasse /
    * this_nPrazoClasse. Nao abre o picker - isso fica no Form.
    *--------------------------------------------------------------------------
    FUNCTION ValidarClasse(par_cClasse)
        LOCAL loc_lAchou
        loc_lAchou = .F.

        THIS.this_cDescClasse  = ""
        THIS.this_nPrazoClasse = 0

        IF EMPTY(par_cClasse)
            RETURN .F.
        ENDIF

        IF !THIS.BuscarClasses()
            RETURN .F.
        ENDIF

        IF USED(THIS.this_cCursorBusca)
            SELECT (THIS.this_cCursorBusca)
            LOCATE FOR ALLTRIM(UPPER(codigos)) == ALLTRIM(UPPER(par_cClasse))
            IF FOUND()
                THIS.this_cDescClasse  = TratarNulo(descs, "C")
                THIS.this_nPrazoClasse = NVL(prazos, 0)
                loc_lAchou = .T.
            ENDIF
        ENDIF

        RETURN loc_lAchou
    ENDFUNC

    *--------------------------------------------------------------------------
    * TransMtoH - Converte minutos (podem ser negativos) para o formato
    * "NNND HH:MM:SS" exibido na grade. Transcricao literal da PROCEDURE
    * transmtoh do SCX legado (THIS.pMinutos -> par_nMinutos).
    *--------------------------------------------------------------------------
    FUNCTION TransMtoH(par_nMinutos)
        LOCAL loc_cHoras, loc_nSegundos, loc_nMinRound, loc_nDifMin
        LOCAL loc_nDifMina, loc_nMinRounda, loc_nMinutosa
        LOCAL loc_cTMinutos, loc_cTHoras, loc_nDias, loc_nHoras

        IF par_nMinutos = 0
            loc_cHoras = "000:00:00"
        ELSE
            loc_nSegundos = INT((par_nMinutos - INT(par_nMinutos)) * 60)

            IF par_nMinutos < 0
                loc_nMinRound = ROUND(par_nMinutos / 60 + 0.5, 0)
            ELSE
                loc_nMinRound = ROUND(par_nMinutos / 60 - 0.5, 0)
            ENDIF

            loc_nDifMin = par_nMinutos - loc_nMinRound * 60

            IF loc_nDifMin < 0 OR loc_nMinRound < 0

                loc_nDifMina   = loc_nDifMin
                loc_nMinRounda = loc_nMinRound

                IF loc_nDifMina < 0
                    loc_nDifMina = loc_nDifMina * (-1)
                ENDIF

                IF loc_nMinRounda < 0
                    loc_nMinRounda = (-1) * loc_nMinRounda
                ENDIF

                loc_nMinutosa = par_nMinutos
                IF par_nMinutos < 0
                    loc_nMinutosa = par_nMinutos * -1
                ENDIF

                IF loc_nDifMin > -10
                    IF loc_nMinutosa >= 600 OR loc_nMinRound >= -10
                        loc_cHoras = "-" + PADL(ALLTRIM(STR(loc_nMinRounda, 2)), 3, "0") + ":0" + STR(loc_nDifMina, 1)
                    ELSE
                        loc_cHoras = "-" + STR(loc_nMinRounda, 1) + ":0" + STR(loc_nDifMina, 1)
                    ENDIF
                ELSE
                    IF loc_nMinutosa >= 600 OR loc_nMinRound >= -10
                        loc_cHoras = "-" + PADL(ALLTRIM(STR(loc_nMinRounda, 2)), 3, "0") + ":" + STR(loc_nDifMina, 2)
                    ELSE
                        loc_cHoras = "-" + STR(loc_nMinRounda, 1) + ":" + STR(loc_nDifMina, 2)
                    ENDIF
                ENDIF

            ELSE
                loc_cTMinutos = TRANSFORM(loc_nDifMin, "@L 99")
                loc_cTHoras   = TRANSFORM(loc_nMinRound, "@L 9999")

                IF par_nMinutos < 60000
                    loc_cTHoras = TRANSFORM(loc_nMinRound, "@L 999")
                ENDIF

                loc_cHoras = loc_cTHoras + ":" + loc_cTMinutos
            ENDIF

            loc_cHoras = loc_cHoras + ":" + TRANSFORM(loc_nSegundos, "@L 99")
        ENDIF

        loc_nDias  = INT(VAL(LEFT(loc_cHoras, AT(":", loc_cHoras) - 1)) / 24)
        loc_nHoras = VAL(LEFT(loc_cHoras, AT(":", loc_cHoras) - 1)) - (loc_nDias * 24)
        loc_cHoras = TRANSFORM(loc_nDias, "@L 999") + "D " + TRANSFORM(loc_nHoras, "@L 99") + ;
            SUBSTR(loc_cHoras, AT(":", loc_cHoras))

        RETURN loc_cHoras
    ENDFUNC

    *--------------------------------------------------------------------------
    * Apurar - Replica Commandgroup1.Command2.Click do SCX legado ("Consulta").
    * Monta cursor_4c_SubClas (subclasses da classificacao), cursor_4c_Os
    * (O.S. do periodo/situacao filtrados), acumula o tempo gasto em cada
    * subclasse por O.S. (cursor_4c_Apuracao, numerico) e gera a grade de
    * exibicao formatada em "NNND HH:MM:SS" (cursor_4c_Dados, char).
    *--------------------------------------------------------------------------
    FUNCTION Apurar()
        LOCAL loc_lSucesso, loc_oErro, loc_lProsseguir
        LOCAL loc_dAbInis, loc_dAbFins, loc_dEnInis, loc_dEnFins
        LOCAL loc_dtAbFinsLim, loc_dtEnFinsLim
        LOCAL loc_cSQL, loc_nResultado, loc_cCampos, loc_nSubcTotal
        LOCAL loc_nPos, loc_nTotDias, loc_dDHIni, loc_dDHFim, loc_cClasseAnt
        LOCAL loc_cCampoDin, loc_cCampoDin2, loc_nRecnoCl, loc_nTotGer
        LOCAL loc_cCampo1, loc_nSub1, loc_nTotal, loc_nValorSubc
        LOCAL loc_nNumOsAtual, loc_dDtAbertsAtual, loc_cHrAbertsAtual
        LOCAL loc_cAtendsAtual, loc_dDtEncsAtual, loc_cHrEncsAtual, loc_cAtdEncsAtual
        LOCAL loc_cNumOsAtual2, loc_dDtAbertsAtual2, loc_cAtendentAtual2
        LOCAL loc_dDtEncsAtual2, loc_cUsuarEncsAtual2, loc_nDiasAtual2, loc_nTAbertsAtual2, loc_nTotalAtual2

        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        loc_dAbInis = THIS.this_dAbInicial
        loc_dAbFins = THIS.this_dAbFinal
        loc_dEnInis = THIS.this_dEnInicial
        loc_dEnFins = THIS.this_dEnFinal

        *-- Validacoes de data - transcricao literal do Command2.Click legado
        IF INLIST(THIS.this_nSituacao, 1, 3)
            IF EMPTY(loc_dAbInis)
                THIS.this_cMensagemErro = "Data Inicial Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF EMPTY(loc_dAbFins)
                THIS.this_cMensagemErro = "Data Final Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF loc_dAbInis > loc_dAbFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Abertura)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF !EMPTY(loc_dEnInis) AND !EMPTY(loc_dEnFins) AND loc_dEnInis > loc_dEnFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Encerramento)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
        ELSE
            IF EMPTY(loc_dEnInis)
                THIS.this_cMensagemErro = "Data Inicial Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF EMPTY(loc_dEnFins)
                THIS.this_cMensagemErro = "Data Final Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF loc_dEnInis > loc_dEnFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Encerramento)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF !EMPTY(loc_dAbInis) AND !EMPTY(loc_dAbFins) AND loc_dAbInis > loc_dAbFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Abertura)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
        ENDIF

        TRY
            *-- Fecha cursores de uma apuracao anterior (buffer sujo - regra #52)
            IF USED(THIS.this_cCursorSubClas)
                USE IN (THIS.this_cCursorSubClas)
            ENDIF
            IF USED(THIS.this_cCursorOs)
                USE IN (THIS.this_cCursorOs)
            ENDIF
            IF USED(THIS.this_cCursorOsItens)
                USE IN (THIS.this_cCursorOsItens)
            ENDIF
            IF USED(THIS.this_cCursorApuracao)
                USE IN (THIS.this_cCursorApuracao)
            ENDIF
            IF USED(THIS.this_cCursorDados)
                USE IN (THIS.this_cCursorDados)
            ENDIF

            *-- 1) Subclasses da classificacao (legado: lcQrySacCl)
            loc_cSQL = "SELECT csubclas, 0 AS Sel FROM SigCdScl" + ;
                       " WHERE codigos = " + EscaparSQL(THIS.this_cClasse) + ;
                       " ORDER BY csubclas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorSubClas)

            loc_lProsseguir = (loc_nResultado >= 0)
            IF !loc_lProsseguir
                THIS.this_cMensagemErro = "Erro ao consultar subclasses:" + CHR(13) + CapturarErroSQL()
            ENDIF

            IF loc_lProsseguir
                *-- 2) Estrutura dinamica do cursor numerico de apuracao
                *--    (legado: lcCampos - uma coluna por subclasse)
                loc_cCampos = "NumOs c(40), DtAberts D, Atendent c(10), DtEncs D, " + ;
                              "UsuarEncs c(10), Dias n(5,2), TAberts n(12,2),"

                loc_nSubcTotal = 0
                SELECT (THIS.this_cCursorSubClas)
                GO TOP
                SCAN
                    loc_nSubcTotal = loc_nSubcTotal + 1
                    loc_cCampos = loc_cCampos + "cSubClas" + ALLTRIM(STR(loc_nSubcTotal)) + " n(10,2), "
                ENDSCAN
                loc_cCampos = loc_cCampos + " Total n(12,2)"

                THIS.this_cEstruturaApuracao = loc_cCampos
                THIS.this_nQtdSubClas        = loc_nSubcTotal

                CREATE CURSOR (THIS.this_cCursorApuracao) (&loc_cCampos)

                *-- Acumuladores: linha 1 = tempo "em aberto" (antes da 1a
                *-- classificacao); linha N+1 = tempo total na subclasse N
                LOCAL ARRAY loc_aTotais[1]
                DIMENSION loc_aTotais[loc_nSubcTotal + 1, 2]
                FOR loc_nPos = 1 TO ALEN(loc_aTotais, 1)
                    loc_aTotais[loc_nPos, 1] = 0
                    loc_aTotais[loc_nPos, 2] = 0
                ENDFOR
                loc_nTotDias = 0

                *-- 3) O.S. do periodo/situacao filtrados (legado: lcQrySacOs)
                IF INLIST(THIS.this_nSituacao, 1, 3)
                    loc_dtAbFinsLim = CTOT(DTOC(loc_dAbFins) + " 23:59:59")
                    loc_cSQL = "SELECT * FROM SigCdSos WHERE class = " + EscaparSQL(THIS.this_cClasse) + ;
                               " AND dtaberts BETWEEN " + FormatarDataSQL(loc_dAbInis) + ;
                               " AND " + FormatarDataSQL(loc_dtAbFinsLim)
                    IF THIS.this_nSituacao = 1
                        loc_cSQL = loc_cSQL + " AND dtencs IS NULL"
                    ELSE
                        IF !EMPTY(loc_dEnInis) AND !EMPTY(loc_dEnFins)
                            loc_dtEnFinsLim = CTOT(DTOC(loc_dEnFins) + " 23:59:59")
                            loc_cSQL = loc_cSQL + " AND dtencs BETWEEN " + FormatarDataSQL(loc_dEnInis) + ;
                                       " AND " + FormatarDataSQL(loc_dtEnFinsLim)
                        ENDIF
                    ENDIF
                ELSE
                    loc_dtEnFinsLim = CTOT(DTOC(loc_dEnFins) + " 23:59:59")
                    loc_cSQL = "SELECT * FROM SigCdSos WHERE class = " + EscaparSQL(THIS.this_cClasse) + ;
                               " AND dtencs BETWEEN " + FormatarDataSQL(loc_dEnInis) + ;
                               " AND " + FormatarDataSQL(loc_dtEnFinsLim)
                    IF !EMPTY(loc_dAbInis) AND !EMPTY(loc_dAbFins)
                        loc_dtAbFinsLim = CTOT(DTOC(loc_dAbFins) + " 23:59:59")
                        loc_cSQL = loc_cSQL + " AND dtaberts BETWEEN " + FormatarDataSQL(loc_dAbInis) + ;
                                   " AND " + FormatarDataSQL(loc_dtAbFinsLim)
                    ENDIF
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorOs)

                loc_lProsseguir = (loc_nResultado >= 0)
                IF !loc_lProsseguir
                    THIS.this_cMensagemErro = "Erro ao consultar O.S.:" + CHR(13) + CapturarErroSQL()
                ENDIF
            ENDIF

            IF loc_lProsseguir
                *-- 4) Para cada O.S., busca os itens de atendimento e acumula
                *--    o tempo gasto em cada subclasse (legado: Scan principal)
                SELECT (THIS.this_cCursorOs)
                GO TOP
                SCAN
                    loc_nNumOsAtual    = numos
                    loc_dDtAbertsAtual = dtaberts
                    loc_cHrAbertsAtual = hraberts
                    loc_cAtendsAtual   = atends
                    loc_dDtEncsAtual   = dtencs
                    loc_cHrEncsAtual   = hrencs
                    loc_cAtdEncsAtual  = atdencs

                    loc_cSQL = "SELECT * FROM SigCdSoi WHERE numos = " + TRANSFORM(loc_nNumOsAtual) + ;
                               " ORDER BY numos, dtatends, hratends"
                    SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorOsItens)

                    SELECT (THIS.this_cCursorApuracao)
                    APPEND BLANK
                    REPLACE NumOs     WITH ALLTRIM(STR(loc_nNumOsAtual)), ;
                            DtAberts  WITH ConverterParaData(loc_dDtAbertsAtual), ;
                            DtEncs    WITH IIF(!EMPTY(loc_dDtEncsAtual), ConverterParaData(loc_dDtEncsAtual), {}), ;
                            Dias      WITH IIF(!EMPTY(loc_dDtEncsAtual), ConverterParaData(loc_dDtEncsAtual) - ConverterParaData(loc_dDtAbertsAtual), 0), ;
                            Atendent  WITH loc_cAtendsAtual, ;
                            UsuarEncs WITH loc_cAtdEncsAtual

                    loc_nTotDias = loc_nTotDias + IIF(!EMPTY(loc_dDtEncsAtual), ;
                        ConverterParaData(loc_dDtEncsAtual) - ConverterParaData(loc_dDtAbertsAtual), 0)

                    loc_dDHIni     = CTOT(DTOC(ConverterParaData(loc_dDtAbertsAtual)) + " " + ALLTRIM(loc_cHrAbertsAtual))
                    loc_cClasseAnt = ""

                    IF USED(THIS.this_cCursorOsItens)
                        SELECT (THIS.this_cCursorOsItens)
                        GO TOP
                        SCAN
                            IF !EMPTY(csubclas)
                                loc_dDHFim = CTOT(DTOC(TTOD(dtatends)) + " " + ALLTRIM(hratends))

                                IF EMPTY(loc_cClasseAnt)
                                    SELECT (THIS.this_cCursorApuracao)
                                    REPLACE TAberts WITH TAberts + INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                    loc_aTotais[1, 1] = loc_aTotais[1, 1] + INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                    loc_aTotais[1, 2] = loc_aTotais[1, 2] + 1
                                ELSE
                                    SELECT (THIS.this_cCursorSubClas)
                                    LOCATE FOR csubclas = loc_cClasseAnt
                                    IF FOUND()
                                        loc_nRecnoCl  = RECNO(THIS.this_cCursorSubClas)
                                        loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nRecnoCl))

                                        SELECT (THIS.this_cCursorApuracao)
                                        IF EVALUATE(loc_cCampoDin) = 0
                                            loc_aTotais[loc_nRecnoCl + 1, 2] = loc_aTotais[loc_nRecnoCl + 1, 2] + 1
                                        ENDIF
                                        REPLACE (loc_cCampoDin) WITH EVALUATE(loc_cCampoDin) + ;
                                            INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                        loc_aTotais[loc_nRecnoCl + 1, 1] = loc_aTotais[loc_nRecnoCl + 1, 1] + ;
                                            INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                    ENDIF
                                ENDIF

                                loc_cClasseAnt = csubclas
                                loc_dDHIni = loc_dDHFim
                            ENDIF
                        ENDSCAN
                    ENDIF

                    IF !EMPTY(loc_dDtEncsAtual)
                        loc_dDHFim = CTOT(DTOC(ConverterParaData(loc_dDtEncsAtual)) + " " + ALLTRIM(loc_cHrEncsAtual))

                        SELECT (THIS.this_cCursorSubClas)
                        LOCATE FOR csubclas = loc_cClasseAnt
                        IF FOUND()
                            loc_nRecnoCl  = RECNO(THIS.this_cCursorSubClas)
                            loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nRecnoCl))

                            SELECT (THIS.this_cCursorApuracao)
                            IF EVALUATE(loc_cCampoDin) = 0
                                loc_aTotais[loc_nRecnoCl + 1, 2] = loc_aTotais[loc_nRecnoCl + 1, 2] + 1
                            ENDIF
                            REPLACE (loc_cCampoDin) WITH EVALUATE(loc_cCampoDin) + ;
                                INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                            loc_aTotais[loc_nRecnoCl + 1, 1] = loc_aTotais[loc_nRecnoCl + 1, 1] + ;
                                INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                        ENDIF
                    ENDIF
                ENDSCAN

                loc_nTotGer = loc_aTotais[1, 1]

                SELECT (THIS.this_cCursorApuracao)

                IF RECCOUNT() = 0
                    THIS.this_cMensagemErro = "Nenhum Registro Selecionado!"
                    MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                *-- 5) Linhas de totais (TOTAIS / MEDIA / TOTAL OSs)
                APPEND BLANK
                REPLACE NumOs WITH "TOTAIS", ;
                        Dias WITH loc_nTotDias, ;
                        TAberts WITH loc_aTotais[1, 1]

                FOR loc_nPos = 1 TO ALEN(loc_aTotais, 1) - 1
                    loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nPos))
                    REPLACE (loc_cCampoDin) WITH loc_aTotais[loc_nPos + 1, 1]
                    loc_nTotGer = loc_nTotGer + loc_aTotais[loc_nPos + 1, 1]
                ENDFOR
                REPLACE Total WITH loc_nTotGer

                APPEND BLANK
                REPLACE NumOs WITH "MEDIA", ;
                        TAberts WITH loc_aTotais[1, 1] / loc_aTotais[1, 2]

                FOR loc_nPos = 1 TO ALEN(loc_aTotais, 1) - 1
                    loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nPos))
                    REPLACE (loc_cCampoDin) WITH IIF(loc_aTotais[loc_nPos + 1, 2] = 0, 0, ;
                        loc_aTotais[loc_nPos + 1, 1] / loc_aTotais[loc_nPos + 1, 2])
                ENDFOR
                REPLACE Total WITH loc_nTotGer / (RECCOUNT() - 2)

                APPEND BLANK
                REPLACE NumOs WITH "TOTAL OSs", ;
                        Dias WITH RECCOUNT() - 3

                THIS.this_nQtdOs = RECCOUNT() - 3

                GO TOP

                *-- 6) Estrutura dinamica do cursor de exibicao (CHAR) - soh
                *--    as subclasses com uso (legado: lcCampo1 + Sel)
                loc_cCampo1 = "NumOs c(40), DtAberts c(12), Atendent c(10), DtEncs c(12), " + ;
                              "UsuarEncs c(10), Dias c(6), TAberts c(13),"

                loc_nSub1 = 0

                SELECT (THIS.this_cCursorSubClas)
                GO TOP
                SCAN
                    loc_nRecnoCl  = RECNO(THIS.this_cCursorSubClas)
                    loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nRecnoCl))

                    loc_nTotal = 0
                    SELECT (THIS.this_cCursorApuracao)
                    GO TOP
                    SCAN
                        IF VAL(NumOs) <> 0
                            loc_nTotal = loc_nTotal + EVALUATE(loc_cCampoDin)
                        ENDIF
                    ENDSCAN

                    IF loc_nTotal > 0
                        loc_nSub1 = loc_nSub1 + 1
                        loc_cCampo1 = loc_cCampo1 + "cSubClas" + ALLTRIM(STR(loc_nSub1)) + " c(20), "
                        SELECT (THIS.this_cCursorSubClas)
                        REPLACE Sel WITH 1
                    ENDIF
                ENDSCAN

                loc_cCampo1 = loc_cCampo1 + " Total c(20)"

                THIS.this_cEstruturaGrade   = loc_cCampo1
                THIS.this_nQtdSubClasUsadas = loc_nSub1
                THIS.this_nColunasGrade     = loc_nSub1 + 8

                CREATE CURSOR (THIS.this_cCursorDados) (&loc_cCampo1)

                SELECT (THIS.this_cCursorDados)
                APPEND BLANK
                REPLACE NumOs WITH "O.S.", ;
                        DtAberts WITH "Dt. Abertura", ;
                        Atendent WITH "Atendente", ;
                        DtEncs WITH "Dt. Encer.", ;
                        UsuarEncs WITH "Usua.Encer", ;
                        Dias WITH "Dias", ;
                        TAberts WITH "Abertura"

                loc_nSubcTotal = 0
                SELECT (THIS.this_cCursorSubClas)
                GO TOP
                SCAN
                    IF Sel = 1
                        loc_nSubcTotal = loc_nSubcTotal + 1
                        loc_cCampoDin  = "cSubClas" + ALLTRIM(STR(loc_nSubcTotal))
                        loc_cClasseAnt = csubclas
                        SELECT (THIS.this_cCursorDados)
                        REPLACE (loc_cCampoDin) WITH loc_cClasseAnt
                        SELECT (THIS.this_cCursorSubClas)
                    ENDIF
                ENDSCAN

                SELECT (THIS.this_cCursorDados)
                REPLACE Total WITH "Total Geral"

                *-- 7) Preenche uma linha da grade de exibicao por O.S./total
                SELECT (THIS.this_cCursorApuracao)
                GO TOP
                SCAN
                    loc_cNumOsAtual2      = NumOs
                    loc_dDtAbertsAtual2   = DtAberts
                    loc_cAtendentAtual2   = Atendent
                    loc_dDtEncsAtual2     = DtEncs
                    loc_cUsuarEncsAtual2  = UsuarEncs
                    loc_nDiasAtual2       = Dias
                    loc_nTAbertsAtual2    = TAberts
                    loc_nTotalAtual2      = Total

                    SELECT (THIS.this_cCursorDados)
                    APPEND BLANK
                    REPLACE NumOs     WITH loc_cNumOsAtual2, ;
                            DtAberts  WITH DTOC(loc_dDtAbertsAtual2), ;
                            Atendent  WITH loc_cAtendentAtual2, ;
                            DtEncs    WITH DTOC(loc_dDtEncsAtual2), ;
                            UsuarEncs WITH loc_cUsuarEncsAtual2, ;
                            Dias      WITH STR(loc_nDiasAtual2, 4, 2), ;
                            TAberts   WITH STR(loc_nTAbertsAtual2, 10, 2)

                    loc_nSubcTotal = 0
                    loc_nSub1      = 0
                    loc_nTotal     = 0

                    SELECT (THIS.this_cCursorSubClas)
                    GO TOP
                    SCAN
                        loc_nSubcTotal = loc_nSubcTotal + 1
                        IF Sel = 1
                            loc_nSub1 = loc_nSub1 + 1
                            loc_cCampoDin  = "cSubClas" + ALLTRIM(STR(loc_nSubcTotal))
                            loc_cCampoDin2 = "cSubClas" + ALLTRIM(STR(loc_nSub1))

                            SELECT (THIS.this_cCursorApuracao)
                            loc_nValorSubc = EVALUATE(loc_cCampoDin)
                            SELECT (THIS.this_cCursorDados)
                            REPLACE (loc_cCampoDin2) WITH THIS.TransMtoH(loc_nValorSubc)
                            loc_nTotal = loc_nTotal + loc_nValorSubc
                            SELECT (THIS.this_cCursorSubClas)
                        ENDIF
                    ENDSCAN

                    SELECT (THIS.this_cCursorDados)
                    IF UPPER(loc_cNumOsAtual2) <> "MEDIA"
                        REPLACE Total WITH THIS.TransMtoH(loc_nTotal)
                    ELSE
                        REPLACE Total WITH THIS.TransMtoH(loc_nTotalAtual2)
                    ENDIF

                    SELECT (THIS.this_cCursorApuracao)
                ENDSCAN

                SELECT (THIS.this_cCursorDados)
                GO TOP

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro ao apurar")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * ExportarExcel - Grava cursor_4c_Dados no arquivo informado (legado:
    * Commandgroup1.Command1.Click). O Form eh quem resolve o nome do
    * arquivo (PutFile) e passa o caminho completo aqui.
    *--------------------------------------------------------------------------
    FUNCTION ExportarExcel(par_cArquivo)
        LOCAL loc_lSucesso, loc_cPasta, loc_lPastaOk, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        IF EMPTY(par_cArquivo)
            RETURN .F.
        ENDIF

        IF !USED(THIS.this_cCursorDados)
            THIS.this_cMensagemErro = "N" + CHR(227) + "o h" + CHR(225) + " nenhum dado selecionado!"
            RETURN .F.
        ENDIF

        TRY
            loc_cPasta   = JUSTPATH(ALLTRIM(par_cArquivo))
            loc_lPastaOk = .T.

            IF !EMPTY(loc_cPasta) AND !DIRECTORY(loc_cPasta)
                MD (loc_cPasta)
                loc_lPastaOk = DIRECTORY(loc_cPasta)
            ENDIF

            IF loc_lPastaOk
                SELECT (THIS.this_cCursorDados)
                GO TOP

                IF LOWER(ALLTRIM(JUSTEXT(par_cArquivo))) == "xls"
                    COPY TO (par_cArquivo) TYPE XL5
                ELSE
                    COPY TO (par_cArquivo) DELIMITED WITH "" WITH CHARACTER ';'
                ENDIF

                IF FILE(par_cArquivo)
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Erro na Gera" + CHR(231) + CHR(227) + "o da Planilha."
                ENDIF
            ELSE
                THIS.this_cMensagemErro = "Erro na Gera" + CHR(231) + CHR(227) + "o da Planilha," + CHR(13) + ;
                    "Verificar Diret" + CHR(243) + "rio ou Planilha J" + CHR(225) + " Aberta."
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro ao exportar")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

ENDDEFINE

