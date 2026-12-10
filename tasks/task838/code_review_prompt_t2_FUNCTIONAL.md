# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (19)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_CABECALHO. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [GRID-SQLEXEC] SQLEXEC grava direto no cursor 'cursor_4c_Gerada' que eh RecordSource de um Grid. Isso DESTROI as colunas do Grid! SOLUCAO: SQLEXEC em cursor temporario (ex: 'cursor_4c_GeradaTemp'), depois ZAP + APPEND FROM DBF() no cursor original.
- [GRID-HEADER] Header Caption 'Atendimento' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Abertura' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Cpf' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Nome' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Depto.' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Classificação' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Op' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Prio.' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Ult. Atend.' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [LAYOUT-POSITION] Controle 'Label3' (parent: SIGATSAC.Pagina.Lista): Left original=641 vs migrado 'lbl_4c_Label3' Left=241 (diff=400px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label2' (parent: SIGATSAC.Pagina.Lista): Left original=630 vs migrado 'lbl_4c_Label2' Left=227 (diff=403px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGATSAC.Pagina.Lista): Top original=167 vs migrado 'lbl_4c_Label15' Top=92 (diff=75px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGATSAC.Pagina.Lista): Left original=35 vs migrado 'lbl_4c_Label15' Left=378 (diff=343px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGATSAC.Pagina.Dados.Pageframe1.pagSolucoes): Top original=196 vs migrado 'lbl_4c_Label15' Top=92 (diff=104px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGATSAC.Pagina.Dados.Pageframe1.pagSolucoes): Left original=8 vs migrado 'lbl_4c_Label15' Left=378 (diff=370px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'btnCEncerra' (parent: SIGATSAC.Pagina.Dados.Pageframe1.pagSolucoes): Top original=218 vs migrado 'cmd_4c_BtnCEncerra' Top=414 (diff=196px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'btnCEncerra' (parent: SIGATSAC.Pagina.Dados.Pageframe1.pagSolucoes): Left original=869 vs migrado 'cmd_4c_BtnCEncerra' Left=355 (diff=514px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\cadastros\Formsigatsac.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (3598 linhas total):

*-- Linhas 38 a 188:
38:     *-- Guarda de LostFocus (regra #47): so reabre o lookup quando o valor
39:     *-- do campo mudou desde a ultima validacao (no legado, Valid so dispara
40:     *-- com o valor alterado; LostFocus dispara sempre que o foco sai)
41:     this_cUltimoValidarCodCliValidado      = ""
42:     this_cUltimoValidarNomCliValidado      = ""
43:     this_cUltimoValidarCpfClienteValidado  = ""
44:     this_cUltimoValidarClassValidado       = ""
45:     this_cUltimoValidarSubClassValidado    = ""
46:     this_cUltimoValidarCodDepValidado      = ""
47:     this_cUltimoValidarDesDepValidado      = ""
48:     this_cUltimoValidarSubClassEValidado   = ""
49:     this_cUltimoValidarSubClassSValidado   = ""
50:     this_cUltimoValidarDopesValidado       = ""
51:     this_cUltimoValidarNumesValidado       = ""
52: 
53:     *==========================================================================
54:     * Init - REGRA CRITICA: Apenas RETURN DODEFAULT()
55:     * FormBase.Init() ja chama InicializarForm() - NAO duplicar!
56:     *==========================================================================
57:     PROCEDURE Init()
58:         RETURN DODEFAULT()
59:     ENDPROC
60: 
61:     *==========================================================================
62:     * InicializarForm - Configura estrutura completa
63:     * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
64:     *==========================================================================
65:     PROTECTED PROCEDURE InicializarForm()
66:         LOCAL loc_lSucesso
67:         loc_lSucesso = .F.
68: 
69:         TRY
70:             THIS.this_oBusinessObject = CREATEOBJECT("sigatsacBO")
71: 
72:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
73:                 MostrarErro("Erro ao criar sigatsacBO" + CHR(13) + ;
74:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
75:                     "Formsigatsac.InicializarForm")
76:             ELSE
77:                 THIS.ConfigurarPageFrame()
78: 
79:                 WITH THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho
80:                     .lbl_4c_Sombra.Caption = THIS.Caption
81:                     .lbl_4c_Titulo.Caption = THIS.Caption
82:                 ENDWITH
83: 
84:                 THIS.pgf_4c_Paginas.Visible    = .T.
85:                 THIS.pgf_4c_Paginas.ActivePage = 1
86:                 THIS.this_cModoAtual = "LISTA"
87: 
88:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
89:                     THIS.CarregarLista()
90:                 ENDIF
91: 
92:                 loc_lSucesso = .T.
93:             ENDIF
94: 
95:         CATCH TO loException
96:             MostrarErro("Erro ao inicializar Formsigatsac:" + CHR(13) + ;
97:                 loException.Message + CHR(13) + ;
98:                 "Linha: " + TRANSFORM(loException.LineNo), ;
99:                 "Formsigatsac.InicializarForm")
100:         ENDTRY
101: 
102:         RETURN loc_lSucesso
103:     ENDPROC
104: 
105:     *==========================================================================
106:     * ConfigurarPageFrame - Cria PageFrame externo com Page1 (Lista) e Page2 (Dados)
107:     * Top=-29 para esconder abas; controles compensam +29 no Top
108:     *==========================================================================
109:     PROTECTED PROCEDURE ConfigurarPageFrame()
110:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
111: 
112:         WITH THIS.pgf_4c_Paginas
113:             .PageCount = 2
114:             .Top       = -29
115:             .Left      = 0
116:             .Width     = THIS.Width
117:             .Height    = THIS.Height + 29
118:             .Tabs      = .F.
119:             .Visible   = .T.
120: 
121:             .Page1.Caption   = "Lista"
122:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
123:             .Page1.BackColor = RGB(255, 255, 255)
124: 
125:             .Page2.Caption   = "Dados"
126:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
127:             .Page2.BackColor = RGB(255, 255, 255)
128:         ENDWITH
129: 
130:         THIS.ConfigurarPaginaLista()
131:         THIS.ConfigurarPaginaDados()
132:     ENDPROC
133: 
134:     *==========================================================================
135:     * ConfigurarPaginaLista - Page1: cabecalho + grid (grd_4c_Lista) +
136:     * botoes CRUD (cnt_4c_Botoes/cnt_4c_Saida). Filtros e campos na Fase 5.
137:     *==========================================================================
138:     PROTECTED PROCEDURE ConfigurarPaginaLista()
139:         LOCAL loc_oPagina
140:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
141: 
142:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
143: 
144:         *-- Container Cabecalho (cntSombra herdado do framework.vcx)
145:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
146:         WITH loc_oPagina.cnt_4c_Cabecalho
147:             .Top         = 31
148:             .Left        = 0
149:             .Width       = THIS.Width
150:             .Height      = 80
151:             .BackColor   = RGB(100, 100, 100)
152:             .BorderWidth = 0
153:             .Visible     = .T.
154:         ENDWITH
155: 
156:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
157:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
158:             .Caption   = THIS.Caption
159:             .Top       = 15
160:             .Left      = 10
161:             .Width     = THIS.Width - 20
162:             .Height    = 40
163:             .FontName  = "Tahoma"
164:             .FontSize  = 16
165:             .FontBold  = .T.
166:             .ForeColor = RGB(0, 0, 0)
167:             .BackStyle = 0
168:             .AutoSize  = .F.
169:             .Visible   = .T.
170:         ENDWITH
171: 
172:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
173:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
174:             .Caption   = THIS.Caption
175:             .Top       = 18
176:             .Left      = 10
177:             .Width     = THIS.Width - 20
178:             .Height    = 46
179:             .FontName  = "Tahoma"
180:             .FontSize  = 16
181:             .FontBold  = .T.
182:             .ForeColor = RGB(255, 255, 255)
183:             .BackStyle = 0
184:             .AutoSize  = .F.
185:             .Visible   = .T.
186:         ENDWITH
187: 
188:         *-- Container Botoes CRUD (Grupo_op no legado: Left=540, Top=7, Width=389)

*-- Linhas 223 a 443:
223:             .AutoSize        = .F.
224:             .Visible         = .T.
225:         ENDWITH
226:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
227: 
228:         *-- Botao Visualizar (legado: Grupo_op.Consultar, Left=80)
229:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
230:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
231:             .Caption         = "Visualizar"
232:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
233:             .PicturePosition = 13
234:             .Top             = 5
235:             .Left            = 80
236:             .Width           = 75
237:             .Height          = 75
238:             .FontName        = "Tahoma"
239:             .FontBold        = .T.
240:             .FontItalic      = .T.
241:             .FontSize        = 8
242:             .ForeColor       = RGB(90, 90, 90)
243:             .BackColor       = RGB(255, 255, 255)
244:             .Themes          = .F.
245:             .SpecialEffect   = 0
246:             .MousePointer    = 15
247:             .WordWrap        = .T.
248:             .AutoSize        = .F.
249:             .Visible         = .T.
250:         ENDWITH
251:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
252: 
253:         *-- Botao Alterar (legado: Grupo_op.Alterar, Left=155)
254:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
255:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
256:             .Caption         = "Alterar"
257:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
258:             .PicturePosition = 13
259:             .Top             = 5
260:             .Left            = 155
261:             .Width           = 75
262:             .Height          = 75
263:             .FontName        = "Tahoma"
264:             .FontBold        = .T.
265:             .FontItalic      = .T.
266:             .FontSize        = 8
267:             .ForeColor       = RGB(90, 90, 90)
268:             .BackColor       = RGB(255, 255, 255)
269:             .Themes          = .F.
270:             .SpecialEffect   = 0
271:             .MousePointer    = 15
272:             .WordWrap        = .T.
273:             .AutoSize        = .F.
274:             .Visible         = .T.
275:         ENDWITH
276:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
277: 
278:         *-- Botao Excluir (legado: Grupo_op.Excluir, Left=230)
279:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
280:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
281:             .Caption         = "Excluir"
282:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
283:             .PicturePosition = 13
284:             .Top             = 5
285:             .Left            = 230
286:             .Width           = 75
287:             .Height          = 75
288:             .FontName        = "Tahoma"
289:             .FontBold        = .T.
290:             .FontItalic      = .T.
291:             .FontSize        = 8
292:             .ForeColor       = RGB(90, 90, 90)
293:             .BackColor       = RGB(255, 255, 255)
294:             .Themes          = .F.
295:             .SpecialEffect   = 0
296:             .MousePointer    = 15
297:             .WordWrap        = .T.
298:             .AutoSize        = .F.
299:             .Visible         = .T.
300:         ENDWITH
301:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
302: 
303:         *-- Botao Buscar (legado: Grupo_op.Procurar, Left=305)
304:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
305:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
306:             .Caption         = "Buscar"
307:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
308:             .PicturePosition = 13
309:             .Top             = 5
310:             .Left            = 305
311:             .Width           = 75
312:             .Height          = 75
313:             .FontName        = "Tahoma"
314:             .FontBold        = .T.
315:             .FontItalic      = .T.
316:             .FontSize        = 8
317:             .ForeColor       = RGB(90, 90, 90)
318:             .BackColor       = RGB(255, 255, 255)
319:             .Themes          = .F.
320:             .SpecialEffect   = 0
321:             .MousePointer    = 15
322:             .WordWrap        = .T.
323:             .AutoSize        = .F.
324:             .Visible         = .T.
325:         ENDWITH
326:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
327: 
328:         *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10, prevalece
329:         *-- sobre o legado: Grupo_Saida.Left=915/Width=85/Caption="Sair")
330:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
331:         WITH loc_oPagina.cnt_4c_Saida
332:             .Top         = 29
333:             .Left        = 917
334:             .Width       = 90
335:             .Height      = 85
336:             .BackStyle   = 0
337:             .BorderWidth = 0
338:             .Visible     = .T.
339:         ENDWITH
340: 
341:         *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width/Height=75
342:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
343:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
344:             .Caption         = "Encerrar"
345:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
346:             .PicturePosition = 13
347:             .Top             = 5
348:             .Left            = 5
349:             .Width           = 75
350:             .Height          = 75
351:             .FontName        = "Tahoma"
352:             .FontBold        = .T.
353:             .FontItalic      = .T.
354:             .FontSize        = 8
355:             .ForeColor       = RGB(90, 90, 90)
356:             .BackColor       = RGB(255, 255, 255)
357:             .Themes          = .F.
358:             .SpecialEffect   = 0
359:             .MousePointer    = 15
360:             .WordWrap        = .T.
361:             .AutoSize        = .F.
362:             .Visible         = .T.
363:         ENDWITH
364:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
365: 
366:         *-- Grid de listagem de atendimentos (legado: Pagina.Lista.Grade)
367:         *-- Top=214+29=243 (compensacao PageFrame), Left=12, Width=936,
368:         *-- Height=377, FontName="Tahoma" e ForeColor=RGB(90,90,90) EXATOS
369:         *-- do dump (SIGATSAC.SCX linhas 888-896)
370:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
371:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria
372:         *-- as colunas imediatamente)
373:         loc_oPagina.grd_4c_Lista.ColumnCount = 10
374:         WITH loc_oPagina.grd_4c_Lista
375:             .Top                = 243
376:             .Left               = 12
377:             .Width              = 936
378:             .Height             = 377
379:             .FontName           = "Tahoma"
380:             .FontSize           = 8
381:             .ForeColor          = RGB(90, 90, 90)
382:             .BackColor          = RGB(255, 255, 255)
383:             .GridLineColor      = RGB(238, 238, 238)
384:             .HighlightBackColor = RGB(255, 255, 255)
385:             .HighlightForeColor = RGB(15, 41, 104)
386:             .HighlightStyle     = 2
387:             .DeleteMark         = .F.
388:             .RecordMark         = .F.
389:             .RowHeight          = 16
390:             .ScrollBars         = 2
391:             .GridLines          = 3
392:             .Visible            = .T.
393:         ENDWITH
394: 
395:         THIS.TornarControlesVisiveis(loc_oPagina)
396:     ENDPROC
397: 
398:     *==========================================================================
399:     * CarregarLista - Carrega dados no grid da Page1 (grd_4c_Lista)
400:     * Colunas/legendas EXATAS do pColuna do Init legado (regra #35b)
401:     * OBRIGATORIO: ControlSource/Width/Headers APOS RecordSource (regras #2/#48)
402:     *==========================================================================
403:     PROCEDURE CarregarLista()
404:         LOCAL loc_lResultado, loc_oGrid
405:         loc_lResultado = .F.
406: 
407:         TRY
408:             IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
409:                 loc_lResultado = .T.
410:             ELSE
411:                 IF !THIS.this_oBusinessObject.Buscar("")
412:                     loc_lResultado = .F.
413:                 ELSE
414:                     loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
415: 
416:                     *-- RecordSource FORA do WITH, ANTES do ControlSource
417:                     loc_oGrid.ColumnCount  = 10
418:                     loc_oGrid.RecordSource = "cursor_4c_Dados"
419: 
420:                     loc_oGrid.Column1.ControlSource  = "cursor_4c_Dados.Numos"
421:                     loc_oGrid.Column2.ControlSource  = "cursor_4c_Dados.DtAberts"
422:                     loc_oGrid.Column3.ControlSource  = "cursor_4c_Dados.Cpfs"
423:                     loc_oGrid.Column4.ControlSource  = "cursor_4c_Dados.Rclis"
424:                     loc_oGrid.Column5.ControlSource  = "cursor_4c_Dados.Atends"
425:                     loc_oGrid.Column6.ControlSource  = "cursor_4c_Dados.CodDeps"
426:                     loc_oGrid.Column7.ControlSource  = "cursor_4c_Dados.Class"
427:                     loc_oGrid.Column8.ControlSource  = "cursor_4c_Dados.ChkOpe"
428:                     loc_oGrid.Column9.ControlSource  = "cursor_4c_Dados.Priors"
429:                     loc_oGrid.Column10.ControlSource = "cursor_4c_Dados.UltAtends"
430: 
431:                     loc_oGrid.Column1.Width  = 63
432:                     loc_oGrid.Column2.Width  = 75
433:                     loc_oGrid.Column3.Width  = 105
434:                     loc_oGrid.Column4.Width  = 200
435:                     loc_oGrid.Column5.Width  = 80
436:                     loc_oGrid.Column6.Width  = 80
437:                     loc_oGrid.Column7.Width  = 133
438:                     loc_oGrid.Column8.Width  = 30
439:                     loc_oGrid.Column9.Width  = 45
440:                     loc_oGrid.Column10.Width = 75
441: 
442:                     *-- Headers APOS RecordSource (RecordSource reseta captions)
443:                     loc_oGrid.Column1.Header1.Caption  = "Atendimento"

*-- Linhas 472 a 614:
472:     * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
473:     * Ao voltar para Page1, recarrega a lista (regra #2)
474:     *==========================================================================
475:     PROCEDURE AlternarPagina(par_nPagina)
476:         LOCAL loc_lResultado
477:         loc_lResultado = .F.
478: 
479:         TRY
480:             IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
481:                 MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + TRANSFORM(par_nPagina))
482:             ELSE
483:                 THIS.pgf_4c_Paginas.ActivePage = par_nPagina
484: 
485:                 IF par_nPagina = 1
486:                     THIS.this_cModoAtual = "LISTA"
487:                     THIS.CarregarLista()
488:                 ENDIF
489: 
490:                 loc_lResultado = .T.
491:             ENDIF
492: 
493:         CATCH TO loException
494:             MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
495:                 "Formsigatsac.AlternarPagina")
496:         ENDTRY
497: 
498:         RETURN loc_lResultado
499:     ENDPROC
500: 
501:     *==========================================================================
502:     * ConfigurarPaginaDados - Page2: container de botoes de acao + PageFrame
503:     * interno (legado: Pageframe1, com abas reais Dados/Solucoes/Operacao/
504:     * Gerada - Top=128+29=157 compensacao da faixa, Tabs=.T. pois sao abas
505:     * navegaveis pelo usuario, nao o truque de esconder do pgf_4c_Paginas
506:     * externo). Campos da aba Dados - Parte 1 (metade superior, Top<=207 no
507:     * dump legado) nesta fase; restante (Say20 em diante) na Fase 6.
508:     *==========================================================================
509:     PROTECTED PROCEDURE ConfigurarPaginaDados()
510:         LOCAL loc_oPagina, loc_oAba
511:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
512: 
513:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
514: 
515:         *-- Container Botoes de Acao (Confirmar/Cancelar) - padrao canonico
516:         *-- framework_frmcadastro_layout.md (cnt_4c_Salva). Click na Fase 7/8.
517:         loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
518:         WITH loc_oPagina.cnt_4c_BotoesAcao
519:             .Top         = 33
520:             .Left        = 842
521:             .Width       = 160
522:             .Height      = 85
523:             .BackStyle   = 0
524:             .BorderWidth = 0
525:             .Visible     = .T.
526:         ENDWITH
527: 
528:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
529:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
530:             .Caption         = "Confirmar"
531:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
532:             .PicturePosition = 13
533:             .Top             = 5
534:             .Left            = 5
535:             .Width           = 75
536:             .Height          = 75
537:             .FontName        = "Tahoma"
538:             .FontBold        = .T.
539:             .FontItalic      = .T.
540:             .FontSize        = 8
541:             .ForeColor       = RGB(90, 90, 90)
542:             .BackColor       = RGB(255, 255, 255)
543:             .Themes          = .F.
544:             .SpecialEffect   = 0
545:             .MousePointer    = 15
546:             .WordWrap        = .T.
547:             .AutoSize        = .F.
548:             .Visible         = .T.
549:         ENDWITH
550:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
551: 
552:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
553:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
554:             .Caption         = "Encerrar"
555:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
556:             .PicturePosition = 13
557:             .Top             = 5
558:             .Left            = 80
559:             .Width           = 75
560:             .Height          = 75
561:             .FontName        = "Tahoma"
562:             .FontBold        = .T.
563:             .FontItalic      = .T.
564:             .FontSize        = 8
565:             .ForeColor       = RGB(90, 90, 90)
566:             .BackColor       = RGB(255, 255, 255)
567:             .Themes          = .F.
568:             .SpecialEffect   = 0
569:             .MousePointer    = 15
570:             .WordWrap        = .T.
571:             .AutoSize        = .F.
572:             .Visible         = .T.
573:         ENDWITH
574:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
575: 
576:         *-- PageFrame interno (legado: Pageframe1, dump top=128 left=8
577:         *-- width=984 height=465; +29 de compensacao da faixa do pgf_4c_Paginas)
578:         loc_oPagina.AddObject("pgf_4c_1", "PageFrame")
579:         loc_oPagina.pgf_4c_1.PageCount = 4
580:         WITH loc_oPagina.pgf_4c_1
581:             .Top     = 157
582:             .Left    = 8
583:             .Width   = 984
584:             .Height  = 465
585:             .Tabs    = .T.
586:             .Visible = .T.
587: 
588:             .Page1.Caption = "Dados"
589:             .Page2.Caption = "Solu" + CHR(231) + CHR(245) + "es"
590:             .Page3.Caption = "Opera" + CHR(231) + CHR(227) + "o"
591:             .Page4.Caption = "Gerada"
592:         ENDWITH
593: 
594:         *-- Aba 1 (pagDados do legado) - campos principais, Parte 1
595:         loc_oAba = loc_oPagina.pgf_4c_1.Page1
596: 
597:         *-- Say1 + getOS (legado: top=8/4, left=56/141)
598:         loc_oAba.AddObject("lbl_4c_Label1", "Label")
599:         WITH loc_oAba.lbl_4c_Label1
600:             .Caption   = "Atendimento :"
601:             .Top       = 8
602:             .Left      = 56
603:             .Width     = 82
604:             .Height    = 15
605:             .FontName  = "Tahoma"
606:             .FontSize  = 8
607:             .ForeColor = RGB(90, 90, 90)
608:             .BackStyle = 0
609:             .AutoSize  = .F.
610:             .Alignment = 0
611:             .Visible   = .T.
612:         ENDWITH
613: 
614:         loc_oAba.AddObject("txt_4c_OS", "TextBox")

*-- Linhas 1526 a 1547:
1526:             .Value     = ""
1527:             .Visible   = .T.
1528:         ENDWITH
1529: 
1530:         *-- Botao Cancelar Encerramento - estrutural; Click na Fase 7/8
1531:         loc_oAba.AddObject("cmd_4c_BtnCEncerra", "CommandButton")
1532:         WITH loc_oAba.cmd_4c_BtnCEncerra
1533:             .Caption       = "Cancelar Encerramento"
1534:             .Top           = 414
1535:             .Left          = 355
1536:             .Width         = 147
1537:             .Height        = 22
1538:             .FontName      = "Tahoma"
1539:             .FontSize      = 8
1540:             .ForeColor     = RGB(90, 90, 90)
1541:             .BackColor     = RGB(255, 255, 255)
1542:             .Themes        = .F.
1543:             .SpecialEffect = 0
1544:             .Visible       = .T.
1545:         ENDWITH
1546: 
1547:         *-- lbl_empresa + getemp/getdemp (empresa, legado: top=234/229 -

*-- Linhas 1595 a 1680:
1595:         *-- botoes de fluxo complexo: estrutura entra na Fase 7/8 junto
1596:         *-- com o Click de todos os demais botoes do form.
1597: 
1598:         *-- BINDEVENTs dos lookups da aba Dados (LostFocus - regra #47: o
1599:         *-- legado valida/abre o picker no Valid, que equivale a LostFocus;
1600:         *-- NUNCA KeyPress sem testar a tecla, que abriria a cada caractere)
1601:         BINDEVENT(loc_oAba.txt_4c_CodCli,   "LostFocus", THIS, "ValidarCodCli")
1602:         BINDEVENT(loc_oAba.txt_4c_NomCli,   "LostFocus", THIS, "ValidarNomCli")
1603:         BINDEVENT(loc_oAba.txt_4c_Cpf,      "LostFocus", THIS, "ValidarCpfCliente")
1604:         BINDEVENT(loc_oAba.txt_4c_Class,    "LostFocus", THIS, "ValidarClass")
1605:         BINDEVENT(loc_oAba.txt_4c_SubClass, "LostFocus", THIS, "ValidarSubClass")
1606:         BINDEVENT(loc_oAba.txt_4c_Publ,     "LostFocus", THIS, "ValidarPubl")
1607:         BINDEVENT(loc_oAba.txt_4c_DPubl,    "LostFocus", THIS, "ValidarDPubl")
1608:         BINDEVENT(loc_oAba.txt_4c__Motivos, "LostFocus", THIS, "ValidarMotivos")
1609:         BINDEVENT(loc_oAba.txt_4c_CodDep,   "LostFocus", THIS, "ValidarCodDep")
1610:         BINDEVENT(loc_oAba.txt_4c_DesDep,   "LostFocus", THIS, "ValidarDesDep")
1611:         BINDEVENT(loc_oAba.txt_4c_DepEnv,   "LostFocus", THIS, "ValidarDepEnv")
1612:         BINDEVENT(loc_oAba.txt_4c_DDepEnv,  "LostFocus", THIS, "ValidarDDepEnv")
1613:         BINDEVENT(loc_oAba.txt_4c_RespEnv,  "LostFocus", THIS, "ValidarRespEnv")
1614:         BINDEVENT(loc_oAba.txt_4c_DRespEnv, "LostFocus", THIS, "ValidarDRespEnv")
1615:         BINDEVENT(loc_oAba.txt_4c_CodVen,   "LostFocus", THIS, "ValidarCodVen")
1616:         BINDEVENT(loc_oAba.txt_4c_NomVen,   "LostFocus", THIS, "ValidarNomVen")
1617:         BINDEVENT(loc_oAba.txt_4c_CodGer,   "LostFocus", THIS, "ValidarCodGer")
1618:         BINDEVENT(loc_oAba.txt_4c_NomGer,   "LostFocus", THIS, "ValidarNomGer")
1619:         BINDEVENT(loc_oAba.txt_4c_CodProd,  "LostFocus", THIS, "ValidarCodProd")
1620:         BINDEVENT(loc_oAba.txt_4c_DesProd,  "LostFocus", THIS, "ValidarDesProd")
1621:         BINDEVENT(loc_oAba.txt_4c_CodCol,   "LostFocus", THIS, "ValidarCodCol")
1622:         BINDEVENT(loc_oAba.txt_4c_DesCol,   "LostFocus", THIS, "ValidarDesCol")
1623:         BINDEVENT(loc_oAba.txt_4c_Emp,      "LostFocus", THIS, "ValidarEmp")
1624:         BINDEVENT(loc_oAba.txt_4c_Demp,     "LostFocus", THIS, "ValidarDemp")
1625: 
1626:         THIS.ConfigurarPgPageOper()
1627:         THIS.ConfigurarPgPgGerada()
1628: 
1629:         THIS.TornarControlesVisiveis(loc_oPagina)
1630:     ENDPROC
1631: 
1632:     *==========================================================================
1633:     * ConfigurarPgPageOper - Aba 3 (PageOper do legado) - Motivo da Abertura/
1634:     * Parecer Final (GetSubClassE/GetSubClassS, SigCdSCl filtrado por
1635:     * Classe+nChkAbes/nChkPars), Operacao (GetDopes, SigCdSOp filtrado por
1636:     * Departamento), Codigo da transacao (GetNumes, SigMvCab+SigMvNfi) e os
1637:     * tres campos so-leitura Serie/Nota/Data (legado: When=.F. fixo, nunca
1638:     * digitados - preenchidos pelo lookup de GetNumes).
1639:     *==========================================================================
1640:     PROTECTED PROCEDURE ConfigurarPgPageOper()
1641:         LOCAL loc_oPagina, loc_oAba
1642:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1643:         loc_oAba    = loc_oPagina.pgf_4c_1.Page3
1644: 
1645:         *-- Say16 + GetSubClassE (motivo da abertura, legado: top=100/97)
1646:         loc_oAba.AddObject("lbl_4c_Label16", "Label")
1647:         WITH loc_oAba.lbl_4c_Label16
1648:             .Caption   = "Motivo da Abertura :"
1649:             .Top       = 100
1650:             .Left      = 181
1651:             .Width     = 135
1652:             .Height    = 15
1653:             .FontName  = "Tahoma"
1654:             .FontSize  = 8
1655:             .ForeColor = RGB(90, 90, 90)
1656:             .BackStyle = 0
1657:             .AutoSize  = .F.
1658:             .Alignment = 0
1659:             .Visible   = .T.
1660:         ENDWITH
1661: 
1662:         loc_oAba.AddObject("txt_4c_SubClassE", "TextBox")
1663:         WITH loc_oAba.txt_4c_SubClassE
1664:             .Top       = 97
1665:             .Left      = 288
1666:             .Width     = 271
1667:             .Height    = 23
1668:             .FontName  = "Tahoma"
1669:             .FontSize  = 8
1670:             .ForeColor = RGB(0, 0, 0)
1671:             .BackColor = RGB(255, 255, 255)
1672:             .Value     = ""
1673:             .Visible   = .T.
1674:         ENDWITH
1675: 
1676:         *-- Say1 + GetSubClassS (parecer final, legado: top=126/123)
1677:         loc_oAba.AddObject("lbl_4c_Label1", "Label")
1678:         WITH loc_oAba.lbl_4c_Label1
1679:             .Caption   = "Parecer Final :"
1680:             .Top       = 126

*-- Linhas 1865 a 1927:
1865:             .Visible   = .T.
1866:         ENDWITH
1867: 
1868:         *-- BINDEVENTs dos lookups da aba Operacao (LostFocus - regra #47:
1869:         *-- equivalente ao Valid do legado; NUNCA KeyPress sem testar tecla)
1870:         BINDEVENT(loc_oAba.txt_4c_SubClassE, "LostFocus", THIS, "ValidarSubClassE")
1871:         BINDEVENT(loc_oAba.txt_4c_SubClassS, "LostFocus", THIS, "ValidarSubClassS")
1872:         BINDEVENT(loc_oAba.txt_4c_Dopes,     "LostFocus", THIS, "ValidarDopes")
1873:         BINDEVENT(loc_oAba.txt_4c_Numes,     "LostFocus", THIS, "ValidarNumes")
1874:     ENDPROC
1875: 
1876:     *==========================================================================
1877:     * ConfigurarPgPgGerada - Aba 4 (PgGerada do legado) - grade somente-
1878:     * leitura (legado: Grid1, top=8/left=193/width=491/height=419) com as
1879:     * movimentacoes geradas pelo atendimento, e o CommandGroup de 1 botao
1880:     * (cmdSubnivel/btnSubNivel, top=172/left=683/width=85/height=85) que
1881:     * abre o Acompanhamento Operacional (SigMvMvt) para a linha
1882:     * selecionada. ControlSource/Width/Header das colunas ficam para
1883:     * CarregarGradeGerada() - a cursor_4c_Gerada ainda nao existe aqui
1884:     * (regra #41: Column.ControlSource de cursor inexistente derruba o
1885:     * Init). CmdSubnivel nasce oculto - legado so mostra com Eof()=.F.
1886:     *==========================================================================
1887:     PROTECTED PROCEDURE ConfigurarPgPgGerada()
1888:         LOCAL loc_oAba
1889:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page4
1890: 
1891:         *-- Grid1 (legado: ColumnCount=5, ReadOnly=.T., RowHeight=16,
1892:         *-- ScrollBars=2, DeleteMark=.F., GridLineColor=238,238,238)
1893:         loc_oAba.AddObject("grd_4c_Dados", "Grid")
1894:         *-- ColumnCount FORA do WITH (Problema 36)
1895:         loc_oAba.grd_4c_Dados.ColumnCount = 5
1896:         WITH loc_oAba.grd_4c_Dados
1897:             .Top           = 8
1898:             .Left          = 193
1899:             .Width         = 491
1900:             .Height        = 419
1901:             .FontName      = "Tahoma"
1902:             .FontSize      = 8
1903:             .ReadOnly      = .T.
1904:             .DeleteMark    = .F.
1905:             .RowHeight     = 16
1906:             .ScrollBars    = 2
1907:             .GridLineColor = RGB(238, 238, 238)
1908:             .Visible       = .T.
1909:             .RecordMark   = .F.
1910:         ENDWITH
1911: 
1912:         *-- CommandGroup Subniveis (legado: AutoSize=.T. - no-op em
1913:         *-- CommandGroup, regra #31 - a geometria do botao INTERNO eh quem
1914:         *-- importa; BorderColor/SpecialEffect do grupo sao do dump)
1915:         loc_oAba.AddObject("obj_4c_CmdSubnivel", "CommandGroup")
1916:         WITH loc_oAba.obj_4c_CmdSubnivel
1917:             .ButtonCount   = 1
1918:             .Top           = 172
1919:             .Left          = 683
1920:             .Width         = 85
1921:             .Height        = 85
1922:             .BackStyle     = 0
1923:             .BorderStyle   = 0
1924:             .SpecialEffect = 1
1925:             .BorderColor   = RGB(136, 189, 188)
1926:             .Visible       = .F.
1927:         ENDWITH

*-- Linhas 1944 a 3241:
1944:             .Themes          = .F.
1945:             .Visible         = .T.
1946:         ENDWITH
1947:         BINDEVENT(loc_oAba.obj_4c_CmdSubnivel, "Click", THIS, "BtnSubnivelClick")
1948:     ENDPROC
1949: 
1950:     *==========================================================================
1951:     * CarregarGradeGerada - Popula a grade da aba Gerada (legado:
1952:     * PgGerada.Activate) com SigCdSLg LEFT JOIN SigMvCab filtrado pelo
1953:     * numero do atendimento (txt_4c_OS). obj_4c_CmdSubnivel so aparece
1954:     * com linhas (legado: Eof() -> CmdSubnivel.Visible = .F.).
1955:     * OBRIGATORIO: ControlSource/Width/Headers APOS RecordSource
1956:     * (regras #2/#48 - RecordSource reseta cabecalhos e larguras).
1957:     *==========================================================================
1958:     PROTECTED PROCEDURE CarregarGradeGerada()
1959:         LOCAL loc_oAbaDados, loc_oAbaGerada, loc_oGrid, loc_nNumos, loc_cSQL, loc_nResultado
1960: 
1961:         TRY
1962:             loc_oAbaDados  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
1963:             loc_oAbaGerada = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page4
1964:             loc_oGrid      = loc_oAbaGerada.grd_4c_Dados
1965:             loc_nNumos     = loc_oAbaDados.txt_4c_OS.Value
1966: 
1967:             IF USED("cursor_4c_Gerada")
1968:                 USE IN cursor_4c_Gerada
1969:             ENDIF
1970: 
1971:             loc_oGrid.RecordSource = ""
1972: 
1973:             IF VARTYPE(loc_nNumos) = "N" AND loc_nNumos > 0
1974:                 loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, b.Datas, b.Usuars" + ;
1975:                     " FROM SigCdSLg a" + ;
1976:                     " LEFT JOIN SigMvCab b ON a.Emps = b.Emps AND a.Dopes = b.Dopes AND a.Numes = b.Numes" + ;
1977:                     " WHERE a.NumOs = " + FormatarNumeroSQL(loc_nNumos, 0)
1978:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Gerada")
1979:             ELSE
1980:                 loc_nResultado = -1
1981:             ENDIF
1982: 
1983:             IF loc_nResultado >= 0 AND USED("cursor_4c_Gerada") AND RECCOUNT("cursor_4c_Gerada") > 0
1984:                 loc_oGrid.ColumnCount  = 5
1985:                 loc_oGrid.RecordSource = "cursor_4c_Gerada"
1986: 
1987:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Gerada.Emps"
1988:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Gerada.Dopes"
1989:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Gerada.Numes"
1990:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Gerada.Datas"
1991:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Gerada.Usuars"
1992: 
1993:                 loc_oGrid.Column1.Width = 31
1994:                 loc_oGrid.Column2.Width = 150
1995:                 loc_oGrid.Column3.Width = 52
1996:                 loc_oGrid.Column4.Width = 140
1997:                 loc_oGrid.Column5.Width = 80
1998: 
1999:                 loc_oGrid.Column1.Header1.Caption = "Emp"
2000:                 loc_oGrid.Column2.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
2001:                 loc_oGrid.Column3.Header1.Caption = "Numero"
2002:                 loc_oGrid.Column4.Header1.Caption = "Data"
2003:                 loc_oGrid.Column5.Header1.Caption = "Usu" + CHR(225) + "rio"
2004: 
2005:                 GO TOP IN cursor_4c_Gerada
2006:                 loc_oGrid.Refresh()
2007: 
2008:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .T.
2009:             ELSE
2010:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .F.
2011:             ENDIF
2012: 
2013:         CATCH TO loException
2014:             MostrarErro("Erro ao carregar grade de movimenta" + CHR(231) + CHR(245) + "es geradas:" + CHR(13) + ;
2015:                 loException.Message, "Formsigatsac.CarregarGradeGerada")
2016:             IF VARTYPE(loc_oAbaGerada) = "O"
2017:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .F.
2018:             ENDIF
2019:         ENDTRY
2020:     ENDPROC
2021: 
2022:     *==========================================================================
2023:     * ExecutarLookupSimples - helper generico para lookup de par codigo/
2024:     * descricao contra UMA tabela (FormBuscaAuxiliar Modo 1 - regra #37: o
2025:     * Init ja tenta o match exato; so mostra o picker se nao achou).
2026:     * par_oTxtBusca   - TextBox cujo Value e o criterio de busca
2027:     * par_cCampoBusca - Nome da coluna correspondente a par_oTxtBusca
2028:     * par_cCampoCod/par_cCampoDesc - Colunas a reler do cursor apos selecao
2029:     * par_oTxtCod/par_oTxtDesc - TextBoxes a preencher (par_oTxtDesc pode
2030:     * ser .NULL. quando so existe campo de codigo na tela, ex. Motivos)
2031:     *==========================================================================
2032:     PROTECTED PROCEDURE ExecutarLookupSimples(par_oTxtBusca, par_cTabela, ;
2033:             par_cCampoBusca, par_cCampoCod, par_cCampoDesc, par_cTitulo, ;
2034:             par_oTxtCod, par_oTxtDesc)
2035:         LOCAL loc_cValor, loc_cCursor, loc_oBusca
2036:         loc_cValor = ALLTRIM(par_oTxtBusca.Value)
2037: 
2038:         IF !EMPTY(loc_cValor)
2039:             loc_cCursor = "cursor_4c_BuscaAux"
2040: 
2041:             IF USED(loc_cCursor)
2042:                 USE IN (loc_cCursor)
2043:             ENDIF
2044: 
2045:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
2046:                 par_cTabela, loc_cCursor, par_cCampoBusca, loc_cValor, par_cTitulo)
2047: 
2048:             IF VARTYPE(loc_oBusca) = "O"
2049:                 IF !loc_oBusca.this_lAchouRegistro
2050:                     loc_oBusca.mAddColuna(par_cCampoCod, "", "C" + CHR(243) + "digo")
2051:                     IF VARTYPE(par_oTxtDesc) = "O"
2052:                         loc_oBusca.mAddColuna(par_cCampoDesc, "", "Descri" + CHR(231) + CHR(227) + "o")
2053:                     ENDIF
2054:                     loc_oBusca.Show()
2055:                 ENDIF
2056: 
2057:                 IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
2058:                     SELECT (loc_cCursor)
2059:                     IF VARTYPE(par_oTxtCod) = "O"
2060:                         par_oTxtCod.Value = ALLTRIM(EVALUATE(par_cCampoCod))
2061:                     ENDIF
2062:                     IF VARTYPE(par_oTxtDesc) = "O"
2063:                         par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCampoDesc))
2064:                     ENDIF
2065:                 ENDIF
2066: 
2067:                 loc_oBusca.Release()
2068:             ENDIF
2069: 
2070:             IF USED(loc_cCursor)
2071:                 USE IN (loc_cCursor)
2072:             ENDIF
2073:         ENDIF
2074:     ENDPROC
2075: 
2076:     *==========================================================================
2077:     * AbrirBuscaCliente - lookup de cliente (SigCdCli) por Codigo/Nome/CPF.
2078:     * Replica getCodCli/getNomCli/GetCpf.Valid (regra #49: fwbuscaext +
2079:     * fAcessoContas no legado); como o FormBuscaAuxiliar faz SELECT *, o
2080:     * cursor ja traz ddd/telefones/cpf do cliente encontrado.
2081:     *==========================================================================
2082:     PROTECTED PROCEDURE AbrirBuscaCliente(par_oTxtBusca, par_cCampoBusca)
2083:         LOCAL loc_oAba, loc_cValor, loc_cCursor, loc_oBusca
2084:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2085:         loc_cValor = ALLTRIM(par_oTxtBusca.Value)
2086: 
2087:         IF !EMPTY(loc_cValor)
2088:             loc_cCursor = "cursor_4c_BuscaCliente"
2089: 
2090:             IF USED(loc_cCursor)
2091:                 USE IN (loc_cCursor)
2092:             ENDIF
2093: 
2094:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
2095:                 "SigCdCli", loc_cCursor, par_cCampoBusca, loc_cValor, ;
2096:                 "Sele" + CHR(231) + CHR(227) + "o de Cliente")
2097: 
2098:             IF VARTYPE(loc_oBusca) = "O"
2099:                 IF !loc_oBusca.this_lAchouRegistro
2100:                     loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
2101:                     loc_oBusca.mAddColuna("Rclis", "", "Nome")
2102:                     loc_oBusca.Show()
2103:                 ENDIF
2104: 
2105:                 IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
2106:                     SELECT (loc_cCursor)
2107:                     loc_oAba.txt_4c_CodCli.Value = ALLTRIM(TratarNulo(Iclis, ""))
2108:                     loc_oAba.txt_4c_NomCli.Value = ALLTRIM(TratarNulo(Rclis, ""))
2109:                     loc_oAba.txt_4c_Cpf.Value    = ALLTRIM(TratarNulo(Cpfs,  ""))
2110:                     loc_oAba.txt_4c_Ddd.Value    = ALLTRIM(TratarNulo(Ddds,  ""))
2111:                     loc_oAba.txt_4c_Tel1.Value   = ALLTRIM(TratarNulo(Tel1s, ""))
2112:                     loc_oAba.txt_4c_Tel2.Value   = ALLTRIM(TratarNulo(Tel2s, ""))
2113:                 ENDIF
2114: 
2115:                 loc_oBusca.Release()
2116:             ENDIF
2117: 
2118:             IF USED(loc_cCursor)
2119:                 USE IN (loc_cCursor)
2120:             ENDIF
2121:         ENDIF
2122:     ENDPROC
2123: 
2124:     *==========================================================================
2125:     * AbrirLookupClasse - Select Distinct Codigos,Descs,Prazos From SigCdSCl
2126:     * (getClass.Valid). Preenche Class e Prazos (regra #39: transcrever a
2127:     * query do legado literalmente).
2128:     *==========================================================================
2129:     PROTECTED PROCEDURE AbrirLookupClasse()
2130:         LOCAL loc_oAba, loc_cSQL, loc_nResultado, loc_oBusca
2131:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2132: 
2133:         IF USED("cursor_4c_BuscaClasse")
2134:             USE IN cursor_4c_BuscaClasse
2135:         ENDIF
2136: 
2137:         loc_cSQL = "SELECT DISTINCT Codigos, Descs, Prazos FROM SigCdSCl ORDER BY Codigos"
2138:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaClasse")
2139: 
2140:         IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaClasse") OR RECCOUNT("cursor_4c_BuscaClasse") = 0
2141:             MsgAviso("Nenhuma classifica" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel.")
2142:             IF USED("cursor_4c_BuscaClasse")
2143:                 USE IN cursor_4c_BuscaClasse
2144:             ENDIF
2145:         ELSE
2146:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2147:             IF VARTYPE(loc_oBusca) = "O"
2148:                 loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaClasse"
2149:                 loc_oBusca.this_cTitulo        = "Classifica" + CHR(231) + CHR(227) + "o"
2150:                 loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
2151:                 loc_oBusca.mAddColuna("Descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
2152:                 loc_oBusca.Show()
2153: 
2154:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaClasse")
2155:                     SELECT cursor_4c_BuscaClasse
2156:                     loc_oAba.txt_4c_Class.Value  = ALLTRIM(cursor_4c_BuscaClasse.Codigos)
2157:                     loc_oAba.txt_4c_Prazos.Value = TratarNulo(cursor_4c_BuscaClasse.Prazos, 0)
2158:                 ENDIF
2159: 
2160:                 loc_oBusca.Release()
2161:             ENDIF
2162: 
2163:             IF USED("cursor_4c_BuscaClasse")
2164:                 USE IN cursor_4c_BuscaClasse
2165:             ENDIF
2166:         ENDIF
2167:     ENDPROC
2168: 
2169:     *==========================================================================
2170:     * AbrirLookupSubClasse - Select cSubClas,Texto From SigCdSCl Where
2171:     * Codigos=<classe> And nChkFols=1 (GetSubClass.Valid). Exige classe
2172:     * preenchida (mesma dependencia do legado).
2173:     *==========================================================================
2174:     PROTECTED PROCEDURE AbrirLookupSubClasse()
2175:         LOCAL loc_oAba, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2176:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2177:         loc_cClasse = ALLTRIM(loc_oAba.txt_4c_Class.Value)
2178: 
2179:         IF EMPTY(loc_cClasse)
2180:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar a Subclassifica" + CHR(231) + CHR(227) + "o.")
2181:         ELSE
2182:             IF USED("cursor_4c_BuscaSubClasse")
2183:                 USE IN cursor_4c_BuscaSubClasse
2184:             ENDIF
2185: 
2186:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2187:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2188:                 " AND nChkFols = 1 ORDER BY cSubClas"
2189:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasse")
2190: 
2191:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasse") OR RECCOUNT("cursor_4c_BuscaSubClasse") = 0
2192:                 MsgAviso("Nenhuma subclassifica" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2193:                 IF USED("cursor_4c_BuscaSubClasse")
2194:                     USE IN cursor_4c_BuscaSubClasse
2195:                 ENDIF
2196:             ELSE
2197:                 IF RECCOUNT("cursor_4c_BuscaSubClasse") = 1
2198:                     SELECT cursor_4c_BuscaSubClasse
2199:                     loc_oAba.txt_4c_SubClass.Value = ALLTRIM(cursor_4c_BuscaSubClasse.cSubClas)
2200:                     USE IN cursor_4c_BuscaSubClasse
2201:                 ELSE
2202:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2203:                     IF VARTYPE(loc_oBusca) = "O"
2204:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasse"
2205:                         loc_oBusca.this_cTitulo        = "Subclassifica" + CHR(231) + CHR(227) + "o"
2206:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2207:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2208:                         loc_oBusca.Show()
2209: 
2210:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasse")
2211:                             SELECT cursor_4c_BuscaSubClasse
2212:                             loc_oAba.txt_4c_SubClass.Value = ALLTRIM(cursor_4c_BuscaSubClasse.cSubClas)
2213:                         ENDIF
2214: 
2215:                         loc_oBusca.Release()
2216:                     ENDIF
2217: 
2218:                     IF USED("cursor_4c_BuscaSubClasse")
2219:                         USE IN cursor_4c_BuscaSubClasse
2220:                     ENDIF
2221:                 ENDIF
2222:             ENDIF
2223:         ENDIF
2224:     ENDPROC
2225: 
2226:     *==========================================================================
2227:     * AbrirLookupDepartamento - Select a.CodDep, b.Descricaos From SigCdSDp a
2228:     * Inner Join SigCdDpt b On a.CodDep=b.Codigos Where a.Codigos=<classe>
2229:     * And a.cSubClas=<subclasse> (GetCodDep/GetDesDep.Valid). Exige classe
2230:     * e subclasse preenchidas.
2231:     *==========================================================================
2232:     PROTECTED PROCEDURE AbrirLookupDepartamento()
2233:         LOCAL loc_oAba, loc_cClasse, loc_cSubClasse, loc_cSQL, loc_nResultado, loc_oBusca
2234:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2235:         loc_cClasse    = ALLTRIM(loc_oAba.txt_4c_Class.Value)
2236:         loc_cSubClasse = ALLTRIM(loc_oAba.txt_4c_SubClass.Value)
2237: 
2238:         IF EMPTY(loc_cClasse) OR EMPTY(loc_cSubClasse)
2239:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o e a Subclassifica" + CHR(231) + CHR(227) + "o antes de selecionar o Departamento.")
2240:         ELSE
2241:             IF USED("cursor_4c_BuscaDep")
2242:                 USE IN cursor_4c_BuscaDep
2243:             ENDIF
2244: 
2245:             loc_cSQL = "SELECT a.CodDep, b.Descricaos FROM SigCdSDp a" + ;
2246:                 " INNER JOIN SigCdDpt b ON a.CodDep = b.Codigos" + ;
2247:                 " WHERE a.Codigos = " + EscaparSQL(loc_cClasse) + ;
2248:                 " AND a.cSubClas = " + EscaparSQL(loc_cSubClasse)
2249:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaDep")
2250: 
2251:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaDep") OR RECCOUNT("cursor_4c_BuscaDep") = 0
2252:                 MsgAviso("Nenhum departamento dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2253:                 IF USED("cursor_4c_BuscaDep")
2254:                     USE IN cursor_4c_BuscaDep
2255:                 ENDIF
2256:             ELSE
2257:                 IF RECCOUNT("cursor_4c_BuscaDep") = 1
2258:                     SELECT cursor_4c_BuscaDep
2259:                     loc_oAba.txt_4c_CodDep.Value = ALLTRIM(cursor_4c_BuscaDep.CodDep)
2260:                     loc_oAba.txt_4c_DesDep.Value = ALLTRIM(cursor_4c_BuscaDep.Descricaos)
2261:                     USE IN cursor_4c_BuscaDep
2262:                 ELSE
2263:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2264:                     IF VARTYPE(loc_oBusca) = "O"
2265:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaDep"
2266:                         loc_oBusca.this_cTitulo        = "Departamento"
2267:                         loc_oBusca.mAddColuna("CodDep",     "", "C" + CHR(243) + "digo")
2268:                         loc_oBusca.mAddColuna("Descricaos", "", "Descri" + CHR(231) + CHR(227) + "o")
2269:                         loc_oBusca.Show()
2270: 
2271:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDep")
2272:                             SELECT cursor_4c_BuscaDep
2273:                             loc_oAba.txt_4c_CodDep.Value = ALLTRIM(cursor_4c_BuscaDep.CodDep)
2274:                             loc_oAba.txt_4c_DesDep.Value = ALLTRIM(cursor_4c_BuscaDep.Descricaos)
2275:                         ENDIF
2276: 
2277:                         loc_oBusca.Release()
2278:                     ENDIF
2279: 
2280:                     IF USED("cursor_4c_BuscaDep")
2281:                         USE IN cursor_4c_BuscaDep
2282:                     ENDIF
2283:                 ENDIF
2284:             ENDIF
2285:         ENDIF
2286:     ENDPROC
2287: 
2288:     *==========================================================================
2289:     * AbrirLookupSubClasseEntrada - Select cSubClas,Texto From SigCdSCl Where
2290:     * Codigos=<classe> And nChkAbes=1 (GetSubClassE.Valid - "Motivo da
2291:     * Abertura"). Exige classe preenchida (mesma dependencia do legado).
2292:     *==========================================================================
2293:     PROTECTED PROCEDURE AbrirLookupSubClasseEntrada()
2294:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2295:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2296:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2297:         loc_cClasse   = ALLTRIM(loc_oAbaDados.txt_4c_Class.Value)
2298: 
2299:         IF EMPTY(loc_cClasse)
2300:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar o Motivo da Abertura.")
2301:         ELSE
2302:             IF USED("cursor_4c_BuscaSubClasseE")
2303:                 USE IN cursor_4c_BuscaSubClasseE
2304:             ENDIF
2305: 
2306:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2307:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2308:                 " AND nChkAbes = 1 ORDER BY cSubClas"
2309:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasseE")
2310: 
2311:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasseE") OR RECCOUNT("cursor_4c_BuscaSubClasseE") = 0
2312:                 MsgAviso("Nenhum motivo de abertura dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2313:                 IF USED("cursor_4c_BuscaSubClasseE")
2314:                     USE IN cursor_4c_BuscaSubClasseE
2315:                 ENDIF
2316:             ELSE
2317:                 IF RECCOUNT("cursor_4c_BuscaSubClasseE") = 1
2318:                     SELECT cursor_4c_BuscaSubClasseE
2319:                     loc_oAbaOper.txt_4c_SubClassE.Value = ALLTRIM(cursor_4c_BuscaSubClasseE.cSubClas)
2320:                     USE IN cursor_4c_BuscaSubClasseE
2321:                 ELSE
2322:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2323:                     IF VARTYPE(loc_oBusca) = "O"
2324:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasseE"
2325:                         loc_oBusca.this_cTitulo        = "Motivo da Abertura"
2326:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2327:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2328:                         loc_oBusca.Show()
2329: 
2330:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasseE")
2331:                             SELECT cursor_4c_BuscaSubClasseE
2332:                             loc_oAbaOper.txt_4c_SubClassE.Value = ALLTRIM(cursor_4c_BuscaSubClasseE.cSubClas)
2333:                         ENDIF
2334: 
2335:                         loc_oBusca.Release()
2336:                     ENDIF
2337: 
2338:                     IF USED("cursor_4c_BuscaSubClasseE")
2339:                         USE IN cursor_4c_BuscaSubClasseE
2340:                     ENDIF
2341:                 ENDIF
2342:             ENDIF
2343:         ENDIF
2344:     ENDPROC
2345: 
2346:     *==========================================================================
2347:     * AbrirLookupSubClasseSaida - Select cSubClas,Texto From SigCdSCl Where
2348:     * Codigos=<classe> And nChkPars=1 (GetSubClassS.Valid - "Parecer Final").
2349:     * Exige classe preenchida (mesma dependencia do legado).
2350:     *==========================================================================
2351:     PROTECTED PROCEDURE AbrirLookupSubClasseSaida()
2352:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2353:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2354:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2355:         loc_cClasse   = ALLTRIM(loc_oAbaDados.txt_4c_Class.Value)
2356: 
2357:         IF EMPTY(loc_cClasse)
2358:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar o Parecer Final.")
2359:         ELSE
2360:             IF USED("cursor_4c_BuscaSubClasseS")
2361:                 USE IN cursor_4c_BuscaSubClasseS
2362:             ENDIF
2363: 
2364:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2365:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2366:                 " AND nChkPars = 1 ORDER BY cSubClas"
2367:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasseS")
2368: 
2369:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasseS") OR RECCOUNT("cursor_4c_BuscaSubClasseS") = 0
2370:                 MsgAviso("Nenhum parecer final dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2371:                 IF USED("cursor_4c_BuscaSubClasseS")
2372:                     USE IN cursor_4c_BuscaSubClasseS
2373:                 ENDIF
2374:             ELSE
2375:                 IF RECCOUNT("cursor_4c_BuscaSubClasseS") = 1
2376:                     SELECT cursor_4c_BuscaSubClasseS
2377:                     loc_oAbaOper.txt_4c_SubClassS.Value = ALLTRIM(cursor_4c_BuscaSubClasseS.cSubClas)
2378:                     USE IN cursor_4c_BuscaSubClasseS
2379:                 ELSE
2380:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2381:                     IF VARTYPE(loc_oBusca) = "O"
2382:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasseS"
2383:                         loc_oBusca.this_cTitulo        = "Parecer Final"
2384:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2385:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2386:                         loc_oBusca.Show()
2387: 
2388:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasseS")
2389:                             SELECT cursor_4c_BuscaSubClasseS
2390:                             loc_oAbaOper.txt_4c_SubClassS.Value = ALLTRIM(cursor_4c_BuscaSubClasseS.cSubClas)
2391:                         ENDIF
2392: 
2393:                         loc_oBusca.Release()
2394:                     ENDIF
2395: 
2396:                     IF USED("cursor_4c_BuscaSubClasseS")
2397:                         USE IN cursor_4c_BuscaSubClasseS
2398:                     ENDIF
2399:                 ENDIF
2400:             ENDIF
2401:         ENDIF
2402:     ENDPROC
2403: 
2404:     *==========================================================================
2405:     * AbrirLookupOperacao - Select Dopes From SigCdSOp Where Codigos=<coddep>
2406:     * (GetDopes.Valid). Exige departamento preenchido (mesma dependencia do
2407:     * legado - "Departamento invalido!!!").
2408:     *==========================================================================
2409:     PROTECTED PROCEDURE AbrirLookupOperacao()
2410:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cCodDep, loc_cSQL, loc_nResultado, loc_oBusca
2411:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2412:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2413:         loc_cCodDep   = ALLTRIM(loc_oAbaDados.txt_4c_CodDep.Value)
2414: 
2415:         IF EMPTY(loc_cCodDep)
2416:             MsgAviso("Departamento inv" + CHR(225) + "lido !!!")
2417:         ELSE
2418:             IF USED("cursor_4c_BuscaOperacao")
2419:                 USE IN cursor_4c_BuscaOperacao
2420:             ENDIF
2421: 
2422:             loc_cSQL = "SELECT Dopes FROM SigCdSOp" + ;
2423:                 " WHERE Codigos = " + EscaparSQL(loc_cCodDep) + ;
2424:                 " ORDER BY Dopes"
2425:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaOperacao")
2426: 
2427:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaOperacao") OR RECCOUNT("cursor_4c_BuscaOperacao") = 0
2428:                 MsgAviso("Nenhuma opera" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel para este departamento.")
2429:                 IF USED("cursor_4c_BuscaOperacao")
2430:                     USE IN cursor_4c_BuscaOperacao
2431:                 ENDIF
2432:             ELSE
2433:                 IF RECCOUNT("cursor_4c_BuscaOperacao") = 1
2434:                     SELECT cursor_4c_BuscaOperacao
2435:                     loc_oAbaOper.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
2436:                     USE IN cursor_4c_BuscaOperacao
2437:                 ELSE
2438:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2439:                     IF VARTYPE(loc_oBusca) = "O"
2440:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaOperacao"
2441:                         loc_oBusca.this_cTitulo        = "Opera" + CHR(231) + CHR(227) + "o"
2442:                         loc_oBusca.mAddColuna("Dopes", "", "C" + CHR(243) + "digo")
2443:                         loc_oBusca.Show()
2444: 
2445:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOperacao")
2446:                             SELECT cursor_4c_BuscaOperacao
2447:                             loc_oAbaOper.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
2448:                         ENDIF
2449: 
2450:                         loc_oBusca.Release()
2451:                     ENDIF
2452: 
2453:                     IF USED("cursor_4c_BuscaOperacao")
2454:                         USE IN cursor_4c_BuscaOperacao
2455:                     ENDIF
2456:                 ENDIF
2457:             ENDIF
2458:         ENDIF
2459:     ENDPROC
2460: 
2461:     *==========================================================================
2462:     * AbrirLookupNumeroTransacao - Select a.Emps,a.Dopes,a.Numes,a.Datas,
2463:     * a.Notas,b.Series,b.nFis,b.Emis From SigMvCab a Left Join SigMvNfi b On
2464:     * a.EmpDopNums=b.EmpDopNums Where a.Emps=<emp> And a.Dopes=<operacao> And
2465:     * (a.ContaOs=<conta> Or a.Contads=<conta>), com os filtros adicionais de
2466:     * ChkSubn/ChkPagos conforme nOPtBxas/nOPtPagos de SigCdSOp (GetNumes.Valid
2467:     * - regra #17: transcrever a formula/condicoes do legado literalmente).
2468:     * Preenche Numes + os 3 campos so-leitura (Serie/Nota/Data).
2469:     *==========================================================================
2470:     PROTECTED PROCEDURE AbrirLookupNumeroTransacao()
2471:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cCodDep, loc_cDopes, loc_cEmp, loc_cConta
2472:         LOCAL loc_cSQL, loc_nResultado, loc_oBusca, loc_cFiltroBxa, loc_cFiltroPag
2473:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2474:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2475:         loc_cCodDep   = ALLTRIM(loc_oAbaDados.txt_4c_CodDep.Value)
2476:         loc_cDopes    = ALLTRIM(loc_oAbaOper.txt_4c_Dopes.Value)
2477:         loc_cEmp      = ALLTRIM(loc_oAbaDados.txt_4c_Emp.Value)
2478:         loc_cConta    = ALLTRIM(loc_oAbaDados.txt_4c_CodCli.Value)
2479: 
2480:         IF EMPTY(loc_cCodDep)
2481:             MsgAviso("Departamento inv" + CHR(225) + "lido !!!")
2482:         ELSE
2483:             IF EMPTY(loc_cDopes)
2484:                 MsgAviso("Opera" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida !!!")
2485:             ELSE
2486:                 IF EMPTY(loc_cEmp)
2487:                     MsgAviso("Empresa inv" + CHR(225) + "lida !!!")
2488:                 ELSE
2489:                     IF USED("cursor_4c_BuscaSOpNum")
2490:                         USE IN cursor_4c_BuscaSOpNum
2491:                     ENDIF
2492: 
2493:                     loc_cSQL = "SELECT * FROM SigCdSOp WHERE Codigos = " + EscaparSQL(loc_cCodDep) + ;
2494:                         " AND Dopes = " + EscaparSQL(loc_cDopes)
2495:                     SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSOpNum")
2496: 
2497:                     IF !USED("cursor_4c_BuscaSOpNum") OR RECCOUNT("cursor_4c_BuscaSOpNum") = 0
2498:                         MsgAviso("Opera" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida !!!")
2499:                         IF USED("cursor_4c_BuscaSOpNum")
2500:                             USE IN cursor_4c_BuscaSOpNum
2501:                         ENDIF
2502:                     ELSE
2503:                         loc_cFiltroBxa = ""
2504:                         DO CASE
2505:                             CASE cursor_4c_BuscaSOpNum.nOPtBxas = 1
2506:                                 loc_cFiltroBxa = " AND a.ChkSubn = 1"
2507:                             CASE cursor_4c_BuscaSOpNum.nOPtBxas = 2
2508:                                 loc_cFiltroBxa = " AND a.ChkSubn = 0"
2509:                         ENDCASE
2510: 
2511:                         loc_cFiltroPag = ""
2512:                         DO CASE
2513:                             CASE cursor_4c_BuscaSOpNum.nOPtPagos = 1
2514:                                 loc_cFiltroPag = " AND a.ChkPagos = 1"
2515:                             CASE cursor_4c_BuscaSOpNum.nOPtPagos = 2
2516:                                 loc_cFiltroPag = " AND a.ChkPagos = 0"
2517:                         ENDCASE
2518: 
2519:                         USE IN cursor_4c_BuscaSOpNum
2520: 
2521:                         IF USED("cursor_4c_BuscaNumes")
2522:                             USE IN cursor_4c_BuscaNumes
2523:                         ENDIF
2524: 
2525:                         loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Datas, a.Notas, b.Series, b.nFis, b.Emis" + ;
2526:                             " FROM SigMvCab a LEFT JOIN SigMvNfi b ON a.EmpDopNums = b.EmpDopNums" + ;
2527:                             " WHERE a.Emps = " + EscaparSQL(loc_cEmp) + ;
2528:                             " AND a.Dopes = " + EscaparSQL(loc_cDopes) + ;
2529:                             " AND (a.ContaOs = " + EscaparSQL(loc_cConta) + ;
2530:                             " OR a.Contads = " + EscaparSQL(loc_cConta) + ")" + ;
2531:                             loc_cFiltroBxa + loc_cFiltroPag + ;
2532:                             " ORDER BY a.Numes"
2533:                         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaNumes")
2534: 
2535:                         IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaNumes") OR RECCOUNT("cursor_4c_BuscaNumes") = 0
2536:                             MsgAviso("Nenhuma transa" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel.")
2537:                             IF USED("cursor_4c_BuscaNumes")
2538:                                 USE IN cursor_4c_BuscaNumes
2539:                             ENDIF
2540:                         ELSE
2541:                             IF RECCOUNT("cursor_4c_BuscaNumes") = 1
2542:                                 SELECT cursor_4c_BuscaNumes
2543:                                 loc_oAbaOper.txt_4c_Numes.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Numes, ""))
2544:                                 loc_oAbaOper.txt_4c_Nota.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.nFis,  ""))
2545:                                 loc_oAbaOper.txt_4c_Serie.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Series, ""))
2546:                                 loc_oAbaOper.txt_4c_Data.Value  = IIF(ISNULL(cursor_4c_BuscaNumes.Emis), "", DTOC(cursor_4c_BuscaNumes.Emis))
2547:                                 USE IN cursor_4c_BuscaNumes
2548:                             ELSE
2549:                                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2550:                                 IF VARTYPE(loc_oBusca) = "O"
2551:                                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaNumes"
2552:                                     loc_oBusca.this_cTitulo        = "Transa" + CHR(231) + CHR(245) + "es"
2553:                                     loc_oBusca.mAddColuna("Numes", "", "C" + CHR(243) + "digo")
2554:                                     loc_oBusca.mAddColuna("Datas", "", "Data")
2555:                                     loc_oBusca.mAddColuna("Notas", "", "Docto")
2556:                                     loc_oBusca.Show()
2557: 
2558:                                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaNumes")
2559:                                         SELECT cursor_4c_BuscaNumes
2560:                                         loc_oAbaOper.txt_4c_Numes.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Numes, ""))
2561:                                         loc_oAbaOper.txt_4c_Nota.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.nFis,  ""))
2562:                                         loc_oAbaOper.txt_4c_Serie.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Series, ""))
2563:                                         loc_oAbaOper.txt_4c_Data.Value  = IIF(ISNULL(cursor_4c_BuscaNumes.Emis), "", DTOC(cursor_4c_BuscaNumes.Emis))
2564:                                     ENDIF
2565: 
2566:                                     loc_oBusca.Release()
2567:                                 ENDIF
2568: 
2569:                                 IF USED("cursor_4c_BuscaNumes")
2570:                                     USE IN cursor_4c_BuscaNumes
2571:                                 ENDIF
2572:                             ENDIF
2573:                         ENDIF
2574:                     ENDIF
2575:                 ENDIF
2576:             ENDIF
2577:         ENDIF
2578:     ENDPROC
2579: 
2580:     *==========================================================================
2581:     * Validar<Campo> - handlers de LostFocus (regra #47) para cada campo com
2582:     * lookup da aba Dados. Guarda this_lEmLookup evita reentrancia quando o
2583:     * picker modal rouba e devolve o foco (regra #37/#47).
2584:     *==========================================================================
2585:     PROCEDURE ValidarCodCli()
2586:         LOCAL loc_cValor
2587:         loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_CodCli.Value)
2588:         IF loc_cValor == THIS.this_cUltimoValidarCodCliValidado
2589:             RETURN
2590:         ENDIF
2591:         IF !THIS.this_lEmLookup
2592:             THIS.this_lEmLookup = .T.
2593:             THIS.AbrirBuscaCliente(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_CodCli, "Iclis")
2594:             THIS.this_lEmLookup = .F.
2595:         ENDIF
2596:         THIS.this_cUltimoValidarCodCliValidado = loc_cValor
2597:     ENDPROC
2598: 
2599:     PROCEDURE ValidarNomCli()
2600:         LOCAL loc_cValor
2601:         loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_NomCli.Value)
2602:         IF loc_cValor == THIS.this_cUltimoValidarNomCliValidado
2603:             RETURN
2604:         ENDIF
2605:         IF !THIS.this_lEmLookup
2606:             THIS.this_lEmLookup = .T.
2607:             THIS.AbrirBuscaCliente(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_NomCli, "Rclis")
2608:             THIS.this_lEmLookup = .F.
2609:         ENDIF
2610:         THIS.this_cUltimoValidarNomCliValidado = loc_cValor
2611:     ENDPROC
2612: 
2613:     PROCEDURE ValidarCpfCliente()
2614:         LOCAL loc_cValor
2615:         loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_Cpf.Value)
2616:         IF loc_cValor == THIS.this_cUltimoValidarCpfClienteValidado
2617:             RETURN
2618:         ENDIF
2619:         IF !THIS.this_lEmLookup
2620:             THIS.this_lEmLookup = .T.
2621:             THIS.AbrirBuscaCliente(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_Cpf, "Cpfs")
2622:             THIS.this_lEmLookup = .F.
2623:         ENDIF
2624:         THIS.this_cUltimoValidarCpfClienteValidado = loc_cValor
2625:     ENDPROC
2626: 
2627:     PROCEDURE ValidarClass()
2628:         LOCAL loc_cValor
2629:         loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_Class.Value)
2630:         IF loc_cValor == THIS.this_cUltimoValidarClassValidado
2631:             RETURN
2632:         ENDIF
2633:         IF !THIS.this_lEmLookup
2634:             THIS.this_lEmLookup = .T.
2635:             THIS.AbrirLookupClasse()
2636:             THIS.this_lEmLookup = .F.
2637:         ENDIF
2638:         THIS.this_cUltimoValidarClassValidado = loc_cValor
2639:     ENDPROC
2640: 
2641:     PROCEDURE ValidarSubClass()
2642:         LOCAL loc_cValor
2643:         loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_SubClass.Value)
2644:         IF loc_cValor == THIS.this_cUltimoValidarSubClassValidado
2645:             RETURN
2646:         ENDIF
2647:         IF !THIS.this_lEmLookup
2648:             THIS.this_lEmLookup = .T.
2649:             THIS.AbrirLookupSubClasse()
2650:             THIS.this_lEmLookup = .F.
2651:         ENDIF
2652:         THIS.this_cUltimoValidarSubClassValidado = loc_cValor
2653:     ENDPROC
2654: 
2655:     PROCEDURE ValidarCodDep()
2656:         LOCAL loc_cValor
2657:         loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_CodDep.Value)
2658:         IF loc_cValor == THIS.this_cUltimoValidarCodDepValidado
2659:             RETURN
2660:         ENDIF
2661:         IF !THIS.this_lEmLookup
2662:             THIS.this_lEmLookup = .T.
2663:             THIS.AbrirLookupDepartamento()
2664:             THIS.this_lEmLookup = .F.
2665:         ENDIF
2666:         THIS.this_cUltimoValidarCodDepValidado = loc_cValor
2667:     ENDPROC
2668: 
2669:     PROCEDURE ValidarDesDep()
2670:         LOCAL loc_cValor
2671:         loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_DesDep.Value)
2672:         IF loc_cValor == THIS.this_cUltimoValidarDesDepValidado
2673:             RETURN
2674:         ENDIF
2675:         IF !THIS.this_lEmLookup
2676:             THIS.this_lEmLookup = .T.
2677:             THIS.AbrirLookupDepartamento()
2678:             THIS.this_lEmLookup = .F.
2679:         ENDIF
2680:         THIS.this_cUltimoValidarDesDepValidado = loc_cValor
2681:     ENDPROC
2682: 
2683:     PROCEDURE ValidarPubl()
2684:         LOCAL loc_oAba
2685:         IF !THIS.this_lEmLookup
2686:             THIS.this_lEmLookup = .T.
2687:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2688:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_Publ, "SigCdFpb", "Cods", ;
2689:                 "Cods", "Descs", "Forma de Publicidade", loc_oAba.txt_4c_Publ, loc_oAba.txt_4c_DPubl)
2690:             THIS.this_lEmLookup = .F.
2691:         ENDIF
2692:     ENDPROC
2693: 
2694:     PROCEDURE ValidarDPubl()
2695:         LOCAL loc_oAba
2696:         IF !THIS.this_lEmLookup
2697:             THIS.this_lEmLookup = .T.
2698:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2699:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DPubl, "SigCdFpb", "Descs", ;
2700:                 "Cods", "Descs", "Forma de Publicidade", loc_oAba.txt_4c_Publ, loc_oAba.txt_4c_DPubl)
2701:             THIS.this_lEmLookup = .F.
2702:         ENDIF
2703:     ENDPROC
2704: 
2705:     PROCEDURE ValidarMotivos()
2706:         LOCAL loc_oAba
2707:         IF !THIS.this_lEmLookup
2708:             THIS.this_lEmLookup = .T.
2709:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2710:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c__Motivos, "SigCdMtv", "Cods", ;
2711:                 "Cods", "Descs", "Motivo", loc_oAba.txt_4c__Motivos, .NULL.)
2712:             THIS.this_lEmLookup = .F.
2713:         ENDIF
2714:     ENDPROC
2715: 
2716:     PROCEDURE ValidarDepEnv()
2717:         LOCAL loc_oAba
2718:         IF !THIS.this_lEmLookup
2719:             THIS.this_lEmLookup = .T.
2720:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2721:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DepEnv, "SigCdDpt", "Codigos", ;
2722:                 "Codigos", "Descricaos", "Departamento de Envio", loc_oAba.txt_4c_DepEnv, loc_oAba.txt_4c_DDepEnv)
2723:             THIS.this_lEmLookup = .F.
2724:         ENDIF
2725:     ENDPROC
2726: 
2727:     PROCEDURE ValidarDDepEnv()
2728:         LOCAL loc_oAba
2729:         IF !THIS.this_lEmLookup
2730:             THIS.this_lEmLookup = .T.
2731:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2732:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DDepEnv, "SigCdDpt", "Descricaos", ;
2733:                 "Codigos", "Descricaos", "Departamento de Envio", loc_oAba.txt_4c_DepEnv, loc_oAba.txt_4c_DDepEnv)
2734:             THIS.this_lEmLookup = .F.
2735:         ENDIF
2736:     ENDPROC
2737: 
2738:     PROCEDURE ValidarRespEnv()
2739:         LOCAL loc_oAba
2740:         IF !THIS.this_lEmLookup
2741:             THIS.this_lEmLookup = .T.
2742:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2743:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_RespEnv, "SigCdUsu", "Usuarios", ;
2744:                 "Usuarios", "ncomps", "Respons" + CHR(225) + "vel pelo Envio", loc_oAba.txt_4c_RespEnv, loc_oAba.txt_4c_DRespEnv)
2745:             THIS.this_lEmLookup = .F.
2746:         ENDIF
2747:     ENDPROC
2748: 
2749:     PROCEDURE ValidarDRespEnv()
2750:         LOCAL loc_oAba
2751:         IF !THIS.this_lEmLookup
2752:             THIS.this_lEmLookup = .T.
2753:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2754:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DRespEnv, "SigCdUsu", "ncomps", ;
2755:                 "Usuarios", "ncomps", "Respons" + CHR(225) + "vel pelo Envio", loc_oAba.txt_4c_RespEnv, loc_oAba.txt_4c_DRespEnv)
2756:             THIS.this_lEmLookup = .F.
2757:         ENDIF
2758:     ENDPROC
2759: 
2760:     PROCEDURE ValidarCodVen()
2761:         LOCAL loc_oAba
2762:         IF !THIS.this_lEmLookup
2763:             THIS.this_lEmLookup = .T.
2764:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2765:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodVen, "SigCdCli", "Iclis", ;
2766:                 "Iclis", "Rclis", "Vendedor", loc_oAba.txt_4c_CodVen, loc_oAba.txt_4c_NomVen)
2767:             THIS.this_lEmLookup = .F.
2768:         ENDIF
2769:     ENDPROC
2770: 
2771:     PROCEDURE ValidarNomVen()
2772:         LOCAL loc_oAba
2773:         IF !THIS.this_lEmLookup
2774:             THIS.this_lEmLookup = .T.
2775:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2776:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_NomVen, "SigCdCli", "Rclis", ;
2777:                 "Iclis", "Rclis", "Vendedor", loc_oAba.txt_4c_CodVen, loc_oAba.txt_4c_NomVen)
2778:             THIS.this_lEmLookup = .F.
2779:         ENDIF
2780:     ENDPROC
2781: 
2782:     PROCEDURE ValidarCodGer()
2783:         LOCAL loc_oAba
2784:         IF !THIS.this_lEmLookup
2785:             THIS.this_lEmLookup = .T.
2786:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2787:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodGer, "SigCdCli", "Iclis", ;
2788:                 "Iclis", "Rclis", "Respons" + CHR(225) + "vel", loc_oAba.txt_4c_CodGer, loc_oAba.txt_4c_NomGer)
2789:             THIS.this_lEmLookup = .F.
2790:         ENDIF
2791:     ENDPROC
2792: 
2793:     PROCEDURE ValidarNomGer()
2794:         LOCAL loc_oAba
2795:         IF !THIS.this_lEmLookup
2796:             THIS.this_lEmLookup = .T.
2797:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2798:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_NomGer, "SigCdCli", "Rclis", ;
2799:                 "Iclis", "Rclis", "Respons" + CHR(225) + "vel", loc_oAba.txt_4c_CodGer, loc_oAba.txt_4c_NomGer)
2800:             THIS.this_lEmLookup = .F.
2801:         ENDIF
2802:     ENDPROC
2803: 
2804:     PROCEDURE ValidarCodProd()
2805:         LOCAL loc_oAba
2806:         IF !THIS.this_lEmLookup
2807:             THIS.this_lEmLookup = .T.
2808:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2809:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodProd, "SigCdPro", "CPros", ;
2810:                 "CPros", "DPros", "Produto", loc_oAba.txt_4c_CodProd, loc_oAba.txt_4c_DesProd)
2811:             THIS.this_lEmLookup = .F.
2812:         ENDIF
2813:     ENDPROC
2814: 
2815:     PROCEDURE ValidarDesProd()
2816:         LOCAL loc_oAba
2817:         IF !THIS.this_lEmLookup
2818:             THIS.this_lEmLookup = .T.
2819:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2820:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DesProd, "SigCdPro", "DPros", ;
2821:                 "CPros", "DPros", "Produto", loc_oAba.txt_4c_CodProd, loc_oAba.txt_4c_DesProd)
2822:             THIS.this_lEmLookup = .F.
2823:         ENDIF
2824:     ENDPROC
2825: 
2826:     PROCEDURE ValidarCodCol()
2827:         LOCAL loc_oAba
2828:         IF !THIS.this_lEmLookup
2829:             THIS.this_lEmLookup = .T.
2830:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2831:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodCol, "SigCdCol", "colecoes", ;
2832:                 "colecoes", "descs", "Grupo de Venda", loc_oAba.txt_4c_CodCol, loc_oAba.txt_4c_DesCol)
2833:             THIS.this_lEmLookup = .F.
2834:         ENDIF
2835:     ENDPROC
2836: 
2837:     PROCEDURE ValidarDesCol()
2838:         LOCAL loc_oAba
2839:         IF !THIS.this_lEmLookup
2840:             THIS.this_lEmLookup = .T.
2841:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2842:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DesCol, "SigCdCol", "descs", ;
2843:                 "colecoes", "descs", "Grupo de Venda", loc_oAba.txt_4c_CodCol, loc_oAba.txt_4c_DesCol)
2844:             THIS.this_lEmLookup = .F.
2845:         ENDIF
2846:     ENDPROC
2847: 
2848:     PROCEDURE ValidarEmp()
2849:         LOCAL loc_oAba
2850:         IF !THIS.this_lEmLookup
2851:             THIS.this_lEmLookup = .T.
2852:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2853:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_Emp, "SigCdEmp", "Cemps", ;
2854:                 "Cemps", "Razas", "Sele" + CHR(231) + CHR(227) + "o de Empresa", loc_oAba.txt_4c_Emp, loc_oAba.txt_4c_Demp)
2855:             THIS.this_lEmLookup = .F.
2856:         ENDIF
2857:     ENDPROC
2858: 
2859:     PROCEDURE ValidarDemp()
2860:         LOCAL loc_oAba
2861:         IF !THIS.this_lEmLookup
2862:             THIS.this_lEmLookup = .T.
2863:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2864:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_Demp, "SigCdEmp", "Razas", ;
2865:                 "Cemps", "Razas", "Sele" + CHR(231) + CHR(227) + "o de Empresa", loc_oAba.txt_4c_Emp, loc_oAba.txt_4c_Demp)
2866:             THIS.this_lEmLookup = .F.
2867:         ENDIF
2868:     ENDPROC
2869: 
2870:     *==========================================================================
2871:     * Validar<Campo> - handlers de LostFocus (regra #47) da aba Operacao
2872:     * (pgf_4c_1.Page3 - PageOper do legado)
2873:     *==========================================================================
2874:     PROCEDURE ValidarSubClassE()
2875:         LOCAL loc_cValor
2876:         loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3.txt_4c_SubClassE.Value)
2877:         IF loc_cValor == THIS.this_cUltimoValidarSubClassEValidado
2878:             RETURN
2879:         ENDIF
2880:         IF !THIS.this_lEmLookup
2881:             THIS.this_lEmLookup = .T.
2882:             THIS.AbrirLookupSubClasseEntrada()
2883:             THIS.this_lEmLookup = .F.
2884:         ENDIF
2885:         THIS.this_cUltimoValidarSubClassEValidado = loc_cValor
2886:     ENDPROC
2887: 
2888:     PROCEDURE ValidarSubClassS()
2889:         LOCAL loc_cValor
2890:         loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3.txt_4c_SubClassS.Value)
2891:         IF loc_cValor == THIS.this_cUltimoValidarSubClassSValidado
2892:             RETURN
2893:         ENDIF
2894:         IF !THIS.this_lEmLookup
2895:             THIS.this_lEmLookup = .T.
2896:             THIS.AbrirLookupSubClasseSaida()
2897:             THIS.this_lEmLookup = .F.
2898:         ENDIF
2899:         THIS.this_cUltimoValidarSubClassSValidado = loc_cValor
2900:     ENDPROC
2901: 
2902:     PROCEDURE ValidarDopes()
2903:         LOCAL loc_cValor
2904:         loc_cValor = ALLTRIM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3.txt_4c_Dopes.Value)
2905:         IF loc_cValor == THIS.this_cUltimoValidarDopesValidado
2906:             RETURN
2907:         ENDIF
2908:         IF !THIS.this_lEmLookup
2909:             THIS.this_lEmLookup = .T.
2910:             THIS.AbrirLookupOperacao()
2911:             THIS.this_lEmLookup = .F.
2912:         ENDIF
2913:         THIS.this_cUltimoValidarDopesValidado = loc_cValor
2914:     ENDPROC
2915: 
2916:     PROCEDURE ValidarNumes()
2917:         LOCAL loc_cValor
2918:         loc_cValor = ALLTRIM(TRANSFORM(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3.txt_4c_Numes.Value))
2919:         IF loc_cValor == THIS.this_cUltimoValidarNumesValidado
2920:             RETURN
2921:         ENDIF
2922:         IF !THIS.this_lEmLookup
2923:             THIS.this_lEmLookup = .T.
2924:             THIS.AbrirLookupNumeroTransacao()
2925:             THIS.this_lEmLookup = .F.
2926:         ENDIF
2927:         THIS.this_cUltimoValidarNumesValidado = loc_cValor
2928:     ENDPROC
2929: 
2930:     *==========================================================================
2931:     * BtnSubnivelClick - Abre o Acompanhamento Operacional (FormSIGMVMVT)
2932:     * para a transacao da linha selecionada na grade da aba Gerada (legado:
2933:     * cmdSubnivel.btnSubNivel.Click -> Do Form SigMvMvt With .f.,
2934:     * crTmpSacLg.Emps, crTmpSacLg.Dopes, crTmpSacLg.Numes - nao-modal).
2935:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2936:     *==========================================================================
2937:     PROCEDURE BtnSubnivelClick()
2938:         LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_oForm
2939: 
2940:         IF USED("cursor_4c_Gerada") AND !EOF("cursor_4c_Gerada")
2941:             SELECT cursor_4c_Gerada
2942:             loc_cEmps  = ALLTRIM(cursor_4c_Gerada.Emps)
2943:             loc_cDopes = ALLTRIM(cursor_4c_Gerada.Dopes)
2944:             loc_nNumes = cursor_4c_Gerada.Numes
2945: 
2946:             TRY
2947:                 loc_oForm = CREATEOBJECT("FormSIGMVMVT", .F., loc_cEmps, loc_cDopes, loc_nNumes)
2948:                 IF VARTYPE(loc_oForm) = "O"
2949:                     loc_oForm.Show()
2950:                 ENDIF
2951:             CATCH TO loException
2952:                 MostrarErro("Erro ao abrir o Acompanhamento Operacional:" + CHR(13) + ;
2953:                     loException.Message, "Formsigatsac.BtnSubnivelClick")
2954:             ENDTRY
2955:         ENDIF
2956:     ENDPROC
2957: 
2958:     *==========================================================================
2959:     * BtnIncluirClick - Prepara BO/Form para INCLUSAO e vai para a Page2
2960:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2961:     *==========================================================================
2962:     PROCEDURE BtnIncluirClick()
2963:         THIS.this_oBusinessObject.NovoRegistro()
2964:         THIS.LimparCampos()
2965:         THIS.this_cModoAtual = "INCLUIR"
2966:         THIS.HabilitarCampos(.T.)
2967:         THIS.AjustarBotoesPorModo()
2968:         THIS.AlternarPagina(2)
2969:     ENDPROC
2970: 
2971:     *==========================================================================
2972:     * BtnVisualizarClick - Carrega o atendimento selecionado na grade em
2973:     * modo somente leitura (coluna Numos de cursor_4c_Dados eh a chave)
2974:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2975:     *==========================================================================
2976:     PROCEDURE BtnVisualizarClick()
2977:         LOCAL loc_nNumos
2978:         loc_nNumos = 0
2979: 
2980:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
2981:             SELECT cursor_4c_Dados
2982:             loc_nNumos = cursor_4c_Dados.Numos
2983:         ENDIF
2984: 
2985:         IF loc_nNumos = 0
2986:             MsgAviso("Selecione um atendimento para visualizar.")
2987:         ELSE
2988:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
2989:                 THIS.this_cModoAtual = "VISUALIZAR"
2990:                 THIS.BOParaForm()
2991:                 THIS.HabilitarCampos(.F.)
2992:                 THIS.AjustarBotoesPorModo()
2993:                 THIS.AlternarPagina(2)
2994:             ENDIF
2995:         ENDIF
2996:     ENDPROC
2997: 
2998:     *==========================================================================
2999:     * BtnAlterarClick - Carrega o atendimento selecionado na grade para
3000:     * edicao (coluna Numos de cursor_4c_Dados eh a chave)
3001:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3002:     *==========================================================================
3003:     PROCEDURE BtnAlterarClick()
3004:         LOCAL loc_nNumos
3005:         loc_nNumos = 0
3006: 
3007:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
3008:             SELECT cursor_4c_Dados
3009:             loc_nNumos = cursor_4c_Dados.Numos
3010:         ENDIF
3011: 
3012:         IF loc_nNumos = 0
3013:             MsgAviso("Selecione um atendimento para alterar.")
3014:         ELSE
3015:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
3016:                 THIS.this_oBusinessObject.EditarRegistro()
3017:                 THIS.this_cModoAtual = "ALTERAR"
3018:                 THIS.BOParaForm()
3019:                 THIS.HabilitarCampos(.T.)
3020:                 THIS.AjustarBotoesPorModo()
3021:                 THIS.AlternarPagina(2)
3022:             ENDIF
3023:         ENDIF
3024:     ENDPROC
3025: 
3026:     *==========================================================================
3027:     * BtnExcluirClick - Exclui o atendimento selecionado na grade, com
3028:     * confirmacao previa (coluna Numos de cursor_4c_Dados eh a chave)
3029:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3030:     *==========================================================================
3031:     PROCEDURE BtnExcluirClick()
3032:         LOCAL loc_nNumos
3033:         loc_nNumos = 0
3034: 
3035:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
3036:             SELECT cursor_4c_Dados
3037:             loc_nNumos = cursor_4c_Dados.Numos
3038:         ENDIF
3039: 
3040:         IF loc_nNumos = 0
3041:             MsgAviso("Selecione um atendimento para excluir.")
3042:         ELSE
3043:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
3044:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do atendimento [" + ;
3045:                         TRANSFORM(loc_nNumos) + "]?", "Confirmar Exclus" + CHR(227) + "o")
3046:                     IF THIS.this_oBusinessObject.Excluir()
3047:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
3048:                         THIS.CarregarLista()
3049:                     ENDIF
3050:                 ENDIF
3051:             ENDIF
3052:         ENDIF
3053:     ENDPROC
3054: 
3055:     *==========================================================================
3056:     * BtnBuscarClick - Entra em modo BUSCAR (busca por exemplo - legado:
3057:     * msv_procurar, acionado pelo botao "Procurar" com pcEscolha='PROCURAR').
3058:     * SO os campos getOS/getCodCli (plprocurar=.T. no dump) ficam editaveis
3059:     * (ver HabilitarCampos); quem executa a procura eh o Confirmar
3060:     * (BtnSalvarClick -> ExecutarBuscaPorExemplo).
3061:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3062:     *==========================================================================
3063:     PROCEDURE BtnBuscarClick()
3064:         THIS.this_oBusinessObject.NovoRegistro()
3065: 
3066:         *-- Modo ANTES de LimparCampos/HabilitarCampos - ver comentario
3067:         *-- acima sobre os dois campos plprocurar
3068:         THIS.this_cModoAtual = "BUSCAR"
3069: 
3070:         THIS.LimparCampos()
3071:         THIS.HabilitarCampos(.T.)
3072:         THIS.AjustarBotoesPorModo()
3073:         THIS.AlternarPagina(2)
3074: 
3075:         MsgInfo("Informe o n" + CHR(250) + "mero do atendimento ou o c" + CHR(243) + ;
3076:             "digo do cliente e clique em Confirmar para procurar.", ;
3077:             "Procurar Atendimento")
3078:     ENDPROC
3079: 
3080:     *==========================================================================
3081:     * ExecutarBuscaPorExemplo - Procura o atendimento pelo numero (getOS) ou,
3082:     * na ausencia deste, pelo codigo do cliente (getCodCli) - legado:
3083:     * msv_procurar faz Seek por NumOs e, se vazio, por CodClis. Achado,
3084:     * carrega o registro em modo ALTERAR (permite edicao, como o legado
3085:     * faz ao reposicionar o cursor no registro encontrado).
3086:     *==========================================================================
3087:     PROTECTED PROCEDURE ExecutarBuscaPorExemplo()
3088:         LOCAL loc_oAba, loc_nNumos, loc_cCodCli, loc_cSQL, loc_nResultado
3089: 
3090:         TRY
3091:             loc_oAba    = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3092:             loc_nNumos  = loc_oAba.txt_4c_OS.Value
3093:             loc_cCodCli = ALLTRIM(loc_oAba.txt_4c_CodCli.Value)
3094: 
3095:             IF (VARTYPE(loc_nNumos) != "N" OR loc_nNumos = 0) AND !EMPTY(loc_cCodCli)
3096:                 IF USED("cursor_4c_BuscaOS")
3097:                     USE IN cursor_4c_BuscaOS
3098:                 ENDIF
3099: 
3100:                 loc_cSQL = "SELECT TOP 1 Numos FROM SigCdSos" + ;
3101:                     " WHERE CodClis = " + EscaparSQL(loc_cCodCli) + ;
3102:                     " ORDER BY Numos DESC"
3103:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaOS")
3104: 
3105:                 IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaOS") AND RECCOUNT("cursor_4c_BuscaOS") > 0
3106:                     loc_nNumos = cursor_4c_BuscaOS.Numos
3107:                 ELSE
3108:                     loc_nNumos = 0
3109:                 ENDIF
3110: 
3111:                 IF USED("cursor_4c_BuscaOS")
3112:                     USE IN cursor_4c_BuscaOS
3113:                 ENDIF
3114:             ENDIF
3115: 
3116:             IF VARTYPE(loc_nNumos) != "N" OR loc_nNumos = 0
3117:                 MsgAviso("Informe o n" + CHR(250) + "mero do atendimento ou o c" + CHR(243) + ;
3118:                     "digo do cliente para procurar.")
3119:             ELSE
3120:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
3121:                     THIS.this_oBusinessObject.EditarRegistro()
3122:                     THIS.this_cModoAtual = "ALTERAR"
3123:                     THIS.BOParaForm()
3124:                     THIS.HabilitarCampos(.T.)
3125:                     THIS.AjustarBotoesPorModo()
3126:                 ENDIF
3127:             ENDIF
3128: 
3129:         CATCH TO loException
3130:             MostrarErro("Erro ao procurar o atendimento:" + CHR(13) + ;
3131:                 loException.Message + CHR(13) + ;
3132:                 "Linha: " + TRANSFORM(loException.LineNo), ;
3133:                 "Formsigatsac.ExecutarBuscaPorExemplo")
3134:         ENDTRY
3135:     ENDPROC
3136: 
3137:     *==========================================================================
3138:     * BtnSalvarClick - Confirmar. Em modo BUSCAR executa a procura por
3139:     * exemplo; em INCLUIR/ALTERAR valida os campos obrigatorios do legado
3140:     * (Salva.Click: getCodCli e getClass - regra #17, transcrito literal)
3141:     * e grava via FormParaBO()/Salvar(). Falha ja reportada pelo
3142:     * BusinessBase (regra #20) - so completamos quando nao reportou.
3143:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3144:     *==========================================================================
3145:     PROCEDURE BtnSalvarClick()
3146:         IF THIS.this_cModoAtual == "BUSCAR"
3147:             THIS.ExecutarBuscaPorExemplo()
3148:         ELSE
3149:             IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
3150:                 MsgAviso("Nada a confirmar neste modo.")
3151:             ELSE
3152:                 IF THIS.FormParaBO()
3153:                     IF THIS.this_oBusinessObject.Salvar()
3154:                         MsgInfo("Atendimento salvo com sucesso!")
3155:                         THIS.AlternarPagina(1)
3156:                     ELSE
3157:                         IF !THIS.this_oBusinessObject.this_lErroExibido
3158:                             MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + ;
3159:                                 "vel gravar o atendimento.", "Confirmar")
3160:                         ENDIF
3161:                     ENDIF
3162:                 ENDIF
3163:             ENDIF
3164:         ENDIF
3165:     ENDPROC
3166: 
3167:     *==========================================================================
3168:     * BtnCancelarClick - Volta para a Lista sem gravar (AlternarPagina(1)
3169:     * ja reposiciona this_cModoAtual = "LISTA" e recarrega a grade)
3170:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3171:     *==========================================================================
3172:     PROCEDURE BtnCancelarClick()
3173:         THIS.AlternarPagina(1)
3174:     ENDPROC
3175: 
3176:     *==========================================================================
3177:     * BtnEncerrarClick - Fecha o formulario (botao Encerrar da Lista)
3178:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3179:     *==========================================================================
3180:     PROCEDURE BtnEncerrarClick()
3181:         THIS.Release()
3182:     ENDPROC
3183: 
3184:     *==========================================================================
3185:     * FormParaBO - Transfere os campos da aba Dados (Page2.pgf_4c_1.Page1)
3186:     * para o BO, antes de Salvar(). Valida CodCli e Class (legado:
3187:     * Pagina.Dados.Grupo_Salva.Salva.Click, primeiras duas checagens -
3188:     * regra #17, transcrito literal; as demais checagens dependem das
3189:     * abas Solucoes/Operacao, nao migradas nesta fase).
3190:     *==========================================================================
3191:     PROTECTED PROCEDURE FormParaBO()
3192:         LOCAL loc_oAba, loc_cPrior, loc_lResultado
3193:         loc_lResultado = .F.
3194:         loc_oAba       = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3195: 
3196:         IF EMPTY(ALLTRIM(loc_oAba.txt_4c_CodCli.Value))
3197:             MsgAviso("C" + CHR(243) + "digo do Cliente Inv" + CHR(225) + "lido !!")
3198:             loc_oAba.txt_4c_CodCli.SetFocus()
3199:         ELSE
3200:             IF EMPTY(ALLTRIM(loc_oAba.txt_4c_Class.Value))
3201:                 MsgAviso("A Classifica" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida !!")
3202:                 loc_oAba.txt_4c_Class.SetFocus()
3203:             ELSE
3204:                 WITH THIS.this_oBusinessObject
3205:                     .this_cCodClis   = ALLTRIM(loc_oAba.txt_4c_CodCli.Value)
3206:                     .this_cClass     = ALLTRIM(loc_oAba.txt_4c_Class.Value)
3207:                     .this_nPrazocls  = loc_oAba.txt_4c_Prazos.Value
3208:                     .this_cObss      = ALLTRIM(loc_oAba.obj_4c_MemObs.Value)
3209:                     .this_cSubClass  = ALLTRIM(loc_oAba.txt_4c_SubClass.Value)
3210:                     .this_dDtAberts  = ConverterParaData(loc_oAba.txt_4c_DtAbert.Value)
3211:                     .this_cHrAberts  = ALLTRIM(loc_oAba.txt_4c_HrAbert.Value)
3212:                     .this_cAtends    = ALLTRIM(loc_oAba.txt_4c_Atend.Value)
3213:                     .this_cPubls     = ALLTRIM(loc_oAba.txt_4c_Publ.Value)
3214:                     .this_cMotivos   = ALLTRIM(loc_oAba.txt_4c__Motivos.Value)
3215:                     .this_cDepEnv    = ALLTRIM(loc_oAba.txt_4c_DepEnv.Value)
3216:                     .this_cRespEnv   = ALLTRIM(loc_oAba.txt_4c_RespEnv.Value)
3217:                     .this_cCodDeps   = ALLTRIM(loc_oAba.txt_4c_CodDep.Value)
3218:                     .this_cCodGers   = ALLTRIM(loc_oAba.txt_4c_CodGer.Value)
3219:                     .this_cCodVens   = ALLTRIM(loc_oAba.txt_4c_CodVen.Value)
3220:                     .this_nNQtdes    = loc_oAba.txt_4c_Qtdes.Value
3221:                     .this_cCPros     = ALLTRIM(loc_oAba.txt_4c_CodProd.Value)
3222:                     .this_cColecoes  = ALLTRIM(loc_oAba.txt_4c_CodCol.Value)
3223:                     .this_cEmps      = ALLTRIM(loc_oAba.txt_4c_Emp.Value)
3224:                     .this_cAtdEncs   = ALLTRIM(loc_oAba.txt_4c_AtdEnc.Value)
3225:                     .this_dDtEncs    = ConverterParaData(loc_oAba.txt_4c_DtEnc.Value)
3226:                     .this_cHrEncs    = ALLTRIM(loc_oAba.txt_4c_HrEnc.Value)
3227: 
3228:                     IF THIS.this_cModoAtual == "INCLUIR"
3229:                         .this_nNumos = loc_oAba.txt_4c_OS.Value
3230:                     ENDIF
3231: 
3232:                     *-- Prioridade: combo exibe o texto, BO guarda "1"/"2"/"3"
3233:                     loc_cPrior = ALLTRIM(loc_oAba.cbo_4c_Prioridade.Value)
3234:                     DO CASE
3235:                         CASE loc_cPrior == "1 - Baixa"
3236:                             .this_cPriors = "1"
3237:                         CASE loc_cPrior == "2 - M" + CHR(233) + "dia"
3238:                             .this_cPriors = "2"
3239:                         CASE loc_cPrior == "3 - Alta"
3240:                             .this_cPriors = "3"
3241:                         OTHERWISE

*-- Linhas 3257 a 3300:
3257:     * re-obtidos aqui por JOIN, pois vem de outras tabelas (regra PILAR 2:
3258:     * SigCdSos so tem o codigo).
3259:     *==========================================================================
3260:     PROTECTED PROCEDURE BOParaForm()
3261:         LOCAL loc_oAba, loc_cPrior
3262:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3263: 
3264:         loc_oAba.txt_4c_OS.Value        = THIS.this_oBusinessObject.this_nNumos
3265:         loc_oAba.txt_4c_CodCli.Value    = THIS.this_oBusinessObject.this_cCodClis
3266:         loc_oAba.txt_4c_Class.Value     = THIS.this_oBusinessObject.this_cClass
3267:         loc_oAba.txt_4c_Prazos.Value    = THIS.this_oBusinessObject.this_nPrazocls
3268:         loc_oAba.obj_4c_MemObs.Value    = THIS.this_oBusinessObject.this_cObss
3269:         loc_oAba.txt_4c_SubClass.Value  = THIS.this_oBusinessObject.this_cSubClass
3270:         loc_oAba.txt_4c_DtAbert.Value   = ConverterParaData(THIS.this_oBusinessObject.this_dDtAberts)
3271:         loc_oAba.txt_4c_HrAbert.Value   = THIS.this_oBusinessObject.this_cHrAberts
3272:         loc_oAba.txt_4c_Atend.Value     = THIS.this_oBusinessObject.this_cAtends
3273:         loc_oAba.txt_4c_Publ.Value      = THIS.this_oBusinessObject.this_cPubls
3274:         loc_oAba.txt_4c__Motivos.Value  = THIS.this_oBusinessObject.this_cMotivos
3275:         loc_oAba.txt_4c_DepEnv.Value    = THIS.this_oBusinessObject.this_cDepEnv
3276:         loc_oAba.txt_4c_RespEnv.Value   = THIS.this_oBusinessObject.this_cRespEnv
3277:         loc_oAba.txt_4c_CodDep.Value    = THIS.this_oBusinessObject.this_cCodDeps
3278:         loc_oAba.txt_4c_CodGer.Value    = THIS.this_oBusinessObject.this_cCodGers
3279:         loc_oAba.txt_4c_CodVen.Value    = THIS.this_oBusinessObject.this_cCodVens
3280:         loc_oAba.txt_4c_Qtdes.Value     = THIS.this_oBusinessObject.this_nNQtdes
3281:         loc_oAba.txt_4c_CodProd.Value   = THIS.this_oBusinessObject.this_cCPros
3282:         loc_oAba.txt_4c_CodCol.Value    = THIS.this_oBusinessObject.this_cColecoes
3283:         loc_oAba.txt_4c_Emp.Value       = THIS.this_oBusinessObject.this_cEmps
3284:         loc_oAba.txt_4c_AtdEnc.Value    = THIS.this_oBusinessObject.this_cAtdEncs
3285:         loc_oAba.txt_4c_DtEnc.Value     = ConverterParaData(THIS.this_oBusinessObject.this_dDtEncs)
3286:         loc_oAba.txt_4c_HrEnc.Value     = THIS.this_oBusinessObject.this_cHrEncs
3287: 
3288:         *-- Prioridade: BO guarda "1"/"2"/"3" em this_cPriors; o combo exibe
3289:         *-- o texto completo (RowSourceType=1) - casar pelo 1o caractere
3290:         loc_cPrior = ALLTRIM(THIS.this_oBusinessObject.this_cPriors)
3291:         DO CASE
3292:             CASE LEFT(loc_cPrior, 1) = "1"
3293:                 loc_oAba.cbo_4c_Prioridade.Value = "1 - Baixa"
3294:             CASE LEFT(loc_cPrior, 1) = "2"
3295:                 loc_oAba.cbo_4c_Prioridade.Value = "2 - M" + CHR(233) + "dia"
3296:             CASE LEFT(loc_cPrior, 1) = "3"
3297:                 loc_oAba.cbo_4c_Prioridade.Value = "3 - Alta"
3298:             OTHERWISE
3299:                 loc_oAba.cbo_4c_Prioridade.Value = ""
3300:         ENDCASE

*-- Linhas 3322 a 3451:
3322:     * CarregarDescricaoCliente - Preenche Nome/Cpf/Ddd/Tel1/Tel2 do cliente
3323:     * a partir do codigo (SigCdCli). Esses campos nao existem em SigCdSos.
3324:     *==========================================================================
3325:     PROTECTED PROCEDURE CarregarDescricaoCliente(par_cCodigo)
3326:         LOCAL loc_oAba, loc_cSQL, loc_nResultado
3327:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3328: 
3329:         loc_oAba.txt_4c_NomCli.Value = ""
3330:         loc_oAba.txt_4c_Cpf.Value    = ""
3331:         loc_oAba.txt_4c_Ddd.Value    = ""
3332:         loc_oAba.txt_4c_Tel1.Value   = ""
3333:         loc_oAba.txt_4c_Tel2.Value   = ""
3334: 
3335:         TRY
3336:             IF !EMPTY(ALLTRIM(par_cCodigo))
3337:                 IF USED("cursor_4c_DescCliente")
3338:                     USE IN cursor_4c_DescCliente
3339:                 ENDIF
3340: 
3341:                 loc_cSQL = "SELECT Rclis, Cpfs, Ddds, Tel1s, Tel2s FROM SigCdCli" + ;
3342:                     " WHERE Iclis = " + EscaparSQL(ALLTRIM(par_cCodigo))
3343:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescCliente")
3344: 
3345:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescCliente") AND RECCOUNT("cursor_4c_DescCliente") > 0
3346:                     SELECT cursor_4c_DescCliente
3347:                     loc_oAba.txt_4c_NomCli.Value = ALLTRIM(TratarNulo(Rclis, ""))
3348:                     loc_oAba.txt_4c_Cpf.Value    = ALLTRIM(TratarNulo(Cpfs,  ""))
3349:                     loc_oAba.txt_4c_Ddd.Value    = ALLTRIM(TratarNulo(Ddds,  ""))
3350:                     loc_oAba.txt_4c_Tel1.Value   = ALLTRIM(TratarNulo(Tel1s, ""))
3351:                     loc_oAba.txt_4c_Tel2.Value   = ALLTRIM(TratarNulo(Tel2s, ""))
3352:                 ENDIF
3353: 
3354:                 IF USED("cursor_4c_DescCliente")
3355:                     USE IN cursor_4c_DescCliente
3356:                 ENDIF
3357:             ENDIF
3358:         CATCH TO loException
3359:             MostrarErro("Erro ao carregar descri" + CHR(231) + CHR(227) + "o do cliente:" + CHR(13) + ;
3360:                 loException.Message, "Formsigatsac.CarregarDescricaoCliente")
3361:         ENDTRY
3362:     ENDPROC
3363: 
3364:     *==========================================================================
3365:     * ObterDescricaoPorCodigo - Helper generico para reler a descricao de um
3366:     * campo de lookup ao carregar um registro existente (Alterar/Visualizar).
3367:     * SigCdSos so guarda o codigo; a descricao vem de outra tabela.
3368:     *==========================================================================
3369:     PROTECTED PROCEDURE ObterDescricaoPorCodigo(par_cTabela, par_cCampoCod, par_cValor, par_cCampoDesc)
3370:         LOCAL loc_cSQL, loc_nResultado, loc_cCursor, loc_cDescricao
3371:         loc_cDescricao = ""
3372: 
3373:         TRY
3374:             IF !EMPTY(ALLTRIM(par_cValor))
3375:                 loc_cCursor = "cursor_4c_Descricao"
3376:                 IF USED(loc_cCursor)
3377:                     USE IN (loc_cCursor)
3378:                 ENDIF
3379: 
3380:                 loc_cSQL = "SELECT " + par_cCampoDesc + " FROM " + par_cTabela + ;
3381:                     " WHERE " + par_cCampoCod + " = " + EscaparSQL(ALLTRIM(par_cValor))
3382:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
3383: 
3384:                 IF loc_nResultado >= 0 AND USED(loc_cCursor) AND RECCOUNT(loc_cCursor) > 0
3385:                     SELECT (loc_cCursor)
3386:                     loc_cDescricao = ALLTRIM(TratarNulo(EVALUATE(par_cCampoDesc), ""))
3387:                 ENDIF
3388: 
3389:                 IF USED(loc_cCursor)
3390:                     USE IN (loc_cCursor)
3391:                 ENDIF
3392:             ENDIF
3393:         CATCH TO loException
3394:             MostrarErro("Erro ao obter descri" + CHR(231) + CHR(227) + "o (" + par_cTabela + "):" + CHR(13) + ;
3395:                 loException.Message, "Formsigatsac.ObterDescricaoPorCodigo")
3396:             loc_cDescricao = ""
3397:         ENDTRY
3398: 
3399:         RETURN loc_cDescricao
3400:     ENDPROC
3401: 
3402:     *==========================================================================
3403:     * HabilitarCampos - Habilita/desabilita os campos editaveis da aba Dados
3404:     * - txt_4c_OS/txt_4c_CodCli: editaveis no INCLUIR e no BUSCAR (legado:
3405:     *   getOS/getCodCli.When = INSERIR/PROCURAR, plprocurar = .T. no dump)
3406:     * - Ddd/Tel1/Tel2/Cpf/DtAbert/HrAbert/Atend: sempre .F. (legado: When=.F.,
3407:     *   preenchidos so por lookup/sistema, nunca digitados)
3408:     * - AtdEnc/DtEnc/HrEnc: sempre .F. (so alterados pelo fluxo de Encerramento)
3409:     * - CodFor/NomFor: ja ficam .F. fixo desde ConfigurarPaginaDados
3410:     *==========================================================================
3411:     PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
3412:         LOCAL loc_oAba, loc_lEdita, loc_lProcura, loc_lChave
3413:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3414: 
3415:         *-- Regra: em modo BUSCAR (busca por exemplo - msv_procurar do
3416:         *-- legado), SO os dois campos plprocurar=.T. do dump (getOS/
3417:         *-- getCodCli) ficam editaveis; os demais permanecem desabilitados
3418:         *-- mesmo com par_lHabilitar = .T.
3419:         loc_lProcura = (THIS.this_cModoAtual == "BUSCAR")
3420:         loc_lEdita   = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .F.) AND !loc_lProcura
3421:         loc_lChave   = (loc_lEdita AND THIS.this_cModoAtual == "INCLUIR") OR loc_lProcura
3422: 
3423:         loc_oAba.txt_4c_OS.Enabled         = loc_lChave
3424:         loc_oAba.txt_4c_CodCli.Enabled     = loc_lEdita OR loc_lProcura
3425: 
3426:         loc_oAba.txt_4c_NomCli.Enabled     = loc_lEdita
3427:         loc_oAba.txt_4c_Cpf.Enabled        = loc_lEdita
3428:         loc_oAba.txt_4c_Class.Enabled      = loc_lEdita
3429:         loc_oAba.txt_4c_Prazos.Enabled     = loc_lEdita
3430:         loc_oAba.obj_4c_MemObs.Enabled     = loc_lEdita
3431:         loc_oAba.txt_4c_SubClass.Enabled   = loc_lEdita
3432:         loc_oAba.txt_4c_Publ.Enabled       = loc_lEdita
3433:         loc_oAba.txt_4c_DPubl.Enabled      = loc_lEdita
3434:         loc_oAba.txt_4c__Motivos.Enabled   = loc_lEdita
3435:         loc_oAba.cbo_4c_Prioridade.Enabled = loc_lEdita
3436:         loc_oAba.txt_4c_DepEnv.Enabled     = loc_lEdita
3437:         loc_oAba.txt_4c_DDepEnv.Enabled    = loc_lEdita
3438:         loc_oAba.txt_4c_RespEnv.Enabled    = loc_lEdita
3439:         loc_oAba.txt_4c_DRespEnv.Enabled   = loc_lEdita
3440:         loc_oAba.txt_4c_CodDep.Enabled     = loc_lEdita
3441:         loc_oAba.txt_4c_DesDep.Enabled     = loc_lEdita
3442:         loc_oAba.txt_4c_CodGer.Enabled     = loc_lEdita
3443:         loc_oAba.txt_4c_NomGer.Enabled     = loc_lEdita
3444:         loc_oAba.txt_4c_CodVen.Enabled     = loc_lEdita
3445:         loc_oAba.txt_4c_NomVen.Enabled     = loc_lEdita
3446:         loc_oAba.txt_4c_Qtdes.Enabled      = loc_lEdita
3447:         loc_oAba.txt_4c_CodProd.Enabled    = loc_lEdita
3448:         loc_oAba.txt_4c_DesProd.Enabled    = loc_lEdita
3449:         loc_oAba.txt_4c_CodCol.Enabled     = loc_lEdita
3450:         loc_oAba.txt_4c_DesCol.Enabled     = loc_lEdita
3451:         loc_oAba.txt_4c_Emp.Enabled        = loc_lEdita

*-- Linhas 3468 a 3511:
3468:     * DtAbert/HrAbert/Atend sao preenchidos com os valores padrao do sistema
3469:     * (data/hora atual, usuario logado) - legado: campos nunca digitados.
3470:     *==========================================================================
3471:     PROTECTED PROCEDURE LimparCampos()
3472:         LOCAL loc_oAba
3473:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3474: 
3475:         loc_oAba.txt_4c_OS.Value         = 0
3476:         loc_oAba.txt_4c_CodCli.Value     = ""
3477:         loc_oAba.txt_4c_NomCli.Value     = ""
3478:         loc_oAba.txt_4c_Cpf.Value        = ""
3479:         loc_oAba.txt_4c_Ddd.Value        = ""
3480:         loc_oAba.txt_4c_Tel1.Value       = ""
3481:         loc_oAba.txt_4c_Tel2.Value       = ""
3482:         loc_oAba.txt_4c_Class.Value      = ""
3483:         loc_oAba.txt_4c_Prazos.Value     = 0
3484:         loc_oAba.obj_4c_MemObs.Value     = ""
3485:         loc_oAba.txt_4c_SubClass.Value   = ""
3486:         loc_oAba.txt_4c_DtAbert.Value    = DATE()
3487:         loc_oAba.txt_4c_HrAbert.Value    = PADL(ALLTRIM(TRANSFORM(HOUR(DATETIME()))), 2, "0") + ;
3488:             ":" + PADL(ALLTRIM(TRANSFORM(MINUTE(DATETIME()))), 2, "0")
3489:         loc_oAba.txt_4c_Atend.Value      = IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")
3490:         loc_oAba.txt_4c_Publ.Value       = ""
3491:         loc_oAba.txt_4c_DPubl.Value      = ""
3492:         loc_oAba.txt_4c__Motivos.Value   = ""
3493:         loc_oAba.cbo_4c_Prioridade.Value = ""
3494:         loc_oAba.txt_4c_DepEnv.Value     = ""
3495:         loc_oAba.txt_4c_DDepEnv.Value    = ""
3496:         loc_oAba.txt_4c_RespEnv.Value    = ""
3497:         loc_oAba.txt_4c_DRespEnv.Value   = ""
3498:         loc_oAba.txt_4c_CodDep.Value     = ""
3499:         loc_oAba.txt_4c_DesDep.Value     = ""
3500:         loc_oAba.txt_4c_CodGer.Value     = ""
3501:         loc_oAba.txt_4c_NomGer.Value     = ""
3502:         loc_oAba.txt_4c_CodVen.Value     = ""
3503:         loc_oAba.txt_4c_NomVen.Value     = ""
3504:         loc_oAba.txt_4c_Qtdes.Value      = 0
3505:         loc_oAba.txt_4c_CodProd.Value    = ""
3506:         loc_oAba.txt_4c_DesProd.Value    = ""
3507:         loc_oAba.txt_4c_CodCol.Value     = ""
3508:         loc_oAba.txt_4c_DesCol.Value     = ""
3509:         loc_oAba.txt_4c_Emp.Value        = ""
3510:         loc_oAba.txt_4c_Demp.Value       = ""
3511:         loc_oAba.txt_4c_AtdEnc.Value     = ""

*-- Linhas 3520 a 3598:
3520:     * AjustarBotoesPorModo - Ajusta o botao Confirmar da aba Dados conforme
3521:     * o modo atual. INCLUIR/ALTERAR: habilitado | VISUALIZAR: desabilitado
3522:     *==========================================================================
3523:     PROCEDURE AjustarBotoesPorModo()
3524:         LOCAL loc_oPagina, loc_lEditando
3525:         loc_oPagina   = THIS.pgf_4c_Paginas.Page2
3526:         *-- BUSCAR entra aqui pois o Confirmar eh quem executa a busca
3527:         *-- por exemplo (msv_procurar do legado) - ver ExecutarBuscaPorExemplo
3528:         loc_lEditando = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "BUSCAR")
3529: 
3530:         IF PEMSTATUS(loc_oPagina, "cnt_4c_BotoesAcao", 5)
3531:             IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Confirmar", 5)
3532:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = loc_lEditando OR (THIS.this_cModoAtual = "EXCLUIR")
3533:             ENDIF
3534:             IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Cancelar", 5)
3535:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled = .T.
3536:             ENDIF
3537:         ENDIF
3538:     ENDPROC
3539: 
3540:     *==========================================================================
3541:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
3542:     * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
3543:     *==========================================================================
3544:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
3545:         LOCAL loc_nI, loc_oObjeto, loc_nP
3546: 
3547:         FOR loc_nI = 1 TO par_oContainer.ControlCount
3548:             loc_oObjeto = par_oContainer.Controls(loc_nI)
3549: 
3550:             IF VARTYPE(loc_oObjeto) = "O"
3551:                 *-- obj_4c_CmdSubnivel nasce oculto de proposito (legado so
3552:                 *-- mostra com Eof()=.F. - ver ConfigurarPgPgGerada/
3553:                 *-- CarregarGradeGerada); nao forcar Visible aqui
3554:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5) AND !INLIST(loc_oObjeto.Name, "obj_4c_CmdSubnivel")
3555:                     loc_oObjeto.Visible = .T.
3556:                 ENDIF
3557: 
3558:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
3559:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
3560:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
3561:                     ENDFOR
3562:                 ENDIF
3563: 
3564:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
3565:                     THIS.TornarControlesVisiveis(loc_oObjeto)
3566:                 ENDIF
3567:             ENDIF
3568:         ENDFOR
3569:     ENDPROC
3570: 
3571:     *==========================================================================
3572:     * Destroy - Libera recursos ao fechar o formulario
3573:     *==========================================================================
3574:     PROCEDURE Destroy()
3575:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
3576:             THIS.this_oBusinessObject = .NULL.
3577:         ENDIF
3578: 
3579:         IF USED("cursor_4c_Dados")
3580:             USE IN cursor_4c_Dados
3581:         ENDIF
3582: 
3583:         IF USED("cursor_4c_DescCliente")
3584:             USE IN cursor_4c_DescCliente
3585:         ENDIF
3586: 
3587:         IF USED("cursor_4c_Descricao")
3588:             USE IN cursor_4c_Descricao
3589:         ENDIF
3590: 
3591:         IF USED("cursor_4c_Gerada")
3592:             USE IN cursor_4c_Gerada
3593:         ENDIF
3594: 
3595:         DODEFAULT()
3596:     ENDPROC
3597: 
3598: ENDDEFINE


### BO (C:\4c\projeto\app\classes\sigatsacBO.prg):
*====================================================================
* sigatsacBO.prg
*
* Business Object para Cadastro de Atendimentos
* Tabela: SigCdSos
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS sigatsacBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigCdSos)
    this_nPrazocls   = 0     && prazocls  numeric(3,0)
    this_nNumos      = 0     && numos     numeric(10,0) - PK
    this_cCodClis    = ""    && codclis   char(10)
    this_cOcors      = ""    && ocors     char(40)
    this_cPubls      = ""    && publs     char(3)
    this_cClass      = ""    && class     char(20)
    this_dDtAberts   = {}    && dtaberts  datetime
    this_cHrAberts   = ""    && hraberts  char(5)
    this_cAtends     = ""    && atends    char(10)
    this_cObss       = ""    && obss      text
    this_cAtdEncs    = ""    && atdencs   char(10)
    this_dDtEncs     = {}    && dtencs    datetime
    this_cHrEncs     = ""    && hrencs    char(5)
    this_cEmps       = ""    && emps      char(3)
    this_cOperas     = ""    && operas    char(10)
    this_nTpOpes     = 0     && tpopes    numeric(1,0)
    this_cCidChaves  = ""    && cidchaves char(20)
    this_cCodDeps    = ""    && coddeps   char(10)
    this_cCodGers    = ""    && codgers   char(10)
    this_cCodVens    = ""    && codvens   char(10)
    this_cColecoes   = ""    && colecoes  char(10)
    this_cCPros      = ""    && cpros     char(14)
    this_cSubClass   = ""    && subclass  char(50)
    this_cDopes      = ""    && dopes     char(20)
    this_nNQtdes     = 0     && nqtdes    numeric(9,3)
    this_nNumes      = 0     && numes     numeric(6,0)
    this_cSubClassE  = ""    && subclasse char(50)
    this_cSubClassS  = ""    && subclasss char(50)
    this_cPriors     = ""    && priors    char(10)
    this_cRespEnv    = ""    && respenv   char(10)
    this_cDepEnv     = ""    && depenv    char(10)
    this_cCodigos    = ""    && codigos   char(15)
    this_nNumLotes   = 0     && numlotes  numeric(8,0)
    this_cMotivos    = ""    && motivos   char(10)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSos"
            THIS.this_cCampoChave = "numos"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "sigatsacBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Popula cursor_4c_Dados para a grade da Pagina Lista
    * Colunas/legendas EXATAS do AddCursor + pColuna do Init legado
    * (SIGATSAC.SCX, linhas ~4081-4093): Numos, DtAberts, Cpfs, Rclis,
    * Atends, CodDeps, Class, ChkOpe, Priors, UltAtends.
    *
    * Legado (Init, modo normal): pcFiltro inicia em "1" e o SELECT so
    * devolve linha quando ?m.pcFiltro = "0" - a grade abre VAZIA de
    * proposito, esperando o usuario informar um filtro e acionar Buscar
    * (regra #35a). Sem par_cFiltro, reproduz-se isso com WHERE 1 = 0.
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_cWhere, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
            loc_cWhere = ALLTRIM(par_cFiltro)
        ELSE
            loc_cWhere = "1 = 0"
        ENDIF

        TRY
            IF USED("cursor_4c_Dados")
                USE IN cursor_4c_Dados
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT a.Numos, a.DtAberts, b.Cpfs, b.RClis AS Rclis,
                    a.Atends, a.CodDeps, a.Class,
                    SPACE(3) AS ChkOpe, a.Priors, SPACE(10) AS UltAtends
                FROM SigCdSOs a
                INNER JOIN SigCdCli b ON a.CodClis = b.Iclis
                WHERE <<loc_cWhere>>
                ORDER BY a.Numos
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")

            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao buscar atendimentos:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, "sigatsacBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN TRANSFORM(THIS.this_nNumos)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_nPrazocls   = TratarNulo(prazocls,  0)
                THIS.this_nNumos      = TratarNulo(numos,     0)
                THIS.this_cCodClis    = TratarNulo(codclis,   "")
                THIS.this_cOcors      = TratarNulo(ocors,     "")
                THIS.this_cPubls      = TratarNulo(publs,     "")
                THIS.this_cClass      = TratarNulo(class,     "")
                THIS.this_dDtAberts   = TratarNulo(dtaberts,  {})
                THIS.this_cHrAberts   = TratarNulo(hraberts,  "")
                THIS.this_cAtends     = TratarNulo(atends,    "")
                THIS.this_cObss       = TratarNulo(obss,      "")
                THIS.this_cAtdEncs    = TratarNulo(atdencs,   "")
                THIS.this_dDtEncs     = TratarNulo(dtencs,    {})
                THIS.this_cHrEncs     = TratarNulo(hrencs,    "")
                THIS.this_cEmps       = TratarNulo(emps,      "")
                THIS.this_cOperas     = TratarNulo(operas,    "")
                THIS.this_nTpOpes     = TratarNulo(tpopes,    0)
                THIS.this_cCidChaves  = TratarNulo(cidchaves, "")
                THIS.this_cCodDeps    = TratarNulo(coddeps,   "")
                THIS.this_cCodGers    = TratarNulo(codgers,   "")
                THIS.this_cCodVens    = TratarNulo(codvens,   "")
                THIS.this_cColecoes   = TratarNulo(colecoes,  "")
                THIS.this_cCPros      = TratarNulo(cpros,     "")
                THIS.this_cSubClass   = TratarNulo(subclass,  "")
                THIS.this_cDopes      = TratarNulo(dopes,     "")
                THIS.this_nNQtdes     = TratarNulo(nqtdes,    0)
                THIS.this_nNumes      = TratarNulo(numes,     0)
                THIS.this_cSubClassE  = TratarNulo(subclasse, "")
                THIS.this_cSubClassS  = TratarNulo(subclasss, "")
                THIS.this_cPriors     = TratarNulo(priors,    "")
                THIS.this_cRespEnv    = TratarNulo(respenv,   "")
                THIS.this_cDepEnv     = TratarNulo(depenv,    "")
                THIS.this_cCodigos    = TratarNulo(codigos,   "")
                THIS.this_nNumLotes   = TratarNulo(numlotes,  0)
                THIS.this_cMotivos    = TratarNulo(motivos,   "")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "sigatsacBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigCdSos
    * cidchaves (char(20) NOT NULL) recebe chave unica via fUniqueIds()
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(THIS.this_cCidChaves))
                THIS.this_cCidChaves = fUniqueIds()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigCdSos (
                    prazocls, numos, codclis, ocors, publs, class, dtaberts, hraberts,
                    atends, obss, atdencs, dtencs, hrencs, emps, operas, tpopes,
                    cidchaves, coddeps, codgers, codvens, colecoes, cpros, subclass,
                    dopes, nqtdes, numes, subclasse, subclasss, priors, respenv,
                    depenv, codigos, numlotes, motivos
                )
                VALUES (
                    <<FormatarNumeroSQL(THIS.this_nPrazocls, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nNumos, 0)>>,
                    <<EscaparSQL(THIS.this_cCodClis)>>,
                    <<EscaparSQL(THIS.this_cOcors)>>,
                    <<EscaparSQL(THIS.this_cPubls)>>,
                    <<EscaparSQL(THIS.this_cClass)>>,
                    <<FormatarDataSQL(THIS.this_dDtAberts)>>,
                    <<EscaparSQL(THIS.this_cHrAberts)>>,
                    <<EscaparSQL(THIS.this_cAtends)>>,
                    <<EscaparSQL(THIS.this_cObss)>>,
                    <<EscaparSQL(THIS.this_cAtdEncs)>>,
                    <<FormatarDataSQL(THIS.this_dDtEncs)>>,
                    <<EscaparSQL(THIS.this_cHrEncs)>>,
                    <<EscaparSQL(THIS.this_cEmps)>>,
                    <<EscaparSQL(THIS.this_cOperas)>>,
                    <<FormatarNumeroSQL(THIS.this_nTpOpes, 0)>>,
                    <<EscaparSQL(THIS.this_cCidChaves)>>,
                    <<EscaparSQL(THIS.this_cCodDeps)>>,
                    <<EscaparSQL(THIS.this_cCodGers)>>,
                    <<EscaparSQL(THIS.this_cCodVens)>>,
                    <<EscaparSQL(THIS.this_cColecoes)>>,
                    <<EscaparSQL(THIS.this_cCPros)>>,
                    <<EscaparSQL(THIS.this_cSubClass)>>,
                    <<EscaparSQL(THIS.this_cDopes)>>,
                    <<FormatarNumeroSQL(THIS.this_nNQtdes, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nNumes, 0)>>,
                    <<EscaparSQL(THIS.this_cSubClassE)>>,
                    <<EscaparSQL(THIS.this_cSubClassS)>>,
                    <<EscaparSQL(THIS.this_cPriors)>>,
                    <<EscaparSQL(THIS.this_cRespEnv)>>,
                    <<EscaparSQL(THIS.this_cDepEnv)>>,
                    <<EscaparSQL(THIS.this_cCodigos)>>,
                    <<FormatarNumeroSQL(THIS.this_nNumLotes, 0)>>,
                    <<EscaparSQL(THIS.this_cMotivos)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "sigatsacBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigCdSos
    * cidchaves NAO eh atualizado (chave gerada apenas na inclusao)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigCdSos
                SET prazocls  = <<FormatarNumeroSQL(THIS.this_nPrazocls, 0)>>,
                    codclis   = <<EscaparSQL(THIS.this_cCodClis)>>,
                    ocors     = <<EscaparSQL(THIS.this_cOcors)>>,
                    publs     = <<EscaparSQL(THIS.this_cPubls)>>,
                    class     = <<EscaparSQL(THIS.this_cClass)>>,
                    dtaberts  = <<FormatarDataSQL(THIS.this_dDtAberts)>>,
                    hraberts  = <<EscaparSQL(THIS.this_cHrAberts)>>,
                    atends    = <<EscaparSQL(THIS.this_cAtends)>>,
                    obss      = <<EscaparSQL(THIS.this_cObss)>>,
                    atdencs   = <<EscaparSQL(THIS.this_cAtdEncs)>>,
                    dtencs    = <<FormatarDataSQL(THIS.this_dDtEncs)>>,
                    hrencs    = <<EscaparSQL(THIS.this_cHrEncs)>>,
                    emps      = <<EscaparSQL(THIS.this_cEmps)>>,
                    operas    = <<EscaparSQL(THIS.this_cOperas)>>,
                    tpopes    = <<FormatarNumeroSQL(THIS.this_nTpOpes, 0)>>,
                    coddeps   = <<EscaparSQL(THIS.this_cCodDeps)>>,
                    codgers   = <<EscaparSQL(THIS.this_cCodGers)>>,
                    codvens   = <<EscaparSQL(THIS.this_cCodVens)>>,
                    colecoes  = <<EscaparSQL(THIS.this_cColecoes)>>,
                    cpros     = <<EscaparSQL(THIS.this_cCPros)>>,
                    subclass  = <<EscaparSQL(THIS.this_cSubClass)>>,
                    dopes     = <<EscaparSQL(THIS.this_cDopes)>>,
                    nqtdes    = <<FormatarNumeroSQL(THIS.this_nNQtdes, 3)>>,
                    numes     = <<FormatarNumeroSQL(THIS.this_nNumes, 0)>>,
                    subclasse = <<EscaparSQL(THIS.this_cSubClassE)>>,
                    subclasss = <<EscaparSQL(THIS.this_cSubClassS)>>,
                    priors    = <<EscaparSQL(THIS.this_cPriors)>>,
                    respenv   = <<EscaparSQL(THIS.this_cRespEnv)>>,
                    depenv    = <<EscaparSQL(THIS.this_cDepEnv)>>,
                    codigos   = <<EscaparSQL(THIS.this_cCodigos)>>,
                    numlotes  = <<FormatarNumeroSQL(THIS.this_nNumLotes, 0)>>,
                    motivos   = <<EscaparSQL(THIS.this_cMotivos)>>
                WHERE numos = <<FormatarNumeroSQL(THIS.this_nNumos, 0)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "sigatsacBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui registro da tabela SigCdSos pela chave numos
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSos WHERE numos = " + FormatarNumeroSQL(THIS.this_nNumos, 0)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao excluir atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "sigatsacBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega registro de SigCdSos pela chave numos
    * Chamado por BtnAlterarClick/BtnVisualizarClick/BtnExcluirClick
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_nCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF

            loc_cSQL = "SELECT prazocls, numos, codclis, ocors, publs, class, dtaberts," + ;
                " hraberts, atends, obss, atdencs, dtencs, hrencs, emps, operas, tpopes," + ;
                " cidchaves, coddeps, codgers, codvens, colecoes, cpros, subclass, dopes," + ;
                " nqtdes, numes, subclasse, subclasss, priors, respenv, depenv, codigos," + ;
                " numlotes, motivos" + ;
                " FROM SigCdSos WHERE numos = " + FormatarNumeroSQL(par_nCodigo, 0)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Carrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                    THIS.this_lNovoRegistro = .F.
                ELSE
                    MsgAviso("Atendimento n" + CHR(227) + "o encontrado!")
                ENDIF

                IF USED("cursor_4c_Carrega")
                    USE IN cursor_4c_Carrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar:" + CHR(13) + loException.Message, "sigatsacBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

