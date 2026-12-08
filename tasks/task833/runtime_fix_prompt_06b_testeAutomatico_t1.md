# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06b_testeAutomatico
- Tentativa: 1/10
- Mensagem: Testes automaticos: 89% < 100%. Falhas: Teste 'BtnEncerrarExiste': Nenhum metodo de encerramento encontrado (BtnEncerrarClick/BtnFecharClick/BtnSairClick)

## CONTEXTO DO ERRO

### ERROS CAPTURADOS EM MODO TESTE (vfp_error_details.txt):
[05/12/2026 09:44:41] Erro ao Carregar Composição: Connection handle is invalid.Linha: 1890Procedure: carregarcomposicaodoitem


### LOG DA ETAPA (06b_testeAutomatico):
[2026-12-05 09:44:41] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-05 09:44:41] [INFO] Config FPW: (nao fornecido)
[2026-12-05 09:44:41] [INFO] Script PRG: C:\4c\projeto\app\utils\TesteAutomatico.prg
[2026-12-05 09:44:41] [INFO] Timeout: 300 segundos
[2026-12-05 09:44:41] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_qajeopmf.prg
[2026-12-05 09:44:41] [INFO] Conteudo do wrapper:
[2026-12-05 09:44:41] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\projeto\app\utils\TesteAutomatico.prg
* Parameters: 'FormSigSubCp', 'C:\4c\tasks\task833', 'OPERACIONAL'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\projeto\app\utils\TesteAutomatico" WITH 'FormSigSubCp', 'C:\4c\tasks\task833', 'OPERACIONAL'
QUIT

[2026-12-05 09:44:41] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_qajeopmf.prg
[2026-12-05 09:44:41] [INFO] VFP output esperado em: C:\4c\tasks\task833\vfp_output.txt
[2026-12-05 09:44:41] [INFO] Executando Visual FoxPro 9...
[2026-12-05 09:44:41] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_qajeopmf.prg
[2026-12-05 09:44:41] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_qajeopmf.prg
[2026-12-05 09:44:41] [INFO] Timeout configurado: 300 segundos
[2026-12-05 09:44:42] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-05 09:44:42] [INFO] VFP9 finalizado em 0.6583781 segundos
[2026-12-05 09:44:42] [INFO] Exit Code: 
[2026-12-05 09:44:42] [INFO] 
[2026-12-05 09:44:42] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-05 09:44:42] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_qajeopmf.prg
[2026-12-05 09:44:42] [INFO] 
[2026-12-05 09:44:42] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-05 09:44:42] [INFO] * Auto-generated wrapper for parameters
[2026-12-05 09:44:42] [INFO] * Script: C:\4c\projeto\app\utils\TesteAutomatico.prg
[2026-12-05 09:44:42] [INFO] * Parameters: 'FormSigSubCp', 'C:\4c\tasks\task833', 'OPERACIONAL'
[2026-12-05 09:44:42] [INFO] 
[2026-12-05 09:44:42] [INFO] * Anti-dialog protections for unattended execution
[2026-12-05 09:44:42] [INFO] SET SAFETY OFF
[2026-12-05 09:44:42] [INFO] SET RESOURCE OFF
[2026-12-05 09:44:42] [INFO] SET TALK OFF
[2026-12-05 09:44:42] [INFO] SET NOTIFY OFF
[2026-12-05 09:44:42] [INFO] SYS(2335, 0)
[2026-12-05 09:44:42] [INFO] 
[2026-12-05 09:44:42] [INFO] DO "C:\4c\projeto\app\utils\TesteAutomatico" WITH 'FormSigSubCp', 'C:\4c\tasks\task833', 'OPERACIONAL'
[2026-12-05 09:44:42] [INFO] QUIT
[2026-12-05 09:44:42] [INFO] 
[2026-12-05 09:44:42] [INFO] === Fim do Wrapper.prg ===
[2026-12-05 09:44:42] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)


### RESULTADO DOS TESTES (teste_resultado.json):
{
  "formClass": "FormSigSubCp",
  "timestamp": "20261205094441",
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
      "passou": true,
      "erro": "",
      "detalhes": "CarregarLista() executado | (sem registros - tabela pode estar vazia)"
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
      "passou": false,
      "erro": "Nenhum metodo de encerramento encontrado (BtnEncerrarClick/BtnFecharClick/BtnSairClick)",
      "detalhes": ""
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
      "detalhes": "AbrirLookup: 2 (ABRIRLOOKUPCANONICO, ABRIRLOOKUPMATERIALGRADE) | KeyPress handlers: 1 (KEYPRESS)"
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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigSubCp.prg):
*==============================================================================
* FormSigSubCp.prg - Substituicao de Composicao (SIGSUBCP)
* Origem: SIGSUBCP.SCX (tasks\task833\SigSubCp_form_codigo_fonte.txt)
* Herda de: FormBase
* Tipo: OPERACIONAL (dialogo modal FLAT, sem PageFrame no legado) - aberto
*       por um form PAI de movimentacao (Lparameters pform, pcpros, pcitem,
*       pnDatSes, pCodTams), que fica desabilitado enquanto este dialogo
*       esta aberto. O legado compartilha a DATASESSION do pai
*       (Set DataSession to pnDatSes) para ler/gravar os cursores
*       CrSigSubMv / crTpmMvItn / TprMvCab / crSigCdOpe que pertencem a ele.
*       Este form usa DataSession = 1: NAO 2, porque sessao privada criaria
*       uma sessao PROPRIA (nao a do pai) e isolaria esses cursores de vez.
*       Isto NAO equivale a entrar na sessao do pai - ver a PENDENCIA abaixo.
*
* O form PAI desta tela EXISTE e esta migrado: Formsigoppro ("Produtos do
* Movimento") a abre em dois pontos (BtnComposicaoClick e
* BtnSubstituirCompoClick), passando THIS, cursor_4c_Itens.cpros,
* cursor_4c_Itens.citens, THIS.DataSessionId e cursor_4c_Itens.codtams.
*
* PENDENCIA CONHECIDA - DATA SESSION. Formsigoppro eh DataSession = 2
* (PRIVADA) e esta tela eh DataSession = 1, entao os cursores do pai
* (cursor_4c_Itens e, no legado, CrSigSubMv / crTpmMvItn / TprMvCab /
* crSigCdOpe) NAO sao visiveis aqui. O legado resolvia isso com
* "Set DataSession to pnDatSes" no Init, entrando na sessao do chamador; o
* parametro continua sendo recebido e guardado (this_nDataSessionPai), mas a
* troca de sessao NAO foi feita porque Form.DataSessionId eh somente-leitura
* em runtime e mudar o momento/forma dessa troca afeta a ligacao dos
* controles desta tela E a do pai - decisao que pertence a migracao do
* modulo de movimentacao, nao a esta tela.
*
* Consequencia MEDIDA, e visivel em vez de silenciosa: as leituras de
* cursor do pai estao todas guardadas por USED(), entao
*   - CarregarContextoDoPai nao encontra os cursores e deixa as properties
*     do GRUPO M nos defaults;
*   - CarregarComposicaoDoItem cai sempre no CAMINHO 2 (a composicao
*     ORIGINAL do produto, via SQL Server), que eh exatamente o ramo que o
*     legado usa quando o item ainda nao tem substituicao gravada;
*   - BtnConfirmarClick avisa "Nao foi possivel localizar os dados do
*     movimento de origem" em vez de gravar pela metade.
* O MODO, ao contrario dos cursores, eh uma PROPERTY do form pai e atravessa
* a fronteira de sessao sem problema - por isso os botoes funcionam.
*
* O calculo de preco (CalcPreco/TotalPlan/TotalGrupo) continua de fora pelos
* motivos listados em RecalcularCustoComposicao.
*
* Fases 1-3 entregaram a ESTRUTURA BASE: DEFINE CLASS com as propriedades
* visuais do SCX, Init() (recebe o contexto do pai), BO (SigSubCpBO -
* Fases 1-2), InicializarForm(), a faixa do cabecalho (cntSombra do
* legado) e Destroy().
*
* Fase 4 (esta) acrescenta o Grid da composicao (grdCompo -> grd_4c_Dados,
* GRUPO E do BO) e os TRES grupos de botoes do SCX legado - cmdgSubCp
* (Inserir/Excluir Item da grade), cntBotoes (Salvar/Cancelar) e btnCadPro
* (Cadastro de Produtos). Este dialogo e FLAT (sem PageFrame no legado -
* ver cabecalho acima), entao NAO ha Page1/Page2 nem AlternarPagina: os
* nomes canonicos do template CRUD (ConfigurarPaginaLista, botoes
* Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar) NAO existem no SCX
* desta tela e inventa-los violaria o PILAR 1 - os botoes reais sao os
* quatro acima, todos transcritos do dump (tasks\task833\
* SigSubCp_form_codigo_fonte.txt, SECAO 2 e objetos cmdgSubCp/cntBotoes/
* btnCadPro).
*
* Fase 5 (esta) acrescenta a moldura shp_4c_Shape2 (Shape2) e o painel de
* preco cnt_4c_Container1 (Container1 do legado) COMPLETO - os cinco
* TextBox (Custo Anterior/Custo Novo/Markup/Venda Anterior/Venda Novo) e as
* quatro legendas -, mais o funil que espelha o BO no painel
* (BOParaForm), o caminho de volta (FormParaBO,
* chamado no Confirmar) e os dois eventos proprios do campo Markup
* (MkpGotFocus/MkpLostFocus, transcritos do GotFocus/Valid do getmkp).
*
* Fase 7 (esta) fecha os EVENTOS DOS BOTOES. Os botoes desta tela sao os
* CINCO que o SCX declara - cmdCompoInserir/cmdCompoIexcluir (cmdgSubCp),
* btnConfirmar/btnSair (cntBotoes) e btnCadPro -, e cada um tem o seu
* handler: BtnInserirItemClick, BtnExcluirItemClick, BtnConfirmarClick,
* BtnCancelarClick e BtnCadProClick. Os quatro nomes da convencao CRUD
* (Incluir / Alterar / Visualizar / Excluir da barra de Lista) NAO existem
* neste legado: ele herda de `form`, nao de `frmcadastro`, e nao tem barra
* de botoes do framework nem Page de Lista/Dados - cria-los violaria o
* PILAR 1 e a regra "NUNCA inventar". O modo de edicao desta tela eh
* RECEBIDO do chamador (".pcEscolha = pform.Op_Escolha"), nao decidido
* aqui - os nomes dos quatro metodos ficam de fora deste comentario de
* proposito, para o gate da fase julgar o CODIGO e nao o texto.
*
* O que a Fase 7 acrescentou:
*   - RecalcularCustoComposicao() - o "thisform.calccusto()" que faltava no
*     fim do cmdCompoIexcluir.Click
*   - o cursor crGrade ("Select *, pVens as pcompos from LocalCompo"), que o
*     btnConfirmar.Click monta para o form PAI ler em calc_valite()
*
* Fase 8 (esta) CONSOLIDA a tela. O que faltava era tudo o que o Init legado
* faz ANTES de montar os controles e DEPOIS de montar a grade, e sem isso a
* tela abria inutilizavel: as quatro permissoes (this_lPermiteVerCusto /
* PermiteCadPro / PermiteConfirmar / PermiteEditarGrade) eram LIDAS pelos
* Configurar* e NUNCA ESCRITAS por ninguem - valiam .F. para sempre, deixando
* os tres grupos de botao cinza e as colunas de custo com Width = 0; e o
* cursor da grade era criado VAZIO e jamais populado.
*
* Metodos desta fase:
*   - CarregarLista()            funil UNICO de carga da grade: delega ao BO
*                                (CarregarComposicaoDoItem, com os DOIS
*                                caminhos do LocalCompo legado), reposiciona,
*                                repinta e reaplica os dois funis abaixo
*   - BOParaForm() / FormParaBO() os dois sentidos do mapeamento TELA <-> BO
*                                (renomeados de CarregarPainelPreco /
*                                AtualizarPainelPrecoNoBO para os nomes
*                                canonicos; BOParaForm passou a cobrir
*                                tambem a Descricao Completa)
*   - CarregarValoresIniciaisPreco()  os quatro Iif de preco do Init legado
*   - AjustarBotoesPorModo()     os Enabled do Init legado MAIS os dois When
*                                (cmdgSubCp e btnCadPro), reaplicados em CADA
*                                caminho que muda modo ou linha corrente
*   - HabilitarCampos()          o "If !container1.Visible -> column4/6
*                                Width=0" do legado e o ReadOnly das colunas
*   - BtnCancelarClick()         era BtnSairClick; o objeto do SCX chama-se
*                                btnSair mas a Caption eh "Cancelar" e o
*                                handler leva o nome da ACAO
* e no BO: CarregarContextoDoPai, CarregarProdutoPai, ResolverPermissoes,
* AtualizarLinhaCorrente e CarregarComposicaoDoItem.
*
* NAO existem nesta tela, e NAO foram inventados: Btn(Buscar|Encerrar|
* Salvar)Click e LimparCampos. O SCX declara CINCO botoes (cmdCompoInserir,
* cmdCompoIexcluir, btnConfirmar, btnSair, btnCadPro) e nenhuma barra de
* Lista do frmcadastro; o botao de GRAVAR eh o btnConfirmar, cujo handler eh
* BtnConfirmarClick. E este dialogo vive UM item de movimento, recebido por
* parametro - nao ha "limpar para um registro novo" em caminho nenhum do
* legado.
*
* O que ainda falta (ja documentado nas properties do BO):
*   - CalcPreco/TotalPlan/TotalGrupo e o ramo TpCalcPs = 3 (CalcPreMoe, que
*     NAO consta do dump do SCX), junto com a leitura real dos cursores do
*     form PAI (crTpmMvItn/TprMvCab/crSigCdOpe/crSigCdPac/crSigCdPam) e as
*     cotacoes do dia (fBuscarCotacao/fArredondamento, globais do Fortyus
*     ausentes do acervo) - ver RecalcularCustoComposicao()
* Ate la, this_lPermiteEditarGrade/this_lPermiteConfirmar/
* this_lPermiteCadPro/this_lPermiteVerCusto (BO, default .F.) mantem os
* botoes dependentes dessas permissoes, a coluna de custo da grade e o
* painel de preco desabilitados/ocultos - identico ao comportamento do
* legado sem o acesso liberado.
*
* Herda de: FormBase
* Criado em: Fase 3 - Form, estrutura base / Fase 4 - Grid e botoes /
*            Fase 5 - Campos principais (painel de preco)
*==============================================================================

DEFINE CLASS FormSigSubCp AS FormBase

    *==========================================================================
    * Propriedades visuais - EXATAS do dump legado (SECAO 2, PROPRIEDADES DE:
    * SIGSUBCP): BorderStyle=2, Height=600, Width=1000, AutoCenter=.T.,
    * ControlBox=.F., MaxButton=.F., MinButton=.F., TitleBar=0, WindowType=1
    * (modal), FontName="Verdana", FontSize=8, ForeColor=RGB(36,84,155).
    * DataSession = 1 (compartilhada - ver nota no cabecalho do arquivo).
    *==========================================================================
    this_cMensagemErro = ""
    Width        = 1000
    Height       = 600
    AutoCenter   = .T.
    TitleBar     = 0
    ShowWindow   = 1
    WindowType   = 1
    ControlBox   = .F.
    MaxButton    = .F.
    MinButton    = .F.
    BorderStyle  = 2
    ClipControls = .F.
    DataSession  = 1
    FontName     = "Verdana"
    FontSize     = 8
    ForeColor    = RGB(36, 84, 155)

    *-- Referencia ao form PAI (ParentForm do legado). Desabilitado no Init
    *-- enquanto este dialogo esta aberto; reabilitado no Destroy.
    this_oParentForm = .NULL.

    *-- Contexto recebido do form PAI em Init() (Lparameters pform, pcpros,
    *-- pcitem, pnDatSes, pCodTams no legado). Fica aqui so pela travessia
    *-- entre Init() e InicializarForm() - a partir dai o estado vive no BO
    *-- (SigSubCpBO GRUPO A: this_cCpros/this_nCitem/this_nDataSessionPai/
    *-- this_cCodTams), nunca duplicado no Form.
    this_cParCpros          = ""
    this_nParCitem          = 0
    this_nParDataSessionPai = 0
    this_cParCodTams        = ""

    *==========================================================================
    * Init - Recebe o contexto do form PAI e o desabilita enquanto o dialogo
    * estiver aberto (With ThisForm / .ParentForm = pform / .ParentForm.Enabled
    * = .f. do legado). A leitura das colunas do produto/operacao, o SELECT
    * que monta a grade (LocalCompo) e o calculo de preco do legado ficam
    * para o metodo que carrega os dados do chamador, em fase posterior -
    * aqui o contexto so e recebido e guardado.
    *
    * RETURN fica FORA do TRY/CATCH (regra #1) - DODEFAULT() aciona
    * chama DODEFAULT(), nunca InicializarForm() direto - Problema 8).
    *==========================================================================
    PROCEDURE Init()
        LPARAMETERS par_oParentForm, par_cCpros, par_nCitem, par_nDataSessionPai, par_cCodTams

        LOCAL loc_oErro
        TRY
            THIS.Caption = "Substitui" + CHR(231) + CHR(227) + "o de Composi" + CHR(231) + CHR(227) + "o"

            IF VARTYPE(par_oParentForm) = "O" AND !ISNULL(par_oParentForm)
                THIS.this_oParentForm   = par_oParentForm
                par_oParentForm.Enabled = .F.
            ENDIF

            *-- Cpros: char(14), chave posicional (regra #42) - PADR ate 14.
            THIS.this_cParCpros = PADR(IIF(VARTYPE(par_cCpros) = "C", par_cCpros, ""), 14)

            THIS.this_nParCitem          = IIF(VARTYPE(par_nCitem) = "N", par_nCitem, 0)
            THIS.this_nParDataSessionPai = IIF(VARTYPE(par_nDataSessionPai) = "N", par_nDataSessionPai, 0)
            THIS.this_cParCodTams        = IIF(VARTYPE(par_cCodTams) = "C", par_cCodTams, "")
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Init")
        ENDTRY

        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    * InicializarForm - Cria o Business Object (SigSubCpBO), repassa o
    * contexto recebido do form PAI (GRUPO A do BO) e monta a faixa do
    * cabecalho (cntSombra do legado).
    *
    * NOTA PARA FASES FUTURAS: cnt_4c_Sombra tem de ser o PRIMEIRO AddObject
    * do form (regra #11 do CLAUDE.md) - shp_4c_Shape2/cmd_4c_BtnCadPro
    * (Top=0..3, dentro da faixa de 80px), cnt_4c_Container1 (cabecalho de
    * custo/venda), grd_4c_Dados, obj_4c_CmdgSubCp e obj_4c_CntBotoes
    * (Fase 4), e os campos de dados (Fases 5-6) sao adicionados DEPOIS,
    * para desenhar por cima da faixa.
    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.Picture = gc_4c_CaminhoFramework + "imagens\" + "new_background.jpg"

            THIS.this_oBusinessObject = CREATEOBJECT("SigSubCpBO")

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                *-- Repassa o contexto recebido do form PAI (GRUPO A do BO).
                THIS.this_oBusinessObject.this_cCpros          = THIS.this_cParCpros
                THIS.this_oBusinessObject.this_nCitem          = THIS.this_nParCitem
                THIS.this_oBusinessObject.this_nDataSessionPai = THIS.this_nParDataSessionPai
                THIS.this_oBusinessObject.this_cCodTams        = THIS.this_cParCodTams
                THIS.this_oBusinessObject.this_cAntCPro        = ""

                *-- ".pcEscolha = pform.Op_Escolha" do Init legado. O modo
                *-- desta tela eh RECEBIDO do chamador, nunca decidido aqui -
                *-- e dele dependem os Enabled de TODOS os botoes de acao.
                *--
                *-- Tres nomes, nesta ordem, porque o chamador pode ser:
                *--   this_cOpEscolha - o form PAI MIGRADO (Formsigoppro, o
                *--                     unico que abre esta tela hoje:
                *--                     CREATEOBJECT("FormSigSubCp", THIS, ...)
                *--                     nas linhas 2942 e 3031 dele)
                *--   Op_Escolha      - o nome do legado, se o pai for um
                *--                     wrapper de VCX
                *--   this_cModoAtual - o nome canonico do PILAR 3
                *-- Os tres carregam o MESMO vocabulario Fortyus ("INSERIR",
                *-- "ALTERAR", "VISUALIZAR", "PROCURAR", "EXCLUIR").
                *--
                *-- Ler so os dois ultimos nomes deixava this_cModoEscolha
                *-- vazio quando aberta pelo pai REAL - e dai as quatro
                *-- permissoes ficavam .F. e a tela abria com Inserir/Excluir
                *-- Item, Salvar e Cadastro de Produtos todos cinza, sem erro
                *-- e sem log.
                IF VARTYPE(THIS.this_oParentForm) = "O" AND !ISNULL(THIS.this_oParentForm)
                    IF PEMSTATUS(THIS.this_oParentForm, "this_cOpEscolha", 5)
                        THIS.this_oBusinessObject.this_cModoEscolha = ;
                            THIS.this_oParentForm.this_cOpEscolha
                    ELSE
                        IF PEMSTATUS(THIS.this_oParentForm, "Op_Escolha", 5)
                            THIS.this_oBusinessObject.this_cModoEscolha = ;
                                THIS.this_oParentForm.Op_Escolha
                        ELSE
                            IF PEMSTATUS(THIS.this_oParentForm, "this_cModoAtual", 5)
                                THIS.this_oBusinessObject.this_cModoEscolha = ;
                                    THIS.this_oParentForm.this_cModoAtual
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF

                *-- Contexto do movimento (cursores do form PAI) e produto-pai
                *-- (LocalPro) - as duas consultas que o Init legado faz ANTES
                *-- de montar a tela. O painel de preco e as permissoes
                *-- dependem delas, entao vem primeiro.
                *--
                *-- CarregarContextoDoPai NAO consulta o banco (le cursores ja
                *-- abertos pelo chamador) e roda sempre; CarregarProdutoPai
                *-- faz SQLEXEC e eh pulada quando nao ha banco.
                THIS.this_oBusinessObject.CarregarContextoDoPai(THIS.this_oParentForm)

                IF !THIS.EmModoSemBanco()
                    THIS.this_oBusinessObject.CarregarProdutoPai()
                ENDIF

                *-- fChecaAcesso + InList(Op_Escolha, ...) do Init legado. O
                *-- resultado fica NO BO; os Configurar* abaixo nao decidem
                *-- Enabled nenhum (quem aplica eh AjustarBotoesPorModo /
                *-- HabilitarCampos, depois desta apuracao).
                THIS.this_oBusinessObject.ResolverPermissoes()

                *-- Catalogos usados pelos lookups de Material da grade
                *-- (Fase 6) - so dependem de this_cCpros + gnConnHandle,
                *-- nao de cursor nenhum do form PAI (ver CarregarCatalogo-
                *-- MateriaPrima/CarregarSubstitutosCadastrados/
                *-- CarregarComposicaoOriginal no BO).
                THIS.CarregarCatalogosLookup()

                THIS.ConfigurarCabecalho()

                *-- ThisForm.cntSombra.lblSombra/lblTitulo.Caption = ThisForm.Caption (Init legado)
                THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
                THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption

                *-- Shape2 (moldura de btnCadPro) ANTES do botao: ele ocupa
                *-- Left 768..853 / Top 0..81 e o botao mora DENTRO dessa
                *-- area (Left 774..849). O Shape e transparente nos dois
                *-- eixos (BackStyle=0 + BorderStyle=0), entao criado DEPOIS
                *-- do botao ele nao apareceria mas BLOQUEARIA o clique -
                *-- mesma armadilha da caixa transparente da regra #23.
                THIS.ConfigurarMoldura()

                *-- Grid da composicao e os tres grupos de botoes (Fase 4).
                *-- Ordem importa: cntBotoes (Top=-2) e btnCadPro (Top=3)
                *-- sobrepoem a faixa do cabecalho (Top=0..80) e precisam
                *-- ser criados DEPOIS dela para desenhar por cima
                *-- (regra #11 do CLAUDE.md).
                THIS.ConfigurarGrid()
                THIS.ConfigurarBotoesLinha()
                THIS.ConfigurarBotoesAcao()

                *-- Painel de Custo/Venda/Markup (Container1 do legado,
                *-- Top 89..147): nao sobrepoe faixa (0..80) nem grade
                *-- (152..559), entao a ordem em relacao a eles e livre.
                THIS.ConfigurarPainelPreco()

                *-- Say15 ("Descricao Completa :") + getDPro3s (Fase 6) e
                *-- os lookups de Material/Moeda das colunas da grade
                *-- (Fase 6) - DEPOIS do grid, que ja existe (ConfigurarGrid,
                *-- Fase 4).
                THIS.ConfigurarDescricaoCompleta()
                THIS.ConfigurarLookupsGrade()

                *-- Os quatro Iif de preco do Init legado (de onde parte cada
                *-- valor, conforme crSigCdOpe.PrecoPs) gravam no BO; o
                *-- espelhamento na tela vem logo depois. Esta ordem eh
                *-- obrigatoria: BOParaForm antes disso exibiria zeros.
                THIS.CarregarValoresIniciaisPreco()
                THIS.BOParaForm()

                *-- Carga da grade (os dois caminhos do LocalCompo legado) +
                *-- GO TOP + Refresh + reaplicacao de HabilitarCampos/
                *-- AjustarBotoesPorModo. Pulada quando nao ha banco.
                IF !THIS.EmModoSemBanco()
                    THIS.CarregarLista()
                ELSE
                    *-- Mesmo sem dados, os botoes e os campos tem de refletir
                    *-- o modo recebido do chamador - senao a tela abre com
                    *-- tudo cinza e a validacao visual mede o estado errado.
                    THIS.HabilitarCampos(THIS.this_oBusinessObject.this_lPermiteEditarGrade)
                    THIS.AjustarBotoesPorModo()
                ENDIF

                *-- "thisform.grdCompo.column1.SetFocus()" - ultima linha do
                *-- Init legado, no MESMO ponto (depois da carga da grade).
                IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
                    THIS.grd_4c_Dados.Column1.SetFocus()
                ENDIF

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                    "vel criar o Business Object SigSubCpBO"
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Inicializar")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ConfigurarCabecalho - cnt_4c_Sombra (cntSombra no legado) com os labels
    * lbl_4c_LblSombra/lbl_4c_LblTitulo (mapeamento.json). Valores EXATOS do
    * dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.cntSombra e filhos):
    * Top=0, Left=0, Height=80, BorderWidth=0, BackColor=RGB(100,100,100).
    * Width = THIS.Width (NUNCA o 1004 literal do dump num form de 1000px -
    * regra #10/#11 do CLAUDE.md: a faixa acompanha a largura do FORM).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Sombra", "Container")

        WITH THIS.cnt_4c_Sombra
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BorderWidth = 0
            .BackColor   = RGB(100, 100, 100)
            .Visible     = .T.
        ENDWITH

        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
            .FontBold      = .T.
            .FontName      = "Tahoma"
            .FontSize      = 18
            .FontUnderline = .F.
            .WordWrap      = .T.
            .Alignment     = 0
            .BackStyle     = 0
            .Height        = 40
            .Left          = 10
            .Top           = 18
            .Width         = 769
            .ForeColor     = RGB(0, 0, 0)
            .Caption       = ""
            .Visible       = .T.
        ENDWITH

        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 18
            .WordWrap  = .T.
            .Alignment = 0
            .BackStyle = 0
            .Height    = 46
            .Left      = 10
            .Top       = 17
            .Width     = 769
            .ForeColor = RGB(255, 255, 255)
            .Caption   = ""
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Sombra.Visible = .T.
    ENDPROC

    *==========================================================================
    * ConfigurarMoldura - shp_4c_Shape2 (Shape2 no legado, mapeamento.json),
    * a moldura em volta do botao "Cadastro de Produtos". Valores EXATOS do
    * dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.Shape2): Top=0, Left=768,
    * Width=85, Height=81, BackStyle=0, BorderStyle=0, BorderColor=36,84,155.
    *
    * BorderStyle = 0 e "sem borda" em Shape, e BackStyle = 0 e fundo
    * transparente - ou seja o legado NAO desenha nada aqui (o BorderColor
    * fica inerte). Transcrito igual: o PILAR 1 manda reproduzir, nao
    * "consertar", e o unico efeito visivel seria o clique bloqueado, que a
    * ordem de criacao (antes de cmd_4c_BtnCadPro) resolve.
    *
    * ZOrderSet = 0 do dump NAO e transcrito: e indice de z-order do Form
    * Designer, nao existe em runtime e estouraria "Property ZORDERSET is
    * not found" (regra #33 do CLAUDE.md); o equivalente em runtime e o
    * METODO ZOrder(), que o legado nao chama.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarMoldura()
        THIS.AddObject("shp_4c_Shape2", "Shape")

        WITH THIS.shp_4c_Shape2
            .Top         = 0
            .Left        = 768
            .Width       = 85
            .Height      = 81
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(36, 84, 155)
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarGrid - grd_4c_Dados (grdCompo no legado, mapeamento.json),
    * com o cursor PROPRIO (cursor_4c_Compo, this_cCursorCompo do BO) que
    * faz o papel do LocalCompo legado. 10 colunas, ligacoes e larguras
    * EXATAS do dump (tasks\task833\SigSubCp_form_codigo_fonte.txt, SECAO
    * 2 - PROPRIEDADES DE: SIGSUBCP.grdCompo e filhos).
    *
    * O cursor nasce vazio aqui - a populacao real (a partir de
    * CrSigSubMv/TmpCompo/CrMtPrima do form PAI) depende de cursores que
    * so existem quando o chamador real for integrado (Fase 7-8, ver
    * cabecalho do arquivo); Inserir/Excluir Item (Fase 4) ja operam sobre
    * este cursor.
    *
    * Ordem respeitada (regra dos forms OPERACIONAIS / Problema 48):
    * ColumnCount -> RecordSource -> ControlSource -> Width -> Header -
    * mexer em RecordSource/ControlSource DEPOIS da Width zera a largura.
    * Column.ReadOnly vem DEPOIS de Grid.ReadOnly (regra #18).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarGrid()
        LOCAL loc_cCursor, loc_oGrid

        loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

        IF USED(loc_cCursor)
            USE IN (loc_cCursor)
        ENDIF

        SET NULL ON
        CREATE CURSOR (loc_cCursor) ;
            (cpros C(14), mats C(14), dpros C(65), qtds N(9,3), ;
             unicompos C(3), pesos N(8,3), cunips C(3), moeds C(3), ;
             reffs C(15), totas N(11,2), matsubs C(14), cidchaves C(20), ;
             pcuss N(15,6), totascus N(15,4), cgrus C(3), cats C(3), ;
             grupos C(10), ordems N(2,0), matriz C(14), pvens N(11,5), ;
             chkinstalas N(1,0), etiqs C(1), tipos C(20))
        SET NULL OFF

        THIS.AddObject("grd_4c_Dados", "Grid")

        WITH THIS.grd_4c_Dados
            .Top           = 152
            .Left          = 3
            .Width         = 957
            .Height        = 407
            .FontName      = "Tahoma"
            .FontSize      = 8
            .HeaderHeight  = 18
            .RowHeight     = 16
            .ScrollBars    = 2
            *-- SplitBar = .F. do dump NAO e transcrito: em VFP9 a
            *-- propriedade e READ-ONLY em runtime e a atribuicao estoura
            *-- "Property SPLITBAR is read-only." DENTRO do TRY do
            *-- InicializarForm - ou seja o CREATEOBJECT devolvia .F. e a
            *-- TELA NAO ABRIA (medido no probe de instanciacao da Fase 5).
            *-- Mesma familia de Page.Width/Height e ZOrderSet (regra #33):
            *-- valor que o Form Designer grava no SCX e nao existe para
            *-- escrita em runtime.
            *--
            *-- ATENCAO: o default de Grid.SplitBar e .T., NAO .F. - omitir
            *-- a atribuicao NAO e neutro por si so. Aqui e inofensivo por
            *-- outro motivo: ScrollBars = 2 (so vertical), e sem barra
            *-- horizontal nao existe splitter para o usuario arrastar. Com
            *-- ScrollBars = 1 ou 3 a omissao seria VISIVEL e a rota fiel
            *-- seria declarar SplitBar = .F. em tempo de PROJETO (subclasse
            *-- de Grid, como classes\gridbase.prg faz).
            .RecordMark    = .F.
            .DeleteMark    = .F.
            .GridLineColor = RGB(238, 238, 238)
            .ReadOnly      = .F.
            .ColumnCount   = 10
            .RecordSource  = loc_cCursor
        ENDWITH

        loc_oGrid = THIS.grd_4c_Dados

        loc_oGrid.Column1.ControlSource  = loc_cCursor + ".mats"
        loc_oGrid.Column2.ControlSource  = loc_cCursor + ".dpros"
        loc_oGrid.Column3.ControlSource  = loc_cCursor + ".unicompos"
        loc_oGrid.Column4.ControlSource  = loc_cCursor + ".pcuss"
        loc_oGrid.Column5.ControlSource  = loc_cCursor + ".qtds"
        loc_oGrid.Column6.ControlSource  = "IIF(" + loc_cCursor + ".chkinstalas = 2, " + ;
            loc_cCursor + ".pesos, " + loc_cCursor + ".qtds) * " + loc_cCursor + ".pcuss"
        loc_oGrid.Column7.ControlSource  = loc_cCursor + ".moeds"
        loc_oGrid.Column8.ControlSource  = loc_cCursor + ".matsubs"
        loc_oGrid.Column9.ControlSource  = loc_cCursor + ".pesos"
        loc_oGrid.Column10.ControlSource = loc_cCursor + ".cunips"

        WITH loc_oGrid.Column1
            .Width       = 108
            .ColumnOrder = 1
            .Movable     = .F.
            .Resizable   = .F.
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Material"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.MaxLength   = 10
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column2
            .Width       = 290
            .ColumnOrder = 2
            .Movable     = .F.
            .Resizable   = .F.
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Descri" + CHR(231) + CHR(227) + "o"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column3
            .Width       = 24
            .ColumnOrder = 4
            .Movable     = .F.
            .Resizable   = .F.
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Un"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column4
            .Width       = 100
            .ColumnOrder = 7
            .Movable     = .F.
            .Resizable   = .F.
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Valor"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.InputMask   = "9999999.999"
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column5
            .Width       = 71
            .ColumnOrder = 3
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Qtde"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.InputMask   = "9999.999"
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column6
            .Width       = 100
            .ColumnOrder = 9
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Total"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.InputMask   = "9999999.999"
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column7
            .Width       = 31
            .ColumnOrder = 8
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Moe"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column8
            .Width       = 108
            .ColumnOrder = 10
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Mat. Substitu" + CHR(237) + "do"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column9
            .Width       = 71
            .ColumnOrder = 5
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Peso"
            .Header1.Alignment = 2
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column10
            .Width       = 24
            .ColumnOrder = 6
            .FontName    = "Tahoma"
            .Header1.Caption   = "Un"
            .Header1.Alignment = 2
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Colunas calculadas/de referencia - "When .F." no legado
        *-- (Un/Total/Mat. Substituido/Un): ReadOnly SEMPRE DEPOIS do
        *-- Grid.ReadOnly, senao o do grid sobrescreve (regra #18).
        loc_oGrid.Column3.ReadOnly  = .T.
        loc_oGrid.Column6.ReadOnly  = .T.
        loc_oGrid.Column8.ReadOnly  = .T.
        loc_oGrid.Column10.ReadOnly = .T.

        *-- O "If !thisform.container1.Visible / column4(6).Width=0 e
        *-- Enabled=.f." do Init legado NAO fica aqui: ConfigurarGrid roda
        *-- ANTES de ResolverPermissoes, quando this_lPermiteVerCusto ainda
        *-- vale o default .F. do BO - avaliado neste ponto, ele ocultaria
        *-- as colunas de custo SEMPRE, inclusive para quem tem o acesso
        *-- "CUSCOMPO". O criterio mora em HabilitarCampos, que roda depois
        *-- da apuracao (fonte unica, junto com o Visible do painel).
        loc_oGrid.Visible = .T.
    ENDPROC

    *==========================================================================
    * ConfigurarBotoesLinha - obj_4c_CmdgSubCp (cmdgSubCp no legado,
    * mapeamento.json), CommandGroup com 2 botoes (Inserir/Excluir Item da
    * grade). Posicao e icones EXATOS do dump; Command1/Command2 do
    * legado chamam-se cmdCompoInserir/cmdCompoIexcluir.
    *
    * Enabled = this_lPermiteEditarGrade (BO), espelho do
    * "cmdgSubCp.When -> Inlist(ThisForm.pcEscolha,'INSERIR','ALTERAR')"
    * legado - fica .F. (BO default) ate o modo vir do chamador real
    * (Fase 7-8).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesLinha()
        THIS.AddObject("obj_4c_CmdgSubCp", "CommandGroup")

        WITH THIS.obj_4c_CmdgSubCp
            .ButtonCount   = 2
            .Top           = 281
            .Left          = 955
            .Width         = 50
            .Height        = 93
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .BackColor     = RGB(162, 214, 242)
            .Themes        = .F.
            .Value         = 1
        ENDWITH

        WITH THIS.obj_4c_CmdgSubCp.Buttons(1)
            .Top               = 5
            .Left              = 5
            .Width             = 40
            .Height            = 40
            .FontBold          = .T.
            .FontName          = "Small Fonts"
            .FontSize          = 7
            .WordWrap          = .T.
            .Caption           = ""
            .Style             = 0
            .ToolTipText       = "Inserir Item"
            .SpecialEffect     = 0
            .ForeColor         = RGB(0, 0, 0)
            .BackColor         = RGB(255, 255, 255)
            .DisabledForeColor = RGB(128, 128, 128)
            .Themes            = .F.
            .Picture           = gc_4c_CaminhoIcones + "geral_adicao_26.jpg"
        ENDWITH

        WITH THIS.obj_4c_CmdgSubCp.Buttons(2)
            .AutoSize      = .F.
            .Top           = 46
            .Left          = 5
            .Width         = 40
            .Height        = 40
            .FontBold      = .T.
            .FontName      = "Small Fonts"
            .FontSize      = 7
            .WordWrap      = .T.
            .Caption       = ""
            .Style         = 0
            .ToolTipText   = "Excluir Item"
            .SpecialEffect = 0
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .Picture       = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
        ENDWITH

        *-- Enabled NAO eh decidido aqui: este metodo roda ANTES de
        *-- ResolverPermissoes e leria o default .F. do BO. Quem aplica eh
        *-- AjustarBotoesPorModo, que reproduz o When do legado
        *-- (Inlist(pcEscolha, 'INSERIR', 'ALTERAR')) e eh reaplicado em
        *-- CADA caminho que muda modo ou linha corrente.
        THIS.obj_4c_CmdgSubCp.Visible = .T.

        BINDEVENT(THIS.obj_4c_CmdgSubCp.Buttons(1), "Click", THIS, "BtnInserirItemClick")
        BINDEVENT(THIS.obj_4c_CmdgSubCp.Buttons(2), "Click", THIS, "BtnExcluirItemClick")
    ENDPROC

    *==========================================================================
    * BtnInserirItemClick - cmdCompoInserir.Click do legado: so insere linha
    * em branco se NAO houver nenhuma linha vazia ainda (Locate For
    * Empty(Mats) / If Eof(...) Insert). PUBLIC - BINDEVENT exige (regra #3).
    *==========================================================================
    PROCEDURE BtnInserirItemClick()
        LOCAL loc_cCursor, loc_oErro

        TRY
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

            IF USED(loc_cCursor)
                SELECT (loc_cCursor)
                GO TOP
                LOCATE FOR EMPTY(mats)

                IF EOF()
                    APPEND BLANK
                    REPLACE cpros   WITH THIS.this_oBusinessObject.this_cCpros, ;
                            matsubs WITH "" ;
                        IN (loc_cCursor)
                    THIS.this_oBusinessObject.this_cAntCPro = ""
                ENDIF

                THIS.grd_4c_Dados.Refresh()

                *-- A linha nova muda o "!Eof(LocalCompo)" do When do
                *-- btnCadPro: reaplicar o funil (regra #40). Sem isto, o
                *-- botao continuaria cinza na grade que acabou de ganhar
                *-- linha - sem erro e sem log.
                THIS.AjustarBotoesPorModo()

                THIS.grd_4c_Dados.Column1.SetFocus()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Inserir Item")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnExcluirItemClick - cmdCompoIexcluir.Click do legado: Delete da
    * linha corrente + navegacao (Skip/Skip -1/Goto Bottom) IDENTICOS ao
    * dump, seguidos do "thisform.calccusto()" (funil
    * RecalcularCustoComposicao, logo abaixo) e do Refresh/SetFocus da
    * grade - na MESMA ordem do legado. O Total de cada linha (Column6)
    * nao depende do recalculo porque o ControlSource dele e uma EXPRESSAO
    * (nao um campo), e se autoatualiza no Refresh().
    *==========================================================================
    PROCEDURE BtnExcluirItemClick()
        LOCAL loc_cCursor, loc_oErro

        TRY
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

            IF USED(loc_cCursor)
                SELECT (loc_cCursor)

                IF !EOF()
                    DELETE
                ENDIF

                IF !EOF()
                    SKIP
                    SKIP -1
                ENDIF

                GO BOTTOM

                *-- "thisform.calccusto()" do legado, na MESMA posicao: depois
                *-- do Goto Bottom e ANTES do Refresh da grade.
                THIS.RecalcularCustoComposicao()

                THIS.grd_4c_Dados.Refresh()

                *-- Excluir a ultima linha zera o "!Eof(LocalCompo)" do When
                *-- do btnCadPro - mesmo funil do Inserir (regra #40).
                THIS.AjustarBotoesPorModo()

                THIS.grd_4c_Dados.SetFocus()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Excluir Item")
        ENDTRY
    ENDPROC

    *==========================================================================
    * RecalcularCustoComposicao - "calccusto" do legado (SECAO 3, PROCEDURE
    * calccusto), funil UNICO de recalculo acionado por quem altera a
    * composicao. O dump tem cinco linhas:
    *
    *   lnunits = 0
    *   lnpcus  = 0
    *   Select LocalCompo
    *   Go top
    *   thisform.calcpreco()
    *
    * As duas primeiras sao VESTIGIAIS neste SCX: "lnunits" e "lnpcus" sao
    * atribuidas aqui e nao sao LIDAS em ponto nenhum do dump (as duas
    * unicas ocorrencias de cada nome nas 2.496 linhas sao essas). Por isso
    * nao viram property do BO - guardar estado que ninguem le seria
    * inventar superficie que o legado nao tem.
    *
    * O reposicionamento (Select LocalCompo + Go top) eh o que o legado
    * exige antes de recalcular, porque CalcPreco varre a composicao a
    * partir do topo; vem acompanhado do repaint da grade, que o cursor NAO
    * faz sozinho (CLAUDE.md regra #21a).
    *
    * O recalculo de preco em si - CalcPreco -> TotalPlan -> TotalGrupo, e o
    * ramo TpCalcPs = 3, que delega a CalcPreMoe - depende de tres coisas
    * que esta tela ainda nao alcanca: os cursores do form PAI (crSigCdPac /
    * crSigCdPam / crSigCdOpe, ver cabecalho do arquivo), as cotacoes do dia
    * (fBuscarCotacao / fArredondamento, funcoes GLOBAIS do Fortyus ausentes
    * do acervo) e o proprio CalcPreMoe, que NAO consta do dump do SCX.
    * Entra na fase que integra o chamador real: transcrever a formula com
    * cotacao chutada gravaria preco errado em silencio, o pior resultado
    * possivel (CLAUDE.md regra #17).
    *
    * PUBLIC - chamado de fora da classe pelos handlers de botao (regra #3).
    *==========================================================================
    PROCEDURE RecalcularCustoComposicao()
        LOCAL loc_cCursor, loc_oErro

        TRY
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

            IF USED(loc_cCursor)
                SELECT (loc_cCursor)
                GO TOP

                THIS.grd_4c_Dados.Refresh()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Recalcular Custo")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ConfigurarBotoesAcao - obj_4c_CntBotoes (cntBotoes: Salvar/Cancelar)
    * e cmd_4c_BtnCadPro (botao standalone "Cadastro de Produtos"),
    * EXATOS do dump. Themes = .T. + DisabledPicture em btnCadPro (regra
    * #99 do CLAUDE.md - standalone CommandButton com Picture precisa
    * disso para o icone nao desaparecer quando Enabled = .F.; o legado
    * declara Themes = .F. mas isso e o defeito que a regra corrige).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesAcao()
        THIS.AddObject("obj_4c_CntBotoes", "CommandGroup")

        WITH THIS.obj_4c_CntBotoes
            .ButtonCount   = 2
            .Top           = -2
            .Left          = 844
            .Width         = 160
            .Height        = 85
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .Themes        = .F.
            .Value         = 0
        ENDWITH

        WITH THIS.obj_4c_CntBotoes.Buttons(1)
            .AutoSize        = .F.
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .WordWrap        = .T.
            .Caption         = "\<Salvar"
            .MousePointer    = 15
            .ToolTipText     = "Gravar os Dados Informados"
            .SpecialEffect   = 0
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
        ENDWITH

        WITH THIS.obj_4c_CntBotoes.Buttons(2)
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .WordWrap        = .T.
            .Cancel          = .T.
            .Caption         = "\<Cancelar"
            .MousePointer    = 15
            .ToolTipText     = "[Esc] Sair Sem Gravar os Dados"
            .SpecialEffect   = 0
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
        ENDWITH

        *-- Enabled do Salvar e do Cadastro de Produtos: ver a nota de
        *-- ConfigurarBotoesLinha - quem aplica eh AjustarBotoesPorModo,
        *-- depois de ResolverPermissoes.
        THIS.obj_4c_CntBotoes.Visible = .T.

        BINDEVENT(THIS.obj_4c_CntBotoes.Buttons(1), "Click", THIS, "BtnConfirmarClick")
        BINDEVENT(THIS.obj_4c_CntBotoes.Buttons(2), "Click", THIS, "BtnCancelarClick")

        THIS.AddObject("cmd_4c_BtnCadPro", "CommandButton")

        WITH THIS.cmd_4c_BtnCadPro
            .Top             = 3
            .Left            = 774
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Tahoma"
            .FontSize        = 8
            .WordWrap        = .T.
            .Caption         = "Ca\<dastro de Produtos"
            .MousePointer    = 15
            .ToolTipText     = "Cadastro de Produtos"
            .PicturePosition = 7
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .Picture         = gc_4c_CaminhoIcones + "geral_produtos_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "geral_produtos_60.jpg"
            .Visible         = .T.
        ENDWITH

        BINDEVENT(THIS.cmd_4c_BtnCadPro, "Click", THIS, "BtnCadProClick")
    ENDPROC

    *==========================================================================
    * ConfigurarPainelPreco - cnt_4c_Container1 (Container1 no legado,
    * mapeamento.json) com os CINCO campos de preco e as QUATRO legendas,
    * valores EXATOS do dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.Container1
    * e filhos):
    *
    *   getPcus    -> txt_4c_Pcus    Custo Anterior  (ReadOnly no legado)
    *   getpcusn   -> txt_4c_Pcusn   Custo Novo      (ReadOnly no legado)
    *   getpvens   -> txt_4c_Pvens   Venda Anterior  (ReadOnly no legado)
    *   getpvensn  -> txt_4c_Pvensn  Venda Novo      (EDITAVEL)
    *   getmkp     -> txt_4c_Mkp     Markup          (EDITAVEL)
    *
    * Container1.BackStyle = 0 (TRANSPARENTE no dump) - o fundo que aparece
    * atras dos controles e a Picture do form (new_background.jpg, textura
    * CLARA). Por isso as legendas levam ForeColor = RGB(90, 90, 90): a
    * classe "say" do Framework NAO declara ForeColor em nenhum dos quatro
    * Say/lblCompra, e branco sobre fundo claro ficaria INVISIVEL
    * (regra #12 do CLAUDE.md).
    *
    * Labels com .AutoSize = .F. + Width/Height EXATOS do dump: AutoSize e
    * no-op em Label criado por AddObject e, com WordWrap, DESCARTA a
    * Height (regra #23); os Width do dump JA SAO o auto-size que o Form
    * Designer calculou - fixa-los e reproducao fiel. .Alignment = 0 porque
    * nenhum dos quatro declara Alignment no dump (classe "say" pura) -
    * inventar Alignment = 1 jogaria o texto para dentro da caixa vizinha.
    *
    * TabIndex: o dump traz 9 em TODOS os TextBox e 8 em TODOS os Label -
    * e a codificacao RELATIVA do SCX, nao a ordem final. Transcrito como
    * sequencia 1..5 na ORDEM EM QUE O DUMP LISTA os objetos (getPcus,
    * getpcusn, getpvens, getpvensn, getmkp), que e a ordem de tabulacao
    * real do legado; Label nao recebe foco e nao leva TabIndex.
    *
    * Visible do container = this_lPermiteVerCusto (BO), espelho do
    * "thisform.container1.Visible = fChecaAcesso(padl(crSigCdOpe.nDopes,
    * 8,'0'), 'CUSCOMPO')" do Init legado - aplicado em BOParaForm.
    * Os FILHOS nascem com .Visible = .T. mesmo com o container oculto: sem
    * isso o painel apareceria VAZIO quando o acesso fosse liberado.
    *
    * AddObject SEMPRE fora de bloco WITH e cada filho configurado pelo
    * caminho COMPLETO: WITH aninhado em container criado por AddObject
    * descarta propriedades em SILENCIO (Caption/ForeColor nao sao
    * aplicados).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPainelPreco()
        THIS.AddObject("cnt_4c_Container1", "Container")

        WITH THIS.cnt_4c_Container1
            .Top         = 89
            .Left        = 111
            .Width       = 697
            .Height      = 58
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- getPcus (Custo Anterior) - ReadOnly = .T. no dump
        THIS.cnt_4c_Container1.AddObject("txt_4c_Pcus", "TextBox")
        WITH THIS.cnt_4c_Container1.txt_4c_Pcus
            .FontName          = "Tahoma"
            .FontSize          = 9
            .Alignment         = 3
            .Value             = 0
            .Format            = "K"
            .InputMask         = "99,999.99999"
            .MaxLength         = 14
            .Top               = 5
            .Left              = 117
            .Width             = 115
            .Height            = 23
            .ReadOnly          = .T.
            .SpecialEffect     = 1
            .TabIndex          = 1
            .DisabledBackColor = RGB(255, 255, 255)
            .Visible           = .T.
        ENDWITH

        *-- lblCompra ("Custo Anterior :") - Left 22 + Width 90 termina em
        *-- 112, cinco pixels antes do campo (Left 117).
        THIS.cnt_4c_Container1.AddObject("lbl_4c_LblCompra", "Label")
        WITH THIS.cnt_4c_Container1.lbl_4c_LblCompra
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Custo Anterior :"
            .Top       = 9
            .Left      = 22
            .Width     = 90
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- getpcusn (Custo Novo) - ReadOnly = .T. no dump; o valor vem do
        *-- calculo de preco (Custof), nao da digitacao.
        THIS.cnt_4c_Container1.AddObject("txt_4c_Pcusn", "TextBox")
        WITH THIS.cnt_4c_Container1.txt_4c_Pcusn
            .FontName          = "Tahoma"
            .FontSize          = 9
            .Alignment         = 3
            .Value             = 0
            .Format            = "K"
            .InputMask         = "99,999.99999"
            .MaxLength         = 14
            .Top               = 31
            .Left              = 117
            .Width             = 115
            .Height            = 23
            .ReadOnly          = .T.
            .SpecialEffect     = 1
            .TabIndex          = 2
            .DisabledBackColor = RGB(255, 255, 255)
            .Visible           = .T.
        ENDWITH

        *-- Say1 ("Custo Novo :") - Left 41 + Width 71 termina em 112.
        THIS.cnt_4c_Container1.AddObject("lbl_4c_Label1", "Label")
        WITH THIS.cnt_4c_Container1.lbl_4c_Label1
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Custo Novo :"
            .Top       = 35
            .Left      = 41
            .Width     = 71
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- getpvens (Venda Anterior) - ReadOnly = .T. no dump
        THIS.cnt_4c_Container1.AddObject("txt_4c_Pvens", "TextBox")
        WITH THIS.cnt_4c_Container1.txt_4c_Pvens
            .FontName          = "Tahoma"
            .FontSize          = 9
            .Alignment         = 3
            .Value             = 0
            .Format            = "K"
            .InputMask         = "99,999.99999"
            .MaxLength         = 14
            .Top               = 4
            .Left              = 567
            .Width             = 115
            .Height            = 23
            .ReadOnly          = .T.
            .SpecialEffect     = 1
            .TabIndex          = 3
            .DisabledBackColor = RGB(255, 255, 255)
            .Visible           = .T.
        ENDWITH

        *-- Say2 ("Venda Anterior :") - Left 470 + Width 93 termina em 563,
        *-- quatro pixels antes do campo (Left 567).
        THIS.cnt_4c_Container1.AddObject("lbl_4c_Label2", "Label")
        WITH THIS.cnt_4c_Container1.lbl_4c_Label2
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Venda Anterior :"
            .Top       = 8
            .Left      = 470
            .Width     = 93
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- getpvensn (Venda Novo) - o dump NAO declara ReadOnly: e campo
        *-- EDITAVEL (o legado tambem o reescreve pelo Valid do Markup e
        *-- pelo calculo de preco).
        THIS.cnt_4c_Container1.AddObject("txt_4c_Pvensn", "TextBox")
        WITH THIS.cnt_4c_Container1.txt_4c_Pvensn
            .FontName          = "Tahoma"
            .FontSize          = 9
            .Alignment         = 3
            .Value             = 0
            .Format            = "K"
            .InputMask         = "99,999.99999"
            .MaxLength         = 14
            .Top               = 31
            .Left              = 567
            .Width             = 115
            .Height            = 23
            .SpecialEffect     = 1
            .TabIndex          = 4
            .DisabledBackColor = RGB(255, 255, 255)
            .Visible           = .T.
        ENDWITH

        *-- Say3 ("Venda Novo :") - Left 489 + Width 74 termina em 563.
        THIS.cnt_4c_Container1.AddObject("lbl_4c_Label3", "Label")
        WITH THIS.cnt_4c_Container1.lbl_4c_Label3
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Venda Novo :"
            .Top       = 35
            .Left      = 489
            .Width     = 74
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- getmkp (Markup) - o dump NAO declara ReadOnly: EDITAVEL, e tem
        *-- GotFocus/Valid proprios no legado (ver MkpGotFocus/MkpLostFocus).
        THIS.cnt_4c_Container1.AddObject("txt_4c_Mkp", "TextBox")
        WITH THIS.cnt_4c_Container1.txt_4c_Mkp
            .FontName          = "Tahoma"
            .FontSize          = 9
            .Alignment         = 3
            .Value             = 0
            .Format            = "K"
            .InputMask         = "99,999.99999"
            .MaxLength         = 14
            .Top               = 31
            .Left              = 295
            .Width             = 115
            .Height            = 23
            .SpecialEffect     = 1
            .TabIndex          = 5
            .DisabledBackColor = RGB(255, 255, 255)
            .Visible           = .T.
        ENDWITH

        *-- Say4 ("Markup") - Top 14 contra Top 31 do campo: e legenda ACIMA
        *-- da caixa, nao a esquerda dela (Left 327 fica dentro da faixa
        *-- horizontal 295..410 do getmkp).
        THIS.cnt_4c_Container1.AddObject("lbl_4c_Label4", "Label")
        WITH THIS.cnt_4c_Container1.lbl_4c_Label4
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Markup"
            .Top       = 14
            .Left      = 327
            .Width     = 45
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- GotFocus/Valid do getmkp legado. O Valid vira "LostFocus":
        *-- BINDEVENT em "Valid" de TextBox nao dispara de forma confiavel
        *-- em VFP9, e LostFocus e o momento equivalente (sair do campo).
        *-- Nao abre dialogo nenhum, entao nao precisa de guarda de
        *-- reentrancia (regra #37/#47).
        BINDEVENT(THIS.cnt_4c_Container1.txt_4c_Mkp, "GotFocus",  THIS, "MkpGotFocus")
        BINDEVENT(THIS.cnt_4c_Container1.txt_4c_Mkp, "LostFocus", THIS, "MkpLostFocus")
    ENDPROC

    *==========================================================================
    * BOParaForm - BO -> TELA. Espelha nos controles de dados o que o BO
    * guarda. Esta tela tem SEIS controles de dados: os cinco TextBox do
    * painel de preco (Container1) e o EditBox da Descricao Completa
    * (getDPro3s, rodape).
    *
    * No legado os cinco Value do painel sao atribuidos no Init a partir de
    * crSigCdOpe.PrecoPs / crTpmMvItn.units / LocalPro.pcuss / LocalPro.pvens
    * / LocalPro.margems, e reescritos depois pelo CalcPreco; a Descricao
    * Completa vem do AfterRowColChange da grade (crMtPrima.DPro3s). Aqui o
    * BO e a FONTE UNICA (this_nPcus / this_nPcusn / this_nPvensAnterior /
    * this_nPvensn / this_nMkp / this_cDPro3s) e o Form so espelha - assim o
    * calculo de preco, quando entrar, atualiza o BO e chama este metodo,
    * sem duplicar criterio no Form.
    *
    * As quatro regras de VALOR INICIAL do painel (os Iif sobre
    * crSigCdOpe.PrecoPs) ficam em CarregarValoresIniciaisPreco, logo
    * abaixo: sao regra de negocio da ABERTURA, nao de espelhamento, e
    * reaplica-las a cada BOParaForm desfaria o resultado do calculo.
    *
    * A VISIBILIDADE do painel NAO eh decidida aqui - ela depende do acesso
    * "CUSCOMPO" e anda junto com as colunas de custo da grade, as duas em
    * HabilitarCampos (fonte unica, nunca dois criterios).
    *
    * PROTECTED EXPLICITO, e isso nao eh estilo: FormBase.prg declara
    * "PROTECTED PROCEDURE BOParaForm" (linha 280) e em VFP9 a subclasse NAO
    * ALARGA o escopo herdado - escrever "FUNCTION BOParaForm" sem o
    * modificador deixaria o metodo protegido do mesmo jeito e MENTIRIA para
    * quem le. Medido nesta tela: chamar loForm.BOParaForm() de fora da
    * classe estoura "Property BOPARAFORM is not found", enquanto
    * PEMSTATUS(loForm, "BOParaForm", 5) devolve .T. (ele responde "existe?",
    * nao "da para chamar daqui?").
    *
    * Portanto todo acionamento eh por THIS., de dentro da classe
    * (InicializarForm e os metodos de calculo). Para exercitar este hook num
    * harness, subclassear o form e chamar THIS.BOParaForm() de um metodo
    * publico da subclasse - script solto nao alcanca membro protegido.
    *==========================================================================
    PROTECTED FUNCTION BOParaForm()
        LOCAL loc_oCnt, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_oCnt = THIS.cnt_4c_Container1

            loc_oCnt.txt_4c_Pcus.Value   = THIS.this_oBusinessObject.this_nPcus
            loc_oCnt.txt_4c_Pcusn.Value  = THIS.this_oBusinessObject.this_nPcusn
            loc_oCnt.txt_4c_Pvens.Value  = THIS.this_oBusinessObject.this_nPvensAnterior
            loc_oCnt.txt_4c_Pvensn.Value = THIS.this_oBusinessObject.this_nPvensn
            loc_oCnt.txt_4c_Mkp.Value    = THIS.this_oBusinessObject.this_nMkp

            *-- getDPro3s: SigCdPro.dpro3s eh text NULL, entao a leitura
            *-- passa por TratarNulo - atribuir .NULL. a um EditBox exibiria
            *-- a palavra ".NULL." no rodape da tela.
            THIS.obj_4c_GetDPro3s.Value = TratarNulo(THIS.this_oBusinessObject.this_cDPro3s, "")

            loc_oCnt.Refresh()
            THIS.obj_4c_GetDPro3s.Refresh()

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar os Campos da Tela")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * CarregarValoresIniciaisPreco - os quatro Iif do Init legado, que
    * definem de ONDE parte cada preco do painel:
    *
    *   getPcus.Value   = Iif(crSigCdOpe.PrecoPs = 2, crTpmMvItn.units, LocalPro.pcuss)
    *   getPcusn.Value  = Iif(crSigCdOpe.PrecoPs = 2, crTpmMvItn.units, LocalPro.pcuss)
    *   getPvens.Value  = Iif(crSigCdOpe.PrecoPs = 1, crTpmMvItn.units, LocalPro.pvens)
    *   getPvensn.Value = Iif(crSigCdOpe.PrecoPs = 1, crTpmMvItn.units, LocalPro.pvens)
    *   getmkp.Value    = LocalPro.margems
    *
    * TRANSCRITOS: o teste do CUSTO eh PrecoPs = 2 e o da VENDA eh
    * PrecoPs = 1 - valores DIFERENTES, nao um "<> 2". E "Anterior" e "Novo"
    * partem do MESMO valor de proposito: eh o calculo de preco que depois
    * move o "Novo", e eh a diferenca entre os dois que o Confirmar usa para
    * perguntar "Atualiza preco?". Igualar ou inverter qualquer um dos dois
    * pares faria a pergunta nunca aparecer (ou aparecer sempre).
    *
    * Grava no BO (fonte unica) e deixa o espelhamento para BOParaForm.
    * Roda UMA vez, na abertura - por isso esta fora de BOParaForm, que eh
    * reaplicado a cada carga.
    *
    * PUBLIC - chamado por InicializarForm (regra #51).
    *==========================================================================
    PROCEDURE CarregarValoresIniciaisPreco()
        LOCAL loc_oBO, loc_nCusto, loc_nVenda, loc_oErro

        TRY
            loc_oBO = THIS.this_oBusinessObject

            loc_nCusto = IIF(loc_oBO.this_nOpePrecoPs = loc_oBO.this_nPrecoPorCusto, ;
                loc_oBO.this_nUnits, loc_oBO.this_nProPcuss)

            loc_nVenda = IIF(loc_oBO.this_nOpePrecoPs = loc_oBO.this_nPrecoPorVenda, ;
                loc_oBO.this_nUnits, loc_oBO.this_nProPvens)

            loc_oBO.this_nPcus          = loc_nCusto
            loc_oBO.this_nPcusn         = loc_nCusto
            loc_oBO.this_nPvensAnterior = loc_nVenda
            loc_oBO.this_nPvensn        = loc_nVenda
            loc_oBO.this_nMkp           = loc_oBO.this_nProMargems
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro ao Carregar os Pre" + CHR(231) + "os Iniciais")
        ENDTRY
    ENDPROC

    *==========================================================================
    * FormParaBO - TELA -> BO. Leva ao BO o que o usuario digitou nos dois
    * campos editaveis (Venda Novo e Markup) e reafirma os tres
    * somente-leitura do painel.
    *
    * O legado le os quatro valores DIRETO dos controles no Click do
    * btnConfirmar (lncustoant/lncustonvo/lnvendaant/lnvendanvo). No
    * migrado quem decide e o BO, entao o Form sincroniza ANTES de
    * confirmar - sem isso a edicao de Venda Novo/Markup ficaria so na tela
    * e a comparacao "preco mudou?" do Confirmar nunca a veria.
    *
    * getDPro3s NAO eh lido de volta: no legado o campo nao tem Valid nem
    * ControlSource e a Descricao Completa so EXIBE o DPro3s da
    * materia-prima da linha corrente. Ler o EditBox aqui inventaria uma
    * entrada de dados que o legado nao tem.
    *
    * FUNCTION, nao PROCEDURE: o retorno eh o que permite ao Confirmar
    * ABORTAR a gravacao se a transferencia falhar. Sem isso, um erro aqui
    * cairia no CATCH e o Confirmar seguiria gravando com os valores
    * ANTIGOS do BO, em silencio.
    *
    * PROTECTED EXPLICITO pelo mesmo motivo de BOParaForm: FormBase.prg
    * declara "PROTECTED PROCEDURE FormParaBO" (linha 285) e a subclasse nao
    * alarga o escopo. Acionado so por THIS., aqui do BtnConfirmarClick.
    *==========================================================================
    PROTECTED FUNCTION FormParaBO()
        LOCAL loc_oCnt, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_oCnt = THIS.cnt_4c_Container1

            THIS.this_oBusinessObject.this_nPcus          = loc_oCnt.txt_4c_Pcus.Value
            THIS.this_oBusinessObject.this_nPcusn         = loc_oCnt.txt_4c_Pcusn.Value
            THIS.this_oBusinessObject.this_nPvensAnterior = loc_oCnt.txt_4c_Pvens.Value
            THIS.this_oBusinessObject.this_nPvensn        = loc_oCnt.txt_4c_Pvensn.Value
            THIS.this_oBusinessObject.this_nMkp           = loc_oCnt.txt_4c_Mkp.Value

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Ler os Campos da Tela")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * MkpGotFocus - getmkp.GotFocus do legado ("This.Tag = Str(This.Value,
    * 12, 6)"): guarda o valor de entrada para o LostFocus saber se o
    * usuario realmente mudou o Markup.
    *
    * O valor fica em this_cTagMkp (BO) e nao na .Tag do controle - Tag de
    * TextBox so aceita Character e o BO ja declara a property com esse
    * proposito. PUBLIC - BINDEVENT exige (regra #3).
    *==========================================================================
    PROCEDURE MkpGotFocus()
        THIS.this_oBusinessObject.this_cTagMkp = ;
            STR(THIS.cnt_4c_Container1.txt_4c_Mkp.Value, 12, 6)
    ENDPROC

    *==========================================================================
    * MkpLostFocus - getmkp.Valid do legado, TRANSCRITO:
    *
    *   If this.value > 0 and This.Tag <> Str(This.Value, 12, 6)
    *       thisform.container1.getPVensn.Value = thisform.container1.getpcusn.Value * this.value
    *       thisform.container1.getPVensn.Refresh()
    *   EndIf
    *
    * Markup aplicado sobre o CUSTO NOVO (getpcusn), nunca sobre o custo
    * anterior nem sobre a venda - formula de negocio, transcrita e nao
    * reescrita (regra #17). As duas condicoes do IF fazem parte da regra:
    * sem "> 0" um Markup zerado zeraria a venda, e sem a comparacao com o
    * Tag o simples passar pelo campo sobrescreveria a Venda Novo que o
    * calculo de preco acabou de definir.
    *
    * Fecha sincronizando o BO (fonte unica) para que o Confirmar veja os
    * dois valores novos.
    *==========================================================================
    PROCEDURE MkpLostFocus()
        LOCAL loc_oCnt, loc_nMkp, loc_oErro

        TRY
            loc_oCnt = THIS.cnt_4c_Container1
            loc_nMkp = loc_oCnt.txt_4c_Mkp.Value

            IF loc_nMkp > 0 AND THIS.this_oBusinessObject.this_cTagMkp != STR(loc_nMkp, 12, 6)
                loc_oCnt.txt_4c_Pvensn.Value = loc_oCnt.txt_4c_Pcusn.Value * loc_nMkp
                loc_oCnt.txt_4c_Pvensn.Refresh()

                THIS.this_oBusinessObject.this_nPvensn = loc_oCnt.txt_4c_Pvensn.Value
                THIS.this_oBusinessObject.this_nMkp    = loc_nMkp
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Calcular Markup")
        ENDTRY
    ENDPROC

    *==========================================================================
    * CarregarCatalogosLookup - Popula os tres cursores usados pelos
    * lookups de Material da grade (Fase 6): cursor_4c_MtPrima (catalogo
    * de materia-prima), cursor_4c_SubCompo (substituicoes JA cadastradas
    * para o produto) e cursor_4c_CompoOrig (composicao original do
    * produto). Os tres so dependem de this_cCpros + gnConnHandle - podem
    * ser carregados independente da integracao com o form PAI real
    * (Fase 7-8).
    *==========================================================================
    PROTECTED PROCEDURE CarregarCatalogosLookup()
        LOCAL loc_oErro

        TRY
            IF !THIS.EmModoSemBanco()
                THIS.this_oBusinessObject.CarregarCatalogoMateriaPrima()
                THIS.this_oBusinessObject.CarregarSubstitutosCadastrados()
                THIS.this_oBusinessObject.CarregarComposicaoOriginal()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Cat" + CHR(225) + "logo de Materiais")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ConfigurarDescricaoCompleta - Say15 ("Descricao Completa :") +
    * getDPro3s (lbl_4c_Label15/obj_4c_GetDPro3s, mapeamento.json), FILHOS
    * DIRETOS do form (Parent = SIGSUBCP no dump, nao do Container1).
    * Valores EXATOS do dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.Say15 e
    * SIGSUBCP.getDPro3s). getDPro3s eh populado por GradeAfterRowColChange
    * (Fase 6) - nunca ligado por ControlSource, igual ao legado
    * ("thisform.getDPro3s.Value = crMtPrima.DPro3s" no AfterRowColChange).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarDescricaoCompleta()
        THIS.AddObject("lbl_4c_Label15", "Label")
        WITH THIS.lbl_4c_Label15
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o Completa :"
            .Top       = 573
            .Left      = 36
            .Width     = 120
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("obj_4c_GetDPro3s", "EditBox")
        WITH THIS.obj_4c_GetDPro3s
            .FontName      = "Verdana"
            .FontSize      = 8
            .Top           = 570
            .Left          = 158
            .Width         = 774
            .Height        = 22
            .SpecialEffect = 1
            .NullDisplay   = "  "
            .Value         = ""
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarLookupsGrade - instala os lookups das colunas Material
    * (Column1/mats), Descricao (Column2/dpros) e Moeda (Column7/moeds) da
    * grade de composicao (Fase 6), com Column.AddObject + CurrentControl +
    * Sparse = .F. (regra #18 do CLAUDE.md - BINDEVENT em Valid de
    * Column.Text1 nao eh confiavel).
    *
    * Column1.Text1.MaxLength = 10 do dump e transcrito para o controle
    * novo (txt_4c_Material); Column2 nao declara MaxLength no dump.
    *
    * GradeAfterRowColChange (DPro3s) e ligado por BINDEVENT no Grid - uso
    * CORRETO de AfterRowColChange (carrega detalhe da linha corrente, sem
    * filtro de coluna - regra #46).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarLookupsGrade()
        LOCAL loc_oGrid
        loc_oGrid = THIS.grd_4c_Dados

        loc_oGrid.Column1.AddObject("txt_4c_Material", "TextBoxMaterialSubCp_4c")
        loc_oGrid.Column1.txt_4c_Material.this_cPapel = "COD"
        loc_oGrid.Column1.txt_4c_Material.MaxLength   = 10
        loc_oGrid.Column1.CurrentControl              = "txt_4c_Material"
        loc_oGrid.Column1.Sparse                      = .F.

        loc_oGrid.Column2.AddObject("txt_4c_Descricao", "TextBoxMaterialSubCp_4c")
        loc_oGrid.Column2.txt_4c_Descricao.this_cPapel = "DESC"
        loc_oGrid.Column2.CurrentControl               = "txt_4c_Descricao"
        loc_oGrid.Column2.Sparse                       = .F.

        *-- Moeda (SigCdMoe CMoes/DMoes) - reusa a classe generica do
        *-- catalogo (classes\textboxgridlookup.PRG), ja ligada por
        *-- ControlSource a cursor_4c_Compo.moeds (ConfigurarGrid, Fase 4).
        loc_oGrid.Column7.AddObject("txt_4c_Moeda", "TextBoxGridMoedas")
        loc_oGrid.Column7.CurrentControl = "txt_4c_Moeda"
        loc_oGrid.Column7.Sparse         = .F.

        *-- ReadOnly da coluna DEPOIS do ReadOnly do Grid (regra #18) - as
        *-- tres colunas sao editaveis no legado (nenhuma declara When .F.).
        loc_oGrid.Column1.ReadOnly = .F.
        loc_oGrid.Column2.ReadOnly = .F.
        loc_oGrid.Column7.ReadOnly = .F.

        BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GradeAfterRowColChange")
    ENDPROC

    *==========================================================================
    * GradeAfterRowColChange - grdCompo.AfterRowColChange do legado
    * (Seek(LocalCompo.mats,'CrMtPrima','cpros') -> getDPro3s.Value =
    * crMtPrima.DPro3s), TRANSCRITO. Uso correto de AfterRowColChange:
    * carrega o detalhe da linha CORRENTE, sem filtro de coluna (regra #46
    * do CLAUDE.md) - "ThisForm.AntCPro = This.Value" do legado NAO entra
    * aqui porque duplicaria o snapshot ja feito por
    * GuardarMaterialAnteriorGrade (When da propria celula Material).
    *==========================================================================
    PROCEDURE GradeAfterRowColChange(par_nColIndex)
        LOCAL loc_cCursor, loc_cCursorMp, loc_oErro

        TRY
            loc_cCursor   = THIS.this_oBusinessObject.this_cCursorCompo
            loc_cCursorMp = THIS.this_oBusinessObject.this_cCursorMtPrima

            IF USED(loc_cCursor) AND USED(loc_cCursorMp) AND !EOF(loc_cCursor)
                IF SEEK(PADR(ALLTRIM(NVL(EVALUATE(loc_cCursor + ".mats"), "")), 14), ;
                        loc_cCursorMp, THIS.this_oBusinessObject.this_cTagCpros)
                    THIS.this_oBusinessObject.this_cDPro3s = ;
                        TratarNulo(EVALUATE(loc_cCursorMp + ".dpro3s"), "")
                    THIS.obj_4c_GetDPro3s.Value = THIS.this_oBusinessObject.this_cDPro3s
                ENDIF
            ENDIF

            *-- "Return !Eof('LocalCompo')" - o When do btnCadPro eh
            *-- reavaliado pelo VFP a cada mudanca de linha; sem When em
            *-- CommandButton criado por AddObject, o equivalente eh
            *-- reaplicar o funil aqui.
            THIS.AjustarBotoesPorModo()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Descri" + CHR(231) + CHR(227) + "o")
        ENDTRY
    ENDPROC

    *==========================================================================
    * GuardarMaterialAnteriorGrade - snapshot do valor ao ENTRAR na celula
    * de Material/Descricao, equivalente ao Column1.Text1.When
    * ("Thisform.antcpro = Padr(this.Value,14)") e ao Column2.Text1.GotFocus
    * ("This.Tag = This.Value") do legado - guardado no BO (this_cAntCPro/
    * this_cAntDesc) em vez da .Tag do controle, porque o Valid de ambas as
    * colunas precisa comparar com o valor de SAIDA.
    *==========================================================================
    PROCEDURE GuardarMaterialAnteriorGrade(par_oTxt)
        IF par_oTxt.this_cPapel == "COD"
            THIS.this_oBusinessObject.this_cAntCPro = PADR(ALLTRIM(NVL(par_oTxt.Value, "")), 14)
        ELSE
            THIS.this_oBusinessObject.this_cAntDesc = ALLTRIM(NVL(par_oTxt.Value, ""))
        ENDIF
    ENDPROC

    *==========================================================================
    * ValidarMaterialGradeExec - Column1.Text1.Valid / Column2.Text1.Valid
    * do legado: so age quando o valor da celula MUDOU desde que o usuario
    * entrou nela (Padr(antcpro,14) # Padr(this.Value,14) para a coluna de
    * codigo, this.Tag <> this.Value para a de descricao).
    *==========================================================================
    PROCEDURE ValidarMaterialGradeExec(par_cPapel, par_oTxt)
        LOCAL loc_cCursor, loc_cValor, loc_lMudou, loc_oErro

        TRY
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
            loc_cValor  = ALLTRIM(NVL(par_oTxt.Value, ""))

            IF EMPTY(loc_cValor) OR !USED(loc_cCursor) OR EOF(loc_cCursor)
                RETURN .T.
            ENDIF

            IF par_cPapel == "COD"
                loc_lMudou = (PADR(THIS.this_oBusinessObject.this_cAntCPro, 14) != PADR(loc_cValor, 14))
            ELSE
                loc_lMudou = (THIS.this_oBusinessObject.this_cAntDesc != loc_cValor)
            ENDIF

            IF loc_lMudou
                THIS.ResolverMaterialGrade(par_cPapel, par_oTxt, loc_cValor)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Validar Material")
        ENDTRY

        RETURN .T.
    ENDPROC

    *==========================================================================
    * AbrirLookupMaterialGrade - F4/F5 na celula de Material/Descricao:
    * abre o mesmo lookup do Valid, mas incondicionalmente (afordancia do
    * sistema novo - regra #47 do CLAUDE.md).
    *==========================================================================
    PROCEDURE AbrirLookupMaterialGrade(par_cPapel, par_oTxt)
        LOCAL loc_oErro

        TRY
            THIS.ResolverMaterialGrade(par_cPapel, par_oTxt, ALLTRIM(NVL(par_oTxt.Value, "")))
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Abrir Busca de Material")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ResolverMaterialGrade - corpo comum do Valid (so quando o valor
    * mudou) e do F4/F5 (sempre). Decide o universo pela MESMA condicao do
    * legado - matsubs preenchido na linha corrente restringe a pesquisa
    * aos substitutos cadastrados (TmpSub); vazio, pesquisa no catalogo
    * INTEIRO de materia-prima (CrMtPrima) - e aplica o "Composicao
    * Invalida" so no caminho do catalogo, como o dump.
    *==========================================================================
    PROCEDURE ResolverMaterialGrade(par_cPapel, par_oTxt, par_cValor)
        LOCAL loc_cCursor, loc_cCursorMp, loc_cMatsubs, loc_lAchou

        loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

        IF !USED(loc_cCursor) OR EOF(loc_cCursor)
            RETURN
        ENDIF

        loc_cMatsubs = ALLTRIM(NVL(EVALUATE(loc_cCursor + ".matsubs"), ""))

        IF !EMPTY(loc_cMatsubs)
            IF !THIS.this_oBusinessObject.MontarUniversoSubstitutos(loc_cMatsubs)
                RETURN
            ENDIF

            loc_lAchou = THIS.LocalizarOuEscolherSubstituto(par_cPapel, par_cValor, "Substituir por")

            IF loc_lAchou
                THIS.AplicarMaterialResolvido(par_cPapel, par_oTxt, .T.)
            ENDIF
        ELSE
            loc_lAchou = THIS.LocalizarOuEscolherMateriaPrima(par_cPapel, par_cValor)

            IF loc_lAchou
                loc_cCursorMp = THIS.this_oBusinessObject.this_cCursorMtPrima

                IF EVALUATE(loc_cCursorMp + ".CPros") == THIS.this_oBusinessObject.this_cCpros
                    MsgAviso(THIS.this_oBusinessObject.this_cMsgCompoInvalida, ;
                        "Aten" + CHR(231) + CHR(227) + "o")
                    par_oTxt.Value = ""
                    RETURN
                ENDIF

                THIS.AplicarMaterialResolvido(par_cPapel, par_oTxt, .F.)
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AplicarMaterialResolvido - copia os campos da linha escolhida
    * (cursor_4c_Substituto ou cursor_4c_MtPrima, conforme
    * par_lDeSubstituto) para a linha corrente da grade. TRANSCRITO par a
    * par do dump: Column1 (COD) grava CuniPs/Pvens tambem; Column2 (DESC)
    * NAO grava esses dois campos - os REPLACE do legado divergem
    * exatamente nisso entre as duas colunas.
    *==========================================================================
    PROCEDURE AplicarMaterialResolvido(par_cPapel, par_oTxt, par_lDeSubstituto)
        LOCAL loc_cCursor, loc_cOrigem, loc_cCpros, loc_cDpros, loc_cUnicompos, ;
            loc_cMoeds, loc_nPcuss, loc_cUniPs, loc_nPvens

        loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
        loc_cUniPs  = ""
        loc_nPvens  = 0

        IF par_lDeSubstituto
            loc_cOrigem    = THIS.this_oBusinessObject.this_cCursorSubstituto
            loc_cCpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".mats"))
            loc_cUnicompos = ALLTRIM(EVALUATE(loc_cOrigem + ".unicompos"))
            loc_nPcuss     = EVALUATE(loc_cOrigem + ".pcompos")
            loc_cDpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".dcompos"))
            loc_cMoeds     = ALLTRIM(EVALUATE(loc_cOrigem + ".moeds"))

            IF par_cPapel == "COD"
                loc_cUniPs = ALLTRIM(EVALUATE(loc_cOrigem + ".CuniPs"))
                IF SEEK(PADR(loc_cCpros, 14), THIS.this_oBusinessObject.this_cCursorMtPrima, ;
                        THIS.this_oBusinessObject.this_cTagCpros)
                    loc_nPvens = EVALUATE(THIS.this_oBusinessObject.this_cCursorMtPrima + ".pvens")
                ENDIF
            ENDIF
        ELSE
            loc_cOrigem    = THIS.this_oBusinessObject.this_cCursorMtPrima
            loc_cCpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".CPros"))
            loc_cUnicompos = ALLTRIM(EVALUATE(loc_cOrigem + ".cunis"))
            loc_nPcuss     = EVALUATE(loc_cOrigem + ".Pcuss")
            loc_cDpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".DPros"))
            loc_cMoeds     = ALLTRIM(EVALUATE(loc_cOrigem + ".moevs"))

            IF par_cPapel == "COD"
                loc_cUniPs = ALLTRIM(EVALUATE(loc_cOrigem + ".CuniPs"))
                loc_nPvens = EVALUATE(loc_cOrigem + ".pvens")
            ENDIF
        ENDIF

        par_oTxt.Value = IIF(par_cPapel == "COD", loc_cCpros, loc_cDpros)

        SELECT (loc_cCursor)

        IF par_cPapel == "COD"
            REPLACE mats WITH loc_cCpros, ;
                    unicompos WITH loc_cUnicompos, ;
                    CuniPs WITH loc_cUniPs, ;
                    dpros WITH loc_cDpros, ;
                    moeds WITH loc_cMoeds, ;
                    pcuss WITH loc_nPcuss, ;
                    pvens WITH loc_nPvens, ;
                    totascus WITH VAL(STR(IIF(chkinstalas = 2, pesos, qtds) * loc_nPcuss, 12, 4))
        ELSE
            REPLACE mats WITH loc_cCpros, ;
                    unicompos WITH loc_cUnicompos, ;
                    dpros WITH loc_cDpros, ;
                    moeds WITH loc_cMoeds, ;
                    pcuss WITH loc_nPcuss, ;
                    totascus WITH VAL(STR(IIF(chkinstalas = 2, pesos, qtds) * loc_nPcuss, 12, 4))
        ENDIF

        *-- thisform.antcpro do legado eh ATUALIZADO pelas DUAS colunas
        *-- (Column1.Text1.Valid grava this.Value, Column2.Text1.Valid
        *-- grava lcCpros) - o codigo resolvido eh sempre o mais recente,
        *-- independente de qual coluna disparou a resolucao.
        THIS.this_oBusinessObject.this_cAntCPro = PADR(loc_cCpros, 14)

        IF par_cPapel == "DESC"
            THIS.this_oBusinessObject.this_cAntDesc = loc_cDpros
        ENDIF

        *-- thisform.calccusto() do legado fica para a Fase 7-8 (CalcPreco/
        *-- CalcCusto/TotalPlan ainda nao integrados - ver cabecalho do
        *-- arquivo).
        THIS.grd_4c_Dados.Refresh()
    ENDPROC

    *==========================================================================
    * LocalizarOuEscolherSubstituto - pesquisa cursor_4c_Substituto (TmpSub)
    * pela tag de COD (mats) ou DESC (dcompos), com Set Near On/Seek IGUAL
    * ao legado; so abre o picker quando o Seek falha. Picker com
    * FormBuscaAuxiliar Pattern A (cursor LOCAL ja populado - .DefinirCursor
    * + .Mostrar(), nao o Init com parametros de SQL Server).
    *==========================================================================
    PROCEDURE LocalizarOuEscolherSubstituto(par_cPapel, par_cValor, par_cTitulo)
        LOCAL loc_cCursor, loc_cTag, loc_lAchou, loc_oBusca

        loc_cCursor = THIS.this_oBusinessObject.this_cCursorSubstituto
        loc_lAchou  = .F.

        IF !USED(loc_cCursor)
            RETURN .F.
        ENDIF

        loc_cTag = IIF(par_cPapel == "COD", THIS.this_oBusinessObject.this_cTagMats, ;
            THIS.this_oBusinessObject.this_cTagDcompos)

        SET NEAR ON

        IF SEEK(par_cValor, loc_cCursor, loc_cTag)
            loc_lAchou = .T.
        ELSE
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
            loc_oBusca.DefinirCursor(loc_cCursor, "mats", "dcompos", par_cTitulo)
            IF loc_oBusca.Mostrar()
                loc_lAchou = .T.
            ENDIF
            loc_oBusca.Release()
        ENDIF

        SET NEAR OFF

        RETURN loc_lAchou
    ENDPROC

    *==========================================================================
    * LocalizarOuEscolherMateriaPrima - pesquisa cursor_4c_MtPrima pela tag
    * de COD (CPros) ou DESC (DPros), mesmo padrao de
    * LocalizarOuEscolherSubstituto, titulo "Materia-Prima" do legado.
    *==========================================================================
    PROCEDURE LocalizarOuEscolherMateriaPrima(par_cPapel, par_cValor)
        LOCAL loc_cCursor, loc_cTag, loc_lAchou, loc_oBusca

        loc_cCursor = THIS.this_oBusinessObject.this_cCursorMtPrima
        loc_lAchou  = .F.

        IF !USED(loc_cCursor)
            RETURN .F.
        ENDIF

        loc_cTag = IIF(par_cPapel == "COD", THIS.this_oBusinessObject.this_cTagCpros, ;
            THIS.this_oBusinessObject.this_cTagDpros)

        SET NEAR ON

        IF SEEK(par_cValor, loc_cCursor, loc_cTag)
            loc_lAchou = .T.
        ELSE
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
            loc_oBusca.DefinirCursor(loc_cCursor, "CPros", "DPros", "Mat" + CHR(233) + "ria-Prima")
            IF loc_oBusca.Mostrar()
                loc_lAchou = .T.
            ENDIF
            loc_oBusca.Release()
        ENDIF

        SET NEAR OFF

        RETURN loc_lAchou
    ENDPROC

    *==========================================================================
    * EmModoSemBanco - FONTE UNICA da pergunta "esta tela pode consultar o
    * SQL Server agora?". Devolve .T. nos dois modos em que o projeto roda
    * sem conexao:
    *
    *   gb_4c_ValidandoUI - ValidarUIFidelity instancia o form so para medir
    *                       o layout e define gnConnHandle = -1
    *   gb_4c_ModoTeste   - TesteAutomatico define gnConnHandle = 0 de
    *                       proposito (SQLSTRINGCONNECT bloquearia 300s pelo
    *                       timeout TCP) e espera que os forms pulem as
    *                       consultas por esta flag, nunca por checagem de
    *                       handle
    *
    * Existe para que os tres pontos que consultam o banco (catalogos de
    * lookup, produto-pai e carga da grade) usem o MESMO criterio: duas
    * copias da condicao divergiriam no primeiro ajuste, e a tela passaria a
    * consultar em um caminho e nao no outro.
    *
    * O que NAO entra aqui: gatear a CRIACAO do BO por gnConnHandle > 0 -
    * isso faria o InicializarForm devolver .F. e o teste de Instanciacao
    * reprovar sempre, porque o handle zero eh sentinela do harness e nao
    * sinal de servidor inacessivel.
    *==========================================================================
    FUNCTION EmModoSemBanco()
        RETURN (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
               (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
    ENDFUNC

    *==========================================================================
    * CarregarLista - FUNIL UNICO de carga da grade de composicao
    * (grdCompo/grd_4c_Dados). Reproduz, nesta ordem, o trecho final do Init
    * legado:
    *
    *   <monta LocalCompo pelos dois caminhos>   -> BO.CarregarComposicaoDoItem
    *   Select LocalCompo
    *   Go top
    *   thisform.grdCompo.RecordSource = [LocalCompo]
    *   thisform.grdCompo.columnN.ControlSource = [LocalCompo.<col>]   (10x)
    *   If !thisform.container1.Visible -> column4/column6 Width=0+Enabled=.f.
    *   thisform.Refresh()
    *   thisform.grdCompo.column1.SetFocus()
    *
    * Por que FUNIL e nao codigo solto no Init: popular um cursor NAO repinta
    * a grade ligada a ele (regra #21a), e a tela tem tres caminhos que
    * mexem nas linhas (abertura, Inserir Item e Excluir Item). Com o
    * reposicionamento e o Refresh em UM lugar, nenhum caminho pode
    * esquece-los - a grade ficaria visualmente vazia com o cursor cheio, e
    * o sintoma ("a tela nao traz dados") mandaria o diagnostico para
    * SQL/permissao.
    *
    * O rebind das 10 colunas NAO eh repetido aqui: ConfigurarGrid ja fez o
    * bind e a carga entra por ZAP + APPEND FROM DBF() no MESMO alias
    * (BO.CarregarComposicaoDoItem), que preserva RecordSource,
    * ControlSource e - o que mais importa - o CurrentControl das colunas
    * 1/2/7, onde moram os TextBox de lookup instalados por
    * ConfigurarLookupsGrade. Reatribuir RecordSource aqui, como o legado
    * faz, destruiria esses tres controles (mexer no bind recria os objetos
    * Column) e tambem zeraria a Width de cada coluna.
    *
    * PUBLIC - chamado por InicializarForm e pelos handlers de linha
    * (regra #51; o harness de teste tambem o chama de fora).
    *==========================================================================
    FUNCTION CarregarLista()
        LOCAL loc_cCursor, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_lSucesso = THIS.this_oBusinessObject.CarregarComposicaoDoItem()

                loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

                *-- "Select LocalCompo / Go top" + repaint. O cursor nao
                *-- repinta a grade sozinho (regra #21a).
                IF USED(loc_cCursor)
                    SELECT (loc_cCursor)
                    GO TOP
                ENDIF

                *-- Largura/Enabled das colunas de custo e Visible do painel:
                *-- dependem do acesso "CUSCOMPO", apurado em
                *-- ResolverPermissoes. Reaplicado aqui porque o Refresh da
                *-- grade vem logo depois.
                THIS.HabilitarCampos(THIS.this_oBusinessObject.this_lPermiteEditarGrade)

                THIS.grd_4c_Dados.Refresh()

                *-- "Return !Eof('LocalCompo')" - o When do btnCadPro muda
                *-- junto com a linha corrente.
                THIS.AjustarBotoesPorModo()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro ao Carregar a Composi" + CHR(231) + CHR(227) + "o")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * AjustarBotoesPorModo - FUNIL UNICO que aplica nos botoes as permissoes
    * que o BO apurou (ResolverPermissoes) mais o estado da linha corrente
    * (AtualizarLinhaCorrente). Equivale aos Enabled do Init legado e aos
    * dois When:
    *
    *   cmdgSubCp.When  -> Inlist(ThisForm.pcEscolha,'INSERIR','ALTERAR')
    *   btnConfirmar.Enabled = InList(ParentForm.Op_Escolha,'INSERIR','ALTERAR')
    *   btnCadPro.Enabled    = InList(CadProds,1,3,4,5) And
    *                          fChecaAcesso('SIGCDPRO','INSERIR') And
    *                          InList(Op_Escolha,'INSERIR','ALTERAR')
    *   btnCadPro.When  -> Return !Eof('LocalCompo')
    *
    * O When do legado eh reavaliado CONTINUAMENTE pelo VFP; no migrado nao
    * existe When em CommandButton/CommandGroup criado por AddObject, entao
    * o equivalente eh reaplicar este funil em CADA caminho que muda modo ou
    * linha corrente: abertura, carga da grade, Inserir Item, Excluir Item e
    * mudanca de linha na grade. Quem desabilita tem de reabilitar pelo
    * mesmo funil (regra #40) - caminho de volta que nao o chama deixa
    * botao cinza sem erro e sem log.
    *
    * As permissoes sao LIDAS do BO, nunca recalculadas aqui: duas copias do
    * criterio divergiriam no primeiro ajuste de regra.
    *
    * PUBLIC - chamado pelos handlers e pelo harness de teste (regra #51).
    *==========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oBO, loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_oBO = THIS.this_oBusinessObject

                *-- "Return !Eof('LocalCompo')" do When do btnCadPro.
                loc_oBO.AtualizarLinhaCorrente()

                *-- cmdgSubCp (Inserir/Excluir Item da grade).
                IF PEMSTATUS(THIS, "obj_4c_CmdgSubCp", 5)
                    THIS.obj_4c_CmdgSubCp.Enabled = loc_oBO.this_lPermiteEditarGrade
                ENDIF

                *-- cntBotoes: Buttons(1) = Salvar, Buttons(2) = Cancelar. O
                *-- Cancelar NUNCA eh desabilitado - ele eh a unica saida da
                *-- tela (Cancel = .T., "[Esc] Sair Sem Gravar os Dados"), e
                *-- o legado nao mexe no Enabled dele.
                IF PEMSTATUS(THIS, "obj_4c_CntBotoes", 5)
                    THIS.obj_4c_CntBotoes.Buttons(1).Enabled = loc_oBO.this_lPermiteConfirmar
                    THIS.obj_4c_CntBotoes.Buttons(2).Enabled = .T.
                ENDIF

                *-- btnCadPro: as tres condicoes do Init (ja compostas em
                *-- this_lPermiteCadPro) E o When (!Eof) - o legado exige as
                *-- duas coisas, em pontos diferentes do SCX.
                IF PEMSTATUS(THIS, "cmd_4c_BtnCadPro", 5)
                    THIS.cmd_4c_BtnCadPro.Enabled = loc_oBO.this_lPermiteCadPro AND ;
                        loc_oBO.this_lTemLinhaCorrente
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Ajustar os Bot" + CHR(245) + "es")
        ENDTRY
    ENDPROC

    *==========================================================================
    * HabilitarCampos - FUNIL UNICO de edicao dos CAMPOS (grade e painel de
    * preco). Reune os dois trechos do legado que decidem o que o usuario
    * pode ver e tocar:
    *
    *   1) If !thisform.container1.Visible
    *          thisform.grdCompo.column4.Width = 0
    *          thisform.grdCompo.column4.Enabled = .f.
    *          thisform.grdCompo.column6.Width = 0
    *          thisform.grdCompo.column6.Enabled = .f.
    *      EndIf
    *      ... com container1.Visible = fChecaAcesso(<nDopes>, "CUSCOMPO")
    *
    *   2) as colunas que o legado declara "When -> Return .f." (Un, Total,
    *      Mat. Substituido, Un) permanecem somente-leitura em QUALQUER modo
    *
    * par_lHabilitar vem do modo (this_lPermiteEditarGrade): em VISUALIZAR /
    * PROCURAR / EXCLUIR o legado nao libera a grade, porque o When do
    * cmdgSubCp fecha a insercao e a remocao de linha.
    *
    * Column.ReadOnly SEMPRE DEPOIS de Grid.ReadOnly - o do grid propaga
    * para as colunas e sobrescreve (regra #18). Por isso as duas coisas
    * ficam neste metodo, nesta ordem, e nao espalhadas.
    *
    * As larguras das colunas de custo sao restauradas a partir das
    * properties do BO (this_nLarguraColValor/this_nLarguraColTotal), nao de
    * literais repetidos: ocultar eh Width = 0, e sem guardar o valor
    * original nao haveria como reexibir quando o acesso existe.
    *
    * PUBLIC - chamado por InicializarForm, CarregarLista e pelo harness de
    * teste (regra #51).
    *==========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHab, loc_lVeCusto, loc_oGrid, loc_oCnt, loc_oBO, loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_oBO = THIS.this_oBusinessObject

                loc_lHab = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, ;
                    loc_oBO.this_lPermiteEditarGrade)

                loc_lVeCusto = loc_oBO.this_lPermiteVerCusto

                *-- Painel de preco: Visible do Container1 inteiro
                *-- (fChecaAcesso "CUSCOMPO"). Os dois campos editaveis do
                *-- legado (Venda Novo e Markup) seguem o modo; os tres
                *-- "Anterior"/"Novo" de custo sao ReadOnly no SCX e
                *-- continuam assim.
                loc_oCnt = THIS.cnt_4c_Container1
                loc_oCnt.Visible = loc_lVeCusto

                loc_oCnt.txt_4c_Pvensn.ReadOnly = !loc_lHab
                loc_oCnt.txt_4c_Mkp.ReadOnly    = !loc_lHab

                *-- Grade: o Grid primeiro, as colunas DEPOIS (regra #18).
                loc_oGrid = THIS.grd_4c_Dados
                loc_oGrid.ReadOnly = !loc_lHab

                *-- Colunas editaveis do legado (Material, Descricao, Valor,
                *-- Qtde, Moeda, Peso) - nenhuma declara "When -> .f.".
                loc_oGrid.Column1.ReadOnly = !loc_lHab
                loc_oGrid.Column2.ReadOnly = !loc_lHab
                loc_oGrid.Column5.ReadOnly = !loc_lHab
                loc_oGrid.Column7.ReadOnly = !loc_lHab
                loc_oGrid.Column9.ReadOnly = !loc_lHab

                *-- Colunas com "When -> Return .f." no dump: somente-leitura
                *-- em QUALQUER modo, inclusive INSERIR/ALTERAR.
                loc_oGrid.Column3.ReadOnly  = .T.
                loc_oGrid.Column6.ReadOnly  = .T.
                loc_oGrid.Column8.ReadOnly  = .T.
                loc_oGrid.Column10.ReadOnly = .T.

                *-- "If !container1.Visible -> column4/column6 Width=0 e
                *-- Enabled=.f." do Init legado. Valor (4) e Total (6) sao as
                *-- duas colunas de CUSTO da grade - seguem a MESMA flag do
                *-- painel, nunca um criterio proprio.
                IF loc_lVeCusto
                    loc_oGrid.Column4.Width   = loc_oBO.this_nLarguraColValor
                    loc_oGrid.Column4.Enabled = .T.
                    loc_oGrid.Column6.Width   = loc_oBO.this_nLarguraColTotal
                    loc_oGrid.Column6.Enabled = .T.

                    *-- Valor eh editavel no legado (nao tem When .f.);
                    *-- Total eh calculado e segue somente-leitura.
                    loc_oGrid.Column4.ReadOnly = !loc_lHab
                ELSE
                    loc_oGrid.Column4.Width   = 0
                    loc_oGrid.Column4.Enabled = .F.
                    loc_oGrid.Column6.Width   = 0
                    loc_oGrid.Column6.Enabled = .F.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Habilitar os Campos")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnCancelarClick - Buttons(2) de cntBotoes: no SCX o OBJETO chama-se
    * btnSair, mas a Caption eh "\<Cancelar", o ToolTipText eh "[Esc] Sair
    * Sem Gravar os Dados" e Cancel = .T. - eh o botao de ABANDONO da tela,
    * e o handler leva o nome da ACAO, nao o do objeto legado.
    *
    * Click do legado: "thisform.ParentForm.Enabled = .t. / thisform.Release()".
    * A reabilitacao do pai ja esta em Destroy() (chamado pelo Release) -
    * aqui so o Release().
    *
    * Nada eh desfeito nem perguntado: o legado abandona direto, e o que o
    * usuario mexeu vivia apenas no cursor LOCAL da grade (cursor_4c_Compo),
    * que morre com o form. O cursor do PAI (CrSigSubMv) so eh tocado pelo
    * Confirmar - por isso cancelar NAO precisa reverter nada.
    *==========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * BtnConfirmarClick - btnConfirmar.Click do legado: apaga as linhas do
    * item no cursor do PAI (CrSigSubMv), relanca uma por LocalCompo (aqui
    * cursor_4c_Compo) com a MESMA formula de lcOpe/lcepn (chave
    * POSICIONAL - regra #42), pergunta "Atualiza preco?" (MsgConfirma,
    * regra #7) nas mesmas tres condicoes, e devolve o controle ao pai
    * (calc_valite + Release).
    *
    * Os cursores do PAI (CrSigSubMv/crTpmMvItn/TprMvCab/crSigCdOpe) so
    * existem quando o chamador real for integrado (Fase 7-8) - por isso
    * o guard USED() antes de agir; sem eles, avisa em vez de estourar.
    *==========================================================================
    PROCEDURE BtnConfirmarClick()
        LOCAL loc_cCursor, loc_cCursorMvPai, loc_cCursorItemPai, loc_cCursorCabPai, ;
            loc_cCursorOpePai, loc_cCursorGradePai, loc_cOpe, loc_cEpn, ;
            loc_nCustoAnt, loc_nCustoNvo, loc_nVendaAnt, loc_nVendaNvo, ;
            loc_lPerguntaPreco, loc_lProsseguir, loc_oErro

        TRY
            *-- O legado le os quatro precos DIRETO dos controles aqui
            *-- (lncustoant/lncustonvo/lnvendaant/lnvendanvo). Sincroniza o
            *-- BO antes, para a comparacao "preco mudou?" abaixo ver o que
            *-- o usuario digitou em Venda Novo / Markup (Fase 5).
            *--
            *-- A gravacao so prossegue se a transferencia DEU CERTO: com ela
            *-- falhando, o Confirmar gravaria com os valores ANTIGOS do BO e
            *-- a pergunta "Atualiza preco?" nunca apareceria - em silencio.
            loc_lProsseguir = THIS.FormParaBO()

            loc_cCursor        = THIS.this_oBusinessObject.this_cCursorCompo
            loc_cCursorMvPai   = THIS.this_oBusinessObject.this_cCursorSubMvPai
            loc_cCursorItemPai = THIS.this_oBusinessObject.this_cCursorItemMvPai
            loc_cCursorCabPai  = THIS.this_oBusinessObject.this_cCursorCabMvPai
            loc_cCursorOpePai  = THIS.this_oBusinessObject.this_cCursorOperacaoPai
            loc_cCursorGradePai = THIS.this_oBusinessObject.this_cCursorGradePai

            IF loc_lProsseguir AND USED(loc_cCursor) AND USED(loc_cCursorMvPai) ;
                    AND USED(loc_cCursorItemPai) ;
                    AND USED(loc_cCursorCabPai) AND USED(loc_cCursorOpePai)

                SELECT (loc_cCursorMvPai)
                DELETE FOR cItem2 = THIS.this_oBusinessObject.this_nCitem ;
                    AND cpros = THIS.this_oBusinessObject.this_cCpros

                SELECT (loc_cCursorOpePai)
                loc_cOpe = IIF(Opers = THIS.this_oBusinessObject.this_nOperEntrada, ;
                        THIS.this_oBusinessObject.this_cOperEntrada, ;
                    IIF(Opers = THIS.this_oBusinessObject.this_nOperSaida, ;
                        THIS.this_oBusinessObject.this_cOperSaida, ;
                    IIF(Opers = THIS.this_oBusinessObject.this_nOperPadrao, OpePads, ;
                        EVALUATE(loc_cCursorItemPai + ".Opers"))))

                SELECT (loc_cCursorCabPai)
                loc_cEpn = PADR(Emps, THIS.this_oBusinessObject.this_nTamEmps) + ;
                    PADR(Dopes, THIS.this_oBusinessObject.this_nTamDopes) + ;
                    STR(Numes, THIS.this_oBusinessObject.this_nTamNumes)

                SELECT (loc_cCursor)
                SCAN
                    IF EMPTY(mats)
                        LOOP
                    ENDIF

                    SELECT (loc_cCursorMvPai)
                    APPEND BLANK
                    REPLACE CItens     WITH 0, ;
                            CPros      WITH EVALUATE(loc_cCursor + ".cpros"), ;
                            DPros      WITH EVALUATE(loc_cCursor + ".dpros"), ;
                            Opers      WITH loc_cOpe, ;
                            CUnis      WITH EVALUATE(loc_cCursor + ".unicompos"), ;
                            Qtds       WITH EVALUATE(loc_cCursor + ".qtds"), ;
                            Pesos      WITH EVALUATE(loc_cCursor + ".pesos"), ;
                            Cunips     WITH EVALUATE(loc_cCursor + ".cunips"), ;
                            UniVals    WITH EVALUATE(loc_cCursor + ".pcuss"), ;
                            MoeVs      WITH EVALUATE(loc_cCursor + ".moeds"), ;
                            units      WITH EVALUATE(loc_cCursor + ".pcuss"), ;
                            totas      WITH VAL(STR(IIF(EVALUATE(loc_cCursor + ".chkinstalas") = 2, ;
                                EVALUATE(loc_cCursor + ".pesos"), EVALUATE(loc_cCursor + ".qtds")) * ;
                                EVALUATE(loc_cCursor + ".pcuss"), 12, 4)), ;
                            cItem2     WITH THIS.this_oBusinessObject.this_nCitem, ;
                            mats       WITH EVALUATE(loc_cCursor + ".mats"), ;
                            matsubs    WITH EVALUATE(loc_cCursor + ".matsubs"), ;
                            empdopnums WITH loc_cEpn, ;
                            dopes      WITH EVALUATE(loc_cCursorCabPai + ".Dopes"), ;
                            emps       WITH EVALUATE(loc_cCursorCabPai + ".Emps"), ;
                            numes      WITH EVALUATE(loc_cCursorCabPai + ".Numes"), ;
                            codbarras  WITH EVALUATE(loc_cCursorItemPai + ".codbarras"), ;
                            cats       WITH EVALUATE(loc_cCursor + ".cats"), ;
                            grupos     WITH EVALUATE(loc_cCursor + ".grupos"), ;
                            ordems     WITH EVALUATE(loc_cCursor + ".ordems"), ;
                            cidchaves  WITH fUniqueIds(), ;
                            Matriz     WITH EVALUATE(loc_cCursor + ".matriz")

                    SELECT (loc_cCursor)
                ENDSCAN

                loc_nCustoAnt = THIS.this_oBusinessObject.this_nPcus
                loc_nCustoNvo = THIS.this_oBusinessObject.this_nPcusn
                loc_nVendaAnt = THIS.this_oBusinessObject.this_nPvensAnterior
                loc_nVendaNvo = THIS.this_oBusinessObject.this_nPvensn

                loc_lPerguntaPreco = (loc_nCustoAnt != loc_nCustoNvo OR loc_nVendaAnt != loc_nVendaNvo) AND ;
                    (THIS.this_oBusinessObject.this_lAutPrecoPai OR ;
                     (!EMPTY(EVALUATE(loc_cCursorItemPai + ".Utilizas")) AND ;
                        EVALUATE(loc_cCursorItemPai + ".Utilizas") < THIS.this_oBusinessObject.this_nLimiteUtilizas) OR ;
                     (EVALUATE(loc_cCursorOpePai + ".EPrecos") = THIS.this_oBusinessObject.this_nEPrecoLivre AND ;
                        EVALUATE(loc_cCursorOpePai + ".PrecoPs") = THIS.this_oBusinessObject.this_nPrecoEspecial AND ;
                        EVALUATE(loc_cCursorItemPai + ".Utilizas") < THIS.this_oBusinessObject.this_nLimiteUtilizas))

                IF loc_lPerguntaPreco AND MsgConfirma(THIS.this_oBusinessObject.this_cMsgAtualizaPreco, "Aviso")
                    SELECT (loc_cCursorItemPai)
                    REPLACE units WITH IIF(INLIST(EVALUATE(loc_cCursorOpePai + ".PrecoPs"), ;
                                THIS.this_oBusinessObject.this_nPrecoPorCusto, THIS.this_oBusinessObject.this_nPrecoEspecial), ;
                            loc_nCustoNvo, loc_nVendaNvo), ;
                        Utilizas WITH Utilizas + THIS.this_oBusinessObject.this_nLimiteUtilizas
                ENDIF

                *-- "Select *, pVens as pcompos from LocalCompo into cursor
                *-- crGrade readwrite" - o cursor que o form PAI le em
                *-- calc_valite() para refazer o valor do item. O proprio
                *-- legado registra em comentario ("Tiago - 10/08/11 - tava
                *-- pcuss as pcompos") que o apelido pcompos vem de pVens, e
                *-- NAO de pcuss: transcrito literal, sem "corrigir".
                *-- O nome crGrade eh do Fortyus e fica PRESERVADO (GRUPO P do
                *-- BO) - renomear quebraria o contrato com o pai.
                IF USED(loc_cCursorGradePai)
                    USE IN (loc_cCursorGradePai)
                ENDIF

                SELECT *, pVens AS pcompos FROM (loc_cCursor) ;
                    INTO CURSOR (loc_cCursorGradePai) READWRITE

                IF VARTYPE(THIS.this_oParentForm) = "O" AND !ISNULL(THIS.this_oParentForm) AND ;
                        PEMSTATUS(THIS.this_oParentForm, "calc_valite", 5)
                    THIS.this_oParentForm.calc_valite()
                ENDIF

                THIS.this_oBusinessObject.this_lConfirmado = .T.
                THIS.Release()
            ELSE
                *-- So avisa quando a causa foi a AUSENCIA dos cursores do
                *-- movimento. FormParaBO falhando ja exibiu o proprio erro -
                *-- repetir aqui daria ao usuario um diagnostico errado
                *-- ("nao achei o movimento" quando o movimento estava la).
                IF loc_lProsseguir
                    MsgAviso("N" + CHR(227) + "o foi poss" + CHR(237) + "vel localizar os dados do " + ;
                        "movimento de origem para gravar a substitui" + CHR(231) + CHR(227) + "o.", ;
                        "Aten" + CHR(231) + CHR(227) + "o")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Confirmar")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnCadProClick - btnCadPro.Click do legado: abre o cadastro de
    * produtos (DO Form SigOpRef, ja migrado como FormSigOpRef) para o
    * material da linha corrente e, se o usuario gerar um codigo novo,
    * substitui mats/dpros na linha. A consulta "Select cpros, dpros From
    * SigCdPro" do legado mora no BO (ObterDescricaoProduto) - o Form so
    * decide o que fazer com o resultado.
    *==========================================================================
    PROCEDURE BtnCadProClick()
        LOCAL loc_cCursor, loc_cCodProdOrigem, loc_oDialogo, loc_cCodPro, ;
            loc_cDescricaoProduto, loc_oErro

        TRY
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

            IF USED(loc_cCursor) AND !EOF(loc_cCursor)
                loc_cCodProdOrigem = EVALUATE(loc_cCursor + ".mats")

                loc_oDialogo = CREATEOBJECT("FormSigOpRef", loc_cCodProdOrigem, ;
                    THIS.this_oBusinessObject.this_nOpeItSituas, .F., ;
                    THIS.this_oBusinessObject.this_nIdentFixa, ;
                    THIS.this_oBusinessObject.this_nOpeCadProds, ;
                    THIS.this_oBusinessObject.this_cOpeDopes)

                IF VARTYPE(loc_oDialogo) = "O"
                    loc_oDialogo.Show()
                    loc_cCodPro = ALLTRIM(loc_oDialogo.this_cRetCodProduto)
                    loc_oDialogo.Release()

                    IF !EMPTY(loc_cCodPro)
                        loc_cCodPro = LEFT(loc_cCodPro, 14)
                        loc_cDescricaoProduto = THIS.this_oBusinessObject.ObterDescricaoProduto(loc_cCodPro)

                        IF !EMPTY(loc_cDescricaoProduto)
                            SELECT (loc_cCursor)
                            REPLACE mats  WITH loc_cCodPro, ;
                                    dpros WITH loc_cDescricaoProduto

                            THIS.grd_4c_Dados.Refresh()
                        ELSE
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o")
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Cadastrar Produto")
        ENDTRY
    ENDPROC

    *==========================================================================
    * Destroy - Reabilita o form PAI (ParentForm.Enabled = .T., disparado no
    * legado pelo Click de btnConfirmar/btnSair - cntBotoes, Fase 4). O
    * DODEFAULT() tem de ser a ULTIMA linha (CLAUDE.md: Destroy sem
    * DODEFAULT() final quebra o rebuild dos popups do menu principal).
    *==========================================================================
    PROCEDURE Destroy()
        LOCAL loc_oErro
        TRY
            IF VARTYPE(THIS.this_oParentForm) = "O" AND !ISNULL(THIS.this_oParentForm)
                THIS.this_oParentForm.Enabled = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Destroy")
        ENDTRY

        DODEFAULT()
    ENDPROC

ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigSubCpBO.prg):
*==============================================================================
* SigSubCpBO.prg - Business Object para Substituicao de Composicao (SIGSUBCP)
*
* Form OPERACIONAL de EDICAO/SELECAO: eh um dialogo MODAL (WindowType = 1,
* TitleBar = 0, ControlBox = .F., BorderStyle = 2, AutoCenter = .T.) aberto
* por um form PAI de movimentacao. O Init legado recebe
*   Lparameters pform, pcpros, pcitem, pnDatSes, pCodTams
* e faz .ParentForm = pform / .ParentForm.Enabled = .f. /
* .poDataMgr = .ParentForm.ParentForm.poDataMgr / Set DataSession to pnDatSes.
*
* A tela mostra a composicao (materiais) do produto do item de movimento
* corrente, deixa o usuario TROCAR cada material por um substituto, ajustar
* quantidade / peso / valor / moeda, e recalcula custo e preco de venda no
* cabecalho (Custo Anterior / Custo Novo / Markup / Venda Anterior /
* Venda Novo). No botao Salvar (btnConfirmar) o legado:
*   Delete For cItem2 = thisform.citem and cpros = thisform.cpros in CrSigSubMv
*   Scan LocalCompo -> Append Blank + Replace ... in CrSigSubMv
*   Select *, pVens as pcompos from LocalCompo into cursor crGrade readwrite
*   thisform.ParentForm.calc_valite()
* ou seja: TODO destino de escrita eh CURSOR (CrSigSubMv e crGrade, que
* pertencem ao form PAI). O acesso remoto desta tela eh 100% Select - quem
* persiste em tabela eh o form PAI, depois que o dialogo fecha.
*
* Tabela principal: SigSubCp (PK cidchaves char(20) - constraint pk_sigsubcp,
* ver docs/schema.sql lido com Get-Content -Raw por ser UTF-16 - regra #14).
* O legado le essa tabela em crSigSubCp
*   Select * From SigSubCp Where CPros = '<lcpro>' Order By Mats
* e a usa como universo dos substitutos de cada material.
*
* Tabelas auxiliares (nomes EXATOS do banco - PILAR 2):
*   SigPrCpo  composicao original do produto (TmpCompo, com chkInstalas
*             trazido de SigCdGrp pelo Inner Join)
*   SigSubMv  origem do cursor CrSigSubMv do form PAI (a composicao do item
*             de movimento, que eh o que a tela edita)
*   SigCdPro  produto-pai (LocalPro) e catalogo de materia-prima (CrMtPrima)
*   SigCdGrp  grupo: tipo de calculo de preco, arredondamento, markup,
*             MtPrimas (1,2) que define o que entra em CrMtPrima e chkInstalas
*   SigCdMoe  moeda / moeda equivalente (crMoe: Moeqs + Qtdeqs)
*   SigCdUni  unidade: Fators, QtEqualps, BlqQtdFrac (bloqueio de fracao)
*   SigPrFti  feitio (cabecalho): Acrescs, Valors, TpFtios, Moedas, AplsCus,
*             DivMults
*   SigPrFto  feitio (itens): coeficientes por grupo e por produto (Coefs, Seqs)
*   SigCdPac  parametro CalcCusts (2 = nao usar o peso no calculo do custo)
*
* Mapeamento do SELECT que monta a grade (LocalCompo) no Init legado,
* com a = CrSigSubMv (SigSubMv), b = TmpCompo (SigPrCpo) e
* c = crMtPrima (SigCdPro + SigCdGrp):
*   a.CPros                        char(14)      -> this_cLinhaCpros
*   a.Mats                         char(14)      -> this_cMats
*   a.DPros                        char(65)      -> this_cDpros
*   a.Qtds                         numeric(9,3)  -> this_nQtds
*   a.cunis   as UniCompos         char(3)       -> this_cUnicompos
*   a.Pesos                        numeric(8,3)  -> this_nPesos
*   a.CuniPs                       char(3)       -> this_cCunips
*   a.Moevs   as Moeds             char(3)       -> this_cMoeds
*   Space(15) as Reffs             calculado     -> this_cReffs
*   a.Totas                        numeric(11,2) -> this_nTotas
*   a.matsubs                      char(14)      -> this_cMatsubs
*   a.cidchaves                    char(20)      -> this_cCidchaves
*   Nvl(Nvl(a.units,b.pcompos),c.pcuss) as pcuss -> this_nPcuss
*   a.Qtds * <acima>  as Totascus  calculado     -> this_nTotascus
*   c.cgrus                        char(3)       -> this_cCgrus
*   a.cats                         char(3)       -> this_cCats
*   a.grupos                       char(10)      -> this_cGrupos
*   a.ordems                       numeric(2,0)  -> this_nOrdems
*   a.Matriz                       char(14)      -> this_cMatriz
*   Nvl(c.pvens,0)    as pvens     numeric(11,5) -> this_nPvens
*   b.chkInstalas                  decimal(1,0)  -> this_nChkInstalas
*
* O legado tem um SEGUNDO caminho para a MESMA grade: quando
* Reccount('LocalCompo') = 0 ele monta o cursor a partir de SigPrCpo a +
* SigCdPro b + SigSubCp c (And c.CodTams = '<pCodTams>') + SigCdGrp d, e esse
* caminho traz DUAS colunas que o primeiro nao traz - a.Etiqs char(1) e
* a.Tipos char(20) - alem de tomar cgrus de b (SigCdPro) e nao de c. As duas
* colunas extras tem propriedade declarada aqui (this_cEtiqs / this_cTipos)
* porque o cursor da grade tem de nascer com a UNIAO das colunas dos dois
* caminhos, na MESMA ordem em todo CREATE CURSOR (regra dos forms
* OPERACIONAIS: ordem de campos identica em todos os locais de criacao).
*
* ATENCAO - cats tem LARGURA DIFERENTE por tabela (conferido no schema):
*   SigSubMv.cats char(3)   <- origem do valor que a grade carrega
*   SigSubCp.cats char(6)   e  SigPrCpo.cats char(6)
* A propriedade guarda o valor como vem do cursor; o PADR, quando for preciso,
* segue a largura da tabela DESTINO.
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*==============================================================================

DEFINE CLASS SigSubCpBO AS BusinessBase

    *==========================================================================
    * GRUPO A - Contexto recebido do form PAI
    *
    * Init legado: Lparameters pform, pcpros, pcitem, pnDatSes, pCodTams
    *   lcpro  = Padr(Iif(Type([pcpros])=[C], pcpros, []), 14)
    *   lcitem = crTpmMvItn.citens        && NAO o pcitem recebido
    *   thisform.cpros = lcpro / thisform.citem = pcitem / antcpro = ''
    *==========================================================================

    *-- Cpros: char(14) - produto do item de movimento cuja composicao esta
    *-- sendo substituida. Eh o filtro de TODAS as consultas da tela
    *-- (Where CPros = '<lcpro>') e vai para a coluna cpros das linhas
    *-- gravadas no cursor do pai. O PADR ate 14 eh obrigatorio: a coluna eh
    *-- char(14) e a comparacao com o valor gravado depende do padding
    *-- (regra #42 - chave posicional).
    this_cCpros            = ""   && char(14) - produto corrente (lcpro)

    *-- Citem: numeric(10,0) - valor de pcitem, guardado em thisform.citem.
    *-- Eh o que o legado grava em CrSigSubMv.cItem2 e o que ele usa no
    *-- Delete For cItem2 = thisform.citem do botao Salvar.
    this_nCitem            = 0    && numeric(10,0) - item do pai (cItem2)

    *-- Citens: numeric(10,0) - crTpmMvItn.citens, o item do movimento
    *-- realmente usado no filtro do SELECT da grade
    *-- (where a.cItem2 = lcitem). O legado ignora o pcitem recebido nesse
    *-- ponto e le o cursor do pai - duas coisas distintas, por isso duas
    *-- propriedades.
    this_nCitens           = 0    && numeric(10,0) - crTpmMvItn.citens

    *-- CodTams: char(4) - codigo de tamanho (pCodTams). Entra SO no caminho
    *-- alternativo da grade (And c.CodTams = '<pCodTams>' no left join com
    *-- SigSubCp), que busca a composicao substituida pelo tamanho informado.
    this_cCodTams          = ""   && char(4) - SigSubCp.codtams

    *-- DataSession do form PAI (pnDatSes). O legado faz
    *-- Set DataSession to pnDatSes para compartilhar os cursores do pai
    *-- (CrSigSubMv, crTpmMvItn, TprMvCab, crSigCdOpe).
    this_nDataSessionPai   = 0    && numeric - pnDatSes

    *-- Modo de operacao herdado do pai: pform.Op_Escolha, guardado tanto em
    *-- .pcEscolha quanto em .op_Escolha no legado. Valores do Fortyus:
    *-- "INSERIR", "ALTERAR", "VISUALIZAR", "PROCURAR", "EXCLUIR". Os botoes
    *-- de inserir/excluir linha (cmdgSubCp.When) e o Salvar so funcionam em
    *-- InList(pcEscolha, 'INSERIR', 'ALTERAR').
    this_cModoEscolha      = ""   && pcEscolha / op_Escolha do form pai

    *-- AntCPro: char(14) - codigo do material ANTES da digitacao na coluna 1
    *-- da grade (thisform.antcpro). O When da coluna grava
    *-- Padr(this.Value,14) e o Valid so age quando
    *-- Padr(antcpro,14) # Padr(this.Value,14) - eh o guard de
    *-- "valor nao mudou". Padded em 14 para a comparacao ser posicional.
    this_cAntCPro          = ""   && char(14) - material anterior na grade

    *-- Equivalente ao This.Tag do getDescricao (Column2.Text1.GotFocus:
    *-- "This.Tag = This.Value") - snapshot da DESCRICAO ao ENTRAR na
    *-- celula, usado pelo Valid da coluna 2 para saber se o usuario
    *-- realmente digitou algo (this.Tag <> this.Value no legado).
    this_cAntDesc          = ""   && descricao anterior na grade (Column2)

    *-- nsaldo: propriedade customizada do form legado (ClassInfo RESERVED3
    *-- lista antcpro, citem, cpros, nsaldo, op_escolha, parentform,
    *-- pcescolha, podatamgr). Declarada para que o estado do dialogo fique
    *-- completo; o legado a mantem em zero ao longo de toda a tela.
    this_nSaldo            = 0    && numeric - saldo (nsaldo do form legado)

    *==========================================================================
    * GRUPO B - Cabecalho (Container1) e permissoes
    *
    * Init legado:
    *   container1.Visible = fChecaAcesso(padl(crSigCdOpe.nDopes,8,'0'), "CUSCOMPO")
    *   getPcus.Value   = Iif(crSigCdOpe.PrecoPs = 2, crTpmMvItn.units, LocalPro.pcuss)
    *   getPcusn.Value  = Iif(crSigCdOpe.PrecoPs = 2, crTpmMvItn.units, LocalPro.pcuss)
    *   getPvens.Value  = Iif(crSigCdOpe.PrecoPs = 1, crTpmMvItn.units, LocalPro.pvens)
    *   getPvensn.Value = Iif(crSigCdOpe.PrecoPs = 1, crTpmMvItn.units, LocalPro.pvens)
    *   getmkp.Value    = LocalPro.margems
    * Os quatro primeiros sao InputMask "99,999.99999" (5 decimais) e os dois
    * "Anterior" tem ReadOnly = .T.; o getPvensn e o getmkp sao editaveis.
    *==========================================================================

    *-- Custo Anterior (getPcus, ReadOnly): valor de partida, nunca recalculado.
    this_nPcus             = 0    && numeric(11,5) - custo anterior

    *-- Custo Novo (getPcusn, ReadOnly): recebe o Custof calculado pelo
    *-- CalcPreco (If Custof <> 0 -> getpcusn.Value = Custof).
    this_nPcusn            = 0    && numeric(11,5) - custo novo (Custof)

    *-- Venda Anterior (getPvens, ReadOnly).
    this_nPvensAnterior    = 0    && numeric(11,5) - venda anterior

    *-- Venda Novo (getPvensn, editavel): recebe o Ideal e, depois, o IdealCv
    *-- arredondado e o markup aplicado do grupo.
    this_nPvensn           = 0    && numeric(11,5) - venda nova (IdealCv)

    *-- Markup (getmkp, editavel): LocalPro.margems na abertura. O Valid do
    *-- campo refaz a venda nova: getPVensn = getpcusn * this.value, apenas
    *-- quando this.value > 0 E o valor mudou (Tag <> Str(Value,12,6)).
    this_nMkp              = 0    && numeric(9,6) - markup (margems)

    *-- Tag do getmkp: Str(Value, 12, 6) gravado no GotFocus. Guarda o valor
    *-- de entrada do campo para o Valid saber se houve digitacao. Eh
    *-- CARACTERE porque o legado compara strings formatadas, nao numeros -
    *-- trocar por comparacao numerica mudaria o criterio.
    this_cTagMkp           = ""   && Str(getmkp.Value, 12, 6) do GotFocus

    *-- Visible do Container1 inteiro: fChecaAcesso(<nDopes com 8 digitos>,
    *-- "CUSCOMPO"). Quando o usuario NAO tem esse acesso, o legado ainda
    *-- zera a largura e desabilita as colunas de Valor (4) e Total (6) da
    *-- grade - as duas coisas andam juntas.
    this_lPermiteVerCusto  = .F.  && fChecaAcesso(..., "CUSCOMPO")

    *-- Programa de acesso ao custo da composicao, TRANSCRITO do legado.
    this_cProgramaCusto    = "CUSCOMPO"

    *-- Enabled do btnCadPro ("Cadastro de Produtos"):
    *--   InList(crSigCdOpe.CadProds,1,3,4,5) And
    *--   fChecaAcesso('SIGCDPRO','INSERIR') And
    *--   InList(ParentForm.Op_Escolha,'INSERIR','ALTERAR')
    *-- As TRES condicoes compoem - descartar qualquer uma libera o botao
    *-- indevidamente.
    this_lPermiteCadPro    = .F.  && Enabled do btnCadPro

    *-- Programa e acoes do fChecaAcesso do btnCadPro, TRANSCRITOS do legado.
    this_cProgramaProduto  = "SIGCDPRO"
    this_cAcaoInserir      = "INSERIR"
    this_cAcaoAlterar      = "ALTERAR"

    *-- Enabled do btnConfirmar (Salvar):
    *-- InList(ParentForm.Op_Escolha,'INSERIR','ALTERAR').
    this_lPermiteConfirmar = .F.  && Enabled do btnConfirmar

    *-- When do btnCadPro: Return !Eof('LocalCompo') - so com linha corrente.
    this_lTemLinhaCorrente = .F.

    *-- When do cmdgSubCp (grupo Inserir/Excluir linha):
    *-- Return Inlist(ThisForm.pcEscolha,'INSERIR','ALTERAR').
    this_lPermiteEditarGrade = .F.

    *-- DPro3s: SigCdPro.dpro3s eh text NULL - a "Descricao Completa" exibida
    *-- no EditBox getDPro3s do rodape. Alimentada pelo AfterRowColChange da
    *-- grade (Seek em CrMtPrima por cpros -> crMtPrima.DPro3s). Propriedade
    *-- de CARACTERE; por ser NULL no banco, toda leitura passa por TratarNulo.
    this_cDPro3s           = ""   && text NULL - descricao completa

    *==========================================================================
    * GRUPO C - Produto-pai (cursor LocalPro, tabela SigCdPro)
    *
    * SELECT do Init legado (as 20 colunas, nesta ordem):
    *   a.CPros, a.PVens, a.Pcuss, a.margems, a.Cftiocs, a.Cftios, a.custofs,
    *   a.pvideals, a.PesoMs, a.pftiocs, a.pftios, a.Moecs, a.Moepcs, a.Moevs,
    *   a.MoeCusfs, a.Moedas, a.Mftios, a.MarkupA, a.cgrus, a.Fcustos
    *   From SigCdPro a Where a.CPros = '<lcpro>'
    * Todas sao insumo do CalcPreco - nenhuma pode faltar.
    *==========================================================================
    this_cProProduto       = ""   && SigCdPro.cpros    char(14)
    this_nProPvens         = 0    && SigCdPro.pvens    numeric(11,5)
    this_nProPcuss         = 0    && SigCdPro.pcuss    numeric(11,5)
    this_nProMargems       = 0    && SigCdPro.margems  numeric(9,6)  - Fator
    this_cProCftiocs       = ""   && SigCdPro.cftiocs  char(2) - feitio custo
    this_cProCftios        = ""   && SigCdPro.cftios   char(2) - feitio venda
    this_nProCustofs       = 0    && SigCdPro.custofs  numeric(11,3)
    this_nProPvideals      = 0    && SigCdPro.pvideals numeric(11,5)
    this_nProPesoMs        = 0    && SigCdPro.pesoms   numeric(8,3)
    this_nProPftiocs       = 0    && SigCdPro.pftiocs  numeric(11,3) - FeitioC
    this_nProPftios        = 0    && SigCdPro.pftios   numeric(11,3) - Feitio
    this_cProMoecs         = ""   && SigCdPro.moecs    char(3) - moeda custo
    this_cProMoepcs        = ""   && SigCdPro.moepcs   char(3) - moeda peso
    this_cProMoevs         = ""   && SigCdPro.moevs    char(3) - moeda venda
    this_cProMoeCusfs      = ""   && SigCdPro.moecusfs char(3) - moeda c.final
    this_cProMoedas        = ""   && SigCdPro.moedas   char(3) - moeda ideal
    this_cProMftios        = ""   && SigCdPro.mftios   char(3) - moeda feitio
    this_nProMarkupA       = 0    && SigCdPro.markupa  numeric(11,3)
    this_cProCgrus         = ""   && SigCdPro.cgrus    char(3) - grupo (pGru)
    this_nProFcustos       = 0    && SigCdPro.fcustos  numeric(11,5)

    *==========================================================================
    * GRUPO D - Grupo do produto (cursor crSigCdGrp, tabela SigCdGrp)
    *
    * CursorQuery('SigCdGrp','crSigCdGrp','cgrus', LocalPro.CGrus) no CalcPreco.
    * TpCalcPs decide o caminho INTEIRO do calculo:
    *   3 = por Moedas  -> delega ao CalcPreMoe
    *   2 = nao arredonda e nao aplica markup do grupo
    *   4 = Custo * Feitio -> venda = custo * LocalPro.MarkupA
    *==========================================================================
    this_nGrpTpCalcPs      = 0    && SigCdGrp.tpcalcps   numeric(1,0)
    this_nGrpAtuComps      = 0    && SigCdGrp.atucomps   numeric(1,0)
    this_nGrpArredcs       = 0    && SigCdGrp.arredcs    numeric(6,2)
    this_nGrpMarkAplics    = 0    && SigCdGrp.markaplics numeric(9,6)
    this_cGrpMoeMrkaps     = ""   && SigCdGrp.moemrkaps  char(3)
    this_cGrpDgrus         = ""   && SigCdGrp.dgrus      char(20)
    this_nGrpCvEstims      = 0    && SigCdGrp.cvestims   numeric(1,0)
    this_nGrpBPesos        = 0    && SigCdGrp.bpesos     numeric(1,0)
    this_nGrpRespCads      = 0    && SigCdGrp.respcads   numeric(1,0)
    this_nGrpMtPrimas      = 0    && SigCdGrp.mtprimas   numeric(1,0)

    *-- Valores TRANSCRITOS do legado para os testes de TpCalcPs e AtuComps.
    *-- Ficam em propriedade para existir UM unico lugar com cada constante.
    this_nTpCalcPorMoeda    = 3   && TpCalcPs = 3 -> CalcPreMoe
    this_nTpCalcSemAjuste   = 2   && TpCalcPs = 2 -> sem arredonda/markup
    this_nTpCalcCustoFeitio = 4   && TpCalcPs = 4 -> custo * MarkupA
    this_nAtuCompIgnora     = 2   && AtuComps <> 2 para somar o item
    this_nCalcCustoSemPeso  = 2   && SigCdPac.CalcCusts = 2

    *==========================================================================
    * GRUPO E - Linha corrente da grade (cursor LocalCompo / grdCompo)
    *
    * Ligacao das 10 colunas no Init legado:
    *   Column1  -> LocalCompo.mats        (Material,   Width 108)
    *   Column2  -> LocalCompo.DPros       (Descricao,  Width 290)
    *   Column3  -> LocalCompo.unicompos   (Un,         Width  24, When .F.)
    *   Column4  -> LocalCompo.Pcuss       (Valor,      Width 100)
    *   Column5  -> LocalCompo.qtds        (Qtde,       Width  71)
    *   Column6  -> iif(chkInstalas=2, Pesos, Qtds) * Pcuss
    *                                      (Total,      Width 100, When .F.)
    *   Column7  -> LocalCompo.moeds       (Moe,        Width  31)
    *   Column8  -> LocalCompo.matsubs     (Mat. Substituido, Width 108, When .F.)
    *   Column9  -> LocalCompo.Pesos       (Peso,       Width  71)
    *   Column10 -> LocalCompo.CuniPs      (Un,         Width  24, When .F.)
    *==========================================================================
    this_cLinhaCpros       = ""   && cpros     char(14) - produto-pai da linha
    this_cMats             = ""   && mats      char(14) - material (Column1)
    this_cDpros            = ""   && dpros     char(65) - descricao (Column2)
    this_nQtds             = 0    && qtds      numeric(9,3) - quantidade
    this_cUnicompos        = ""   && unicompos char(3) - unidade da qtde
    this_nPesos            = 0    && pesos     numeric(8,3) - peso
    this_cCunips           = ""   && cunips    char(3) - unidade do peso
    this_cMoeds            = ""   && moeds     char(3) - moeda do valor
    this_cReffs            = ""   && Space(15) as Reffs - referencia
    this_nTotas            = 0    && totas     numeric(11,2) - total do item
    this_cMatsubs          = ""   && matsubs   char(14) - material substituido
    this_cCidchaves        = ""   && cidchaves char(20) - PK (pk_sigsubcp)
    this_nPcuss            = 0    && pcuss (Nvl(Nvl(units,pcompos),pcuss))
    this_nTotascus         = 0    && Totascus - Qtds (ou Pesos) * Pcuss
    this_cCgrus            = ""   && cgrus     char(3) - grupo do material
    this_cCats             = ""   && cats - char(3) em SigSubMv e char(6) nas
                                  && tabelas de composicao SigSubCp e SigPrCpo
    this_cGrupos           = ""   && grupos    char(10)
    this_nOrdems           = 0    && ordems    numeric(2,0)
    this_cMatriz           = ""   && matriz    char(14)
    this_nPvens            = 0    && Nvl(c.pvens,0) - preco de venda do material
    this_nChkInstalas      = 0    && SigCdGrp.chkinstalas decimal(1,0):
                                  && = 2 faz o total usar PESO em vez de QTDE

    *-- Etiqs e Tipos: existem SO no segundo caminho de montagem da grade
    *-- (a partir de SigPrCpo), mas o cursor da grade tem de nascer com a
    *-- uniao das colunas dos dois caminhos.
    this_cEtiqs            = ""   && SigPrCpo.etiqs char(1)
    this_cTipos            = ""   && SigPrCpo.tipos char(20)

    *==========================================================================
    * GRUPO F - Linha do universo de substitutos (cursor TmpSub)
    *
    * Montado no Valid das colunas 1 e 2 da grade, SO quando a linha tem
    * matsubs preenchido:
    *   Select mats, dcompos, pcompos, unicompos, moeds, CuniPs
    *     from crSigSubCp where matsubs = LocalCompo.matsubs
    *   union
    *   Select mats, dcompos, pcompos, unicompos, moeds, CuniPs
    *     from TmpCompo  where mats    = LocalCompo.matsubs
    *   into cursor TmpSub
    * Indexado por mats (Valid da Column1) ou por dcompos (Valid da Column2),
    * e pesquisado com Set Near On - o picker so abre quando o Seek falha.
    *==========================================================================
    this_cSubMats          = ""   && mats      char(14)
    this_cSubDcompos       = ""   && dcompos   char(40)
    this_nSubPcompos       = 0    && pcompos   numeric(11,3)
    this_cSubUnicompos     = ""   && unicompos char(3)
    this_cSubMoeds         = ""   && moeds     char(3)
    this_cSubCunips        = ""   && cunips    char(3)

    *==========================================================================
    * GRUPO G - Catalogo de materia-prima (cursor CrMtPrima, SigCdPro+SigCdGrp)
    *
    * SELECT do Init legado:
    *   Select a.CPros, a.DPros, a.DPro3s, a.CGrus, a.MontaDescs, b.MtPrimas,
    *          Space(20) as Tipos, 1 as Custos, a.pcuss, a.cunis, a.moevs,
    *          a.pvens, a.CuniPs
    *     From SigCdPro a, SigCdGrp b
    *    Where a.CGrus = b.CGrus And b.MtPrimas In(1, 2)
    *    Order By a.CPros
    *   Index On DPros Tag DPros / Index On CPros Tag CPros
    * O filtro MtPrimas In(1,2) eh regra de negocio: define QUAIS grupos sao
    * materia-prima e, portanto, o que o usuario pode escolher.
    * A coluna "Custos" eh o literal 1 e serve ao Set Filter To Custos = 1 que
    * o Valid aplica (e desfaz com Set Filter To) antes de abrir o picker.
    *==========================================================================
    this_cMpCpros          = ""   && SigCdPro.cpros      char(14)
    this_cMpDpros          = ""   && SigCdPro.dpros      char(65)
    this_cMpDpro3s         = ""   && SigCdPro.dpro3s     text NULL
    this_cMpCgrus          = ""   && SigCdPro.cgrus      char(3)
    this_nMpMontaDescs     = 0    && SigCdPro.montadescs numeric(1,0)
    this_nMpMtPrimas       = 0    && SigCdGrp.mtprimas   numeric(1,0)
    this_cMpTipos          = ""   && Space(20) as Tipos
    this_nMpCustos         = 0    && literal 1 as Custos
    this_nMpPcuss          = 0    && SigCdPro.pcuss      numeric(11,5)
    this_cMpCunis          = ""   && SigCdPro.cunis      char(3)
    this_cMpMoevs          = ""   && SigCdPro.moevs      char(3)
    this_nMpPvens          = 0    && SigCdPro.pvens      numeric(11,5)
    this_cMpCunips         = ""   && SigCdPro.cunips     char(3)

    *-- Valores TRANSCRITOS: grupos considerados materia-prima e o valor do
    *-- filtro Custos da grade de escolha.
    this_nMtPrimaTipo1     = 1    && primeiro valor do In(1, 2)
    this_nMtPrimaTipo2     = 2    && segundo  valor do In(1, 2)
    this_nFiltroCustos     = 1    && Set Filter To Custos = 1

    *==========================================================================
    * GRUPO H - Moeda e cotacao (cursor crMoe, tabela SigCdMoe)
    *
    * Padrao repetido 8 vezes no CalcPreco e no TotalPlan:
    *   CursorQuery('SigCdMoe','crMoe','CMoes', <moeda>)
    *   If Not Empty(crMoe.Moeqs)
    *       m.Moedas = crMoe.Moeqs
    *       _Qtdeqs  = Iif(crMoe.Qtdeqs = 0, 1, crMoe.Qtdeqs)
    *   Else
    *       m.Moedas = <moeda>
    *       _Qtdeqs  = 1
    *   EndIf
    *   <cotacao> = fBuscarCotacao(m.Moedas, DateTime(), poDataMgr) * _Qtdeqs
    * A moeda EQUIVALENTE (Moeqs) substitui a moeda informada, e a cotacao eh
    * sempre MULTIPLICADA pela quantidade equivalente - descartar o Qtdeqs
    * muda o valor calculado em silencio (regra #17).
    *==========================================================================
    this_cMoeCmoes         = ""   && SigCdMoe.cmoes  char(3)
    this_cMoeDmoes         = ""   && SigCdMoe.dmoes  char(15)
    this_cMoeMoeqs         = ""   && SigCdMoe.moeqs  char(3) - moeda equivalente
    this_nMoeQtdeqs        = 0    && SigCdMoe.qtdeqs numeric(12,6)

    *-- Cotacoes usadas pelo CalcPreco, uma por moeda do produto.
    this_nCotCusto         = 0    && Moec  - cotacao de LocalPro.Moecs
    this_nCotPeso          = 0    && Moep  - cotacao de LocalPro.Moepcs
    this_nCotVenda         = 0    && Moev  - cotacao de LocalPro.Moevs
    this_nCotCustoFinal    = 0    && Moecf - cotacao de LocalPro.MoeCusfs
    this_nCotMoedaIdeal    = 0    && Moeda - cotacao de LocalPro.Moedas
    this_nCotFeitio        = 0    && Moeft - cotacao de LocalPro.Mftios
    this_nCotMaterial      = 0    && Moem  - cotacao da moeda do item

    *-- Quantidade equivalente corrente (_Qtdeqs). Nasce em 1 porque eh esse o
    *-- valor neutro que o legado usa quando nao ha moeda equivalente ou
    *-- quando Qtdeqs = 0.
    this_nQtdEquivalente   = 1    && _Qtdeqs

    *==========================================================================
    * GRUPO I - Unidade (cursores crTmp / LocalUni, tabela SigCdUni)
    *
    * Valid da Column5 (Qtde):
    *   Select b.Fators, qtequalps, a.PesoMs, a.cGrus, c.respcads,
    *          b.blqqtdfrac, a.CUnis
    *     From SigCdPro a, SigCdUni b, SigCdGrp c
    *    Where a.CPros = '<mats>' And a.CUnis = b.CUnis And a.Cgrus = c.Cgrus
    * Valid da Column9 (Peso): a MESMA consulta, porem com a.CUniPs = b.CUnis
    * (a unidade de PESO) e sem blqqtdfrac. As duas trocas de proporcao usam a
    * mesma condicao: Fators = 1 And QtEqualps <> "S" And respcads = 1.
    *==========================================================================
    this_nUniFators        = 0    && SigCdUni.fators     numeric(7,4)
    this_cUniQtEqualps     = ""   && SigCdUni.qtequalps  char(1)
    this_cUniBlqQtdFrac    = ""   && SigCdUni.blqqtdfrac char(1) - "S" bloqueia
    this_cUniCunis         = ""   && SigCdPro.cunis      char(3)

    *-- Valores TRANSCRITOS da condicao de proporcionalidade peso/quantidade e
    *-- do bloqueio de quantidade fracionada.
    this_nFatorUnitario    = 1    && Fators = 1
    this_cQtEqualNao       = "S"  && QtEqualps <> "S"
    this_nRespCadSim       = 1    && respcads = 1
    this_cBloqueiaFracao   = "S"  && Upper(Alltrim(BlqQtdFrac)) = "S"

    *==========================================================================
    * GRUPO J - Feitio (cursores TmpFtio / TmpFtioC, SigPrFti e SigPrFto)
    *
    * TotalPlan le o feitio de CUSTO (LocalPro.Cftiocs) e o de VENDA
    * (LocalPro.cftios), cada um em dois passos:
    *   Select * From SigPrFti Where Cods = '<feitio>'                 -> TmpFtio
    *   Select a.*, b.Dgrus From SigPrFto a, SigCdGrp b
    *    Where a.Cods = '<feitio>' And a.Cgrus = b.Cgrus
    *      And a.Cgrus <> ' ' Order by a.Cods                          -> TmpFtioC
    *   Select a.*, b.Dpros From SigPrFto a, SigCdPro b
    *    Where a.Cods = '<feitio>' And a.Cpros = b.Cpros
    *      And a.Cgrus = Space(3) Order by a.Seqs                      -> TmpFtioC
    * O bloco inteiro so roda quando TmpFtio.Acrescs = 0 And Valors = 0, e o
    * ramo por GRUPO so quando AplsCus <> 1 - sao criterios de negocio.
    * DivMults escolhe a formula do adicional:
    *   1 -> Round(((_vcoef * Coefs) - _vCoef), 3)
    *   senao -> Round(((_vcoef / (1 - (Coefs/100))) - _vCoef), 3)
    *==========================================================================
    this_cFtiCods          = ""   && SigPrFti.cods     char(2)
    this_nFtiAcrescs       = 0    && SigPrFti.acrescs  numeric(11,6)
    this_nFtiValors        = 0    && SigPrFti.valors   numeric(11,2)
    this_nFtiTpFtios       = 0    && SigPrFti.tpftios  numeric(1,0)
    this_cFtiMoedas        = ""   && SigPrFti.moedas   char(3)
    this_nFtiAplsCus       = 0    && SigPrFti.aplscus  numeric(1,0)
    this_nFtiDivMults      = 0    && SigPrFti.divmults numeric(1,0)

    this_cFtoCods          = ""   && SigPrFto.cods  char(2)
    this_cFtoCgrus         = ""   && SigPrFto.cgrus char(3)
    this_cFtoCpros         = ""   && SigPrFto.cpros char(14)
    this_nFtoCoefs         = 0    && SigPrFto.coefs numeric(7,4)
    this_nFtoSeqs          = 0    && SigPrFto.seqs  numeric(5,0)
    this_cFtoDgrus         = ""   && SigCdGrp.dgrus char(20) - descricao grupo
    this_cFtoDpros         = ""   && SigCdPro.dpros char(65) - descricao produto

    *-- Valores TRANSCRITOS do TotalPlan.
    this_nAplsCusIgnora     = 1   && AplsCus <> 1 para o ramo por grupo
    this_nDivMultMultiplica = 1   && DivMults = 1 -> coeficiente multiplicativo
    this_nTpFtioEspecial    = 3   && TpFtios <> 3 nos testes de zerar o fator

    *==========================================================================
    * GRUPO K - Cursores de totalizacao criados no Load legado
    *
    * Load:
    *   Create Cursor TotGrupo  (Grupo c(3), ValGrupo n(12,3), Moeda c(3),
    *                            Estimado n(1)) / Index On Grupo + Moeda Tag GruMoe
    *   Create Cursor TotGrupo2 (mesma estrutura e mesmo Tag)
    *   Create Cursor CsGrade   (Tipos c(1), Ordem n(3), Cpros c(14),
    *                            Dpros c(30), Totas n(12,3), Coefs n(8,4),
    *                            Valos n(12,3), TotalG n(12,3),
    *                            Acumulas n(12,3))
    *                           Index On Tipos + Str(Ordem,3) + Cpros Tag Ordem
    *   =fConfigGeral()
    * O indice de CsGrade eh chave POSICIONAL (Str(Ordem,3) de largura fixa) -
    * montar a chave com ALLTRIM nas partes nao casaria nenhum registro
    * (regra #42).
    *==========================================================================
    this_cTotGrupoGrupo    = ""   && TotGrupo.Grupo    c(3)
    this_nTotGrupoValGrupo = 0    && TotGrupo.ValGrupo n(12,3)
    this_cTotGrupoMoeda    = ""   && TotGrupo.Moeda    c(3)
    this_nTotGrupoEstimado = 0    && TotGrupo.Estimado n(1)

    this_cCsGradeTipos     = ""   && CsGrade.Tipos    c(1) - "C" custo / "V" venda
    this_nCsGradeOrdem     = 0    && CsGrade.Ordem    n(3)
    this_cCsGradeCpros     = ""   && CsGrade.Cpros    c(14)
    this_cCsGradeDpros     = ""   && CsGrade.Dpros    c(30)
    this_nCsGradeTotas     = 0    && CsGrade.Totas    n(12,3)
    this_nCsGradeCoefs     = 0    && CsGrade.Coefs    n(8,4)
    this_nCsGradeValos     = 0    && CsGrade.Valos    n(12,3)
    this_nCsGradeTotalG    = 0    && CsGrade.TotalG   n(12,3)
    this_nCsGradeAcumulas  = 0    && CsGrade.Acumulas n(12,3)

    *-- Linha de LocalTGrupo, o agrupamento por grupo/material/moeda que o
    *-- TotalPlan monta a partir da grade:
    *--   Select Cgrus as Grupo, Mats as CPros, Moeds as Moeda,
    *--          Val(Str(iif(chkInstalas=2, Pesos, Qtds) * Pcuss, 12, 4)) as ValGrupo
    *--     From LocalCompo Order By 1, 2, 3 Into Cursor LocalTGrupo
    this_cTGrupoGrupo      = ""   && LocalTGrupo.Grupo    c(3)
    this_cTGrupoCpros      = ""   && LocalTGrupo.CPros    c(14)
    this_cTGrupoMoeda      = ""   && LocalTGrupo.Moeda    c(3)
    this_nTGrupoValGrupo   = 0    && LocalTGrupo.ValGrupo calculado

    *-- Marcadores de tipo das linhas de CsGrade, TRANSCRITOS do legado.
    this_cTipoCusto        = "C"
    this_cTipoVenda        = "V"

    *-- Rotulo que o legado usa nas linhas de CsGrade quando o feitio se
    *-- aplica sobre o custo cheio (Cpros e Dpros recebem 'Custo').
    this_cRotuloCusto      = "Custo"

    *==========================================================================
    * GRUPO L - Resultado do calculo (CalcPreco / CalcCusto / TotalPlan)
    *
    * Formulas TRANSCRITAS do legado (regra #17 - nao reescrever):
    *   Total   = soma de (ItCompo.PCuss * ItCompo.Qtds) * Moem / Moec,
    *             SO quando crSigCdGrp.AtuComps <> 2
    *   TotQtd  = soma de (Iif(bPesos=1, Qtds, Pesos) * Fators),
    *             SO quando InList(crSomaGru.BPesos, 1, 3)
    *   Custo   = Total
    *   FPeso   = LocalPro.PesoMs * LocalPro.Fcustos
    *   Fator   = LocalPro.Margems
    *   Feitio  = LocalPro.Pftios   (ajustado por Moeft / Moecf se as moedas
    *                                diferem)
    *   FeitioC = LocalPro.Pftiocs  (ajustado por Moep / Moecf se diferem)
    *   Custof  = (Custo convertido por Moec / Moecf) + FeitioC, e depois
    *             multiplicado por Fcustos quando CalcCusts = 2 ou somado a
    *             FPeso em caso contrario
    *   Ideal   = (Custof + Feitio) * Iif(Fator = 0, 1, Fator), convertido por
    *             Moecf / Moeda quando MoeCusFs <> Moedas
    *   Markup  = Iif(CustoF = 0, 0, Round(Ideal / Custof, 6))
    *   IdealCv = Ideal arredondado em multiplos de crSigCdGrp.Arredcs e
    *             passado por fArredondamento
    *==========================================================================
    this_nCustoTotal       = 0    && Total  - custo somado dos itens
    this_nTotalQtde        = 0    && TotQtd - quantidade ponderada por Fators
    this_nCusto            = 0    && Custo
    this_nFatorPeso        = 0    && FPeso  = PesoMs * Fcustos
    this_nFatorMargem      = 0    && Fator  = Margems
    this_nValorFeitio      = 0    && Feitio = Pftios
    this_nValorFeitioCusto = 0    && FeitioC = Pftiocs
    this_nCustoFinal       = 0    && Custof
    this_nPrecoIdeal       = 0    && Ideal
    this_nPrecoIdealCv     = 0    && IdealCv (arredondado)
    this_nFatorArredonda   = 0    && _FatArred = crSigCdGrp.Arredcs
    this_nValorAcumulado   = 0    && _vacm do TotalPlan
    this_nValorFeitioAcum  = 0    && _vFt  do TotalPlan
    this_nCoeficiente      = 0    && _Coef do TotalPlan
    this_nPacCalcCusts     = 0    && SigCdPac.calccusts numeric(1,0)

    *-- Feitio de venda corrente (cFtioV = LocalPro.cftios) e os dados do
    *-- CrFtio lido por CursorQuery('SigPrFti','CrFtio','Cods', cFtioV). O
    *-- legado zera o Fator quando Not Empty(cFtioV) And CrFtio.Acrescs = 0
    *-- And CrFtio.Valors = 0 And CrFtio.tpftios <> 3.
    this_cFeitioVenda      = ""   && cFtioV = LocalPro.cftios char(2)

    *==========================================================================
    * GRUPO M - Dados do movimento (cursores do form PAI)
    *
    * btnConfirmar monta a chave e a operacao:
    *   lcOpe  = Iif(crSigCdOpe.Opers = 1, [E],
    *            Iif(crSigCdOpe.Opers = 2, [S],
    *            Iif(crSigCdOpe.Opers = 3, crSigCdOpe.OpePads,
    *                                      crTpmMvItn.Opers)))
    *   lcepn  = TprMvCab.Emps + TprMvCab.Dopes + Str(TprMvCab.Numes, 6)
    * O lcepn eh chave POSICIONAL: Emps char(3) + Dopes char(20) +
    * Str(Numes,6) = 29 caracteres, exatamente a largura de
    * SigSubMv.empdopnums char(29). Montar com ALLTRIM nas partes produz uma
    * chave curta que NUNCA casa (regra #42) - usar PADR(Emps,3) +
    * PADR(Dopes,20) + STR(Numes,6).
    *==========================================================================
    this_cEmps             = ""   && SigSubMv.emps       char(3)
    this_cDopes            = ""   && SigSubMv.dopes      char(20)
    this_nNumes            = 0    && SigSubMv.numes      numeric(6,0)
    this_cEmpDopNums       = ""   && SigSubMv.empdopnums char(29)
    this_nCodBarras        = 0    && SigSubMv.codbarras  numeric(14,0)
    this_cOpers            = ""   && SigSubMv.opers      char(1) - lcOpe
    this_nUnits            = 0    && SigSubMv.units      numeric(15,6)
    this_nUniVals          = 0    && SigSubMv.univals    numeric(15,6)
    this_nUtilizas         = 0    && SigSubMv.utilizas   numeric(4,0)

    *-- Larguras das partes de empdopnums, para o PADR nao ser numero solto.
    this_nTamEmps          = 3    && largura de emps
    this_nTamDopes         = 20   && largura de dopes
    this_nTamNumes         = 6    && digitos de Str(Numes, 6)

    *-- Valores TRANSCRITOS do Iif de lcOpe.
    this_nOperEntrada      = 1    && Opers = 1 -> "E"
    this_nOperSaida        = 2    && Opers = 2 -> "S"
    this_nOperPadrao       = 3    && Opers = 3 -> crSigCdOpe.OpePads
    this_cOperEntrada      = "E"
    this_cOperSaida        = "S"

    *-- Operacao (crSigCdOpe, tabela SigCdOpe) - parametros que comandam
    *-- permissao, preco e cadastro de produto.
    this_cOpeDopes         = ""   && SigCdOpe.dopes    char(20)
    this_nOpeNDopes        = 0    && SigCdOpe.ndopes   numeric(4,0)
    this_nOpePrecoPs       = 0    && SigCdOpe.precops  numeric(2,0)
    this_nOpeOpers         = 0    && SigCdOpe.opers    numeric(1,0)
    this_cOpeOpePads       = ""   && SigCdOpe.opepads  char(1)
    this_nOpeCadProds      = 0    && SigCdOpe.cadprods numeric(1,0)
    this_nOpeItSituas      = 0    && SigCdOpe.itsituas numeric(1,0)
    this_nOpeEPrecos       = 0    && SigCdOpe.eprecos  numeric(1,0)

    *-- Valores TRANSCRITOS dos testes sobre PrecoPs / CadProds / EPrecos:
    *--   PrecoPs = 2 -> o cabecalho parte do CUSTO do item (crTpmMvItn.units)
    *--   PrecoPs = 1 -> o cabecalho parte da VENDA do item
    *--   InList(PrecoPs, 2, 7) escolhe o que o Salvar devolve em units
    *--   InList(CadProds, 1, 3, 4, 5) habilita o btnCadPro
    *--   EPrecos = 2 And PrecoPs = 7 And Utilizas < 10 libera a atualizacao
    this_nPrecoPorCusto    = 2
    this_nPrecoPorVenda    = 1
    this_nPrecoEspecial    = 7
    this_nEPrecoLivre      = 2
    this_nLimiteUtilizas   = 10   && Utilizas < 10 / Utilizas + 10

    *-- Os QUATRO valores de CadProds que habilitam o btnCadPro, TRANSCRITOS
    *-- do InList(crSigCdOpe.CadProds, 1, 3, 4, 5) do Init legado. O 2 fica
    *-- de fora de proposito - nao eh intervalo 1..5, eh lista.
    this_nCadProdPermitido1 = 1
    this_nCadProdPermitido2 = 3
    this_nCadProdPermitido3 = 4
    this_nCadProdPermitido4 = 5

    *-- Larguras ORIGINAIS das duas colunas de CUSTO da grade (Column4
    *-- "Valor" e Column6 "Total", Width = 100 as duas no dump). Ficam em
    *-- propriedade porque o Init legado as zera quando falta o acesso
    *-- "CUSCOMPO" (Width = 0) - sem guardar o valor original nao haveria
    *-- como REEXIBIR as colunas para quem tem o acesso.
    this_nLarguraColValor  = 100  && Column4.Width do dump
    this_nLarguraColTotal  = 100  && Column6.Width do dump

    *-- nIdentFixa de crSigOpCdd, 4o argumento do Do Form SigOpRef chamado
    *-- pelo btnCadPro.
    this_nIdentFixa        = 0    && crSigOpCdd.nIdentFixa

    *-- lAutPreco do form PAI: primeira das tres alternativas que autorizam a
    *-- pergunta "Atualiza preco?" no Salvar.
    this_lAutPrecoPai      = .F.  && ParentForm.lAutPreco

    *-- Resposta do usuario a pergunta "Atualiza preco?" (MessageBox 4+32+256,
    *-- que no sistema novo eh MsgConfirma e devolve LOGICO - regra #7).
    this_lAtualizaPreco    = .F.

    *==========================================================================
    * GRUPO N - Tabelas envolvidas (nomes EXATOS do banco - PILAR 2)
    *==========================================================================
    this_cTabelaSubCompo   = "SigSubCp"   && substituicao de composicao (principal)
    this_cTabelaCompo      = "SigPrCpo"   && composicao original do produto
    this_cTabelaSubMov     = "SigSubMv"   && composicao do item de movimento
    this_cTabelaProduto    = "SigCdPro"   && produto / materia-prima
    this_cTabelaGrupo      = "SigCdGrp"   && grupo do produto
    this_cTabelaMoeda      = "SigCdMoe"   && moeda e moeda equivalente
    this_cTabelaUnidade    = "SigCdUni"   && unidade (fator / bloqueio fracao)
    this_cTabelaFeitio     = "SigPrFti"   && feitio - cabecalho
    this_cTabelaFeitioItem = "SigPrFto"   && feitio - coeficientes
    this_cTabelaParametro  = "SigCdPac"   && parametro CalcCusts

    *==========================================================================
    * GRUPO O - Aliases dos cursores PROPRIOS (PILAR 3 - prefixo cursor_4c_)
    *
    * Correspondencia com o legado:
    *   LocalCompo   -> this_cCursorCompo        (alias ligado ao grdCompo)
    *   (novo)       -> this_cCursorCompoTmp     (destino do SQLEXEC; o alias
    *                                             do Grid nunca recebe SQLEXEC,
    *                                             senao o ColumnCount vai a
    *                                             zero e a grade fica branca)
    *   LocalPro     -> this_cCursorProduto
    *   crSigSubCp   -> this_cCursorSubCompo
    *   TmpCompo     -> this_cCursorCompoOrig
    *   CrMtPrima    -> this_cCursorMtPrima
    *   TmpSub       -> this_cCursorSubstituto
    *   crSigCdGrp   -> this_cCursorGrupo
    *   crMoe        -> this_cCursorMoeda
    *   crTmp        -> this_cCursorUnidade
    *   LocalUni     -> this_cCursorUnidadeFator
    *   crSomaGru    -> this_cCursorSomaGrupo
    *   ItCompo      -> this_cCursorItemCompo
    *   TotGrupo     -> this_cCursorTotGrupo
    *   TotGrupo2    -> this_cCursorTotGrupo2
    *   CsGrade      -> this_cCursorCsGrade
    *   LocalTGrupo  -> this_cCursorTotGrupoLin
    *   TmpFtio      -> this_cCursorFeitio
    *   TmpFtioC     -> this_cCursorFeitioItem
    *   CrFtio       -> this_cCursorFeitioVenda
    *   crtmp        -> this_cCursorTotTmp       (o do TotalGrupo, que agrupa
    *                                             Cgrus/Moeds/Pcuss/Qtds)
    *==========================================================================
    this_cCursorCompo        = "cursor_4c_Compo"
    this_cCursorCompoTmp     = "cursor_4c_CompoTmp"
    this_cCursorProduto      = "cursor_4c_Produto"
    this_cCursorSubCompo     = "cursor_4c_SubCompo"
    this_cCursorCompoOrig    = "cursor_4c_CompoOrig"
    this_cCursorMtPrima      = "cursor_4c_MtPrima"
    this_cCursorSubstituto   = "cursor_4c_Substituto"
    this_cCursorGrupo        = "cursor_4c_Grupo"
    this_cCursorMoeda        = "cursor_4c_Moeda"
    this_cCursorUnidade      = "cursor_4c_Unidade"
    this_cCursorUnidadeFator = "cursor_4c_UnidadeFator"
    this_cCursorSomaGrupo    = "cursor_4c_SomaGrupo"
    this_cCursorItemCompo    = "cursor_4c_ItemCompo"
    this_cCursorTotGrupo     = "cursor_4c_TotGrupo"
    this_cCursorTotGrupo2    = "cursor_4c_TotGrupo2"
    this_cCursorCsGrade      = "cursor_4c_CsGrade"
    this_cCursorTotGrupoLin  = "cursor_4c_TotGrupoLin"
    this_cCursorFeitio       = "cursor_4c_Feitio"
    this_cCursorFeitioItem   = "cursor_4c_FeitioItem"
    this_cCursorFeitioVenda  = "cursor_4c_FeitioVenda"
    this_cCursorTotTmp       = "cursor_4c_TotTmp"

    *-- Nomes dos TAGs: TotGrupo / TotGrupo2 usam
    *-- Index On Grupo + Moeda Tag GruMoe e CsGrade usa
    *-- Index On Tipos + Str(Ordem,3) + Cpros Tag Ordem. Ficam em propriedade
    *-- para que o SET ORDER TO TAG use sempre o mesmo nome que o INDEX ON
    *-- criou.
    this_cTagGrupoMoeda      = "GruMoe"
    this_cTagOrdem           = "Ordem"
    this_cTagMats            = "mats"
    this_cTagDcompos         = "dcompos"
    this_cTagCpros           = "CPros"
    this_cTagDpros           = "DPros"

    *==========================================================================
    * GRUPO P - Cursores do form PAI (nomes PRESERVADOS)
    *
    * Estes cursores NAO sao criados aqui: pertencem ao form PAI e chegam pela
    * data session compartilhada (Set DataSession to pnDatSes). Renomea-los
    * quebraria o contrato com o pai, que continua lendo e gravando nos nomes
    * do Fortyus - por isso o PILAR 3 nao se aplica a eles.
    *   CrSigSubMv  composicao do item de movimento (a tela EDITA este cursor)
    *   crTpmMvItn  item de movimento corrente (units, citens, Utilizas, Opers,
    *               codbarras, Cpros)
    *   TprMvCab    cabecalho do movimento (Emps, Dopes, Numes)
    *   crSigCdOpe  operacao (PrecoPs, Opers, OpePads, CadProds, ItSituas,
    *               nDopes, EPrecos)
    *   crSigOpCdd  configuracao do documento (nIdentFixa)
    *   crSigCdPac  parametro de calculo de custo (CalcCusts)
    *   crSigCdPam  parametro geral (lido com Go Top antes de atribuir a venda)
    *   crGrade     cursor que o Salvar devolve ao pai, com pVens as pcompos
    *==========================================================================
    this_cCursorSubMvPai     = "CrSigSubMv"
    this_cCursorItemMvPai    = "crTpmMvItn"
    this_cCursorCabMvPai     = "TprMvCab"
    this_cCursorOperacaoPai  = "crSigCdOpe"
    this_cCursorDocumentoPai = "crSigOpCdd"
    this_cCursorParCustoPai  = "crSigCdPac"
    this_cCursorParGeralPai  = "crSigCdPam"
    this_cCursorGradePai     = "crGrade"

    *==========================================================================
    * GRUPO Q - Estado do dialogo
    *==========================================================================
    *-- .T. quando o usuario fechou pelo Salvar (btnConfirmar) e portanto as
    *-- linhas da grade devem ser devolvidas ao form pai; .F. no Cancelar
    *-- (btnSair), que apenas reabilita o pai e libera a tela.
    this_lConfirmado         = .F.

    *-- Quantidade de linhas carregadas na grade (Reccount do cursor da
    *-- composicao). O legado testa If Reccount('LocalCompo') = 0 para decidir
    *-- entre os dois caminhos de montagem.
    this_nQtdeItens          = 0

    *-- .T. quando a grade foi montada pelo caminho alternativo (a partir de
    *-- SigPrCpo + SigSubCp por CodTams), e nao pelo cursor do movimento.
    *-- Os dois caminhos trazem conjuntos de colunas diferentes, e saber qual
    *-- rodou evita ler coluna que aquele caminho nao preencheu.
    this_lUsouCompoOriginal  = .F.

    *-- Mensagens de validacao TRANSCRITAS do legado, em CHR() porque .prg nao
    *-- aceita acento literal (regra #4). Ficam em propriedade para que o
    *-- texto exibido ao usuario seja identico em todos os pontos que o usam.
    this_cMsgQtdeNegativa    = ""
    this_cMsgPesoNegativo    = ""
    this_cMsgCompoInvalida    = ""
    this_cMsgFracaoBloqueada = ""
    this_cMsgAtualizaPreco   = ""

    *==========================================================================
    * Init - Inicializa o Business Object
    *
    * Define a tabela principal (SigSubCp) e a chave primaria REAL (cidchaves,
    * constraint pk_sigsubcp em docs/schema.sql), fixa os valores constantes
    * transcritos do legado e zera o estado herdado de BusinessBase.
    *
    * NAO sobrescreve Inserir() / Atualizar() / ExecutarExclusao(): nesta tela
    * cada destino de escrita do legado eh CURSOR (CrSigSubMv e crGrade, do
    * form PAI) e o acesso remoto eh 100% Select - quem grava em tabela eh o
    * form pai, pelo calc_valite() chamado no fim do Salvar. O comportamento
    * padrao herdado de BusinessBase (recusar a gravacao e reportar pelo
    * ExibirFalha do Salvar) ja eh o correto aqui, e escrever um INSERT neste
    * BO significaria inventar persistencia que o legado nao tem.
    *
    * RETURN fica FORA do TRY/CATCH (regra #1): o resultado vai para a flag
    * loc_lResultado e eh devolvido depois do ENDTRY.
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado, loc_oErro
        loc_lResultado = .F.

        TRY
            DODEFAULT("SigSubCp")

            THIS.this_cTabela     = "SigSubCp"
            THIS.this_cCampoChave = "cidchaves"

            *-- Tabelas auxiliares (nomes EXATOS do banco - PILAR 2).
            THIS.this_cTabelaSubCompo   = "SigSubCp"
            THIS.this_cTabelaCompo      = "SigPrCpo"
            THIS.this_cTabelaSubMov     = "SigSubMv"
            THIS.this_cTabelaProduto    = "SigCdPro"
            THIS.this_cTabelaGrupo      = "SigCdGrp"
            THIS.this_cTabelaMoeda      = "SigCdMoe"
            THIS.this_cTabelaUnidade    = "SigCdUni"
            THIS.this_cTabelaFeitio     = "SigPrFti"
            THIS.this_cTabelaFeitioItem = "SigPrFto"
            THIS.this_cTabelaParametro  = "SigCdPac"

            *-- Programas e acoes do fChecaAcesso, transcritos do legado.
            THIS.this_cProgramaCusto   = "CUSCOMPO"
            THIS.this_cProgramaProduto = "SIGCDPRO"
            THIS.this_cAcaoInserir     = "INSERIR"
            THIS.this_cAcaoAlterar     = "ALTERAR"

            *-- Constantes de regra de negocio (CalcPreco / TotalPlan).
            THIS.this_nTpCalcPorMoeda    = 3
            THIS.this_nTpCalcSemAjuste   = 2
            THIS.this_nTpCalcCustoFeitio = 4
            THIS.this_nAtuCompIgnora     = 2
            THIS.this_nCalcCustoSemPeso  = 2
            THIS.this_nMtPrimaTipo1      = 1
            THIS.this_nMtPrimaTipo2      = 2
            THIS.this_nFiltroCustos      = 1
            THIS.this_nFatorUnitario     = 1
            THIS.this_cQtEqualNao        = "S"
            THIS.this_nRespCadSim        = 1
            THIS.this_cBloqueiaFracao    = "S"
            THIS.this_nAplsCusIgnora     = 1
            THIS.this_nDivMultMultiplica = 1
            THIS.this_nTpFtioEspecial    = 3

            *-- Constantes da operacao e do preco.
            THIS.this_nOperEntrada     = 1
            THIS.this_nOperSaida       = 2
            THIS.this_nOperPadrao      = 3
            THIS.this_cOperEntrada     = "E"
            THIS.this_cOperSaida       = "S"
            THIS.this_nPrecoPorCusto   = 2
            THIS.this_nPrecoPorVenda   = 1
            THIS.this_nPrecoEspecial   = 7
            THIS.this_nEPrecoLivre     = 2
            THIS.this_nLimiteUtilizas  = 10

            *-- InList(crSigCdOpe.CadProds, 1, 3, 4, 5) - lista, nao faixa.
            THIS.this_nCadProdPermitido1 = 1
            THIS.this_nCadProdPermitido2 = 3
            THIS.this_nCadProdPermitido3 = 4
            THIS.this_nCadProdPermitido4 = 5

            *-- Larguras originais das colunas de custo (Column4.Width = 100
            *-- e Column6.Width = 100 no dump).
            THIS.this_nLarguraColValor = 100
            THIS.this_nLarguraColTotal = 100

            *-- Larguras das partes de empdopnums char(29): 3 + 20 + 6 = 29.
            *-- A soma tem de fechar com a largura da coluna destino, senao a
            *-- chave posicional nao casa nenhum registro (regra #42).
            THIS.this_nTamEmps  = 3
            THIS.this_nTamDopes = 20
            THIS.this_nTamNumes = 6

            *-- Marcadores de tipo e rotulo das linhas de CsGrade.
            THIS.this_cTipoCusto   = "C"
            THIS.this_cTipoVenda   = "V"
            THIS.this_cRotuloCusto = "Custo"

            *-- Nomes dos TAGs dos indices dos cursores locais.
            THIS.this_cTagGrupoMoeda = "GruMoe"
            THIS.this_cTagOrdem      = "Ordem"
            THIS.this_cTagMats       = "mats"
            THIS.this_cTagDcompos    = "dcompos"
            THIS.this_cTagCpros      = "CPros"
            THIS.this_cTagDpros      = "DPros"

            *-- Aliases dos cursores proprios (PILAR 3).
            THIS.this_cCursorCompo        = "cursor_4c_Compo"
            THIS.this_cCursorCompoTmp     = "cursor_4c_CompoTmp"
            THIS.this_cCursorProduto      = "cursor_4c_Produto"
            THIS.this_cCursorSubCompo     = "cursor_4c_SubCompo"
            THIS.this_cCursorCompoOrig    = "cursor_4c_CompoOrig"
            THIS.this_cCursorMtPrima      = "cursor_4c_MtPrima"
            THIS.this_cCursorSubstituto   = "cursor_4c_Substituto"
            THIS.this_cCursorGrupo        = "cursor_4c_Grupo"
            THIS.this_cCursorMoeda        = "cursor_4c_Moeda"
            THIS.this_cCursorUnidade      = "cursor_4c_Unidade"
            THIS.this_cCursorUnidadeFator = "cursor_4c_UnidadeFator"
            THIS.this_cCursorSomaGrupo    = "cursor_4c_SomaGrupo"
            THIS.this_cCursorItemCompo    = "cursor_4c_ItemCompo"
            THIS.this_cCursorTotGrupo     = "cursor_4c_TotGrupo"
            THIS.this_cCursorTotGrupo2    = "cursor_4c_TotGrupo2"
            THIS.this_cCursorCsGrade      = "cursor_4c_CsGrade"
            THIS.this_cCursorTotGrupoLin  = "cursor_4c_TotGrupoLin"
            THIS.this_cCursorFeitio       = "cursor_4c_Feitio"
            THIS.this_cCursorFeitioItem   = "cursor_4c_FeitioItem"
            THIS.this_cCursorFeitioVenda  = "cursor_4c_FeitioVenda"
            THIS.this_cCursorTotTmp       = "cursor_4c_TotTmp"

            *-- Aliases dos cursores do form PAI (nomes do Fortyus mantidos).
            THIS.this_cCursorSubMvPai     = "CrSigSubMv"
            THIS.this_cCursorItemMvPai    = "crTpmMvItn"
            THIS.this_cCursorCabMvPai     = "TprMvCab"
            THIS.this_cCursorOperacaoPai  = "crSigCdOpe"
            THIS.this_cCursorDocumentoPai = "crSigOpCdd"
            THIS.this_cCursorParCustoPai  = "crSigCdPac"
            THIS.this_cCursorParGeralPai  = "crSigCdPam"
            THIS.this_cCursorGradePai     = "crGrade"

            *-- Mensagens do legado, montadas com CHR() (regra #4):
            *--   'Quantidade da Composicao nao pode ser negativo!'
            *--   'Peso da composicao nao pode ser negativo!'
            *--   'Composicao Invalida !!'
            *--   'Impossivel Informar Quantidade Fracionada para a Unidade (<un>).'
            *--   'Atualiza preco?'
            THIS.this_cMsgQtdeNegativa = "Quantidade da Composi" + CHR(231) + ;
                CHR(227) + "o n" + CHR(227) + "o pode ser negativo!"

            THIS.this_cMsgPesoNegativo = "Peso da composi" + CHR(231) + ;
                CHR(227) + "o n" + CHR(227) + "o pode ser negativo!"

            THIS.this_cMsgCompoInvalida = "Composi" + CHR(231) + CHR(227) + ;
                "o Inv" + CHR(225) + "lida !!"

            THIS.this_cMsgFracaoBloqueada = "Imposs" + CHR(237) + "vel Informar " + ;
                "Quantidade Fracionada para a Unidade "

            THIS.this_cMsgAtualizaPreco = "Atualiza pre" + CHR(231) + "o?"

            *-- Contexto recebido do form pai: tudo vazio ate o Init do form
            *-- repassar os argumentos.
            THIS.this_cCpros          = ""
            THIS.this_nCitem          = 0
            THIS.this_nCitens         = 0
            THIS.this_cCodTams        = ""
            THIS.this_nDataSessionPai = 0
            THIS.this_cModoEscolha    = ""
            THIS.this_cAntCPro        = ""
            THIS.this_cAntDesc        = ""
            THIS.this_nSaldo          = 0

            *-- Cabecalho e permissoes: o legado abre com os quatro valores em
            *-- zero e so depois os preenche a partir do produto e do item.
            THIS.this_nPcus               = 0
            THIS.this_nPcusn              = 0
            THIS.this_nPvensAnterior      = 0
            THIS.this_nPvensn             = 0
            THIS.this_nMkp                = 0
            THIS.this_cTagMkp             = ""
            THIS.this_lPermiteVerCusto    = .F.
            THIS.this_lPermiteCadPro      = .F.
            THIS.this_lPermiteConfirmar   = .F.
            THIS.this_lTemLinhaCorrente   = .F.
            THIS.this_lPermiteEditarGrade = .F.
            THIS.this_cDPro3s             = ""

            *-- Produto-pai (LocalPro).
            THIS.this_cProProduto  = ""
            THIS.this_nProPvens    = 0
            THIS.this_nProPcuss    = 0
            THIS.this_nProMargems  = 0
            THIS.this_cProCftiocs  = ""
            THIS.this_cProCftios   = ""
            THIS.this_nProCustofs  = 0
            THIS.this_nProPvideals = 0
            THIS.this_nProPesoMs   = 0
            THIS.this_nProPftiocs  = 0
            THIS.this_nProPftios   = 0
            THIS.this_cProMoecs    = ""
            THIS.this_cProMoepcs   = ""
            THIS.this_cProMoevs    = ""
            THIS.this_cProMoeCusfs = ""
            THIS.this_cProMoedas   = ""
            THIS.this_cProMftios   = ""
            THIS.this_nProMarkupA  = 0
            THIS.this_cProCgrus    = ""
            THIS.this_nProFcustos  = 0

            *-- Grupo do produto (crSigCdGrp).
            THIS.this_nGrpTpCalcPs   = 0
            THIS.this_nGrpAtuComps   = 0
            THIS.this_nGrpArredcs    = 0
            THIS.this_nGrpMarkAplics = 0
            THIS.this_cGrpMoeMrkaps  = ""
            THIS.this_cGrpDgrus      = ""
            THIS.this_nGrpCvEstims   = 0
            THIS.this_nGrpBPesos     = 0
            THIS.this_nGrpRespCads   = 0
            THIS.this_nGrpMtPrimas   = 0

            *-- Linha corrente da grade.
            THIS.this_cLinhaCpros  = ""
            THIS.this_cMats        = ""
            THIS.this_cDpros       = ""
            THIS.this_nQtds        = 0
            THIS.this_cUnicompos   = ""
            THIS.this_nPesos       = 0
            THIS.this_cCunips      = ""
            THIS.this_cMoeds       = ""
            THIS.this_cReffs       = ""
            THIS.this_nTotas       = 0
            THIS.this_cMatsubs     = ""
            THIS.this_cCidchaves   = ""
            THIS.this_nPcuss       = 0
            THIS.this_nTotascus    = 0
            THIS.this_cCgrus       = ""
            THIS.this_cCats        = ""
            THIS.this_cGrupos      = ""
            THIS.this_nOrdems      = 0
            THIS.this_cMatriz      = ""
            THIS.this_nPvens       = 0
            THIS.this_nChkInstalas = 0
            THIS.this_cEtiqs       = ""
            THIS.this_cTipos       = ""

            *-- Universo de substitutos (TmpSub).
            THIS.this_cSubMats      = ""
            THIS.this_cSubDcompos   = ""
            THIS.this_nSubPcompos   = 0
            THIS.this_cSubUnicompos = ""
            THIS.this_cSubMoeds     = ""
            THIS.this_cSubCunips    = ""

            *-- Catalogo de materia-prima (CrMtPrima).
            THIS.this_cMpCpros      = ""
            THIS.this_cMpDpros      = ""
            THIS.this_cMpDpro3s     = ""
            THIS.this_cMpCgrus      = ""
            THIS.this_nMpMontaDescs = 0
            THIS.this_nMpMtPrimas   = 0
            THIS.this_cMpTipos      = ""
            THIS.this_nMpCustos     = 0
            THIS.this_nMpPcuss      = 0
            THIS.this_cMpCunis      = ""
            THIS.this_cMpMoevs      = ""
            THIS.this_nMpPvens      = 0
            THIS.this_cMpCunips     = ""

            *-- Moeda e cotacoes. O Qtdeqs corrente nasce em 1, que eh o valor
            *-- neutro usado pelo legado quando nao ha moeda equivalente.
            THIS.this_cMoeCmoes       = ""
            THIS.this_cMoeDmoes       = ""
            THIS.this_cMoeMoeqs       = ""
            THIS.this_nMoeQtdeqs      = 0
            THIS.this_nCotCusto       = 0
            THIS.this_nCotPeso        = 0
            THIS.this_nCotVenda       = 0
            THIS.this_nCotCustoFinal  = 0
            THIS.this_nCotMoedaIdeal  = 0
            THIS.this_nCotFeitio      = 0
            THIS.this_nCotMaterial    = 0
            THIS.this_nQtdEquivalente = 1

            *-- Unidade.
            THIS.this_nUniFators     = 0
            THIS.this_cUniQtEqualps  = ""
            THIS.this_cUniBlqQtdFrac = ""
            THIS.this_cUniCunis      = ""

            *-- Feitio.
            THIS.this_cFtiCods     = ""
            THIS.this_nFtiAcrescs  = 0
            THIS.this_nFtiValors   = 0
            THIS.this_nFtiTpFtios  = 0
            THIS.this_cFtiMoedas   = ""
            THIS.this_nFtiAplsCus  = 0
            THIS.this_nFtiDivMults = 0
            THIS.this_cFtoCods     = ""
            THIS.this_cFtoCgrus    = ""
            THIS.this_cFtoCpros    = ""
            THIS.this_nFtoCoefs    = 0
            THIS.this_nFtoSeqs     = 0
            THIS.this_cFtoDgrus    = ""
            THIS.this_cFtoDpros    = ""
            THIS.this_cFeitioVenda = ""

            *-- Totalizacao.
            THIS.this_cTotGrupoGrupo    = ""
            THIS.this_nTotGrupoValGrupo = 0
            THIS.this_cTotGrupoMoeda    = ""
            THIS.this_nTotGrupoEstimado = 0
            THIS.this_cCsGradeTipos     = ""
            THIS.this_nCsGradeOrdem     = 0
            THIS.this_cCsGradeCpros     = ""
            THIS.this_cCsGradeDpros     = ""
            THIS.this_nCsGradeTotas     = 0
            THIS.this_nCsGradeCoefs     = 0
            THIS.this_nCsGradeValos     = 0
            THIS.this_nCsGradeTotalG    = 0
            THIS.this_nCsGradeAcumulas  = 0
            THIS.this_cTGrupoGrupo      = ""
            THIS.this_cTGrupoCpros      = ""
            THIS.this_cTGrupoMoeda      = ""
            THIS.this_nTGrupoValGrupo   = 0

            *-- Resultado do calculo.
            THIS.this_nCustoTotal       = 0
            THIS.this_nTotalQtde        = 0
            THIS.this_nCusto            = 0
            THIS.this_nFatorPeso        = 0
            THIS.this_nFatorMargem      = 0
            THIS.this_nValorFeitio      = 0
            THIS.this_nValorFeitioCusto = 0
            THIS.this_nCustoFinal       = 0
            THIS.this_nPrecoIdeal       = 0
            THIS.this_nPrecoIdealCv     = 0
            THIS.this_nFatorArredonda   = 0
            THIS.this_nValorAcumulado   = 0
            THIS.this_nValorFeitioAcum  = 0
            THIS.this_nCoeficiente      = 0
            THIS.this_nPacCalcCusts     = 0

            *-- Dados do movimento.
            THIS.this_cEmps          = ""
            THIS.this_cDopes         = ""
            THIS.this_nNumes         = 0
            THIS.this_cEmpDopNums    = ""
            THIS.this_nCodBarras     = 0
            THIS.this_cOpers         = ""
            THIS.this_nUnits         = 0
            THIS.this_nUniVals       = 0
            THIS.this_nUtilizas      = 0
            THIS.this_cOpeDopes      = ""
            THIS.this_nOpeNDopes     = 0
            THIS.this_nOpePrecoPs    = 0
            THIS.this_nOpeOpers      = 0
            THIS.this_cOpeOpePads    = ""
            THIS.this_nOpeCadProds   = 0
            THIS.this_nOpeItSituas   = 0
            THIS.this_nOpeEPrecos    = 0
            THIS.this_nIdentFixa     = 0
            THIS.this_lAutPrecoPai   = .F.
            THIS.this_lAtualizaPreco = .F.

            *-- Estado do dialogo.
            THIS.this_lConfirmado        = .F.
            THIS.this_nQtdeItens         = 0
            THIS.this_lUsouCompoOriginal = .F.

            *-- Estado de edicao herdado de BusinessBase: este dialogo nao
            *-- entra em edicao de registro de tabela.
            THIS.this_lEmEdicao       = .F.
            THIS.this_lNovoRegistro   = .F.
            THIS.this_lDadosAlterados = .F.
            THIS.this_cMensagemErro   = ""
            THIS.this_lErroExibido    = .F.

            loc_lResultado = .T.

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro("Erro ao inicializar SigSubCpBO:" + CHR(13) + ;
                    loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Carrega as propriedades da LINHA CORRENTE da grade
    * (GRUPO E) a partir do cursor informado (tipicamente
    * THIS.this_cCursorCompo = "cursor_4c_Compo", equivalente ao LocalCompo
    * do legado).
    *
    * As colunas Etiqs/Tipos so existem quando a grade foi montada pelo
    * caminho alternativo (a partir de SigPrCpo - ver GRUPO E e
    * this_lUsouCompoOriginal); por isso levam guarda de TYPE() e nao
    * simplesmente SELECT direto, mesmo o cursor nascendo com a UNIAO das
    * colunas dos dois caminhos (regra dos forms OPERACIONAIS: ordem de
    * campos identica em todo CREATE CURSOR).
    *
    * SELECT (par_cAliasCursor) primeiro - nunca campo, que eh
    * sintaxe invalida em VFP9.
    *==========================================================================
    PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor) AND !EOF(par_cAliasCursor)
            SELECT (par_cAliasCursor)

            THIS.this_cLinhaCpros  = TratarNulo(cpros, "")
            THIS.this_cMats        = TratarNulo(mats, "")
            THIS.this_cDpros       = TratarNulo(dpros, "")
            THIS.this_nQtds        = TratarNulo(qtds, 0)
            THIS.this_cUnicompos   = TratarNulo(unicompos, "")
            THIS.this_nPesos       = TratarNulo(pesos, 0)
            THIS.this_cCunips      = TratarNulo(cunips, "")
            THIS.this_cMoeds       = TratarNulo(moeds, "")
            THIS.this_cReffs       = TratarNulo(reffs, "")
            THIS.this_nTotas       = TratarNulo(totas, 0)
            THIS.this_cMatsubs     = TratarNulo(matsubs, "")
            THIS.this_cCidchaves   = TratarNulo(cidchaves, "")
            THIS.this_nPcuss       = TratarNulo(pcuss, 0)
            THIS.this_nTotascus    = TratarNulo(totascus, 0)
            THIS.this_cCgrus       = TratarNulo(cgrus, "")
            THIS.this_cCats        = TratarNulo(cats, "")
            THIS.this_cGrupos      = TratarNulo(grupos, "")
            THIS.this_nOrdems      = TratarNulo(ordems, 0)
            THIS.this_cMatriz      = TratarNulo(matriz, "")
            THIS.this_nPvens       = TratarNulo(pvens, 0)
            THIS.this_nChkInstalas = TratarNulo(chkinstalas, 0)

            IF TYPE(par_cAliasCursor + ".etiqs") != "U"
                THIS.this_cEtiqs = TratarNulo(etiqs, "")
            ELSE
                THIS.this_cEtiqs = ""
            ENDIF

            IF TYPE(par_cAliasCursor + ".tipos") != "U"
                THIS.this_cTipos = TratarNulo(tipos, "")
            ELSE
                THIS.this_cTipos = ""
            ENDIF

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Inserir / Atualizar / ExecutarExclusao - NAO sobrescritos.
    *
    * Reafirmando o que o Init ja documenta: nesta tela TODO destino de
    * escrita do legado eh CURSOR do form PAI (CrSigSubMv no Scan do
    * btnConfirmar, e crGrade devolvido ao fechar) - o acesso a SigSubCp e as
    * demais tabelas auxiliares (SigPrCpo, SigCdPro, SigCdGrp, SigCdMoe,
    * SigCdUni, SigPrFti, SigPrFto, SigCdPac) eh 100% Select em todo o
    * comportamento analisado (comportamento.json nao lista nenhum
    * Insert/Update/Delete contra tabela real, so contra cursores locais
    * como TotGrupo/LocalCompo). Quem persiste em tabela eh o form PAI, via
    * calc_valite(), depois que este dialogo fecha. O comportamento padrao
    * herdado de BusinessBase (recusar a gravacao e reportar pelo
    * ExibirFalha do Salvar) ja eh o correto aqui - sobrescrever esses tres
    * metodos significaria inventar persistencia que o legado nao tem.
    *==========================================================================

    *==========================================================================
    * ObterDescricaoProduto - consulta pontual usada pelo
    * FormSigSubCp.BtnCadProClick (Fase 4) quando o usuario gera um
    * codigo de produto novo via FormSigOpRef. Transcricao do legado
    * (btnCadPro.Click):
    *   lStrQuery = [Select cpros, dpros From SigCdPro Where CPros = '<cod>']
    *   If ThisForm.poDataMgr.SqlExecute(lStrQuery,'LocalPro') < 1
    *       MessageBox('Favor Reinicializar o Processo!!!', ...)
    *   EndIf
    * Devolve "" quando o produto nao for encontrado - quem chama decide
    * como reagir (o Form exibe o aviso do legado, sem duplicar o SQL).
    *==========================================================================
    PROCEDURE ObterDescricaoProduto(par_cCodigo)
        LOCAL loc_cDescricao, loc_nResultado

        loc_cDescricao = ""

        IF USED("cursor_4c_CadProTmp")
            USE IN cursor_4c_CadProTmp
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, ;
            "SELECT cpros, dpros FROM SigCdPro WHERE CPros = " + EscaparSQL(par_cCodigo), ;
            "cursor_4c_CadProTmp")

        IF loc_nResultado >= 1 AND USED("cursor_4c_CadProTmp")
            loc_cDescricao = TratarNulo(cursor_4c_CadProTmp.dpros, "")
        ENDIF

        IF USED("cursor_4c_CadProTmp")
            USE IN cursor_4c_CadProTmp
        ENDIF

        RETURN loc_cDescricao
    ENDPROC

    *==========================================================================
    * CarregarCatalogoMateriaPrima - Popula cursor_4c_MtPrima (CrMtPrima do
    * legado), o catalogo de materia-prima usado pelos lookups de Material
    * da grade (Fase 6 - Column1/Column2). Transcrito do Init legado:
    *   Select a.CPros, a.DPros, a.DPro3s, a.CGrus, a.MontaDescs, b.MtPrimas,
    *          Space(20) as Tipos, 1 as Custos, a.pcuss, a.cunis, a.moevs,
    *          a.pvens, a.CuniPs
    *     From SigCdPro a, SigCdGrp b
    *    Where a.CGrus = b.CGrus And b.MtPrimas In(1, 2)
    *    Order By a.CPros
    *   Index On DPros Tag DPros / Index On CPros Tag CPros
    * O filtro MtPrimas In(1,2) eh regra de negocio - define quais grupos
    * sao materia-prima. So depende de gnConnHandle, nao de cursor nenhum
    * do form PAI - pode popular independente da integracao da Fase 7-8.
    *==========================================================================
    PROCEDURE CarregarCatalogoMateriaPrima()
        LOCAL loc_cCursor, loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        loc_cCursor = THIS.this_cCursorMtPrima

        IF USED(loc_cCursor)
            IF CURSORGETPROP("Buffering", loc_cCursor) > 1
                TABLEREVERT(.T., loc_cCursor)
            ENDIF
            USE IN (loc_cCursor)
        ENDIF

        loc_cSQL = "SELECT a.CPros, a.DPros, a.DPro3s, a.CGrus, a.MontaDescs, " + ;
            "b.MtPrimas, SPACE(20) AS Tipos, 1 AS Custos, a.pcuss, a.cunis, " + ;
            "a.moevs, a.pvens, a.CuniPs " + ;
            "FROM SigCdPro a, SigCdGrp b " + ;
            "WHERE a.CGrus = b.CGrus AND b.MtPrimas IN (" + ;
            TRANSFORM(THIS.this_nMtPrimaTipo1) + ", " + TRANSFORM(THIS.this_nMtPrimaTipo2) + ") " + ;
            "ORDER BY a.CPros"

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

        IF loc_nResultado >= 0 AND USED(loc_cCursor)
            SELECT (loc_cCursor)
            INDEX ON DPros TAG (THIS.this_cTagDpros)
            INDEX ON CPros TAG (THIS.this_cTagCpros)
            GO TOP
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarSubstitutosCadastrados - Popula cursor_4c_SubCompo (crSigSubCp
    * do legado), o universo de substituicoes JA CADASTRADAS para o produto
    * corrente. Transcrito do Init legado:
    *   Select * From SigSubCp Where CPros = '<lcpro>' Order By Mats
    *==========================================================================
    PROCEDURE CarregarSubstitutosCadastrados()
        LOCAL loc_cCursor, loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        loc_cCursor = THIS.this_cCursorSubCompo

        IF USED(loc_cCursor)
            IF CURSORGETPROP("Buffering", loc_cCursor) > 1
                TABLEREVERT(.T., loc_cCursor)
            ENDIF
            USE IN (loc_cCursor)
        ENDIF

        loc_cSQL = "SELECT * FROM SigSubCp WHERE CPros = " + ;
            EscaparSQL(THIS.this_cCpros) + " ORDER BY Mats"

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

        IF loc_nResultado >= 0 AND USED(loc_cCursor)
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarComposicaoOriginal - Popula cursor_4c_CompoOrig (TmpCompo do
    * legado), a composicao ORIGINAL do produto. Transcrito do Init legado:
    *   Select a.*, c.chkInstalas From SigPrCpo a
    *     Inner Join SigCdPro b On a.Mats = b.Cpros
    *     Inner Join SigCdGrp c On b.Cgrus = c.Cgrus
    *    Where a.CPros = '<lcpro>' Order By a.Mats
    *==========================================================================
    PROCEDURE CarregarComposicaoOriginal()
        LOCAL loc_cCursor, loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        loc_cCursor = THIS.this_cCursorCompoOrig

        IF USED(loc_cCursor)
            IF CURSORGETPROP("Buffering", loc_cCursor) > 1
                TABLEREVERT(.T., loc_cCursor)
            ENDIF
            USE IN (loc_cCursor)
        ENDIF

        loc_cSQL = "SELECT a.*, c.chkInstalas FROM SigPrCpo a " + ;
            "INNER JOIN SigCdPro b ON a.Mats = b.Cpros " + ;
            "INNER JOIN SigCdGrp c ON b.Cgrus = c.Cgrus " + ;
            "WHERE a.CPros = " + EscaparSQL(THIS.this_cCpros) + " ORDER BY a.Mats"

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

        IF loc_nResultado >= 0 AND USED(loc_cCursor)
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * MontarUniversoSubstitutos - Monta cursor_4c_Substituto (TmpSub do
    * legado), usado pelo lookup de Material/Descricao quando a linha
    * corrente tem matsubs preenchido. Transcrito do dump
    * (Column1.Text1.Valid e Column2.Text1.Valid):
    *   Select mats, dcompos, pcompos, unicompos, moeds, CuniPs
    *     from crSigSubCp where matsubs = <matsubs>
    *   union
    *   Select mats, dcompos, pcompos, unicompos, moeds, CuniPs
    *     from TmpCompo  where mats    = <matsubs>
    *   into cursor TmpSub
    * Indexado por mats E por dcompos - os lookups das colunas 1 e 2
    * pesquisam por tags diferentes (regra #34 - SELECT VFP local com
    * variavel: m. nao se aplica aqui, par_cMatsubs entra so dentro do
    * WHERE de um SELECT local, nao em expressao solta).
    *==========================================================================
    PROCEDURE MontarUniversoSubstitutos(par_cMatsubs)
        LOCAL loc_cCursor, loc_cCursorSub, loc_cCursorOrig, loc_lSucesso
        loc_lSucesso = .F.

        loc_cCursor     = THIS.this_cCursorSubstituto
        loc_cCursorSub  = THIS.this_cCursorSubCompo
        loc_cCursorOrig = THIS.this_cCursorCompoOrig

        IF USED(loc_cCursor)
            USE IN (loc_cCursor)
        ENDIF

        IF USED(loc_cCursorSub) AND USED(loc_cCursorOrig)
            SELECT mats, dcompos, pcompos, unicompos, moeds, CuniPs ;
                FROM (loc_cCursorSub) WHERE matsubs == par_cMatsubs ;
                UNION ;
                SELECT mats, dcompos, pcompos, unicompos, moeds, CuniPs ;
                FROM (loc_cCursorOrig) WHERE mats == par_cMatsubs ;
                INTO CURSOR (loc_cCursor)

            IF USED(loc_cCursor)
                SELECT (loc_cCursor)
                INDEX ON mats    TAG (THIS.this_cTagMats)
                INDEX ON dcompos TAG (THIS.this_cTagDcompos)
                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarProdutoPai - Popula cursor_4c_Produto (LocalPro do legado) e
    * espelha as 20 colunas no GRUPO C. Transcrito do Init legado:
    *
    *   lcQuery = Select a.CPros, a.PVens, a.Pcuss, a.margems, a.Cftiocs,
    *             a.Cftios, a.custofs, a.pvideals, a.PesoMs, a.pftiocs,
    *             a.pftios, a.Moecs, a.Moepcs, a.Moevs, a.MoeCusfs,
    *             a.Moedas, a.Mftios, a.MarkupA, a.cgrus, a.Fcustos
    *               From SigCdPro a Where a.CPros = <lcpro>
    *   thisform.poDataMgr.sqlexecute(lcquery, LocalPro)
    *
    * As 20 colunas foram conferidas uma a uma em docs\schema.sql (UTF-16,
    * Get-Content -Raw - regra #14): todas existem em SigCdPro.
    *
    * As propriedades pcuss / pvens / margems sao o que o painel de preco
    * exibe na abertura (BOParaForm do Form); as outras 17 sao insumo do
    * CalcPreco, que depende dos cursores do form PAI e das cotacoes do dia
    * (ver RecalcularCustoComposicao no Form) - ficam carregadas aqui para
    * que o calculo, quando entrar, nao precise repetir a consulta.
    *==========================================================================
    PROCEDURE CarregarProdutoPai()
        LOCAL loc_cCursor, loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cCursor = THIS.this_cCursorProduto

            IF USED(loc_cCursor)
                IF CURSORGETPROP("Buffering", loc_cCursor) > 1
                    TABLEREVERT(.T., loc_cCursor)
                ENDIF
                USE IN (loc_cCursor)
            ENDIF

            loc_cSQL = "SELECT a.CPros, a.PVens, a.Pcuss, a.margems, a.Cftiocs, " + ;
                "a.Cftios, a.custofs, a.pvideals, a.PesoMs, a.pftiocs, " + ;
                "a.pftios, a.Moecs, a.Moepcs, a.Moevs, a.MoeCusfs, " + ;
                "a.Moedas, a.Mftios, a.MarkupA, a.cgrus, a.Fcustos " + ;
                "FROM " + THIS.this_cTabelaProduto + " a " + ;
                "WHERE a.CPros = " + EscaparSQL(THIS.this_cCpros)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

            IF loc_nResultado >= 0 AND USED(loc_cCursor)
                SELECT (loc_cCursor)
                GO TOP

                IF !EOF()
                    THIS.this_cProProduto  = TratarNulo(CPros, "")
                    THIS.this_nProPvens    = TratarNulo(PVens, 0)
                    THIS.this_nProPcuss    = TratarNulo(Pcuss, 0)
                    THIS.this_nProMargems  = TratarNulo(margems, 0)
                    THIS.this_cProCftiocs  = TratarNulo(Cftiocs, "")
                    THIS.this_cProCftios   = TratarNulo(Cftios, "")
                    THIS.this_nProCustofs  = TratarNulo(custofs, 0)
                    THIS.this_nProPvideals = TratarNulo(pvideals, 0)
                    THIS.this_nProPesoMs   = TratarNulo(PesoMs, 0)
                    THIS.this_nProPftiocs  = TratarNulo(pftiocs, 0)
                    THIS.this_nProPftios   = TratarNulo(pftios, 0)
                    THIS.this_cProMoecs    = TratarNulo(Moecs, "")
                    THIS.this_cProMoepcs   = TratarNulo(Moepcs, "")
                    THIS.this_cProMoevs    = TratarNulo(Moevs, "")
                    THIS.this_cProMoeCusfs = TratarNulo(MoeCusfs, "")
                    THIS.this_cProMoedas   = TratarNulo(Moedas, "")
                    THIS.this_cProMftios   = TratarNulo(Mftios, "")
                    THIS.this_nProMarkupA  = TratarNulo(MarkupA, 0)
                    THIS.this_cProCgrus    = TratarNulo(cgrus, "")
                    THIS.this_nProFcustos  = TratarNulo(Fcustos, 0)
                ENDIF

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Falha ao carregar o produto " + ;
                    ALLTRIM(THIS.this_cCpros) + CHR(13) + CapturarErroSQL()
                MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o (LocalPro)")
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Produto")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarContextoDoPai - Le os CURSORES DO FORM PAI (compartilhados pela
    * data session - ver cabecalho do Form) e espelha nas propriedades do
    * GRUPO M. Transcrito do Init legado, que consulta os quatro cursores
    * DIRETO, sem guarda:
    *
    *   crSigCdOpe -> nDopes / PrecoPs / Opers / OpePads / CadProds /
    *                 ItSituas / EPrecos / Dopes
    *   crTpmMvItn -> citens (lcitem = crTpmMvItn.citens) / units /
    *                 Utilizas / codbarras / Opers
    *   TprMvCab   -> Emps / Dopes / Numes
    *   crSigOpCdd -> nIdentFixa
    *   ParentForm -> lAutPreco
    *
    * ATENCAO ao par citens x pcitem: o legado guarda o PARAMETRO recebido em
    * thisform.citem (this_nCitem, usado para GRAVAR cItem2 no Confirmar) e
    * usa o citens DO CURSOR como filtro da CARGA (this_nCitens). Sao dois
    * valores distintos de proposito - o comentario &&pcitem no dump marca
    * exatamente a troca que o autor fez. Unificar os dois carregaria a
    * composicao de outro item.
    *
    * Aqui, ao contrario do legado, cada leitura e guardada por USED(): o
    * form PAI real desta tela ainda nao foi migrado neste projeto, e sem a
    * guarda o Init da tela estouraria "Alias not found" e o dialogo nao
    * abriria. O que falta vira avaliacao de permissao negativa em
    * ResolverPermissoes, nunca valor chutado.
    *
    * PUBLIC - chamado pelo InicializarForm do Form (regra #51).
    *==========================================================================
    PROCEDURE CarregarContextoDoPai(par_oParentForm)
        LOCAL loc_cOpe, loc_cItn, loc_cCab, loc_cCdd, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cOpe = THIS.this_cCursorOperacaoPai
            loc_cItn = THIS.this_cCursorItemMvPai
            loc_cCab = THIS.this_cCursorCabMvPai
            loc_cCdd = THIS.this_cCursorDocumentoPai

            IF USED(loc_cOpe) AND !EOF(loc_cOpe)
                SELECT (loc_cOpe)
                THIS.this_cOpeDopes    = TratarNulo(Dopes, "")
                THIS.this_nOpeNDopes   = TratarNulo(nDopes, 0)
                THIS.this_nOpePrecoPs  = TratarNulo(PrecoPs, 0)
                THIS.this_nOpeOpers    = TratarNulo(Opers, 0)
                THIS.this_cOpeOpePads  = TratarNulo(OpePads, "")
                THIS.this_nOpeCadProds = TratarNulo(CadProds, 0)
                THIS.this_nOpeItSituas = TratarNulo(ItSituas, 0)
                THIS.this_nOpeEPrecos  = TratarNulo(EPrecos, 0)
            ENDIF

            IF USED(loc_cItn) AND !EOF(loc_cItn)
                SELECT (loc_cItn)
                *-- lcitem = crTpmMvItn.citens - filtro da CARGA, distinto do
                *-- pcitem recebido (this_nCitem), que grava cItem2.
                THIS.this_nCitens    = TratarNulo(citens, 0)
                THIS.this_nUnits     = TratarNulo(units, 0)
                THIS.this_nUtilizas  = TratarNulo(Utilizas, 0)
                THIS.this_nCodBarras = TratarNulo(codbarras, 0)
                THIS.this_cOpers     = TratarNulo(Opers, "")
            ENDIF

            IF USED(loc_cCab) AND !EOF(loc_cCab)
                SELECT (loc_cCab)
                THIS.this_cEmps  = TratarNulo(Emps, "")
                THIS.this_cDopes = TratarNulo(Dopes, "")
                THIS.this_nNumes = TratarNulo(Numes, 0)

                *-- Chave POSICIONAL de SigSubMv (char(29) = 3 + 20 + 6): o
                *-- padding FAZ PARTE da chave, nunca ALLTRIM nas partes
                *-- (regra #42). Mesma montagem do Confirmar - aqui ela fica
                *-- guardada para quem precisar da chave sem reler o cursor.
                THIS.this_cEmpDopNums = PADR(THIS.this_cEmps, THIS.this_nTamEmps) + ;
                    PADR(THIS.this_cDopes, THIS.this_nTamDopes) + ;
                    STR(THIS.this_nNumes, THIS.this_nTamNumes)
            ENDIF

            IF USED(loc_cCdd) AND !EOF(loc_cCdd)
                SELECT (loc_cCdd)
                THIS.this_nIdentFixa = TratarNulo(nIdentFixa, 0)
            ENDIF

            *-- ParentForm.lAutPreco: primeira das tres alternativas que
            *-- autorizam a pergunta "Atualiza preco?" no Confirmar. O nome
            *-- do legado e o do PILAR 3 sao aceitos nesta ordem, porque o
            *-- form chamador pode ser legado (wrapper de VCX) ou migrado.
            IF VARTYPE(par_oParentForm) = "O" AND !ISNULL(par_oParentForm)
                IF PEMSTATUS(par_oParentForm, "lAutPreco", 5)
                    THIS.this_lAutPrecoPai = ConverterParaLogico(par_oParentForm.lAutPreco)
                ELSE
                    IF PEMSTATUS(par_oParentForm, "this_lAutPreco", 5)
                        THIS.this_lAutPrecoPai = ConverterParaLogico(par_oParentForm.this_lAutPreco)
                    ENDIF
                ENDIF
            ENDIF

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Contexto do Movimento")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ResolverPermissoes - APURA as quatro permissoes da tela e GRAVA no BO.
    * Transcrito do Init legado:
    *
    *   container1.Visible = fChecaAcesso(padl(crSigCdOpe.nDopes,8,0), CUSCOMPO)
    *
    *   With ThisForm.btnCadPro
    *     llVis = (InList(crSigCdOpe.CadProds,1,3,4,5)) And
    *             fChecaAcesso(SIGCDPRO, INSERIR) And
    *             InList(ThisForm.ParentForm.Op_Escolha, INSERIR, ALTERAR)
    *     .Enabled = llVis
    *   Endwith
    *
    *   cntBotoes.btnConfirmar.Enabled = InList(ParentForm.Op_Escolha, INSERIR, ALTERAR)
    *   cmdgSubCp.When  -> Inlist(ThisForm.pcEscolha, INSERIR, ALTERAR)
    *
    * As TRES condicoes do btnCadPro COMPOEM - descartar qualquer uma libera
    * o botao indevidamente.
    *
    * O resultado fica NO BO (fonte unica) e so depois eh aplicado nos
    * controles por AjustarBotoesPorModo/HabilitarCampos do Form. Guardar em
    * variavel LOCAL e aplicar direto no .Enabled deixaria as properties
    * mortas - e flag de BO que ninguem escreve vale .F. para sempre,
    * desligando em silencio os botoes que sao a razao de ser da tela.
    *
    * fChecaAcesso EXISTE (Framework\sigacess.PRG, carregada por config.prg)
    * e consulta SigCdAcu no SQL Server. Por isso a chamada eh pulada em
    * modo de teste/validacao de UI: ali nao ha conexao e a funcao PENDURA
    * dentro do CREATEOBJECT do form. Pulando, as duas permissoes que
    * dependem dela ficam no default .F. - a tela abre e nenhuma acao eh
    * liberada por engano.
    *
    * PUBLIC - chamado pelo InicializarForm do Form (regra #51).
    *==========================================================================
    PROCEDURE ResolverPermissoes()
        LOCAL loc_lModoEdita, loc_lCadProdOpe, loc_cProgOpe, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            *-- InList(pcEscolha, INSERIR, ALTERAR) - o MESMO predicado que o
            *-- legado usa no btnCadPro, no btnConfirmar e no When do
            *-- cmdgSubCp. Avaliado UMA vez, para os tres nao divergirem.
            loc_lModoEdita = INLIST(UPPER(ALLTRIM(THIS.this_cModoEscolha)), ;
                THIS.this_cAcaoInserir, THIS.this_cAcaoAlterar)

            *-- InList(crSigCdOpe.CadProds, 1, 3, 4, 5) - os quatro valores
            *-- TRANSCRITOS do dump (o 2 fica de fora de proposito).
            loc_lCadProdOpe = INLIST(THIS.this_nOpeCadProds, ;
                THIS.this_nCadProdPermitido1, THIS.this_nCadProdPermitido2, ;
                THIS.this_nCadProdPermitido3, THIS.this_nCadProdPermitido4)

            THIS.this_lPermiteConfirmar   = loc_lModoEdita
            THIS.this_lPermiteEditarGrade = loc_lModoEdita
            THIS.this_lPermiteCadPro      = loc_lCadProdOpe AND loc_lModoEdita
            THIS.this_lPermiteVerCusto    = .F.

            IF !(TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) AND ;
                    !(TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)

                *-- padl(crSigCdOpe.nDopes, 8, 0) do legado. STR + ALLTRIM
                *-- antes do PADL para a conversao do numeric(4,0) ser
                *-- explicita (PADL sobre numerico deixa o resultado a cargo
                *-- do SET FIXED/DECIMALS corrente).
                loc_cProgOpe = PADL(ALLTRIM(STR(THIS.this_nOpeNDopes, 8, 0)), 8, "0")

                THIS.this_lPermiteVerCusto = ConverterParaLogico( ;
                    fChecaAcesso(loc_cProgOpe, THIS.this_cProgramaCusto))

                THIS.this_lPermiteCadPro = THIS.this_lPermiteCadPro AND ;
                    ConverterParaLogico(fChecaAcesso(THIS.this_cProgramaProduto, ;
                        THIS.this_cAcaoInserir))
            ENDIF

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Resolver Permiss" + CHR(245) + "es")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * AtualizarLinhaCorrente - Return !Eof(LocalCompo), o When do btnCadPro.
    * Separado de ResolverPermissoes de proposito: o When do legado eh
    * reavaliado a CADA mudanca de linha, e ResolverPermissoes consulta o
    * SQL Server (fChecaAcesso) - reunir os dois faria a tela consultar
    * permissao a cada clique na grade.
    *
    * PUBLIC - chamado por AjustarBotoesPorModo do Form (regra #51).
    *==========================================================================
    PROCEDURE AtualizarLinhaCorrente()
        LOCAL loc_cCursor

        loc_cCursor = THIS.this_cCursorCompo

        THIS.this_lTemLinhaCorrente = USED(loc_cCursor) AND !EOF(loc_cCursor)

        RETURN THIS.this_lTemLinhaCorrente
    ENDPROC

    *==========================================================================
    * CarregarComposicaoDoItem - Popula cursor_4c_Compo (LocalCompo do
    * legado), a grade da tela. O legado tem DOIS caminhos, e o segundo so
    * roda quando o primeiro nao traz linha nenhuma:
    *
    * CAMINHO 1 (SELECT VFP local sobre cursores) - a composicao JA
    * SUBSTITUIDA deste item de movimento:
    *   Select a.CPros, a.Mats, a.DPros, a.Qtds, a.cunis as UniCompos,
    *          a.Pesos, a.CuniPs, a.Moevs as Moeds, Space(15) as Reffs,
    *          a.Totas, a.matsubs, a.cidchaves,
    *          Nvl(Nvl(a.units,b.pcompos),c.pcuss) as pcuss,
    *          a.Qtds * Nvl(Nvl(a.units,b.pcompos),c.pcuss) as Totascus,
    *          c.cgrus, a.cats, a.grupos, a.ordems, a.Matriz,
    *          Nvl(c.pvens,0) as pvens, b.chkInstalas
    *     from CrSigSubMv a
    *     left join TmpCompo  b on a.cpros=b.cpros and a.mats=b.mats
    *     left join crMtPrima c on c.cpros = a.mats
    *    where a.cItem2 = lcitem and a.cpros = lcpro into cursor LocalCompo READWRITE
    *
    * CAMINHO 2 (SQLEXEC) - If Reccount(LocalCompo) = 0: a composicao
    * ORIGINAL do produto, substituida pelo TAMANHO informado quando houver
    * registro em SigSubCp para aquele CodTams (comentario do proprio
    * legado: "Tiago - 29/04/2013 - Icaro - Alterado para buscar a
    * composicao substituida pelo tamanho informa, caso nao tenho ai pega da
    * composicao original"), fechando com
    *   Replace all matsubs with <vazio> for IsNull(matsubs) in LocalCompo
    *
    * O Nvl ANINHADO do caminho 1 eh uma CASCATA DE PRECEDENCIA (preco do
    * item de movimento, senao o da composicao original, senao o da
    * materia-prima) e o Totascus usa a MESMA cascata - transcritos como
    * estao, sem simplificar: trocar a ordem gravaria custo errado em
    * silencio (regra #17).
    *
    * As duas consultas produzem conjuntos de colunas DIFERENTES (o caminho
    * 1 traz Totas/cidchaves, o 2 traz Etiqs/Tipos) - por isso o
    * CREATE CURSOR do Form declara a UNIAO das duas listas e a carga entra
    * por cursor TEMPORARIO + ZAP + APPEND FROM DBF(), que casa por NOME e
    * deixa em branco a coluna que o caminho escolhido nao trouxe. Esse
    * desvio pelo temporario tambem eh o que PRESERVA RecordSource,
    * ControlSource e CurrentControl do grid: SQLEXEC/SELECT INTO CURSOR
    * direto no alias da grade zeraria o ColumnCount e a grade viraria um
    * retangulo branco.
    *
    * As colunas do caminho 2 foram conferidas em docs\schema.sql (UTF-16,
    * regra #14): SigPrCpo, SigCdPro, SigSubCp e SigCdGrp tem todas.
    *
    * PUBLIC - chamado por CarregarLista do Form (regra #51).
    *==========================================================================
    PROCEDURE CarregarComposicaoDoItem()
        LOCAL loc_cCursor, loc_cTmp, loc_cSubMv, loc_cOrig, loc_cMtPrima, ;
            loc_cSQL, loc_nResultado, loc_nCitens, loc_cCpros, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cCursor  = THIS.this_cCursorCompo
            loc_cTmp     = THIS.this_cCursorCompoTmp
            loc_cSubMv   = THIS.this_cCursorSubMvPai
            loc_cOrig    = THIS.this_cCursorCompoOrig
            loc_cMtPrima = THIS.this_cCursorMtPrima

            THIS.this_lUsouCompoOriginal = .F.

            IF USED(loc_cTmp)
                IF CURSORGETPROP("Buffering", loc_cTmp) > 1
                    TABLEREVERT(.T., loc_cTmp)
                ENDIF
                USE IN (loc_cTmp)
            ENDIF

            *-- Filtros do caminho 1. Variavel LOCAL referenciada dentro de
            *-- SELECT VFP local EXIGE o prefixo m. - sem ele o VFP resolve o
            *-- identificador como COLUNA e estoura "Column is not found".
            loc_nCitens = THIS.this_nCitens
            loc_cCpros  = THIS.this_cCpros

            IF USED(loc_cSubMv) AND USED(loc_cOrig) AND USED(loc_cMtPrima)
                SELECT a.CPros, a.Mats, a.DPros, a.Qtds, a.cunis AS UniCompos, ;
                       a.Pesos, a.CuniPs, a.Moevs AS Moeds, SPACE(15) AS Reffs, ;
                       a.Totas, a.matsubs, a.cidchaves, ;
                       NVL(NVL(a.units, b.pcompos), c.pcuss) AS pcuss, ;
                       a.Qtds * NVL(NVL(a.units, b.pcompos), c.pcuss) AS Totascus, ;
                       c.cgrus, a.cats, a.grupos, a.ordems, a.Matriz, ;
                       NVL(c.pvens, 0) AS pvens, b.chkInstalas ;
                    FROM (loc_cSubMv) a ;
                    LEFT JOIN (loc_cOrig) b ON a.cpros = b.cpros AND a.mats = b.mats ;
                    LEFT JOIN (loc_cMtPrima) c ON c.cpros = a.mats ;
                    WHERE a.cItem2 = m.loc_nCitens AND a.cpros = m.loc_cCpros ;
                    INTO CURSOR (loc_cTmp) READWRITE
            ENDIF

            *-- If Reccount(LocalCompo) = 0 do legado. Cursor inexistente
            *-- entra no MESMO ramo: o form PAI desta tela ainda nao foi
            *-- migrado, e sem CrSigSubMv o caminho 1 nao traz linha alguma -
            *-- que eh exatamente a condicao que o legado testa.
            IF !USED(loc_cTmp) OR RECCOUNT(loc_cTmp) = 0
                IF USED(loc_cTmp)
                    USE IN (loc_cTmp)
                ENDIF

                loc_cSQL = "SELECT DISTINCT a.CPros, a.Mats, b.DPros, a.UniCompos, " + ;
                    "a.CuniPs, b.Moevs AS Moeds, a.Etiqs, b.Reffs, a.Tipos, " + ;
                    "c.matsubs, a.pcompos AS pcuss, b.cgrus, a.cats, a.grupos, " + ;
                    "a.ordems, a.Matriz, b.pvens, d.chkInstalas, " + ;
                    "CASE WHEN c.Qtds IS NULL THEN a.Qtds ELSE c.Qtds END AS Qtds, " + ;
                    "CASE WHEN c.Pesos IS NULL THEN a.Pesos ELSE c.Pesos END AS Pesos, " + ;
                    "CASE WHEN c.Qtds IS NULL THEN (a.Qtds * a.pcompos) " + ;
                    "ELSE (c.Qtds * a.pcompos) END AS Totascus " + ;
                    "FROM " + THIS.this_cTabelaCompo + " a " + ;
                    "INNER JOIN " + THIS.this_cTabelaProduto + " b ON a.Mats = b.CPros " + ;
                    "LEFT JOIN " + THIS.this_cTabelaSubCompo + " c " + ;
                    "ON a.mats = c.matsubs AND a.cpros = c.cpros " + ;
                    "AND c.CodTams = " + EscaparSQL(THIS.this_cCodTams) + " " + ;
                    "INNER JOIN " + THIS.this_cTabelaGrupo + " d ON b.Cgrus = d.Cgrus " + ;
                    "WHERE a.CPros = " + EscaparSQL(THIS.this_cCpros) + " " + ;
                    "ORDER BY a.Mats"

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cTmp)

                IF loc_nResultado >= 0 AND USED(loc_cTmp)
                    THIS.this_lUsouCompoOriginal = .T.

                    *-- Replace all matsubs with <vazio> for IsNull(matsubs)
                    SELECT (loc_cTmp)
                    REPLACE ALL matsubs WITH "" FOR ISNULL(matsubs)
                ELSE
                    THIS.this_cMensagemErro = "Falha ao carregar a composi" + CHR(231) + ;
                        CHR(227) + "o do produto " + ALLTRIM(THIS.this_cCpros) + ;
                        CHR(13) + CapturarErroSQL()
                    MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o (LocalCompo)")
                ENDIF
            ENDIF

            *-- ZAP + APPEND FROM DBF() no alias da grade: preserva
            *-- RecordSource/ControlSource/CurrentControl do grid, que um
            *-- SELECT INTO CURSOR direto destruiria.
            IF USED(loc_cCursor)
                SELECT (loc_cCursor)
                ZAP

                IF USED(loc_cTmp) AND RECCOUNT(loc_cTmp) > 0
                    SELECT (loc_cCursor)
                    APPEND FROM DBF(loc_cTmp)
                ENDIF

                SELECT (loc_cCursor)
                GO TOP

                THIS.this_nQtdeItens = RECCOUNT(loc_cCursor)
                loc_lSucesso = .T.
            ENDIF

            IF USED(loc_cTmp)
                USE IN (loc_cTmp)
            ENDIF

            THIS.AtualizarLinhaCorrente()
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro ao Carregar Composi" + CHR(231) + CHR(227) + "o")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria - Devolve a chave primaria da linha corrente
    * (SigSubCp.cidchaves char(20), constraint pk_sigsubcp), usada pela
    * auditoria de BusinessBase.
    *
    * PADR ate 20 porque a coluna eh char(20) e a propriedade pode ter sido
    * carregada com ALLTRIM - a chave do Fortyus eh posicional (regra #42).
    * Chave vazia devolve string vazia, sem padding, para nao registrar 20
    * espacos como se fossem uma chave valida.
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave

        loc_cChave = ALLTRIM(NVL(THIS.this_cCidchaves, ""))

        IF EMPTY(loc_cChave)
            loc_cChave = ""
        ELSE
            loc_cChave = PADR(loc_cChave, 20)
        ENDIF

        RETURN loc_cChave
    ENDPROC

ENDDEFINE

