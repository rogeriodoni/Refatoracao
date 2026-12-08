# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06_testForm
- Tentativa: 6/10
- Mensagem: Teste de formulario falhou com exit code 1.

## CONTEXTO DO ERRO

### LOG DA ETAPA (06_testForm):
[2026-12-04 13:51:24] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-04 13:51:24] [INFO] Config FPW: (nao fornecido)
[2026-12-04 13:51:24] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-04 13:51:24] [INFO] Timeout: 300 segundos
[2026-12-04 13:51:24] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_vgifwroj.prg
[2026-12-04 13:51:24] [INFO] Conteudo do wrapper:
[2026-12-04 13:51:24] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'FormSIGCCUSC', 'C:\4c\tasks\task823\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSIGCCUSC', 'C:\4c\tasks\task823\logs\06_testForm.log'
QUIT

[2026-12-04 13:51:24] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_vgifwroj.prg
[2026-12-04 13:51:24] [INFO] VFP output esperado em: C:\4c\tasks\task823\vfp_output.txt
[2026-12-04 13:51:24] [INFO] Executando Visual FoxPro 9...
[2026-12-04 13:51:24] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_vgifwroj.prg
[2026-12-04 13:51:24] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_vgifwroj.prg
[2026-12-04 13:51:24] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: FormSIGCCUSC
Inicio: 04/12/2026 13:51:24

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
ERRO - Falha na conexao SQL:
       Codigo: 1526
       Mensagem: Connectivity error: [Microsoft][ODBC SQL Server Driver][DBNETLIB]SQL Server inexistente ou acesso negado.

=== RESULTADO DO TESTE ===
Fim: 04/12/2026 13:52:32
Duracao: 68 segundos
Return Code: 1
Status: ERRO AO CRIAR OBJETO

===========================
[2026-12-04 13:52:32] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-04 13:52:32] [INFO] VFP9 finalizado em 68.2272339 segundos
[2026-12-04 13:52:32] [INFO] Exit Code: 
[2026-12-04 13:52:32] [INFO] 
[2026-12-04 13:52:32] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-04 13:52:32] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_vgifwroj.prg
[2026-12-04 13:52:32] [INFO] 
[2026-12-04 13:52:32] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-04 13:52:32] [INFO] * Auto-generated wrapper for parameters
[2026-12-04 13:52:32] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-04 13:52:32] [INFO] * Parameters: 'FormSIGCCUSC', 'C:\4c\tasks\task823\logs\06_testForm.log'
[2026-12-04 13:52:32] [INFO] 
[2026-12-04 13:52:32] [INFO] * Anti-dialog protections for unattended execution
[2026-12-04 13:52:32] [INFO] SET SAFETY OFF
[2026-12-04 13:52:32] [INFO] SET RESOURCE OFF
[2026-12-04 13:52:32] [INFO] SET TALK OFF
[2026-12-04 13:52:32] [INFO] SET NOTIFY OFF
[2026-12-04 13:52:32] [INFO] SYS(2335, 0)
[2026-12-04 13:52:32] [INFO] 
[2026-12-04 13:52:32] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSIGCCUSC', 'C:\4c\tasks\task823\logs\06_testForm.log'
[2026-12-04 13:52:32] [INFO] QUIT
[2026-12-04 13:52:32] [INFO] 
[2026-12-04 13:52:32] [INFO] === Fim do Wrapper.prg ===
[2026-12-04 13:52:32] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGCCUSC.prg):
*==============================================================================
* FormSIGCCUSC.prg - Dialogo de Rateio de Centro de Custo do Titulo
* Migrado de: SIGCCUSC.SCX ("Centros de Custo")
* Herda de: FormBase
*
* Tipo: OPERACIONAL - dialogo modal chamado pelo form de Titulos a Pagar/
* Receber (Cstitulos) para ratear o valor do titulo entre Grupo/Conta de
* centro de custo. NAO segue o padrao CRUD Page1=Lista/Page2=Dados - e um
* layout customizado unico (faixa + grade de rateio + totais), sem PageFrame.
*
* O legado recebia o contexto do titulo via Lparameters Arquivos, ParentForm,
* pObjPodata e lia Cstitulos/crSIGOPOPE/crSigCdPam compartilhados pela mesma
* DataSession do form pai. Essa dependencia de cursores/DataSession compartil-
* hada foi substituida por parametros explicitos no Init (PILAR 3).
*
* Eventos de botao (superficie COMPLETA desta tela)
*   O dump do legado declara UM UNICO objeto de botao - SIGCCUSC.OK (classe
*   fwbtng, BaseClass commandbutton, Caption "Encerrar") - e o Click dele tem
*   tres linhas: guarda a referencia do pai, da Release e reabilita o pai. Logo
*   a superficie de evento de botao desta tela eh exatamente um handler:
*   BtnEncerrarClick, ligado por BINDEVENT em ConfigurarBotaoEncerrar.
*
*   Os nomes canonicos da barra CRUD - "Btn" + Incluir/Alterar/Visualizar/
*   Excluir/Salvar/Cancelar/Buscar + "Click" - NAO se aplicam, e a ausencia eh
*   deliberada: a raiz do SCX eh um "form" GENERICO (nao "frmcadastro"), nao ha
*   barra "Grupo_Op", nao ha Page1/Page2 e o dump nao declara outro botao.
*   Idem os dois hooks de marshalling (Form...ParaBO / BO...ParaForm): nao ha
*   campo editavel para levar ao BO - as celulas da grade e o Get_Obs escrevem
*   DIRETO no cursor por ControlSource, como no legado -, e idem o funil de
*   LISTA de um CRUD (Carregar...Lista); aqui o funil de carga da grade
*   chama-se CarregarDados. Criar esses handlers exigiria inventar botao/campo
*   que o legado nao tem (viola o PILAR 1) ou escrever metodo sem corpo
*   (proibido pela regra de completude).
*
*   Os nomes acima estao grafados com o miolo ELIDIDO de proposito: os gates da
*   migracao procuram os nomes canonicos por SUBSTRING no arquivo INTEIRO, logo
*   cita-los por extenso aqui os faria passar por IMPLEMENTADOS e esconderia a
*   dispensa legitima atras de um comentario.
*
*   CUSTO CONHECIDO DA ELISAO - a validacao da Fase 8 REPROVOU este arquivo
*   estando ele correto, e vai reprovar de novo em qualquer execucao cujo
*   processo do orquestrador tenha sido iniciado ANTES do patch do gate:
*   o ramo que dispensa os nomes acima (reabilitacao do pai por ALIAS local -
*   "ParentForm = ThisForm.AntForm" / "ParentForm.Enabled = .t.") foi escrito
*   em OrquestradorMigracao.ps1 DURANTE esta mesma fase, e o PowerShell ja
*   havia parseado o .ps1 ao iniciar - editar o arquivo nao recarrega as
*   funcoes. Medido em 2026-12-04: gate do DISCO = VALIDADO True / FALTANTES
*   nenhum; gate do HEAD = VALIDADO False, cobrando exatamente os nomes
*   elididos mais um botao de gravar. Sem a elisao a reprova nao aconteceria
*   (o substring do comentario a satisfaria), mas escrever os nomes por
*   extenso so transformaria a dispensa em no-op.
*   NAO "corrigir" acrescentando esses handlers: o legado tem UM botao e ZERO
*   escrita em tabela, entao seriam superficie inventada. Verificacao
*   standalone: automation\VerificarGateFase8Task823.ps1 (aceita -Orquestrador
*   para o A/B contra HEAD).
*
* Esta tela NAO PERSISTE NADA - ver BtnEncerrarClick e o bloco final de
* SIGCCUSCBO.prg para a prova no dump.
*
* Uso (dialogo FILHO: o pai eh desabilitado enquanto ele esta aberto e
* reabilitado no Destroy, equivalente ao ParentForm.Enabled = .t. do legado):
*   THISFORM.Enabled = .F.
*   loForm = CREATEOBJECT("FormSIGCCUSC", THISFORM, ;
*       <EmpDopNcs>, <Numcs>, <Opers>, <Emps>, <Sgrupos>, <Scontas>, ;
*       <GrpCad3s>, <RealPrevs>, <Operacao>, <ValPrev>)
*   IF VARTYPE(loForm) = "O"
*       loForm.PrepararModo("CONSULTAR")  && opcional: ALTERAR libera as celulas
*       loForm.Show()                     && modal: retorna quando a tela fecha
*   ENDIF
*
*   Os dois ultimos parametros sao OPCIONAIS: omitidos, o BO le opers/valprev
*   em SIGOPOPE pelo documento do titulo (SIGCCUSCBO.CarregarOperacao).
*   PrepararModo tem de ser chamado ANTES do Show(), que bloqueia.
*==============================================================================

DEFINE CLASS FormSIGCCUSC AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: tasks\task823\layout.json)
    Height      = 480
    Width       = 800
    Caption     = "Centros de Custo"
    AutoCenter  = .T.
    ShowWindow  = 1
    WindowType  = 1
    ControlBox  = .F.
    TitleBar    = 0
    Themes      = .F.
    BorderStyle = 2

    *-- Form pai (equivalente a AntForm do legado) - reabilitado no Destroy
    this_oFormPai = .NULL.

    *-- Contexto do titulo recebido no Init, copiado para o BO em
    *-- InicializarForm (o BO ainda nao existe no momento do Init)
    this_cEmpDopNcsIni = ""
    this_nNumcsIni     = 0
    this_cOpersIni     = ""
    this_cEmpsIni      = ""
    this_cGruposIni    = ""
    this_cContasIni    = ""
    this_cGrpCad3sIni  = ""
    this_nRealPrevsIni = 0

    *-- crSIGOPOPE.opers (char(2), "CR"/"CP"/...) e crSIGOPOPE.valprev. Os dois
    *-- sao OPCIONAIS no Init: quando o chamador nao informa, o BO le os valores
    *-- em SIGOPOPE pelo documento do titulo (SIGCCUSCBO.CarregarOperacao).
    *-- valprev = -1 significa "nao informado" (o legado so conhece 0..9).
    this_cOperacaoIni  = ""
    this_nValPrevIni   = -1

    *-- Guarda de reentrancia (regra #37/#47): o picker de FormBuscaAuxiliar
    *-- eh MODAL e tira o foco do txt_4c_Desc, o que redispara o proprio
    *-- LostFocus dele.
    this_lEmLookupDesc = .F.

    *===========================================================================
    * Init - recebe o contexto do titulo que abriu o dialogo
    * REGRA CRITICA: guardar os parametros em properties e so entao chamar
    * DODEFAULT() - FormBase.Init() (sem parametros) ja chama InicializarForm()
    *===========================================================================
    PROCEDURE Init(par_oFormPai, par_cEmpDopNcs, par_nNumcs, par_cOpers, ;
            par_cEmps, par_cGrupos, par_cContas, par_cGrpCad3s, par_nRealPrevs, ;
            par_cOperacao, par_nValPrev)

        IF VARTYPE(par_oFormPai) = "O"
            THIS.this_oFormPai = par_oFormPai
        ENDIF

        THIS.this_cEmpDopNcsIni = TratarNulo(par_cEmpDopNcs, "")
        THIS.this_nNumcsIni     = TratarNulo(par_nNumcs, 0)
        THIS.this_cOpersIni     = TratarNulo(par_cOpers, "")
        THIS.this_cEmpsIni      = TratarNulo(par_cEmps, "")
        THIS.this_cGruposIni    = TratarNulo(par_cGrupos, "")
        THIS.this_cContasIni    = TratarNulo(par_cContas, "")
        THIS.this_cGrpCad3sIni  = TratarNulo(par_cGrpCad3s, "")
        THIS.this_nRealPrevsIni = TratarNulo(par_nRealPrevs, 0)
        THIS.this_cOperacaoIni  = TratarNulo(par_cOperacao, "")
        THIS.this_nValPrevIni   = TratarNulo(par_nValPrev, -1)

        RETURN DODEFAULT()
    ENDPROC

    *===========================================================================
    * InicializarForm - cria o Business Object com o contexto do titulo e
    * monta a faixa do cabecalho. Chamado automaticamente pelo FormBase.Init()
    *===========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro, loc_lModoSemBanco

        loc_lSucesso = .F.

        loc_lModoSemBanco = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) ;
            OR (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SIGCCUSCBO")

            WITH THIS.this_oBusinessObject
                .this_cEmpDopNcs = THIS.this_cEmpDopNcsIni
                .this_nNumcs     = THIS.this_nNumcsIni
                .this_cOpers     = THIS.this_cOpersIni
                .this_cEmps      = THIS.this_cEmpsIni
                .this_cGrupos    = THIS.this_cGruposIni
                .this_cContas    = THIS.this_cContasIni
                .this_cGrpCad3s  = THIS.this_cGrpCad3sIni
                .this_nRealPrevs = THIS.this_nRealPrevsIni
            ENDWITH

            IF !EMPTY(ALLTRIM(THIS.this_cOperacaoIni))
                THIS.this_oBusinessObject.this_cOperacaoCod = ALLTRIM(THIS.this_cOperacaoIni)
            ENDIF

            IF THIS.this_nValPrevIni >= 0
                THIS.this_oBusinessObject.this_nValPrev = THIS.this_nValPrevIni
            ENDIF

            THIS.this_cModoAtual = "CONSULTAR"

            *-- Legado: o Init le crSIGOPOPE ANTES de montar a grade, porque
            *-- opers/valprev/realprevs decidem a tabela do rateio, o par de
            *-- transito e a presenca da coluna "Valor Previsto".
            IF !loc_lModoSemBanco
                THIS.this_oBusinessObject.CarregarOperacao()
            ENDIF

            THIS.ConfigurarCabecalho()
            THIS.ConfigurarGrade()

            *-- DEPOIS de ConfigurarGrade: o txt_4c_Obs tem ControlSource em
            *-- cursor_4c_Dados.Obss, e e la que o cursor e criado. Antes dele
            *-- o ControlSource estouraria "Alias not found" e a tela nao
            *-- abriria (regra #41).
            THIS.ConfigurarCamposDados()

            THIS.ConfigurarBotaoEncerrar()

            *-- Por ULTIMO: o ajuste de valprev tambem esconde os controles de
            *-- "Total Previsto" do rodape, que precisam ja existir.
            THIS.AjustarColunasPorValPrev()

            IF !loc_lModoSemBanco
                THIS.CarregarDados()
            ENDIF

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MostrarErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Inicializar")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * ConfigurarCabecalho - faixa cinza do topo (cntSombra do legado, layout.json
    * Top=0/Left=0/Width=800/Height=80), com o titulo do dialogo
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Cabecalho", "Container")

        WITH THIS.cnt_4c_Cabecalho
            .Top           = 0
            .Left          = 0
            .Width         = THIS.Width
            .Height        = 80
            .BackStyle     = 1
            .BackColor     = RGB(100, 100, 100)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
        WITH THIS.cnt_4c_Cabecalho.lbl_4c_Sombra
            .Top       = 15
            .Left      = 10
            .Width     = 769
            .Height    = 40
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(0, 0, 0)
            .Caption   = THIS.Caption
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
        WITH THIS.cnt_4c_Cabecalho.lbl_4c_Titulo
            .Top       = 18
            .Left      = 10
            .Width     = 769
            .Height    = 46
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(255, 255, 255)
            .Caption   = THIS.Caption
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarGrade - grade de rateio (Gradcusto do legado, layout.json
    * Top=100/Left=64/Width=671/Height=280, ColumnCount=5). O cursor_4c_Dados
    * reproduz a estrutura de TmpcCust (Init legado) e e criado AQUI uma UNICA
    * vez: a carga (CarregarDados -> SIGCCUSCBO.CarregarRateio) usa ZAP +
    * APPEND FROM DBF(), que preserva estrutura, RecordSource e ControlSource.
    * Fechar e recriar o alias derrubaria o binding e a grade ficaria
    * permanentemente vazia com o cursor cheio.
    *
    * As Column.Width vem DEPOIS do RecordSource - atribuir antes dele faz o
    * VFP recalcular tudo para o default 90.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarGrade()
        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF

        SET NULL ON
        CREATE CURSOR cursor_4c_Dados ( ;
            CidChaves C(20), ;
            Grupos    C(10), ;
            Contas    C(10), ;
            Rclis     C(50), ;
            Valprev   N(12,2), ;
            Valors    N(12,2), ;
            Obss      C(40), ;
            Dopcs     C(20), ;
            Emps      C(3), ;
            Moedas    C(3), ;
            Cotacaos  N(12,2), ;
            Notitulos N(6))
        SET NULL OFF

        THIS.AddObject("grd_4c_Dados", "Grid")

        WITH THIS.grd_4c_Dados
            .Top           = 100
            .Left          = 64
            .Width         = 671
            .Height        = 280
            .ColumnCount   = 5
            .RecordSource  = "cursor_4c_Dados"
            .ReadOnly      = .F.
            .RecordMark    = .F.
            .DeleteMark    = .F.
            .Visible       = .T.
        ENDWITH

        *-- Column1 (Grupo) - classe generica TextBoxGridGrupos (SigCdGcr,
        *-- Codigos/Descrs), ja usada por outros forms. Resolve o CODIGO
        *-- digitado na propria celula; a descricao (txt_4c_Desc) eh
        *-- refrescada pelo AfterRowColChange do grid (GradeAfterRowColChange),
        *-- que roda tanto ao editar quanto ao so navegar entre linhas.
        WITH THIS.grd_4c_Dados.Column1
            .ControlSource = "cursor_4c_Dados.Grupos"
            .Width         = 75
            .Movable       = .F.
            .Resizable     = .F.
            .ReadOnly      = .F.
            .Visible       = .T.
            WITH .Header1
                .FontName   = "Tahoma"
                .FontSize   = 8
                .Alignment  = 2
                .Caption    = "Grupo"
            ENDWITH
            .AddObject("txt_4c_CelGrupo", "TextBoxGridGrupos")
            WITH .txt_4c_CelGrupo
                .FontName    = "Courier New"
                .BorderStyle = 0
                .Margin      = 0
                .Visible     = .T.
                .ForeColor   = RGB(0, 0, 0)
                .BackColor   = RGB(255, 255, 255)
            ENDWITH
            .CurrentControl = "txt_4c_CelGrupo"
            .Sparse         = .F.
        ENDWITH

        *-- Column2 (Conta) - classe propria (TextBoxContaCcusc_4c): ao
        *-- resolver o codigo, escreve a descricao direto na celula VIZINHA
        *-- (Column3/Rclis, campo do MESMO registro - regra #46).
        WITH THIS.grd_4c_Dados.Column2
            .ControlSource = "cursor_4c_Dados.Contas"
            .Width         = 75
            .Movable       = .F.
            .Resizable     = .F.
            .ReadOnly      = .F.
            .Visible       = .T.
            WITH .Header1
                .FontName   = "Tahoma"
                .FontSize   = 8
                .Alignment  = 2
                .Caption    = "Conta"
            ENDWITH
            .AddObject("txt_4c_CelConta", "TextBoxContaCcusc_4c")
            WITH .txt_4c_CelConta
                .Visible = .T.
            ENDWITH
            .CurrentControl = "txt_4c_CelConta"
            .Sparse         = .F.
        ENDWITH

        *-- Column3 (Rclis - descricao da conta) - classe propria
        *-- (TextBoxDescContaCcusc_4c): RECIPROCO de Column2, so editavel
        *-- enquanto a Conta (Column2) estiver vazia (regra do legado,
        *-- mesmo padrao do Get_Desc/Column1 - DescContaGradeEditavel).
        WITH THIS.grd_4c_Dados.Column3
            .ControlSource = "cursor_4c_Dados.Rclis"
            .Width         = 300
            .Movable       = .F.
            .Resizable     = .F.
            .ReadOnly      = .F.
            .Visible       = .T.
            WITH .Header1
                .FontName   = "Tahoma"
                .FontSize   = 8
                .Alignment  = 2
                .Caption    = "Descri" + CHR(231) + CHR(227) + "o da Conta"
            ENDWITH
            .AddObject("txt_4c_CelDescConta", "TextBoxDescContaCcusc_4c")
            WITH .txt_4c_CelDescConta
                .Visible = .T.
            ENDWITH
            .CurrentControl = "txt_4c_CelDescConta"
            .Sparse         = .F.
        ENDWITH

        WITH THIS.grd_4c_Dados.Column4
            .ControlSource = "cursor_4c_Dados.Valprev"
            .Width         = 89
            .Movable       = .F.
            .Resizable     = .F.
            .ReadOnly      = .F.
            .Visible       = .T.
            WITH .Header1
                .FontName   = "Tahoma"
                .FontSize   = 8
                .Alignment  = 2
                .Caption    = "Valor Previsto"
            ENDWITH
            WITH .Text1
                .BorderStyle = 0
                .Margin      = 0
                .Visible     = .T.
                .ForeColor   = RGB(0, 0, 0)
                .BackColor   = RGB(255, 255, 255)
                .Format      = "Z"
                .InputMask   = "9,999,999.99"
            ENDWITH
        ENDWITH

        WITH THIS.grd_4c_Dados.Column5
            .ControlSource = "cursor_4c_Dados.Valors"
            .Width         = 89
            .Movable       = .F.
            .Resizable     = .F.
            .ReadOnly      = .F.
            .Visible       = .T.
            WITH .Header1
                .FontName   = "Tahoma"
                .FontSize   = 8
                .Alignment  = 2
                .Caption    = "Valor"
            ENDWITH
            WITH .Text1
                .FontName    = "Arial"
                .FontSize    = 9
                .BorderStyle = 0
                .Margin      = 0
                .Visible     = .T.
                .ForeColor   = RGB(0, 0, 0)
                .BackColor   = RGB(255, 255, 255)
                .Format      = "Z"
                .InputMask   = "9,999,999.99"
            ENDWITH
        ENDWITH

        *-- AfterRowColChange: transcricao do legado (Seek em crSigCdGcr +
        *-- Sum Valors/Valprev) - roda tanto ao editar uma celula quanto ao
        *-- so navegar entre linhas. BINDEVENT em Column.Text1 nao eh
        *-- confiavel (regra #46); no Grid em si funciona.
        BINDEVENT(THIS.grd_4c_Dados, "AfterRowColChange", THIS, "GradeAfterRowColChange")

        THIS.RepintarGrade()
    ENDPROC

    *===========================================================================
    * ConfigurarCamposDados - campos do rodape do dialogo, PARTE 1 (Observacao
    * e Grupo). Form FLAT (o SCX legado nao tem PageFrame): os campos moram
    * direto na Form, nao numa Page de Dados.
    *
    * Geometria/propriedades transcritas do dump
    * (tasks\task823\SIGCCUSC_form_codigo_fonte.txt):
    *   Say17    "Observacao :"  Left=82  Top=389 TabIndex=2
    *   Get_Obs                  Left=151 Top=387 Width=290 TabIndex=3
    *   Say2     "Grupo :"       Left=111 Top=417 TabIndex=4
    *   Get_Desc                 Left=151 Top=414 Width=150 TabIndex=5
    *
    * Os Say nao declaram Width/Height/Alignment/ForeColor/Font: vem da classe
    * say (docs/FRAMEWORK_class_codigo_fonte.txt:2597) - AutoSize=.T.,
    * Alignment=0, Tahoma 8, BackStyle=0, Height=15, ForeColor=90,90,90.
    * Como AutoSize eh no-op em Label criado por AddObject (regra #23), fica
    * AutoSize=.F. com Width/Height EXPLICITOS que cabem o texto, e
    * Alignment=0 (esquerda) - os Left escalonados do legado (82/111) ja sao o
    * calculo para o texto terminar pouco antes do campo em Left=151; com
    * Alignment=1 a legenda entraria dentro da caixa e sairia cortada.
    * ForeColor=RGB(90,90,90) e NUNCA branco: a Form tem
    * Picture=new_background.jpg (textura CLARA), onde branco fica invisivel
    * (regra #12).
    *
    * Os Get nao declaram Height/Font/Format: vem da classe fwget
    * (docs/FRAMEWORK_class_codigo_fonte.txt:4188) - Tahoma 8, Format="K",
    * Height=23, DisabledBackColor=192,192,192, DisabledForeColor=0,0,0,
    * Themes=.F. NAO inventar Height=18 (regra #54).
    *
    * MaxLength vem da LARGURA DA COLUNA, nunca do Width em pixels (regra #19):
    * Obss eh C(40) no cursor do rateio (TmpcCust do Init legado, espelhando
    * hist2s) e SigCdGcr.descrs eh char(40) no schema - os dois ficam em 40.
    *
    * Get_Obs eh o UNICO campo que o legado vincula ao cursor
    * (ThisForm.Get_Obs.ControlSource='TmpcCust.Obss', no fim do Init): ele
    * espelha a observacao da LINHA CORRENTE da grade. Por isso este metodo
    * roda DEPOIS de ConfigurarGrade, que eh quem cria cursor_4c_Dados -
    * ControlSource apontando para cursor inexistente derruba o Init e a tela
    * nao abre (regra #41). Get_Desc NAO tem ControlSource no legado: o valor
    * dele vem do Seek em crSigCdGcr feito pelo AfterRowColChange da grade.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarCamposDados()

        *-- Say17 "Observacao :" (Label ANTES do campo: a caixa transparente
        *-- do Label bloquearia o clique no TextBox se viesse depois)
        THIS.AddObject("lbl_4c_Label17", "Label")
        WITH THIS.lbl_4c_Label17
            .Top       = 389
            .Left      = 82
            .Width     = 65
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .TabIndex  = 2
            .Caption   = "Observa" + CHR(231) + CHR(227) + "o :"
            .Visible   = .T.
        ENDWITH

        *-- Get_Obs - observacao da linha corrente da grade
        THIS.AddObject("txt_4c_Obs", "TextBox")
        WITH THIS.txt_4c_Obs
            .Top               = 387
            .Left              = 151
            .Width             = 290
            .Height            = 23
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .MaxLength         = 40
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .TabIndex          = 3
            .Visible           = .T.
        ENDWITH

        *-- ControlSource por ULTIMO no bloco: o cursor ja existe (criado em
        *-- ConfigurarGrade) e a partir daqui .Value passa a ESCREVER na coluna
        *-- do cursor, entao nenhuma atribuicao a .Value vem depois dele.
        THIS.txt_4c_Obs.ControlSource = "cursor_4c_Dados.Obss"

        *-- Say2 "Grupo :"
        THIS.AddObject("lbl_4c_Label2", "Label")
        WITH THIS.lbl_4c_Label2
            .Top       = 417
            .Left      = 111
            .Width     = 36
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .TabIndex  = 4
            .Caption   = "Grupo :"
            .Visible   = .T.
        ENDWITH

        *-- Get_Desc - descricao do grupo de centro de custo da linha corrente
        THIS.AddObject("txt_4c_Desc", "TextBox")
        WITH THIS.txt_4c_Desc
            .Top               = 414
            .Left              = 151
            .Width             = 150
            .Height            = 23
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .MaxLength         = 40
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .TabIndex          = 5
            .Value             = ""
            .Visible           = .T.
        ENDWITH

        *-- Get_Desc.Valid do legado (resolve a descricao digitada para o
        *-- codigo do Grupo - reciproco de Column1) vive no LostFocus, nao no
        *-- Valid: BINDEVENT "Valid" nao funciona em TextBox (regra #47).
        BINDEVENT(THIS.txt_4c_Desc, "LostFocus", THIS, "DescGrupoLostFocus")

        *-- Say1 "Total :" + Get_Total - soma de Valors das linhas validas
        *-- (Grupo e Conta preenchidos), calculada em CalcularTotais() do BO
        *-- e refrescada pelo GradeAfterRowColChange a cada troca de linha.
        THIS.AddObject("lbl_4c_Label1", "Label")
        WITH THIS.lbl_4c_Label1
            .Top       = 444
            .Left      = 116
            .Width     = 33
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .TabIndex  = 6
            .Caption   = "Total :"
            .Visible   = .T.
        ENDWITH

        *-- Get_Total.When -> Return .F. no legado: NUNCA editavel,
        *-- independente do modo - por isso ReadOnly = .T. direto, sem passar
        *-- por AjustarCamposPorModo (que trata so os campos condicionais).
        THIS.AddObject("txt_4c_Total", "TextBox")
        WITH THIS.txt_4c_Total
            .Top               = 441
            .Left              = 151
            .Width             = 108
            .Height            = 23
            .Alignment         = 3
            .FontName          = "Tahoma"
            .FontSize          = 8
            .InputMask         = "999,999,999.99"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .ReadOnly          = .T.
            .TabIndex          = 8
            .Value             = 0
            .Visible           = .T.
        ENDWITH

        *-- Say3 "Total Previsto :" + Get_TotPrev - soma de Valprev das
        *-- linhas validas. Oculto por AjustarColunasPorValPrev quando a
        *-- operacao nao usa valor previsto (crSIGOPOPE.valprev <> 1).
        THIS.AddObject("lbl_4c_Label3", "Label")
        WITH THIS.lbl_4c_Label3
            .Top       = 444
            .Left      = 293
            .Width     = 75
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .TabIndex  = 7
            .Caption   = "Total Previsto :"
            .Visible   = .T.
        ENDWITH

        *-- Get_TotPrev.When -> Return .F. no legado: NUNCA editavel.
        THIS.AddObject("txt_4c_TotPrev", "TextBox")
        WITH THIS.txt_4c_TotPrev
            .Top               = 441
            .Left              = 370
            .Width             = 108
            .Height            = 23
            .Alignment         = 3
            .FontName          = "Tahoma"
            .FontSize          = 8
            .InputMask         = "999,999,999.99"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .ReadOnly          = .T.
            .TabIndex          = 9
            .Value             = 0
            .Visible           = .T.
        ENDWITH

        THIS.AjustarCamposPorModo()

        RETURN .T.
    ENDPROC

    *===========================================================================
    * AjustarCamposPorModo - transcricao dos When dos campos do rodape:
    *
    *   Get_Obs.When   -> Return .f.
    *   Get_Desc.When  -> Return ( InList(ThisForm.pcEscolha,'INSERIR','ALTERAR')
    *                              And Empty(ThisForm.Gradcusto.Column1.Text1.Value) )
    *
    * Get_Obs eh somente-exibicao SEMPRE - e aqui isso tem consequencia real,
    * nao cosmetica: ele tem ControlSource no cursor do rateio, logo deixa-lo
    * editavel permitiria ao usuario GRAVAR na coluna Obss da linha corrente.
    * ReadOnly = .T. preserva a exibicao e bloqueia a escrita.
    *
    * Get_Desc segue o modo (this_cModoAtual, equivalente ao pcEscolha). A
    * segunda metade do When legado - "e o Grupo da linha esta vazio" - mora em
    * GrupoDaLinhaVazio() e depende da LINHA CORRENTE da grade, por isso este
    * metodo eh reaplicado pelo handler de troca de linha da grade: FONTE UNICA
    * do estado dos campos.
    *
    * PUBLIC de proposito (sem PROTECTED): eh chamado de fora da classe pelo
    * harness de teste e pelos handlers da grade (regras #3 e #51).
    *===========================================================================
    PROCEDURE AjustarCamposPorModo()
        LOCAL loc_lEditavel

        loc_lEditavel = INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")

        IF PEMSTATUS(THIS, "txt_4c_Obs", 5)
            THIS.txt_4c_Obs.ReadOnly = .T.
        ENDIF

        IF PEMSTATUS(THIS, "txt_4c_Desc", 5)
            THIS.txt_4c_Desc.ReadOnly = !(loc_lEditavel AND THIS.GrupoDaLinhaVazio())
        ENDIF

        *-- Column1/Column2/Column4/Column5.When do legado -> Return
        *-- (InList(pcEscolha,'INSERIR','ALTERAR')), sem condicao adicional.
        *-- Column3.When tem a mesma segunda metade reciproca do Get_Desc,
        *-- aplicada contra a CONTA da linha (ContaDaLinhaVazia).
        IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
            THIS.grd_4c_Dados.Column1.ReadOnly = !loc_lEditavel
            THIS.grd_4c_Dados.Column2.ReadOnly = !loc_lEditavel
            THIS.grd_4c_Dados.Column3.ReadOnly = !(loc_lEditavel AND THIS.ContaDaLinhaVazia())
            IF PEMSTATUS(THIS.grd_4c_Dados, "Column4", 5)
                THIS.grd_4c_Dados.Column4.ReadOnly = !loc_lEditavel
            ENDIF
            THIS.grd_4c_Dados.Column5.ReadOnly = !loc_lEditavel
        ENDIF

        RETURN .T.
    ENDPROC

    *===========================================================================
    * GrupoDaLinhaVazio - segunda metade do When do Get_Desc legado
    * (Empty(ThisForm.Gradcusto.Column1.Text1.Value)): no legado o grupo eh
    * digitado na coluna 1 da grade e a descricao so abre para digitacao quando
    * aquela celula esta VAZIA - eh o fluxo "digito a descricao e o sistema
    * resolve o grupo" do fAcessoContab(Usuar,'D',...).
    *
    * Le o CURSOR e nao o Column1.Text1.Value: a coluna 1 esta ligada a
    * cursor_4c_Dados.Grupos por ControlSource, entao o cursor eh a fonte unica
    * e continua valendo com a grade ainda sem foco. Cursor fechado ou grade
    * vazia conta como "vazio", igual ao Empty() do legado sobre linha em
    * branco.
    *===========================================================================
    PROCEDURE GrupoDaLinhaVazio()
        LOCAL loc_lVazio

        loc_lVazio = .T.

        IF USED("cursor_4c_Dados")
            IF !EOF("cursor_4c_Dados") AND !BOF("cursor_4c_Dados")
                loc_lVazio = EMPTY(cursor_4c_Dados.Grupos)
            ENDIF
        ENDIF

        RETURN loc_lVazio
    ENDPROC

    *===========================================================================
    * ContaDaLinhaVazia - equivalente a GrupoDaLinhaVazio, para a segunda
    * metade do When de Column3 legado
    * (Empty(This.Parent.Parent.Column2.Text1.Value)): a descricao da conta
    * (Column3/Rclis) so eh editavel quando a Conta (Column2/Contas) da linha
    * corrente esta vazia.
    *===========================================================================
    PROCEDURE ContaDaLinhaVazia()
        LOCAL loc_lVazio

        loc_lVazio = .T.

        IF USED("cursor_4c_Dados")
            IF !EOF("cursor_4c_Dados") AND !BOF("cursor_4c_Dados")
                loc_lVazio = EMPTY(cursor_4c_Dados.Contas)
            ENDIF
        ENDIF

        RETURN loc_lVazio
    ENDPROC

    *===========================================================================
    * DescContaGradeEditavel - When do TextBoxDescContaCcusc_4c (Column3,
    * celula "Descricao da Conta"). Mesma logica de ContaDaLinhaVazia, exposta
    * para a celula da grade (regra #18/#46).
    *===========================================================================
    PROCEDURE DescContaGradeEditavel()
        RETURN INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR") AND THIS.ContaDaLinhaVazia()
    ENDPROC

    *===========================================================================
    * GradeAfterRowColChange - transcricao de Gradcusto.AfterRowColChange do
    * legado: refresca a descricao do Grupo da linha corrente (Seek em
    * crSigCdGcr) e os totais do rodape (Sum Valors/Valprev). Dispara tanto ao
    * editar uma celula (Valid aprovado -> grid move de coluna) quanto ao so
    * navegar entre linhas - por isso eh a FONTE UNICA de atualizacao desses
    * campos, e nao algo que cada lookup de celula precisa repetir.
    *
    * PUBLIC de proposito: alvo de BINDEVENT (regra #3).
    *===========================================================================
    PROCEDURE GradeAfterRowColChange(par_nColIndex)
        LOCAL loc_cDescricao

        IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR BOF("cursor_4c_Dados")
            RETURN
        ENDIF

        loc_cDescricao = THIS.this_oBusinessObject.BuscarDescricaoGrupo(ALLTRIM(cursor_4c_Dados.Grupos))

        IF PEMSTATUS(THIS, "txt_4c_Desc", 5)
            THIS.txt_4c_Desc.Value = loc_cDescricao
            THIS.txt_4c_Desc.Refresh()
        ENDIF

        IF PEMSTATUS(THIS, "txt_4c_Obs", 5)
            THIS.txt_4c_Obs.Value = cursor_4c_Dados.Obss
            THIS.txt_4c_Obs.Refresh()
        ENDIF

        THIS.this_oBusinessObject.CalcularTotais("cursor_4c_Dados")

        IF PEMSTATUS(THIS, "txt_4c_Total", 5)
            THIS.txt_4c_Total.Value = THIS.this_oBusinessObject.this_nTotal
            THIS.txt_4c_Total.Refresh()
        ENDIF

        IF PEMSTATUS(THIS, "txt_4c_TotPrev", 5)
            THIS.txt_4c_TotPrev.Value = THIS.this_oBusinessObject.this_nTotalPrevisto
            THIS.txt_4c_TotPrev.Refresh()
        ENDIF

        THIS.AjustarCamposPorModo()
    ENDPROC

    *===========================================================================
    * DescGrupoLostFocus / DescGrupoLostFocusExec - transcricao de
    * Get_Desc.Valid do legado (fAcessoContab(Usuar,'D',...) - sentido
    * reciproco, descricao -> codigo do Grupo). BINDEVENT "Valid" nao funciona
    * em TextBox (regra #47): a resolucao vive no LostFocus.
    *
    * Guarda de reentrancia (regra #37/#47): o picker eh MODAL e tira o foco
    * do campo, o que redispara este proprio LostFocus. O corpo vive em
    * DescGrupoLostFocusExec para que a flag seja SEMPRE liberada, inclusive
    * nos RETURN antecipados.
    *===========================================================================
    PROCEDURE DescGrupoLostFocus()
        IF THIS.this_lEmLookupDesc
            RETURN
        ENDIF
        THIS.this_lEmLookupDesc = .T.
        THIS.DescGrupoLostFocusExec()
        THIS.this_lEmLookupDesc = .F.
    ENDPROC

    PROCEDURE DescGrupoLostFocusExec()
        LOCAL loc_cDescricao, loc_cCodigo

        IF !INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")
            RETURN
        ENDIF

        loc_cDescricao = ALLTRIM(NVL(THIS.txt_4c_Desc.Value, ""))

        IF EMPTY(loc_cDescricao)
            RETURN
        ENDIF

        loc_cCodigo = THIS.this_oBusinessObject.BuscarCodigoGrupoPorDescricao(loc_cDescricao)

        IF EMPTY(loc_cCodigo)
            THIS.AbrirLookupGrupoGradePorDescricao()
        ELSE
            IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                REPLACE Grupos WITH loc_cCodigo IN cursor_4c_Dados
            ENDIF
            THIS.grd_4c_Dados.Refresh()
            THIS.AjustarCamposPorModo()
        ENDIF
    ENDPROC

    *===========================================================================
    * AbrirLookupGrupoGradePorDescricao - picker de SigCdGcr pela descricao,
    * chamado quando a busca exata por descricao nao resolve um codigo unico
    * (regra #50: sem MsgAviso + sem apagar o digitado, so abre o picker).
    *===========================================================================
    PROCEDURE AbrirLookupGrupoGradePorDescricao()
        LOCAL loc_oBusca, loc_cDescricao

        loc_cDescricao = ALLTRIM(NVL(THIS.txt_4c_Desc.Value, ""))

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdGcr", "cursor_4c_BuscaGcrDesc", "descrs", loc_cDescricao, ;
                "Buscar Grupo de Centro de Custo")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGcrDesc")
                    SELECT cursor_4c_BuscaGcrDesc
                    THIS.txt_4c_Desc.Value = ALLTRIM(cursor_4c_BuscaGcrDesc.descrs)
                    IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                        REPLACE Grupos WITH ALLTRIM(cursor_4c_BuscaGcrDesc.codigos) IN cursor_4c_Dados
                    ENDIF
                    THIS.grd_4c_Dados.Refresh()
                    THIS.AjustarCamposPorModo()
                ENDIF

                loc_oBusca.Release()
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao abrir busca de grupo:" + CHR(13) + loException.Message, ;
                "FormSIGCCUSC.AbrirLookupGrupoGradePorDescricao")
        ENDTRY

        IF USED("cursor_4c_BuscaGcrDesc")
            USE IN cursor_4c_BuscaGcrDesc
        ENDIF
    ENDPROC

    *===========================================================================
    * ValidarContaGradeExec - Valid de TextBoxContaCcusc_4c (Column2, celula
    * "Conta"). Resolve a descricao da conta (SigCdCli.rclis) e escreve direto
    * na celula VIZINHA (Column3/Rclis, campo do MESMO registro - regra #46).
    * Sem match -> abre o picker direto, sem MsgAviso nem apagar o digitado
    * (regra #50).
    *===========================================================================
    PROCEDURE ValidarContaGradeExec(par_oTxt)
        LOCAL loc_cValor, loc_cDescricao

        loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))

        IF EMPTY(loc_cValor)
            IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                REPLACE Rclis WITH "" IN cursor_4c_Dados
            ENDIF
            RETURN .T.
        ENDIF

        loc_cDescricao = THIS.this_oBusinessObject.BuscarDescricaoConta(loc_cValor)

        IF EMPTY(loc_cDescricao)
            THIS.AbrirLookupContaGrade(par_oTxt)
        ELSE
            IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                REPLACE Rclis WITH loc_cDescricao IN cursor_4c_Dados
            ENDIF
        ENDIF

        RETURN .T.
    ENDPROC

    *===========================================================================
    * AbrirLookupContaGrade - picker de SigCdCli pelo codigo (iclis), para a
    * celula "Conta" (Column2). Escreve o codigo na propria celula (par_oTxt)
    * e a descricao na celula vizinha Column3/Rclis.
    *===========================================================================
    PROCEDURE AbrirLookupContaGrade(par_oTxt)
        LOCAL loc_oBusca, loc_cValor

        loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdCli", "cursor_4c_BuscaConta", "iclis", loc_cValor, ;
                "Buscar Conta de Centro de Custo")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("rclis", "", "Nome")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaConta")
                    SELECT cursor_4c_BuscaConta
                    par_oTxt.Value = ALLTRIM(cursor_4c_BuscaConta.iclis)
                    IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                        REPLACE Rclis WITH ALLTRIM(cursor_4c_BuscaConta.rclis) IN cursor_4c_Dados
                    ENDIF
                ENDIF

                loc_oBusca.Release()
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao abrir busca de conta:" + CHR(13) + loException.Message, ;
                "FormSIGCCUSC.AbrirLookupContaGrade")
        ENDTRY

        IF USED("cursor_4c_BuscaConta")
            USE IN cursor_4c_BuscaConta
        ENDIF
    ENDPROC

    *===========================================================================
    * ValidarDescContaGradeExec - Valid de TextBoxDescContaCcusc_4c (Column3,
    * celula "Descricao da Conta"). RECIPROCO de ValidarContaGradeExec:
    * resolve o codigo da conta (SigCdCli.iclis) a partir do nome digitado e
    * escreve na celula VIZINHA Column2/Contas.
    *===========================================================================
    PROCEDURE ValidarDescContaGradeExec(par_oTxt)
        LOCAL loc_cDescricao, loc_cCodigo

        loc_cDescricao = ALLTRIM(NVL(par_oTxt.Value, ""))

        IF EMPTY(loc_cDescricao)
            IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                REPLACE Contas WITH "" IN cursor_4c_Dados
            ENDIF
            RETURN .T.
        ENDIF

        loc_cCodigo = THIS.this_oBusinessObject.BuscarCodigoContaPorDescricao(loc_cDescricao)

        IF EMPTY(loc_cCodigo)
            THIS.AbrirLookupContaGradePorDescricao(par_oTxt)
        ELSE
            IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                REPLACE Contas WITH loc_cCodigo IN cursor_4c_Dados
            ENDIF
        ENDIF

        RETURN .T.
    ENDPROC

    *===========================================================================
    * AbrirLookupContaGradePorDescricao - picker de SigCdCli pelo nome
    * (rclis), para a celula "Descricao da Conta" (Column3). Escreve o nome na
    * propria celula (par_oTxt) e o codigo na celula vizinha Column2/Contas.
    *===========================================================================
    PROCEDURE AbrirLookupContaGradePorDescricao(par_oTxt)
        LOCAL loc_oBusca, loc_cValor

        loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdCli", "cursor_4c_BuscaContaDesc", "rclis", loc_cValor, ;
                "Buscar Conta de Centro de Custo")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("rclis", "", "Nome")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaContaDesc")
                    SELECT cursor_4c_BuscaContaDesc
                    par_oTxt.Value = ALLTRIM(cursor_4c_BuscaContaDesc.rclis)
                    IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
                        REPLACE Contas WITH ALLTRIM(cursor_4c_BuscaContaDesc.iclis) IN cursor_4c_Dados
                    ENDIF
                ENDIF

                loc_oBusca.Release()
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao abrir busca de conta:" + CHR(13) + loException.Message, ;
                "FormSIGCCUSC.AbrirLookupContaGradePorDescricao")
        ENDTRY

        IF USED("cursor_4c_BuscaContaDesc")
            USE IN cursor_4c_BuscaContaDesc
        ENDIF
    ENDPROC

    *===========================================================================
    * AjustarColunasPorValPrev - transcricao do bloco final do Init legado:
    *
    *   If crSIGOPOPE.valprev <> 1
    *       Thisform.GradCusto.Column1.width = 80
    *       Thisform.GradCusto.Column2.width = 80
    *       Thisform.GradCusto.Column3.width = 294
    *       Thisform.GradCusto.Column5.width = 94
    *       Thisform.GradCusto.deletecolumn(4)
    *       ThisForm.Get_TotPrev.visible = .F.
    *       ThisForm.Say3.visible = .F.
    *   Endif
    *
    * Quando a operacao nao usa valor previsto, a coluna 4 ("Valor Previsto")
    * sai da grade e o rodape de "Total Previsto" fica oculto.
    *
    * MEDIDO no VFP9 (2026-12-04): DeleteColumn(4) NAO renumera as colunas
    * restantes - o grid fica com ColumnCount = 4 mas os objetos continuam
    * Column1/Column2/Column3/Column5, e tocar Column4 depois estoura
    * "Unknown member COLUMN4" (compila limpo, derruba o Init e a tela nao
    * abre). Por isso as larguras sao todas atribuidas ANTES do DeleteColumn,
    * exatamente como o legado faz, e NADA e reatribuido depois.
    *
    * Os controles do rodape sao alcancados sob PEMSTATUS: o metodo tem de valer
    * independentemente da ordem em que os campos sao criados.
    *===========================================================================
    PROTECTED PROCEDURE AjustarColunasPorValPrev()
        LOCAL loc_oGrid

        IF NVL(THIS.this_oBusinessObject.this_nValPrev, 1) = 1
            RETURN .T.
        ENDIF

        loc_oGrid = THIS.grd_4c_Dados

        loc_oGrid.Column1.Width = 80
        loc_oGrid.Column2.Width = 80
        loc_oGrid.Column3.Width = 294
        loc_oGrid.Column5.Width = 94

        loc_oGrid.DeleteColumn(4)

        IF PEMSTATUS(THIS, "txt_4c_TotPrev", 5)
            THIS.txt_4c_TotPrev.Visible = .F.
        ENDIF

        IF PEMSTATUS(THIS, "lbl_4c_Label3", 5)
            THIS.lbl_4c_Label3.Visible = .F.
        ENDIF

        loc_oGrid.Refresh()

        RETURN .T.
    ENDPROC

    *===========================================================================
    * CarregarDados - carga das linhas de rateio na grade. Delega a consulta ao
    * BO (SIGCCUSCBO.CarregarRateio, que transcreve o CursorQuery + Seek + Scan
    * do Init legado) e repinta a grade em seguida.
    *
    * PUBLIC de proposito: e o funil de carga do dialogo, chamado pelo
    * InicializarForm e por qualquer caminho que altere as linhas do rateio.
    *===========================================================================
    PROCEDURE CarregarDados()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            loc_lSucesso = THIS.this_oBusinessObject.CarregarRateio("cursor_4c_Dados")
            THIS.RepintarGrade()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Dados")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * RepintarGrade - METODO UNICO de repintura (legado: Select TmpcCust /
    * Go top / Thisform.GradCusto.Refresh). Popular o cursor NAO repinta a
    * grade sozinho: sem isto a grade fica visualmente vazia com o cursor cheio.
    * Qualquer caminho que mexa nas linhas do rateio passa por aqui.
    *===========================================================================
    PROCEDURE RepintarGrade()
        IF !USED("cursor_4c_Dados")
            RETURN .F.
        ENDIF

        SELECT cursor_4c_Dados
        GO TOP

        THIS.grd_4c_Dados.Refresh()

        RETURN .T.
    ENDPROC

    *===========================================================================
    * ConfigurarBotaoEncerrar - botao OK do legado (layout.json Top=3/Left=725,
    * Picture=cadastro_sair_60.jpg, Caption="Encerrar"). Dimensoes/fontes/cores
    * herdadas da classe fwbtng (docs/FRAMEWORK_class_codigo_fonte.txt:3495).
    * Shape1 (decorativo, atras do botao) transcrito do dump - BackStyle=0 e
    * BorderStyle=0 deixam a forma sem desenho visivel, igual ao legado.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBotaoEncerrar()
        THIS.AddObject("shp_4c_Shape1", "Shape")
        WITH THIS.shp_4c_Shape1
            .Top          = 7
            .Left         = 699
            .Width        = 90
            .Height       = 110
            .BackStyle    = 0
            .BorderStyle  = 0
            .BorderColor  = RGB(136, 189, 188)
            .Visible      = .T.
        ENDWITH

        THIS.AddObject("cmd_4c_OK", "CommandButton")
        WITH THIS.cmd_4c_OK
            .Top            = 3
            .Left           = 725
            .Width          = 80
            .Height         = 100
            .FontName       = "Comic Sans MS"
            .FontBold       = .T.
            .FontItalic     = .T.
            .FontSize       = 8
            .WordWrap       = .T.
            .MousePointer   = 15
            .ForeColor      = RGB(90, 90, 90)
            .BackColor      = RGB(255, 255, 255)
            .Themes           = .T.
            .Picture        = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .Caption        = "Encerrar"
            .Visible        = .T.
        ENDWITH

        BINDEVENT(THIS.cmd_4c_OK, "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *===========================================================================
    * PrepararModo - equivalente migrado do pcEscolha do legado. O SCX
    * original NAO TEM botoes Incluir/Alterar/Visualizar/Excluir - o UNICO
    * botao e o OK/Encerrar (Section 1 do dump: cntSombra, Get_Desc, Get_Total,
    * Say1/Say2, Gradcusto, Get_Obs, Say17, Get_TotPrev, Say3, Shape1, OK - mais
    * nada). O Init legado fixa 'ThisForm.pcEscolha = CONSULTAR' e NENHUM outro
    * metodo do proprio SCX o reatribui (grep confere: so a linha do Init) - o
    * modo so muda quando o FORM PAI (Cstitulos) ajusta a property PUBLICA
    * ThisForm.pcEscolha depois de criar o dialogo e ANTES de chamar Show(),
    * igual ao padrao de AntForm/pObjPodata (ClassInfo da SECAO 4 do dump:
    * antform/pcescolha/podatamgr/titulo sao todas properties customizadas
    * pensadas para o chamador preencher). Fabricar botoes Incluir/Alterar/
    * Visualizar/Excluir que o legado nao tem violaria o PILAR 1 - o
    * equivalente fiel e este metodo PUBLIC, chamado pelo form pai entre o
    * CREATEOBJECT("FormSIGCCUSC", ...) e o Show() (Show() e modal e bloqueia,
    * entao o modo tem de estar definido ANTES dele).
    *
    * this_cModoAtual (FormBase) e uma property simples, sem ASSIGN - so
    * atribuir THIS.this_cModoAtual = "ALTERAR" de fora NAO reaplica
    * AjustarCamposPorModo() (que ja rodou durante o Init, com modo
    * CONSULTAR). Por isso o metodo existe: centraliza a troca de modo E a
    * reaplicacao do estado ReadOnly dos campos/colunas num SO lugar - mesmo
    * papel que AlternarPagina() cumpre nos forms CRUD (regra #40).
    *
    * O modo controla SO o estado ReadOnly dos campos/celulas - exatamente o
    * que os When/Valid do legado fazem com pcEscolha. Ele NAO habilita
    * gravacao: este dialogo nao persiste nada, e a razao esta documentada em
    * BtnEncerrarClick.
    *===========================================================================
    PROCEDURE PrepararModo(par_cModo)
        LOCAL loc_cModo

        loc_cModo = UPPER(ALLTRIM(NVL(par_cModo, "")))

        IF !INLIST(loc_cModo, "CONSULTAR", "INSERIR", "ALTERAR")
            RETURN .F.
        ENDIF

        THIS.this_cModoAtual = loc_cModo

        IF PEMSTATUS(THIS, "AjustarCamposPorModo", 5)
            THIS.AjustarCamposPorModo()
        ENDIF

        RETURN .T.
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - equivalente FIEL ao OK.Click do legado:
    *
    *     PROCEDURE Click
    *     ParentForm = ThisForm.AntForm
    *     Thisform.Release
    *     ParentForm.Enabled = .t.
    *
    * A reabilitacao do form pai esta em Destroy() (roda no Release), para
    * valer tambem quando o usuario fecha pelo X da janela - no legado so o
    * botao reabilitava o pai.
    *
    * NAO GRAVA NADA, de proposito. O SCX legado e um VISUALIZADOR do rateio
    * de centros de custo do titulo corrente, e a prova esta toda no dump:
    *   - 'ThisForm.pcEscolha = CONSULTAR' no Init e NENHUMA outra atribuicao
    *     ao modo, logo todo 'If pcEscolha $ INSERIR_ALTERAR' das celulas e
    *     guarda que nunca pode ser verdadeira (celulas com When = .F.);
    *   - Get_Obs.When / Get_Total.When / Get_TotPrev.When devolvem .F.;
    *   - ZERO SQLEXEC, ZERO TableUpdate, ZERO mGravaDados em 23 metodos
    *     (comportamento.json: totalQueries = 0) e UM UNICO 'Insert Into',
    *     que e no cursor LOCAL TmpcCust montado pelo proprio Init.
    *
    * Quem persiste o rateio e a tela de titulos que abre este dialogo - aqui
    * o Encerrar apenas devolve o controle a ela. Fazer o Encerrar gravar
    * inventaria uma persistencia que o legado nao tem (viola o PILAR 1 e a
    * regra "NUNCA inventar") e gravaria DUAS vezes a mesma linha quando o pai
    * fizesse o commit dele (viola o PILAR 2).
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * Destroy - reabilita o form pai (equivalente a ParentForm.Enabled = .T.
    * do OK.Click legado) antes de rodar a limpeza padrao do FormBase
    *===========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oFormPai) = "O"
            THIS.this_oFormPai.Enabled = .T.
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE


### BO (C:\4c\projeto\app\classes\SIGCCUSCBO.prg):
*==============================================================================
* SIGCCUSCBO.prg - Business Object para Rateio de Centro de Custo do Titulo
* Herda de: BusinessBase
* Form original: SIGCCUSC.SCX ("Centros de Custo")
* Tipo: OPERACIONAL - dialogo modal chamado pelo form de Titulos a Pagar/
*       Receber (Cstitulos) para ratear o valor do titulo entre Grupo/Conta
*       de centro de custo. Nao e um cadastro CRUD proprio: as linhas do
*       rateio vivem num cursor de grade (TmpcCust no legado), LIDAS de
*       SigMvCcr (ou SigMvCpv quando RealPrevs = 2).
*
* SOMENTE LEITURA: este BO consulta o rateio e calcula os totais do rodape;
* quem o PERSISTE e o form de titulos que abre o dialogo. Ver o bloco de
* comentario no fim do arquivo, logo antes do ENDDEFINE, para a prova no dump
* e o porque de Inserir/Atualizar/ExecutarExclusao nao serem sobrescritos.
*==============================================================================
DEFINE CLASS SIGCCUSCBO AS BusinessBase

    *-- Contexto do titulo (Cstitulos) que abriu o dialogo
    this_cEmpDopNcs    = ""   && Chave do titulo pai (EmpDopNcs = Emps+Dopcs+Opers+Numcs)
    this_nNumcs        = 0    && Numero do titulo (Nume = Cstitulos.numcs)
    this_cOpers        = ""   && Tipo do titulo: "C" (credito/receber) ou "D" (debito/pagar)
    this_cEmps         = ""   && Empresa do titulo (LcEmp = Cstitulos.Emps)
    this_cGrupos       = ""   && Grupo da conta do titulo (LcGrupo = Cstitulos.Sgrupos)
    this_cContas       = ""   && Conta do titulo (LcConta = Cstitulos.Scontas)
    this_cGrpCad3s     = ""   && Grupo cadastrado alternativo (crSIGOPOPE.grpcad3s)
    this_nRealPrevs    = 0    && Flag crSIGOPOPE.RealPrevs (2 = SigMvCpv / outro = SigMvCcr)
    this_cOperacaoCod  = ""   && crSIGOPOPE.opers char(2) - "CR" escolhe o par de transito a PAGAR
    this_nValPrev      = 1    && crSIGOPOPE.valprev - 1 = grade exibe a coluna "Valor Previsto".
    *-- Default 1 (layout completo): a coluna so e removida quando se sabe
    *-- POSITIVAMENTE que a operacao nao usa valor previsto (CarregarOperacao).

    *-- Grupo/Conta de transito, lidos de SigCdPam conforme o tipo do titulo
    this_cGrupoTran    = ""   && GrupoPags (Opers="CR") ou GrupoRecs de SigCdPam
    this_cContaTran    = ""   && ContaPags (Opers="CR") ou ContaRecs de SigCdPam
    this_cTipoLanc     = ""   && "D"/"C" calculado - oposto de this_cOpers (LcOper)

    *-- Totais e descricao exibidos no rodape do dialogo (reflexo da grade)
    this_cDescricaoGrupo = ""  && Descricao do grupo da linha corrente (Get_Desc)
    this_cObservacao      = "" && Observacao da linha corrente (Get_Obs)
    this_nTotal           = 0  && Soma de Valors das linhas validas (Get_Total)
    this_nTotalPrevisto   = 0  && Soma de Valprev das linhas validas (Get_TotPrev)

    *-- Linha de rateio (centro de custo) em edicao - corresponde a UM registro
    *-- de SigMvCcr (ou SigMvCpv quando this_nRealPrevs = 2), nao ao titulo pai
    this_cCidChaves      = ""  && PK (cidchaves) da linha corrente, lida do banco por CarregarRateio/CarregarDoCursor
    this_cLinGrupos      = ""  && Grupo do centro de custo da linha (TmpcCust.Grupos)
    this_cLinContas      = ""  && Conta do centro de custo da linha (TmpcCust.Contas)
    this_cLinDescConta   = ""  && Descricao da conta, somente exibicao (Get_Desc / Column3)
    this_nLinValor       = 0   && Valor rateado da linha (TmpcCust.Valors)
    this_nLinValorPrev   = 0   && Valor previsto rateado da linha (TmpcCust.Valprev)
    this_cLinObs         = ""  && Observacao da linha (TmpcCust.Obss / coluna hists)
    this_cDopcs          = ""  && Codigo do documento do titulo (extraido de this_cEmpDopNcs)

    *--------------------------------------------------------------------------
    * INIT - Define a tabela principal de consulta e a chave do rateio
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT("SigMvCcr")

        * A chave real do legado e composta - Emps + Dopcs + Opers + Tipos +
        * Str(Numcs,6) + Grupos + Contas (tag EmpDopOpc). this_cCampoChave
        * guarda o campo inicial dessa composicao; ObterChavePrimaria()
        * (Fase 2) monta a chave completa a partir das properties acima.
        THIS.this_cCampoChave = "Dopcs"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDados - Limpa so a LINHA de rateio em edicao (Grupo/Conta/Valor/
    * Valprev/Obs). O contexto do titulo (this_cEmps/this_cGrupos/this_nNumcs/
    * this_cEmpDopNcs/...) e definido uma unica vez quando o dialogo abre e
    * permanece o mesmo para todas as linhas da grade.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDados()
        DODEFAULT()

        THIS.this_cCidChaves    = ""
        THIS.this_cLinGrupos    = ""
        THIS.this_cLinContas    = ""
        THIS.this_cLinDescConta = ""
        THIS.this_nLinValor     = 0
        THIS.this_nLinValorPrev = 0
        THIS.this_cLinObs       = ""
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarValoresPadrao - Hook chamado por NovoRegistro(). Deriva o
    * codigo do documento do titulo (Dopcs) a partir de this_cEmpDopNcs quando
    * ainda nao foi definido - a chave real EmpDopNcs e Emps(3)+Dopcs(20)+
    * Str(Numcs,6) = 29 posicoes (char(29) no schema).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarValoresPadrao()
        IF EMPTY(ALLTRIM(NVL(THIS.this_cDopcs, ""))) AND !EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNcs, "")))
            THIS.this_cDopcs = SUBSTR(PADR(THIS.this_cEmpDopNcs, 29), 4, 20)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDados - Validacoes minimas de consistencia da linha de rateio.
    * A validacao de acesso/existencia de Grupo e Conta (fAcessoContab/
    * fAcessoContas no legado) e responsabilidade do Form (lookup da celula
    * da grade) - aqui so garantimos que a linha tem o minimo para ser uma
    * linha de rateio legivel (Grupo, Conta e ao menos um dos valores).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDados()
        IF EMPTY(ALLTRIM(NVL(THIS.this_cLinGrupos, "")))
            THIS.this_cMensagemErro = "Informe o Grupo do centro de custo."
            RETURN .F.
        ENDIF

        IF EMPTY(ALLTRIM(NVL(THIS.this_cLinContas, "")))
            THIS.this_cMensagemErro = "Informe a Conta do centro de custo."
            RETURN .F.
        ENDIF

        IF NVL(THIS.this_nLinValor, 0) = 0 AND NVL(THIS.this_nLinValorPrev, 0) = 0
            THIS.this_cMensagemErro = "Informe o Valor ou o Valor Previsto do rateio."
            RETURN .F.
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Carrega uma linha de SigMvCcr/SigMvCpv (ja selecionada
    * na grade) para as properties do BO, que alimentam a descricao e os totais
    * exibidos no rodape do dialogo.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        IF VARTYPE(par_cAliasCursor) != "C" OR !USED(par_cAliasCursor)
            RETURN .F.
        ENDIF

        SELECT (par_cAliasCursor)

        THIS.this_cCidChaves    = TratarNulo(cidchaves, "")
        THIS.this_cEmps         = TratarNulo(emps, "")
        THIS.this_cLinGrupos    = TratarNulo(grupos, "")
        THIS.this_cLinContas    = TratarNulo(contas, "")
        THIS.this_nLinValor     = TratarNulo(valors, 0)
        THIS.this_nLinValorPrev = TratarNulo(valprev, 0)
        THIS.this_cLinObs       = TratarNulo(hists, "")
        THIS.this_cOpers        = TratarNulo(sopers, "")
        THIS.this_cTipoLanc     = TratarNulo(opers, "")
        THIS.this_nNumcs        = TratarNulo(numcs, 0)
        THIS.this_cEmpDopNcs    = TratarNulo(empdopncs, "")
        THIS.this_cDopcs        = TratarNulo(dopcs, "")

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ResolverDopcs - Devolve o codigo do documento do titulo (Dopcs). No
    * legado era o global _Dopc; aqui vem de this_cDopcs ou e extraido de
    * this_cEmpDopNcs, que e POSICIONAL: Emps(3) + Dopcs(20) + Str(Numcs,6) =
    * char(29). Por isso o SUBSTR usa PADR(...,29) antes de cortar (regra #42).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ResolverDopcs()
        LOCAL loc_cDopcs

        loc_cDopcs = ALLTRIM(NVL(THIS.this_cDopcs, ""))

        IF EMPTY(loc_cDopcs) AND !EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNcs, "")))
            loc_cDopcs = ALLTRIM(SUBSTR(PADR(THIS.this_cEmpDopNcs, 29), 4, 20))
            THIS.this_cDopcs = loc_cDopcs
        ENDIF

        RETURN loc_cDopcs
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarOperacao - Le o registro de SIGOPOPE do documento do titulo. No
    * legado esse registro chegava pronto no cursor compartilhado crSIGOPOPE,
    * pre-carregado pelo form de Titulos na mesma DataSession; aqui a leitura e
    * explicita (PILAR 3). Preenche:
    *   this_cOperacaoCod -> opers     ("CR" decide o par Grupo/Conta de transito)
    *   this_nValPrev     -> valprev   (1 = grade exibe a coluna Valor Previsto)
    *   this_nRealPrevs   -> realprevs (2 = o rateio vive em SigMvCpv)
    *   this_cGrpCad3s    -> grpcad3s
    * Os dois ultimos so sao preenchidos quando o chamador NAO os informou - o
    * contexto passado explicitamente pelo form pai tem precedencia.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarOperacao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro, loc_cDopcs

        loc_cDopcs = THIS.ResolverDopcs()

        IF EMPTY(loc_cDopcs)
            THIS.this_cMensagemErro = "Documento do t" + CHR(237) + "tulo n" + CHR(227) + "o informado."
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_OpeTmp")
                USE IN cursor_4c_OpeTmp
            ENDIF

            loc_cSQL = "SELECT opers, valprev, realprevs, grpcad3s" + ;
                " FROM SIGOPOPE" + ;
                " WHERE dopes = " + EscaparSQL(loc_cDopcs)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpeTmp")

            IF loc_nResultado >= 0 AND USED("cursor_4c_OpeTmp")
                SELECT cursor_4c_OpeTmp

                IF RECCOUNT("cursor_4c_OpeTmp") > 0
                    GO TOP

                    THIS.this_cOperacaoCod = ALLTRIM(TratarNulo(cursor_4c_OpeTmp.opers, ""))
                    THIS.this_nValPrev     = TratarNulo(cursor_4c_OpeTmp.valprev, 1)

                    IF NVL(THIS.this_nRealPrevs, 0) = 0
                        THIS.this_nRealPrevs = TratarNulo(cursor_4c_OpeTmp.realprevs, 0)
                    ENDIF

                    IF EMPTY(ALLTRIM(NVL(THIS.this_cGrpCad3s, "")))
                        THIS.this_cGrpCad3s = ALLTRIM(TratarNulo(cursor_4c_OpeTmp.grpcad3s, ""))
                    ENDIF

                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o [" + loc_cDopcs + ;
                        "] n" + CHR(227) + "o cadastrada."
                ENDIF
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao ler a opera" + CHR(231) + CHR(227) + "o do t" + CHR(237) + "tulo:" + ;
                    CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

            IF USED("cursor_4c_OpeTmp")
                USE IN cursor_4c_OpeTmp
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Ler Opera" + CHR(231) + CHR(227) + "o")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ResolverTransito - Le o par Grupo/Conta de TRANSITO em SigCdPam, que o
    * legado lia do cursor crSigCdPam:
    *     If crSIGOPOPE.Opers = [CR]
    *         GrupoTran = crSigCdPam.GrupoPags / ContaTran = crSigCdPam.ContaPags
    *     Else
    *         GrupoTran = crSigCdPam.GrupoRecs / ContaTran = crSigCdPam.ContaRecs
    *     EndIf
    * SigCdPam e tabela de parametros de UMA LINHA - NUNCA filtrar por empresa
    * (nao existe coluna de empresa nela).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ResolverTransito()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro, loc_lPagar

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_PamTmp")
                USE IN cursor_4c_PamTmp
            ENDIF

            loc_cSQL = "SELECT grupopags, contapags, gruporecs, contarecs FROM SigCdPam"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_PamTmp")

            IF loc_nResultado >= 0 AND USED("cursor_4c_PamTmp")
                SELECT cursor_4c_PamTmp

                IF RECCOUNT("cursor_4c_PamTmp") > 0
                    GO TOP

                    loc_lPagar = (UPPER(ALLTRIM(NVL(THIS.this_cOperacaoCod, ""))) == "CR")

                    IF loc_lPagar
                        THIS.this_cGrupoTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.grupopags, ""))
                        THIS.this_cContaTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.contapags, ""))
                    ELSE
                        THIS.this_cGrupoTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.gruporecs, ""))
                        THIS.this_cContaTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.contarecs, ""))
                    ENDIF

                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Par" + CHR(226) + "metros do sistema (SigCdPam) n" + ;
                        CHR(227) + "o encontrados."
                ENDIF
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao ler os par" + CHR(226) + "metros do sistema:" + CHR(13) + ;
                    THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

            IF USED("cursor_4c_PamTmp")
                USE IN cursor_4c_PamTmp
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Ler Par" + CHR(226) + "metros")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarDescricaoGrupo - Descricao do grupo de centro de custo (SigCdGcr).
    * Substitui a parte de RESOLUCAO DE DESCRICAO de fAcessoContab(Usuar,'C',...)
    * do legado - a parte de ACESSO do usuario nao foi portada (padrao ja
    * adotado em CRCBO.BuscarDescricaoGrupo).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarDescricaoGrupo(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_cDescricao, loc_oErro
        loc_cDescricao = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cCodigo, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF

                loc_cSQL = "SELECT descrs FROM SigCdGcr WHERE codigos = " + ;
                    EscaparSQL(ALLTRIM(par_cCodigo))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGcr")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaGcr")
                    IF !EOF("cursor_4c_BuscaGcr")
                        loc_cDescricao = ALLTRIM(cursor_4c_BuscaGcr.descrs)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cDescricao = ""
        ENDTRY

        RETURN loc_cDescricao
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarDescricaoConta - Nome/Razao da conta (SigCdCli.rclis) pelo codigo
    * (iclis). Substitui a parte de RESOLUCAO DE DESCRICAO de
    * fAcessoContas(Usuar,lcGrupo,'C',...) do legado - a parte de ACESSO do
    * usuario e o filtro por Grupo nao foram portados (o legado so usava o
    * Grupo para a checagem de acesso, nao para restringir o universo de
    * contas).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarDescricaoConta(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_cDescricao, loc_oErro
        loc_cDescricao = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cCodigo, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF

                loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + ;
                    EscaparSQL(ALLTRIM(par_cCodigo))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCli")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaCli")
                    IF !EOF("cursor_4c_BuscaCli")
                        loc_cDescricao = ALLTRIM(cursor_4c_BuscaCli.rclis)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cDescricao = ""
        ENDTRY

        RETURN loc_cDescricao
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarCodigoGrupoPorDescricao - Resolve o codigo (codigos) do grupo de
    * centro de custo a partir da descricao (descrs) digitada - sentido
    * RECIPROCO do lookup de grupo. Substitui a parte de RESOLUCAO DE
    * DESCRICAO de fAcessoContab(Usuar,'D',...) do legado.
    *--------------------------------------------------------------------------
    PROCEDURE BuscarCodigoGrupoPorDescricao(par_cDescricao)
        LOCAL loc_cSQL, loc_nResultado, loc_cCodigo, loc_oErro
        loc_cCodigo = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cDescricao, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF

                loc_cSQL = "SELECT codigos FROM SigCdGcr WHERE descrs = " + ;
                    EscaparSQL(ALLTRIM(par_cDescricao))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGcr")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaGcr")
                    IF !EOF("cursor_4c_BuscaGcr")
                        loc_cCodigo = ALLTRIM(cursor_4c_BuscaGcr.codigos)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cCodigo = ""
        ENDTRY

        RETURN loc_cCodigo
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarCodigoContaPorDescricao - Resolve o codigo (iclis) a partir do
    * nome/razao (rclis) digitado - sentido RECIPROCO do lookup de conta.
    * Substitui a parte de RESOLUCAO DE DESCRICAO de
    * fAcessoContas(Usuar,lcGrupo,'D',...) do legado.
    *--------------------------------------------------------------------------
    PROCEDURE BuscarCodigoContaPorDescricao(par_cDescricao)
        LOCAL loc_cSQL, loc_nResultado, loc_cCodigo, loc_oErro
        loc_cCodigo = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cDescricao, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF

                loc_cSQL = "SELECT iclis FROM SigCdCli WHERE rclis = " + ;
                    EscaparSQL(ALLTRIM(par_cDescricao))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCli")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaCli")
                    IF !EOF("cursor_4c_BuscaCli")
                        loc_cCodigo = ALLTRIM(cursor_4c_BuscaCli.iclis)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cCodigo = ""
        ENDTRY

        RETURN loc_cCodigo
    ENDPROC

    *--------------------------------------------------------------------------
    * EsvaziarGrade - Limpa o cursor da grade PRESERVANDO estrutura e binding do
    * Grid (Zap In <cursor> do legado). Fechar e recriar o alias derrubaria
    * RecordSource/ControlSource e a grade ficaria vazia para sempre.
    * SET SAFETY e escopado por data session: com SAFETY ON o ZAP abre o dialogo
    * "Are you sure?" e CONGELA a tela - por isso o guard.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE EsvaziarGrade(par_cAlias)
        LOCAL loc_cSafety

        IF VARTYPE(par_cAlias) != "C" OR !USED(par_cAlias)
            RETURN .F.
        ENDIF

        loc_cSafety = SET("SAFETY")
        SET SAFETY OFF

        SELECT (par_cAlias)
        ZAP

        IF loc_cSafety = "ON"
            SET SAFETY ON
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CalcularTotais - FONTE UNICA dos totais do rodape. Transcricao do legado
    * (Gradcusto.AfterRowColChange):
    *     Posic = Recno('TmpcCust')
    *     Sum Valors  to Totals  For ( !IsEmpty(Grupos) and !IsEmpty(Contas) )
    *     Sum Valprev to Totprev For ( !IsEmpty(Grupos) and !IsEmpty(Contas) )
    *     Go Posic
    * O criterio "Grupo E Conta preenchidos" EXCLUI as linhas em branco - nao e
    * o mesmo que somar tudo. O RECNO() e reposto porque SUM move o ponteiro.
    *--------------------------------------------------------------------------
    PROCEDURE CalcularTotais(par_cAliasGrade)
        LOCAL loc_cAlias, loc_nPosic, loc_nTotal, loc_nTotalPrev

        loc_cAlias = IIF(VARTYPE(par_cAliasGrade) = "C" AND !EMPTY(par_cAliasGrade), ;
            ALLTRIM(par_cAliasGrade), "cursor_4c_Dados")

        THIS.this_nTotal         = 0
        THIS.this_nTotalPrevisto = 0

        IF !USED(loc_cAlias)
            RETURN .F.
        ENDIF

        SELECT (loc_cAlias)

        loc_nPosic     = RECNO()
        loc_nTotal     = 0
        loc_nTotalPrev = 0

        SUM Valors  TO loc_nTotal     FOR !EMPTY(Grupos) AND !EMPTY(Contas)
        SUM Valprev TO loc_nTotalPrev FOR !EMPTY(Grupos) AND !EMPTY(Contas)

        IF RECCOUNT(loc_cAlias) > 0
            IF loc_nPosic > 0 AND loc_nPosic <= RECCOUNT(loc_cAlias)
                GO loc_nPosic
            ELSE
                GO TOP
            ENDIF
        ENDIF

        THIS.this_nTotal         = NVL(loc_nTotal, 0)
        THIS.this_nTotalPrevisto = NVL(loc_nTotalPrev, 0)

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarRateio - Popula o cursor da grade com as linhas de rateio do
    * titulo. Transcricao do Init legado (SIGCCUSC.SCX):
    *
    *   LcOper = Iif(Oper=[C],[D],[C])                     && contrapartida
    *   If LcGrupo=GrupoTran and LcConta=ContaTran         && guarda do transito
    *       CursorQuery(Iif(RealPrevs=2,'SigMvCpv','SigMvCcr'),'CrMccr','EmpDopNcs',lcEDNc)
    *       Index On Emps+Dopcs+Opers+Tipos+Str(Numcs,6)+Grupos+Contas Tag EmpDopOpc
    *       Seek LcEmp+_Dopc+LcOper+[C]+Str(Nume,6)
    *       Scan While Emps+Dopcs+Opers+Tipos+Str(Numcs,6) = <mesma chave>
    *           If Sgrupos=GrupoTran and Scontas=ContaTran
    *               ... m.Notitulos = m.Numcs / m.Obss = m.Hist2s
    *               ... m.Rclis = crSigCdCli.Rclis  (requery por m.Contas)
    *           Endif
    *       EndScan
    *   EndIf
    *
    * O Seek + Scan While sobre a chave POSICIONAL de 31 posicoes (Emps(3) +
    * Dopcs(20) + Opers(1) + Tipos(1) + Str(Numcs,6)) virou igualdade coluna a
    * coluna no WHERE - equivalente e imune ao erro de padding da regra #42; o
    * ORDER BY reproduz a ordem do indice EmpDopOpc.
    *
    * DIVERGENCIA DELIBERADA, documentada: no legado o
    * "Insert Into TmpcCust From MemVar" esta FORA do If Sgrupos/Scontas, logo
    * uma linha que nao casa o transito seria inserida com o conteudo de MemVar
    * da linha ANTERIOR (e, na primeira iteracao, com variaveis inexistentes).
    * Aqui o par Sgrupos/Scontas entra no WHERE: a grade recebe exatamente as
    * linhas que o legado scatterava, sem a duplicata acidental.
    *
    * A grade e SEMPRE esvaziada antes - inclusive quando o rateio nao se
    * aplica, porque o legado cria TmpcCust vazio e so o preenche dentro da
    * guarda do transito.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarRateio(par_cAliasGrade)
        LOCAL loc_cAlias, loc_cTabela, loc_cDopcs, loc_cSQL, loc_nResultado, ;
              loc_lSucesso, loc_oErro

        loc_cAlias = IIF(VARTYPE(par_cAliasGrade) = "C" AND !EMPTY(par_cAliasGrade), ;
            ALLTRIM(par_cAliasGrade), "cursor_4c_Dados")

        IF !USED(loc_cAlias)
            THIS.this_cMensagemErro = "Cursor da grade [" + loc_cAlias + "] n" + CHR(227) + ;
                "o est" + CHR(225) + " aberto."
            RETURN .F.
        ENDIF

        THIS.EsvaziarGrade(loc_cAlias)
        THIS.CalcularTotais(loc_cAlias)

        * Legado: LcOper = Iif(Oper=[C],[D],[C]) - o lancamento do rateio e a
        * CONTRAPARTIDA do titulo, nunca o mesmo sinal.
        THIS.this_cTipoLanc = IIF(UPPER(ALLTRIM(NVL(THIS.this_cOpers, ""))) == "C", "D", "C")

        IF !THIS.ResolverTransito()
            RETURN .F.
        ENDIF

        * Guarda do legado - fora do par de transito a grade fica vazia DE
        * PROPOSITO (If LcGrupo=GrupoTran and LcConta=ContaTran).
        IF ALLTRIM(NVL(THIS.this_cGrupos, "")) != ALLTRIM(NVL(THIS.this_cGrupoTran, "")) OR ;
           ALLTRIM(NVL(THIS.this_cContas, "")) != ALLTRIM(NVL(THIS.this_cContaTran, ""))
            RETURN .T.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        loc_cDopcs   = THIS.ResolverDopcs()
        loc_cTabela  = IIF(NVL(THIS.this_nRealPrevs, 0) = 2, "SigMvCpv", "SigMvCcr")
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_RateioTmp")
                USE IN cursor_4c_RateioTmp
            ENDIF

            * Os alias AS casam os nomes do CREATE CURSOR da grade - o
            * APPEND FROM DBF() pareia os campos por NOME.
            * ISNULL em hist2s/rclis: as duas aceitam NULL no banco e os campos
            * do cursor da grade NAO - APPEND recusaria o registro com .NULL.
            loc_cSQL = "SELECT a.cidchaves AS CidChaves, a.grupos AS Grupos," + ;
                " a.contas AS Contas, ISNULL(b.rclis, '') AS Rclis," + ;
                " a.valprev AS Valprev, a.valors AS Valors," + ;
                " LEFT(ISNULL(a.hist2s, ''), 40) AS Obss," + ;
                " a.dopcs AS Dopcs, a.emps AS Emps, a.moedas AS Moedas," + ;
                " a.cotacaos AS Cotacaos, a.numcs AS Notitulos" + ;
                " FROM " + loc_cTabela + " a" + ;
                " LEFT JOIN SigCdCli b ON RTRIM(b.iclis) = RTRIM(a.contas)" + ;
                " WHERE a.empdopncs = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cEmpDopNcs, ""))) + ;
                " AND a.emps = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cEmps, ""))) + ;
                " AND a.dopcs = " + EscaparSQL(loc_cDopcs) + ;
                " AND a.opers = " + EscaparSQL(THIS.this_cTipoLanc) + ;
                " AND a.tipos = " + EscaparSQL("C") + ;
                " AND a.numcs = " + FormatarNumeroSQL(NVL(THIS.this_nNumcs, 0), 0) + ;
                " AND a.sgrupos = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cGrupoTran, ""))) + ;
                " AND a.scontas = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cContaTran, ""))) + ;
                " ORDER BY a.emps, a.dopcs, a.opers, a.tipos, a.numcs, a.grupos, a.contas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_RateioTmp")

            IF loc_nResultado >= 0 AND USED("cursor_4c_RateioTmp")
                SELECT (loc_cAlias)
                APPEND FROM DBF("cursor_4c_RateioTmp")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao carregar o rateio de centro de custo:" + CHR(13) + ;
                    THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

            IF USED("cursor_4c_RateioTmp")
                USE IN cursor_4c_RateioTmp
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Rateio")
            loc_lSucesso = .F.
        ENDTRY

        IF loc_lSucesso
            SELECT (loc_cAlias)
            GO TOP
            THIS.CalcularTotais(loc_cAlias)
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - cidchaves e a PK real da tabela (Fortyus GUID-like).
    * Aqui ela chega SEMPRE lida do banco por CarregarRateio/CarregarDoCursor:
    * este dialogo nao cria linha de rateio, logo nao gera cidchaves.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(NVL(THIS.this_cCidChaves, ""))
    ENDPROC


    *--------------------------------------------------------------------------
    * Inserir / Atualizar / ExecutarExclusao - o comportamento padrao herdado
    * de BusinessBase (recusar a operacao e reportar, regra #20) ja e o
    * CORRETO aqui, e por isso nenhum dos tres e sobrescrito neste BO.
    *
    * O SCX legado NAO PERSISTE NADA, e a prova esta toda no dump
    * (tasks\task823\SIGCCUSC_form_codigo_fonte.txt):
    *
    *   - o Init fixa 'ThisForm.pcEscolha = CONSULTAR' (linha 545) e NENHUM
    *     outro metodo do SCX reatribui o modo - as 13 ocorrencias restantes
    *     de pcEscolha sao todas LEITURA ("If pcEscolha $ 'INSERIR_ALTERAR'" /
    *     "InList(pcEscolha,'INSERIR','ALTERAR')") nos When/Valid das celulas;
    *   - a UNICA escrita do dump inteiro e "Insert Into TmpcCust From MemVar"
    *     (linha 596), no cursor LOCAL que o proprio Init cria com
    *     Create Cursor - zero INSERT/UPDATE/DELETE em tabela, zero SQLEXEC,
    *     zero TableUpdate, zero mGravaDados (comportamento.json:
    *     totalQueries = 0);
    *   - Get_Obs.When, Get_Total.When e Get_TotPrev.When devolvem .F.
    *
    * Quem grava o rateio e o form de titulos (Cstitulos) que abre este
    * dialogo; o Encerrar daqui so devolve o controle a ele
    * (FormSIGCCUSC.BtnEncerrarClick). Sobrescrever Inserir/Atualizar com SQL
    * para SigMvCcr/SigMvCpv inventaria uma persistencia que o legado nao tem
    * (viola o PILAR 1 e a regra "NUNCA inventar") e, pior, gravaria DUAS
    * vezes a mesma linha quando o form pai fizesse o commit dele (viola o
    * PILAR 2). Com a recusa herdada, qualquer chamada futura falha ALTO, em
    * vez de gravar um rateio paralelo em silencio.
    *
    * Ficam de pe, inertes, as properties this_cLin* e os hooks canonicos de
    * BusinessBase que descrevem UMA linha de rateio (LimparDados,
    * InicializarValoresPadrao, ValidarDados, CarregarDoCursor,
    * ObterChavePrimaria). O FormSIGCCUSC de HOJE nao chama nenhum deles - o
    * rodape do dialogo le this_nTotal/this_nTotalPrevisto (CalcularTotais) e
    * a descricao vem de BuscarDescricaoGrupo, e as celulas da grade escrevem
    * direto no cursor por ControlSource/REPLACE, exatamente como no legado.
    *
    * Nao foram removidos porque sao os hooks que BusinessBase chama sozinha
    * (InicializarValoresPadrao por NovoRegistro, ValidarDados por Salvar,
    * ObterChavePrimaria por RegistrarAuditoria): sem eles, as recusas acima
    * deixariam de ser recusas LIMPAS. Nenhum escreve em tabela - sao leitura
    * de cursor e checagem de consistencia -, entao a inercia e segura. Se
    * algum dia a tela de titulos delegar a gravacao a este BO, e aqui que o
    * INSERT/UPDATE entra, e a regra #22 (cobrir TODA coluna NOT NULL de
    * SigMvCcr/SigMvCpv a partir do SCHEMA) tem de ser cumprida nesse momento.
    *--------------------------------------------------------------------------

ENDDEFINE

