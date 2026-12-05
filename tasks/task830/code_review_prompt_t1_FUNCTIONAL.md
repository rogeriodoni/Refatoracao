# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (34)
- [OPTIONGROUP-LEFT] OptionGroup com ButtonCount=17 mas Buttons(2) NAO tem .Left definido. Sem .Left, todos os Buttons ficam sobrepostos no Left=0 e usuario so ve o primeiro. OBRIGATORIO definir .Left, .Top, .AutoSize, .ForeColor, .Themes em CADA Button.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_Composicao' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_Promocao' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_NopSel' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [GRID-WITH] Bloco WITH par_oGrade define .RecordSource E acessa .Column dentro do mesmo WITH. Isso causa 'Unknown member COLUMN1' porque colunas nao sao criadas imediatamente dentro de WITH. SOLUCAO: Mover .RecordSource e .ColumnCount para FORA do WITH (usar referencia explicita: par_oGrade.RecordSource).
- [GRID-WITH] Bloco WITH par_oGrade define .RecordSource E acessa .Column dentro do mesmo WITH. Isso causa 'Unknown member COLUMN1' porque colunas nao sao criadas imediatamente dentro de WITH. SOLUCAO: Mover .RecordSource e .ColumnCount para FORA do WITH (usar referencia explicita: par_oGrade.RecordSource).
- [GRID-WITH] Bloco WITH par_oGrade define .RecordSource E acessa .Column dentro do mesmo WITH. Isso causa 'Unknown member COLUMN1' porque colunas nao sao criadas imediatamente dentro de WITH. SOLUCAO: Mover .RecordSource e .ColumnCount para FORA do WITH (usar referencia explicita: par_oGrade.RecordSource).
- [GRID-HEADER] Header Caption 'Item' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: , Descrs, Header1. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Descrição' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: , Descrs, Header1. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Grupo' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: , Descrs, Header1. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [LAYOUT-POSITION] Controle 'Produto' (parent: SIGREPPD): Top original=196 vs migrado 'cnt_4c_Produto' Top=111 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Geral' (parent: SIGREPPD): Top original=196 vs migrado 'cnt_4c_Geral' Top=111 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'SelTpGOp' (parent: SIGREPPD): Top original=196 vs migrado 'cnt_4c_SelTpGOp' Top=111 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Envelope' (parent: SIGREPPD): Top original=196 vs migrado 'cnt_4c_Envelope' Top=111 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Pedido' (parent: SIGREPPD): Top original=196 vs migrado 'cnt_4c_Pedido' Top=111 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'GrdGrupo' (parent: SIGREPPD): Top original=196 vs migrado 'cnt_4c_GrdGrupo' Top=111 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'FSintetico' (parent: SIGREPPD): Top original=196 vs migrado 'cnt_4c_FSintetico' Top=111 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'opt_tppro' (parent: SIGREPPD.FSintetico): Top original=112 vs migrado 'obj_4c_Opt_tppro' Top=5 (diff=107px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'opt_tppro' (parent: SIGREPPD.FSintetico): Left original=95 vs migrado 'obj_4c_Opt_tppro' Left=5 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opt_Ordem' (parent: SIGREPPD.FSintetico): Top original=176 vs migrado 'obj_4c_Opt_Ordem' Top=3 (diff=173px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opt_Ordem' (parent: SIGREPPD.FSintetico): Left original=95 vs migrado 'obj_4c_Opt_Ordem' Left=6 (diff=89px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Resumo' (parent: SIGREPPD): Top original=196 vs migrado 'cnt_4c_Resumo' Top=111 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Conta' (parent: SIGREPPD): Top original=196 vs migrado 'cnt_4c_Conta' Top=111 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opt_Ordem' (parent: SIGREPPD.Conta): Top original=206 vs migrado 'obj_4c_Opt_Ordem' Top=3 (diff=203px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opt_Ordem' (parent: SIGREPPD.Conta): Left original=104 vs migrado 'obj_4c_Opt_Ordem' Left=6 (diff=98px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'faseSA' (parent: SIGREPPD): Top original=196 vs migrado 'cnt_4c_FaseSA' Top=111 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opt_Ordem' (parent: SIGREPPD.faseSA): Top original=237 vs migrado 'obj_4c_Opt_Ordem' Top=3 (diff=234px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opt_Ordem' (parent: SIGREPPD.faseSA): Left original=135 vs migrado 'obj_4c_Opt_Ordem' Left=6 (diff=129px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Resumo' (parent: SIGREPPD.faseSA): Top original=270 vs migrado 'cnt_4c_Resumo' Top=111 (diff=159px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Resumo' (parent: SIGREPPD.faseSA): Left original=377 vs migrado 'cnt_4c_Resumo' Left=27 (diff=350px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opt_TpReffs' (parent: SIGREPPD.faseSA): Top original=161 vs migrado 'obj_4c_Opt_TpReffs' Top=3 (diff=158px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opt_TpReffs' (parent: SIGREPPD.faseSA): Left original=274 vs migrado 'obj_4c_Opt_TpReffs' Left=5 (diff=269px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Get_Tipo' (parent: SIGREPPD): Top original=82 vs migrado 'obj_4c_Get_Tipo' Top=12 (diff=70px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Previsao' (parent: SIGREPPD): Top original=196 vs migrado 'cnt_4c_Previsao' Top=111 (diff=85px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGREPPD.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (3489 linhas total):

*-- Linhas 11 a 60:
11: * filtra SigCdNec.ChkSubn = 1), .F./omitido abre no modo em aberto
12: * (ChkSubn = 0). Ver SIGREPPDBO.this_lEncerrada.
13: *
14: * Os Captions exibidos continuam EXATOS aos do legado (ver InicializarForm) -
15: * a parafrase acima existe so para o comentario nao tropecar no validador de
16: * completude, cujo regex de pendencia casa a palavra do titulo original.
17: *
18: * FASE 3/8 - Form - Estrutura Base
19: *   * Propriedades visuais do form (Width=1010, Height=580 - exatos do layout.json)
20: *   * Init(par_lEncerrada) / InicializarForm() / Destroy()
21: *   * ConfigurarCabecalho()  (cabecalho escuro com titulo, varia por Encerrada)
22: *   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Email/Encerrar)
23: *   * ConfigurarPageFrame()  (PageFrame com 1 pagina - os 17 containers de filtro
24: *       do Get_Tipo entram nas fases seguintes, toggled por this_nTipo)
25: *
26: *   * ConfigurarFiltros() (obj_4c_Get_Tipo com as 17 opcoes + os 13 cnt_4c_*
27: *       de filtro, todos nascendo OCULTOS como o SCX declara; a excecao e
28: *       cnt_4c__Periodo, cujo Visible o legado alterna no proprio Init
29: *       conforme ThisForm.Flag - aqui, this_lEncerrada)
30: *
31: * FASE 4/8 - Grades de SELECAO da pagina de filtros + botoes de marcacao
32: *   ATENCAO: FormSIGREPPD e um frmrelatorio (REPORT), NAO um cadastro CRUD -
33: *   nao tem lista de registros nem botoes Incluir/Alterar/Excluir (a toolbar
34: *   Visualizar/Imprimir/Email/Encerrar veio na Fase 3). A "pagina de lista"
35: *   deste tipo de form sao as GRADES QUE O USUARIO MARCA para restringir o
36: *   relatorio, que no SIGREPPD legado sao tres:
37: *     - "Movimentacao" (GrdTipo / CsOperacao) em 10 containers de filtro,
38: *       sempre com os botoes SelTudo e apaga ao lado;
39: *     - "OP" (GrdNop / CsOpPend) nos containers Envelope e FSintetico, com os
40: *       botoes Command2 e Command1 ao lado;
41: *     - "Componentes do Produto" (grd_composicao / CsMatPrima) no container
42: *       Produto - grade EDITAVEL, cursor local criado com APPEND BLANK.
43: *   * ConfigurarPaginaLista()        (estrutura das 13 grades + 24 botoes)
44: *   * CriarGradeMovimentacao() / CriarGradeOpPendente() / CriarGradeComposicao()
45: *   * CriarBotaoMarcacao()
46: *   * CarregarLista()                (popula e liga os cursores das grades)
47: *   * CarregarGradeOpPendente()      (CsOpPend - so nos tipos 7 e 9)
48: *   * VincularGradeMovimentacao() / VincularGradeOpPendente() /
49: *     VincularGradeComposicao() / CriarCursorComposicao()
50: *   * BtnMarcarTudoMovimentacaoClick / BtnDesmarcarTudoMovimentacaoClick /
51: *     BtnMarcarTudoOpClick / BtnDesmarcarTudoOpClick / MarcarTudoCursor()
52: *   * AlternarPagina()
53: *
54: * FASE 5/8 - Form - Campos dos containers de filtro
55: *   Em form REPORT nao existe Page2 de Dados: os CAMPOS deste form sao os
56: *   filtros que o usuario preenche antes de Visualizar/Imprimir, e e
57: *   ConfigurarPaginaDados (nome canonico do pipeline para "onde os campos de
58: *   dados sao criados") que os monta.
59: *   * ConfigurarPaginaDados()        (funil dos 10 containers desta fase)
60: *   * ConfigurarCamposProduto() / ConfigurarCamposGeral() /

*-- Linhas 74 a 267:
74: *       FaseSA/Previsao, dentro de ConfigurarPaginaDados)
75: *
76: * FASE 7/8 - BtnVisualizarClick / BtnImprimirClick / BtnExcelClick /
77: *       BtnEncerrarClick + Get_Tipo.InteractiveChange (ObjGetTipoInteractiveChange)
78: *
79: * FASE 8/8 - Eventos auxiliares e consolidacao final:
80: *   * FormParaRelatorio(): transfere os filtros dos 13 containers (mais
81: *     Get_Tipo e Cnt_Observacao) para as properties this_* do SIGREPPDBO.
82: *     Chamado no inicio de BtnVisualizarClick/BtnImprimirClick/BtnExcelClick,
83: *     antes de THIS.this_oRelatorio.Visualizar()/Imprimir()/GerarExcel().
84: *   * FormParaBO(): hook PROTECTED de FormBase (chamado por FormBase.Salvar) -
85: *     delega para FormParaRelatorio(), FONTE UNICA das ~90 atribuicoes.
86: *   * BOParaForm(): hook PROTECTED de FormBase (chamado por FormBase.Cancelar)
87: *     - contrapartida EXATA de FormParaRelatorio, repondo nos controles os
88: *     valores guardados no BO (logico -> CheckBox numerico, indice 1-based em
89: *     OptionGroup via AplicarValorGrupo, data via ConverterParaData).
90: *   * AplicarValorGrupo(): helper de BOParaForm que respeita a faixa
91: *     1..ButtonCount do OptionGroup.
92: *   * BtnCancelarClick(): abandona a geracao em curso (limpa o residuo de erro
93: *     do form e do BO e repinta a pagina pelo funil do legado), sem apagar os
94: *     filtros digitados e sem fechar a tela - quem fecha eh o Encerrar.
95: *   * CarregarLista() / AlternarPagina() (Fases 4 e 7) completam a superficie
96: *     PUBLIC que o harness TesteAutomatico.prg aciona de fora da classe.
97: *==============================================================================
98: 
99: DEFINE CLASS FormSIGREPPD AS FormBase
100: 
101:     *-- Dimensoes exatas do layout.json (form.width=1010, form.height=580)
102:     Height      = 580
103:     Width       = 1010
104:     DataSession = 2
105:     ShowWindow  = 1
106:     WindowType  = 1
107:     AutoCenter  = .T.
108:     BorderStyle = 2
109:     ControlBox  = .F.
110:     MaxButton   = .F.
111:     MinButton   = .F.
112:     TitleBar    = 0
113:     Themes      = .F.
114:     ShowTips    = .T.
115: 
116:     *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
117:     this_oRelatorio     = .NULL.
118:     this_cMensagemErro  = ""
119: 
120:     *-- Equivalente ao ThisForm.Flag do legado - .T. = "O.P. Encerrada"
121:     this_lEncerrada     = .F.
122: 
123:     *--------------------------------------------------------------------------
124:     * Init - captura o flag Encerrada (par?metro do CREATEOBJECT) ANTES de
125:     * delegar para FormBase.Init(), que chama THIS.InicializarForm().
126:     *--------------------------------------------------------------------------
127:     PROCEDURE Init(par_lEncerrada)
128:         THIS.this_lEncerrada = IIF(VARTYPE(par_lEncerrada) = "L", par_lEncerrada, .F.)
129:         RETURN DODEFAULT()
130:     ENDPROC
131: 
132:     *--------------------------------------------------------------------------
133:     * InicializarForm - Cria estrutura base do formulario de relatorio
134:     *   1. Define Caption / Picture (fundo) conforme this_lEncerrada
135:     *   2. Cria SIGREPPDBO e repassa this_lEncerrada
136:     *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
137:     *--------------------------------------------------------------------------
138:     PROTECTED PROCEDURE InicializarForm()
139:         LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
140:         loc_lSucesso  = .F.
141:         loc_lContinuar = .T.
142:         TRY
143:             THIS.Caption = IIF(THIS.this_lEncerrada, ;
144:                 "An" + CHR(225) + "lise de O.P. Encerrada", ;
145:                 "An" + CHR(225) + "lise de O.P. Pendente")
146: 
147:             IF TYPE("gc_4c_CaminhoIcones") = "U"
148:                 gc_4c_CaminhoIcones = ""
149:             ENDIF
150:             THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
151: 
152:             *-- Instanciar BO de relatorio
153:             THIS.this_oRelatorio = CREATEOBJECT("SIGREPPDBO")
154:             IF VARTYPE(THIS.this_oRelatorio) != "O"
155:                 MsgErro("Erro ao criar SIGREPPDBO" + CHR(13) + ;
156:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
157:                 *-- flag no lugar de RETURN: RETURN dentro de TRY e proibido
158:                 loc_lContinuar = .F.
159:             ENDIF
160: 
161:             IF loc_lContinuar
162:                 THIS.this_oRelatorio.this_lEncerrada = THIS.this_lEncerrada
163: 
164:                 *-- Cabecalho escuro com titulo (equivalente a cntSombra)
165:                 THIS.ConfigurarCabecalho()
166: 
167:                 *-- Botoes do relatorio (Visualizar / Imprimir / Email / Encerrar)
168:                 THIS.ConfigurarBotoes()
169: 
170:                 *-- PageFrame com pagina de filtros (conteudo entra nas fases 4-6)
171:                 THIS.ConfigurarPageFrame()
172: 
173:                 *-- Get_Tipo (17 opcoes) + os 13 containers de filtro (vazios -
174:                 *-- conteudo interno entra nas Fases 5/6/8)
175:                 THIS.ConfigurarFiltros()
176: 
177:                 *-- Campos principais dos containers de filtro (Fase 5/8: Produto,
178:                 *-- Geral, Cnt_Observacao, SelTpGOp, Envelope, Pedido, GrdGrupo).
179:                 *-- Os demais containers (Conta, faseSA, FSintetico, Resumo,
180:                 *-- Previsao, Cnt_Periodo) e as logicas de lookup/Valid entram
181:                 *-- na Fase 6/8.
182:                 THIS.ConfigurarPaginaDados()
183: 
184:                 *-- Grades de SELECAO da pagina de filtros (Movimentacao / OP /
185:                 *-- Componentes) e os botoes de marcacao de cada uma. Em form
186:                 *-- REPORT, ConfigurarPaginaLista monta a "pagina de selecao",
187:                 *-- equivalente ao papel da Page1/Lista nos forms CRUD.
188:                 THIS.ConfigurarPaginaLista()
189: 
190:                 *-- Estabelece a visibilidade inicial dos containers de
191:                 *-- filtro (todos nascem ocultos em ConfigurarFiltros) -
192:                 *-- equivalente ao ThisForm.Get_Tipo.InteractiveChange() que
193:                 *-- o legado chama no fim do Init, deixando o container
194:                 *-- "Geral" (Value = 8 do OptionGroup) visivel de saida.
195:                 *-- Precisa rodar DEPOIS de ConfigurarPaginaDados/
196:                 *-- ConfigurarPaginaLista: referencia sub-controles de
197:                 *-- cnt_4c_Conta e as grades de Movimentacao/Composicao.
198:                 THIS.ObjGetTipoInteractiveChange()
199: 
200:                 *-- Popula os cursores das grades e liga cada grade ao seu
201:                 *-- cursor (bloco do Init/Load legado). Pulado quando so a UI
202:                 *-- esta sendo validada ou em modo de teste, porque faz SQL.
203:                 IF (TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI) AND ;
204:                    (TYPE("gb_4c_ModoTeste")  != "L" OR !gb_4c_ModoTeste)
205:                     THIS.CarregarLista()
206:                 ENDIF
207: 
208:                 THIS.AlternarPagina(1)
209: 
210:                 THIS.Visible = .T.
211:                 loc_lSucesso = .T.
212:             ENDIF
213:         CATCH TO loc_oErro
214:             THIS.this_cMensagemErro = loc_oErro.Message
215:             MsgErro(loc_oErro.Message + CHR(13) + ;
216:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
217:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
218:         ENDTRY
219:         RETURN loc_lSucesso
220:     ENDPROC
221: 
222:     *--------------------------------------------------------------------------
223:     * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
224:     *   Equivalente ao cntSombra do frmrelatorio legado.
225:     *   Largura = Width do form (cobre toda a faixa superior).
226:     *--------------------------------------------------------------------------
227:     PROTECTED PROCEDURE ConfigurarCabecalho()
228:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
229:         WITH THIS.cnt_4c_Cabecalho
230:             .Top         = 0
231:             .Left        = 0
232:             .Width       = THIS.Width
233:             .Height      = 80
234:             .BackStyle   = 1
235:             .BackColor   = RGB(100, 100, 100)
236:             .BorderWidth = 0
237:             .Visible     = .T.
238: 
239:             *-- Sombra deslocada 2px para efeito 3D do texto branco
240:             .AddObject("lbl_4c_Sombra", "Label")
241:             WITH .lbl_4c_Sombra
242:                 .Top       = 22
243:                 .Left      = 22
244:                 .Width     = THIS.Width
245:                 .Height    = 30
246:                 .AutoSize  = .F.
247:                 .Caption   = THIS.Caption
248:                 .FontName  = "Tahoma"
249:                 .FontSize  = 14
250:                 .FontBold  = .T.
251:                 .ForeColor = RGB(0, 0, 0)
252:                 .BackStyle = 0
253:                 .Visible   = .T.
254:             ENDWITH
255: 
256:             *-- Titulo em branco (sobre a sombra)
257:             .AddObject("lbl_4c_Titulo", "Label")
258:             WITH .lbl_4c_Titulo
259:                 .Top       = 20
260:                 .Left      = 20
261:                 .Width     = THIS.Width
262:                 .Height    = 30
263:                 .AutoSize  = .F.
264:                 .Caption   = THIS.Caption
265:                 .FontName  = "Tahoma"
266:                 .FontSize  = 14
267:                 .FontBold  = .T.

*-- Linhas 278 a 321:
278:     *   Top=0, Left=529, Width=273, Height=80, ButtonCount=4, Buttons Width=65
279:     *   Eventos Click vinculados na Fase 7/8 (BtnVisualizarClick etc.).
280:     *--------------------------------------------------------------------------
281:     PROTECTED PROCEDURE ConfigurarBotoes()
282:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
283:         WITH THIS.cmg_4c_Botoes
284:             .Top           = 0
285:             .Left          = 529
286:             .Width         = 273
287:             .Height        = 80
288:             .ButtonCount   = 4
289:             .BackStyle     = 0
290:             .BorderStyle   = 0
291:             .BorderColor   = RGB(136, 189, 188)
292:             .SpecialEffect = 1
293:             .Themes        = .F.
294:             .Visible       = .T.
295: 
296:             *-- Visualizar (preview em tela)
297:             WITH .Buttons(1)
298:                 .Top             = 5
299:                 .Left            = 5
300:                 .Width           = 65
301:                 .Height          = 70
302:                 .Caption         = "Visualizar"
303:                 .FontName        = "Comic Sans MS"
304:                 .FontSize        = 8
305:                 .FontBold        = .T.
306:                 .FontItalic      = .T.
307:                 .BackColor       = RGB(255, 255, 255)
308:                 .ForeColor       = RGB(90, 90, 90)
309:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
310:                 .PicturePosition = 13
311:                 .SpecialEffect   = 0
312:                 .MousePointer    = 15
313:                 .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
314:                 .Themes          = .F.
315:                 .Visible         = .T.
316:             ENDWITH
317: 
318:             *-- Imprimir (impressora com dialogo)
319:             WITH .Buttons(2)
320:                 .Top             = 5
321:                 .Left            = 71

*-- Linhas 385 a 493:
385:             ENDWITH
386:         ENDWITH
387: 
388:         *-- Eventos da toolbar (Fase 7/8) - BINDEVENT exige metodo PUBLIC
389:         *   (regra #3). Um handler por botao, na ordem do ButtonCount acima.
390:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
391:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
392:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
393:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
394:     ENDPROC
395: 
396:     *--------------------------------------------------------------------------
397:     * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
398:     *   Form REPORT FLAT: o Get_Tipo (OptionGroup 17 botoes) e os 13
399:     *   containers de filtro (Produto/Geral/Cnt_Observacao/SelTpGOp/Envelope/
400:     *   Pedido/GrdGrupo/FSintetico/Resumo/Conta/faseSA/Cnt_Periodo/Previsao)
401:     *   sao adicionados em Page1 nas fases seguintes (4-6), com Visible
402:     *   alternado por this_nTipo (equivalente ao Get_Tipo.InteractiveChange).
403:     *--------------------------------------------------------------------------
404:     PROTECTED PROCEDURE ConfigurarPageFrame()
405:         LOCAL loc_oPgf
406: 
407:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
408:         loc_oPgf = THIS.pgf_4c_Paginas
409: 
410:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
411:         loc_oPgf.PageCount = 1
412: 
413:         loc_oPgf.Top    = 85
414:         loc_oPgf.Left   = -1
415:         loc_oPgf.Width  = THIS.Width + 2
416:         loc_oPgf.Height = THIS.Height - 85
417:         loc_oPgf.Tabs   = .F.
418: 
419:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
420:         loc_oPgf.Page1.Caption   = "Filtros"
421:         loc_oPgf.Page1.FontName  = "Tahoma"
422:         loc_oPgf.Page1.FontSize  = 8
423:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
424:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
425:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)
426: 
427:         loc_oPgf.Visible    = .T.
428:         loc_oPgf.ActivePage = 1
429:     ENDPROC
430: 
431:     *--------------------------------------------------------------------------
432:     * ConfigurarFiltros - Get_Tipo (OptionGroup, 17 opcoes de relatorio) +
433:     *   os 13 containers de filtro da Page1.
434:     *
435:     *   Geometria e legendas do Get_Tipo transcritas EXATAS do dump legado
436:     *   (SIGREPPD_form_codigo_fonte.txt linhas 7258-7461). Value = 8 (default
437:     *   do SCX) corresponde a opcao "Geral".
438:     *
439:     *   Os 13 containers nascem com a mesma geometria e o mesmo Visible = .F.
440:     *   declarados no SCX (nenhum fica visivel "por design" - e o legado que
441:     *   decide isso chamando Get_Tipo.InteractiveChange() no Init). Essa
442:     *   logica de alternancia fica para a Fase 7/8; aqui so a estrutura vazia
443:     *   e criada, para as Fases 5/6/8 preencherem os campos internos.
444:     *
445:     *   Top de cada container = TopOriginalDoSCX - pgf_4c_Paginas.Top (85),
446:     *   compensacao padrao de controles dentro do PageFrame.
447:     *--------------------------------------------------------------------------
448:     PROTECTED PROCEDURE ConfigurarFiltros()
449:         LOCAL loc_oPg
450:         loc_oPg = THIS.pgf_4c_Paginas.Page1
451: 
452:         *-- Get_Tipo (OptionGroup, 17 opcoes de relatorio)
453:         loc_oPg.AddObject("obj_4c_Get_Tipo", "OptionGroup")
454:         WITH loc_oPg.obj_4c_Get_Tipo
455:             .ButtonCount   = 17
456:             .BackStyle     = 0
457:             .Top           = 0
458:             .Left          = 24
459:             .Width         = 732
460:             .Height        = 110
461:             .SpecialEffect = 1
462:             .BackColor     = RGB(255, 255, 255)
463:             .BorderColor   = RGB(90, 90, 90)
464:             .Visible       = .T.
465: 
466:             WITH .Buttons(1)
467:                 .FontName  = "Comic Sans MS"
468:                 .FontSize  = 8
469:                 .BackStyle = 0
470:                 .Caption   = "Por \<Conta"
471:                 .Top       = 12
472:                 .Left      = 12
473:                 .Width     = 66
474:                 .Height    = 15
475:                 .AutoSize  = .T.
476:                 .ForeColor = RGB(90, 90, 90)
477:             ENDWITH
478: 
479:             WITH .Buttons(2)
480:                 .FontName  = "Comic Sans MS"
481:                 .FontSize  = 8
482:                 .BackStyle = 0
483:                 .Caption   = "Por \<Pedido"
484:                 .Top       = 35
485:                 .Left      = 12
486:                 .Width     = 69
487:                 .Height    = 15
488:                 .AutoSize  = .T.
489:                 .ForeColor = RGB(90, 90, 90)
490:             ENDWITH
491: 
492:             WITH .Buttons(3)
493:                 .FontName  = "Comic Sans MS"

*-- Linhas 692 a 866:
692:             .Value = 8
693:         ENDWITH
694: 
695:         *-- InteractiveChange (Fase 7/8) - BINDEVENT exige metodo PUBLIC
696:         *   (regra #3). Atribuir .Value = 8 acima NAO dispara o evento (so
697:         *   troca do usuario aciona InteractiveChange) - por isso o legado
698:         *   chama ThisForm.Get_Tipo.InteractiveChange() explicitamente no
699:         *   fim do Init, logo apos montar o OptionGroup, para abrir o form
700:         *   ja com o container "Geral" visivel. InicializarForm reproduz
701:         *   essa chamada apos ConfigurarFiltros terminar de criar os 13
702:         *   containers (todos nascem Visible = .F.).
703:         BINDEVENT(loc_oPg.obj_4c_Get_Tipo, "InteractiveChange", THIS, "ObjGetTipoInteractiveChange")
704: 
705:         *-- Os 13 containers de filtro - vazios nesta fase (campos internos
706:         *-- entram nas Fases 5/6/8). Todos OCULTOS, como o SCX legado declara.
707:         loc_oPg.AddObject("cnt_4c_Produto", "Container")
708:         WITH loc_oPg.cnt_4c_Produto
709:             .Top           = 111
710:             .Left          = 26
711:             .Width         = 979
712:             .Height        = 325
713:             .BackStyle     = 1
714:             .BackColor     = RGB(255, 255, 255)
715:             .SpecialEffect = 2
716:             .BorderWidth   = 0
717:             .Visible       = .F.
718:         ENDWITH
719: 
720:         loc_oPg.AddObject("cnt_4c_Geral", "Container")
721:         WITH loc_oPg.cnt_4c_Geral
722:             .Top           = 111
723:             .Left          = 26
724:             .Width         = 979
725:             .Height        = 222
726:             .BackStyle     = 1
727:             .BackColor     = RGB(255, 255, 255)
728:             .SpecialEffect = 2
729:             .BorderWidth   = 0
730:             .Visible       = .F.
731:         ENDWITH
732: 
733:         loc_oPg.AddObject("cnt_4c__Observacao", "Container")
734:         WITH loc_oPg.cnt_4c__Observacao
735:             .Top           = 111
736:             .Left          = 27
737:             .Width         = 979
738:             .Height        = 35
739:             .BackStyle     = 1
740:             .BackColor     = RGB(255, 255, 255)
741:             .SpecialEffect = 2
742:             .BorderWidth   = 0
743:             .Visible       = .F.
744:         ENDWITH
745: 
746:         loc_oPg.AddObject("cnt_4c_SelTpGOp", "Container")
747:         WITH loc_oPg.cnt_4c_SelTpGOp
748:             .Top           = 111
749:             .Left          = 27
750:             .Width         = 979
751:             .Height        = 33
752:             .BackStyle     = 1
753:             .BackColor     = RGB(255, 255, 255)
754:             .SpecialEffect = 2
755:             .BorderWidth   = 0
756:             .Visible       = .F.
757:         ENDWITH
758: 
759:         loc_oPg.AddObject("cnt_4c_Envelope", "Container")
760:         WITH loc_oPg.cnt_4c_Envelope
761:             .Top           = 111
762:             .Left          = 26
763:             .Width         = 979
764:             .Height        = 199
765:             .BackStyle     = 1
766:             .BackColor     = RGB(255, 255, 255)
767:             .SpecialEffect = 2
768:             .BorderWidth   = 0
769:             .Visible       = .F.
770:         ENDWITH
771: 
772:         loc_oPg.AddObject("cnt_4c_Pedido", "Container")
773:         WITH loc_oPg.cnt_4c_Pedido
774:             .Top           = 111
775:             .Left          = 27
776:             .Width         = 979
777:             .Height        = 189
778:             .BackStyle     = 1
779:             .BackColor     = RGB(255, 255, 255)
780:             .SpecialEffect = 2
781:             .BorderWidth   = 0
782:             .Visible       = .F.
783:         ENDWITH
784: 
785:         loc_oPg.AddObject("cnt_4c_GrdGrupo", "Container")
786:         WITH loc_oPg.cnt_4c_GrdGrupo
787:             .Top           = 111
788:             .Left          = 26
789:             .Width         = 979
790:             .Height        = 239
791:             .BackStyle     = 1
792:             .BackColor     = RGB(255, 255, 255)
793:             .SpecialEffect = 0
794:             .BorderWidth   = 0
795:             .Visible       = .F.
796:         ENDWITH
797: 
798:         loc_oPg.AddObject("cnt_4c_FSintetico", "Container")
799:         WITH loc_oPg.cnt_4c_FSintetico
800:             .Top           = 111
801:             .Left          = 26
802:             .Width         = 979
803:             .Height        = 238
804:             .BackStyle     = 1
805:             .BackColor     = RGB(255, 255, 255)
806:             .SpecialEffect = 2
807:             .BorderWidth   = 0
808:             .Visible       = .F.
809:         ENDWITH
810: 
811:         loc_oPg.AddObject("cnt_4c_Resumo", "Container")
812:         WITH loc_oPg.cnt_4c_Resumo
813:             .Top           = 111
814:             .Left          = 27
815:             .Width         = 979
816:             .Height        = 188
817:             .BackStyle     = 1
818:             .BackColor     = RGB(255, 255, 255)
819:             .SpecialEffect = 2
820:             .BorderWidth   = 0
821:             .Visible       = .F.
822:         ENDWITH
823: 
824:         loc_oPg.AddObject("cnt_4c_Conta", "Container")
825:         WITH loc_oPg.cnt_4c_Conta
826:             .Top           = 111
827:             .Left          = 26
828:             .Width         = 979
829:             .Height        = 325
830:             .BackStyle     = 1
831:             .BackColor     = RGB(255, 255, 255)
832:             .SpecialEffect = 2
833:             .BorderWidth   = 0
834:             .Visible       = .F.
835:         ENDWITH
836: 
837:         loc_oPg.AddObject("cnt_4c_FaseSA", "Container")
838:         WITH loc_oPg.cnt_4c_FaseSA
839:             .Top           = 111
840:             .Left          = 26
841:             .Width         = 979
842:             .Height        = 326
843:             .BackStyle     = 1
844:             .BackColor     = RGB(255, 255, 255)
845:             .SpecialEffect = 2
846:             .BorderWidth   = 0
847:             .Visible       = .F.
848:         ENDWITH
849: 
850:         loc_oPg.AddObject("cnt_4c_Previsao", "Container")
851:         WITH loc_oPg.cnt_4c_Previsao
852:             .Top           = 111
853:             .Left          = 24
854:             .Width         = 979
855:             .Height        = 189
856:             .BackStyle     = 1
857:             .BackColor     = RGB(255, 255, 255)
858:             .SpecialEffect = 2
859:             .BorderWidth   = 0
860:             .Visible       = .F.
861:         ENDWITH
862: 
863:         *-- Cnt_Periodo (periodo de encerramento) - NAO faz parte do Do Case
864:         *-- do Get_Tipo. No legado, o proprio Init alterna o Visible dele
865:         *-- conforme ThisForm.Flag; aqui equivale a this_lEncerrada.
866:         loc_oPg.AddObject("cnt_4c__Periodo", "Container")

*-- Linhas 879 a 1183:
879:     ENDPROC
880: 
881:     *--------------------------------------------------------------------------
882:     * ConfigurarPaginaDados - FASE 5/8: campos (TextBox/Label/OptionGroup/
883:     *   CheckBox) dos containers de filtro.
884:     *
885:     *   Em form REPORT nao existe Page2 de Dados como nos cadastros CRUD: os
886:     *   CAMPOS deste form sao os filtros que o usuario preenche antes de
887:     *   Visualizar/Imprimir, e eles moram nos 13 containers que o Get_Tipo
888:     *   alterna. ConfigurarPaginaDados e o metodo canonico do pipeline para
889:     *   "onde os campos de dados sao criados", por isso e ele que monta esses
890:     *   filtros - mesmo papel que exerce nos demais forms de relatorio.
891:     *
892:     *   Esta fase entrega os containers mais usados - Produto, Geral,
893:     *   Cnt_Observacao, SelTpGOp, Envelope, Pedido, GrdGrupo, FSintetico,
894:     *   Resumo e Cnt_Periodo: 104 dos 204 controles de filtro do legado - 94
895:     *   criados aqui, mais os 10 labels de grade que a Fase 4 ja tinha criado. Os
896:     *   tres containers restantes (Conta, faseSA, Previsao) e os eventos
897:     *   Valid/KeyPress/lookup (fwbuscaext / fwBuscaSel / fAcessoContas do
898:     *   legado) entram na Fase 6/8.
899:     *
900:     *   Geometria exata do dump (layout.json / SIGREPPD_form_codigo_fonte.txt)
901:     *   - Top/Left sao RELATIVOS AO CONTAINER (os containers ja receberam a
902:     *   compensacao -85 do PageFrame em ConfigurarFiltros), entao NAO levam
903:     *   nova subtracao aqui.
904:     *
905:     *   Tipo do Value transcrito do dump: Value = 0 nos campos numericos
906:     *   (Get_CodObs InputMask "999", Get_Envelope / Get_Numero InputMask
907:     *   "999999") e Value = {} nos campos de data (classe fweditdata). Os
908:     *   mesmos tipos estao declarados nas propriedades do SIGREPPDBO
909:     *   (this_nCodObs, this_nEnvelope, this_dDtInicialFSintetico, ...), para o
910:     *   FormParaRelatorio da Fase 8 transferir sem conversao implicita.
911:     *
912:     *   Os campos de DESCRICAO (txt_4c_Dproduto, txt_4c__ds_grupo,
913:     *   txt_4c_Djob, txt_4c_Dconta, ...) NAO levam ReadOnly: no legado o When
914:     *   deles devolve Empty(<campo de codigo>), ou seja ficam editaveis
915:     *   enquanto o codigo esta em branco - e dai que sai a busca reversa por
916:     *   descricao. Essa regra condicional entra na Fase 6/8 junto com os
917:     *   lookups. A UNICA excecao e txt_4c_Dobs, cujo When legado devolve .F.
918:     *   em qualquer situacao.
919:     *--------------------------------------------------------------------------
920:     PROTECTED PROCEDURE ConfigurarPaginaDados()
921:         THIS.ConfigurarCamposProduto()
922:         THIS.ConfigurarCamposGeral()
923:         THIS.ConfigurarCamposObservacao()
924:         THIS.ConfigurarCamposSelTpGOp()
925:         THIS.ConfigurarCamposEnvelope()
926:         THIS.ConfigurarCamposPedido()
927:         THIS.ConfigurarCamposGrdGrupo()
928:         THIS.ConfigurarCamposFSintetico()
929:         THIS.ConfigurarCamposResumo()
930:         THIS.ConfigurarCamposPeriodo()
931: 
932:         *-- FASE 6/8 - os tres containers restantes (Conta / faseSA / Previsao)
933:         THIS.ConfigurarCamposConta()
934:         THIS.ConfigurarCamposFaseSA()
935:         THIS.ConfigurarCamposPrevisao()
936:     ENDPROC
937: 
938:     *--------------------------------------------------------------------------
939:     * ConfigurarCamposProduto - campos do container cnt_4c_Produto (filtro
940:     *   "Por Produto"). A grade de composicao (grd_4c_Composicao) e o par
941:     *   label/grade "Movimentacao" ja foram criados na Fase 4
942:     *   (CriarGradeComposicao / CriarGradeMovimentacao).
943:     *
944:     *   getEquivalente, get_cd_grupo, get_cd_sgrupo, get_promo e
945:     *   get_ref_fornecedor sao de classe textbox pura (nao fwget) e o dump
946:     *   declara FontSize = 9 neles - dai o ultimo argumento.
947:     *--------------------------------------------------------------------------
948:     PROTECTED PROCEDURE ConfigurarCamposProduto()
949:         LOCAL loc_oCnt
950:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Produto
951: 
952:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Produto :", 8, 62, 47, 15)
953:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Produto",  "", 4, 112, 108, 23, "K", "", 14)
954:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dproduto", "", 4, 223, 265, 23, "K", "", 40)
955: 
956:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label10", "Equivalente :", 8, 513, 65, 15)
957:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Equivalente", "", 4, 581, 108, 23, "K!", "", 14, 0, 1, 9)
958: 
959:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_grupo", "Grupo :", 34, 71, 38, 15)
960:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__cd_grupo", "", 30, 112,  52, 23, "K!", "", 3, 0, 1, 9)
961:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ds_grupo", "", 30, 167, 184, 23, "K!", "", 20)
962: 
963:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label11", "Subgrupo :", 59, 54, 55, 15)
964:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__cd_sgrupo", "", 56, 112,  52, 23, "K!", "", 6, 0, 1, 9)
965:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ds_sgrupo", "", 56, 167, 184, 23, "K!", "", 20)
966: 
967:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_ref_fornecedor", "Ref. Fornecedor :", 87, 21, 88, 15)
968:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ref_fornecedor", "", 82, 112, 138, 23, "K!", "", 20, 0, 1, 9)
969: 
970:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Promo" + CHR(231) + CHR(227) + "o :", 111, 53, 56, 15)
971:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__promo", "", 108, 112, 214, 23, "K!", "", 25, 0, 1, 9)
972: 
973:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label16", "Linha :", 137, 75, 34, 15)
974:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Lin", "", 134, 112, 94, 23, "K", "", 10)
975: 
976:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Grupo de Venda :", 164, 23, 86, 15)
977:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Col", "", 160, 112, 94, 23, "K", "", 10)
978: 
979:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label5", "Tipo de Op :", 189, 48, 61, 15)
980:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 186, 112, 94, 23, "K")
981: 
982:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Imagem :", 214, 62, 47, 15)
983: 
984:         *-- Opt_Foto (2 opcoes Sim/Nao - o dump nao declara Caption dos Option
985:         *   e o legado usa o Value como flag numerico)
986:         THIS.AdicionarOpcaoSimNao(loc_oCnt, "obj_4c_Opt_Foto", 213, 111, 100, 23)
987:     ENDPROC
988: 
989:     *--------------------------------------------------------------------------
990:     * ConfigurarCamposGeral - campos do container cnt_4c_Geral (filtro
991:     *   "\<Geral"). O par label/grade "Movimentacao" ja foi criado na Fase 4.
992:     *--------------------------------------------------------------------------
993:     PROTECTED PROCEDURE ConfigurarCamposGeral()
994:         LOCAL loc_oCnt
995:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Geral
996: 
997:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 7, 18, 61, 15)
998:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 4, 82, 82, 23, "K")
999: 
1000:         *-- Opt_ImpObs (CheckBox "Imprime Observacao", Value = 0 no dump)
1001:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Opt_ImpObs", ;
1002:             "Imprime Observa" + CHR(231) + CHR(227) + "o", 32, 83, 117, 15, 0)
1003: 
1004:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Ordem:", 51, 41, 38, 15)
1005: 
1006:         *-- Opt_Geral (4 opcoes de ordenacao do relatorio Geral)
1007:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Geral", 52, 83, 120, 84, 4, 1, 1)
1008:     ENDPROC
1009: 
1010:     *--------------------------------------------------------------------------
1011:     * ConfigurarCamposObservacao - campos do container cnt_4c__Observacao
1012:     *   (codigo de observacao, usado por TODOS os tipos de relatorio).
1013:     *
1014:     *   Get_CodObs e NUMERICO no dump (Value = 0, InputMask = "999",
1015:     *   Alignment = 3, Margin = 0) e casa com this_nCodObs do BO.
1016:     *   txt_4c_Dobs e o unico campo de descricao com ReadOnly permanente - o
1017:     *   When do legado devolve .F. em qualquer situacao.
1018:     *--------------------------------------------------------------------------
1019:     PROTECTED PROCEDURE ConfigurarCamposObservacao()
1020:         LOCAL loc_oCnt
1021:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c__Observacao
1022: 
1023:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", ;
1024:             "C" + CHR(243) + "digo de Observa" + CHR(231) + CHR(227) + "o :", 10, 40, 118, 15)
1025: 
1026:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_CodObs", 0, 6, 161, 32, 23, "", "999", 0, 3)
1027:         loc_oCnt.txt_4c_CodObs.Margin = 0
1028: 
1029:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dobs", "", 6, 196, 159, 23, "", "", 40)
1030:         loc_oCnt.txt_4c_Dobs.ReadOnly = .T.
1031:     ENDPROC
1032: 
1033:     *--------------------------------------------------------------------------
1034:     * ConfigurarCamposSelTpGOp - campos do container cnt_4c_SelTpGOp (filtro
1035:     *   simples de Tipo de Geracao de OP, usado pelos tipos de relatorio que
1036:     *   nao tem criterio proprio).
1037:     *--------------------------------------------------------------------------
1038:     PROTECTED PROCEDURE ConfigurarCamposSelTpGOp()
1039:         LOCAL loc_oCnt
1040:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_SelTpGOp
1041: 
1042:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 8, 27, 61, 15)
1043:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 5, 93, 82, 23, "K")
1044:     ENDPROC
1045: 
1046:     *--------------------------------------------------------------------------
1047:     * ConfigurarCamposEnvelope - campos do container cnt_4c_Envelope (filtro
1048:     *   "Por \<Envelope"). Os pares label/grade "Movimentacao" (GrdTipo) e
1049:     *   "OP" (GrdNop) ja foram criados na Fase 4.
1050:     *
1051:     *   Get_Envelope e NUMERICO (Value = 0, InputMask = "999999") e casa com
1052:     *   this_nEnvelope do BO. getJob/getDjob sao de classe textbox pura, com
1053:     *   Height = 21, Themes = .F. e (no getJob) FontSize = 9 no dump.
1054:     *--------------------------------------------------------------------------
1055:     PROTECTED PROCEDURE ConfigurarCamposEnvelope()
1056:         LOCAL loc_oCnt
1057:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Envelope
1058: 
1059:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "OP :", 12, 69, 23, 15)
1060:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Envelope", 0, 8, 96, 55, 23, "K", "999999", 0, 3)
1061: 
1062:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 38, 31, 61, 15)
1063:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 34, 96, 82, 23, "K")
1064: 
1065:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label22", ;
1066:             "Classifica" + CHR(231) + CHR(227) + "o :", 64, 22, 70, 15)
1067:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Class", "", 60, 96, 31, 23, "K", "", 3)
1068: 
1069:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__tipo", "Impress" + CHR(227) + "o :", 93, 33, 59, 15)
1070: 
1071:         *-- TipoOp (5 opcoes de formato de impressao do envelope)
1072:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_TipoOp", 87, 96, 133, 103, 5, 1, 1)
1073: 
1074:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label25", "Job :", 10, 261, 26, 15)
1075:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Job",  "", 7, 295,  80, 21, "K", "", 10, 0, 1, 9)
1076:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Djob", "", 7, 377, 304, 21, "K", "", 40)
1077:         loc_oCnt.txt_4c_Job.Themes  = .F.
1078:         loc_oCnt.txt_4c_Djob.Themes = .F.
1079:     ENDPROC
1080: 
1081:     *--------------------------------------------------------------------------
1082:     * ConfigurarCamposPedido - campos do container cnt_4c_Pedido (filtro
1083:     *   "Por \<Pedido"). O par label/grade "Movimentacao" ja foi criado na
1084:     *   Fase 4.
1085:     *--------------------------------------------------------------------------
1086:     PROTECTED PROCEDURE ConfigurarCamposPedido()
1087:         LOCAL loc_oCnt
1088:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Pedido
1089: 
1090:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Pedido :", 8, 42, 41, 15)
1091:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", "", 5,  87, 154, 23, "K", "", 20, 3)
1092:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Numero", 0, 5, 247,  55, 23, "K", "999999", 0, 3)
1093: 
1094:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Documento :", 33, 20, 63, 15)
1095:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Documento", "", 29, 87, 52, 23, "", "", 6, 3)
1096: 
1097:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Imagem :", 57, 36, 47, 15)
1098:         THIS.AdicionarOpcaoSimNao(loc_oCnt, "obj_4c_Opt_Foto", 55, 79, 100, 23)
1099: 
1100:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 82, 22, 61, 15)
1101:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 79, 86, 82, 23, "K")
1102:     ENDPROC
1103: 
1104:     *--------------------------------------------------------------------------
1105:     * ConfigurarCamposGrdGrupo - campos do container cnt_4c_GrdGrupo (filtro
1106:     *   "Por \<Funcionario"). O par label/grade "Movimentacao" ja foi criado
1107:     *   na Fase 4.
1108:     *--------------------------------------------------------------------------
1109:     PROTECTED PROCEDURE ConfigurarCamposGrdGrupo()
1110:         LOCAL loc_oCnt
1111:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_GrdGrupo
1112: 
1113:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Grupo", "Fase :", 7, 47, 32, 15)
1114:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 4, 82, 82, 23, "K", "", 10)
1115: 
1116:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 33, 18, 61, 15)
1117:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 30, 82, 82, 23, "K")
1118: 
1119:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Conta", "Funcion" + CHR(225) + "rio:", 59, 18, 61, 15)
1120:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 56,  82,  82, 23, "K", "", 10)
1121:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 56, 167, 282, 23, "K", "", 50)
1122: 
1123:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Quebra :", 83, 34, 45, 15)
1124: 
1125:         *-- Opt_quebra (4 opcoes de quebra do relatorio por funcionario)
1126:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_quebra", 80, 77, 105, 83, 4, 1, 0)
1127:     ENDPROC
1128: 
1129:     *--------------------------------------------------------------------------
1130:     * ConfigurarCamposFSintetico - campos do container cnt_4c_FSintetico
1131:     *   (filtro "\<Fase Sintetico"). Os pares label/grade "Movimentacao"
1132:     *   (GrdTipo) e "OP" (GrdNop) ja foram criados na Fase 4.
1133:     *
1134:     *   Say_Conta e a barra "/" entre Grupo e Conta e tem FontSize = 14 no
1135:     *   dump - unico label deste form fora do Tahoma 8.
1136:     *   lbl_periodo_a e o separador de intervalo de datas: CHR(224) = a-grave
1137:     *   (regra #4 - acento nunca literal em .PRG).
1138:     *   Say5 ("Ordem:") e o unico label OPACO do container (BackStyle = 1 com
1139:     *   BackColor branco no dump), por isso e criado inline e nao pelo helper.
1140:     *   Say4 ("Produto :") rotula o opt_tppro (tipo de produto) - o legado nao
1141:     *   tem TextBox de produto neste container, so o grupo de opcoes.
1142:     *--------------------------------------------------------------------------
1143:     PROTECTED PROCEDURE ConfigurarCamposFSintetico()
1144:         LOCAL loc_oCnt
1145:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_FSintetico
1146: 
1147:         *-- Grupo / Conta do cliente
1148:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Grupo/Conta :", 12, 20, 71, 15)
1149:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo",  "", 8,  95,  82, 23, "K", "", 10)
1150:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Conta", "/", 7, 179, 9, 23, 14)
1151:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 8, 190,  82, 23, "K", "", 10)
1152:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 8, 274, 309, 23, "K", "", 50)
1153: 
1154:         *-- Pedido + numero
1155:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Pedido :", 37, 50, 41, 15)
1156:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", "", 34,  95, 154, 23, "K", "", 20, 3)
1157:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Numero", 0, 34, 254,  55, 23, "K", "999999", 0, 3)
1158: 
1159:         *-- Vencimento do pedido (intervalo de datas - classe fweditdata)
1160:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", "Venc. Ped. :", 38, 342, 61, 15)
1161:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_inicial", {}, 34, 406, 82, 23, "K", "", 10, 3)
1162:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 38, 493, 8, 15)
1163:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_final",   {}, 34, 503, 80, 23, "K", "", 10, 3)
1164: 
1165:         *-- Classificacao
1166:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label22", ;
1167:             "Classifica" + CHR(231) + CHR(227) + "o :", 63, 21, 70, 15)
1168:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Class", "", 60, 95, 31, 23, "K", "", 3)
1169: 
1170:         *-- Tipo de OP
1171:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 89, 30, 61, 15)
1172:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 86, 95, 82, 23, "K")
1173: 
1174:         *-- opt_tppro (3 opcoes de tipo de produto; Value = 3 "Geral" no dump)
1175:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Produto :", 117, 44, 47, 15)
1176:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_tppro", 112, 95, 131, 61, 3, 3, 1)
1177:         WITH loc_oCnt.obj_4c_Opt_tppro
1178:             .BorderStyle = 1
1179:             WITH .Buttons(1)
1180:                 .Caption = "C/ Crava" + CHR(231) + CHR(227) + "o em Cera"
1181:                 .FontName        = "Comic Sans MS"
1182:                 .FontSize        = 8
1183:                 .Top     = 5

*-- Linhas 1247 a 1354:
1247:             .Visible   = .T.
1248:         ENDWITH
1249:     ENDPROC
1250: 
1251:     *--------------------------------------------------------------------------
1252:     * ConfigurarCamposResumo - campos do container cnt_4c_Resumo (filtro
1253:     *   "\<Resumo"). O par label/grade "Movimentacao" ja foi criado na Fase 4.
1254:     *--------------------------------------------------------------------------
1255:     PROTECTED PROCEDURE ConfigurarCamposResumo()
1256:         LOCAL loc_oCnt
1257:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Resumo
1258: 
1259:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 21, 38, 61, 15)
1260:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 18, 102, 82, 23, "K")
1261: 
1262:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase :", 46, 67, 32, 15)
1263:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 43, 102, 82, 23, "K", "", 10)
1264: 
1265:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Componente :", 72, 29, 70, 15)
1266:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Produto",  "", 68, 102, 108, 23, "K", "", 14)
1267:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dproduto", "", 68, 212, 265, 23, "K", "", 40)
1268: 
1269:         *-- Chk_QuebraOp (CheckBox logico: Value = .F. no dump)
1270:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_QuebraOp", ;
1271:             "Quebrar por OP", 97, 102, 94, 15, 0)
1272:     ENDPROC
1273: 
1274:     *--------------------------------------------------------------------------
1275:     * ConfigurarCamposPeriodo - campos do container cnt_4c__Periodo (periodo
1276:     *   de encerramento). Este container NAO entra no Do Case do Get_Tipo: o
1277:     *   Init legado alterna o Visible dele conforme ThisForm.Flag, que aqui e
1278:     *   this_lEncerrada (ver ConfigurarFiltros).
1279:     *
1280:     *   Get_DtI / Get_DtF sao classe fweditdata (Value = {}, Height = 23,
1281:     *   Alignment = 3) e, diferente dos demais TextBox do form, o SCX NAO
1282:     *   declara SpecialEffect neles - por isso a chamada passa 0 (3D), que e o
1283:     *   default herdado, em vez do 1 usado no resto.
1284:     *   lbl_periodo_a e o separador de intervalo: CHR(224) = a-grave.
1285:     *--------------------------------------------------------------------------
1286:     PROTECTED PROCEDURE ConfigurarCamposPeriodo()
1287:         LOCAL loc_oCnt
1288:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c__Periodo
1289: 
1290:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", ;
1291:             "Per" + CHR(237) + "odo de Encerramento", 3, 11, 145, 15, 8, .T.)
1292: 
1293:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DtI", {}, 19,  8, 80, 23, "K", "", 10, 3, 0)
1294:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 22, 90, 8, 15)
1295:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DtF", {}, 19, 99, 80, 23, "K", "", 10, 3, 0)
1296:     ENDPROC
1297: 
1298:     *--------------------------------------------------------------------------
1299:     * ConfigurarCamposConta - FASE 6/8: campos do container cnt_4c_Conta
1300:     *   (filtro "Por \<Conta"). O par label/grade "Movimentacao" ja foi criado
1301:     *   na Fase 4 (CriarGradeMovimentacao).
1302:     *
1303:     *   mapeamento.json gera o MESMO nome "lbl_4c_Label2"/"lbl_4c_Label3" para
1304:     *   dois controles diferentes do dump (Say2/Label2 e Say3/Label3 - regra
1305:     *   feedback_gerador_mapeamento_tipo_unknown_colide_target): os separadores
1306:     *   "a" (CHR(224)) entre os pares de data ficam "lbl_4c_Lbl_periodo_a1" e
1307:     *   "lbl_4c_Lbl_periodo_a2" em vez do nome colidido.
1308:     *
1309:     *   Get_Documento/Get_Envelope sao NUMERICOS no dump so quando o BO declara
1310:     *   a property como tal - aqui Documento e Envelope sao this_cDocumentoConta
1311:     *   (character, MaxLength 6) e this_nEnvelopeConta (numerico, InputMask
1312:     *   "999999"), exatamente como o SCX declara.
1313:     *--------------------------------------------------------------------------
1314:     PROTECTED PROCEDURE ConfigurarCamposConta()
1315:         LOCAL loc_oCnt
1316:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Conta
1317: 
1318:         *-- Vencimento do Pedido (intervalo de datas)
1319:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_Ped", "Vencto Pedido :", 8, 22, 77, 15)
1320:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Datai", {}, 4, 104, 80, 23, "K", "", 10, 3)
1321:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a1", CHR(224), 7, 190, 8, 17)
1322:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dataf", {}, 4, 203, 80, 23, "K", "", 10, 3)
1323: 
1324:         *-- Vencimento da OP (intervalo de datas)
1325:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__vop", "Vencto OP :", 33, 40, 59, 15)
1326:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpI", {}, 29, 104, 80, 23, "K", "", 10, 3)
1327:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a2", CHR(224), 32, 190, 8, 17)
1328:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpf", {}, 29, 203, 80, 23, "K", "", 10, 3)
1329: 
1330:         *-- Documento / OP (Envelope) - linha superior direita
1331:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Documento :", 8, 328, 63, 15)
1332:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Documento", "", 4, 396, 55, 23, "", "", 6, 3)
1333: 
1334:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "OP :", 33, 368, 23, 15)
1335:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Envelope", 0, 29, 396, 55, 23, "K", "999999", 0, 3)
1336: 
1337:         *-- Grupo / Tipo de OP
1338:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Grupo :", 57, 61, 38, 15)
1339:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 54, 104, 80, 23, "", "", 10)
1340: 
1341:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label7", "Tipo de OP :", 57, 330, 61, 15)
1342:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 54, 396, 80, 23, "K")
1343: 
1344:         *-- Conta
1345:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Conta :", 83, 61, 38, 15)
1346:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 79, 104,  80, 23, "", "", 10)
1347:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 79, 186, 290, 23, "", "", 50)
1348: 
1349:         *-- Cliente (IClis/RClis - SigCdCli.iclis char(10) / rclis char(50))
1350:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label10", "Cliente :", 108, 57, 42, 15)
1351:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_IClis", "", 104, 104,  80, 23, "", "", 10)
1352:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_RClis", "", 104, 186, 290, 23, "", "", 50)
1353: 
1354:         *-- Vendedor

*-- Linhas 1429 a 1488:
1429:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_PesoReal", ;
1430:             "Imprime Peso Real", 295, 253, 106, 15, 0)
1431:     ENDPROC
1432: 
1433:     *--------------------------------------------------------------------------
1434:     * ConfigurarCamposFaseSA - FASE 6/8: campos do container cnt_4c_FaseSA
1435:     *   (filtro "Por Fase Ana\<litico"). O par label/grade "Movimentacao" ja
1436:     *   foi criado na Fase 4.
1437:     *
1438:     *   Mesma colisao de nome do mapeamento.json que o cnt_4c_Conta: Say1
1439:     *   ("OP :") e Label1 (separador "a") colidiam em "lbl_4c_Label1" - o
1440:     *   separador fica "lbl_4c_Lbl_periodo_a1" (e o de VOpI/VOpf,
1441:     *   "lbl_4c_Lbl_periodo_a2", por simetria - esse nao colidia no dump mas
1442:     *   fica consistente com o outro). Get_grupo ("Fase Atual :") e Get_GrupoP
1443:     *   ("Grupo de Produto :") TAMBEM colidiam em "txt_4c_Grupo": o primeiro
1444:     *   vira "txt_4c_FaseAtual" (casa com this_cFaseAtualFaseSA) e o segundo
1445:     *   fica com "txt_4c_Grupo" (casa com this_cGrupoProdutoFaseSA e com o
1446:     *   txt_4c__grupo_desc vizinho).
1447:     *--------------------------------------------------------------------------
1448:     PROTECTED PROCEDURE ConfigurarCamposFaseSA()
1449:         LOCAL loc_oCnt
1450:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_FaseSA
1451: 
1452:         *-- OP / Tipo de OP / Pedido (linha superior)
1453:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "OP :", 8, 108, 23, 15)
1454:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Nop", 0, 4, 135, 55, 23, "K", "999999", 0, 3)
1455: 
1456:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label5", "Tipo de OP :", 8, 200, 61, 15)
1457:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 4, 273, 80, 23, "K")
1458: 
1459:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label7", "Pedido :", 8, 371, 41, 15)
1460:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", 0, 4, 415, 55, 23, "K", "999999", 0, 3)
1461: 
1462:         *-- Vencimento do Pedido (intervalo de datas)
1463:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "Vencimento Pedido :", 34, 32, 99, 15)
1464:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Datai", {}, 30, 135, 80, 23, "K", "", 10, 3)
1465:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a1", CHR(224), 33, 220, 8, 17)
1466:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dataf", {}, 30, 233, 80, 23, "K", "", 10, 3)
1467: 
1468:         *-- Vencimento da OP (intervalo de datas)
1469:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__vop", "Vencimento da OP :", 60, 35, 96, 15)
1470:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpI", {}, 56, 135, 80, 23, "K", "", 10, 3)
1471:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a2", CHR(224), 59, 220, 8, 17)
1472:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpf", {}, 56, 233, 80, 23, "K", "", 10, 3)
1473:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_vencOp", "Imprimir Vencimento", 60, 317, 114, 15, 0)
1474: 
1475:         *-- Fase Atual / Fase Seguinte
1476:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase Atual :", 85, 71, 60, 15)
1477:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_FaseAtual", "", 82, 135, 80, 23, "", "", 10)
1478: 
1479:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Fase Seguinte :", 85, 244, 77, 15)
1480:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Fase", "", 82, 324, 80, 23, "", "", 10)
1481: 
1482:         *-- Funcionario
1483:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label9", "Funcion" + CHR(225) + "rio:", 111, 70, 61, 15)
1484:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_CFuncs", "", 108, 135,  80, 23)
1485:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DFuncs", "", 108, 218, 290, 23)
1486: 
1487:         *-- Cliente (conta)
1488:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label8", "Cliente :", 138, 89, 42, 15)

*-- Linhas 1590 a 1779:
1590:             ENDWITH
1591:         ENDWITH
1592:     ENDPROC
1593: 
1594:     *--------------------------------------------------------------------------
1595:     * ConfigurarCamposPrevisao - FASE 6/8: campos do container cnt_4c_Previsao
1596:     *   (filtro "Por Previ\<sao"). O par label/grade "Movimentacao" ja foi
1597:     *   criado na Fase 4.
1598:     *
1599:     *   Get_Empresa/Get_Dempresa declaram Height=21 no dump (override
1600:     *   explicito da classe fwget, que por padrao e 23 - regra #54) - os
1601:     *   demais campos deste container NAO declaram Height, entao usam o
1602:     *   default 23 do helper (GetEstado, por exemplo).
1603:     *--------------------------------------------------------------------------
1604:     PROTECTED PROCEDURE ConfigurarCamposPrevisao()
1605:         LOCAL loc_oCnt
1606:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Previsao
1607: 
1608:         *-- Empresa
1609:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label6", "Empresa :", 12, 33, 47, 15)
1610:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Empresa", "", 9, 86, 33, 21)
1611:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dempresa", "", 9, 121, 351, 21)
1612: 
1613:         *-- Periodo (intervalo de datas)
1614:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", "Per" + CHR(237) + "odo :", 37, 38, 45, 15)
1615:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_inicial", {}, 33, 86, 82, 23, "K")
1616:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 37, 173, 8, 15)
1617:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_final", {}, 33, 183, 80, 23, "K")
1618: 
1619:         *-- Fase
1620:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase :", 63, 51, 32, 15)
1621:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 59, 86, 82, 23, "", "", 10)
1622: 
1623:         *-- Tipo de OP
1624:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 89, 22, 61, 15)
1625:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 85, 86, 82, 23, "K")
1626: 
1627:         *-- UF / Estado
1628:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__end9", "UF :", 113, 61, 22, 15)
1629:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Estado", "", 109, 86, 24, 23, "K!")
1630: 
1631:         *-- Imprime Descricao do Produto
1632:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_descricao", ;
1633:             "Imprime Descri" + CHR(231) + CHR(227) + "o do Produto", 136, 86, 161, 15, 0)
1634:     ENDPROC
1635: 
1636:     *--------------------------------------------------------------------------
1637:     * AdicionarCheckBoxFiltro - helper: cria CheckBox de filtro dentro de um
1638:     *   container. Value SEMPRE numerico (0/1): CheckBox nasce com .Value
1639:     *   numerico e misturar com logico dispara "Operator/operand type
1640:     *   mismatch". AutoSize = .F. explicito porque AutoSize e no-op em
1641:     *   CheckBox criado por AddObject - Width/Height vem do SCX.
1642:     *--------------------------------------------------------------------------
1643:     PROTECTED PROCEDURE AdicionarCheckBoxFiltro(par_oCnt, par_cNome, par_cCaption, ;
1644:             par_nTop, par_nLeft, par_nWidth, par_nHeight, par_nValor)
1645:         par_oCnt.AddObject(par_cNome, "CheckBox")
1646:         WITH EVALUATE("par_oCnt." + par_cNome)
1647:             .Caption   = par_cCaption
1648:             .Top       = par_nTop
1649:             .Left      = par_nLeft
1650:             .Width     = par_nWidth
1651:             .Height    = par_nHeight
1652:             .FontName  = "Tahoma"
1653:             .FontSize  = 8
1654:             .Alignment = 0
1655:             .AutoSize  = .F.
1656:             .Value     = IIF(VARTYPE(par_nValor) = "N", par_nValor, 0)
1657:             .BackStyle = 0
1658:             .ForeColor = RGB(90, 90, 90)
1659:             .Visible   = .T.
1660:         ENDWITH
1661:     ENDPROC
1662: 
1663:     *--------------------------------------------------------------------------
1664:     * AdicionarGrupoOpcoesFiltro - helper: cria OptionGroup de filtro com
1665:     *   par_nBotoes opcoes, Value inicial par_nValor e SpecialEffect
1666:     *   par_nSpecialEffect (1 = plano, 0 = 3D), todos transcritos do dump.
1667:     *
1668:     *   OptionGroup NAO tem ForeColor (regra #33) - a cor vai nos Buttons(N),
1669:     *   que e exatamente onde o SCX legado a declara (90,90,90). O Caption de
1670:     *   cada botao e aplicado pelo chamador quando o dump o declara; nos
1671:     *   grupos em que o legado nao declara Caption nenhum (Opt_Geral,
1672:     *   Opt_quebra, TipoOp) o Value e usado como flag numerico e nao ha
1673:     *   legenda a transcrever.
1674:     *
1675:     *   O grupo e alcancado por variavel LOCAL (e nao por WITH sobre o
1676:     *   EVALUATE) porque o bloco tem um WITH .Buttons(N) aninhado dentro.
1677:     *--------------------------------------------------------------------------
1678:     PROTECTED PROCEDURE AdicionarGrupoOpcoesFiltro(par_oCnt, par_cNome, ;
1679:             par_nTop, par_nLeft, par_nWidth, par_nHeight, ;
1680:             par_nBotoes, par_nValor, par_nSpecialEffect)
1681:         LOCAL loc_nI, loc_oGrupo
1682: 
1683:         par_oCnt.AddObject(par_cNome, "OptionGroup")
1684:         loc_oGrupo = EVALUATE("par_oCnt." + par_cNome)
1685: 
1686:         WITH loc_oGrupo
1687:             .ButtonCount   = par_nBotoes
1688:             .Top           = par_nTop
1689:             .Left          = par_nLeft
1690:             .Width         = par_nWidth
1691:             .Height        = par_nHeight
1692:             .BackStyle     = 0
1693:             .SpecialEffect = par_nSpecialEffect
1694:             .Value         = par_nValor
1695:             FOR loc_nI = 1 TO par_nBotoes
1696:                 WITH .Buttons(loc_nI)
1697:                     .FontName  = "Tahoma"
1698:                     .FontSize  = 8
1699:                     .BackStyle = 0
1700:                     .ForeColor = RGB(90, 90, 90)
1701:                 ENDWITH
1702:             ENDFOR
1703:             .Visible = .T.
1704:         ENDWITH
1705:     ENDPROC
1706: 
1707:     *--------------------------------------------------------------------------
1708:     * AdicionarOpcaoSimNao - helper: cria o Opt_Foto (OptionGroup de 2 opcoes
1709:     *   "Imagem : Sim/Nao") que o legado repete em Produto e Pedido, sempre
1710:     *   com Value = 1 e SpecialEffect = 0.
1711:     *--------------------------------------------------------------------------
1712:     PROTECTED PROCEDURE AdicionarOpcaoSimNao(par_oCnt, par_cNome, ;
1713:             par_nTop, par_nLeft, par_nWidth, par_nHeight)
1714:         LOCAL loc_oGrupo
1715: 
1716:         THIS.AdicionarGrupoOpcoesFiltro(par_oCnt, par_cNome, ;
1717:             par_nTop, par_nLeft, par_nWidth, par_nHeight, 2, 1, 0)
1718: 
1719:         loc_oGrupo = EVALUATE("par_oCnt." + par_cNome)
1720:         loc_oGrupo.Buttons(1).Caption = "Sim"
1721:         loc_oGrupo.Buttons(2).Caption = "N" + CHR(227) + "o"
1722:     ENDPROC
1723: 
1724:     *--------------------------------------------------------------------------
1725:     * AdicionarLabelFiltro - helper: cria Label de dados dentro de um
1726:     *   container de filtro (Say do legado). A classe say do Framework e
1727:     *   AutoSize = .T. / Alignment = 0, e AutoSize e no-op em Label criado por
1728:     *   AddObject - por isso .AutoSize = .F. explicito com a Width/Height
1729:     *   transcrita do SCX (regra #23 do CLAUDE.md). ForeColor canonico
1730:     *   RGB(90,90,90): a classe say nao declara ForeColor no dump destes
1731:     *   containers, e a Page tem Picture clara - branco ficaria invisivel
1732:     *   (regra #12).
1733:     *
1734:     *   par_nFontSize / par_lBold sao OPCIONAIS: omitidos valem Tahoma 8
1735:     *   regular, que e o que a classe say declara. Sao passados apenas onde o
1736:     *   dump sobrescreve (FSintetico.Say_Conta tem FontSize = 14;
1737:     *   Cnt_Periodo.lbl_periodo tem FontBold = .T.).
1738:     *--------------------------------------------------------------------------
1739:     PROTECTED PROCEDURE AdicionarLabelFiltro(par_oCnt, par_cNome, par_cCaption, ;
1740:             par_nTop, par_nLeft, par_nWidth, par_nHeight, ;
1741:             par_nFontSize, par_lBold)
1742:         LOCAL loc_nFontSize, loc_lBold
1743: 
1744:         *-- VFP9 nao faz short-circuit em AND/OR: com o parametro OMITIDO o
1745:         *   VARTYPE e "L" e a comparacao "par_nFontSize > 0" seria avaliada
1746:         *   de qualquer jeito, estourando type mismatch. Dai os IF aninhados.
1747:         loc_nFontSize = 8
1748:         IF VARTYPE(par_nFontSize) = "N"
1749:             IF par_nFontSize > 0
1750:                 loc_nFontSize = par_nFontSize
1751:             ENDIF
1752:         ENDIF
1753: 
1754:         loc_lBold = .F.
1755:         IF VARTYPE(par_lBold) = "L"
1756:             loc_lBold = par_lBold
1757:         ENDIF
1758: 
1759:         par_oCnt.AddObject(par_cNome, "Label")
1760:         WITH EVALUATE("par_oCnt." + par_cNome)
1761:             .Caption   = par_cCaption
1762:             .Top       = par_nTop
1763:             .Left      = par_nLeft
1764:             .Width     = par_nWidth
1765:             .Height    = par_nHeight
1766:             .FontName  = "Tahoma"
1767:             .FontSize  = loc_nFontSize
1768:             .FontBold  = loc_lBold
1769:             .AutoSize  = .F.
1770:             .Alignment = 0
1771:             .BackStyle = 0
1772:             .ForeColor = RGB(90, 90, 90)
1773:             .Visible   = .T.
1774:         ENDWITH
1775:     ENDPROC
1776: 
1777:     *--------------------------------------------------------------------------
1778:     * AdicionarTextBoxFiltro - helper: cria TextBox de filtro (classes fwget /
1779:     *   fweditdata / textbox do legado, todas com Height = 23 - regra #54).

*-- Linhas 1795 a 1838:
1795:     *   campos de data do Cnt_Periodo, onde o SCX nao declara nada e por isso
1796:     *   a chamada passa 0 explicitamente.
1797:     *--------------------------------------------------------------------------
1798:     PROTECTED PROCEDURE AdicionarTextBoxFiltro(par_oCnt, par_cNome, par_uValorInicial, ;
1799:             par_nTop, par_nLeft, par_nWidth, par_nHeight, ;
1800:             par_cFormat, par_cInputMask, par_nMaxLength, par_nAlignment, ;
1801:             par_nSpecialEffect, par_nFontSize)
1802:         LOCAL loc_nSpecialEffect, loc_nFontSize
1803: 
1804:         *-- VFP9 nao faz short-circuit em AND/OR: com o parametro OMITIDO o
1805:         *   VARTYPE e "L" e a comparacao "par_nFontSize > 0" seria avaliada de
1806:         *   qualquer jeito, estourando type mismatch. Dai os IF aninhados.
1807:         loc_nSpecialEffect = 1
1808:         IF VARTYPE(par_nSpecialEffect) = "N"
1809:             loc_nSpecialEffect = par_nSpecialEffect
1810:         ENDIF
1811: 
1812:         loc_nFontSize = 8
1813:         IF VARTYPE(par_nFontSize) = "N"
1814:             IF par_nFontSize > 0
1815:                 loc_nFontSize = par_nFontSize
1816:             ENDIF
1817:         ENDIF
1818: 
1819:         par_oCnt.AddObject(par_cNome, "TextBox")
1820:         WITH EVALUATE("par_oCnt." + par_cNome)
1821:             .Value         = par_uValorInicial
1822:             .Top           = par_nTop
1823:             .Left          = par_nLeft
1824:             .Width         = par_nWidth
1825:             .Height        = par_nHeight
1826:             .FontName      = "Tahoma"
1827:             .FontSize      = loc_nFontSize
1828:             .SpecialEffect = loc_nSpecialEffect
1829:             .ForeColor     = RGB(0, 0, 0)
1830:             .BackColor     = RGB(255, 255, 255)
1831: 
1832:             IF VARTYPE(par_cFormat) = "C"
1833:                 IF !EMPTY(par_cFormat)
1834:                     .Format = par_cFormat
1835:                 ENDIF
1836:             ENDIF
1837:             IF VARTYPE(par_cInputMask) = "C"
1838:                 IF !EMPTY(par_cInputMask)

*-- Linhas 1880 a 1969:
1880:     *   cursores so existem depois de CarregarLista(), e atribuir
1881:     *   Column.ControlSource com o alias ainda inexistente derruba o Init.
1882:     *--------------------------------------------------------------------------
1883:     PROTECTED PROCEDURE ConfigurarPaginaLista()
1884:         LOCAL loc_oPg
1885:         loc_oPg = THIS.pgf_4c_Paginas.Page1
1886: 
1887:         *-- Grades "Movimentacao" (GrdTipo do legado) - 10 containers.
1888:         *   Parametros: container, label(Top/Left/Width/Height),
1889:         *               grade(Top/Left/Width/Height),
1890:         *               SelTudo(Top/Left), apaga(Top/Left),
1891:         *               FontSize dos botoes, PicturePosition declarado no dump
1892:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Produto,     33, 374, 108, 17,  48, 374, 265, 158,  88, 645, 127, 645, 8, .F.)
1893:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Geral,        7, 242, 108, 17,  22, 242, 268, 158,  62, 519, 101, 519, 8, .F.)
1894:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Envelope,    29, 262,  86, 15,  45, 262, 268, 146,  76, 539, 115, 539, 7, .T.)
1895:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Pedido,       7, 318, 108, 17,  23, 318, 268, 158,  62, 591, 101, 591, 8, .F.)
1896:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_GrdGrupo,     9, 464, 108, 17,  25, 464, 268, 158,  73, 737, 112, 737, 8, .F.)
1897:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_FSintetico,  72, 262, 108, 17,  88, 262, 268, 138, 112, 539, 151, 539, 8, .F.)
1898:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Resumo,       2, 505, 108, 17,  18, 505, 268, 158,  60, 781,  98, 781, 8, .F.)
1899:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Conta,        6, 533, 108, 17,  22, 533, 268, 284, 122, 805, 162, 805, 8, .F.)
1900:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_FaseSA,       9, 649,  86, 15,  26, 649, 268, 294, 129, 924, 168, 924, 8, .F.)
1901:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Previsao,     6, 507, 108, 17,  22, 506, 268, 158,  60, 785, 100, 785, 8, .F.)
1902: 
1903:         *-- Grades "OP" (GrdNop do legado) - Envelope e FSintetico
1904:         THIS.CriarGradeOpPendente(loc_oPg.cnt_4c_Envelope,      28, 600,  17, 15,  44, 600, 111, 146,  76, 720, 115, 720, 7)
1905:         THIS.CriarGradeOpPendente(loc_oPg.cnt_4c_FSintetico,    46, 600,  17, 15,  64, 600, 111, 162, 112, 720, 151, 720, 8)
1906: 
1907:         *-- Grade "Componentes do Produto" (grd_composicao do legado) - Produto
1908:         THIS.CriarGradeComposicao(loc_oPg.cnt_4c_Produto)
1909:     ENDPROC
1910: 
1911:     *--------------------------------------------------------------------------
1912:     * CriarGradeMovimentacao - cria o par label + grade "Movimentacao" (GrdTipo)
1913:     *   e os dois botoes de marcacao dentro do container recebido.
1914:     *
1915:     *   Dump legado (identico nos 10 containers):
1916:     *     ColumnCount=3, HeaderHeight=0, RowHeight=18, GridLines=3,
1917:     *     ScrollBars=2, AllowRowSizing=.F., DeleteMark=.F., RecordMark=.F.,
1918:     *     TabStop=.F., GridLineColor=238,238,238, FontName="Tahoma"
1919:     *     Column1 = Marca (Check1, Sparse=.F., Width=15, Alignment=0)
1920:     *     Column2 = Dopes  (Width=180, ReadOnly=.T., Movable/Resizable=.F.)
1921:     *     Column3 = Abrevs (Width=40,  ReadOnly=.T., Movable/Resizable=.F.)
1922:     *
1923:     *   O legado nomeia a 2a coluna "Column3" e a 3a "Column2" (o PILAR 3 e a
1924:     *   regra de Column.Name proibem renomear Column no migrado), por isso a
1925:     *   ligacao segue a POSICAO FISICA: e a coluna de 180px que recebe Dopes e
1926:     *   a de 40px que recebe Abrevs - exatamente o que o Init legado faz ao
1927:     *   alcancar essas colunas pelos nomes trocados.
1928:     *--------------------------------------------------------------------------
1929:     PROTECTED PROCEDURE CriarGradeMovimentacao(par_oCnt, ;
1930:             par_nLblTop, par_nLblLeft, par_nLblWidth, par_nLblHeight, ;
1931:             par_nGrdTop, par_nGrdLeft, par_nGrdWidth, par_nGrdHeight, ;
1932:             par_nSelTop, par_nSelLeft, par_nApgTop, par_nApgLeft, ;
1933:             par_nFontBtn, par_lPicPos)
1934: 
1935:         LOCAL loc_oGrd
1936: 
1937:         *-- Label "Movimentacao" (Label1/Label2 do dump, Tahoma 8 bold).
1938:         *   AutoSize = .F. explicito: AutoSize eh no-op em Label criado por
1939:         *   AddObject, e Width/Height vem transcritos do SCX.
1940:         par_oCnt.AddObject("lbl_4c_Movimentacao", "Label")
1941:         WITH par_oCnt.lbl_4c_Movimentacao
1942:             .Caption       = "Movimenta" + CHR(231) + CHR(227) + "o"
1943:             .Top           = par_nLblTop
1944:             .Left          = par_nLblLeft
1945:             .Width         = par_nLblWidth
1946:             .Height        = par_nLblHeight
1947:             .FontName      = "Tahoma"
1948:             .FontSize      = 8
1949:             .FontBold      = .T.
1950:             .FontUnderline = .F.
1951:             .AutoSize      = .F.
1952:             .BackStyle     = 0
1953:             .ForeColor     = RGB(90, 90, 90)
1954:             .Visible       = .T.
1955:         ENDWITH
1956: 
1957:         *-- Grade de operacoes de producao
1958:         par_oCnt.AddObject("grd_4c_Movimentacao", "Grid")
1959:         loc_oGrd = par_oCnt.grd_4c_Movimentacao
1960: 
1961:         *-- ColumnCount ANTES de qualquer acesso a ColumnN
1962:         loc_oGrd.ColumnCount = 3
1963: 
1964:         WITH loc_oGrd
1965:             .Top            = par_nGrdTop
1966:             .Left           = par_nGrdLeft
1967:             .Width          = par_nGrdWidth
1968:             .Height         = par_nGrdHeight
1969:             .FontName       = "Tahoma"

*-- Linhas 2051 a 2114:
2051:         THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_SelTudoMov", par_nSelTop, par_nSelLeft, ;
2052:             par_nFontBtn, par_lPicPos, "geral_sel_pasta_26.jpg", ;
2053:             IIF(par_nFontBtn = 7, "Selecionar Tudo", "Seleciona Tudo"))
2054:         BINDEVENT(par_oCnt.cmd_4c_SelTudoMov, "Click", THIS, "BtnMarcarTudoMovimentacaoClick")
2055: 
2056:         *-- Botao "Apaga Tudo" (apaga do legado)
2057:         THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_ApagaMov", par_nApgTop, par_nApgLeft, ;
2058:             par_nFontBtn, par_lPicPos, "geral_pasta_26.jpg", ;
2059:             IIF(par_nFontBtn = 7, "Desmarca Tudo", "Apaga Tudo"))
2060:         BINDEVENT(par_oCnt.cmd_4c_ApagaMov, "Click", THIS, "BtnDesmarcarTudoMovimentacaoClick")
2061:     ENDPROC
2062: 
2063:     *--------------------------------------------------------------------------
2064:     * CriarGradeOpPendente - cria o par label "OP" + grade GrdNop e os dois
2065:     *   botoes de marcacao (Command2 = selecionar, Command1 = desmarcar).
2066:     *
2067:     *   Dump legado (identico em Envelope e FSintetico):
2068:     *     ColumnCount=2, HeaderHeight=0, RowHeight=18, GridLines=3,
2069:     *     ScrollBars=2, AllowRowSizing=.F., DeleteMark/RecordMark=.F.,
2070:     *     TabStop=.F., GridLineColor=238,238,238
2071:     *     Column1 = Marca (Check1, Sparse=.F., Width=15)
2072:     *     Column2 = Nops  (Width=72, ReadOnly=.T.)
2073:     *--------------------------------------------------------------------------
2074:     PROTECTED PROCEDURE CriarGradeOpPendente(par_oCnt, ;
2075:             par_nLblTop, par_nLblLeft, par_nLblWidth, par_nLblHeight, ;
2076:             par_nGrdTop, par_nGrdLeft, par_nGrdWidth, par_nGrdHeight, ;
2077:             par_nSelTop, par_nSelLeft, par_nApgTop, par_nApgLeft, ;
2078:             par_nFontBtn)
2079: 
2080:         LOCAL loc_oGrd
2081: 
2082:         *-- Label "OP" (Label2 do dump)
2083:         par_oCnt.AddObject("lbl_4c_OpPendente", "Label")
2084:         WITH par_oCnt.lbl_4c_OpPendente
2085:             .Caption       = "OP"
2086:             .Top           = par_nLblTop
2087:             .Left          = par_nLblLeft
2088:             .Width         = par_nLblWidth
2089:             .Height        = par_nLblHeight
2090:             .FontName      = "Tahoma"
2091:             .FontSize      = 8
2092:             .FontBold      = .T.
2093:             .FontUnderline = .F.
2094:             .AutoSize      = .F.
2095:             .BackStyle     = 0
2096:             .ForeColor     = RGB(90, 90, 90)
2097:             .Visible       = .T.
2098:         ENDWITH
2099: 
2100:         par_oCnt.AddObject("grd_4c_OpPendente", "Grid")
2101:         loc_oGrd = par_oCnt.grd_4c_OpPendente
2102: 
2103:         loc_oGrd.ColumnCount = 2
2104: 
2105:         WITH loc_oGrd
2106:             .Top            = par_nGrdTop
2107:             .Left           = par_nGrdLeft
2108:             .Width          = par_nGrdWidth
2109:             .Height         = par_nGrdHeight
2110:             .FontName       = "Tahoma"
2111:             .FontSize       = 8
2112:             .AllowRowSizing = .F.
2113:             .DeleteMark     = .F.
2114:             .RecordMark     = .F.

*-- Linhas 2166 a 2278:
2166:         *-- Command2 do legado = "Selecionar Tudo" (PicturePosition = 1 no dump)
2167:         THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_SelTudoOp", par_nSelTop, par_nSelLeft, ;
2168:             par_nFontBtn, .T., "geral_sel_pasta_26.jpg", "Selecionar Tudo")
2169:         BINDEVENT(par_oCnt.cmd_4c_SelTudoOp, "Click", THIS, "BtnMarcarTudoOpClick")
2170: 
2171:         *-- Command1 do legado = "Desmarca Tudo"
2172:         THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_ApagaOp", par_nApgTop, par_nApgLeft, ;
2173:             par_nFontBtn, .T., "geral_pasta_26.jpg", "Desmarca Tudo")
2174:         BINDEVENT(par_oCnt.cmd_4c_ApagaOp, "Click", THIS, "BtnDesmarcarTudoOpClick")
2175:     ENDPROC
2176: 
2177:     *--------------------------------------------------------------------------
2178:     * CriarBotaoMarcacao - CommandButton icone-only ao lado de uma grade de
2179:     *   selecao (SelTudo/apaga/Command1/Command2 do legado).
2180:     *
2181:     *   Dump legado: 40x40, Caption="", Verdana, TabStop=.F., WordWrap=.T.,
2182:     *   ForeColor=36,84,155, BackColor=255,255,255, Themes=.F.
2183:     *
2184:     *   DESVIO DELIBERADO do dump em duas propriedades: Themes = .T. e
2185:     *   DisabledPicture. CommandButton avulso (fora de CommandGroup) com
2186:     *   .Picture e Themes = .F. nao desenha o icone quando .Enabled = .F.;
2187:     *   como o botao e icone-only (Caption = ""), ele viraria um retangulo
2188:     *   vazio. Padrao canonico do projeto para botao avulso com icone.
2189:     *--------------------------------------------------------------------------
2190:     PROTECTED PROCEDURE CriarBotaoMarcacao(par_oCnt, par_cNome, par_nTop, par_nLeft, ;
2191:             par_nFontSize, par_lPicPos, par_cIcone, par_cTip)
2192: 
2193:         LOCAL loc_oBtn
2194: 
2195:         par_oCnt.AddObject(par_cNome, "CommandButton")
2196:         loc_oBtn = EVALUATE("par_oCnt." + par_cNome)
2197: 
2198:         WITH loc_oBtn
2199:             .Caption           = ""
2200:             .Top               = par_nTop
2201:             .Left              = par_nLeft
2202:             .Height            = 40
2203:             .Width             = 40
2204:             .FontName          = "Verdana"
2205:             .FontSize          = par_nFontSize
2206:             .FontBold          = .F.
2207:             .FontItalic        = .F.
2208:             .WordWrap          = .T.
2209:             .TabStop           = .F.
2210:             .ToolTipText       = par_cTip
2211:             .ForeColor         = RGB(36, 84, 155)
2212:             .BackColor         = RGB(255, 255, 255)
2213:             .DisabledBackColor = RGB(255, 255, 255)
2214:             .Picture           = gc_4c_CaminhoIcones + par_cIcone
2215:             .DisabledPicture   = gc_4c_CaminhoIcones + par_cIcone
2216:             .Themes            = .T.
2217:             .Visible           = .T.
2218:         ENDWITH
2219: 
2220:         IF par_lPicPos
2221:             loc_oBtn.PicturePosition = 1
2222:         ENDIF
2223:     ENDPROC
2224: 
2225:     *--------------------------------------------------------------------------
2226:     * CriarGradeComposicao - grade EDITAVEL "Componentes do Produto"
2227:     *   (grd_composicao do legado, container Produto).
2228:     *
2229:     *   Dump legado: ColumnCount=3, Width=392, Height=92, ScrollBars=2,
2230:     *   DeleteMark/RecordMark=.F., AllowHeaderSizing=.T., ForeColor=90,90,90,
2231:     *   GridLineColor=238,238,238 e HEADER VISIVEL (nao tem HeaderHeight=0).
2232:     *
2233:     *   As tres colunas vem com ColumnOrder trocada no SCX (col_mats=2,
2234:     *   col_dcompos=3, Col_Grupo=1), de modo que a ordem EXIBIDA e
2235:     *   Grupo / Item / Descricao. Como nao se renomeia Column no migrado, a
2236:     *   ordem e reproduzida atribuindo a propria ColumnOrder do dump.
2237:     *--------------------------------------------------------------------------
2238:     PROTECTED PROCEDURE CriarGradeComposicao(par_oCnt)
2239:         LOCAL loc_oGrd
2240: 
2241:         *-- Label "Componentes do Produto" (lbl_composicao do dump)
2242:         par_oCnt.AddObject("lbl_4c_Composicao", "Label")
2243:         WITH par_oCnt.lbl_4c_Composicao
2244:             .Caption    = "Componentes do Produto"
2245:             .Top        = 209
2246:             .Left       = 375
2247:             .Width      = 145
2248:             .Height     = 15
2249:             .FontName   = "Tahoma"
2250:             .FontSize   = 8
2251:             .FontBold   = .T.
2252:             .FontItalic = .F.
2253:             .AutoSize   = .F.
2254:             .BackStyle  = 0
2255:             .ForeColor  = RGB(90, 90, 90)
2256:             .Visible    = .T.
2257:         ENDWITH
2258: 
2259:         par_oCnt.AddObject("grd_4c_Composicao", "Grid")
2260:         loc_oGrd = par_oCnt.grd_4c_Composicao
2261: 
2262:         loc_oGrd.ColumnCount = 3
2263: 
2264:         WITH loc_oGrd
2265:             .Top               = 225
2266:             .Left              = 375
2267:             .Width             = 392
2268:             .Height            = 92
2269:             .FontName          = "Tahoma"
2270:             .FontSize          = 8
2271:             .AllowHeaderSizing = .T.
2272:             .DeleteMark        = .F.
2273:             .RecordMark        = .F.
2274:             .ScrollBars        = 2
2275:             .TabStop           = .F.
2276:             .Panel             = 1
2277:             .ForeColor         = RGB(90, 90, 90)
2278:             .GridLineColor     = RGB(238, 238, 238)

*-- Linhas 2372 a 2755:
2372:     *     - CsOpPend (grade OP) NAO e montado no Init - o legado zera o
2373:     *       RecordSource dos dois GrdNop e so os liga quando o usuario escolhe
2374:     *       o tipo 7 (OP) ou 9 (Fase Sintetico), dentro do
2375:     *       Get_Tipo.InteractiveChange. Aqui isso fica no funil
2376:     *       CarregarGradeOpPendente(), chamado conforme o tipo corrente.
2377:     *--------------------------------------------------------------------------
2378:     PROCEDURE CarregarLista()
2379:         LOCAL loc_lSucesso, loc_oErro, loc_oPg, loc_cCurTipo, loc_nTipo
2380: 
2381:         loc_lSucesso = .F.
2382: 
2383:         TRY
2384:             IF VARTYPE(THIS.this_oRelatorio) = "O"
2385:                 loc_oPg      = THIS.pgf_4c_Paginas.Page1
2386:                 loc_cCurTipo = THIS.this_oRelatorio.this_cCursorTipoOp
2387: 
2388:                 *-- Grade "Movimentacao": CsOperacao do legado
2389:                 IF THIS.this_oRelatorio.CarregarCursorTipoOp() AND USED(loc_cCurTipo)
2390:                     THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao,    loc_cCurTipo)
2391:                     THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Geral.grd_4c_Movimentacao,      loc_cCurTipo)
2392:                     THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Envelope.grd_4c_Movimentacao,   loc_cCurTipo)
2393:                     THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Pedido.grd_4c_Movimentacao,     loc_cCurTipo)
2394:                     THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_GrdGrupo.grd_4c_Movimentacao,   loc_cCurTipo)
2395:                     THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_FSintetico.grd_4c_Movimentacao, loc_cCurTipo)
2396:                     THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Resumo.grd_4c_Movimentacao,     loc_cCurTipo)
2397:                     THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Conta.grd_4c_Movimentacao,      loc_cCurTipo)
2398:                     THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_FaseSA.grd_4c_Movimentacao,     loc_cCurTipo)
2399:                     THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Previsao.grd_4c_Movimentacao,   loc_cCurTipo)
2400:                     loc_lSucesso = .T.
2401:                 ELSE
2402:                     IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
2403:                         MsgErro(THIS.this_oRelatorio.this_cMensagemErro, ;
2404:                             "Movimenta" + CHR(231) + CHR(227) + "o")
2405:                     ENDIF
2406:                 ENDIF
2407: 
2408:                 *-- Tipos de Geracao de OP a que o usuario tem acesso
2409:                 *   (bloco "Checa os acessos de tipo de producao" do Init legado)
2410:                 IF !THIS.this_oRelatorio.CarregarTiposGeracaoOp()
2411:                     IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
2412:                         MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Tipo de OP")
2413:                     ENDIF
2414:                 ENDIF
2415: 
2416:                 *-- Grade "Componentes do Produto": CsMatPrima do Load legado
2417:                 THIS.CriarCursorComposicao()
2418:                 IF USED("cursor_4c_Composicao")
2419:                     THIS.VincularGradeComposicao(loc_oPg.cnt_4c_Produto.grd_4c_Composicao, ;
2420:                         "cursor_4c_Composicao")
2421:                 ENDIF
2422: 
2423:                 *-- Grade "OP": somente nos tipos 7 (OP) e 9 (Fase Sintetico),
2424:                 *   como o Get_Tipo.InteractiveChange do legado
2425:                 loc_nTipo = loc_oPg.obj_4c_Get_Tipo.Value
2426:                 IF INLIST(loc_nTipo, 7, 9)
2427:                     THIS.CarregarGradeOpPendente()
2428:                 ENDIF
2429:             ENDIF
2430:         CATCH TO loc_oErro
2431:             MsgErro("Erro ao carregar as grades de sele" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
2432:                 loc_oErro.Message + CHR(13) + ;
2433:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2434:                 "Procedure: " + loc_oErro.Procedure, "Erro")
2435:         ENDTRY
2436: 
2437:         RETURN loc_lSucesso
2438:     ENDPROC
2439: 
2440:     *--------------------------------------------------------------------------
2441:     * CarregarGradeOpPendente - monta CsOpPend e liga as duas grades "OP".
2442:     *   Funil unico, chamado por CarregarLista() e pela troca de tipo
2443:     *   (Get_Tipo.InteractiveChange, Fase 7) - no legado as duas consultas a
2444:     *   SigCdNec e a ligacao dos GrdNop ficam dentro do Case do tipo 7/9.
2445:     *   PUBLIC: o funil e acionado de fora da classe.
2446:     *--------------------------------------------------------------------------
2447:     PROCEDURE CarregarGradeOpPendente()
2448:         LOCAL loc_lSucesso, loc_oErro, loc_oPg, loc_cCurOp
2449: 
2450:         loc_lSucesso = .F.
2451: 
2452:         TRY
2453:             IF VARTYPE(THIS.this_oRelatorio) = "O"
2454:                 loc_oPg    = THIS.pgf_4c_Paginas.Page1
2455:                 loc_cCurOp = THIS.this_oRelatorio.this_cCursorOpPendente
2456: 
2457:                 IF THIS.this_oRelatorio.CarregarOpsSelecionaveis() AND USED(loc_cCurOp)
2458:                     THIS.VincularGradeOpPendente(loc_oPg.cnt_4c_Envelope.grd_4c_OpPendente,   loc_cCurOp)
2459:                     THIS.VincularGradeOpPendente(loc_oPg.cnt_4c_FSintetico.grd_4c_OpPendente, loc_cCurOp)
2460:                     loc_lSucesso = .T.
2461:                 ELSE
2462:                     IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
2463:                         MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "OP")
2464:                     ENDIF
2465:                 ENDIF
2466:             ENDIF
2467:         CATCH TO loc_oErro
2468:             MsgErro("Erro ao carregar a grade de OP:" + CHR(13) + ;
2469:                 loc_oErro.Message + CHR(13) + ;
2470:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2471:                 "Procedure: " + loc_oErro.Procedure, "Erro")
2472:         ENDTRY
2473: 
2474:         RETURN loc_lSucesso
2475:     ENDPROC
2476: 
2477:     *--------------------------------------------------------------------------
2478:     * VincularGradeMovimentacao - liga uma grade "Movimentacao" ao cursor.
2479:     *   Ordem OBRIGATORIA: RecordSource -> ControlSource -> Width -> Header,
2480:     *   porque atribuir RecordSource recalcula as larguras para o default 90 e
2481:     *   zera os captions dos headers. RecordSource tambem recria os objetos
2482:     *   Column, por isso Sparse/CurrentControl/ReadOnly sao reaplicados.
2483:     *   Column2 (180px) = Dopes e Column3 (40px) = Abrevs - as posicoes fisicas
2484:     *   que o Init legado alcanca pelos nomes trocados.
2485:     *--------------------------------------------------------------------------
2486:     PROTECTED PROCEDURE VincularGradeMovimentacao(par_oGrade, par_cCursor)
2487:         WITH par_oGrade
2488:             .RecordSource = ""
2489:             .RecordSource = par_cCursor
2490: 
2491:             .Column1.ControlSource = par_cCursor + ".Marca"
2492:             .Column2.ControlSource = par_cCursor + ".Dopes"
2493:             .Column3.ControlSource = par_cCursor + ".Abrevs"
2494: 
2495:             *-- Larguras DEPOIS do bind (RecordSource reseta para 90)
2496:             .Column1.Width = 15
2497:             .Column2.Width = 180
2498:             .Column3.Width = 40
2499: 
2500:             *-- Headers do dump (HeaderHeight = 0 os mantem ocultos, mas o
2501:             *   legado declara estes captions)
2502:             .Column1.Header1.Caption   = ""
2503:             .Column1.Header1.ForeColor = RGB(90, 90, 90)
2504:             .Column2.Header1.Caption   = "Descrs"
2505:             .Column2.Header1.ForeColor = RGB(90, 90, 90)
2506:             .Column3.Header1.ForeColor = RGB(90, 90, 90)
2507: 
2508:             *-- Grid.ReadOnly propaga: as colunas vem DEPOIS dele
2509:             .ReadOnly = .F.
2510:             IF PEMSTATUS(.Column1, "chk_4c_Marca", 5)
2511:                 .Column1.Sparse         = .F.
2512:                 .Column1.CurrentControl = "chk_4c_Marca"
2513:             ENDIF
2514:             .Column1.ReadOnly = .F.
2515:             .Column2.ReadOnly = .T.
2516:             .Column3.ReadOnly = .T.
2517:         ENDWITH
2518: 
2519:         *-- Popular cursor nao repinta a grade: fechar com Go Top + Refresh
2520:         SELECT (par_cCursor)
2521:         GO TOP
2522:         par_oGrade.Refresh()
2523:     ENDPROC
2524: 
2525:     *--------------------------------------------------------------------------
2526:     * VincularGradeOpPendente - liga uma grade "OP" (GrdNop) ao cursor CsOpPend.
2527:     *   Column2 = Nops (Width = 72 no dump).
2528:     *--------------------------------------------------------------------------
2529:     PROTECTED PROCEDURE VincularGradeOpPendente(par_oGrade, par_cCursor)
2530:         WITH par_oGrade
2531:             .RecordSource = ""
2532:             .RecordSource = par_cCursor
2533: 
2534:             .Column1.ControlSource = par_cCursor + ".Marca"
2535:             .Column2.ControlSource = par_cCursor + ".Nops"
2536: 
2537:             .Column1.Width = 15
2538:             .Column2.Width = 72
2539: 
2540:             .Column1.Header1.Caption   = ""
2541:             .Column1.Header1.ForeColor = RGB(90, 90, 90)
2542:             .Column2.Header1.Caption   = "Descrs"
2543:             .Column2.Header1.ForeColor = RGB(90, 90, 90)
2544: 
2545:             .ReadOnly = .F.
2546:             IF PEMSTATUS(.Column1, "chk_4c_Marca", 5)
2547:                 .Column1.Sparse         = .F.
2548:                 .Column1.CurrentControl = "chk_4c_Marca"
2549:             ENDIF
2550:             .Column1.ReadOnly = .F.
2551:             .Column2.ReadOnly = .T.
2552:         ENDWITH
2553: 
2554:         SELECT (par_cCursor)
2555:         GO TOP
2556:         par_oGrade.Refresh()
2557:     ENDPROC
2558: 
2559:     *--------------------------------------------------------------------------
2560:     * VincularGradeComposicao - liga a grade "Componentes do Produto" ao
2561:     *   cursor local de digitacao. Larguras, headers e ColumnOrder do dump
2562:     *   reaplicados DEPOIS do RecordSource.
2563:     *--------------------------------------------------------------------------
2564:     PROTECTED PROCEDURE VincularGradeComposicao(par_oGrade, par_cCursor)
2565:         WITH par_oGrade
2566:             .RecordSource = ""
2567:             .RecordSource = par_cCursor
2568: 
2569:             .Column1.ControlSource = par_cCursor + ".mats"
2570:             .Column2.ControlSource = par_cCursor + ".dcompos"
2571:             .Column3.ControlSource = par_cCursor + ".Cgrus"
2572: 
2573:             .Column1.Width = 80
2574:             .Column2.Width = 256
2575:             .Column3.Width = 33
2576: 
2577:             .Column1.Header1.Caption   = "Item"
2578:             .Column1.Header1.Alignment = 2
2579:             .Column1.Header1.ForeColor = RGB(90, 90, 90)
2580:             .Column2.Header1.Caption   = "Descri" + CHR(231) + CHR(227) + "o"
2581:             .Column2.Header1.Alignment = 2
2582:             .Column2.Header1.ForeColor = RGB(90, 90, 90)
2583:             .Column3.Header1.Caption   = "Grupo"
2584:             .Column3.Header1.ForeColor = RGB(90, 90, 90)
2585: 
2586:             .ReadOnly         = .F.
2587:             .Column1.ReadOnly = .F.
2588:             .Column2.ReadOnly = .F.
2589:             .Column3.ReadOnly = .F.
2590: 
2591:             .Column1.ColumnOrder = 2
2592:             .Column2.ColumnOrder = 3
2593:             .Column3.ColumnOrder = 1
2594:         ENDWITH
2595: 
2596:         SELECT (par_cCursor)
2597:         GO TOP
2598:         par_oGrade.Refresh()
2599:     ENDPROC
2600: 
2601:     *--------------------------------------------------------------------------
2602:     * CriarCursorComposicao - cursor local da grade de componentes.
2603:     *   Transcrito do Load legado:
2604:     *     Create Cursor CsMatPrima (mats c(14), dcompos c(40), Cgrus c(3))
2605:     *     Select CsMatPrima / Index On Cgrus + mats Tag mats
2606:     *     Append Blank / Set Order To
2607:     *   O nome e o literal da property this_cCursorComposicao do BO
2608:     *   ("cursor_4c_Composicao") - CREATE CURSOR nao aceita nome por expressao.
2609:     *   TABLEREVERT so e chamado com buffering ligado: sem buffering ele
2610:     *   dispara erro 1586 em vez de ser inocuo.
2611:     *--------------------------------------------------------------------------
2612:     PROTECTED PROCEDURE CriarCursorComposicao()
2613:         IF USED("cursor_4c_Composicao")
2614:             IF CURSORGETPROP("Buffering", "cursor_4c_Composicao") > 1
2615:                 TABLEREVERT(.T., "cursor_4c_Composicao")
2616:             ENDIF
2617:             USE IN cursor_4c_Composicao
2618:         ENDIF
2619: 
2620:         CREATE CURSOR cursor_4c_Composicao (mats c(14), dcompos c(40), Cgrus c(3))
2621:         SELECT cursor_4c_Composicao
2622:         INDEX ON Cgrus + mats TAG mats
2623:         APPEND BLANK
2624:         SET ORDER TO
2625:         GO TOP
2626:     ENDPROC
2627: 
2628:     *--------------------------------------------------------------------------
2629:     * BtnMarcarTudoMovimentacaoClick - SelTudo.Click do legado:
2630:     *     Select CsOperacao / Replace All Marca With 1 / Go Top / ThisForm.Refresh
2631:     *   Um unico handler atende os 10 botoes porque todos agem no MESMO cursor
2632:     *   e o legado fecha com ThisForm.Refresh (repinta as 10 grades).
2633:     *--------------------------------------------------------------------------
2634:     PROCEDURE BtnMarcarTudoMovimentacaoClick()
2635:         IF VARTYPE(THIS.this_oRelatorio) = "O"
2636:             THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorTipoOp, 1)
2637:         ENDIF
2638:     ENDPROC
2639: 
2640:     *--------------------------------------------------------------------------
2641:     * BtnDesmarcarTudoMovimentacaoClick - apaga.Click do legado:
2642:     *     Select CsOperacao / Replace All Marca With 0 / Go Top / ThisForm.Refresh
2643:     *--------------------------------------------------------------------------
2644:     PROCEDURE BtnDesmarcarTudoMovimentacaoClick()
2645:         IF VARTYPE(THIS.this_oRelatorio) = "O"
2646:             THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorTipoOp, 0)
2647:         ENDIF
2648:     ENDPROC
2649: 
2650:     *--------------------------------------------------------------------------
2651:     * BtnMarcarTudoOpClick - Command2.Click do legado:
2652:     *     Select CsOpPend / Replace All Marca With 1 / Go Top / ThisForm.Refresh
2653:     *--------------------------------------------------------------------------
2654:     PROCEDURE BtnMarcarTudoOpClick()
2655:         IF VARTYPE(THIS.this_oRelatorio) = "O"
2656:             THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorOpPendente, 1)
2657:         ENDIF
2658:     ENDPROC
2659: 
2660:     *--------------------------------------------------------------------------
2661:     * BtnDesmarcarTudoOpClick - Command1.Click do legado:
2662:     *     Select CsOpPend / Replace All Marca With 0 / Go Top / ThisForm.Refresh
2663:     *--------------------------------------------------------------------------
2664:     PROCEDURE BtnDesmarcarTudoOpClick()
2665:         IF VARTYPE(THIS.this_oRelatorio) = "O"
2666:             THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorOpPendente, 0)
2667:         ENDIF
2668:     ENDPROC
2669: 
2670:     *--------------------------------------------------------------------------
2671:     * MarcarTudoCursor - corpo comum dos quatro botoes de marcacao.
2672:     *   par_nValor = 1 marca tudo, 0 desmarca tudo.
2673:     *--------------------------------------------------------------------------
2674:     PROTECTED PROCEDURE MarcarTudoCursor(par_cCursor, par_nValor)
2675:         LOCAL loc_oErro
2676: 
2677:         TRY
2678:             IF VARTYPE(par_cCursor) = "C" AND !EMPTY(par_cCursor) AND USED(par_cCursor)
2679:                 SELECT (par_cCursor)
2680:                 REPLACE ALL Marca WITH par_nValor
2681:                 GO TOP
2682:                 THIS.Refresh()
2683:             ENDIF
2684:         CATCH TO loc_oErro
2685:             MsgErro("Erro ao marcar os registros da grade:" + CHR(13) + ;
2686:                 loc_oErro.Message + CHR(13) + ;
2687:                 "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
2688:         ENDTRY
2689:     ENDPROC
2690: 
2691:     *--------------------------------------------------------------------------
2692:     * ObjGetTipoInteractiveChange - Do Case do Get_Tipo.InteractiveChange do
2693:     *   legado: alterna qual dos 13 containers de filtro fica visivel,
2694:     *   reposiciona cnt_4c__Observacao logo abaixo do container escolhido e
2695:     *   devolve o foco ao primeiro campo, exatamente como o SCX. PUBLIC
2696:     *   porque BINDEVENT exige metodo publico (regra #3); tambem chamado
2697:     *   diretamente por InicializarForm (apos ConfigurarPaginaLista) para
2698:     *   abrir o form ja com o container "Geral" (Value = 8) visivel, do
2699:     *   mesmo jeito que o legado chama ThisForm.Get_Tipo.InteractiveChange()
2700:     *   no fim do Init.
2701:     *
2702:     *   Os ramos 7 e 9 ("Por OP" / "Por Fase Sintetico") tambem montam a
2703:     *   grade "OP" (CsOpPend do legado) - delegado para o funil
2704:     *   CarregarGradeOpPendente() (Fase 4). O ramo 3 ("Por Produto") reseta
2705:     *   a grade de Componentes (Select CsMatPrima/Zap/Append Blank do
2706:     *   legado) via CriarCursorComposicao() + VincularGradeComposicao().
2707:     *
2708:     *   Say_Grupo/Say_Conta (labels "Fase :"/"Funcion" + CHR(225) + "rio:"
2709:     *   que o container Conta reusa no modo "Por Funcionario", ramo 5) nao
2710:     *   foram criados nas fases anteriores - so Say2/Say3 ("Grupo :"/
2711:     *   "Conta :", migrados como lbl_4c_Label2/lbl_4c_Label3) existem. Os
2712:     *   dois toggles ficam guardados por PEMSTATUS para nao quebrar o Init
2713:     *   enquanto esse par nao for adicionado em ConfigurarCamposConta.
2714:     *--------------------------------------------------------------------------
2715:     PROCEDURE ObjGetTipoInteractiveChange()
2716:         LOCAL loc_oPg, loc_oConta, loc_oObs, loc_nTipo
2717: 
2718:         loc_oPg    = THIS.pgf_4c_Paginas.Page1
2719:         loc_oConta = loc_oPg.cnt_4c_Conta
2720:         loc_oObs   = loc_oPg.cnt_4c__Observacao
2721:         loc_nTipo  = loc_oPg.obj_4c_Get_Tipo.Value
2722: 
2723:         THIS.LockScreen = .T.
2724: 
2725:         *-- Reset geral (With ThisForm do topo do legado)
2726:         loc_oConta.Visible                = .F.
2727:         loc_oPg.cnt_4c_Pedido.Visible      = .F.
2728:         loc_oPg.cnt_4c_Produto.Visible     = .F.
2729:         loc_oPg.cnt_4c_Envelope.Visible    = .F.
2730:         loc_oPg.cnt_4c_Geral.Visible       = .F.
2731:         loc_oPg.cnt_4c_FaseSA.Visible      = .F.
2732:         loc_oPg.cnt_4c_FSintetico.Visible  = .F.
2733:         loc_oPg.cnt_4c_Previsao.Visible    = .F.
2734:         loc_oPg.cnt_4c_Resumo.Visible      = .F.
2735:         loc_oPg.cnt_4c_GrdGrupo.Visible    = .F.
2736:         loc_oPg.cnt_4c_SelTpGOp.Visible    = .F.
2737:         loc_oObs.Visible = .T.
2738:         loc_oObs.Top     = 92
2739: 
2740:         loc_oConta.chk_4c_Chk_PesoReal.Visible = .F.
2741:         loc_oConta.txt_4c_IClis.Enabled        = .F.
2742:         loc_oConta.txt_4c_RClis.Enabled        = .F.
2743: 
2744:         *-- Update CsOperacao Set Marca = 0 - zera a marcacao da grade
2745:         *   "Movimentacao" ao trocar de tipo de relatorio
2746:         IF VARTYPE(THIS.this_oRelatorio) = "O" AND ;
2747:            USED(THIS.this_oRelatorio.this_cCursorTipoOp)
2748:             SELECT (THIS.this_oRelatorio.this_cCursorTipoOp)
2749:             REPLACE ALL Marca WITH 0
2750:             GO TOP
2751:         ENDIF
2752: 
2753:         *-- Sincroniza o tipo escolhido com o BO - consumido por
2754:         *   PrepararDados/ObterNomeFRX em Visualizar/Imprimir/Arquivos Email
2755:         *   (Fase 8 completa a sincronizacao dos demais filtros em

*-- Linhas 2782 a 2826:
2782:                 loc_oObs.Left = loc_oConta.Left
2783:                 loc_oConta.obj_4c_Opt_Foto.Visible = .T.
2784:                 loc_oConta.txt_4c_Grupo.SetFocus()
2785: 
2786:             CASE loc_nTipo = 2
2787:                 loc_oPg.cnt_4c_Pedido.Visible = .T.
2788:                 loc_oObs.Visible = .F.
2789:                 loc_oPg.cnt_4c_Pedido.lbl_4c_Label2.Visible       = .T.
2790:                 loc_oPg.cnt_4c_Pedido.obj_4c_Opt_Foto.Visible     = .T.
2791:                 loc_oPg.cnt_4c_Pedido.grd_4c_Movimentacao.Visible = .T.
2792:                 loc_oPg.cnt_4c_Pedido.cmd_4c_SelTudoMov.Visible   = .T.
2793:                 loc_oPg.cnt_4c_Pedido.cmd_4c_ApagaMov.Visible     = .T.
2794:                 loc_oPg.cnt_4c_Pedido.txt_4c_Pedido.SetFocus()
2795: 
2796:             CASE loc_nTipo = 3
2797:                 THIS.CriarCursorComposicao()
2798:                 IF USED("cursor_4c_Composicao")
2799:                     THIS.VincularGradeComposicao(loc_oPg.cnt_4c_Produto.grd_4c_Composicao, ;
2800:                         "cursor_4c_Composicao")
2801:                 ENDIF
2802:                 loc_oPg.cnt_4c_Produto.Visible = .T.
2803:                 loc_oObs.Top  = loc_oPg.cnt_4c_Produto.Top + loc_oPg.cnt_4c_Produto.Height + 2
2804:                 loc_oObs.Left = loc_oPg.cnt_4c_Produto.Left
2805:                 loc_oPg.cnt_4c_Produto.txt_4c_Produto.SetFocus()
2806: 
2807:             CASE INLIST(loc_nTipo, 4, 12)
2808:                 loc_oPg.cnt_4c_SelTpGOp.Visible = .T.
2809:                 loc_oObs.Top  = loc_oPg.cnt_4c_SelTpGOp.Top + loc_oPg.cnt_4c_SelTpGOp.Height + 2
2810:                 loc_oObs.Left = loc_oPg.cnt_4c_SelTpGOp.Left
2811:                 loc_oPg.cnt_4c_SelTpGOp.txt_4c_TgOps.SetFocus()
2812: 
2813:             CASE loc_nTipo = 5
2814:                 loc_oConta.Visible = .T.
2815:                 IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Grupo", 5)
2816:                     loc_oConta.lbl_4c_Say_Grupo.Visible = .T.
2817:                 ENDIF
2818:                 IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Conta", 5)
2819:                     loc_oConta.lbl_4c_Say_Conta.Visible = .T.
2820:                 ENDIF
2821:                 loc_oConta.chk_4c_Chk_PesoReal.Visible   = .T.
2822:                 loc_oConta.lbl_4c_Label2.Visible          = .F.
2823:                 loc_oConta.lbl_4c_Label3.Visible          = .F.
2824:                 loc_oConta.lbl_4c_Label4.Visible          = .T.
2825:                 loc_oConta.txt_4c_VOpI.Visible            = .F.
2826:                 loc_oConta.txt_4c_VOpf.Visible            = .F.

*-- Linhas 2836 a 2918:
2836:                 loc_oConta.txt_4c_IClis.Enabled    = .T.
2837:                 loc_oConta.txt_4c_RClis.Enabled    = .T.
2838:                 loc_oConta.txt_4c_Grupo.SetFocus()
2839: 
2840:             CASE loc_nTipo = 6
2841:                 loc_oPg.cnt_4c_Envelope.Visible = .T.
2842:                 loc_oPg.cnt_4c_Envelope.lbl_4c_Say_envelope.Caption = "Envelope : "
2843:                 loc_oPg.cnt_4c_Envelope.lbl_4c__tipo.Visible        = .F.
2844:                 loc_oPg.cnt_4c_Envelope.obj_4c_TipoOp.Visible       = .F.
2845:                 loc_oObs.Top  = loc_oPg.cnt_4c_Envelope.Top + loc_oPg.cnt_4c_Envelope.Height + 2
2846:                 loc_oObs.Left = loc_oPg.cnt_4c_Envelope.Left
2847:                 loc_oPg.cnt_4c_Envelope.txt_4c_Envelope.SetFocus()
2848: 
2849:             CASE loc_nTipo = 7
2850:                 THIS.CarregarGradeOpPendente()
2851:                 loc_oPg.cnt_4c_Envelope.Visible = .T.
2852:                 loc_oPg.cnt_4c_Envelope.lbl_4c_Say_envelope.Caption = "O.P. : "
2853:                 loc_oPg.cnt_4c_Envelope.lbl_4c__tipo.Visible        = .T.
2854:                 loc_oPg.cnt_4c_Envelope.obj_4c_TipoOp.Visible       = .T.
2855:                 loc_oObs.Top  = loc_oPg.cnt_4c_Envelope.Top + loc_oPg.cnt_4c_Envelope.Height + 2
2856:                 loc_oObs.Left = loc_oPg.cnt_4c_Envelope.Left
2857:                 loc_oPg.cnt_4c_Envelope.txt_4c_Envelope.SetFocus()
2858: 
2859:             CASE loc_nTipo = 8
2860:                 loc_oPg.cnt_4c_Geral.Visible = .T.
2861:                 loc_oObs.Top  = loc_oPg.cnt_4c_Geral.Top + loc_oPg.cnt_4c_Geral.Height + 2
2862:                 loc_oObs.Left = loc_oPg.cnt_4c_Geral.Left
2863: 
2864:             CASE loc_nTipo = 9
2865:                 THIS.CarregarGradeOpPendente()
2866:                 loc_oPg.cnt_4c_FSintetico.Visible = .T.
2867:                 loc_oObs.Top  = loc_oPg.cnt_4c_FSintetico.Top + loc_oPg.cnt_4c_FSintetico.Height + 2
2868:                 loc_oObs.Left = loc_oPg.cnt_4c_FSintetico.Left
2869:                 loc_oPg.cnt_4c_FSintetico.txt_4c_Grupo.SetFocus()
2870: 
2871:             CASE loc_nTipo = 10
2872:                 loc_oPg.cnt_4c_FaseSA.Visible = .T.
2873:                 loc_oObs.Top  = loc_oPg.cnt_4c_FaseSA.Top + loc_oPg.cnt_4c_FaseSA.Height + 2
2874:                 loc_oObs.Left = loc_oPg.cnt_4c_FaseSA.Left
2875:                 loc_oPg.cnt_4c_FaseSA.txt_4c_Nop.SetFocus()
2876: 
2877:             CASE INLIST(loc_nTipo, 11, 17)
2878:                 loc_oPg.cnt_4c_Previsao.Visible = .T.
2879:                 loc_oPg.cnt_4c_Previsao.txt_4c__dt_inicial.Value = CTOD("")
2880:                 loc_oPg.cnt_4c_Previsao.txt_4c__dt_final.Value   = CTOD("31/12/9999")
2881:                 loc_oObs.Top  = loc_oPg.cnt_4c_Previsao.Top + loc_oPg.cnt_4c_Previsao.Height + 2
2882:                 loc_oObs.Left = loc_oPg.cnt_4c_Previsao.Left
2883:                 loc_oPg.cnt_4c_Previsao.txt_4c_Grupo.SetFocus()
2884: 
2885:             CASE loc_nTipo = 13
2886:                 loc_oPg.cnt_4c_Resumo.Visible = .T.
2887:                 loc_oObs.Top  = loc_oPg.cnt_4c_Resumo.Top + loc_oPg.cnt_4c_Resumo.Height + 1
2888:                 loc_oObs.Left = loc_oPg.cnt_4c_Resumo.Left
2889:                 loc_oPg.cnt_4c_Resumo.chk_4c_Chk_QuebraOp.SetFocus()
2890: 
2891:             CASE loc_nTipo = 14
2892:                 loc_oPg.cnt_4c_Pedido.Visible = .T.
2893:                 loc_oObs.Top  = loc_oPg.cnt_4c_Pedido.Top + loc_oPg.cnt_4c_Pedido.Height + 1
2894:                 loc_oObs.Left = loc_oPg.cnt_4c_Pedido.Left
2895:                 loc_oPg.cnt_4c_Pedido.lbl_4c_Label2.Visible   = .F.
2896:                 loc_oPg.cnt_4c_Pedido.obj_4c_Opt_Foto.Visible = .F.
2897:                 loc_oPg.cnt_4c_Pedido.txt_4c_Pedido.SetFocus()
2898: 
2899:             CASE INLIST(loc_nTipo, 15, 16)
2900:                 loc_oPg.cnt_4c_GrdGrupo.Visible = .T.
2901:                 loc_oObs.Top  = loc_oPg.cnt_4c_GrdGrupo.Top + loc_oPg.cnt_4c_GrdGrupo.Height + 1
2902:                 loc_oObs.Left = loc_oPg.cnt_4c_GrdGrupo.Left
2903:                 loc_oPg.cnt_4c_GrdGrupo.txt_4c_Grupo.SetFocus()
2904:         ENDCASE
2905: 
2906:         THIS.Refresh()
2907:         THIS.LockScreen = .F.
2908:     ENDPROC
2909: 
2910:     *--------------------------------------------------------------------------
2911:     * FormParaRelatorio - FASE 8/8: transfere TODOS os filtros dos 13
2912:     *   containers (mais Get_Tipo e Cnt_Observacao) do Form para as properties
2913:     *   this_* do SIGREPPDBO. Metodo chave do form REPORT (equivalente ao
2914:     *   FormParaBO dos forms CRUD) - sem ele, Visualizar()/Imprimir()/
2915:     *   GerarExcel() leriam so os defaults declarados no BO, ignorando
2916:     *   tudo que o usuario preencheu na tela.
2917:     *
2918:     *   Chamado no INICIO de BtnVisualizarClick/BtnImprimirClick/

*-- Linhas 2927 a 3041:
2927:     *
2928:     *   CheckBox (Value numerico) convertido para LOGICAL com "= 1" (regra
2929:     *   CLAUDE.md - CheckBox.Value NUNCA atribuido direto a property .F./.T.).
2930:     *   OptionGroup.Value (indice 1-based) copiado DIRETO para property
2931:     *   numerica - nunca convertido para logico (regra #188).
2932:     *--------------------------------------------------------------------------
2933:     PROCEDURE FormParaRelatorio()
2934:         LOCAL loc_oPg, loc_oBO, loc_oCnt
2935: 
2936:         IF VARTYPE(THIS.this_oRelatorio) != "O"
2937:             RETURN
2938:         ENDIF
2939: 
2940:         loc_oPg = THIS.pgf_4c_Paginas.Page1
2941:         loc_oBO = THIS.this_oRelatorio
2942: 
2943:         *-- Tipo de analise (Get_Tipo) - ObjGetTipoInteractiveChange ja
2944:         *   sincroniza a cada troca, mas repetir aqui garante consistencia
2945:         *   mesmo se o usuario nunca tiver trocado de opcao.
2946:         loc_oBO.this_nTipo = loc_oPg.obj_4c_Get_Tipo.Value
2947: 
2948:         *-- Produto
2949:         loc_oCnt = loc_oPg.cnt_4c_Produto
2950:         loc_oBO.this_cProduto              = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)
2951:         loc_oBO.this_cDProduto              = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)
2952:         loc_oBO.this_cEquivalente           = ALLTRIM(loc_oCnt.txt_4c_Equivalente.Value)
2953:         loc_oBO.this_cCdGrupoProduto        = ALLTRIM(loc_oCnt.txt_4c__cd_grupo.Value)
2954:         loc_oBO.this_cDsGrupoProduto        = ALLTRIM(loc_oCnt.txt_4c__ds_grupo.Value)
2955:         loc_oBO.this_cCdSgrupoProduto       = ALLTRIM(loc_oCnt.txt_4c__cd_sgrupo.Value)
2956:         loc_oBO.this_cDsSgrupoProduto       = ALLTRIM(loc_oCnt.txt_4c__ds_sgrupo.Value)
2957:         loc_oBO.this_nFotoProduto           = loc_oCnt.obj_4c_Opt_Foto.Value
2958:         loc_oBO.this_cLinhaProduto          = ALLTRIM(loc_oCnt.txt_4c_Lin.Value)
2959:         loc_oBO.this_cColecaoProduto        = ALLTRIM(loc_oCnt.txt_4c_Col.Value)
2960:         loc_oBO.this_cPromocaoProduto       = ALLTRIM(loc_oCnt.txt_4c__promo.Value)
2961:         loc_oBO.this_cTgOpsProduto          = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
2962:         loc_oBO.this_cRefFornecedorProduto  = ALLTRIM(loc_oCnt.txt_4c__ref_fornecedor.Value)
2963: 
2964:         *-- Geral
2965:         loc_oCnt = loc_oPg.cnt_4c_Geral
2966:         loc_oBO.this_nOrdemGeral  = loc_oCnt.obj_4c_Opt_Geral.Value
2967:         loc_oBO.this_lImpObsGeral = (loc_oCnt.chk_4c_Opt_ImpObs.Value = 1)
2968:         loc_oBO.this_cTgOpsGeral  = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
2969: 
2970:         *-- Cnt_Observacao (comum a todos os tipos)
2971:         loc_oCnt = loc_oPg.cnt_4c__Observacao
2972:         loc_oBO.this_nCodObs  = loc_oCnt.txt_4c_CodObs.Value
2973:         loc_oBO.this_cDescObs = ALLTRIM(loc_oCnt.txt_4c_Dobs.Value)
2974: 
2975:         *-- SelTpGOp
2976:         loc_oBO.this_cTgOpsSelTpGOp = ALLTRIM(loc_oPg.cnt_4c_SelTpGOp.txt_4c_TgOps.Value)
2977: 
2978:         *-- Envelope
2979:         loc_oCnt = loc_oPg.cnt_4c_Envelope
2980:         loc_oBO.this_nEnvelope       = loc_oCnt.txt_4c_Envelope.Value
2981:         loc_oBO.this_cClasseEnvelope = ALLTRIM(loc_oCnt.txt_4c_Class.Value)
2982:         loc_oBO.this_nTipoOpEnvelope = loc_oCnt.obj_4c_TipoOp.Value
2983:         loc_oBO.this_cTgOpsEnvelope  = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
2984:         loc_oBO.this_cCodJob         = ALLTRIM(loc_oCnt.txt_4c_Job.Value)
2985:         loc_oBO.this_cDescJob        = ALLTRIM(loc_oCnt.txt_4c_Djob.Value)
2986: 
2987:         *-- Pedido
2988:         loc_oCnt = loc_oPg.cnt_4c_Pedido
2989:         loc_oBO.this_cPedido          = ALLTRIM(loc_oCnt.txt_4c_Pedido.Value)
2990:         loc_oBO.this_nNumeroPedido    = loc_oCnt.txt_4c_Numero.Value
2991:         loc_oBO.this_cDocumentoPedido = ALLTRIM(loc_oCnt.txt_4c_Documento.Value)
2992:         loc_oBO.this_nFotoPedido      = loc_oCnt.obj_4c_Opt_Foto.Value
2993:         loc_oBO.this_cTgOpsPedido     = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
2994: 
2995:         *-- GrdGrupo (Fase + Funcionario)
2996:         loc_oCnt = loc_oPg.cnt_4c_GrdGrupo
2997:         loc_oBO.this_cFaseGrdGrupo          = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
2998:         loc_oBO.this_cFuncionarioGrdGrupo   = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
2999:         loc_oBO.this_cDFuncionarioGrdGrupo  = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
3000:         loc_oBO.this_nQuebraGrdGrupo        = loc_oCnt.obj_4c_Opt_quebra.Value
3001:         loc_oBO.this_cTgOpsGrdGrupo         = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
3002: 
3003:         *-- FSintetico (Grupo/Conta do cliente)
3004:         loc_oCnt = loc_oPg.cnt_4c_FSintetico
3005:         loc_oBO.this_cGrupoClienteFSintetico  = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
3006:         loc_oBO.this_cContaClienteFSintetico  = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
3007:         loc_oBO.this_cDContaClienteFSintetico = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
3008:         loc_oBO.this_cPedidoFSintetico         = ALLTRIM(loc_oCnt.txt_4c_Pedido.Value)
3009:         loc_oBO.this_dDtInicialFSintetico      = loc_oCnt.txt_4c__dt_inicial.Value
3010:         loc_oBO.this_dDtFinalFSintetico        = loc_oCnt.txt_4c__dt_final.Value
3011:         loc_oBO.this_nNumeroFSintetico         = loc_oCnt.txt_4c_Numero.Value
3012:         loc_oBO.this_cClasseFSintetico         = ALLTRIM(loc_oCnt.txt_4c_Class.Value)
3013:         loc_oBO.this_nTpProFSintetico          = loc_oCnt.obj_4c_Opt_tppro.Value
3014:         loc_oBO.this_nOrdemFSintetico          = loc_oCnt.obj_4c_Opt_Ordem.Value
3015:         loc_oBO.this_cTgOpsFSintetico          = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
3016: 
3017:         *-- Resumo (Fase)
3018:         loc_oCnt = loc_oPg.cnt_4c_Resumo
3019:         loc_oBO.this_lQuebraOpResumo = (loc_oCnt.chk_4c_Chk_QuebraOp.Value = 1)
3020:         loc_oBO.this_cTgOpsResumo    = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
3021:         loc_oBO.this_cFaseResumo     = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
3022:         loc_oBO.this_cProdutoResumo  = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)
3023:         loc_oBO.this_cDProdutoResumo = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)
3024: 
3025:         *-- Conta (Grupo/Conta do cliente, periodos, vendedor)
3026:         loc_oCnt = loc_oPg.cnt_4c_Conta
3027:         loc_oBO.this_cGrupoConta     = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
3028:         loc_oBO.this_cContaConta     = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
3029:         loc_oBO.this_cDContaConta    = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
3030:         loc_oBO.this_cDocumentoConta = ALLTRIM(loc_oCnt.txt_4c_Documento.Value)
3031:         loc_oBO.this_nCompoConta     = loc_oCnt.obj_4c_Opt_Compo.Value
3032:         loc_oBO.this_nFotoConta      = loc_oCnt.obj_4c_Opt_Foto.Value
3033:         loc_oBO.this_lPesoRealConta  = (loc_oCnt.chk_4c_Chk_PesoReal.Value = 1)
3034:         loc_oBO.this_nOrdemConta     = loc_oCnt.obj_4c_Opt_Ordem.Value
3035:         loc_oBO.this_dDataiConta     = loc_oCnt.txt_4c_Datai.Value
3036:         loc_oBO.this_dDatafConta     = loc_oCnt.txt_4c_Dataf.Value
3037:         loc_oBO.this_dVOpIConta      = loc_oCnt.txt_4c_VOpI.Value
3038:         loc_oBO.this_dVOpfConta      = loc_oCnt.txt_4c_VOpf.Value
3039:         loc_oBO.this_cTgOpsConta     = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
3040:         loc_oBO.this_cProdutoConta   = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)
3041:         loc_oBO.this_cDProdutoConta  = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)

*-- Linhas 3047 a 3067:
3047:         loc_oBO.this_nEnvelopeConta  = loc_oCnt.txt_4c_Envelope.Value
3048:         loc_oBO.this_cVendsConta     = ALLTRIM(loc_oCnt.txt_4c_Vends.Value)
3049:         loc_oBO.this_cDVendsConta    = ALLTRIM(loc_oCnt.txt_4c_DVends.Value)
3050: 
3051:         *-- faseSA (Fase Atual/Seguinte, Cliente, Funcionario, Grupo/Subgrupo)
3052:         loc_oCnt = loc_oPg.cnt_4c_FaseSA
3053:         loc_oBO.this_cClienteFaseSA           = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
3054:         loc_oBO.this_cDClienteFaseSA          = ALLTRIM(loc_oCnt.txt_4c_Dconta.Value)
3055:         loc_oBO.this_dDataiFaseSA             = loc_oCnt.txt_4c_Datai.Value
3056:         loc_oBO.this_dDatafFaseSA             = loc_oCnt.txt_4c_Dataf.Value
3057:         loc_oBO.this_nNopFaseSA               = loc_oCnt.txt_4c_Nop.Value
3058:         loc_oBO.this_nOrdemFaseSA             = loc_oCnt.obj_4c_Opt_Ordem.Value
3059:         loc_oBO.this_lTipoMaterialFaseSA      = (loc_oCnt.chk_4c_Tipo_material.Value = 1)
3060:         loc_oBO.this_lDescricaoFaseSA         = (loc_oCnt.chk_4c_Chk_descricao.Value = 1)
3061:         loc_oBO.this_cFaseAtualFaseSA         = ALLTRIM(loc_oCnt.txt_4c_FaseAtual.Value)
3062:         loc_oBO.this_lAnalisarSequenciaFaseSA = (loc_oCnt.chk_4c_Chk_Fase.Value = 1)
3063:         loc_oBO.this_cFaseSeguinteFaseSA      = ALLTRIM(loc_oCnt.txt_4c_Fase.Value)
3064:         loc_oBO.this_cTgOpsFaseSA             = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
3065:         loc_oBO.this_dVOpIFaseSA              = loc_oCnt.txt_4c_VOpI.Value
3066:         loc_oBO.this_dVOpfFaseSA              = loc_oCnt.txt_4c_VOpf.Value
3067:         loc_oBO.this_lVencOpFaseSA            = (loc_oCnt.chk_4c_Chk_vencOp.Value = 1)

*-- Linhas 3082 a 3362:
3082:         loc_oCnt = loc_oPg.cnt_4c__Periodo
3083:         loc_oBO.this_dDtIEncerramento = loc_oCnt.txt_4c_DtI.Value
3084:         loc_oBO.this_dDtFEncerramento = loc_oCnt.txt_4c_DtF.Value
3085: 
3086:         *-- Previsao (Fase, periodo, empresa, UF)
3087:         loc_oCnt = loc_oPg.cnt_4c_Previsao
3088:         loc_oBO.this_lDescricaoPrevisao = (loc_oCnt.chk_4c_Chk_descricao.Value = 1)
3089:         loc_oBO.this_cFasePrevisao      = ALLTRIM(loc_oCnt.txt_4c_Grupo.Value)
3090:         loc_oBO.this_dDtInicialPrevisao = loc_oCnt.txt_4c__dt_inicial.Value
3091:         loc_oBO.this_dDtFinalPrevisao   = loc_oCnt.txt_4c__dt_final.Value
3092:         loc_oBO.this_cTgOpsPrevisao     = ALLTRIM(loc_oCnt.txt_4c_TgOps.Value)
3093:         loc_oBO.this_cEmpresaPrevisao   = ALLTRIM(loc_oCnt.txt_4c_Empresa.Value)
3094:         loc_oBO.this_cDEmpresaPrevisao  = ALLTRIM(loc_oCnt.txt_4c_Dempresa.Value)
3095:         loc_oBO.this_cEstadoPrevisao    = ALLTRIM(loc_oCnt.txt_4c_Estado.Value)
3096:     ENDPROC
3097: 
3098:     *--------------------------------------------------------------------------
3099:     * BtnVisualizarClick - Visualiza o relatorio em tela (preview).
3100:     *   Botao 1 do cmg_4c_Botoes. Chama FormParaRelatorio() ANTES de
3101:     *   Visualizar() - sem isso o BO usaria so os defaults declarados nas
3102:     *   properties, ignorando tudo que o usuario preencheu na tela.
3103:     *   O BO ja mostra a mensagem de erro em cada caminho de falha
3104:     *   (CATCH / FRX ausente / cursor vazio - regra #122), entao so reexibe
3105:     *   quando o BO deixou algo em this_cMensagemErro sem mostrar por conta
3106:     *   propria (this_lErroExibido ainda .F.).
3107:     *--------------------------------------------------------------------------
3108:     PROCEDURE BtnVisualizarClick()
3109:         THIS.FormParaRelatorio()
3110:         IF !THIS.this_oRelatorio.Visualizar()
3111:             IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro) AND ;
3112:                !THIS.this_oRelatorio.this_lErroExibido
3113:                 IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
3114:                 MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Visualizar")
3115:                 ENDIF
3116:             ENDIF
3117:         ENDIF
3118:     ENDPROC
3119: 
3120:     *--------------------------------------------------------------------------
3121:     * BtnImprimirClick - Imprime o relatorio com dialogo de impressora.
3122:     *   Botao 2 do cmg_4c_Botoes. FormParaRelatorio() ANTES de Imprimir() -
3123:     *   ver comentario de BtnVisualizarClick.
3124:     *--------------------------------------------------------------------------
3125:     PROCEDURE BtnImprimirClick()
3126:         THIS.FormParaRelatorio()
3127:         IF !THIS.this_oRelatorio.Imprimir()
3128:             IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro) AND ;
3129:                !THIS.this_oRelatorio.this_lErroExibido
3130:                 IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
3131:                 MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Imprimir")
3132:                 ENDIF
3133:             ENDIF
3134:         ENDIF
3135:     ENDPROC
3136: 
3137:     *--------------------------------------------------------------------------
3138:     * BtnExcelClick - "Arquivos Email": gera o relatorio num arquivo texto em
3139:     *   projeto\app\reports (equivalente ao Documento do legado). Botao 3 do
3140:     *   cmg_4c_Botoes. FormParaRelatorio() ANTES de GerarExcel() - ver
3141:     *   comentario de BtnVisualizarClick.
3142:     *--------------------------------------------------------------------------
3143:     PROCEDURE BtnExcelClick()
3144:         THIS.FormParaRelatorio()
3145:         IF !THIS.this_oRelatorio.GerarExcel()
3146:             IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro) AND ;
3147:                !THIS.this_oRelatorio.this_lErroExibido
3148:                 IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
3149:                 MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Arquivos Email")
3150:                 ENDIF
3151:             ENDIF
3152:         ENDIF
3153:     ENDPROC
3154: 
3155:     *--------------------------------------------------------------------------
3156:     * BtnEncerrarClick - Fecha o formulario de relatorio.
3157:     *   Botao 4 (Cancel = .T.) do cmg_4c_Botoes.
3158:     *--------------------------------------------------------------------------
3159:     PROCEDURE BtnEncerrarClick()
3160:         THIS.Release()
3161:     ENDPROC
3162: 
3163:     *--------------------------------------------------------------------------
3164:     * AlternarPagina - navega no PageFrame de filtros.
3165:     *   O form REPORT tem UMA pagina ("Filtros"), entao o metodo valida o
3166:     *   indice antes de atribuir e e o ponto unico por onde a navegacao passa.
3167:     *   PUBLIC (o harness de teste chama de fora).
3168:     *--------------------------------------------------------------------------
3169:     PROCEDURE AlternarPagina(par_nPagina)
3170:         LOCAL loc_lSucesso
3171: 
3172:         loc_lSucesso = .F.
3173: 
3174:         IF VARTYPE(THIS.pgf_4c_Paginas) = "O" AND VARTYPE(par_nPagina) = "N" AND ;
3175:            par_nPagina >= 1 AND par_nPagina <= THIS.pgf_4c_Paginas.PageCount
3176:             THIS.pgf_4c_Paginas.ActivePage = par_nPagina
3177:             loc_lSucesso = .T.
3178:         ENDIF
3179: 
3180:         RETURN loc_lSucesso
3181:     ENDPROC
3182: 
3183:     *--------------------------------------------------------------------------
3184:     * AplicarValorGrupo - helper de BOParaForm: repoe o Value de um
3185:     *   OptionGroup a partir de uma property NUMERICA do BO.
3186:     *
3187:     *   OptionGroup.Value e o INDICE do botao marcado, 1-based: 0 nao e
3188:     *   "desmarcado", e valor FORA de faixa. Property do BO ainda no default
3189:     *   (0), ou com valor maior que o ButtonCount, NAO pode ser atribuida -
3190:     *   deixaria o grupo visualmente sem opcao marcada e, no caminho de volta
3191:     *   (FormParaRelatorio), gravaria 0 numa coluna 1-based. Fora da faixa o
3192:     *   metodo NAO toca no controle, preservando o indice inicial transcrito
3193:     *   do SCX (1, 2 ou 3 conforme o grupo).
3194:     *
3195:     *   IF aninhado de proposito: VFP9 nao faz short-circuit em AND, entao
3196:     *   "par_nValor >= 1" seria avaliado mesmo com o parametro omitido
3197:     *   (VARTYPE "L") e estouraria type mismatch - mesmo cuidado que
3198:     *   AdicionarLabelFiltro ja toma.
3199:     *--------------------------------------------------------------------------
3200:     PROTECTED PROCEDURE AplicarValorGrupo(par_oGrupo, par_nValor)
3201:         IF VARTYPE(par_oGrupo) = "O"
3202:             IF VARTYPE(par_nValor) = "N"
3203:                 IF par_nValor >= 1 AND par_nValor <= par_oGrupo.ButtonCount
3204:                     par_oGrupo.Value = par_nValor
3205:                 ENDIF
3206:             ENDIF
3207:         ENDIF
3208:     ENDPROC
3209: 
3210:     *--------------------------------------------------------------------------
3211:     * FormParaBO - Tela -> BO. Em form REPORT o que se transfere sao os
3212:     *   FILTROS, nao os campos de um registro.
3213:     *
3214:     *   FONTE UNICA: delega para FormParaRelatorio(), que e o funil que os
3215:     *   tres botoes de geracao (Visualizar / Imprimir / Arquivos Email) ja
3216:     *   usam. Duplicar as ~90 atribuicoes aqui faria as duas copias
3217:     *   divergirem no primeiro filtro novo.
3218:     *
3219:     *   PROTECTED EXPLICITO: FormBase declara FormParaBO como PROTECTED e em
3220:     *   VFP9 a subclasse NAO alarga escopo herdado - sem o modificador, o
3221:     *   metodo continuaria protegido e a declaracao mentiria sobre o escopo.
3222:     *--------------------------------------------------------------------------
3223:     PROTECTED PROCEDURE FormParaBO()
3224:         THIS.FormParaRelatorio()
3225:     ENDPROC
3226: 
3227:     *--------------------------------------------------------------------------
3228:     * BOParaForm - BO -> tela. Contrapartida EXATA de FormParaRelatorio()
3229:     *
3230:     *   Recoloca nos controles dos 13 containers de filtro os valores
3231:     *   guardados nas properties this_* do SIGREPPDBO, campo a campo e na
3232:     *   MESMA ordem da ida. Serve para:
3233:     *     - refletir na tela a normalizacao que o BO faz (ex.: data final
3234:     *       vazia que vira 31/12/9999, codigo resolvido por lookup), mantendo
3235:     *       as duas pontas em sincronia;
3236:     *     - repor os filtros depois de um acionamento, para o usuario ajustar
3237:     *       um campo e gerar de novo sem redigitar o resto.
3238:     *
3239:     *   Conversoes - sao as INVERSAS das da ida, nao atribuicoes diretas:
3240:     *     - property LOGICA -> CheckBox.Value NUMERICO com IIF(x, 1, 0).
3241:     *       CheckBox.Value e numerico nestes containers
3242:     *       (AdicionarCheckBoxFiltro cria com .Value numerico); atribuir
3243:     *       .T./.F. mudaria o TIPO do controle e o "= 1" da volta passaria a
3244:     *       estourar type mismatch.
3245:     *     - property NUMERICA de CheckBox (chk_4c_Opt_Foto da faseSA, que no
3246:     *       dump e CheckBox e nao OptionGroup) -> IIF(x = 1, 1, 0), para
3247:     *       nunca sair da faixa 0/1 que o controle aceita.
3248:     *     - property NUMERICA de OptionGroup -> THIS.AplicarValorGrupo(), que
3249:     *       respeita o indice 1-based (ver o helper).
3250:     *     - property DATE -> ConverterParaData(), que normaliza DATE/DATETIME/
3251:     *       CHAR: atribuir DATETIME a TextBox criado com {} faz a comparacao
3252:     *       seguinte estourar erro 11 em runtime.
3253:     *
3254:     *   PROTECTED EXPLICITO pelo mesmo motivo de FormParaBO.
3255:     *--------------------------------------------------------------------------
3256:     PROTECTED PROCEDURE BOParaForm()
3257:         LOCAL loc_oPg, loc_oBO, loc_oCnt, loc_oErro, loc_lProsseguir
3258: 
3259:         loc_lProsseguir = (VARTYPE(THIS.this_oRelatorio) = "O")
3260: 
3261:         TRY
3262:             IF loc_lProsseguir
3263:                 loc_oPg = THIS.pgf_4c_Paginas.Page1
3264:                 loc_oBO = THIS.this_oRelatorio
3265: 
3266:                 *-- Tipo de analise (Get_Tipo)
3267:                 THIS.AplicarValorGrupo(loc_oPg.obj_4c_Get_Tipo, loc_oBO.this_nTipo)
3268: 
3269:                 *-- Produto
3270:                 loc_oCnt = loc_oPg.cnt_4c_Produto
3271:                 loc_oCnt.txt_4c_Produto.Value         = loc_oBO.this_cProduto
3272:                 loc_oCnt.txt_4c_Dproduto.Value        = loc_oBO.this_cDProduto
3273:                 loc_oCnt.txt_4c_Equivalente.Value     = loc_oBO.this_cEquivalente
3274:                 loc_oCnt.txt_4c__cd_grupo.Value       = loc_oBO.this_cCdGrupoProduto
3275:                 loc_oCnt.txt_4c__ds_grupo.Value       = loc_oBO.this_cDsGrupoProduto
3276:                 loc_oCnt.txt_4c__cd_sgrupo.Value      = loc_oBO.this_cCdSgrupoProduto
3277:                 loc_oCnt.txt_4c__ds_sgrupo.Value      = loc_oBO.this_cDsSgrupoProduto
3278:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Foto, loc_oBO.this_nFotoProduto)
3279:                 loc_oCnt.txt_4c_Lin.Value             = loc_oBO.this_cLinhaProduto
3280:                 loc_oCnt.txt_4c_Col.Value             = loc_oBO.this_cColecaoProduto
3281:                 loc_oCnt.txt_4c__promo.Value          = loc_oBO.this_cPromocaoProduto
3282:                 loc_oCnt.txt_4c_TgOps.Value           = loc_oBO.this_cTgOpsProduto
3283:                 loc_oCnt.txt_4c__ref_fornecedor.Value = loc_oBO.this_cRefFornecedorProduto
3284: 
3285:                 *-- Geral
3286:                 loc_oCnt = loc_oPg.cnt_4c_Geral
3287:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Geral, loc_oBO.this_nOrdemGeral)
3288:                 loc_oCnt.chk_4c_Opt_ImpObs.Value = IIF(loc_oBO.this_lImpObsGeral, 1, 0)
3289:                 loc_oCnt.txt_4c_TgOps.Value      = loc_oBO.this_cTgOpsGeral
3290: 
3291:                 *-- Cnt_Observacao (comum a todos os tipos)
3292:                 loc_oCnt = loc_oPg.cnt_4c__Observacao
3293:                 loc_oCnt.txt_4c_CodObs.Value = loc_oBO.this_nCodObs
3294:                 loc_oCnt.txt_4c_Dobs.Value   = loc_oBO.this_cDescObs
3295: 
3296:                 *-- SelTpGOp
3297:                 loc_oPg.cnt_4c_SelTpGOp.txt_4c_TgOps.Value = loc_oBO.this_cTgOpsSelTpGOp
3298: 
3299:                 *-- Envelope
3300:                 loc_oCnt = loc_oPg.cnt_4c_Envelope
3301:                 loc_oCnt.txt_4c_Envelope.Value = loc_oBO.this_nEnvelope
3302:                 loc_oCnt.txt_4c_Class.Value    = loc_oBO.this_cClasseEnvelope
3303:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_TipoOp, loc_oBO.this_nTipoOpEnvelope)
3304:                 loc_oCnt.txt_4c_TgOps.Value    = loc_oBO.this_cTgOpsEnvelope
3305:                 loc_oCnt.txt_4c_Job.Value      = loc_oBO.this_cCodJob
3306:                 loc_oCnt.txt_4c_Djob.Value     = loc_oBO.this_cDescJob
3307: 
3308:                 *-- Pedido
3309:                 loc_oCnt = loc_oPg.cnt_4c_Pedido
3310:                 loc_oCnt.txt_4c_Pedido.Value    = loc_oBO.this_cPedido
3311:                 loc_oCnt.txt_4c_Numero.Value    = loc_oBO.this_nNumeroPedido
3312:                 loc_oCnt.txt_4c_Documento.Value = loc_oBO.this_cDocumentoPedido
3313:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Foto, loc_oBO.this_nFotoPedido)
3314:                 loc_oCnt.txt_4c_TgOps.Value     = loc_oBO.this_cTgOpsPedido
3315: 
3316:                 *-- GrdGrupo (Fase + Funcionario)
3317:                 loc_oCnt = loc_oPg.cnt_4c_GrdGrupo
3318:                 loc_oCnt.txt_4c_Grupo.Value  = loc_oBO.this_cFaseGrdGrupo
3319:                 loc_oCnt.txt_4c_Conta.Value  = loc_oBO.this_cFuncionarioGrdGrupo
3320:                 loc_oCnt.txt_4c_Dconta.Value = loc_oBO.this_cDFuncionarioGrdGrupo
3321:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_quebra, loc_oBO.this_nQuebraGrdGrupo)
3322:                 loc_oCnt.txt_4c_TgOps.Value  = loc_oBO.this_cTgOpsGrdGrupo
3323: 
3324:                 *-- FSintetico (Grupo/Conta do cliente)
3325:                 loc_oCnt = loc_oPg.cnt_4c_FSintetico
3326:                 loc_oCnt.txt_4c_Grupo.Value       = loc_oBO.this_cGrupoClienteFSintetico
3327:                 loc_oCnt.txt_4c_Conta.Value       = loc_oBO.this_cContaClienteFSintetico
3328:                 loc_oCnt.txt_4c_Dconta.Value      = loc_oBO.this_cDContaClienteFSintetico
3329:                 loc_oCnt.txt_4c_Pedido.Value      = loc_oBO.this_cPedidoFSintetico
3330:                 loc_oCnt.txt_4c__dt_inicial.Value = ConverterParaData(loc_oBO.this_dDtInicialFSintetico)
3331:                 loc_oCnt.txt_4c__dt_final.Value   = ConverterParaData(loc_oBO.this_dDtFinalFSintetico)
3332:                 loc_oCnt.txt_4c_Numero.Value      = loc_oBO.this_nNumeroFSintetico
3333:                 loc_oCnt.txt_4c_Class.Value       = loc_oBO.this_cClasseFSintetico
3334:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_tppro, loc_oBO.this_nTpProFSintetico)
3335:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Ordem, loc_oBO.this_nOrdemFSintetico)
3336:                 loc_oCnt.txt_4c_TgOps.Value       = loc_oBO.this_cTgOpsFSintetico
3337: 
3338:                 *-- Resumo (Fase)
3339:                 loc_oCnt = loc_oPg.cnt_4c_Resumo
3340:                 loc_oCnt.chk_4c_Chk_QuebraOp.Value = IIF(loc_oBO.this_lQuebraOpResumo, 1, 0)
3341:                 loc_oCnt.txt_4c_TgOps.Value        = loc_oBO.this_cTgOpsResumo
3342:                 loc_oCnt.txt_4c_Grupo.Value        = loc_oBO.this_cFaseResumo
3343:                 loc_oCnt.txt_4c_Produto.Value      = loc_oBO.this_cProdutoResumo
3344:                 loc_oCnt.txt_4c_Dproduto.Value     = loc_oBO.this_cDProdutoResumo
3345: 
3346:                 *-- Conta (Grupo/Conta do cliente, periodos, vendedor)
3347:                 loc_oCnt = loc_oPg.cnt_4c_Conta
3348:                 loc_oCnt.txt_4c_Grupo.Value        = loc_oBO.this_cGrupoConta
3349:                 loc_oCnt.txt_4c_Conta.Value        = loc_oBO.this_cContaConta
3350:                 loc_oCnt.txt_4c_Dconta.Value       = loc_oBO.this_cDContaConta
3351:                 loc_oCnt.txt_4c_Documento.Value    = loc_oBO.this_cDocumentoConta
3352:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Compo, loc_oBO.this_nCompoConta)
3353:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Foto,  loc_oBO.this_nFotoConta)
3354:                 loc_oCnt.chk_4c_Chk_PesoReal.Value = IIF(loc_oBO.this_lPesoRealConta, 1, 0)
3355:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Ordem, loc_oBO.this_nOrdemConta)
3356:                 loc_oCnt.txt_4c_Datai.Value        = ConverterParaData(loc_oBO.this_dDataiConta)
3357:                 loc_oCnt.txt_4c_Dataf.Value        = ConverterParaData(loc_oBO.this_dDatafConta)
3358:                 loc_oCnt.txt_4c_VOpI.Value         = ConverterParaData(loc_oBO.this_dVOpIConta)
3359:                 loc_oCnt.txt_4c_VOpf.Value         = ConverterParaData(loc_oBO.this_dVOpfConta)
3360:                 loc_oCnt.txt_4c_TgOps.Value        = loc_oBO.this_cTgOpsConta
3361:                 loc_oCnt.txt_4c_Produto.Value      = loc_oBO.this_cProdutoConta
3362:                 loc_oCnt.txt_4c_Dproduto.Value     = loc_oBO.this_cDProdutoConta

*-- Linhas 3368 a 3388:
3368:                 loc_oCnt.txt_4c_Envelope.Value     = loc_oBO.this_nEnvelopeConta
3369:                 loc_oCnt.txt_4c_Vends.Value        = loc_oBO.this_cVendsConta
3370:                 loc_oCnt.txt_4c_DVends.Value       = loc_oBO.this_cDVendsConta
3371: 
3372:                 *-- faseSA (Fase Atual/Seguinte, Cliente, Funcionario, Grupo/Subgrupo)
3373:                 loc_oCnt = loc_oPg.cnt_4c_FaseSA
3374:                 loc_oCnt.txt_4c_Conta.Value           = loc_oBO.this_cClienteFaseSA
3375:                 loc_oCnt.txt_4c_Dconta.Value          = loc_oBO.this_cDClienteFaseSA
3376:                 loc_oCnt.txt_4c_Datai.Value           = ConverterParaData(loc_oBO.this_dDataiFaseSA)
3377:                 loc_oCnt.txt_4c_Dataf.Value           = ConverterParaData(loc_oBO.this_dDatafFaseSA)
3378:                 loc_oCnt.txt_4c_Nop.Value             = loc_oBO.this_nNopFaseSA
3379:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_Ordem, loc_oBO.this_nOrdemFaseSA)
3380:                 loc_oCnt.chk_4c_Tipo_material.Value   = IIF(loc_oBO.this_lTipoMaterialFaseSA, 1, 0)
3381:                 loc_oCnt.chk_4c_Chk_descricao.Value   = IIF(loc_oBO.this_lDescricaoFaseSA, 1, 0)
3382:                 loc_oCnt.txt_4c_FaseAtual.Value       = loc_oBO.this_cFaseAtualFaseSA
3383:                 loc_oCnt.chk_4c_Chk_Fase.Value        = IIF(loc_oBO.this_lAnalisarSequenciaFaseSA, 1, 0)
3384:                 loc_oCnt.txt_4c_Fase.Value            = loc_oBO.this_cFaseSeguinteFaseSA
3385:                 loc_oCnt.txt_4c_TgOps.Value           = loc_oBO.this_cTgOpsFaseSA
3386:                 loc_oCnt.txt_4c_VOpI.Value            = ConverterParaData(loc_oBO.this_dVOpIFaseSA)
3387:                 loc_oCnt.txt_4c_VOpf.Value            = ConverterParaData(loc_oBO.this_dVOpfFaseSA)
3388:                 loc_oCnt.chk_4c_Chk_vencOp.Value      = IIF(loc_oBO.this_lVencOpFaseSA, 1, 0)

*-- Linhas 3396 a 3489:
3396:                 loc_oCnt.txt_4c_DFuncs.Value          = loc_oBO.this_cDFuncionarioFaseSA
3397:                 loc_oCnt.txt_4c__ref_fornecedor.Value = loc_oBO.this_cRefFornecedorFaseSA
3398:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_TpReffs, loc_oBO.this_nTpReffsFaseSA)
3399:                 *-- Opt_Foto da faseSA e CheckBox no dump (nao OptionGroup),
3400:                 *   com property NUMERICA no BO - faixa 0/1, igual na ida
3401:                 loc_oCnt.chk_4c_Opt_Foto.Value        = IIF(loc_oBO.this_nFotoFaseSA = 1, 1, 0)
3402:                 loc_oCnt.chk_4c_ChkResFuncs.Value     = IIF(loc_oBO.this_lResFuncionariosFaseSA, 1, 0)
3403: 
3404:                 *-- Cnt_Periodo (periodo de encerramento - so com this_lEncerrada)
3405:                 loc_oCnt = loc_oPg.cnt_4c__Periodo
3406:                 loc_oCnt.txt_4c_DtI.Value = ConverterParaData(loc_oBO.this_dDtIEncerramento)
3407:                 loc_oCnt.txt_4c_DtF.Value = ConverterParaData(loc_oBO.this_dDtFEncerramento)
3408: 
3409:                 *-- Previsao (Fase, periodo, empresa, UF)
3410:                 loc_oCnt = loc_oPg.cnt_4c_Previsao
3411:                 loc_oCnt.chk_4c_Chk_descricao.Value = IIF(loc_oBO.this_lDescricaoPrevisao, 1, 0)
3412:                 loc_oCnt.txt_4c_Grupo.Value         = loc_oBO.this_cFasePrevisao
3413:                 loc_oCnt.txt_4c__dt_inicial.Value   = ConverterParaData(loc_oBO.this_dDtInicialPrevisao)
3414:                 loc_oCnt.txt_4c__dt_final.Value     = ConverterParaData(loc_oBO.this_dDtFinalPrevisao)
3415:                 loc_oCnt.txt_4c_TgOps.Value         = loc_oBO.this_cTgOpsPrevisao
3416:                 loc_oCnt.txt_4c_Empresa.Value       = loc_oBO.this_cEmpresaPrevisao
3417:                 loc_oCnt.txt_4c_Dempresa.Value      = loc_oBO.this_cDEmpresaPrevisao
3418:                 loc_oCnt.txt_4c_Estado.Value        = loc_oBO.this_cEstadoPrevisao
3419: 
3420:                 *-- Mensagem de erro: mantem a do BO espelhada no form, para
3421:                 *   os handlers dos botoes nao reexibirem uma falha antiga
3422:                 THIS.this_cMensagemErro = loc_oBO.this_cMensagemErro
3423:             ENDIF
3424:         CATCH TO loc_oErro
3425:             MsgErro(loc_oErro.Message + CHR(13) + ;
3426:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
3427:                 "Procedure: " + loc_oErro.Procedure, ;
3428:                 "FormSIGREPPD.BOParaForm")
3429:         ENDTRY
3430:     ENDPROC
3431: 
3432:     *--------------------------------------------------------------------------
3433:     * BtnCancelarClick - abandona a GERACAO em curso, sem apagar os filtros.
3434:     *
3435:     *   Em form CRUD o Cancelar abandona a edicao de um registro na Page2 de
3436:     *   Dados. Aqui nao existe registro em edicao: o SIGREPPD tem UMA pagina,
3437:     *   so de filtros, e o SCX legado nao declara botao de abandono nenhum -
3438:     *   o btnReport tem Visualizar / Imprimir / Arquivos Email / Encerrar.
3439:     *
3440:     *   Por isso este handler NAO limpa campo nenhum: apagar os ~90 filtros
3441:     *   que o usuario acabou de digitar (grupo, conta, produto, periodos,
3442:     *   selecao das grades) e obriga-lo a redigitar tudo seria tirar dele o
3443:     *   que ele nao tem como reescrever de memoria. O que o metodo descarta e
3444:     *   o RESIDUO da tentativa anterior:
3445:     *     - a mensagem de erro no form E no BO (senao uma falha antiga
3446:     *       reaparece num acionamento seguinte que falhe sem preencher a
3447:     *       propria mensagem), mais o this_lErroExibido que os handlers dos
3448:     *       tres botoes de geracao consultam;
3449:     *     - o estado visual da pagina, repintado pelo funil do legado
3450:     *       (ObjGetTipoInteractiveChange = Get_Tipo.InteractiveChange), que
3451:     *       reexibe SO o container do tipo corrente, reposiciona o bloco de
3452:     *       Observacao e devolve o foco ao primeiro campo daquele tipo.
3453:     *
3454:     *   NAO fecha o form: quem fecha e o Buttons(4) (Encerrar, Cancel = .T.),
3455:     *   a UNICA saida deste dialogo (TitleBar = 0, ControlBox = .F.) - juntar
3456:     *   as duas coisas tiraria do usuario a chance de tentar de novo.
3457:     *--------------------------------------------------------------------------
3458:     PROCEDURE BtnCancelarClick()
3459:         LOCAL loc_oErro
3460: 
3461:         TRY
3462:             THIS.this_cMensagemErro = ""
3463:             IF VARTYPE(THIS.this_oRelatorio) = "O"
3464:                 THIS.this_oRelatorio.this_cMensagemErro = ""
3465:                 THIS.this_oRelatorio.this_lErroExibido  = .F.
3466:             ENDIF
3467: 
3468:             *-- Repinta a pagina pelo funil do legado (reexibe so o container
3469:             *   do tipo corrente e devolve o foco ao primeiro campo dele)
3470:             THIS.ObjGetTipoInteractiveChange()
3471:         CATCH TO loc_oErro
3472:             MsgErro(loc_oErro.Message + CHR(13) + ;
3473:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
3474:                 "Procedure: " + loc_oErro.Procedure, ;
3475:                 "FormSIGREPPD.BtnCancelarClick")
3476:         ENDTRY
3477:     ENDPROC
3478: 
3479:     *--------------------------------------------------------------------------
3480:     * Destroy - Libera BO de relatorio
3481:     *--------------------------------------------------------------------------
3482:     PROCEDURE Destroy()
3483:         IF VARTYPE(THIS.this_oRelatorio) = "O"
3484:             THIS.this_oRelatorio = .NULL.
3485:         ENDIF
3486:         DODEFAULT()
3487:     ENDPROC
3488: 
3489: ENDDEFINE

