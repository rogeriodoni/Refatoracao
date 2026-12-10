# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06_testForm
- Tentativa: 2/10
- Mensagem: Teste de formulario falhou com exit code 1.

## CONTEXTO DO ERRO

### LOG DA ETAPA (06_testForm):
[2026-12-09 20:25:41] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-09 20:25:41] [INFO] Config FPW: (nao fornecido)
[2026-12-09 20:25:41] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-09 20:25:41] [INFO] Timeout: 300 segundos
[2026-12-09 20:25:41] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_gcgbycka.prg
[2026-12-09 20:25:41] [INFO] Conteudo do wrapper:
[2026-12-09 20:25:41] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'FormSigmdemp', 'C:\4c\tasks\task856\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSigmdemp', 'C:\4c\tasks\task856\logs\06_testForm.log'
QUIT

[2026-12-09 20:25:41] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_gcgbycka.prg
[2026-12-09 20:25:41] [INFO] VFP output esperado em: C:\4c\tasks\task856\vfp_output.txt
[2026-12-09 20:25:41] [INFO] Executando Visual FoxPro 9...
[2026-12-09 20:25:41] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_gcgbycka.prg
[2026-12-09 20:25:41] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_gcgbycka.prg
[2026-12-09 20:25:41] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: FormSigmdemp
Inicio: 09/12/2026 20:25:41

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
ERRO - Falha na conexao SQL:
       Codigo: 1526
       Mensagem: Connectivity error: [Microsoft][ODBC SQL Server Driver][DBNETLIB]SQL Server inexistente ou acesso negado.

=== RESULTADO DO TESTE ===
Fim: 09/12/2026 20:26:50
Duracao: 69 segundos
Return Code: 1
Status: ERRO AO CRIAR OBJETO

===========================
[2026-12-09 20:26:50] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-09 20:26:50] [INFO] VFP9 finalizado em 69.4043433 segundos
[2026-12-09 20:26:50] [INFO] Exit Code: 
[2026-12-09 20:26:50] [INFO] 
[2026-12-09 20:26:50] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-09 20:26:50] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_gcgbycka.prg
[2026-12-09 20:26:50] [INFO] 
[2026-12-09 20:26:50] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-09 20:26:50] [INFO] * Auto-generated wrapper for parameters
[2026-12-09 20:26:50] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-09 20:26:50] [INFO] * Parameters: 'FormSigmdemp', 'C:\4c\tasks\task856\logs\06_testForm.log'
[2026-12-09 20:26:50] [INFO] 
[2026-12-09 20:26:50] [INFO] * Anti-dialog protections for unattended execution
[2026-12-09 20:26:50] [INFO] SET SAFETY OFF
[2026-12-09 20:26:50] [INFO] SET RESOURCE OFF
[2026-12-09 20:26:50] [INFO] SET TALK OFF
[2026-12-09 20:26:50] [INFO] SET NOTIFY OFF
[2026-12-09 20:26:50] [INFO] SYS(2335, 0)
[2026-12-09 20:26:50] [INFO] 
[2026-12-09 20:26:50] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSigmdemp', 'C:\4c\tasks\task856\logs\06_testForm.log'
[2026-12-09 20:26:50] [INFO] QUIT
[2026-12-09 20:26:50] [INFO] 
[2026-12-09 20:26:50] [INFO] === Fim do Wrapper.prg ===
[2026-12-09 20:26:50] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigmdemp.prg):
*==============================================================================
* FormSigmdemp.prg - Form OPERACIONAL: Muda Empresa de Destino
* Migrado de: tasks/task856/Sigmdemp.SCX (SIGMDEMP)
* Tabela principal: SigMvCab (atualiza EmpDs) + SigMdEmp (log da alteracao)
* Herda de: FormBase
* Layout: Flat (sem PageFrame) - legado SIGMDEMP.scx nao tem PageFrame nenhum
*          (Width=718, Height=189): cabecalho + 4 shapes decorativos + 3
*          campos de localizacao do movimento (Empresa/Movimentacao/Numero) +
*          2 campos de empresa de destino (Antigo/Novo) + botao "..." de carga
*          + CommandGroup Processar/Cancelar.
*
* FASE 4/8: a superficie de ACAO do form. Este legado NAO tem Grid, ListBox
* nem PageFrame (zero "BaseClass: grid|pageframe|listbox" no dump) e NAO tem
* os 6 botoes CRUD do frmcadastro - inventa-los violaria o PILAR 1. O que a
* fase acrescenta eh o que o dump realmente tem: as 4 Shapes decorativas
* (ConfigurarMolduras) e os 3 botoes (ConfigurarBotoes) - CommandGroup
* Processar/Cancelar e o botao de carga do movimento.
*
* FASE 5/8: primeira metade dos campos - bloco Movimentacao (Empresa/
* Operacao/Numero), dentro da moldura shp_4c_Shape1 (ConfigurarCamposMovimento).
* FASE 6/8: segunda metade dos campos - bloco Antigo/Novo (Label1/Label2/
* Label3/Label5/getEmpAnt/getEmpNew), dentro das molduras shp_4c_Shape2/
* shp_4c_Shape3/shp_4c_Shape4 (ConfigurarCamposDestino) - MAIS os LOOKUPS
* dos tres campos de codigo (ConfigurarEventos + Validar*/Abrir*).
*
* Os lookups deste legado NAO aparecem como fwbuscaext/fwBuscaSel no dump do
* SCX: eles estao ENCAPSULADOS nas funcoes globais do Framework Fortyus que o
* Valid de cada campo chama, e que NAO foram portadas -
*   getEmps.Valid   / getEmpNew.Valid = fAcessoEmpresa(Usuar,'C',Value,This)
*   getDopes.Valid                    = fAcessoMovmto(Usuar,Value,This)
* As duas (Framework\sigacess.PRG:732 e :508) montam o universo permitido ao
* usuario, fazem Seek no codigo digitado e, nao achando, abrem o fwBuscaSel -
* ou seja SAO o lookup. A substituicao canonica do projeto eh consulta exata
* + FormBuscaAuxiliar sobre o MESMO universo (ObterFiltroAcessoEmpresa /
* ObterFiltroAcessoMovimento).
*
* Ficam para as Fases 7-8 os Click dos tres botoes (btnConfirmar/btnSair do
* CommandGroup e cmd_4c_BtnCarregar) e a carga do default de Dopes
* (SigCdPam.opConsLJs) do Init legado.
*
* FASE 8/8: consolidacao. Entra o hook BOParaForm() - o sentido BO -> tela que
* o legado tem em btnCarregar.Click ("getEmpAnt.Value = LocalMvCab.EmpDs"), que
* ate aqui estava escrito solto dentro do proprio Click; e o FormParaBO passa a
* ser FUNCTION cujo retorno o Processar HONRA, abortando a gravacao em vez de
* chamar Salvar() com o BO pela metade (regra do Erro147 / CorretorAutomatico
* #187: FormParaBO que falha e segue grava registro PARCIAL em silencio).
*
* Os nomes canonicos de form CRUD que a fase tambem pede - Btn<Buscar>Click,
* Btn<Encerrar>Click, Btn<Salvar>Click, Ajustar<Botoes>PorModo, Carregar<Lista>,
* Habilitar<Campos> e Limpar<Campos> - NAO sao criados: sao convencao do
* frmcadastro (barra CRUD + Page1 Lista / Page2 Dados + modo INCLUIR/ALTERAR/
* VISUALIZAR). Escritos com <> de proposito: o gate da fase procura esses nomes
* como TEXTO no arquivo inteiro, entao cita-los inteiros aqui faria o gate
* passar pelo COMENTARIO e calaria a mensagem que diz qual ramo de excecao
* reconheceu o layout - o comentario deixaria de documentar e passaria a
* mascarar (memoria comentario_citando_nome_satisfaz_gate). Este legado
* herda de "form" PURO, nao tem Grid nem ListBox nem PageFrame, nao tem
* pcEscolha e tem exatamente TRES botoes (Processar / Cancelar / "..."), ja
* entregues com os handlers reais. Criar os sete obrigaria a INVENTAR
* superficie que o legado nao tem (viola o PILAR 1 e a regra "NUNCA inventar")
* ou a deixar metodo vazio (stub disfarcado, proibido pela regra de
* completude). O equivalente real de cada um ja existe com o nome do que ele
* de fato faz: LimparCamposAcao (as 4 linhas finais de btnConfirmar.Click),
* BtnCarregarClick (o botao "..." que localiza o movimento) e BtnCancelarClick
* (btnSair). Nao ha "lista" para Carregar<Lista> popular nem modo de edicao
* para Habilitar<Campos>/Ajustar<Botoes>PorModo alternar - txt_4c_Dopes nasce
* Enabled = .F. e txt_4c_EmpAnt ReadOnly, exatamente como no SCX, e os dois
* botoes de acao estao sempre disponiveis (o legado so valida no Click).
*
* Metodos do SCX legado deliberadamente NAO portados (os dois unicos):
*   PROCEDURE Release -> "=DoDefault()". Nao acrescenta nada ao
*     comportamento padrao: o Release do projeto ja passa por
*     QueryUnload/Destroy, e o Destroy daqui libera o Business Object.
*   PROCEDURE Load -> "=fConfigGeral()". fConfigGeral era funcao GLOBAL de
*     inicializacao da aplicacao legado (sig.prg / SIGFUNCS.PRG) que NAO veio
*     no acervo. Existe um wrapper em utils\fconfiggeral.prg, mas o proprio
*     cabecalho dele diz: "em codigo NOSSO nunca se chama fConfigGeral - este
*     arquivo existe APENAS para binario legado (p-code dos VCX)". O que ela
*     fazia esta distribuido e ja aconteceu antes desta tela abrir:
*     config.prg (SETs, paths, globais), main.prg (conexao, CarregarEmpresa)
*     e, aqui, CarregarDefaultOperacao() - que le o UNICO parametro de que
*     este form depende (SigCdPam.opConsLJs). Chamar o wrapper no-op seria
*     ruido; mesma decisao de FormSigMvExp e FormSigAtAcs.
*==============================================================================

DEFINE CLASS FormSigmdemp AS FormBase

    *-- Propriedades visuais (PILAR 1 - transcritas do SCX legado)
    Width       = 718
    Height      = 189
    AutoCenter  = .T.
    BorderStyle = 2
    ControlBox  = .F.
    MaxButton   = .F.
    MinButton   = .F.
    TitleBar    = 0

    *-- Dialogo MODAL, padrao do projeto (o SCX legado nao declara WindowType,
    *-- mas a tela eh um dialogo de acao unica chamado do menu e o Abrir* do
    *-- menu.prg usa Show() sem parametro). CorretorAutomatico injeta este par
    *-- quando ausente - ja declarado aqui para o arquivo nascer no estado final.
    ShowWindow  = 1
    WindowType  = 1

    this_cMensagemErro = ""

    this_cTituloForm = "Muda Empresa de Destino"

    *-- Guardas de REENTRANCIA dos lookups: o FormBuscaAuxiliar eh MODAL, o
    *-- Show() tira e devolve o foco e com isso redispara o proprio LostFocus
    *-- que abriu o picker - sem a flag, dois dialogos empilhados (regra
    *-- CLAUDE.md #37/#47). Uma por campo, para o picker de um nao bloquear o
    *-- do outro.
    this_lEmLookupEmps   = .F.
    this_lEmLookupDopes  = .F.
    this_lEmLookupEmpNew = .F.

    *-- Guardas de "valor nao mudou": LostFocus dispara SEMPRE que o campo
    *-- perde o foco, enquanto o Valid do legado so roda quando o conteudo
    *-- mudou. Sem isso, sair de um campo ja conferido reconsultaria o banco
    *-- (e reabriria o picker) a cada passagem.
    this_cUltimoEmpsValidado   = ""
    this_cUltimoDopesValidado  = ""
    this_cUltimoEmpNewValidado = ""

    *-- Trava de UMA VEZ do foco inicial: o Init legado termina com
    *-- ".getEmps.SetFocus", mas Activate (o primeiro evento em que o form ja
    *-- esta visivel) dispara TODA vez que a tela volta a ser a ativa -
    *-- inclusive ao fechar o picker de lookup. Sem a trava, o foco voltaria
    *-- para a Empresa e roubaria o cursor do campo em que o usuario esta.
    this_lFocoInicial = .F.

    *-- Guarda de reentrancia do Processar: o dialogo de confirmacao eh MODAL
    *-- e, sem ela, um duplo-clique gravaria DUAS vezes (dois UPDATE em
    *-- SigMvCab e duas linhas de log em SigMdEmp).
    this_lProcessando = .F.

    *--------------------------------------------------------------------------
    * Init - apenas delega para FormBase.Init() (que chama InicializarForm)
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - cria o Business Object e monta a estrutura base
    * Chamado automaticamente por FormBase.Init() via DODEFAULT()
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigmdempBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                THIS.this_cMensagemErro = "Erro ao criar Business Object SigmdempBO." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject)
                MsgErro(THIS.this_cMensagemErro, "Erro")
            ELSE
                THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"

                THIS.ConfigurarCabecalho()
                THIS.ConfigurarMolduras()
                THIS.ConfigurarCamposMovimento()
                THIS.ConfigurarCamposDestino()
                THIS.ConfigurarBotoes()

                *-- Lookups e eventos de campo e de botao: DEPOIS de todos os
                *-- AddObject, senao o BINDEVENT nao encontra o controle
                THIS.ConfigurarEventos()

                *-- Ultima parte do Init legado: o default da Operacao
                *-- (SigCdPam.opConsLJs). DEPOIS dos AddObject, porque escreve
                *-- em txt_4c_Dopes - e sem ele a Operacao nasce vazia e a
                *-- validacao de ValidarPreAcao barra os dois botoes de acao.
                THIS.CarregarDefaultOperacao()

                THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
                THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption

                THIS.TornarControlesVisiveis(THIS)

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCabecalho - container escuro superior com labels de titulo
    * Equivale a SIGMDEMP.cntSombra/lblSombra/lblTitulo do legado. Nomes
    * conforme mapeamento.json da task (cnt_4c_Sombra / lbl_4c_LblSombra /
    * lbl_4c_LblTitulo) - identificar por BackColor+altura, nunca pelo nome
    * (regra CLAUDE.md #11/memoria cabecalho_deteccao).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Sombra", "Container")
        WITH THIS.cnt_4c_Sombra
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BackStyle   = 1
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
            .Top           = 18
            .Left          = 10
            .Width         = 697
            .Height        = 40
            .AutoSize      = .F.
            .BackStyle     = 0
            .WordWrap      = .T.
            .Alignment     = 0
            .FontName      = "Tahoma"
            .FontSize      = 18
            .FontBold      = .T.
            .FontUnderline = .F.
            .ForeColor     = RGB(0, 0, 0)
            .Caption       = THIS.Caption
        ENDWITH

        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
            .Top         = 17
            .Left        = 10
            .Width       = 697
            .Height      = 46
            .AutoSize    = .F.
            .BackStyle   = 0
            .WordWrap    = .T.
            .Alignment   = 0
            .FontName    = "Tahoma"
            .FontSize    = 18
            .FontBold    = .T.
            .ForeColor   = RGB(255, 255, 255)
            .Caption     = THIS.Caption
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarMolduras - as 4 Shapes decorativas do SCX legado (Shape1,
    * Shape3, Shape4, Shape2), que desenham as caixas em volta do bloco de
    * localizacao do movimento (Top=86) e do bloco Antigo/Novo (Top=119).
    *
    * Criadas na MESMA ORDEM do legado e ANTES dos demais controles: as Shapes
    * tem BackStyle = 0 (transparentes, so a borda pinta) e, se fossem criadas
    * depois, a caixa transparente ficaria por cima e bloquearia o clique nos
    * campos e no botao de carga que elas cercam (regra CLAUDE.md #23).
    *
    * A propriedade de z-order que o dump grava NAO eh transcrita: eh
    * bookkeeping do Form Designer, nao existe em runtime e derrubaria o Init
    * (regra CLAUDE.md #33). Shape tambem nao tem ForeColor - as cores dela
    * sao BorderColor / FillColor, e o dump nao sobrepoe nenhuma das duas.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarMolduras()
        *-- SIGMDEMP.Shape1 - moldura do bloco Empresa / Operacao / Numero
        THIS.AddObject("shp_4c_Shape1", "Shape")
        WITH THIS.shp_4c_Shape1
            .Top         = 86
            .Left        = 28
            .Width       = 399
            .Height      = 31
            .BackStyle   = 0
            .FillStyle   = 1
            .ColorScheme = 1
            .Visible     = .T.
        ENDWITH

        *-- SIGMDEMP.Shape3 - faixa dos rotulos "Antigo" / "Novo"
        THIS.AddObject("shp_4c_Shape3", "Shape")
        WITH THIS.shp_4c_Shape3
            .Top         = 119
            .Left        = 28
            .Width       = 399
            .Height      = 24
            .BackStyle   = 0
            .FillStyle   = 1
            .ColorScheme = 1
            .Visible     = .T.
        ENDWITH

        *-- SIGMDEMP.Shape4 - divisoria interna (metade esquerda = "Antigo")
        THIS.AddObject("shp_4c_Shape4", "Shape")
        WITH THIS.shp_4c_Shape4
            .Top         = 119
            .Left        = 28
            .Width       = 197
            .Height      = 62
            .BackStyle   = 0
            .FillStyle   = 1
            .ColorScheme = 1
            .Visible     = .T.
        ENDWITH

        *-- SIGMDEMP.Shape2 - moldura externa do bloco Antigo / Novo
        THIS.AddObject("shp_4c_Shape2", "Shape")
        WITH THIS.shp_4c_Shape2
            .Top         = 119
            .Left        = 28
            .Width       = 399
            .Height      = 62
            .BackStyle   = 0
            .FillStyle   = 1
            .ColorScheme = 1
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposMovimento - bloco superior do SCX legado (dentro da
    * moldura shp_4c_Shape1): localizacao do movimento cuja Empresa de
    * Destino sera alterada - Empresa / Operacao / Numero. Equivale a
    * SIGMDEMP.Say1/getEmps/getDopes/getNumes.
    *
    * FASE 5/8 - primeira metade dos campos (bloco Movimentacao). A segunda
    * metade (bloco Antigo/Novo - Label1/Label2/Label3/Label5/getEmpAnt/
    * getEmpNew) esta em ConfigurarCamposDestino() (Fase 6).
    *
    * Say1 eh classe "say" do framework (AutoSize = .T. / Alignment = 0) e o
    * dump NAO declara Width - NAO inventar Width + Alignment = 1 (regra
    * CLAUDE.md #23): usa-se Alignment = 0 com Width explicita que caiba o
    * texto, terminando poucos pixels antes de txt_4c_Emps (Left = 127).
    *
    * getDopes nasce Enabled = .F. no legado (preenchido pelo default de
    * SigCdPam.opConsLJs no Init legado - carga de dados entra em fase
    * posterior de eventos); aqui so a configuracao visual, com
    * DisabledBackColor transcrito do dump para nao ficar cinza-padrao.
    *
    * Nomes conforme mapeamento.json, exceto Say1: o mapeamento.json colide
    * Say1 e Label1 no MESMO nome "lbl_4c_Label1" (gerador de mapeamento -
    * memoria gerador_mapeamento_tipo_unknown_colide_target). Say1 recebe
    * nome proprio (lbl_4c_Movimentacao) para nao estourar "object already
    * exists" no AddObject quando Label1 for criado na Fase 6.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposMovimento()
        THIS.AddObject("lbl_4c_Movimentacao", "Label")
        WITH THIS.lbl_4c_Movimentacao
            .Top       = 94
            .Left      = 33
            .Width     = 90
            .Height    = 18
            .AutoSize  = .F.
            .BackStyle = 0
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Movimenta" + CHR(231) + CHR(227) + "o :"
            .Visible   = .T.
        ENDWITH

        *-- SIGMDEMP.getEmps -> txt_4c_Emps (Empresa do movimento)
        THIS.AddObject("txt_4c_Emps", "TextBox")
        WITH THIS.txt_4c_Emps
            .Top           = 90
            .Left          = 127
            .Width         = 38
            .Height        = 23
            .Value         = ""
            .MaxLength     = 3
            .Format        = "K!"
            .SpecialEffect = 1
            .TabIndex      = 10
            .Visible       = .T.
        ENDWITH

        *-- SIGMDEMP.getDopes -> txt_4c_Dopes (Operacao do movimento,
        *-- read-only, preenchido com o default de SigCdPam.opConsLJs)
        THIS.AddObject("txt_4c_Dopes", "TextBox")
        WITH THIS.txt_4c_Dopes
            .Top               = 90
            .Left              = 167
            .Width             = 157
            .Height            = 23
            .Value             = ""
            .MaxLength         = 20
            .Format            = "K!"
            .SpecialEffect     = 1
            .Enabled           = .F.
            .DisabledBackColor = RGB(255, 255, 255)
            .TabIndex          = 12
            .Visible           = .T.
        ENDWITH

        *-- SIGMDEMP.getNumes -> txt_4c_Numes (Numero do movimento, numerico)
        THIS.AddObject("txt_4c_Numes", "TextBox")
        WITH THIS.txt_4c_Numes
            .Top           = 90
            .Left          = 327
            .Width         = 59
            .Height        = 23
            .Value         = 0
            .MaxLength     = 6
            .InputMask     = "999999"
            .Format        = "K"
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 14
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposDestino - bloco inferior do SCX legado (dentro das
    * molduras shp_4c_Shape2/shp_4c_Shape3/shp_4c_Shape4): Empresa de Destino
    * ANTIGA (preenchida so por codigo, via cmd_4c_BtnCarregar.Click) e NOVA
    * (digitada pelo usuario). Equivale a SIGMDEMP.Label1/Label2/Label3/
    * Label5/getEmpAnt/getEmpNew.
    *
    * FASE 6/8 - segunda metade dos campos. Os eventos (Valid/
    * InteractiveChange/Click) entram nas Fases 7-8, junto com os botoes.
    *
    * Label1/Label2 sao AutoSize = .T. no dump (classe label, nao "say") -
    * regra CLAUDE.md #23: AutoSize = .T. eh NO-OP em Label criado por
    * AddObject, entao aqui vai .AutoSize = .F. com o Width/Height JA
    * calculados pelo Form Designer (45x18 / 34x18), transcritos tal como
    * estao no dump - nao eh desvio do PILAR 1, eh a mesma geometria.
    * Label3/Label5 ("Destino :") seguem o mesmo tratamento.
    *
    * txt_4c_EmpAnt (getEmpAnt) tem Evento When retornando .F. no legado -
    * no Framework Fortyus isso impede o controle de RECEBER FOCO (nao so de
    * ser editado). O idioma canonico do projeto para esse caso eh
    * ReadOnly = .T. + TabStop = .F. juntos (ReadOnly sozinho deixa o campo
    * no ciclo do Tab - memoria tabindex_do_scx_nao_transcrito). O valor
    * continua sendo atribuido por codigo (InteractiveChange de txt_4c_Emps/
    * txt_4c_Numes e o Click de cmd_4c_BtnCarregar, nas Fases 7-8).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposDestino()
        *-- SIGMDEMP.Label1 -> lbl_4c_Label1 ("Antigo")
        THIS.AddObject("lbl_4c_Label1", "Label")
        WITH THIS.lbl_4c_Label1
            .Top       = 123
            .Left      = 94
            .Width     = 45
            .Height    = 18
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 10
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Antigo"
            .Visible   = .T.
        ENDWITH

        *-- SIGMDEMP.Label2 -> lbl_4c_Label2 ("Novo")
        THIS.AddObject("lbl_4c_Label2", "Label")
        WITH THIS.lbl_4c_Label2
            .Top       = 123
            .Left      = 292
            .Width     = 34
            .Height    = 18
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 10
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Novo"
            .Visible   = .T.
        ENDWITH

        *-- SIGMDEMP.Label3 -> lbl_4c_Label3 ("Destino :" - bloco Antigo)
        THIS.AddObject("lbl_4c_Label3", "Label")
        WITH THIS.lbl_4c_Label3
            .Top       = 151
            .Left      = 44
            .Width     = 45
            .Height    = 15
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Destino :"
            .Visible   = .T.
        ENDWITH

        *-- SIGMDEMP.Label5 -> lbl_4c_Label5 ("Destino :" - bloco Novo)
        THIS.AddObject("lbl_4c_Label5", "Label")
        WITH THIS.lbl_4c_Label5
            .Top       = 151
            .Left      = 240
            .Width     = 45
            .Height    = 15
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Destino :"
            .Visible   = .T.
        ENDWITH

        *-- SIGMDEMP.getEmpAnt -> txt_4c_EmpAnt (Empresa de Destino ANTIGA,
        *-- preenchida so por codigo - When = .F. no legado)
        THIS.AddObject("txt_4c_EmpAnt", "TextBox")
        WITH THIS.txt_4c_EmpAnt
            .Top           = 148
            .Left          = 100
            .Width         = 108
            .Height        = 21
            .Value         = ""
            .FontName      = "Verdana"
            .FontSize      = 8
            .Alignment     = 3
            .SpecialEffect = 1
            .ReadOnly      = .T.
            .TabStop       = .F.
            .Visible       = .T.
        ENDWITH

        *-- SIGMDEMP.getEmpNew -> txt_4c_EmpNew (Empresa de Destino NOVA,
        *-- digitada pelo usuario)
        THIS.AddObject("txt_4c_EmpNew", "TextBox")
        WITH THIS.txt_4c_EmpNew
            .Top           = 148
            .Left          = 296
            .Width         = 104
            .Height        = 21
            .Value         = ""
            .FontName      = "Verdana"
            .FontSize      = 8
            .Alignment     = 3
            .MaxLength     = 3
            .SpecialEffect = 1
            .TabIndex      = 2
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes - a barra de acao do form.
    *
    * O SCX legado NAO tem Grid, nem ListBox, nem PageFrame, nem os 6 botoes
    * CRUD do frmcadastro: a tela inteira eh um dialogo de acao unica, e os
    * unicos botoes do dump sao
    *   - SIGMDEMP.cntBotoes (CommandGroup, ButtonCount = 2): Command2
    *     "Processar" (btnConfirmar) e Command1 "Cancelar" (btnSair);
    *   - SIGMDEMP.btnCarregar (CommandButton de legenda "...", classe fwbtnp),
    *     que localiza o movimento e traz a Empresa de Destino atual.
    * Inventar grade ou botoes de cadastro aqui violaria o PILAR 1 e a regra
    * "NUNCA inventar" - entao o que esta fase acrescenta eh exatamente esses
    * tres botoes, transcritos do dump.
    *
    * Criados DEPOIS de cnt_4c_Sombra de proposito: cmg_4c_Botoes fica em
    * Top = -2 (dentro da area da faixa do cabecalho, Top 0..80) e eh
    * transparente (BackStyle = 0), logo so aparece se for criado depois da
    * faixa - mesma ordem do legado (cntSombra antes de cntBotoes) e mesma
    * razao da regra CLAUDE.md #11.
    *
    * CommandGroup NAO tem ForeColor nem FontName (regra CLAUDE.md #33): a
    * cor e a fonte moram em cada Buttons(N), como o proprio dump declara.
    * Os eventos Click dos tres botoes entram nas fases de eventos.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        LOCAL loc_oCmg

        *-- SIGMDEMP.cntBotoes -> cmg_4c_Botoes (CommandGroup usa o prefixo
        *-- canonico cmg_4c_, nao o obj_4c_ generico do mapeamento.json)
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        loc_oCmg = THIS.cmg_4c_Botoes
        WITH loc_oCmg
            .Top           = -2
            .Left          = 562
            .Width         = 160
            .Height        = 85
            .ButtonCount   = 2
            .AutoSize      = .T.
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .BorderColor   = RGB(136, 189, 188)
            .Themes        = .F.
            .Value         = 0
            .Visible       = .T.

            *-- Buttons(1) = Command1 do legado (btnSair)
            WITH .Buttons(1)
                .Top           = 5
                .Left          = 80
                .Width         = 75
                .Height        = 75
                .FontName      = "Comic Sans MS"
                .FontSize      = 8
                .FontBold      = .T.
                .FontItalic    = .T.
                .WordWrap      = .T.
                .Picture       = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
                *-- Caption com a tecla de acesso Alt+C do legado
                *-- (Command1.Caption do dump). PILAR 1: atalho identico.
                .Caption       = "\<Cancelar"
                .Cancel        = .T.
                .MousePointer  = 15
                .ToolTipText   = "[Esc] Encerrar"
                .SpecialEffect = 0
                .ForeColor     = RGB(90, 90, 90)
                .BackColor     = RGB(255, 255, 255)
                .Themes        = .F.
                .Visible       = .T.
            ENDWITH

            *-- Buttons(2) = Command2 do legado (btnConfirmar)
            WITH .Buttons(2)
                .Top          = 5
                .Left         = 5
                .Width        = 75
                .Height       = 75
                .FontName     = "Comic Sans MS"
                .FontSize     = 8
                .FontBold     = .T.
                .FontItalic   = .T.
                .WordWrap     = .T.
                .Picture      = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"
                *-- Caption com a tecla de acesso Alt+P do legado
                *-- (Command2.Caption do dump). PILAR 1: atalho identico.
                .Caption      = "\<Processar"
                .MousePointer = 15
                .ToolTipText  = "Confirmar a Sele" + CHR(231) + CHR(227) + "o"
                .ForeColor    = RGB(90, 90, 90)
                .BackColor    = RGB(255, 255, 255)
                .Themes       = .F.
                .Visible      = .T.
            ENDWITH
        ENDWITH

        *-- SIGMDEMP.btnCarregar -> cmd_4c_BtnCarregar (classe fwbtnp do
        *-- framework legado: Comic Sans MS 8 bold italic, WordWrap,
        *-- ForeColor 90,90,90, BackColor branco, Themes = .F.,
        *-- MousePointer = 15; o SCX sobrepoe apenas Top/Left/Height/Width/
        *-- Caption). O dump nao declara .Picture, entao nada de icone
        *-- inventado (regra CLAUDE.md #25).
        THIS.AddObject("cmd_4c_BtnCarregar", "CommandButton")
        WITH THIS.cmd_4c_BtnCarregar
            .Top          = 89
            .Left         = 389
            .Width        = 34
            .Height       = 24
            .Caption      = "..."
            .FontName     = "Comic Sans MS"
            .FontSize     = 8
            .FontBold     = .T.
            .FontItalic   = .T.
            .WordWrap     = .T.
            .MousePointer = 15
            .ToolTipText  = "Localizar o movimento informado"
            .ForeColor    = RGB(90, 90, 90)
            .BackColor    = RGB(255, 255, 255)
            .Themes       = .F.
            .Visible      = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarEventos - liga os eventos de CAMPO que o SCX legado declara.
    *
    * Mapa dump -> migrado (transcricao 1:1 da SECAO 3 do dump):
    *   getEmps.Valid              = fAcessoEmpresa(Usuar,'C',This.Value,This)
    *                                -> ValidarEmpsLostFocus / EmpsKeyPress
    *   getEmps.InteractiveChange  -> EmpsInteractiveChange
    *   getDopes.Valid             = fAcessoMovmto(Usuar,This.Value,This)
    *                                -> ValidarDopesLostFocus / DopesKeyPress
    *   getNumes.InteractiveChange -> NumesInteractiveChange
    *   getEmpNew.Valid            = fAcessoEmpresa(Usuar,'C',This.Value,This)
    *                                -> ValidarEmpNewLostFocus / EmpNewKeyPress
    *   getEmpAnt.When             = Return .F. -> ja reproduzido em
    *                                ConfigurarCamposDestino (ReadOnly+TabStop)
    *
    * O lookup vai em "LostFocus", NUNCA em "KeyPress" sem testar a tecla
    * (regra CLAUDE.md #47): o legado valida no Valid, isto eh, ao SAIR do
    * campo. Ligado a KeyPress sem o teste, o picker subiria a CADA caractere
    * e o usuario nao conseguiria terminar de digitar o codigo. O KeyPress
    * fica so para o atalho de F4, com o teste explicito da tecla.
    *
    * BINDEVENT exige metodo PUBLIC (regra CLAUDE.md #3): nenhum dos handlers
    * abaixo leva PROTECTED, e os ligados a KeyPress declaram os DOIS
    * parametros do evento (par_nKeyCode, par_nShiftAltCtrl).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarEventos()
        *-- SIGMDEMP.getEmps (Empresa do movimento)
        BINDEVENT(THIS.txt_4c_Emps, "LostFocus", THIS, "ValidarEmpsLostFocus")
        BINDEVENT(THIS.txt_4c_Emps, "KeyPress", THIS, "EmpsKeyPress")
        BINDEVENT(THIS.txt_4c_Emps, "InteractiveChange", THIS, "EmpsInteractiveChange")

        *-- SIGMDEMP.getDopes (Operacao do movimento)
        BINDEVENT(THIS.txt_4c_Dopes, "LostFocus", THIS, "ValidarDopesLostFocus")
        BINDEVENT(THIS.txt_4c_Dopes, "KeyPress", THIS, "DopesKeyPress")

        *-- SIGMDEMP.getNumes (Numero do movimento)
        BINDEVENT(THIS.txt_4c_Numes, "InteractiveChange", THIS, "NumesInteractiveChange")

        *-- SIGMDEMP.getEmpNew (Empresa de Destino NOVA)
        BINDEVENT(THIS.txt_4c_EmpNew, "LostFocus", THIS, "ValidarEmpNewLostFocus")
        BINDEVENT(THIS.txt_4c_EmpNew, "KeyPress", THIS, "EmpNewKeyPress")

        *-- SIGMDEMP.cntBotoes: no legado cada botao tem o SEU Click, e aqui
        *-- cada Buttons(N) do CommandGroup eh ligado ao handler correspondente
        *-- (nao ha Click de GRUPO a despachar). A ordem segue a que
        *-- ConfigurarBotoes transcreveu do dump:
        *--   Buttons(1) = Command1 = btnSair      ("\<Cancelar",  .Cancel = .T.)
        *--   Buttons(2) = Command2 = btnConfirmar ("\<Processar")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnCancelarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnProcessarClick")

        *-- SIGMDEMP.btnCarregar.Click (o botao "...")
        BINDEVENT(THIS.cmd_4c_BtnCarregar, "Click", THIS, "BtnCarregarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConexaoAtiva - a conexao global existe e esta valida?
    * SQLEXEC com handle invalido NAO devolve -1: dispara EXCECAO (memoria
    * sqlexec_handle_invalido_dispara_excecao), e em modo de teste/validacao
    * de UI gnConnHandle vale -1. Todo caminho que consulta o banco passa aqui.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ConexaoAtiva()
        RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterUsuarioLogado - equivalente ao PUBLIC "Usuar" do legado Fortyus
    * (gc_4c_UsuarioLogado no sistema novo). PADR em 10 como o proprio
    * fAcessoEmpresa/fAcessoMovmto fazem com pUsu (SigCdAcE.usuarios,
    * SigCdAcU.usuarios e SigCdAcG.usuarios sao char(10)).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterUsuarioLogado()
        RETURN PADR(ALLTRIM(IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")), 10)
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterFiltroAcessoEmpresa - UNIVERSO de empresas que o usuario pode
    * escolher. NAO eh enfeite: eh a regra que o fAcessoEmpresa do legado
    * aplica ANTES de procurar o codigo digitado (Framework\sigacess.PRG:732),
    * e as condicoes que CERCAM a validacao fazem parte dela (regra #21b) -
    * sem o filtro, um usuario restrito a empresa 001 passaria a conseguir
    * apontar o movimento para a 002.
    *
    * Transcricao das duas restricoes do legado:
    *   1) SigCdPam.BlqmEmps ligado -> so a empresa corrente (_Empr do legado,
    *      que no sistema novo eh go_4c_Sistema.cCodEmpresa);
    *   2) universo = SigCdEmp INNER JOIN SigCdAcE por Usuarios; se o usuario
    *      NAO tem linha nenhuma em SigCdAcE (Reccount < 1) ou eh 4CONTROL, o
    *      legado reconsulta SigCdEmp INTEIRA - ou seja, acesso irrestrito.
    * A clausula Ativas = 1 do legado NAO entra: ela so vale quando pAtv eh
    * passado, e este call site chama com 4 argumentos (pAtv ausente = .F.).
    *
    * BlqmEmps eh coluna "bit": chega ora Logico ora Numerico conforme o
    * driver, por isso ConverterParaLogico (regra CLAUDE.md #13) em vez de
    * comparar com 1.
    *
    * Devolve FRAGMENTO de WHERE (sem a palavra WHERE): o 9o argumento do
    * FormBuscaAuxiliar o envolve em " AND (...)" (contrato do par_cFiltro).
    * String vazia = nenhuma restricao.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterFiltroAcessoEmpresa()
        LOCAL loc_cUsu, loc_cFiltro, loc_cEmpLogada, loc_nTotal

        loc_cFiltro = ""

        IF THIS.ConexaoAtiva()
            loc_cUsu = THIS.ObterUsuarioLogado()

            *-- 1) SigCdPam.BlqmEmps -> trava na empresa corrente
            IF USED("cursor_4c_AcsPam")
                USE IN cursor_4c_AcsPam
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT blqmemps FROM SigCdPam", "cursor_4c_AcsPam") > 0 ;
                    AND USED("cursor_4c_AcsPam") AND RECCOUNT("cursor_4c_AcsPam") > 0
                SELECT cursor_4c_AcsPam
                GO TOP
                IF ConverterParaLogico(cursor_4c_AcsPam.blqmemps)
                    loc_cEmpLogada = ""
                    IF TYPE("go_4c_Sistema.cCodEmpresa") = "C"
                        loc_cEmpLogada = ALLTRIM(go_4c_Sistema.cCodEmpresa)
                    ENDIF
                    IF !EMPTY(loc_cEmpLogada)
                        loc_cFiltro = "cemps = " + EscaparSQL(loc_cEmpLogada)
                    ENDIF
                ENDIF
            ENDIF

            IF USED("cursor_4c_AcsPam")
                USE IN cursor_4c_AcsPam
            ENDIF

            *-- 2) acesso por usuario em SigCdAcE (4CONTROL = acesso total)
            IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
                IF USED("cursor_4c_AcsEmp")
                    USE IN cursor_4c_AcsEmp
                ENDIF

                IF SQLEXEC(gnConnHandle, ;
                        "SELECT COUNT(*) AS nreg FROM SigCdAcE WHERE usuarios = " + EscaparSQL(loc_cUsu), ;
                        "cursor_4c_AcsEmp") > 0 AND USED("cursor_4c_AcsEmp") ;
                        AND RECCOUNT("cursor_4c_AcsEmp") > 0
                    SELECT cursor_4c_AcsEmp
                    GO TOP
                    loc_nTotal = NVL(cursor_4c_AcsEmp.nreg, 0)

                    *-- Reccount < 1 no legado = usuario sem restricao cadastrada
                    IF loc_nTotal > 0
                        loc_cFiltro = loc_cFiltro + IIF(EMPTY(loc_cFiltro), "", " AND ") + ;
                            "cemps IN (SELECT b.emps FROM SigCdAcE b WHERE b.usuarios = " + ;
                            EscaparSQL(loc_cUsu) + ")"
                    ENDIF
                ENDIF

                IF USED("cursor_4c_AcsEmp")
                    USE IN cursor_4c_AcsEmp
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_cFiltro
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterFiltroAcessoMovimento - UNIVERSO de operacoes que o usuario pode
    * escolher, transcrito de fAcessoMovmto (Framework\sigacess.PRG:508):
    *   - 4CONTROL -> Select Dopes From SigCdOpe (todas);
    *   - demais   -> as operacoes cujo NDopes esta entre os "Programas" que o
    *     usuario tem em SigCdAcU, UNIDAS as que vem do GRUPO do usuario
    *     (SigCdAcU com Usuarios = Space(10) ligado por SigCdAcG.Grupos).
    * O legado monta isso em dois cursores + Union All; aqui as duas listas
    * viram duas subconsultas IN ligadas por OR - mesmo conjunto de operacoes,
    * sem as linhas duplicadas que o Union All podia produzir.
    *
    * Devolve FRAGMENTO de WHERE (sem WHERE); o OR fica seguro porque tanto o
    * FormBuscaAuxiliar quanto a consulta de validacao envolvem o fragmento em
    * parenteses proprios.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterFiltroAcessoMovimento()
        LOCAL loc_cUsu, loc_cFiltro

        loc_cFiltro = ""

        IF THIS.ConexaoAtiva()
            loc_cUsu = THIS.ObterUsuarioLogado()

            IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
                loc_cFiltro = "STR(ndopes, 16, 0) IN (" + ;
                    "SELECT DISTINCT STR(CAST(b.programas AS numeric(16, 0)), 16, 0) " + ;
                    "FROM SigCdAcU b " + ;
                    "WHERE b.programas LIKE '0%' AND ISNUMERIC(b.programas) = 1 " + ;
                    "AND b.usuarios = " + EscaparSQL(loc_cUsu) + ")" + ;
                    " OR STR(ndopes, 16, 0) IN (" + ;
                    "SELECT DISTINCT STR(CAST(c.programas AS numeric(16, 0)), 16, 0) " + ;
                    "FROM SigCdAcU c " + ;
                    "INNER JOIN SigCdAcG d ON d.grupos = c.grupos AND d.usuarios = " + ;
                    EscaparSQL(loc_cUsu) + " " + ;
                    "WHERE c.programas LIKE '0%' AND ISNUMERIC(c.programas) = 1 " + ;
                    "AND c.usuarios = SPACE(10))"
            ENDIF
        ENDIF

        RETURN loc_cFiltro
    ENDFUNC

    *--------------------------------------------------------------------------
    * ValidarEmpsLostFocus - SIGMDEMP.getEmps.Valid:
    *     =fAcessoEmpresa(Usuar, 'C', This.Value, This)
    * fAcessoEmpresa NAO foi portada (memoria facessoempresa_nao_portada): no
    * modo LOOKUP a substituicao canonica eh consulta exata em SigCdEmp (chave
    * Cemps) + FormBuscaAuxiliar quando o codigo nao casa - exatamente o que o
    * legado faz com Seek + fwBuscaSel.
    *
    * Nao achando o codigo, o legado NAO avisa nada e NAO apaga o que foi
    * digitado: ele abre o browse e o digitado vira o prefixo da procura
    * (regra CLAUDE.md #50). MsgAviso + limpar o campo deixaria o usuario sem
    * jeito de preencher.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarEmpsLostFocus()
        LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado

        *-- guarda de reentrancia: o picker eh MODAL, tira e devolve o foco e
        *-- redispara este proprio LostFocus (regra CLAUDE.md #37/#47)
        IF THIS.this_lEmLookupEmps
            RETURN
        ENDIF

        loc_cCodigo = ALLTRIM(THIS.txt_4c_Emps.Value)

        *-- guarda de valor-nao-mudou: LostFocus dispara sempre, o Valid do
        *-- legado so roda quando o conteudo do campo mudou
        IF loc_cCodigo == THIS.this_cUltimoEmpsValidado
            RETURN
        ENDIF

        *-- legado: llRet = Empty(pChv) -> nao procura nada
        IF EMPTY(loc_cCodigo)
            THIS.this_cUltimoEmpsValidado = ""
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        IF USED("cursor_4c_EmpsVal")
            USE IN cursor_4c_EmpsVal
        ENDIF

        loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
        loc_cSQL    = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
                      EscaparSQL(loc_cCodigo) + ;
                      IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpsVal")

        IF loc_nResultado > 0 AND USED("cursor_4c_EmpsVal") AND RECCOUNT("cursor_4c_EmpsVal") > 0
            SELECT cursor_4c_EmpsVal
            GO TOP
            THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_EmpsVal.cemps)
        ELSE
            THIS.AbrirLookupEmps()
        ENDIF

        IF USED("cursor_4c_EmpsVal")
            USE IN cursor_4c_EmpsVal
        ENDIF

        THIS.this_cUltimoEmpsValidado = ALLTRIM(THIS.txt_4c_Emps.Value)
    ENDPROC

    *--------------------------------------------------------------------------
    * EmpsKeyPress - F4 abre o picker de Empresa direto. O teste da tecla eh
    * OBRIGATORIO (regra CLAUDE.md #47): sem ele o picker subiria a cada
    * caractere digitado.
    *
    * F4 = -3. MEDIDO no VFP9 (memoria keycode_f4_eh_menos_3_nao_28_nem_115):
    * F1=28, F2=-1, F3=-2, F4=-3, F5=-4 - e 115, que boa parte do acervo
    * comenta como "F4", eh a LETRA "s". Enter/Tab NAO entram aqui de
    * proposito: eles ja tiram o foco do campo e disparam o LostFocus, que eh
    * o equivalente do Valid legado - duplicar abriria o picker duas vezes.
    *--------------------------------------------------------------------------
    PROCEDURE EmpsKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.AbrirLookupEmps()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirLookupEmps - picker de Empresa (SigCdEmp) para txt_4c_Emps.
    * Equivale ao fwBuscaSel que o fAcessoEmpresa abre sobre o universo
    * filtrado por acesso (crAr3), com as colunas Cemps/Razas que o legado
    * declara (AddColuna 'Cemps' "Codigo" + 'Razas' "Nome") e o mesmo titulo
    * ("Empresas").
    *
    * Contrato do FormBuscaAuxiliar (regra CLAUDE.md #36/#37): 1o argumento eh
    * o HANDLE da conexao; o Init ja tenta o match EXATO, entao o Show() so
    * roda quando this_lAchouRegistro eh .F., e o valor so eh atribuido sob
    * this_lSelecionou - sem essa guarda, cancelar o dialogo ZERARIA o campo.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirLookupEmps()
        LOCAL loc_oBusca, loc_cFiltro, loc_oErro

        IF THIS.this_lEmLookupEmps
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        THIS.this_lEmLookupEmps = .T.

        TRY
            loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdEmp", "cursor_4c_BuscaEmps", "Cemps", ;
                ALLTRIM(THIS.txt_4c_Emps.Value), ;
                "Empresas", .F., .T., loc_cFiltro)

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Razas", "", "Nome")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmps")
                    SELECT cursor_4c_BuscaEmps
                    THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_BuscaEmps.Cemps)
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaEmps")
                USE IN cursor_4c_BuscaEmps
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro na busca de Empresa")
        ENDTRY

        THIS.this_lEmLookupEmps = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarEmpNewLostFocus - SIGMDEMP.getEmpNew.Valid:
    *     =fAcessoEmpresa(Usuar, 'C', This.Value, This)
    * Mesma substituicao de ValidarEmpsLostFocus, sobre o campo da Empresa de
    * Destino NOVA. O legado passa so o objeto do CODIGO (pObD ausente), ou
    * seja nao existe campo de descricao a preencher - a Razao Social aparece
    * apenas como coluna do picker.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarEmpNewLostFocus()
        LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado

        IF THIS.this_lEmLookupEmpNew
            RETURN
        ENDIF

        loc_cCodigo = ALLTRIM(THIS.txt_4c_EmpNew.Value)

        IF loc_cCodigo == THIS.this_cUltimoEmpNewValidado
            RETURN
        ENDIF

        IF EMPTY(loc_cCodigo)
            THIS.this_cUltimoEmpNewValidado = ""
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        IF USED("cursor_4c_EmpNewVal")
            USE IN cursor_4c_EmpNewVal
        ENDIF

        loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
        loc_cSQL    = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
                      EscaparSQL(loc_cCodigo) + ;
                      IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpNewVal")

        IF loc_nResultado > 0 AND USED("cursor_4c_EmpNewVal") AND RECCOUNT("cursor_4c_EmpNewVal") > 0
            SELECT cursor_4c_EmpNewVal
            GO TOP
            THIS.txt_4c_EmpNew.Value = ALLTRIM(cursor_4c_EmpNewVal.cemps)
        ELSE
            THIS.AbrirLookupEmpNew()
        ENDIF

        IF USED("cursor_4c_EmpNewVal")
            USE IN cursor_4c_EmpNewVal
        ENDIF

        THIS.this_cUltimoEmpNewValidado = ALLTRIM(THIS.txt_4c_EmpNew.Value)
    ENDPROC

    *--------------------------------------------------------------------------
    * EmpNewKeyPress - F4 (= -3, medido) abre o picker de Empresa de Destino.
    *--------------------------------------------------------------------------
    PROCEDURE EmpNewKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.AbrirLookupEmpNew()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirLookupEmpNew - picker de Empresa (SigCdEmp) para txt_4c_EmpNew.
    * Cursor de busca PROPRIO (cursor_4c_BuscaEmpNew): reusar o mesmo alias do
    * lookup de txt_4c_Emps faria um picker fechar o cursor que o outro ainda
    * esta lendo.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirLookupEmpNew()
        LOCAL loc_oBusca, loc_cFiltro, loc_oErro

        IF THIS.this_lEmLookupEmpNew
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        THIS.this_lEmLookupEmpNew = .T.

        TRY
            loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdEmp", "cursor_4c_BuscaEmpNew", "Cemps", ;
                ALLTRIM(THIS.txt_4c_EmpNew.Value), ;
                "Empresas", .F., .T., loc_cFiltro)

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Razas", "", "Nome")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpNew")
                    SELECT cursor_4c_BuscaEmpNew
                    THIS.txt_4c_EmpNew.Value = ALLTRIM(cursor_4c_BuscaEmpNew.Cemps)
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaEmpNew")
                USE IN cursor_4c_BuscaEmpNew
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro na busca de Empresa de Destino")
        ENDTRY

        THIS.this_lEmLookupEmpNew = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDopesLostFocus - SIGMDEMP.getDopes.Valid:
    *     =fAcessoMovmto(Usuar, This.Value, This)
    * fAcessoMovmto NAO foi portada: a substituicao canonica do projeto eh
    * consulta exata em SigCdOpe + FormBuscaAuxiliar.
    *
    * SigCdOpe eh SINGLE-COLUMN (memoria sigcdope_single_column): Dopes eh a
    * chave E a descricao ao mesmo tempo - NAO existe coluna descs/descrs
    * nessa tabela, e acrescentar uma segunda mAddColuna estouraria
    * "Variable 'DESCRS' is not found" no ConfigurarGrid do picker.
    *
    * No SCX legado getDopes nasce Enabled = .F. (o Init preenche com o
    * default de SigCdPam.opConsLJs) - este Valid, como no legado, so se torna
    * alcancavel se o campo for habilitado. Reproduzi-lo mantem a paridade sem
    * mudar comportamento: o campo segue desabilitado, igual ao original.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDopesLostFocus()
        LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado

        IF THIS.this_lEmLookupDopes
            RETURN
        ENDIF

        loc_cCodigo = ALLTRIM(THIS.txt_4c_Dopes.Value)

        IF loc_cCodigo == THIS.this_cUltimoDopesValidado
            RETURN
        ENDIF

        *-- legado: llRet = (Empty(pUsu) Or Empty(pOpe)) -> nao procura nada
        IF EMPTY(loc_cCodigo) OR EMPTY(ALLTRIM(THIS.ObterUsuarioLogado()))
            THIS.this_cUltimoDopesValidado = loc_cCodigo
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        IF USED("cursor_4c_DopesVal")
            USE IN cursor_4c_DopesVal
        ENDIF

        loc_cFiltro = THIS.ObterFiltroAcessoMovimento()
        loc_cSQL    = "SELECT dopes FROM SigCdOpe WHERE dopes = " + ;
                      EscaparSQL(loc_cCodigo) + ;
                      IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DopesVal")

        IF loc_nResultado > 0 AND USED("cursor_4c_DopesVal") AND RECCOUNT("cursor_4c_DopesVal") > 0
            SELECT cursor_4c_DopesVal
            GO TOP
            THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_DopesVal.dopes)
        ELSE
            THIS.AbrirLookupDopes()
        ENDIF

        IF USED("cursor_4c_DopesVal")
            USE IN cursor_4c_DopesVal
        ENDIF

        THIS.this_cUltimoDopesValidado = ALLTRIM(THIS.txt_4c_Dopes.Value)
    ENDPROC

    *--------------------------------------------------------------------------
    * DopesKeyPress - F4 (= -3, medido) abre o picker de Movimentacao.
    *--------------------------------------------------------------------------
    PROCEDURE DopesKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.AbrirLookupDopes()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirLookupDopes - picker de Movimentacao (SigCdOpe.Dopes), equivalente
    * ao fwBuscaSel que o fAcessoMovmto abre sobre o universo de operacoes
    * liberadas para o usuario. Titulo e coluna como no legado
    * (AddColuna 'Dopes' "Movimentacao"); a coluna Ordes do legado eh so
    * ordenacao interna (AddColuna com titulo VAZIO) e nao entra.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirLookupDopes()
        LOCAL loc_oBusca, loc_cFiltro, loc_oErro

        IF THIS.this_lEmLookupDopes
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        THIS.this_lEmLookupDopes = .T.

        TRY
            loc_cFiltro = THIS.ObterFiltroAcessoMovimento()

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdOpe", "cursor_4c_BuscaDopes", "Dopes", ;
                ALLTRIM(THIS.txt_4c_Dopes.Value), ;
                "Movimenta" + CHR(231) + CHR(245) + "es", .F., .T., loc_cFiltro)

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Dopes", "", "Movimenta" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDopes")
                    SELECT cursor_4c_BuscaDopes
                    THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaDopes.Dopes)
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaDopes")
                USE IN cursor_4c_BuscaDopes
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro na busca de Movimenta" + CHR(231) + CHR(227) + "o")
        ENDTRY

        THIS.this_lEmLookupDopes = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * EmpsInteractiveChange - SIGMDEMP.getEmps.InteractiveChange, transcrito:
    *     ThisForm.getNumes.Value = 0
    *     ThisForm.getEmpAnt.Value = []
    *     ThisForm.getEmpNew.Value = []
    * Trocar a Empresa muda a chave posicional EmpDopNums do movimento, logo o
    * Numero e as duas Empresas de Destino que estavam na tela deixam de valer.
    * O "ultimo validado" de EmpNew tambem eh zerado: sem isso a guarda de
    * valor-nao-mudou acharia que o campo recem-limpo ja foi conferido.
    *--------------------------------------------------------------------------
    PROCEDURE EmpsInteractiveChange()
        THIS.txt_4c_Numes.Value  = 0
        THIS.txt_4c_EmpAnt.Value = ""
        THIS.txt_4c_EmpNew.Value = ""
        THIS.this_cUltimoEmpNewValidado = ""
    ENDPROC

    *--------------------------------------------------------------------------
    * NumesInteractiveChange - SIGMDEMP.getNumes.InteractiveChange, transcrito:
    *     ThisForm.getEmpAnt.Value = []
    *     ThisForm.getEmpNew.Value = []
    * (o legado NAO mexe na Empresa nem na Operacao aqui - so nos dois campos
    * de destino, que dependem do movimento localizado)
    *--------------------------------------------------------------------------
    PROCEDURE NumesInteractiveChange()
        THIS.txt_4c_EmpAnt.Value = ""
        THIS.txt_4c_EmpNew.Value = ""
        THIS.this_cUltimoEmpNewValidado = ""
    ENDPROC

    *--------------------------------------------------------------------------
    * FASE 7/8 - EVENTOS PRINCIPAIS DOS BOTOES
    *
    * Este legado NAO tem CRUD algum: SIGMDEMP herda de "form" PURO (nao de
    * frmcadastro), nao tem Grupo_Op nem Pagina.Lista/Dados, e os UNICOS
    * botoes do dump sao
    *   SIGMDEMP.cntBotoes.btnConfirmar.Click -> BtnProcessarClick
    *   SIGMDEMP.cntBotoes.btnSair.Click      -> BtnCancelarClick
    *   SIGMDEMP.btnCarregar.Click            -> BtnCarregarClick
    * Os quatro nomes BtnIncluirClick/BtnAlterarClick/BtnVisualizarClick/
    * BtnExcluirClick sao convencao de form CRUD: criar os quatro aqui
    * obrigaria a INVENTAR botoes que o legado nao tem (viola o PILAR 1 e a
    * regra "NUNCA inventar") ou a deixar metodos vazios (proibido pela regra
    * de completude). O que esta fase entrega sao os eventos dos tres botoes
    * que o legado REALMENTE tem, transcritos da SECAO 3 do dump.
    *
    * Entra aqui tambem a ultima pendencia do Init legado (o default da
    * Operacao, CarregarDefaultOperacao): sem ele txt_4c_Dopes nasce VAZIO,
    * a validacao "A Operacao Nao Foi Informada!!!" barraria TODA acao e os
    * dois botoes de acao seriam inalcancaveis.
    *--------------------------------------------------------------------------

    *--------------------------------------------------------------------------
    * CarregarDefaultOperacao - ultima parte do PROCEDURE Init legado:
    *     .poDataMgr.CursorQuery([SigCdPam],[crSigCdPam])
    *     .getDopes.Value = crSigCdPam.opConsLJs
    *     .getDopes.Refresh
    * SigCdPam eh a tabela de parametros de UMA LINHA so - SELECT sem WHERE,
    * NUNCA "WHERE Emps = ..." (ela nao tem essa coluna; memoria
    * sigcdpam_where_emps_invalido). Coluna conferida no schema canonico
    * (docs/schema.sql, UTF-16, lido com Get-Content -Raw - regra #14):
    * SigCdPam.opconsljs char(20) NOT NULL.
    *
    * getDopes eh Enabled = .F. no SCX (transcrito em
    * ConfigurarCamposMovimento), ou seja o usuario NUNCA digita a Operacao:
    * ela vem exclusivamente deste default. Por isso a falha aqui nao pode
    * ser muda - sem valor, os dois botoes de acao ficam travados na
    * validacao e o usuario nao tem como descobrir por que.
    *
    * TRY proprio para que uma falha de parametro NAO derrube o Init inteiro
    * (o TRY de InicializarForm devolveria .F. e o form nao abriria); CATCH
    * nunca silencioso (regra #9) e nenhum RETURN dentro do TRY (regra #1).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarDefaultOperacao()
        LOCAL loc_nResultado, loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        THIS.txt_4c_Dopes.Value = ""

        IF THIS.ConexaoAtiva()
            TRY
                IF USED("cursor_4c_PamOpe")
                    USE IN cursor_4c_PamOpe
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, ;
                    "SELECT opconsljs FROM SigCdPam", "cursor_4c_PamOpe")

                IF loc_nResultado > 0 AND USED("cursor_4c_PamOpe") ;
                        AND RECCOUNT("cursor_4c_PamOpe") > 0
                    SELECT cursor_4c_PamOpe
                    GO TOP
                    THIS.txt_4c_Dopes.Value = ALLTRIM(TratarNulo(cursor_4c_PamOpe.opconsljs, ""))
                    THIS.txt_4c_Dopes.Refresh()
                    loc_lSucesso = !EMPTY(THIS.txt_4c_Dopes.Value)
                ENDIF

                IF USED("cursor_4c_PamOpe")
                    USE IN cursor_4c_PamOpe
                ENDIF
            CATCH TO loc_oErro
                MsgErro("Erro ao ler o par" + CHR(226) + "metro da Opera" + CHR(231) + ;
                    CHR(227) + "o (SigCdPam.opconsljs):" + CHR(13) + loc_oErro.Message, ;
                    "Erro")
                IF USED("cursor_4c_PamOpe")
                    USE IN cursor_4c_PamOpe
                ENDIF
            ENDTRY

            IF !loc_lSucesso
                MsgAviso("Configura" + CHR(231) + CHR(227) + "o de Par" + CHR(226) + ;
                    "metros do Sistema N" + CHR(227) + "o Encontrada: a Opera" + ;
                    CHR(231) + CHR(227) + "o de Consulta (SigCdPam) est" + CHR(225) + ;
                    " em branco.", "Aten" + CHR(231) + CHR(227) + "o")
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Activate - o Init legado termina com ".getEmps.SetFocus". SetFocus NAO
    * pode ir no InicializarForm: ali o form ainda nao esta visivel e a
    * chamada estoura (e o erro cairia no TRY do Init, impedindo a tela de
    * abrir). Activate eh o primeiro evento em que o form JA esta visivel.
    *
    * this_lFocoInicial trava de UMA VEZ: Activate dispara toda vez que a
    * tela volta a ser a ativa (inclusive ao fechar o picker de lookup), e
    * reposicionar o foco ali roubaria o cursor do campo em que o usuario
    * esta.
    *--------------------------------------------------------------------------
    PROCEDURE Activate()
        IF !THIS.this_lFocoInicial
            THIS.this_lFocoInicial = .T.
            THIS.FocarCampo(THIS.txt_4c_Emps)
        ENDIF

        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * FocarCampo - SetFocus GUARDADO, usado por toda a validacao dos botoes.
    * O legado faz "ThisForm.getEmps.SetFocus" cru, mas la todos os campos
    * estao habilitados; aqui txt_4c_Dopes eh Enabled = .F. e txt_4c_EmpAnt
    * eh ReadOnly + TabStop = .F. (transcricao do When = .F. legado), e
    * SetFocus em controle desabilitado/sem foco - ou em form que ainda nao
    * apareceu - dispara erro de runtime. O guard preserva a intencao (levar
    * o usuario ao campo do problema) sem derrubar a tela.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FocarCampo(par_oControle)
        IF VARTYPE(par_oControle) != "O"
            RETURN
        ENDIF

        IF !THIS.Visible
            RETURN
        ENDIF

        IF !par_oControle.Enabled OR !par_oControle.Visible
            RETURN
        ENDIF

        *-- IF aninhado, e nao "PEMSTATUS(...) AND par_oControle.ReadOnly":
        *-- medido no VFP9 (2026-12-09) que o AND do IF faz short-circuit e a
        *-- forma de uma linha NAO estoura com a propriedade ausente, mas o
        *-- aninhado nao depende dessa ordem de avaliacao em nenhum contexto.
        IF PEMSTATUS(par_oControle, "ReadOnly", 5)
            IF par_oControle.ReadOnly
                RETURN
            ENDIF
        ENDIF

        IF PEMSTATUS(par_oControle, "TabStop", 5)
            IF !par_oControle.TabStop
                RETURN
            ENDIF
        ENDIF

        par_oControle.SetFocus()
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarPreAcao - as TRES validacoes que o legado repete, com o MESMO
    * texto e o MESMO SetFocus, no topo de btnConfirmar.Click E de
    * btnCarregar.Click:
    *     If Empty(getEmps.Value)  -> "A Empresa Nao Foi Informada!!!"
    *     If Empty(getDopes.Value) -> "A Operacao Nao Foi Informada!!!"
    *     If Empty(getNumes.Value) -> "O Codigo Nao Foi Informado!!!"
    * Guard que o legado escreve no Click vale para TODAS as acoes do grupo:
    * vira UM metodo chamado por TODOS os handlers, nunca copia em cada um
    * (regra "guard do Click do CommandGroup vale para todas as opcoes").
    *
    * EMPTY() e nao ALLTRIM(): o legado usa Empty(), que serve tanto para o
    * char com espacos (Emps/Dopes) quanto para o numerico zero (Numes) -
    * ALLTRIM sobre txt_4c_Numes.Value, que eh NUMERICO, dispararia erro 11.
    *
    * MsgAviso e nao MsgErro: eh validacao de UI (campo obrigatorio), nao
    * erro tecnico - MsgErro traz o dialogo vermelho com "Fechar Aplicacao".
    * O titulo "Dados Incompletos" eh o do legado.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarPreAcao()
        LOCAL loc_lOk

        loc_lOk = .F.

        DO CASE
        CASE EMPTY(THIS.txt_4c_Emps.Value)
            MsgAviso("A Empresa N" + CHR(227) + "o Foi Informada!!!", "Dados Incompletos")
            THIS.FocarCampo(THIS.txt_4c_Emps)

        CASE EMPTY(THIS.txt_4c_Dopes.Value)
            MsgAviso("A Opera" + CHR(231) + CHR(227) + "o N" + CHR(227) + ;
                "o Foi Informada!!!", "Dados Incompletos")
            THIS.FocarCampo(THIS.txt_4c_Dopes)

        CASE EMPTY(THIS.txt_4c_Numes.Value)
            MsgAviso("O C" + CHR(243) + "digo N" + CHR(227) + "o Foi Informado!!!", ;
                "Dados Incompletos")
            THIS.FocarCampo(THIS.txt_4c_Numes)

        OTHERWISE
            loc_lOk = .T.
        ENDCASE

        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterNumeroMovimento - o Numero do movimento como NUMERICO, que eh o
    * que MontarChaveEmpDopNums espera (STR(Numes, 6) na chave posicional).
    * txt_4c_Numes nasce com .Value = 0 e InputMask "999999", logo eh sempre
    * numerico - mas o VFP deixa o tipo de .Value seguir o que lhe for
    * atribuido, e passar Caractere ao STR() do BO dispararia erro 11 em
    * runtime (mesma familia do "STR de coluna char").
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterNumeroMovimento()
        LOCAL loc_uValor

        loc_uValor = THIS.txt_4c_Numes.Value

        RETURN IIF(VARTYPE(loc_uValor) = "N", loc_uValor, ;
                   VAL(ALLTRIM(TRANSFORM(NVL(loc_uValor, 0)))))
    ENDFUNC

    *--------------------------------------------------------------------------
    * LocalizarMovimento - consulta SigMvCab pela chave posicional e devolve
    * .T. quando o movimento existe. Usado pelo botao "..." (que exibe a
    * Empresa de Destino atual) E pelo Processar, como guarda ANTES de
    * gravar.
    *
    * Por que o Processar tambem precisa disto: o legado detecta o movimento
    * inexistente pelo retorno do proprio UPDATE -
    *     If Thisform.poDataMgr.SqlExecute(lcUpdate) < 1
    *        Messagebox("Favor reinicializar o processo !!!", 16, ...)
    * ou seja, ZERO linha afetada eh FALHA para ele. SQLEXEC do VFP9 NAO
    * devolve a contagem de linhas de um UPDATE dentro de lote T-SQL: devolve
    * >= 0 por ter executado, e com isso um EmpDopNums inexistente passaria
    * calado, gravando uma linha de log em SigMdEmp para um movimento que
    * nao existe. A consulta previa reproduz a protecao do legado usando a
    * MESMA mensagem dele ("A Operacao Informada Nao foi localizada!!!",
    * vinda de SigmdempBO.CarregarMovimento) - nada inventado.
    *
    * Fica ANTES do dialogo de confirmacao de proposito: nenhuma gravacao
    * acontece em caminho nenhum, e nao faz sentido pedir confirmacao de uma
    * alteracao impossivel.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION LocalizarMovimento()
        LOCAL loc_oBO, loc_lAchou, loc_cMsg

        loc_lAchou = .F.
        loc_oBO    = THIS.this_oBusinessObject

        IF VARTYPE(loc_oBO) != "O"
            MsgErro("Business Object SigmdempBO n" + CHR(227) + "o dispon" + CHR(237) + ;
                "vel.", "Erro")
            RETURN .F.
        ENDIF

        IF !THIS.ConexaoAtiva()
            MsgAviso("Sem conex" + CHR(227) + "o com o banco de dados - n" + CHR(227) + ;
                "o foi poss" + CHR(237) + "vel localizar a movimenta" + CHR(231) + ;
                CHR(227) + "o.", "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        loc_lAchou = loc_oBO.CarregarMovimento(THIS.txt_4c_Emps.Value, ;
                                               THIS.txt_4c_Dopes.Value, ;
                                               THIS.ObterNumeroMovimento())

        IF !loc_lAchou
            loc_cMsg = ALLTRIM(NVL(loc_oBO.this_cMensagemErro, ""))
            IF EMPTY(loc_cMsg)
                loc_cMsg = "A Opera" + CHR(231) + CHR(227) + "o Informada N" + ;
                    CHR(227) + "o foi localizada!!!"
            ENDIF
            MsgAviso(loc_cMsg, "Dados Incorretos")
            THIS.FocarCampo(THIS.txt_4c_Emps)
        ENDIF

        RETURN loc_lAchou
    ENDFUNC

    *--------------------------------------------------------------------------
    * BtnCarregarClick - SIGMDEMP.btnCarregar.Click (o botao "..."), inteiro:
    *     [tres validacoes de campo vazio - ver ValidarPreAcao]
    *     lcEdn = Padr(getEmps,3) + Padr(getDopes,20) + Str(getNumes,6)
    *     poDataMgr.CursorQuery("SigMvCab","LocalMvCab","EmpDopNums",lcEdn,"EmpDs")
    *     If Not Used("LocalMvCab") Or Reccount("LocalMvCab") < 1
    *        "A Operacao Informada Nao foi localizada!!!" + getEmps.SetFocus
    *     getEmpAnt.Value = LocalMvCab.EmpDs
    *     getEmpAnt.Refresh
    *     getEmpNew.SetFocus()
    * A chave posicional eh montada pelo BO (MontarChaveEmpDopNums) com PADR
    * nas partes - ALLTRIM nelas devolveria ZERO linha em silencio (regra #42).
    *--------------------------------------------------------------------------
    PROCEDURE BtnCarregarClick()
        IF !THIS.ValidarPreAcao()
            RETURN
        ENDIF

        IF !THIS.LocalizarMovimento()
            RETURN
        ENDIF

        *-- "getEmpAnt.Value = LocalMvCab.EmpDs" + "getEmpAnt.Refresh" do
        *-- legado: o sentido BO -> tela mora em BOParaForm (fonte unica),
        *-- para o fallback de FormParaBO e este Click nao divergirem
        THIS.BOParaForm()

        THIS.FocarCampo(THIS.txt_4c_EmpNew)
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnProcessarClick - SIGMDEMP.cntBotoes.btnConfirmar.Click (Buttons(2),
    * Caption "\<Processar").
    *
    * Wrapper fino + <Nome>Exec: a guarda de reentrancia tem de ser imune aos
    * RETURN antecipados do corpo (validacao recusando, confirmacao negada).
    * Com set no topo / clear antes do ENDPROC, o primeiro RETURN deixaria a
    * flag presa em .T. e MATARIA o botao pelo resto da vida do form (mesmo
    * idioma da regra #47). A guarda importa aqui mais do que num lookup: o
    * dialogo de confirmacao eh MODAL, e sem ela um duplo-clique gravaria
    * DUAS vezes - dois UPDATE e duas linhas de log em SigMdEmp.
    *--------------------------------------------------------------------------
    PROCEDURE BtnProcessarClick()
        IF THIS.this_lProcessando
            RETURN
        ENDIF

        THIS.this_lProcessando = .T.
        THIS.ProcessarAlteracaoExec()
        THIS.this_lProcessando = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * ProcessarAlteracaoExec - corpo de btnConfirmar.Click, transcrito:
    *     [tres validacoes de campo vazio - ValidarPreAcao]
    *     lcEdn = Padr(Emps,3)+Padr(Dopes,20)+Str(Numes,6)
    *     If Messagebox([Confirma a alteracao da Empresa de Destino?],4+32,
    *                   [Atencao]) <> 6 -> Return .F.
    *     =fGravarLog("T", [SIGMDEMP], [ALTERAR], lcMsg, Usuar)
    *     Update SigMvCab Set Empds = lcEmpNew Where EmpDopNums = lcEdn
    *     Select crSigMdEmp / Append Blank / Replace EmpDopNums, EmpDsAnt,
    *            EmpDsAtu, Data, Usuars, pkchave With fUniqueIds()
    *     poDataMgr.Update("crSigMdEmp") + Commit / Rollback
    *     "Gravacao Realizada." | "Favor reinicializar o processo."
    *     limpa Emps/Numes/EmpAnt/EmpNew + getEmps.SetFocus
    *
    * O UPDATE de SigMvCab e o INSERT de log em SigMdEmp sao UMA operacao
    * atomica - as duas vao no lote T-SQL unico de SigmdempBO.Inserir, que
    * reproduz o Commit/Rollback do legado (BEGIN/COMMIT por SQLEXEC
    * separados nao protegeria: a conexao pode nascer com @@TRANCOUNT ja em
    * 1 - memoria begin_commit_via_sqlexec_nao_protege).
    *
    * SigMdEmp eh tabela SOMENTE-INSERCAO (uma linha nova por confirmacao),
    * por isso NovoRegistro() antes do FormParaBO: eh ele que liga
    * this_lNovoRegistro, que faz BusinessBase.Salvar() rotear para
    * Inserir(). NovoRegistro() chama LimparDados() - logo vem ANTES do
    * FormParaBO, nunca depois, senao apagaria o que o form acabou de passar.
    *
    * Duas linhas do legado NAO sao transcritas, de proposito:
    *   - "Set Step On" eh sobra de depuracao: abriria o DEPURADOR do VFP na
    *     cara do usuario a cada confirmacao.
    *   - "=fGravarLog(...)" eh o log textual livre do Fortyus, cujo
    *     equivalente no sistema novo eh o RegistrarAuditoria que o
    *     BusinessBase ja executa DENTRO de SigmdempBO.Inserir (mesmo
    *     tratamento de FormSigOpBlo). O conteudo da mensagem do legado -
    *     chave do movimento, destino anterior e novo - nao se perde: eh
    *     exatamente o que a linha de SigMdEmp grava em EmpDopNums /
    *     EmpDsAnt / EmpDsAtu.
    *
    * Falha de gravacao NUNCA eh muda, e tambem nao pode sair DUAS vezes: o
    * BusinessBase.Salvar() ja exibe a propria falha e marca
    * this_lErroExibido (regra #20), entao o ELSE so fala quando ninguem
    * falou - e ai com a mensagem do legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ProcessarAlteracaoExec()
        LOCAL loc_oBO

        IF !THIS.ValidarPreAcao()
            RETURN
        ENDIF

        *-- existencia do movimento: substitui o "SqlExecute(lcUpdate) < 1"
        *-- do legado, que SQLEXEC nao reproduz (ver LocalizarMovimento)
        IF !THIS.LocalizarMovimento()
            RETURN
        ENDIF

        *-- MsgConfirma devolve LOGICAL, nunca 6 (regra #7)
        IF !MsgConfirma("Confirma a altera" + CHR(231) + CHR(227) + "o da Empresa de " + ;
                "Destino?", "Aten" + CHR(231) + CHR(227) + "o")
            RETURN
        ENDIF

        loc_oBO = THIS.this_oBusinessObject

        loc_oBO.NovoRegistro()

        *-- o retorno de FormParaBO NAO pode ser descartado: FormParaBO que
        *-- falha e deixa o fluxo seguir manda Salvar() gravar o BO pela
        *-- metade - registro PARCIAL, sem erro na tela (regra do Erro147 /
        *-- CorretorAutomatico #187)
        IF !THIS.FormParaBO()
            MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel preparar os dados " + ;
                "para grava" + CHR(231) + CHR(227) + "o.", "Erro")
            RETURN
        ENDIF

        IF loc_oBO.Salvar()
            MsgInfo("Grava" + CHR(231) + CHR(227) + "o Realizada.", "Aviso")
            THIS.LimparCamposAcao()
            THIS.FocarCampo(THIS.txt_4c_Emps)
        ELSE
            IF !loc_oBO.this_lErroExibido
                MsgErro("Favor reinicializar o processo.", ;
                    "Falha na Conex" + CHR(227) + "o (Update)")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - SIGMDEMP.cntBotoes.btnSair.Click, inteiro:
    *     ThisForm.Release
    * Buttons(1) eh .Cancel = .T. (transcrito do dump), entao ESC chega aqui
    * pelo mesmo caminho. Quem libera o Business Object eh o Destroy.
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - leva a tela para as propriedades do Business Object. Todas
    * as colunas de SigMdEmp sao NOT NULL (pkchave, empdopnums, usuars,
    * empdsant, empdsatu; so "data" eh NULL) e o INSERT do BO cobre as SEIS
    * (regra #22) - aqui o que importa eh nenhuma delas chegar com sobra do
    * registro anterior.
    *
    * this_cPkChave = "" EXPLICITO: SigmdempBO.Inserir so gera fUniqueIds()
    * quando a property esta VAZIA, e SigmdempBO nao sobrescreve LimparDados,
    * logo NovoRegistro() nao a limpa. Sem este reset, a SEGUNDA confirmacao
    * na mesma tela reusaria a PK da primeira e o SQL Server recusaria o
    * INSERT por violacao de PRIMARY KEY (sigmdemp_pkchave) - o legado nunca
    * sofre disso porque chama fUniqueIds() a cada Append Blank.
    * this_cEmpDopNums = "" pela mesma razao: assim o BO a recalcula das tres
    * partes atuais da tela, em vez de reaproveitar a do movimento anterior.
    *
    * LEFT() com a largura EXATA de cada coluna do schema (Emps char(3),
    * Dopes char(20), EmpDsAnt/EmpDsAtu char(3), Usuars char(10)) - o campo
    * da tela ja tem MaxLength, mas a property tambem alimenta o INSERT.
    *
    * Empresa de Destino ANTERIOR: vale o que esta na TELA (txt_4c_EmpAnt),
    * que eh o que o legado grava (lcEmpAnt = getEmpAnt.Value). Estando
    * vazia - o usuario pode confirmar sem ter clicado no "..." -, entra o
    * valor que LocalizarMovimento acabou de ler do banco, em vez de gravar
    * uma linha de auditoria com o destino anterior em branco. Os dois
    * valores sao o MESMO no fluxo normal (a tela foi preenchida por essa
    * mesma consulta), e trocar a Empresa ou o Numero limpa o campo
    * (InteractiveChange), entao a tela nunca fica com valor velho.
    *--------------------------------------------------------------------------
    FUNCTION FormParaBO()
        LOCAL loc_oBO, loc_cEmpAnt

        loc_oBO = THIS.this_oBusinessObject

        IF VARTYPE(loc_oBO) != "O"
            RETURN .F.
        ENDIF

        *-- PK e chave posicional SEMPRE recalculadas (ver nota acima)
        loc_oBO.this_cPkChave    = ""
        loc_oBO.this_cEmpDopNums = ""

        *-- partes da chave posicional de SigMvCab
        loc_oBO.this_cEmps  = LEFT(ALLTRIM(THIS.txt_4c_Emps.Value), 3)
        loc_oBO.this_cDopes = LEFT(ALLTRIM(THIS.txt_4c_Dopes.Value), 20)
        loc_oBO.this_nNumes = THIS.ObterNumeroMovimento()

        *-- destino anterior: a tela manda; vazia, o valor lido do banco
        loc_cEmpAnt = ALLTRIM(THIS.txt_4c_EmpAnt.Value)
        IF EMPTY(loc_cEmpAnt)
            loc_cEmpAnt = ALLTRIM(NVL(loc_oBO.this_cEmpDsAnt, ""))
        ENDIF
        loc_oBO.this_cEmpDsAnt = LEFT(loc_cEmpAnt, 3)

        *-- destino novo, digitado pelo usuario
        loc_oBO.this_cEmpDsAtu = LEFT(ALLTRIM(THIS.txt_4c_EmpNew.Value), 3)

        *-- Usuars char(10): o "Usuar" do legado (gc_4c_UsuarioLogado aqui)
        loc_oBO.this_cUsuars = THIS.ObterUsuarioLogado()

        *-- Data: o legado usa _pData = Datetime(); no INSERT do BO a coluna
        *-- recebe GETDATE() (hora do SERVIDOR, regra do RegistrarAuditoria) -
        *-- a property fica em sincronia para quem a leia depois
        loc_oBO.this_dData = DATETIME()

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * BOParaForm - o sentido inverso de FormParaBO: leva o Business Object para
    * a tela. No legado isso eh o final de btnCarregar.Click:
    *     ThisForm.getEmpAnt.Value = LocalMvCab.EmpDs
    *     ThisForm.getEmpAnt.Refresh
    * ou seja, o UNICO campo que o legado escreve a partir do banco eh a
    * Empresa de Destino ANTERIOR - os outros quatro (Empresa / Operacao /
    * Numero / Destino Novo) sao ENTRADA do usuario, e sobrescreve-los aqui
    * apagaria o que ele acabou de digitar. txt_4c_Dopes tem fonte propria
    * (CarregarDefaultOperacao, do Init legado) e nao entra.
    *
    * Fonte UNICA do sentido BO -> tela: BtnCarregarClick chama este metodo em
    * vez de atribuir o campo inline, e o fallback de FormParaBO le o MESMO
    * valor - sem isso as duas copias divergem em silencio no primeiro ajuste
    * (CLAUDE.md #44, item 6).
    *
    * Atribui SEM condicionar a valor nao-vazio, igual ao legado: SigMvCab.EmpDs
    * eh char(3) NOT NULL e pode estar em BRANCO, e nesse caso o campo da tela
    * tem de ficar branco tambem. Guardar a atribuicao com "IF !EMPTY" nao
    * protegeria nada (trocar Empresa ou Numero ja limpa o campo pelos
    * InteractiveChange transcritos do legado) e ainda deixaria a tela mostrando
    * o destino do movimento ANTERIOR.
    *--------------------------------------------------------------------------
    FUNCTION BOParaForm()
        LOCAL loc_oBO

        loc_oBO = THIS.this_oBusinessObject

        IF VARTYPE(loc_oBO) != "O"
            RETURN .F.
        ENDIF

        THIS.txt_4c_EmpAnt.Value = ALLTRIM(NVL(loc_oBO.this_cEmpDsAnt, ""))
        THIS.txt_4c_EmpAnt.Refresh()

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * LimparCamposAcao - as quatro ultimas linhas de btnConfirmar.Click,
    * transcritas:
    *     Thisform.getEmps.Value   = []
    *     Thisform.getNumes.Value  = 0
    *     Thisform.getEmpAnt.Value = []
    *     Thisform.getEmpNew.Value = []
    * txt_4c_Dopes NAO entra: o legado nao a limpa, porque ela guarda o
    * default de SigCdPam.opConsLJs carregado no Init e eh Enabled = .F. -
    * limpa-la travaria a validacao de toda acao seguinte.
    *
    * Os tres "ultimo validado" sao zerados junto: sem isso a guarda de
    * valor-nao-mudou dos lookups acharia que o campo recem-limpo ja foi
    * conferido e o lookup nao rodaria no registro seguinte.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCamposAcao()
        THIS.txt_4c_Emps.Value   = ""
        THIS.txt_4c_Numes.Value  = 0
        THIS.txt_4c_EmpAnt.Value = ""
        THIS.txt_4c_EmpNew.Value = ""

        THIS.this_cUltimoEmpsValidado   = ""
        THIS.this_cUltimoDopesValidado  = ""
        THIS.this_cUltimoEmpNewValidado = ""

        THIS.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * TornarControlesVisiveis - torna cada controle visivel recursivamente
    * FILTRO: nenhum container flutuante neste form (layout flat, sem abas
    * ocultas nem paineis alternados por botao)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oControl

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oControl = par_oContainer.Controls(loc_nI)
            IF VARTYPE(loc_oControl) = "O"
                IF PEMSTATUS(loc_oControl, "Visible", 5)
                    loc_oControl.Visible = .T.
                ENDIF
                IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND loc_oControl.ControlCount > 0
                    THIS.TornarControlesVisiveis(loc_oControl)
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - libera o Business Object ao fechar o form
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigmdempBO.prg):
*============================================================================
* SigmdempBO.prg - Business Object para Muda Empresa de Destino
*
* Tabela principal : SigMdEmp  (PK: pkchave char(20) - gerada via fUniqueIds())
* Tabela movimento  : SigMvCab (EmpDopNums = chave posicional Emps+Dopes+Numes)
* Tabela parametros : SigCdPam (default de Dopes = opConsLJs)
*
* Form OPERACIONAL (sem grid/lista): altera a Empresa de Destino (EmpDs) de
* um registro de SigMvCab identificado pela chave posicional EmpDopNums, e
* grava um registro de log em SigMdEmp com o valor anterior e o novo valor.
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*============================================================================

DEFINE CLASS SigmdempBO AS BusinessBase

    *==========================================================================
    * Propriedades da entidade SigMdEmp (campos do banco - registro de log)
    *==========================================================================
    this_cPkChave    = ""    && char(20) NOT NULL - Chave primaria (fUniqueIds())
    this_dData       = {}    && datetime NULL     - Data/hora da alteracao
    this_cEmpDopNums = ""    && char(29) NOT NULL - Chave posicional Emps(3)+Dopes(20)+Str(Numes,6)
    this_cUsuars     = ""    && char(10) NOT NULL - Usuario que executou a alteracao
    this_cEmpDsAnt   = ""    && char(3)  NOT NULL - Empresa de Destino ANTERIOR
    this_cEmpDsAtu   = ""    && char(3)  NOT NULL - Empresa de Destino NOVA (atual)

    *==========================================================================
    * Propriedades de trabalho - identificam o movimento em SigMvCab
    * (nao sao persistidas em SigMdEmp; compoem a chave posicional EmpDopNums)
    *==========================================================================
    this_cEmps  = ""    && char(3)  - Empresa do movimento (SigMvCab.Emps)
    this_cDopes = ""    && char(20) - Operacao do movimento (SigMvCab.Dopes) - default de SigCdPam.opConsLJs
    this_nNumes = 0     && numeric(6,0) - Numero do movimento (SigMvCab.Numes)

    *==========================================================================
    * Init - Inicializa o Business Object configurando tabela e chave primaria
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMdEmp"
            THIS.this_cCampoChave = "pkchave"
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria - Chave primaria para RegistrarAuditoria (regra do
    * CLAUDE.md "Audit System": cada BO sobrescreve com a propria PK)
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(NVL(THIS.this_cPkChave, ""))
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Mapeia TODAS as colunas de SigMdEmp (cursor de log)
    * para as propriedades do BO.
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cPkChave    = TratarNulo(pkchave, "")
            THIS.this_dData       = TratarNulo(data, {})
            THIS.this_cEmpDopNums = TratarNulo(empdopnums, "")
            THIS.this_cUsuars     = TratarNulo(usuars, "")
            THIS.this_cEmpDsAnt   = TratarNulo(empdsant, "")
            THIS.this_cEmpDsAtu   = TratarNulo(empdsatu, "")
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * MontarChaveEmpDopNums - Chave POSICIONAL de SigMvCab.EmpDopNums
    * char(29): Emps char(3) + Dopes char(20) + Str(Numes,6). O padding FAZ
    * PARTE da chave - PADR() nas partes, NUNCA ALLTRIM (regra CLAUDE.md #42:
    * ALLTRIM nas partes internas quebra a busca em silencio - zero linhas,
    * sem erro). Transcrito de SIGMDEMP.btnConfirmar.Click / btnCarregar.Click:
    *   lcEdn = Padr(Emps,3) + Padr(Dopes,20) + Str(Numes,6)
    *==========================================================================
    PROTECTED FUNCTION MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        RETURN PADR(ALLTRIM(NVL(par_cEmps, "")), 3) + ;
               PADR(ALLTRIM(NVL(par_cDopes, "")), 20) + ;
               STR(NVL(par_nNumes, 0), 6)
    ENDFUNC

    *==========================================================================
    * CarregarMovimento - Localiza o movimento (SigMvCab) pela chave
    * posicional Emps+Dopes+Numes e devolve a Empresa de Destino ATUAL
    * (EmpDs), para o Form exibir em getEmpAnt. Transcrito de
    * SIGMDEMP.btnCarregar.Click:
    *   lcEdn = Padr(Emps,3)+Padr(Dopes,20)+Str(Numes,6)
    *   CursorQuery('SigMvCab','LocalMvCab','EmpDopNums',lcEdn,'EmpDs')
    *   If Not Used(LocalMvCab) Or Reccount(LocalMvCab) < 1 -> nao localizado
    * As validacoes de campo vazio e o SetFocus do legado continuam no Form
    * (UI) - aqui so a consulta e a chave calculada.
    *==========================================================================
    PROCEDURE CarregarMovimento(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        TRY
            THIS.this_cEmps       = LEFT(ALLTRIM(NVL(par_cEmps, "")), 3)
            THIS.this_cDopes      = LEFT(ALLTRIM(NVL(par_cDopes, "")), 20)
            THIS.this_nNumes      = NVL(par_nNumes, 0)
            THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums(THIS.this_cEmps, THIS.this_cDopes, THIS.this_nNumes)

            loc_cSQL = "SELECT empds FROM SigMvCab WHERE empdopnums = " + ;
                       EscaparSQL(THIS.this_cEmpDopNums)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Movimento")

            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Movimento") > 0
                THIS.this_cEmpDsAnt = TratarNulo(cursor_4c_Movimento.empds, "")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "A Opera" + CHR(231) + CHR(227) + "o Informada N" + ;
                    CHR(227) + "o foi localizada!!!"
            ENDIF

            IF USED("cursor_4c_Movimento")
                USE IN cursor_4c_Movimento
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            IF USED("cursor_4c_Movimento")
                USE IN cursor_4c_Movimento
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Inserir - Transcricao INTEGRAL de SIGMDEMP.btnConfirmar.Click: atualiza
    * a Empresa de Destino do movimento (SigMvCab.EmpDs) E grava a linha de
    * log (SigMdEmp), como UMA UNICA operacao atomica.
    *
    * As DUAS gravacoes vao num LOTE UNICO de T-SQL (SET NOCOUNT ON + TRY/
    * CATCH + THROW), em vez de BEGIN TRANSACTION/COMMIT por SQLEXEC
    * separados: a conexao pode nascer com Transactions manual e
    * @@TRANCOUNT ja em 1, e nesse caso um "BEGIN TRANSACTION" enviado por
    * SQLEXEC apenas ANINHA - o COMMIT correspondente devolveria ao nivel
    * anterior sem efetivar nada, e um ROLLBACK sem nome desfaria a
    * transacao do RESTO da aplicacao na mesma conexao (mesmo padrao de
    * SigIdVfnBO.GravarConferencia).
    *
    * SigMdEmp eh tabela de log SOMENTE-INSERCAO (cada confirmacao gera uma
    * linha NOVA, nunca edita uma existente) - por isso o Form sempre chama
    * NovoRegistro() antes de Salvar(), que roteia para Inserir()
    * (BusinessBase.Salvar() -> this_lNovoRegistro). Atualizar() NAO eh
    * sobrescrito: o comportamento padrao herdado de BusinessBase ja eh o
    * correto, porque esta tela nunca edita uma linha de SigMdEmp existente.
    *==========================================================================
    PROCEDURE Inserir()
        LOCAL loc_cBatch, loc_cEmpDsAtu, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNums, "")))
                THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums(THIS.this_cEmps, THIS.this_cDopes, THIS.this_nNumes)
            ENDIF

            IF EMPTY(ALLTRIM(NVL(THIS.this_cPkChave, "")))
                THIS.this_cPkChave = LEFT(fUniqueIds(), 20)
            ENDIF

            IF EMPTY(ALLTRIM(NVL(THIS.this_cUsuars, "")))
                THIS.this_cUsuars = LEFT(ALLTRIM(IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "SISTEMA")), 10)
            ENDIF

            loc_cEmpDsAtu = LEFT(ALLTRIM(NVL(THIS.this_cEmpDsAtu, "")), 3)

            TEXT TO loc_cBatch TEXTMERGE NOSHOW
SET NOCOUNT ON;
DECLARE @nivel4c int = @@TRANCOUNT;
IF @nivel4c = 0 BEGIN TRANSACTION
ELSE SAVE TRANSACTION Mdemp4c;
BEGIN TRY
    UPDATE SigMvCab SET empds = <<EscaparSQL(loc_cEmpDsAtu)>> WHERE empdopnums = <<EscaparSQL(THIS.this_cEmpDopNums)>>;
    INSERT INTO SigMdEmp (pkchave, data, empdopnums, usuars, empdsant, empdsatu)
        VALUES (<<EscaparSQL(THIS.this_cPkChave)>>, GETDATE(), <<EscaparSQL(THIS.this_cEmpDopNums)>>, <<EscaparSQL(THIS.this_cUsuars)>>, <<EscaparSQL(LEFT(ALLTRIM(NVL(THIS.this_cEmpDsAnt, "")), 3))>>, <<EscaparSQL(loc_cEmpDsAtu)>>);
    IF @nivel4c = 0 COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @nivel4c = 0
    BEGIN
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        IF XACT_STATE() = 1 ROLLBACK TRANSACTION Mdemp4c;
    END;
    THROW;
END CATCH
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cBatch)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao gravar a altera" + CHR(231) + CHR(227) + "o de empresa de destino:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao gravar a altera" + CHR(231) + CHR(227) + "o de empresa de destino:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

