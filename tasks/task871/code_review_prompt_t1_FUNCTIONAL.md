# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (14)
- [METODO-INEXISTENTE] Metodo 'THIS.ResolverPar()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.DescricaoBloqueada()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.FiltroContaPorGrupo()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [LAYOUT-POSITION] Controle 'MatInicial' (parent: SIGREM3S): Top original=132 vs migrado 'cnt_4c_MatInicial' Top=2 (diff=130px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'MatInicial' (parent: SIGREM3S): Left original=168 vs migrado 'cnt_4c_MatInicial' Left=6 (diff=162px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'MatFinal' (parent: SIGREM3S): Top original=172 vs migrado 'cnt_4c_MatFinal' Top=2 (diff=170px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'MatFinal' (parent: SIGREM3S): Left original=168 vs migrado 'cnt_4c_MatFinal' Left=6 (diff=162px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'DataInicial' (parent: SIGREM3S): Top original=295 vs migrado 'cnt_4c_DataInicial' Top=2 (diff=293px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'DataInicial' (parent: SIGREM3S): Left original=168 vs migrado 'cnt_4c_DataInicial' Left=6 (diff=162px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Ficha' (parent: SIGREM3S): Top original=295 vs migrado 'cnt_4c_Ficha' Top=2 (diff=293px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Ficha' (parent: SIGREM3S): Left original=394 vs migrado 'cnt_4c_Ficha' Left=8 (diff=386px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'DataFinal' (parent: SIGREM3S): Top original=295 vs migrado 'cnt_4c_DataFinal' Top=2 (diff=293px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'DataFinal' (parent: SIGREM3S): Left original=281 vs migrado 'cnt_4c_DataFinal' Left=6 (diff=275px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'ImpModP3' (parent: SIGREM3S): Top original=96 vs migrado 'cmd_4c_ImpModP3' Top=11 (diff=85px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\relatorios\Formsigrem3s.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1963 linhas total):

*-- Linhas 6 a 223:
6: *
7: * FASE 3/8 - Form - Estrutura Base
8: *   * Propriedades visuais do form (Width=800, Height=400)
9: *   * Init() / InicializarForm() / Destroy()
10: *   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
11: *   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Excel/Encerrar)
12: *   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
13: * FASE 4/8 - Form - Filtros na Page1 (equivalente da fase CRUD "Grid + Botoes")
14: *   * ConfigurarPaginaLista() (bloco INFERIOR dos filtros do SIGREM3S)
15: *       Em forms CRUD esta fase adiciona o grid e botoes na Page1 (Lista).
16: *       Forms REPORT NAO tem grid CRUD nem botoes Incluir/Alterar/Excluir.
17: *       O equivalente eh a pagina unica de filtros - mantido nome padrao
18: *       (ConfigurarPaginaLista) para compatibilidade com pipeline multi-fase.
19: *       Containers: DataInicial/DataFinal (periodo), Ficha. Campos diretos:
20: *       get_cd_estoque/get_ds_estoque (linha "Conta"). Botao ImpModP3
21: *       (Modelo P3 - form auxiliar SigReM3p, nao portado nesta fase).
22: *   * AlternarPagina()        (stub - form REPORT tem pagina unica)
23: * FASE 5/8 - Form - Campos Principais (Parte 1)
24: *   * ConfigurarPaginaDados() (bloco SUPERIOR dos filtros do SIGREM3S)
25: *       Forms REPORT nao tem Page2 de Dados (frmrelatorio eh FLAT); o nome eh
26: *       mantido por compatibilidade com o pipeline (validador da Fase 5 exige
27: *       este nome) e carrega a PRIMEIRA metade dos campos do legado:
28: *       Containers MatInicial/MatFinal (Produto Inicial/Final: codigo +
29: *       descricao) e a linha "Grupo" (get_Cd_GrEstoque/get_Ds_GrEstoque),
30: *       com os BINDEVENT de lookup desses seis campos.
31: * FASE 6/8 - Form - Campos Restantes e Lookups
32: *   Os 27 objetos do layout.json ja estavam criados nas Fases 4 e 5 (o SCX
33: *   legado nao tem mais nenhum campo alem desses) - esta fase COMPLETA os
34: *   lookups dos quatro pares codigo/descricao:
35: *     Produto Inicial / Produto Final -> SigCdPro (CPros/DPros)
36: *     Grupo de Estoque                -> SigCdGcr (codigos/descrs)
37: *     Conta de Estoque                -> SigCdCli (iclis/rclis), SEMPRE
38: *                                        restrita ao Grupo de Estoque
39: *   * ResolverPar() / AbrirPicker()   - corpo unico de validacao e de picker
40: *   * DescricaoBloqueada()            - reproduz o PROCEDURE When do legado:
41: *                                       com o CODIGO preenchido a descricao eh
42: *                                       apenas exibicao
43: *   * FiltroContaPorGrupo()           - vinculo Grupo -> Conta do legado
44: *                                       (fAcessoContas: a.Grupos = grupo)
45: *   * LimparContaForaDoGrupo()        - troca de Grupo invalida a Conta
46: *   * Picker PROPRIO para o lado DESCRICAO de cada par (o legado consulta pela
47: *     coluna de descricao e inverte a ordem das colunas do browse)
48: *   * this_lEmLookup                  - guarda de reentrancia (regra #37)
49: *
50: * FASE 7/8 - Form - Eventos Principais
51: *   Form REPORT nao tem botoes Incluir/Alterar/Visualizar/Excluir (esses sao
52: *   do padrao CRUD) - BtnVisualizarClick/BtnImprimirClick/BtnEncerrarClick
53: *   ja foram implementados na Fase 3 (sao o equivalente REPORT dos eventos
54: *   principais). Esta fase cobre o unico evento de botao que faltava:
55: *   * BtnImpModP3Click() - equivale ao ImpModP3.Click do legado (ThisForm.
56: *     Processamento + Do Form SigReM3p). SigReM3p (SIGREM3P.scx no acervo
57: *     legado) NAO foi migrado - fora do escopo de task871 (que cobre so
58: *     SIGREM3S) - o handler avisa o usuario em vez de tentar abrir uma
59: *     classe inexistente ou ficar em silencio.
60: *
61: * FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
62: *   Metodos de suporte, com o comportamento EQUIVALENTE de REPORT para cada
63: *   nome da convencao CRUD do pipeline (detalhe de cada um na secao final):
64: *   * LimparCampos()         - repoe os 11 filtros nos valores do SCX legado
65: *                              (datas {} e Ficha 0 - o legado NAO pre-preenche
66: *                              periodo), chamado tambem no InicializarForm
67: *   * HabilitarCampos()      - trava/destrava os campos de filtro
68: *   * CarregarLista()        - nao ha grade; reposiciona/repinta os filtros
69: *   * AjustarBotoesPorModo() - repoe o estado do cmg_4c_Botoes (Buttons(3)
70: *                              segue oculto/desabilitado como no legado)
71: *   * FormParaBO()           - funil unico, delega a FormParaRelatorio()
72: *   * BOParaForm()           - inverso: devolve os 11 filtros do BO a tela
73: *   * BtnBuscarClick()       - "buscar" em REPORT eh Visualizar (preview)
74: *   * BtnSalvarClick()       - "gravar o resultado" eh Imprimir
75: *   * BtnCancelarClick()     - descartar eh limpar os filtros e refocar
76: *   Nesta fase tambem saiu o THIS.Visible = .T. do InicializarForm (exibia o
77: *   form ainda dentro do CREATEOBJECT e tornava WindowType read-only).
78: *==============================================================================
79: 
80: DEFINE CLASS Formsigrem3s AS FormBase
81: 
82:     *-- Dimensoes e aparencia (Width=800 exato do original, Height=400 exato do original)
83:     Height      = 400
84:     Width       = 800
85:     DataSession = 2
86:     ShowWindow  = 1
87:     WindowType  = 1
88:     AutoCenter  = .T.
89:     BorderStyle = 2
90:     ControlBox  = .F.
91:     MaxButton   = .F.
92:     MinButton   = .F.
93:     TitleBar    = 0
94:     Themes      = .F.
95:     ShowTips    = .T.
96: 
97:     *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
98:     this_oRelatorio    = .NULL.
99:     this_cMensagemErro = ""
100: 
101:     *-- Guarda de reentrancia dos lookups (regra #37): FormBuscaAuxiliar eh
102:     *-- MODAL, tira o foco do campo e pode redisparar o evento que o abriu -
103:     *-- sem esta flag dois pickers sobem empilhados.
104:     this_lEmLookup     = .F.
105: 
106:     *--------------------------------------------------------------------------
107:     * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
108:     *--------------------------------------------------------------------------
109:     PROCEDURE Init()
110:         RETURN DODEFAULT()
111:     ENDPROC
112: 
113:     *--------------------------------------------------------------------------
114:     * InicializarForm - Cria estrutura base do formulario de relatorio
115:     *   1. Define Caption / Picture (fundo)
116:     *   2. Cria sigrem3sBO
117:     *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
118:     *--------------------------------------------------------------------------
119:     PROTECTED PROCEDURE InicializarForm()
120:         LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
121:         loc_lSucesso   = .F.
122:         loc_lContinuar = .T.
123:         TRY
124:             THIS.Caption = "Impress" + CHR(227) + "o da Ficha Modelo 3"
125: 
126:             IF TYPE("gc_4c_CaminhoIcones") = "U"
127:                 gc_4c_CaminhoIcones = ""
128:             ENDIF
129:             THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
130: 
131:             *-- Instanciar BO de relatorio
132:             THIS.this_oRelatorio = CREATEOBJECT("sigrem3sBO")
133:             IF VARTYPE(THIS.this_oRelatorio) != "O"
134:                 MsgErro("Erro ao criar sigrem3sBO" + CHR(13) + ;
135:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
136:                 loc_lContinuar = .F.
137:             ENDIF
138: 
139:             IF loc_lContinuar
140:                 *-- Cabecalho escuro com titulo (equivalente a cntSombra)
141:                 THIS.ConfigurarCabecalho()
142: 
143:                 *-- Botoes do relatorio (Visualizar / Imprimir / Excel / Encerrar)
144:                 THIS.ConfigurarBotoes()
145: 
146:                 *-- PageFrame com pagina de filtros
147:                 THIS.ConfigurarPageFrame()
148: 
149:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
150:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
151: 
152:                 *-- Filtros nos valores declarados no SCX e botoes no estado
153:                 *-- do legado (funis unicos da Fase 8 - ver secao final)
154:                 THIS.LimparCampos()
155:                 THIS.AjustarBotoesPorModo()
156: 
157:                 *-- NAO atribuir THIS.Visible aqui: InicializarForm roda DENTRO
158:                 *-- do Init(), ou seja ainda dentro do CREATEOBJECT, antes de
159:                 *-- qualquer Show(). Exibir o form nesse ponto torna WindowType
160:                 *-- READ-ONLY e o harness de teste (TestFormWrapper), que faz
161:                 *-- oForm.WindowType = 0 antes do Show() para nao bloquear em
162:                 *-- modal, falha com "Property WINDOWTYPE is read-only".
163:                 *-- Quem exibe a tela eh o Show() do menu.prg. Os containers e
164:                 *-- o PageFrame internos continuam com .Visible = .T. explicito
165:                 *-- (AddObject cria todo controle com Visible = .F.).
166:                 loc_lSucesso = .T.
167:             ENDIF
168:         CATCH TO loc_oErro
169:             THIS.this_cMensagemErro = loc_oErro.Message
170:             MsgErro(loc_oErro.Message + CHR(13) + ;
171:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
172:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
173:         ENDTRY
174:         RETURN loc_lSucesso
175:     ENDPROC
176: 
177:     *--------------------------------------------------------------------------
178:     * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
179:     *   Equivalente ao cntSombra do frmrelatorio legado (SIGREM3S nao
180:     *   sobrescreve Top/Left/Width/Height de cntSombra - usa os defaults da
181:     *   classe, identicos ao canonico). Largura = Width do form.
182:     *--------------------------------------------------------------------------
183:     PROTECTED PROCEDURE ConfigurarCabecalho()
184:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
185:         WITH THIS.cnt_4c_Cabecalho
186:             .Top         = 0
187:             .Left        = 0
188:             .Width       = THIS.Width
189:             .Height      = 80
190:             .BackStyle   = 1
191:             .BackColor   = RGB(100, 100, 100)
192:             .BorderWidth = 0
193:             .Visible     = .T.
194: 
195:             *-- Sombra deslocada 2px para efeito 3D do texto branco
196:             .AddObject("lbl_4c_Sombra", "Label")
197:             WITH .lbl_4c_Sombra
198:                 .Top       = 22
199:                 .Left      = 22
200:                 .Width     = THIS.Width
201:                 .Height    = 30
202:                 .Caption   = "Impress" + CHR(227) + "o da Ficha Modelo 3"
203:                 .FontName  = "Tahoma"
204:                 .FontSize  = 14
205:                 .FontBold  = .T.
206:                 .ForeColor = RGB(0, 0, 0)
207:                 .BackStyle = 0
208:                 .Visible   = .T.
209:             ENDWITH
210: 
211:             *-- Titulo em branco (sobre a sombra)
212:             .AddObject("lbl_4c_Titulo", "Label")
213:             WITH .lbl_4c_Titulo
214:                 .Top       = 20
215:                 .Left      = 20
216:                 .Width     = THIS.Width
217:                 .Height    = 30
218:                 .Caption   = "Impress" + CHR(227) + "o da Ficha Modelo 3"
219:                 .FontName  = "Tahoma"
220:                 .FontSize  = 14
221:                 .FontBold  = .T.
222:                 .ForeColor = RGB(255, 255, 255)
223:                 .BackStyle = 0

*-- Linhas 231 a 276:
231:     *   Original: btnReport.Top=0, Left=529, Width=273, Height=80, ButtonCount=4
232:     *   Botoes: Visualiza(Left=5), Imprime(Left=71), DocExcel(Left=137,
233:     *   Enabled=.F./Visible=.F. - legado mantem desabilitado/oculto, lacexcel=.F.),
234:     *   SAIR(Left=203). Eventos Click vinculados em fase posterior (BINDEVENT).
235:     *--------------------------------------------------------------------------
236:     PROTECTED PROCEDURE ConfigurarBotoes()
237:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
238:         WITH THIS.cmg_4c_Botoes
239:             .Top           = 0
240:             .Left          = 529
241:             .Width         = 273
242:             .Height        = 80
243:             .ButtonCount   = 4
244:             .BackStyle     = 0
245:             .BorderStyle   = 0
246:             .BorderColor   = RGB(136, 189, 188)
247:             .SpecialEffect = 1
248:             .Themes        = .F.
249:             .Visible       = .T.
250: 
251:             *-- Visualizar (preview em tela)
252:             WITH .Buttons(1)
253:                 .Top             = 5
254:                 .Left            = 5
255:                 .Width           = 65
256:                 .Height          = 70
257:                 .Caption         = "Visualizar"
258:                 .FontName        = "Comic Sans MS"
259:                 .FontSize        = 8
260:                 .FontBold        = .T.
261:                 .FontItalic      = .T.
262:                 .BackColor       = RGB(255, 255, 255)
263:                 .ForeColor       = RGB(90, 90, 90)
264:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
265:                 .PicturePosition = 13
266:                 .SpecialEffect   = 0
267:                 .MousePointer    = 15
268:                 .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
269:                 .Themes          = .F.
270:                 .Visible         = .T.
271:             ENDWITH
272: 
273:             *-- Imprimir (impressora com dialogo)
274:             WITH .Buttons(2)
275:                 .Top             = 5
276:                 .Left            = 71

*-- Linhas 342 a 397:
342:             ENDWITH
343:         ENDWITH
344: 
345:         *-- BINDEVENTs: Buttons(3) permanece Enabled=.F./Visible=.F. (lacexcel=.F.
346:         *-- no legado) - sem BINDEVENT, nao e alcancavel pela UI.
347:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
348:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
349:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
350:     ENDPROC
351: 
352:     *--------------------------------------------------------------------------
353:     * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
354:     *   Form REPORT FLAT: controles de filtro sao adicionados em Page1
355:     *   na fase seguinte (4). Posicionado logo abaixo do cabecalho.
356:     *--------------------------------------------------------------------------
357:     PROTECTED PROCEDURE ConfigurarPageFrame()
358:         LOCAL loc_oPgf
359: 
360:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
361:         loc_oPgf = THIS.pgf_4c_Paginas
362: 
363:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
364:         loc_oPgf.PageCount = 1
365: 
366:         loc_oPgf.Top    = 85
367:         loc_oPgf.Left   = -1
368:         loc_oPgf.Width  = THIS.Width + 2
369:         loc_oPgf.Height = THIS.Height - 85
370:         loc_oPgf.Tabs   = .F.
371: 
372:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
373:         loc_oPgf.Page1.Caption   = "Filtros"
374:         loc_oPgf.Page1.FontName  = "Tahoma"
375:         loc_oPgf.Page1.FontSize  = 8
376:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
377:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
378:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)
379: 
380:         *-- Adicionar controles de filtro na Page1.
381:         *-- Ordem de chamada = ordem visual do legado (topo primeiro):
382:         *--   ConfigurarPaginaDados -> Produto Inicial/Final + Grupo de Estoque
383:         *--   ConfigurarPaginaLista -> Conta de Estoque + Datas + Ficha + P3
384:         THIS.ConfigurarPaginaDados()
385:         THIS.ConfigurarPaginaLista()
386: 
387:         loc_oPgf.Visible    = .T.
388:         loc_oPgf.ActivePage = 1
389:     ENDPROC
390: 
391:     *--------------------------------------------------------------------------
392:     * ConfigurarPaginaLista - Segundo bloco de filtros do relatorio
393:     *   FORM REPORT: a "Page1" eh a unica pagina e contem todos os filtros.
394:     *   Nome do metodo mantem padrao "ConfigurarPaginaLista" para compatibilidade
395:     *   com o pipeline multi-fase (validador da Fase 4 exige este nome). Em forms
396:     *   CRUD esta seria a pagina de Lista; aqui eh a pagina de Filtros do REPORT.
397:     *

*-- Linhas 407 a 450:
407:     *   containers (DataInicial/DataFinal/Ficha) mantem o Top/Left relativo ao
408:     *   proprio container (sem o offset).
409:     *--------------------------------------------------------------------------
410:     PROTECTED PROCEDURE ConfigurarPaginaLista()
411:         LOCAL loc_oPagina
412:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
413: 
414:         *--------------------------------------------------------------------
415:         *-- Container DataInicial - Data Inicial do periodo
416:         *   Original: DataInicial.Top=295 Left=168 Width=94 Height=43
417:         *--------------------------------------------------------------------
418:         loc_oPagina.AddObject("cnt_4c_DataInicial", "Container")
419:         WITH loc_oPagina.cnt_4c_DataInicial
420:             .Top           = 210
421:             .Left          = 168
422:             .Width         = 94
423:             .Height        = 43
424:             .BackStyle     = 0
425:             .BorderWidth   = 0
426:             .SpecialEffect = 0
427:             .Visible       = .T.
428: 
429:             .AddObject("lbl_4c_Say_envelope", "Label")
430:             WITH .lbl_4c_Say_envelope
431:                 .Top       = 2
432:                 .Left      = 6
433:                 .Width     = 62
434:                 .Caption   = "Data Inicial :"
435:                 .FontName  = "Tahoma"
436:                 .FontSize  = 8
437:                 .Alignment = 0
438:                 .BackStyle = 0
439:                 .ForeColor = RGB(90, 90, 90)
440:                 .Visible   = .T.
441:             ENDWITH
442: 
443:             .AddObject("txt_4c_Data", "TextBox")
444:             WITH .txt_4c_Data
445:                 .Top           = 16
446:                 .Left          = 6
447:                 .Width         = 81
448:                 .Height        = 23
449:                 .Value         = {}
450:                 .Alignment     = 3

*-- Linhas 460 a 481:
460: 
461:         *--------------------------------------------------------------------
462:         *-- Container DataFinal - Data Final do periodo
463:         *   Original: DataFinal.Top=295 Left=281 Width=94 Height=43
464:         *--------------------------------------------------------------------
465:         loc_oPagina.AddObject("cnt_4c_DataFinal", "Container")
466:         WITH loc_oPagina.cnt_4c_DataFinal
467:             .Top           = 210
468:             .Left          = 281
469:             .Width         = 94
470:             .Height        = 43
471:             .BackStyle     = 0
472:             .BorderWidth   = 0
473:             .SpecialEffect = 0
474:             .Visible       = .T.
475: 
476:             .AddObject("lbl_4c_Say_envelope", "Label")
477:             WITH .lbl_4c_Say_envelope
478:                 .Top       = 2
479:                 .Left      = 6
480:                 .Width     = 57
481:                 .Caption   = "Data Final :"

*-- Linhas 508 a 529:
508:         *--------------------------------------------------------------------
509:         *-- Container Ficha - Ficha Inicial (numerico, 6 digitos)
510:         *   Original: Ficha.Top=295 Left=394 Width=93 Height=43
511:         *   Get_Ficha.InputMask = "999999" (numerico, 6 digitos)
512:         *--------------------------------------------------------------------
513:         loc_oPagina.AddObject("cnt_4c_Ficha", "Container")
514:         WITH loc_oPagina.cnt_4c_Ficha
515:             .Top           = 210
516:             .Left          = 394
517:             .Width         = 93
518:             .Height        = 43
519:             .BackStyle     = 0
520:             .BorderWidth   = 0
521:             .SpecialEffect = 0
522:             .Visible       = .T.
523: 
524:             .AddObject("lbl_4c_Say_envelope", "Label")
525:             WITH .lbl_4c_Say_envelope
526:                 .Top       = 2
527:                 .Left      = 8
528:                 .Width     = 64
529:                 .Caption   = "Ficha Inicial :"

*-- Linhas 623 a 717:
623:         *   SigReM3p (SIGREM3P.scx no acervo legado) NAO foi migrado nesta
624:         *   task (fora do escopo de task871, que cobre apenas SIGREM3S) -
625:         *   BtnImpModP3Click avisa o usuario em vez de ficar mudo ou tentar
626:         *   chamar uma classe inexistente.
627:         *--------------------------------------------------------------------
628:         loc_oPagina.AddObject("cmd_4c_ImpModP3", "CommandButton")
629:         WITH loc_oPagina.cmd_4c_ImpModP3
630:             .Top             = 11
631:             .Left            = 696
632:             .Width           = 75
633:             .Height          = 75
634:             .Caption         = ""
635:             .FontName        = "Comic Sans MS"
636:             .FontSize        = 8
637:             .FontBold        = .T.
638:             .FontItalic      = .T.
639:             .ForeColor       = RGB(90, 90, 90)
640:             .BackColor       = RGB(255, 255, 255)
641:             .Picture         = gc_4c_CaminhoIcones + "geral_impressora_60.jpg"
642:             .ToolTipText     = "Modelo P3"
643:             .Themes          = .F.
644:             .Visible         = .T.
645:         ENDWITH
646:         BINDEVENT(loc_oPagina.cmd_4c_ImpModP3, "Click", THIS, "BtnImpModP3Click")
647: 
648:         *-- BINDEVENTs dos filtros criados NESTE metodo (Conta de Estoque).
649:         *-- F4(115) abre o picker, Enter(13)/Tab(9) valida o codigo/descricao
650:         *-- digitado contra o banco (equivalente ao Valid do legado - regra #47
651:         *-- CLAUDE.md: o handler testa par_nKeyCode antes de abrir o picker).
652:         BINDEVENT(loc_oPagina.txt_4c__cd_estoque, "KeyPress", THIS, "TeclaCdEstoque")
653:         BINDEVENT(loc_oPagina.txt_4c__cd_estoque, "DblClick", THIS, "AbrirBuscaEstoque")
654:         BINDEVENT(loc_oPagina.txt_4c__ds_estoque, "KeyPress", THIS, "TeclaDsEstoque")
655:         BINDEVENT(loc_oPagina.txt_4c__ds_estoque, "DblClick", THIS, "AbrirBuscaEstoqueDesc")
656:     ENDPROC
657: 
658:     *--------------------------------------------------------------------------
659:     * ConfigurarPaginaDados - Primeiro bloco de filtros do relatorio
660:     *   FORM REPORT: nao existe "Page2 de Dados" no legado (frmrelatorio eh
661:     *   FLAT, pagina unica). O nome ConfigurarPaginaDados eh mantido por
662:     *   compatibilidade com o pipeline multi-fase (o validador da Fase 5 exige
663:     *   este nome) e aqui ele carrega o PRIMEIRO bloco de campos do SIGREM3S,
664:     *   na ordem visual de cima para baixo do form legado:
665:     *     - Container MatInicial  (Produto Inicial: codigo + descricao)
666:     *     - Container MatFinal    (Produto Final:   codigo + descricao)
667:     *     - Linha "Grupo"         (Grupo de Estoque: codigo + descricao)
668:     *   O bloco restante (Conta de Estoque, Data Inicial/Final, Ficha e o botao
669:     *   Modelo P3) fica em ConfigurarPaginaLista. Chamado ANTES dela em
670:     *   ConfigurarPageFrame para que a ordem de AddObject siga a ordem visual
671:     *   do legado (controles do topo criados primeiro).
672:     *
673:     *   Posicoes top = original - 85 (PageFrame.Top=85). Controles DENTRO de
674:     *   containers (MatInicial/MatFinal) mantem o Top/Left relativo ao proprio
675:     *   container (sem o offset).
676:     *--------------------------------------------------------------------------
677:     PROTECTED PROCEDURE ConfigurarPaginaDados()
678:         LOCAL loc_oPagina
679:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
680: 
681:         *--------------------------------------------------------------------
682:         *-- Container MatInicial - Produto Inicial (codigo + descricao)
683:         *   Original: MatInicial.Top=132 Left=168 Width=477 Height=44
684:         *--------------------------------------------------------------------
685:         loc_oPagina.AddObject("cnt_4c_MatInicial", "Container")
686:         WITH loc_oPagina.cnt_4c_MatInicial
687:             .Top           = 47
688:             .Left          = 168
689:             .Width         = 477
690:             .Height        = 44
691:             .BackStyle     = 0
692:             .BorderWidth   = 0
693:             .SpecialEffect = 0
694:             .Visible       = .T.
695: 
696:             .AddObject("lbl_4c__Produto", "Label")
697:             WITH .lbl_4c__Produto
698:                 .Top       = 2
699:                 .Left      = 6
700:                 .Width     = 80
701:                 .Caption   = "Produto Inicial : "
702:                 .FontName  = "Tahoma"
703:                 .FontSize  = 8
704:                 .Alignment = 0
705:                 .BackStyle = 0
706:                 .ForeColor = RGB(90, 90, 90)
707:                 .Visible   = .T.
708:             ENDWITH
709: 
710:             .AddObject("txt_4c_Produto", "TextBox")
711:             WITH .txt_4c_Produto
712:                 .Top           = 16
713:                 .Left          = 4
714:                 .Width         = 108
715:                 .Height        = 23
716:                 .Value         = ""
717:                 .FontName      = "Tahoma"

*-- Linhas 740 a 761:
740: 
741:         *--------------------------------------------------------------------
742:         *-- Container MatFinal - Produto Final (codigo + descricao)
743:         *   Original: MatFinal.Top=172 Left=168 Width=477 Height=44
744:         *--------------------------------------------------------------------
745:         loc_oPagina.AddObject("cnt_4c_MatFinal", "Container")
746:         WITH loc_oPagina.cnt_4c_MatFinal
747:             .Top           = 87
748:             .Left          = 168
749:             .Width         = 477
750:             .Height        = 44
751:             .BackStyle     = 0
752:             .BorderWidth   = 0
753:             .SpecialEffect = 0
754:             .Visible       = .T.
755: 
756:             .AddObject("lbl_4c__Produto", "Label")
757:             WITH .lbl_4c__Produto
758:                 .Top       = 2
759:                 .Left      = 6
760:                 .Width     = 75
761:                 .Caption   = "Produto Final : "

*-- Linhas 852 a 1038:
852:             .Visible       = .T.
853:         ENDWITH
854: 
855:         *-- BINDEVENTs dos filtros criados NESTE metodo (Produto Inicial,
856:         *-- Produto Final e Grupo de Estoque). F4(115) abre o picker,
857:         *-- Enter(13)/Tab(9) valida o codigo/descricao digitado contra o banco
858:         *-- (equivalente ao Valid do legado - regra #47 CLAUDE.md: o handler
859:         *-- testa par_nKeyCode antes de abrir o picker).
860:         BINDEVENT(loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto,  "KeyPress", THIS, "TeclaProdInicialCod")
861:         BINDEVENT(loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto,  "DblClick", THIS, "AbrirBuscaProdInicial")
862:         BINDEVENT(loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto, "KeyPress", THIS, "TeclaProdInicialDesc")
863:         BINDEVENT(loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto, "DblClick", THIS, "AbrirBuscaProdInicialDesc")
864: 
865:         BINDEVENT(loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto,    "KeyPress", THIS, "TeclaProdFinalCod")
866:         BINDEVENT(loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto,    "DblClick", THIS, "AbrirBuscaProdFinal")
867:         BINDEVENT(loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto,   "KeyPress", THIS, "TeclaProdFinalDesc")
868:         BINDEVENT(loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto,   "DblClick", THIS, "AbrirBuscaProdFinalDesc")
869: 
870:         BINDEVENT(loc_oPagina.txt_4c__Cd_GrEstoque, "KeyPress", THIS, "TeclaCdGrEstoque")
871:         BINDEVENT(loc_oPagina.txt_4c__Cd_GrEstoque, "DblClick", THIS, "AbrirBuscaGrEstoque")
872:         BINDEVENT(loc_oPagina.txt_4c__Ds_GrEstoque, "KeyPress", THIS, "TeclaDsGrEstoque")
873:         BINDEVENT(loc_oPagina.txt_4c__Ds_GrEstoque, "DblClick", THIS, "AbrirBuscaGrEstoqueDesc")
874:     ENDPROC
875: 
876:     *--------------------------------------------------------------------------
877:     * AlternarPagina - Navegacao de paginas (form REPORT tem pagina unica)
878:     *   Mantido para compatibilidade com pipeline multi-fase.
879:     *   Para forms REPORT o PageFrame permanece sempre em ActivePage=1.
880:     *--------------------------------------------------------------------------
881:     PROCEDURE AlternarPagina(par_nPagina)
882:         IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
883:             THIS.pgf_4c_Paginas.Visible    = .T.
884:             THIS.pgf_4c_Paginas.ActivePage = 1
885:         ENDIF
886:     ENDPROC
887: 
888:     *==========================================================================
889:     *  TRANSFERENCIA DE DADOS - Form -> BO
890:     *==========================================================================
891: 
892:     *--------------------------------------------------------------------------
893:     * FormParaRelatorio - Transfere os filtros do form para o BO de relatorio
894:     *   Equivale a leitura inicial do PROCEDURE processamento do legado
895:     *--------------------------------------------------------------------------
896:     PROTECTED PROCEDURE FormParaRelatorio()
897:         LOCAL loc_oPagina, loc_oErro
898:         TRY
899:             loc_oPagina = THIS.pgf_4c_Paginas.Page1
900:             WITH THIS.this_oRelatorio
901:                 .this_cProdutoInicial   = ALLTRIM(loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Value)
902:                 .this_cDsProdutoInicial = ALLTRIM(loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto.Value)
903:                 .this_cProdutoFinal     = ALLTRIM(loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto.Value)
904:                 .this_cDsProdutoFinal   = ALLTRIM(loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto.Value)
905:                 .this_dDataInicial      = loc_oPagina.cnt_4c_DataInicial.txt_4c_Data.Value
906:                 .this_dDataFinal        = loc_oPagina.cnt_4c_DataFinal.txt_4c_Data.Value
907:                 .this_cCdGrEstoque      = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
908:                 .this_cDsGrEstoque      = ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value)
909:                 .this_cCdEstoque        = ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value)
910:                 .this_cDsEstoque        = ALLTRIM(loc_oPagina.txt_4c__ds_estoque.Value)
911:                 .this_nFicha            = loc_oPagina.cnt_4c_Ficha.txt_4c_Ficha.Value
912:             ENDWITH
913:         CATCH TO loc_oErro
914:             MsgErro(loc_oErro.Message, "Erro")
915:         ENDTRY
916:     ENDPROC
917: 
918:     *==========================================================================
919:     *  ACOES DOS BOTOES DO RELATORIO
920:     *==========================================================================
921: 
922:     *--------------------------------------------------------------------------
923:     * BtnVisualizarClick - Abre preview do relatorio na tela
924:     *   Equivale ao btnReport.Visualiza.Click do legado (PROCEDURE visualizacao)
925:     *--------------------------------------------------------------------------
926:     PROCEDURE BtnVisualizarClick()
927:         LOCAL loc_oErro
928:         TRY
929:             THIS.FormParaRelatorio()
930:             IF !THIS.this_oRelatorio.Visualizar() AND !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
931:                 MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Relat" + CHR(243) + "rio")
932:             ENDIF
933:         CATCH TO loc_oErro
934:             MsgErro(loc_oErro.Message, "Erro")
935:         ENDTRY
936:     ENDPROC
937: 
938:     *--------------------------------------------------------------------------
939:     * BtnImprimirClick - Envia relatorio para impressora
940:     *   Equivale ao btnReport.Imprime.Click do legado (PROCEDURE impressao)
941:     *--------------------------------------------------------------------------
942:     PROCEDURE BtnImprimirClick()
943:         LOCAL loc_oErro
944:         TRY
945:             THIS.FormParaRelatorio()
946:             IF !THIS.this_oRelatorio.Imprimir() AND !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
947:                 MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Relat" + CHR(243) + "rio")
948:             ENDIF
949:         CATCH TO loc_oErro
950:             MsgErro(loc_oErro.Message, "Erro")
951:         ENDTRY
952:     ENDPROC
953: 
954:     *--------------------------------------------------------------------------
955:     * BtnEncerrarClick - Fecha o formulario de relatorio
956:     *   Equivale ao btnReport.SAIR (Cancel=.T. no framework, ESC tambem fecha)
957:     *--------------------------------------------------------------------------
958:     PROCEDURE BtnEncerrarClick()
959:         THIS.Release()
960:     ENDPROC
961: 
962:     *--------------------------------------------------------------------------
963:     * BtnImpModP3Click - Equivale ao ImpModP3.Click do legado
964:     *   Legado: ThisForm.Processamento + Do Form SigReM3p With
965:     *   ThisForm.DataSessionId, DataInicial, DataFinal, poDataMgr (abre o
966:     *   relatorio "Modelo P3" - Livro de Registro de Controle da Producao e
967:     *   do Estoque, RCPE). SigReM3p nao foi migrado (fora do escopo desta
968:     *   task) - avisar o usuario em vez de tentar DO FORM numa classe
969:     *   inexistente ou ficar em silencio.
970:     *--------------------------------------------------------------------------
971:     PROCEDURE BtnImpModP3Click()
972:         MsgAviso("A impress" + CHR(227) + "o do Modelo P3 (Livro de Registro de " + ;
973:             "Controle da Produ" + CHR(231) + CHR(227) + "o e do Estoque - RCPE) depende do " + ;
974:             "formul" + CHR(225) + "rio SigReM3p, que ainda n" + CHR(227) + "o foi migrado " + ;
975:             "para o novo sistema." + CHR(13) + CHR(13) + ;
976:             "Esta funcionalidade ser" + CHR(225) + " disponibilizada em uma pr" + CHR(243) + ;
977:             "xima tarefa de migra" + CHR(231) + CHR(227) + "o.", "Modelo P3")
978:     ENDPROC
979: 
980:     *==========================================================================
981:     *  LOOKUPS - INFRAESTRUTURA COMUM
982:     *
983:     *  O legado resolve cada par codigo/descricao de duas formas:
984:     *    - campo de CODIGO    -> Valid consulta pela coluna de codigo
985:     *    - campo de DESCRICAO -> Valid consulta pela coluna de descricao, e so
986:     *                            eh alcancavel quando o PROCEDURE When devolve
987:     *                            .T. (ou seja, com o campo de codigo VAZIO)
988:     *  Produto : CreateObject("fwBuscaExt", ..., "SigCdPro", "CPros"/"DPros")
989:     *  Grupo   : fAcessoContab(Usuar, "C"/"D", ...)        -> SigCdGcr
990:     *  Conta   : fAcessoContas(Usuar, Grupo, "C"/"D", ...) -> SigCdCli
991:     *            FILTRADO pelo Grupo de Estoque (a.Grupos = PADR(grupo, 10)),
992:     *            que eh o vinculo real Grupo Contabil -> Conta (ver
993:     *            utils\functions.prg, fAcessoContas: Inner Join SigCdGcr b
994:     *            On a.Grupos = b.Codigos And a.Grupos = <grupo>).
995:     *==========================================================================
996: 
997:     *--------------------------------------------------------------------------
998:     * DescricaoBloqueada - Reproduz o PROCEDURE When dos campos de DESCRICAO
999:     *   Legado: "Return Empty(<campo de codigo>.Value)" em
1000:     *   MatInicial.Get_dproduto, MatFinal.Get_dproduto, get_Ds_GrEstoque e
1001:     *   get_ds_estoque. Com o codigo preenchido a descricao eh apenas
1002:     *   EXIBICAO: nao valida e nao abre picker.
1003:     *--------------------------------------------------------------------------
1004:     PROTECTED FUNCTION DescricaoBloqueada(par_oTxtCod)
1005:         LOCAL loc_lBloqueada
1006:         loc_lBloqueada = .F.
1007:         IF VARTYPE(par_oTxtCod) = "O"
1008:             loc_lBloqueada = !EMPTY(ALLTRIM(par_oTxtCod.Value))
1009:         ENDIF
1010:         RETURN loc_lBloqueada
1011:     ENDFUNC
1012: 
1013:     *--------------------------------------------------------------------------
1014:     * ResolverPar - Busca EXATA e preenchimento do par codigo/descricao
1015:     *   par_oTxtCod / par_oTxtDesc : os dois TextBox do par (por REFERENCIA,
1016:     *       nunca por nome - regras #15/#34: Controls/EVALUATE servem para
1017:     *       quando nao ha referencia disponivel, e aqui ha).
1018:     *   par_cCampoBusca : coluna pela qual procurar (codigo OU descricao)
1019:     *   par_cValor      : valor digitado pelo usuario
1020:     *   par_cFiltro     : condicao extra do legado (vinculo Grupo -> Conta)
1021:     *   Retorno: .T. achou e preencheu / .F. nao achou (o chamador abre o picker)
1022:     *--------------------------------------------------------------------------
1023:     PROTECTED FUNCTION ResolverPar(par_oTxtCod, par_oTxtDesc, par_cTabela, ;
1024:             par_cColCod, par_cColDesc, par_cCampoBusca, par_cValor, ;
1025:             par_cFiltro, par_cCursor)
1026:         LOCAL loc_cSQL, loc_nResult, loc_lAchou, loc_cWhere, loc_oErro
1027:         loc_lAchou = .F.
1028:         loc_cWhere = ""
1029:         IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
1030:             loc_cWhere = " AND (" + par_cFiltro + ")"
1031:         ENDIF
1032: 
1033:         TRY
1034:             IF USED(par_cCursor)
1035:                 USE IN (par_cCursor)
1036:             ENDIF
1037: 
1038:             loc_cSQL = "SELECT TOP 1 " + par_cColCod + ", " + par_cColDesc + ;

*-- Linhas 1058 a 1668:
1058:         CATCH TO loc_oErro
1059:             MsgErro(loc_oErro.Message + CHR(13) + ;
1060:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1061:                 "Procedure: " + loc_oErro.Procedure, "Erro")
1062:         ENDTRY
1063: 
1064:         RETURN loc_lAchou
1065:     ENDFUNC
1066: 
1067:     *--------------------------------------------------------------------------
1068:     * AbrirPicker - Corpo unico dos pickers (FormBuscaAuxiliar)
1069:     *   Equivale ao CreateObject("fwBuscaExt", ...) e ao browse interno de
1070:     *   fAcessoContab / fAcessoContas.
1071:     *   par_lDescPrimeiro reproduz a ORDEM das colunas do legado: o Valid do
1072:     *   campo de codigo lista Codigo/Descricao; o do campo de descricao lista
1073:     *   Descricao/Codigo.
1074:     *   ATENCAO (regra #36): o 9o argumento do Init eh par_cFiltro - passar o
1075:     *   filtro na 7a posicao cai em par_lBuscaExata e eh DESCARTADO em silencio.
1076:     *   ATENCAO (regra #37): com match exato o Init ja resolve o valor sozinho
1077:     *   e marca this_lAchouRegistro - nesse caso o dialogo NAO deve ser exibido.
1078:     *--------------------------------------------------------------------------
1079:     PROTECTED PROCEDURE AbrirPicker(par_oTxtCod, par_oTxtDesc, par_cTabela, ;
1080:             par_cColCod, par_cColDesc, par_cCapCod, par_cCapDesc, ;
1081:             par_cCampoBusca, par_cValor, par_cTitulo, par_cFiltro, ;
1082:             par_cCursor, par_lDescPrimeiro)
1083:         LOCAL loc_oBusca, loc_oErro
1084:         TRY
1085:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1086:                 par_cTabela, par_cCursor, par_cCampoBusca, par_cValor, ;
1087:                 par_cTitulo, .F., .T., par_cFiltro)
1088: 
1089:             IF VARTYPE(loc_oBusca) = "O"
1090:                 IF !loc_oBusca.this_lAchouRegistro
1091:                     IF par_lDescPrimeiro
1092:                         loc_oBusca.mAddColuna(par_cColDesc, "", par_cCapDesc)
1093:                         loc_oBusca.mAddColuna(par_cColCod,  "", par_cCapCod)
1094:                     ELSE
1095:                         loc_oBusca.mAddColuna(par_cColCod,  "", par_cCapCod)
1096:                         loc_oBusca.mAddColuna(par_cColDesc, "", par_cCapDesc)
1097:                     ENDIF
1098:                     loc_oBusca.Show()
1099:                 ENDIF
1100: 
1101:                 IF loc_oBusca.this_lSelecionou AND USED(par_cCursor)
1102:                     SELECT (par_cCursor)
1103:                     par_oTxtCod.Value  = ALLTRIM(EVALUATE(par_cCursor + "." + par_cColCod))
1104:                     par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCursor + "." + par_cColDesc))
1105:                     par_oTxtCod.Refresh()
1106:                     par_oTxtDesc.Refresh()
1107:                 ENDIF
1108: 
1109:                 loc_oBusca.Release()
1110:             ENDIF
1111:         CATCH TO loc_oErro
1112:             MsgErro(loc_oErro.Message + CHR(13) + ;
1113:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1114:                 "Procedure: " + loc_oErro.Procedure, "Erro")
1115:         ENDTRY
1116: 
1117:         IF USED(par_cCursor)
1118:             USE IN (par_cCursor)
1119:         ENDIF
1120:     ENDPROC
1121: 
1122:     *--------------------------------------------------------------------------
1123:     * FiltroContaPorGrupo - Vinculo Grupo de Estoque -> Conta de Estoque
1124:     *   O legado passa o Grupo a fAcessoContas, que restringe SigCdCli por
1125:     *   a.Grupos = PADR(grupo, 10). Grupo vazio = sem restricao.
1126:     *   SigCdCli.grupos eh char(10) (docs/schema.sql) - o PADR reproduz o
1127:     *   padding que fAcessoContas aplica.
1128:     *--------------------------------------------------------------------------
1129:     PROTECTED FUNCTION FiltroContaPorGrupo()
1130:         LOCAL loc_cGrupo, loc_cFiltro
1131:         loc_cFiltro = ""
1132:         loc_cGrupo  = ALLTRIM(THIS.pgf_4c_Paginas.Page1.txt_4c__Cd_GrEstoque.Value)
1133:         IF !EMPTY(loc_cGrupo)
1134:             loc_cFiltro = "grupos = " + EscaparSQL(PADR(loc_cGrupo, 10))
1135:         ENDIF
1136:         RETURN loc_cFiltro
1137:     ENDFUNC
1138: 
1139:     *==========================================================================
1140:     *  HANDLERS DE TECLADO
1141:     *  F4(115) abre o picker; Enter(13)/Tab(9) valida o que foi digitado
1142:     *  (equivalente ao Valid do legado). Regra #47: handler ligado a "KeyPress"
1143:     *  SEMPRE testa par_nKeyCode antes de abrir o dialogo - sem esse teste o
1144:     *  picker subiria a cada tecla digitada.
1145:     *==========================================================================
1146: 
1147:     PROCEDURE TeclaProdInicialCod(par_nKeyCode, par_nShiftAltCtrl)
1148:         IF par_nKeyCode = 115
1149:             THIS.AbrirBuscaProdInicial()
1150:         ENDIF
1151:         IF par_nKeyCode = 13 OR par_nKeyCode = 9
1152:             THIS.ValidarProdInicialCod()
1153:         ENDIF
1154:     ENDPROC
1155: 
1156:     PROCEDURE TeclaProdInicialDesc(par_nKeyCode, par_nShiftAltCtrl)
1157:         IF par_nKeyCode = 115
1158:             THIS.AbrirBuscaProdInicialDesc()
1159:         ENDIF
1160:         IF par_nKeyCode = 13 OR par_nKeyCode = 9
1161:             THIS.ValidarProdInicialDesc()
1162:         ENDIF
1163:     ENDPROC
1164: 
1165:     PROCEDURE TeclaProdFinalCod(par_nKeyCode, par_nShiftAltCtrl)
1166:         IF par_nKeyCode = 115
1167:             THIS.AbrirBuscaProdFinal()
1168:         ENDIF
1169:         IF par_nKeyCode = 13 OR par_nKeyCode = 9
1170:             THIS.ValidarProdFinalCod()
1171:         ENDIF
1172:     ENDPROC
1173: 
1174:     PROCEDURE TeclaProdFinalDesc(par_nKeyCode, par_nShiftAltCtrl)
1175:         IF par_nKeyCode = 115
1176:             THIS.AbrirBuscaProdFinalDesc()
1177:         ENDIF
1178:         IF par_nKeyCode = 13 OR par_nKeyCode = 9
1179:             THIS.ValidarProdFinalDesc()
1180:         ENDIF
1181:     ENDPROC
1182: 
1183:     PROCEDURE TeclaCdGrEstoque(par_nKeyCode, par_nShiftAltCtrl)
1184:         IF par_nKeyCode = 115
1185:             THIS.AbrirBuscaGrEstoque()
1186:         ENDIF
1187:         IF par_nKeyCode = 13 OR par_nKeyCode = 9
1188:             THIS.ValidarCdGrEstoque()
1189:         ENDIF
1190:     ENDPROC
1191: 
1192:     PROCEDURE TeclaDsGrEstoque(par_nKeyCode, par_nShiftAltCtrl)
1193:         IF par_nKeyCode = 115
1194:             THIS.AbrirBuscaGrEstoqueDesc()
1195:         ENDIF
1196:         IF par_nKeyCode = 13 OR par_nKeyCode = 9
1197:             THIS.ValidarDsGrEstoque()
1198:         ENDIF
1199:     ENDPROC
1200: 
1201:     PROCEDURE TeclaCdEstoque(par_nKeyCode, par_nShiftAltCtrl)
1202:         IF par_nKeyCode = 115
1203:             THIS.AbrirBuscaEstoque()
1204:         ENDIF
1205:         IF par_nKeyCode = 13 OR par_nKeyCode = 9
1206:             THIS.ValidarCdEstoque()
1207:         ENDIF
1208:     ENDPROC
1209: 
1210:     PROCEDURE TeclaDsEstoque(par_nKeyCode, par_nShiftAltCtrl)
1211:         IF par_nKeyCode = 115
1212:             THIS.AbrirBuscaEstoqueDesc()
1213:         ENDIF
1214:         IF par_nKeyCode = 13 OR par_nKeyCode = 9
1215:             THIS.ValidarDsEstoque()
1216:         ENDIF
1217:     ENDPROC
1218: 
1219:     *==========================================================================
1220:     *  PRODUTO INICIAL (SigCdPro - CPros/DPros, container MatInicial)
1221:     *==========================================================================
1222: 
1223:     *--------------------------------------------------------------------------
1224:     * ValidarProdInicialCod - MatInicial.Get_produto.Valid do legado
1225:     *--------------------------------------------------------------------------
1226:     PROCEDURE ValidarProdInicialCod()
1227:         LOCAL loc_oCnt, loc_cCodigo
1228:         loc_oCnt    = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatInicial
1229:         loc_cCodigo = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)
1230: 
1231:         IF EMPTY(loc_cCodigo)
1232:             *-- Legado: codigo vazio limpa o par inteiro e da Refresh nos dois
1233:             loc_oCnt.txt_4c_Produto.Value  = ""
1234:             loc_oCnt.txt_4c_Dproduto.Value = ""
1235:             loc_oCnt.txt_4c_Produto.Refresh()
1236:             loc_oCnt.txt_4c_Dproduto.Refresh()
1237:         ELSE
1238:             IF !THIS.ResolverPar(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
1239:                     "SigCdPro", "CPros", "DPros", "CPros", loc_cCodigo, "", ;
1240:                     "cursor_4c_ProdIniVal")
1241:                 *-- Regras #50/#114: sem MsgAviso e SEM apagar o que foi digitado -
1242:                 *-- o picker JA eh o feedback, e o valor vira prefixo do LIKE
1243:                 THIS.AbrirBuscaProdInicial()
1244:             ENDIF
1245:         ENDIF
1246:     ENDPROC
1247: 
1248:     *--------------------------------------------------------------------------
1249:     * ValidarProdInicialDesc - MatInicial.Get_dproduto.Valid do legado
1250:     *   Protegido pelo When do legado: so age com o CODIGO vazio.
1251:     *--------------------------------------------------------------------------
1252:     PROCEDURE ValidarProdInicialDesc()
1253:         LOCAL loc_oCnt, loc_cDescricao
1254:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatInicial
1255: 
1256:         IF THIS.DescricaoBloqueada(loc_oCnt.txt_4c_Produto)
1257:             RETURN
1258:         ENDIF
1259: 
1260:         loc_cDescricao = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)
1261:         IF EMPTY(loc_cDescricao)
1262:             loc_oCnt.txt_4c_Produto.Value  = ""
1263:             loc_oCnt.txt_4c_Dproduto.Value = ""
1264:             loc_oCnt.txt_4c_Produto.Refresh()
1265:             loc_oCnt.txt_4c_Dproduto.Refresh()
1266:         ELSE
1267:             IF !THIS.ResolverPar(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
1268:                     "SigCdPro", "CPros", "DPros", "DPros", loc_cDescricao, "", ;
1269:                     "cursor_4c_ProdIniVal")
1270:                 THIS.AbrirBuscaProdInicialDesc()
1271:             ENDIF
1272:         ENDIF
1273:     ENDPROC
1274: 
1275:     *--------------------------------------------------------------------------
1276:     * AbrirBuscaProdInicial - Picker pela coluna CPros (lado CODIGO)
1277:     *   Wrapper fino com a guarda de reentrancia (regra #37): o picker eh
1278:     *   MODAL, tira o foco e pode redisparar o evento que o abriu. A flag eh
1279:     *   liberada no WRAPPER, nunca no corpo - corpo com RETURN antecipado
1280:     *   deixaria a flag presa e MATARIA o lookup pelo resto da vida do form.
1281:     *--------------------------------------------------------------------------
1282:     PROCEDURE AbrirBuscaProdInicial()
1283:         IF THIS.this_lEmLookup
1284:             RETURN
1285:         ENDIF
1286:         THIS.this_lEmLookup = .T.
1287:         THIS.AbrirBuscaProdInicialExec(.F.)
1288:         THIS.this_lEmLookup = .F.
1289:     ENDPROC
1290: 
1291:     *--------------------------------------------------------------------------
1292:     * AbrirBuscaProdInicialDesc - Picker pela coluna DPros (lado DESCRICAO)
1293:     *--------------------------------------------------------------------------
1294:     PROCEDURE AbrirBuscaProdInicialDesc()
1295:         IF THIS.this_lEmLookup
1296:             RETURN
1297:         ENDIF
1298:         IF THIS.DescricaoBloqueada(THIS.pgf_4c_Paginas.Page1.cnt_4c_MatInicial.txt_4c_Produto)
1299:             RETURN
1300:         ENDIF
1301:         THIS.this_lEmLookup = .T.
1302:         THIS.AbrirBuscaProdInicialExec(.T.)
1303:         THIS.this_lEmLookup = .F.
1304:     ENDPROC
1305: 
1306:     PROTECTED PROCEDURE AbrirBuscaProdInicialExec(par_lPorDescricao)
1307:         LOCAL loc_oCnt, loc_cValor
1308:         loc_oCnt   = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatInicial
1309:         loc_cValor = IIF(par_lPorDescricao, ;
1310:             ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value), ;
1311:             ALLTRIM(loc_oCnt.txt_4c_Produto.Value))
1312: 
1313:         THIS.AbrirPicker(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
1314:             "SigCdPro", "CPros", "DPros", ;
1315:             "C" + CHR(243) + "digo", "Descri" + CHR(231) + CHR(227) + "o", ;
1316:             IIF(par_lPorDescricao, "DPros", "CPros"), loc_cValor, ;
1317:             "Sele" + CHR(231) + CHR(227) + "o", "", ;
1318:             "cursor_4c_ProdIniBusca", par_lPorDescricao)
1319:     ENDPROC
1320: 
1321:     *==========================================================================
1322:     *  PRODUTO FINAL (SigCdPro - CPros/DPros, container MatFinal)
1323:     *==========================================================================
1324: 
1325:     *--------------------------------------------------------------------------
1326:     * ValidarProdFinalCod - MatFinal.Get_produto.Valid do legado
1327:     *--------------------------------------------------------------------------
1328:     PROCEDURE ValidarProdFinalCod()
1329:         LOCAL loc_oCnt, loc_cCodigo
1330:         loc_oCnt    = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatFinal
1331:         loc_cCodigo = ALLTRIM(loc_oCnt.txt_4c_Produto.Value)
1332: 
1333:         IF EMPTY(loc_cCodigo)
1334:             loc_oCnt.txt_4c_Produto.Value  = ""
1335:             loc_oCnt.txt_4c_Dproduto.Value = ""
1336:             loc_oCnt.txt_4c_Produto.Refresh()
1337:             loc_oCnt.txt_4c_Dproduto.Refresh()
1338:         ELSE
1339:             IF !THIS.ResolverPar(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
1340:                     "SigCdPro", "CPros", "DPros", "CPros", loc_cCodigo, "", ;
1341:                     "cursor_4c_ProdFimVal")
1342:                 THIS.AbrirBuscaProdFinal()
1343:             ENDIF
1344:         ENDIF
1345:     ENDPROC
1346: 
1347:     *--------------------------------------------------------------------------
1348:     * ValidarProdFinalDesc - MatFinal.Get_dproduto.Valid do legado
1349:     *   Protegido pelo When do legado: so age com o CODIGO vazio.
1350:     *--------------------------------------------------------------------------
1351:     PROCEDURE ValidarProdFinalDesc()
1352:         LOCAL loc_oCnt, loc_cDescricao
1353:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatFinal
1354: 
1355:         IF THIS.DescricaoBloqueada(loc_oCnt.txt_4c_Produto)
1356:             RETURN
1357:         ENDIF
1358: 
1359:         loc_cDescricao = ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value)
1360:         IF EMPTY(loc_cDescricao)
1361:             loc_oCnt.txt_4c_Produto.Value  = ""
1362:             loc_oCnt.txt_4c_Dproduto.Value = ""
1363:             loc_oCnt.txt_4c_Produto.Refresh()
1364:             loc_oCnt.txt_4c_Dproduto.Refresh()
1365:         ELSE
1366:             IF !THIS.ResolverPar(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
1367:                     "SigCdPro", "CPros", "DPros", "DPros", loc_cDescricao, "", ;
1368:                     "cursor_4c_ProdFimVal")
1369:                 THIS.AbrirBuscaProdFinalDesc()
1370:             ENDIF
1371:         ENDIF
1372:     ENDPROC
1373: 
1374:     PROCEDURE AbrirBuscaProdFinal()
1375:         IF THIS.this_lEmLookup
1376:             RETURN
1377:         ENDIF
1378:         THIS.this_lEmLookup = .T.
1379:         THIS.AbrirBuscaProdFinalExec(.F.)
1380:         THIS.this_lEmLookup = .F.
1381:     ENDPROC
1382: 
1383:     PROCEDURE AbrirBuscaProdFinalDesc()
1384:         IF THIS.this_lEmLookup
1385:             RETURN
1386:         ENDIF
1387:         IF THIS.DescricaoBloqueada(THIS.pgf_4c_Paginas.Page1.cnt_4c_MatFinal.txt_4c_Produto)
1388:             RETURN
1389:         ENDIF
1390:         THIS.this_lEmLookup = .T.
1391:         THIS.AbrirBuscaProdFinalExec(.T.)
1392:         THIS.this_lEmLookup = .F.
1393:     ENDPROC
1394: 
1395:     PROTECTED PROCEDURE AbrirBuscaProdFinalExec(par_lPorDescricao)
1396:         LOCAL loc_oCnt, loc_cValor
1397:         loc_oCnt   = THIS.pgf_4c_Paginas.Page1.cnt_4c_MatFinal
1398:         loc_cValor = IIF(par_lPorDescricao, ;
1399:             ALLTRIM(loc_oCnt.txt_4c_Dproduto.Value), ;
1400:             ALLTRIM(loc_oCnt.txt_4c_Produto.Value))
1401: 
1402:         THIS.AbrirPicker(loc_oCnt.txt_4c_Produto, loc_oCnt.txt_4c_Dproduto, ;
1403:             "SigCdPro", "CPros", "DPros", ;
1404:             "C" + CHR(243) + "digo", "Descri" + CHR(231) + CHR(227) + "o", ;
1405:             IIF(par_lPorDescricao, "DPros", "CPros"), loc_cValor, ;
1406:             "Sele" + CHR(231) + CHR(227) + "o", "", ;
1407:             "cursor_4c_ProdFimBusca", par_lPorDescricao)
1408:     ENDPROC
1409: 
1410:     *==========================================================================
1411:     *  GRUPO DE ESTOQUE (SigCdGcr - codigos/descrs)
1412:     *  Equivale a fAcessoContab(Usuar, "C"/"D", ...) do legado
1413:     *==========================================================================
1414: 
1415:     *--------------------------------------------------------------------------
1416:     * ValidarCdGrEstoque - get_Cd_GrEstoque.Valid do legado
1417:     *--------------------------------------------------------------------------
1418:     PROCEDURE ValidarCdGrEstoque()
1419:         LOCAL loc_oPagina, loc_cCodigo
1420:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1421:         loc_cCodigo = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
1422: 
1423:         IF EMPTY(loc_cCodigo)
1424:             *-- Legado: ThisForm.get_Ds_GrEstoque.Value = "" + Refresh
1425:             loc_oPagina.txt_4c__Ds_GrEstoque.Value = ""
1426:             loc_oPagina.txt_4c__Ds_GrEstoque.Refresh()
1427:         ELSE
1428:             IF !THIS.ResolverPar(loc_oPagina.txt_4c__Cd_GrEstoque, ;
1429:                     loc_oPagina.txt_4c__Ds_GrEstoque, ;
1430:                     "SigCdGcr", "codigos", "descrs", "codigos", loc_cCodigo, "", ;
1431:                     "cursor_4c_Sigrem3sGcrVal")
1432:                 THIS.AbrirBuscaGrEstoque()
1433:             ENDIF
1434:         ENDIF
1435:         THIS.LimparContaForaDoGrupo()
1436:     ENDPROC
1437: 
1438:     *--------------------------------------------------------------------------
1439:     * ValidarDsGrEstoque - get_Ds_GrEstoque.Valid do legado
1440:     *   Protegido pelo When do legado: so age com o CODIGO vazio.
1441:     *--------------------------------------------------------------------------
1442:     PROCEDURE ValidarDsGrEstoque()
1443:         LOCAL loc_oPagina, loc_cDescricao
1444:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1445: 
1446:         IF THIS.DescricaoBloqueada(loc_oPagina.txt_4c__Cd_GrEstoque)
1447:             RETURN
1448:         ENDIF
1449: 
1450:         loc_cDescricao = ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value)
1451:         IF EMPTY(loc_cDescricao)
1452:             *-- Legado: ThisForm.get_Cd_GrEstoque.Value = "" + Refresh
1453:             loc_oPagina.txt_4c__Cd_GrEstoque.Value = ""
1454:             loc_oPagina.txt_4c__Cd_GrEstoque.Refresh()
1455:         ELSE
1456:             IF !THIS.ResolverPar(loc_oPagina.txt_4c__Cd_GrEstoque, ;
1457:                     loc_oPagina.txt_4c__Ds_GrEstoque, ;
1458:                     "SigCdGcr", "codigos", "descrs", "descrs", loc_cDescricao, "", ;
1459:                     "cursor_4c_Sigrem3sGcrVal")
1460:                 THIS.AbrirBuscaGrEstoqueDesc()
1461:             ENDIF
1462:         ENDIF
1463:         THIS.LimparContaForaDoGrupo()
1464:     ENDPROC
1465: 
1466:     PROCEDURE AbrirBuscaGrEstoque()
1467:         IF THIS.this_lEmLookup
1468:             RETURN
1469:         ENDIF
1470:         THIS.this_lEmLookup = .T.
1471:         THIS.AbrirBuscaGrEstoqueExec(.F.)
1472:         THIS.this_lEmLookup = .F.
1473:         THIS.LimparContaForaDoGrupo()
1474:     ENDPROC
1475: 
1476:     PROCEDURE AbrirBuscaGrEstoqueDesc()
1477:         IF THIS.this_lEmLookup
1478:             RETURN
1479:         ENDIF
1480:         IF THIS.DescricaoBloqueada(THIS.pgf_4c_Paginas.Page1.txt_4c__Cd_GrEstoque)
1481:             RETURN
1482:         ENDIF
1483:         THIS.this_lEmLookup = .T.
1484:         THIS.AbrirBuscaGrEstoqueExec(.T.)
1485:         THIS.this_lEmLookup = .F.
1486:         THIS.LimparContaForaDoGrupo()
1487:     ENDPROC
1488: 
1489:     PROTECTED PROCEDURE AbrirBuscaGrEstoqueExec(par_lPorDescricao)
1490:         LOCAL loc_oPagina, loc_cValor
1491:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1492:         loc_cValor  = IIF(par_lPorDescricao, ;
1493:             ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value), ;
1494:             ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value))
1495: 
1496:         THIS.AbrirPicker(loc_oPagina.txt_4c__Cd_GrEstoque, ;
1497:             loc_oPagina.txt_4c__Ds_GrEstoque, ;
1498:             "SigCdGcr", "codigos", "descrs", ;
1499:             "C" + CHR(243) + "digo", "Descri" + CHR(231) + CHR(227) + "o", ;
1500:             IIF(par_lPorDescricao, "descrs", "codigos"), loc_cValor, ;
1501:             "Sele" + CHR(231) + CHR(227) + "o", "", ;
1502:             "cursor_4c_Sigrem3sGcrBusca", par_lPorDescricao)
1503:     ENDPROC
1504: 
1505:     *--------------------------------------------------------------------------
1506:     * LimparContaForaDoGrupo - Conta que nao pertence mais ao Grupo corrente
1507:     *   O legado valida a Conta SEMPRE contra o Grupo (fAcessoContas recebe o
1508:     *   Grupo); trocado o Grupo, a Conta ja escolhida pode deixar de pertencer
1509:     *   a ele. Em vez de deixar o par incoerente em silencio, conferir e
1510:     *   limpar - mesma consequencia pratica do "Acesso Negado!!!" do legado.
1511:     *--------------------------------------------------------------------------
1512:     PROTECTED PROCEDURE LimparContaForaDoGrupo()
1513:         LOCAL loc_oPagina, loc_cConta, loc_cFiltro, loc_cSQL, loc_nResult
1514:         LOCAL loc_lValida, loc_lConferir, loc_oErro
1515:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1516:         loc_cConta  = ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value)
1517:         loc_cFiltro = THIS.FiltroContaPorGrupo()
1518: 
1519:         *-- Sem conta escolhida, ou sem grupo restringindo: nada a conferir
1520:         loc_lConferir = (!EMPTY(loc_cConta) AND !EMPTY(loc_cFiltro))
1521:         loc_lValida   = .T.
1522: 
1523:         IF loc_lConferir
1524:             TRY
1525:                 IF USED("cursor_4c_Sigrem3sCliChk")
1526:                     USE IN cursor_4c_Sigrem3sCliChk
1527:                 ENDIF
1528:                 loc_cSQL = "SELECT TOP 1 iclis FROM SigCdCli WHERE iclis = " + ;
1529:                            EscaparSQL(loc_cConta) + " AND (" + loc_cFiltro + ")"
1530:                 loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Sigrem3sCliChk")
1531:                 IF loc_nResult > 0 AND USED("cursor_4c_Sigrem3sCliChk")
1532:                     loc_lValida = (RECCOUNT("cursor_4c_Sigrem3sCliChk") > 0)
1533:                 ENDIF
1534:                 IF USED("cursor_4c_Sigrem3sCliChk")
1535:                     USE IN cursor_4c_Sigrem3sCliChk
1536:                 ENDIF
1537:             CATCH TO loc_oErro
1538:                 MsgErro(loc_oErro.Message + CHR(13) + ;
1539:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1540:                     "Procedure: " + loc_oErro.Procedure, "Erro")
1541:             ENDTRY
1542: 
1543:             IF !loc_lValida
1544:                 loc_oPagina.txt_4c__cd_estoque.Value = ""
1545:                 loc_oPagina.txt_4c__ds_estoque.Value = ""
1546:                 loc_oPagina.txt_4c__cd_estoque.Refresh()
1547:                 loc_oPagina.txt_4c__ds_estoque.Refresh()
1548:             ENDIF
1549:         ENDIF
1550:     ENDPROC
1551: 
1552:     *==========================================================================
1553:     *  CONTA DE ESTOQUE (SigCdCli - iclis/rclis)
1554:     *  Equivale a fAcessoContas(Usuar, Grupo, "C"/"D", ...) do legado -
1555:     *  SEMPRE restrita ao Grupo de Estoque (grupos = PADR(grupo, 10))
1556:     *==========================================================================
1557: 
1558:     *--------------------------------------------------------------------------
1559:     * ValidarCdEstoque - get_cd_estoque.Valid do legado
1560:     *--------------------------------------------------------------------------
1561:     PROCEDURE ValidarCdEstoque()
1562:         LOCAL loc_oPagina, loc_cCodigo
1563:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1564:         loc_cCodigo = ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value)
1565: 
1566:         IF EMPTY(loc_cCodigo)
1567:             *-- Legado: ThisForm.get_ds_estoque.Value = "" + Refresh + Return .t.
1568:             loc_oPagina.txt_4c__ds_estoque.Value = ""
1569:             loc_oPagina.txt_4c__ds_estoque.Refresh()
1570:         ELSE
1571:             IF !THIS.ResolverPar(loc_oPagina.txt_4c__cd_estoque, ;
1572:                     loc_oPagina.txt_4c__ds_estoque, ;
1573:                     "SigCdCli", "iclis", "rclis", "iclis", loc_cCodigo, ;
1574:                     THIS.FiltroContaPorGrupo(), "cursor_4c_Sigrem3sCliVal")
1575:                 THIS.AbrirBuscaEstoque()
1576:             ENDIF
1577:         ENDIF
1578:     ENDPROC
1579: 
1580:     *--------------------------------------------------------------------------
1581:     * ValidarDsEstoque - get_ds_estoque.Valid do legado
1582:     *   Protegido pelo When do legado: so age com o CODIGO vazio.
1583:     *--------------------------------------------------------------------------
1584:     PROCEDURE ValidarDsEstoque()
1585:         LOCAL loc_oPagina, loc_cDescricao
1586:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1587: 
1588:         IF THIS.DescricaoBloqueada(loc_oPagina.txt_4c__cd_estoque)
1589:             RETURN
1590:         ENDIF
1591: 
1592:         loc_cDescricao = ALLTRIM(loc_oPagina.txt_4c__ds_estoque.Value)
1593:         IF EMPTY(loc_cDescricao)
1594:             *-- Legado: ThisForm.get_cd_estoque.Value = "" + Refresh + Return .t.
1595:             loc_oPagina.txt_4c__cd_estoque.Value = ""
1596:             loc_oPagina.txt_4c__cd_estoque.Refresh()
1597:         ELSE
1598:             IF !THIS.ResolverPar(loc_oPagina.txt_4c__cd_estoque, ;
1599:                     loc_oPagina.txt_4c__ds_estoque, ;
1600:                     "SigCdCli", "iclis", "rclis", "rclis", loc_cDescricao, ;
1601:                     THIS.FiltroContaPorGrupo(), "cursor_4c_Sigrem3sCliVal")
1602:                 THIS.AbrirBuscaEstoqueDesc()
1603:             ENDIF
1604:         ENDIF
1605:     ENDPROC
1606: 
1607:     PROCEDURE AbrirBuscaEstoque()
1608:         IF THIS.this_lEmLookup
1609:             RETURN
1610:         ENDIF
1611:         THIS.this_lEmLookup = .T.
1612:         THIS.AbrirBuscaEstoqueExec(.F.)
1613:         THIS.this_lEmLookup = .F.
1614:     ENDPROC
1615: 
1616:     PROCEDURE AbrirBuscaEstoqueDesc()
1617:         IF THIS.this_lEmLookup
1618:             RETURN
1619:         ENDIF
1620:         IF THIS.DescricaoBloqueada(THIS.pgf_4c_Paginas.Page1.txt_4c__cd_estoque)
1621:             RETURN
1622:         ENDIF
1623:         THIS.this_lEmLookup = .T.
1624:         THIS.AbrirBuscaEstoqueExec(.T.)
1625:         THIS.this_lEmLookup = .F.
1626:     ENDPROC
1627: 
1628:     PROTECTED PROCEDURE AbrirBuscaEstoqueExec(par_lPorDescricao)
1629:         LOCAL loc_oPagina, loc_cValor
1630:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1631:         loc_cValor  = IIF(par_lPorDescricao, ;
1632:             ALLTRIM(loc_oPagina.txt_4c__ds_estoque.Value), ;
1633:             ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value))
1634: 
1635:         THIS.AbrirPicker(loc_oPagina.txt_4c__cd_estoque, ;
1636:             loc_oPagina.txt_4c__ds_estoque, ;
1637:             "SigCdCli", "iclis", "rclis", ;
1638:             "C" + CHR(243) + "digo", "Nome", ;
1639:             IIF(par_lPorDescricao, "rclis", "iclis"), loc_cValor, ;
1640:             "Sele" + CHR(231) + CHR(227) + "o", THIS.FiltroContaPorGrupo(), ;
1641:             "cursor_4c_Sigrem3sCliBusca", par_lPorDescricao)
1642:     ENDPROC
1643: 
1644:     *==========================================================================
1645:     *  FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
1646:     *
1647:     *  Os nomes desta secao (LimparCampos / HabilitarCampos / CarregarLista /
1648:     *  AjustarBotoesPorModo / FormParaBO / BOParaForm / BtnBuscarClick /
1649:     *  BtnSalvarClick / BtnCancelarClick) sao a convencao do pipeline
1650:     *  multi-fase, herdada do padrao CRUD. Form REPORT (frmrelatorio) NAO tem
1651:     *  grade de Lista nem os modos INCLUIR/ALTERAR/EXCLUIR - cada metodo abaixo
1652:     *  entrega o comportamento EQUIVALENTE no contexto de uma tela de filtros,
1653:     *  sem inventar botao nenhum que o SigReM3s.SCX nao tenha (PILAR 1):
1654:     *     LimparCampos         -> repoe os filtros nos valores do SCX legado
1655:     *     HabilitarCampos      -> trava/destrava os filtros (processamento)
1656:     *     CarregarLista        -> nao existe grade; reposiciona e repinta a
1657:     *                             pagina unica de filtros
1658:     *     AjustarBotoesPorModo -> repoe o estado dos botoes do cmg_4c_Botoes
1659:     *     FormParaBO           -> funil unico: delega a FormParaRelatorio
1660:     *     BOParaForm           -> devolve os filtros guardados no BO para a tela
1661:     *     BtnBuscarClick       -> "buscar" em REPORT eh Visualizar (preview)
1662:     *     BtnSalvarClick       -> "gravar o resultado" eh Imprimir
1663:     *     BtnCancelarClick     -> descartar a edicao eh limpar os filtros
1664:     *==========================================================================
1665: 
1666:     *--------------------------------------------------------------------------
1667:     * LimparCampos - Repoe TODOS os filtros nos valores declarados no SCX legado
1668:     *   As datas voltam para {} e a Ficha para 0 porque eh EXATAMENTE o que o

*-- Linhas 1675 a 1963:
1675:     *   Tambem zera a guarda de reentrancia dos lookups: LimparCampos eh o
1676:     *   funil de reset da tela, e flag presa em .T. mataria todos os pickers.
1677:     *--------------------------------------------------------------------------
1678:     PROCEDURE LimparCampos()
1679:         LOCAL loc_oPagina
1680: 
1681:         THIS.this_lEmLookup = .F.
1682: 
1683:         IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
1684:             RETURN
1685:         ENDIF
1686:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1687:         IF VARTYPE(loc_oPagina) != "O"
1688:             RETURN
1689:         ENDIF
1690: 
1691:         *-- Produto Inicial / Produto Final (codigo + descricao)
1692:         IF VARTYPE(loc_oPagina.cnt_4c_MatInicial) = "O"
1693:             loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Value  = ""
1694:             loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto.Value = ""
1695:         ENDIF
1696:         IF VARTYPE(loc_oPagina.cnt_4c_MatFinal) = "O"
1697:             loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto.Value  = ""
1698:             loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto.Value = ""
1699:         ENDIF
1700: 
1701:         *-- Grupo de Estoque (SigCdGcr) e Conta de Estoque (SigCdCli)
1702:         IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
1703:             loc_oPagina.txt_4c__Cd_GrEstoque.Value = ""
1704:         ENDIF
1705:         IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
1706:             loc_oPagina.txt_4c__Ds_GrEstoque.Value = ""
1707:         ENDIF
1708:         IF VARTYPE(loc_oPagina.txt_4c__cd_estoque) = "O"
1709:             loc_oPagina.txt_4c__cd_estoque.Value = ""
1710:         ENDIF
1711:         IF VARTYPE(loc_oPagina.txt_4c__ds_estoque) = "O"
1712:             loc_oPagina.txt_4c__ds_estoque.Value = ""
1713:         ENDIF
1714: 
1715:         *-- Periodo: vazio EXATAMENTE como o SCX legado declara
1716:         IF VARTYPE(loc_oPagina.cnt_4c_DataInicial) = "O"
1717:             loc_oPagina.cnt_4c_DataInicial.txt_4c_Data.Value = {}
1718:         ENDIF
1719:         IF VARTYPE(loc_oPagina.cnt_4c_DataFinal) = "O"
1720:             loc_oPagina.cnt_4c_DataFinal.txt_4c_Data.Value = {}
1721:         ENDIF
1722: 
1723:         *-- Ficha Inicial (numerico, Value = 0 no SCX)
1724:         IF VARTYPE(loc_oPagina.cnt_4c_Ficha) = "O"
1725:             loc_oPagina.cnt_4c_Ficha.txt_4c_Ficha.Value = 0
1726:         ENDIF
1727: 
1728:         loc_oPagina.Refresh()
1729:     ENDPROC
1730: 
1731:     *--------------------------------------------------------------------------
1732:     * HabilitarCampos - Habilita/desabilita os campos de filtro da tela
1733:     *   par_lHabilitar: .T. habilita, .F. desabilita. Ausente assume .T. - o
1734:     *   estado natural de uma tela de relatorio eh "filtros liberados".
1735:     *   O default depende de PCOUNT(), nao de VARTYPE: parametro LOGICO omitido
1736:     *   chega ao metodo como .F. (e nao como "U"), entao VARTYPE(par) = "L"
1737:     *   tambem no caso ausente - medido em 2026-12-15 com o probe
1738:     *   automation\InstantiateCheckM3sF8.prg, onde HabilitarCampos() sem
1739:     *   argumento DESABILITAVA os 11 campos em vez de habilitar.
1740:     *   O botao cmd_4c_ImpModP3 NAO entra nesta lista: ele eh icone-only
1741:     *   (Caption = "" no legado) e CommandButton icone-only com Enabled = .F.
1742:     *   deixa de desenhar o icone, virando um retangulo vazio na tela.
1743:     *--------------------------------------------------------------------------
1744:     PROCEDURE HabilitarCampos(par_lHabilitar)
1745:         LOCAL loc_lHab, loc_oPagina
1746:         loc_lHab = .T.
1747:         IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
1748:             loc_lHab = par_lHabilitar
1749:         ENDIF
1750: 
1751:         IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
1752:             RETURN
1753:         ENDIF
1754:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1755:         IF VARTYPE(loc_oPagina) != "O"
1756:             RETURN
1757:         ENDIF
1758: 
1759:         IF VARTYPE(loc_oPagina.cnt_4c_MatInicial) = "O"
1760:             loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Enabled  = loc_lHab
1761:             loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto.Enabled = loc_lHab
1762:         ENDIF
1763:         IF VARTYPE(loc_oPagina.cnt_4c_MatFinal) = "O"
1764:             loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto.Enabled  = loc_lHab
1765:             loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto.Enabled = loc_lHab
1766:         ENDIF
1767:         IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
1768:             loc_oPagina.txt_4c__Cd_GrEstoque.Enabled = loc_lHab
1769:         ENDIF
1770:         IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
1771:             loc_oPagina.txt_4c__Ds_GrEstoque.Enabled = loc_lHab
1772:         ENDIF
1773:         IF VARTYPE(loc_oPagina.txt_4c__cd_estoque) = "O"
1774:             loc_oPagina.txt_4c__cd_estoque.Enabled = loc_lHab
1775:         ENDIF
1776:         IF VARTYPE(loc_oPagina.txt_4c__ds_estoque) = "O"
1777:             loc_oPagina.txt_4c__ds_estoque.Enabled = loc_lHab
1778:         ENDIF
1779:         IF VARTYPE(loc_oPagina.cnt_4c_DataInicial) = "O"
1780:             loc_oPagina.cnt_4c_DataInicial.txt_4c_Data.Enabled = loc_lHab
1781:         ENDIF
1782:         IF VARTYPE(loc_oPagina.cnt_4c_DataFinal) = "O"
1783:             loc_oPagina.cnt_4c_DataFinal.txt_4c_Data.Enabled = loc_lHab
1784:         ENDIF
1785:         IF VARTYPE(loc_oPagina.cnt_4c_Ficha) = "O"
1786:             loc_oPagina.cnt_4c_Ficha.txt_4c_Ficha.Enabled = loc_lHab
1787:         ENDIF
1788:     ENDPROC
1789: 
1790:     *--------------------------------------------------------------------------
1791:     * CarregarLista - Equivalente REPORT da recarga da grade de Lista
1792:     *   O sigrem3s.SCX nao tem grade nenhuma (frmrelatorio eh FLAT, pagina
1793:     *   unica de filtros): o que existe para "recarregar" eh a propria pagina
1794:     *   de filtros, que volta a ser a pagina ativa e eh repintada.
1795:     *   Retorno: .T. quando a pagina de filtros foi alcancada.
1796:     *--------------------------------------------------------------------------
1797:     PROCEDURE CarregarLista()
1798:         LOCAL loc_lSucesso
1799:         loc_lSucesso = .F.
1800:         IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
1801:             THIS.pgf_4c_Paginas.Visible    = .T.
1802:             THIS.pgf_4c_Paginas.ActivePage = 1
1803:             IF VARTYPE(THIS.pgf_4c_Paginas.Page1) = "O"
1804:                 THIS.pgf_4c_Paginas.Page1.Refresh()
1805:                 loc_lSucesso = .T.
1806:             ENDIF
1807:         ENDIF
1808:         RETURN loc_lSucesso
1809:     ENDPROC
1810: 
1811:     *--------------------------------------------------------------------------
1812:     * AjustarBotoesPorModo - Repoe o estado dos botoes do cmg_4c_Botoes
1813:     *   Form REPORT nao tem modo CRUD: Visualizar/Imprimir/Encerrar ficam
1814:     *   SEMPRE habilitados. O Buttons(3) (DocExcel / Arquivos Email) permanece
1815:     *   Enabled = .F. / Visible = .F. porque eh assim que o legado entrega
1816:     *   este relatorio (lacexcel = .F. no sigrem3s.SCX) - reabilita-lo aqui
1817:     *   exporia na tela um botao que o usuario nunca teve (PILAR 1).
1818:     *--------------------------------------------------------------------------
1819:     PROCEDURE AjustarBotoesPorModo()
1820:         IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
1821:             THIS.cmg_4c_Botoes.Enabled            = .T.
1822:             THIS.cmg_4c_Botoes.Buttons(1).Enabled = .T.
1823:             THIS.cmg_4c_Botoes.Buttons(2).Enabled = .T.
1824:             THIS.cmg_4c_Botoes.Buttons(3).Enabled = .F.
1825:             THIS.cmg_4c_Botoes.Buttons(3).Visible = .F.
1826:             THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
1827:         ENDIF
1828:     ENDPROC
1829: 
1830:     *--------------------------------------------------------------------------
1831:     * FormParaBO - Transferencia Form -> BO (funil unico)
1832:     *   Delega para FormParaRelatorio(), que eh quem copia os ONZE filtros da
1833:     *   tela para as propriedades this_* do sigrem3sBO. FONTE UNICA de
1834:     *   proposito: duplicar o mapeamento aqui faria as duas copias divergirem
1835:     *   em silencio no primeiro filtro novo.
1836:     *--------------------------------------------------------------------------
1837:     PROTECTED PROCEDURE FormParaBO()
1838:         THIS.FormParaRelatorio()
1839:     ENDPROC
1840: 
1841:     *--------------------------------------------------------------------------
1842:     * BOParaForm - Transferencia BO -> Form (inverso de FormParaRelatorio)
1843:     *   Devolve para a tela os ONZE filtros guardados no sigrem3sBO - TODAS as
1844:     *   propriedades de filtro do BO, na mesma ordem de FormParaRelatorio:
1845:     *     this_cProdutoInicial / this_cDsProdutoInicial -> cnt_4c_MatInicial
1846:     *     this_cProdutoFinal   / this_cDsProdutoFinal   -> cnt_4c_MatFinal
1847:     *     this_dDataInicial    / this_dDataFinal        -> cnt_4c_Data*
1848:     *     this_cCdGrEstoque    / this_cDsGrEstoque      -> txt_4c__*_GrEstoque
1849:     *     this_cCdEstoque      / this_cDsEstoque        -> txt_4c__*_estoque
1850:     *     this_nFicha                                   -> cnt_4c_Ficha
1851:     *   Datas vazias no BO voltam vazias para a tela (mesmo motivo de
1852:     *   LimparCampos: o legado nao pre-preenche periodo); ConverterParaData
1853:     *   normaliza DATE/DATETIME porque o TextBox nasce com {} (DATE) e a
1854:     *   property pode ter recebido DATETIME de coluna do SQL Server.
1855:     *   As propriedades this_cGrupoEstPadrao / this_cContaEstPadrao NAO entram:
1856:     *   sao o fallback de SigCdPam que o BO aplica internamente quando o
1857:     *   usuario deixa Grupo/Conta em branco, e nao campos da tela - escreve-las
1858:     *   nos TextBox faria o filtro padrao virar filtro digitado.
1859:     *--------------------------------------------------------------------------
1860:     PROTECTED PROCEDURE BOParaForm()
1861:         LOCAL loc_oPagina
1862:         IF VARTYPE(THIS.this_oRelatorio) != "O" OR VARTYPE(THIS.pgf_4c_Paginas) != "O"
1863:             RETURN
1864:         ENDIF
1865:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1866:         IF VARTYPE(loc_oPagina) != "O"
1867:             RETURN
1868:         ENDIF
1869: 
1870:         WITH THIS.this_oRelatorio
1871:             IF VARTYPE(loc_oPagina.cnt_4c_MatInicial) = "O"
1872:                 loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Value  = .this_cProdutoInicial
1873:                 loc_oPagina.cnt_4c_MatInicial.txt_4c_Dproduto.Value = .this_cDsProdutoInicial
1874:             ENDIF
1875:             IF VARTYPE(loc_oPagina.cnt_4c_MatFinal) = "O"
1876:                 loc_oPagina.cnt_4c_MatFinal.txt_4c_Produto.Value  = .this_cProdutoFinal
1877:                 loc_oPagina.cnt_4c_MatFinal.txt_4c_Dproduto.Value = .this_cDsProdutoFinal
1878:             ENDIF
1879:             IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
1880:                 loc_oPagina.txt_4c__Cd_GrEstoque.Value = .this_cCdGrEstoque
1881:             ENDIF
1882:             IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
1883:                 loc_oPagina.txt_4c__Ds_GrEstoque.Value = .this_cDsGrEstoque
1884:             ENDIF
1885:             IF VARTYPE(loc_oPagina.txt_4c__cd_estoque) = "O"
1886:                 loc_oPagina.txt_4c__cd_estoque.Value = .this_cCdEstoque
1887:             ENDIF
1888:             IF VARTYPE(loc_oPagina.txt_4c__ds_estoque) = "O"
1889:                 loc_oPagina.txt_4c__ds_estoque.Value = .this_cDsEstoque
1890:             ENDIF
1891:             IF VARTYPE(loc_oPagina.cnt_4c_DataInicial) = "O"
1892:                 loc_oPagina.cnt_4c_DataInicial.txt_4c_Data.Value = ;
1893:                     IIF(EMPTY(.this_dDataInicial), {}, ConverterParaData(.this_dDataInicial))
1894:             ENDIF
1895:             IF VARTYPE(loc_oPagina.cnt_4c_DataFinal) = "O"
1896:                 loc_oPagina.cnt_4c_DataFinal.txt_4c_Data.Value = ;
1897:                     IIF(EMPTY(.this_dDataFinal), {}, ConverterParaData(.this_dDataFinal))
1898:             ENDIF
1899:             IF VARTYPE(loc_oPagina.cnt_4c_Ficha) = "O"
1900:                 loc_oPagina.cnt_4c_Ficha.txt_4c_Ficha.Value = ;
1901:                     IIF(VARTYPE(.this_nFicha) = "N", .this_nFicha, 0)
1902:             ENDIF
1903:         ENDWITH
1904: 
1905:         loc_oPagina.Refresh()
1906:     ENDPROC
1907: 
1908:     *--------------------------------------------------------------------------
1909:     * BtnBuscarClick - Equivalente REPORT do "Buscar" do padrao CRUD
1910:     *   Em tela de relatorio o resultado de uma busca eh o proprio relatorio na
1911:     *   tela: funil unico para BtnVisualizarClick (preview), que ja faz
1912:     *   FormParaRelatorio + Visualizar + reporte da mensagem do BO.
1913:     *--------------------------------------------------------------------------
1914:     PROCEDURE BtnBuscarClick()
1915:         THIS.BtnVisualizarClick()
1916:     ENDPROC
1917: 
1918:     *--------------------------------------------------------------------------
1919:     * BtnSalvarClick - Equivalente REPORT do "Salvar" do padrao CRUD
1920:     *   Relatorio nao grava registro nenhum; o que o usuario leva do
1921:     *   processamento eh a impressao. Funil unico para BtnImprimirClick, que
1922:     *   abre o dialogo de impressora (TO PRINTER PROMPT), exatamente como o
1923:     *   PROCEDURE impressao do legado.
1924:     *--------------------------------------------------------------------------
1925:     PROCEDURE BtnSalvarClick()
1926:         THIS.BtnImprimirClick()
1927:     ENDPROC
1928: 
1929:     *--------------------------------------------------------------------------
1930:     * BtnCancelarClick - Equivalente REPORT do "Cancelar" do padrao CRUD
1931:     *   Descartar a edicao de uma tela de filtros eh devolver os filtros ao
1932:     *   estado inicial e repor o foco no primeiro campo (Produto Inicial, que
1933:     *   eh o TabIndex 1 do bloco de filtros do legado).
1934:     *   NAO fecha a tela: quem encerra eh o Buttons(4) / ESC
1935:     *   (BtnEncerrarClick), igual ao legado.
1936:     *--------------------------------------------------------------------------
1937:     PROCEDURE BtnCancelarClick()
1938:         LOCAL loc_oPagina
1939:         THIS.LimparCampos()
1940:         IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
1941:             loc_oPagina = THIS.pgf_4c_Paginas.Page1
1942:             IF VARTYPE(loc_oPagina) = "O"
1943:                 IF VARTYPE(loc_oPagina.cnt_4c_MatInicial) = "O"
1944:                     IF loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Enabled AND ;
1945:                        loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.Visible
1946:                         loc_oPagina.cnt_4c_MatInicial.txt_4c_Produto.SetFocus()
1947:                     ENDIF
1948:                 ENDIF
1949:             ENDIF
1950:         ENDIF
1951:     ENDPROC
1952: 
1953:     *--------------------------------------------------------------------------
1954:     * Destroy - Libera BO de relatorio
1955:     *--------------------------------------------------------------------------
1956:     PROCEDURE Destroy()
1957:         IF VARTYPE(THIS.this_oRelatorio) = "O"
1958:             THIS.this_oRelatorio = .NULL.
1959:         ENDIF
1960:         DODEFAULT()
1961:     ENDPROC
1962: 
1963: ENDDEFINE


### BO (C:\4c\projeto\app\classes\sigrem3sBO.prg):
*==============================================================================
* SIGREM3SBO.PRG
* Business Object para Impressao da Ficha Modelo 3 (RCPE)
*
* Herda de: RelatorioBase
* Form: Formsigrem3s.prg
* Relatorio original: sigrem3s.SCX / SigReM3s.FRX
*==============================================================================

DEFINE CLASS sigrem3sBO AS RelatorioBase

    *-- Identificacao do relatorio
    this_cArquivoRelatorio   = "SigReM3s"
    this_cTituloRelatorio    = ""

    *-- Filtros de parametro do formulario (SIGREM3S.MatInicial / MatFinal)
    this_cProdutoInicial     = ""
    this_cDsProdutoInicial   = ""
    this_cProdutoFinal       = ""
    this_cDsProdutoFinal     = ""

    *-- Filtros de parametro do formulario (SIGREM3S.DataInicial / DataFinal)
    this_dDataInicial        = {}
    this_dDataFinal          = {}

    *-- Filtros de parametro do formulario (SIGREM3S.get_Cd_GrEstoque / get_Ds_GrEstoque)
    this_cCdGrEstoque        = ""
    this_cDsGrEstoque        = ""

    *-- Filtros de parametro do formulario (SIGREM3S.get_cd_estoque / get_ds_estoque)
    this_cCdEstoque          = ""
    this_cDsEstoque          = ""

    *-- Filtro de parametro do formulario (SIGREM3S.Ficha.Get_Ficha)
    this_nFicha              = 0

    *-- Estado / controle - carregado de SigCdPam no Init, usado como fallback
    *-- quando this_cCdGrEstoque/this_cCdEstoque nao sao informados pelo usuario
    this_cGrupoEstPadrao     = ""
    this_cContaEstPadrao     = ""

    *-- Cursor principal gerado por PrepararDados - mesmo nome do legado
    *-- (TmpRelat), porque SigReM3s.FRX consome essas colunas diretamente
    this_cCursorDados        = "TmpRelat"

    *--------------------------------------------------------------------------
    * Init - Carrega GrupoEsts/ContaEsts de SigCdPam (fallback de filtro)
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_nResult, loc_oErro

        THIS.this_cTabela          = ""
        THIS.this_cCampoChave      = ""
        THIS.this_cTituloRelatorio = "Impress" + CHR(227) + "o da Ficha Modelo 3"

        TRY
            IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT TOP 1 grupoests, contaests FROM SigCdPam", ;
                    "cursor_4c_Sigrem3sPam")

                IF loc_nResult > 0
                    SELECT cursor_4c_Sigrem3sPam
                    IF !EOF()
                        THIS.this_cGrupoEstPadrao = ALLTRIM(grupoests)
                        THIS.this_cContaEstPadrao = ALLTRIM(contaests)
                    ENDIF
                    USE IN cursor_4c_Sigrem3sPam
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            *-- Falha ao buscar o parametro padrao nao e fatal: o filtro informado
            *-- pelo usuario (this_cCdGrEstoque/this_cCdEstoque) continua valendo
            MsgErro(loc_oErro.Message, "sigrem3sBO.Init")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Equivalente ao PROCEDURE processamento do legado.
    * Monta o cursor TmpRelat (mesmo nome/estrutura do legado, consumido
    * diretamente pelo SigReM3s.FRX) com o historico de movimentacao
    * (SigMvHst) do produto, encadeando Nota Fiscal/CFOP/IPI por operacao.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION PrepararDados()
        LOCAL loc_lSucesso, loc_cProdI, loc_cProdF, loc_dDataI, loc_dDataF
        LOCAL loc_cGrupo, loc_cConta, loc_nFicha, loc_cEmpresa, loc_cChave
        LOCAL loc_cSQL, loc_nResultado, loc_oBarra
        LOCAL loc_cCFis, loc_cSerie, loc_cEspecie, loc_cNota, loc_cEdn
        LOCAL loc_nTotal, loc_nTotCi, loc_nIpi, loc_nDig, loc_nNdp
        LOCAL loc_tLimiteAnt, loc_tDatFim

        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        loc_cProdI  = THIS.this_cProdutoInicial
        loc_cProdF  = THIS.this_cProdutoFinal
        loc_dDataI  = THIS.this_dDataInicial
        loc_dDataF  = THIS.this_dDataFinal
        loc_cGrupo  = THIS.this_cCdGrEstoque
        loc_cConta  = THIS.this_cCdEstoque
        loc_nFicha  = THIS.this_nFicha
        loc_cEmpresa = PADR(ALLTRIM(go_4c_Sistema.cCodEmpresa), 3)

        IF EMPTY(loc_dDataI) OR EMPTY(loc_dDataF)
            THIS.this_cMensagemErro = "Informe o per" + CHR(237) + "odo (Data Inicial e Data Final)."
            RETURN .F.
        ENDIF

        *-- Dados da empresa (cursor "SigCdEmp" - mesmo alias que o legado usa
        *-- e que o FRX consulta diretamente no cabecalho: Cgcs/Faxs/RazSocs/Tel1s)
        IF USED("SigCdEmp")
            USE IN SigCdEmp
        ENDIF
        loc_cSQL = "SELECT Cemps, Cgcs, Faxs, RazSocs, Tel1s FROM SigCdEmp" + ;
            " WHERE Cemps = " + EscaparSQL(loc_cEmpresa)
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "SigCdEmp")
        IF loc_nResultado < 0
            THIS.this_cMensagemErro = "Erro ao carregar dados da empresa."
            RETURN .F.
        ENDIF

        *-- Cursor principal - mesma estrutura/indice do legado (TmpRelat)
        IF USED("TmpRelat")
            USE IN TmpRelat
        ENDIF
        CREATE CURSOR TmpRelat (Ordem N(1), Cpros C(14), Dpros C(40), Datas D, Observa C(50), ;
            Qtds N(12,3), Opers C(1), SQtds N(12,3), Notas C(6), CFis C(5), ;
            Series C(3), Valor N(14,6), CUnis C(3), Ficha N(6), Ipi N(12,2), ;
            Especie C(6), Prod C(2), ImpFicha L, Quebra C(6), Peso N(12,2))
        SELECT TmpRelat
        INDEX ON Cpros + STR(Ordem, 1) + DTOS(Datas) TAG Ordem

        *-- Chave de busca (Empresa+Grupo+Conta) - cai no padrao do SigCdPam
        *-- quando Grupo/Conta nao sao informados pelo usuario (fallback do Init)
        IF !EMPTY(loc_cGrupo + loc_cConta)
            loc_cChave = loc_cEmpresa + PADR(loc_cGrupo, 10) + PADR(loc_cConta, 10)
        ELSE
            loc_cChave = loc_cEmpresa + PADR(THIS.this_cGrupoEstPadrao, 10) + ;
                PADR(THIS.this_cContaEstPadrao, 10)
        ENDIF

        *-- Produtos da faixa informada
        IF USED("crSigCdPro")
            USE IN crSigCdPro
        ENDIF
        loc_cSQL = "SELECT CPros, DPros, CUnis, ClFiscals, AliqIpis FROM SigCdPro" + ;
            " WHERE CPros BETWEEN " + EscaparSQL(loc_cProdI) + ;
            " AND " + EscaparSQL(loc_cProdF) + ;
            " ORDER BY CPros"
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdPro")
        IF loc_nResultado < 1
            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdPro)")
            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdPro)"
            RETURN .F.
        ENDIF

        SELECT crSigCdPro
        loc_oBarra = CREATEOBJECT("fwprogressbar", "Processando Dados do Cursor...", RECCOUNT())
        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Show()
        ENDIF

        SCAN
            IF VARTYPE(loc_oBarra) = "O"
                loc_oBarra.Update(.T.)
            ENDIF

            *-- 1) Saldo de transporte - ultimo registro ANTES do periodo
            loc_tLimiteAnt = DATETIME(YEAR(loc_dDataI - 1), MONTH(loc_dDataI - 1), ;
                DAY(loc_dDataI - 1), 23, 59, 59)

            IF USED("crSigMvHst")
                USE IN crSigMvHst
            ENDIF
            loc_cSQL = "SELECT TOP 1 EmpGruEsts, Cpros, cIdChaves, Sqtds FROM SigMvHst" + ;
                " WHERE EmpGruEsts = " + EscaparSQL(loc_cChave) + ;
                " AND CPros = " + EscaparSQL(crSigCdPro.CPros) + ;
                " AND Datas < " + FormatarDataSQL(loc_tLimiteAnt) + ;
                " ORDER BY EmpGruEsts ASC, Cpros ASC, cIdChaves DESC"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvHst")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvHst)")
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvHst)"
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                RETURN .F.
            ENDIF

            SELECT crSigMvHst
            GO TOP
            IF !EOF("crSigMvHst")
                INSERT INTO TmpRelat (Ordem, Cpros, DPros, Datas, SQtds, Observa, Cunis, Ficha, ImpFicha) ;
                    VALUES (1, crSigMvHst.Cpros, crSigCdPro.DPros, loc_dDataI - 1, crSigMvHst.SQtds, ;
                        "Saldo de Transporte", crSigCdPro.Cunis, loc_nFicha, .F.)
            ENDIF

            *-- 2) Movimentos DENTRO do periodo
            loc_tDatFim = DATETIME(YEAR(loc_dDataF), MONTH(loc_dDataF), DAY(loc_dDataF), 23, 59, 59)

            IF USED("crSigMvHst")
                USE IN crSigMvHst
            ENDIF
            loc_cSQL = "SELECT EmpGruEsts, Cpros, cIdChaves, EmpOs, Dopes, Numes," + ;
                " UnitMeds, Qtds, Units, MoedMeds, Datas, Opers, SQtds FROM SigMvHst" + ;
                " WHERE EmpGruEsts = " + EscaparSQL(loc_cChave) + ;
                " AND CPros = " + EscaparSQL(crSigCdPro.CPros) + ;
                " AND Datas BETWEEN " + FormatarDataSQL(loc_dDataI) + ;
                " AND " + FormatarDataSQL(loc_tDatFim) + ;
                " ORDER BY EmpGruEsts, Cpros, cIdChaves"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvHst")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvHst)")
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvHst)"
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                RETURN .F.
            ENDIF

            SELECT crSigMvHst
            SCAN
                loc_cCFis    = ""
                loc_cSerie   = ""
                loc_cEspecie = ""
                loc_cNota    = ""

                *-- Documento (EmpOs+Dopes+Numes) que originou o movimento
                loc_cEdn = PADR(crSigMvHst.EmpOs, 3) + PADR(crSigMvHst.Dopes, 20) + STR(crSigMvHst.Numes, 6)

                IF USED("crSigMvCab")
                    USE IN crSigMvCab
                ENDIF
                loc_cSQL = "SELECT Emps, Dopes, Numes, Notas FROM SigMvCab" + ;
                    " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvCab")
                IF loc_nResultado < 0
                    MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvCab)")
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvCab)"
                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Release()
                    ENDIF
                    RETURN .F.
                ENDIF

                SELECT crSigMvCab
                GO TOP
                IF !EOF("crSigMvCab")
                    IF !EMPTY(crSigMvCab.Notas)
                        loc_cNota = crSigMvCab.Notas
                    ELSE
                        *-- Operacao com subnivel: busca a Nota Fiscal do subnivel
                        loc_cEdn = PADR(crSigMvCab.Emps, 3) + PADR(crSigMvCab.Dopes, 20) + STR(crSigMvCab.Numes, 6)

                        IF USED("crSigMvPec")
                            USE IN crSigMvPec
                        ENDIF
                        loc_cSQL = "SELECT Codigos, Numes FROM SigMvPec" + ;
                            " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvPec")
                        IF loc_nResultado < 0
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvPec)")
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvPec)"
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Release()
                            ENDIF
                            RETURN .F.
                        ENDIF

                        loc_nNdp = INT(VAL(SUBSTR(crSigMvPec.Codigos, 1, 4)))

                        IF USED("crSigCdOpe")
                            USE IN crSigCdOpe
                        ENDIF
                        loc_cSQL = "SELECT Dopes FROM SigCdOpe WHERE NDopes = " + FormatarNumeroSQL(loc_nNdp, 0)
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdOpe")
                        IF loc_nResultado < 0
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdOpe)")
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdOpe)"
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Release()
                            ENDIF
                            RETURN .F.
                        ENDIF

                        loc_cEdn = PADR(crSigMvCab.Emps, 3) + PADR(crSigCdOpe.Dopes, 20) + ;
                            STR(VAL(SUBSTR(STR(crSigMvPec.Numes, 10), 5)), 6)

                        IF USED("crSigMvCab")
                            USE IN crSigMvCab
                        ENDIF
                        loc_cSQL = "SELECT Emps, Dopes, Numes, Notas FROM SigMvCab" + ;
                            " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvCab")
                        IF loc_nResultado < 0
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvCab)")
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvCab)"
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Release()
                            ENDIF
                            RETURN .F.
                        ENDIF

                        loc_cNota = crSigMvCab.Notas
                    ENDIF
                ENDIF

                IF !EMPTY(loc_cNota)
                    loc_cEdn = PADR(crSigMvCab.Emps, 3) + PADR(crSigMvCab.Dopes, 20) + STR(crSigMvCab.Numes, 6)

                    IF USED("crSigMvNfi")
                        USE IN crSigMvNfi
                    ENDIF
                    loc_cSQL = "SELECT Cfis, Series, EspecieNfs FROM SigMvNfi" + ;
                        " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvNfi")
                    IF loc_nResultado < 0
                        MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvNfi)")
                        THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvNfi)"
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Release()
                        ENDIF
                        RETURN .F.
                    ENDIF

                    SELECT crSigMvNfi
                    IF !EOF("crSigMvNfi")
                        loc_cCFis    = crSigMvNfi.CFis
                        loc_cSerie   = crSigMvNfi.Series
                        loc_cEspecie = crSigMvNfi.EspecieNfs
                    ENDIF
                ELSE
                    IF USED("crSigCdOpe")
                        USE IN crSigCdOpe
                    ENDIF
                    loc_cSQL = "SELECT Dopes, Abrevs FROM SigCdOpe WHERE Dopes = " + ;
                        EscaparSQL(crSigMvHst.Dopes)
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdOpe")
                    IF loc_nResultado < 0
                        MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdOpe)")
                        THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdOpe)"
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Release()
                        ENDIF
                        RETURN .F.
                    ENDIF

                    SELECT crSigCdOpe
                    IF !EOF("crSigCdOpe")
                        loc_cCFis    = ""
                        loc_cSerie   = ""
                        loc_cEspecie = crSigCdOpe.Abrevs
                        loc_cNota    = STR(crSigMvCab.Numes, 6)
                    ELSE
                        loc_cCFis    = ""
                        loc_cSerie   = ""
                        loc_cEspecie = SUBSTR(crSigMvHst.Dopes, 1, 2)
                        loc_cNota    = STR(crSigMvHst.Numes, 6)
                    ENDIF
                ENDIF

                loc_nTotal = crSigMvHst.UnitMeds * crSigMvHst.Qtds
                loc_nTotCi = crSigMvHst.Units * crSigMvHst.Qtds
                loc_nTotal = loc_nTotal * THIS.CarregarCambio(crSigMvHst.MoedMeds, crSigMvHst.Datas)
                loc_nIpi   = 0

                IF USED("crSigCdCfo")
                    USE IN crSigCdCfo
                ENDIF
                loc_cSQL = "SELECT Codigos, Ipis, Ndigitos FROM SigCdCfo WHERE Codigos = " + ;
                    EscaparSQL(loc_cCFis)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdCfo")
                IF loc_nResultado < 0
                    MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdCfo)")
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdCfo)"
                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Release()
                    ENDIF
                    RETURN .F.
                ENDIF

                SELECT crSigCdCfo
                IF !EOF("crSigCdCfo") AND crSigCdCfo.Ipis == "S"
                    IF USED("crSigCdClf")
                        USE IN crSigCdClf
                    ENDIF
                    loc_cSQL = "SELECT Codigos, AIpis FROM SigCdClf WHERE Codigos = " + ;
                        EscaparSQL(crSigCdPro.ClFiscals)
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdClf")
                    IF loc_nResultado < 0
                        MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdClf)")
                        THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdClf)"
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Release()
                        ENDIF
                        RETURN .F.
                    ENDIF

                    SELECT crSigCdClf
                    IF !EOF("crSigCdClf")
                        loc_nIpi = loc_nTotCi * IIF(crSigCdPro.AliqIpis > 0, crSigCdPro.AliqIpis, crSigCdClf.AIpis) / 100
                    ENDIF
                ENDIF
                loc_nDig = crSigCdCfo.Ndigitos

                INSERT INTO TmpRelat (Ordem, Cpros, DPros, Datas, Qtds, Opers, SQtds, Notas, CFis, ;
                        Series, Valor, CUnis, Ficha, IPI, ImpFicha, Especie) ;
                    VALUES (2, crSigMvHst.Cpros, crSigCdPro.DPros, crSigMvHst.Datas, crSigMvHst.Qtds, ;
                        crSigMvHst.Opers, crSigMvHst.SQtds, loc_cNota, ;
                        LEFT(loc_cCFis, IIF(loc_nDig < 5, 5, loc_nDig)), loc_cSerie, ;
                        loc_nTotal, crSigCdPro.CUnis, loc_nFicha, loc_nIpi, .F., loc_cEspecie)

                SELECT crSigMvHst
            ENDSCAN

            SELECT crSigCdPro
        ENDSCAN

        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Complete(.T.)
            loc_oBarra.Release()
        ENDIF

        SELECT TmpRelat
        GO TOP

        *-- Cursor-empty guard (Pattern #167 auto): sem esse guard, loc_lSucesso=.T.
        *   com TmpRelat vazio faria REPORT FORM renderizar preview branco
        *   sem mensagem para o usuario (BtnVisualizarClick espera .F.+MsgErro).
        IF RECCOUNT("TmpRelat") = 0
            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
            loc_lSucesso = .F.
        ELSE
            loc_lSucesso = .T.
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * CarregarCambio - Retorna cotacao da moeda na data informada.
    * Equivalente a fBuscarCotacao(moeda, data, poDataMgr) do legado (nao
    * portado). Usa cursores crSigCdCot + crSigCdMoe, carregados sob demanda.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarCambio(par_cMoeda, par_dData)
        LOCAL loc_nCotacao, loc_cMoeda, loc_dData, loc_cSQL, loc_nResultado, loc_oErro
        loc_nCotacao = 0
        loc_cMoeda   = ALLTRIM(par_cMoeda)
        loc_dData    = IIF(EMPTY(par_dData), DATE(), par_dData)

        IF EMPTY(loc_cMoeda)
            RETURN 1
        ENDIF

        TRY
            IF !USED("crSigCdMoe")
                loc_cSQL = "SELECT CMoes, Cotas FROM SigCdMoe"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdMoe")
                IF loc_nResultado > 0
                    SELECT crSigCdMoe
                    INDEX ON CMoes TAG CMoes
                ENDIF
            ENDIF

            IF !USED("crSigCdCot")
                loc_cSQL = "SELECT CMoes, Datas, Valos FROM SigCdCot"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdCot")
                IF loc_nResultado > 0
                    SELECT crSigCdCot
                    INDEX ON CMoes + DTOS(Datas) TAG CMoeData
                ENDIF
            ENDIF

            IF USED("crSigCdMoe")
                SELECT crSigCdMoe
                SET ORDER TO CMoes
                IF SEEK(loc_cMoeda) AND crSigCdMoe.Cotas <> 0
                    IF USED("crSigCdCot")
                        SELECT crSigCdCot
                        SET ORDER TO CMoeData DESCENDING
                        SET NEAR ON
                        SEEK loc_cMoeda + DTOS(loc_dData)
                        SET NEAR OFF
                        IF !EOF() AND ALLTRIM(crSigCdCot.CMoes) = loc_cMoeda
                            loc_nCotacao = crSigCdCot.Valos
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            SET NEAR OFF
        ENDTRY

        RETURN IIF(loc_nCotacao = 0, 1, loc_nCotacao)
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela
    *--------------------------------------------------------------------------
    FUNCTION Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PREVIEW")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio com dialogo de selecao de impressora
    *--------------------------------------------------------------------------
    FUNCTION Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER_PROMPT")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio para arquivo ASCII (.xls)
    * Nota: o legado mantem este botao (DocExcel) Enabled=.F./Visible=.F. no
    * SigReM3s.SCX - o metodo existe por completude/consistencia com o
    * restante dos BOs REPORT, mas nao e exposto na tela (fidelidade PILAR 1).
    *--------------------------------------------------------------------------
    FUNCTION GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "SigReM3s_" + ;
                        STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                    THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "ASCII", loc_cArquivo)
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
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a mensagem do ultimo erro ocorrido
    *--------------------------------------------------------------------------
    FUNCTION ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDFUNC

    *--------------------------------------------------------------------------
    * Destroy - Fecha todos os cursores abertos pelo relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_aCursores, loc_nI
        loc_aCursores = "SigCdEmp,TmpRelat,crSigCdPro,crSigMvHst,crSigMvCab," + ;
            "crSigMvPec,crSigCdOpe,crSigMvNfi,crSigCdCfo,crSigCdClf," + ;
            "crSigCdCot,crSigCdMoe"
        FOR loc_nI = 1 TO GETWORDCOUNT(loc_aCursores, ",")
            IF USED(GETWORDNUM(loc_aCursores, loc_nI, ","))
                USE IN (GETWORDNUM(loc_aCursores, loc_nI, ","))
            ENDIF
        ENDFOR
        DODEFAULT()
    ENDPROC


    *--------------------------------------------------------------------------
    * Visualizar - Exibe relatorio em preview na tela (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        PREVIEW NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime relatorio com dialogo de impressora (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO PRINTER PROMPT NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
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
                    loc_cArquivo = SYS(5) + CURDIR() + "sigrem3s_" + ;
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

