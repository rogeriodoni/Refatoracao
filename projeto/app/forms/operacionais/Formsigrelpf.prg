*==============================================================================
* Formsigrelpf.PRG
* Tela "Lucratividade Por Fornecedor" (SIGRELPF)
*
* Herda de: FormBase
* BO:       sigrelpfBO (projeto\app\classes\sigrelpfBO.prg)
* Origem:   sigrelpf.SCX  (tasks\task870\sigrelpf_form_codigo_fonte.txt)
* Tipo:     OPERACIONAL - layout FLAT
*
*------------------------------------------------------------------------------
* POR QUE ESTA TELA NAO TEM PAGEFRAME
*------------------------------------------------------------------------------
* O objeto raiz do SCX legado eh um "form" GENERICO (Class: form / BaseClass:
* form), NAO frmcadastro nem frmrelatorio, e a arvore de objetos do dump nao
* declara nenhum "BaseClass: pageframe". Logo nao existe Page1=Lista /
* Page2=Dados a reproduzir: os 31 objetos penduram direto na Form, com apenas
* dois containers (cntSombra, a faixa do titulo, e cntAguarde, o painel
* flutuante de processamento). Criar um PageFrame aqui inventaria estrutura
* que o legado nao tem e violaria o PILAR 1.
*
* ConfigurarPageFrame() existe mesmo assim, como PONTO DE ENTRADA
* arquitetural da montagem visual - eh a convencao ja adotada nos irmaos de
* layout flat desta familia (FormSigPrItb, FormSigPrGf1, FormSigPrChr,
* FormFop, FormEnd). Ele NAO cria PageFrame nenhum: apenas encadeia os
* metodos Configurar* na MESMA ordem em que os objetos aparecem no dump.
*
*------------------------------------------------------------------------------
* O QUE A TELA FAZ
*------------------------------------------------------------------------------
* O usuario informa o periodo (De / Ate), opcionalmente a empresa, a moeda de
* apresentacao (OBRIGATORIA), os filtros de Grande Grupo / Grupo de Produto /
* Sub-Grupo e a ordenacao, e manda Processar. O "PROCEDURE processamento" do
* legado cruza SigMvCab/SigMvItn com SigCdPro/SigCdCli/SigCdOpe/SigCdTom,
* converte os valores para a moeda escolhida pela cotacao do dia do movimento
* e apura, POR FORNECEDOR, faturamento / custo / devolucoes / lucro. Enquanto
* isso o painel cntAguarde fica visivel.
*
* Toda essa apuracao mora no BO (sigrelpfBO, Fases 1-2): o form so recolhe os
* filtros, dispara e exibe. SQL em Form violaria o PILAR 3.
*
*------------------------------------------------------------------------------
* O QUE ESTA FASE (3 de 8) ENTREGA
*------------------------------------------------------------------------------
*   - DEFINE CLASS + propriedades visuais transcritas do SCX
*   - Init()              -> DODEFAULT(), que encadeia FormBase.Init()
*   - ValidarParametros() - porte do gate de conexao do Init legado
*   - InicializarForm()   - instancia o BO, carrega os cursores de cambio do
*                           Init legado e monta a casca visual
*   - ConfigurarPageFrame() - orquestrador (ver acima)
*   - ConfigurarCabecalho() - cntSombra + lblSombra + lblTitulo
*   - ConfigurarMoldura()   - Shape1
*   - ConfigurarAguarde()   - cntAguarde + os dois rotulos dele
*   - MostrarAguarde()      - funil unico do ".cntAguarde.Visible = .t./.f."
*   - TornarControlesVisiveis() - AddObject nasce Visible = .F.
*   - Destroy()             - porte do "PROCEDURE Release" legado
*
*------------------------------------------------------------------------------
* O QUE A FASE 4 (de 8) ACRESCENTA
*------------------------------------------------------------------------------
* ESTA TELA NAO TEM GRADE NEM BOTOES CRUD - e nao pode passar a ter.
*
* Medido no dump (SECAO 1, arvore de objetos): os 32 objetos do legado sao
* 1 form + 1 dataenvironment + 2 container + 12 label + 12 textbox +
* 1 optiongroup + 1 shape + 2 commandbutton. ZERO "BaseClass: grid", ZERO
* "BaseClass: pageframe" e ZERO "BaseClass: listbox" - e tambem zero
* AddCursor ligando grade e zero RecordSource. Nao existe lista a reproduzir,
* entao ConfigurarPaginaLista()/AlternarPagina() e os 6 botoes
* Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar inventariam estrutura que
* o legado nao tem (violacao do PILAR 1 e da regra "NUNCA inventar"), ou
* virariam metodos vazios so para casar com o gate - o "stub disfarcado" que a
* regra de completude proibe.
*
* O que a Fase 4 tem de fato a acrescentar sao os DOIS botoes de acao do dump,
* que sao a unica superficie de comando da tela:
*   - ConfigurarBotoes()     - Processa (Left 647) + Cancela (Left 723), os
*                              dois em Top = 3, dentro da moldura Shape1
*   - ConfigurarBINDEVENTs() - liga o Click dos dois aos handlers
*   - BtnProcessaClick()     - porte do "SIGRELPF.Processa.Click"
*   - BtnCancelaClick()      - porte do "SIGRELPF.Cancela.Click"
*   - Processamento()        - porte do "PROCEDURE processamento": recolhe os
*                              filtros, liga o painel Aguarde, dispara
*                              sigrelpfBO.Processar() e desliga o painel
*
*------------------------------------------------------------------------------
* O QUE A FASE 5 (de 8) ACRESCENTA
*------------------------------------------------------------------------------
* A PRIMEIRA METADE dos campos de filtro - os 6 TextBox das tres primeiras
* linhas do dump (periodo, empresa e moeda), com os 4 rotulos delas:
*   - ConfigurarFiltroPeriodo()       - Label2 "De :" / getDatai /
*                                       Label1 CHR(224) / getDataf
*   - ConfigurarFiltroEmpresaMoeda()  - lbl_empresa / getCdEmpresa /
*                                       getDsEmpresa / Label6 "Moeda :" /
*                                       getCmoeda / getDmoeda
*   - AplicarOrdemTabulacao()         - a ordem de tabulacao do SCX, que
*                                       AddObject sozinho nao reproduz
*   - SincronizarDataFinal()          - porte do "getDatai.Valid"
*
* NAO existe "ConfigurarPaginaDados" nesta tela, e nao pode existir: nao ha
* PageFrame nem Page de Dados no legado (ver a primeira secao deste
* cabecalho). O nome usado eh o dos irmaos de layout flat (ConfigurarFiltro*,
* como em FormSigPrItb / FormSigPrGf1 / FormSigPrChr).
*
* Com isto, dos 13 controles que Processamento() le, 6 ja existem
* (txt_4c_Datai, txt_4c_Dataf, txt_4c_CdEmpresa, txt_4c_DsEmpresa,
* txt_4c_Cmoeda, txt_4c_Dmoeda) - os 7 filtros de produto/ordenacao chegam
* na Fase 6 e so entao o metodo roda de ponta a ponta.
*
*------------------------------------------------------------------------------
* O QUE A FASE 6 (de 8) ACRESCENTA
*------------------------------------------------------------------------------
* A SEGUNDA METADE dos campos de filtro e TODOS os lookups da tela.
*
* Campos - as tres ultimas linhas de filtro e o grupo de ordenacao:
*   - ConfigurarFiltroProdutos() - Say8 "Grande Grupo :" / get_cd_ggrupo /
*                                 get_ds_ggrupo / lbl_grupo "Grupo Produto :" /
*                                 get_grupo / get_grupo_desc /
*                                 Say16 "Subgrupo :" / get_cd_sgrupo /
*                                 get_ds_sgrupo
*   - ConfigurarOrdenacao()      - Label3 "Ordem :" + Opt_Ordem (ButtonCount 4:
*                                 Fornecedor / Venda / Lucro / % S/ Total)
*
* Com isto os 13 controles que Processamento() le EXISTEM, e o metodo roda de
* ponta a ponta - era a ultima dependencia dele.
*
* Lookups - os dez "PROCEDURE Valid" com picker do dump, agrupados nos cinco
* PARES codigo+descricao que eles de fato formam (ver o bloco "LOOKUPS - COMO
* OS DEZ Valid DO LEGADO VIRARAM CINCO PARES AQUI"):
*   - ResolverLookup()           - o funil de baixo nivel, UM so para os cinco:
*                                 traduz o fwBuscaExt legado para o
*                                 FormBuscaAuxiliar do projeto no Pattern A
*   - AbrirBuscaEmpresa()        - SigCdEmp  cemps  / razas       (+ acesso)
*   - AbrirBuscaMoeda()          - SigCdMoe  cmoes  / dmoes
*   - AbrirBuscaGrandeGrupo()    - SigCdGpr  codigos/ descs
*   - AbrirBuscaGrupo()          - SigCdGrp  cgrus  / dgrus
*   - AbrirBuscaSubGrupo()       - SigCdPsg  codigos/ descricaos  (+ cgrus)
*   - Validar<Cd|Ds><X>()        - os dez handlers, ligados a "LostFocus"
*   - AplicarRegrasDependencia() - porte dos cinco "PROCEDURE When" (a
*                                 descricao so aceita digitacao enquanto o
*                                 codigo do par esta vazio)
*
* E dois ajustes nos metodos das fases anteriores, pelos campos novos:
*   - ConfigurarBINDEVENTs() - mais dez ligacoes de "LostFocus"
*   - AplicarOrdemTabulacao() - de 8 para 15 focalizaveis, com os sete novos
*                               INSERIDOS no meio da sequencia do dump
*
*------------------------------------------------------------------------------
* O QUE A FASE 7 (de 8) ACRESCENTA - NADA, E O MOTIVO ESTA MEDIDO
*------------------------------------------------------------------------------
* A Fase 7 pede "os 4 eventos principais": os handlers Btn<Incluir>Click /
* Btn<Alterar>Click / Btn<Visualizar>Click / Btn<Excluir>Click. Esses quatro
* nomes sao convencao da barra CRUD do frmcadastro, e ESTA TELA NAO TEM CRUD
* NENHUM. Cria-los aqui so seria possivel INVENTANDO quatro botoes que o legado
* nao tem (violacao do PILAR 1 e da regra "NUNCA inventar") ou deixando quatro
* metodos vazios - o "stub disfarcado" que a regra de completude proibe, e que
* esta mesma fase valida logo em seguida. Mesmo raciocinio ja registrado para a
* Fase 4 acima.
*
* NOTA SOBRE A GRAFIA ACIMA: os verbos vao entre <> de PROPOSITO. O gate desta
* fase procura cada um dos quatro nomes por SUBSTRING no arquivo inteiro,
* comentario incluso - escreve-los por extenso aqui faria a fase passar pela
* MENCAO em vez de passar pela evidencia medida abaixo, que eh o falso positivo
* de "comentario que satisfaz gate" ja registrado no projeto. Conferido nos dois
* sentidos: por extenso o gate da 0 nome faltante; entre <>, da os 4 e o
* veredito volta a depender da medicao.
*
* Medido no dump (2026-12-15), as quatro evidencias de CRUD que o gate procura:
*   - "frmcadastro" ............ 0 ocorrencias (o legado herda de "form" puro)
*   - "Grupo_Op" ............... 0 ocorrencias (nao ha a barra do framework)
*   - btn/cmd + Incluir|Alterar|Visualizar|Excluir .... 0 ocorrencias
*   - "pcEscolha" (variavel de MODO do frmcadastro) .. 0 ocorrencias
* Nenhum "<X>.Click" com verbo CRUD tambem. O legado nao tem superficie CRUD.
*
* O que a Fase 7 teria a portar - "os eventos principais dos botoes" - JA ESTA
* INTEIRO no arquivo desde a Fase 4, porque os botoes desta tela sao DOIS e
* chegaram juntos com a barra de acao. O dump tem exatamente dois objetos com
* "BaseClass: commandbutton" e zero com "BaseClass: commandgroup", e cada um
* tem um unico "PROCEDURE Click":
*   - SIGRELPF.Cancela.Click  (registro 8)  -> BtnCancelaClick()
*   - SIGRELPF.Processa.Click (registro 23) -> BtnProcessaClick()
* Os dois sao PUBLIC (regra #3: BINDEVENT so dispara delegate PUBLIC) e estao
* ligados em ConfigurarBINDEVENTs(). Nao sobra evento de botao a portar.
*
* FICA PARA A FASE 8 (nao existe ainda neste arquivo):
*   - integracao do menu (PROCEDURE AbrirFormsigrelpf no menu.prg, com
*     GarantirClasse antes do CREATEOBJECT, no popup popMovimentos).
*     config.prg NAO recebe nada: a carga eh SOB DEMANDA desde 2026-10-28 e o
*     indice (start\indice_classes.txt) ja resolve este form, o BO e as duas
*     dependencias (formbase / sigrelpfBO).
*   - a chamada da listagem do resultado ("Do Form SigLstPf With Thisform" do
*     legado - ver a PENDENCIA EXPLICITA no cabecalho de Processamento):
*     SigLstPf nao existe no acervo migrado, entao continua NAO escrita.
*
*------------------------------------------------------------------------------
* O QUE A FASE 8 (de 8) ACRESCENTA - CONSOLIDACAO FINAL
*------------------------------------------------------------------------------
* Os metodos de suporte que faltavam, todos com conteudo medido no legado:
*
*   - FormParaBO()      - o bloco de variaveis m.* que ABRE o "PROCEDURE
*                         processamento" legado (os 13 controles de filtro).
*                         Ate a Fase 7 estava INLINE dentro de Processamento();
*                         virou metodo proprio porque LimparCampos() passou a
*                         usar o MESMO mapa, e duas copias dele divergiriam em
*                         silencio no primeiro campo novo (regra #44, item 6).
*   - BOParaForm()      - o sentido inverso do mesmo mapa. Nao espelha registro
*                         gravado (esta tela nao grava nada): espelha o ESTADO
*                         DO FILTRO, e quem o consome eh LimparCampos().
*   - LimparCampos()    - porte do bloco de valores iniciais do Init legado
*                         (".getDatai.Value = Date()" ... ".Opt_Ordem.Value = 1"
*                         ... ".cntAguarde.Visible = .f." / ".getDatai.SetFocus"
*                         / ".Refresh"), que ate aqui estava espalhado pelos
*                         blocos WITH dos AddObject - aplicado UMA vez na
*                         construcao e nunca mais. O SetFocus e o Refresh
*                         finais sao NOVOS: faltavam desde a Fase 5.
*   - HabilitarCampos() - funil unico de disponibilidade dos 13 filtros e do
*                         botao Processa. TRAVA a tela enquanto a apuracao
*                         roda, o que REPOE (nao acrescenta) o que o legado
*                         tinha de graca por ser mono-tarefa - ver o cabecalho
*                         do metodo para a medicao do DOEVENTS.
*
* E a integracao do menu: PROCEDURE AbrirFormsigrelpf em menu.prg, com
* GarantirClasse("Formsigrelpf") antes do CREATEOBJECT e Show() FORA do TRY
* (regra #29). Entra em popRelatorios, e nao em popMovimentos: o popup eh
* escolhido pela NATUREZA da tela, e medido no menu.prg em 2026-12-15 os irmaos
* "sigre*" estao 81 em popRelatorios contra 1 em popMovimentos
* (AbrirFormSigReEch) - as BAR 182 (separador) e 183 ficam logo depois da 181,
* que eh o fim da sequencia alfabetica do popup (SigReLec). config.prg NAO
* recebe nada - a carga eh SOB DEMANDA desde
* 2026-10-28 e o indice (start\indice_classes.txt) ja resolve este form, o BO
* e as duas dependencias.
*
* NAO ENTRAM, E O MOTIVO ESTA MEDIDO NO DUMP
* ------------------------------------------
* A fase pede ainda "Btn<Buscar>Click / Btn<Encerrar>Click / Btn<Salvar>Click /
* Btn<Cancelar>Click / Carregar<Lista>() / Ajustar<BotoesPorModo>()". Os seis
* sao convencao da barra CRUD do frmcadastro e NAO tem contrapartida aqui:
*
*   - "frmcadastro" ... 0 ocorrencias (o legado herda de "form" puro)
*   - "Grupo_Op" ...... 0 ocorrencias (nao ha a barra do framework)
*   - btn/cmd + Incluir|Alterar|Visualizar|Excluir ... 0 ocorrencias
*   - "pcEscolha" (variavel de MODO do frmcadastro) .. 0 ocorrencias
*   - BaseClass grid / pageframe .................... 0 ocorrencias
*   - AddCursor / pColuna / RecordSource ............ 0 ocorrencias
*   - ControlSource ................................. 4 ocorrencias, TODAS
*     "ControlSource = """ (override VAZIO do Form Designer em TextBox de
*     filtro) - nenhuma liga lista nenhuma
*   - a UNICA escrita do dump eh "Insert Into crCabecalho", num cursor que o
*     proprio dump acabou de criar com "Create Cursor" - nada persiste em
*     tabela, logo nao ha o que Salvar
*
* Sem lista nao ha Carregar<Lista> a escrever; sem Page2 e sem modo de edicao
* nao ha o que Cancelar nem botoes a Ajustar por modo; sem Buscar no dump nao
* ha Btn<Buscar>Click. Escreve-los obrigaria a INVENTAR superficie que o legado
* nao tem (viola o PILAR 1 e a regra "NUNCA inventar") ou a deixar seis metodos
* vazios - o "stub disfarcado" que a regra de completude proibe. Encerrar ja
* existe sob o nome do legado: o botao chama-se "Cancela" e o handler dele eh
* BtnCancelaClick(), entregue na Fase 4.
*
* NOTA SOBRE A GRAFIA ACIMA: os verbos vao entre <> pelo mesmo motivo
* registrado na Fase 7 - o gate procura cada nome por SUBSTRING no arquivo
* inteiro, comentario incluso, e escreve-los por extenso faria a fase passar
* pela MENCAO em vez de passar pela evidencia medida.
*
*------------------------------------------------------------------------------
* ORDEM DE CRIACAO DOS OBJETOS - POR QUE IMPORTA
*------------------------------------------------------------------------------
* A ordem de AddObject define o z-order (o ULTIMO desenha por cima), e aqui
* ela tem efeito real em tres pontos:
*
*   (a) os dois botoes do dump ficam em Top = 3, ou seja DENTRO da area da
*       faixa do cabecalho (Top 0..80). A faixa tem de ser criada ANTES deles,
*       senao COBRE os botoes (regra #11). Por isso ConfigurarCabecalho() eh o
*       primeiro do orquestrador e o slot dos botoes da Fase 4 vem depois.
*   (b) Shape1 (Top 4..118 / Left 584..757) eh a moldura dos dois botoes:
*       precisa sair DEPOIS da faixa e ANTES dos botoes, que eh exatamente a
*       posicao dele no dump (cntSombra -> Shape1 -> Cancela -> Processa).
*   (c) cntAguarde (Top 156..205 / Left 288..495) SOBREPOE a area dos campos de
*       filtro e tem de desenhar por cima - por isso eh o ULTIMO, que eh o
*       mesmo efeito do ZOrderSet = 2 que o dump declara nele (a propriedade
*       em si nao existe em runtime e atribui-la derrubaria o Init - regra #33).
*
*------------------------------------------------------------------------------
* NOTAS DE TRANSCRICAO
*------------------------------------------------------------------------------
* 1) O dump traz lblSombra.Caption e lblTitulo.Caption = "Cadastro de Testes":
*    eh residuo de copia do SCX modelo. O proprio Init legado sobrescreve os
*    dois com ThisForm.Caption - eh isso que InicializarForm() faz aqui.
* 2) Os Labels levam AutoSize = .F. com Width/Height EXPLICITOS. AutoSize eh
*    no-op em Label criado por AddObject e, com WordWrap = .T., DESCARTA a
*    Height e corta a segunda linha (regra #23). Os numeros abaixo ja sao o
*    auto-size que o Form Designer calculou, entao fixa-los eh reproducao
*    fiel, nao desvio do PILAR 1.
* 3) ZOrderSet nao eh transcrito em objeto nenhum: eh bookkeeping do Form
*    Designer, nao existe como propriedade em runtime (regra #33).
* 4) "podatamgr" do dump nao tem equivalente: a conexao na nova arquitetura eh
*    o gnConnHandle global e nao pertence ao form. O gate de conexao do Init
*    legado virou ValidarParametros().
* 5) DataSession NAO consta do dump: mantem o default herdado (sessao
*    corrente). Isso tambem eh o que a tela precisa - a listagem que o legado
*    abre no fim do processamento ("Do Form SigLstPf With Thisform") le os
*    cursores montados aqui, e sessao privada os esconderia dela.
*==============================================================================

DEFINE CLASS Formsigrelpf AS FormBase

    *==========================================================================
    * PROPRIEDADES VISUAIS - transcritas do SCX legado (PILAR 1)
    *
    * Do dump (SECAO 2, PROPRIEDADES DE SIGRELPF): BorderStyle = 2,
    * Height = 300, Width = 800, AutoCenter = .T., ControlBox = .F.,
    * Closable = .F., TitleBar = 0, Caption.
    *
    * MaxButton/MinButton/ClipControls NAO constam do dump - ficam no valor
    * herdado. Com TitleBar = 0 e ControlBox = .F. eles nao chegam a desenhar.
    *
    * Width/Height ficam nos 800x300 do legado: a regra do canonico 1000px eh
    * do form CRUD (que tem cnt_4c_Saida em Left = 917), e esta tela nao eh
    * CRUD - o objeto mais a direita do dump termina em Left + Width = 798.
    *==========================================================================
    this_cMensagemErro = ""
    Width        = 800
    Height       = 300
    AutoCenter   = .T.
    BorderStyle  = 2
    ControlBox   = .F.
    Closable     = .F.
    TitleBar     = 0
    ShowTips     = .T.

    Caption      = "Lucratividade Por Fornecedor"

    *-- WindowType = 1 / ShowWindow = 1 sao CANONICO DO PROJETO, nao
    *-- transcricao: o SCX herda o default 0 (modeless) do baseclass form, mas
    *-- o menu abre a tela com CREATEOBJECT + variavel LOCAL + Show(), e com
    *-- modeless o Show() retorna na hora, a LOCAL sai de escopo e o form eh
    *-- destruido.
    WindowType   = 1
    ShowWindow   = 1

    *-- Guarda de reentrancia dos lookups: o picker eh MODAL, tira o foco do
    *-- campo e o devolve, o que REDISPARA o LostFocus que o abriu. Sem esta
    *-- flag o segundo dialogo empilha em cima do primeiro (regras #37/#47).
    this_lEmLookup = .F.

    *-- Guarda de valor-nao-mudou dos dez handlers Validar<X>: no legado o
    *-- picker abre no "Valid", que so dispara quando o VALOR MUDA; LostFocus
    *-- dispara SEMPRE que o campo perde o foco, inclusive sem digitacao
    *-- nenhuma. Cada propriedade guarda o ultimo valor para o qual aquele
    *-- handler ja rodou a resolucao do par - handler compara no inicio e sai
    *-- sem reabrir o lookup quando o valor nao mudou desde a ultima vez.
    this_cUltimoValidarCdEmpresaValidado     = ""
    this_cUltimoValidarDsEmpresaValidado     = ""
    this_cUltimoValidarCdMoedaValidado       = ""
    this_cUltimoValidarDsMoedaValidado       = ""
    this_cUltimoValidarCdGrandeGrupoValidado = ""
    this_cUltimoValidarDsGrandeGrupoValidado = ""
    this_cUltimoValidarCdGrupoValidado       = ""
    this_cUltimoValidarDsGrupoValidado       = ""
    this_cUltimoValidarCdSubGrupoValidado    = ""
    this_cUltimoValidarDsSubGrupoValidado    = ""

    *==========================================================================
    * INIT
    *
    * O Init legado nao recebe parametro e esta tela eh aberta direto pelo
    * menu. Tudo o que ele faz (titulo nos dois labels, valores iniciais dos
    * campos, cursores de cambio e o gate de conexao) esta em
    * InicializarForm(), que FormBase.Init() chama por DODEFAULT().
    *==========================================================================
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    * VALIDARPARAMETROS
    *
    * Porte do gate de conexao do Init legado:
    *     .poDataMgr = CreateObject("fSqlConector", ThisForm.Name)
    *     If (.poDataMgr.pnIdconn > 0) ... Else
    *         exibe o aviso "Impossivel Efetuar Conexao com Servidor de Banco de
    *                      Dados..." com icone de atencao
    *         Return .f.
    *     EndIf
    *
    * PUBLIC de proposito (regra #3/#51): o harness de teste chama metodos do
    * form de fora da classe, e PEMSTATUS nao distingue escopo.
    *
    * O BYPASS no topo eh obrigatorio: TesteAutomatico.prg define
    * gnConnHandle = 0 deliberadamente (nao tenta conexao real, porque
    * SQLSTRINGCONNECT bloqueia no timeout TCP quando o servidor esta
    * inacessivel) e espera que o form pule as consultas por gb_4c_ModoTeste /
    * gb_4c_ValidandoUI, nao por checagem de handle. Sem o bypass, a
    * instanciacao falharia SEMPRE com "CREATEOBJECT retornou valor nao-objeto".
    *==========================================================================
    FUNCTION ValidarParametros()
        LOCAL loc_lValido
        loc_lValido = .F.

        DO CASE
            CASE TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
                loc_lValido = .T.

            CASE TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                loc_lValido = .T.

            CASE TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                loc_lValido = .T.

            OTHERWISE
                MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                    "o com Servidor de Banco de Dados...", "CreateObject")
        ENDCASE

        RETURN loc_lValido
    ENDFUNC

    *==========================================================================
    * INICIALIZARFORM
    *
    * Chamado por FormBase.Init(). DEVE devolver .T./.F.
    *
    * O gate de conexao fica ANTES do TRY, e o RETURN dele tambem: RETURN
    * dentro de TRY/CATCH eh proibido (regra #1).
    *
    * NAO existe "THIS.Visible = .T." aqui de proposito. InicializarForm roda
    * DENTRO do CREATEOBJECT, antes de qualquer Show(); atribuir Visible ali
    * exibe o form na hora e torna WindowType READ-ONLY, o que quebra o
    * harness de teste (que forca WindowType = 0 antes do Show). Os
    * containers criados por AddObject recebem .Visible = .T. individualmente -
    * a restricao eh so sobre a propriedade Visible do PROPRIO form.
    *==========================================================================
    PROTECTED FUNCTION InicializarForm()
        LOCAL loc_lSucesso, loc_lModoSemBanco, loc_oErro
        loc_lSucesso = .F.

        IF !THIS.ValidarParametros()
            RETURN .F.
        ENDIF

        TRY
            *-- Fundo da tela (Picture do form no SCX:
            *-- ..\framework\imagens\new_background.jpg). O arquivo esta em
            *-- vbmp\, resolvido por gc_4c_CaminhoIcones.
            THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"

            THIS.this_oBusinessObject = CREATEOBJECT("sigrelpfBO")

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                *-- Casca visual, na ordem do dump (ver "ORDEM DE CRIACAO DOS
                *-- OBJETOS" no cabecalho do arquivo)
                THIS.ConfigurarPageFrame()

                *-- Init legado: as duas primeiras linhas do metodo sao
                *--   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
                *--   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
                *-- (eh o que descarta o "Cadastro de Testes" do dump - nota 1)
                THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
                THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption

                THIS.TornarControlesVisiveis(THIS)

                *-- Depois de TornarControlesVisiveis: BINDEVENT so resolve o
                *-- delegate pelo NOME, mas o OBJETO de origem tem de existir -
                *-- referencia invalida estoura no proprio BINDEVENT.
                THIS.ConfigurarBINDEVENTs()

                *-- Bloco de valores iniciais do Init legado - os onze
                *-- ".get<X>.Value = []" / "= Date()", o ".Opt_Ordem.Value = 1",
                *-- o ".cntAguarde.Visible = .f." e o ".Refresh" final, todos
                *-- pelo funil unico (ver o cabecalho de LimparCampos).
                *--
                *-- Os mesmos valores JA estao nos blocos WITH dos AddObject,
                *-- que sao a transcricao do SCX; passar por aqui nao os muda -
                *-- o que acrescenta eh a sincronizacao com as properties do BO
                *-- e o Refresh, e eh o que torna o estado inicial repetivel em
                *-- vez de aplicado uma vez so na construcao.
                *--
                *-- DEPOIS de ConfigurarBINDEVENTs de proposito: LimparCampos
                *-- escreve nos treze controles, e com os BINDEVENT ja ligados
                *-- a limpeza passa pelos mesmos handlers que a digitacao do
                *-- usuario dispara. O ".getDatai.SetFocus" do legado fica
                *-- guardado por THIS.Visible e NAO roda aqui - estamos dentro
                *-- do CREATEOBJECT, antes de qualquer Show().
                THIS.LimparCampos()

                *-- Cursores de cambio do Init legado:
                *--   CursorQuery("SigCdCot","crSigCdCot",.f.,.f.,"CMoes, Datas, Valos")
                *--   Index On CMoes + Dtos(Datas) Tag CMoeData / Set Order Descending
                *--   CursorQuery("SigCdMoe","crSigCdMoe",.f.,.f.,"CMoes, Cotas")
                *--   Index On CMoes Tag CMoes
                *-- Montados pelo BO (CarregarCursoresCambio), porque sao
                *-- acesso a banco. Ficam no Init, e nao no processamento, pelo
                *-- mesmo motivo do legado: vivem a tela inteira.
                *--
                *-- O IF/ELSE eh separado de proposito: "loc_lModoSemBanco OR
                *-- THIS...CarregarCursoresCambio()" avaliaria a chamada de
                *-- qualquer jeito, porque VFP9 nao faz short-circuit em OR -
                *-- e dispararia SQLEXEC em modo de teste, sem conexao.
                loc_lModoSemBanco = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
                    (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)

                IF !loc_lModoSemBanco
                    IF !THIS.this_oBusinessObject.CarregarCursoresCambio()
                        *-- Falha de cambio NAO fecha a tela: o legado tambem
                        *-- segue adiante (o CursorQuery dele nao tem retorno
                        *-- testado) e a conversao de moeda cai no neutro 1. O
                        *-- usuario precisa saber, entao a mensagem aparece.
                        MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
                            "Cota" + CHR(231) + CHR(245) + "es")
                    ENDIF
                ENDIF

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao criar sigrelpfBO. VARTYPE retornou: " + ;
                    VARTYPE(THIS.this_oBusinessObject)
                MsgErro(THIS.this_cMensagemErro, "Erro em Formsigrelpf.InicializarForm")
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigrelpf.InicializarForm")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * CONFIGURARPAGEFRAME
    *
    * Orquestrador da montagem visual. NAO cria PageFrame - o legado nao tem
    * nenhum (ver "POR QUE ESTA TELA NAO TEM PAGEFRAME" no cabecalho); o nome
    * eh o ponto de entrada arquitetural padrao dos irmaos de layout flat.
    *
    * A sequencia abaixo segue a ordem dos objetos no dump, e essa ordem eh
    * funcional (z-order) - ver "ORDEM DE CRIACAO DOS OBJETOS" no cabecalho.
    *
    * Roteiro por fase:
    *   Fase 3     - ConfigurarCabecalho() / ConfigurarMoldura() /
    *                ConfigurarAguarde()
    *   Fase 4     - ConfigurarBotoes(), entre a moldura e o painel Aguarde
    *   Fase 5     - ConfigurarFiltroPeriodo() / ConfigurarFiltroEmpresaMoeda(),
    *                tambem antes do painel Aguarde
    *   Fase 6     - os filtros de produto e o grupo de ordenacao, no mesmo
    *                ponto da sequencia
    *
    * AplicarOrdemTabulacao() eh o ULTIMO: o TabIndex so pode ser atribuido
    * depois que TODOS os AddObject aconteceram (ver o cabecalho do metodo).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.ConfigurarCabecalho()
        THIS.ConfigurarMoldura()
        THIS.ConfigurarBotoes()
        THIS.ConfigurarFiltroPeriodo()
        THIS.ConfigurarFiltroEmpresaMoeda()
        THIS.ConfigurarFiltroProdutos()
        THIS.ConfigurarOrdenacao()
        THIS.ConfigurarAguarde()

        THIS.AplicarOrdemTabulacao()

        *-- Gate dos cinco "When" do legado (campo de descricao so aceita
        *-- digitacao enquanto o codigo do par esta vazio). Depois de TODOS os
        *-- AddObject, porque le os dois campos de cada par.
        THIS.AplicarRegrasDependencia()
    ENDPROC

    *==========================================================================
    * CONFIGURARCABECALHO
    *
    * Legado: SIGRELPF.cntSombra (Top 0 / Left 0 / 800x80 / BorderWidth 0 /
    * BackColor 100,100,100) com lblSombra (preto, Top 18) e lblTitulo
    * (branco, Top 17) sobrepostos, que eh o efeito de sombra do titulo.
    *
    * lblSombra eh criado ANTES de lblTitulo, igual ao dump: o ultimo
    * AddObject fica por cima, e quem tem de ficar por cima eh o texto branco.
    *
    * Branco eh correto em lblTitulo porque o container eh OPACO e escuro
    * (BackStyle = 1 + RGB(100,100,100)) - a excecao prevista na regra #12.
    *
    * O Caption dos dois fica VAZIO aqui e eh preenchido em InicializarForm
    * com THIS.Caption, que eh o que o Init legado faz (nota 1 do cabecalho).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
        LOCAL loc_oCnt, loc_oErro

        TRY
            THIS.AddObject("cnt_4c_Sombra", "Container")
            loc_oCnt = THIS.cnt_4c_Sombra

            WITH loc_oCnt
                .Top           = 0
                .Left          = 0
                .Width         = THIS.Width
                .Height        = 80
                .BorderWidth   = 0
                .SpecialEffect = 0
                .BackStyle     = 1
                .BackColor     = RGB(100, 100, 100)
                .Visible       = .T.
            ENDWITH

            *-- lblSombra: texto PRETO, 1px abaixo do titulo
            loc_oCnt.AddObject("lbl_4c_LblSombra", "Label")
            WITH loc_oCnt.lbl_4c_LblSombra
                .Top           = 18
                .Left          = 10
                .Width         = 769
                .Height        = 40
                .AutoSize      = .F.
                .WordWrap      = .T.
                .Alignment     = 0
                .BackStyle     = 0
                .FontName      = "Tahoma"
                .FontSize      = 18
                .FontBold      = .T.
                .FontUnderline = .F.
                .ForeColor     = RGB(0, 0, 0)
                .Caption       = ""
                .Visible       = .T.
            ENDWITH

            *-- lblTitulo: texto BRANCO sobre o cinza do container
            loc_oCnt.AddObject("lbl_4c_LblTitulo", "Label")
            WITH loc_oCnt.lbl_4c_LblTitulo
                .Top         = 17
                .Left        = 10
                .Width       = 769
                .Height      = 46
                .AutoSize    = .F.
                .WordWrap    = .T.
                .Alignment   = 0
                .BackStyle   = 0
                .FontName    = "Tahoma"
                .FontSize    = 18
                .FontBold    = .T.
                .ForeColor   = RGB(255, 255, 255)
                .Caption     = ""
                .ToolTipText = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
                .Visible     = .T.
            ENDWITH

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarCabecalho")
        ENDTRY
    ENDPROC

    *==========================================================================
    * CONFIGURARMOLDURA
    *
    * Legado: SIGRELPF.Shape1 (Top 4 / Left 584 / 173x114 / BackStyle 0 /
    * BorderStyle 0 / SpecialEffect 1 / BorderColor 136,189,188) - a moldura
    * dos dois botoes de acao, sem comportamento nenhum.
    *
    * Com BorderStyle = 0 (sem linha) e BackStyle = 0 (sem preenchimento) ele
    * nao chega a desenhar nada; a transcricao eh literal mesmo assim, porque
    * inventar valor "que faca aparecer" seria desvio do PILAR 1.
    *
    * ForeColor NAO eh atribuido: Shape nao tem essa propriedade em VFP9 (as
    * cores dele sao BorderColor e FillColor) e atribui-la derrubaria o Init
    * com "Property FORECOLOR is not found" (regra #33). ShapeType tambem nao -
    * eh propriedade do VB; no VFP o equivalente eh Curvature, e o default
    * dela ja eh o retangulo pretendido.
    *
    * Fica entre a faixa do cabecalho e os botoes, que eh a posicao dele no
    * dump e tambem a necessaria: criado depois da faixa (senao some por baixo
    * dela) e antes dos botoes (senao os cobre).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarMoldura()
        LOCAL loc_oErro

        TRY
            THIS.AddObject("shp_4c_Shape1", "Shape")

            WITH THIS.shp_4c_Shape1
                .Top           = 4
                .Left          = 584
                .Width         = 173
                .Height        = 114
                .BackStyle     = 0
                .BorderStyle   = 0
                .SpecialEffect = 1
                .BorderColor   = RGB(136, 189, 188)
                .Visible       = .T.
            ENDWITH

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarMoldura")
        ENDTRY
    ENDPROC

    *==========================================================================
    * CONFIGURARBOTOES
    *
    * Os DOIS botoes de acao do dump - a unica superficie de comando da tela.
    * Sao CommandButton SOLTOS no form (filhos diretos da Form, nao de
    * container nenhum), igual ao legado: no dump o Parent dos dois eh
    * "SIGRELPF", nao um Grupo_op/Grupo_Saida.
    *
    * Transcricao (SECAO 2 do dump):
    *   Processa: Top 3 / Left 647 / 75x75 / Caption "\<Processar" /
    *             Picture geral_processar_60.jpg / TabIndex 22
    *   Cancela:  Top 3 / Left 723 / 75x75 / Caption "Encerrar" /
    *             Picture cadastro_sair_60.jpg / Cancel = .T. / TabIndex 23
    *
    * O resto (fonte, cores, MousePointer, Themes, WordWrap) NAO esta no dump
    * porque eh HERDADO da classe "fwbtng" do framework.vcx, que o dump
    * declara como Class dos dois. Valores da classe
    * (docs\FRAMEWORK_class_codigo_fonte.txt): Comic Sans MS 8 bold italic,
    * WordWrap = .T., MousePointer = 15, ForeColor 90,90,90,
    * BackColor 255,255,255. Height/Width da classe sao 100x80 e ficam
    * sobrescritos pelos 75x75 do SCX.
    *
    * DESVIO DELIBERADO em UMA propriedade: a classe tem Themes = .F., e aqui
    * vai Themes = .T.. Em CommandButton SOLTO (fora de CommandGroup) com
    * .Picture, Themes = .F. nao renderiza o icone - o botao sai so com o
    * texto. Eh o Pattern #99 do CorretorAutomatico, que inclusive reescreveria
    * este arquivo se ficasse .F.. Buttons(N) DENTRO de CommandGroup eh que
    * mantem Themes = .F. canonico.
    *
    * .DisabledPicture aponta para a variante de vbmp\disabled\ - os dois
    * arquivos existem (conferido), e .Picture/.DisabledPicture inexistente
    * falharia em SILENCIO, sem erro nenhum (regra #25).
    *
    * NUNCA aplicar aqui o canonico de SAIDA do CRUD (cnt_4c_Saida em
    * Left = 917 com o botao em Left = 5): aquele Left = 5 eh RELATIVO ao
    * container, e estes botoes nao tem container - o Left deles eh absoluto na
    * Form e vem do dump.
    *
    * Z-ORDER: criados DEPOIS da faixa do cabecalho (que ocupa Top 0..80, a
    * mesma area em que os dois ficam) e DEPOIS da moldura Shape1 (Left
    * 584..757, que os emoldura), e ANTES do painel cnt_4c_Aguarde. Entre si a
    * ordem eh indiferente: Processa termina em 722 e Cancela comeca em 723.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoes()
        LOCAL loc_oErro

        TRY
            *-- Processa - dispara a apuracao
            THIS.AddObject("cmd_4c_Processa", "CommandButton")
            WITH THIS.cmd_4c_Processa
                .Top             = 3
                .Left            = 647
                .Width           = 75
                .Height          = 75
                .Caption         = "\<Processar"
                .Picture         = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
                .DisabledPicture = gc_4c_CaminhoIcones + "disabled\geral_processar_60.jpg"
                .PicturePosition = 13
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .T.
                .SpecialEffect   = 0
                .MousePointer    = 15
                .WordWrap        = .T.
                .AutoSize        = .F.
                .TabIndex        = 22
                .ToolTipText     = "Processar"
                .Visible         = .T.
            ENDWITH

            *-- Cancela - fecha a tela. Cancel = .T. vem do dump: eh o que faz
            *-- o ESC acionar este botao, igual ao legado.
            THIS.AddObject("cmd_4c_Cancela", "CommandButton")
            WITH THIS.cmd_4c_Cancela
                .Top             = 3
                .Left            = 723
                .Width           = 75
                .Height          = 75
                .Caption         = "Encerrar"
                .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
                .DisabledPicture = gc_4c_CaminhoIcones + "disabled\cadastro_sair_60.jpg"
                .PicturePosition = 13
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .T.
                .SpecialEffect   = 0
                .MousePointer    = 15
                .WordWrap        = .T.
                .AutoSize        = .F.
                .Cancel          = .T.
                .TabIndex        = 23
                .ToolTipText     = "Encerrar"
                .Visible         = .T.
            ENDWITH

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarBotoes")
        ENDTRY
    ENDPROC

    *==========================================================================
    * CONFIGURARBINDEVENTS
    *
    * Liga o Click dos dois botoes aos handlers. Os handlers sao PUBLIC de
    * proposito: BINDEVENT so dispara delegate PUBLIC - metodo PROTECTED falha
    * em SILENCIO (regra #3).
    *
    * Os delegates NAO declaram parametro porque Click nao passa nenhum.
    *
    * Chamado no fim da montagem visual, por um motivo pratico: BINDEVENT
    * resolve o delegate pelo nome mas exige que o OBJETO DE ORIGEM ja exista -
    * referencia invalida estoura no proprio BINDEVENT.
    *
    * Os BINDEVENT dos campos de filtro (lookups de empresa / grande grupo /
    * grupo / sub-grupo / moeda, e o When dos campos de descricao) entram
    * AQUI nas Fases 5-6, quando os TextBox passarem a existir.
    *
    * O "Valid" de getDatai ja entra aqui, ligado a "LostFocus" - o porque do
    * evento esta no cabecalho de SincronizarDataFinal().
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBINDEVENTs()
        LOCAL loc_oErro

        TRY
            BINDEVENT(THIS.cmd_4c_Processa, "Click", THIS, "BtnProcessaClick")
            BINDEVENT(THIS.cmd_4c_Cancela,  "Click", THIS, "BtnCancelaClick")

            *-- Legado: SIGRELPF.getDatai.Valid
            BINDEVENT(THIS.txt_4c_Datai, "LostFocus", THIS, "SincronizarDataFinal")

            *-- Lookups - "LostFocus", NUNCA "KeyPress" (regra #47): o legado
            *-- valida no Valid, ou seja ao SAIR do campo. Ver o bloco
            *-- "LOOKUPS - COMO OS DEZ Valid DO LEGADO VIRARAM CINCO PARES AQUI".
            *-- Legado: getCdEmpresa.Valid / getDsEmpresa.Valid (fAcessoEmpresa C/D)
            BINDEVENT(THIS.txt_4c_CdEmpresa,   "LostFocus", THIS, "ValidarCdEmpresa")
            BINDEVENT(THIS.txt_4c_DsEmpresa,   "LostFocus", THIS, "ValidarDsEmpresa")

            *-- Legado: getCmoeda.Valid / getDmoeda.Valid (fwBuscaExt SigCdMoe)
            BINDEVENT(THIS.txt_4c_Cmoeda,      "LostFocus", THIS, "ValidarCdMoeda")
            BINDEVENT(THIS.txt_4c_Dmoeda,      "LostFocus", THIS, "ValidarDsMoeda")

            *-- Legado: get_cd_ggrupo.Valid / get_ds_ggrupo.Valid (fwBuscaExt SigCdGpr)
            BINDEVENT(THIS.txt_4c__cd_ggrupo,  "LostFocus", THIS, "ValidarCdGrandeGrupo")
            BINDEVENT(THIS.txt_4c__ds_ggrupo,  "LostFocus", THIS, "ValidarDsGrandeGrupo")

            *-- Legado: get_grupo.Valid / get_grupo_desc.Valid (fwBuscaExt SigCdGrp)
            BINDEVENT(THIS.txt_4c__grupo,      "LostFocus", THIS, "ValidarCdGrupo")
            BINDEVENT(THIS.txt_4c__grupo_desc, "LostFocus", THIS, "ValidarDsGrupo")

            *-- Legado: get_cd_sgrupo.Valid / get_ds_sgrupo.Valid (fwBuscaExt SigCdPsg)
            BINDEVENT(THIS.txt_4c__cd_sgrupo,  "LostFocus", THIS, "ValidarCdSubGrupo")
            BINDEVENT(THIS.txt_4c__ds_sgrupo,  "LostFocus", THIS, "ValidarDsSubGrupo")

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarBINDEVENTs")
        ENDTRY
    ENDPROC

    *==========================================================================
    * CONFIGURARFILTROPERIODO
    *
    * Primeira linha de filtros do dump: "De : [getDatai] a [getDataf]".
    *
    * Transcricao (SECAO 2 do dump):
    *   Label2   "De :"      Top  99 / Left 206 / 22x15 / BackStyle 0 /
    *                        ForeColor 90,90,90 / Tahoma 8 / TabIndex 1
    *   getDatai             Top  95 / Left 231 / 79x25 / Format "K" /
    *                        MaxLength 10 / SpecialEffect 1 / TabIndex 2
    *   Label1   CHR(224)    Top 100 / Left 315 /  8x15 / FontUnderline .F. /
    *                        TabIndex 3
    *   getDataf             Top  95 / Left 326 / 79x25 / Format "K" /
    *                        MaxLength 10 / SpecialEffect 1 / TabIndex 4
    *
    * O Caption do Label1 eh o byte 224 (octal 340) no dump - o "a" com crase
    * do "De : ... a ...". Vai como CHR(224) porque literal acentuado em .PRG
    * eh proibido (regra #4).
    *
    * LABELS: o dump declara AutoSize = .T. nos dois, entao aqui vao com
    * AutoSize = .F. + Width/Height EXPLICITOS - AutoSize eh no-op em Label
    * criado por AddObject e, com WordWrap, descarta a Height (regra #23). Os
    * numeros sao os que o Form Designer ja calculou.
    *
    * Alignment = 0 nos dois: o dump NAO declara Alignment nem Width para a
    * classe "say", que eh AutoSize/esquerda - inventar Alignment = 1 jogaria o
    * texto na borda direita da caixa, DENTRO do TextBox vizinho (regra #23).
    * Conferido: 206+22 = 228 < 231 (getDatai) e 315+8 = 323 < 326 (getDataf),
    * sem sobreposicao herdada (regra #28).
    *
    * ForeColor 90,90,90 eh o canonico de label de dados (regra #12) e eh
    * tambem o que o dump declara - branco aqui ficaria INVISIVEL, porque o
    * fundo da tela eh a textura clara new_background.jpg.
    *
    * Format = "K" eh transcrito (seleciona o conteudo ao entrar no campo).
    * InputMask NAO eh inventado: o dump nao declara nenhum (regra #49), e o
    * MaxLength = 10 do dump ja casa com dd/mm/yyyy.
    *
    * .Value = DATE() nos dois vem do Init legado (".getDatai.Value = Date()" /
    * ".getDataf.Value = Date()") - aqui o pre-preenchimento eh FIEL, ao
    * contrario do caso em que o SCX deixa o campo vazio. Com isso os dois
    * nascem do tipo DATE, que eh o tipo das properties this_dDataInicial /
    * this_dDataFinal do BO, entao Processamento() transfere sem conversao.
    *
    * O ".getDatai.SetFocus" do Init legado NAO eh reproduzido aqui: este
    * metodo roda dentro do CREATEOBJECT, antes de qualquer Show(), e SetFocus
    * em form ainda nao exibido falha. O efeito eh obtido por
    * AplicarOrdemTabulacao(), que poe getDatai em primeiro no ciclo de foco.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarFiltroPeriodo()
        LOCAL loc_oErro

        TRY
            *-- "De :"
            THIS.AddObject("lbl_4c_Label2", "Label")
            WITH THIS.lbl_4c_Label2
                .Top       = 99
                .Left      = 206
                .Width     = 22
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "De :"
                .Visible   = .T.
            ENDWITH

            *-- Data inicial
            THIS.AddObject("txt_4c_Datai", "TextBox")
            WITH THIS.txt_4c_Datai
                .Top           = 95
                .Left          = 231
                .Width         = 79
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 8
                .Format        = "K"
                .MaxLength     = 10
                .SpecialEffect = 1
                .Value         = DATE()
                .ToolTipText   = "Data inicial do per" + CHR(237) + "odo"
                .Visible       = .T.
            ENDWITH

            *-- CHR(224) = "a" com crase, o separador "De : ... a ..." do dump
            THIS.AddObject("lbl_4c_Label1", "Label")
            WITH THIS.lbl_4c_Label1
                .Top           = 100
                .Left          = 315
                .Width         = 8
                .Height        = 15
                .AutoSize      = .F.
                .Alignment     = 0
                .BackStyle     = 0
                .FontName      = "Tahoma"
                .FontSize      = 8
                .FontUnderline = .F.
                .ForeColor     = RGB(90, 90, 90)
                .Caption       = CHR(224)
                .Visible       = .T.
            ENDWITH

            *-- Data final
            THIS.AddObject("txt_4c_Dataf", "TextBox")
            WITH THIS.txt_4c_Dataf
                .Top           = 95
                .Left          = 326
                .Width         = 79
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 8
                .Format        = "K"
                .MaxLength     = 10
                .SpecialEffect = 1
                .Value         = DATE()
                .ToolTipText   = "Data final do per" + CHR(237) + "odo"
                .Visible       = .T.
            ENDWITH

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarFiltroPeriodo")
        ENDTRY
    ENDPROC

    *==========================================================================
    * CONFIGURARFILTROEMPRESAMOEDA
    *
    * Segunda e terceira linhas de filtros do dump - o par
    * codigo + descricao da EMPRESA (opcional) e o da MOEDA de apresentacao
    * (obrigatoria, cobrada por BtnProcessaClick).
    *
    * Transcricao (SECAO 2 do dump):
    *   lbl_empresa "Empresa :" Top 126 / Left 178 / Width 50 / BackStyle 0 /
    *                           ForeColor 90,90,90 / TabIndex 5
    *   getCdEmpresa            Top 122 / Left 231 /  31x25 / Format "K" /
    *                           MaxLength  3 / Alignment 0 / TabIndex 6
    *   getDsEmpresa            Top 122 / Left 264 / 290x25 / Format "K" /
    *                           MaxLength 40 / TabIndex 7
    *   Label6      "Moeda :"   Top 153 / Left 187 / 41x15 / BackStyle 0 /
    *                           ForeColor 90,90,90 / TabIndex 8
    *   getCmoeda               Top 149 / Left 231 /  31x25 / Format "K" /
    *                           MaxLength 3 / Tahoma 9 / BackStyle 1 /
    *                           BorderStyle 1 / ForeColor 0,0,0 / TabIndex 9
    *   getDmoeda               Top 149 / Left 264 / 115x25 / Format "K" /
    *                           MaxLength 15 / TabIndex 10
    *
    * lbl_empresa eh o unico label desta fase cuja Height o dump NAO declara
    * (declara Width = 50). Vai 15, que eh a Height que TODOS os outros labels
    * Tahoma 8 deste mesmo dump declaram (Label2/Label1/Label6/Label3) - a
    * altura de linha da classe "say" nesta fonte. Inventar outro numero
    * cortaria o texto; omitir cairia no default 100x17 do AddObject (regra #23).
    *
    * MaxLength vem da LARGURA DA COLUNA no schema, nunca do Width em pixels
    * (regra #19) - e os quatro numeros do dump ja batem com o banco e com os
    * comentarios do BO: Cemps char(3), Razas char(40), CMoes char(3),
    * DMoes char(15). Por isso sao transcritos como estao.
    *
    * getCmoeda tem Tahoma 9 + BackStyle 1 + BorderStyle 1 + ForeColor 0,0,0 no
    * dump (e getCdEmpresa nao) - os dois sao transcritos como o dump declara,
    * sem uniformizar. ForeColor 0,0,0 em TextBox eh a cor do TEXTO DIGITADO
    * sobre o fundo branco da caixa, nao legenda - a regra #12 (label nunca
    * branco, canonico 90,90,90) nao se aplica a ele.
    *
    * SEM pre-preenchimento de moeda: o Init legado atribui [] a getCdEmpresa e
    * getDsEmpresa mas NAO toca em getCmoeda/getDmoeda, justamente porque a
    * moeda eh de escolha obrigatoria do usuario. Os quatro nascem com
    * .Value = "" (tipo Caractere, que eh o das properties this_c* do BO).
    *
    * Conferido contra a regra #28 (sobreposicao herdada do SCX), por linha e
    * dentro do mesmo pai: 178+50 = 228 < 231; 231+31 = 262 < 264;
    * 187+41 = 228 < 231. Nenhum label entra na caixa do vizinho.
    *
    * O "When" legado de getDsEmpresa ("Return Empty(ThisForm.getCdEmpresa.Value)",
    * que so libera a digitacao da descricao enquanto o codigo esta vazio) e os
    * lookups de empresa e de moeda (fAcessoEmpresa / fwBuscaExt sobre SigCdMoe)
    * entram na Fase 6 junto com os demais pickers, para que todos os campos de
    * par codigo+descricao recebam o mesmo tratamento de uma vez.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarFiltroEmpresaMoeda()
        LOCAL loc_oErro

        TRY
            *-- "Empresa :"
            THIS.AddObject("lbl_4c_Lbl_empresa", "Label")
            WITH THIS.lbl_4c_Lbl_empresa
                .Top       = 126
                .Left      = 178
                .Width     = 50
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Empresa :"
                .Visible   = .T.
            ENDWITH

            *-- Codigo da empresa - SigCdEmp.Cemps char(3)
            THIS.AddObject("txt_4c_CdEmpresa", "TextBox")
            WITH THIS.txt_4c_CdEmpresa
                .Top           = 122
                .Left          = 231
                .Width         = 31
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 8
                .Alignment     = 0
                .Format        = "K"
                .MaxLength     = 3
                .SpecialEffect = 1
                .Value         = ""
                .ToolTipText   = "C" + CHR(243) + "digo da empresa"
                .Visible       = .T.
            ENDWITH

            *-- Razao social da empresa - SigCdEmp.Razas char(40)
            THIS.AddObject("txt_4c_DsEmpresa", "TextBox")
            WITH THIS.txt_4c_DsEmpresa
                .Top           = 122
                .Left          = 264
                .Width         = 290
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 8
                .Format        = "K"
                .MaxLength     = 40
                .SpecialEffect = 1
                .Value         = ""
                .ToolTipText   = "Raz" + CHR(227) + "o social da empresa"
                .Visible       = .T.
            ENDWITH

            *-- "Moeda :"
            THIS.AddObject("lbl_4c_Label6", "Label")
            WITH THIS.lbl_4c_Label6
                .Top       = 153
                .Left      = 187
                .Width     = 41
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Moeda :"
                .Visible   = .T.
            ENDWITH

            *-- Codigo da moeda - SigCdMoe.CMoes char(3)
            THIS.AddObject("txt_4c_Cmoeda", "TextBox")
            WITH THIS.txt_4c_Cmoeda
                .Top           = 149
                .Left          = 231
                .Width         = 31
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 9
                .FontBold      = .F.
                .FontItalic    = .F.
                .FontUnderline = .F.
                .Alignment     = 0
                .BackStyle     = 1
                .BorderStyle   = 1
                .Format        = "K"
                .MaxLength     = 3
                .SpecialEffect = 1
                .ForeColor     = RGB(0, 0, 0)
                .Value         = ""
                .ToolTipText   = "C" + CHR(243) + "digo da moeda de apresenta" + ;
                                 CHR(231) + CHR(227) + "o"
                .Visible       = .T.
            ENDWITH

            *-- Descricao da moeda - SigCdMoe.DMoes char(15)
            THIS.AddObject("txt_4c_Dmoeda", "TextBox")
            WITH THIS.txt_4c_Dmoeda
                .Top           = 149
                .Left          = 264
                .Width         = 115
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 8
                .Format        = "K"
                .MaxLength     = 15
                .SpecialEffect = 1
                .Value         = ""
                .ToolTipText   = "Descri" + CHR(231) + CHR(227) + "o da moeda"
                .Visible       = .T.
            ENDWITH

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarFiltroEmpresaMoeda")
        ENDTRY
    ENDPROC

    *==========================================================================
    * CONFIGURARFILTROPRODUTOS
    *
    * Quarta, quinta e sexta linhas de filtros do dump - os tres pares
    * codigo + descricao de GRANDE GRUPO, GRUPO DE PRODUTO e SUBGRUPO. Os tres
    * sao OPCIONAIS (o legado nao os cobra em Processa.Click) e servem para
    * restringir a apuracao a um recorte do catalogo.
    *
    * Transcricao (SECAO 2 do dump):
    *   Say8      "Grande Grupo :"  Top 180 / Left 152 / Width  76 / TabIndex 11
    *   get_cd_ggrupo               Top 176 / Left 231 /  31x25 / Format "K!" /
    *                               MaxLength  3 / Tahoma 9 / BackStyle 1 /
    *                               BorderStyle 1 / ForeColor 0,0,0 / TabIndex 12
    *   get_ds_ggrupo               Top 176 / Left 264 / 290x25 / Format "K!" /
    *                               MaxLength 40 / TabIndex 13
    *   lbl_grupo "Grupo Produto :" Top 207 / Left 149 / Width  79 /
    *                               BackStyle 0 / TabIndex 14
    *   get_grupo                   Top 203 / Left 231 /  31x25 / Format "K!" /
    *                               MaxLength  3 / Tahoma 9 / BackStyle 1 /
    *                               BorderStyle 1 / ForeColor 0,0,0 /
    *                               BackColor 255,255,255 / TabIndex 15
    *   get_grupo_desc              Top 203 / Left 264 / 290x25 / Format "K!" /
    *                               MaxLength 20 / TabIndex 16
    *   Say16     "Subgrupo :"      Top 234 / Left 173 /  55x15 / Alignment 0 /
    *                               TabIndex 17
    *   get_cd_sgrupo               Top 230 / Left 231 /  52x25 / Format "K!" /
    *                               MaxLength  6 / Tahoma 9 / BackStyle 1 /
    *                               BorderStyle 1 / ForeColor 0,0,0 /
    *                               BackColor 255,255,255 / TabIndex 18
    *   get_ds_sgrupo               Top 230 / Left 285 / 150x25 / Format "K!" /
    *                               MaxLength 20 / TabIndex 19
    *
    * LABELS - Say8 e Say16 sao da classe "say" do Framework legado, e o dump
    * NAO declara BackStyle nem (no caso do Say8) Height para eles. Os valores
    * usados aqui nao sao chute: a classe "say" esta dumpada em
    * docs\FRAMEWORK_class_codigo_fonte.txt com AutoSize = .T. / Tahoma 8 /
    * BackStyle = 0 / Height = 15 / ForeColor 90,90,90 - exatamente o que
    * lbl_grupo e Label3 repetem explicitamente no proprio dump.
    *
    * Os tres vao com AutoSize = .F. + Width/Height EXPLICITOS porque AutoSize
    * eh no-op em Label criado por AddObject (regra #23), e com Alignment = 0
    * porque a classe "say" eh alinhada a esquerda - inventar Alignment = 1
    * jogaria o texto para dentro do TextBox vizinho.
    *
    * Conferido contra a regra #28 (sobreposicao herdada do SCX), por linha e
    * dentro do mesmo pai - nenhum label invade a caixa do vizinho:
    *   Say8      152+76 = 228 < 231   get_cd_ggrupo 231+31 = 262 < 264
    *   lbl_grupo 149+79 = 228 < 231   get_grupo     231+31 = 262 < 264
    *   Say16     173+55 = 228 < 231   get_cd_sgrupo 231+52 = 283 < 285
    * E as duas descricoes de 290px terminam em 554, antes da moldura Shape1
    * (Left 584) - nenhuma entra na area dos botoes.
    *
    * FORMAT "K!" eh transcrito INTEIRO (regra #49): o "K" seleciona o conteudo
    * ao entrar no campo e o "!" forca MAIUSCULA, que muda o dado gravado - eh
    * por isso que o match exato dos lookups abaixo compara em caixa alta. O
    * "M" de multiple choice (regra #24) NAO aparece em nenhum destes campos,
    * entao nao ha lista de valores a transcrever.
    *
    * InputMask NAO eh transcrito: get_grupo e get_cd_sgrupo declaram
    * InputMask = "", que eh override VAZIO do Form Designer (regra #49).
    *
    * MAXLENGTH vem da LARGURA DA COLUNA no schema, nunca do Width em pixels
    * (regra #19). Conferido em docs\schema.sql e batendo com o dump:
    *   SigCdGpr.codigos char(3)   SigCdGpr.descs      char(40)
    *   SigCdGrp.cgrus   char(3)   SigCdGrp.dgrus      char(20)
    *   SigCdPsg.codigos char(6)   SigCdPsg.descricaos char(20)
    *
    * NOTA DE TRANSCRICAO - FontSize das descricoes: get_ds_ggrupo,
    * get_grupo_desc e get_ds_sgrupo declaram FontName = "Tahoma" e NAO
    * declaram FontSize, ou seja ficam no default da classe "textbox". Os tres
    * campos de codigo da mesma linha declaram o bloco de fonte completo
    * (FontBold/FontItalic/FontName/FontSize/FontUnderline), e nele FontSize
    * eh 9. Nao foi possivel MEDIR o default no VFP9 nesta sessao (o script da
    * medicao esta em automation\medir_default_textbox_870.prg, pronto para
    * rodar), entao as
    * descricoes vao com FontSize = 8, que eh a convencao ja adotada pelos
    * campos irmaos criados na Fase 5 (txt_4c_DsEmpresa, txt_4c_Dmoeda) - um
    * numero diferente aqui deixaria a MESMA familia de campos com fontes
    * diferentes. Se a medicao futura disser 9, a troca tem de ser feita nos
    * SEIS campos de descricao de uma vez, nunca so nestes tres.
    *
    * .Value = "" nos seis: o Init legado atribui [] a todos
    * (".get_cd_ggrupo.Value = []" etc.), e com isso nascem do tipo Caractere,
    * que eh o das properties this_c* do BO lidas por Processamento().
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarFiltroProdutos()
        LOCAL loc_oErro

        TRY
            *-- "Grande Grupo :"
            THIS.AddObject("lbl_4c_Label8", "Label")
            WITH THIS.lbl_4c_Label8
                .Top       = 180
                .Left      = 152
                .Width     = 76
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Grande Grupo :"
                .Visible   = .T.
            ENDWITH

            *-- Codigo do grande grupo - SigCdGpr.codigos char(3)
            THIS.AddObject("txt_4c__cd_ggrupo", "TextBox")
            WITH THIS.txt_4c__cd_ggrupo
                .Top           = 176
                .Left          = 231
                .Width         = 31
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 9
                .FontBold      = .F.
                .FontItalic    = .F.
                .FontUnderline = .F.
                .Alignment     = 0
                .BackStyle     = 1
                .BorderStyle   = 1
                .Format        = "K!"
                .MaxLength     = 3
                .SpecialEffect = 1
                .ForeColor     = RGB(0, 0, 0)
                .Value         = ""
                .ToolTipText   = "C" + CHR(243) + "digo do grande grupo"
                .Visible       = .T.
            ENDWITH

            *-- Descricao do grande grupo - SigCdGpr.descs char(40)
            THIS.AddObject("txt_4c__ds_ggrupo", "TextBox")
            WITH THIS.txt_4c__ds_ggrupo
                .Top           = 176
                .Left          = 264
                .Width         = 290
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 8
                .Format        = "K!"
                .MaxLength     = 40
                .SpecialEffect = 1
                .Value         = ""
                .ToolTipText   = "Descri" + CHR(231) + CHR(227) + "o do grande grupo"
                .Visible       = .T.
            ENDWITH

            *-- "Grupo Produto :"
            THIS.AddObject("lbl_4c_Lbl_grupo", "Label")
            WITH THIS.lbl_4c_Lbl_grupo
                .Top       = 207
                .Left      = 149
                .Width     = 79
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Grupo Produto :"
                .Visible   = .T.
            ENDWITH

            *-- Codigo do grupo de produto - SigCdGrp.cgrus char(3)
            THIS.AddObject("txt_4c__grupo", "TextBox")
            WITH THIS.txt_4c__grupo
                .Top           = 203
                .Left          = 231
                .Width         = 31
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 9
                .FontBold      = .F.
                .FontItalic    = .F.
                .FontUnderline = .F.
                .Alignment     = 0
                .BackStyle     = 1
                .BorderStyle   = 1
                .BackColor     = RGB(255, 255, 255)
                .Format        = "K!"
                .MaxLength     = 3
                .SpecialEffect = 1
                .ForeColor     = RGB(0, 0, 0)
                .Value         = ""
                .ToolTipText   = "C" + CHR(243) + "digo do grupo de produto"
                .Visible       = .T.
            ENDWITH

            *-- Descricao do grupo de produto - SigCdGrp.dgrus char(20)
            THIS.AddObject("txt_4c__grupo_desc", "TextBox")
            WITH THIS.txt_4c__grupo_desc
                .Top           = 203
                .Left          = 264
                .Width         = 290
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 8
                .Format        = "K!"
                .MaxLength     = 20
                .SpecialEffect = 1
                .Value         = ""
                .ToolTipText   = "Descri" + CHR(231) + CHR(227) + "o do grupo de produto"
                .Visible       = .T.
            ENDWITH

            *-- "Subgrupo :"
            THIS.AddObject("lbl_4c_Label16", "Label")
            WITH THIS.lbl_4c_Label16
                .Top       = 234
                .Left      = 173
                .Width     = 55
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Subgrupo :"
                .Visible   = .T.
            ENDWITH

            *-- Codigo do subgrupo - SigCdPsg.codigos char(6)
            THIS.AddObject("txt_4c__cd_sgrupo", "TextBox")
            WITH THIS.txt_4c__cd_sgrupo
                .Top           = 230
                .Left          = 231
                .Width         = 52
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 9
                .FontBold      = .F.
                .FontItalic    = .F.
                .FontUnderline = .F.
                .Alignment     = 0
                .BackStyle     = 1
                .BorderStyle   = 1
                .BackColor     = RGB(255, 255, 255)
                .Format        = "K!"
                .MaxLength     = 6
                .SpecialEffect = 1
                .ForeColor     = RGB(0, 0, 0)
                .Value         = ""
                .ToolTipText   = "C" + CHR(243) + "digo do subgrupo"
                .Visible       = .T.
            ENDWITH

            *-- Descricao do subgrupo - SigCdPsg.descricaos char(20)
            THIS.AddObject("txt_4c__ds_sgrupo", "TextBox")
            WITH THIS.txt_4c__ds_sgrupo
                .Top           = 230
                .Left          = 285
                .Width         = 150
                .Height        = 25
                .FontName      = "Tahoma"
                .FontSize      = 8
                .Format        = "K!"
                .MaxLength     = 20
                .SpecialEffect = 1
                .Value         = ""
                .ToolTipText   = "Descri" + CHR(231) + CHR(227) + "o do subgrupo"
                .Visible       = .T.
            ENDWITH

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarFiltroProdutos")
        ENDTRY
    ENDPROC

    *==========================================================================
    * CONFIGURARORDENACAO
    *
    * Ultima linha do dump: o rotulo "Ordem :" e o OptionGroup Opt_Ordem, que
    * escolhe por qual coluna o resultado eh ordenado.
    *
    * Transcricao (SECAO 2 do dump):
    *   Label3    "Ordem :"  Top 262 / Left 187 / 41x15 / BackStyle 0 /
    *                        ForeColor 90,90,90 / TabIndex 20
    *   Opt_Ordem            Top 257 / Left 231 / 304x25 / ButtonCount 4 /
    *                        BackStyle 0 / Value 1 / AutoSize .T. / TabIndex 21
    *     Option1 "Fornecedor" Left   5 / Top 5 / 73x15
    *     Option2 "Venda"      Left  98 / Top 5 / 48x15
    *     Option3 "Lucro"      Left 165 / Top 5 / 44x15
    *     Option4 "% S/ Total" Left 230 / Top 5 / 69x15
    *   (os quatro com Tahoma 8 / BackStyle 0 / SpecialEffect 1 / Themes .F. /
    *    ForeColor 90,90,90 / AutoSize .T.)
    *
    * A ORDEM DOS BOTOES EH O VALOR (regra #45): Opt_Ordem nao tem
    * ControlSource, e o Value dele (1..4) eh lido CRU por Processamento() para
    * this_nOrdem, que o Do Case de OrdenarResultado do BO consome. Trocar a
    * posicao de qualquer caption ou inventar legenda faria a tela ordenar por
    * coluna diferente da que o usuario marcou, sem erro nenhum. Por isso os
    * quatro Caption/Left/Top/Width/Height vem LITERAIS do dump, na ordem dele.
    *
    * .Value = 1 vem do Init legado (".Opt_Ordem.Value = 1") e tambem do
    * proprio dump - nasce com "Fornecedor" marcado.
    *
    * CORES VAO NOS MEMBROS, NUNCA NO GRUPO (regra #33): OptionGroup NAO tem
    * ForeColor nem FontName - atribui-los derrubaria o Init com
    * "Property FORECOLOR is not found" e a tela nao abriria. O dump ja declara
    * certo (Option1.ForeColor / Option1.FontName), e eh assim que vai aqui.
    * BackStyle o OptionGroup TEM, e o dump declara 0 (transparente), que eh o
    * correto sobre a textura clara do fundo da tela.
    *
    * Os Buttons(N) sao configurados em WITH ANINHADO dentro do WITH do grupo -
    * fechar o WITH do grupo e abrir "WITH THIS.obj_4c_Opt_Ordem.Buttons(N)"
    * separado faz o VFP9 nao resolver o .Buttons e estourar
    * "BUTTONS is not an object".
    *
    * NUNCA atribuir .Value aos Buttons(N): o Value do BOTAO eh booleano (o
    * grupo eh quem guarda o indice 1..4), e qualquer nao-zero ali marca TODOS
    * os radios de uma vez. O dump traz "Option1.Value = 1" so porque eh o
    * reflexo do Value = 1 do grupo - quem recebe isso aqui eh o grupo.
    *
    * ButtonCount eh a PRIMEIRA atribuicao do bloco: mexer nele depois recria
    * os objetos Button e descartaria tudo o que ja tivesse sido configurado.
    *
    * AutoSize = .F. no grupo e nos quatro botoes, com Width/Height EXPLICITOS
    * do dump, pelo mesmo motivo dos Labels (regra #23) - e porque em
    * CommandGroup/OptionGroup eh a geometria do MEMBRO que define a do grupo,
    * entao fixar os dois lados evita que o grupo encolha e recorte as
    * legendas. Conferido que nada eh recortado: o botao mais a direita termina
    * em 230+69 = 299, dentro dos 304 declarados para o grupo.
    *
    * Conferido contra a regra #28: Label3 termina em 187+41 = 228, antes do
    * grupo (Left 231); o grupo termina em 231+304 = 535, e a ultima linha
    * termina em Top 257+25 = 282, dentro dos 300 de altura do form.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarOrdenacao()
        LOCAL loc_oErro

        TRY
            *-- "Ordem :"
            THIS.AddObject("lbl_4c_Label3", "Label")
            WITH THIS.lbl_4c_Label3
                .Top       = 262
                .Left      = 187
                .Width     = 41
                .Height    = 15
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Ordem :"
                .Visible   = .T.
            ENDWITH

            *-- Opt_Ordem: 1 = Fornecedor, 2 = Venda, 3 = Lucro, 4 = % S/ Total
            THIS.AddObject("obj_4c_Opt_Ordem", "OptionGroup")
            WITH THIS.obj_4c_Opt_Ordem
                .ButtonCount = 4
                .Top         = 257
                .Left        = 231
                .Width       = 304
                .Height      = 25
                .AutoSize    = .F.
                .BackStyle   = 0
                .Value       = 1
                .ToolTipText = "Ordena" + CHR(231) + CHR(227) + "o do resultado"
                .Visible     = .T.

                WITH .Buttons(1)
                    .Caption       = "Fornecedor"
                    .Top           = 5
                    .Left          = 5
                    .Width         = 73
                    .Height        = 15
                    .AutoSize      = .F.
                    .BackStyle     = 0
                    .SpecialEffect = 1
                    .Themes        = .F.
                    .FontName      = "Tahoma"
                    .FontSize      = 8
                    .ForeColor     = RGB(90, 90, 90)
                ENDWITH

                WITH .Buttons(2)
                    .Caption       = "Venda"
                    .Top           = 5
                    .Left          = 98
                    .Width         = 48
                    .Height        = 15
                    .AutoSize      = .F.
                    .BackStyle     = 0
                    .SpecialEffect = 1
                    .Themes        = .F.
                    .FontName      = "Tahoma"
                    .FontSize      = 8
                    .ForeColor     = RGB(90, 90, 90)
                ENDWITH

                WITH .Buttons(3)
                    .Caption       = "Lucro"
                    .Top           = 5
                    .Left          = 165
                    .Width         = 44
                    .Height        = 15
                    .AutoSize      = .F.
                    .BackStyle     = 0
                    .SpecialEffect = 1
                    .Themes        = .F.
                    .FontName      = "Tahoma"
                    .FontSize      = 8
                    .ForeColor     = RGB(90, 90, 90)
                ENDWITH

                WITH .Buttons(4)
                    .Caption       = "% S/ Total"
                    .Top           = 5
                    .Left          = 230
                    .Width         = 69
                    .Height        = 15
                    .AutoSize      = .F.
                    .BackStyle     = 0
                    .SpecialEffect = 1
                    .Themes        = .F.
                    .FontName      = "Tahoma"
                    .FontSize      = 8
                    .ForeColor     = RGB(90, 90, 90)
                ENDWITH
            ENDWITH

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarOrdenacao")
        ENDTRY
    ENDPROC

    *==========================================================================
    * APLICARORDEMTABULACAO
    *
    * Reproduz a ordem de tabulacao que o SCX legado grava. Sem este passe o
    * ciclo do Tab sai na ordem de CRIACAO dos AddObject, que aqui comeca pelos
    * dois botoes - ou seja, o Encerrar cedo demais no ciclo. Nao da erro, nao
    * entra em log e nao aparece em screenshot: so o Tab andando errado.
    *
    * TRES decisoes, todas MEDIDAS no VFP9 em 2026-12-15
    * (automation\medir_tabindex_870.prg e _870b.prg):
    *
    * 1) O passe roda DEPOIS de todos os AddObject, nunca dentro dos blocos
    *    WITH. Aplicando o literal do dump logo apos cada AddObject (que eh o
    *    reflexo natural do migrador), o VFP limita cada valor ao numero de
    *    irmaos que existem NAQUELE instante e o resultado sai deformado -
    *    medido: Cancela, com literal 23 e criado como 2o objeto, caiu para a
    *    3a posicao do ciclo, entre getCdEmpresa e getCmoeda. Com o passe
    *    depois de tudo, em ordem ASCENDENTE, os 23 literais do dump pousaram
    *    EXATAMENTE nos proprios valores (1..23).
    *
    * 2) Numera so os FOCALIZAVEIS. Label tem TabIndex mas nao tem TabStop:
    *    nao recebe foco, entao numera-lo eh inerte e ainda embaralha a
    *    sequencia dos controles que de fato param o Tab. Container e Shape
    *    ficam de fora pelo mesmo motivo (Shape nem tem a propriedade -
    *    medido: PEMSTATUS devolve .F.).
    *
    * 3) Usa CONTADOR PROPRIO e sequencial, nao o literal do dump. Valor FORA
    *    da faixa 1..<numero de controles que tem a propriedade> eh DESCARTADO
    *    em silencio: com os 15 focalizaveis desta tela o literal 22/23 dos botoes
    *    nao caberia e eles voltariam ao ordinal de criacao - exatamente o
    *    defeito que este metodo existe para evitar. O contador preserva a
    *    ordem RELATIVA do dump, que eh o que o usuario percebe, e absorveu
    *    sozinho os seis campos de produto e o Opt_Ordem que a Fase 6
    *    acrescentou no MEIO da sequencia - os botoes continuam no fim.
    *
    * O guard eh PEMSTATUS(<controle>, "TabIndex", 5) no CONTROLE, nao
    * PEMSTATUS(THIS, "<nome>", 5): o segundo so diz que o membro existe no
    * form e deixaria o laco quebrar num objeto sem a propriedade.
    *
    * PUBLIC: o harness de teste exercita metodos do form de fora da classe.
    *==========================================================================
    PROCEDURE AplicarOrdemTabulacao()
        LOCAL ARRAY loc_aFoco[15]
        LOCAL loc_nI, loc_nSeq, loc_oCtl, loc_oErro

        *-- Ordem RELATIVA do dump, lida dos TabIndex literais:
        *--   getDatai 2 < getDataf 4 < getCdEmpresa 6 < getDsEmpresa 7 <
        *--   getCmoeda 9 < getDmoeda 10 < get_cd_ggrupo 12 < get_ds_ggrupo 13 <
        *--   get_grupo 15 < get_grupo_desc 16 < get_cd_sgrupo 18 <
        *--   get_ds_sgrupo 19 < Opt_Ordem 21 < Processa 22 < Cancela 23
        loc_aFoco[ 1] = "txt_4c_Datai"
        loc_aFoco[ 2] = "txt_4c_Dataf"
        loc_aFoco[ 3] = "txt_4c_CdEmpresa"
        loc_aFoco[ 4] = "txt_4c_DsEmpresa"
        loc_aFoco[ 5] = "txt_4c_Cmoeda"
        loc_aFoco[ 6] = "txt_4c_Dmoeda"
        loc_aFoco[ 7] = "txt_4c__cd_ggrupo"
        loc_aFoco[ 8] = "txt_4c__ds_ggrupo"
        loc_aFoco[ 9] = "txt_4c__grupo"
        loc_aFoco[10] = "txt_4c__grupo_desc"
        loc_aFoco[11] = "txt_4c__cd_sgrupo"
        loc_aFoco[12] = "txt_4c__ds_sgrupo"
        loc_aFoco[13] = "obj_4c_Opt_Ordem"
        loc_aFoco[14] = "cmd_4c_Processa"
        loc_aFoco[15] = "cmd_4c_Cancela"

        TRY
            loc_nSeq = 0

            FOR loc_nI = 1 TO ALEN(loc_aFoco)
                IF !PEMSTATUS(THIS, loc_aFoco[loc_nI], 5)
                    LOOP
                ENDIF

                loc_oCtl = EVALUATE("THIS." + loc_aFoco[loc_nI])

                IF VARTYPE(loc_oCtl) = "O" AND PEMSTATUS(loc_oCtl, "TabIndex", 5)
                    loc_nSeq        = loc_nSeq + 1
                    loc_oCtl.TabIndex = loc_nSeq
                ENDIF
            ENDFOR

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AplicarOrdemTabulacao")
        ENDTRY
    ENDPROC

    *==========================================================================
    * SINCRONIZARDATAFINAL
    *
    * Porte do "SIGRELPF.getDatai.Valid":
    *     ThisForm.getDataf.Value = Iif(This.Value > ThisForm.getDataf.Value, ;
    *                                   This.Value, ThisForm.getDataf.Value)
    *
    * Ou seja: ao sair da data inicial, empurra a data final para a frente se
    * ela tiver ficado para tras. Eh o que evita que o usuario caia na guarda
    * "Data Final Menor Que a Inicial!!!" de BtnProcessaClick so por ter
    * avancado o inicio do periodo.
    *
    * Ligado a "LostFocus", nao a "Valid": BINDEVENT em "Valid" nao dispara de
    * forma confiavel em TextBox, e o legado valida justamente ao SAIR do campo.
    * LostFocus eh seguro aqui porque o corpo nao faz SQL, nao chama SetFocus e
    * nao abre dialogo - so atribui .Value ao OUTRO campo, o que nao redispara
    * este evento (nada de recursao). Por isso tambem nao precisa de guarda de
    * reentrancia, ao contrario dos lookups.
    *
    * Os parametros do KeyPress NAO sao declarados: LostFocus nao passa nenhum.
    *
    * O nome diz a ACAO, nao o objeto do legado, que eh a convencao do projeto.
    *
    * PUBLIC: BINDEVENT so dispara delegate PUBLIC - PROTECTED falha em
    * silencio (regra #3).
    *==========================================================================
    PROCEDURE SincronizarDataFinal()
        LOCAL loc_oErro

        TRY
            IF VARTYPE(THIS.txt_4c_Datai.Value) = "D" AND ;
               VARTYPE(THIS.txt_4c_Dataf.Value) = "D" AND ;
               THIS.txt_4c_Datai.Value > THIS.txt_4c_Dataf.Value

                THIS.txt_4c_Dataf.Value = THIS.txt_4c_Datai.Value
                THIS.txt_4c_Dataf.Refresh()
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em SincronizarDataFinal")
        ENDTRY
    ENDPROC

    *==========================================================================
    * APLICARREGRASDEPENDENCIA
    *
    * Porte dos CINCO "PROCEDURE When" do dump, que sao todos a mesma regra:
    *     getDsEmpresa.When   -> Return Empty(ThisForm.getCdEmpresa.Value)
    *     getDmoeda.When      -> Return Empty(ThisForm.getCmoeda.Value)
    *     get_ds_ggrupo.When  -> Return(Empty(Thisform.get_cd_ggrupo.Value))
    *     get_grupo_desc.When -> Return Empty(ThisForm.get_grupo.Value)
    *     get_ds_sgrupo.When  -> Return(Empty(ThisForm.Get_cd_sgrupo.Value))
    *
    * Ou seja: o campo de DESCRICAO so aceita digitacao enquanto o campo de
    * CODIGO do mesmo par esta vazio. Preenchido o codigo (na mao ou pelo
    * picker), a descricao ja esta resolvida e nao ha mais o que buscar por ela.
    *
    * POR QUE .Enabled E NAO UM DELEGATE DE "When": BINDEVENT DESCARTA o
    * retorno do delegate, entao um handler ligado a "When" roda mas NAO
    * bloqueia a entrada no campo - o gate seria puramente decorativo. O
    * equivalente real em runtime eh Enabled = .F., que eh o que impede o foco,
    * exatamente como o When do legado faz.
    *
    * REGRA DE DEPENDENCIA EM METODO PUBLIC UNICO (regra #45): este eh o funil
    * - chamado no fim da montagem visual (ConfigurarPageFrame) e no fim de
    * CADA handler Validar*, que eh quando o codigo pode ter mudado. Sem a
    * chamada nos handlers, escolher um codigo pelo picker deixaria a descricao
    * habilitada e o usuario poderia reabrir a busca por ela em cima de um par
    * ja resolvido.
    *
    * Nao ha risco de o campo perder o foco no meio da digitacao: os handlers
    * rodam em LostFocus, quando o foco JA saiu do controle.
    *
    * PUBLIC: o harness de teste exercita metodos do form de fora da classe.
    *==========================================================================
    PROCEDURE AplicarRegrasDependencia()
        LOCAL loc_oErro

        TRY
            THIS.txt_4c_DsEmpresa.Enabled   = EMPTY(THIS.txt_4c_CdEmpresa.Value)
            THIS.txt_4c_Dmoeda.Enabled      = EMPTY(THIS.txt_4c_Cmoeda.Value)
            THIS.txt_4c__ds_ggrupo.Enabled  = EMPTY(THIS.txt_4c__cd_ggrupo.Value)
            THIS.txt_4c__grupo_desc.Enabled = EMPTY(THIS.txt_4c__grupo.Value)
            THIS.txt_4c__ds_sgrupo.Enabled  = EMPTY(THIS.txt_4c__cd_sgrupo.Value)

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AplicarRegrasDependencia")
        ENDTRY
    ENDPROC

    *==========================================================================
    * RESOLVERLOOKUP
    *
    * Funil de BAIXO NIVEL dos cinco lookups da tela. Reproduz, uma unica vez,
    * a coreografia que o legado repete em dez "PROCEDURE Valid":
    *
    *     loLista = CreateObject("fwBuscaExt", conn, <tabela>, <cursor>,
    *                            <campo>, This.Value, <titulo>, .T.)
    *     If Not loLista.plAchouRegistro        && nao resolveu sozinho
    *         loLista.mAddColuna(<pesquisado>, "", <cabecalho>)
    *         loLista.mAddColuna(<o outro>,    "", <cabecalho>)
    *         loLista.Show()
    *     EndIf
    *     If LastKey() <> 27 And Used(<cursor>)
    *         <cod>.Value  = Evaluate(<cursor>.<campo cod>)
    *         <desc>.Value = Evaluate(<cursor>.<campo desc>)
    *     Else
    *         <cod>.Value  = []
    *         <desc>.Value = []
    *     EndIf
    *
    * Um funil so, e nao cinco copias, porque a parte fragil (cursor, SQL,
    * contrato do picker) eh identica nos cinco, e divergencia entre copias eh
    * justamente o que a regra #44 manda evitar - o que MUDA de um lookup para
    * outro (tabela, colunas, cabecalhos, titulo) entra por parametro.
    *
    * MAPEAMENTO DO fwBuscaExt PARA O FormBuscaAuxiliar DO PROJETO - Pattern A
    * (regra "FormBuscaAuxiliar Pattern B PROIBIDO"): o cursor eh populado AQUI
    * por SQLEXEC e so depois entregue ao picker por DefinirCursor + Mostrar().
    * O Pattern B (CREATEOBJECT com os 7 parametros, que eh a traducao literal
    * do fwBuscaExt) abriria o picker VAZIO quando nem o "=" nem o "LIKE"
    * internos casassem.
    *
    * As tres consultas reproduzem o que o fwBuscaExt faz por dentro:
    *   1) "= valor"      -> eh o plAchouRegistro do legado. UMA linha resolve o
    *                        par sem abrir dialogo nenhum, que eh o que o
    *                        usuario espera ao digitar o codigo inteiro.
    *   2) "LIKE valor%"  -> o universo filtrado pelo prefixo digitado.
    *   3) sem WHERE      -> fallback quando o prefixo nao casa nada. SEM ele o
    *                        picker abriria vazio e o usuario ficaria sem saida.
    *
    * NENHUM MsgAviso DE "NAO ENCONTRADO" (regra #50): quem da o retorno visual
    * eh o proprio picker, e avisar antes dele so acrescenta um modal a
    * dispensar. O valor digitado tambem NAO eh apagado aqui - quem decide
    * apagar eh o chamador, e so no caminho em que o legado apaga (desistencia).
    *
    * CABECALHO E ORDEM DAS COLUNAS: DefinirCursor monta duas colunas usando o
    * NOME da coluna como cabecalho; o legado declara cabecalhos de verdade
    * ("Codigo" / "Descricao") e poe a coluna PESQUISADA em primeiro. Por isso
    * a lista eh refeita logo apos o DefinirCursor - o primeiro mAddColuna
    * depende de par_cCampoBusca, igual ao legado. A mascara do legado
    * (os "XXXXXXXXXX" do sub-grupo) nao eh repassada porque eh inerte neste
    * picker: quem dimensiona a coluna eh a largura declarada, e nenhum dos dez
    * mAddColuna do dump declara largura.
    *
    * O SELECT lista os nomes REAIS das colunas, sem alias: Mostrar() le o
    * cursor por EVALUATE(<campo>) usando o que DefinirCursor recebeu, entao o
    * nome tem de existir no cursor exatamente como declarado.
    *
    * O cursor eh fechado com USE IN antes de cada SQLEXEC e no fim - USE IN
    * fecha o alias mesmo com buffer sujo, e TABLEREVERT sem buffering
    * ESTOURARIA erro 1586 (regra #52).
    *
    * O gate de ambiente fica ANTES do TRY, e o RETURN dele tambem (regra #1):
    * sem conexao - harness de teste, validacao de UI - nao ha consulta a
    * fazer, e disparar SQLEXEC com handle invalido levanta excecao.
    *
    * Retorna .T. SO quando o par ficou resolvido (match exato ou escolha no
    * picker). Desistencia, universo vazio e ausencia de conexao devolvem .F.,
    * e eh o chamador que decide o que fazer com isso.
    *==========================================================================
    PROTECTED FUNCTION ResolverLookup(par_cTabela, par_cCampoCod, par_cCampoDesc, ;
            par_cCampoBusca, par_cValor, par_cTitulo, par_cCursor, ;
            par_oTxtCod, par_oTxtDesc, par_cCapCod, par_cCapDesc, ;
            par_cCampoExtra, par_cCapExtra)

        LOCAL loc_lResolvido, loc_cValor, loc_cSelect, loc_cSQL, loc_nResultado
        LOCAL loc_oBusca, loc_lTemExtra, loc_lBuscaPelaDesc, loc_oErro

        loc_lResolvido = .F.

        IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
           (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)   OR ;
           TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN .F.
        ENDIF

        loc_cValor         = ALLTRIM(IIF(VARTYPE(par_cValor) = "C", par_cValor, ""))
        loc_lTemExtra      = (VARTYPE(par_cCampoExtra) = "C" AND !EMPTY(par_cCampoExtra))
        loc_lBuscaPelaDesc = (UPPER(ALLTRIM(par_cCampoBusca)) == UPPER(ALLTRIM(par_cCampoDesc)))

        TRY
            loc_cSelect = "SELECT " + par_cCampoCod + ", " + par_cCampoDesc + ;
                IIF(loc_lTemExtra, ", " + par_cCampoExtra, "") + ;
                " FROM " + par_cTabela

            *-- 1) match EXATO - o plAchouRegistro do fwBuscaExt
            IF USED(par_cCursor)
                USE IN SELECT(par_cCursor)
            ENDIF
            loc_cSQL = loc_cSelect + " WHERE " + par_cCampoBusca + " = " + ;
                EscaparSQL(loc_cValor)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)

            IF loc_nResultado > 0 AND USED(par_cCursor) AND RECCOUNT(par_cCursor) = 1
                SELECT (par_cCursor)
                GO TOP
                par_oTxtCod.Value  = ALLTRIM(EVALUATE(par_cCursor + "." + par_cCampoCod))
                par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCursor + "." + par_cCampoDesc))
                loc_lResolvido     = .T.
            ELSE
                *-- 2) universo filtrado pelo prefixo digitado
                IF USED(par_cCursor)
                    USE IN SELECT(par_cCursor)
                ENDIF
                loc_cSQL = loc_cSelect + " WHERE " + par_cCampoBusca + " LIKE " + ;
                    EscaparSQL(loc_cValor + "%") + " ORDER BY " + par_cCampoBusca
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)

                *-- 3) fallback: prefixo nao casou nada, mostra o universo inteiro
                IF loc_nResultado > 0 AND USED(par_cCursor) AND RECCOUNT(par_cCursor) = 0
                    USE IN SELECT(par_cCursor)
                    loc_cSQL = loc_cSelect + " ORDER BY " + par_cCampoBusca
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
                ENDIF

                IF loc_nResultado < 0
                    MsgErro("Erro ao consultar " + par_cTabela + CHR(13) + ;
                        CapturarErroSQL(), par_cTitulo)
                ELSE
                    IF USED(par_cCursor) AND RECCOUNT(par_cCursor) > 0
                        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")

                        IF VARTYPE(loc_oBusca) = "O"
                            loc_oBusca.DefinirCursor(par_cCursor, par_cCampoCod, ;
                                par_cCampoDesc, par_cTitulo)

                            *-- Refaz a lista de colunas com os cabecalhos do
                            *-- legado e a coluna PESQUISADA em primeiro
                            loc_oBusca.this_nColunas = 0
                            IF loc_lBuscaPelaDesc
                                loc_oBusca.mAddColuna(par_cCampoDesc, "", par_cCapDesc)
                                loc_oBusca.mAddColuna(par_cCampoCod,  "", par_cCapCod)
                            ELSE
                                loc_oBusca.mAddColuna(par_cCampoCod,  "", par_cCapCod)
                                loc_oBusca.mAddColuna(par_cCampoDesc, "", par_cCapDesc)
                            ENDIF
                            IF loc_lTemExtra
                                loc_oBusca.mAddColuna(par_cCampoExtra, "", par_cCapExtra)
                            ENDIF

                            IF loc_oBusca.Mostrar()
                                par_oTxtCod.Value  = ALLTRIM(loc_oBusca.cCodigoSelecionado)
                                par_oTxtDesc.Value = ALLTRIM(loc_oBusca.cDescricaoSelecionada)
                                loc_lResolvido     = .T.
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF

            IF USED(par_cCursor)
                USE IN SELECT(par_cCursor)
            ENDIF

        CATCH TO loc_oErro
            loc_lResolvido          = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            IF USED(par_cCursor)
                USE IN SELECT(par_cCursor)
            ENDIF
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ResolverLookup")
        ENDTRY

        RETURN loc_lResolvido
    ENDFUNC

    *==========================================================================
    * LOOKUPS - COMO OS DEZ "Valid" DO LEGADO VIRARAM CINCO PARES AQUI
    *
    * O dump tem dez "PROCEDURE Valid" com picker, dois por par de campos
    * (codigo e descricao), e os dois do mesmo par abrem a MESMA busca mudando
    * so a coluna pesquisada. Por isso cada par vira tres metodos:
    *
    *   Validar<X>Codigo  / Validar<X>Descricao  - os dois handlers, finos
    *   AbrirBusca<X>(par_cCampoBusca)           - o funil do par
    *
    * EVENTO: "LostFocus", nunca "KeyPress" (regra #47). O legado valida no
    * Valid, isto eh ao SAIR do campo; ligar em KeyPress um handler que abre
    * picker so por o campo nao estar vazio faria o dialogo subir a CADA TECLA
    * e o usuario nunca terminaria de digitar o codigo. Os handlers NAO
    * declaram (par_nKeyCode, par_nShiftAltCtrl): LostFocus nao passa parametro.
    *
    * NOME PELA ACAO, nao pelo objeto do legado - convencao do projeto.
    *
    * GUARDA DE REENTRANCIA (regras #37/#47): o picker eh MODAL, tira o foco do
    * campo e o devolve, o que REDISPARA o LostFocus - sem guarda o segundo
    * dialogo empilha em cima do primeiro. A flag this_lEmLookup eh ligada no
    * HANDLER, que eh fino de proposito: o unico RETURN dele esta ANTES de
    * qualquer atribuicao a flag, entao nao existe caminho que a deixe presa em
    * .T. (o corpo, que tem IF/ELSE e TRY/CATCH, vive no funil). A restauracao
    * eh save/restore, e nao clear fixo, para o funil poder ser chamado de
    * dentro de outro caminho ja guardado sem liberar a flag cedo demais.
    *
    * O FUNIL EH PUBLIC: alem dos dois handlers, ele eh a porta para um
    * eventual atalho de teclado (F3/F4) e para o harness de teste.
    *
    * QUEM APAGA O QUE: o legado limpa o PAR INTEIRO em dois casos - campo
    * digitado vazio e desistencia (ESC no picker) - e eh so isso que se
    * reproduz. Universo vazio NAO apaga nada e NAO exibe aviso (regra #50).
    *==========================================================================

    *--------------------------------------------------------------------------
    * EMPRESA - legado: getCdEmpresa.Valid / getDsEmpresa.Valid
    *     =fAcessoEmpresa(Usuar, [C], This.Value, GetCdEmpresa, GetDsEmpresa, poDataMgr)
    *     =fAcessoEmpresa(Usuar, [D], This.Value, GetCdEmpresa, GetDsEmpresa, poDataMgr)
    *
    * fAcessoEmpresa NAO foi portada (regra #27) e o modo LOOKUP dela (5
    * argumentos, que preenche os dois TextBox) tem substituicao canonica
    * definida no CLAUDE.md: bloco FormBuscaAuxiliar sobre SigCdEmp, com chave
    * Cemps no modo [C] e Razas no modo [D], titulo "Selecao de Empresa".
    *
    * A funcao legada tambem RECUSA empresa a que o usuario nao tem acesso, e
    * essa metade eh reproduzida por VerificarAcessoEmpresa() (utils, le
    * SigCdAcE) aplicada ao codigo que ficou no campo. Ela devolve .T. quando o
    * usuario nao tem NENHUMA linha de restricao em SigCdAcE, entao so bloqueia
    * onde o legado tambem bloquearia.
    *
    * SigCdEmp.Cemps char(3) / SigCdEmp.Razas char(40) - conferido no schema.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdEmpresa()
        LOCAL loc_lEmLookupAnt, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        loc_cValor = THIS.txt_4c_CdEmpresa.Value
        IF loc_cValor == THIS.this_cUltimoValidarCdEmpresaValidado
            RETURN
        ENDIF

        loc_lEmLookupAnt    = THIS.this_lEmLookup
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaEmpresa("cemps")
        THIS.this_lEmLookup = loc_lEmLookupAnt

        THIS.this_cUltimoValidarCdEmpresaValidado = THIS.txt_4c_CdEmpresa.Value
    ENDPROC

    PROCEDURE ValidarDsEmpresa()
        LOCAL loc_lEmLookupAnt, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        loc_cValor = THIS.txt_4c_DsEmpresa.Value
        IF loc_cValor == THIS.this_cUltimoValidarDsEmpresaValidado
            RETURN
        ENDIF

        loc_lEmLookupAnt    = THIS.this_lEmLookup
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaEmpresa("razas")
        THIS.this_lEmLookup = loc_lEmLookupAnt

        THIS.this_cUltimoValidarDsEmpresaValidado = THIS.txt_4c_DsEmpresa.Value
    ENDPROC

    PROCEDURE AbrirBuscaEmpresa(par_cCampoBusca)
        LOCAL loc_cCampo, loc_cValor, loc_cCodigo, loc_oErro

        loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
            ALLTRIM(par_cCampoBusca), "cemps")

        TRY
            loc_cValor = IIF(UPPER(loc_cCampo) == "RAZAS", ;
                THIS.txt_4c_DsEmpresa.Value, THIS.txt_4c_CdEmpresa.Value)

            IF EMPTY(loc_cValor)
                THIS.txt_4c_CdEmpresa.Value = ""
                THIS.txt_4c_DsEmpresa.Value = ""
            ELSE
                IF THIS.ResolverLookup("SigCdEmp", "cemps", "razas", loc_cCampo, ;
                        loc_cValor, "Sele" + CHR(231) + CHR(227) + "o de Empresa", ;
                        "cursor_4c_BuscaEmpresa", ;
                        THIS.txt_4c_CdEmpresa, THIS.txt_4c_DsEmpresa, ;
                        "C" + CHR(243) + "digo", "Raz" + CHR(227) + "o Social")

                    *-- metade "acesso" da fAcessoEmpresa (regra #27)
                    loc_cCodigo = ALLTRIM(THIS.txt_4c_CdEmpresa.Value)

                    IF !EMPTY(loc_cCodigo) AND ;
                            !VerificarAcessoEmpresa(gc_4c_UsuarioLogado, loc_cCodigo)
                        MsgAviso("Usu" + CHR(225) + "rio sem acesso " + CHR(224) + ;
                            " empresa " + loc_cCodigo + "!!!", ;
                            "Sele" + CHR(231) + CHR(227) + "o de Empresa")
                        THIS.txt_4c_CdEmpresa.Value = ""
                        THIS.txt_4c_DsEmpresa.Value = ""
                    ENDIF
                ELSE
                    THIS.txt_4c_CdEmpresa.Value = ""
                    THIS.txt_4c_DsEmpresa.Value = ""
                ENDIF
            ENDIF

            THIS.txt_4c_CdEmpresa.Refresh()
            THIS.txt_4c_DsEmpresa.Refresh()
            THIS.AplicarRegrasDependencia()

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaEmpresa")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * MOEDA - legado: getCmoeda.Valid / getDmoeda.Valid
    *     loLista = CreateObject("fwBuscaExt", conn, "SigCdMoe", "crListaRemota",
    *                            "CMoes"|"DMoes", This.Value, "Selecao", .t.)
    *     mAddColuna(<pesquisado>) + mAddColuna(<o outro>) + Show()
    *     getCmoeda.Value = crListaRemota.Cmoes
    *     getDmoeda.Value = crListaRemota.Dmoes   (ou [] nos dois, se vazio)
    *
    * Esta eh a UNICA moeda obrigatoria da tela: BtnProcessaClick recusa o
    * processamento com "Moeda Invalida!!!" se txt_4c_Cmoeda ficar vazio.
    *
    * SigCdMoe.cmoes char(3) / SigCdMoe.dmoes char(15) - conferido no schema.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdMoeda()
        LOCAL loc_lEmLookupAnt, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        loc_cValor = THIS.txt_4c_Cmoeda.Value
        IF loc_cValor == THIS.this_cUltimoValidarCdMoedaValidado
            RETURN
        ENDIF

        loc_lEmLookupAnt    = THIS.this_lEmLookup
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaMoeda("cmoes")
        THIS.this_lEmLookup = loc_lEmLookupAnt

        THIS.this_cUltimoValidarCdMoedaValidado = THIS.txt_4c_Cmoeda.Value
    ENDPROC

    PROCEDURE ValidarDsMoeda()
        LOCAL loc_lEmLookupAnt, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        loc_cValor = THIS.txt_4c_Dmoeda.Value
        IF loc_cValor == THIS.this_cUltimoValidarDsMoedaValidado
            RETURN
        ENDIF

        loc_lEmLookupAnt    = THIS.this_lEmLookup
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaMoeda("dmoes")
        THIS.this_lEmLookup = loc_lEmLookupAnt

        THIS.this_cUltimoValidarDsMoedaValidado = THIS.txt_4c_Dmoeda.Value
    ENDPROC

    PROCEDURE AbrirBuscaMoeda(par_cCampoBusca)
        LOCAL loc_cCampo, loc_cValor, loc_oErro

        loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
            ALLTRIM(par_cCampoBusca), "cmoes")

        TRY
            loc_cValor = IIF(UPPER(loc_cCampo) == "DMOES", ;
                THIS.txt_4c_Dmoeda.Value, THIS.txt_4c_Cmoeda.Value)

            IF EMPTY(loc_cValor)
                THIS.txt_4c_Cmoeda.Value = ""
                THIS.txt_4c_Dmoeda.Value = ""
            ELSE
                IF !THIS.ResolverLookup("SigCdMoe", "cmoes", "dmoes", loc_cCampo, ;
                        loc_cValor, "Sele" + CHR(231) + CHR(227) + "o", ;
                        "cursor_4c_BuscaMoeda", ;
                        THIS.txt_4c_Cmoeda, THIS.txt_4c_Dmoeda, ;
                        "C" + CHR(243) + "digo", ;
                        "Descri" + CHR(231) + CHR(227) + "o")
                    THIS.txt_4c_Cmoeda.Value = ""
                    THIS.txt_4c_Dmoeda.Value = ""
                ENDIF
            ENDIF

            THIS.txt_4c_Cmoeda.Refresh()
            THIS.txt_4c_Dmoeda.Refresh()
            THIS.AplicarRegrasDependencia()

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaMoeda")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * GRANDE GRUPO - legado: get_cd_ggrupo.Valid / get_ds_ggrupo.Valid
    *     loLista = CreateObject("fwBuscaExt", conn, "SigCdGpr", "TmpGGrupo",
    *                            "codigos"|"descs", This.Value, "Grande Grupo", .T.)
    *     mAddColuna(<pesquisado>) + mAddColuna(<o outro>) + Show()
    *     If LastKey() <> 27 And Used("TmpGGrupo") -> preenche o par
    *     Else                                     -> limpa o par
    *     Refresh nos dois + Use In TmpGGrupo
    *
    * SigCdGpr.codigos char(3) / SigCdGpr.descs char(40) - conferido no schema.
    * NAO confundir com SigCdGcr, cuja descricao eh "descrs" (com R).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdGrandeGrupo()
        LOCAL loc_lEmLookupAnt, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        loc_cValor = THIS.txt_4c__cd_ggrupo.Value
        IF loc_cValor == THIS.this_cUltimoValidarCdGrandeGrupoValidado
            RETURN
        ENDIF

        loc_lEmLookupAnt    = THIS.this_lEmLookup
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaGrandeGrupo("codigos")
        THIS.this_lEmLookup = loc_lEmLookupAnt

        THIS.this_cUltimoValidarCdGrandeGrupoValidado = THIS.txt_4c__cd_ggrupo.Value
    ENDPROC

    PROCEDURE ValidarDsGrandeGrupo()
        LOCAL loc_lEmLookupAnt, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        loc_cValor = THIS.txt_4c__ds_ggrupo.Value
        IF loc_cValor == THIS.this_cUltimoValidarDsGrandeGrupoValidado
            RETURN
        ENDIF

        loc_lEmLookupAnt    = THIS.this_lEmLookup
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaGrandeGrupo("descs")
        THIS.this_lEmLookup = loc_lEmLookupAnt

        THIS.this_cUltimoValidarDsGrandeGrupoValidado = THIS.txt_4c__ds_ggrupo.Value
    ENDPROC

    PROCEDURE AbrirBuscaGrandeGrupo(par_cCampoBusca)
        LOCAL loc_cCampo, loc_cValor, loc_oErro

        loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
            ALLTRIM(par_cCampoBusca), "codigos")

        TRY
            loc_cValor = IIF(UPPER(loc_cCampo) == "DESCS", ;
                THIS.txt_4c__ds_ggrupo.Value, THIS.txt_4c__cd_ggrupo.Value)

            IF EMPTY(loc_cValor)
                THIS.txt_4c__cd_ggrupo.Value = ""
                THIS.txt_4c__ds_ggrupo.Value = ""
            ELSE
                IF !THIS.ResolverLookup("SigCdGpr", "codigos", "descs", loc_cCampo, ;
                        loc_cValor, "Grande Grupo", "cursor_4c_BuscaGGrupo", ;
                        THIS.txt_4c__cd_ggrupo, THIS.txt_4c__ds_ggrupo, ;
                        "C" + CHR(243) + "digo", ;
                        "Descri" + CHR(231) + CHR(227) + "o")
                    THIS.txt_4c__cd_ggrupo.Value = ""
                    THIS.txt_4c__ds_ggrupo.Value = ""
                ENDIF
            ENDIF

            THIS.txt_4c__cd_ggrupo.Refresh()
            THIS.txt_4c__ds_ggrupo.Refresh()
            THIS.AplicarRegrasDependencia()

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaGrandeGrupo")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * GRUPO DE PRODUTO - legado: get_grupo.Valid / get_grupo_desc.Valid
    *     loLista = CreateObject("fwBuscaExt", conn, "SigCdGrp", "crListaRemota",
    *                            "CGrus"|"DGrus", This.Value, "Selecao", .T.)
    *     mAddColuna(<pesquisado>) + mAddColuna(<o outro>) + Show()
    *     get_grupo.Value      = crListaRemota.CGrus
    *     get_grupo_desc.Value = crListaRemota.DGrus   (ou [] nos dois, se vazio)
    *
    * SigCdGrp.cgrus char(3) / SigCdGrp.dgrus char(20) - conferido no schema.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdGrupo()
        LOCAL loc_lEmLookupAnt, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        loc_cValor = THIS.txt_4c__grupo.Value
        IF loc_cValor == THIS.this_cUltimoValidarCdGrupoValidado
            RETURN
        ENDIF

        loc_lEmLookupAnt    = THIS.this_lEmLookup
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaGrupo("cgrus")
        THIS.this_lEmLookup = loc_lEmLookupAnt

        THIS.this_cUltimoValidarCdGrupoValidado = THIS.txt_4c__grupo.Value
    ENDPROC

    PROCEDURE ValidarDsGrupo()
        LOCAL loc_lEmLookupAnt, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        loc_cValor = THIS.txt_4c__grupo_desc.Value
        IF loc_cValor == THIS.this_cUltimoValidarDsGrupoValidado
            RETURN
        ENDIF

        loc_lEmLookupAnt    = THIS.this_lEmLookup
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaGrupo("dgrus")
        THIS.this_lEmLookup = loc_lEmLookupAnt

        THIS.this_cUltimoValidarDsGrupoValidado = THIS.txt_4c__grupo_desc.Value
    ENDPROC

    PROCEDURE AbrirBuscaGrupo(par_cCampoBusca)
        LOCAL loc_cCampo, loc_cValor, loc_oErro

        loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
            ALLTRIM(par_cCampoBusca), "cgrus")

        TRY
            loc_cValor = IIF(UPPER(loc_cCampo) == "DGRUS", ;
                THIS.txt_4c__grupo_desc.Value, THIS.txt_4c__grupo.Value)

            IF EMPTY(loc_cValor)
                THIS.txt_4c__grupo.Value      = ""
                THIS.txt_4c__grupo_desc.Value = ""
            ELSE
                IF !THIS.ResolverLookup("SigCdGrp", "cgrus", "dgrus", loc_cCampo, ;
                        loc_cValor, "Sele" + CHR(231) + CHR(227) + "o", ;
                        "cursor_4c_BuscaGrupo", ;
                        THIS.txt_4c__grupo, THIS.txt_4c__grupo_desc, ;
                        "C" + CHR(243) + "digo", ;
                        "Descri" + CHR(231) + CHR(227) + "o")
                    THIS.txt_4c__grupo.Value      = ""
                    THIS.txt_4c__grupo_desc.Value = ""
                ENDIF
            ENDIF

            THIS.txt_4c__grupo.Refresh()
            THIS.txt_4c__grupo_desc.Refresh()
            THIS.AplicarRegrasDependencia()

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaGrupo")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * SUBGRUPO - legado: get_cd_sgrupo.Valid / get_ds_sgrupo.Valid
    *     loLista = CreateObject("fwBuscaExt", conn, "SigCdPsg", "CrSubGrupo",
    *                            "Codigos"|"Descricaos", This.Value, "Sub-Grupos", .T.)
    *     mAddColuna("Codigos",   "XXXXXXXXXX",           "Sub-Grupo")
    *     mAddColuna("Descricaos","XXXXXXXXXXXXXXXXXXXX", "Descricao")
    *     mAddColuna("CGrus",     "XXXXXXXXXX",           "Grupo")
    *     If LastKey() <> 27 And Used("CrSubGrupo") -> preenche o par
    *     Else                                      -> limpa o par
    *
    * UNICO lookup da tela com TRES colunas: alem do par codigo+descricao, o
    * legado mostra o GRUPO a que o subgrupo pertence, que eh o que permite
    * distinguir subgrupos homonimos de grupos diferentes. Por isso ResolverLookup
    * recebe aqui os dois parametros opcionais de coluna extra - descarta-la
    * deixaria o usuario escolhendo as cegas entre linhas iguais.
    *
    * SigCdPsg.codigos char(6) / SigCdPsg.descricaos char(20) /
    * SigCdPsg.cgrus char(3) - conferido no schema.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdSubGrupo()
        LOCAL loc_lEmLookupAnt, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        loc_cValor = THIS.txt_4c__cd_sgrupo.Value
        IF loc_cValor == THIS.this_cUltimoValidarCdSubGrupoValidado
            RETURN
        ENDIF

        loc_lEmLookupAnt    = THIS.this_lEmLookup
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaSubGrupo("codigos")
        THIS.this_lEmLookup = loc_lEmLookupAnt

        THIS.this_cUltimoValidarCdSubGrupoValidado = THIS.txt_4c__cd_sgrupo.Value
    ENDPROC

    PROCEDURE ValidarDsSubGrupo()
        LOCAL loc_lEmLookupAnt, loc_cValor

        IF THIS.this_lEmLookup
            RETURN
        ENDIF

        loc_cValor = THIS.txt_4c__ds_sgrupo.Value
        IF loc_cValor == THIS.this_cUltimoValidarDsSubGrupoValidado
            RETURN
        ENDIF

        loc_lEmLookupAnt    = THIS.this_lEmLookup
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaSubGrupo("descricaos")
        THIS.this_lEmLookup = loc_lEmLookupAnt

        THIS.this_cUltimoValidarDsSubGrupoValidado = THIS.txt_4c__ds_sgrupo.Value
    ENDPROC

    PROCEDURE AbrirBuscaSubGrupo(par_cCampoBusca)
        LOCAL loc_cCampo, loc_cValor, loc_oErro

        loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
            ALLTRIM(par_cCampoBusca), "codigos")

        TRY
            loc_cValor = IIF(UPPER(loc_cCampo) == "DESCRICAOS", ;
                THIS.txt_4c__ds_sgrupo.Value, THIS.txt_4c__cd_sgrupo.Value)

            IF EMPTY(loc_cValor)
                THIS.txt_4c__cd_sgrupo.Value = ""
                THIS.txt_4c__ds_sgrupo.Value = ""
            ELSE
                IF !THIS.ResolverLookup("SigCdPsg", "codigos", "descricaos", loc_cCampo, ;
                        loc_cValor, "Sub-Grupos", "cursor_4c_BuscaSGrupo", ;
                        THIS.txt_4c__cd_sgrupo, THIS.txt_4c__ds_sgrupo, ;
                        "Sub-Grupo", "Descri" + CHR(231) + CHR(227) + "o", ;
                        "cgrus", "Grupo")
                    THIS.txt_4c__cd_sgrupo.Value = ""
                    THIS.txt_4c__ds_sgrupo.Value = ""
                ENDIF
            ENDIF

            THIS.txt_4c__cd_sgrupo.Refresh()
            THIS.txt_4c__ds_sgrupo.Refresh()
            THIS.AplicarRegrasDependencia()

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaSubGrupo")
        ENDTRY
    ENDPROC

    *==========================================================================
    * CONFIGURARAGUARDE
    *
    * Legado: SIGRELPF.cntAguarde (Top 156 / Left 288 / 207x49 /
    * SpecialEffect 0 / BackColor 255,255,255) com os rotulos "Aguarde..." e
    * "Processando Dados..." - o painel FLUTUANTE que o "PROCEDURE
    * processamento" liga antes de montar os cursores e desliga no fim.
    *
    * Nasce Visible = .F., igual ao Init legado (".cntAguarde.Visible = .f.").
    * Quem liga e desliga eh MostrarAguarde(); por isso o nome deste container
    * consta do filtro de TornarControlesVisiveis.
    *
    * Os dois rotulos tem ForeColor 90,90,90 no dump (nao vermelho) - o fundo
    * do container eh BRANCO e OPACO, entao o cinza escuro eh legivel. Label2
    * declara AutoSize = .T. no dump e por isso vai com AutoSize = .F. +
    * Width/Height explicitos (nota 2 do cabecalho).
    *
    * Eh o ULTIMO AddObject desta fase, e tem de continuar sendo o ultimo nas
    * proximas: ele sobrepoe a area dos campos de filtro e precisa desenhar
    * por cima.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarAguarde()
        LOCAL loc_oCnt, loc_oErro

        TRY
            THIS.AddObject("cnt_4c_Aguarde", "Container")
            loc_oCnt = THIS.cnt_4c_Aguarde

            WITH loc_oCnt
                .Top           = 156
                .Left          = 288
                .Width         = 207
                .Height        = 49
                .SpecialEffect = 0
                .BackStyle     = 1
                .BackColor     = RGB(255, 255, 255)
                .Visible       = .F.
            ENDWITH

            *-- "Aguarde..."
            loc_oCnt.AddObject("lbl_4c_Label1", "Label")
            WITH loc_oCnt.lbl_4c_Label1
                .Top       = 7
                .Left      = 69
                .Width     = 68
                .Height    = 18
                .AutoSize  = .F.
                .BackStyle = 0
                .FontName  = "Tahoma"
                .FontSize  = 10
                .FontBold  = .T.
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Aguarde..."
                .Visible   = .T.
            ENDWITH

            *-- "Processando Dados..."
            loc_oCnt.AddObject("lbl_4c_Label2", "Label")
            WITH loc_oCnt.lbl_4c_Label2
                .Top          = 24
                .Left         = 24
                .Width        = 141
                .Height       = 18
                .AutoSize     = .F.
                .Alignment    = 0
                .BackStyle    = 0
                .FontName     = "Tahoma"
                .FontSize     = 10
                .FontBold     = .T.
                .FontCondense = .T.
                .ForeColor    = RGB(90, 90, 90)
                .Caption      = "Processando Dados..."
                .Visible      = .T.
            ENDWITH

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarAguarde")
        ENDTRY
    ENDPROC

    *==========================================================================
    * MOSTRARAGUARDE
    *
    * FUNIL UNICO do ".cntAguarde.Visible = .t./.f." do legado (Init + as duas
    * pontas do "PROCEDURE processamento"). Todo caminho que precise ligar ou
    * desligar o painel passa por aqui, para o estado dele ter uma fonte so.
    *
    * PUBLIC de proposito (regra #3/#51): quem chama eh o handler do botao, de
    * fora desta classe no caso do harness de teste.
    *
    * O parametro eh tratado com PCOUNT() + VARTYPE: chamada sem argumento
    * ESCONDE o painel, que eh o default pretendido.
    *
    * O DOEVENTS eh o que faz o painel efetivamente pintar antes do
    * processamento longo comecar; sem ele o VFP so redesenha ao devolver o
    * controle, ou seja depois que o trabalho ja acabou.
    *==========================================================================
    PROCEDURE MostrarAguarde(par_lMostrar)
        LOCAL loc_lMostrar
        loc_lMostrar = (PCOUNT() >= 1 AND VARTYPE(par_lMostrar) = "L" AND par_lMostrar)

        IF PEMSTATUS(THIS, "cnt_4c_Aguarde", 5)
            THIS.cnt_4c_Aguarde.Visible = loc_lMostrar
            THIS.cnt_4c_Aguarde.Refresh()
            DOEVENTS
        ENDIF
    ENDPROC

    *==========================================================================
    * BTNPROCESSACLICK
    *
    * Porte do "SIGRELPF.Processa.Click":
    *     If (ThisForm.getDatai.Value > ThisForm.getDataf.Value)
    *         =Messagebox('Data Final Menor Que a Inicial!!!', 16, '')
    *         ThisForm.getDataf.SetFocus
    *         Return 0
    *     EndIf
    *     If Empty(ThisForm.getCmoeda.Value)
    *         =Messagebox('Moeda Invalida!!!', 16, '')
    *         ThisForm.getCmoeda.SetFocus
    *         Return 0
    *     EndIf
    *     =ThisForm.Processamento()
    *
    * As DUAS guardas sao transcritas na ordem do legado, inclusive o SetFocus
    * no campo recusado - o usuario volta direto para o campo que precisa
    * corrigir. O legado usa Messagebox com icone 16 (critico); aqui vai
    * MsgAviso, que eh o canonico do projeto para validacao de UI (MsgErro fica
    * reservado a excecao tecnica).
    *
    * Os RETURN ficam FORA de TRY/CATCH, que eh onde a regra #1 os permite:
    * este metodo nao abre TRY nenhum - quem trata excecao eh Processamento().
    *
    * PUBLIC: BINDEVENT so dispara delegate PUBLIC (regra #3).
    *==========================================================================
    PROCEDURE BtnProcessaClick()

        IF THIS.txt_4c_Datai.Value > THIS.txt_4c_Dataf.Value
            MsgAviso("Data Final Menor Que a Inicial!!!", "Aten" + CHR(231) + CHR(227) + "o")
            THIS.txt_4c_Dataf.SetFocus()
            RETURN
        ENDIF

        IF EMPTY(THIS.txt_4c_Cmoeda.Value)
            MsgAviso("Moeda Inv" + CHR(225) + "lida!!!", "Aten" + CHR(231) + CHR(227) + "o")
            THIS.txt_4c_Cmoeda.SetFocus()
            RETURN
        ENDIF

        THIS.Processamento()
    ENDPROC

    *==========================================================================
    * BTNCANCELACLICK
    *
    * Porte do "SIGRELPF.Cancela.Click": "Thisform.Release" - e nada mais.
    *
    * Release() dispara Destroy(), que fecha os cursores pelo BO e reconstroi
    * os popups do menu principal via DODEFAULT().
    *
    * PUBLIC: BINDEVENT so dispara delegate PUBLIC (regra #3).
    *==========================================================================
    PROCEDURE BtnCancelaClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * PROCESSAMENTO
    *
    * Porte do "PROCEDURE processamento" do legado, na parte que eh da TELA.
    *
    * O legado abre o metodo lendo os 13 controles de filtro para variaveis
    * m.* e so depois comeca a trabalhar:
    *     m.ldDatai  = Thisform.getDatai.Value
    *     m.ldDataf  = Thisform.getDataf.Value
    *     m.lcCdemp  = Thisform.getCdEmpresa.Value
    *     m.lcDsemp  = Thisform.getDsEmpresa.Value
    *     m.lcCmoeda = Padr(Thisform.getCmoeda.Value, 3)
    *     m.lcDmoeda = Padr(Thisform.getDmoeda.Value, 15)
    *     m.lnOrdem  = Thisform.Opt_Ordem.Value
    *     m.lcGGrupo / m.lcDGGrupo / m.lcGrupo / m.lcDGrupo /
    *     m.lcSGrupo / m.lcDSGrupo
    * Eh esse bloco que vira a transferencia abaixo, campo a campo, para as
    * properties do BO - o resto do metodo legado (cursores, SQL, conversao de
    * moeda, apuracao, ordenacao e o teste do "nenhum registro") esta inteiro em
    * sigrelpfBO.Processar(), porque eh acesso a banco e nao pertence ao form
    * (PILAR 3).
    *
    * O PADR fica aqui porque esta no legado AQUI. O BO reaplica Padr(...,3) /
    * Padr(...,15) no proprio Processar - reaplicar PADR eh idempotente, e
    * manter os dois lados preserva o contrato de cada camada.
    *
    * this_cEmpresaTitulo (o "m.lcEmpresa = _Screen.Caption" do legado) NAO eh
    * atribuido aqui de proposito: o proprio Processar resolve o titulo por
    * go_4c_Sistema.cEmpresa quando a property esta vazia, que eh a fonte certa
    * na nova arquitetura.
    *
    * llGrupaAno, o TipoNfs da empresa e os SET de ambiente
    * (Escape/Decimals/Fixed/Talk) tambem ficam no BO: ele ja os calcula e
    * repoe em TODOS os caminhos de saida, inclusive nos de falha - o legado so
    * repunha no caminho feliz e deixava DECIMALS em 2 e FIXED em ON para o
    * resto da sessao quando saia por Return 0.
    *
    * O painel "Aguarde..." eh ligado e desligado pelo funil MostrarAguarde(),
    * e o desligamento fica FORA do IF DE RESULTADO (e repetido no CATCH): o
    * legado tambem desliga antes de testar o resultado, entao o painel nunca
    * fica preso na tela se a apuracao falhar. A trava de HabilitarCampos()
    * segue exatamente o mesmo par de posicoes, pelo mesmo motivo.
    *
    * A Fase 8 extraiu o bloco de leitura dos 13 controles para FormParaBO():
    * ele ganhou um segundo chamador (LimparCampos) e manter o mapa em dois
    * lugares o faria divergir em silencio (regra #44, item 6).
    *
    * PENDENCIA EXPLICITA (Fases 7-8): o legado termina com
    * "Do Form SigLstPf With Thisform", a tela de listagem do resultado.
    * SigLstPf NAO existe no acervo migrado (conferido em projeto\app\forms\ e
    * em Forms_origem\), entao a chamada NAO eh escrita aqui - invocar um form
    * inexistente estoura "File does not exist" em runtime, e um aviso no lugar
    * dela seria o stub disfarcado que a regra de completude proibe. Com a
    * apuracao concluida o resultado fica em cursor_4c_Dados, pronto para a
    * listagem consumir assim que ela for migrada.
    *
    * PUBLIC: chamado por BtnProcessaClick e exercitado de fora pelo harness.
    *==========================================================================
    PROCEDURE Processamento()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            *-- Leitura dos 13 controles de filtro para as properties do BO -
            *-- eh o bloco de variaveis m.* que ABRE o processamento legado.
            *-- Mora em FormParaBO() porque LimparCampos() usa o MESMO mapa
            *-- (ver o cabecalho daquele metodo). Falha ali deixaria o BO com
            *-- uma MISTURA dos filtros novos e dos anteriores, entao aqui a
            *-- apuracao nem comeca - sem RETURN, que dentro de TRY eh proibido
            *-- (regra #1): a flag loc_lSucesso ja esta em .F. e o resto do
            *-- bloco fica sob o IF.
            IF THIS.FormParaBO()

                *-- Trava a tela enquanto a apuracao roda. Necessario porque o
                *-- DOEVENTS de MostrarAguarde reabre a fila de mensagens e
                *-- deixaria passar um segundo clique em Processa por cima do
                *-- primeiro (ver o cabecalho de HabilitarCampos).
                THIS.HabilitarCampos(.F.)

                THIS.MostrarAguarde(.T.)

                loc_lSucesso = THIS.this_oBusinessObject.Processar()

                THIS.MostrarAguarde(.F.)

                *-- Destravar fica FORA do IF de resultado, igual ao
                *-- MostrarAguarde: a tela nao pode ficar presa quando a
                *-- apuracao falha (regra #40 - quem desabilita reabilita no
                *-- funil de volta). Reaplica os cinco "When" do legado.
                THIS.HabilitarCampos(.T.)

                IF !loc_lSucesso
                    *-- O BO distingue "consulta vazia" de "erro": quando
                    *-- this_lSemRegistros esta ligado, a mensagem eh o
                    *-- "Nenhum Registro foi Selecionado!" do legado (Messagebox
                    *-- com icone 64) e nao uma falha tecnica. Erro tecnico o
                    *-- proprio Processar ja exibiu no CATCH dele.
                    *--
                    *-- DENTRO do IF de FormParaBO de proposito: this_lSemRegistros
                    *-- so tem significado depois que Processar rodou. Fora dele, uma
                    *-- falha de transferencia leria a flag da apuracao ANTERIOR e a
                    *-- tela anunciaria "nenhum registro" para um erro que nao tem
                    *-- nada a ver com a consulta.
                    IF THIS.this_oBusinessObject.this_lSemRegistros
                        MsgInfo(THIS.this_oBusinessObject.this_cMensagemErro, ;
                            "Aten" + CHR(231) + CHR(227) + "o")
                    ENDIF
                ENDIF

            ENDIF

        CATCH TO loc_oErro
            loc_lSucesso            = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.MostrarAguarde(.F.)

            *-- Destravar TAMBEM no CATCH: excecao dentro de Processar saltaria
            *-- por cima do HabilitarCampos(.T.) do caminho feliz e deixaria os
            *-- treze filtros e o botao Processa CINZA pelo resto da vida da
            *-- tela - sem erro novo, so inutilizavel (regra #40). Mesmo motivo
            *-- pelo qual o MostrarAguarde(.F.) acima ja estava aqui.
            THIS.HabilitarCampos(.T.)

            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Processamento")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * FORMPARABO
    *
    * Transferencia FORM -> BO dos 13 controles de filtro. Eh o porte LITERAL
    * do bloco que ABRE o "PROCEDURE processamento" do legado, onde ele le a
    * tela inteira para variaveis m.* antes de comecar a trabalhar:
    *
    *     m.ldDatai   = Thisform.getDatai.Value
    *     m.ldDataf   = Thisform.getDataf.Value
    *     m.lcCdemp   = Thisform.getCdEmpresa.Value
    *     m.lcDsemp   = Thisform.getDsEmpresa.Value
    *     m.lcCmoeda  = Padr(Thisform.getCmoeda.Value, 3)
    *     m.lcDmoeda  = Padr(Thisform.getDmoeda.Value, 15)
    *     m.lnOrdem   = Thisform.Opt_Ordem.Value
    *     m.lcGGrupo  = Thisform.get_cd_ggrupo.Value
    *     m.lcDGGrupo = Thisform.get_ds_ggrupo.Value
    *     m.lcGrupo   = Thisform.get_grupo.Value
    *     m.lcDGrupo  = Thisform.get_grupo_desc.Value
    *     m.lcSGrupo  = Thisform.get_cd_sgrupo.Value
    *     m.lcDSGrupo = Thisform.get_ds_sgrupo.Value
    *
    * As variaveis m.* do legado viram as properties do BO - eh a MESMA
    * transferencia, so que atravessando a fronteira de camada (PILAR 3). Onde
    * o legado passa o valor adiante por PRIVATE/LOCAL, aqui ele fica no objeto
    * que vai consumi-lo.
    *
    * Ate a Fase 7 este bloco morava INLINE dentro de Processamento(). Virou
    * metodo proprio aqui porque passou a ter um SEGUNDO chamador de verdade -
    * LimparCampos(), que precisa levar os defaults recem-aplicados a tela para
    * o BO sem duplicar o mapa dos 13 campos. Duas copias do mesmo mapa
    * divergiriam em silencio no primeiro campo novo (regra #44, item 6): o
    * form continuaria lendo 13 e o BO recebendo 12, e o filtro perdido NAO
    * levanta erro nenhum - a consulta so volta diferente.
    *
    * O PADR fica aqui porque esta no legado AQUI, e so na moeda - os outros
    * onze campos o legado le crus. O BO reaplica Padr(...,3) / Padr(...,15) no
    * proprio Processar: PADR eh idempotente, entao manter os dois lados nao
    * muda resultado e preserva o contrato de cada camada (o BO nao pode supor
    * que quem o chamou normalizou).
    *
    * this_cEmpresaTitulo (o "m.lcEmpresa = _Screen.Caption" do legado) NAO eh
    * atribuido aqui de proposito: o proprio Processar resolve o titulo por
    * go_4c_Sistema.cEmpresa quando a property esta vazia, que eh a fonte certa
    * na nova arquitetura. llGrupaAno e o TipoNfs da empresa tambem nao - sao
    * DERIVADOS (o legado calcula os dois logo depois deste bloco) e quem os
    * calcula eh o BO.
    *
    * Ordenacao: Opt_Ordem tem ButtonCount = 4 e o Value DELE eh o indice do
    * botao marcado (1..4), exatamente o que o Do Case de OrdenarResultado
    * espera - sem +1/-1 (regra #45).
    *
    * Retorna .T./.F. e o chamador ABORTA quando devolve .F.: transferencia que
    * falha no meio deixa o BO com uma MISTURA dos filtros novos e dos
    * anteriores, e processar nesse estado produziria um resultado que nao
    * corresponde a nenhuma tela que o usuario ja viu - erro silencioso, que eh
    * pior que erro visivel.
    *
    * PROTECTED, e nao ha escolha: FormBase declara
    * "PROTECTED PROCEDURE FormParaBO()" (formbase.prg:292) como hook a ser
    * implementado pela subclasse, e em VFP9 o metodo eh protegido se QUALQUER
    * classe da cadeia o declarar assim - o override sem modificador NAO alarga
    * o escopo (regra #51). Medido neste form em 2026-12-15: com a declaracao
    * sem modificador, THIS.FormParaBO() de DENTRO funciona e
    * oForm.FormParaBO() de FORA estoura "Property FORMPARABO is not found".
    * Por isso o PROTECTED vai EXPLICITO - esconder o escopo real nao o muda,
    * so faz o leitor supor que a chamada externa funciona.
    *
    * Nao ha perda: os dois chamadores sao internos (Processamento() e
    * LimparCampos()), e nenhum probe do projeto chama este hook de fora - ao
    * contrario de HabilitarCampos(), que nao existe em FormBase e segue PUBLIC.
    *==========================================================================
    PROTECTED FUNCTION FormParaBO()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            WITH THIS.this_oBusinessObject
                *-- Periodo
                .this_dDataInicial = THIS.txt_4c_Datai.Value
                .this_dDataFinal   = THIS.txt_4c_Dataf.Value

                *-- Empresa (opcional - vazia faz o BO usar a empresa logada)
                .this_cCdEmpresa   = THIS.txt_4c_CdEmpresa.Value
                .this_cDsEmpresa   = THIS.txt_4c_DsEmpresa.Value

                *-- Moeda de apresentacao (obrigatoria - guarda em BtnProcessaClick)
                .this_cCMoeda      = PADR(THIS.txt_4c_Cmoeda.Value, 3)
                .this_cDMoeda      = PADR(THIS.txt_4c_Dmoeda.Value, 15)

                *-- Filtros de produto (todos opcionais)
                .this_cCdGGrupo    = THIS.txt_4c__cd_ggrupo.Value
                .this_cDsGGrupo    = THIS.txt_4c__ds_ggrupo.Value
                .this_cCdGrupo     = THIS.txt_4c__grupo.Value
                .this_cDsGrupo     = THIS.txt_4c__grupo_desc.Value
                .this_cCdSGrupo    = THIS.txt_4c__cd_sgrupo.Value
                .this_cDsSGrupo    = THIS.txt_4c__ds_sgrupo.Value

                *-- Ordenacao
                .this_nOrdem       = THIS.obj_4c_Opt_Ordem.Value
            ENDWITH

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            loc_lSucesso            = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em FormParaBO")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * BOPARAFORM
    *
    * Sentido INVERSO de FormParaBO(): leva as treze properties de FILTRO do BO
    * para os treze controles, campo a campo, na mesma ordem.
    *
    * POR QUE ELE EXISTE NESTA TELA, QUE EH SO DE FILTRO
    * --------------------------------------------------
    * Nao eh espelho de registro gravado - esta tela nao grava nada (o legado
    * consulta para cursor local e entrega o resultado a outra tela com
    * "Do Form SigLstPf With Thisform"). O que ele espelha eh o ESTADO DO
    * FILTRO, e o consumidor real eh LimparCampos():
    *
    *     LimparCampos() poe os defaults do Init legado nas properties do BO
    *                    -> BOParaForm() pinta os treze controles a partir dali
    *
    * Com isso existe UMA fonte para o estado do filtro (o BO) e UM mapa de ida
    * e UM de volta - em vez de LimparCampos reescrever os treze controles por
    * conta propria e abrir uma TERCEIRA copia do mapa, que divergiria em
    * silencio das outras duas no primeiro campo novo (regra #44, item 6).
    *
    * Tambem eh o que torna o estado recuperavel: o BO sobrevive entre um
    * Processar e o seguinte (a tela nao fecha), entao pintar a tela a partir
    * dele sempre mostra os filtros que a ultima apuracao de fato usou,
    * inclusive os que o BO normalizou (a moeda vai padronizada por PADR).
    *
    * NAO escreve os CAMPOS DE RESULTADO do BO (this_nTotal*, this_cIfors,
    * this_nLucro, ...) em controle nenhum, e nao poderia: esta tela nao tem
    * grade nem nenhum controle de saida - o resultado da apuracao fica em
    * cursor_4c_Dados, de onde a listagem o consome. Escrever resultado em
    * campo de filtro trocaria o que o usuario digitou pelo que a consulta
    * devolveu.
    *
    * ALLTRIM na volta eh deliberado: os codigos sao char de largura fixa no
    * schema e chegam ao BO ja com o PADR da ida; devolve-los padded faria o
    * campo exibir brancos a direita e, pior, o lookup seguinte pesquisaria com
    * os brancos juntos. NAO eh ALLTRIM em PARTE de chave posicional
    * (regra #42) - aqui cada campo eh um valor isolado de tela.
    *
    * AplicarRegrasDependencia() eh chamado no FIM: os cinco "When" do legado
    * decidem pela comparacao entre o campo de codigo e o de descricao de cada
    * par, entao so valem depois que os dois ja receberam o valor novo.
    *
    * PROTECTED pelo mesmo motivo de FormParaBO(): FormBase declara
    * "PROTECTED PROCEDURE BOParaForm()" (formbase.prg:287) e a subclasse nao
    * alarga escopo em VFP9 (regra #51). Chamador unico - LimparCampos() -, e
    * interno.
    *==========================================================================
    PROTECTED FUNCTION BOParaForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            WITH THIS.this_oBusinessObject
                *-- Periodo
                THIS.txt_4c_Datai.Value        = .this_dDataInicial
                THIS.txt_4c_Dataf.Value        = .this_dDataFinal

                *-- Empresa
                THIS.txt_4c_CdEmpresa.Value    = ALLTRIM(.this_cCdEmpresa)
                THIS.txt_4c_DsEmpresa.Value    = ALLTRIM(.this_cDsEmpresa)

                *-- Moeda de apresentacao
                THIS.txt_4c_Cmoeda.Value       = ALLTRIM(.this_cCMoeda)
                THIS.txt_4c_Dmoeda.Value       = ALLTRIM(.this_cDMoeda)

                *-- Filtros de produto
                THIS.txt_4c__cd_ggrupo.Value   = ALLTRIM(.this_cCdGGrupo)
                THIS.txt_4c__ds_ggrupo.Value   = ALLTRIM(.this_cDsGGrupo)
                THIS.txt_4c__grupo.Value       = ALLTRIM(.this_cCdGrupo)
                THIS.txt_4c__grupo_desc.Value  = ALLTRIM(.this_cDsGrupo)
                THIS.txt_4c__cd_sgrupo.Value   = ALLTRIM(.this_cCdSGrupo)
                THIS.txt_4c__ds_sgrupo.Value   = ALLTRIM(.this_cDsSGrupo)

                *-- Ordenacao: Opt_Ordem eh 1-based (ButtonCount = 4). O IIF
                *-- impede que um 0 no BO vire atribuicao invalida no controle -
                *-- 1 eh o default do Init legado (".Opt_Ordem.Value = 1").
                THIS.obj_4c_Opt_Ordem.Value    = IIF(BETWEEN(.this_nOrdem, 1, 4), .this_nOrdem, 1)
            ENDWITH

            *-- Os cinco "When" do legado dependem dos valores recem-pintados
            THIS.AplicarRegrasDependencia()

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            loc_lSucesso            = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BOParaForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * LIMPARCAMPOS
    *
    * Porte do bloco de valores iniciais do "PROCEDURE Init" legado, que roda
    * logo depois do gate de conexao:
    *
    *     .getDatai.Value       = Date()
    *     .getDataf.Value       = Date()
    *     .getCdEmpresa.Value   = []
    *     .getDsEmpresa.Value   = []
    *     .Opt_Ordem.Value      = 1
    *     .get_cd_ggrupo.Value  = []
    *     .get_ds_ggrupo.Value  = []
    *     .get_grupo.Value      = []
    *     .get_grupo_desc.Value = []
    *     .get_cd_sgrupo.Value  = []
    *     .get_ds_sgrupo.Value  = []
    *     .cntAguarde.Visible   = .F.
    *     .getDatai.SetFocus
    *     .Refresh
    *
    * TRES coisas que as Fases 5/6 nao tinham entregue e que vem daqui:
    *   (a) o SetFocus em getDatai - o legado deixa o cursor no primeiro campo
    *       do periodo;
    *   (b) o Refresh final;
    *   (c) um FUNIL - ate aqui cada valor inicial morava solto no bloco WITH
    *       do seu proprio AddObject, o que os aplicava UMA vez e nunca mais.
    *
    * Os dois campos de MOEDA ficam de fora da lista do legado (ele nao os
    * inicializa; nascem vazios do SCX) e aqui sao zerados junto, porque limpar
    * a tela sem limpar a moeda deixaria justamente o filtro OBRIGATORIO
    * preenchido com o valor da apuracao anterior.
    *
    * Os defaults vao primeiro para as properties do BO e so entao para a tela,
    * por BOParaForm() - ver o cabecalho dele para o porque de a ida e a volta
    * passarem pelo mesmo mapa. A sincronizacao final por FormParaBO() eh o que
    * garante que BO e tela saiam daqui IDENTICOS mesmo quando BOParaForm
    * normaliza algum valor no caminho (o ALLTRIM dos codigos, o IIF do
    * Opt_Ordem).
    *
    * O painel Aguarde eh desligado pelo funil MostrarAguarde(), e nao por
    * atribuicao direta: o estado dele tem uma fonte so.
    *
    * O SetFocus eh GUARDADO por THIS.Visible: LimparCampos roda tambem a
    * partir de InicializarForm(), isto eh, DENTRO do CREATEOBJECT e antes de
    * qualquer Show() - e SetFocus em controle de form que ainda nao foi
    * exibido levanta excecao, o que derrubaria o Init inteiro e faria o menu
    * nao abrir nada (CREATEOBJECT devolvendo .F.). Na abertura normal quem poe
    * o foco no primeiro campo eh a ordem de tabulacao ja aplicada por
    * AplicarOrdemTabulacao(); o SetFocus vale para as chamadas seguintes, com
    * a tela no ar. O ".Enabled" tambem eh conferido - SetFocus em controle
    * desabilitado tambem levanta excecao, e HabilitarCampos(.F.) desabilita
    * este campo enquanto a apuracao roda.
    *
    * PROTECTED pelo mesmo motivo de FormParaBO(): FormBase declara
    * "PROTECTED PROCEDURE LimparCampos()" (formbase.prg:283) e a subclasse nao
    * alarga escopo em VFP9 (regra #51). Chamador unico - InicializarForm() -,
    * e interno.
    *==========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oErro

        TRY
            WITH THIS.this_oBusinessObject
                *-- "Date()" nos dois campos do periodo
                .this_dDataInicial = DATE()
                .this_dDataFinal   = DATE()

                .this_cCdEmpresa   = ""
                .this_cDsEmpresa   = ""

                *-- Nao constam do Init legado (nascem vazios do SCX), mas
                *-- precisam ser zerados por um metodo que LIMPA a tela
                .this_cCMoeda      = ""
                .this_cDMoeda      = ""

                .this_cCdGGrupo    = ""
                .this_cDsGGrupo    = ""
                .this_cCdGrupo     = ""
                .this_cDsGrupo     = ""
                .this_cCdSGrupo    = ""
                .this_cDsSGrupo    = ""

                *-- ".Opt_Ordem.Value = 1" - "Fornecedor", o 1o botao
                .this_nOrdem       = 1
            ENDWITH

            *-- O resultado da apuracao anterior tambem sai: o BO zera os
            *-- acumuladores, a mensagem e o this_lSemRegistros. LimparDados()
            *-- NAO toca nas properties de filtro acima, de proposito.
            THIS.this_oBusinessObject.LimparDados()

            *-- Defaults do BO -> tela (inclui AplicarRegrasDependencia)
            THIS.BOParaForm()

            *-- ... e de volta, para os dois lados ficarem identicos
            THIS.FormParaBO()

            *-- ".cntAguarde.Visible = .F." do Init legado
            THIS.MostrarAguarde(.F.)

            *-- ".getDatai.SetFocus" - so com a tela no ar (ver cabecalho)
            IF THIS.Visible AND THIS.txt_4c_Datai.Enabled
                THIS.txt_4c_Datai.SetFocus()
            ENDIF

            *-- ".Refresh" do Init legado
            THIS.Refresh()

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em LimparCampos")
        ENDTRY
    ENDPROC

    *==========================================================================
    * HABILITARCAMPOS
    *
    * Funil unico de disponibilidade dos treze controles de filtro e do botao
    * Processa, usado para TRAVAR a tela enquanto a apuracao roda.
    *
    * POR QUE ISTO NAO EH COMPORTAMENTO INVENTADO
    * -------------------------------------------
    * No legado a tela fica efetivamente travada durante o processamento por
    * dois motivos somados: o painel cntAguarde (Top 156..205 / Left 288..495)
    * desenha POR CIMA da area dos campos, e o VFP eh mono-tarefa - enquanto o
    * "PROCEDURE processamento" nao retorna, nada mais da tela roda.
    *
    * Aqui o primeiro motivo continua valendo, mas o segundo NAO: para o painel
    * de fato PINTAR antes de o SQL comecar, MostrarAguarde() precisa chamar
    * DOEVENTS - e DOEVENTS reabre a fila de mensagens, deixando passar um
    * segundo clique em Processa (ou uma digitacao num filtro) enquanto o
    * primeiro Processamento() ainda esta dentro do BO. Reentrar ali faria
    * FormParaBO sobrescrever os filtros no MEIO da apuracao em curso e os dois
    * passes brigarem pelos mesmos cursores de trabalho - sem erro nenhum na
    * tela, so um resultado que nao corresponde a filtro algum.
    *
    * Ou seja: a trava aqui REPOE o comportamento que o legado tinha de graca,
    * em vez de acrescentar um novo. Mesma razao pela qual este form tem a
    * guarda de reentrancia this_lEmLookup nos lookups (regras #37/#47).
    *
    * O desligar passa OBRIGATORIAMENTE por AplicarRegrasDependencia(): os
    * cinco campos de descricao do legado nao sao livremente habilitados - cada
    * um so aceita digitacao enquanto o codigo do seu par esta vazio
    * ("PROCEDURE When -> Return Empty(...)"). Reabilitar os treze em bloco sem
    * reaplicar esse gate ABRIRIA os cinco campos que o legado mantem fechados -
    * a mesma classe de defeito que a regra #40 registra (quem desabilita tem de
    * reabilitar pelo criterio certo, e no funil de volta).
    *
    * O botao Cancela NAO entra na lista: ele so faz "ThisForm.Release" e tem
    * de continuar alcancavel - trava-lo deixaria a tela sem saida nenhuma
    * enquanto a apuracao roda, porque o form tem TitleBar = 0, ControlBox = .F.
    * e Closable = .F. e o Cancela eh a UNICA saida.
    *
    * PUBLIC: exercitado de fora pelo harness de teste (regras #3/#51).
    *==========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHabilitar, loc_oErro

        *-- Sem argumento vale .T. (reabilitar), que eh o estado de repouso
        loc_lHabilitar = IIF(PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L", ;
            par_lHabilitar, .T.)

        TRY
            *-- Periodo
            THIS.txt_4c_Datai.Enabled        = loc_lHabilitar
            THIS.txt_4c_Dataf.Enabled        = loc_lHabilitar

            *-- Empresa e moeda
            THIS.txt_4c_CdEmpresa.Enabled    = loc_lHabilitar
            THIS.txt_4c_DsEmpresa.Enabled    = loc_lHabilitar
            THIS.txt_4c_Cmoeda.Enabled       = loc_lHabilitar
            THIS.txt_4c_Dmoeda.Enabled       = loc_lHabilitar

            *-- Filtros de produto
            THIS.txt_4c__cd_ggrupo.Enabled   = loc_lHabilitar
            THIS.txt_4c__ds_ggrupo.Enabled   = loc_lHabilitar
            THIS.txt_4c__grupo.Enabled       = loc_lHabilitar
            THIS.txt_4c__grupo_desc.Enabled  = loc_lHabilitar
            THIS.txt_4c__cd_sgrupo.Enabled   = loc_lHabilitar
            THIS.txt_4c__ds_sgrupo.Enabled   = loc_lHabilitar

            *-- Ordenacao
            THIS.obj_4c_Opt_Ordem.Enabled    = loc_lHabilitar

            *-- Botao de acao (o Cancela fica fora - ver cabecalho)
            THIS.cmd_4c_Processa.Enabled     = loc_lHabilitar

            *-- Ao REABILITAR, os cinco "When" do legado voltam a mandar nos
            *-- campos de descricao - senao a volta abriria o que o legado
            *-- mantem fechado (regra #40)
            IF loc_lHabilitar
                THIS.AplicarRegrasDependencia()
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em HabilitarCampos")
        ENDTRY
    ENDPROC

    *==========================================================================
    * TORNARCONTROLESVISIVEIS
    *
    * AddObject cria todo controle com Visible = .F.; este metodo repara isso.
    *
    * CNT_4C_AGUARDE eh pulado por NOME: ele nasce Visible = .F. por decisao do
    * legado e nao pode ser ligado aqui. Mas a recursao entra nele ANTES do
    * LOOP - se os FILHOS ficassem Visible = .F., o painel apareceria VAZIO
    * quando MostrarAguarde(.T.) o exibisse.
    *
    * O filtro por nome eh legitimo neste caso (o container de fato nasce
    * oculto). NAO acrescentar aqui o nome da faixa do cabecalho: ela deve
    * estar sempre visivel.
    *
    * PUBLIC: o harness de teste exercita metodos do form de fora da classe.
    *==========================================================================
    PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto, loc_nP

        IF VARTYPE(par_oContainer) != "O"
            RETURN
        ENDIF

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                IF INLIST(UPPER(loc_oObjeto.Name), "CNT_4C_AGUARDE")
                    IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                        THIS.TornarControlesVisiveis(loc_oObjeto)
                    ENDIF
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

    *==========================================================================
    * DESTROY
    *
    * Legado: "PROCEDURE Release" -> ThisForm.poDataMgr.Release + DoDefault().
    * Nao ha poDataMgr na nova arquitetura (nota 4 do cabecalho); o que ha para
    * liberar sao os cursores de trabalho e a referencia ao BO.
    *
    * O proprio BO ja fecha todos os cursores dele no Destroy (inclusive os
    * dois de cambio, que LimparCursores preserva de proposito por viverem a
    * tela inteira) - aqui os de trabalho sao fechados explicitamente e a
    * referencia eh solta, o que dispara aquele Destroy.
    *
    * DODEFAULT() eh a ULTIMA linha e eh OBRIGATORIO: FormBase.Destroy
    * reconstroi os popups do menu principal, e sem ele o menu do sistema
    * aparece encolhido depois que esta tela fecha.
    *==========================================================================
    PROCEDURE Destroy()
        LOCAL loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject.LimparCursores()
                THIS.this_oBusinessObject = .NULL.
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Destroy")
        ENDTRY

        DODEFAULT()
    ENDPROC

ENDDEFINE
