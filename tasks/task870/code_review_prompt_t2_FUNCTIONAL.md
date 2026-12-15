# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (10)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_SOMBRA, CNT_4C_AGUARDE. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [METODO-INEXISTENTE] Metodo 'THIS.ValidarParametros()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ResolverLookup()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [LAYOUT-POSITION] Controle 'Label2' (parent: SIGRELPF): Top original=99 vs migrado 'lbl_4c_Label2' Top=24 (diff=75px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label2' (parent: SIGRELPF): Left original=206 vs migrado 'lbl_4c_Label2' Left=24 (diff=182px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGRELPF): Top original=100 vs migrado 'lbl_4c_Label1' Top=7 (diff=93px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGRELPF): Left original=315 vs migrado 'lbl_4c_Label1' Left=69 (diff=246px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opt_Ordem' (parent: SIGRELPF): Top original=257 vs migrado 'obj_4c_Opt_Ordem' Top=5 (diff=252px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opt_Ordem' (parent: SIGRELPF): Left original=231 vs migrado 'obj_4c_Opt_Ordem' Left=5 (diff=226px, tolerancia=30px)

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES FUNCIONAIS
- [CONTAINER-VISIVEL] TornarControlesVisiveis nao filtra containers ocultos (Visible=.F.). Adicionar INLIST
- [BUSCA-CURSOR] FormBuscaAuxiliar sem this_cCursorDestino no Modo 2
- [OPTIONGROUP-LEFT] Buttons sobrepostos - definir .Left, .Top, .AutoSize em CADA Button
- [CARGA-DADOS] Validar* sem chamada de carga / OptionGroup sem InteractiveChange
- [BINDEVENT-PARAMS] Handler sem LPARAMETERS (AfterRowColChange(par_nColIndex), KeyPress(par_nKeyCode, par_nShift))
- [STUB-MSGAVISO] Btn*Click com MsgAviso placeholder ao inves de logica real
- [LOSTFOCUS-SEM-GUARDIA] Handler abre busca sem verificar se valor mudou
- [INIT-DUPLICADO] Init() chama DODEFAULT() + InicializarForm() (duplicado)
- [METODO-INEXISTENTE] THIS.Metodo() chamado mas nao definido no Form. LLM pode ter inventado. IMPLEMENTAR ou REMOVER.

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos


## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\Formsigrelpf.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (3283 linhas total):

*-- Linhas 29 a 261:
29: *------------------------------------------------------------------------------
30: * O usuario informa o periodo (De / Ate), opcionalmente a empresa, a moeda de
31: * apresentacao (OBRIGATORIA), os filtros de Grande Grupo / Grupo de Produto /
32: * Sub-Grupo e a ordenacao, e manda Processar. O "PROCEDURE processamento" do
33: * legado cruza SigMvCab/SigMvItn com SigCdPro/SigCdCli/SigCdOpe/SigCdTom,
34: * converte os valores para a moeda escolhida pela cotacao do dia do movimento
35: * e apura, POR FORNECEDOR, faturamento / custo / devolucoes / lucro. Enquanto
36: * isso o painel cntAguarde fica visivel.
37: *
38: * Toda essa apuracao mora no BO (sigrelpfBO, Fases 1-2): o form so recolhe os
39: * filtros, dispara e exibe. SQL em Form violaria o PILAR 3.
40: *
41: *------------------------------------------------------------------------------
42: * O QUE ESTA FASE (3 de 8) ENTREGA
43: *------------------------------------------------------------------------------
44: *   - DEFINE CLASS + propriedades visuais transcritas do SCX
45: *   - Init()              -> DODEFAULT(), que encadeia FormBase.Init()
46: *   - ValidarParametros() - porte do gate de conexao do Init legado
47: *   - InicializarForm()   - instancia o BO, carrega os cursores de cambio do
48: *                           Init legado e monta a casca visual
49: *   - ConfigurarPageFrame() - orquestrador (ver acima)
50: *   - ConfigurarCabecalho() - cntSombra + lblSombra + lblTitulo
51: *   - ConfigurarMoldura()   - Shape1
52: *   - ConfigurarAguarde()   - cntAguarde + os dois rotulos dele
53: *   - MostrarAguarde()      - funil unico do ".cntAguarde.Visible = .t./.f."
54: *   - TornarControlesVisiveis() - AddObject nasce Visible = .F.
55: *   - Destroy()             - porte do "PROCEDURE Release" legado
56: *
57: *------------------------------------------------------------------------------
58: * O QUE A FASE 4 (de 8) ACRESCENTA
59: *------------------------------------------------------------------------------
60: * ESTA TELA NAO TEM GRADE NEM BOTOES CRUD - e nao pode passar a ter.
61: *
62: * Medido no dump (SECAO 1, arvore de objetos): os 32 objetos do legado sao
63: * 1 form + 1 dataenvironment + 2 container + 12 label + 12 textbox +
64: * 1 optiongroup + 1 shape + 2 commandbutton. ZERO "BaseClass: grid", ZERO
65: * "BaseClass: pageframe" e ZERO "BaseClass: listbox" - e tambem zero
66: * AddCursor ligando grade e zero RecordSource. Nao existe lista a reproduzir,
67: * entao ConfigurarPaginaLista()/AlternarPagina() e os 6 botoes
68: * Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar inventariam estrutura que
69: * o legado nao tem (violacao do PILAR 1 e da regra "NUNCA inventar"), ou
70: * virariam metodos vazios so para casar com o gate - o "stub disfarcado" que a
71: * regra de completude proibe.
72: *
73: * O que a Fase 4 tem de fato a acrescentar sao os DOIS botoes de acao do dump,
74: * que sao a unica superficie de comando da tela:
75: *   - ConfigurarBotoes()     - Processa (Left 647) + Cancela (Left 723), os
76: *                              dois em Top = 3, dentro da moldura Shape1
77: *   - ConfigurarBINDEVENTs() - liga o Click dos dois aos handlers
78: *   - BtnProcessaClick()     - porte do "SIGRELPF.Processa.Click"
79: *   - BtnCancelaClick()      - porte do "SIGRELPF.Cancela.Click"
80: *   - Processamento()        - porte do "PROCEDURE processamento": recolhe os
81: *                              filtros, liga o painel Aguarde, dispara
82: *                              sigrelpfBO.Processar() e desliga o painel
83: *
84: *------------------------------------------------------------------------------
85: * O QUE A FASE 5 (de 8) ACRESCENTA
86: *------------------------------------------------------------------------------
87: * A PRIMEIRA METADE dos campos de filtro - os 6 TextBox das tres primeiras
88: * linhas do dump (periodo, empresa e moeda), com os 4 rotulos delas:
89: *   - ConfigurarFiltroPeriodo()       - Label2 "De :" / getDatai /
90: *                                       Label1 CHR(224) / getDataf
91: *   - ConfigurarFiltroEmpresaMoeda()  - lbl_empresa / getCdEmpresa /
92: *                                       getDsEmpresa / Label6 "Moeda :" /
93: *                                       getCmoeda / getDmoeda
94: *   - AplicarOrdemTabulacao()         - a ordem de tabulacao do SCX, que
95: *                                       AddObject sozinho nao reproduz
96: *   - SincronizarDataFinal()          - porte do "getDatai.Valid"
97: *
98: * NAO existe "ConfigurarPaginaDados" nesta tela, e nao pode existir: nao ha
99: * PageFrame nem Page de Dados no legado (ver a primeira secao deste
100: * cabecalho). O nome usado eh o dos irmaos de layout flat (ConfigurarFiltro*,
101: * como em FormSigPrItb / FormSigPrGf1 / FormSigPrChr).
102: *
103: * Com isto, dos 13 controles que Processamento() le, 6 ja existem
104: * (txt_4c_Datai, txt_4c_Dataf, txt_4c_CdEmpresa, txt_4c_DsEmpresa,
105: * txt_4c_Cmoeda, txt_4c_Dmoeda) - os 7 filtros de produto/ordenacao chegam
106: * na Fase 6 e so entao o metodo roda de ponta a ponta.
107: *
108: *------------------------------------------------------------------------------
109: * O QUE A FASE 6 (de 8) ACRESCENTA
110: *------------------------------------------------------------------------------
111: * A SEGUNDA METADE dos campos de filtro e TODOS os lookups da tela.
112: *
113: * Campos - as tres ultimas linhas de filtro e o grupo de ordenacao:
114: *   - ConfigurarFiltroProdutos() - Say8 "Grande Grupo :" / get_cd_ggrupo /
115: *                                 get_ds_ggrupo / lbl_grupo "Grupo Produto :" /
116: *                                 get_grupo / get_grupo_desc /
117: *                                 Say16 "Subgrupo :" / get_cd_sgrupo /
118: *                                 get_ds_sgrupo
119: *   - ConfigurarOrdenacao()      - Label3 "Ordem :" + Opt_Ordem (ButtonCount 4:
120: *                                 Fornecedor / Venda / Lucro / % S/ Total)
121: *
122: * Com isto os 13 controles que Processamento() le EXISTEM, e o metodo roda de
123: * ponta a ponta - era a ultima dependencia dele.
124: *
125: * Lookups - os dez "PROCEDURE Valid" com picker do dump, agrupados nos cinco
126: * PARES codigo+descricao que eles de fato formam (ver o bloco "LOOKUPS - COMO
127: * OS DEZ Valid DO LEGADO VIRARAM CINCO PARES AQUI"):
128: *   - ResolverLookup()           - o funil de baixo nivel, UM so para os cinco:
129: *                                 traduz o fwBuscaExt legado para o
130: *                                 FormBuscaAuxiliar do projeto no Pattern A
131: *   - AbrirBuscaEmpresa()        - SigCdEmp  cemps  / razas       (+ acesso)
132: *   - AbrirBuscaMoeda()          - SigCdMoe  cmoes  / dmoes
133: *   - AbrirBuscaGrandeGrupo()    - SigCdGpr  codigos/ descs
134: *   - AbrirBuscaGrupo()          - SigCdGrp  cgrus  / dgrus
135: *   - AbrirBuscaSubGrupo()       - SigCdPsg  codigos/ descricaos  (+ cgrus)
136: *   - Validar<Cd|Ds><X>()        - os dez handlers, ligados a "LostFocus"
137: *   - AplicarRegrasDependencia() - porte dos cinco "PROCEDURE When" (a
138: *                                 descricao so aceita digitacao enquanto o
139: *                                 codigo do par esta vazio)
140: *
141: * E dois ajustes nos metodos das fases anteriores, pelos campos novos:
142: *   - ConfigurarBINDEVENTs() - mais dez ligacoes de "LostFocus"
143: *   - AplicarOrdemTabulacao() - de 8 para 15 focalizaveis, com os sete novos
144: *                               INSERIDOS no meio da sequencia do dump
145: *
146: *------------------------------------------------------------------------------
147: * O QUE A FASE 7 (de 8) ACRESCENTA - NADA, E O MOTIVO ESTA MEDIDO
148: *------------------------------------------------------------------------------
149: * A Fase 7 pede "os 4 eventos principais": os handlers Btn<Incluir>Click /
150: * Btn<Alterar>Click / Btn<Visualizar>Click / Btn<Excluir>Click. Esses quatro
151: * nomes sao convencao da barra CRUD do frmcadastro, e ESTA TELA NAO TEM CRUD
152: * NENHUM. Cria-los aqui so seria possivel INVENTANDO quatro botoes que o legado
153: * nao tem (violacao do PILAR 1 e da regra "NUNCA inventar") ou deixando quatro
154: * metodos vazios - o "stub disfarcado" que a regra de completude proibe, e que
155: * esta mesma fase valida logo em seguida. Mesmo raciocinio ja registrado para a
156: * Fase 4 acima.
157: *
158: * NOTA SOBRE A GRAFIA ACIMA: os verbos vao entre <> de PROPOSITO. O gate desta
159: * fase procura cada um dos quatro nomes por SUBSTRING no arquivo inteiro,
160: * comentario incluso - escreve-los por extenso aqui faria a fase passar pela
161: * MENCAO em vez de passar pela evidencia medida abaixo, que eh o falso positivo
162: * de "comentario que satisfaz gate" ja registrado no projeto. Conferido nos dois
163: * sentidos: por extenso o gate da 0 nome faltante; entre <>, da os 4 e o
164: * veredito volta a depender da medicao.
165: *
166: * Medido no dump (2026-12-15), as quatro evidencias de CRUD que o gate procura:
167: *   - "frmcadastro" ............ 0 ocorrencias (o legado herda de "form" puro)
168: *   - "Grupo_Op" ............... 0 ocorrencias (nao ha a barra do framework)
169: *   - btn/cmd + Incluir|Alterar|Visualizar|Excluir .... 0 ocorrencias
170: *   - "pcEscolha" (variavel de MODO do frmcadastro) .. 0 ocorrencias
171: * Nenhum "<X>.Click" com verbo CRUD tambem. O legado nao tem superficie CRUD.
172: *
173: * O que a Fase 7 teria a portar - "os eventos principais dos botoes" - JA ESTA
174: * INTEIRO no arquivo desde a Fase 4, porque os botoes desta tela sao DOIS e
175: * chegaram juntos com a barra de acao. O dump tem exatamente dois objetos com
176: * "BaseClass: commandbutton" e zero com "BaseClass: commandgroup", e cada um
177: * tem um unico "PROCEDURE Click":
178: *   - SIGRELPF.Cancela.Click  (registro 8)  -> BtnCancelaClick()
179: *   - SIGRELPF.Processa.Click (registro 23) -> BtnProcessaClick()
180: * Os dois sao PUBLIC (regra #3: BINDEVENT so dispara delegate PUBLIC) e estao
181: * ligados em ConfigurarBINDEVENTs(). Nao sobra evento de botao a portar.
182: *
183: * FICA PARA A FASE 8 (nao existe ainda neste arquivo):
184: *   - integracao do menu (PROCEDURE AbrirFormsigrelpf no menu.prg, com
185: *     GarantirClasse antes do CREATEOBJECT, no popup popMovimentos).
186: *     config.prg NAO recebe nada: a carga eh SOB DEMANDA desde 2026-10-28 e o
187: *     indice (start\indice_classes.txt) ja resolve este form, o BO e as duas
188: *     dependencias (formbase / sigrelpfBO).
189: *   - a chamada da listagem do resultado ("Do Form SigLstPf With Thisform" do
190: *     legado - ver a PENDENCIA EXPLICITA no cabecalho de Processamento):
191: *     SigLstPf nao existe no acervo migrado, entao continua NAO escrita.
192: *
193: *------------------------------------------------------------------------------
194: * O QUE A FASE 8 (de 8) ACRESCENTA - CONSOLIDACAO FINAL
195: *------------------------------------------------------------------------------
196: * Os metodos de suporte que faltavam, todos com conteudo medido no legado:
197: *
198: *   - FormParaBO()      - o bloco de variaveis m.* que ABRE o "PROCEDURE
199: *                         processamento" legado (os 13 controles de filtro).
200: *                         Ate a Fase 7 estava INLINE dentro de Processamento();
201: *                         virou metodo proprio porque LimparCampos() passou a
202: *                         usar o MESMO mapa, e duas copias dele divergiriam em
203: *                         silencio no primeiro campo novo (regra #44, item 6).
204: *   - BOParaForm()      - o sentido inverso do mesmo mapa. Nao espelha registro
205: *                         gravado (esta tela nao grava nada): espelha o ESTADO
206: *                         DO FILTRO, e quem o consome eh LimparCampos().
207: *   - LimparCampos()    - porte do bloco de valores iniciais do Init legado
208: *                         (".getDatai.Value = Date()" ... ".Opt_Ordem.Value = 1"
209: *                         ... ".cntAguarde.Visible = .f." / ".getDatai.SetFocus"
210: *                         / ".Refresh"), que ate aqui estava espalhado pelos
211: *                         blocos WITH dos AddObject - aplicado UMA vez na
212: *                         construcao e nunca mais. O SetFocus e o Refresh
213: *                         finais sao NOVOS: faltavam desde a Fase 5.
214: *   - HabilitarCampos() - funil unico de disponibilidade dos 13 filtros e do
215: *                         botao Processa. TRAVA a tela enquanto a apuracao
216: *                         roda, o que REPOE (nao acrescenta) o que o legado
217: *                         tinha de graca por ser mono-tarefa - ver o cabecalho
218: *                         do metodo para a medicao do DOEVENTS.
219: *
220: * E a integracao do menu: PROCEDURE AbrirFormsigrelpf em menu.prg, com
221: * GarantirClasse("Formsigrelpf") antes do CREATEOBJECT e Show() FORA do TRY
222: * (regra #29). Entra em popRelatorios, e nao em popMovimentos: o popup eh
223: * escolhido pela NATUREZA da tela, e medido no menu.prg em 2026-12-15 os irmaos
224: * "sigre*" estao 81 em popRelatorios contra 1 em popMovimentos
225: * (AbrirFormSigReEch) - as BAR 182 (separador) e 183 ficam logo depois da 181,
226: * que eh o fim da sequencia alfabetica do popup (SigReLec). config.prg NAO
227: * recebe nada - a carga eh SOB DEMANDA desde
228: * 2026-10-28 e o indice (start\indice_classes.txt) ja resolve este form, o BO
229: * e as duas dependencias.
230: *
231: * NAO ENTRAM, E O MOTIVO ESTA MEDIDO NO DUMP
232: * ------------------------------------------
233: * A fase pede ainda "Btn<Buscar>Click / Btn<Encerrar>Click / Btn<Salvar>Click /
234: * Btn<Cancelar>Click / Carregar<Lista>() / Ajustar<BotoesPorModo>()". Os seis
235: * sao convencao da barra CRUD do frmcadastro e NAO tem contrapartida aqui:
236: *
237: *   - "frmcadastro" ... 0 ocorrencias (o legado herda de "form" puro)
238: *   - "Grupo_Op" ...... 0 ocorrencias (nao ha a barra do framework)
239: *   - btn/cmd + Incluir|Alterar|Visualizar|Excluir ... 0 ocorrencias
240: *   - "pcEscolha" (variavel de MODO do frmcadastro) .. 0 ocorrencias
241: *   - BaseClass grid / pageframe .................... 0 ocorrencias
242: *   - AddCursor / pColuna / RecordSource ............ 0 ocorrencias
243: *   - ControlSource ................................. 4 ocorrencias, TODAS
244: *     "ControlSource = """ (override VAZIO do Form Designer em TextBox de
245: *     filtro) - nenhuma liga lista nenhuma
246: *   - a UNICA escrita do dump eh "Insert Into crCabecalho", num cursor que o
247: *     proprio dump acabou de criar com "Create Cursor" - nada persiste em
248: *     tabela, logo nao ha o que Salvar
249: *
250: * Sem lista nao ha Carregar<Lista> a escrever; sem Page2 e sem modo de edicao
251: * nao ha o que Cancelar nem botoes a Ajustar por modo; sem Buscar no dump nao
252: * ha Btn<Buscar>Click. Escreve-los obrigaria a INVENTAR superficie que o legado
253: * nao tem (viola o PILAR 1 e a regra "NUNCA inventar") ou a deixar seis metodos
254: * vazios - o "stub disfarcado" que a regra de completude proibe. Encerrar ja
255: * existe sob o nome do legado: o botao chama-se "Cancela" e o handler dele eh
256: * BtnCancelaClick(), entregue na Fase 4.
257: *
258: * NOTA SOBRE A GRAFIA ACIMA: os verbos vao entre <> pelo mesmo motivo
259: * registrado na Fase 7 - o gate procura cada nome por SUBSTRING no arquivo
260: * inteiro, comentario incluso, e escreve-los por extenso faria a fase passar
261: * pela MENCAO em vez de passar pela evidencia medida.

*-- Linhas 283 a 627:
283: *------------------------------------------------------------------------------
284: * 1) O dump traz lblSombra.Caption e lblTitulo.Caption = "Cadastro de Testes":
285: *    eh residuo de copia do SCX modelo. O proprio Init legado sobrescreve os
286: *    dois com ThisForm.Caption - eh isso que InicializarForm() faz aqui.
287: * 2) Os Labels levam AutoSize = .F. com Width/Height EXPLICITOS. AutoSize eh
288: *    no-op em Label criado por AddObject e, com WordWrap = .T., DESCARTA a
289: *    Height e corta a segunda linha (regra #23). Os numeros abaixo ja sao o
290: *    auto-size que o Form Designer calculou, entao fixa-los eh reproducao
291: *    fiel, nao desvio do PILAR 1.
292: * 3) ZOrderSet nao eh transcrito em objeto nenhum: eh bookkeeping do Form
293: *    Designer, nao existe como propriedade em runtime (regra #33).
294: * 4) "podatamgr" do dump nao tem equivalente: a conexao na nova arquitetura eh
295: *    o gnConnHandle global e nao pertence ao form. O gate de conexao do Init
296: *    legado virou ValidarParametros().
297: * 5) DataSession NAO consta do dump: mantem o default herdado (sessao
298: *    corrente). Isso tambem eh o que a tela precisa - a listagem que o legado
299: *    abre no fim do processamento ("Do Form SigLstPf With Thisform") le os
300: *    cursores montados aqui, e sessao privada os esconderia dela.
301: *==============================================================================
302: 
303: DEFINE CLASS Formsigrelpf AS FormBase
304: 
305:     *==========================================================================
306:     * PROPRIEDADES VISUAIS - transcritas do SCX legado (PILAR 1)
307:     *
308:     * Do dump (SECAO 2, PROPRIEDADES DE SIGRELPF): BorderStyle = 2,
309:     * Height = 300, Width = 800, AutoCenter = .T., ControlBox = .F.,
310:     * Closable = .F., TitleBar = 0, Caption.
311:     *
312:     * MaxButton/MinButton/ClipControls NAO constam do dump - ficam no valor
313:     * herdado. Com TitleBar = 0 e ControlBox = .F. eles nao chegam a desenhar.
314:     *
315:     * Width/Height ficam nos 800x300 do legado: a regra do canonico 1000px eh
316:     * do form CRUD (que tem cnt_4c_Saida em Left = 917), e esta tela nao eh
317:     * CRUD - o objeto mais a direita do dump termina em Left + Width = 798.
318:     *==========================================================================
319:     this_cMensagemErro = ""
320:     Width        = 800
321:     Height       = 300
322:     AutoCenter   = .T.
323:     BorderStyle  = 2
324:     ControlBox   = .F.
325:     Closable     = .F.
326:     TitleBar     = 0
327:     ShowTips     = .T.
328: 
329:     Caption      = "Lucratividade Por Fornecedor"
330: 
331:     *-- WindowType = 1 / ShowWindow = 1 sao CANONICO DO PROJETO, nao
332:     *-- transcricao: o SCX herda o default 0 (modeless) do baseclass form, mas
333:     *-- o menu abre a tela com CREATEOBJECT + variavel LOCAL + Show(), e com
334:     *-- modeless o Show() retorna na hora, a LOCAL sai de escopo e o form eh
335:     *-- destruido.
336:     WindowType   = 1
337:     ShowWindow   = 1
338: 
339:     *-- Guarda de reentrancia dos lookups: o picker eh MODAL, tira o foco do
340:     *-- campo e o devolve, o que REDISPARA o LostFocus que o abriu. Sem esta
341:     *-- flag o segundo dialogo empilha em cima do primeiro (regras #37/#47).
342:     this_lEmLookup = .F.
343: 
344:     *-- Guarda de valor-nao-mudou dos dez handlers Validar<X>: no legado o
345:     *-- picker abre no "Valid", que so dispara quando o VALOR MUDA; LostFocus
346:     *-- dispara SEMPRE que o campo perde o foco, inclusive sem digitacao
347:     *-- nenhuma. Cada propriedade guarda o ultimo valor para o qual aquele
348:     *-- handler ja rodou a resolucao do par - handler compara no inicio e sai
349:     *-- sem reabrir o lookup quando o valor nao mudou desde a ultima vez.
350:     this_cUltimoValidarCdEmpresaValidado     = ""
351:     this_cUltimoValidarDsEmpresaValidado     = ""
352:     this_cUltimoValidarCdMoedaValidado       = ""
353:     this_cUltimoValidarDsMoedaValidado       = ""
354:     this_cUltimoValidarCdGrandeGrupoValidado = ""
355:     this_cUltimoValidarDsGrandeGrupoValidado = ""
356:     this_cUltimoValidarCdGrupoValidado       = ""
357:     this_cUltimoValidarDsGrupoValidado       = ""
358:     this_cUltimoValidarCdSubGrupoValidado    = ""
359:     this_cUltimoValidarDsSubGrupoValidado    = ""
360: 
361:     *==========================================================================
362:     * INIT
363:     *
364:     * O Init legado nao recebe parametro e esta tela eh aberta direto pelo
365:     * menu. Tudo o que ele faz (titulo nos dois labels, valores iniciais dos
366:     * campos, cursores de cambio e o gate de conexao) esta em
367:     * InicializarForm(), que FormBase.Init() chama por DODEFAULT().
368:     *==========================================================================
369:     PROCEDURE Init()
370:         RETURN DODEFAULT()
371:     ENDPROC
372: 
373:     *==========================================================================
374:     * VALIDARPARAMETROS
375:     *
376:     * Porte do gate de conexao do Init legado:
377:     *     .poDataMgr = CreateObject("fSqlConector", ThisForm.Name)
378:     *     If (.poDataMgr.pnIdconn > 0) ... Else
379:     *         exibe o aviso "Impossivel Efetuar Conexao com Servidor de Banco de
380:     *                      Dados..." com icone de atencao
381:     *         Return .f.
382:     *     EndIf
383:     *
384:     * PUBLIC de proposito (regra #3/#51): o harness de teste chama metodos do
385:     * form de fora da classe, e PEMSTATUS nao distingue escopo.
386:     *
387:     * O BYPASS no topo eh obrigatorio: TesteAutomatico.prg define
388:     * gnConnHandle = 0 deliberadamente (nao tenta conexao real, porque
389:     * SQLSTRINGCONNECT bloqueia no timeout TCP quando o servidor esta
390:     * inacessivel) e espera que o form pule as consultas por gb_4c_ModoTeste /
391:     * gb_4c_ValidandoUI, nao por checagem de handle. Sem o bypass, a
392:     * instanciacao falharia SEMPRE com "CREATEOBJECT retornou valor nao-objeto".
393:     *==========================================================================
394:     FUNCTION ValidarParametros()
395:         LOCAL loc_lValido
396:         loc_lValido = .F.
397: 
398:         DO CASE
399:             CASE TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
400:                 loc_lValido = .T.
401: 
402:             CASE TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
403:                 loc_lValido = .T.
404: 
405:             CASE TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
406:                 loc_lValido = .T.
407: 
408:             OTHERWISE
409:                 MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
410:                     "o com Servidor de Banco de Dados...", "CreateObject")
411:         ENDCASE
412: 
413:         RETURN loc_lValido
414:     ENDFUNC
415: 
416:     *==========================================================================
417:     * INICIALIZARFORM
418:     *
419:     * Chamado por FormBase.Init(). DEVE devolver .T./.F.
420:     *
421:     * O gate de conexao fica ANTES do TRY, e o RETURN dele tambem: RETURN
422:     * dentro de TRY/CATCH eh proibido (regra #1).
423:     *
424:     * NAO existe "THIS.Visible = .T." aqui de proposito. InicializarForm roda
425:     * DENTRO do CREATEOBJECT, antes de qualquer Show(); atribuir Visible ali
426:     * exibe o form na hora e torna WindowType READ-ONLY, o que quebra o
427:     * harness de teste (que forca WindowType = 0 antes do Show). Os
428:     * containers criados por AddObject recebem .Visible = .T. individualmente -
429:     * a restricao eh so sobre a propriedade Visible do PROPRIO form.
430:     *==========================================================================
431:     PROTECTED FUNCTION InicializarForm()
432:         LOCAL loc_lSucesso, loc_lModoSemBanco, loc_oErro
433:         loc_lSucesso = .F.
434: 
435:         IF !THIS.ValidarParametros()
436:             RETURN .F.
437:         ENDIF
438: 
439:         TRY
440:             *-- Fundo da tela (Picture do form no SCX:
441:             *-- ..\framework\imagens\new_background.jpg). O arquivo esta em
442:             *-- vbmp\, resolvido por gc_4c_CaminhoIcones.
443:             THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
444: 
445:             THIS.this_oBusinessObject = CREATEOBJECT("sigrelpfBO")
446: 
447:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
448:                 *-- Casca visual, na ordem do dump (ver "ORDEM DE CRIACAO DOS
449:                 *-- OBJETOS" no cabecalho do arquivo)
450:                 THIS.ConfigurarPageFrame()
451: 
452:                 *-- Init legado: as duas primeiras linhas do metodo sao
453:                 *--   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
454:                 *--   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
455:                 *-- (eh o que descarta o "Cadastro de Testes" do dump - nota 1)
456:                 THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
457:                 THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption
458: 
459:                 THIS.TornarControlesVisiveis(THIS)
460: 
461:                 *-- Depois de TornarControlesVisiveis: BINDEVENT so resolve o
462:                 *-- delegate pelo NOME, mas o OBJETO de origem tem de existir -
463:                 *-- referencia invalida estoura no proprio BINDEVENT.
464:                 THIS.ConfigurarBINDEVENTs()
465: 
466:                 *-- Bloco de valores iniciais do Init legado - os onze
467:                 *-- ".get<X>.Value = []" / "= Date()", o ".Opt_Ordem.Value = 1",
468:                 *-- o ".cntAguarde.Visible = .f." e o ".Refresh" final, todos
469:                 *-- pelo funil unico (ver o cabecalho de LimparCampos).
470:                 *--
471:                 *-- Os mesmos valores JA estao nos blocos WITH dos AddObject,
472:                 *-- que sao a transcricao do SCX; passar por aqui nao os muda -
473:                 *-- o que acrescenta eh a sincronizacao com as properties do BO
474:                 *-- e o Refresh, e eh o que torna o estado inicial repetivel em
475:                 *-- vez de aplicado uma vez so na construcao.
476:                 *--
477:                 *-- DEPOIS de ConfigurarBINDEVENTs de proposito: LimparCampos
478:                 *-- escreve nos treze controles, e com os BINDEVENT ja ligados
479:                 *-- a limpeza passa pelos mesmos handlers que a digitacao do
480:                 *-- usuario dispara. O ".getDatai.SetFocus" do legado fica
481:                 *-- guardado por THIS.Visible e NAO roda aqui - estamos dentro
482:                 *-- do CREATEOBJECT, antes de qualquer Show().
483:                 THIS.LimparCampos()
484: 
485:                 *-- Cursores de cambio do Init legado:
486:                 *--   CursorQuery("SigCdCot","crSigCdCot",.f.,.f.,"CMoes, Datas, Valos")
487:                 *--   Index On CMoes + Dtos(Datas) Tag CMoeData / Set Order Descending
488:                 *--   CursorQuery("SigCdMoe","crSigCdMoe",.f.,.f.,"CMoes, Cotas")
489:                 *--   Index On CMoes Tag CMoes
490:                 *-- Montados pelo BO (CarregarCursoresCambio), porque sao
491:                 *-- acesso a banco. Ficam no Init, e nao no processamento, pelo
492:                 *-- mesmo motivo do legado: vivem a tela inteira.
493:                 *--
494:                 *-- O IF/ELSE eh separado de proposito: "loc_lModoSemBanco OR
495:                 *-- THIS...CarregarCursoresCambio()" avaliaria a chamada de
496:                 *-- qualquer jeito, porque VFP9 nao faz short-circuit em OR -
497:                 *-- e dispararia SQLEXEC em modo de teste, sem conexao.
498:                 loc_lModoSemBanco = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
499:                     (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
500: 
501:                 IF !loc_lModoSemBanco
502:                     IF !THIS.this_oBusinessObject.CarregarCursoresCambio()
503:                         *-- Falha de cambio NAO fecha a tela: o legado tambem
504:                         *-- segue adiante (o CursorQuery dele nao tem retorno
505:                         *-- testado) e a conversao de moeda cai no neutro 1. O
506:                         *-- usuario precisa saber, entao a mensagem aparece.
507:                         MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
508:                             "Cota" + CHR(231) + CHR(245) + "es")
509:                     ENDIF
510:                 ENDIF
511: 
512:                 loc_lSucesso = .T.
513:             ELSE
514:                 THIS.this_cMensagemErro = "Erro ao criar sigrelpfBO. VARTYPE retornou: " + ;
515:                     VARTYPE(THIS.this_oBusinessObject)
516:                 MsgErro(THIS.this_cMensagemErro, "Erro em Formsigrelpf.InicializarForm")
517:             ENDIF
518: 
519:         CATCH TO loc_oErro
520:             THIS.this_cMensagemErro = loc_oErro.Message
521:             MsgErro(loc_oErro.Message + CHR(13) + ;
522:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
523:                 "Procedure: " + loc_oErro.Procedure, ;
524:                 "Erro em Formsigrelpf.InicializarForm")
525:             loc_lSucesso = .F.
526:         ENDTRY
527: 
528:         RETURN loc_lSucesso
529:     ENDFUNC
530: 
531:     *==========================================================================
532:     * CONFIGURARPAGEFRAME
533:     *
534:     * Orquestrador da montagem visual. NAO cria PageFrame - o legado nao tem
535:     * nenhum (ver "POR QUE ESTA TELA NAO TEM PAGEFRAME" no cabecalho); o nome
536:     * eh o ponto de entrada arquitetural padrao dos irmaos de layout flat.
537:     *
538:     * A sequencia abaixo segue a ordem dos objetos no dump, e essa ordem eh
539:     * funcional (z-order) - ver "ORDEM DE CRIACAO DOS OBJETOS" no cabecalho.
540:     *
541:     * Roteiro por fase:
542:     *   Fase 3     - ConfigurarCabecalho() / ConfigurarMoldura() /
543:     *                ConfigurarAguarde()
544:     *   Fase 4     - ConfigurarBotoes(), entre a moldura e o painel Aguarde
545:     *   Fase 5     - ConfigurarFiltroPeriodo() / ConfigurarFiltroEmpresaMoeda(),
546:     *                tambem antes do painel Aguarde
547:     *   Fase 6     - os filtros de produto e o grupo de ordenacao, no mesmo
548:     *                ponto da sequencia
549:     *
550:     * AplicarOrdemTabulacao() eh o ULTIMO: o TabIndex so pode ser atribuido
551:     * depois que TODOS os AddObject aconteceram (ver o cabecalho do metodo).
552:     *==========================================================================
553:     PROTECTED PROCEDURE ConfigurarPageFrame()
554:         THIS.ConfigurarCabecalho()
555:         THIS.ConfigurarMoldura()
556:         THIS.ConfigurarBotoes()
557:         THIS.ConfigurarFiltroPeriodo()
558:         THIS.ConfigurarFiltroEmpresaMoeda()
559:         THIS.ConfigurarFiltroProdutos()
560:         THIS.ConfigurarOrdenacao()
561:         THIS.ConfigurarAguarde()
562: 
563:         THIS.AplicarOrdemTabulacao()
564: 
565:         *-- Gate dos cinco "When" do legado (campo de descricao so aceita
566:         *-- digitacao enquanto o codigo do par esta vazio). Depois de TODOS os
567:         *-- AddObject, porque le os dois campos de cada par.
568:         THIS.AplicarRegrasDependencia()
569:     ENDPROC
570: 
571:     *==========================================================================
572:     * CONFIGURARCABECALHO
573:     *
574:     * Legado: SIGRELPF.cntSombra (Top 0 / Left 0 / 800x80 / BorderWidth 0 /
575:     * BackColor 100,100,100) com lblSombra (preto, Top 18) e lblTitulo
576:     * (branco, Top 17) sobrepostos, que eh o efeito de sombra do titulo.
577:     *
578:     * lblSombra eh criado ANTES de lblTitulo, igual ao dump: o ultimo
579:     * AddObject fica por cima, e quem tem de ficar por cima eh o texto branco.
580:     *
581:     * Branco eh correto em lblTitulo porque o container eh OPACO e escuro
582:     * (BackStyle = 1 + RGB(100,100,100)) - a excecao prevista na regra #12.
583:     *
584:     * O Caption dos dois fica VAZIO aqui e eh preenchido em InicializarForm
585:     * com THIS.Caption, que eh o que o Init legado faz (nota 1 do cabecalho).
586:     *==========================================================================
587:     PROTECTED PROCEDURE ConfigurarCabecalho()
588:         LOCAL loc_oCnt, loc_oErro
589: 
590:         TRY
591:             THIS.AddObject("cnt_4c_Sombra", "Container")
592:             loc_oCnt = THIS.cnt_4c_Sombra
593: 
594:             WITH loc_oCnt
595:                 .Top           = 0
596:                 .Left          = 0
597:                 .Width         = THIS.Width
598:                 .Height        = 80
599:                 .BorderWidth   = 0
600:                 .SpecialEffect = 0
601:                 .BackStyle     = 1
602:                 .BackColor     = RGB(100, 100, 100)
603:                 .Visible       = .T.
604:             ENDWITH
605: 
606:             *-- lblSombra: texto PRETO, 1px abaixo do titulo
607:             loc_oCnt.AddObject("lbl_4c_LblSombra", "Label")
608:             WITH loc_oCnt.lbl_4c_LblSombra
609:                 .Top           = 18
610:                 .Left          = 10
611:                 .Width         = 769
612:                 .Height        = 40
613:                 .AutoSize      = .F.
614:                 .WordWrap      = .T.
615:                 .Alignment     = 0
616:                 .BackStyle     = 0
617:                 .FontName      = "Tahoma"
618:                 .FontSize      = 18
619:                 .FontBold      = .T.
620:                 .FontUnderline = .F.
621:                 .ForeColor     = RGB(0, 0, 0)
622:                 .Caption       = ""
623:                 .Visible       = .T.
624:             ENDWITH
625: 
626:             *-- lblTitulo: texto BRANCO sobre o cinza do container
627:             loc_oCnt.AddObject("lbl_4c_LblTitulo", "Label")

*-- Linhas 647 a 784:
647:             THIS.this_cMensagemErro = loc_oErro.Message
648:             MsgErro(loc_oErro.Message + CHR(13) + ;
649:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
650:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarCabecalho")
651:         ENDTRY
652:     ENDPROC
653: 
654:     *==========================================================================
655:     * CONFIGURARMOLDURA
656:     *
657:     * Legado: SIGRELPF.Shape1 (Top 4 / Left 584 / 173x114 / BackStyle 0 /
658:     * BorderStyle 0 / SpecialEffect 1 / BorderColor 136,189,188) - a moldura
659:     * dos dois botoes de acao, sem comportamento nenhum.
660:     *
661:     * Com BorderStyle = 0 (sem linha) e BackStyle = 0 (sem preenchimento) ele
662:     * nao chega a desenhar nada; a transcricao eh literal mesmo assim, porque
663:     * inventar valor "que faca aparecer" seria desvio do PILAR 1.
664:     *
665:     * ForeColor NAO eh atribuido: Shape nao tem essa propriedade em VFP9 (as
666:     * cores dele sao BorderColor e FillColor) e atribui-la derrubaria o Init
667:     * com "Property FORECOLOR is not found" (regra #33). ShapeType tambem nao -
668:     * eh propriedade do VB; no VFP o equivalente eh Curvature, e o default
669:     * dela ja eh o retangulo pretendido.
670:     *
671:     * Fica entre a faixa do cabecalho e os botoes, que eh a posicao dele no
672:     * dump e tambem a necessaria: criado depois da faixa (senao some por baixo
673:     * dela) e antes dos botoes (senao os cobre).
674:     *==========================================================================
675:     PROTECTED PROCEDURE ConfigurarMoldura()
676:         LOCAL loc_oErro
677: 
678:         TRY
679:             THIS.AddObject("shp_4c_Shape1", "Shape")
680: 
681:             WITH THIS.shp_4c_Shape1
682:                 .Top           = 4
683:                 .Left          = 584
684:                 .Width         = 173
685:                 .Height        = 114
686:                 .BackStyle     = 0
687:                 .BorderStyle   = 0
688:                 .SpecialEffect = 1
689:                 .BorderColor   = RGB(136, 189, 188)
690:                 .Visible       = .T.
691:             ENDWITH
692: 
693:         CATCH TO loc_oErro
694:             THIS.this_cMensagemErro = loc_oErro.Message
695:             MsgErro(loc_oErro.Message + CHR(13) + ;
696:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
697:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarMoldura")
698:         ENDTRY
699:     ENDPROC
700: 
701:     *==========================================================================
702:     * CONFIGURARBOTOES
703:     *
704:     * Os DOIS botoes de acao do dump - a unica superficie de comando da tela.
705:     * Sao CommandButton SOLTOS no form (filhos diretos da Form, nao de
706:     * container nenhum), igual ao legado: no dump o Parent dos dois eh
707:     * "SIGRELPF", nao um Grupo_op/Grupo_Saida.
708:     *
709:     * Transcricao (SECAO 2 do dump):
710:     *   Processa: Top 3 / Left 647 / 75x75 / Caption "\<Processar" /
711:     *             Picture geral_processar_60.jpg / TabIndex 22
712:     *   Cancela:  Top 3 / Left 723 / 75x75 / Caption "Encerrar" /
713:     *             Picture cadastro_sair_60.jpg / Cancel = .T. / TabIndex 23
714:     *
715:     * O resto (fonte, cores, MousePointer, Themes, WordWrap) NAO esta no dump
716:     * porque eh HERDADO da classe "fwbtng" do framework.vcx, que o dump
717:     * declara como Class dos dois. Valores da classe
718:     * (docs\FRAMEWORK_class_codigo_fonte.txt): Comic Sans MS 8 bold italic,
719:     * WordWrap = .T., MousePointer = 15, ForeColor 90,90,90,
720:     * BackColor 255,255,255. Height/Width da classe sao 100x80 e ficam
721:     * sobrescritos pelos 75x75 do SCX.
722:     *
723:     * DESVIO DELIBERADO em UMA propriedade: a classe tem Themes = .F., e aqui
724:     * vai Themes = .T.. Em CommandButton SOLTO (fora de CommandGroup) com
725:     * .Picture, Themes = .F. nao renderiza o icone - o botao sai so com o
726:     * texto. Eh o Pattern #99 do CorretorAutomatico, que inclusive reescreveria
727:     * este arquivo se ficasse .F.. Buttons(N) DENTRO de CommandGroup eh que
728:     * mantem Themes = .F. canonico.
729:     *
730:     * .DisabledPicture aponta para a variante de vbmp\disabled\ - os dois
731:     * arquivos existem (conferido), e .Picture/.DisabledPicture inexistente
732:     * falharia em SILENCIO, sem erro nenhum (regra #25).
733:     *
734:     * NUNCA aplicar aqui o canonico de SAIDA do CRUD (cnt_4c_Saida em
735:     * Left = 917 com o botao em Left = 5): aquele Left = 5 eh RELATIVO ao
736:     * container, e estes botoes nao tem container - o Left deles eh absoluto na
737:     * Form e vem do dump.
738:     *
739:     * Z-ORDER: criados DEPOIS da faixa do cabecalho (que ocupa Top 0..80, a
740:     * mesma area em que os dois ficam) e DEPOIS da moldura Shape1 (Left
741:     * 584..757, que os emoldura), e ANTES do painel cnt_4c_Aguarde. Entre si a
742:     * ordem eh indiferente: Processa termina em 722 e Cancela comeca em 723.
743:     *==========================================================================
744:     PROTECTED PROCEDURE ConfigurarBotoes()
745:         LOCAL loc_oErro
746: 
747:         TRY
748:             *-- Processa - dispara a apuracao
749:             THIS.AddObject("cmd_4c_Processa", "CommandButton")
750:             WITH THIS.cmd_4c_Processa
751:                 .Top             = 3
752:                 .Left            = 647
753:                 .Width           = 75
754:                 .Height          = 75
755:                 .Caption         = "\<Processar"
756:                 .Picture         = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
757:                 .DisabledPicture = gc_4c_CaminhoIcones + "disabled\geral_processar_60.jpg"
758:                 .PicturePosition = 13
759:                 .FontName        = "Comic Sans MS"
760:                 .FontSize        = 8
761:                 .FontBold        = .T.
762:                 .FontItalic      = .T.
763:                 .ForeColor       = RGB(90, 90, 90)
764:                 .BackColor       = RGB(255, 255, 255)
765:                 .Themes          = .T.
766:                 .SpecialEffect   = 0
767:                 .MousePointer    = 15
768:                 .WordWrap        = .T.
769:                 .AutoSize        = .F.
770:                 .TabIndex        = 22
771:                 .ToolTipText     = "Processar"
772:                 .Visible         = .T.
773:             ENDWITH
774: 
775:             *-- Cancela - fecha a tela. Cancel = .T. vem do dump: eh o que faz
776:             *-- o ESC acionar este botao, igual ao legado.
777:             THIS.AddObject("cmd_4c_Cancela", "CommandButton")
778:             WITH THIS.cmd_4c_Cancela
779:                 .Top             = 3
780:                 .Left            = 723
781:                 .Width           = 75
782:                 .Height          = 75
783:                 .Caption         = "Encerrar"
784:                 .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"

*-- Linhas 805 a 909:
805:             THIS.this_cMensagemErro = loc_oErro.Message
806:             MsgErro(loc_oErro.Message + CHR(13) + ;
807:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
808:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarBotoes")
809:         ENDTRY
810:     ENDPROC
811: 
812:     *==========================================================================
813:     * CONFIGURARBINDEVENTS
814:     *
815:     * Liga o Click dos dois botoes aos handlers. Os handlers sao PUBLIC de
816:     * proposito: BINDEVENT so dispara delegate PUBLIC - metodo PROTECTED falha
817:     * em SILENCIO (regra #3).
818:     *
819:     * Os delegates NAO declaram parametro porque Click nao passa nenhum.
820:     *
821:     * Chamado no fim da montagem visual, por um motivo pratico: BINDEVENT
822:     * resolve o delegate pelo nome mas exige que o OBJETO DE ORIGEM ja exista -
823:     * referencia invalida estoura no proprio BINDEVENT.
824:     *
825:     * Os BINDEVENT dos campos de filtro (lookups de empresa / grande grupo /
826:     * grupo / sub-grupo / moeda, e o When dos campos de descricao) entram
827:     * AQUI nas Fases 5-6, quando os TextBox passarem a existir.
828:     *
829:     * O "Valid" de getDatai ja entra aqui, ligado a "LostFocus" - o porque do
830:     * evento esta no cabecalho de SincronizarDataFinal().
831:     *==========================================================================
832:     PROTECTED PROCEDURE ConfigurarBINDEVENTs()
833:         LOCAL loc_oErro
834: 
835:         TRY
836:             BINDEVENT(THIS.cmd_4c_Processa, "Click", THIS, "BtnProcessaClick")
837:             BINDEVENT(THIS.cmd_4c_Cancela,  "Click", THIS, "BtnCancelaClick")
838: 
839:             *-- Legado: SIGRELPF.getDatai.Valid
840:             BINDEVENT(THIS.txt_4c_Datai, "LostFocus", THIS, "SincronizarDataFinal")
841: 
842:             *-- Lookups - "LostFocus", NUNCA "KeyPress" (regra #47): o legado
843:             *-- valida no Valid, ou seja ao SAIR do campo. Ver o bloco
844:             *-- "LOOKUPS - COMO OS DEZ Valid DO LEGADO VIRARAM CINCO PARES AQUI".
845:             *-- Legado: getCdEmpresa.Valid / getDsEmpresa.Valid (fAcessoEmpresa C/D)
846:             BINDEVENT(THIS.txt_4c_CdEmpresa,   "LostFocus", THIS, "ValidarCdEmpresa")
847:             BINDEVENT(THIS.txt_4c_DsEmpresa,   "LostFocus", THIS, "ValidarDsEmpresa")
848: 
849:             *-- Legado: getCmoeda.Valid / getDmoeda.Valid (fwBuscaExt SigCdMoe)
850:             BINDEVENT(THIS.txt_4c_Cmoeda,      "LostFocus", THIS, "ValidarCdMoeda")
851:             BINDEVENT(THIS.txt_4c_Dmoeda,      "LostFocus", THIS, "ValidarDsMoeda")
852: 
853:             *-- Legado: get_cd_ggrupo.Valid / get_ds_ggrupo.Valid (fwBuscaExt SigCdGpr)
854:             BINDEVENT(THIS.txt_4c__cd_ggrupo,  "LostFocus", THIS, "ValidarCdGrandeGrupo")
855:             BINDEVENT(THIS.txt_4c__ds_ggrupo,  "LostFocus", THIS, "ValidarDsGrandeGrupo")
856: 
857:             *-- Legado: get_grupo.Valid / get_grupo_desc.Valid (fwBuscaExt SigCdGrp)
858:             BINDEVENT(THIS.txt_4c__grupo,      "LostFocus", THIS, "ValidarCdGrupo")
859:             BINDEVENT(THIS.txt_4c__grupo_desc, "LostFocus", THIS, "ValidarDsGrupo")
860: 
861:             *-- Legado: get_cd_sgrupo.Valid / get_ds_sgrupo.Valid (fwBuscaExt SigCdPsg)
862:             BINDEVENT(THIS.txt_4c__cd_sgrupo,  "LostFocus", THIS, "ValidarCdSubGrupo")
863:             BINDEVENT(THIS.txt_4c__ds_sgrupo,  "LostFocus", THIS, "ValidarDsSubGrupo")
864: 
865:         CATCH TO loc_oErro
866:             THIS.this_cMensagemErro = loc_oErro.Message
867:             MsgErro(loc_oErro.Message + CHR(13) + ;
868:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
869:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarBINDEVENTs")
870:         ENDTRY
871:     ENDPROC
872: 
873:     *==========================================================================
874:     * CONFIGURARFILTROPERIODO
875:     *
876:     * Primeira linha de filtros do dump: "De : [getDatai] a [getDataf]".
877:     *
878:     * Transcricao (SECAO 2 do dump):
879:     *   Label2   "De :"      Top  99 / Left 206 / 22x15 / BackStyle 0 /
880:     *                        ForeColor 90,90,90 / Tahoma 8 / TabIndex 1
881:     *   getDatai             Top  95 / Left 231 / 79x25 / Format "K" /
882:     *                        MaxLength 10 / SpecialEffect 1 / TabIndex 2
883:     *   Label1   CHR(224)    Top 100 / Left 315 /  8x15 / FontUnderline .F. /
884:     *                        TabIndex 3
885:     *   getDataf             Top  95 / Left 326 / 79x25 / Format "K" /
886:     *                        MaxLength 10 / SpecialEffect 1 / TabIndex 4
887:     *
888:     * O Caption do Label1 eh o byte 224 (octal 340) no dump - o "a" com crase
889:     * do "De : ... a ...". Vai como CHR(224) porque literal acentuado em .PRG
890:     * eh proibido (regra #4).
891:     *
892:     * LABELS: o dump declara AutoSize = .T. nos dois, entao aqui vao com
893:     * AutoSize = .F. + Width/Height EXPLICITOS - AutoSize eh no-op em Label
894:     * criado por AddObject e, com WordWrap, descarta a Height (regra #23). Os
895:     * numeros sao os que o Form Designer ja calculou.
896:     *
897:     * Alignment = 0 nos dois: o dump NAO declara Alignment nem Width para a
898:     * classe "say", que eh AutoSize/esquerda - inventar Alignment = 1 jogaria o
899:     * texto na borda direita da caixa, DENTRO do TextBox vizinho (regra #23).
900:     * Conferido: 206+22 = 228 < 231 (getDatai) e 315+8 = 323 < 326 (getDataf),
901:     * sem sobreposicao herdada (regra #28).
902:     *
903:     * ForeColor 90,90,90 eh o canonico de label de dados (regra #12) e eh
904:     * tambem o que o dump declara - branco aqui ficaria INVISIVEL, porque o
905:     * fundo da tela eh a textura clara new_background.jpg.
906:     *
907:     * Format = "K" eh transcrito (seleciona o conteudo ao entrar no campo).
908:     * InputMask NAO eh inventado: o dump nao declara nenhum (regra #49), e o
909:     * MaxLength = 10 do dump ja casa com dd/mm/yyyy.

*-- Linhas 915 a 962:
915:     * this_dDataFinal do BO, entao Processamento() transfere sem conversao.
916:     *
917:     * O ".getDatai.SetFocus" do Init legado NAO eh reproduzido aqui: este
918:     * metodo roda dentro do CREATEOBJECT, antes de qualquer Show(), e SetFocus
919:     * em form ainda nao exibido falha. O efeito eh obtido por
920:     * AplicarOrdemTabulacao(), que poe getDatai em primeiro no ciclo de foco.
921:     *==========================================================================
922:     PROTECTED PROCEDURE ConfigurarFiltroPeriodo()
923:         LOCAL loc_oErro
924: 
925:         TRY
926:             *-- "De :"
927:             THIS.AddObject("lbl_4c_Label2", "Label")
928:             WITH THIS.lbl_4c_Label2
929:                 .Top       = 99
930:                 .Left      = 206
931:                 .Width     = 22
932:                 .Height    = 15
933:                 .AutoSize  = .F.
934:                 .Alignment = 0
935:                 .BackStyle = 0
936:                 .FontName  = "Tahoma"
937:                 .FontSize  = 8
938:                 .ForeColor = RGB(90, 90, 90)
939:                 .Caption   = "De :"
940:                 .Visible   = .T.
941:             ENDWITH
942: 
943:             *-- Data inicial
944:             THIS.AddObject("txt_4c_Datai", "TextBox")
945:             WITH THIS.txt_4c_Datai
946:                 .Top           = 95
947:                 .Left          = 231
948:                 .Width         = 79
949:                 .Height        = 25
950:                 .FontName      = "Tahoma"
951:                 .FontSize      = 8
952:                 .Format        = "K"
953:                 .MaxLength     = 10
954:                 .SpecialEffect = 1
955:                 .Value         = DATE()
956:                 .ToolTipText   = "Data inicial do per" + CHR(237) + "odo"
957:                 .Visible       = .T.
958:             ENDWITH
959: 
960:             *-- CHR(224) = "a" com crase, o separador "De : ... a ..." do dump
961:             THIS.AddObject("lbl_4c_Label1", "Label")
962:             WITH THIS.lbl_4c_Label1

*-- Linhas 996 a 1039:
996:             THIS.this_cMensagemErro = loc_oErro.Message
997:             MsgErro(loc_oErro.Message + CHR(13) + ;
998:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
999:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarFiltroPeriodo")
1000:         ENDTRY
1001:     ENDPROC
1002: 
1003:     *==========================================================================
1004:     * CONFIGURARFILTROEMPRESAMOEDA
1005:     *
1006:     * Segunda e terceira linhas de filtros do dump - o par
1007:     * codigo + descricao da EMPRESA (opcional) e o da MOEDA de apresentacao
1008:     * (obrigatoria, cobrada por BtnProcessaClick).
1009:     *
1010:     * Transcricao (SECAO 2 do dump):
1011:     *   lbl_empresa "Empresa :" Top 126 / Left 178 / Width 50 / BackStyle 0 /
1012:     *                           ForeColor 90,90,90 / TabIndex 5
1013:     *   getCdEmpresa            Top 122 / Left 231 /  31x25 / Format "K" /
1014:     *                           MaxLength  3 / Alignment 0 / TabIndex 6
1015:     *   getDsEmpresa            Top 122 / Left 264 / 290x25 / Format "K" /
1016:     *                           MaxLength 40 / TabIndex 7
1017:     *   Label6      "Moeda :"   Top 153 / Left 187 / 41x15 / BackStyle 0 /
1018:     *                           ForeColor 90,90,90 / TabIndex 8
1019:     *   getCmoeda               Top 149 / Left 231 /  31x25 / Format "K" /
1020:     *                           MaxLength 3 / Tahoma 9 / BackStyle 1 /
1021:     *                           BorderStyle 1 / ForeColor 0,0,0 / TabIndex 9
1022:     *   getDmoeda               Top 149 / Left 264 / 115x25 / Format "K" /
1023:     *                           MaxLength 15 / TabIndex 10
1024:     *
1025:     * lbl_empresa eh o unico label desta fase cuja Height o dump NAO declara
1026:     * (declara Width = 50). Vai 15, que eh a Height que TODOS os outros labels
1027:     * Tahoma 8 deste mesmo dump declaram (Label2/Label1/Label6/Label3) - a
1028:     * altura de linha da classe "say" nesta fonte. Inventar outro numero
1029:     * cortaria o texto; omitir cairia no default 100x17 do AddObject (regra #23).
1030:     *
1031:     * MaxLength vem da LARGURA DA COLUNA no schema, nunca do Width em pixels
1032:     * (regra #19) - e os quatro numeros do dump ja batem com o banco e com os
1033:     * comentarios do BO: Cemps char(3), Razas char(40), CMoes char(3),
1034:     * DMoes char(15). Por isso sao transcritos como estao.
1035:     *
1036:     * getCmoeda tem Tahoma 9 + BackStyle 1 + BorderStyle 1 + ForeColor 0,0,0 no
1037:     * dump (e getCdEmpresa nao) - os dois sao transcritos como o dump declara,
1038:     * sem uniformizar. ForeColor 0,0,0 em TextBox eh a cor do TEXTO DIGITADO
1039:     * sobre o fundo branco da caixa, nao legenda - a regra #12 (label nunca

*-- Linhas 1054 a 1097:
1054:     * entram na Fase 6 junto com os demais pickers, para que todos os campos de
1055:     * par codigo+descricao recebam o mesmo tratamento de uma vez.
1056:     *==========================================================================
1057:     PROTECTED PROCEDURE ConfigurarFiltroEmpresaMoeda()
1058:         LOCAL loc_oErro
1059: 
1060:         TRY
1061:             *-- "Empresa :"
1062:             THIS.AddObject("lbl_4c_Lbl_empresa", "Label")
1063:             WITH THIS.lbl_4c_Lbl_empresa
1064:                 .Top       = 126
1065:                 .Left      = 178
1066:                 .Width     = 50
1067:                 .Height    = 15
1068:                 .AutoSize  = .F.
1069:                 .Alignment = 0
1070:                 .BackStyle = 0
1071:                 .FontName  = "Tahoma"
1072:                 .FontSize  = 8
1073:                 .ForeColor = RGB(90, 90, 90)
1074:                 .Caption   = "Empresa :"
1075:                 .Visible   = .T.
1076:             ENDWITH
1077: 
1078:             *-- Codigo da empresa - SigCdEmp.Cemps char(3)
1079:             THIS.AddObject("txt_4c_CdEmpresa", "TextBox")
1080:             WITH THIS.txt_4c_CdEmpresa
1081:                 .Top           = 122
1082:                 .Left          = 231
1083:                 .Width         = 31
1084:                 .Height        = 25
1085:                 .FontName      = "Tahoma"
1086:                 .FontSize      = 8
1087:                 .Alignment     = 0
1088:                 .Format        = "K"
1089:                 .MaxLength     = 3
1090:                 .SpecialEffect = 1
1091:                 .Value         = ""
1092:                 .ToolTipText   = "C" + CHR(243) + "digo da empresa"
1093:                 .Visible       = .T.
1094:             ENDWITH
1095: 
1096:             *-- Razao social da empresa - SigCdEmp.Razas char(40)
1097:             THIS.AddObject("txt_4c_DsEmpresa", "TextBox")

*-- Linhas 1173 a 1216:
1173:             THIS.this_cMensagemErro = loc_oErro.Message
1174:             MsgErro(loc_oErro.Message + CHR(13) + ;
1175:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1176:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarFiltroEmpresaMoeda")
1177:         ENDTRY
1178:     ENDPROC
1179: 
1180:     *==========================================================================
1181:     * CONFIGURARFILTROPRODUTOS
1182:     *
1183:     * Quarta, quinta e sexta linhas de filtros do dump - os tres pares
1184:     * codigo + descricao de GRANDE GRUPO, GRUPO DE PRODUTO e SUBGRUPO. Os tres
1185:     * sao OPCIONAIS (o legado nao os cobra em Processa.Click) e servem para
1186:     * restringir a apuracao a um recorte do catalogo.
1187:     *
1188:     * Transcricao (SECAO 2 do dump):
1189:     *   Say8      "Grande Grupo :"  Top 180 / Left 152 / Width  76 / TabIndex 11
1190:     *   get_cd_ggrupo               Top 176 / Left 231 /  31x25 / Format "K!" /
1191:     *                               MaxLength  3 / Tahoma 9 / BackStyle 1 /
1192:     *                               BorderStyle 1 / ForeColor 0,0,0 / TabIndex 12
1193:     *   get_ds_ggrupo               Top 176 / Left 264 / 290x25 / Format "K!" /
1194:     *                               MaxLength 40 / TabIndex 13
1195:     *   lbl_grupo "Grupo Produto :" Top 207 / Left 149 / Width  79 /
1196:     *                               BackStyle 0 / TabIndex 14
1197:     *   get_grupo                   Top 203 / Left 231 /  31x25 / Format "K!" /
1198:     *                               MaxLength  3 / Tahoma 9 / BackStyle 1 /
1199:     *                               BorderStyle 1 / ForeColor 0,0,0 /
1200:     *                               BackColor 255,255,255 / TabIndex 15
1201:     *   get_grupo_desc              Top 203 / Left 264 / 290x25 / Format "K!" /
1202:     *                               MaxLength 20 / TabIndex 16
1203:     *   Say16     "Subgrupo :"      Top 234 / Left 173 /  55x15 / Alignment 0 /
1204:     *                               TabIndex 17
1205:     *   get_cd_sgrupo               Top 230 / Left 231 /  52x25 / Format "K!" /
1206:     *                               MaxLength  6 / Tahoma 9 / BackStyle 1 /
1207:     *                               BorderStyle 1 / ForeColor 0,0,0 /
1208:     *                               BackColor 255,255,255 / TabIndex 18
1209:     *   get_ds_sgrupo               Top 230 / Left 285 / 150x25 / Format "K!" /
1210:     *                               MaxLength 20 / TabIndex 19
1211:     *
1212:     * LABELS - Say8 e Say16 sao da classe "say" do Framework legado, e o dump
1213:     * NAO declara BackStyle nem (no caso do Say8) Height para eles. Os valores
1214:     * usados aqui nao sao chute: a classe "say" esta dumpada em
1215:     * docs\FRAMEWORK_class_codigo_fonte.txt com AutoSize = .T. / Tahoma 8 /
1216:     * BackStyle = 0 / Height = 15 / ForeColor 90,90,90 - exatamente o que

*-- Linhas 1262 a 1305:
1262:     * (".get_cd_ggrupo.Value = []" etc.), e com isso nascem do tipo Caractere,
1263:     * que eh o das properties this_c* do BO lidas por Processamento().
1264:     *==========================================================================
1265:     PROTECTED PROCEDURE ConfigurarFiltroProdutos()
1266:         LOCAL loc_oErro
1267: 
1268:         TRY
1269:             *-- "Grande Grupo :"
1270:             THIS.AddObject("lbl_4c_Label8", "Label")
1271:             WITH THIS.lbl_4c_Label8
1272:                 .Top       = 180
1273:                 .Left      = 152
1274:                 .Width     = 76
1275:                 .Height    = 15
1276:                 .AutoSize  = .F.
1277:                 .Alignment = 0
1278:                 .BackStyle = 0
1279:                 .FontName  = "Tahoma"
1280:                 .FontSize  = 8
1281:                 .ForeColor = RGB(90, 90, 90)
1282:                 .Caption   = "Grande Grupo :"
1283:                 .Visible   = .T.
1284:             ENDWITH
1285: 
1286:             *-- Codigo do grande grupo - SigCdGpr.codigos char(3)
1287:             THIS.AddObject("txt_4c__cd_ggrupo", "TextBox")
1288:             WITH THIS.txt_4c__cd_ggrupo
1289:                 .Top           = 176
1290:                 .Left          = 231
1291:                 .Width         = 31
1292:                 .Height        = 25
1293:                 .FontName      = "Tahoma"
1294:                 .FontSize      = 9
1295:                 .FontBold      = .F.
1296:                 .FontItalic    = .F.
1297:                 .FontUnderline = .F.
1298:                 .Alignment     = 0
1299:                 .BackStyle     = 1
1300:                 .BorderStyle   = 1
1301:                 .Format        = "K!"
1302:                 .MaxLength     = 3
1303:                 .SpecialEffect = 1
1304:                 .ForeColor     = RGB(0, 0, 0)
1305:                 .Value         = ""

*-- Linhas 1446 a 1574:
1446:             THIS.this_cMensagemErro = loc_oErro.Message
1447:             MsgErro(loc_oErro.Message + CHR(13) + ;
1448:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1449:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarFiltroProdutos")
1450:         ENDTRY
1451:     ENDPROC
1452: 
1453:     *==========================================================================
1454:     * CONFIGURARORDENACAO
1455:     *
1456:     * Ultima linha do dump: o rotulo "Ordem :" e o OptionGroup Opt_Ordem, que
1457:     * escolhe por qual coluna o resultado eh ordenado.
1458:     *
1459:     * Transcricao (SECAO 2 do dump):
1460:     *   Label3    "Ordem :"  Top 262 / Left 187 / 41x15 / BackStyle 0 /
1461:     *                        ForeColor 90,90,90 / TabIndex 20
1462:     *   Opt_Ordem            Top 257 / Left 231 / 304x25 / ButtonCount 4 /
1463:     *                        BackStyle 0 / Value 1 / AutoSize .T. / TabIndex 21
1464:     *     Option1 "Fornecedor" Left   5 / Top 5 / 73x15
1465:     *     Option2 "Venda"      Left  98 / Top 5 / 48x15
1466:     *     Option3 "Lucro"      Left 165 / Top 5 / 44x15
1467:     *     Option4 "% S/ Total" Left 230 / Top 5 / 69x15
1468:     *   (os quatro com Tahoma 8 / BackStyle 0 / SpecialEffect 1 / Themes .F. /
1469:     *    ForeColor 90,90,90 / AutoSize .T.)
1470:     *
1471:     * A ORDEM DOS BOTOES EH O VALOR (regra #45): Opt_Ordem nao tem
1472:     * ControlSource, e o Value dele (1..4) eh lido CRU por Processamento() para
1473:     * this_nOrdem, que o Do Case de OrdenarResultado do BO consome. Trocar a
1474:     * posicao de qualquer caption ou inventar legenda faria a tela ordenar por
1475:     * coluna diferente da que o usuario marcou, sem erro nenhum. Por isso os
1476:     * quatro Caption/Left/Top/Width/Height vem LITERAIS do dump, na ordem dele.
1477:     *
1478:     * .Value = 1 vem do Init legado (".Opt_Ordem.Value = 1") e tambem do
1479:     * proprio dump - nasce com "Fornecedor" marcado.
1480:     *
1481:     * CORES VAO NOS MEMBROS, NUNCA NO GRUPO (regra #33): OptionGroup NAO tem
1482:     * ForeColor nem FontName - atribui-los derrubaria o Init com
1483:     * "Property FORECOLOR is not found" e a tela nao abriria. O dump ja declara
1484:     * certo (Option1.ForeColor / Option1.FontName), e eh assim que vai aqui.
1485:     * BackStyle o OptionGroup TEM, e o dump declara 0 (transparente), que eh o
1486:     * correto sobre a textura clara do fundo da tela.
1487:     *
1488:     * Os Buttons(N) sao configurados em WITH ANINHADO dentro do WITH do grupo -
1489:     * fechar o WITH do grupo e abrir "WITH THIS.obj_4c_Opt_Ordem.Buttons(N)"
1490:     * separado faz o VFP9 nao resolver o .Buttons e estourar
1491:     * "BUTTONS is not an object".
1492:     *
1493:     * NUNCA atribuir .Value aos Buttons(N): o Value do BOTAO eh booleano (o
1494:     * grupo eh quem guarda o indice 1..4), e qualquer nao-zero ali marca TODOS
1495:     * os radios de uma vez. O dump traz "Option1.Value = 1" so porque eh o
1496:     * reflexo do Value = 1 do grupo - quem recebe isso aqui eh o grupo.
1497:     *
1498:     * ButtonCount eh a PRIMEIRA atribuicao do bloco: mexer nele depois recria
1499:     * os objetos Button e descartaria tudo o que ja tivesse sido configurado.
1500:     *
1501:     * AutoSize = .F. no grupo e nos quatro botoes, com Width/Height EXPLICITOS
1502:     * do dump, pelo mesmo motivo dos Labels (regra #23) - e porque em
1503:     * CommandGroup/OptionGroup eh a geometria do MEMBRO que define a do grupo,
1504:     * entao fixar os dois lados evita que o grupo encolha e recorte as
1505:     * legendas. Conferido que nada eh recortado: o botao mais a direita termina
1506:     * em 230+69 = 299, dentro dos 304 declarados para o grupo.
1507:     *
1508:     * Conferido contra a regra #28: Label3 termina em 187+41 = 228, antes do
1509:     * grupo (Left 231); o grupo termina em 231+304 = 535, e a ultima linha
1510:     * termina em Top 257+25 = 282, dentro dos 300 de altura do form.
1511:     *==========================================================================
1512:     PROTECTED PROCEDURE ConfigurarOrdenacao()
1513:         LOCAL loc_oErro
1514: 
1515:         TRY
1516:             *-- "Ordem :"
1517:             THIS.AddObject("lbl_4c_Label3", "Label")
1518:             WITH THIS.lbl_4c_Label3
1519:                 .Top       = 262
1520:                 .Left      = 187
1521:                 .Width     = 41
1522:                 .Height    = 15
1523:                 .AutoSize  = .F.
1524:                 .Alignment = 0
1525:                 .BackStyle = 0
1526:                 .FontName  = "Tahoma"
1527:                 .FontSize  = 8
1528:                 .ForeColor = RGB(90, 90, 90)
1529:                 .Caption   = "Ordem :"
1530:                 .Visible   = .T.
1531:             ENDWITH
1532: 
1533:             *-- Opt_Ordem: 1 = Fornecedor, 2 = Venda, 3 = Lucro, 4 = % S/ Total
1534:             THIS.AddObject("obj_4c_Opt_Ordem", "OptionGroup")
1535:             WITH THIS.obj_4c_Opt_Ordem
1536:                 .ButtonCount = 4
1537:                 .Top         = 257
1538:                 .Left        = 231
1539:                 .Width       = 304
1540:                 .Height      = 25
1541:                 .AutoSize    = .F.
1542:                 .BackStyle   = 0
1543:                 .Value       = 1
1544:                 .ToolTipText = "Ordena" + CHR(231) + CHR(227) + "o do resultado"
1545:                 .Visible     = .T.
1546: 
1547:                 WITH .Buttons(1)
1548:                     .Caption       = "Fornecedor"
1549:                     .Top           = 5
1550:                     .Left          = 5
1551:                     .Width         = 73
1552:                     .Height        = 15
1553:                     .AutoSize      = .F.
1554:                     .BackStyle     = 0
1555:                     .SpecialEffect = 1
1556:                     .Themes        = .F.
1557:                     .FontName      = "Tahoma"
1558:                     .FontSize      = 8
1559:                     .ForeColor     = RGB(90, 90, 90)
1560:                 ENDWITH
1561: 
1562:                 WITH .Buttons(2)
1563:                     .Caption       = "Venda"
1564:                     .Top           = 5
1565:                     .Left          = 98
1566:                     .Width         = 48
1567:                     .Height        = 15
1568:                     .AutoSize      = .F.
1569:                     .BackStyle     = 0
1570:                     .SpecialEffect = 1
1571:                     .Themes        = .F.
1572:                     .FontName      = "Tahoma"
1573:                     .FontSize      = 8
1574:                     .ForeColor     = RGB(90, 90, 90)

*-- Linhas 1609 a 1883:
1609:             THIS.this_cMensagemErro = loc_oErro.Message
1610:             MsgErro(loc_oErro.Message + CHR(13) + ;
1611:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1612:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarOrdenacao")
1613:         ENDTRY
1614:     ENDPROC
1615: 
1616:     *==========================================================================
1617:     * APLICARORDEMTABULACAO
1618:     *
1619:     * Reproduz a ordem de tabulacao que o SCX legado grava. Sem este passe o
1620:     * ciclo do Tab sai na ordem de CRIACAO dos AddObject, que aqui comeca pelos
1621:     * dois botoes - ou seja, o Encerrar cedo demais no ciclo. Nao da erro, nao
1622:     * entra em log e nao aparece em screenshot: so o Tab andando errado.
1623:     *
1624:     * TRES decisoes, todas MEDIDAS no VFP9 em 2026-12-15
1625:     * (automation\medir_tabindex_870.prg e _870b.prg):
1626:     *
1627:     * 1) O passe roda DEPOIS de todos os AddObject, nunca dentro dos blocos
1628:     *    WITH. Aplicando o literal do dump logo apos cada AddObject (que eh o
1629:     *    reflexo natural do migrador), o VFP limita cada valor ao numero de
1630:     *    irmaos que existem NAQUELE instante e o resultado sai deformado -
1631:     *    medido: Cancela, com literal 23 e criado como 2o objeto, caiu para a
1632:     *    3a posicao do ciclo, entre getCdEmpresa e getCmoeda. Com o passe
1633:     *    depois de tudo, em ordem ASCENDENTE, os 23 literais do dump pousaram
1634:     *    EXATAMENTE nos proprios valores (1..23).
1635:     *
1636:     * 2) Numera so os FOCALIZAVEIS. Label tem TabIndex mas nao tem TabStop:
1637:     *    nao recebe foco, entao numera-lo eh inerte e ainda embaralha a
1638:     *    sequencia dos controles que de fato param o Tab. Container e Shape
1639:     *    ficam de fora pelo mesmo motivo (Shape nem tem a propriedade -
1640:     *    medido: PEMSTATUS devolve .F.).
1641:     *
1642:     * 3) Usa CONTADOR PROPRIO e sequencial, nao o literal do dump. Valor FORA
1643:     *    da faixa 1..<numero de controles que tem a propriedade> eh DESCARTADO
1644:     *    em silencio: com os 15 focalizaveis desta tela o literal 22/23 dos botoes
1645:     *    nao caberia e eles voltariam ao ordinal de criacao - exatamente o
1646:     *    defeito que este metodo existe para evitar. O contador preserva a
1647:     *    ordem RELATIVA do dump, que eh o que o usuario percebe, e absorveu
1648:     *    sozinho os seis campos de produto e o Opt_Ordem que a Fase 6
1649:     *    acrescentou no MEIO da sequencia - os botoes continuam no fim.
1650:     *
1651:     * O guard eh PEMSTATUS(<controle>, "TabIndex", 5) no CONTROLE, nao
1652:     * PEMSTATUS(THIS, "<nome>", 5): o segundo so diz que o membro existe no
1653:     * form e deixaria o laco quebrar num objeto sem a propriedade.
1654:     *
1655:     * PUBLIC: o harness de teste exercita metodos do form de fora da classe.
1656:     *==========================================================================
1657:     PROCEDURE AplicarOrdemTabulacao()
1658:         LOCAL ARRAY loc_aFoco[15]
1659:         LOCAL loc_nI, loc_nSeq, loc_oCtl, loc_oErro
1660: 
1661:         *-- Ordem RELATIVA do dump, lida dos TabIndex literais:
1662:         *--   getDatai 2 < getDataf 4 < getCdEmpresa 6 < getDsEmpresa 7 <
1663:         *--   getCmoeda 9 < getDmoeda 10 < get_cd_ggrupo 12 < get_ds_ggrupo 13 <
1664:         *--   get_grupo 15 < get_grupo_desc 16 < get_cd_sgrupo 18 <
1665:         *--   get_ds_sgrupo 19 < Opt_Ordem 21 < Processa 22 < Cancela 23
1666:         loc_aFoco[ 1] = "txt_4c_Datai"
1667:         loc_aFoco[ 2] = "txt_4c_Dataf"
1668:         loc_aFoco[ 3] = "txt_4c_CdEmpresa"
1669:         loc_aFoco[ 4] = "txt_4c_DsEmpresa"
1670:         loc_aFoco[ 5] = "txt_4c_Cmoeda"
1671:         loc_aFoco[ 6] = "txt_4c_Dmoeda"
1672:         loc_aFoco[ 7] = "txt_4c__cd_ggrupo"
1673:         loc_aFoco[ 8] = "txt_4c__ds_ggrupo"
1674:         loc_aFoco[ 9] = "txt_4c__grupo"
1675:         loc_aFoco[10] = "txt_4c__grupo_desc"
1676:         loc_aFoco[11] = "txt_4c__cd_sgrupo"
1677:         loc_aFoco[12] = "txt_4c__ds_sgrupo"
1678:         loc_aFoco[13] = "obj_4c_Opt_Ordem"
1679:         loc_aFoco[14] = "cmd_4c_Processa"
1680:         loc_aFoco[15] = "cmd_4c_Cancela"
1681: 
1682:         TRY
1683:             loc_nSeq = 0
1684: 
1685:             FOR loc_nI = 1 TO ALEN(loc_aFoco)
1686:                 IF !PEMSTATUS(THIS, loc_aFoco[loc_nI], 5)
1687:                     LOOP
1688:                 ENDIF
1689: 
1690:                 loc_oCtl = EVALUATE("THIS." + loc_aFoco[loc_nI])
1691: 
1692:                 IF VARTYPE(loc_oCtl) = "O" AND PEMSTATUS(loc_oCtl, "TabIndex", 5)
1693:                     loc_nSeq        = loc_nSeq + 1
1694:                     loc_oCtl.TabIndex = loc_nSeq
1695:                 ENDIF
1696:             ENDFOR
1697: 
1698:         CATCH TO loc_oErro
1699:             THIS.this_cMensagemErro = loc_oErro.Message
1700:             MsgErro(loc_oErro.Message + CHR(13) + ;
1701:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1702:                 "Procedure: " + loc_oErro.Procedure, "Erro em AplicarOrdemTabulacao")
1703:         ENDTRY
1704:     ENDPROC
1705: 
1706:     *==========================================================================
1707:     * SINCRONIZARDATAFINAL
1708:     *
1709:     * Porte do "SIGRELPF.getDatai.Valid":
1710:     *     ThisForm.getDataf.Value = Iif(This.Value > ThisForm.getDataf.Value, ;
1711:     *                                   This.Value, ThisForm.getDataf.Value)
1712:     *
1713:     * Ou seja: ao sair da data inicial, empurra a data final para a frente se
1714:     * ela tiver ficado para tras. Eh o que evita que o usuario caia na guarda
1715:     * "Data Final Menor Que a Inicial!!!" de BtnProcessaClick so por ter
1716:     * avancado o inicio do periodo.
1717:     *
1718:     * Ligado a "LostFocus", nao a "Valid": BINDEVENT em "Valid" nao dispara de
1719:     * forma confiavel em TextBox, e o legado valida justamente ao SAIR do campo.
1720:     * LostFocus eh seguro aqui porque o corpo nao faz SQL, nao chama SetFocus e
1721:     * nao abre dialogo - so atribui .Value ao OUTRO campo, o que nao redispara
1722:     * este evento (nada de recursao). Por isso tambem nao precisa de guarda de
1723:     * reentrancia, ao contrario dos lookups.
1724:     *
1725:     * Os parametros do KeyPress NAO sao declarados: LostFocus nao passa nenhum.
1726:     *
1727:     * O nome diz a ACAO, nao o objeto do legado, que eh a convencao do projeto.
1728:     *
1729:     * PUBLIC: BINDEVENT so dispara delegate PUBLIC - PROTECTED falha em
1730:     * silencio (regra #3).
1731:     *==========================================================================
1732:     PROCEDURE SincronizarDataFinal()
1733:         LOCAL loc_oErro
1734: 
1735:         TRY
1736:             IF VARTYPE(THIS.txt_4c_Datai.Value) = "D" AND ;
1737:                VARTYPE(THIS.txt_4c_Dataf.Value) = "D" AND ;
1738:                THIS.txt_4c_Datai.Value > THIS.txt_4c_Dataf.Value
1739: 
1740:                 THIS.txt_4c_Dataf.Value = THIS.txt_4c_Datai.Value
1741:                 THIS.txt_4c_Dataf.Refresh()
1742:             ENDIF
1743: 
1744:         CATCH TO loc_oErro
1745:             THIS.this_cMensagemErro = loc_oErro.Message
1746:             MsgErro(loc_oErro.Message + CHR(13) + ;
1747:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1748:                 "Procedure: " + loc_oErro.Procedure, "Erro em SincronizarDataFinal")
1749:         ENDTRY
1750:     ENDPROC
1751: 
1752:     *==========================================================================
1753:     * APLICARREGRASDEPENDENCIA
1754:     *
1755:     * Porte dos CINCO "PROCEDURE When" do dump, que sao todos a mesma regra:
1756:     *     getDsEmpresa.When   -> Return Empty(ThisForm.getCdEmpresa.Value)
1757:     *     getDmoeda.When      -> Return Empty(ThisForm.getCmoeda.Value)
1758:     *     get_ds_ggrupo.When  -> Return(Empty(Thisform.get_cd_ggrupo.Value))
1759:     *     get_grupo_desc.When -> Return Empty(ThisForm.get_grupo.Value)
1760:     *     get_ds_sgrupo.When  -> Return(Empty(ThisForm.Get_cd_sgrupo.Value))
1761:     *
1762:     * Ou seja: o campo de DESCRICAO so aceita digitacao enquanto o campo de
1763:     * CODIGO do mesmo par esta vazio. Preenchido o codigo (na mao ou pelo
1764:     * picker), a descricao ja esta resolvida e nao ha mais o que buscar por ela.
1765:     *
1766:     * POR QUE .Enabled E NAO UM DELEGATE DE "When": BINDEVENT DESCARTA o
1767:     * retorno do delegate, entao um handler ligado a "When" roda mas NAO
1768:     * bloqueia a entrada no campo - o gate seria puramente decorativo. O
1769:     * equivalente real em runtime eh Enabled = .F., que eh o que impede o foco,
1770:     * exatamente como o When do legado faz.
1771:     *
1772:     * REGRA DE DEPENDENCIA EM METODO PUBLIC UNICO (regra #45): este eh o funil
1773:     * - chamado no fim da montagem visual (ConfigurarPageFrame) e no fim de
1774:     * CADA handler Validar*, que eh quando o codigo pode ter mudado. Sem a
1775:     * chamada nos handlers, escolher um codigo pelo picker deixaria a descricao
1776:     * habilitada e o usuario poderia reabrir a busca por ela em cima de um par
1777:     * ja resolvido.
1778:     *
1779:     * Nao ha risco de o campo perder o foco no meio da digitacao: os handlers
1780:     * rodam em LostFocus, quando o foco JA saiu do controle.
1781:     *
1782:     * PUBLIC: o harness de teste exercita metodos do form de fora da classe.
1783:     *==========================================================================
1784:     PROCEDURE AplicarRegrasDependencia()
1785:         LOCAL loc_oErro
1786: 
1787:         TRY
1788:             THIS.txt_4c_DsEmpresa.Enabled   = EMPTY(THIS.txt_4c_CdEmpresa.Value)
1789:             THIS.txt_4c_Dmoeda.Enabled      = EMPTY(THIS.txt_4c_Cmoeda.Value)
1790:             THIS.txt_4c__ds_ggrupo.Enabled  = EMPTY(THIS.txt_4c__cd_ggrupo.Value)
1791:             THIS.txt_4c__grupo_desc.Enabled = EMPTY(THIS.txt_4c__grupo.Value)
1792:             THIS.txt_4c__ds_sgrupo.Enabled  = EMPTY(THIS.txt_4c__cd_sgrupo.Value)
1793: 
1794:         CATCH TO loc_oErro
1795:             THIS.this_cMensagemErro = loc_oErro.Message
1796:             MsgErro(loc_oErro.Message + CHR(13) + ;
1797:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1798:                 "Procedure: " + loc_oErro.Procedure, "Erro em AplicarRegrasDependencia")
1799:         ENDTRY
1800:     ENDPROC
1801: 
1802:     *==========================================================================
1803:     * RESOLVERLOOKUP
1804:     *
1805:     * Funil de BAIXO NIVEL dos cinco lookups da tela. Reproduz, uma unica vez,
1806:     * a coreografia que o legado repete em dez "PROCEDURE Valid":
1807:     *
1808:     *     loLista = CreateObject("fwBuscaExt", conn, <tabela>, <cursor>,
1809:     *                            <campo>, This.Value, <titulo>, .T.)
1810:     *     If Not loLista.plAchouRegistro        && nao resolveu sozinho
1811:     *         loLista.mAddColuna(<pesquisado>, "", <cabecalho>)
1812:     *         loLista.mAddColuna(<o outro>,    "", <cabecalho>)
1813:     *         loLista.Show()
1814:     *     EndIf
1815:     *     If LastKey() <> 27 And Used(<cursor>)
1816:     *         <cod>.Value  = Evaluate(<cursor>.<campo cod>)
1817:     *         <desc>.Value = Evaluate(<cursor>.<campo desc>)
1818:     *     Else
1819:     *         <cod>.Value  = []
1820:     *         <desc>.Value = []
1821:     *     EndIf
1822:     *
1823:     * Um funil so, e nao cinco copias, porque a parte fragil (cursor, SQL,
1824:     * contrato do picker) eh identica nos cinco, e divergencia entre copias eh
1825:     * justamente o que a regra #44 manda evitar - o que MUDA de um lookup para
1826:     * outro (tabela, colunas, cabecalhos, titulo) entra por parametro.
1827:     *
1828:     * MAPEAMENTO DO fwBuscaExt PARA O FormBuscaAuxiliar DO PROJETO - Pattern A
1829:     * (regra "FormBuscaAuxiliar Pattern B PROIBIDO"): o cursor eh populado AQUI
1830:     * por SQLEXEC e so depois entregue ao picker por DefinirCursor + Mostrar().
1831:     * O Pattern B (CREATEOBJECT com os 7 parametros, que eh a traducao literal
1832:     * do fwBuscaExt) abriria o picker VAZIO quando nem o "=" nem o "LIKE"
1833:     * internos casassem.
1834:     *
1835:     * As tres consultas reproduzem o que o fwBuscaExt faz por dentro:
1836:     *   1) "= valor"      -> eh o plAchouRegistro do legado. UMA linha resolve o
1837:     *                        par sem abrir dialogo nenhum, que eh o que o
1838:     *                        usuario espera ao digitar o codigo inteiro.
1839:     *   2) "LIKE valor%"  -> o universo filtrado pelo prefixo digitado.
1840:     *   3) sem WHERE      -> fallback quando o prefixo nao casa nada. SEM ele o
1841:     *                        picker abriria vazio e o usuario ficaria sem saida.
1842:     *
1843:     * NENHUM MsgAviso DE "NAO ENCONTRADO" (regra #50): quem da o retorno visual
1844:     * eh o proprio picker, e avisar antes dele so acrescenta um modal a
1845:     * dispensar. O valor digitado tambem NAO eh apagado aqui - quem decide
1846:     * apagar eh o chamador, e so no caminho em que o legado apaga (desistencia).
1847:     *
1848:     * CABECALHO E ORDEM DAS COLUNAS: DefinirCursor monta duas colunas usando o
1849:     * NOME da coluna como cabecalho; o legado declara cabecalhos de verdade
1850:     * ("Codigo" / "Descricao") e poe a coluna PESQUISADA em primeiro. Por isso
1851:     * a lista eh refeita logo apos o DefinirCursor - o primeiro mAddColuna
1852:     * depende de par_cCampoBusca, igual ao legado. A mascara do legado
1853:     * (os "XXXXXXXXXX" do sub-grupo) nao eh repassada porque eh inerte neste
1854:     * picker: quem dimensiona a coluna eh a largura declarada, e nenhum dos dez
1855:     * mAddColuna do dump declara largura.
1856:     *
1857:     * O SELECT lista os nomes REAIS das colunas, sem alias: Mostrar() le o
1858:     * cursor por EVALUATE(<campo>) usando o que DefinirCursor recebeu, entao o
1859:     * nome tem de existir no cursor exatamente como declarado.
1860:     *
1861:     * O cursor eh fechado com USE IN antes de cada SQLEXEC e no fim - USE IN
1862:     * fecha o alias mesmo com buffer sujo, e TABLEREVERT sem buffering
1863:     * ESTOURARIA erro 1586 (regra #52).
1864:     *
1865:     * O gate de ambiente fica ANTES do TRY, e o RETURN dele tambem (regra #1):
1866:     * sem conexao - harness de teste, validacao de UI - nao ha consulta a
1867:     * fazer, e disparar SQLEXEC com handle invalido levanta excecao.
1868:     *
1869:     * Retorna .T. SO quando o par ficou resolvido (match exato ou escolha no
1870:     * picker). Desistencia, universo vazio e ausencia de conexao devolvem .F.,
1871:     * e eh o chamador que decide o que fazer com isso.
1872:     *==========================================================================
1873:     PROTECTED FUNCTION ResolverLookup(par_cTabela, par_cCampoCod, par_cCampoDesc, ;
1874:             par_cCampoBusca, par_cValor, par_cTitulo, par_cCursor, ;
1875:             par_oTxtCod, par_oTxtDesc, par_cCapCod, par_cCapDesc, ;
1876:             par_cCampoExtra, par_cCapExtra)
1877: 
1878:         LOCAL loc_lResolvido, loc_cValor, loc_cSelect, loc_cSQL, loc_nResultado
1879:         LOCAL loc_oBusca, loc_lTemExtra, loc_lBuscaPelaDesc, loc_oErro
1880: 
1881:         loc_lResolvido = .F.
1882: 
1883:         IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;

*-- Linhas 1930 a 2544:
1930:                         CapturarErroSQL(), par_cTitulo)
1931:                 ELSE
1932:                     IF USED(par_cCursor) AND RECCOUNT(par_cCursor) > 0
1933:                         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1934: 
1935:                         IF VARTYPE(loc_oBusca) = "O"
1936:                             loc_oBusca.DefinirCursor(par_cCursor, par_cCampoCod, ;
1937:                                 par_cCampoDesc, par_cTitulo)
1938: 
1939:                             *-- Refaz a lista de colunas com os cabecalhos do
1940:                             *-- legado e a coluna PESQUISADA em primeiro
1941:                             loc_oBusca.this_nColunas = 0
1942:                             IF loc_lBuscaPelaDesc
1943:                                 loc_oBusca.mAddColuna(par_cCampoDesc, "", par_cCapDesc)
1944:                                 loc_oBusca.mAddColuna(par_cCampoCod,  "", par_cCapCod)
1945:                             ELSE
1946:                                 loc_oBusca.mAddColuna(par_cCampoCod,  "", par_cCapCod)
1947:                                 loc_oBusca.mAddColuna(par_cCampoDesc, "", par_cCapDesc)
1948:                             ENDIF
1949:                             IF loc_lTemExtra
1950:                                 loc_oBusca.mAddColuna(par_cCampoExtra, "", par_cCapExtra)
1951:                             ENDIF
1952: 
1953:                             IF loc_oBusca.Mostrar()
1954:                                 par_oTxtCod.Value  = ALLTRIM(loc_oBusca.cCodigoSelecionado)
1955:                                 par_oTxtDesc.Value = ALLTRIM(loc_oBusca.cDescricaoSelecionada)
1956:                                 loc_lResolvido     = .T.
1957:                             ENDIF
1958:                         ENDIF
1959:                     ENDIF
1960:                 ENDIF
1961:             ENDIF
1962: 
1963:             IF USED(par_cCursor)
1964:                 USE IN SELECT(par_cCursor)
1965:             ENDIF
1966: 
1967:         CATCH TO loc_oErro
1968:             loc_lResolvido          = .F.
1969:             THIS.this_cMensagemErro = loc_oErro.Message
1970:             IF USED(par_cCursor)
1971:                 USE IN SELECT(par_cCursor)
1972:             ENDIF
1973:             MsgErro(loc_oErro.Message + CHR(13) + ;
1974:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1975:                 "Procedure: " + loc_oErro.Procedure, "Erro em ResolverLookup")
1976:         ENDTRY
1977: 
1978:         RETURN loc_lResolvido
1979:     ENDFUNC
1980: 
1981:     *==========================================================================
1982:     * LOOKUPS - COMO OS DEZ "Valid" DO LEGADO VIRARAM CINCO PARES AQUI
1983:     *
1984:     * O dump tem dez "PROCEDURE Valid" com picker, dois por par de campos
1985:     * (codigo e descricao), e os dois do mesmo par abrem a MESMA busca mudando
1986:     * so a coluna pesquisada. Por isso cada par vira tres metodos:
1987:     *
1988:     *   Validar<X>Codigo  / Validar<X>Descricao  - os dois handlers, finos
1989:     *   AbrirBusca<X>(par_cCampoBusca)           - o funil do par
1990:     *
1991:     * EVENTO: "LostFocus", nunca "KeyPress" (regra #47). O legado valida no
1992:     * Valid, isto eh ao SAIR do campo; ligar em KeyPress um handler que abre
1993:     * picker so por o campo nao estar vazio faria o dialogo subir a CADA TECLA
1994:     * e o usuario nunca terminaria de digitar o codigo. Os handlers NAO
1995:     * declaram (par_nKeyCode, par_nShiftAltCtrl): LostFocus nao passa parametro.
1996:     *
1997:     * NOME PELA ACAO, nao pelo objeto do legado - convencao do projeto.
1998:     *
1999:     * GUARDA DE REENTRANCIA (regras #37/#47): o picker eh MODAL, tira o foco do
2000:     * campo e o devolve, o que REDISPARA o LostFocus - sem guarda o segundo
2001:     * dialogo empilha em cima do primeiro. A flag this_lEmLookup eh ligada no
2002:     * HANDLER, que eh fino de proposito: o unico RETURN dele esta ANTES de
2003:     * qualquer atribuicao a flag, entao nao existe caminho que a deixe presa em
2004:     * .T. (o corpo, que tem IF/ELSE e TRY/CATCH, vive no funil). A restauracao
2005:     * eh save/restore, e nao clear fixo, para o funil poder ser chamado de
2006:     * dentro de outro caminho ja guardado sem liberar a flag cedo demais.
2007:     *
2008:     * O FUNIL EH PUBLIC: alem dos dois handlers, ele eh a porta para um
2009:     * eventual atalho de teclado (F3/F4) e para o harness de teste.
2010:     *
2011:     * QUEM APAGA O QUE: o legado limpa o PAR INTEIRO em dois casos - campo
2012:     * digitado vazio e desistencia (ESC no picker) - e eh so isso que se
2013:     * reproduz. Universo vazio NAO apaga nada e NAO exibe aviso (regra #50).
2014:     *==========================================================================
2015: 
2016:     *--------------------------------------------------------------------------
2017:     * EMPRESA - legado: getCdEmpresa.Valid / getDsEmpresa.Valid
2018:     *     =fAcessoEmpresa(Usuar, [C], This.Value, GetCdEmpresa, GetDsEmpresa, poDataMgr)
2019:     *     =fAcessoEmpresa(Usuar, [D], This.Value, GetCdEmpresa, GetDsEmpresa, poDataMgr)
2020:     *
2021:     * fAcessoEmpresa NAO foi portada (regra #27) e o modo LOOKUP dela (5
2022:     * argumentos, que preenche os dois TextBox) tem substituicao canonica
2023:     * definida no CLAUDE.md: bloco FormBuscaAuxiliar sobre SigCdEmp, com chave
2024:     * Cemps no modo [C] e Razas no modo [D], titulo "Selecao de Empresa".
2025:     *
2026:     * A funcao legada tambem RECUSA empresa a que o usuario nao tem acesso, e
2027:     * essa metade eh reproduzida por VerificarAcessoEmpresa() (utils, le
2028:     * SigCdAcE) aplicada ao codigo que ficou no campo. Ela devolve .T. quando o
2029:     * usuario nao tem NENHUMA linha de restricao em SigCdAcE, entao so bloqueia
2030:     * onde o legado tambem bloquearia.
2031:     *
2032:     * SigCdEmp.Cemps char(3) / SigCdEmp.Razas char(40) - conferido no schema.
2033:     *--------------------------------------------------------------------------
2034:     PROCEDURE ValidarCdEmpresa()
2035:         LOCAL loc_lEmLookupAnt, loc_cValor
2036: 
2037:         IF THIS.this_lEmLookup
2038:             RETURN
2039:         ENDIF
2040: 
2041:         loc_cValor = THIS.txt_4c_CdEmpresa.Value
2042:         IF loc_cValor == THIS.this_cUltimoValidarCdEmpresaValidado
2043:             RETURN
2044:         ENDIF
2045: 
2046:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2047:         THIS.this_lEmLookup = .T.
2048:         THIS.AbrirBuscaEmpresa("cemps")
2049:         THIS.this_lEmLookup = loc_lEmLookupAnt
2050: 
2051:         THIS.this_cUltimoValidarCdEmpresaValidado = THIS.txt_4c_CdEmpresa.Value
2052:     ENDPROC
2053: 
2054:     PROCEDURE ValidarDsEmpresa()
2055:         LOCAL loc_lEmLookupAnt, loc_cValor
2056: 
2057:         IF THIS.this_lEmLookup
2058:             RETURN
2059:         ENDIF
2060: 
2061:         loc_cValor = THIS.txt_4c_DsEmpresa.Value
2062:         IF loc_cValor == THIS.this_cUltimoValidarDsEmpresaValidado
2063:             RETURN
2064:         ENDIF
2065: 
2066:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2067:         THIS.this_lEmLookup = .T.
2068:         THIS.AbrirBuscaEmpresa("razas")
2069:         THIS.this_lEmLookup = loc_lEmLookupAnt
2070: 
2071:         THIS.this_cUltimoValidarDsEmpresaValidado = THIS.txt_4c_DsEmpresa.Value
2072:     ENDPROC
2073: 
2074:     PROCEDURE AbrirBuscaEmpresa(par_cCampoBusca)
2075:         LOCAL loc_cCampo, loc_cValor, loc_cCodigo, loc_oErro
2076: 
2077:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
2078:             ALLTRIM(par_cCampoBusca), "cemps")
2079: 
2080:         TRY
2081:             loc_cValor = IIF(UPPER(loc_cCampo) == "RAZAS", ;
2082:                 THIS.txt_4c_DsEmpresa.Value, THIS.txt_4c_CdEmpresa.Value)
2083: 
2084:             IF EMPTY(loc_cValor)
2085:                 THIS.txt_4c_CdEmpresa.Value = ""
2086:                 THIS.txt_4c_DsEmpresa.Value = ""
2087:             ELSE
2088:                 IF THIS.ResolverLookup("SigCdEmp", "cemps", "razas", loc_cCampo, ;
2089:                         loc_cValor, "Sele" + CHR(231) + CHR(227) + "o de Empresa", ;
2090:                         "cursor_4c_BuscaEmpresa", ;
2091:                         THIS.txt_4c_CdEmpresa, THIS.txt_4c_DsEmpresa, ;
2092:                         "C" + CHR(243) + "digo", "Raz" + CHR(227) + "o Social")
2093: 
2094:                     *-- metade "acesso" da fAcessoEmpresa (regra #27)
2095:                     loc_cCodigo = ALLTRIM(THIS.txt_4c_CdEmpresa.Value)
2096: 
2097:                     IF !EMPTY(loc_cCodigo) AND ;
2098:                             !VerificarAcessoEmpresa(gc_4c_UsuarioLogado, loc_cCodigo)
2099:                         MsgAviso("Usu" + CHR(225) + "rio sem acesso " + CHR(224) + ;
2100:                             " empresa " + loc_cCodigo + "!!!", ;
2101:                             "Sele" + CHR(231) + CHR(227) + "o de Empresa")
2102:                         THIS.txt_4c_CdEmpresa.Value = ""
2103:                         THIS.txt_4c_DsEmpresa.Value = ""
2104:                     ENDIF
2105:                 ELSE
2106:                     THIS.txt_4c_CdEmpresa.Value = ""
2107:                     THIS.txt_4c_DsEmpresa.Value = ""
2108:                 ENDIF
2109:             ENDIF
2110: 
2111:             THIS.txt_4c_CdEmpresa.Refresh()
2112:             THIS.txt_4c_DsEmpresa.Refresh()
2113:             THIS.AplicarRegrasDependencia()
2114: 
2115:         CATCH TO loc_oErro
2116:             THIS.this_cMensagemErro = loc_oErro.Message
2117:             MsgErro(loc_oErro.Message + CHR(13) + ;
2118:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2119:                 "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaEmpresa")
2120:         ENDTRY
2121:     ENDPROC
2122: 
2123:     *--------------------------------------------------------------------------
2124:     * MOEDA - legado: getCmoeda.Valid / getDmoeda.Valid
2125:     *     loLista = CreateObject("fwBuscaExt", conn, "SigCdMoe", "crListaRemota",
2126:     *                            "CMoes"|"DMoes", This.Value, "Selecao", .t.)
2127:     *     mAddColuna(<pesquisado>) + mAddColuna(<o outro>) + Show()
2128:     *     getCmoeda.Value = crListaRemota.Cmoes
2129:     *     getDmoeda.Value = crListaRemota.Dmoes   (ou [] nos dois, se vazio)
2130:     *
2131:     * Esta eh a UNICA moeda obrigatoria da tela: BtnProcessaClick recusa o
2132:     * processamento com "Moeda Invalida!!!" se txt_4c_Cmoeda ficar vazio.
2133:     *
2134:     * SigCdMoe.cmoes char(3) / SigCdMoe.dmoes char(15) - conferido no schema.
2135:     *--------------------------------------------------------------------------
2136:     PROCEDURE ValidarCdMoeda()
2137:         LOCAL loc_lEmLookupAnt, loc_cValor
2138: 
2139:         IF THIS.this_lEmLookup
2140:             RETURN
2141:         ENDIF
2142: 
2143:         loc_cValor = THIS.txt_4c_Cmoeda.Value
2144:         IF loc_cValor == THIS.this_cUltimoValidarCdMoedaValidado
2145:             RETURN
2146:         ENDIF
2147: 
2148:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2149:         THIS.this_lEmLookup = .T.
2150:         THIS.AbrirBuscaMoeda("cmoes")
2151:         THIS.this_lEmLookup = loc_lEmLookupAnt
2152: 
2153:         THIS.this_cUltimoValidarCdMoedaValidado = THIS.txt_4c_Cmoeda.Value
2154:     ENDPROC
2155: 
2156:     PROCEDURE ValidarDsMoeda()
2157:         LOCAL loc_lEmLookupAnt, loc_cValor
2158: 
2159:         IF THIS.this_lEmLookup
2160:             RETURN
2161:         ENDIF
2162: 
2163:         loc_cValor = THIS.txt_4c_Dmoeda.Value
2164:         IF loc_cValor == THIS.this_cUltimoValidarDsMoedaValidado
2165:             RETURN
2166:         ENDIF
2167: 
2168:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2169:         THIS.this_lEmLookup = .T.
2170:         THIS.AbrirBuscaMoeda("dmoes")
2171:         THIS.this_lEmLookup = loc_lEmLookupAnt
2172: 
2173:         THIS.this_cUltimoValidarDsMoedaValidado = THIS.txt_4c_Dmoeda.Value
2174:     ENDPROC
2175: 
2176:     PROCEDURE AbrirBuscaMoeda(par_cCampoBusca)
2177:         LOCAL loc_cCampo, loc_cValor, loc_oErro
2178: 
2179:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
2180:             ALLTRIM(par_cCampoBusca), "cmoes")
2181: 
2182:         TRY
2183:             loc_cValor = IIF(UPPER(loc_cCampo) == "DMOES", ;
2184:                 THIS.txt_4c_Dmoeda.Value, THIS.txt_4c_Cmoeda.Value)
2185: 
2186:             IF EMPTY(loc_cValor)
2187:                 THIS.txt_4c_Cmoeda.Value = ""
2188:                 THIS.txt_4c_Dmoeda.Value = ""
2189:             ELSE
2190:                 IF !THIS.ResolverLookup("SigCdMoe", "cmoes", "dmoes", loc_cCampo, ;
2191:                         loc_cValor, "Sele" + CHR(231) + CHR(227) + "o", ;
2192:                         "cursor_4c_BuscaMoeda", ;
2193:                         THIS.txt_4c_Cmoeda, THIS.txt_4c_Dmoeda, ;
2194:                         "C" + CHR(243) + "digo", ;
2195:                         "Descri" + CHR(231) + CHR(227) + "o")
2196:                     THIS.txt_4c_Cmoeda.Value = ""
2197:                     THIS.txt_4c_Dmoeda.Value = ""
2198:                 ENDIF
2199:             ENDIF
2200: 
2201:             THIS.txt_4c_Cmoeda.Refresh()
2202:             THIS.txt_4c_Dmoeda.Refresh()
2203:             THIS.AplicarRegrasDependencia()
2204: 
2205:         CATCH TO loc_oErro
2206:             THIS.this_cMensagemErro = loc_oErro.Message
2207:             MsgErro(loc_oErro.Message + CHR(13) + ;
2208:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2209:                 "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaMoeda")
2210:         ENDTRY
2211:     ENDPROC
2212: 
2213:     *--------------------------------------------------------------------------
2214:     * GRANDE GRUPO - legado: get_cd_ggrupo.Valid / get_ds_ggrupo.Valid
2215:     *     loLista = CreateObject("fwBuscaExt", conn, "SigCdGpr", "TmpGGrupo",
2216:     *                            "codigos"|"descs", This.Value, "Grande Grupo", .T.)
2217:     *     mAddColuna(<pesquisado>) + mAddColuna(<o outro>) + Show()
2218:     *     If LastKey() <> 27 And Used("TmpGGrupo") -> preenche o par
2219:     *     Else                                     -> limpa o par
2220:     *     Refresh nos dois + Use In TmpGGrupo
2221:     *
2222:     * SigCdGpr.codigos char(3) / SigCdGpr.descs char(40) - conferido no schema.
2223:     * NAO confundir com SigCdGcr, cuja descricao eh "descrs" (com R).
2224:     *--------------------------------------------------------------------------
2225:     PROCEDURE ValidarCdGrandeGrupo()
2226:         LOCAL loc_lEmLookupAnt, loc_cValor
2227: 
2228:         IF THIS.this_lEmLookup
2229:             RETURN
2230:         ENDIF
2231: 
2232:         loc_cValor = THIS.txt_4c__cd_ggrupo.Value
2233:         IF loc_cValor == THIS.this_cUltimoValidarCdGrandeGrupoValidado
2234:             RETURN
2235:         ENDIF
2236: 
2237:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2238:         THIS.this_lEmLookup = .T.
2239:         THIS.AbrirBuscaGrandeGrupo("codigos")
2240:         THIS.this_lEmLookup = loc_lEmLookupAnt
2241: 
2242:         THIS.this_cUltimoValidarCdGrandeGrupoValidado = THIS.txt_4c__cd_ggrupo.Value
2243:     ENDPROC
2244: 
2245:     PROCEDURE ValidarDsGrandeGrupo()
2246:         LOCAL loc_lEmLookupAnt, loc_cValor
2247: 
2248:         IF THIS.this_lEmLookup
2249:             RETURN
2250:         ENDIF
2251: 
2252:         loc_cValor = THIS.txt_4c__ds_ggrupo.Value
2253:         IF loc_cValor == THIS.this_cUltimoValidarDsGrandeGrupoValidado
2254:             RETURN
2255:         ENDIF
2256: 
2257:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2258:         THIS.this_lEmLookup = .T.
2259:         THIS.AbrirBuscaGrandeGrupo("descs")
2260:         THIS.this_lEmLookup = loc_lEmLookupAnt
2261: 
2262:         THIS.this_cUltimoValidarDsGrandeGrupoValidado = THIS.txt_4c__ds_ggrupo.Value
2263:     ENDPROC
2264: 
2265:     PROCEDURE AbrirBuscaGrandeGrupo(par_cCampoBusca)
2266:         LOCAL loc_cCampo, loc_cValor, loc_oErro
2267: 
2268:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
2269:             ALLTRIM(par_cCampoBusca), "codigos")
2270: 
2271:         TRY
2272:             loc_cValor = IIF(UPPER(loc_cCampo) == "DESCS", ;
2273:                 THIS.txt_4c__ds_ggrupo.Value, THIS.txt_4c__cd_ggrupo.Value)
2274: 
2275:             IF EMPTY(loc_cValor)
2276:                 THIS.txt_4c__cd_ggrupo.Value = ""
2277:                 THIS.txt_4c__ds_ggrupo.Value = ""
2278:             ELSE
2279:                 IF !THIS.ResolverLookup("SigCdGpr", "codigos", "descs", loc_cCampo, ;
2280:                         loc_cValor, "Grande Grupo", "cursor_4c_BuscaGGrupo", ;
2281:                         THIS.txt_4c__cd_ggrupo, THIS.txt_4c__ds_ggrupo, ;
2282:                         "C" + CHR(243) + "digo", ;
2283:                         "Descri" + CHR(231) + CHR(227) + "o")
2284:                     THIS.txt_4c__cd_ggrupo.Value = ""
2285:                     THIS.txt_4c__ds_ggrupo.Value = ""
2286:                 ENDIF
2287:             ENDIF
2288: 
2289:             THIS.txt_4c__cd_ggrupo.Refresh()
2290:             THIS.txt_4c__ds_ggrupo.Refresh()
2291:             THIS.AplicarRegrasDependencia()
2292: 
2293:         CATCH TO loc_oErro
2294:             THIS.this_cMensagemErro = loc_oErro.Message
2295:             MsgErro(loc_oErro.Message + CHR(13) + ;
2296:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2297:                 "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaGrandeGrupo")
2298:         ENDTRY
2299:     ENDPROC
2300: 
2301:     *--------------------------------------------------------------------------
2302:     * GRUPO DE PRODUTO - legado: get_grupo.Valid / get_grupo_desc.Valid
2303:     *     loLista = CreateObject("fwBuscaExt", conn, "SigCdGrp", "crListaRemota",
2304:     *                            "CGrus"|"DGrus", This.Value, "Selecao", .T.)
2305:     *     mAddColuna(<pesquisado>) + mAddColuna(<o outro>) + Show()
2306:     *     get_grupo.Value      = crListaRemota.CGrus
2307:     *     get_grupo_desc.Value = crListaRemota.DGrus   (ou [] nos dois, se vazio)
2308:     *
2309:     * SigCdGrp.cgrus char(3) / SigCdGrp.dgrus char(20) - conferido no schema.
2310:     *--------------------------------------------------------------------------
2311:     PROCEDURE ValidarCdGrupo()
2312:         LOCAL loc_lEmLookupAnt, loc_cValor
2313: 
2314:         IF THIS.this_lEmLookup
2315:             RETURN
2316:         ENDIF
2317: 
2318:         loc_cValor = THIS.txt_4c__grupo.Value
2319:         IF loc_cValor == THIS.this_cUltimoValidarCdGrupoValidado
2320:             RETURN
2321:         ENDIF
2322: 
2323:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2324:         THIS.this_lEmLookup = .T.
2325:         THIS.AbrirBuscaGrupo("cgrus")
2326:         THIS.this_lEmLookup = loc_lEmLookupAnt
2327: 
2328:         THIS.this_cUltimoValidarCdGrupoValidado = THIS.txt_4c__grupo.Value
2329:     ENDPROC
2330: 
2331:     PROCEDURE ValidarDsGrupo()
2332:         LOCAL loc_lEmLookupAnt, loc_cValor
2333: 
2334:         IF THIS.this_lEmLookup
2335:             RETURN
2336:         ENDIF
2337: 
2338:         loc_cValor = THIS.txt_4c__grupo_desc.Value
2339:         IF loc_cValor == THIS.this_cUltimoValidarDsGrupoValidado
2340:             RETURN
2341:         ENDIF
2342: 
2343:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2344:         THIS.this_lEmLookup = .T.
2345:         THIS.AbrirBuscaGrupo("dgrus")
2346:         THIS.this_lEmLookup = loc_lEmLookupAnt
2347: 
2348:         THIS.this_cUltimoValidarDsGrupoValidado = THIS.txt_4c__grupo_desc.Value
2349:     ENDPROC
2350: 
2351:     PROCEDURE AbrirBuscaGrupo(par_cCampoBusca)
2352:         LOCAL loc_cCampo, loc_cValor, loc_oErro
2353: 
2354:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
2355:             ALLTRIM(par_cCampoBusca), "cgrus")
2356: 
2357:         TRY
2358:             loc_cValor = IIF(UPPER(loc_cCampo) == "DGRUS", ;
2359:                 THIS.txt_4c__grupo_desc.Value, THIS.txt_4c__grupo.Value)
2360: 
2361:             IF EMPTY(loc_cValor)
2362:                 THIS.txt_4c__grupo.Value      = ""
2363:                 THIS.txt_4c__grupo_desc.Value = ""
2364:             ELSE
2365:                 IF !THIS.ResolverLookup("SigCdGrp", "cgrus", "dgrus", loc_cCampo, ;
2366:                         loc_cValor, "Sele" + CHR(231) + CHR(227) + "o", ;
2367:                         "cursor_4c_BuscaGrupo", ;
2368:                         THIS.txt_4c__grupo, THIS.txt_4c__grupo_desc, ;
2369:                         "C" + CHR(243) + "digo", ;
2370:                         "Descri" + CHR(231) + CHR(227) + "o")
2371:                     THIS.txt_4c__grupo.Value      = ""
2372:                     THIS.txt_4c__grupo_desc.Value = ""
2373:                 ENDIF
2374:             ENDIF
2375: 
2376:             THIS.txt_4c__grupo.Refresh()
2377:             THIS.txt_4c__grupo_desc.Refresh()
2378:             THIS.AplicarRegrasDependencia()
2379: 
2380:         CATCH TO loc_oErro
2381:             THIS.this_cMensagemErro = loc_oErro.Message
2382:             MsgErro(loc_oErro.Message + CHR(13) + ;
2383:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2384:                 "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaGrupo")
2385:         ENDTRY
2386:     ENDPROC
2387: 
2388:     *--------------------------------------------------------------------------
2389:     * SUBGRUPO - legado: get_cd_sgrupo.Valid / get_ds_sgrupo.Valid
2390:     *     loLista = CreateObject("fwBuscaExt", conn, "SigCdPsg", "CrSubGrupo",
2391:     *                            "Codigos"|"Descricaos", This.Value, "Sub-Grupos", .T.)
2392:     *     mAddColuna("Codigos",   "XXXXXXXXXX",           "Sub-Grupo")
2393:     *     mAddColuna("Descricaos","XXXXXXXXXXXXXXXXXXXX", "Descricao")
2394:     *     mAddColuna("CGrus",     "XXXXXXXXXX",           "Grupo")
2395:     *     If LastKey() <> 27 And Used("CrSubGrupo") -> preenche o par
2396:     *     Else                                      -> limpa o par
2397:     *
2398:     * UNICO lookup da tela com TRES colunas: alem do par codigo+descricao, o
2399:     * legado mostra o GRUPO a que o subgrupo pertence, que eh o que permite
2400:     * distinguir subgrupos homonimos de grupos diferentes. Por isso ResolverLookup
2401:     * recebe aqui os dois parametros opcionais de coluna extra - descarta-la
2402:     * deixaria o usuario escolhendo as cegas entre linhas iguais.
2403:     *
2404:     * SigCdPsg.codigos char(6) / SigCdPsg.descricaos char(20) /
2405:     * SigCdPsg.cgrus char(3) - conferido no schema.
2406:     *--------------------------------------------------------------------------
2407:     PROCEDURE ValidarCdSubGrupo()
2408:         LOCAL loc_lEmLookupAnt, loc_cValor
2409: 
2410:         IF THIS.this_lEmLookup
2411:             RETURN
2412:         ENDIF
2413: 
2414:         loc_cValor = THIS.txt_4c__cd_sgrupo.Value
2415:         IF loc_cValor == THIS.this_cUltimoValidarCdSubGrupoValidado
2416:             RETURN
2417:         ENDIF
2418: 
2419:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2420:         THIS.this_lEmLookup = .T.
2421:         THIS.AbrirBuscaSubGrupo("codigos")
2422:         THIS.this_lEmLookup = loc_lEmLookupAnt
2423: 
2424:         THIS.this_cUltimoValidarCdSubGrupoValidado = THIS.txt_4c__cd_sgrupo.Value
2425:     ENDPROC
2426: 
2427:     PROCEDURE ValidarDsSubGrupo()
2428:         LOCAL loc_lEmLookupAnt, loc_cValor
2429: 
2430:         IF THIS.this_lEmLookup
2431:             RETURN
2432:         ENDIF
2433: 
2434:         loc_cValor = THIS.txt_4c__ds_sgrupo.Value
2435:         IF loc_cValor == THIS.this_cUltimoValidarDsSubGrupoValidado
2436:             RETURN
2437:         ENDIF
2438: 
2439:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2440:         THIS.this_lEmLookup = .T.
2441:         THIS.AbrirBuscaSubGrupo("descricaos")
2442:         THIS.this_lEmLookup = loc_lEmLookupAnt
2443: 
2444:         THIS.this_cUltimoValidarDsSubGrupoValidado = THIS.txt_4c__ds_sgrupo.Value
2445:     ENDPROC
2446: 
2447:     PROCEDURE AbrirBuscaSubGrupo(par_cCampoBusca)
2448:         LOCAL loc_cCampo, loc_cValor, loc_oErro
2449: 
2450:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
2451:             ALLTRIM(par_cCampoBusca), "codigos")
2452: 
2453:         TRY
2454:             loc_cValor = IIF(UPPER(loc_cCampo) == "DESCRICAOS", ;
2455:                 THIS.txt_4c__ds_sgrupo.Value, THIS.txt_4c__cd_sgrupo.Value)
2456: 
2457:             IF EMPTY(loc_cValor)
2458:                 THIS.txt_4c__cd_sgrupo.Value = ""
2459:                 THIS.txt_4c__ds_sgrupo.Value = ""
2460:             ELSE
2461:                 IF !THIS.ResolverLookup("SigCdPsg", "codigos", "descricaos", loc_cCampo, ;
2462:                         loc_cValor, "Sub-Grupos", "cursor_4c_BuscaSGrupo", ;
2463:                         THIS.txt_4c__cd_sgrupo, THIS.txt_4c__ds_sgrupo, ;
2464:                         "Sub-Grupo", "Descri" + CHR(231) + CHR(227) + "o", ;
2465:                         "cgrus", "Grupo")
2466:                     THIS.txt_4c__cd_sgrupo.Value = ""
2467:                     THIS.txt_4c__ds_sgrupo.Value = ""
2468:                 ENDIF
2469:             ENDIF
2470: 
2471:             THIS.txt_4c__cd_sgrupo.Refresh()
2472:             THIS.txt_4c__ds_sgrupo.Refresh()
2473:             THIS.AplicarRegrasDependencia()
2474: 
2475:         CATCH TO loc_oErro
2476:             THIS.this_cMensagemErro = loc_oErro.Message
2477:             MsgErro(loc_oErro.Message + CHR(13) + ;
2478:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2479:                 "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaSubGrupo")
2480:         ENDTRY
2481:     ENDPROC
2482: 
2483:     *==========================================================================
2484:     * CONFIGURARAGUARDE
2485:     *
2486:     * Legado: SIGRELPF.cntAguarde (Top 156 / Left 288 / 207x49 /
2487:     * SpecialEffect 0 / BackColor 255,255,255) com os rotulos "Aguarde..." e
2488:     * "Processando Dados..." - o painel FLUTUANTE que o "PROCEDURE
2489:     * processamento" liga antes de montar os cursores e desliga no fim.
2490:     *
2491:     * Nasce Visible = .F., igual ao Init legado (".cntAguarde.Visible = .f.").
2492:     * Quem liga e desliga eh MostrarAguarde(); por isso o nome deste container
2493:     * consta do filtro de TornarControlesVisiveis.
2494:     *
2495:     * Os dois rotulos tem ForeColor 90,90,90 no dump (nao vermelho) - o fundo
2496:     * do container eh BRANCO e OPACO, entao o cinza escuro eh legivel. Label2
2497:     * declara AutoSize = .T. no dump e por isso vai com AutoSize = .F. +
2498:     * Width/Height explicitos (nota 2 do cabecalho).
2499:     *
2500:     * Eh o ULTIMO AddObject desta fase, e tem de continuar sendo o ultimo nas
2501:     * proximas: ele sobrepoe a area dos campos de filtro e precisa desenhar
2502:     * por cima.
2503:     *==========================================================================
2504:     PROTECTED PROCEDURE ConfigurarAguarde()
2505:         LOCAL loc_oCnt, loc_oErro
2506: 
2507:         TRY
2508:             THIS.AddObject("cnt_4c_Aguarde", "Container")
2509:             loc_oCnt = THIS.cnt_4c_Aguarde
2510: 
2511:             WITH loc_oCnt
2512:                 .Top           = 156
2513:                 .Left          = 288
2514:                 .Width         = 207
2515:                 .Height        = 49
2516:                 .SpecialEffect = 0
2517:                 .BackStyle     = 1
2518:                 .BackColor     = RGB(255, 255, 255)
2519:                 .Visible       = .F.
2520:             ENDWITH
2521: 
2522:             *-- "Aguarde..."
2523:             loc_oCnt.AddObject("lbl_4c_Label1", "Label")
2524:             WITH loc_oCnt.lbl_4c_Label1
2525:                 .Top       = 7
2526:                 .Left      = 69
2527:                 .Width     = 68
2528:                 .Height    = 18
2529:                 .AutoSize  = .F.
2530:                 .BackStyle = 0
2531:                 .FontName  = "Tahoma"
2532:                 .FontSize  = 10
2533:                 .FontBold  = .T.
2534:                 .ForeColor = RGB(90, 90, 90)
2535:                 .Caption   = "Aguarde..."
2536:                 .Visible   = .T.
2537:             ENDWITH
2538: 
2539:             *-- "Processando Dados..."
2540:             loc_oCnt.AddObject("lbl_4c_Label2", "Label")
2541:             WITH loc_oCnt.lbl_4c_Label2
2542:                 .Top          = 24
2543:                 .Left         = 24
2544:                 .Width        = 141

*-- Linhas 2559 a 2695:
2559:             THIS.this_cMensagemErro = loc_oErro.Message
2560:             MsgErro(loc_oErro.Message + CHR(13) + ;
2561:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2562:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarAguarde")
2563:         ENDTRY
2564:     ENDPROC
2565: 
2566:     *==========================================================================
2567:     * MOSTRARAGUARDE
2568:     *
2569:     * FUNIL UNICO do ".cntAguarde.Visible = .t./.f." do legado (Init + as duas
2570:     * pontas do "PROCEDURE processamento"). Todo caminho que precise ligar ou
2571:     * desligar o painel passa por aqui, para o estado dele ter uma fonte so.
2572:     *
2573:     * PUBLIC de proposito (regra #3/#51): quem chama eh o handler do botao, de
2574:     * fora desta classe no caso do harness de teste.
2575:     *
2576:     * O parametro eh tratado com PCOUNT() + VARTYPE: chamada sem argumento
2577:     * ESCONDE o painel, que eh o default pretendido.
2578:     *
2579:     * O DOEVENTS eh o que faz o painel efetivamente pintar antes do
2580:     * processamento longo comecar; sem ele o VFP so redesenha ao devolver o
2581:     * controle, ou seja depois que o trabalho ja acabou.
2582:     *==========================================================================
2583:     PROCEDURE MostrarAguarde(par_lMostrar)
2584:         LOCAL loc_lMostrar
2585:         loc_lMostrar = (PCOUNT() >= 1 AND VARTYPE(par_lMostrar) = "L" AND par_lMostrar)
2586: 
2587:         IF PEMSTATUS(THIS, "cnt_4c_Aguarde", 5)
2588:             THIS.cnt_4c_Aguarde.Visible = loc_lMostrar
2589:             THIS.cnt_4c_Aguarde.Refresh()
2590:             DOEVENTS
2591:         ENDIF
2592:     ENDPROC
2593: 
2594:     *==========================================================================
2595:     * BTNPROCESSACLICK
2596:     *
2597:     * Porte do "SIGRELPF.Processa.Click":
2598:     *     If (ThisForm.getDatai.Value > ThisForm.getDataf.Value)
2599:     *         =Messagebox('Data Final Menor Que a Inicial!!!', 16, '')
2600:     *         ThisForm.getDataf.SetFocus
2601:     *         Return 0
2602:     *     EndIf
2603:     *     If Empty(ThisForm.getCmoeda.Value)
2604:     *         =Messagebox('Moeda Invalida!!!', 16, '')
2605:     *         ThisForm.getCmoeda.SetFocus
2606:     *         Return 0
2607:     *     EndIf
2608:     *     =ThisForm.Processamento()
2609:     *
2610:     * As DUAS guardas sao transcritas na ordem do legado, inclusive o SetFocus
2611:     * no campo recusado - o usuario volta direto para o campo que precisa
2612:     * corrigir. O legado usa Messagebox com icone 16 (critico); aqui vai
2613:     * MsgAviso, que eh o canonico do projeto para validacao de UI (MsgErro fica
2614:     * reservado a excecao tecnica).
2615:     *
2616:     * Os RETURN ficam FORA de TRY/CATCH, que eh onde a regra #1 os permite:
2617:     * este metodo nao abre TRY nenhum - quem trata excecao eh Processamento().
2618:     *
2619:     * PUBLIC: BINDEVENT so dispara delegate PUBLIC (regra #3).
2620:     *==========================================================================
2621:     PROCEDURE BtnProcessaClick()
2622: 
2623:         IF THIS.txt_4c_Datai.Value > THIS.txt_4c_Dataf.Value
2624:             MsgAviso("Data Final Menor Que a Inicial!!!", "Aten" + CHR(231) + CHR(227) + "o")
2625:             THIS.txt_4c_Dataf.SetFocus()
2626:             RETURN
2627:         ENDIF
2628: 
2629:         IF EMPTY(THIS.txt_4c_Cmoeda.Value)
2630:             MsgAviso("Moeda Inv" + CHR(225) + "lida!!!", "Aten" + CHR(231) + CHR(227) + "o")
2631:             THIS.txt_4c_Cmoeda.SetFocus()
2632:             RETURN
2633:         ENDIF
2634: 
2635:         THIS.Processamento()
2636:     ENDPROC
2637: 
2638:     *==========================================================================
2639:     * BTNCANCELACLICK
2640:     *
2641:     * Porte do "SIGRELPF.Cancela.Click": "Thisform.Release" - e nada mais.
2642:     *
2643:     * Release() dispara Destroy(), que fecha os cursores pelo BO e reconstroi
2644:     * os popups do menu principal via DODEFAULT().
2645:     *
2646:     * PUBLIC: BINDEVENT so dispara delegate PUBLIC (regra #3).
2647:     *==========================================================================
2648:     PROCEDURE BtnCancelaClick()
2649:         THIS.Release()
2650:     ENDPROC
2651: 
2652:     *==========================================================================
2653:     * PROCESSAMENTO
2654:     *
2655:     * Porte do "PROCEDURE processamento" do legado, na parte que eh da TELA.
2656:     *
2657:     * O legado abre o metodo lendo os 13 controles de filtro para variaveis
2658:     * m.* e so depois comeca a trabalhar:
2659:     *     m.ldDatai  = Thisform.getDatai.Value
2660:     *     m.ldDataf  = Thisform.getDataf.Value
2661:     *     m.lcCdemp  = Thisform.getCdEmpresa.Value
2662:     *     m.lcDsemp  = Thisform.getDsEmpresa.Value
2663:     *     m.lcCmoeda = Padr(Thisform.getCmoeda.Value, 3)
2664:     *     m.lcDmoeda = Padr(Thisform.getDmoeda.Value, 15)
2665:     *     m.lnOrdem  = Thisform.Opt_Ordem.Value
2666:     *     m.lcGGrupo / m.lcDGGrupo / m.lcGrupo / m.lcDGrupo /
2667:     *     m.lcSGrupo / m.lcDSGrupo
2668:     * Eh esse bloco que vira a transferencia abaixo, campo a campo, para as
2669:     * properties do BO - o resto do metodo legado (cursores, SQL, conversao de
2670:     * moeda, apuracao, ordenacao e o teste do "nenhum registro") esta inteiro em
2671:     * sigrelpfBO.Processar(), porque eh acesso a banco e nao pertence ao form
2672:     * (PILAR 3).
2673:     *
2674:     * O PADR fica aqui porque esta no legado AQUI. O BO reaplica Padr(...,3) /
2675:     * Padr(...,15) no proprio Processar - reaplicar PADR eh idempotente, e
2676:     * manter os dois lados preserva o contrato de cada camada.
2677:     *
2678:     * this_cEmpresaTitulo (o "m.lcEmpresa = _Screen.Caption" do legado) NAO eh
2679:     * atribuido aqui de proposito: o proprio Processar resolve o titulo por
2680:     * go_4c_Sistema.cEmpresa quando a property esta vazia, que eh a fonte certa
2681:     * na nova arquitetura.
2682:     *
2683:     * llGrupaAno, o TipoNfs da empresa e os SET de ambiente
2684:     * (Escape/Decimals/Fixed/Talk) tambem ficam no BO: ele ja os calcula e
2685:     * repoe em TODOS os caminhos de saida, inclusive nos de falha - o legado so
2686:     * repunha no caminho feliz e deixava DECIMALS em 2 e FIXED em ON para o
2687:     * resto da sessao quando saia por Return 0.
2688:     *
2689:     * O painel "Aguarde..." eh ligado e desligado pelo funil MostrarAguarde(),
2690:     * e o desligamento fica FORA do IF DE RESULTADO (e repetido no CATCH): o
2691:     * legado tambem desliga antes de testar o resultado, entao o painel nunca
2692:     * fica preso na tela se a apuracao falhar. A trava de HabilitarCampos()
2693:     * segue exatamente o mesmo par de posicoes, pelo mesmo motivo.
2694:     *
2695:     * A Fase 8 extraiu o bloco de leitura dos 13 controles para FormParaBO():

*-- Linhas 2707 a 2750:
2707:     *
2708:     * PUBLIC: chamado por BtnProcessaClick e exercitado de fora pelo harness.
2709:     *==========================================================================
2710:     PROCEDURE Processamento()
2711:         LOCAL loc_lSucesso, loc_oErro
2712:         loc_lSucesso = .F.
2713: 
2714:         TRY
2715:             *-- Leitura dos 13 controles de filtro para as properties do BO -
2716:             *-- eh o bloco de variaveis m.* que ABRE o processamento legado.
2717:             *-- Mora em FormParaBO() porque LimparCampos() usa o MESMO mapa
2718:             *-- (ver o cabecalho daquele metodo). Falha ali deixaria o BO com
2719:             *-- uma MISTURA dos filtros novos e dos anteriores, entao aqui a
2720:             *-- apuracao nem comeca - sem RETURN, que dentro de TRY eh proibido
2721:             *-- (regra #1): a flag loc_lSucesso ja esta em .F. e o resto do
2722:             *-- bloco fica sob o IF.
2723:             IF THIS.FormParaBO()
2724: 
2725:                 *-- Trava a tela enquanto a apuracao roda. Necessario porque o
2726:                 *-- DOEVENTS de MostrarAguarde reabre a fila de mensagens e
2727:                 *-- deixaria passar um segundo clique em Processa por cima do
2728:                 *-- primeiro (ver o cabecalho de HabilitarCampos).
2729:                 THIS.HabilitarCampos(.F.)
2730: 
2731:                 THIS.MostrarAguarde(.T.)
2732: 
2733:                 loc_lSucesso = THIS.this_oBusinessObject.Processar()
2734: 
2735:                 THIS.MostrarAguarde(.F.)
2736: 
2737:                 *-- Destravar fica FORA do IF de resultado, igual ao
2738:                 *-- MostrarAguarde: a tela nao pode ficar presa quando a
2739:                 *-- apuracao falha (regra #40 - quem desabilita reabilita no
2740:                 *-- funil de volta). Reaplica os cinco "When" do legado.
2741:                 THIS.HabilitarCampos(.T.)
2742: 
2743:                 IF !loc_lSucesso
2744:                     *-- O BO distingue "consulta vazia" de "erro": quando
2745:                     *-- this_lSemRegistros esta ligado, a mensagem eh o
2746:                     *-- "Nenhum Registro foi Selecionado!" do legado (Messagebox
2747:                     *-- com icone 64) e nao uma falha tecnica. Erro tecnico o
2748:                     *-- proprio Processar ja exibiu no CATCH dele.
2749:                     *--
2750:                     *-- DENTRO do IF de FormParaBO de proposito: this_lSemRegistros

*-- Linhas 2774 a 2827:
2774: 
2775:             MsgErro(loc_oErro.Message + CHR(13) + ;
2776:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2777:                 "Procedure: " + loc_oErro.Procedure, "Erro em Processamento")
2778:         ENDTRY
2779: 
2780:         RETURN loc_lSucesso
2781:     ENDPROC
2782: 
2783:     *==========================================================================
2784:     * FORMPARABO
2785:     *
2786:     * Transferencia FORM -> BO dos 13 controles de filtro. Eh o porte LITERAL
2787:     * do bloco que ABRE o "PROCEDURE processamento" do legado, onde ele le a
2788:     * tela inteira para variaveis m.* antes de comecar a trabalhar:
2789:     *
2790:     *     m.ldDatai   = Thisform.getDatai.Value
2791:     *     m.ldDataf   = Thisform.getDataf.Value
2792:     *     m.lcCdemp   = Thisform.getCdEmpresa.Value
2793:     *     m.lcDsemp   = Thisform.getDsEmpresa.Value
2794:     *     m.lcCmoeda  = Padr(Thisform.getCmoeda.Value, 3)
2795:     *     m.lcDmoeda  = Padr(Thisform.getDmoeda.Value, 15)
2796:     *     m.lnOrdem   = Thisform.Opt_Ordem.Value
2797:     *     m.lcGGrupo  = Thisform.get_cd_ggrupo.Value
2798:     *     m.lcDGGrupo = Thisform.get_ds_ggrupo.Value
2799:     *     m.lcGrupo   = Thisform.get_grupo.Value
2800:     *     m.lcDGrupo  = Thisform.get_grupo_desc.Value
2801:     *     m.lcSGrupo  = Thisform.get_cd_sgrupo.Value
2802:     *     m.lcDSGrupo = Thisform.get_ds_sgrupo.Value
2803:     *
2804:     * As variaveis m.* do legado viram as properties do BO - eh a MESMA
2805:     * transferencia, so que atravessando a fronteira de camada (PILAR 3). Onde
2806:     * o legado passa o valor adiante por PRIVATE/LOCAL, aqui ele fica no objeto
2807:     * que vai consumi-lo.
2808:     *
2809:     * Ate a Fase 7 este bloco morava INLINE dentro de Processamento(). Virou
2810:     * metodo proprio aqui porque passou a ter um SEGUNDO chamador de verdade -
2811:     * LimparCampos(), que precisa levar os defaults recem-aplicados a tela para
2812:     * o BO sem duplicar o mapa dos 13 campos. Duas copias do mesmo mapa
2813:     * divergiriam em silencio no primeiro campo novo (regra #44, item 6): o
2814:     * form continuaria lendo 13 e o BO recebendo 12, e o filtro perdido NAO
2815:     * levanta erro nenhum - a consulta so volta diferente.
2816:     *
2817:     * O PADR fica aqui porque esta no legado AQUI, e so na moeda - os outros
2818:     * onze campos o legado le crus. O BO reaplica Padr(...,3) / Padr(...,15) no
2819:     * proprio Processar: PADR eh idempotente, entao manter os dois lados nao
2820:     * muda resultado e preserva o contrato de cada camada (o BO nao pode supor
2821:     * que quem o chamou normalizou).
2822:     *
2823:     * this_cEmpresaTitulo (o "m.lcEmpresa = _Screen.Caption" do legado) NAO eh
2824:     * atribuido aqui de proposito: o proprio Processar resolve o titulo por
2825:     * go_4c_Sistema.cEmpresa quando a property esta vazia, que eh a fonte certa
2826:     * na nova arquitetura. llGrupaAno e o TipoNfs da empresa tambem nao - sao
2827:     * DERIVADOS (o legado calcula os dois logo depois deste bloco) e quem os

*-- Linhas 2838 a 2881:
2838:     * pior que erro visivel.
2839:     *
2840:     * PROTECTED, e nao ha escolha: FormBase declara
2841:     * "PROTECTED PROCEDURE FormParaBO()" (formbase.prg:292) como hook a ser
2842:     * implementado pela subclasse, e em VFP9 o metodo eh protegido se QUALQUER
2843:     * classe da cadeia o declarar assim - o override sem modificador NAO alarga
2844:     * o escopo (regra #51). Medido neste form em 2026-12-15: com a declaracao
2845:     * sem modificador, THIS.FormParaBO() de DENTRO funciona e
2846:     * oForm.FormParaBO() de FORA estoura "Property FORMPARABO is not found".
2847:     * Por isso o PROTECTED vai EXPLICITO - esconder o escopo real nao o muda,
2848:     * so faz o leitor supor que a chamada externa funciona.
2849:     *
2850:     * Nao ha perda: os dois chamadores sao internos (Processamento() e
2851:     * LimparCampos()), e nenhum probe do projeto chama este hook de fora - ao
2852:     * contrario de HabilitarCampos(), que nao existe em FormBase e segue PUBLIC.
2853:     *==========================================================================
2854:     PROTECTED FUNCTION FormParaBO()
2855:         LOCAL loc_lSucesso, loc_oErro
2856:         loc_lSucesso = .F.
2857: 
2858:         TRY
2859:             WITH THIS.this_oBusinessObject
2860:                 *-- Periodo
2861:                 .this_dDataInicial = THIS.txt_4c_Datai.Value
2862:                 .this_dDataFinal   = THIS.txt_4c_Dataf.Value
2863: 
2864:                 *-- Empresa (opcional - vazia faz o BO usar a empresa logada)
2865:                 .this_cCdEmpresa   = THIS.txt_4c_CdEmpresa.Value
2866:                 .this_cDsEmpresa   = THIS.txt_4c_DsEmpresa.Value
2867: 
2868:                 *-- Moeda de apresentacao (obrigatoria - guarda em BtnProcessaClick)
2869:                 .this_cCMoeda      = PADR(THIS.txt_4c_Cmoeda.Value, 3)
2870:                 .this_cDMoeda      = PADR(THIS.txt_4c_Dmoeda.Value, 15)
2871: 
2872:                 *-- Filtros de produto (todos opcionais)
2873:                 .this_cCdGGrupo    = THIS.txt_4c__cd_ggrupo.Value
2874:                 .this_cDsGGrupo    = THIS.txt_4c__ds_ggrupo.Value
2875:                 .this_cCdGrupo     = THIS.txt_4c__grupo.Value
2876:                 .this_cDsGrupo     = THIS.txt_4c__grupo_desc.Value
2877:                 .this_cCdSGrupo    = THIS.txt_4c__cd_sgrupo.Value
2878:                 .this_cDsSGrupo    = THIS.txt_4c__ds_sgrupo.Value
2879: 
2880:                 *-- Ordenacao
2881:                 .this_nOrdem       = THIS.obj_4c_Opt_Ordem.Value

*-- Linhas 2888 a 2931:
2888:             THIS.this_cMensagemErro = loc_oErro.Message
2889:             MsgErro(loc_oErro.Message + CHR(13) + ;
2890:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2891:                 "Procedure: " + loc_oErro.Procedure, "Erro em FormParaBO")
2892:         ENDTRY
2893: 
2894:         RETURN loc_lSucesso
2895:     ENDFUNC
2896: 
2897:     *==========================================================================
2898:     * BOPARAFORM
2899:     *
2900:     * Sentido INVERSO de FormParaBO(): leva as treze properties de FILTRO do BO
2901:     * para os treze controles, campo a campo, na mesma ordem.
2902:     *
2903:     * POR QUE ELE EXISTE NESTA TELA, QUE EH SO DE FILTRO
2904:     * --------------------------------------------------
2905:     * Nao eh espelho de registro gravado - esta tela nao grava nada (o legado
2906:     * consulta para cursor local e entrega o resultado a outra tela com
2907:     * "Do Form SigLstPf With Thisform"). O que ele espelha eh o ESTADO DO
2908:     * FILTRO, e o consumidor real eh LimparCampos():
2909:     *
2910:     *     LimparCampos() poe os defaults do Init legado nas properties do BO
2911:     *                    -> BOParaForm() pinta os treze controles a partir dali
2912:     *
2913:     * Com isso existe UMA fonte para o estado do filtro (o BO) e UM mapa de ida
2914:     * e UM de volta - em vez de LimparCampos reescrever os treze controles por
2915:     * conta propria e abrir uma TERCEIRA copia do mapa, que divergiria em
2916:     * silencio das outras duas no primeiro campo novo (regra #44, item 6).
2917:     *
2918:     * Tambem eh o que torna o estado recuperavel: o BO sobrevive entre um
2919:     * Processar e o seguinte (a tela nao fecha), entao pintar a tela a partir
2920:     * dele sempre mostra os filtros que a ultima apuracao de fato usou,
2921:     * inclusive os que o BO normalizou (a moeda vai padronizada por PADR).
2922:     *
2923:     * NAO escreve os CAMPOS DE RESULTADO do BO (this_nTotal*, this_cIfors,
2924:     * this_nLucro, ...) em controle nenhum, e nao poderia: esta tela nao tem
2925:     * grade nem nenhum controle de saida - o resultado da apuracao fica em
2926:     * cursor_4c_Dados, de onde a listagem o consome. Escrever resultado em
2927:     * campo de filtro trocaria o que o usuario digitou pelo que a consulta
2928:     * devolveu.
2929:     *
2930:     * ALLTRIM na volta eh deliberado: os codigos sao char de largura fixa no
2931:     * schema e chegam ao BO ja com o PADR da ida; devolve-los padded faria o

*-- Linhas 2938 a 3092:
2938:     * par, entao so valem depois que os dois ja receberam o valor novo.
2939:     *
2940:     * PROTECTED pelo mesmo motivo de FormParaBO(): FormBase declara
2941:     * "PROTECTED PROCEDURE BOParaForm()" (formbase.prg:287) e a subclasse nao
2942:     * alarga escopo em VFP9 (regra #51). Chamador unico - LimparCampos() -, e
2943:     * interno.
2944:     *==========================================================================
2945:     PROTECTED FUNCTION BOParaForm()
2946:         LOCAL loc_lSucesso, loc_oErro
2947:         loc_lSucesso = .F.
2948: 
2949:         TRY
2950:             WITH THIS.this_oBusinessObject
2951:                 *-- Periodo
2952:                 THIS.txt_4c_Datai.Value        = .this_dDataInicial
2953:                 THIS.txt_4c_Dataf.Value        = .this_dDataFinal
2954: 
2955:                 *-- Empresa
2956:                 THIS.txt_4c_CdEmpresa.Value    = ALLTRIM(.this_cCdEmpresa)
2957:                 THIS.txt_4c_DsEmpresa.Value    = ALLTRIM(.this_cDsEmpresa)
2958: 
2959:                 *-- Moeda de apresentacao
2960:                 THIS.txt_4c_Cmoeda.Value       = ALLTRIM(.this_cCMoeda)
2961:                 THIS.txt_4c_Dmoeda.Value       = ALLTRIM(.this_cDMoeda)
2962: 
2963:                 *-- Filtros de produto
2964:                 THIS.txt_4c__cd_ggrupo.Value   = ALLTRIM(.this_cCdGGrupo)
2965:                 THIS.txt_4c__ds_ggrupo.Value   = ALLTRIM(.this_cDsGGrupo)
2966:                 THIS.txt_4c__grupo.Value       = ALLTRIM(.this_cCdGrupo)
2967:                 THIS.txt_4c__grupo_desc.Value  = ALLTRIM(.this_cDsGrupo)
2968:                 THIS.txt_4c__cd_sgrupo.Value   = ALLTRIM(.this_cCdSGrupo)
2969:                 THIS.txt_4c__ds_sgrupo.Value   = ALLTRIM(.this_cDsSGrupo)
2970: 
2971:                 *-- Ordenacao: Opt_Ordem eh 1-based (ButtonCount = 4). O IIF
2972:                 *-- impede que um 0 no BO vire atribuicao invalida no controle -
2973:                 *-- 1 eh o default do Init legado (".Opt_Ordem.Value = 1").
2974:                 THIS.obj_4c_Opt_Ordem.Value    = IIF(BETWEEN(.this_nOrdem, 1, 4), .this_nOrdem, 1)
2975:             ENDWITH
2976: 
2977:             *-- Os cinco "When" do legado dependem dos valores recem-pintados
2978:             THIS.AplicarRegrasDependencia()
2979: 
2980:             loc_lSucesso = .T.
2981: 
2982:         CATCH TO loc_oErro
2983:             loc_lSucesso            = .F.
2984:             THIS.this_cMensagemErro = loc_oErro.Message
2985:             MsgErro(loc_oErro.Message + CHR(13) + ;
2986:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2987:                 "Procedure: " + loc_oErro.Procedure, "Erro em BOParaForm")
2988:         ENDTRY
2989: 
2990:         RETURN loc_lSucesso
2991:     ENDFUNC
2992: 
2993:     *==========================================================================
2994:     * LIMPARCAMPOS
2995:     *
2996:     * Porte do bloco de valores iniciais do "PROCEDURE Init" legado, que roda
2997:     * logo depois do gate de conexao:
2998:     *
2999:     *     .getDatai.Value       = Date()
3000:     *     .getDataf.Value       = Date()
3001:     *     .getCdEmpresa.Value   = []
3002:     *     .getDsEmpresa.Value   = []
3003:     *     .Opt_Ordem.Value      = 1
3004:     *     .get_cd_ggrupo.Value  = []
3005:     *     .get_ds_ggrupo.Value  = []
3006:     *     .get_grupo.Value      = []
3007:     *     .get_grupo_desc.Value = []
3008:     *     .get_cd_sgrupo.Value  = []
3009:     *     .get_ds_sgrupo.Value  = []
3010:     *     .cntAguarde.Visible   = .F.
3011:     *     .getDatai.SetFocus
3012:     *     .Refresh
3013:     *
3014:     * TRES coisas que as Fases 5/6 nao tinham entregue e que vem daqui:
3015:     *   (a) o SetFocus em getDatai - o legado deixa o cursor no primeiro campo
3016:     *       do periodo;
3017:     *   (b) o Refresh final;
3018:     *   (c) um FUNIL - ate aqui cada valor inicial morava solto no bloco WITH
3019:     *       do seu proprio AddObject, o que os aplicava UMA vez e nunca mais.
3020:     *
3021:     * Os dois campos de MOEDA ficam de fora da lista do legado (ele nao os
3022:     * inicializa; nascem vazios do SCX) e aqui sao zerados junto, porque limpar
3023:     * a tela sem limpar a moeda deixaria justamente o filtro OBRIGATORIO
3024:     * preenchido com o valor da apuracao anterior.
3025:     *
3026:     * Os defaults vao primeiro para as properties do BO e so entao para a tela,
3027:     * por BOParaForm() - ver o cabecalho dele para o porque de a ida e a volta
3028:     * passarem pelo mesmo mapa. A sincronizacao final por FormParaBO() eh o que
3029:     * garante que BO e tela saiam daqui IDENTICOS mesmo quando BOParaForm
3030:     * normaliza algum valor no caminho (o ALLTRIM dos codigos, o IIF do
3031:     * Opt_Ordem).
3032:     *
3033:     * O painel Aguarde eh desligado pelo funil MostrarAguarde(), e nao por
3034:     * atribuicao direta: o estado dele tem uma fonte so.
3035:     *
3036:     * O SetFocus eh GUARDADO por THIS.Visible: LimparCampos roda tambem a
3037:     * partir de InicializarForm(), isto eh, DENTRO do CREATEOBJECT e antes de
3038:     * qualquer Show() - e SetFocus em controle de form que ainda nao foi
3039:     * exibido levanta excecao, o que derrubaria o Init inteiro e faria o menu
3040:     * nao abrir nada (CREATEOBJECT devolvendo .F.). Na abertura normal quem poe
3041:     * o foco no primeiro campo eh a ordem de tabulacao ja aplicada por
3042:     * AplicarOrdemTabulacao(); o SetFocus vale para as chamadas seguintes, com
3043:     * a tela no ar. O ".Enabled" tambem eh conferido - SetFocus em controle
3044:     * desabilitado tambem levanta excecao, e HabilitarCampos(.F.) desabilita
3045:     * este campo enquanto a apuracao roda.
3046:     *
3047:     * PROTECTED pelo mesmo motivo de FormParaBO(): FormBase declara
3048:     * "PROTECTED PROCEDURE LimparCampos()" (formbase.prg:283) e a subclasse nao
3049:     * alarga escopo em VFP9 (regra #51). Chamador unico - InicializarForm() -,
3050:     * e interno.
3051:     *==========================================================================
3052:     PROTECTED PROCEDURE LimparCampos()
3053:         LOCAL loc_oErro
3054: 
3055:         TRY
3056:             WITH THIS.this_oBusinessObject
3057:                 *-- "Date()" nos dois campos do periodo
3058:                 .this_dDataInicial = DATE()
3059:                 .this_dDataFinal   = DATE()
3060: 
3061:                 .this_cCdEmpresa   = ""
3062:                 .this_cDsEmpresa   = ""
3063: 
3064:                 *-- Nao constam do Init legado (nascem vazios do SCX), mas
3065:                 *-- precisam ser zerados por um metodo que LIMPA a tela
3066:                 .this_cCMoeda      = ""
3067:                 .this_cDMoeda      = ""
3068: 
3069:                 .this_cCdGGrupo    = ""
3070:                 .this_cDsGGrupo    = ""
3071:                 .this_cCdGrupo     = ""
3072:                 .this_cDsGrupo     = ""
3073:                 .this_cCdSGrupo    = ""
3074:                 .this_cDsSGrupo    = ""
3075: 
3076:                 *-- ".Opt_Ordem.Value = 1" - "Fornecedor", o 1o botao
3077:                 .this_nOrdem       = 1
3078:             ENDWITH
3079: 
3080:             *-- O resultado da apuracao anterior tambem sai: o BO zera os
3081:             *-- acumuladores, a mensagem e o this_lSemRegistros. LimparDados()
3082:             *-- NAO toca nas properties de filtro acima, de proposito.
3083:             THIS.this_oBusinessObject.LimparDados()
3084: 
3085:             *-- Defaults do BO -> tela (inclui AplicarRegrasDependencia)
3086:             THIS.BOParaForm()
3087: 
3088:             *-- ... e de volta, para os dois lados ficarem identicos
3089:             THIS.FormParaBO()
3090: 
3091:             *-- ".cntAguarde.Visible = .F." do Init legado
3092:             THIS.MostrarAguarde(.F.)

*-- Linhas 3103 a 3283:
3103:             THIS.this_cMensagemErro = loc_oErro.Message
3104:             MsgErro(loc_oErro.Message + CHR(13) + ;
3105:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
3106:                 "Procedure: " + loc_oErro.Procedure, "Erro em LimparCampos")
3107:         ENDTRY
3108:     ENDPROC
3109: 
3110:     *==========================================================================
3111:     * HABILITARCAMPOS
3112:     *
3113:     * Funil unico de disponibilidade dos treze controles de filtro e do botao
3114:     * Processa, usado para TRAVAR a tela enquanto a apuracao roda.
3115:     *
3116:     * POR QUE ISTO NAO EH COMPORTAMENTO INVENTADO
3117:     * -------------------------------------------
3118:     * No legado a tela fica efetivamente travada durante o processamento por
3119:     * dois motivos somados: o painel cntAguarde (Top 156..205 / Left 288..495)
3120:     * desenha POR CIMA da area dos campos, e o VFP eh mono-tarefa - enquanto o
3121:     * "PROCEDURE processamento" nao retorna, nada mais da tela roda.
3122:     *
3123:     * Aqui o primeiro motivo continua valendo, mas o segundo NAO: para o painel
3124:     * de fato PINTAR antes de o SQL comecar, MostrarAguarde() precisa chamar
3125:     * DOEVENTS - e DOEVENTS reabre a fila de mensagens, deixando passar um
3126:     * segundo clique em Processa (ou uma digitacao num filtro) enquanto o
3127:     * primeiro Processamento() ainda esta dentro do BO. Reentrar ali faria
3128:     * FormParaBO sobrescrever os filtros no MEIO da apuracao em curso e os dois
3129:     * passes brigarem pelos mesmos cursores de trabalho - sem erro nenhum na
3130:     * tela, so um resultado que nao corresponde a filtro algum.
3131:     *
3132:     * Ou seja: a trava aqui REPOE o comportamento que o legado tinha de graca,
3133:     * em vez de acrescentar um novo. Mesma razao pela qual este form tem a
3134:     * guarda de reentrancia this_lEmLookup nos lookups (regras #37/#47).
3135:     *
3136:     * O desligar passa OBRIGATORIAMENTE por AplicarRegrasDependencia(): os
3137:     * cinco campos de descricao do legado nao sao livremente habilitados - cada
3138:     * um so aceita digitacao enquanto o codigo do seu par esta vazio
3139:     * ("PROCEDURE When -> Return Empty(...)"). Reabilitar os treze em bloco sem
3140:     * reaplicar esse gate ABRIRIA os cinco campos que o legado mantem fechados -
3141:     * a mesma classe de defeito que a regra #40 registra (quem desabilita tem de
3142:     * reabilitar pelo criterio certo, e no funil de volta).
3143:     *
3144:     * O botao Cancela NAO entra na lista: ele so faz "ThisForm.Release" e tem
3145:     * de continuar alcancavel - trava-lo deixaria a tela sem saida nenhuma
3146:     * enquanto a apuracao roda, porque o form tem TitleBar = 0, ControlBox = .F.
3147:     * e Closable = .F. e o Cancela eh a UNICA saida.
3148:     *
3149:     * PUBLIC: exercitado de fora pelo harness de teste (regras #3/#51).
3150:     *==========================================================================
3151:     PROCEDURE HabilitarCampos(par_lHabilitar)
3152:         LOCAL loc_lHabilitar, loc_oErro
3153: 
3154:         *-- Sem argumento vale .T. (reabilitar), que eh o estado de repouso
3155:         loc_lHabilitar = IIF(PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L", ;
3156:             par_lHabilitar, .T.)
3157: 
3158:         TRY
3159:             *-- Periodo
3160:             THIS.txt_4c_Datai.Enabled        = loc_lHabilitar
3161:             THIS.txt_4c_Dataf.Enabled        = loc_lHabilitar
3162: 
3163:             *-- Empresa e moeda
3164:             THIS.txt_4c_CdEmpresa.Enabled    = loc_lHabilitar
3165:             THIS.txt_4c_DsEmpresa.Enabled    = loc_lHabilitar
3166:             THIS.txt_4c_Cmoeda.Enabled       = loc_lHabilitar
3167:             THIS.txt_4c_Dmoeda.Enabled       = loc_lHabilitar
3168: 
3169:             *-- Filtros de produto
3170:             THIS.txt_4c__cd_ggrupo.Enabled   = loc_lHabilitar
3171:             THIS.txt_4c__ds_ggrupo.Enabled   = loc_lHabilitar
3172:             THIS.txt_4c__grupo.Enabled       = loc_lHabilitar
3173:             THIS.txt_4c__grupo_desc.Enabled  = loc_lHabilitar
3174:             THIS.txt_4c__cd_sgrupo.Enabled   = loc_lHabilitar
3175:             THIS.txt_4c__ds_sgrupo.Enabled   = loc_lHabilitar
3176: 
3177:             *-- Ordenacao
3178:             THIS.obj_4c_Opt_Ordem.Enabled    = loc_lHabilitar
3179: 
3180:             *-- Botao de acao (o Cancela fica fora - ver cabecalho)
3181:             THIS.cmd_4c_Processa.Enabled     = loc_lHabilitar
3182: 
3183:             *-- Ao REABILITAR, os cinco "When" do legado voltam a mandar nos
3184:             *-- campos de descricao - senao a volta abriria o que o legado
3185:             *-- mantem fechado (regra #40)
3186:             IF loc_lHabilitar
3187:                 THIS.AplicarRegrasDependencia()
3188:             ENDIF
3189: 
3190:         CATCH TO loc_oErro
3191:             THIS.this_cMensagemErro = loc_oErro.Message
3192:             MsgErro(loc_oErro.Message + CHR(13) + ;
3193:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
3194:                 "Procedure: " + loc_oErro.Procedure, "Erro em HabilitarCampos")
3195:         ENDTRY
3196:     ENDPROC
3197: 
3198:     *==========================================================================
3199:     * TORNARCONTROLESVISIVEIS
3200:     *
3201:     * AddObject cria todo controle com Visible = .F.; este metodo repara isso.
3202:     *
3203:     * CNT_4C_AGUARDE eh pulado por NOME: ele nasce Visible = .F. por decisao do
3204:     * legado e nao pode ser ligado aqui. Mas a recursao entra nele ANTES do
3205:     * LOOP - se os FILHOS ficassem Visible = .F., o painel apareceria VAZIO
3206:     * quando MostrarAguarde(.T.) o exibisse.
3207:     *
3208:     * O filtro por nome eh legitimo neste caso (o container de fato nasce
3209:     * oculto). NAO acrescentar aqui o nome da faixa do cabecalho: ela deve
3210:     * estar sempre visivel.
3211:     *
3212:     * PUBLIC: o harness de teste exercita metodos do form de fora da classe.
3213:     *==========================================================================
3214:     PROCEDURE TornarControlesVisiveis(par_oContainer)
3215:         LOCAL loc_nI, loc_oObjeto, loc_nP
3216: 
3217:         IF VARTYPE(par_oContainer) != "O"
3218:             RETURN
3219:         ENDIF
3220: 
3221:         FOR loc_nI = 1 TO par_oContainer.ControlCount
3222:             loc_oObjeto = par_oContainer.Controls(loc_nI)
3223: 
3224:             IF VARTYPE(loc_oObjeto) = "O"
3225:                 IF INLIST(UPPER(loc_oObjeto.Name), "CNT_4C_AGUARDE")
3226:                     IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
3227:                         THIS.TornarControlesVisiveis(loc_oObjeto)
3228:                     ENDIF
3229:                     LOOP
3230:                 ENDIF
3231: 
3232:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
3233:                     loc_oObjeto.Visible = .T.
3234:                 ENDIF
3235: 
3236:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
3237:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
3238:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
3239:                     ENDFOR
3240:                 ENDIF
3241: 
3242:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
3243:                     THIS.TornarControlesVisiveis(loc_oObjeto)
3244:                 ENDIF
3245:             ENDIF
3246:         ENDFOR
3247:     ENDPROC
3248: 
3249:     *==========================================================================
3250:     * DESTROY
3251:     *
3252:     * Legado: "PROCEDURE Release" -> ThisForm.poDataMgr.Release + DoDefault().
3253:     * Nao ha poDataMgr na nova arquitetura (nota 4 do cabecalho); o que ha para
3254:     * liberar sao os cursores de trabalho e a referencia ao BO.
3255:     *
3256:     * O proprio BO ja fecha todos os cursores dele no Destroy (inclusive os
3257:     * dois de cambio, que LimparCursores preserva de proposito por viverem a
3258:     * tela inteira) - aqui os de trabalho sao fechados explicitamente e a
3259:     * referencia eh solta, o que dispara aquele Destroy.
3260:     *
3261:     * DODEFAULT() eh a ULTIMA linha e eh OBRIGATORIO: FormBase.Destroy
3262:     * reconstroi os popups do menu principal, e sem ele o menu do sistema
3263:     * aparece encolhido depois que esta tela fecha.
3264:     *==========================================================================
3265:     PROCEDURE Destroy()
3266:         LOCAL loc_oErro
3267: 
3268:         TRY
3269:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
3270:                 THIS.this_oBusinessObject.LimparCursores()
3271:                 THIS.this_oBusinessObject = .NULL.
3272:             ENDIF
3273: 
3274:         CATCH TO loc_oErro
3275:             MsgErro(loc_oErro.Message + CHR(13) + ;
3276:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
3277:                 "Procedure: " + loc_oErro.Procedure, "Erro em Destroy")
3278:         ENDTRY
3279: 
3280:         DODEFAULT()
3281:     ENDPROC
3282: 
3283: ENDDEFINE

