# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (28)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_CABECALHO. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [GRID-HEADER] Header Caption 'Código' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: , Descrs. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Descrição' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: , Descrs. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Usuário' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: , Descrs. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Data Entrada' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: , Descrs. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Nº Registros' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: , Descrs. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Descrição' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: , Descrs. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [LAYOUT-POSITION] Controle 'Vendedor' (parent: SIGMLMLM.Pagina.Dados): Top original=125 vs migrado 'txt_4c_Vendedor' Top=215 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Cidade' (parent: SIGMLMLM.Pagina.Dados): Top original=449 vs migrado 'lbl_4c_Cidade' Top=542 (diff=93px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Cidade' (parent: SIGMLMLM.Pagina.Dados): Left original=159 vs migrado 'lbl_4c_Cidade' Left=95 (diff=64px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Empresa' (parent: SIGMLMLM.Pagina.Dados): Top original=75 vs migrado 'txt_4c_Empresa' Top=165 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'RazaoSocial' (parent: SIGMLMLM.Pagina.Dados): Top original=299 vs migrado 'chk_4c_RazaoSocial' Top=393 (diff=94px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Profissao' (parent: SIGMLMLM.Pagina.Dados): Top original=175 vs migrado 'lbl_4c_ProfissaoOrfao' Top=689 (diff=514px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Profissao' (parent: SIGMLMLM.Pagina.Dados): Left original=159 vs migrado 'lbl_4c_ProfissaoOrfao' Left=74 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'CodEmpresa' (parent: SIGMLMLM.Pagina.Dados): Top original=75 vs migrado 'txt_4c_CodEmpresa' Top=165 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Nome' (parent: SIGMLMLM.Pagina.Dados): Top original=274 vs migrado 'lbl_4c_Nomes' Top=368 (diff=94px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Nome' (parent: SIGMLMLM.Pagina.Dados): Left original=159 vs migrado 'lbl_4c_Nomes' Left=96 (diff=63px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'CepI' (parent: SIGMLMLM.Pagina.Dados): Top original=374 vs migrado 'txt_4c_CepI' Top=464 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'CepF' (parent: SIGMLMLM.Pagina.Dados): Top original=374 vs migrado 'txt_4c_CepF' Top=464 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Cadastro' (parent: SIGMLMLM.Pagina.Dados): Top original=100 vs migrado 'txt_4c_Cadastro' Top=190 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Classificai' (parent: SIGMLMLM.Pagina.Dados): Top original=150 vs migrado 'txt_4c_ClassificaI' Top=240 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'RegiaoI' (parent: SIGMLMLM.Pagina.Dados): Top original=399 vs migrado 'txt_4c_RegiaoI' Top=489 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'regiaoF' (parent: SIGMLMLM.Pagina.Dados): Top original=399 vs migrado 'txt_4c_RegiaoF' Top=489 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'SelTudo' (parent: SIGMLMLM.Pagina.Dados): Top original=175 vs migrado 'cmd_4c_SelTudo' Top=265 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Limpa' (parent: SIGMLMLM.Pagina.Dados): Top original=15 vs migrado 'cmd_4c_LimpaDados' Top=105 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Apaga' (parent: SIGMLMLM.Pagina.Dados): Top original=219 vs migrado 'cmd_4c_Apaga' Top=309 (diff=90px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Conjuge' (parent: SIGMLMLM.Pagina.Dados): Top original=324 vs migrado 'chk_4c_Conjuge' Top=418 (diff=94px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigMlMlm.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (3655 linhas total):

*-- Linhas 25 a 147:
25:     *===========================================================================
26:     * Init - Inicializa o formulario
27:     * REGRA CRITICA: Apenas RETURN DODEFAULT()
28:     * FormBase.Init() ja chama InicializarForm() - NAO duplicar a chamada!
29:     *===========================================================================
30:     PROCEDURE Init()
31:         RETURN DODEFAULT()
32:     ENDPROC
33: 
34:     *===========================================================================
35:     * InicializarForm - Configura estrutura completa
36:     * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
37:     *===========================================================================
38:     PROTECTED PROCEDURE InicializarForm()
39:         LOCAL loc_lSucesso
40:         loc_lSucesso = .F.
41: 
42:         TRY
43:             THIS.this_oBusinessObject = CREATEOBJECT("SigMlMlmBO")
44: 
45:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
46:                 MostrarErro("Erro ao criar SigMlMlmBO" + CHR(13) + ;
47:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
48:                     "FormSigMlMlm.InicializarForm")
49:             ELSE
50:                 THIS.ConfigurarPageFrame()
51:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
52:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
53:                 THIS.pgf_4c_Paginas.Visible = .T.
54:                 THIS.pgf_4c_Paginas.ActivePage = 1
55:                 THIS.this_cModoAtual = "LISTA"
56: 
57:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
58:                     THIS.CarregarLista()
59:                 ENDIF
60: 
61:                 loc_lSucesso = .T.
62:             ENDIF
63: 
64:         CATCH TO loException
65:             MostrarErro("Erro ao inicializar FormSigMlMlm:" + CHR(13) + ;
66:                 loException.Message + CHR(13) + ;
67:                 "Linha: " + TRANSFORM(loException.LineNo), ;
68:                 "FormSigMlMlm.InicializarForm")
69:         ENDTRY
70: 
71:         RETURN loc_lSucesso
72:     ENDPROC
73: 
74:     *===========================================================================
75:     * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
76:     * Top=-29 para esconder abas; controles compensam +29 no Top
77:     *===========================================================================
78:     PROTECTED PROCEDURE ConfigurarPageFrame()
79:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
80: 
81:         WITH THIS.pgf_4c_Paginas
82:             .PageCount = 2
83:             .Top       = -29
84:             .Left      = 0
85:             .Width     = THIS.Width
86:             .Height    = THIS.Height + 29
87:             .Tabs      = .F.
88:             .Visible   = .T.
89: 
90:             .Page1.Caption   = "Lista"
91:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
92:             .Page1.BackColor = RGB(255, 255, 255)
93: 
94:             .Page2.Caption   = "Dados"
95:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
96:             .Page2.BackColor = RGB(255, 255, 255)
97:         ENDWITH
98: 
99:         THIS.ConfigurarPaginaLista()
100:         THIS.ConfigurarPaginaDados()
101:     ENDPROC
102: 
103:     *===========================================================================
104:     * ConfigurarPaginaLista - Estrutura completa da Page1 (Lista)
105:     * Grid + Container Botoes CRUD (Grupo_op) + Container Saida (Grupo_Saida)
106:     *===========================================================================
107:     PROTECTED PROCEDURE ConfigurarPaginaLista()
108:         LOCAL loc_oPagina
109:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
110: 
111:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
112: 
113:         *-- Container Cabecalho (cntSombra no legado) - PRIMEIRO AddObject da pagina
114:         *-- Top=29 (0+29 compensacao PageFrame)
115:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
116:         WITH loc_oPagina.cnt_4c_Cabecalho
117:             .Top         = 29
118:             .Left        = 0
119:             .Width       = THIS.Width
120:             .Height      = 80
121:             .BackColor   = RGB(100, 100, 100)
122:             .BorderWidth = 0
123:             .Visible     = .T.
124: 
125:             .AddObject("lbl_4c_Sombra", "Label")
126:             WITH .lbl_4c_Sombra
127:                 .Caption   = THIS.Caption
128:                 .Top       = 15
129:                 .Left      = 10
130:                 .Width     = THIS.Width
131:                 .Height    = 40
132:                 .FontName  = "Tahoma"
133:                 .FontSize  = 16
134:                 .FontBold  = .T.
135:                 .ForeColor = RGB(0, 0, 0)
136:                 .BackStyle = 0
137:                 .AutoSize  = .F.
138:                 .Visible   = .T.
139:             ENDWITH
140: 
141:             .AddObject("lbl_4c_Titulo", "Label")
142:             WITH .lbl_4c_Titulo
143:                 .Caption   = THIS.Caption
144:                 .Top       = 18
145:                 .Left      = 10
146:                 .Width     = THIS.Width
147:                 .Height    = 46

*-- Linhas 191 a 412:
191:             .AutoSize        = .F.
192:             .Visible         = .T.
193:         ENDWITH
194:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
195: 
196:         *-- Botao Visualizar (legado: Consultar, Left=81)
197:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
198:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
199:             .Caption         = "Visualizar"
200:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
201:             .PicturePosition = 13
202:             .Top             = 5
203:             .Left            = 80
204:             .Width           = 75
205:             .Height          = 75
206:             .FontName        = "Tahoma"
207:             .FontBold        = .T.
208:             .FontItalic      = .T.
209:             .FontSize        = 8
210:             .ForeColor       = RGB(90, 90, 90)
211:             .BackColor       = RGB(255, 255, 255)
212:             .Themes          = .F.
213:             .SpecialEffect   = 0
214:             .MousePointer    = 15
215:             .WordWrap        = .T.
216:             .AutoSize        = .F.
217:             .Visible         = .T.
218:         ENDWITH
219:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
220: 
221:         *-- Botao Alterar (legado: Alterar, Left=157)
222:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
223:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
224:             .Caption         = "Alterar"
225:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
226:             .PicturePosition = 13
227:             .Top             = 5
228:             .Left            = 155
229:             .Width           = 75
230:             .Height          = 75
231:             .FontName        = "Tahoma"
232:             .FontBold        = .T.
233:             .FontItalic      = .T.
234:             .FontSize        = 8
235:             .ForeColor       = RGB(90, 90, 90)
236:             .BackColor       = RGB(255, 255, 255)
237:             .Themes          = .F.
238:             .SpecialEffect   = 0
239:             .MousePointer    = 15
240:             .WordWrap        = .T.
241:             .AutoSize        = .F.
242:             .Visible         = .T.
243:         ENDWITH
244:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
245: 
246:         *-- Botao Excluir (legado: Excluir, Left=233)
247:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
248:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
249:             .Caption         = "Excluir"
250:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
251:             .PicturePosition = 13
252:             .Top             = 5
253:             .Left            = 230
254:             .Width           = 75
255:             .Height          = 75
256:             .FontName        = "Tahoma"
257:             .FontBold        = .T.
258:             .FontItalic      = .T.
259:             .FontSize        = 8
260:             .ForeColor       = RGB(90, 90, 90)
261:             .BackColor       = RGB(255, 255, 255)
262:             .Themes          = .F.
263:             .SpecialEffect   = 0
264:             .MousePointer    = 15
265:             .WordWrap        = .T.
266:             .AutoSize        = .F.
267:             .Visible         = .T.
268:         ENDWITH
269:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
270: 
271:         *-- Botao Buscar (legado: Procurar, Left=309)
272:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
273:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
274:             .Caption         = "Buscar"
275:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
276:             .PicturePosition = 13
277:             .Top             = 5
278:             .Left            = 305
279:             .Width           = 75
280:             .Height          = 75
281:             .FontName        = "Tahoma"
282:             .FontBold        = .T.
283:             .FontItalic      = .T.
284:             .FontSize        = 8
285:             .ForeColor       = RGB(90, 90, 90)
286:             .BackColor       = RGB(255, 255, 255)
287:             .Themes          = .F.
288:             .SpecialEffect   = 0
289:             .MousePointer    = 15
290:             .WordWrap        = .T.
291:             .AutoSize        = .F.
292:             .Visible         = .T.
293:         ENDWITH
294:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
295: 
296:         *-- Container Saida - PADRAO CANONICO (prevalece sobre legado - CLAUDE.md regra #10)
297:         *-- Legado: Grupo_Saida.Left=914, Top=1, Width=85. Canonico: Left=917, Top=29, Width=90
298:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
299:         WITH loc_oPagina.cnt_4c_Saida
300:             .Top         = 29
301:             .Left        = 917
302:             .Width       = 90
303:             .Height      = 85
304:             .BackStyle   = 0
305:             .BorderWidth = 0
306:             .Visible     = .T.
307:         ENDWITH
308: 
309:         *-- Botao Encerrar (legado: SAIR) - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
310:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
311:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
312:             .Caption         = "Encerrar"
313:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
314:             .PicturePosition = 13
315:             .Top             = 5
316:             .Left            = 5
317:             .Width           = 75
318:             .Height          = 75
319:             .FontName        = "Tahoma"
320:             .FontBold        = .T.
321:             .FontItalic      = .T.
322:             .FontSize        = 8
323:             .ForeColor       = RGB(90, 90, 90)
324:             .BackColor       = RGB(255, 255, 255)
325:             .Themes          = .F.
326:             .SpecialEffect   = 0
327:             .MousePointer    = 15
328:             .WordWrap        = .T.
329:             .AutoSize        = .F.
330:             .Visible         = .T.
331:         ENDWITH
332:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
333: 
334:         *-- Grid de listagem (legado: Grade - Top=120, Left=23, Width=938, Height=470)
335:         *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
336:         *-- Width=880: nao sobrepoe cnt_4c_Saida (Left=917), margem de 11px
337:         loc_oPagina.AddObject("grd_4c_Dados", "Grid")
338:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
339:         loc_oPagina.grd_4c_Dados.ColumnCount = 5
340:         WITH loc_oPagina.grd_4c_Dados
341:             .Top                = 117
342:             .Left               = 26
343:             .Width              = 880
344:             .Height             = 498
345:             .FontName           = "Verdana"
346:             .FontSize           = 8
347:             .ForeColor          = RGB(90, 90, 90)
348:             .BackColor          = RGB(255, 255, 255)
349:             .GridLineColor      = RGB(238, 238, 238)
350:             .HighlightBackColor = RGB(255, 255, 255)
351:             .HighlightForeColor = RGB(15, 41, 104)
352:             .HighlightStyle     = 2
353:             .DeleteMark         = .F.
354:             .RecordMark         = .F.
355:             .RowHeight          = 16
356:             .ScrollBars         = 2
357:             .GridLines          = 3
358:             .Visible            = .T.
359:         ENDWITH
360:         BINDEVENT(loc_oPagina.grd_4c_Dados, "DblClick", THIS, "BtnVisualizarClick")
361: 
362:         THIS.TornarControlesVisiveis(loc_oPagina)
363:     ENDPROC
364: 
365:     *===========================================================================
366:     * CarregarLista - Carrega dados no grid da Page1
367:     * Colunas EXATAS do legado (.pfSqlTabela(1).pColuna em SIGMLMLM.Init):
368:     * Codigos(80), Descs(220), UsuIns(80), DatIns(80), nRegis(80)
369:     * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
370:     * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
371:     *===========================================================================
372:     PROCEDURE CarregarLista()
373:         LOCAL loc_lResultado, loc_oGrid
374:         loc_lResultado = .F.
375: 
376:         TRY
377:             IF !THIS.this_oBusinessObject.Buscar("")
378:                 loc_lResultado = .F.
379:             ELSE
380:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Dados
381: 
382:                 *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH per Problema 36)
383:                 loc_oGrid.ColumnCount = 5
384:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
385: 
386:                 *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
387:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.codigos"
388:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"
389:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.usuins"
390:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.datins"
391:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.nregis"
392: 
393:                 loc_oGrid.Column1.Width = 80
394:                 loc_oGrid.Column2.Width = 220
395:                 loc_oGrid.Column3.Width = 80
396:                 loc_oGrid.Column4.Width = 80
397:                 loc_oGrid.Column5.Width = 80
398: 
399:                 *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
400:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
401:                 loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
402:                 loc_oGrid.Column3.Header1.Caption = "Usu" + CHR(225) + "rio"
403:                 loc_oGrid.Column4.Header1.Caption = "Data Entrada"
404:                 loc_oGrid.Column5.Header1.Caption = "N" + CHR(186) + " Registros"
405: 
406:                 THIS.FormatarGridLista(loc_oGrid)
407:                 loc_lResultado = .T.
408:             ENDIF
409: 
410:         CATCH TO loException
411:             MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
412:                 "Linha: " + TRANSFORM(loException.LineNo), ;

*-- Linhas 421 a 509:
421:     * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
422:     * Ao voltar para Page1, recarrega a lista
423:     *===========================================================================
424:     PROCEDURE AlternarPagina(par_nPagina)
425:         LOCAL loc_lResultado
426:         loc_lResultado = .F.
427: 
428:         TRY
429:             IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
430:                 MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + TRANSFORM(par_nPagina))
431:             ELSE
432:                 THIS.pgf_4c_Paginas.ActivePage = par_nPagina
433: 
434:                 IF par_nPagina = 1
435:                     THIS.this_cModoAtual = "LISTA"
436:                     THIS.CarregarLista()
437:                 ENDIF
438: 
439:                 loc_lResultado = .T.
440:             ENDIF
441: 
442:         CATCH TO loException
443:             MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
444:                 "FormSigMlMlm.AlternarPagina")
445:         ENDTRY
446: 
447:         RETURN loc_lResultado
448:     ENDPROC
449: 
450:     *===========================================================================
451:     * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
452:     *===========================================================================
453:     PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
454:         TRY
455:             WITH par_oGrid
456:                 .FontName = "Verdana"
457:                 .FontSize = 8
458:             ENDWITH
459:         CATCH TO loException
460:             MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
461:                 "FormSigMlMlm.FormatarGridLista")
462:         ENDTRY
463:     ENDPROC
464: 
465:     *===========================================================================
466:     * ConfigurarPaginaDados - Estrutura base da Page2 (Dados)
467:     * Campos e lookups serao adicionados nas Fases 5-6
468:     *===========================================================================
469:     PROTECTED PROCEDURE ConfigurarPaginaDados()
470:         LOCAL loc_oPagina
471:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
472: 
473:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
474: 
475:         *-- Cabecalho cinza (identico ao da pagina Lista) - PRIMEIRO AddObject da pagina
476:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
477:         WITH loc_oPagina.cnt_4c_Cabecalho
478:             .Top         = 29
479:             .Left        = 0
480:             .Width       = THIS.Width
481:             .Height      = 80
482:             .BackColor   = RGB(100, 100, 100)
483:             .BorderWidth = 0
484:             .Visible     = .T.
485: 
486:             .AddObject("lbl_4c_Sombra", "Label")
487:             WITH .lbl_4c_Sombra
488:                 .Caption   = THIS.Caption
489:                 .Top       = 15
490:                 .Left      = 10
491:                 .Width     = THIS.Width
492:                 .Height    = 40
493:                 .FontName  = "Tahoma"
494:                 .FontSize  = 16
495:                 .FontBold  = .T.
496:                 .ForeColor = RGB(0, 0, 0)
497:                 .BackStyle = 0
498:                 .AutoSize  = .F.
499:                 .Visible   = .T.
500:             ENDWITH
501: 
502:             .AddObject("lbl_4c_Titulo", "Label")
503:             WITH .lbl_4c_Titulo
504:                 .Caption   = THIS.Caption
505:                 .Top       = 18
506:                 .Left      = 10
507:                 .Width     = THIS.Width
508:                 .Height    = 46
509:                 .FontName  = "Tahoma"

*-- Linhas 552 a 619:
552:             .AutoSize        = .F.
553:             .Visible         = .T.
554:         ENDWITH
555:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
556: 
557:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
558:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
559:             .Caption         = "Encerrar"
560:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
561:             .PicturePosition = 13
562:             .Top             = 5
563:             .Left            = 80
564:             .Width           = 75
565:             .Height          = 75
566:             .FontName        = "Tahoma"
567:             .FontBold        = .T.
568:             .FontItalic      = .T.
569:             .FontSize        = 8
570:             .ForeColor       = RGB(90, 90, 90)
571:             .BackColor       = RGB(255, 255, 255)
572:             .Themes          = .F.
573:             .SpecialEffect   = 0
574:             .MousePointer    = 15
575:             .WordWrap        = .T.
576:             .AutoSize        = .F.
577:             .Visible         = .T.
578:         ENDWITH
579:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
580: 
581:         *-- ===================================================================
582:         *-- CAMPOS PRINCIPAIS - FASE 5/8 (PARTE 1 de 2)
583:         *-- OFFSET = +90 em relacao ao Top do SCX legado: +29 (compensacao
584:         *-- PageFrame.Top=-29, regra #1) + 61 para nao ficar sob a faixa do
585:         *-- cabecalho (Top 29..109), que o legado NAO tinha em Pagina.Dados e
586:         *-- foi adicionada por padronizacao (regra #11). Comentarios "legado
587:         *-- Top=NN" mostram o valor ORIGINAL do dump SIGMLMLM_form_codigo_fonte.txt.
588:         *-- ===================================================================
589: 
590:         *-- Linha superior: Total / Codigo / Descricao (legado Top=30/34)
591:         loc_oPagina.AddObject("lbl_4c_Total", "Label")
592:         WITH loc_oPagina.lbl_4c_Total
593:             .Caption   = "Total :"
594:             .Top       = 124
595:             .Left      = 566
596:             .AutoSize  = .T.
597:             .FontName  = "Tahoma"
598:             .FontSize  = 8
599:             .ForeColor = RGB(90, 90, 90)
600:             .BackStyle = 0
601:             .Visible   = .T.
602:         ENDWITH
603: 
604:         loc_oPagina.AddObject("txt_4c_Regs", "TextBox")
605:         WITH loc_oPagina.txt_4c_Regs
606:             .Top               = 120
607:             .Left              = 607
608:             .Width             = 66
609:             .FontBold          = .T.
610:             .Enabled           = .F.
611:             .InputMask         = "99999999"
612:             .SpecialEffect     = 1
613:             .ForeColor         = RGB(0, 0, 0)
614:             .DisabledBackColor = RGB(255, 253, 179)
615:             .DisabledForeColor = RGB(36, 84, 155)
616:             .Visible           = .T.
617:         ENDWITH
618: 
619:         loc_oPagina.AddObject("lbl_4c_Codigo", "Label")

*-- Linhas 711 a 754:
711:             .BackStyle = 0
712:             .Visible   = .T.
713:         ENDWITH
714:         BINDEVENT(loc_oPagina.chk_4c_Empresa, "Click", THIS, "ChkEmpresaClick")
715: 
716:         loc_oPagina.AddObject("txt_4c_CodEmpresa", "TextBox")
717:         WITH loc_oPagina.txt_4c_CodEmpresa
718:             .Top               = 165
719:             .Left              = 159
720:             .Width             = 31
721:             .FontName          = "Courier New"
722:             .Enabled           = .F.
723:             .SpecialEffect     = 1
724:             .ForeColor         = RGB(0, 0, 0)
725:             .DisabledBackColor = RGB(255, 253, 179)
726:             .DisabledForeColor = RGB(36, 84, 155)
727:             .Visible           = .T.
728:         ENDWITH
729: 
730:         loc_oPagina.AddObject("txt_4c_Empresa", "TextBox")
731:         WITH loc_oPagina.txt_4c_Empresa
732:             .Top               = 165
733:             .Left              = 192
734:             .Width             = 290
735:             .FontName          = "Courier New"
736:             .Enabled           = .F.
737:             .SpecialEffect     = 1
738:             .ForeColor         = RGB(0, 0, 0)
739:             .DisabledBackColor = RGB(255, 253, 179)
740:             .DisabledForeColor = RGB(36, 84, 155)
741:             .Visible           = .T.
742:             .MaxLength   = 3
743:         ENDWITH
744: 
745:         *-- Grupo 2: Grupo de Contas (legado Top=100/104)
746:         loc_oPagina.AddObject("lbl_4c_GrupoContas", "Label")
747:         WITH loc_oPagina.lbl_4c_GrupoContas
748:             .Caption   = "Grupo de Contas :"
749:             .Top       = 194
750:             .Left      = 47
751:             .Width     = 90
752:             .Height    = 15
753:             .AutoSize  = .T.
754:             .FontName  = "Tahoma"

*-- Linhas 771 a 1043:
771:             .BackStyle = 0
772:             .Visible   = .T.
773:         ENDWITH
774:         BINDEVENT(loc_oPagina.chk_4c_Cadastro, "Click", THIS, "ChkCadastroClick")
775: 
776:         loc_oPagina.AddObject("txt_4c_Cadastro", "TextBox")
777:         WITH loc_oPagina.txt_4c_Cadastro
778:             .Top               = 190
779:             .Left              = 159
780:             .Width             = 80
781:             .FontName          = "Courier New"
782:             .Enabled           = .F.
783:             .SpecialEffect     = 1
784:             .ForeColor         = RGB(0, 0, 0)
785:             .DisabledBackColor = RGB(255, 253, 179)
786:             .DisabledForeColor = RGB(36, 84, 155)
787:             .Visible           = .T.
788:         ENDWITH
789:         BINDEVENT(loc_oPagina.txt_4c_Cadastro, "LostFocus", THIS, "ValidarCadastro")
790: 
791:         *-- Grupo 3: Representante (legado Top=125/129)
792:         loc_oPagina.AddObject("lbl_4c_Representante", "Label")
793:         WITH loc_oPagina.lbl_4c_Representante
794:             .Caption   = "Representante :"
795:             .Top       = 219
796:             .Left      = 56
797:             .Width     = 81
798:             .Height    = 15
799:             .AutoSize  = .T.
800:             .FontName  = "Tahoma"
801:             .FontSize  = 8
802:             .ForeColor = RGB(90, 90, 90)
803:             .BackStyle = 0
804:             .Visible   = .T.
805:         ENDWITH
806: 
807:         loc_oPagina.AddObject("chk_4c_Vendedor", "CheckBox")
808:         WITH loc_oPagina.chk_4c_Vendedor
809:             .Top       = 219
810:             .Left      = 139
811:             .Width     = 19
812:             .Height    = 15
813:             .AutoSize  = .T.
814:             .Alignment = 0
815:             .Caption   = ""
816:             .Value     = 0
817:             .BackStyle = 0
818:             .Visible   = .T.
819:         ENDWITH
820:         BINDEVENT(loc_oPagina.chk_4c_Vendedor, "Click", THIS, "ChkVendedorClick")
821: 
822:         loc_oPagina.AddObject("txt_4c_Vendedor", "TextBox")
823:         WITH loc_oPagina.txt_4c_Vendedor
824:             .Top               = 215
825:             .Left              = 159
826:             .Width             = 80
827:             .FontName          = "Courier New"
828:             .Enabled           = .F.
829:             .Margin            = 2
830:             .SpecialEffect     = 1
831:             .ForeColor         = RGB(0, 0, 0)
832:             .DisabledBackColor = RGB(255, 253, 179)
833:             .DisabledForeColor = RGB(36, 84, 155)
834:             .Visible           = .T.
835:         ENDWITH
836: 
837:         *-- Grupo 4: Classificacao (legado Top=150/154)
838:         loc_oPagina.AddObject("lbl_4c_Classificacao", "Label")
839:         WITH loc_oPagina.lbl_4c_Classificacao
840:             .Caption   = "Classifica" + CHR(231) + CHR(227) + "o :"
841:             .Top       = 244
842:             .Left      = 67
843:             .Width     = 70
844:             .Height    = 15
845:             .AutoSize  = .T.
846:             .FontName  = "Tahoma"
847:             .FontSize  = 8
848:             .ForeColor = RGB(90, 90, 90)
849:             .BackStyle = 0
850:             .Visible   = .T.
851:         ENDWITH
852: 
853:         loc_oPagina.AddObject("chk_4c_Classificacao", "CheckBox")
854:         WITH loc_oPagina.chk_4c_Classificacao
855:             .Top       = 244
856:             .Left      = 139
857:             .Width     = 18
858:             .Height    = 15
859:             .AutoSize  = .T.
860:             .Alignment = 0
861:             .Caption   = ""
862:             .Value     = 0
863:             .BackStyle = 0
864:             .Visible   = .T.
865:         ENDWITH
866:         BINDEVENT(loc_oPagina.chk_4c_Classificacao, "Click", THIS, "ChkClassificacaoClick")
867: 
868:         loc_oPagina.AddObject("txt_4c_ClassificaI", "TextBox")
869:         WITH loc_oPagina.txt_4c_ClassificaI
870:             .Top               = 240
871:             .Left              = 159
872:             .Width             = 80
873:             .FontName          = "Courier New"
874:             .Enabled           = .F.
875:             .SpecialEffect     = 1
876:             .ForeColor         = RGB(0, 0, 0)
877:             .DisabledBackColor = RGB(255, 253, 179)
878:             .DisabledForeColor = RGB(36, 84, 155)
879:             .Visible           = .T.
880:         ENDWITH
881:         BINDEVENT(loc_oPagina.txt_4c_ClassificaI, "LostFocus", THIS, "ValidarClassificaI")
882: 
883:         loc_oPagina.AddObject("lbl_4c_ClassificacaoAte", "Label")
884:         WITH loc_oPagina.lbl_4c_ClassificacaoAte
885:             .Caption   = "at" + CHR(233)
886:             .Top       = 244
887:             .Left      = 249
888:             .AutoSize  = .T.
889:             .FontName  = "Tahoma"
890:             .FontSize  = 8
891:             .ForeColor = RGB(90, 90, 90)
892:             .BackStyle = 0
893:             .Visible   = .T.
894:         ENDWITH
895: 
896:         loc_oPagina.AddObject("txt_4c_ClassificaF", "TextBox")
897:         WITH loc_oPagina.txt_4c_ClassificaF
898:             .Top               = 240
899:             .Left              = 278
900:             .Width             = 81
901:             .FontName          = "Courier New"
902:             .Enabled           = .F.
903:             .SpecialEffect     = 1
904:             .ForeColor         = RGB(0, 0, 0)
905:             .DisabledBackColor = RGB(255, 253, 179)
906:             .DisabledForeColor = RGB(36, 84, 155)
907:             .Visible           = .T.
908:         ENDWITH
909:         BINDEVENT(loc_oPagina.txt_4c_ClassificaF, "LostFocus", THIS, "ValidarClassificaF")
910: 
911:         *-- Grupo 5: Profissao (legado Top=175/179)
912:         loc_oPagina.AddObject("lbl_4c_Profissao", "Label")
913:         WITH loc_oPagina.lbl_4c_Profissao
914:             .Caption   = "Profiss" + CHR(227) + "o :"
915:             .Top       = 269
916:             .Left      = 84
917:             .Width     = 53
918:             .Height    = 15
919:             .AutoSize  = .T.
920:             .FontName  = "Tahoma"
921:             .FontSize  = 8
922:             .ForeColor = RGB(90, 90, 90)
923:             .BackStyle = 0
924:             .Visible   = .T.
925:         ENDWITH
926: 
927:         loc_oPagina.AddObject("chk_4c_Profissao", "CheckBox")
928:         WITH loc_oPagina.chk_4c_Profissao
929:             .Top       = 269
930:             .Left      = 139
931:             .Width     = 18
932:             .Height    = 15
933:             .AutoSize  = .T.
934:             .Alignment = 0
935:             .Caption   = ""
936:             .Value     = 0
937:             .BackStyle = 0
938:             .Visible   = .T.
939:         ENDWITH
940:         BINDEVENT(loc_oPagina.chk_4c_Profissao, "Click", THIS, "ChkProfissaoClick")
941: 
942:         loc_oPagina.AddObject("txt_4c_Profissao", "TextBox")
943:         WITH loc_oPagina.txt_4c_Profissao
944:             .Top               = 265
945:             .Left              = 159
946:             .Width             = 200
947:             .FontName          = "Courier New"
948:             .Enabled           = .F.
949:             .SpecialEffect     = 1
950:             .ForeColor         = RGB(0, 0, 0)
951:             .DisabledBackColor = RGB(255, 253, 179)
952:             .DisabledForeColor = RGB(36, 84, 155)
953:             .Visible           = .T.
954:         ENDWITH
955: 
956:         *-- Grupo 6: Situacao da Conta (legado Top=200/204)
957:         loc_oPagina.AddObject("lbl_4c_Situacao", "Label")
958:         WITH loc_oPagina.lbl_4c_Situacao
959:             .Caption   = "Situa" + CHR(231) + CHR(227) + "o da Conta :"
960:             .Top       = 294
961:             .Left      = 40
962:             .Width     = 97
963:             .Height    = 15
964:             .AutoSize  = .T.
965:             .FontName  = "Tahoma"
966:             .FontSize  = 8
967:             .ForeColor = RGB(90, 90, 90)
968:             .BackStyle = 0
969:             .Visible   = .T.
970:         ENDWITH
971: 
972:         loc_oPagina.AddObject("chk_4c_Situacao", "CheckBox")
973:         WITH loc_oPagina.chk_4c_Situacao
974:             .Top       = 294
975:             .Left      = 139
976:             .Width     = 18
977:             .Height    = 15
978:             .AutoSize  = .T.
979:             .Alignment = 0
980:             .Caption   = ""
981:             .Value     = 0
982:             .ForeColor = RGB(36, 84, 155)
983:             .BackStyle = 0
984:             .Visible   = .T.
985:         ENDWITH
986:         BINDEVENT(loc_oPagina.chk_4c_Situacao, "Click", THIS, "ChkSituacaoClick")
987: 
988:         loc_oPagina.AddObject("txt_4c_Situacao", "TextBox")
989:         WITH loc_oPagina.txt_4c_Situacao
990:             .Top               = 290
991:             .Left              = 159
992:             .Width             = 31
993:             .FontName          = "Courier New"
994:             .Enabled           = .F.
995:             .SpecialEffect     = 1
996:             .ForeColor         = RGB(0, 0, 0)
997:             .DisabledBackColor = RGB(255, 253, 179)
998:             .DisabledForeColor = RGB(36, 84, 155)
999:             .Visible           = .T.
1000:         ENDWITH
1001:         BINDEVENT(loc_oPagina.txt_4c_Situacao, "LostFocus", THIS, "ValidarSituacao")
1002: 
1003:         loc_oPagina.AddObject("obj_4c_OpcaoSituacao", "OptionGroup")
1004:         WITH loc_oPagina.obj_4c_OpcaoSituacao
1005:             .ButtonCount = 2
1006:             .BorderStyle = 0
1007:             .BackStyle   = 0
1008:             .Value       = 1
1009:             .Top         = 290
1010:             .Left        = 196
1011:             .Width       = 130
1012:             .Height      = 25
1013:             .Enabled     = .T.
1014:             .Visible     = .T.
1015:         ENDWITH
1016:         WITH loc_oPagina.obj_4c_OpcaoSituacao.Buttons(1)
1017:             .Caption   = "Igual"
1018:             .BackStyle = 0
1019:             .Value     = 1
1020:             .Enabled   = .F.
1021:             .Height    = 17
1022:             .Left      = 1
1023:             .Top       = 4
1024:             .Width     = 47
1025:             .ForeColor = RGB(36, 84, 155)
1026:         ENDWITH
1027:         WITH loc_oPagina.obj_4c_OpcaoSituacao.Buttons(2)
1028:             .Caption   = "Diferente"
1029:             .BackStyle = 0
1030:             .Enabled   = .F.
1031:             .Height    = 17
1032:             .Left      = 58
1033:             .Top       = 4
1034:             .Width     = 69
1035:             .ForeColor = RGB(36, 84, 155)
1036:         ENDWITH
1037: 
1038:         *-- Grupo 7: Sexo (legado Top=225/229)
1039:         loc_oPagina.AddObject("lbl_4c_Sexo", "Label")
1040:         WITH loc_oPagina.lbl_4c_Sexo
1041:             .Caption   = "Sexo :"
1042:             .Top       = 319
1043:             .Left      = 104

*-- Linhas 1065 a 1110:
1065:             .BackStyle = 0
1066:             .Visible   = .T.
1067:         ENDWITH
1068:         BINDEVENT(loc_oPagina.chk_4c_Sexo, "Click", THIS, "ChkSexoClick")
1069: 
1070:         loc_oPagina.AddObject("obj_4c_Sexo", "OptionGroup")
1071:         WITH loc_oPagina.obj_4c_Sexo
1072:             .ButtonCount = 2
1073:             .BorderStyle = 0
1074:             .BackStyle   = 0
1075:             .Value       = 1
1076:             .Top         = 315
1077:             .Left        = 154
1078:             .Width       = 153
1079:             .Height      = 25
1080:             .Visible     = .T.
1081:         ENDWITH
1082:         WITH loc_oPagina.obj_4c_Sexo.Buttons(1)
1083:             .Caption  = "Feminimo"
1084:             .BackStyle = 0
1085:             .Value    = 1
1086:             .Enabled  = .F.
1087:             .Height   = 15
1088:             .Left     = 5
1089:             .Top      = 5
1090:             .Width    = 62
1091:             .AutoSize = .T.
1092:         ENDWITH
1093:         WITH loc_oPagina.obj_4c_Sexo.Buttons(2)
1094:             .Caption  = "Masculino"
1095:             .BackStyle = 0
1096:             .Enabled  = .F.
1097:             .Height   = 15
1098:             .Left     = 84
1099:             .Top      = 5
1100:             .Width    = 64
1101:             .AutoSize = .T.
1102:         ENDWITH
1103: 
1104:         *-- Grupo 8: Faixa de Nomes (legado Top=249/253)
1105:         loc_oPagina.AddObject("lbl_4c_FaixaNomes", "Label")
1106:         WITH loc_oPagina.lbl_4c_FaixaNomes
1107:             .Caption   = "Faixa de Nomes :"
1108:             .Top       = 343
1109:             .Left      = 52
1110:             .Width     = 85

*-- Linhas 1130 a 1173:
1130:             .BackStyle = 0
1131:             .Visible   = .T.
1132:         ENDWITH
1133:         BINDEVENT(loc_oPagina.chk_4c_FaixaNomes, "Click", THIS, "ChkFaixaNomesClick")
1134: 
1135:         loc_oPagina.AddObject("txt_4c_FaixaNomesI", "TextBox")
1136:         WITH loc_oPagina.txt_4c_FaixaNomesI
1137:             .Top               = 339
1138:             .Left              = 159
1139:             .Width             = 150
1140:             .FontName          = "Courier New"
1141:             .Enabled           = .F.
1142:             .Format            = "K"
1143:             .SpecialEffect     = 1
1144:             .ForeColor         = RGB(0, 0, 0)
1145:             .DisabledBackColor = RGB(255, 253, 179)
1146:             .DisabledForeColor = RGB(36, 84, 155)
1147:             .Visible           = .T.
1148:         ENDWITH
1149: 
1150:         loc_oPagina.AddObject("lbl_4c_FaixaNomesAte", "Label")
1151:         WITH loc_oPagina.lbl_4c_FaixaNomesAte
1152:             .Caption   = "at" + CHR(233)
1153:             .Top       = 342
1154:             .Left      = 317
1155:             .Width     = 18
1156:             .Height    = 15
1157:             .AutoSize  = .T.
1158:             .FontName  = "Tahoma"
1159:             .FontSize  = 8
1160:             .ForeColor = RGB(90, 90, 90)
1161:             .BackStyle = 0
1162:             .Visible   = .T.
1163:         ENDWITH
1164: 
1165:         loc_oPagina.AddObject("txt_4c_FaixaNomesF", "TextBox")
1166:         WITH loc_oPagina.txt_4c_FaixaNomesF
1167:             .Top               = 339
1168:             .Left              = 343
1169:             .Width             = 150
1170:             .FontName          = "Courier New"
1171:             .Enabled           = .F.
1172:             .Format            = "K"
1173:             .SpecialEffect     = 1

*-- Linhas 1206 a 1437:
1206:             .BackStyle = 0
1207:             .Visible   = .T.
1208:         ENDWITH
1209:         BINDEVENT(loc_oPagina.chk_4c_Nomes, "Click", THIS, "ChkNomesClick")
1210: 
1211:         loc_oPagina.AddObject("txt_4c_Nomes", "TextBox")
1212:         WITH loc_oPagina.txt_4c_Nomes
1213:             .Top               = 364
1214:             .Left              = 159
1215:             .Width             = 200
1216:             .FontName          = "Courier New"
1217:             .Enabled           = .F.
1218:             .SpecialEffect     = 1
1219:             .ForeColor         = RGB(0, 0, 0)
1220:             .DisabledBackColor = RGB(255, 253, 179)
1221:             .DisabledForeColor = RGB(36, 84, 155)
1222:             .Visible           = .T.
1223:         ENDWITH
1224: 
1225:         *-- Grupo 10: Razao Social (legado Top=299/303)
1226:         loc_oPagina.AddObject("lbl_4c_RazaoSocial", "Label")
1227:         WITH loc_oPagina.lbl_4c_RazaoSocial
1228:             .Caption   = "Raz" + CHR(227) + "o Social :"
1229:             .Top       = 393
1230:             .Left      = 68
1231:             .Width     = 69
1232:             .Height    = 15
1233:             .AutoSize  = .T.
1234:             .FontName  = "Tahoma"
1235:             .FontSize  = 8
1236:             .ForeColor = RGB(90, 90, 90)
1237:             .BackStyle = 0
1238:             .Visible   = .T.
1239:         ENDWITH
1240: 
1241:         loc_oPagina.AddObject("chk_4c_RazaoSocial", "CheckBox")
1242:         WITH loc_oPagina.chk_4c_RazaoSocial
1243:             .Top       = 393
1244:             .Left      = 139
1245:             .Width     = 18
1246:             .Height    = 15
1247:             .AutoSize  = .T.
1248:             .Alignment = 0
1249:             .Caption   = ""
1250:             .Value     = 0
1251:             .BackStyle = 0
1252:             .Visible   = .T.
1253:         ENDWITH
1254:         BINDEVENT(loc_oPagina.chk_4c_RazaoSocial, "Click", THIS, "ChkRazaoSocialClick")
1255: 
1256:         loc_oPagina.AddObject("txt_4c_RazaoSocial", "TextBox")
1257:         WITH loc_oPagina.txt_4c_RazaoSocial
1258:             .Top               = 389
1259:             .Left              = 159
1260:             .Width             = 200
1261:             .FontName          = "Courier New"
1262:             .Enabled           = .F.
1263:             .SpecialEffect     = 1
1264:             .ForeColor         = RGB(0, 0, 0)
1265:             .DisabledBackColor = RGB(255, 253, 179)
1266:             .DisabledForeColor = RGB(36, 84, 155)
1267:             .Visible           = .T.
1268:         ENDWITH
1269: 
1270:         *-- Grupo 11: Pais (legado Top=349/353)
1271:         loc_oPagina.AddObject("lbl_4c_Pais", "Label")
1272:         WITH loc_oPagina.lbl_4c_Pais
1273:             .Caption   = "Pa" + CHR(237) + "s :"
1274:             .Top       = 443
1275:             .Left      = 109
1276:             .Width     = 28
1277:             .Height    = 15
1278:             .AutoSize  = .T.
1279:             .FontName  = "Tahoma"
1280:             .FontSize  = 8
1281:             .ForeColor = RGB(90, 90, 90)
1282:             .BackStyle = 0
1283:             .Visible   = .T.
1284:         ENDWITH
1285: 
1286:         loc_oPagina.AddObject("chk_4c_Pais", "CheckBox")
1287:         WITH loc_oPagina.chk_4c_Pais
1288:             .Top       = 443
1289:             .Left      = 139
1290:             .Width     = 18
1291:             .Height    = 15
1292:             .AutoSize  = .T.
1293:             .Alignment = 0
1294:             .Caption   = ""
1295:             .Value     = 0
1296:             .BackStyle = 0
1297:             .Visible   = .T.
1298:         ENDWITH
1299:         BINDEVENT(loc_oPagina.chk_4c_Pais, "Click", THIS, "ChkPaisClick")
1300: 
1301:         loc_oPagina.AddObject("txt_4c_Pais", "TextBox")
1302:         WITH loc_oPagina.txt_4c_Pais
1303:             .Top               = 439
1304:             .Left              = 159
1305:             .Width             = 200
1306:             .FontName          = "Courier New"
1307:             .Enabled           = .F.
1308:             .Format            = "K!"
1309:             .MaxLength         = 30
1310:             .Margin            = 2
1311:             .SpecialEffect     = 1
1312:             .ForeColor         = RGB(0, 0, 0)
1313:             .DisabledBackColor = RGB(255, 253, 179)
1314:             .DisabledForeColor = RGB(36, 84, 155)
1315:             .Visible           = .T.
1316:         ENDWITH
1317: 
1318:         *-- Grupo 12: CEP (legado Top=373/374/378)
1319:         loc_oPagina.AddObject("lbl_4c_Cep", "Label")
1320:         WITH loc_oPagina.lbl_4c_Cep
1321:             .Caption   = "CEP :"
1322:             .Top       = 468
1323:             .Left      = 109
1324:             .Width     = 28
1325:             .Height    = 15
1326:             .AutoSize  = .T.
1327:             .FontName  = "Tahoma"
1328:             .FontSize  = 8
1329:             .ForeColor = RGB(90, 90, 90)
1330:             .BackStyle = 0
1331:             .Visible   = .T.
1332:         ENDWITH
1333: 
1334:         loc_oPagina.AddObject("chk_4c_Cep", "CheckBox")
1335:         WITH loc_oPagina.chk_4c_Cep
1336:             .Top       = 468
1337:             .Left      = 139
1338:             .Width     = 18
1339:             .Height    = 15
1340:             .AutoSize  = .T.
1341:             .Alignment = 0
1342:             .Caption   = ""
1343:             .Value     = 0
1344:             .BackStyle = 0
1345:             .Visible   = .T.
1346:         ENDWITH
1347:         BINDEVENT(loc_oPagina.chk_4c_Cep, "Click", THIS, "ChkCepClick")
1348: 
1349:         loc_oPagina.AddObject("txt_4c_CepI", "TextBox")
1350:         WITH loc_oPagina.txt_4c_CepI
1351:             .Top               = 464
1352:             .Left              = 159
1353:             .Width             = 80
1354:             .FontName          = "Courier New"
1355:             .Alignment         = 3
1356:             .Enabled           = .F.
1357:             .InputMask         = "99999"
1358:             .SpecialEffect     = 1
1359:             .ForeColor         = RGB(0, 0, 0)
1360:             .DisabledBackColor = RGB(255, 253, 179)
1361:             .DisabledForeColor = RGB(36, 84, 155)
1362:             .Visible           = .T.
1363:         ENDWITH
1364: 
1365:         loc_oPagina.AddObject("lbl_4c_CepAte", "Label")
1366:         WITH loc_oPagina.lbl_4c_CepAte
1367:             .Caption   = "at" + CHR(233)
1368:             .Top       = 468
1369:             .Left      = 249
1370:             .Width     = 18
1371:             .Height    = 15
1372:             .AutoSize  = .T.
1373:             .FontName  = "Tahoma"
1374:             .FontSize  = 8
1375:             .ForeColor = RGB(90, 90, 90)
1376:             .BackStyle = 0
1377:             .Visible   = .T.
1378:         ENDWITH
1379: 
1380:         loc_oPagina.AddObject("txt_4c_CepF", "TextBox")
1381:         WITH loc_oPagina.txt_4c_CepF
1382:             .Top               = 464
1383:             .Left              = 279
1384:             .Width             = 80
1385:             .FontName          = "Courier New"
1386:             .Alignment         = 3
1387:             .Enabled           = .F.
1388:             .InputMask         = "99999"
1389:             .SpecialEffect     = 1
1390:             .ForeColor         = RGB(0, 0, 0)
1391:             .DisabledBackColor = RGB(255, 253, 179)
1392:             .DisabledForeColor = RGB(36, 84, 155)
1393:             .BorderColor       = RGB(36, 84, 155)
1394:             .Visible           = .T.
1395:         ENDWITH
1396: 
1397:         loc_oPagina.AddObject("obj_4c_Cep", "OptionGroup")
1398:         WITH loc_oPagina.obj_4c_Cep
1399:             .ButtonCount = 2
1400:             .BorderStyle = 0
1401:             .BackStyle   = 0
1402:             .Value       = 1
1403:             .Top         = 463
1404:             .Left        = 359
1405:             .Width       = 232
1406:             .Height      = 25
1407:             .Visible     = .T.
1408:         ENDWITH
1409:         WITH loc_oPagina.obj_4c_Cep.Buttons(1)
1410:             .FontSize  = 8
1411:             .Caption   = "Incluir em Branco"
1412:             .BackStyle = 0
1413:             .Value     = 1
1414:             .Enabled   = .F.
1415:             .Height    = 15
1416:             .Left      = 5
1417:             .Top       = 5
1418:             .Width     = 100
1419:             .AutoSize  = .T.
1420:             .ForeColor = RGB(90, 90, 90)
1421:         ENDWITH
1422:         WITH loc_oPagina.obj_4c_Cep.Buttons(2)
1423:             .FontSize  = 8
1424:             .Caption   = "Ignorar Brancos"
1425:             .BackStyle = 0
1426:             .Enabled   = .F.
1427:             .Height    = 15
1428:             .Left      = 132
1429:             .Top       = 5
1430:             .Width     = 95
1431:             .AutoSize  = .T.
1432:             .ForeColor = RGB(90, 90, 90)
1433:         ENDWITH
1434: 
1435:         *-- Grupo 13: Bairro (legado Top=424/428)
1436:         loc_oPagina.AddObject("lbl_4c_Bairro", "Label")
1437:         WITH loc_oPagina.lbl_4c_Bairro

*-- Linhas 1461 a 1763:
1461:             .BackStyle = 0
1462:             .Visible   = .T.
1463:         ENDWITH
1464:         BINDEVENT(loc_oPagina.chk_4c_Bairro, "Click", THIS, "ChkBairroClick")
1465: 
1466:         loc_oPagina.AddObject("txt_4c_Bairro", "TextBox")
1467:         WITH loc_oPagina.txt_4c_Bairro
1468:             .Top               = 514
1469:             .Left              = 159
1470:             .Width             = 200
1471:             .FontName          = "Courier New"
1472:             .Enabled           = .F.
1473:             .Margin            = 2
1474:             .SpecialEffect     = 1
1475:             .ForeColor         = RGB(0, 0, 0)
1476:             .DisabledBackColor = RGB(255, 253, 179)
1477:             .DisabledForeColor = RGB(36, 84, 155)
1478:             .Visible           = .T.
1479:         ENDWITH
1480: 
1481:         *-- Grupo 14: Cidade (legado Top=449/452/453)
1482:         loc_oPagina.AddObject("lbl_4c_Cidade", "Label")
1483:         WITH loc_oPagina.lbl_4c_Cidade
1484:             .Caption   = "Cidade :"
1485:             .Top       = 542
1486:             .Left      = 95
1487:             .Width     = 42
1488:             .Height    = 15
1489:             .AutoSize  = .T.
1490:             .FontName  = "Tahoma"
1491:             .FontSize  = 8
1492:             .ForeColor = RGB(90, 90, 90)
1493:             .BackStyle = 0
1494:             .Visible   = .T.
1495:         ENDWITH
1496: 
1497:         loc_oPagina.AddObject("chk_4c_Cidade", "CheckBox")
1498:         WITH loc_oPagina.chk_4c_Cidade
1499:             .Top       = 543
1500:             .Left      = 139
1501:             .Width     = 18
1502:             .Height    = 15
1503:             .AutoSize  = .T.
1504:             .Alignment = 0
1505:             .Caption   = ""
1506:             .Value     = 0
1507:             .BackStyle = 0
1508:             .Visible   = .T.
1509:         ENDWITH
1510:         BINDEVENT(loc_oPagina.chk_4c_Cidade, "Click", THIS, "ChkCidadeClick")
1511: 
1512:         loc_oPagina.AddObject("txt_4c_Cidade", "TextBox")
1513:         WITH loc_oPagina.txt_4c_Cidade
1514:             .Top               = 539
1515:             .Left              = 159
1516:             .Width             = 200
1517:             .FontName          = "Courier New"
1518:             .Enabled           = .F.
1519:             .Margin            = 2
1520:             .SpecialEffect     = 1
1521:             .ForeColor         = RGB(0, 0, 0)
1522:             .DisabledBackColor = RGB(255, 253, 179)
1523:             .DisabledForeColor = RGB(36, 84, 155)
1524:             .Visible           = .T.
1525:         ENDWITH
1526: 
1527:         *-- Grupo 15: Regiao (legado Top=399/403)
1528:         loc_oPagina.AddObject("lbl_4c_Regiao", "Label")
1529:         WITH loc_oPagina.lbl_4c_Regiao
1530:             .Caption   = "Regi" + CHR(227) + "o :"
1531:             .Top       = 493
1532:             .Left      = 95
1533:             .Width     = 42
1534:             .Height    = 15
1535:             .AutoSize  = .T.
1536:             .FontName  = "Tahoma"
1537:             .FontSize  = 8
1538:             .ForeColor = RGB(90, 90, 90)
1539:             .BackStyle = 0
1540:             .Visible   = .T.
1541:         ENDWITH
1542: 
1543:         loc_oPagina.AddObject("chk_4c_Regiao", "CheckBox")
1544:         WITH loc_oPagina.chk_4c_Regiao
1545:             .Top       = 493
1546:             .Left      = 139
1547:             .Width     = 18
1548:             .Height    = 15
1549:             .AutoSize  = .T.
1550:             .Alignment = 0
1551:             .Caption   = ""
1552:             .Value     = 0
1553:             .BackStyle = 0
1554:             .Visible   = .T.
1555:         ENDWITH
1556:         BINDEVENT(loc_oPagina.chk_4c_Regiao, "Click", THIS, "ChkRegiaoClick")
1557: 
1558:         loc_oPagina.AddObject("txt_4c_RegiaoI", "TextBox")
1559:         WITH loc_oPagina.txt_4c_RegiaoI
1560:             .Top               = 489
1561:             .Left              = 159
1562:             .Width             = 80
1563:             .FontName          = "Courier New"
1564:             .Enabled           = .F.
1565:             .SpecialEffect     = 1
1566:             .ForeColor         = RGB(0, 0, 0)
1567:             .DisabledBackColor = RGB(255, 253, 179)
1568:             .DisabledForeColor = RGB(36, 84, 155)
1569:             .Visible           = .T.
1570:         ENDWITH
1571:         BINDEVENT(loc_oPagina.txt_4c_RegiaoI, "LostFocus", THIS, "ValidarRegiaoI")
1572: 
1573:         loc_oPagina.AddObject("lbl_4c_RegiaoAte", "Label")
1574:         WITH loc_oPagina.lbl_4c_RegiaoAte
1575:             .Caption   = "at" + CHR(233)
1576:             .Top       = 493
1577:             .Left      = 249
1578:             .AutoSize  = .T.
1579:             .FontName  = "Tahoma"
1580:             .FontSize  = 8
1581:             .ForeColor = RGB(90, 90, 90)
1582:             .BackStyle = 0
1583:             .Visible   = .T.
1584:         ENDWITH
1585: 
1586:         loc_oPagina.AddObject("txt_4c_RegiaoF", "TextBox")
1587:         WITH loc_oPagina.txt_4c_RegiaoF
1588:             .Top               = 489
1589:             .Left              = 279
1590:             .Width             = 80
1591:             .FontName          = "Courier New"
1592:             .Enabled           = .F.
1593:             .SpecialEffect     = 1
1594:             .ForeColor         = RGB(0, 0, 0)
1595:             .DisabledBackColor = RGB(255, 253, 179)
1596:             .DisabledForeColor = RGB(36, 84, 155)
1597:             .BorderColor       = RGB(36, 84, 155)
1598:             .Visible           = .T.
1599:         ENDWITH
1600:         BINDEVENT(loc_oPagina.txt_4c_RegiaoF, "LostFocus", THIS, "ValidarRegiaoF")
1601: 
1602:         *-- Grupo 16: UF / Estado (legado Top=474/478)
1603:         loc_oPagina.AddObject("lbl_4c_Uf", "Label")
1604:         WITH loc_oPagina.lbl_4c_Uf
1605:             .Caption   = "UF :"
1606:             .Top       = 568
1607:             .Left      = 112
1608:             .Width     = 22
1609:             .Height    = 15
1610:             .AutoSize  = .T.
1611:             .FontName  = "Tahoma"
1612:             .FontSize  = 8
1613:             .ForeColor = RGB(90, 90, 90)
1614:             .BackStyle = 0
1615:             .Visible   = .T.
1616:         ENDWITH
1617: 
1618:         loc_oPagina.AddObject("chk_4c_Uf", "CheckBox")
1619:         WITH loc_oPagina.chk_4c_Uf
1620:             .Top       = 568
1621:             .Left      = 139
1622:             .Width     = 18
1623:             .Height    = 15
1624:             .AutoSize  = .T.
1625:             .Alignment = 0
1626:             .Caption   = ""
1627:             .Value     = 0
1628:             .BackStyle = 0
1629:             .Visible   = .T.
1630:         ENDWITH
1631:         BINDEVENT(loc_oPagina.chk_4c_Uf, "Click", THIS, "ChkUfClick")
1632: 
1633:         loc_oPagina.AddObject("txt_4c_Uf", "TextBox")
1634:         WITH loc_oPagina.txt_4c_Uf
1635:             .Top               = 564
1636:             .Left              = 159
1637:             .Width             = 24
1638:             .FontName          = "Courier New"
1639:             .Enabled           = .F.
1640:             .Margin            = 2
1641:             .SpecialEffect     = 1
1642:             .ForeColor         = RGB(0, 0, 0)
1643:             .DisabledBackColor = RGB(255, 253, 179)
1644:             .DisabledForeColor = RGB(36, 84, 155)
1645:             .Visible           = .T.
1646:         ENDWITH
1647:         BINDEVENT(loc_oPagina.txt_4c_Uf, "LostFocus", THIS, "ValidarEstado")
1648: 
1649:         *-- Grupo 17: Idade (legado Top=497/499/503)
1650:         loc_oPagina.AddObject("lbl_4c_Idade", "Label")
1651:         WITH loc_oPagina.lbl_4c_Idade
1652:             .Caption   = "Idade / Anos :"
1653:             .Top       = 593
1654:             .Left      = 66
1655:             .Width     = 71
1656:             .Height    = 15
1657:             .AutoSize  = .T.
1658:             .FontName  = "Tahoma"
1659:             .FontSize  = 8
1660:             .ForeColor = RGB(90, 90, 90)
1661:             .BackStyle = 0
1662:             .Visible   = .T.
1663:         ENDWITH
1664: 
1665:         loc_oPagina.AddObject("chk_4c_Idade", "CheckBox")
1666:         WITH loc_oPagina.chk_4c_Idade
1667:             .Top       = 593
1668:             .Left      = 139
1669:             .Width     = 18
1670:             .Height    = 15
1671:             .AutoSize  = .T.
1672:             .Alignment = 0
1673:             .Caption   = ""
1674:             .Value     = 0
1675:             .BackStyle = 0
1676:             .Visible   = .T.
1677:         ENDWITH
1678:         BINDEVENT(loc_oPagina.chk_4c_Idade, "Click", THIS, "ChkIdadeClick")
1679: 
1680:         loc_oPagina.AddObject("txt_4c_IdadeI", "TextBox")
1681:         WITH loc_oPagina.txt_4c_IdadeI
1682:             .Top               = 589
1683:             .Left              = 159
1684:             .Width             = 55
1685:             .Alignment         = 3
1686:             .FontName          = "Courier New"
1687:             .Enabled           = .F.
1688:             .InputMask         = "999"
1689:             .SpecialEffect     = 1
1690:             .ForeColor         = RGB(0, 0, 0)
1691:             .DisabledBackColor = RGB(255, 253, 179)
1692:             .DisabledForeColor = RGB(36, 84, 155)
1693:             .Visible           = .T.
1694:         ENDWITH
1695: 
1696:         loc_oPagina.AddObject("lbl_4c_IdadeAte", "Label")
1697:         WITH loc_oPagina.lbl_4c_IdadeAte
1698:             .Caption   = "at" + CHR(233)
1699:             .Top       = 593
1700:             .Left      = 217
1701:             .AutoSize  = .T.
1702:             .FontName  = "Tahoma"
1703:             .FontSize  = 8
1704:             .ForeColor = RGB(90, 90, 90)
1705:             .BackStyle = 0
1706:             .Visible   = .T.
1707:         ENDWITH
1708: 
1709:         loc_oPagina.AddObject("txt_4c_IdadeF", "TextBox")
1710:         WITH loc_oPagina.txt_4c_IdadeF
1711:             .Top               = 589
1712:             .Left              = 241
1713:             .Width             = 55
1714:             .FontName          = "Courier New"
1715:             .Enabled           = .F.
1716:             .SpecialEffect     = 1
1717:             .ForeColor         = RGB(0, 0, 0)
1718:             .DisabledBackColor = RGB(255, 253, 179)
1719:             .DisabledForeColor = RGB(36, 84, 155)
1720:             .Visible           = .T.
1721:         ENDWITH
1722: 
1723:         loc_oPagina.AddObject("obj_4c_Idade", "OptionGroup")
1724:         WITH loc_oPagina.obj_4c_Idade
1725:             .ButtonCount = 3
1726:             .BorderStyle = 0
1727:             .BackStyle   = 0
1728:             .Value       = 1
1729:             .Top         = 587
1730:             .Left        = 295
1731:             .Width       = 217
1732:             .Height      = 25
1733:             .Visible     = .T.
1734:         ENDWITH
1735:         WITH loc_oPagina.obj_4c_Idade.Buttons(1)
1736:             .Caption  = "Cliente"
1737:             .Value    = 1
1738:             .Enabled  = .F.
1739:             .Height   = 15
1740:             .Left     = 5
1741:             .Top      = 5
1742:             .Width    = 51
1743:             .AutoSize = .T.
1744:             .FontName = "Tahoma"
1745:             .FontSize = 8
1746:             .BackStyle = 0
1747:             .ForeColor = RGB(90, 90, 90)
1748:         ENDWITH
1749:         WITH loc_oPagina.obj_4c_Idade.Buttons(2)
1750:             .Caption  = "C" + CHR(244) + "njuge"
1751:             .Enabled  = .F.
1752:             .Height   = 15
1753:             .Left     = 69
1754:             .Top      = 5
1755:             .Width    = 58
1756:             .AutoSize = .T.
1757:             .FontName = "Tahoma"
1758:             .FontSize = 8
1759:             .BackStyle = 0
1760:             .ForeColor = RGB(90, 90, 90)
1761:         ENDWITH
1762:         WITH loc_oPagina.obj_4c_Idade.Buttons(3)
1763:             .Caption  = "Casamento"

*-- Linhas 1802 a 1888:
1802:             .BackStyle = 0
1803:             .Visible   = .T.
1804:         ENDWITH
1805:         BINDEVENT(loc_oPagina.chk_4c_Aniversario, "Click", THIS, "ChkAniversarioClick")
1806: 
1807:         loc_oPagina.AddObject("txt_4c_AniversarioI", "TextBox")
1808:         WITH loc_oPagina.txt_4c_AniversarioI
1809:             .Top               = 614
1810:             .Left              = 159
1811:             .Width             = 55
1812:             .FontName          = "Courier New"
1813:             .Enabled           = .F.
1814:             .SpecialEffect     = 1
1815:             .ForeColor         = RGB(0, 0, 0)
1816:             .DisabledBackColor = RGB(255, 253, 179)
1817:             .DisabledForeColor = RGB(36, 84, 155)
1818:             .Visible           = .T.
1819:         ENDWITH
1820: 
1821:         loc_oPagina.AddObject("lbl_4c_AniversarioAte", "Label")
1822:         WITH loc_oPagina.lbl_4c_AniversarioAte
1823:             .Caption   = "at" + CHR(233)
1824:             .Top       = 618
1825:             .Left      = 217
1826:             .AutoSize  = .T.
1827:             .FontName  = "Tahoma"
1828:             .FontSize  = 8
1829:             .ForeColor = RGB(90, 90, 90)
1830:             .BackStyle = 0
1831:             .Visible   = .T.
1832:         ENDWITH
1833: 
1834:         loc_oPagina.AddObject("txt_4c_AniversarioF", "TextBox")
1835:         WITH loc_oPagina.txt_4c_AniversarioF
1836:             .Top               = 614
1837:             .Left              = 241
1838:             .Width             = 55
1839:             .FontName          = "Courier New"
1840:             .Enabled           = .F.
1841:             .SpecialEffect     = 1
1842:             .ForeColor         = RGB(0, 0, 0)
1843:             .DisabledBackColor = RGB(255, 253, 179)
1844:             .DisabledForeColor = RGB(36, 84, 155)
1845:             .Visible           = .T.
1846:         ENDWITH
1847: 
1848:         loc_oPagina.AddObject("obj_4c_Aniversario", "OptionGroup")
1849:         WITH loc_oPagina.obj_4c_Aniversario
1850:             .ButtonCount = 3
1851:             .BorderStyle = 0
1852:             .BackStyle   = 0
1853:             .Value       = 1
1854:             .Top         = 613
1855:             .Left        = 295
1856:             .Width       = 217
1857:             .Height      = 25
1858:             .Visible     = .T.
1859:         ENDWITH
1860:         WITH loc_oPagina.obj_4c_Aniversario.Buttons(1)
1861:             .Caption  = "Cliente"
1862:             .Value    = 1
1863:             .Enabled  = .F.
1864:             .Height   = 15
1865:             .Left     = 5
1866:             .Top      = 5
1867:             .Width    = 51
1868:             .AutoSize = .T.
1869:             .FontName = "Tahoma"
1870:             .FontSize = 8
1871:             .BackStyle = 0
1872:             .ForeColor = RGB(90, 90, 90)
1873:         ENDWITH
1874:         WITH loc_oPagina.obj_4c_Aniversario.Buttons(2)
1875:             .Caption  = "C" + CHR(244) + "njuge"
1876:             .Enabled  = .F.
1877:             .Height   = 15
1878:             .Left     = 69
1879:             .Top      = 5
1880:             .Width    = 58
1881:             .AutoSize = .T.
1882:             .FontName = "Tahoma"
1883:             .FontSize = 8
1884:             .BackStyle = 0
1885:             .ForeColor = RGB(90, 90, 90)
1886:         ENDWITH
1887:         WITH loc_oPagina.obj_4c_Aniversario.Buttons(3)
1888:             .Caption  = "Casamento"

*-- Linhas 1928 a 2024:
1928:             .BackStyle = 0
1929:             .Visible   = .T.
1930:         ENDWITH
1931:         BINDEVENT(loc_oPagina.chk_4c_UltimaCompra, "Click", THIS, "ChkUltimaCompraClick")
1932: 
1933:         loc_oPagina.AddObject("txt_4c_UltimaCompra", "TextBox")
1934:         WITH loc_oPagina.txt_4c_UltimaCompra
1935:             .Top               = 639
1936:             .Left              = 159
1937:             .Width             = 80
1938:             .FontName          = "Courier New"
1939:             .Enabled           = .F.
1940:             .SpecialEffect     = 1
1941:             .ForeColor         = RGB(0, 0, 0)
1942:             .DisabledBackColor = RGB(255, 253, 179)
1943:             .DisabledForeColor = RGB(36, 84, 155)
1944:             .Visible           = .T.
1945:         ENDWITH
1946: 
1947:         loc_oPagina.AddObject("obj_4c_UltimaCompra", "OptionGroup")
1948:         WITH loc_oPagina.obj_4c_UltimaCompra
1949:             .ButtonCount = 2
1950:             .BorderStyle = 0
1951:             .BackStyle   = 0
1952:             .Value       = 1
1953:             .Top         = 637
1954:             .Left        = 239
1955:             .Width       = 236
1956:             .Height      = 25
1957:             .Visible     = .T.
1958:         ENDWITH
1959:         WITH loc_oPagina.obj_4c_UltimaCompra.Buttons(1)
1960:             .Caption   = "Antes desta Data"
1961:             .BackStyle = 0
1962:             .Value     = 1
1963:             .Enabled   = .F.
1964:             .Height    = 15
1965:             .Left      = 5
1966:             .Top       = 5
1967:             .Width     = 102
1968:             .AutoSize  = .T.
1969:             .ForeColor = RGB(255, 255, 255)
1970:         ENDWITH
1971:         WITH loc_oPagina.obj_4c_UltimaCompra.Buttons(2)
1972:             .Caption   = "Depois desta Data"
1973:             .BackStyle = 0
1974:             .Enabled   = .F.
1975:             .Height    = 15
1976:             .Left      = 125
1977:             .Top       = 5
1978:             .Width     = 106
1979:             .AutoSize  = .T.
1980:             .ForeColor = RGB(255, 255, 255)
1981:         ENDWITH
1982: 
1983:         *-- Grupo 20: Nome/Razao/Contato/Conjuge (OptionCli, legado Top=272) e Conjuge (legado Top=324/328)
1984:         loc_oPagina.AddObject("obj_4c_TipoNome", "OptionGroup")
1985:         WITH loc_oPagina.obj_4c_TipoNome
1986:             .ButtonCount = 4
1987:             .BorderStyle = 0
1988:             .BackStyle   = 0
1989:             .Value       = 1
1990:             .Top         = 362
1991:             .Left        = 359
1992:             .Width       = 274
1993:             .Height      = 27
1994:             .Visible     = .T.
1995:         ENDWITH
1996:         WITH loc_oPagina.obj_4c_TipoNome.Buttons(1)
1997:             .Caption   = "Nome"
1998:             .BackStyle = 0
1999:             .Value     = 1
2000:             .Height    = 17
2001:             .Left      = 5
2002:             .Style     = 0
2003:             .Top       = 5
2004:             .Width     = 67
2005:             .AutoSize  = .F.
2006:             .FontName  = "Tahoma"
2007:             .ForeColor = RGB(90, 90, 90)
2008:         ENDWITH
2009:         WITH loc_oPagina.obj_4c_TipoNome.Buttons(2)
2010:             .Caption   = "Raz" + CHR(227) + "o"
2011:             .BackStyle = 0
2012:             .Height    = 17
2013:             .Left      = 66
2014:             .Style     = 0
2015:             .Top       = 5
2016:             .Width     = 67
2017:             .AutoSize  = .F.
2018:             .FontName  = "Tahoma"
2019:             .ForeColor = RGB(90, 90, 90)
2020:         ENDWITH
2021:         WITH loc_oPagina.obj_4c_TipoNome.Buttons(3)
2022:             .Caption   = "Contato"
2023:             .Height    = 17
2024:             .Left      = 132

*-- Linhas 2058 a 2133:
2058:             .BackStyle = 0
2059:             .Visible   = .T.
2060:         ENDWITH
2061:         BINDEVENT(loc_oPagina.chk_4c_Conjuge, "Click", THIS, "ChkConjugeClick")
2062: 
2063:         loc_oPagina.AddObject("txt_4c_Conjuge", "TextBox")
2064:         WITH loc_oPagina.txt_4c_Conjuge
2065:             .Top               = 414
2066:             .Left              = 159
2067:             .Width             = 200
2068:             .FontName          = "Courier New"
2069:             .Enabled           = .F.
2070:             .SpecialEffect     = 1
2071:             .ForeColor         = RGB(0, 0, 0)
2072:             .DisabledBackColor = RGB(255, 253, 179)
2073:             .DisabledForeColor = RGB(36, 84, 155)
2074:             .Visible           = .T.
2075:         ENDWITH
2076: 
2077:         loc_oPagina.AddObject("lbl_4c_Conjuge", "Label")
2078:         WITH loc_oPagina.lbl_4c_Conjuge
2079:             .Caption   = "C" + CHR(244) + "njuge :"
2080:             .Top       = 418
2081:             .Left      = 88
2082:             .Width     = 49
2083:             .Height    = 15
2084:             .AutoSize  = .T.
2085:             .FontName  = "Tahoma"
2086:             .FontSize  = 8
2087:             .ForeColor = RGB(90, 90, 90)
2088:             .BackStyle = 0
2089:             .Visible   = .T.
2090:         ENDWITH
2091: 
2092:         *-- Grupo 21: Endereco utilizado na mala direta (Opt_Endes, legado Top=348)
2093:         loc_oPagina.AddObject("obj_4c_TipoEndereco", "OptionGroup")
2094:         WITH loc_oPagina.obj_4c_TipoEndereco
2095:             .ButtonCount = 2
2096:             .BorderStyle = 0
2097:             .BackStyle   = 0
2098:             .Value       = 1
2099:             .Top         = 438
2100:             .Left        = 359
2101:             .Width       = 193
2102:             .Height      = 25
2103:             .Visible     = .T.
2104:         ENDWITH
2105:         WITH loc_oPagina.obj_4c_TipoEndereco.Buttons(1)
2106:             .Caption   = "Endere" + CHR(231) + "o Principal"
2107:             .BackStyle = 0
2108:             .Value     = 1
2109:             .Height    = 15
2110:             .Left      = 5
2111:             .Style     = 0
2112:             .Top       = 5
2113:             .Width     = 105
2114:             .AutoSize  = .T.
2115:             .FontName  = "Tahoma"
2116:             .ForeColor = RGB(90, 90, 90)
2117:         ENDWITH
2118:         WITH loc_oPagina.obj_4c_TipoEndereco.Buttons(2)
2119:             .Caption   = "Entrega"
2120:             .BackStyle = 0
2121:             .Height    = 15
2122:             .Left      = 132
2123:             .Style     = 0
2124:             .Top       = 5
2125:             .Width     = 56
2126:             .AutoSize  = .T.
2127:             .FontName  = "Tahoma"
2128:             .ForeColor = RGB(90, 90, 90)
2129:         ENDWITH
2130: 
2131:         *-- Grupo 22: Endereco Iguais (Label26/OptEndIgual - OCULTOS no legado,
2132:         *-- transcritos fieis com Visible=.F.)
2133:         loc_oPagina.AddObject("lbl_4c_EnderecosIguais", "Label")

*-- Linhas 2145 a 2188:
2145:             .Visible   = .F.
2146:         ENDWITH
2147: 
2148:         loc_oPagina.AddObject("obj_4c_EnderecosIguais", "OptionGroup")
2149:         WITH loc_oPagina.obj_4c_EnderecosIguais
2150:             .ButtonCount = 3
2151:             .BorderStyle = 0
2152:             .BackStyle   = 0
2153:             .Value       = 1
2154:             .Top         = 661
2155:             .Left        = 151
2156:             .Width       = 375
2157:             .Height      = 25
2158:             .Visible     = .F.
2159:         ENDWITH
2160:         WITH loc_oPagina.obj_4c_EnderecosIguais.Buttons(1)
2161:             .Caption   = "Manter Todos"
2162:             .BackStyle = 0
2163:             .Value     = 1
2164:             .Height    = 15
2165:             .Left      = 5
2166:             .Style     = 0
2167:             .Top       = 5
2168:             .Width     = 84
2169:             .AutoSize  = .T.
2170:             .FontName  = "Tahoma"
2171:             .ForeColor = RGB(90, 90, 90)
2172:         ENDWITH
2173:         WITH loc_oPagina.obj_4c_EnderecosIguais.Buttons(2)
2174:             .Caption   = "Apenas Mais Antigo"
2175:             .BackStyle = 0
2176:             .Height    = 15
2177:             .Left      = 111
2178:             .Style     = 0
2179:             .Top       = 5
2180:             .Width     = 112
2181:             .AutoSize  = .T.
2182:             .FontName  = "Tahoma"
2183:             .ForeColor = RGB(90, 90, 90)
2184:         ENDWITH
2185:         WITH loc_oPagina.obj_4c_EnderecosIguais.Buttons(3)
2186:             .Caption   = "Apenas Mais Recente"
2187:             .Height    = 15
2188:             .Left      = 249

*-- Linhas 2256 a 2299:
2256:             .BackStyle = 0
2257:             .Visible   = .T.
2258:         ENDWITH
2259:         BINDEVENT(loc_oPagina.chk_4c_Mov, "Click", THIS, "ChkMovClick")
2260: 
2261:         loc_oPagina.AddObject("txt_4c_Dopes", "TextBox")
2262:         WITH loc_oPagina.txt_4c_Dopes
2263:             .Top               = 192
2264:             .Left              = 513
2265:             .Width             = 204
2266:             .FontName          = "Courier New"
2267:             .Enabled           = .F.
2268:             .SpecialEffect     = 1
2269:             .ForeColor         = RGB(0, 0, 0)
2270:             .DisabledBackColor = RGB(255, 253, 179)
2271:             .DisabledForeColor = RGB(36, 84, 155)
2272:             .Visible           = .T.
2273:         ENDWITH
2274: 
2275:         loc_oPagina.AddObject("lbl_4c_DataMovimentacao", "Label")
2276:         WITH loc_oPagina.lbl_4c_DataMovimentacao
2277:             .Caption   = "Data Movimenta" + CHR(231) + CHR(227) + "o :"
2278:             .Top       = 220
2279:             .Left      = 386
2280:             .Width     = 104
2281:             .Height    = 15
2282:             .AutoSize  = .T.
2283:             .FontName  = "Tahoma"
2284:             .FontSize  = 8
2285:             .ForeColor = RGB(0, 0, 0)
2286:             .BackStyle = 0
2287:             .Visible   = .T.
2288:         ENDWITH
2289: 
2290:         loc_oPagina.AddObject("txt_4c_DatasI", "TextBox")
2291:         WITH loc_oPagina.txt_4c_DatasI
2292:             .Top               = 216
2293:             .Left              = 513
2294:             .Width             = 82
2295:             .Enabled           = .F.
2296:             .SpecialEffect     = 1
2297:             .ForeColor         = RGB(0, 0, 0)
2298:             .DisabledBackColor = RGB(255, 253, 179)
2299:             .DisabledForeColor = RGB(36, 84, 155)

*-- Linhas 2439 a 3448:
2439:             .ReadOnly          = .T.
2440:             .Header1.Caption   = "Descri" + CHR(231) + CHR(227) + "o"
2441:         ENDWITH
2442: 
2443:         *-- Botoes Selecionar Tudo / Desmarcar (SelTudo / Apaga no legado)
2444:         loc_oPagina.AddObject("cmd_4c_SelTudo", "CommandButton")
2445:         WITH loc_oPagina.cmd_4c_SelTudo
2446:             .Top           = 265
2447:             .Left           = 833
2448:             .Width          = 45
2449:             .Height         = 45
2450:             .Caption        = ""
2451:             .Picture        = gc_4c_CaminhoIcones + "geral_marcar_26.jpg"
2452:             .ToolTipText    = "Selecionar"
2453:             .FontName       = "Arial"
2454:             .FontSize       = 7
2455:             .ForeColor      = RGB(255, 0, 0)
2456:             .BackColor      = RGB(255, 255, 255)
2457:             .Themes         = .F.
2458:             .TabStop        = .F.
2459:             .Visible        = .T.
2460:         ENDWITH
2461:         BINDEVENT(loc_oPagina.cmd_4c_SelTudo, "Click", THIS, "BtnSelTudoClick")
2462: 
2463:         loc_oPagina.AddObject("cmd_4c_Apaga", "CommandButton")
2464:         WITH loc_oPagina.cmd_4c_Apaga
2465:             .Top           = 309
2466:             .Left           = 833
2467:             .Width          = 45
2468:             .Height         = 45
2469:             .Caption        = ""
2470:             .Picture        = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
2471:             .ToolTipText    = "Desmarcar"
2472:             .FontName       = "Arial"
2473:             .FontSize       = 7
2474:             .ForeColor      = RGB(255, 0, 0)
2475:             .BackColor      = RGB(255, 255, 255)
2476:             .Themes         = .F.
2477:             .TabStop        = .F.
2478:             .Visible        = .T.
2479:         ENDWITH
2480:         BINDEVENT(loc_oPagina.cmd_4c_Apaga, "Click", THIS, "BtnApagaClick")
2481: 
2482:         *-- Botao Limpa Dados (legado Top=15, Left=763)
2483:         loc_oPagina.AddObject("cmd_4c_LimpaDados", "CommandButton")
2484:         WITH loc_oPagina.cmd_4c_LimpaDados
2485:             .Top           = 105
2486:             .Left           = 763
2487:             .Width          = 75
2488:             .Height         = 75
2489:             .Caption        = "Limpa Dados"
2490:             .Picture        = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
2491:             .PicturePosition = 13
2492:             .ToolTipText    = "Limpa Sele" + CHR(231) + CHR(227) + "o"
2493:             .FontName       = "Tahoma"
2494:             .FontBold       = .T.
2495:             .FontItalic     = .T.
2496:             .FontSize       = 8
2497:             .ForeColor      = RGB(90, 90, 90)
2498:             .BackColor      = RGB(255, 255, 255)
2499:             .Themes         = .F.
2500:             .SpecialEffect  = 0
2501:             .MousePointer   = 15
2502:             .WordWrap       = .T.
2503:             .AutoSize       = .F.
2504:             .Visible        = .T.
2505:         ENDWITH
2506:         BINDEVENT(loc_oPagina.cmd_4c_LimpaDados, "Click", THIS, "BtnLimpaDadosClick")
2507: 
2508:         THIS.TornarControlesVisiveis(loc_oPagina)
2509:     ENDPROC
2510: 
2511:     *===========================================================================
2512:     * Handlers dos checkboxes de filtro (Grupo 1-16) - habilitam/desabilitam
2513:     * o(s) campo(s) companheiro(s), transcrito do padrao do legado
2514:     * (Thisform.Pagina.Dados.<Campo>.Enabled = This.Value)
2515:     *===========================================================================
2516:     PROCEDURE ChkEmpresaClick()
2517:         LOCAL loc_oPg
2518:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2519:         loc_oPg.txt_4c_CodEmpresa.Enabled = loc_oPg.chk_4c_Empresa.Value
2520:         loc_oPg.txt_4c_Empresa.Enabled    = loc_oPg.chk_4c_Empresa.Value
2521:     ENDPROC
2522: 
2523:     PROCEDURE ChkCadastroClick()
2524:         LOCAL loc_oPg
2525:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2526:         loc_oPg.txt_4c_Cadastro.Enabled = loc_oPg.chk_4c_Cadastro.Value
2527:     ENDPROC
2528: 
2529:     PROCEDURE ChkVendedorClick()
2530:         LOCAL loc_oPg
2531:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2532:         loc_oPg.txt_4c_Vendedor.Enabled = loc_oPg.chk_4c_Vendedor.Value
2533:     ENDPROC
2534: 
2535:     PROCEDURE ChkClassificacaoClick()
2536:         LOCAL loc_oPg
2537:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2538:         loc_oPg.txt_4c_ClassificaI.Enabled = loc_oPg.chk_4c_Classificacao.Value
2539:         loc_oPg.txt_4c_ClassificaF.Enabled = loc_oPg.chk_4c_Classificacao.Value
2540:     ENDPROC
2541: 
2542:     PROCEDURE ChkProfissaoClick()
2543:         LOCAL loc_oPg
2544:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2545:         loc_oPg.txt_4c_Profissao.Enabled = loc_oPg.chk_4c_Profissao.Value
2546:     ENDPROC
2547: 
2548:     PROCEDURE ChkSituacaoClick()
2549:         LOCAL loc_oPg
2550:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2551:         loc_oPg.txt_4c_Situacao.Enabled                = loc_oPg.chk_4c_Situacao.Value
2552:         loc_oPg.obj_4c_OpcaoSituacao.Buttons(1).Enabled = loc_oPg.chk_4c_Situacao.Value
2553:         loc_oPg.obj_4c_OpcaoSituacao.Buttons(2).Enabled = loc_oPg.chk_4c_Situacao.Value
2554:     ENDPROC
2555: 
2556:     PROCEDURE ChkSexoClick()
2557:         LOCAL loc_oPg
2558:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2559:         loc_oPg.obj_4c_Sexo.SetAll("Enabled", loc_oPg.chk_4c_Sexo.Value)
2560:     ENDPROC
2561: 
2562:     PROCEDURE ChkFaixaNomesClick()
2563:         LOCAL loc_oPg
2564:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2565:         loc_oPg.txt_4c_FaixaNomesI.Enabled = loc_oPg.chk_4c_FaixaNomes.Value
2566:         loc_oPg.txt_4c_FaixaNomesF.Enabled = loc_oPg.chk_4c_FaixaNomes.Value
2567:     ENDPROC
2568: 
2569:     PROCEDURE ChkNomesClick()
2570:         LOCAL loc_oPg
2571:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2572:         loc_oPg.txt_4c_Nomes.Enabled = loc_oPg.chk_4c_Nomes.Value
2573:     ENDPROC
2574: 
2575:     PROCEDURE ChkRazaoSocialClick()
2576:         LOCAL loc_oPg
2577:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2578:         loc_oPg.txt_4c_RazaoSocial.Enabled = loc_oPg.chk_4c_RazaoSocial.Value
2579:     ENDPROC
2580: 
2581:     PROCEDURE ChkPaisClick()
2582:         LOCAL loc_oPg
2583:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2584:         loc_oPg.txt_4c_Pais.Enabled = loc_oPg.chk_4c_Pais.Value
2585:     ENDPROC
2586: 
2587:     PROCEDURE ChkCepClick()
2588:         LOCAL loc_oPg
2589:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2590:         loc_oPg.txt_4c_CepI.Enabled        = loc_oPg.chk_4c_Cep.Value
2591:         loc_oPg.txt_4c_CepF.Enabled        = loc_oPg.chk_4c_Cep.Value
2592:         loc_oPg.obj_4c_Cep.Buttons(1).Enabled = loc_oPg.chk_4c_Cep.Value
2593:         loc_oPg.obj_4c_Cep.Buttons(2).Enabled = loc_oPg.chk_4c_Cep.Value
2594:     ENDPROC
2595: 
2596:     PROCEDURE ChkBairroClick()
2597:         LOCAL loc_oPg
2598:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2599:         loc_oPg.txt_4c_Bairro.Enabled = loc_oPg.chk_4c_Bairro.Value
2600:     ENDPROC
2601: 
2602:     PROCEDURE ChkCidadeClick()
2603:         LOCAL loc_oPg
2604:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2605:         loc_oPg.txt_4c_Cidade.Enabled = loc_oPg.chk_4c_Cidade.Value
2606:     ENDPROC
2607: 
2608:     PROCEDURE ChkRegiaoClick()
2609:         LOCAL loc_oPg
2610:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2611:         loc_oPg.txt_4c_RegiaoI.Enabled = loc_oPg.chk_4c_Regiao.Value
2612:         loc_oPg.txt_4c_RegiaoF.Enabled = loc_oPg.chk_4c_Regiao.Value
2613:     ENDPROC
2614: 
2615:     PROCEDURE ChkUfClick()
2616:         LOCAL loc_oPg
2617:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2618:         loc_oPg.txt_4c_Uf.Enabled = loc_oPg.chk_4c_Uf.Value
2619:     ENDPROC
2620: 
2621:     PROCEDURE ChkIdadeClick()
2622:         LOCAL loc_oPg
2623:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2624:         loc_oPg.txt_4c_IdadeI.Enabled = loc_oPg.chk_4c_Idade.Value
2625:         loc_oPg.txt_4c_IdadeF.Enabled = loc_oPg.chk_4c_Idade.Value
2626:         loc_oPg.obj_4c_Idade.SetAll("Enabled", loc_oPg.chk_4c_Idade.Value)
2627:     ENDPROC
2628: 
2629:     PROCEDURE ChkAniversarioClick()
2630:         LOCAL loc_oPg
2631:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2632:         loc_oPg.txt_4c_AniversarioI.Enabled = loc_oPg.chk_4c_Aniversario.Value
2633:         loc_oPg.txt_4c_AniversarioF.Enabled = loc_oPg.chk_4c_Aniversario.Value
2634:         loc_oPg.obj_4c_Aniversario.SetAll("Enabled", loc_oPg.chk_4c_Aniversario.Value)
2635:     ENDPROC
2636: 
2637:     PROCEDURE ChkUltimaCompraClick()
2638:         LOCAL loc_oPg
2639:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2640:         loc_oPg.obj_4c_UltimaCompra.SetAll("Enabled", loc_oPg.chk_4c_UltimaCompra.Value)
2641:         loc_oPg.txt_4c_UltimaCompra.Enabled = loc_oPg.chk_4c_UltimaCompra.Value
2642:     ENDPROC
2643: 
2644:     PROCEDURE ChkConjugeClick()
2645:         LOCAL loc_oPg
2646:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2647:         loc_oPg.txt_4c_Conjuge.Enabled = loc_oPg.chk_4c_Conjuge.Value
2648:     ENDPROC
2649: 
2650:     *===========================================================================
2651:     * ChkMovClick - Habilita/desabilita o bloco de filtro por Movimentacao
2652:     * (dopes/datas/valores) OU por selecao na grade de tipos - transcrito do
2653:     * legado (SIGMLMLM.Pagina.Dados.ckmov.Click): os dois sao mutuamente
2654:     * exclusivos. Ao LIGAR, desmarca a grade (equivalente a Apaga.Click()).
2655:     *===========================================================================
2656:     PROCEDURE ChkMovClick()
2657:         LOCAL loc_oPg
2658:         loc_oPg = THIS.pgf_4c_Paginas.Page2
2659: 
2660:         loc_oPg.txt_4c_Dopes.Enabled  = loc_oPg.chk_4c_Mov.Value
2661:         loc_oPg.txt_4c_DatasI.Enabled = loc_oPg.chk_4c_Mov.Value
2662:         loc_oPg.txt_4c_DatasF.Enabled = loc_oPg.chk_4c_Mov.Value
2663:         loc_oPg.txt_4c_ValosI.Enabled = loc_oPg.chk_4c_Mov.Value
2664:         loc_oPg.txt_4c_ValosF.Enabled = loc_oPg.chk_4c_Mov.Value
2665: 
2666:         IF loc_oPg.chk_4c_Mov.Value
2667:             THIS.BtnApagaClick()
2668:             loc_oPg.grd_4c_TiposMov.Enabled = .F.
2669:         ELSE
2670:             loc_oPg.grd_4c_TiposMov.Enabled = .T.
2671:         ENDIF
2672:     ENDPROC
2673: 
2674:     *===========================================================================
2675:     * BtnSelTudoClick / BtnApagaClick - marca/desmarca todos os tipos da
2676:     * grade (transcrito de SelTudo.Click / Apaga.Click: Update CrTpOpe Set
2677:     * nMarcas = 1/0). O cursor de tipos de movimentacao eh populado pelo
2678:     * funil de carga da pagina de dados (fora do escopo desta fase) -
2679:     * os metodos sao no-op, sem erro, enquanto o cursor nao existir.
2680:     *===========================================================================
2681:     PROCEDURE BtnSelTudoClick()
2682:         LOCAL loc_nRecno
2683:         IF USED("cursor_4c_TiposMov")
2684:             loc_nRecno = RECNO("cursor_4c_TiposMov")
2685:             UPDATE cursor_4c_TiposMov SET nmarcas = 1
2686:             IF BETWEEN(loc_nRecno, 1, RECCOUNT("cursor_4c_TiposMov"))
2687:                 GOTO loc_nRecno IN cursor_4c_TiposMov
2688:             ENDIF
2689:             THIS.pgf_4c_Paginas.Page2.grd_4c_TiposMov.Refresh()
2690:         ENDIF
2691:     ENDPROC
2692: 
2693:     PROCEDURE BtnApagaClick()
2694:         LOCAL loc_nRecno
2695:         IF USED("cursor_4c_TiposMov")
2696:             loc_nRecno = RECNO("cursor_4c_TiposMov")
2697:             UPDATE cursor_4c_TiposMov SET nmarcas = 0
2698:             IF BETWEEN(loc_nRecno, 1, RECCOUNT("cursor_4c_TiposMov"))
2699:                 GOTO loc_nRecno IN cursor_4c_TiposMov
2700:             ENDIF
2701:             THIS.pgf_4c_Paginas.Page2.grd_4c_TiposMov.Refresh()
2702:         ENDIF
2703:     ENDPROC
2704: 
2705:     *===========================================================================
2706:     * BtnLimpaDadosClick - Limpa a selecao de filtro atual (Limpa.Click no
2707:     * legado): Replace NRegis With 0 + Delete SigMlCab + Commit + Requery.
2708:     * Confirmacao previa, igual ao legado (MessageBox 4+32+256).
2709:     *===========================================================================
2710:     PROCEDURE BtnLimpaDadosClick()
2711:         LOCAL loc_cCodigo, loc_cSQL, loc_nResultado
2712: 
2713:         IF !MsgConfirma("Deseja Limpar a Sele" + CHR(231) + CHR(227) + "o?", "Confirmar")
2714:             RETURN
2715:         ENDIF
2716: 
2717:         loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigos)
2718: 
2719:         IF EMPTY(loc_cCodigo)
2720:             RETURN
2721:         ENDIF
2722: 
2723:         TRY
2724:             THIS.this_oBusinessObject.this_nNregis = 0
2725: 
2726:             loc_cSQL = "DELETE FROM SigMlCab WHERE codigos = " + EscaparSQL(loc_cCodigo)
2727:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
2728: 
2729:             IF loc_nResultado < 0
2730:                 MostrarErro("Erro ao limpar sele" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
2731:                     CapturarErroSQL(), "Erro SQL")
2732:             ELSE
2733:                 THIS.pgf_4c_Paginas.Page2.txt_4c_Regs.Value = "0"
2734:                 MsgInfo("Sele" + CHR(231) + CHR(227) + "o limpa com sucesso!", "Confirmar")
2735:             ENDIF
2736:         CATCH TO loException
2737:             MostrarErro("Erro ao limpar sele" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
2738:                 loException.Message, "FormSigMlMlm.BtnLimpaDadosClick")
2739:         ENDTRY
2740:     ENDPROC
2741: 
2742:     *===========================================================================
2743:     * Lookups (FormBuscaAuxiliar) - Padrao A: SQL no caller (prefixo LIKE +
2744:     * fallback show-all), CREATEOBJECT sem parametros + DefinirCursor +
2745:     * Mostrar(). Campo so recebe o CODIGO selecionado (o legado nao tem
2746:     * caixa de descricao companheira para nenhum destes 7 campos).
2747:     *===========================================================================
2748:     PROCEDURE ValidarEstado()
2749:         IF THIS.this_lEmLookup
2750:             RETURN
2751:         ENDIF
2752:         THIS.this_lEmLookup = .T.
2753:         THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_Uf, ;
2754:             "SigCdUfs", "estados", "descrs", "", ;
2755:             "cursor_4c_BuscaUf", "Sele" + CHR(231) + CHR(227) + "o de UF")
2756:         THIS.this_lEmLookup = .F.
2757:     ENDPROC
2758: 
2759:     PROCEDURE ValidarCadastro()
2760:         IF THIS.this_lEmLookup
2761:             RETURN
2762:         ENDIF
2763:         THIS.this_lEmLookup = .T.
2764:         *-- Transcrito do legado (Cadastro.Valid): filtro fixo Tpcads = 1
2765:         THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_Cadastro, ;
2766:             "SigCdGcr", "codigos", "descrs", "tpcads = 1", ;
2767:             "cursor_4c_BuscaGcr", "Sele" + CHR(231) + CHR(227) + "o de Grupo de Contas")
2768:         THIS.this_lEmLookup = .F.
2769:     ENDPROC
2770: 
2771:     PROCEDURE ValidarClassificaI()
2772:         LOCAL loc_cFiltro
2773:         IF THIS.this_lEmLookup
2774:             RETURN
2775:         ENDIF
2776:         THIS.this_lEmLookup = .T.
2777:         *-- Transcrito do legado (Classificai.Valid): Grupos = Cadastro.Value
2778:         loc_cFiltro = "grupos = " + EscaparSQL(PADR(THIS.pgf_4c_Paginas.Page2.txt_4c_Cadastro.Value, 10))
2779:         THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_ClassificaI, ;
2780:             "SigCdClc", "codigos", "descs", loc_cFiltro, ;
2781:             "cursor_4c_BuscaClc", "Sele" + CHR(231) + CHR(227) + "o de Classifica" + CHR(231) + CHR(227) + "o")
2782:         THIS.this_lEmLookup = .F.
2783:     ENDPROC
2784: 
2785:     PROCEDURE ValidarClassificaF()
2786:         LOCAL loc_cFiltro
2787:         IF THIS.this_lEmLookup
2788:             RETURN
2789:         ENDIF
2790:         THIS.this_lEmLookup = .T.
2791:         *-- Transcrito do legado (Classificas.Valid): Grupos = Cadastro.Value
2792:         loc_cFiltro = "grupos = " + EscaparSQL(PADR(THIS.pgf_4c_Paginas.Page2.txt_4c_Cadastro.Value, 10))
2793:         THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_ClassificaF, ;
2794:             "SigCdClc", "codigos", "descs", loc_cFiltro, ;
2795:             "cursor_4c_BuscaClc", "Sele" + CHR(231) + CHR(227) + "o de Classifica" + CHR(231) + CHR(227) + "o")
2796:         THIS.this_lEmLookup = .F.
2797:     ENDPROC
2798: 
2799:     PROCEDURE ValidarRegiaoI()
2800:         IF THIS.this_lEmLookup
2801:             RETURN
2802:         ENDIF
2803:         THIS.this_lEmLookup = .T.
2804:         THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_RegiaoI, ;
2805:             "SigCdReg", "regiaos", "descs", "", ;
2806:             "cursor_4c_BuscaReg", "Sele" + CHR(231) + CHR(227) + "o de Regi" + CHR(227) + "o")
2807:         THIS.this_lEmLookup = .F.
2808:     ENDPROC
2809: 
2810:     PROCEDURE ValidarRegiaoF()
2811:         IF THIS.this_lEmLookup
2812:             RETURN
2813:         ENDIF
2814:         THIS.this_lEmLookup = .T.
2815:         THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_RegiaoF, ;
2816:             "SigCdReg", "regiaos", "descs", "", ;
2817:             "cursor_4c_BuscaReg", "Sele" + CHR(231) + CHR(227) + "o de Regi" + CHR(227) + "o")
2818:         THIS.this_lEmLookup = .F.
2819:     ENDPROC
2820: 
2821:     PROCEDURE ValidarSituacao()
2822:         IF THIS.this_lEmLookup
2823:             RETURN
2824:         ENDIF
2825:         THIS.this_lEmLookup = .T.
2826:         THIS.ExecutarLookupCampo(THIS.pgf_4c_Paginas.Page2.txt_4c_Situacao, ;
2827:             "SigCdCst", "codigos", "descrs", "", ;
2828:             "cursor_4c_BuscaCst", "Sele" + CHR(231) + CHR(227) + "o de Situa" + CHR(231) + CHR(227) + "o da Conta")
2829:         THIS.this_lEmLookup = .F.
2830:     ENDPROC
2831: 
2832:     *===========================================================================
2833:     * ExecutarLookupCampo - tenta match EXATO no valor digitado; se nao
2834:     * achar, delega para AbrirLookupCampo (picker com prefixo LIKE).
2835:     *===========================================================================
2836:     PROCEDURE ExecutarLookupCampo(par_oTxt, par_cTabela, par_cCampoCod, par_cCampoDesc, par_cFiltro, par_cCursor, par_cTitulo)
2837:         LOCAL loc_cValor, loc_cSQL, loc_nResultado, loc_cWhere
2838: 
2839:         loc_cValor = ALLTRIM(par_oTxt.Value)
2840:         IF EMPTY(loc_cValor)
2841:             RETURN
2842:         ENDIF
2843: 
2844:         IF USED(par_cCursor)
2845:             USE IN (par_cCursor)
2846:         ENDIF
2847: 
2848:         loc_cWhere = par_cCampoCod + " = " + EscaparSQL(loc_cValor)
2849:         IF !EMPTY(par_cFiltro)
2850:             loc_cWhere = loc_cWhere + " AND " + par_cFiltro
2851:         ENDIF
2852:         loc_cSQL = "SELECT " + par_cCampoCod + ", " + par_cCampoDesc + " FROM " + par_cTabela + ;
2853:             " WHERE " + loc_cWhere
2854:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
2855: 
2856:         IF loc_nResultado > 0 AND RECCOUNT(par_cCursor) > 0
2857:             par_oTxt.Value = ALLTRIM(EVALUATE(par_cCursor + "." + par_cCampoCod))
2858:             IF USED(par_cCursor)
2859:                 USE IN (par_cCursor)
2860:             ENDIF
2861:         ELSE
2862:             IF USED(par_cCursor)
2863:                 USE IN (par_cCursor)
2864:             ENDIF
2865:             THIS.AbrirLookupCampo(par_oTxt, par_cTabela, par_cCampoCod, par_cCampoDesc, par_cFiltro, ;
2866:                 loc_cValor, par_cCursor, par_cTitulo)
2867:         ENDIF
2868:     ENDPROC
2869: 
2870:     *===========================================================================
2871:     * AbrirLookupCampo - picker com prefixo LIKE (codigo OU descricao);
2872:     * sem resultado, cai no show-all (regra #37 Pattern A canonico).
2873:     *===========================================================================
2874:     PROCEDURE AbrirLookupCampo(par_oTxt, par_cTabela, par_cCampoCod, par_cCampoDesc, par_cFiltro, par_cValor, par_cCursor, par_cTitulo)
2875:         LOCAL loc_cSQL, loc_nResultado, loc_cWhere, loc_oLookup
2876: 
2877:         IF USED(par_cCursor)
2878:             USE IN (par_cCursor)
2879:         ENDIF
2880: 
2881:         loc_cWhere = ""
2882:         IF !EMPTY(par_cValor)
2883:             loc_cWhere = "(" + par_cCampoCod + " LIKE " + EscaparSQL(par_cValor + "%") + ;
2884:                 " OR " + par_cCampoDesc + " LIKE " + EscaparSQL(par_cValor + "%") + ")"
2885:         ENDIF
2886:         IF !EMPTY(par_cFiltro)
2887:             IF EMPTY(loc_cWhere)
2888:                 loc_cWhere = par_cFiltro
2889:             ELSE
2890:                 loc_cWhere = loc_cWhere + " AND " + par_cFiltro
2891:             ENDIF
2892:         ENDIF
2893: 
2894:         loc_cSQL = "SELECT " + par_cCampoCod + ", " + par_cCampoDesc + " FROM " + par_cTabela
2895:         IF !EMPTY(loc_cWhere)
2896:             loc_cSQL = loc_cSQL + " WHERE " + loc_cWhere
2897:         ENDIF
2898:         loc_cSQL = loc_cSQL + " ORDER BY " + par_cCampoCod
2899:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
2900: 
2901:         IF loc_nResultado > 0 AND RECCOUNT(par_cCursor) = 0 AND !EMPTY(par_cValor)
2902:             IF USED(par_cCursor)
2903:                 USE IN (par_cCursor)
2904:             ENDIF
2905:             loc_cSQL = "SELECT " + par_cCampoCod + ", " + par_cCampoDesc + " FROM " + par_cTabela
2906:             IF !EMPTY(par_cFiltro)
2907:                 loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
2908:             ENDIF
2909:             loc_cSQL = loc_cSQL + " ORDER BY " + par_cCampoCod
2910:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
2911:         ENDIF
2912: 
2913:         IF loc_nResultado > 0 AND RECCOUNT(par_cCursor) > 0
2914:             loc_oLookup = CREATEOBJECT("FormBuscaAuxiliar")
2915:             loc_oLookup.DefinirCursor(par_cCursor, par_cCampoCod, par_cCampoDesc, par_cTitulo)
2916:             IF loc_oLookup.Mostrar()
2917:                 par_oTxt.Value = loc_oLookup.cCodigoSelecionado
2918:             ENDIF
2919:             loc_oLookup.Release()
2920:         ENDIF
2921: 
2922:         IF USED(par_cCursor)
2923:             USE IN (par_cCursor)
2924:         ENDIF
2925:     ENDPROC
2926: 
2927:     *===========================================================================
2928:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
2929:     * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
2930:     *===========================================================================
2931:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
2932:         LOCAL loc_nI, loc_oObjeto, loc_nP
2933: 
2934:         FOR loc_nI = 1 TO par_oContainer.ControlCount
2935:             loc_oObjeto = par_oContainer.Controls(loc_nI)
2936: 
2937:             IF VARTYPE(loc_oObjeto) = "O"
2938:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
2939:                     loc_oObjeto.Visible = .T.
2940:                 ENDIF
2941: 
2942:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
2943:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
2944:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
2945:                     ENDFOR
2946:                 ENDIF
2947: 
2948:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
2949:                     THIS.TornarControlesVisiveis(loc_oObjeto)
2950:                 ENDIF
2951:             ENDIF
2952:         ENDFOR
2953:     ENDPROC
2954: 
2955:     *===========================================================================
2956:     * BtnIncluirClick - Abre Page2 para novo filtro de mailing
2957:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2958:     *===========================================================================
2959:     PROCEDURE BtnIncluirClick()
2960:         THIS.this_oBusinessObject.NovoRegistro()
2961:         THIS.LimparCampos()
2962:         THIS.this_cModoAtual = "INCLUIR"
2963:         THIS.HabilitarCampos(.T.)
2964:         THIS.AjustarBotoesPorModo()
2965:         THIS.AlternarPagina(2)
2966:     ENDPROC
2967: 
2968:     *===========================================================================
2969:     * BtnVisualizarClick - Abre Page2 em modo somente leitura
2970:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2971:     *===========================================================================
2972:     PROCEDURE BtnVisualizarClick()
2973:         LOCAL loc_cCodigo
2974:         loc_cCodigo = ""
2975: 
2976:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
2977:             SELECT cursor_4c_Dados
2978:             loc_cCodigo = ALLTRIM(cursor_4c_Dados.codigos)
2979:         ENDIF
2980: 
2981:         IF EMPTY(loc_cCodigo)
2982:             MsgAviso("Selecione um filtro de mailing para visualizar.")
2983:         ELSE
2984:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
2985:                 THIS.this_cModoAtual = "VISUALIZAR"
2986:                 THIS.BOParaForm()
2987:                 THIS.HabilitarCampos(.F.)
2988:                 THIS.AjustarBotoesPorModo()
2989:                 THIS.AlternarPagina(2)
2990:             ENDIF
2991:         ENDIF
2992:     ENDPROC
2993: 
2994:     *===========================================================================
2995:     * BtnAlterarClick - Abre Page2 para alterar filtro de mailing selecionado
2996:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2997:     *===========================================================================
2998:     PROCEDURE BtnAlterarClick()
2999:         LOCAL loc_cCodigo
3000:         loc_cCodigo = ""
3001: 
3002:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
3003:             SELECT cursor_4c_Dados
3004:             loc_cCodigo = ALLTRIM(cursor_4c_Dados.codigos)
3005:         ENDIF
3006: 
3007:         IF EMPTY(loc_cCodigo)
3008:             MsgAviso("Selecione um filtro de mailing para alterar.")
3009:         ELSE
3010:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
3011:                 THIS.this_oBusinessObject.EditarRegistro()
3012:                 THIS.this_cModoAtual = "ALTERAR"
3013:                 THIS.BOParaForm()
3014:                 THIS.HabilitarCampos(.T.)
3015:                 THIS.AjustarBotoesPorModo()
3016:                 THIS.AlternarPagina(2)
3017:             ENDIF
3018:         ENDIF
3019:     ENDPROC
3020: 
3021:     *===========================================================================
3022:     * BtnExcluirClick - Exclui filtro de mailing selecionado com confirmacao
3023:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3024:     *===========================================================================
3025:     PROCEDURE BtnExcluirClick()
3026:         LOCAL loc_cCodigo
3027:         loc_cCodigo = ""
3028: 
3029:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
3030:             SELECT cursor_4c_Dados
3031:             loc_cCodigo = ALLTRIM(cursor_4c_Dados.codigos)
3032:         ENDIF
3033: 
3034:         IF EMPTY(loc_cCodigo)
3035:             MsgAviso("Selecione um filtro de mailing para excluir.")
3036:         ELSE
3037:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
3038:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do filtro de mailing [" + loc_cCodigo + "]?", ;
3039:                     "Confirmar Exclus" + CHR(227) + "o")
3040:                     IF THIS.this_oBusinessObject.Excluir()
3041:                         MsgInfo("Filtro de mailing exclu" + CHR(237) + "do com sucesso!")
3042:                         THIS.CarregarLista()
3043:                     ENDIF
3044:                 ENDIF
3045:             ENDIF
3046:         ENDIF
3047:     ENDPROC
3048: 
3049:     *===========================================================================
3050:     * BtnBuscarClick - "Procurar" do legado (Grupo_op): QUINTO botao do mesmo
3051:     * CommandGroup de Inserir/Consultar/Alterar/Excluir (legado Left=309, logo
3052:     * apos Excluir Left=233 - mesma posicao de cmd_4c_Buscar). Transcrito de
3053:     * Pagina.Lista.Grupo_op.Click: pcEscolha='PROCURAR' cai no MESMO Case de
3054:     * 'INSERIR' (foca Get_Descs) mas NAO entra no Inlist('CONSULTAR','ALTERAR',
3055:     * 'EXCLUIR') que recarrega crSigMlCab, nem no Inlist('INSERIR','ALTERAR')
3056:     * de Pagina.Dados.Grupo_Salva.Salva.Click que grava - ou seja, "Procurar"
3057:     * so abre a pagina de Dados para o usuario montar/ajustar criterios sem
3058:     * persistir; o Confirmar em modo BUSCAR apenas volta para a lista.
3059:     *===========================================================================
3060:     PROCEDURE BtnBuscarClick()
3061:         LOCAL loc_cCodigo
3062:         loc_cCodigo = ""
3063: 
3064:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
3065:             SELECT cursor_4c_Dados
3066:             loc_cCodigo = ALLTRIM(cursor_4c_Dados.codigos)
3067:         ENDIF
3068: 
3069:         IF !EMPTY(loc_cCodigo)
3070:             IF !THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
3071:                 RETURN
3072:             ENDIF
3073:             THIS.BOParaForm()
3074:         ELSE
3075:             THIS.this_oBusinessObject.NovoRegistro()
3076:             THIS.LimparCampos()
3077:         ENDIF
3078: 
3079:         THIS.this_cModoAtual = "BUSCAR"
3080:         THIS.HabilitarCampos(.T.)
3081:         THIS.AjustarBotoesPorModo()
3082:         THIS.AlternarPagina(2)
3083:     ENDPROC
3084: 
3085:     *===========================================================================
3086:     * BtnSalvarClick - Pagina.Dados.Grupo_Salva.Salva.Click do legado.
3087:     * O bloco de validacao/gravacao so roda em INSERIR/ALTERAR (regra #37 do
3088:     * legado: Inlist(pcEscolha,'INSERIR','ALTERAR')) - em modo BUSCAR
3089:     * (Procurar) o Confirmar apenas devolve a Lista, sem persistir.
3090:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3091:     *===========================================================================
3092:     PROCEDURE BtnSalvarClick()
3093:         LOCAL loc_oPg
3094: 
3095:         IF THIS.this_cModoAtual = "BUSCAR"
3096:             THIS.AlternarPagina(1)
3097:             RETURN
3098:         ENDIF
3099: 
3100:         loc_oPg = THIS.pgf_4c_Paginas.Page2
3101: 
3102:         IF EMPTY(ALLTRIM(loc_oPg.txt_4c_Descricao.Value))
3103:             MsgAviso("Descri" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida!!!")
3104:             loc_oPg.txt_4c_Descricao.SetFocus()
3105:             RETURN
3106:         ENDIF
3107: 
3108:         IF loc_oPg.chk_4c_Cadastro.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Cadastro.Value))
3109:             MsgAviso("Grupo inv" + CHR(225) + "lido!!!")
3110:             loc_oPg.txt_4c_Cadastro.SetFocus()
3111:             RETURN
3112:         ENDIF
3113: 
3114:         IF loc_oPg.chk_4c_Empresa.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_CodEmpresa.Value))
3115:             MsgAviso("Empresa inv" + CHR(225) + "lida!!!")
3116:             loc_oPg.txt_4c_CodEmpresa.SetFocus()
3117:             RETURN
3118:         ENDIF
3119: 
3120:         IF loc_oPg.chk_4c_FaixaNomes.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_FaixaNomesI.Value)) ;
3121:                 AND EMPTY(ALLTRIM(loc_oPg.txt_4c_FaixaNomesF.Value))
3122:             MsgAviso("Faixa inv" + CHR(225) + "lida!!!")
3123:             loc_oPg.txt_4c_FaixaNomesI.SetFocus()
3124:             RETURN
3125:         ENDIF
3126: 
3127:         IF loc_oPg.chk_4c_Nomes.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Nomes.Value))
3128:             MsgAviso("Nome inv" + CHR(225) + "lido!!!")
3129:             loc_oPg.txt_4c_Nomes.SetFocus()
3130:             RETURN
3131:         ENDIF
3132: 
3133:         IF loc_oPg.chk_4c_RazaoSocial.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_RazaoSocial.Value))
3134:             MsgAviso("Razao Social inv" + CHR(225) + "lida!!!")
3135:             loc_oPg.txt_4c_RazaoSocial.SetFocus()
3136:             RETURN
3137:         ENDIF
3138: 
3139:         IF loc_oPg.chk_4c_Conjuge.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Conjuge.Value))
3140:             MsgAviso("C" + CHR(244) + "njuge inv" + CHR(225) + "lido!!!")
3141:             loc_oPg.txt_4c_Conjuge.SetFocus()
3142:             RETURN
3143:         ENDIF
3144: 
3145:         IF loc_oPg.chk_4c_Profissao.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Profissao.Value))
3146:             MsgAviso("Profiss" + CHR(227) + "o inv" + CHR(225) + "lida!!!")
3147:             loc_oPg.txt_4c_Profissao.SetFocus()
3148:             RETURN
3149:         ENDIF
3150: 
3151:         IF loc_oPg.chk_4c_Cep.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_CepI.Value)) ;
3152:                 AND EMPTY(ALLTRIM(loc_oPg.txt_4c_CepF.Value))
3153:             MsgAviso("CEP inv" + CHR(225) + "lido!!!")
3154:             loc_oPg.txt_4c_CepI.SetFocus()
3155:             RETURN
3156:         ENDIF
3157: 
3158:         IF loc_oPg.chk_4c_Pais.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Pais.Value))
3159:             MsgAviso("Pa" + CHR(237) + "s inv" + CHR(225) + "lido!!!")
3160:             loc_oPg.txt_4c_Pais.SetFocus()
3161:             RETURN
3162:         ENDIF
3163: 
3164:         IF loc_oPg.chk_4c_Bairro.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Bairro.Value))
3165:             MsgAviso("Bairro inv" + CHR(225) + "lido!!!")
3166:             loc_oPg.txt_4c_Bairro.SetFocus()
3167:             RETURN
3168:         ENDIF
3169: 
3170:         IF loc_oPg.chk_4c_Cidade.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Cidade.Value))
3171:             MsgAviso("Cidade inv" + CHR(225) + "lida!!!")
3172:             loc_oPg.txt_4c_Cidade.SetFocus()
3173:             RETURN
3174:         ENDIF
3175: 
3176:         IF loc_oPg.chk_4c_Uf.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Uf.Value))
3177:             MsgAviso("UF inv" + CHR(225) + "lida!!!")
3178:             loc_oPg.txt_4c_Uf.SetFocus()
3179:             RETURN
3180:         ENDIF
3181: 
3182:         IF loc_oPg.chk_4c_Regiao.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_RegiaoI.Value)) ;
3183:                 AND EMPTY(ALLTRIM(loc_oPg.txt_4c_RegiaoF.Value))
3184:             MsgAviso("Regi" + CHR(227) + "o inv" + CHR(225) + "lida!!!")
3185:             loc_oPg.txt_4c_RegiaoI.SetFocus()
3186:             RETURN
3187:         ENDIF
3188: 
3189:         IF loc_oPg.chk_4c_Aniversario.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_AniversarioI.Value)) ;
3190:                 AND EMPTY(ALLTRIM(loc_oPg.txt_4c_AniversarioF.Value))
3191:             MsgAviso("Data de Anivers" + CHR(225) + "rio inv" + CHR(225) + "lida!!!")
3192:             loc_oPg.txt_4c_AniversarioI.SetFocus()
3193:             RETURN
3194:         ENDIF
3195: 
3196:         IF loc_oPg.chk_4c_UltimaCompra.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_UltimaCompra.Value))
3197:             MsgAviso("Data da Movimenta" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida!!!")
3198:             loc_oPg.txt_4c_UltimaCompra.SetFocus()
3199:             RETURN
3200:         ENDIF
3201: 
3202:         IF loc_oPg.chk_4c_Situacao.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Situacao.Value))
3203:             MsgAviso("Situa" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida!!!")
3204:             loc_oPg.txt_4c_Situacao.SetFocus()
3205:             RETURN
3206:         ENDIF
3207: 
3208:         IF loc_oPg.chk_4c_Vendedor.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Vendedor.Value))
3209:             MsgAviso("Representante inv" + CHR(225) + "lido!!!")
3210:             loc_oPg.txt_4c_Vendedor.SetFocus()
3211:             RETURN
3212:         ENDIF
3213: 
3214:         IF loc_oPg.chk_4c_Classificacao.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_ClassificaI.Value)) ;
3215:                 AND EMPTY(ALLTRIM(loc_oPg.txt_4c_ClassificaF.Value))
3216:             MsgAviso("Classifica" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida!!!")
3217:             loc_oPg.txt_4c_ClassificaI.SetFocus()
3218:             RETURN
3219:         ENDIF
3220: 
3221:         IF loc_oPg.chk_4c_Mov.Value AND EMPTY(ALLTRIM(loc_oPg.txt_4c_Dopes.Value))
3222:             MsgAviso("Movimenta" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida!!!")
3223:             loc_oPg.txt_4c_Dopes.SetFocus()
3224:             RETURN
3225:         ENDIF
3226: 
3227:         IF loc_oPg.chk_4c_Mov.Value AND (EMPTY(ALLTRIM(loc_oPg.txt_4c_DatasI.Value)) ;
3228:                 OR EMPTY(ALLTRIM(loc_oPg.txt_4c_DatasF.Value)))
3229:             MsgAviso("Datas Movimenta" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lidas!!!")
3230:             loc_oPg.txt_4c_DatasI.SetFocus()
3231:             RETURN
3232:         ENDIF
3233: 
3234:         IF loc_oPg.chk_4c_Mov.Value AND (EMPTY(ALLTRIM(loc_oPg.txt_4c_ValosI.Value)) ;
3235:                 OR EMPTY(ALLTRIM(loc_oPg.txt_4c_ValosF.Value)))
3236:             MsgAviso("Valores Movimenta" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lidos!!!")
3237:             loc_oPg.txt_4c_ValosI.SetFocus()
3238:             RETURN
3239:         ENDIF
3240: 
3241:         THIS.FormParaBO()
3242: 
3243:         IF THIS.this_oBusinessObject.Salvar()
3244:             MsgInfo("Filtro de mailing salvo com sucesso!", "Confirmar")
3245:             THIS.AlternarPagina(1)
3246:         ELSE
3247:             IF !THIS.this_oBusinessObject.this_lErroExibido
3248:                 MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel gravar o filtro de mailing.", "Confirmar")
3249:             ENDIF
3250:         ENDIF
3251:     ENDPROC
3252: 
3253:     *===========================================================================
3254:     * BtnCancelarClick - Pagina.Dados.Grupo_Salva.Cancelar.Click do legado
3255:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3256:     *===========================================================================
3257:     PROCEDURE BtnCancelarClick()
3258:         THIS.this_oBusinessObject.CancelarEdicao()
3259:         THIS.AlternarPagina(1)
3260:     ENDPROC
3261: 
3262:     *===========================================================================
3263:     * BtnEncerrarClick - Fecha o formulario
3264:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3265:     *===========================================================================
3266:     PROCEDURE BtnEncerrarClick()
3267:         THIS.Release()
3268:     ENDPROC
3269: 
3270:     *===========================================================================
3271:     * AjustarBotoesPorModo - Confirmar fica desabilitado em VISUALIZAR (so
3272:     * leitura); nos demais modos (INCLUIR/ALTERAR/BUSCAR) os dois ficam ativos.
3273:     *===========================================================================
3274:     PROCEDURE AjustarBotoesPorModo()
3275:         LOCAL loc_oPg2
3276:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
3277: 
3278:         DO CASE
3279:         CASE THIS.this_cModoAtual = "VISUALIZAR"
3280:             loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = .F.
3281:             loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled  = .T.
3282:         OTHERWISE
3283:             loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = .T.
3284:             loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled  = .T.
3285:         ENDCASE
3286:     ENDPROC
3287: 
3288:     *===========================================================================
3289:     * HabilitarCampos - par_lHabilitar = .F. forca toda a pagina de Dados para
3290:     * somente leitura (VISUALIZAR). par_lHabilitar = .T. habilita cada
3291:     * checkbox-mestre e, para o(s) campo(s) companheiro(s), reproduz o padrao
3292:     * dos handlers Chk*Click: so fica editavel se o checkbox correspondente
3293:     * JA estiver marcado (preenchido por BOParaForm/LimparCampos antes desta
3294:     * chamada - ver BtnIncluirClick/BtnAlterarClick/BtnVisualizarClick/
3295:     * BtnBuscarClick). txt_4c_Codigo e txt_4c_Regs sao SEMPRE somente leitura
3296:     * (getCodigos/Get_regs tem When retornando .F. no legado, em qualquer modo).
3297:     *===========================================================================
3298:     PROCEDURE HabilitarCampos(par_lHabilitar)
3299:         LOCAL loc_oPg
3300:         loc_oPg = THIS.pgf_4c_Paginas.Page2
3301: 
3302:         loc_oPg.txt_4c_Codigo.Enabled    = .F.
3303:         loc_oPg.txt_4c_Regs.Enabled      = .F.
3304:         loc_oPg.txt_4c_Descricao.Enabled = par_lHabilitar
3305: 
3306:         loc_oPg.chk_4c_Empresa.Enabled       = par_lHabilitar
3307:         loc_oPg.chk_4c_Cadastro.Enabled      = par_lHabilitar
3308:         loc_oPg.chk_4c_Vendedor.Enabled      = par_lHabilitar
3309:         loc_oPg.chk_4c_Classificacao.Enabled = par_lHabilitar
3310:         loc_oPg.chk_4c_Profissao.Enabled     = par_lHabilitar
3311:         loc_oPg.chk_4c_Situacao.Enabled      = par_lHabilitar
3312:         loc_oPg.chk_4c_Sexo.Enabled          = par_lHabilitar
3313:         loc_oPg.chk_4c_FaixaNomes.Enabled    = par_lHabilitar
3314:         loc_oPg.chk_4c_Nomes.Enabled         = par_lHabilitar
3315:         loc_oPg.chk_4c_RazaoSocial.Enabled   = par_lHabilitar
3316:         loc_oPg.chk_4c_Pais.Enabled          = par_lHabilitar
3317:         loc_oPg.chk_4c_Cep.Enabled           = par_lHabilitar
3318:         loc_oPg.chk_4c_Bairro.Enabled        = par_lHabilitar
3319:         loc_oPg.chk_4c_Cidade.Enabled        = par_lHabilitar
3320:         loc_oPg.chk_4c_Regiao.Enabled        = par_lHabilitar
3321:         loc_oPg.chk_4c_Uf.Enabled            = par_lHabilitar
3322:         loc_oPg.chk_4c_Idade.Enabled         = par_lHabilitar
3323:         loc_oPg.chk_4c_Aniversario.Enabled   = par_lHabilitar
3324:         loc_oPg.chk_4c_UltimaCompra.Enabled  = par_lHabilitar
3325:         loc_oPg.chk_4c_Conjuge.Enabled       = par_lHabilitar
3326:         loc_oPg.chk_4c_Mov.Enabled           = par_lHabilitar
3327: 
3328:         loc_oPg.txt_4c_CodEmpresa.Enabled    = par_lHabilitar AND loc_oPg.chk_4c_Empresa.Value
3329:         loc_oPg.txt_4c_Empresa.Enabled       = par_lHabilitar AND loc_oPg.chk_4c_Empresa.Value
3330:         loc_oPg.txt_4c_Cadastro.Enabled      = par_lHabilitar AND loc_oPg.chk_4c_Cadastro.Value
3331:         loc_oPg.txt_4c_Vendedor.Enabled      = par_lHabilitar AND loc_oPg.chk_4c_Vendedor.Value
3332:         loc_oPg.txt_4c_ClassificaI.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_Classificacao.Value
3333:         loc_oPg.txt_4c_ClassificaF.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_Classificacao.Value
3334:         loc_oPg.txt_4c_Profissao.Enabled     = par_lHabilitar AND loc_oPg.chk_4c_Profissao.Value
3335:         loc_oPg.txt_4c_Situacao.Enabled      = par_lHabilitar AND loc_oPg.chk_4c_Situacao.Value
3336:         loc_oPg.obj_4c_OpcaoSituacao.Buttons(1).Enabled = par_lHabilitar AND loc_oPg.chk_4c_Situacao.Value
3337:         loc_oPg.obj_4c_OpcaoSituacao.Buttons(2).Enabled = par_lHabilitar AND loc_oPg.chk_4c_Situacao.Value
3338:         loc_oPg.obj_4c_Sexo.SetAll("Enabled", par_lHabilitar AND loc_oPg.chk_4c_Sexo.Value)
3339:         loc_oPg.txt_4c_FaixaNomesI.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_FaixaNomes.Value
3340:         loc_oPg.txt_4c_FaixaNomesF.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_FaixaNomes.Value
3341:         loc_oPg.txt_4c_Nomes.Enabled         = par_lHabilitar AND loc_oPg.chk_4c_Nomes.Value
3342:         loc_oPg.txt_4c_RazaoSocial.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_RazaoSocial.Value
3343:         loc_oPg.txt_4c_Pais.Enabled          = par_lHabilitar AND loc_oPg.chk_4c_Pais.Value
3344:         loc_oPg.txt_4c_CepI.Enabled          = par_lHabilitar AND loc_oPg.chk_4c_Cep.Value
3345:         loc_oPg.txt_4c_CepF.Enabled          = par_lHabilitar AND loc_oPg.chk_4c_Cep.Value
3346:         loc_oPg.obj_4c_Cep.Buttons(1).Enabled = par_lHabilitar AND loc_oPg.chk_4c_Cep.Value
3347:         loc_oPg.obj_4c_Cep.Buttons(2).Enabled = par_lHabilitar AND loc_oPg.chk_4c_Cep.Value
3348:         loc_oPg.txt_4c_Bairro.Enabled        = par_lHabilitar AND loc_oPg.chk_4c_Bairro.Value
3349:         loc_oPg.txt_4c_Cidade.Enabled        = par_lHabilitar AND loc_oPg.chk_4c_Cidade.Value
3350:         loc_oPg.txt_4c_RegiaoI.Enabled       = par_lHabilitar AND loc_oPg.chk_4c_Regiao.Value
3351:         loc_oPg.txt_4c_RegiaoF.Enabled       = par_lHabilitar AND loc_oPg.chk_4c_Regiao.Value
3352:         loc_oPg.txt_4c_Uf.Enabled            = par_lHabilitar AND loc_oPg.chk_4c_Uf.Value
3353:         loc_oPg.txt_4c_IdadeI.Enabled        = par_lHabilitar AND loc_oPg.chk_4c_Idade.Value
3354:         loc_oPg.txt_4c_IdadeF.Enabled        = par_lHabilitar AND loc_oPg.chk_4c_Idade.Value
3355:         loc_oPg.obj_4c_Idade.SetAll("Enabled", par_lHabilitar AND loc_oPg.chk_4c_Idade.Value)
3356:         loc_oPg.txt_4c_AniversarioI.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Aniversario.Value
3357:         loc_oPg.txt_4c_AniversarioF.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Aniversario.Value
3358:         loc_oPg.obj_4c_Aniversario.SetAll("Enabled", par_lHabilitar AND loc_oPg.chk_4c_Aniversario.Value)
3359:         loc_oPg.obj_4c_UltimaCompra.SetAll("Enabled", par_lHabilitar AND loc_oPg.chk_4c_UltimaCompra.Value)
3360:         loc_oPg.txt_4c_UltimaCompra.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_UltimaCompra.Value
3361:         loc_oPg.txt_4c_Conjuge.Enabled       = par_lHabilitar AND loc_oPg.chk_4c_Conjuge.Value
3362: 
3363:         *-- Bloco de Movimentacao (ckmov): campos simples x grade de tipos sao
3364:         *-- mutuamente exclusivos (transcrito de ChkMovClick)
3365:         loc_oPg.txt_4c_Dopes.Enabled   = par_lHabilitar AND loc_oPg.chk_4c_Mov.Value
3366:         loc_oPg.txt_4c_DatasI.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Mov.Value
3367:         loc_oPg.txt_4c_DatasF.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Mov.Value
3368:         loc_oPg.txt_4c_ValosI.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Mov.Value
3369:         loc_oPg.txt_4c_ValosF.Enabled  = par_lHabilitar AND loc_oPg.chk_4c_Mov.Value
3370:         loc_oPg.grd_4c_TiposMov.Enabled = par_lHabilitar AND !loc_oPg.chk_4c_Mov.Value
3371: 
3372:         *-- OptionGroups sem checkbox proprio (Destino do mailing / Endereco
3373:         *-- usado) - seguem direto o modo geral do formulario
3374:         loc_oPg.obj_4c_TipoNome.SetAll("Enabled", par_lHabilitar)
3375:         loc_oPg.obj_4c_TipoEndereco.SetAll("Enabled", par_lHabilitar)
3376:     ENDPROC
3377: 
3378:     *===========================================================================
3379:     * LimparCampos - Reseta a pagina de Dados para um registro novo em branco.
3380:     * Os defaults (OptionGroups=1, OptCeps=2, faixa de datas/valores da
3381:     * Movimentacao) reproduzem o bloco "If IsEmpty(...) Replace..." do legado
3382:     * (Pagina.Lista.Grupo_op.Click), que so se aplica quando o registro
3383:     * esta vazio - exatamente o caso de um registro novo.
3384:     *===========================================================================
3385:     PROCEDURE LimparCampos()
3386:         LOCAL loc_oPg
3387:         loc_oPg = THIS.pgf_4c_Paginas.Page2
3388: 
3389:         loc_oPg.txt_4c_Codigo.Value    = ""
3390:         loc_oPg.txt_4c_Descricao.Value = ""
3391:         loc_oPg.txt_4c_Regs.Value      = "0"
3392: 
3393:         loc_oPg.chk_4c_Empresa.Value       = 0
3394:         loc_oPg.chk_4c_Cadastro.Value      = 0
3395:         loc_oPg.chk_4c_Vendedor.Value      = 0
3396:         loc_oPg.chk_4c_Classificacao.Value = 0
3397:         loc_oPg.chk_4c_Profissao.Value     = 0
3398:         loc_oPg.chk_4c_Situacao.Value      = 0
3399:         loc_oPg.chk_4c_Sexo.Value          = 0
3400:         loc_oPg.chk_4c_FaixaNomes.Value    = 0
3401:         loc_oPg.chk_4c_Nomes.Value         = 0
3402:         loc_oPg.chk_4c_RazaoSocial.Value   = 0
3403:         loc_oPg.chk_4c_Pais.Value          = 0
3404:         loc_oPg.chk_4c_Cep.Value           = 0
3405:         loc_oPg.chk_4c_Bairro.Value        = 0
3406:         loc_oPg.chk_4c_Cidade.Value        = 0
3407:         loc_oPg.chk_4c_Regiao.Value        = 0
3408:         loc_oPg.chk_4c_Uf.Value            = 0
3409:         loc_oPg.chk_4c_Idade.Value         = 0
3410:         loc_oPg.chk_4c_Aniversario.Value   = 0
3411:         loc_oPg.chk_4c_UltimaCompra.Value  = 0
3412:         loc_oPg.chk_4c_Conjuge.Value       = 0
3413:         loc_oPg.chk_4c_Mov.Value           = 0
3414: 
3415:         loc_oPg.txt_4c_CodEmpresa.Value    = ""
3416:         loc_oPg.txt_4c_Empresa.Value       = ""
3417:         loc_oPg.txt_4c_Cadastro.Value      = ""
3418:         loc_oPg.txt_4c_Vendedor.Value      = ""
3419:         loc_oPg.txt_4c_ClassificaI.Value   = ""
3420:         loc_oPg.txt_4c_ClassificaF.Value   = ""
3421:         loc_oPg.txt_4c_Profissao.Value     = ""
3422:         loc_oPg.txt_4c_Situacao.Value      = ""
3423:         loc_oPg.txt_4c_FaixaNomesI.Value   = ""
3424:         loc_oPg.txt_4c_FaixaNomesF.Value   = ""
3425:         loc_oPg.txt_4c_Nomes.Value         = ""
3426:         loc_oPg.txt_4c_RazaoSocial.Value   = ""
3427:         loc_oPg.txt_4c_Pais.Value          = ""
3428:         loc_oPg.txt_4c_CepI.Value          = ""
3429:         loc_oPg.txt_4c_CepF.Value          = ""
3430:         loc_oPg.txt_4c_Bairro.Value        = ""
3431:         loc_oPg.txt_4c_Cidade.Value        = ""
3432:         loc_oPg.txt_4c_RegiaoI.Value       = ""
3433:         loc_oPg.txt_4c_RegiaoF.Value       = ""
3434:         loc_oPg.txt_4c_Uf.Value            = ""
3435:         loc_oPg.txt_4c_IdadeI.Value        = ""
3436:         loc_oPg.txt_4c_IdadeF.Value        = ""
3437:         loc_oPg.txt_4c_AniversarioI.Value  = ""
3438:         loc_oPg.txt_4c_AniversarioF.Value  = ""
3439:         loc_oPg.txt_4c_UltimaCompra.Value  = ""
3440:         loc_oPg.txt_4c_Conjuge.Value       = ""
3441:         loc_oPg.txt_4c_Dopes.Value         = ""
3442: 
3443:         *-- Defaults do legado (so valem com o registro vazio, como aqui)
3444:         loc_oPg.obj_4c_Sexo.Value            = 1
3445:         loc_oPg.obj_4c_Cep.Value             = 2
3446:         loc_oPg.obj_4c_UltimaCompra.Value    = 1
3447:         loc_oPg.obj_4c_TipoNome.Value        = 1
3448:         loc_oPg.obj_4c_Aniversario.Value     = 1

*-- Linhas 3462 a 3537:
3462:     * txt_4c_Codigo NUNCA eh lido (getCodigos tem When=.F. no legado - o
3463:     * codigo vem do BO.Inserir() ou do CarregarPorCodigo, nunca da tela).
3464:     *===========================================================================
3465:     PROCEDURE FormParaBO()
3466:         LOCAL loc_oPg, loc_oBO
3467:         loc_oPg = THIS.pgf_4c_Paginas.Page2
3468:         loc_oBO = THIS.this_oBusinessObject
3469: 
3470:         loc_oBO.this_cDescs = ALLTRIM(loc_oPg.txt_4c_Descricao.Value)
3471: 
3472:         loc_oBO.this_lCkemps = loc_oPg.chk_4c_Empresa.Value
3473:         loc_oBO.this_cCemps  = ALLTRIM(loc_oPg.txt_4c_CodEmpresa.Value)
3474:         loc_oBO.this_cDemps  = ALLTRIM(loc_oPg.txt_4c_Empresa.Value)
3475: 
3476:         loc_oBO.this_lCkcads = loc_oPg.chk_4c_Cadastro.Value
3477:         loc_oBO.this_cCadas  = ALLTRIM(loc_oPg.txt_4c_Cadastro.Value)
3478: 
3479:         loc_oBO.this_lCkvends = loc_oPg.chk_4c_Vendedor.Value
3480:         loc_oBO.this_cVends   = ALLTRIM(loc_oPg.txt_4c_Vendedor.Value)
3481: 
3482:         loc_oBO.this_lCkclass   = loc_oPg.chk_4c_Classificacao.Value
3483:         loc_oBO.this_cClassifis = ALLTRIM(loc_oPg.txt_4c_ClassificaI.Value)
3484:         loc_oBO.this_cClassifss = ALLTRIM(loc_oPg.txt_4c_ClassificaF.Value)
3485: 
3486:         loc_oBO.this_lCkprofs = loc_oPg.chk_4c_Profissao.Value
3487:         loc_oBO.this_cProfs   = ALLTRIM(loc_oPg.txt_4c_Profissao.Value)
3488: 
3489:         loc_oBO.this_lCksitua = loc_oPg.chk_4c_Situacao.Value
3490:         loc_oBO.this_cSitua   = ALLTRIM(loc_oPg.txt_4c_Situacao.Value)
3491:         loc_oBO.this_nOpsitua = loc_oPg.obj_4c_OpcaoSituacao.Value
3492: 
3493:         loc_oBO.this_lCksexs = loc_oPg.chk_4c_Sexo.Value
3494:         loc_oBO.this_nOpsexs = loc_oPg.obj_4c_Sexo.Value
3495: 
3496:         loc_oBO.this_lCkfnoms = loc_oPg.chk_4c_FaixaNomes.Value
3497:         loc_oBO.this_cFaixais = ALLTRIM(loc_oPg.txt_4c_FaixaNomesI.Value)
3498:         loc_oBO.this_cFaixafs = ALLTRIM(loc_oPg.txt_4c_FaixaNomesF.Value)
3499: 
3500:         loc_oBO.this_lCknomes = loc_oPg.chk_4c_Nomes.Value
3501:         loc_oBO.this_cNomes   = ALLTRIM(loc_oPg.txt_4c_Nomes.Value)
3502: 
3503:         loc_oBO.this_lCkrsocs = loc_oPg.chk_4c_RazaoSocial.Value
3504:         loc_oBO.this_cRsocs   = ALLTRIM(loc_oPg.txt_4c_RazaoSocial.Value)
3505: 
3506:         loc_oBO.this_lCkpais = loc_oPg.chk_4c_Pais.Value
3507:         loc_oBO.this_cPaises = ALLTRIM(loc_oPg.txt_4c_Pais.Value)
3508: 
3509:         loc_oBO.this_lCkceps  = loc_oPg.chk_4c_Cep.Value
3510:         loc_oBO.this_cCepis   = ALLTRIM(loc_oPg.txt_4c_CepI.Value)
3511:         loc_oBO.this_cCepfs   = ALLTRIM(loc_oPg.txt_4c_CepF.Value)
3512:         loc_oBO.this_nOptceps = loc_oPg.obj_4c_Cep.Value
3513: 
3514:         loc_oBO.this_lCkbairs = loc_oPg.chk_4c_Bairro.Value
3515:         loc_oBO.this_cBairs   = ALLTRIM(loc_oPg.txt_4c_Bairro.Value)
3516: 
3517:         loc_oBO.this_lCkcids  = loc_oPg.chk_4c_Cidade.Value
3518:         loc_oBO.this_cCidades = ALLTRIM(loc_oPg.txt_4c_Cidade.Value)
3519: 
3520:         loc_oBO.this_lCkregis = loc_oPg.chk_4c_Regiao.Value
3521:         loc_oBO.this_cRegiis  = ALLTRIM(loc_oPg.txt_4c_RegiaoI.Value)
3522:         loc_oBO.this_cRegifs  = ALLTRIM(loc_oPg.txt_4c_RegiaoF.Value)
3523: 
3524:         loc_oBO.this_lCkests = loc_oPg.chk_4c_Uf.Value
3525:         loc_oBO.this_cEsts   = ALLTRIM(loc_oPg.txt_4c_Uf.Value)
3526: 
3527:         loc_oBO.this_lCkidade = loc_oPg.chk_4c_Idade.Value
3528:         loc_oBO.this_nIdadeis = loc_oPg.txt_4c_IdadeI.Value
3529:         loc_oBO.this_nIdadefs = loc_oPg.txt_4c_IdadeF.Value
3530:         loc_oBO.this_nOpidade = loc_oPg.obj_4c_Idade.Value
3531: 
3532:         loc_oBO.this_lCkanis = loc_oPg.chk_4c_Aniversario.Value
3533:         loc_oBO.this_cAnivis = ALLTRIM(loc_oPg.txt_4c_AniversarioI.Value)
3534:         loc_oBO.this_cAnivfs = ALLTRIM(loc_oPg.txt_4c_AniversarioF.Value)
3535:         loc_oBO.this_nOpanis = loc_oPg.obj_4c_Aniversario.Value
3536: 
3537:         loc_oBO.this_lCkults  = loc_oPg.chk_4c_UltimaCompra.Value

*-- Linhas 3561 a 3628:
3561:     * BOParaForm - Copia as propriedades do BusinessObject para a pagina de
3562:     * Dados (usado por Visualizar/Alterar/Buscar quando ha registro carregado).
3563:     *===========================================================================
3564:     PROCEDURE BOParaForm()
3565:         LOCAL loc_oPg, loc_oBO
3566:         loc_oPg = THIS.pgf_4c_Paginas.Page2
3567:         loc_oBO = THIS.this_oBusinessObject
3568: 
3569:         loc_oPg.txt_4c_Codigo.Value    = ALLTRIM(loc_oBO.this_cCodigos)
3570:         loc_oPg.txt_4c_Descricao.Value = ALLTRIM(loc_oBO.this_cDescs)
3571:         loc_oPg.txt_4c_Regs.Value      = ALLTRIM(STR(loc_oBO.this_nNregis, 8))
3572: 
3573:         loc_oPg.chk_4c_Empresa.Value       = loc_oBO.this_lCkemps
3574:         loc_oPg.chk_4c_Cadastro.Value      = loc_oBO.this_lCkcads
3575:         loc_oPg.chk_4c_Vendedor.Value      = loc_oBO.this_lCkvends
3576:         loc_oPg.chk_4c_Classificacao.Value = loc_oBO.this_lCkclass
3577:         loc_oPg.chk_4c_Profissao.Value     = loc_oBO.this_lCkprofs
3578:         loc_oPg.chk_4c_Situacao.Value      = loc_oBO.this_lCksitua
3579:         loc_oPg.chk_4c_Sexo.Value          = loc_oBO.this_lCksexs
3580:         loc_oPg.chk_4c_FaixaNomes.Value    = loc_oBO.this_lCkfnoms
3581:         loc_oPg.chk_4c_Nomes.Value         = loc_oBO.this_lCknomes
3582:         loc_oPg.chk_4c_RazaoSocial.Value   = loc_oBO.this_lCkrsocs
3583:         loc_oPg.chk_4c_Pais.Value          = loc_oBO.this_lCkpais
3584:         loc_oPg.chk_4c_Cep.Value           = loc_oBO.this_lCkceps
3585:         loc_oPg.chk_4c_Bairro.Value        = loc_oBO.this_lCkbairs
3586:         loc_oPg.chk_4c_Cidade.Value        = loc_oBO.this_lCkcids
3587:         loc_oPg.chk_4c_Regiao.Value        = loc_oBO.this_lCkregis
3588:         loc_oPg.chk_4c_Uf.Value            = loc_oBO.this_lCkests
3589:         loc_oPg.chk_4c_Idade.Value         = loc_oBO.this_lCkidade
3590:         loc_oPg.chk_4c_Aniversario.Value   = loc_oBO.this_lCkanis
3591:         loc_oPg.chk_4c_UltimaCompra.Value  = loc_oBO.this_lCkults
3592:         loc_oPg.chk_4c_Conjuge.Value       = loc_oBO.this_lCkconjuge
3593:         loc_oPg.chk_4c_Mov.Value           = loc_oBO.this_lCkmov
3594: 
3595:         loc_oPg.txt_4c_CodEmpresa.Value   = ALLTRIM(loc_oBO.this_cCemps)
3596:         loc_oPg.txt_4c_Empresa.Value      = ALLTRIM(loc_oBO.this_cDemps)
3597:         loc_oPg.txt_4c_Cadastro.Value     = ALLTRIM(loc_oBO.this_cCadas)
3598:         loc_oPg.txt_4c_Vendedor.Value     = ALLTRIM(loc_oBO.this_cVends)
3599:         loc_oPg.txt_4c_ClassificaI.Value  = ALLTRIM(loc_oBO.this_cClassifis)
3600:         loc_oPg.txt_4c_ClassificaF.Value  = ALLTRIM(loc_oBO.this_cClassifss)
3601:         loc_oPg.txt_4c_Profissao.Value    = ALLTRIM(loc_oBO.this_cProfs)
3602:         loc_oPg.txt_4c_Situacao.Value     = ALLTRIM(loc_oBO.this_cSitua)
3603:         loc_oPg.txt_4c_FaixaNomesI.Value  = ALLTRIM(loc_oBO.this_cFaixais)
3604:         loc_oPg.txt_4c_FaixaNomesF.Value  = ALLTRIM(loc_oBO.this_cFaixafs)
3605:         loc_oPg.txt_4c_Nomes.Value        = ALLTRIM(loc_oBO.this_cNomes)
3606:         loc_oPg.txt_4c_RazaoSocial.Value  = ALLTRIM(loc_oBO.this_cRsocs)
3607:         loc_oPg.txt_4c_Pais.Value         = ALLTRIM(loc_oBO.this_cPaises)
3608:         loc_oPg.txt_4c_CepI.Value         = ALLTRIM(loc_oBO.this_cCepis)
3609:         loc_oPg.txt_4c_CepF.Value         = ALLTRIM(loc_oBO.this_cCepfs)
3610:         loc_oPg.txt_4c_Bairro.Value       = ALLTRIM(loc_oBO.this_cBairs)
3611:         loc_oPg.txt_4c_Cidade.Value       = ALLTRIM(loc_oBO.this_cCidades)
3612:         loc_oPg.txt_4c_RegiaoI.Value      = ALLTRIM(loc_oBO.this_cRegiis)
3613:         loc_oPg.txt_4c_RegiaoF.Value      = ALLTRIM(loc_oBO.this_cRegifs)
3614:         loc_oPg.txt_4c_Uf.Value           = ALLTRIM(loc_oBO.this_cEsts)
3615:         loc_oPg.txt_4c_AniversarioI.Value = ALLTRIM(loc_oBO.this_cAnivis)
3616:         loc_oPg.txt_4c_AniversarioF.Value = ALLTRIM(loc_oBO.this_cAnivfs)
3617:         loc_oPg.txt_4c_Conjuge.Value      = ALLTRIM(loc_oBO.this_cConjuge)
3618:         loc_oPg.txt_4c_Dopes.Value        = ALLTRIM(loc_oBO.this_cDopes)
3619: 
3620:         loc_oPg.txt_4c_IdadeI.Value = IIF(loc_oBO.this_nIdadeis = 0, "", ALLTRIM(STR(loc_oBO.this_nIdadeis, 3)))
3621:         loc_oPg.txt_4c_IdadeF.Value = IIF(loc_oBO.this_nIdadefs = 0, "", ALLTRIM(STR(loc_oBO.this_nIdadefs, 3)))
3622:         loc_oPg.txt_4c_ValosI.Value = IIF(loc_oBO.this_nValosi = 0, "", ALLTRIM(STR(loc_oBO.this_nValosi, 11, 2)))
3623:         loc_oPg.txt_4c_ValosF.Value = IIF(loc_oBO.this_nValosf = 0, "", ALLTRIM(STR(loc_oBO.this_nValosf, 11, 2)))
3624: 
3625:         loc_oPg.txt_4c_UltimaCompra.Value = IIF(EMPTY(loc_oBO.this_dUlts), "", DTOC(loc_oBO.this_dUlts))
3626:         loc_oPg.txt_4c_DatasI.Value       = IIF(EMPTY(loc_oBO.this_dDatasi), "", DTOC(loc_oBO.this_dDatasi))
3627:         loc_oPg.txt_4c_DatasF.Value       = IIF(EMPTY(loc_oBO.this_dDatasf), "", DTOC(loc_oBO.this_dDatasf))
3628: 

*-- Linhas 3640 a 3655:
3640:     *===========================================================================
3641:     * Destroy - Libera recursos ao fechar o formulario
3642:     *===========================================================================
3643:     PROCEDURE Destroy()
3644:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
3645:             THIS.this_oBusinessObject = .NULL.
3646:         ENDIF
3647: 
3648:         IF USED("cursor_4c_Dados")
3649:             USE IN cursor_4c_Dados
3650:         ENDIF
3651: 
3652:         DODEFAULT()
3653:     ENDPROC
3654: 
3655: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigMlMlmBO.prg):
*====================================================================
* SigMlMlmBO.prg
*
* Business Object para SigMlMlm (Selecao de Filtro de Mailing)
* Tabela: SigMlItn (filtro de mailing - a tela "Pagina.Dados" do
*         legado grava neste cursor, crSigMlItn, conforme todos os
*         ControlSource do SIGMLMLM_form_codigo_fonte.txt)
* Chave:  codigos char(10)
*
* OBS: SigMlCab (PK cidchaves) e um cursor SECUNDARIO usado pelo
* legado apenas para gerar a lista de clientes resultante do filtro
* (Insert Into crSigMlCab From Memvar dentro do loop de processamento).
* Nao faz parte do CRUD principal deste formulario - sera tratado em
* metodo proprio nas fases seguintes, fora das propriedades this_*.
*
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigMlMlmBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigMlItn)
    this_cAnivfs        = ""    && anivfs      char(5)  NOT NULL
    this_cAnivis        = ""    && anivis      char(5)  NOT NULL
    this_lAtivos        = .F.   && ativos      bit      NOT NULL
    this_cCadas         = ""    && cadas       char(10) NOT NULL
    this_cCemps         = ""    && cemps       char(3)  NOT NULL
    this_cCepfs         = ""    && cepfs       char(5)  NOT NULL
    this_cCepis         = ""    && cepis       char(5)  NOT NULL
    this_cCidades       = ""    && cidades     char(30) NOT NULL
    this_lCkanis        = .F.   && ckanis      bit      NOT NULL
    this_lCkcads        = .F.   && ckcads      bit      NOT NULL
    this_lCkceps        = .F.   && ckceps      bit      NOT NULL
    this_lCkcids        = .F.   && ckcids      bit      NOT NULL
    this_lCkemps        = .F.   && ckemps      bit      NOT NULL
    this_lCkests        = .F.   && ckests      bit      NOT NULL
    this_lCkfnoms       = .F.   && ckfnoms     bit      NOT NULL
    this_lCknomes       = .F.   && cknomes     bit      NOT NULL
    this_lCkprofs       = .F.   && ckprofs     bit      NOT NULL
    this_lCkrsocs       = .F.   && ckrsocs     bit      NOT NULL
    this_lCksexs        = .F.   && cksexs      bit      NOT NULL
    this_lCkults        = .F.   && ckults      bit      NOT NULL
    this_cCodigos       = ""    && codigos     char(10) NOT NULL - PK
    this_dDatalts       = {}    && datalts     datetime NULL
    this_dDatins        = {}    && datins      datetime NULL
    this_cDemps         = ""    && demps       char(40) NOT NULL
    this_cDescs         = ""    && descs       char(30) NOT NULL
    this_nDestis        = 0     && destis      numeric(1,0) NOT NULL
    this_cEspelhos      = ""    && espelhos    char(8)  NOT NULL
    this_cEsts          = ""    && ests        char(2)  NOT NULL
    this_cFaixafs       = ""    && faixafs     char(20) NOT NULL
    this_cFaixais       = ""    && faixais     char(20) NOT NULL
    this_cNomes         = ""    && nomes       char(30) NOT NULL
    this_nNregis        = 0     && nregis      numeric(8,0) NOT NULL
    this_nOpsexs        = 0     && opsexs      numeric(1,0) NOT NULL
    this_nOptceps       = 0     && optceps     numeric(1,0) NOT NULL
    this_nOptnrs        = 0     && optnrs      numeric(1,0) NOT NULL
    this_nOptults       = 0     && optults     numeric(1,0) NOT NULL
    this_cProfs         = ""    && profs       char(30) NOT NULL
    this_cRsocs         = ""    && rsocs       char(30) NOT NULL
    this_dUlts          = {}    && ults        datetime NULL
    this_cUsualts       = ""    && usualts     char(10) NOT NULL
    this_cUsuins        = ""    && usuins      char(10) NOT NULL
    this_lCkclass       = .F.   && ckclass     bit      NOT NULL
    this_lCksituas      = .F.   && cksituas    bit      NOT NULL
    this_cClassifis     = ""    && classifis   char(10) NOT NULL
    this_cClassifss     = ""    && classifss   char(10) NOT NULL
    this_nSituas        = 0     && situas      numeric(1,0) NOT NULL
    this_lCkregis       = .F.   && ckregis     bit      NOT NULL
    this_lCksitua       = .F.   && cksitua     bit      NOT NULL
    this_nOpsitua       = 0     && opsitua     numeric(1,0) NOT NULL
    this_cRegifs        = ""    && regifs      char(10) NOT NULL
    this_cRegiis        = ""    && regiis      char(10) NOT NULL
    this_cSitua         = ""    && situa       char(3)  NOT NULL
    this_cLinhas        = ""    && linhas      char(10) NOT NULL
    this_lCkcivils      = .F.   && ckcivils    bit      NOT NULL
    this_nOpanis        = 0     && opanis      numeric(1,0) NOT NULL
    this_lCkdtents      = .F.   && ckdtents    bit      NOT NULL
    this_dDtents        = {}    && dtents      datetime NULL
    this_lCklinhas      = .F.   && cklinhas    bit      NOT NULL
    this_cTabufs        = ""    && tabufs      char(8)  NOT NULL
    this_nOpcivis       = 0     && opcivis     numeric(1,0) NOT NULL
    this_cBairs         = ""    && bairs       char(40) NOT NULL
    this_lCkbairs       = .F.   && ckbairs     bit      NOT NULL
    this_cEstados       = ""    && estados     char(60) NOT NULL
    this_cUnificas      = ""    && unificas    text     NULL
    this_lCkvends       = .F.   && ckvends     bit      NOT NULL
    this_cVends         = ""    && vends       char(10) NOT NULL
    this_cCclaemp1s     = ""    && cclaemp1s   char(15) NULL
    this_cCclaemp2s     = ""    && cclaemp2s   char(15) NULL
    this_cCgrpemp1s     = ""    && cgrpemp1s   char(15) NULL
    this_cCgrpemp2s     = ""    && cgrpemp2s   char(15) NULL
    this_cCidchaves     = ""    && cidchaves   char(20) NOT NULL - PK Fortyus
    this_lCkclagemps    = .F.   && ckclagemps  bit      NULL
    this_lCkidade       = .F.   && ckidade     bit      NOT NULL
    this_nIdadefs       = 0     && idadefs     numeric(3,0) NOT NULL
    this_nIdadeis       = 0     && idadeis     numeric(3,0) NOT NULL
    this_nOpidade       = 0     && opidade     numeric(1,0) NOT NULL
    this_cCparents      = ""    && cparents    char(10) NOT NULL
    this_lCkdtatus      = .F.   && ckdtatus    bit      NOT NULL
    this_dDtatus        = {}    && dtatus      datetime NULL
    this_nOpendes       = 0     && opendes     numeric(1,0) NOT NULL
    this_lCktlmk        = .F.   && cktlmk      bit      NOT NULL
    this_nOptlmk        = 0     && optlmk      numeric(1,0) NOT NULL
    this_lCkncomp       = .F.   && ckncomp     bit      NOT NULL
    this_lCkultcom      = .F.   && ckultcom    bit      NOT NULL
    this_dDtultcom      = {}    && dtultcom    datetime NULL
    this_lCkpais        = .F.   && ckpais      bit      NOT NULL
    this_cPaises        = ""    && paises      char(30) NOT NULL
    this_lCkmov         = .F.   && ckmov       bit      NOT NULL
    this_dDatasf        = {}    && datasf      datetime NULL
    this_dDatasi        = {}    && datasi      datetime NULL
    this_cDopes         = ""    && dopes       char(20) NOT NULL
    this_nEndigual      = 0     && endigual    numeric(1,0) NOT NULL
    this_cMtipomovs     = ""    && mtipomovs   text     NULL
    this_nValosf        = 0     && valosf      numeric(11,2) NOT NULL
    this_nValosi        = 0     && valosi      numeric(11,2) NOT NULL
    this_lCkconjuge     = .F.   && ckconjuge   bit      NOT NULL
    this_cConjuge       = ""    && conjuge     char(60) NOT NULL
    this_lCkpubls       = .F.   && ckpubls     bit      NOT NULL
    this_lCksegs        = .F.   && cksegs      bit      NOT NULL
    this_cFpubls        = ""    && fpubls      char(3)  NOT NULL
    this_cCodsegs       = ""    && codsegs     char(10) NOT NULL

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMlItn"
            THIS.this_cCampoChave = "codigos"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigMlMlmBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCodigos)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                THIS.this_cAnivfs       = TratarNulo(anivfs,    "")
                THIS.this_cAnivis       = TratarNulo(anivis,    "")
                THIS.this_lAtivos       = ConverterParaLogico(ativos)
                THIS.this_cCadas        = TratarNulo(cadas,     "")
                THIS.this_cCemps        = TratarNulo(cemps,     "")
                THIS.this_cCepfs        = TratarNulo(cepfs,     "")
                THIS.this_cCepis        = TratarNulo(cepis,     "")
                THIS.this_cCidades      = TratarNulo(cidades,   "")
                THIS.this_lCkanis       = ConverterParaLogico(ckanis)
                THIS.this_lCkcads       = ConverterParaLogico(ckcads)
                THIS.this_lCkceps       = ConverterParaLogico(ckceps)
                THIS.this_lCkcids       = ConverterParaLogico(ckcids)
                THIS.this_lCkemps       = ConverterParaLogico(ckemps)
                THIS.this_lCkests       = ConverterParaLogico(ckests)
                THIS.this_lCkfnoms      = ConverterParaLogico(ckfnoms)
                THIS.this_lCknomes      = ConverterParaLogico(cknomes)
                THIS.this_lCkprofs      = ConverterParaLogico(ckprofs)
                THIS.this_lCkrsocs      = ConverterParaLogico(ckrsocs)
                THIS.this_lCksexs       = ConverterParaLogico(cksexs)
                THIS.this_lCkults       = ConverterParaLogico(ckults)
                THIS.this_cCodigos      = TratarNulo(codigos,   "")
                THIS.this_dDatalts      = ConverterParaData(datalts)
                THIS.this_dDatins       = ConverterParaData(datins)
                THIS.this_cDemps        = TratarNulo(demps,     "")
                THIS.this_cDescs        = TratarNulo(descs,     "")
                THIS.this_nDestis       = TratarNulo(destis,    0)
                THIS.this_cEspelhos     = TratarNulo(espelhos,  "")
                THIS.this_cEsts         = TratarNulo(ests,      "")
                THIS.this_cFaixafs      = TratarNulo(faixafs,   "")
                THIS.this_cFaixais      = TratarNulo(faixais,   "")
                THIS.this_cNomes        = TratarNulo(nomes,     "")
                THIS.this_nNregis       = TratarNulo(nregis,    0)
                THIS.this_nOpsexs       = TratarNulo(opsexs,    0)
                THIS.this_nOptceps      = TratarNulo(optceps,   0)
                THIS.this_nOptnrs       = TratarNulo(optnrs,    0)
                THIS.this_nOptults      = TratarNulo(optults,   0)
                THIS.this_cProfs        = TratarNulo(profs,     "")
                THIS.this_cRsocs        = TratarNulo(rsocs,     "")
                THIS.this_dUlts         = ConverterParaData(ults)
                THIS.this_cUsualts      = TratarNulo(usualts,   "")
                THIS.this_cUsuins       = TratarNulo(usuins,    "")
                THIS.this_lCkclass      = ConverterParaLogico(ckclass)
                THIS.this_lCksituas     = ConverterParaLogico(cksituas)
                THIS.this_cClassifis    = TratarNulo(classifis, "")
                THIS.this_cClassifss    = TratarNulo(classifss, "")
                THIS.this_nSituas       = TratarNulo(situas,    0)
                THIS.this_lCkregis      = ConverterParaLogico(ckregis)
                THIS.this_lCksitua      = ConverterParaLogico(cksitua)
                THIS.this_nOpsitua      = TratarNulo(opsitua,   0)
                THIS.this_cRegifs       = TratarNulo(regifs,    "")
                THIS.this_cRegiis       = TratarNulo(regiis,    "")
                THIS.this_cSitua        = TratarNulo(situa,     "")
                THIS.this_cLinhas       = TratarNulo(linhas,    "")
                THIS.this_lCkcivils     = ConverterParaLogico(ckcivils)
                THIS.this_nOpanis       = TratarNulo(opanis,    0)
                THIS.this_lCkdtents     = ConverterParaLogico(ckdtents)
                THIS.this_dDtents       = ConverterParaData(dtents)
                THIS.this_lCklinhas     = ConverterParaLogico(cklinhas)
                THIS.this_cTabufs       = TratarNulo(tabufs,    "")
                THIS.this_nOpcivis      = TratarNulo(opcivis,   0)
                THIS.this_cBairs        = TratarNulo(bairs,     "")
                THIS.this_lCkbairs      = ConverterParaLogico(ckbairs)
                THIS.this_cEstados      = TratarNulo(estados,   "")
                THIS.this_cUnificas     = TratarNulo(unificas,  "")
                THIS.this_lCkvends      = ConverterParaLogico(ckvends)
                THIS.this_cVends        = TratarNulo(vends,     "")
                THIS.this_cCclaemp1s    = TratarNulo(cclaemp1s, "")
                THIS.this_cCclaemp2s    = TratarNulo(cclaemp2s, "")
                THIS.this_cCgrpemp1s    = TratarNulo(cgrpemp1s, "")
                THIS.this_cCgrpemp2s    = TratarNulo(cgrpemp2s, "")
                THIS.this_cCidchaves    = TratarNulo(cidchaves, "")
                THIS.this_lCkclagemps   = ConverterParaLogico(ckclagemps)
                THIS.this_lCkidade      = ConverterParaLogico(ckidade)
                THIS.this_nIdadefs      = TratarNulo(idadefs,   0)
                THIS.this_nIdadeis      = TratarNulo(idadeis,   0)
                THIS.this_nOpidade      = TratarNulo(opidade,   0)
                THIS.this_cCparents     = TratarNulo(cparents,  "")
                THIS.this_lCkdtatus     = ConverterParaLogico(ckdtatus)
                THIS.this_dDtatus       = ConverterParaData(dtatus)
                THIS.this_nOpendes      = TratarNulo(opendes,   0)
                THIS.this_lCktlmk       = ConverterParaLogico(cktlmk)
                THIS.this_nOptlmk       = TratarNulo(optlmk,    0)
                THIS.this_lCkncomp      = ConverterParaLogico(ckncomp)
                THIS.this_lCkultcom     = ConverterParaLogico(ckultcom)
                THIS.this_dDtultcom     = ConverterParaData(dtultcom)
                THIS.this_lCkpais       = ConverterParaLogico(ckpais)
                THIS.this_cPaises       = TratarNulo(paises,    "")
                THIS.this_lCkmov        = ConverterParaLogico(ckmov)
                THIS.this_dDatasf       = ConverterParaData(datasf)
                THIS.this_dDatasi       = ConverterParaData(datasi)
                THIS.this_cDopes        = TratarNulo(dopes,     "")
                THIS.this_nEndigual     = TratarNulo(endigual,  0)
                THIS.this_cMtipomovs    = TratarNulo(mtipomovs, "")
                THIS.this_nValosf       = TratarNulo(valosf,    0)
                THIS.this_nValosi       = TratarNulo(valosi,    0)
                THIS.this_lCkconjuge    = ConverterParaLogico(ckconjuge)
                THIS.this_cConjuge      = TratarNulo(conjuge,   "")
                THIS.this_lCkpubls      = ConverterParaLogico(ckpubls)
                THIS.this_lCksegs       = ConverterParaLogico(cksegs)
                THIS.this_cFpubls       = TratarNulo(fpubls,    "")
                THIS.this_cCodsegs      = TratarNulo(codsegs,   "")

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigMlMlmBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigMlItn
    * Codigos (PK) e Cidchaves (PK Fortyus) sao gerados aqui, nunca pelo
    * Form - getCodigos tem When=.F. no legado (campo sempre read-only).
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            *-- Transcrito do legado (Grupo_op.Click, Case 'INSERIR'):
            *-- pCod = Substr(Sys(2015),3,10) / Ativos With .T. / UsuIns + DatIns
            THIS.this_cCodigos   = SUBSTR(SYS(2015), 3, 10)
            THIS.this_cCidchaves = fUniqueIds()
            THIS.this_lAtivos    = .T.
            THIS.this_cUsuins    = ALLTRIM(gc_4c_UsuarioLogado)
            THIS.this_dDatins    = DATETIME()

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigMlItn (
                    anivfs, anivis, ativos, cadas, cemps, cepfs, cepis, cidades,
                    ckanis, ckcads, ckceps, ckcids, ckemps, ckests, ckfnoms, cknomes,
                    ckprofs, ckrsocs, cksexs, ckults, codigos, datalts, datins, demps,
                    descs, destis, espelhos, ests, faixafs, faixais, nomes, nregis,
                    opsexs, optceps, optnrs, optults, profs, rsocs, ults, usualts,
                    usuins, ckclass, cksituas, classifis, classifss, situas, ckregis,
                    cksitua, opsitua, regifs, regiis, situa, linhas, ckcivils, opanis,
                    ckdtents, dtents, cklinhas, tabufs, opcivis, bairs, ckbairs,
                    estados, unificas, ckvends, vends, cclaemp1s, cclaemp2s,
                    cgrpemp1s, cgrpemp2s, cidchaves, ckclagemps, ckidade, idadefs,
                    idadeis, opidade, cparents, ckdtatus, dtatus, opendes, cktlmk,
                    optlmk, ckncomp, ckultcom, dtultcom, ckpais, paises, ckmov,
                    datasf, datasi, dopes, endigual, mtipomovs, valosf, valosi,
                    ckconjuge, conjuge, ckpubls, cksegs, fpubls, codsegs
                )
                VALUES (
                    <<EscaparSQL(THIS.this_cAnivfs)>>, <<EscaparSQL(THIS.this_cAnivis)>>,
                    <<IIF(THIS.this_lAtivos, 1, 0)>>, <<EscaparSQL(THIS.this_cCadas)>>,
                    <<EscaparSQL(THIS.this_cCemps)>>, <<EscaparSQL(THIS.this_cCepfs)>>,
                    <<EscaparSQL(THIS.this_cCepis)>>, <<EscaparSQL(THIS.this_cCidades)>>,
                    <<IIF(THIS.this_lCkanis, 1, 0)>>, <<IIF(THIS.this_lCkcads, 1, 0)>>,
                    <<IIF(THIS.this_lCkceps, 1, 0)>>, <<IIF(THIS.this_lCkcids, 1, 0)>>,
                    <<IIF(THIS.this_lCkemps, 1, 0)>>, <<IIF(THIS.this_lCkests, 1, 0)>>,
                    <<IIF(THIS.this_lCkfnoms, 1, 0)>>, <<IIF(THIS.this_lCknomes, 1, 0)>>,
                    <<IIF(THIS.this_lCkprofs, 1, 0)>>, <<IIF(THIS.this_lCkrsocs, 1, 0)>>,
                    <<IIF(THIS.this_lCksexs, 1, 0)>>, <<IIF(THIS.this_lCkults, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cCodigos)>>, <<FormatarDataSQL(THIS.this_dDatalts)>>,
                    <<FormatarDataSQL(THIS.this_dDatins)>>, <<EscaparSQL(THIS.this_cDemps)>>,
                    <<EscaparSQL(THIS.this_cDescs)>>, <<FormatarNumeroSQL(THIS.this_nDestis, 0)>>,
                    <<EscaparSQL(THIS.this_cEspelhos)>>, <<EscaparSQL(THIS.this_cEsts)>>,
                    <<EscaparSQL(THIS.this_cFaixafs)>>, <<EscaparSQL(THIS.this_cFaixais)>>,
                    <<EscaparSQL(THIS.this_cNomes)>>, <<FormatarNumeroSQL(THIS.this_nNregis, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOpsexs, 0)>>, <<FormatarNumeroSQL(THIS.this_nOptceps, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOptnrs, 0)>>, <<FormatarNumeroSQL(THIS.this_nOptults, 0)>>,
                    <<EscaparSQL(THIS.this_cProfs)>>, <<EscaparSQL(THIS.this_cRsocs)>>,
                    <<FormatarDataSQL(THIS.this_dUlts)>>, <<EscaparSQL(THIS.this_cUsualts)>>,
                    <<EscaparSQL(THIS.this_cUsuins)>>, <<IIF(THIS.this_lCkclass, 1, 0)>>,
                    <<IIF(THIS.this_lCksituas, 1, 0)>>, <<EscaparSQL(THIS.this_cClassifis)>>,
                    <<EscaparSQL(THIS.this_cClassifss)>>, <<FormatarNumeroSQL(THIS.this_nSituas, 0)>>,
                    <<IIF(THIS.this_lCkregis, 1, 0)>>, <<IIF(THIS.this_lCksitua, 1, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOpsitua, 0)>>, <<EscaparSQL(THIS.this_cRegifs)>>,
                    <<EscaparSQL(THIS.this_cRegiis)>>, <<EscaparSQL(THIS.this_cSitua)>>,
                    <<EscaparSQL(THIS.this_cLinhas)>>, <<IIF(THIS.this_lCkcivils, 1, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOpanis, 0)>>, <<IIF(THIS.this_lCkdtents, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDtents)>>, <<IIF(THIS.this_lCklinhas, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cTabufs)>>, <<FormatarNumeroSQL(THIS.this_nOpcivis, 0)>>,
                    <<EscaparSQL(THIS.this_cBairs)>>, <<IIF(THIS.this_lCkbairs, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cEstados)>>,
                    <<IIF(EMPTY(THIS.this_cUnificas), "NULL", EscaparSQL(THIS.this_cUnificas))>>,
                    <<IIF(THIS.this_lCkvends, 1, 0)>>, <<EscaparSQL(THIS.this_cVends)>>,
                    <<IIF(EMPTY(THIS.this_cCclaemp1s), "NULL", EscaparSQL(THIS.this_cCclaemp1s))>>,
                    <<IIF(EMPTY(THIS.this_cCclaemp2s), "NULL", EscaparSQL(THIS.this_cCclaemp2s))>>,
                    <<IIF(EMPTY(THIS.this_cCgrpemp1s), "NULL", EscaparSQL(THIS.this_cCgrpemp1s))>>,
                    <<IIF(EMPTY(THIS.this_cCgrpemp2s), "NULL", EscaparSQL(THIS.this_cCgrpemp2s))>>,
                    <<EscaparSQL(THIS.this_cCidchaves)>>, <<IIF(THIS.this_lCkclagemps, 1, 0)>>,
                    <<IIF(THIS.this_lCkidade, 1, 0)>>, <<FormatarNumeroSQL(THIS.this_nIdadefs, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nIdadeis, 0)>>, <<FormatarNumeroSQL(THIS.this_nOpidade, 0)>>,
                    <<EscaparSQL(THIS.this_cCparents)>>, <<IIF(THIS.this_lCkdtatus, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDtatus)>>, <<FormatarNumeroSQL(THIS.this_nOpendes, 0)>>,
                    <<IIF(THIS.this_lCktlmk, 1, 0)>>, <<FormatarNumeroSQL(THIS.this_nOptlmk, 0)>>,
                    <<IIF(THIS.this_lCkncomp, 1, 0)>>, <<IIF(THIS.this_lCkultcom, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDtultcom)>>, <<IIF(THIS.this_lCkpais, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cPaises)>>, <<IIF(THIS.this_lCkmov, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDatasf)>>, <<FormatarDataSQL(THIS.this_dDatasi)>>,
                    <<EscaparSQL(THIS.this_cDopes)>>, <<FormatarNumeroSQL(THIS.this_nEndigual, 0)>>,
                    <<IIF(EMPTY(THIS.this_cMtipomovs), "NULL", EscaparSQL(THIS.this_cMtipomovs))>>,
                    <<FormatarNumeroSQL(THIS.this_nValosf, 2)>>, <<FormatarNumeroSQL(THIS.this_nValosi, 2)>>,
                    <<IIF(THIS.this_lCkconjuge, 1, 0)>>, <<EscaparSQL(THIS.this_cConjuge)>>,
                    <<IIF(THIS.this_lCkpubls, 1, 0)>>, <<IIF(THIS.this_lCksegs, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cFpubls)>>, <<EscaparSQL(THIS.this_cCodsegs)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigMlMlmBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigMlItn
    * cidchaves (PK Fortyus) NUNCA eh alterado apos o Inserir.
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cUsualts = ALLTRIM(gc_4c_UsuarioLogado)
            THIS.this_dDatalts = DATETIME()

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigMlItn
                SET anivfs     = <<EscaparSQL(THIS.this_cAnivfs)>>,
                    anivis      = <<EscaparSQL(THIS.this_cAnivis)>>,
                    ativos      = <<IIF(THIS.this_lAtivos, 1, 0)>>,
                    cadas       = <<EscaparSQL(THIS.this_cCadas)>>,
                    cemps       = <<EscaparSQL(THIS.this_cCemps)>>,
                    cepfs       = <<EscaparSQL(THIS.this_cCepfs)>>,
                    cepis       = <<EscaparSQL(THIS.this_cCepis)>>,
                    cidades     = <<EscaparSQL(THIS.this_cCidades)>>,
                    ckanis      = <<IIF(THIS.this_lCkanis, 1, 0)>>,
                    ckcads      = <<IIF(THIS.this_lCkcads, 1, 0)>>,
                    ckceps      = <<IIF(THIS.this_lCkceps, 1, 0)>>,
                    ckcids      = <<IIF(THIS.this_lCkcids, 1, 0)>>,
                    ckemps      = <<IIF(THIS.this_lCkemps, 1, 0)>>,
                    ckests      = <<IIF(THIS.this_lCkests, 1, 0)>>,
                    ckfnoms     = <<IIF(THIS.this_lCkfnoms, 1, 0)>>,
                    cknomes     = <<IIF(THIS.this_lCknomes, 1, 0)>>,
                    ckprofs     = <<IIF(THIS.this_lCkprofs, 1, 0)>>,
                    ckrsocs     = <<IIF(THIS.this_lCkrsocs, 1, 0)>>,
                    cksexs      = <<IIF(THIS.this_lCksexs, 1, 0)>>,
                    ckults      = <<IIF(THIS.this_lCkults, 1, 0)>>,
                    datalts     = <<FormatarDataSQL(THIS.this_dDatalts)>>,
                    datins      = <<FormatarDataSQL(THIS.this_dDatins)>>,
                    demps       = <<EscaparSQL(THIS.this_cDemps)>>,
                    descs       = <<EscaparSQL(THIS.this_cDescs)>>,
                    destis      = <<FormatarNumeroSQL(THIS.this_nDestis, 0)>>,
                    espelhos    = <<EscaparSQL(THIS.this_cEspelhos)>>,
                    ests        = <<EscaparSQL(THIS.this_cEsts)>>,
                    faixafs     = <<EscaparSQL(THIS.this_cFaixafs)>>,
                    faixais     = <<EscaparSQL(THIS.this_cFaixais)>>,
                    nomes       = <<EscaparSQL(THIS.this_cNomes)>>,
                    nregis      = <<FormatarNumeroSQL(THIS.this_nNregis, 0)>>,
                    opsexs      = <<FormatarNumeroSQL(THIS.this_nOpsexs, 0)>>,
                    optceps     = <<FormatarNumeroSQL(THIS.this_nOptceps, 0)>>,
                    optnrs      = <<FormatarNumeroSQL(THIS.this_nOptnrs, 0)>>,
                    optults     = <<FormatarNumeroSQL(THIS.this_nOptults, 0)>>,
                    profs       = <<EscaparSQL(THIS.this_cProfs)>>,
                    rsocs       = <<EscaparSQL(THIS.this_cRsocs)>>,
                    ults        = <<FormatarDataSQL(THIS.this_dUlts)>>,
                    usualts     = <<EscaparSQL(THIS.this_cUsualts)>>,
                    usuins      = <<EscaparSQL(THIS.this_cUsuins)>>,
                    ckclass     = <<IIF(THIS.this_lCkclass, 1, 0)>>,
                    cksituas    = <<IIF(THIS.this_lCksituas, 1, 0)>>,
                    classifis   = <<EscaparSQL(THIS.this_cClassifis)>>,
                    classifss   = <<EscaparSQL(THIS.this_cClassifss)>>,
                    situas      = <<FormatarNumeroSQL(THIS.this_nSituas, 0)>>,
                    ckregis     = <<IIF(THIS.this_lCkregis, 1, 0)>>,
                    cksitua     = <<IIF(THIS.this_lCksitua, 1, 0)>>,
                    opsitua     = <<FormatarNumeroSQL(THIS.this_nOpsitua, 0)>>,
                    regifs      = <<EscaparSQL(THIS.this_cRegifs)>>,
                    regiis      = <<EscaparSQL(THIS.this_cRegiis)>>,
                    situa       = <<EscaparSQL(THIS.this_cSitua)>>,
                    linhas      = <<EscaparSQL(THIS.this_cLinhas)>>,
                    ckcivils    = <<IIF(THIS.this_lCkcivils, 1, 0)>>,
                    opanis      = <<FormatarNumeroSQL(THIS.this_nOpanis, 0)>>,
                    ckdtents    = <<IIF(THIS.this_lCkdtents, 1, 0)>>,
                    dtents      = <<FormatarDataSQL(THIS.this_dDtents)>>,
                    cklinhas    = <<IIF(THIS.this_lCklinhas, 1, 0)>>,
                    tabufs      = <<EscaparSQL(THIS.this_cTabufs)>>,
                    opcivis     = <<FormatarNumeroSQL(THIS.this_nOpcivis, 0)>>,
                    bairs       = <<EscaparSQL(THIS.this_cBairs)>>,
                    ckbairs     = <<IIF(THIS.this_lCkbairs, 1, 0)>>,
                    estados     = <<EscaparSQL(THIS.this_cEstados)>>,
                    unificas    = <<IIF(EMPTY(THIS.this_cUnificas), "NULL", EscaparSQL(THIS.this_cUnificas))>>,
                    ckvends     = <<IIF(THIS.this_lCkvends, 1, 0)>>,
                    vends       = <<EscaparSQL(THIS.this_cVends)>>,
                    cclaemp1s   = <<IIF(EMPTY(THIS.this_cCclaemp1s), "NULL", EscaparSQL(THIS.this_cCclaemp1s))>>,
                    cclaemp2s   = <<IIF(EMPTY(THIS.this_cCclaemp2s), "NULL", EscaparSQL(THIS.this_cCclaemp2s))>>,
                    cgrpemp1s   = <<IIF(EMPTY(THIS.this_cCgrpemp1s), "NULL", EscaparSQL(THIS.this_cCgrpemp1s))>>,
                    cgrpemp2s   = <<IIF(EMPTY(THIS.this_cCgrpemp2s), "NULL", EscaparSQL(THIS.this_cCgrpemp2s))>>,
                    ckclagemps  = <<IIF(THIS.this_lCkclagemps, 1, 0)>>,
                    ckidade     = <<IIF(THIS.this_lCkidade, 1, 0)>>,
                    idadefs     = <<FormatarNumeroSQL(THIS.this_nIdadefs, 0)>>,
                    idadeis     = <<FormatarNumeroSQL(THIS.this_nIdadeis, 0)>>,
                    opidade     = <<FormatarNumeroSQL(THIS.this_nOpidade, 0)>>,
                    cparents    = <<EscaparSQL(THIS.this_cCparents)>>,
                    ckdtatus    = <<IIF(THIS.this_lCkdtatus, 1, 0)>>,
                    dtatus      = <<FormatarDataSQL(THIS.this_dDtatus)>>,
                    opendes     = <<FormatarNumeroSQL(THIS.this_nOpendes, 0)>>,
                    cktlmk      = <<IIF(THIS.this_lCktlmk, 1, 0)>>,
                    optlmk      = <<FormatarNumeroSQL(THIS.this_nOptlmk, 0)>>,
                    ckncomp     = <<IIF(THIS.this_lCkncomp, 1, 0)>>,
                    ckultcom    = <<IIF(THIS.this_lCkultcom, 1, 0)>>,
                    dtultcom    = <<FormatarDataSQL(THIS.this_dDtultcom)>>,
                    ckpais      = <<IIF(THIS.this_lCkpais, 1, 0)>>,
                    paises      = <<EscaparSQL(THIS.this_cPaises)>>,
                    ckmov       = <<IIF(THIS.this_lCkmov, 1, 0)>>,
                    datasf      = <<FormatarDataSQL(THIS.this_dDatasf)>>,
                    datasi      = <<FormatarDataSQL(THIS.this_dDatasi)>>,
                    dopes       = <<EscaparSQL(THIS.this_cDopes)>>,
                    endigual    = <<FormatarNumeroSQL(THIS.this_nEndigual, 0)>>,
                    mtipomovs   = <<IIF(EMPTY(THIS.this_cMtipomovs), "NULL", EscaparSQL(THIS.this_cMtipomovs))>>,
                    valosf      = <<FormatarNumeroSQL(THIS.this_nValosf, 2)>>,
                    valosi      = <<FormatarNumeroSQL(THIS.this_nValosi, 2)>>,
                    ckconjuge   = <<IIF(THIS.this_lCkconjuge, 1, 0)>>,
                    conjuge     = <<EscaparSQL(THIS.this_cConjuge)>>,
                    ckpubls     = <<IIF(THIS.this_lCkpubls, 1, 0)>>,
                    cksegs      = <<IIF(THIS.this_lCksegs, 1, 0)>>,
                    fpubls      = <<EscaparSQL(THIS.this_cFpubls)>>,
                    codsegs     = <<EscaparSQL(THIS.this_cCodsegs)>>
                WHERE codigos = <<EscaparSQL(THIS.this_cCodigos)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigMlMlmBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui registro de SigMlItn (e SigMlCab, se houver
    * lista resultante gerada - transcrito do legado, que exclui as duas
    * tabelas pelo mesmo Codigos dentro do mesmo metodo de exclusao)
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigMlItn WHERE codigos = " + EscaparSQL(THIS.this_cCodigos)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado < 0
                MostrarErro("Erro ao excluir filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                *-- Transcrito do legado (Delete From SigMlCab Where Codigos = ?pCod)
                loc_cSQL = "DELETE FROM SigMlCab WHERE codigos = " + EscaparSQL(THIS.this_cCodigos)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("DELETE")
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao excluir lista resultante do filtro:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "SigMlMlmBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Busca registros com filtro opcional
    * Retorna cursor_4c_Dados com codigos, descs, usuins, datins, nregis
    * (colunas exigidas pelo Grid da Lista - .pfSqlTabela(1).pColuna do legado)
    * Ordem igual ao legado (.AddCursor('SigMlItn', ..., 'DatIns, Codigos'))
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados (codigos C(10), descs C(30), usuins C(10), datins T, nregis N(8,0))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                loc_cSQL = "SELECT codigos, descs, usuins, datins, nregis FROM SigMlItn"

                IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
                    loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
                ENDIF

                loc_cSQL = loc_cSQL + " ORDER BY datins, codigos"

                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao buscar filtros de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, "SigMlMlmBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega registro pela chave primaria (codigos)
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT anivfs, anivis, ativos, cadas, cemps, cepfs, cepis, cidades,
                    ckanis, ckcads, ckceps, ckcids, ckemps, ckests, ckfnoms, cknomes,
                    ckprofs, ckrsocs, cksexs, ckults, codigos, datalts, datins, demps,
                    descs, destis, espelhos, ests, faixafs, faixais, nomes, nregis,
                    opsexs, optceps, optnrs, optults, profs, rsocs, ults, usualts,
                    usuins, ckclass, cksituas, classifis, classifss, situas, ckregis,
                    cksitua, opsitua, regifs, regiis, situa, linhas, ckcivils, opanis,
                    ckdtents, dtents, cklinhas, tabufs, opcivis, bairs, ckbairs,
                    estados, unificas, ckvends, vends, cclaemp1s, cclaemp2s,
                    cgrpemp1s, cgrpemp2s, cidchaves, ckclagemps, ckidade, idadefs,
                    idadeis, opidade, cparents, ckdtatus, dtatus, opendes, cktlmk,
                    optlmk, ckncomp, ckultcom, dtultcom, ckpais, paises, ckmov,
                    datasf, datasi, dopes, endigual, mtipomovs, valosf, valosi,
                    ckconjuge, conjuge, ckpubls, cksegs, fpubls, codsegs
                FROM SigMlItn
                WHERE codigos = <<EscaparSQL(par_cCodigo)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Carrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                    THIS.this_lNovoRegistro = .F.
                ELSE
                    MsgAviso("Filtro de mailing n" + CHR(227) + "o encontrado!")
                ENDIF

                IF USED("cursor_4c_Carrega")
                    USE IN cursor_4c_Carrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar:" + CHR(13) + loException.Message, "SigMlMlmBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

