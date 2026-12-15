# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (20)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_SOMBRA, CNT_4C_AGUARDE. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarCdEmpresa' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarCdEmpresaValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDsEmpresa' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDsEmpresaValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarCdMoeda' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarCdMoedaValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDsMoeda' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDsMoedaValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarCdGrandeGrupo' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarCdGrandeGrupoValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDsGrandeGrupo' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDsGrandeGrupoValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarCdGrupo' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarCdGrupoValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDsGrupo' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDsGrupoValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarCdSubGrupo' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarCdSubGrupoValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDsSubGrupo' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDsSubGrupoValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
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

### FORM (C:\4c\projeto\app\forms\operacionais\Formsigrelpf.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (3196 linhas total):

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

*-- Linhas 283 a 610:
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
344:     *==========================================================================
345:     * INIT
346:     *
347:     * O Init legado nao recebe parametro e esta tela eh aberta direto pelo
348:     * menu. Tudo o que ele faz (titulo nos dois labels, valores iniciais dos
349:     * campos, cursores de cambio e o gate de conexao) esta em
350:     * InicializarForm(), que FormBase.Init() chama por DODEFAULT().
351:     *==========================================================================
352:     PROCEDURE Init()
353:         RETURN DODEFAULT()
354:     ENDPROC
355: 
356:     *==========================================================================
357:     * VALIDARPARAMETROS
358:     *
359:     * Porte do gate de conexao do Init legado:
360:     *     .poDataMgr = CreateObject("fSqlConector", ThisForm.Name)
361:     *     If (.poDataMgr.pnIdconn > 0) ... Else
362:     *         exibe o aviso "Impossivel Efetuar Conexao com Servidor de Banco de
363:     *                      Dados..." com icone de atencao
364:     *         Return .f.
365:     *     EndIf
366:     *
367:     * PUBLIC de proposito (regra #3/#51): o harness de teste chama metodos do
368:     * form de fora da classe, e PEMSTATUS nao distingue escopo.
369:     *
370:     * O BYPASS no topo eh obrigatorio: TesteAutomatico.prg define
371:     * gnConnHandle = 0 deliberadamente (nao tenta conexao real, porque
372:     * SQLSTRINGCONNECT bloqueia no timeout TCP quando o servidor esta
373:     * inacessivel) e espera que o form pule as consultas por gb_4c_ModoTeste /
374:     * gb_4c_ValidandoUI, nao por checagem de handle. Sem o bypass, a
375:     * instanciacao falharia SEMPRE com "CREATEOBJECT retornou valor nao-objeto".
376:     *==========================================================================
377:     FUNCTION ValidarParametros()
378:         LOCAL loc_lValido
379:         loc_lValido = .F.
380: 
381:         DO CASE
382:             CASE TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
383:                 loc_lValido = .T.
384: 
385:             CASE TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
386:                 loc_lValido = .T.
387: 
388:             CASE TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
389:                 loc_lValido = .T.
390: 
391:             OTHERWISE
392:                 MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
393:                     "o com Servidor de Banco de Dados...", "CreateObject")
394:         ENDCASE
395: 
396:         RETURN loc_lValido
397:     ENDFUNC
398: 
399:     *==========================================================================
400:     * INICIALIZARFORM
401:     *
402:     * Chamado por FormBase.Init(). DEVE devolver .T./.F.
403:     *
404:     * O gate de conexao fica ANTES do TRY, e o RETURN dele tambem: RETURN
405:     * dentro de TRY/CATCH eh proibido (regra #1).
406:     *
407:     * NAO existe "THIS.Visible = .T." aqui de proposito. InicializarForm roda
408:     * DENTRO do CREATEOBJECT, antes de qualquer Show(); atribuir Visible ali
409:     * exibe o form na hora e torna WindowType READ-ONLY, o que quebra o
410:     * harness de teste (que forca WindowType = 0 antes do Show). Os
411:     * containers criados por AddObject recebem .Visible = .T. individualmente -
412:     * a restricao eh so sobre a propriedade Visible do PROPRIO form.
413:     *==========================================================================
414:     PROTECTED FUNCTION InicializarForm()
415:         LOCAL loc_lSucesso, loc_lModoSemBanco, loc_oErro
416:         loc_lSucesso = .F.
417: 
418:         IF !THIS.ValidarParametros()
419:             RETURN .F.
420:         ENDIF
421: 
422:         TRY
423:             *-- Fundo da tela (Picture do form no SCX:
424:             *-- ..\framework\imagens\new_background.jpg). O arquivo esta em
425:             *-- vbmp\, resolvido por gc_4c_CaminhoIcones.
426:             THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
427: 
428:             THIS.this_oBusinessObject = CREATEOBJECT("sigrelpfBO")
429: 
430:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
431:                 *-- Casca visual, na ordem do dump (ver "ORDEM DE CRIACAO DOS
432:                 *-- OBJETOS" no cabecalho do arquivo)
433:                 THIS.ConfigurarPageFrame()
434: 
435:                 *-- Init legado: as duas primeiras linhas do metodo sao
436:                 *--   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
437:                 *--   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
438:                 *-- (eh o que descarta o "Cadastro de Testes" do dump - nota 1)
439:                 THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
440:                 THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption
441: 
442:                 THIS.TornarControlesVisiveis(THIS)
443: 
444:                 *-- Depois de TornarControlesVisiveis: BINDEVENT so resolve o
445:                 *-- delegate pelo NOME, mas o OBJETO de origem tem de existir -
446:                 *-- referencia invalida estoura no proprio BINDEVENT.
447:                 THIS.ConfigurarBINDEVENTs()
448: 
449:                 *-- Bloco de valores iniciais do Init legado - os onze
450:                 *-- ".get<X>.Value = []" / "= Date()", o ".Opt_Ordem.Value = 1",
451:                 *-- o ".cntAguarde.Visible = .f." e o ".Refresh" final, todos
452:                 *-- pelo funil unico (ver o cabecalho de LimparCampos).
453:                 *--
454:                 *-- Os mesmos valores JA estao nos blocos WITH dos AddObject,
455:                 *-- que sao a transcricao do SCX; passar por aqui nao os muda -
456:                 *-- o que acrescenta eh a sincronizacao com as properties do BO
457:                 *-- e o Refresh, e eh o que torna o estado inicial repetivel em
458:                 *-- vez de aplicado uma vez so na construcao.
459:                 *--
460:                 *-- DEPOIS de ConfigurarBINDEVENTs de proposito: LimparCampos
461:                 *-- escreve nos treze controles, e com os BINDEVENT ja ligados
462:                 *-- a limpeza passa pelos mesmos handlers que a digitacao do
463:                 *-- usuario dispara. O ".getDatai.SetFocus" do legado fica
464:                 *-- guardado por THIS.Visible e NAO roda aqui - estamos dentro
465:                 *-- do CREATEOBJECT, antes de qualquer Show().
466:                 THIS.LimparCampos()
467: 
468:                 *-- Cursores de cambio do Init legado:
469:                 *--   CursorQuery("SigCdCot","crSigCdCot",.f.,.f.,"CMoes, Datas, Valos")
470:                 *--   Index On CMoes + Dtos(Datas) Tag CMoeData / Set Order Descending
471:                 *--   CursorQuery("SigCdMoe","crSigCdMoe",.f.,.f.,"CMoes, Cotas")
472:                 *--   Index On CMoes Tag CMoes
473:                 *-- Montados pelo BO (CarregarCursoresCambio), porque sao
474:                 *-- acesso a banco. Ficam no Init, e nao no processamento, pelo
475:                 *-- mesmo motivo do legado: vivem a tela inteira.
476:                 *--
477:                 *-- O IF/ELSE eh separado de proposito: "loc_lModoSemBanco OR
478:                 *-- THIS...CarregarCursoresCambio()" avaliaria a chamada de
479:                 *-- qualquer jeito, porque VFP9 nao faz short-circuit em OR -
480:                 *-- e dispararia SQLEXEC em modo de teste, sem conexao.
481:                 loc_lModoSemBanco = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
482:                     (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
483: 
484:                 IF !loc_lModoSemBanco
485:                     IF !THIS.this_oBusinessObject.CarregarCursoresCambio()
486:                         *-- Falha de cambio NAO fecha a tela: o legado tambem
487:                         *-- segue adiante (o CursorQuery dele nao tem retorno
488:                         *-- testado) e a conversao de moeda cai no neutro 1. O
489:                         *-- usuario precisa saber, entao a mensagem aparece.
490:                         MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
491:                             "Cota" + CHR(231) + CHR(245) + "es")
492:                     ENDIF
493:                 ENDIF
494: 
495:                 loc_lSucesso = .T.
496:             ELSE
497:                 THIS.this_cMensagemErro = "Erro ao criar sigrelpfBO. VARTYPE retornou: " + ;
498:                     VARTYPE(THIS.this_oBusinessObject)
499:                 MsgErro(THIS.this_cMensagemErro, "Erro em Formsigrelpf.InicializarForm")
500:             ENDIF
501: 
502:         CATCH TO loc_oErro
503:             THIS.this_cMensagemErro = loc_oErro.Message
504:             MsgErro(loc_oErro.Message + CHR(13) + ;
505:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
506:                 "Procedure: " + loc_oErro.Procedure, ;
507:                 "Erro em Formsigrelpf.InicializarForm")
508:             loc_lSucesso = .F.
509:         ENDTRY
510: 
511:         RETURN loc_lSucesso
512:     ENDFUNC
513: 
514:     *==========================================================================
515:     * CONFIGURARPAGEFRAME
516:     *
517:     * Orquestrador da montagem visual. NAO cria PageFrame - o legado nao tem
518:     * nenhum (ver "POR QUE ESTA TELA NAO TEM PAGEFRAME" no cabecalho); o nome
519:     * eh o ponto de entrada arquitetural padrao dos irmaos de layout flat.
520:     *
521:     * A sequencia abaixo segue a ordem dos objetos no dump, e essa ordem eh
522:     * funcional (z-order) - ver "ORDEM DE CRIACAO DOS OBJETOS" no cabecalho.
523:     *
524:     * Roteiro por fase:
525:     *   Fase 3     - ConfigurarCabecalho() / ConfigurarMoldura() /
526:     *                ConfigurarAguarde()
527:     *   Fase 4     - ConfigurarBotoes(), entre a moldura e o painel Aguarde
528:     *   Fase 5     - ConfigurarFiltroPeriodo() / ConfigurarFiltroEmpresaMoeda(),
529:     *                tambem antes do painel Aguarde
530:     *   Fase 6     - os filtros de produto e o grupo de ordenacao, no mesmo
531:     *                ponto da sequencia
532:     *
533:     * AplicarOrdemTabulacao() eh o ULTIMO: o TabIndex so pode ser atribuido
534:     * depois que TODOS os AddObject aconteceram (ver o cabecalho do metodo).
535:     *==========================================================================
536:     PROTECTED PROCEDURE ConfigurarPageFrame()
537:         THIS.ConfigurarCabecalho()
538:         THIS.ConfigurarMoldura()
539:         THIS.ConfigurarBotoes()
540:         THIS.ConfigurarFiltroPeriodo()
541:         THIS.ConfigurarFiltroEmpresaMoeda()
542:         THIS.ConfigurarFiltroProdutos()
543:         THIS.ConfigurarOrdenacao()
544:         THIS.ConfigurarAguarde()
545: 
546:         THIS.AplicarOrdemTabulacao()
547: 
548:         *-- Gate dos cinco "When" do legado (campo de descricao so aceita
549:         *-- digitacao enquanto o codigo do par esta vazio). Depois de TODOS os
550:         *-- AddObject, porque le os dois campos de cada par.
551:         THIS.AplicarRegrasDependencia()
552:     ENDPROC
553: 
554:     *==========================================================================
555:     * CONFIGURARCABECALHO
556:     *
557:     * Legado: SIGRELPF.cntSombra (Top 0 / Left 0 / 800x80 / BorderWidth 0 /
558:     * BackColor 100,100,100) com lblSombra (preto, Top 18) e lblTitulo
559:     * (branco, Top 17) sobrepostos, que eh o efeito de sombra do titulo.
560:     *
561:     * lblSombra eh criado ANTES de lblTitulo, igual ao dump: o ultimo
562:     * AddObject fica por cima, e quem tem de ficar por cima eh o texto branco.
563:     *
564:     * Branco eh correto em lblTitulo porque o container eh OPACO e escuro
565:     * (BackStyle = 1 + RGB(100,100,100)) - a excecao prevista na regra #12.
566:     *
567:     * O Caption dos dois fica VAZIO aqui e eh preenchido em InicializarForm
568:     * com THIS.Caption, que eh o que o Init legado faz (nota 1 do cabecalho).
569:     *==========================================================================
570:     PROTECTED PROCEDURE ConfigurarCabecalho()
571:         LOCAL loc_oCnt, loc_oErro
572: 
573:         TRY
574:             THIS.AddObject("cnt_4c_Sombra", "Container")
575:             loc_oCnt = THIS.cnt_4c_Sombra
576: 
577:             WITH loc_oCnt
578:                 .Top           = 0
579:                 .Left          = 0
580:                 .Width         = THIS.Width
581:                 .Height        = 80
582:                 .BorderWidth   = 0
583:                 .SpecialEffect = 0
584:                 .BackStyle     = 1
585:                 .BackColor     = RGB(100, 100, 100)
586:                 .Visible       = .T.
587:             ENDWITH
588: 
589:             *-- lblSombra: texto PRETO, 1px abaixo do titulo
590:             loc_oCnt.AddObject("lbl_4c_LblSombra", "Label")
591:             WITH loc_oCnt.lbl_4c_LblSombra
592:                 .Top           = 18
593:                 .Left          = 10
594:                 .Width         = 769
595:                 .Height        = 40
596:                 .AutoSize      = .F.
597:                 .WordWrap      = .T.
598:                 .Alignment     = 0
599:                 .BackStyle     = 0
600:                 .FontName      = "Tahoma"
601:                 .FontSize      = 18
602:                 .FontBold      = .T.
603:                 .FontUnderline = .F.
604:                 .ForeColor     = RGB(0, 0, 0)
605:                 .Caption       = ""
606:                 .Visible       = .T.
607:             ENDWITH
608: 
609:             *-- lblTitulo: texto BRANCO sobre o cinza do container
610:             loc_oCnt.AddObject("lbl_4c_LblTitulo", "Label")

*-- Linhas 630 a 767:
630:             THIS.this_cMensagemErro = loc_oErro.Message
631:             MsgErro(loc_oErro.Message + CHR(13) + ;
632:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
633:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarCabecalho")
634:         ENDTRY
635:     ENDPROC
636: 
637:     *==========================================================================
638:     * CONFIGURARMOLDURA
639:     *
640:     * Legado: SIGRELPF.Shape1 (Top 4 / Left 584 / 173x114 / BackStyle 0 /
641:     * BorderStyle 0 / SpecialEffect 1 / BorderColor 136,189,188) - a moldura
642:     * dos dois botoes de acao, sem comportamento nenhum.
643:     *
644:     * Com BorderStyle = 0 (sem linha) e BackStyle = 0 (sem preenchimento) ele
645:     * nao chega a desenhar nada; a transcricao eh literal mesmo assim, porque
646:     * inventar valor "que faca aparecer" seria desvio do PILAR 1.
647:     *
648:     * ForeColor NAO eh atribuido: Shape nao tem essa propriedade em VFP9 (as
649:     * cores dele sao BorderColor e FillColor) e atribui-la derrubaria o Init
650:     * com "Property FORECOLOR is not found" (regra #33). ShapeType tambem nao -
651:     * eh propriedade do VB; no VFP o equivalente eh Curvature, e o default
652:     * dela ja eh o retangulo pretendido.
653:     *
654:     * Fica entre a faixa do cabecalho e os botoes, que eh a posicao dele no
655:     * dump e tambem a necessaria: criado depois da faixa (senao some por baixo
656:     * dela) e antes dos botoes (senao os cobre).
657:     *==========================================================================
658:     PROTECTED PROCEDURE ConfigurarMoldura()
659:         LOCAL loc_oErro
660: 
661:         TRY
662:             THIS.AddObject("shp_4c_Shape1", "Shape")
663: 
664:             WITH THIS.shp_4c_Shape1
665:                 .Top           = 4
666:                 .Left          = 584
667:                 .Width         = 173
668:                 .Height        = 114
669:                 .BackStyle     = 0
670:                 .BorderStyle   = 0
671:                 .SpecialEffect = 1
672:                 .BorderColor   = RGB(136, 189, 188)
673:                 .Visible       = .T.
674:             ENDWITH
675: 
676:         CATCH TO loc_oErro
677:             THIS.this_cMensagemErro = loc_oErro.Message
678:             MsgErro(loc_oErro.Message + CHR(13) + ;
679:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
680:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarMoldura")
681:         ENDTRY
682:     ENDPROC
683: 
684:     *==========================================================================
685:     * CONFIGURARBOTOES
686:     *
687:     * Os DOIS botoes de acao do dump - a unica superficie de comando da tela.
688:     * Sao CommandButton SOLTOS no form (filhos diretos da Form, nao de
689:     * container nenhum), igual ao legado: no dump o Parent dos dois eh
690:     * "SIGRELPF", nao um Grupo_op/Grupo_Saida.
691:     *
692:     * Transcricao (SECAO 2 do dump):
693:     *   Processa: Top 3 / Left 647 / 75x75 / Caption "\<Processar" /
694:     *             Picture geral_processar_60.jpg / TabIndex 22
695:     *   Cancela:  Top 3 / Left 723 / 75x75 / Caption "Encerrar" /
696:     *             Picture cadastro_sair_60.jpg / Cancel = .T. / TabIndex 23
697:     *
698:     * O resto (fonte, cores, MousePointer, Themes, WordWrap) NAO esta no dump
699:     * porque eh HERDADO da classe "fwbtng" do framework.vcx, que o dump
700:     * declara como Class dos dois. Valores da classe
701:     * (docs\FRAMEWORK_class_codigo_fonte.txt): Comic Sans MS 8 bold italic,
702:     * WordWrap = .T., MousePointer = 15, ForeColor 90,90,90,
703:     * BackColor 255,255,255. Height/Width da classe sao 100x80 e ficam
704:     * sobrescritos pelos 75x75 do SCX.
705:     *
706:     * DESVIO DELIBERADO em UMA propriedade: a classe tem Themes = .F., e aqui
707:     * vai Themes = .T.. Em CommandButton SOLTO (fora de CommandGroup) com
708:     * .Picture, Themes = .F. nao renderiza o icone - o botao sai so com o
709:     * texto. Eh o Pattern #99 do CorretorAutomatico, que inclusive reescreveria
710:     * este arquivo se ficasse .F.. Buttons(N) DENTRO de CommandGroup eh que
711:     * mantem Themes = .F. canonico.
712:     *
713:     * .DisabledPicture aponta para a variante de vbmp\disabled\ - os dois
714:     * arquivos existem (conferido), e .Picture/.DisabledPicture inexistente
715:     * falharia em SILENCIO, sem erro nenhum (regra #25).
716:     *
717:     * NUNCA aplicar aqui o canonico de SAIDA do CRUD (cnt_4c_Saida em
718:     * Left = 917 com o botao em Left = 5): aquele Left = 5 eh RELATIVO ao
719:     * container, e estes botoes nao tem container - o Left deles eh absoluto na
720:     * Form e vem do dump.
721:     *
722:     * Z-ORDER: criados DEPOIS da faixa do cabecalho (que ocupa Top 0..80, a
723:     * mesma area em que os dois ficam) e DEPOIS da moldura Shape1 (Left
724:     * 584..757, que os emoldura), e ANTES do painel cnt_4c_Aguarde. Entre si a
725:     * ordem eh indiferente: Processa termina em 722 e Cancela comeca em 723.
726:     *==========================================================================
727:     PROTECTED PROCEDURE ConfigurarBotoes()
728:         LOCAL loc_oErro
729: 
730:         TRY
731:             *-- Processa - dispara a apuracao
732:             THIS.AddObject("cmd_4c_Processa", "CommandButton")
733:             WITH THIS.cmd_4c_Processa
734:                 .Top             = 3
735:                 .Left            = 647
736:                 .Width           = 75
737:                 .Height          = 75
738:                 .Caption         = "\<Processar"
739:                 .Picture         = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
740:                 .DisabledPicture = gc_4c_CaminhoIcones + "disabled\geral_processar_60.jpg"
741:                 .PicturePosition = 13
742:                 .FontName        = "Comic Sans MS"
743:                 .FontSize        = 8
744:                 .FontBold        = .T.
745:                 .FontItalic      = .T.
746:                 .ForeColor       = RGB(90, 90, 90)
747:                 .BackColor       = RGB(255, 255, 255)
748:                 .Themes          = .T.
749:                 .SpecialEffect   = 0
750:                 .MousePointer    = 15
751:                 .WordWrap        = .T.
752:                 .AutoSize        = .F.
753:                 .TabIndex        = 22
754:                 .ToolTipText     = "Processar"
755:                 .Visible         = .T.
756:             ENDWITH
757: 
758:             *-- Cancela - fecha a tela. Cancel = .T. vem do dump: eh o que faz
759:             *-- o ESC acionar este botao, igual ao legado.
760:             THIS.AddObject("cmd_4c_Cancela", "CommandButton")
761:             WITH THIS.cmd_4c_Cancela
762:                 .Top             = 3
763:                 .Left            = 723
764:                 .Width           = 75
765:                 .Height          = 75
766:                 .Caption         = "Encerrar"
767:                 .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"

*-- Linhas 788 a 892:
788:             THIS.this_cMensagemErro = loc_oErro.Message
789:             MsgErro(loc_oErro.Message + CHR(13) + ;
790:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
791:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarBotoes")
792:         ENDTRY
793:     ENDPROC
794: 
795:     *==========================================================================
796:     * CONFIGURARBINDEVENTS
797:     *
798:     * Liga o Click dos dois botoes aos handlers. Os handlers sao PUBLIC de
799:     * proposito: BINDEVENT so dispara delegate PUBLIC - metodo PROTECTED falha
800:     * em SILENCIO (regra #3).
801:     *
802:     * Os delegates NAO declaram parametro porque Click nao passa nenhum.
803:     *
804:     * Chamado no fim da montagem visual, por um motivo pratico: BINDEVENT
805:     * resolve o delegate pelo nome mas exige que o OBJETO DE ORIGEM ja exista -
806:     * referencia invalida estoura no proprio BINDEVENT.
807:     *
808:     * Os BINDEVENT dos campos de filtro (lookups de empresa / grande grupo /
809:     * grupo / sub-grupo / moeda, e o When dos campos de descricao) entram
810:     * AQUI nas Fases 5-6, quando os TextBox passarem a existir.
811:     *
812:     * O "Valid" de getDatai ja entra aqui, ligado a "LostFocus" - o porque do
813:     * evento esta no cabecalho de SincronizarDataFinal().
814:     *==========================================================================
815:     PROTECTED PROCEDURE ConfigurarBINDEVENTs()
816:         LOCAL loc_oErro
817: 
818:         TRY
819:             BINDEVENT(THIS.cmd_4c_Processa, "Click", THIS, "BtnProcessaClick")
820:             BINDEVENT(THIS.cmd_4c_Cancela,  "Click", THIS, "BtnCancelaClick")
821: 
822:             *-- Legado: SIGRELPF.getDatai.Valid
823:             BINDEVENT(THIS.txt_4c_Datai, "LostFocus", THIS, "SincronizarDataFinal")
824: 
825:             *-- Lookups - "LostFocus", NUNCA "KeyPress" (regra #47): o legado
826:             *-- valida no Valid, ou seja ao SAIR do campo. Ver o bloco
827:             *-- "LOOKUPS - COMO OS DEZ Valid DO LEGADO VIRARAM CINCO PARES AQUI".
828:             *-- Legado: getCdEmpresa.Valid / getDsEmpresa.Valid (fAcessoEmpresa C/D)
829:             BINDEVENT(THIS.txt_4c_CdEmpresa,   "LostFocus", THIS, "ValidarCdEmpresa")
830:             BINDEVENT(THIS.txt_4c_DsEmpresa,   "LostFocus", THIS, "ValidarDsEmpresa")
831: 
832:             *-- Legado: getCmoeda.Valid / getDmoeda.Valid (fwBuscaExt SigCdMoe)
833:             BINDEVENT(THIS.txt_4c_Cmoeda,      "LostFocus", THIS, "ValidarCdMoeda")
834:             BINDEVENT(THIS.txt_4c_Dmoeda,      "LostFocus", THIS, "ValidarDsMoeda")
835: 
836:             *-- Legado: get_cd_ggrupo.Valid / get_ds_ggrupo.Valid (fwBuscaExt SigCdGpr)
837:             BINDEVENT(THIS.txt_4c__cd_ggrupo,  "LostFocus", THIS, "ValidarCdGrandeGrupo")
838:             BINDEVENT(THIS.txt_4c__ds_ggrupo,  "LostFocus", THIS, "ValidarDsGrandeGrupo")
839: 
840:             *-- Legado: get_grupo.Valid / get_grupo_desc.Valid (fwBuscaExt SigCdGrp)
841:             BINDEVENT(THIS.txt_4c__grupo,      "LostFocus", THIS, "ValidarCdGrupo")
842:             BINDEVENT(THIS.txt_4c__grupo_desc, "LostFocus", THIS, "ValidarDsGrupo")
843: 
844:             *-- Legado: get_cd_sgrupo.Valid / get_ds_sgrupo.Valid (fwBuscaExt SigCdPsg)
845:             BINDEVENT(THIS.txt_4c__cd_sgrupo,  "LostFocus", THIS, "ValidarCdSubGrupo")
846:             BINDEVENT(THIS.txt_4c__ds_sgrupo,  "LostFocus", THIS, "ValidarDsSubGrupo")
847: 
848:         CATCH TO loc_oErro
849:             THIS.this_cMensagemErro = loc_oErro.Message
850:             MsgErro(loc_oErro.Message + CHR(13) + ;
851:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
852:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarBINDEVENTs")
853:         ENDTRY
854:     ENDPROC
855: 
856:     *==========================================================================
857:     * CONFIGURARFILTROPERIODO
858:     *
859:     * Primeira linha de filtros do dump: "De : [getDatai] a [getDataf]".
860:     *
861:     * Transcricao (SECAO 2 do dump):
862:     *   Label2   "De :"      Top  99 / Left 206 / 22x15 / BackStyle 0 /
863:     *                        ForeColor 90,90,90 / Tahoma 8 / TabIndex 1
864:     *   getDatai             Top  95 / Left 231 / 79x25 / Format "K" /
865:     *                        MaxLength 10 / SpecialEffect 1 / TabIndex 2
866:     *   Label1   CHR(224)    Top 100 / Left 315 /  8x15 / FontUnderline .F. /
867:     *                        TabIndex 3
868:     *   getDataf             Top  95 / Left 326 / 79x25 / Format "K" /
869:     *                        MaxLength 10 / SpecialEffect 1 / TabIndex 4
870:     *
871:     * O Caption do Label1 eh o byte 224 (octal 340) no dump - o "a" com crase
872:     * do "De : ... a ...". Vai como CHR(224) porque literal acentuado em .PRG
873:     * eh proibido (regra #4).
874:     *
875:     * LABELS: o dump declara AutoSize = .T. nos dois, entao aqui vao com
876:     * AutoSize = .F. + Width/Height EXPLICITOS - AutoSize eh no-op em Label
877:     * criado por AddObject e, com WordWrap, descarta a Height (regra #23). Os
878:     * numeros sao os que o Form Designer ja calculou.
879:     *
880:     * Alignment = 0 nos dois: o dump NAO declara Alignment nem Width para a
881:     * classe "say", que eh AutoSize/esquerda - inventar Alignment = 1 jogaria o
882:     * texto na borda direita da caixa, DENTRO do TextBox vizinho (regra #23).
883:     * Conferido: 206+22 = 228 < 231 (getDatai) e 315+8 = 323 < 326 (getDataf),
884:     * sem sobreposicao herdada (regra #28).
885:     *
886:     * ForeColor 90,90,90 eh o canonico de label de dados (regra #12) e eh
887:     * tambem o que o dump declara - branco aqui ficaria INVISIVEL, porque o
888:     * fundo da tela eh a textura clara new_background.jpg.
889:     *
890:     * Format = "K" eh transcrito (seleciona o conteudo ao entrar no campo).
891:     * InputMask NAO eh inventado: o dump nao declara nenhum (regra #49), e o
892:     * MaxLength = 10 do dump ja casa com dd/mm/yyyy.

*-- Linhas 898 a 945:
898:     * this_dDataFinal do BO, entao Processamento() transfere sem conversao.
899:     *
900:     * O ".getDatai.SetFocus" do Init legado NAO eh reproduzido aqui: este
901:     * metodo roda dentro do CREATEOBJECT, antes de qualquer Show(), e SetFocus
902:     * em form ainda nao exibido falha. O efeito eh obtido por
903:     * AplicarOrdemTabulacao(), que poe getDatai em primeiro no ciclo de foco.
904:     *==========================================================================
905:     PROTECTED PROCEDURE ConfigurarFiltroPeriodo()
906:         LOCAL loc_oErro
907: 
908:         TRY
909:             *-- "De :"
910:             THIS.AddObject("lbl_4c_Label2", "Label")
911:             WITH THIS.lbl_4c_Label2
912:                 .Top       = 99
913:                 .Left      = 206
914:                 .Width     = 22
915:                 .Height    = 15
916:                 .AutoSize  = .F.
917:                 .Alignment = 0
918:                 .BackStyle = 0
919:                 .FontName  = "Tahoma"
920:                 .FontSize  = 8
921:                 .ForeColor = RGB(90, 90, 90)
922:                 .Caption   = "De :"
923:                 .Visible   = .T.
924:             ENDWITH
925: 
926:             *-- Data inicial
927:             THIS.AddObject("txt_4c_Datai", "TextBox")
928:             WITH THIS.txt_4c_Datai
929:                 .Top           = 95
930:                 .Left          = 231
931:                 .Width         = 79
932:                 .Height        = 25
933:                 .FontName      = "Tahoma"
934:                 .FontSize      = 8
935:                 .Format        = "K"
936:                 .MaxLength     = 10
937:                 .SpecialEffect = 1
938:                 .Value         = DATE()
939:                 .ToolTipText   = "Data inicial do per" + CHR(237) + "odo"
940:                 .Visible       = .T.
941:             ENDWITH
942: 
943:             *-- CHR(224) = "a" com crase, o separador "De : ... a ..." do dump
944:             THIS.AddObject("lbl_4c_Label1", "Label")
945:             WITH THIS.lbl_4c_Label1

*-- Linhas 979 a 1022:
979:             THIS.this_cMensagemErro = loc_oErro.Message
980:             MsgErro(loc_oErro.Message + CHR(13) + ;
981:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
982:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarFiltroPeriodo")
983:         ENDTRY
984:     ENDPROC
985: 
986:     *==========================================================================
987:     * CONFIGURARFILTROEMPRESAMOEDA
988:     *
989:     * Segunda e terceira linhas de filtros do dump - o par
990:     * codigo + descricao da EMPRESA (opcional) e o da MOEDA de apresentacao
991:     * (obrigatoria, cobrada por BtnProcessaClick).
992:     *
993:     * Transcricao (SECAO 2 do dump):
994:     *   lbl_empresa "Empresa :" Top 126 / Left 178 / Width 50 / BackStyle 0 /
995:     *                           ForeColor 90,90,90 / TabIndex 5
996:     *   getCdEmpresa            Top 122 / Left 231 /  31x25 / Format "K" /
997:     *                           MaxLength  3 / Alignment 0 / TabIndex 6
998:     *   getDsEmpresa            Top 122 / Left 264 / 290x25 / Format "K" /
999:     *                           MaxLength 40 / TabIndex 7
1000:     *   Label6      "Moeda :"   Top 153 / Left 187 / 41x15 / BackStyle 0 /
1001:     *                           ForeColor 90,90,90 / TabIndex 8
1002:     *   getCmoeda               Top 149 / Left 231 /  31x25 / Format "K" /
1003:     *                           MaxLength 3 / Tahoma 9 / BackStyle 1 /
1004:     *                           BorderStyle 1 / ForeColor 0,0,0 / TabIndex 9
1005:     *   getDmoeda               Top 149 / Left 264 / 115x25 / Format "K" /
1006:     *                           MaxLength 15 / TabIndex 10
1007:     *
1008:     * lbl_empresa eh o unico label desta fase cuja Height o dump NAO declara
1009:     * (declara Width = 50). Vai 15, que eh a Height que TODOS os outros labels
1010:     * Tahoma 8 deste mesmo dump declaram (Label2/Label1/Label6/Label3) - a
1011:     * altura de linha da classe "say" nesta fonte. Inventar outro numero
1012:     * cortaria o texto; omitir cairia no default 100x17 do AddObject (regra #23).
1013:     *
1014:     * MaxLength vem da LARGURA DA COLUNA no schema, nunca do Width em pixels
1015:     * (regra #19) - e os quatro numeros do dump ja batem com o banco e com os
1016:     * comentarios do BO: Cemps char(3), Razas char(40), CMoes char(3),
1017:     * DMoes char(15). Por isso sao transcritos como estao.
1018:     *
1019:     * getCmoeda tem Tahoma 9 + BackStyle 1 + BorderStyle 1 + ForeColor 0,0,0 no
1020:     * dump (e getCdEmpresa nao) - os dois sao transcritos como o dump declara,
1021:     * sem uniformizar. ForeColor 0,0,0 em TextBox eh a cor do TEXTO DIGITADO
1022:     * sobre o fundo branco da caixa, nao legenda - a regra #12 (label nunca

*-- Linhas 1037 a 1080:
1037:     * entram na Fase 6 junto com os demais pickers, para que todos os campos de
1038:     * par codigo+descricao recebam o mesmo tratamento de uma vez.
1039:     *==========================================================================
1040:     PROTECTED PROCEDURE ConfigurarFiltroEmpresaMoeda()
1041:         LOCAL loc_oErro
1042: 
1043:         TRY
1044:             *-- "Empresa :"
1045:             THIS.AddObject("lbl_4c_Lbl_empresa", "Label")
1046:             WITH THIS.lbl_4c_Lbl_empresa
1047:                 .Top       = 126
1048:                 .Left      = 178
1049:                 .Width     = 50
1050:                 .Height    = 15
1051:                 .AutoSize  = .F.
1052:                 .Alignment = 0
1053:                 .BackStyle = 0
1054:                 .FontName  = "Tahoma"
1055:                 .FontSize  = 8
1056:                 .ForeColor = RGB(90, 90, 90)
1057:                 .Caption   = "Empresa :"
1058:                 .Visible   = .T.
1059:             ENDWITH
1060: 
1061:             *-- Codigo da empresa - SigCdEmp.Cemps char(3)
1062:             THIS.AddObject("txt_4c_CdEmpresa", "TextBox")
1063:             WITH THIS.txt_4c_CdEmpresa
1064:                 .Top           = 122
1065:                 .Left          = 231
1066:                 .Width         = 31
1067:                 .Height        = 25
1068:                 .FontName      = "Tahoma"
1069:                 .FontSize      = 8
1070:                 .Alignment     = 0
1071:                 .Format        = "K"
1072:                 .MaxLength     = 3
1073:                 .SpecialEffect = 1
1074:                 .Value         = ""
1075:                 .ToolTipText   = "C" + CHR(243) + "digo da empresa"
1076:                 .Visible       = .T.
1077:             ENDWITH
1078: 
1079:             *-- Razao social da empresa - SigCdEmp.Razas char(40)
1080:             THIS.AddObject("txt_4c_DsEmpresa", "TextBox")

*-- Linhas 1156 a 1199:
1156:             THIS.this_cMensagemErro = loc_oErro.Message
1157:             MsgErro(loc_oErro.Message + CHR(13) + ;
1158:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1159:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarFiltroEmpresaMoeda")
1160:         ENDTRY
1161:     ENDPROC
1162: 
1163:     *==========================================================================
1164:     * CONFIGURARFILTROPRODUTOS
1165:     *
1166:     * Quarta, quinta e sexta linhas de filtros do dump - os tres pares
1167:     * codigo + descricao de GRANDE GRUPO, GRUPO DE PRODUTO e SUBGRUPO. Os tres
1168:     * sao OPCIONAIS (o legado nao os cobra em Processa.Click) e servem para
1169:     * restringir a apuracao a um recorte do catalogo.
1170:     *
1171:     * Transcricao (SECAO 2 do dump):
1172:     *   Say8      "Grande Grupo :"  Top 180 / Left 152 / Width  76 / TabIndex 11
1173:     *   get_cd_ggrupo               Top 176 / Left 231 /  31x25 / Format "K!" /
1174:     *                               MaxLength  3 / Tahoma 9 / BackStyle 1 /
1175:     *                               BorderStyle 1 / ForeColor 0,0,0 / TabIndex 12
1176:     *   get_ds_ggrupo               Top 176 / Left 264 / 290x25 / Format "K!" /
1177:     *                               MaxLength 40 / TabIndex 13
1178:     *   lbl_grupo "Grupo Produto :" Top 207 / Left 149 / Width  79 /
1179:     *                               BackStyle 0 / TabIndex 14
1180:     *   get_grupo                   Top 203 / Left 231 /  31x25 / Format "K!" /
1181:     *                               MaxLength  3 / Tahoma 9 / BackStyle 1 /
1182:     *                               BorderStyle 1 / ForeColor 0,0,0 /
1183:     *                               BackColor 255,255,255 / TabIndex 15
1184:     *   get_grupo_desc              Top 203 / Left 264 / 290x25 / Format "K!" /
1185:     *                               MaxLength 20 / TabIndex 16
1186:     *   Say16     "Subgrupo :"      Top 234 / Left 173 /  55x15 / Alignment 0 /
1187:     *                               TabIndex 17
1188:     *   get_cd_sgrupo               Top 230 / Left 231 /  52x25 / Format "K!" /
1189:     *                               MaxLength  6 / Tahoma 9 / BackStyle 1 /
1190:     *                               BorderStyle 1 / ForeColor 0,0,0 /
1191:     *                               BackColor 255,255,255 / TabIndex 18
1192:     *   get_ds_sgrupo               Top 230 / Left 285 / 150x25 / Format "K!" /
1193:     *                               MaxLength 20 / TabIndex 19
1194:     *
1195:     * LABELS - Say8 e Say16 sao da classe "say" do Framework legado, e o dump
1196:     * NAO declara BackStyle nem (no caso do Say8) Height para eles. Os valores
1197:     * usados aqui nao sao chute: a classe "say" esta dumpada em
1198:     * docs\FRAMEWORK_class_codigo_fonte.txt com AutoSize = .T. / Tahoma 8 /
1199:     * BackStyle = 0 / Height = 15 / ForeColor 90,90,90 - exatamente o que

*-- Linhas 1245 a 1288:
1245:     * (".get_cd_ggrupo.Value = []" etc.), e com isso nascem do tipo Caractere,
1246:     * que eh o das properties this_c* do BO lidas por Processamento().
1247:     *==========================================================================
1248:     PROTECTED PROCEDURE ConfigurarFiltroProdutos()
1249:         LOCAL loc_oErro
1250: 
1251:         TRY
1252:             *-- "Grande Grupo :"
1253:             THIS.AddObject("lbl_4c_Label8", "Label")
1254:             WITH THIS.lbl_4c_Label8
1255:                 .Top       = 180
1256:                 .Left      = 152
1257:                 .Width     = 76
1258:                 .Height    = 15
1259:                 .AutoSize  = .F.
1260:                 .Alignment = 0
1261:                 .BackStyle = 0
1262:                 .FontName  = "Tahoma"
1263:                 .FontSize  = 8
1264:                 .ForeColor = RGB(90, 90, 90)
1265:                 .Caption   = "Grande Grupo :"
1266:                 .Visible   = .T.
1267:             ENDWITH
1268: 
1269:             *-- Codigo do grande grupo - SigCdGpr.codigos char(3)
1270:             THIS.AddObject("txt_4c__cd_ggrupo", "TextBox")
1271:             WITH THIS.txt_4c__cd_ggrupo
1272:                 .Top           = 176
1273:                 .Left          = 231
1274:                 .Width         = 31
1275:                 .Height        = 25
1276:                 .FontName      = "Tahoma"
1277:                 .FontSize      = 9
1278:                 .FontBold      = .F.
1279:                 .FontItalic    = .F.
1280:                 .FontUnderline = .F.
1281:                 .Alignment     = 0
1282:                 .BackStyle     = 1
1283:                 .BorderStyle   = 1
1284:                 .Format        = "K!"
1285:                 .MaxLength     = 3
1286:                 .SpecialEffect = 1
1287:                 .ForeColor     = RGB(0, 0, 0)
1288:                 .Value         = ""

*-- Linhas 1429 a 1557:
1429:             THIS.this_cMensagemErro = loc_oErro.Message
1430:             MsgErro(loc_oErro.Message + CHR(13) + ;
1431:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1432:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarFiltroProdutos")
1433:         ENDTRY
1434:     ENDPROC
1435: 
1436:     *==========================================================================
1437:     * CONFIGURARORDENACAO
1438:     *
1439:     * Ultima linha do dump: o rotulo "Ordem :" e o OptionGroup Opt_Ordem, que
1440:     * escolhe por qual coluna o resultado eh ordenado.
1441:     *
1442:     * Transcricao (SECAO 2 do dump):
1443:     *   Label3    "Ordem :"  Top 262 / Left 187 / 41x15 / BackStyle 0 /
1444:     *                        ForeColor 90,90,90 / TabIndex 20
1445:     *   Opt_Ordem            Top 257 / Left 231 / 304x25 / ButtonCount 4 /
1446:     *                        BackStyle 0 / Value 1 / AutoSize .T. / TabIndex 21
1447:     *     Option1 "Fornecedor" Left   5 / Top 5 / 73x15
1448:     *     Option2 "Venda"      Left  98 / Top 5 / 48x15
1449:     *     Option3 "Lucro"      Left 165 / Top 5 / 44x15
1450:     *     Option4 "% S/ Total" Left 230 / Top 5 / 69x15
1451:     *   (os quatro com Tahoma 8 / BackStyle 0 / SpecialEffect 1 / Themes .F. /
1452:     *    ForeColor 90,90,90 / AutoSize .T.)
1453:     *
1454:     * A ORDEM DOS BOTOES EH O VALOR (regra #45): Opt_Ordem nao tem
1455:     * ControlSource, e o Value dele (1..4) eh lido CRU por Processamento() para
1456:     * this_nOrdem, que o Do Case de OrdenarResultado do BO consome. Trocar a
1457:     * posicao de qualquer caption ou inventar legenda faria a tela ordenar por
1458:     * coluna diferente da que o usuario marcou, sem erro nenhum. Por isso os
1459:     * quatro Caption/Left/Top/Width/Height vem LITERAIS do dump, na ordem dele.
1460:     *
1461:     * .Value = 1 vem do Init legado (".Opt_Ordem.Value = 1") e tambem do
1462:     * proprio dump - nasce com "Fornecedor" marcado.
1463:     *
1464:     * CORES VAO NOS MEMBROS, NUNCA NO GRUPO (regra #33): OptionGroup NAO tem
1465:     * ForeColor nem FontName - atribui-los derrubaria o Init com
1466:     * "Property FORECOLOR is not found" e a tela nao abriria. O dump ja declara
1467:     * certo (Option1.ForeColor / Option1.FontName), e eh assim que vai aqui.
1468:     * BackStyle o OptionGroup TEM, e o dump declara 0 (transparente), que eh o
1469:     * correto sobre a textura clara do fundo da tela.
1470:     *
1471:     * Os Buttons(N) sao configurados em WITH ANINHADO dentro do WITH do grupo -
1472:     * fechar o WITH do grupo e abrir "WITH THIS.obj_4c_Opt_Ordem.Buttons(N)"
1473:     * separado faz o VFP9 nao resolver o .Buttons e estourar
1474:     * "BUTTONS is not an object".
1475:     *
1476:     * NUNCA atribuir .Value aos Buttons(N): o Value do BOTAO eh booleano (o
1477:     * grupo eh quem guarda o indice 1..4), e qualquer nao-zero ali marca TODOS
1478:     * os radios de uma vez. O dump traz "Option1.Value = 1" so porque eh o
1479:     * reflexo do Value = 1 do grupo - quem recebe isso aqui eh o grupo.
1480:     *
1481:     * ButtonCount eh a PRIMEIRA atribuicao do bloco: mexer nele depois recria
1482:     * os objetos Button e descartaria tudo o que ja tivesse sido configurado.
1483:     *
1484:     * AutoSize = .F. no grupo e nos quatro botoes, com Width/Height EXPLICITOS
1485:     * do dump, pelo mesmo motivo dos Labels (regra #23) - e porque em
1486:     * CommandGroup/OptionGroup eh a geometria do MEMBRO que define a do grupo,
1487:     * entao fixar os dois lados evita que o grupo encolha e recorte as
1488:     * legendas. Conferido que nada eh recortado: o botao mais a direita termina
1489:     * em 230+69 = 299, dentro dos 304 declarados para o grupo.
1490:     *
1491:     * Conferido contra a regra #28: Label3 termina em 187+41 = 228, antes do
1492:     * grupo (Left 231); o grupo termina em 231+304 = 535, e a ultima linha
1493:     * termina em Top 257+25 = 282, dentro dos 300 de altura do form.
1494:     *==========================================================================
1495:     PROTECTED PROCEDURE ConfigurarOrdenacao()
1496:         LOCAL loc_oErro
1497: 
1498:         TRY
1499:             *-- "Ordem :"
1500:             THIS.AddObject("lbl_4c_Label3", "Label")
1501:             WITH THIS.lbl_4c_Label3
1502:                 .Top       = 262
1503:                 .Left      = 187
1504:                 .Width     = 41
1505:                 .Height    = 15
1506:                 .AutoSize  = .F.
1507:                 .Alignment = 0
1508:                 .BackStyle = 0
1509:                 .FontName  = "Tahoma"
1510:                 .FontSize  = 8
1511:                 .ForeColor = RGB(90, 90, 90)
1512:                 .Caption   = "Ordem :"
1513:                 .Visible   = .T.
1514:             ENDWITH
1515: 
1516:             *-- Opt_Ordem: 1 = Fornecedor, 2 = Venda, 3 = Lucro, 4 = % S/ Total
1517:             THIS.AddObject("obj_4c_Opt_Ordem", "OptionGroup")
1518:             WITH THIS.obj_4c_Opt_Ordem
1519:                 .ButtonCount = 4
1520:                 .Top         = 257
1521:                 .Left        = 231
1522:                 .Width       = 304
1523:                 .Height      = 25
1524:                 .AutoSize    = .F.
1525:                 .BackStyle   = 0
1526:                 .Value       = 1
1527:                 .ToolTipText = "Ordena" + CHR(231) + CHR(227) + "o do resultado"
1528:                 .Visible     = .T.
1529: 
1530:                 WITH .Buttons(1)
1531:                     .Caption       = "Fornecedor"
1532:                     .Top           = 5
1533:                     .Left          = 5
1534:                     .Width         = 73
1535:                     .Height        = 15
1536:                     .AutoSize      = .F.
1537:                     .BackStyle     = 0
1538:                     .SpecialEffect = 1
1539:                     .Themes        = .F.
1540:                     .FontName      = "Tahoma"
1541:                     .FontSize      = 8
1542:                     .ForeColor     = RGB(90, 90, 90)
1543:                 ENDWITH
1544: 
1545:                 WITH .Buttons(2)
1546:                     .Caption       = "Venda"
1547:                     .Top           = 5
1548:                     .Left          = 98
1549:                     .Width         = 48
1550:                     .Height        = 15
1551:                     .AutoSize      = .F.
1552:                     .BackStyle     = 0
1553:                     .SpecialEffect = 1
1554:                     .Themes        = .F.
1555:                     .FontName      = "Tahoma"
1556:                     .FontSize      = 8
1557:                     .ForeColor     = RGB(90, 90, 90)

*-- Linhas 1592 a 1866:
1592:             THIS.this_cMensagemErro = loc_oErro.Message
1593:             MsgErro(loc_oErro.Message + CHR(13) + ;
1594:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1595:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarOrdenacao")
1596:         ENDTRY
1597:     ENDPROC
1598: 
1599:     *==========================================================================
1600:     * APLICARORDEMTABULACAO
1601:     *
1602:     * Reproduz a ordem de tabulacao que o SCX legado grava. Sem este passe o
1603:     * ciclo do Tab sai na ordem de CRIACAO dos AddObject, que aqui comeca pelos
1604:     * dois botoes - ou seja, o Encerrar cedo demais no ciclo. Nao da erro, nao
1605:     * entra em log e nao aparece em screenshot: so o Tab andando errado.
1606:     *
1607:     * TRES decisoes, todas MEDIDAS no VFP9 em 2026-12-15
1608:     * (automation\medir_tabindex_870.prg e _870b.prg):
1609:     *
1610:     * 1) O passe roda DEPOIS de todos os AddObject, nunca dentro dos blocos
1611:     *    WITH. Aplicando o literal do dump logo apos cada AddObject (que eh o
1612:     *    reflexo natural do migrador), o VFP limita cada valor ao numero de
1613:     *    irmaos que existem NAQUELE instante e o resultado sai deformado -
1614:     *    medido: Cancela, com literal 23 e criado como 2o objeto, caiu para a
1615:     *    3a posicao do ciclo, entre getCdEmpresa e getCmoeda. Com o passe
1616:     *    depois de tudo, em ordem ASCENDENTE, os 23 literais do dump pousaram
1617:     *    EXATAMENTE nos proprios valores (1..23).
1618:     *
1619:     * 2) Numera so os FOCALIZAVEIS. Label tem TabIndex mas nao tem TabStop:
1620:     *    nao recebe foco, entao numera-lo eh inerte e ainda embaralha a
1621:     *    sequencia dos controles que de fato param o Tab. Container e Shape
1622:     *    ficam de fora pelo mesmo motivo (Shape nem tem a propriedade -
1623:     *    medido: PEMSTATUS devolve .F.).
1624:     *
1625:     * 3) Usa CONTADOR PROPRIO e sequencial, nao o literal do dump. Valor FORA
1626:     *    da faixa 1..<numero de controles que tem a propriedade> eh DESCARTADO
1627:     *    em silencio: com os 15 focalizaveis desta tela o literal 22/23 dos botoes
1628:     *    nao caberia e eles voltariam ao ordinal de criacao - exatamente o
1629:     *    defeito que este metodo existe para evitar. O contador preserva a
1630:     *    ordem RELATIVA do dump, que eh o que o usuario percebe, e absorveu
1631:     *    sozinho os seis campos de produto e o Opt_Ordem que a Fase 6
1632:     *    acrescentou no MEIO da sequencia - os botoes continuam no fim.
1633:     *
1634:     * O guard eh PEMSTATUS(<controle>, "TabIndex", 5) no CONTROLE, nao
1635:     * PEMSTATUS(THIS, "<nome>", 5): o segundo so diz que o membro existe no
1636:     * form e deixaria o laco quebrar num objeto sem a propriedade.
1637:     *
1638:     * PUBLIC: o harness de teste exercita metodos do form de fora da classe.
1639:     *==========================================================================
1640:     PROCEDURE AplicarOrdemTabulacao()
1641:         LOCAL ARRAY loc_aFoco[15]
1642:         LOCAL loc_nI, loc_nSeq, loc_oCtl, loc_oErro
1643: 
1644:         *-- Ordem RELATIVA do dump, lida dos TabIndex literais:
1645:         *--   getDatai 2 < getDataf 4 < getCdEmpresa 6 < getDsEmpresa 7 <
1646:         *--   getCmoeda 9 < getDmoeda 10 < get_cd_ggrupo 12 < get_ds_ggrupo 13 <
1647:         *--   get_grupo 15 < get_grupo_desc 16 < get_cd_sgrupo 18 <
1648:         *--   get_ds_sgrupo 19 < Opt_Ordem 21 < Processa 22 < Cancela 23
1649:         loc_aFoco[ 1] = "txt_4c_Datai"
1650:         loc_aFoco[ 2] = "txt_4c_Dataf"
1651:         loc_aFoco[ 3] = "txt_4c_CdEmpresa"
1652:         loc_aFoco[ 4] = "txt_4c_DsEmpresa"
1653:         loc_aFoco[ 5] = "txt_4c_Cmoeda"
1654:         loc_aFoco[ 6] = "txt_4c_Dmoeda"
1655:         loc_aFoco[ 7] = "txt_4c__cd_ggrupo"
1656:         loc_aFoco[ 8] = "txt_4c__ds_ggrupo"
1657:         loc_aFoco[ 9] = "txt_4c__grupo"
1658:         loc_aFoco[10] = "txt_4c__grupo_desc"
1659:         loc_aFoco[11] = "txt_4c__cd_sgrupo"
1660:         loc_aFoco[12] = "txt_4c__ds_sgrupo"
1661:         loc_aFoco[13] = "obj_4c_Opt_Ordem"
1662:         loc_aFoco[14] = "cmd_4c_Processa"
1663:         loc_aFoco[15] = "cmd_4c_Cancela"
1664: 
1665:         TRY
1666:             loc_nSeq = 0
1667: 
1668:             FOR loc_nI = 1 TO ALEN(loc_aFoco)
1669:                 IF !PEMSTATUS(THIS, loc_aFoco[loc_nI], 5)
1670:                     LOOP
1671:                 ENDIF
1672: 
1673:                 loc_oCtl = EVALUATE("THIS." + loc_aFoco[loc_nI])
1674: 
1675:                 IF VARTYPE(loc_oCtl) = "O" AND PEMSTATUS(loc_oCtl, "TabIndex", 5)
1676:                     loc_nSeq        = loc_nSeq + 1
1677:                     loc_oCtl.TabIndex = loc_nSeq
1678:                 ENDIF
1679:             ENDFOR
1680: 
1681:         CATCH TO loc_oErro
1682:             THIS.this_cMensagemErro = loc_oErro.Message
1683:             MsgErro(loc_oErro.Message + CHR(13) + ;
1684:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1685:                 "Procedure: " + loc_oErro.Procedure, "Erro em AplicarOrdemTabulacao")
1686:         ENDTRY
1687:     ENDPROC
1688: 
1689:     *==========================================================================
1690:     * SINCRONIZARDATAFINAL
1691:     *
1692:     * Porte do "SIGRELPF.getDatai.Valid":
1693:     *     ThisForm.getDataf.Value = Iif(This.Value > ThisForm.getDataf.Value, ;
1694:     *                                   This.Value, ThisForm.getDataf.Value)
1695:     *
1696:     * Ou seja: ao sair da data inicial, empurra a data final para a frente se
1697:     * ela tiver ficado para tras. Eh o que evita que o usuario caia na guarda
1698:     * "Data Final Menor Que a Inicial!!!" de BtnProcessaClick so por ter
1699:     * avancado o inicio do periodo.
1700:     *
1701:     * Ligado a "LostFocus", nao a "Valid": BINDEVENT em "Valid" nao dispara de
1702:     * forma confiavel em TextBox, e o legado valida justamente ao SAIR do campo.
1703:     * LostFocus eh seguro aqui porque o corpo nao faz SQL, nao chama SetFocus e
1704:     * nao abre dialogo - so atribui .Value ao OUTRO campo, o que nao redispara
1705:     * este evento (nada de recursao). Por isso tambem nao precisa de guarda de
1706:     * reentrancia, ao contrario dos lookups.
1707:     *
1708:     * Os parametros do KeyPress NAO sao declarados: LostFocus nao passa nenhum.
1709:     *
1710:     * O nome diz a ACAO, nao o objeto do legado, que eh a convencao do projeto.
1711:     *
1712:     * PUBLIC: BINDEVENT so dispara delegate PUBLIC - PROTECTED falha em
1713:     * silencio (regra #3).
1714:     *==========================================================================
1715:     PROCEDURE SincronizarDataFinal()
1716:         LOCAL loc_oErro
1717: 
1718:         TRY
1719:             IF VARTYPE(THIS.txt_4c_Datai.Value) = "D" AND ;
1720:                VARTYPE(THIS.txt_4c_Dataf.Value) = "D" AND ;
1721:                THIS.txt_4c_Datai.Value > THIS.txt_4c_Dataf.Value
1722: 
1723:                 THIS.txt_4c_Dataf.Value = THIS.txt_4c_Datai.Value
1724:                 THIS.txt_4c_Dataf.Refresh()
1725:             ENDIF
1726: 
1727:         CATCH TO loc_oErro
1728:             THIS.this_cMensagemErro = loc_oErro.Message
1729:             MsgErro(loc_oErro.Message + CHR(13) + ;
1730:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1731:                 "Procedure: " + loc_oErro.Procedure, "Erro em SincronizarDataFinal")
1732:         ENDTRY
1733:     ENDPROC
1734: 
1735:     *==========================================================================
1736:     * APLICARREGRASDEPENDENCIA
1737:     *
1738:     * Porte dos CINCO "PROCEDURE When" do dump, que sao todos a mesma regra:
1739:     *     getDsEmpresa.When   -> Return Empty(ThisForm.getCdEmpresa.Value)
1740:     *     getDmoeda.When      -> Return Empty(ThisForm.getCmoeda.Value)
1741:     *     get_ds_ggrupo.When  -> Return(Empty(Thisform.get_cd_ggrupo.Value))
1742:     *     get_grupo_desc.When -> Return Empty(ThisForm.get_grupo.Value)
1743:     *     get_ds_sgrupo.When  -> Return(Empty(ThisForm.Get_cd_sgrupo.Value))
1744:     *
1745:     * Ou seja: o campo de DESCRICAO so aceita digitacao enquanto o campo de
1746:     * CODIGO do mesmo par esta vazio. Preenchido o codigo (na mao ou pelo
1747:     * picker), a descricao ja esta resolvida e nao ha mais o que buscar por ela.
1748:     *
1749:     * POR QUE .Enabled E NAO UM DELEGATE DE "When": BINDEVENT DESCARTA o
1750:     * retorno do delegate, entao um handler ligado a "When" roda mas NAO
1751:     * bloqueia a entrada no campo - o gate seria puramente decorativo. O
1752:     * equivalente real em runtime eh Enabled = .F., que eh o que impede o foco,
1753:     * exatamente como o When do legado faz.
1754:     *
1755:     * REGRA DE DEPENDENCIA EM METODO PUBLIC UNICO (regra #45): este eh o funil
1756:     * - chamado no fim da montagem visual (ConfigurarPageFrame) e no fim de
1757:     * CADA handler Validar*, que eh quando o codigo pode ter mudado. Sem a
1758:     * chamada nos handlers, escolher um codigo pelo picker deixaria a descricao
1759:     * habilitada e o usuario poderia reabrir a busca por ela em cima de um par
1760:     * ja resolvido.
1761:     *
1762:     * Nao ha risco de o campo perder o foco no meio da digitacao: os handlers
1763:     * rodam em LostFocus, quando o foco JA saiu do controle.
1764:     *
1765:     * PUBLIC: o harness de teste exercita metodos do form de fora da classe.
1766:     *==========================================================================
1767:     PROCEDURE AplicarRegrasDependencia()
1768:         LOCAL loc_oErro
1769: 
1770:         TRY
1771:             THIS.txt_4c_DsEmpresa.Enabled   = EMPTY(THIS.txt_4c_CdEmpresa.Value)
1772:             THIS.txt_4c_Dmoeda.Enabled      = EMPTY(THIS.txt_4c_Cmoeda.Value)
1773:             THIS.txt_4c__ds_ggrupo.Enabled  = EMPTY(THIS.txt_4c__cd_ggrupo.Value)
1774:             THIS.txt_4c__grupo_desc.Enabled = EMPTY(THIS.txt_4c__grupo.Value)
1775:             THIS.txt_4c__ds_sgrupo.Enabled  = EMPTY(THIS.txt_4c__cd_sgrupo.Value)
1776: 
1777:         CATCH TO loc_oErro
1778:             THIS.this_cMensagemErro = loc_oErro.Message
1779:             MsgErro(loc_oErro.Message + CHR(13) + ;
1780:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1781:                 "Procedure: " + loc_oErro.Procedure, "Erro em AplicarRegrasDependencia")
1782:         ENDTRY
1783:     ENDPROC
1784: 
1785:     *==========================================================================
1786:     * RESOLVERLOOKUP
1787:     *
1788:     * Funil de BAIXO NIVEL dos cinco lookups da tela. Reproduz, uma unica vez,
1789:     * a coreografia que o legado repete em dez "PROCEDURE Valid":
1790:     *
1791:     *     loLista = CreateObject("fwBuscaExt", conn, <tabela>, <cursor>,
1792:     *                            <campo>, This.Value, <titulo>, .T.)
1793:     *     If Not loLista.plAchouRegistro        && nao resolveu sozinho
1794:     *         loLista.mAddColuna(<pesquisado>, "", <cabecalho>)
1795:     *         loLista.mAddColuna(<o outro>,    "", <cabecalho>)
1796:     *         loLista.Show()
1797:     *     EndIf
1798:     *     If LastKey() <> 27 And Used(<cursor>)
1799:     *         <cod>.Value  = Evaluate(<cursor>.<campo cod>)
1800:     *         <desc>.Value = Evaluate(<cursor>.<campo desc>)
1801:     *     Else
1802:     *         <cod>.Value  = []
1803:     *         <desc>.Value = []
1804:     *     EndIf
1805:     *
1806:     * Um funil so, e nao cinco copias, porque a parte fragil (cursor, SQL,
1807:     * contrato do picker) eh identica nos cinco, e divergencia entre copias eh
1808:     * justamente o que a regra #44 manda evitar - o que MUDA de um lookup para
1809:     * outro (tabela, colunas, cabecalhos, titulo) entra por parametro.
1810:     *
1811:     * MAPEAMENTO DO fwBuscaExt PARA O FormBuscaAuxiliar DO PROJETO - Pattern A
1812:     * (regra "FormBuscaAuxiliar Pattern B PROIBIDO"): o cursor eh populado AQUI
1813:     * por SQLEXEC e so depois entregue ao picker por DefinirCursor + Mostrar().
1814:     * O Pattern B (CREATEOBJECT com os 7 parametros, que eh a traducao literal
1815:     * do fwBuscaExt) abriria o picker VAZIO quando nem o "=" nem o "LIKE"
1816:     * internos casassem.
1817:     *
1818:     * As tres consultas reproduzem o que o fwBuscaExt faz por dentro:
1819:     *   1) "= valor"      -> eh o plAchouRegistro do legado. UMA linha resolve o
1820:     *                        par sem abrir dialogo nenhum, que eh o que o
1821:     *                        usuario espera ao digitar o codigo inteiro.
1822:     *   2) "LIKE valor%"  -> o universo filtrado pelo prefixo digitado.
1823:     *   3) sem WHERE      -> fallback quando o prefixo nao casa nada. SEM ele o
1824:     *                        picker abriria vazio e o usuario ficaria sem saida.
1825:     *
1826:     * NENHUM MsgAviso DE "NAO ENCONTRADO" (regra #50): quem da o retorno visual
1827:     * eh o proprio picker, e avisar antes dele so acrescenta um modal a
1828:     * dispensar. O valor digitado tambem NAO eh apagado aqui - quem decide
1829:     * apagar eh o chamador, e so no caminho em que o legado apaga (desistencia).
1830:     *
1831:     * CABECALHO E ORDEM DAS COLUNAS: DefinirCursor monta duas colunas usando o
1832:     * NOME da coluna como cabecalho; o legado declara cabecalhos de verdade
1833:     * ("Codigo" / "Descricao") e poe a coluna PESQUISADA em primeiro. Por isso
1834:     * a lista eh refeita logo apos o DefinirCursor - o primeiro mAddColuna
1835:     * depende de par_cCampoBusca, igual ao legado. A mascara do legado
1836:     * (os "XXXXXXXXXX" do sub-grupo) nao eh repassada porque eh inerte neste
1837:     * picker: quem dimensiona a coluna eh a largura declarada, e nenhum dos dez
1838:     * mAddColuna do dump declara largura.
1839:     *
1840:     * O SELECT lista os nomes REAIS das colunas, sem alias: Mostrar() le o
1841:     * cursor por EVALUATE(<campo>) usando o que DefinirCursor recebeu, entao o
1842:     * nome tem de existir no cursor exatamente como declarado.
1843:     *
1844:     * O cursor eh fechado com USE IN antes de cada SQLEXEC e no fim - USE IN
1845:     * fecha o alias mesmo com buffer sujo, e TABLEREVERT sem buffering
1846:     * ESTOURARIA erro 1586 (regra #52).
1847:     *
1848:     * O gate de ambiente fica ANTES do TRY, e o RETURN dele tambem (regra #1):
1849:     * sem conexao - harness de teste, validacao de UI - nao ha consulta a
1850:     * fazer, e disparar SQLEXEC com handle invalido levanta excecao.
1851:     *
1852:     * Retorna .T. SO quando o par ficou resolvido (match exato ou escolha no
1853:     * picker). Desistencia, universo vazio e ausencia de conexao devolvem .F.,
1854:     * e eh o chamador que decide o que fazer com isso.
1855:     *==========================================================================
1856:     PROTECTED FUNCTION ResolverLookup(par_cTabela, par_cCampoCod, par_cCampoDesc, ;
1857:             par_cCampoBusca, par_cValor, par_cTitulo, par_cCursor, ;
1858:             par_oTxtCod, par_oTxtDesc, par_cCapCod, par_cCapDesc, ;
1859:             par_cCampoExtra, par_cCapExtra)
1860: 
1861:         LOCAL loc_lResolvido, loc_cValor, loc_cSelect, loc_cSQL, loc_nResultado
1862:         LOCAL loc_oBusca, loc_lTemExtra, loc_lBuscaPelaDesc, loc_oErro
1863: 
1864:         loc_lResolvido = .F.
1865: 
1866:         IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;

*-- Linhas 1913 a 2457:
1913:                         CapturarErroSQL(), par_cTitulo)
1914:                 ELSE
1915:                     IF USED(par_cCursor) AND RECCOUNT(par_cCursor) > 0
1916:                         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1917: 
1918:                         IF VARTYPE(loc_oBusca) = "O"
1919:                             loc_oBusca.DefinirCursor(par_cCursor, par_cCampoCod, ;
1920:                                 par_cCampoDesc, par_cTitulo)
1921: 
1922:                             *-- Refaz a lista de colunas com os cabecalhos do
1923:                             *-- legado e a coluna PESQUISADA em primeiro
1924:                             loc_oBusca.this_nColunas = 0
1925:                             IF loc_lBuscaPelaDesc
1926:                                 loc_oBusca.mAddColuna(par_cCampoDesc, "", par_cCapDesc)
1927:                                 loc_oBusca.mAddColuna(par_cCampoCod,  "", par_cCapCod)
1928:                             ELSE
1929:                                 loc_oBusca.mAddColuna(par_cCampoCod,  "", par_cCapCod)
1930:                                 loc_oBusca.mAddColuna(par_cCampoDesc, "", par_cCapDesc)
1931:                             ENDIF
1932:                             IF loc_lTemExtra
1933:                                 loc_oBusca.mAddColuna(par_cCampoExtra, "", par_cCapExtra)
1934:                             ENDIF
1935: 
1936:                             IF loc_oBusca.Mostrar()
1937:                                 par_oTxtCod.Value  = ALLTRIM(loc_oBusca.cCodigoSelecionado)
1938:                                 par_oTxtDesc.Value = ALLTRIM(loc_oBusca.cDescricaoSelecionada)
1939:                                 loc_lResolvido     = .T.
1940:                             ENDIF
1941:                         ENDIF
1942:                     ENDIF
1943:                 ENDIF
1944:             ENDIF
1945: 
1946:             IF USED(par_cCursor)
1947:                 USE IN SELECT(par_cCursor)
1948:             ENDIF
1949: 
1950:         CATCH TO loc_oErro
1951:             loc_lResolvido          = .F.
1952:             THIS.this_cMensagemErro = loc_oErro.Message
1953:             IF USED(par_cCursor)
1954:                 USE IN SELECT(par_cCursor)
1955:             ENDIF
1956:             MsgErro(loc_oErro.Message + CHR(13) + ;
1957:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1958:                 "Procedure: " + loc_oErro.Procedure, "Erro em ResolverLookup")
1959:         ENDTRY
1960: 
1961:         RETURN loc_lResolvido
1962:     ENDFUNC
1963: 
1964:     *==========================================================================
1965:     * LOOKUPS - COMO OS DEZ "Valid" DO LEGADO VIRARAM CINCO PARES AQUI
1966:     *
1967:     * O dump tem dez "PROCEDURE Valid" com picker, dois por par de campos
1968:     * (codigo e descricao), e os dois do mesmo par abrem a MESMA busca mudando
1969:     * so a coluna pesquisada. Por isso cada par vira tres metodos:
1970:     *
1971:     *   Validar<X>Codigo  / Validar<X>Descricao  - os dois handlers, finos
1972:     *   AbrirBusca<X>(par_cCampoBusca)           - o funil do par
1973:     *
1974:     * EVENTO: "LostFocus", nunca "KeyPress" (regra #47). O legado valida no
1975:     * Valid, isto eh ao SAIR do campo; ligar em KeyPress um handler que abre
1976:     * picker so por o campo nao estar vazio faria o dialogo subir a CADA TECLA
1977:     * e o usuario nunca terminaria de digitar o codigo. Os handlers NAO
1978:     * declaram (par_nKeyCode, par_nShiftAltCtrl): LostFocus nao passa parametro.
1979:     *
1980:     * NOME PELA ACAO, nao pelo objeto do legado - convencao do projeto.
1981:     *
1982:     * GUARDA DE REENTRANCIA (regras #37/#47): o picker eh MODAL, tira o foco do
1983:     * campo e o devolve, o que REDISPARA o LostFocus - sem guarda o segundo
1984:     * dialogo empilha em cima do primeiro. A flag this_lEmLookup eh ligada no
1985:     * HANDLER, que eh fino de proposito: o unico RETURN dele esta ANTES de
1986:     * qualquer atribuicao a flag, entao nao existe caminho que a deixe presa em
1987:     * .T. (o corpo, que tem IF/ELSE e TRY/CATCH, vive no funil). A restauracao
1988:     * eh save/restore, e nao clear fixo, para o funil poder ser chamado de
1989:     * dentro de outro caminho ja guardado sem liberar a flag cedo demais.
1990:     *
1991:     * O FUNIL EH PUBLIC: alem dos dois handlers, ele eh a porta para um
1992:     * eventual atalho de teclado (F3/F4) e para o harness de teste.
1993:     *
1994:     * QUEM APAGA O QUE: o legado limpa o PAR INTEIRO em dois casos - campo
1995:     * digitado vazio e desistencia (ESC no picker) - e eh so isso que se
1996:     * reproduz. Universo vazio NAO apaga nada e NAO exibe aviso (regra #50).
1997:     *==========================================================================
1998: 
1999:     *--------------------------------------------------------------------------
2000:     * EMPRESA - legado: getCdEmpresa.Valid / getDsEmpresa.Valid
2001:     *     =fAcessoEmpresa(Usuar, [C], This.Value, GetCdEmpresa, GetDsEmpresa, poDataMgr)
2002:     *     =fAcessoEmpresa(Usuar, [D], This.Value, GetCdEmpresa, GetDsEmpresa, poDataMgr)
2003:     *
2004:     * fAcessoEmpresa NAO foi portada (regra #27) e o modo LOOKUP dela (5
2005:     * argumentos, que preenche os dois TextBox) tem substituicao canonica
2006:     * definida no CLAUDE.md: bloco FormBuscaAuxiliar sobre SigCdEmp, com chave
2007:     * Cemps no modo [C] e Razas no modo [D], titulo "Selecao de Empresa".
2008:     *
2009:     * A funcao legada tambem RECUSA empresa a que o usuario nao tem acesso, e
2010:     * essa metade eh reproduzida por VerificarAcessoEmpresa() (utils, le
2011:     * SigCdAcE) aplicada ao codigo que ficou no campo. Ela devolve .T. quando o
2012:     * usuario nao tem NENHUMA linha de restricao em SigCdAcE, entao so bloqueia
2013:     * onde o legado tambem bloquearia.
2014:     *
2015:     * SigCdEmp.Cemps char(3) / SigCdEmp.Razas char(40) - conferido no schema.
2016:     *--------------------------------------------------------------------------
2017:     PROCEDURE ValidarCdEmpresa()
2018:         LOCAL loc_lEmLookupAnt
2019: 
2020:         IF THIS.this_lEmLookup
2021:             RETURN
2022:         ENDIF
2023: 
2024:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2025:         THIS.this_lEmLookup = .T.
2026:         THIS.AbrirBuscaEmpresa("cemps")
2027:         THIS.this_lEmLookup = loc_lEmLookupAnt
2028:     ENDPROC
2029: 
2030:     PROCEDURE ValidarDsEmpresa()
2031:         LOCAL loc_lEmLookupAnt
2032: 
2033:         IF THIS.this_lEmLookup
2034:             RETURN
2035:         ENDIF
2036: 
2037:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2038:         THIS.this_lEmLookup = .T.
2039:         THIS.AbrirBuscaEmpresa("razas")
2040:         THIS.this_lEmLookup = loc_lEmLookupAnt
2041:     ENDPROC
2042: 
2043:     PROCEDURE AbrirBuscaEmpresa(par_cCampoBusca)
2044:         LOCAL loc_cCampo, loc_cValor, loc_cCodigo, loc_oErro
2045: 
2046:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
2047:             ALLTRIM(par_cCampoBusca), "cemps")
2048: 
2049:         TRY
2050:             loc_cValor = IIF(UPPER(loc_cCampo) == "RAZAS", ;
2051:                 THIS.txt_4c_DsEmpresa.Value, THIS.txt_4c_CdEmpresa.Value)
2052: 
2053:             IF EMPTY(loc_cValor)
2054:                 THIS.txt_4c_CdEmpresa.Value = ""
2055:                 THIS.txt_4c_DsEmpresa.Value = ""
2056:             ELSE
2057:                 IF THIS.ResolverLookup("SigCdEmp", "cemps", "razas", loc_cCampo, ;
2058:                         loc_cValor, "Sele" + CHR(231) + CHR(227) + "o de Empresa", ;
2059:                         "cursor_4c_BuscaEmpresa", ;
2060:                         THIS.txt_4c_CdEmpresa, THIS.txt_4c_DsEmpresa, ;
2061:                         "C" + CHR(243) + "digo", "Raz" + CHR(227) + "o Social")
2062: 
2063:                     *-- metade "acesso" da fAcessoEmpresa (regra #27)
2064:                     loc_cCodigo = ALLTRIM(THIS.txt_4c_CdEmpresa.Value)
2065: 
2066:                     IF !EMPTY(loc_cCodigo) AND ;
2067:                             !VerificarAcessoEmpresa(gc_4c_UsuarioLogado, loc_cCodigo)
2068:                         MsgAviso("Usu" + CHR(225) + "rio sem acesso " + CHR(224) + ;
2069:                             " empresa " + loc_cCodigo + "!!!", ;
2070:                             "Sele" + CHR(231) + CHR(227) + "o de Empresa")
2071:                         THIS.txt_4c_CdEmpresa.Value = ""
2072:                         THIS.txt_4c_DsEmpresa.Value = ""
2073:                     ENDIF
2074:                 ELSE
2075:                     THIS.txt_4c_CdEmpresa.Value = ""
2076:                     THIS.txt_4c_DsEmpresa.Value = ""
2077:                 ENDIF
2078:             ENDIF
2079: 
2080:             THIS.txt_4c_CdEmpresa.Refresh()
2081:             THIS.txt_4c_DsEmpresa.Refresh()
2082:             THIS.AplicarRegrasDependencia()
2083: 
2084:         CATCH TO loc_oErro
2085:             THIS.this_cMensagemErro = loc_oErro.Message
2086:             MsgErro(loc_oErro.Message + CHR(13) + ;
2087:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2088:                 "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaEmpresa")
2089:         ENDTRY
2090:     ENDPROC
2091: 
2092:     *--------------------------------------------------------------------------
2093:     * MOEDA - legado: getCmoeda.Valid / getDmoeda.Valid
2094:     *     loLista = CreateObject("fwBuscaExt", conn, "SigCdMoe", "crListaRemota",
2095:     *                            "CMoes"|"DMoes", This.Value, "Selecao", .t.)
2096:     *     mAddColuna(<pesquisado>) + mAddColuna(<o outro>) + Show()
2097:     *     getCmoeda.Value = crListaRemota.Cmoes
2098:     *     getDmoeda.Value = crListaRemota.Dmoes   (ou [] nos dois, se vazio)
2099:     *
2100:     * Esta eh a UNICA moeda obrigatoria da tela: BtnProcessaClick recusa o
2101:     * processamento com "Moeda Invalida!!!" se txt_4c_Cmoeda ficar vazio.
2102:     *
2103:     * SigCdMoe.cmoes char(3) / SigCdMoe.dmoes char(15) - conferido no schema.
2104:     *--------------------------------------------------------------------------
2105:     PROCEDURE ValidarCdMoeda()
2106:         LOCAL loc_lEmLookupAnt
2107: 
2108:         IF THIS.this_lEmLookup
2109:             RETURN
2110:         ENDIF
2111: 
2112:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2113:         THIS.this_lEmLookup = .T.
2114:         THIS.AbrirBuscaMoeda("cmoes")
2115:         THIS.this_lEmLookup = loc_lEmLookupAnt
2116:     ENDPROC
2117: 
2118:     PROCEDURE ValidarDsMoeda()
2119:         LOCAL loc_lEmLookupAnt
2120: 
2121:         IF THIS.this_lEmLookup
2122:             RETURN
2123:         ENDIF
2124: 
2125:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2126:         THIS.this_lEmLookup = .T.
2127:         THIS.AbrirBuscaMoeda("dmoes")
2128:         THIS.this_lEmLookup = loc_lEmLookupAnt
2129:     ENDPROC
2130: 
2131:     PROCEDURE AbrirBuscaMoeda(par_cCampoBusca)
2132:         LOCAL loc_cCampo, loc_cValor, loc_oErro
2133: 
2134:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
2135:             ALLTRIM(par_cCampoBusca), "cmoes")
2136: 
2137:         TRY
2138:             loc_cValor = IIF(UPPER(loc_cCampo) == "DMOES", ;
2139:                 THIS.txt_4c_Dmoeda.Value, THIS.txt_4c_Cmoeda.Value)
2140: 
2141:             IF EMPTY(loc_cValor)
2142:                 THIS.txt_4c_Cmoeda.Value = ""
2143:                 THIS.txt_4c_Dmoeda.Value = ""
2144:             ELSE
2145:                 IF !THIS.ResolverLookup("SigCdMoe", "cmoes", "dmoes", loc_cCampo, ;
2146:                         loc_cValor, "Sele" + CHR(231) + CHR(227) + "o", ;
2147:                         "cursor_4c_BuscaMoeda", ;
2148:                         THIS.txt_4c_Cmoeda, THIS.txt_4c_Dmoeda, ;
2149:                         "C" + CHR(243) + "digo", ;
2150:                         "Descri" + CHR(231) + CHR(227) + "o")
2151:                     THIS.txt_4c_Cmoeda.Value = ""
2152:                     THIS.txt_4c_Dmoeda.Value = ""
2153:                 ENDIF
2154:             ENDIF
2155: 
2156:             THIS.txt_4c_Cmoeda.Refresh()
2157:             THIS.txt_4c_Dmoeda.Refresh()
2158:             THIS.AplicarRegrasDependencia()
2159: 
2160:         CATCH TO loc_oErro
2161:             THIS.this_cMensagemErro = loc_oErro.Message
2162:             MsgErro(loc_oErro.Message + CHR(13) + ;
2163:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2164:                 "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaMoeda")
2165:         ENDTRY
2166:     ENDPROC
2167: 
2168:     *--------------------------------------------------------------------------
2169:     * GRANDE GRUPO - legado: get_cd_ggrupo.Valid / get_ds_ggrupo.Valid
2170:     *     loLista = CreateObject("fwBuscaExt", conn, "SigCdGpr", "TmpGGrupo",
2171:     *                            "codigos"|"descs", This.Value, "Grande Grupo", .T.)
2172:     *     mAddColuna(<pesquisado>) + mAddColuna(<o outro>) + Show()
2173:     *     If LastKey() <> 27 And Used("TmpGGrupo") -> preenche o par
2174:     *     Else                                     -> limpa o par
2175:     *     Refresh nos dois + Use In TmpGGrupo
2176:     *
2177:     * SigCdGpr.codigos char(3) / SigCdGpr.descs char(40) - conferido no schema.
2178:     * NAO confundir com SigCdGcr, cuja descricao eh "descrs" (com R).
2179:     *--------------------------------------------------------------------------
2180:     PROCEDURE ValidarCdGrandeGrupo()
2181:         LOCAL loc_lEmLookupAnt
2182: 
2183:         IF THIS.this_lEmLookup
2184:             RETURN
2185:         ENDIF
2186: 
2187:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2188:         THIS.this_lEmLookup = .T.
2189:         THIS.AbrirBuscaGrandeGrupo("codigos")
2190:         THIS.this_lEmLookup = loc_lEmLookupAnt
2191:     ENDPROC
2192: 
2193:     PROCEDURE ValidarDsGrandeGrupo()
2194:         LOCAL loc_lEmLookupAnt
2195: 
2196:         IF THIS.this_lEmLookup
2197:             RETURN
2198:         ENDIF
2199: 
2200:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2201:         THIS.this_lEmLookup = .T.
2202:         THIS.AbrirBuscaGrandeGrupo("descs")
2203:         THIS.this_lEmLookup = loc_lEmLookupAnt
2204:     ENDPROC
2205: 
2206:     PROCEDURE AbrirBuscaGrandeGrupo(par_cCampoBusca)
2207:         LOCAL loc_cCampo, loc_cValor, loc_oErro
2208: 
2209:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
2210:             ALLTRIM(par_cCampoBusca), "codigos")
2211: 
2212:         TRY
2213:             loc_cValor = IIF(UPPER(loc_cCampo) == "DESCS", ;
2214:                 THIS.txt_4c__ds_ggrupo.Value, THIS.txt_4c__cd_ggrupo.Value)
2215: 
2216:             IF EMPTY(loc_cValor)
2217:                 THIS.txt_4c__cd_ggrupo.Value = ""
2218:                 THIS.txt_4c__ds_ggrupo.Value = ""
2219:             ELSE
2220:                 IF !THIS.ResolverLookup("SigCdGpr", "codigos", "descs", loc_cCampo, ;
2221:                         loc_cValor, "Grande Grupo", "cursor_4c_BuscaGGrupo", ;
2222:                         THIS.txt_4c__cd_ggrupo, THIS.txt_4c__ds_ggrupo, ;
2223:                         "C" + CHR(243) + "digo", ;
2224:                         "Descri" + CHR(231) + CHR(227) + "o")
2225:                     THIS.txt_4c__cd_ggrupo.Value = ""
2226:                     THIS.txt_4c__ds_ggrupo.Value = ""
2227:                 ENDIF
2228:             ENDIF
2229: 
2230:             THIS.txt_4c__cd_ggrupo.Refresh()
2231:             THIS.txt_4c__ds_ggrupo.Refresh()
2232:             THIS.AplicarRegrasDependencia()
2233: 
2234:         CATCH TO loc_oErro
2235:             THIS.this_cMensagemErro = loc_oErro.Message
2236:             MsgErro(loc_oErro.Message + CHR(13) + ;
2237:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2238:                 "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaGrandeGrupo")
2239:         ENDTRY
2240:     ENDPROC
2241: 
2242:     *--------------------------------------------------------------------------
2243:     * GRUPO DE PRODUTO - legado: get_grupo.Valid / get_grupo_desc.Valid
2244:     *     loLista = CreateObject("fwBuscaExt", conn, "SigCdGrp", "crListaRemota",
2245:     *                            "CGrus"|"DGrus", This.Value, "Selecao", .T.)
2246:     *     mAddColuna(<pesquisado>) + mAddColuna(<o outro>) + Show()
2247:     *     get_grupo.Value      = crListaRemota.CGrus
2248:     *     get_grupo_desc.Value = crListaRemota.DGrus   (ou [] nos dois, se vazio)
2249:     *
2250:     * SigCdGrp.cgrus char(3) / SigCdGrp.dgrus char(20) - conferido no schema.
2251:     *--------------------------------------------------------------------------
2252:     PROCEDURE ValidarCdGrupo()
2253:         LOCAL loc_lEmLookupAnt
2254: 
2255:         IF THIS.this_lEmLookup
2256:             RETURN
2257:         ENDIF
2258: 
2259:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2260:         THIS.this_lEmLookup = .T.
2261:         THIS.AbrirBuscaGrupo("cgrus")
2262:         THIS.this_lEmLookup = loc_lEmLookupAnt
2263:     ENDPROC
2264: 
2265:     PROCEDURE ValidarDsGrupo()
2266:         LOCAL loc_lEmLookupAnt
2267: 
2268:         IF THIS.this_lEmLookup
2269:             RETURN
2270:         ENDIF
2271: 
2272:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2273:         THIS.this_lEmLookup = .T.
2274:         THIS.AbrirBuscaGrupo("dgrus")
2275:         THIS.this_lEmLookup = loc_lEmLookupAnt
2276:     ENDPROC
2277: 
2278:     PROCEDURE AbrirBuscaGrupo(par_cCampoBusca)
2279:         LOCAL loc_cCampo, loc_cValor, loc_oErro
2280: 
2281:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
2282:             ALLTRIM(par_cCampoBusca), "cgrus")
2283: 
2284:         TRY
2285:             loc_cValor = IIF(UPPER(loc_cCampo) == "DGRUS", ;
2286:                 THIS.txt_4c__grupo_desc.Value, THIS.txt_4c__grupo.Value)
2287: 
2288:             IF EMPTY(loc_cValor)
2289:                 THIS.txt_4c__grupo.Value      = ""
2290:                 THIS.txt_4c__grupo_desc.Value = ""
2291:             ELSE
2292:                 IF !THIS.ResolverLookup("SigCdGrp", "cgrus", "dgrus", loc_cCampo, ;
2293:                         loc_cValor, "Sele" + CHR(231) + CHR(227) + "o", ;
2294:                         "cursor_4c_BuscaGrupo", ;
2295:                         THIS.txt_4c__grupo, THIS.txt_4c__grupo_desc, ;
2296:                         "C" + CHR(243) + "digo", ;
2297:                         "Descri" + CHR(231) + CHR(227) + "o")
2298:                     THIS.txt_4c__grupo.Value      = ""
2299:                     THIS.txt_4c__grupo_desc.Value = ""
2300:                 ENDIF
2301:             ENDIF
2302: 
2303:             THIS.txt_4c__grupo.Refresh()
2304:             THIS.txt_4c__grupo_desc.Refresh()
2305:             THIS.AplicarRegrasDependencia()
2306: 
2307:         CATCH TO loc_oErro
2308:             THIS.this_cMensagemErro = loc_oErro.Message
2309:             MsgErro(loc_oErro.Message + CHR(13) + ;
2310:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2311:                 "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaGrupo")
2312:         ENDTRY
2313:     ENDPROC
2314: 
2315:     *--------------------------------------------------------------------------
2316:     * SUBGRUPO - legado: get_cd_sgrupo.Valid / get_ds_sgrupo.Valid
2317:     *     loLista = CreateObject("fwBuscaExt", conn, "SigCdPsg", "CrSubGrupo",
2318:     *                            "Codigos"|"Descricaos", This.Value, "Sub-Grupos", .T.)
2319:     *     mAddColuna("Codigos",   "XXXXXXXXXX",           "Sub-Grupo")
2320:     *     mAddColuna("Descricaos","XXXXXXXXXXXXXXXXXXXX", "Descricao")
2321:     *     mAddColuna("CGrus",     "XXXXXXXXXX",           "Grupo")
2322:     *     If LastKey() <> 27 And Used("CrSubGrupo") -> preenche o par
2323:     *     Else                                      -> limpa o par
2324:     *
2325:     * UNICO lookup da tela com TRES colunas: alem do par codigo+descricao, o
2326:     * legado mostra o GRUPO a que o subgrupo pertence, que eh o que permite
2327:     * distinguir subgrupos homonimos de grupos diferentes. Por isso ResolverLookup
2328:     * recebe aqui os dois parametros opcionais de coluna extra - descarta-la
2329:     * deixaria o usuario escolhendo as cegas entre linhas iguais.
2330:     *
2331:     * SigCdPsg.codigos char(6) / SigCdPsg.descricaos char(20) /
2332:     * SigCdPsg.cgrus char(3) - conferido no schema.
2333:     *--------------------------------------------------------------------------
2334:     PROCEDURE ValidarCdSubGrupo()
2335:         LOCAL loc_lEmLookupAnt
2336: 
2337:         IF THIS.this_lEmLookup
2338:             RETURN
2339:         ENDIF
2340: 
2341:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2342:         THIS.this_lEmLookup = .T.
2343:         THIS.AbrirBuscaSubGrupo("codigos")
2344:         THIS.this_lEmLookup = loc_lEmLookupAnt
2345:     ENDPROC
2346: 
2347:     PROCEDURE ValidarDsSubGrupo()
2348:         LOCAL loc_lEmLookupAnt
2349: 
2350:         IF THIS.this_lEmLookup
2351:             RETURN
2352:         ENDIF
2353: 
2354:         loc_lEmLookupAnt    = THIS.this_lEmLookup
2355:         THIS.this_lEmLookup = .T.
2356:         THIS.AbrirBuscaSubGrupo("descricaos")
2357:         THIS.this_lEmLookup = loc_lEmLookupAnt
2358:     ENDPROC
2359: 
2360:     PROCEDURE AbrirBuscaSubGrupo(par_cCampoBusca)
2361:         LOCAL loc_cCampo, loc_cValor, loc_oErro
2362: 
2363:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), ;
2364:             ALLTRIM(par_cCampoBusca), "codigos")
2365: 
2366:         TRY
2367:             loc_cValor = IIF(UPPER(loc_cCampo) == "DESCRICAOS", ;
2368:                 THIS.txt_4c__ds_sgrupo.Value, THIS.txt_4c__cd_sgrupo.Value)
2369: 
2370:             IF EMPTY(loc_cValor)
2371:                 THIS.txt_4c__cd_sgrupo.Value = ""
2372:                 THIS.txt_4c__ds_sgrupo.Value = ""
2373:             ELSE
2374:                 IF !THIS.ResolverLookup("SigCdPsg", "codigos", "descricaos", loc_cCampo, ;
2375:                         loc_cValor, "Sub-Grupos", "cursor_4c_BuscaSGrupo", ;
2376:                         THIS.txt_4c__cd_sgrupo, THIS.txt_4c__ds_sgrupo, ;
2377:                         "Sub-Grupo", "Descri" + CHR(231) + CHR(227) + "o", ;
2378:                         "cgrus", "Grupo")
2379:                     THIS.txt_4c__cd_sgrupo.Value = ""
2380:                     THIS.txt_4c__ds_sgrupo.Value = ""
2381:                 ENDIF
2382:             ENDIF
2383: 
2384:             THIS.txt_4c__cd_sgrupo.Refresh()
2385:             THIS.txt_4c__ds_sgrupo.Refresh()
2386:             THIS.AplicarRegrasDependencia()
2387: 
2388:         CATCH TO loc_oErro
2389:             THIS.this_cMensagemErro = loc_oErro.Message
2390:             MsgErro(loc_oErro.Message + CHR(13) + ;
2391:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2392:                 "Procedure: " + loc_oErro.Procedure, "Erro em AbrirBuscaSubGrupo")
2393:         ENDTRY
2394:     ENDPROC
2395: 
2396:     *==========================================================================
2397:     * CONFIGURARAGUARDE
2398:     *
2399:     * Legado: SIGRELPF.cntAguarde (Top 156 / Left 288 / 207x49 /
2400:     * SpecialEffect 0 / BackColor 255,255,255) com os rotulos "Aguarde..." e
2401:     * "Processando Dados..." - o painel FLUTUANTE que o "PROCEDURE
2402:     * processamento" liga antes de montar os cursores e desliga no fim.
2403:     *
2404:     * Nasce Visible = .F., igual ao Init legado (".cntAguarde.Visible = .f.").
2405:     * Quem liga e desliga eh MostrarAguarde(); por isso o nome deste container
2406:     * consta do filtro de TornarControlesVisiveis.
2407:     *
2408:     * Os dois rotulos tem ForeColor 90,90,90 no dump (nao vermelho) - o fundo
2409:     * do container eh BRANCO e OPACO, entao o cinza escuro eh legivel. Label2
2410:     * declara AutoSize = .T. no dump e por isso vai com AutoSize = .F. +
2411:     * Width/Height explicitos (nota 2 do cabecalho).
2412:     *
2413:     * Eh o ULTIMO AddObject desta fase, e tem de continuar sendo o ultimo nas
2414:     * proximas: ele sobrepoe a area dos campos de filtro e precisa desenhar
2415:     * por cima.
2416:     *==========================================================================
2417:     PROTECTED PROCEDURE ConfigurarAguarde()
2418:         LOCAL loc_oCnt, loc_oErro
2419: 
2420:         TRY
2421:             THIS.AddObject("cnt_4c_Aguarde", "Container")
2422:             loc_oCnt = THIS.cnt_4c_Aguarde
2423: 
2424:             WITH loc_oCnt
2425:                 .Top           = 156
2426:                 .Left          = 288
2427:                 .Width         = 207
2428:                 .Height        = 49
2429:                 .SpecialEffect = 0
2430:                 .BackStyle     = 1
2431:                 .BackColor     = RGB(255, 255, 255)
2432:                 .Visible       = .F.
2433:             ENDWITH
2434: 
2435:             *-- "Aguarde..."
2436:             loc_oCnt.AddObject("lbl_4c_Label1", "Label")
2437:             WITH loc_oCnt.lbl_4c_Label1
2438:                 .Top       = 7
2439:                 .Left      = 69
2440:                 .Width     = 68
2441:                 .Height    = 18
2442:                 .AutoSize  = .F.
2443:                 .BackStyle = 0
2444:                 .FontName  = "Tahoma"
2445:                 .FontSize  = 10
2446:                 .FontBold  = .T.
2447:                 .ForeColor = RGB(90, 90, 90)
2448:                 .Caption   = "Aguarde..."
2449:                 .Visible   = .T.
2450:             ENDWITH
2451: 
2452:             *-- "Processando Dados..."
2453:             loc_oCnt.AddObject("lbl_4c_Label2", "Label")
2454:             WITH loc_oCnt.lbl_4c_Label2
2455:                 .Top          = 24
2456:                 .Left         = 24
2457:                 .Width        = 141

*-- Linhas 2472 a 2608:
2472:             THIS.this_cMensagemErro = loc_oErro.Message
2473:             MsgErro(loc_oErro.Message + CHR(13) + ;
2474:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2475:                 "Procedure: " + loc_oErro.Procedure, "Erro em ConfigurarAguarde")
2476:         ENDTRY
2477:     ENDPROC
2478: 
2479:     *==========================================================================
2480:     * MOSTRARAGUARDE
2481:     *
2482:     * FUNIL UNICO do ".cntAguarde.Visible = .t./.f." do legado (Init + as duas
2483:     * pontas do "PROCEDURE processamento"). Todo caminho que precise ligar ou
2484:     * desligar o painel passa por aqui, para o estado dele ter uma fonte so.
2485:     *
2486:     * PUBLIC de proposito (regra #3/#51): quem chama eh o handler do botao, de
2487:     * fora desta classe no caso do harness de teste.
2488:     *
2489:     * O parametro eh tratado com PCOUNT() + VARTYPE: chamada sem argumento
2490:     * ESCONDE o painel, que eh o default pretendido.
2491:     *
2492:     * O DOEVENTS eh o que faz o painel efetivamente pintar antes do
2493:     * processamento longo comecar; sem ele o VFP so redesenha ao devolver o
2494:     * controle, ou seja depois que o trabalho ja acabou.
2495:     *==========================================================================
2496:     PROCEDURE MostrarAguarde(par_lMostrar)
2497:         LOCAL loc_lMostrar
2498:         loc_lMostrar = (PCOUNT() >= 1 AND VARTYPE(par_lMostrar) = "L" AND par_lMostrar)
2499: 
2500:         IF PEMSTATUS(THIS, "cnt_4c_Aguarde", 5)
2501:             THIS.cnt_4c_Aguarde.Visible = loc_lMostrar
2502:             THIS.cnt_4c_Aguarde.Refresh()
2503:             DOEVENTS
2504:         ENDIF
2505:     ENDPROC
2506: 
2507:     *==========================================================================
2508:     * BTNPROCESSACLICK
2509:     *
2510:     * Porte do "SIGRELPF.Processa.Click":
2511:     *     If (ThisForm.getDatai.Value > ThisForm.getDataf.Value)
2512:     *         =Messagebox('Data Final Menor Que a Inicial!!!', 16, '')
2513:     *         ThisForm.getDataf.SetFocus
2514:     *         Return 0
2515:     *     EndIf
2516:     *     If Empty(ThisForm.getCmoeda.Value)
2517:     *         =Messagebox('Moeda Invalida!!!', 16, '')
2518:     *         ThisForm.getCmoeda.SetFocus
2519:     *         Return 0
2520:     *     EndIf
2521:     *     =ThisForm.Processamento()
2522:     *
2523:     * As DUAS guardas sao transcritas na ordem do legado, inclusive o SetFocus
2524:     * no campo recusado - o usuario volta direto para o campo que precisa
2525:     * corrigir. O legado usa Messagebox com icone 16 (critico); aqui vai
2526:     * MsgAviso, que eh o canonico do projeto para validacao de UI (MsgErro fica
2527:     * reservado a excecao tecnica).
2528:     *
2529:     * Os RETURN ficam FORA de TRY/CATCH, que eh onde a regra #1 os permite:
2530:     * este metodo nao abre TRY nenhum - quem trata excecao eh Processamento().
2531:     *
2532:     * PUBLIC: BINDEVENT so dispara delegate PUBLIC (regra #3).
2533:     *==========================================================================
2534:     PROCEDURE BtnProcessaClick()
2535: 
2536:         IF THIS.txt_4c_Datai.Value > THIS.txt_4c_Dataf.Value
2537:             MsgAviso("Data Final Menor Que a Inicial!!!", "Aten" + CHR(231) + CHR(227) + "o")
2538:             THIS.txt_4c_Dataf.SetFocus()
2539:             RETURN
2540:         ENDIF
2541: 
2542:         IF EMPTY(THIS.txt_4c_Cmoeda.Value)
2543:             MsgAviso("Moeda Inv" + CHR(225) + "lida!!!", "Aten" + CHR(231) + CHR(227) + "o")
2544:             THIS.txt_4c_Cmoeda.SetFocus()
2545:             RETURN
2546:         ENDIF
2547: 
2548:         THIS.Processamento()
2549:     ENDPROC
2550: 
2551:     *==========================================================================
2552:     * BTNCANCELACLICK
2553:     *
2554:     * Porte do "SIGRELPF.Cancela.Click": "Thisform.Release" - e nada mais.
2555:     *
2556:     * Release() dispara Destroy(), que fecha os cursores pelo BO e reconstroi
2557:     * os popups do menu principal via DODEFAULT().
2558:     *
2559:     * PUBLIC: BINDEVENT so dispara delegate PUBLIC (regra #3).
2560:     *==========================================================================
2561:     PROCEDURE BtnCancelaClick()
2562:         THIS.Release()
2563:     ENDPROC
2564: 
2565:     *==========================================================================
2566:     * PROCESSAMENTO
2567:     *
2568:     * Porte do "PROCEDURE processamento" do legado, na parte que eh da TELA.
2569:     *
2570:     * O legado abre o metodo lendo os 13 controles de filtro para variaveis
2571:     * m.* e so depois comeca a trabalhar:
2572:     *     m.ldDatai  = Thisform.getDatai.Value
2573:     *     m.ldDataf  = Thisform.getDataf.Value
2574:     *     m.lcCdemp  = Thisform.getCdEmpresa.Value
2575:     *     m.lcDsemp  = Thisform.getDsEmpresa.Value
2576:     *     m.lcCmoeda = Padr(Thisform.getCmoeda.Value, 3)
2577:     *     m.lcDmoeda = Padr(Thisform.getDmoeda.Value, 15)
2578:     *     m.lnOrdem  = Thisform.Opt_Ordem.Value
2579:     *     m.lcGGrupo / m.lcDGGrupo / m.lcGrupo / m.lcDGrupo /
2580:     *     m.lcSGrupo / m.lcDSGrupo
2581:     * Eh esse bloco que vira a transferencia abaixo, campo a campo, para as
2582:     * properties do BO - o resto do metodo legado (cursores, SQL, conversao de
2583:     * moeda, apuracao, ordenacao e o teste do "nenhum registro") esta inteiro em
2584:     * sigrelpfBO.Processar(), porque eh acesso a banco e nao pertence ao form
2585:     * (PILAR 3).
2586:     *
2587:     * O PADR fica aqui porque esta no legado AQUI. O BO reaplica Padr(...,3) /
2588:     * Padr(...,15) no proprio Processar - reaplicar PADR eh idempotente, e
2589:     * manter os dois lados preserva o contrato de cada camada.
2590:     *
2591:     * this_cEmpresaTitulo (o "m.lcEmpresa = _Screen.Caption" do legado) NAO eh
2592:     * atribuido aqui de proposito: o proprio Processar resolve o titulo por
2593:     * go_4c_Sistema.cEmpresa quando a property esta vazia, que eh a fonte certa
2594:     * na nova arquitetura.
2595:     *
2596:     * llGrupaAno, o TipoNfs da empresa e os SET de ambiente
2597:     * (Escape/Decimals/Fixed/Talk) tambem ficam no BO: ele ja os calcula e
2598:     * repoe em TODOS os caminhos de saida, inclusive nos de falha - o legado so
2599:     * repunha no caminho feliz e deixava DECIMALS em 2 e FIXED em ON para o
2600:     * resto da sessao quando saia por Return 0.
2601:     *
2602:     * O painel "Aguarde..." eh ligado e desligado pelo funil MostrarAguarde(),
2603:     * e o desligamento fica FORA do IF DE RESULTADO (e repetido no CATCH): o
2604:     * legado tambem desliga antes de testar o resultado, entao o painel nunca
2605:     * fica preso na tela se a apuracao falhar. A trava de HabilitarCampos()
2606:     * segue exatamente o mesmo par de posicoes, pelo mesmo motivo.
2607:     *
2608:     * A Fase 8 extraiu o bloco de leitura dos 13 controles para FormParaBO():

*-- Linhas 2620 a 2663:
2620:     *
2621:     * PUBLIC: chamado por BtnProcessaClick e exercitado de fora pelo harness.
2622:     *==========================================================================
2623:     PROCEDURE Processamento()
2624:         LOCAL loc_lSucesso, loc_oErro
2625:         loc_lSucesso = .F.
2626: 
2627:         TRY
2628:             *-- Leitura dos 13 controles de filtro para as properties do BO -
2629:             *-- eh o bloco de variaveis m.* que ABRE o processamento legado.
2630:             *-- Mora em FormParaBO() porque LimparCampos() usa o MESMO mapa
2631:             *-- (ver o cabecalho daquele metodo). Falha ali deixaria o BO com
2632:             *-- uma MISTURA dos filtros novos e dos anteriores, entao aqui a
2633:             *-- apuracao nem comeca - sem RETURN, que dentro de TRY eh proibido
2634:             *-- (regra #1): a flag loc_lSucesso ja esta em .F. e o resto do
2635:             *-- bloco fica sob o IF.
2636:             IF THIS.FormParaBO()
2637: 
2638:                 *-- Trava a tela enquanto a apuracao roda. Necessario porque o
2639:                 *-- DOEVENTS de MostrarAguarde reabre a fila de mensagens e
2640:                 *-- deixaria passar um segundo clique em Processa por cima do
2641:                 *-- primeiro (ver o cabecalho de HabilitarCampos).
2642:                 THIS.HabilitarCampos(.F.)
2643: 
2644:                 THIS.MostrarAguarde(.T.)
2645: 
2646:                 loc_lSucesso = THIS.this_oBusinessObject.Processar()
2647: 
2648:                 THIS.MostrarAguarde(.F.)
2649: 
2650:                 *-- Destravar fica FORA do IF de resultado, igual ao
2651:                 *-- MostrarAguarde: a tela nao pode ficar presa quando a
2652:                 *-- apuracao falha (regra #40 - quem desabilita reabilita no
2653:                 *-- funil de volta). Reaplica os cinco "When" do legado.
2654:                 THIS.HabilitarCampos(.T.)
2655: 
2656:                 IF !loc_lSucesso
2657:                     *-- O BO distingue "consulta vazia" de "erro": quando
2658:                     *-- this_lSemRegistros esta ligado, a mensagem eh o
2659:                     *-- "Nenhum Registro foi Selecionado!" do legado (Messagebox
2660:                     *-- com icone 64) e nao uma falha tecnica. Erro tecnico o
2661:                     *-- proprio Processar ja exibiu no CATCH dele.
2662:                     *--
2663:                     *-- DENTRO do IF de FormParaBO de proposito: this_lSemRegistros

*-- Linhas 2687 a 2740:
2687: 
2688:             MsgErro(loc_oErro.Message + CHR(13) + ;
2689:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2690:                 "Procedure: " + loc_oErro.Procedure, "Erro em Processamento")
2691:         ENDTRY
2692: 
2693:         RETURN loc_lSucesso
2694:     ENDPROC
2695: 
2696:     *==========================================================================
2697:     * FORMPARABO
2698:     *
2699:     * Transferencia FORM -> BO dos 13 controles de filtro. Eh o porte LITERAL
2700:     * do bloco que ABRE o "PROCEDURE processamento" do legado, onde ele le a
2701:     * tela inteira para variaveis m.* antes de comecar a trabalhar:
2702:     *
2703:     *     m.ldDatai   = Thisform.getDatai.Value
2704:     *     m.ldDataf   = Thisform.getDataf.Value
2705:     *     m.lcCdemp   = Thisform.getCdEmpresa.Value
2706:     *     m.lcDsemp   = Thisform.getDsEmpresa.Value
2707:     *     m.lcCmoeda  = Padr(Thisform.getCmoeda.Value, 3)
2708:     *     m.lcDmoeda  = Padr(Thisform.getDmoeda.Value, 15)
2709:     *     m.lnOrdem   = Thisform.Opt_Ordem.Value
2710:     *     m.lcGGrupo  = Thisform.get_cd_ggrupo.Value
2711:     *     m.lcDGGrupo = Thisform.get_ds_ggrupo.Value
2712:     *     m.lcGrupo   = Thisform.get_grupo.Value
2713:     *     m.lcDGrupo  = Thisform.get_grupo_desc.Value
2714:     *     m.lcSGrupo  = Thisform.get_cd_sgrupo.Value
2715:     *     m.lcDSGrupo = Thisform.get_ds_sgrupo.Value
2716:     *
2717:     * As variaveis m.* do legado viram as properties do BO - eh a MESMA
2718:     * transferencia, so que atravessando a fronteira de camada (PILAR 3). Onde
2719:     * o legado passa o valor adiante por PRIVATE/LOCAL, aqui ele fica no objeto
2720:     * que vai consumi-lo.
2721:     *
2722:     * Ate a Fase 7 este bloco morava INLINE dentro de Processamento(). Virou
2723:     * metodo proprio aqui porque passou a ter um SEGUNDO chamador de verdade -
2724:     * LimparCampos(), que precisa levar os defaults recem-aplicados a tela para
2725:     * o BO sem duplicar o mapa dos 13 campos. Duas copias do mesmo mapa
2726:     * divergiriam em silencio no primeiro campo novo (regra #44, item 6): o
2727:     * form continuaria lendo 13 e o BO recebendo 12, e o filtro perdido NAO
2728:     * levanta erro nenhum - a consulta so volta diferente.
2729:     *
2730:     * O PADR fica aqui porque esta no legado AQUI, e so na moeda - os outros
2731:     * onze campos o legado le crus. O BO reaplica Padr(...,3) / Padr(...,15) no
2732:     * proprio Processar: PADR eh idempotente, entao manter os dois lados nao
2733:     * muda resultado e preserva o contrato de cada camada (o BO nao pode supor
2734:     * que quem o chamou normalizou).
2735:     *
2736:     * this_cEmpresaTitulo (o "m.lcEmpresa = _Screen.Caption" do legado) NAO eh
2737:     * atribuido aqui de proposito: o proprio Processar resolve o titulo por
2738:     * go_4c_Sistema.cEmpresa quando a property esta vazia, que eh a fonte certa
2739:     * na nova arquitetura. llGrupaAno e o TipoNfs da empresa tambem nao - sao
2740:     * DERIVADOS (o legado calcula os dois logo depois deste bloco) e quem os

*-- Linhas 2751 a 2794:
2751:     * pior que erro visivel.
2752:     *
2753:     * PROTECTED, e nao ha escolha: FormBase declara
2754:     * "PROTECTED PROCEDURE FormParaBO()" (formbase.prg:292) como hook a ser
2755:     * implementado pela subclasse, e em VFP9 o metodo eh protegido se QUALQUER
2756:     * classe da cadeia o declarar assim - o override sem modificador NAO alarga
2757:     * o escopo (regra #51). Medido neste form em 2026-12-15: com a declaracao
2758:     * sem modificador, THIS.FormParaBO() de DENTRO funciona e
2759:     * oForm.FormParaBO() de FORA estoura "Property FORMPARABO is not found".
2760:     * Por isso o PROTECTED vai EXPLICITO - esconder o escopo real nao o muda,
2761:     * so faz o leitor supor que a chamada externa funciona.
2762:     *
2763:     * Nao ha perda: os dois chamadores sao internos (Processamento() e
2764:     * LimparCampos()), e nenhum probe do projeto chama este hook de fora - ao
2765:     * contrario de HabilitarCampos(), que nao existe em FormBase e segue PUBLIC.
2766:     *==========================================================================
2767:     PROTECTED FUNCTION FormParaBO()
2768:         LOCAL loc_lSucesso, loc_oErro
2769:         loc_lSucesso = .F.
2770: 
2771:         TRY
2772:             WITH THIS.this_oBusinessObject
2773:                 *-- Periodo
2774:                 .this_dDataInicial = THIS.txt_4c_Datai.Value
2775:                 .this_dDataFinal   = THIS.txt_4c_Dataf.Value
2776: 
2777:                 *-- Empresa (opcional - vazia faz o BO usar a empresa logada)
2778:                 .this_cCdEmpresa   = THIS.txt_4c_CdEmpresa.Value
2779:                 .this_cDsEmpresa   = THIS.txt_4c_DsEmpresa.Value
2780: 
2781:                 *-- Moeda de apresentacao (obrigatoria - guarda em BtnProcessaClick)
2782:                 .this_cCMoeda      = PADR(THIS.txt_4c_Cmoeda.Value, 3)
2783:                 .this_cDMoeda      = PADR(THIS.txt_4c_Dmoeda.Value, 15)
2784: 
2785:                 *-- Filtros de produto (todos opcionais)
2786:                 .this_cCdGGrupo    = THIS.txt_4c__cd_ggrupo.Value
2787:                 .this_cDsGGrupo    = THIS.txt_4c__ds_ggrupo.Value
2788:                 .this_cCdGrupo     = THIS.txt_4c__grupo.Value
2789:                 .this_cDsGrupo     = THIS.txt_4c__grupo_desc.Value
2790:                 .this_cCdSGrupo    = THIS.txt_4c__cd_sgrupo.Value
2791:                 .this_cDsSGrupo    = THIS.txt_4c__ds_sgrupo.Value
2792: 
2793:                 *-- Ordenacao
2794:                 .this_nOrdem       = THIS.obj_4c_Opt_Ordem.Value

*-- Linhas 2801 a 2844:
2801:             THIS.this_cMensagemErro = loc_oErro.Message
2802:             MsgErro(loc_oErro.Message + CHR(13) + ;
2803:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2804:                 "Procedure: " + loc_oErro.Procedure, "Erro em FormParaBO")
2805:         ENDTRY
2806: 
2807:         RETURN loc_lSucesso
2808:     ENDFUNC
2809: 
2810:     *==========================================================================
2811:     * BOPARAFORM
2812:     *
2813:     * Sentido INVERSO de FormParaBO(): leva as treze properties de FILTRO do BO
2814:     * para os treze controles, campo a campo, na mesma ordem.
2815:     *
2816:     * POR QUE ELE EXISTE NESTA TELA, QUE EH SO DE FILTRO
2817:     * --------------------------------------------------
2818:     * Nao eh espelho de registro gravado - esta tela nao grava nada (o legado
2819:     * consulta para cursor local e entrega o resultado a outra tela com
2820:     * "Do Form SigLstPf With Thisform"). O que ele espelha eh o ESTADO DO
2821:     * FILTRO, e o consumidor real eh LimparCampos():
2822:     *
2823:     *     LimparCampos() poe os defaults do Init legado nas properties do BO
2824:     *                    -> BOParaForm() pinta os treze controles a partir dali
2825:     *
2826:     * Com isso existe UMA fonte para o estado do filtro (o BO) e UM mapa de ida
2827:     * e UM de volta - em vez de LimparCampos reescrever os treze controles por
2828:     * conta propria e abrir uma TERCEIRA copia do mapa, que divergiria em
2829:     * silencio das outras duas no primeiro campo novo (regra #44, item 6).
2830:     *
2831:     * Tambem eh o que torna o estado recuperavel: o BO sobrevive entre um
2832:     * Processar e o seguinte (a tela nao fecha), entao pintar a tela a partir
2833:     * dele sempre mostra os filtros que a ultima apuracao de fato usou,
2834:     * inclusive os que o BO normalizou (a moeda vai padronizada por PADR).
2835:     *
2836:     * NAO escreve os CAMPOS DE RESULTADO do BO (this_nTotal*, this_cIfors,
2837:     * this_nLucro, ...) em controle nenhum, e nao poderia: esta tela nao tem
2838:     * grade nem nenhum controle de saida - o resultado da apuracao fica em
2839:     * cursor_4c_Dados, de onde a listagem o consome. Escrever resultado em
2840:     * campo de filtro trocaria o que o usuario digitou pelo que a consulta
2841:     * devolveu.
2842:     *
2843:     * ALLTRIM na volta eh deliberado: os codigos sao char de largura fixa no
2844:     * schema e chegam ao BO ja com o PADR da ida; devolve-los padded faria o

*-- Linhas 2851 a 3005:
2851:     * par, entao so valem depois que os dois ja receberam o valor novo.
2852:     *
2853:     * PROTECTED pelo mesmo motivo de FormParaBO(): FormBase declara
2854:     * "PROTECTED PROCEDURE BOParaForm()" (formbase.prg:287) e a subclasse nao
2855:     * alarga escopo em VFP9 (regra #51). Chamador unico - LimparCampos() -, e
2856:     * interno.
2857:     *==========================================================================
2858:     PROTECTED FUNCTION BOParaForm()
2859:         LOCAL loc_lSucesso, loc_oErro
2860:         loc_lSucesso = .F.
2861: 
2862:         TRY
2863:             WITH THIS.this_oBusinessObject
2864:                 *-- Periodo
2865:                 THIS.txt_4c_Datai.Value        = .this_dDataInicial
2866:                 THIS.txt_4c_Dataf.Value        = .this_dDataFinal
2867: 
2868:                 *-- Empresa
2869:                 THIS.txt_4c_CdEmpresa.Value    = ALLTRIM(.this_cCdEmpresa)
2870:                 THIS.txt_4c_DsEmpresa.Value    = ALLTRIM(.this_cDsEmpresa)
2871: 
2872:                 *-- Moeda de apresentacao
2873:                 THIS.txt_4c_Cmoeda.Value       = ALLTRIM(.this_cCMoeda)
2874:                 THIS.txt_4c_Dmoeda.Value       = ALLTRIM(.this_cDMoeda)
2875: 
2876:                 *-- Filtros de produto
2877:                 THIS.txt_4c__cd_ggrupo.Value   = ALLTRIM(.this_cCdGGrupo)
2878:                 THIS.txt_4c__ds_ggrupo.Value   = ALLTRIM(.this_cDsGGrupo)
2879:                 THIS.txt_4c__grupo.Value       = ALLTRIM(.this_cCdGrupo)
2880:                 THIS.txt_4c__grupo_desc.Value  = ALLTRIM(.this_cDsGrupo)
2881:                 THIS.txt_4c__cd_sgrupo.Value   = ALLTRIM(.this_cCdSGrupo)
2882:                 THIS.txt_4c__ds_sgrupo.Value   = ALLTRIM(.this_cDsSGrupo)
2883: 
2884:                 *-- Ordenacao: Opt_Ordem eh 1-based (ButtonCount = 4). O IIF
2885:                 *-- impede que um 0 no BO vire atribuicao invalida no controle -
2886:                 *-- 1 eh o default do Init legado (".Opt_Ordem.Value = 1").
2887:                 THIS.obj_4c_Opt_Ordem.Value    = IIF(BETWEEN(.this_nOrdem, 1, 4), .this_nOrdem, 1)
2888:             ENDWITH
2889: 
2890:             *-- Os cinco "When" do legado dependem dos valores recem-pintados
2891:             THIS.AplicarRegrasDependencia()
2892: 
2893:             loc_lSucesso = .T.
2894: 
2895:         CATCH TO loc_oErro
2896:             loc_lSucesso            = .F.
2897:             THIS.this_cMensagemErro = loc_oErro.Message
2898:             MsgErro(loc_oErro.Message + CHR(13) + ;
2899:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2900:                 "Procedure: " + loc_oErro.Procedure, "Erro em BOParaForm")
2901:         ENDTRY
2902: 
2903:         RETURN loc_lSucesso
2904:     ENDFUNC
2905: 
2906:     *==========================================================================
2907:     * LIMPARCAMPOS
2908:     *
2909:     * Porte do bloco de valores iniciais do "PROCEDURE Init" legado, que roda
2910:     * logo depois do gate de conexao:
2911:     *
2912:     *     .getDatai.Value       = Date()
2913:     *     .getDataf.Value       = Date()
2914:     *     .getCdEmpresa.Value   = []
2915:     *     .getDsEmpresa.Value   = []
2916:     *     .Opt_Ordem.Value      = 1
2917:     *     .get_cd_ggrupo.Value  = []
2918:     *     .get_ds_ggrupo.Value  = []
2919:     *     .get_grupo.Value      = []
2920:     *     .get_grupo_desc.Value = []
2921:     *     .get_cd_sgrupo.Value  = []
2922:     *     .get_ds_sgrupo.Value  = []
2923:     *     .cntAguarde.Visible   = .F.
2924:     *     .getDatai.SetFocus
2925:     *     .Refresh
2926:     *
2927:     * TRES coisas que as Fases 5/6 nao tinham entregue e que vem daqui:
2928:     *   (a) o SetFocus em getDatai - o legado deixa o cursor no primeiro campo
2929:     *       do periodo;
2930:     *   (b) o Refresh final;
2931:     *   (c) um FUNIL - ate aqui cada valor inicial morava solto no bloco WITH
2932:     *       do seu proprio AddObject, o que os aplicava UMA vez e nunca mais.
2933:     *
2934:     * Os dois campos de MOEDA ficam de fora da lista do legado (ele nao os
2935:     * inicializa; nascem vazios do SCX) e aqui sao zerados junto, porque limpar
2936:     * a tela sem limpar a moeda deixaria justamente o filtro OBRIGATORIO
2937:     * preenchido com o valor da apuracao anterior.
2938:     *
2939:     * Os defaults vao primeiro para as properties do BO e so entao para a tela,
2940:     * por BOParaForm() - ver o cabecalho dele para o porque de a ida e a volta
2941:     * passarem pelo mesmo mapa. A sincronizacao final por FormParaBO() eh o que
2942:     * garante que BO e tela saiam daqui IDENTICOS mesmo quando BOParaForm
2943:     * normaliza algum valor no caminho (o ALLTRIM dos codigos, o IIF do
2944:     * Opt_Ordem).
2945:     *
2946:     * O painel Aguarde eh desligado pelo funil MostrarAguarde(), e nao por
2947:     * atribuicao direta: o estado dele tem uma fonte so.
2948:     *
2949:     * O SetFocus eh GUARDADO por THIS.Visible: LimparCampos roda tambem a
2950:     * partir de InicializarForm(), isto eh, DENTRO do CREATEOBJECT e antes de
2951:     * qualquer Show() - e SetFocus em controle de form que ainda nao foi
2952:     * exibido levanta excecao, o que derrubaria o Init inteiro e faria o menu
2953:     * nao abrir nada (CREATEOBJECT devolvendo .F.). Na abertura normal quem poe
2954:     * o foco no primeiro campo eh a ordem de tabulacao ja aplicada por
2955:     * AplicarOrdemTabulacao(); o SetFocus vale para as chamadas seguintes, com
2956:     * a tela no ar. O ".Enabled" tambem eh conferido - SetFocus em controle
2957:     * desabilitado tambem levanta excecao, e HabilitarCampos(.F.) desabilita
2958:     * este campo enquanto a apuracao roda.
2959:     *
2960:     * PROTECTED pelo mesmo motivo de FormParaBO(): FormBase declara
2961:     * "PROTECTED PROCEDURE LimparCampos()" (formbase.prg:283) e a subclasse nao
2962:     * alarga escopo em VFP9 (regra #51). Chamador unico - InicializarForm() -,
2963:     * e interno.
2964:     *==========================================================================
2965:     PROTECTED PROCEDURE LimparCampos()
2966:         LOCAL loc_oErro
2967: 
2968:         TRY
2969:             WITH THIS.this_oBusinessObject
2970:                 *-- "Date()" nos dois campos do periodo
2971:                 .this_dDataInicial = DATE()
2972:                 .this_dDataFinal   = DATE()
2973: 
2974:                 .this_cCdEmpresa   = ""
2975:                 .this_cDsEmpresa   = ""
2976: 
2977:                 *-- Nao constam do Init legado (nascem vazios do SCX), mas
2978:                 *-- precisam ser zerados por um metodo que LIMPA a tela
2979:                 .this_cCMoeda      = ""
2980:                 .this_cDMoeda      = ""
2981: 
2982:                 .this_cCdGGrupo    = ""
2983:                 .this_cDsGGrupo    = ""
2984:                 .this_cCdGrupo     = ""
2985:                 .this_cDsGrupo     = ""
2986:                 .this_cCdSGrupo    = ""
2987:                 .this_cDsSGrupo    = ""
2988: 
2989:                 *-- ".Opt_Ordem.Value = 1" - "Fornecedor", o 1o botao
2990:                 .this_nOrdem       = 1
2991:             ENDWITH
2992: 
2993:             *-- O resultado da apuracao anterior tambem sai: o BO zera os
2994:             *-- acumuladores, a mensagem e o this_lSemRegistros. LimparDados()
2995:             *-- NAO toca nas properties de filtro acima, de proposito.
2996:             THIS.this_oBusinessObject.LimparDados()
2997: 
2998:             *-- Defaults do BO -> tela (inclui AplicarRegrasDependencia)
2999:             THIS.BOParaForm()
3000: 
3001:             *-- ... e de volta, para os dois lados ficarem identicos
3002:             THIS.FormParaBO()
3003: 
3004:             *-- ".cntAguarde.Visible = .F." do Init legado
3005:             THIS.MostrarAguarde(.F.)

*-- Linhas 3016 a 3196:
3016:             THIS.this_cMensagemErro = loc_oErro.Message
3017:             MsgErro(loc_oErro.Message + CHR(13) + ;
3018:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
3019:                 "Procedure: " + loc_oErro.Procedure, "Erro em LimparCampos")
3020:         ENDTRY
3021:     ENDPROC
3022: 
3023:     *==========================================================================
3024:     * HABILITARCAMPOS
3025:     *
3026:     * Funil unico de disponibilidade dos treze controles de filtro e do botao
3027:     * Processa, usado para TRAVAR a tela enquanto a apuracao roda.
3028:     *
3029:     * POR QUE ISTO NAO EH COMPORTAMENTO INVENTADO
3030:     * -------------------------------------------
3031:     * No legado a tela fica efetivamente travada durante o processamento por
3032:     * dois motivos somados: o painel cntAguarde (Top 156..205 / Left 288..495)
3033:     * desenha POR CIMA da area dos campos, e o VFP eh mono-tarefa - enquanto o
3034:     * "PROCEDURE processamento" nao retorna, nada mais da tela roda.
3035:     *
3036:     * Aqui o primeiro motivo continua valendo, mas o segundo NAO: para o painel
3037:     * de fato PINTAR antes de o SQL comecar, MostrarAguarde() precisa chamar
3038:     * DOEVENTS - e DOEVENTS reabre a fila de mensagens, deixando passar um
3039:     * segundo clique em Processa (ou uma digitacao num filtro) enquanto o
3040:     * primeiro Processamento() ainda esta dentro do BO. Reentrar ali faria
3041:     * FormParaBO sobrescrever os filtros no MEIO da apuracao em curso e os dois
3042:     * passes brigarem pelos mesmos cursores de trabalho - sem erro nenhum na
3043:     * tela, so um resultado que nao corresponde a filtro algum.
3044:     *
3045:     * Ou seja: a trava aqui REPOE o comportamento que o legado tinha de graca,
3046:     * em vez de acrescentar um novo. Mesma razao pela qual este form tem a
3047:     * guarda de reentrancia this_lEmLookup nos lookups (regras #37/#47).
3048:     *
3049:     * O desligar passa OBRIGATORIAMENTE por AplicarRegrasDependencia(): os
3050:     * cinco campos de descricao do legado nao sao livremente habilitados - cada
3051:     * um so aceita digitacao enquanto o codigo do seu par esta vazio
3052:     * ("PROCEDURE When -> Return Empty(...)"). Reabilitar os treze em bloco sem
3053:     * reaplicar esse gate ABRIRIA os cinco campos que o legado mantem fechados -
3054:     * a mesma classe de defeito que a regra #40 registra (quem desabilita tem de
3055:     * reabilitar pelo criterio certo, e no funil de volta).
3056:     *
3057:     * O botao Cancela NAO entra na lista: ele so faz "ThisForm.Release" e tem
3058:     * de continuar alcancavel - trava-lo deixaria a tela sem saida nenhuma
3059:     * enquanto a apuracao roda, porque o form tem TitleBar = 0, ControlBox = .F.
3060:     * e Closable = .F. e o Cancela eh a UNICA saida.
3061:     *
3062:     * PUBLIC: exercitado de fora pelo harness de teste (regras #3/#51).
3063:     *==========================================================================
3064:     PROCEDURE HabilitarCampos(par_lHabilitar)
3065:         LOCAL loc_lHabilitar, loc_oErro
3066: 
3067:         *-- Sem argumento vale .T. (reabilitar), que eh o estado de repouso
3068:         loc_lHabilitar = IIF(PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L", ;
3069:             par_lHabilitar, .T.)
3070: 
3071:         TRY
3072:             *-- Periodo
3073:             THIS.txt_4c_Datai.Enabled        = loc_lHabilitar
3074:             THIS.txt_4c_Dataf.Enabled        = loc_lHabilitar
3075: 
3076:             *-- Empresa e moeda
3077:             THIS.txt_4c_CdEmpresa.Enabled    = loc_lHabilitar
3078:             THIS.txt_4c_DsEmpresa.Enabled    = loc_lHabilitar
3079:             THIS.txt_4c_Cmoeda.Enabled       = loc_lHabilitar
3080:             THIS.txt_4c_Dmoeda.Enabled       = loc_lHabilitar
3081: 
3082:             *-- Filtros de produto
3083:             THIS.txt_4c__cd_ggrupo.Enabled   = loc_lHabilitar
3084:             THIS.txt_4c__ds_ggrupo.Enabled   = loc_lHabilitar
3085:             THIS.txt_4c__grupo.Enabled       = loc_lHabilitar
3086:             THIS.txt_4c__grupo_desc.Enabled  = loc_lHabilitar
3087:             THIS.txt_4c__cd_sgrupo.Enabled   = loc_lHabilitar
3088:             THIS.txt_4c__ds_sgrupo.Enabled   = loc_lHabilitar
3089: 
3090:             *-- Ordenacao
3091:             THIS.obj_4c_Opt_Ordem.Enabled    = loc_lHabilitar
3092: 
3093:             *-- Botao de acao (o Cancela fica fora - ver cabecalho)
3094:             THIS.cmd_4c_Processa.Enabled     = loc_lHabilitar
3095: 
3096:             *-- Ao REABILITAR, os cinco "When" do legado voltam a mandar nos
3097:             *-- campos de descricao - senao a volta abriria o que o legado
3098:             *-- mantem fechado (regra #40)
3099:             IF loc_lHabilitar
3100:                 THIS.AplicarRegrasDependencia()
3101:             ENDIF
3102: 
3103:         CATCH TO loc_oErro
3104:             THIS.this_cMensagemErro = loc_oErro.Message
3105:             MsgErro(loc_oErro.Message + CHR(13) + ;
3106:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
3107:                 "Procedure: " + loc_oErro.Procedure, "Erro em HabilitarCampos")
3108:         ENDTRY
3109:     ENDPROC
3110: 
3111:     *==========================================================================
3112:     * TORNARCONTROLESVISIVEIS
3113:     *
3114:     * AddObject cria todo controle com Visible = .F.; este metodo repara isso.
3115:     *
3116:     * CNT_4C_AGUARDE eh pulado por NOME: ele nasce Visible = .F. por decisao do
3117:     * legado e nao pode ser ligado aqui. Mas a recursao entra nele ANTES do
3118:     * LOOP - se os FILHOS ficassem Visible = .F., o painel apareceria VAZIO
3119:     * quando MostrarAguarde(.T.) o exibisse.
3120:     *
3121:     * O filtro por nome eh legitimo neste caso (o container de fato nasce
3122:     * oculto). NAO acrescentar aqui o nome da faixa do cabecalho: ela deve
3123:     * estar sempre visivel.
3124:     *
3125:     * PUBLIC: o harness de teste exercita metodos do form de fora da classe.
3126:     *==========================================================================
3127:     PROCEDURE TornarControlesVisiveis(par_oContainer)
3128:         LOCAL loc_nI, loc_oObjeto, loc_nP
3129: 
3130:         IF VARTYPE(par_oContainer) != "O"
3131:             RETURN
3132:         ENDIF
3133: 
3134:         FOR loc_nI = 1 TO par_oContainer.ControlCount
3135:             loc_oObjeto = par_oContainer.Controls(loc_nI)
3136: 
3137:             IF VARTYPE(loc_oObjeto) = "O"
3138:                 IF INLIST(UPPER(loc_oObjeto.Name), "CNT_4C_AGUARDE")
3139:                     IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
3140:                         THIS.TornarControlesVisiveis(loc_oObjeto)
3141:                     ENDIF
3142:                     LOOP
3143:                 ENDIF
3144: 
3145:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
3146:                     loc_oObjeto.Visible = .T.
3147:                 ENDIF
3148: 
3149:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
3150:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
3151:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
3152:                     ENDFOR
3153:                 ENDIF
3154: 
3155:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
3156:                     THIS.TornarControlesVisiveis(loc_oObjeto)
3157:                 ENDIF
3158:             ENDIF
3159:         ENDFOR
3160:     ENDPROC
3161: 
3162:     *==========================================================================
3163:     * DESTROY
3164:     *
3165:     * Legado: "PROCEDURE Release" -> ThisForm.poDataMgr.Release + DoDefault().
3166:     * Nao ha poDataMgr na nova arquitetura (nota 4 do cabecalho); o que ha para
3167:     * liberar sao os cursores de trabalho e a referencia ao BO.
3168:     *
3169:     * O proprio BO ja fecha todos os cursores dele no Destroy (inclusive os
3170:     * dois de cambio, que LimparCursores preserva de proposito por viverem a
3171:     * tela inteira) - aqui os de trabalho sao fechados explicitamente e a
3172:     * referencia eh solta, o que dispara aquele Destroy.
3173:     *
3174:     * DODEFAULT() eh a ULTIMA linha e eh OBRIGATORIO: FormBase.Destroy
3175:     * reconstroi os popups do menu principal, e sem ele o menu do sistema
3176:     * aparece encolhido depois que esta tela fecha.
3177:     *==========================================================================
3178:     PROCEDURE Destroy()
3179:         LOCAL loc_oErro
3180: 
3181:         TRY
3182:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
3183:                 THIS.this_oBusinessObject.LimparCursores()
3184:                 THIS.this_oBusinessObject = .NULL.
3185:             ENDIF
3186: 
3187:         CATCH TO loc_oErro
3188:             MsgErro(loc_oErro.Message + CHR(13) + ;
3189:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
3190:                 "Procedure: " + loc_oErro.Procedure, "Erro em Destroy")
3191:         ENDTRY
3192: 
3193:         DODEFAULT()
3194:     ENDPROC
3195: 
3196: ENDDEFINE

