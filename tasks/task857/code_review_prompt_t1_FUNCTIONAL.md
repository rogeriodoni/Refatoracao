# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (8)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_CABECALHO. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_Dados' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_Selecao' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [GRID-HEADER] Header Caption 'Código' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Conta, Nome, CPF / CNPJ. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Descrição' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Conta, Nome, CPF / CNPJ. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Usuário' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Conta, Nome, CPF / CNPJ. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Data Entrada' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Conta, Nome, CPF / CNPJ. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Nº Registros' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Conta, Nome, CPF / CNPJ. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.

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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigMdMll.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1636 linhas total):

*-- Linhas 25 a 160:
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
43:             THIS.this_oBusinessObject = CREATEOBJECT("SigMdMllBO")
44: 
45:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
46:                 MostrarErro("Erro ao criar SigMdMllBO" + CHR(13) + ;
47:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
48:                     "FormSigMdMll.InicializarForm")
49:             ELSE
50:                 THIS.ConfigurarPageFrame()
51:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
52:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
53:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
54:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
55:                 THIS.pgf_4c_Paginas.Visible = .T.
56:                 THIS.pgf_4c_Paginas.ActivePage = 1
57:                 THIS.this_cModoAtual = "LISTA"
58: 
59:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
60:                     THIS.CarregarLista()
61:                 ENDIF
62: 
63:                 loc_lSucesso = .T.
64:             ENDIF
65: 
66:         CATCH TO loException
67:             MostrarErro("Erro ao inicializar FormSigMdMll:" + CHR(13) + ;
68:                 loException.Message + CHR(13) + ;
69:                 "Linha: " + TRANSFORM(loException.LineNo), ;
70:                 "FormSigMdMll.InicializarForm")
71:         ENDTRY
72: 
73:         RETURN loc_lSucesso
74:     ENDPROC
75: 
76:     *===========================================================================
77:     * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
78:     * Top=-29 para esconder abas; controles compensam +29 no Top
79:     *===========================================================================
80:     PROTECTED PROCEDURE ConfigurarPageFrame()
81:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
82: 
83:         WITH THIS.pgf_4c_Paginas
84:             .PageCount = 2
85:             .Top       = -29
86:             .Left      = 0
87:             .Width     = THIS.Width
88:             .Height    = THIS.Height + 29
89:             .Tabs      = .F.
90:             .Visible   = .T.
91: 
92:             .Page1.Caption   = "Lista"
93:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
94:             .Page1.BackColor = RGB(255, 255, 255)
95: 
96:             .Page2.Caption   = "Dados"
97:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
98:             .Page2.BackColor = RGB(255, 255, 255)
99:         ENDWITH
100: 
101:         THIS.ConfigurarPaginaLista()
102:         THIS.ConfigurarPaginaDados()
103:     ENDPROC
104: 
105:     *===========================================================================
106:     * ConfigurarPaginaLista - Configura Page1 (lista de criterios de mailing)
107:     * Cabecalho (regra CLAUDE.md #11), botoes CRUD (Grupo_op/Grupo_Saida no
108:     * legado - regra #10) e grid de listagem. Dados carregados por CarregarLista().
109:     *===========================================================================
110:     PROTECTED PROCEDURE ConfigurarPaginaLista()
111:         LOCAL loc_oPagina, loc_oGrid
112:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
113: 
114:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
115: 
116:         *-- Container Cabecalho (cntSombra no legado) - PRIMEIRO AddObject da pagina
117:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
118:         WITH loc_oPagina.cnt_4c_Cabecalho
119:             .Top         = 29
120:             .Left        = 0
121:             .Width       = THIS.Width
122:             .Height      = 80
123:             .BackColor   = RGB(100, 100, 100)
124:             .BorderWidth = 0
125:             .Visible     = .T.
126:         ENDWITH
127: 
128:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
129:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
130:             .Caption   = THIS.Caption
131:             .Top       = 15
132:             .Left      = 10
133:             .Width     = 769
134:             .Height    = 40
135:             .FontName  = "Tahoma"
136:             .FontSize  = 16
137:             .FontBold  = .T.
138:             .ForeColor = RGB(0, 0, 0)
139:             .BackStyle = 0
140:             .AutoSize  = .F.
141:             .Visible   = .T.
142:         ENDWITH
143: 
144:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
145:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
146:             .Caption   = THIS.Caption
147:             .Top       = 18
148:             .Left      = 10
149:             .Width     = 769
150:             .Height    = 46
151:             .FontName  = "Tahoma"
152:             .FontSize  = 16
153:             .FontBold  = .T.
154:             .ForeColor = RGB(255, 255, 255)
155:             .BackStyle = 0
156:             .AutoSize  = .F.
157:             .Visible   = .T.
158:         ENDWITH
159: 
160:         *-- Container Botoes CRUD (Grupo_op no legado: Left=536, Top=-1, Width=390, Height=85)

*-- Linhas 194 a 419:
194:             .AutoSize        = .F.
195:             .Visible         = .T.
196:         ENDWITH
197:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
198: 
199:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
200:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
201:             .Caption         = "Visualizar"
202:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
203:             .PicturePosition = 13
204:             .Top             = 5
205:             .Left            = 80
206:             .Width           = 75
207:             .Height          = 75
208:             .BackColor       = RGB(255, 255, 255)
209:             .ForeColor       = RGB(90, 90, 90)
210:             .FontName        = "Comic Sans MS"
211:             .FontSize        = 8
212:             .FontBold        = .T.
213:             .FontItalic      = .T.
214:             .Themes          = .F.
215:             .SpecialEffect   = 0
216:             .MousePointer    = 15
217:             .WordWrap        = .T.
218:             .AutoSize        = .F.
219:             .Visible         = .T.
220:         ENDWITH
221:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
222: 
223:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
224:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
225:             .Caption         = "Alterar"
226:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
227:             .PicturePosition = 13
228:             .Top             = 5
229:             .Left            = 155
230:             .Width           = 75
231:             .Height          = 75
232:             .BackColor       = RGB(255, 255, 255)
233:             .ForeColor       = RGB(90, 90, 90)
234:             .FontName        = "Comic Sans MS"
235:             .FontSize        = 8
236:             .FontBold        = .T.
237:             .FontItalic      = .T.
238:             .Themes          = .F.
239:             .SpecialEffect   = 0
240:             .MousePointer    = 15
241:             .WordWrap        = .T.
242:             .AutoSize        = .F.
243:             .Visible         = .T.
244:         ENDWITH
245:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
246: 
247:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
248:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
249:             .Caption         = "Excluir"
250:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
251:             .PicturePosition = 13
252:             .Top             = 5
253:             .Left            = 230
254:             .Width           = 75
255:             .Height          = 75
256:             .BackColor       = RGB(255, 255, 255)
257:             .ForeColor       = RGB(90, 90, 90)
258:             .FontName        = "Comic Sans MS"
259:             .FontSize        = 8
260:             .FontBold        = .T.
261:             .FontItalic      = .T.
262:             .Themes          = .F.
263:             .SpecialEffect   = 0
264:             .MousePointer    = 15
265:             .WordWrap        = .T.
266:             .AutoSize        = .F.
267:             .Visible         = .T.
268:         ENDWITH
269:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
270: 
271:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
272:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
273:             .Caption         = "Buscar"
274:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
275:             .PicturePosition = 13
276:             .Top             = 5
277:             .Left            = 305
278:             .Width           = 75
279:             .Height          = 75
280:             .BackColor       = RGB(255, 255, 255)
281:             .ForeColor       = RGB(90, 90, 90)
282:             .FontName        = "Comic Sans MS"
283:             .FontSize        = 8
284:             .FontBold        = .T.
285:             .FontItalic      = .T.
286:             .Themes          = .F.
287:             .SpecialEffect   = 0
288:             .MousePointer    = 15
289:             .WordWrap        = .T.
290:             .AutoSize        = .F.
291:             .Visible         = .T.
292:         ENDWITH
293:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
294: 
295:         *-- Container Encerrar (padrao canonico CLAUDE.md #10 - prevalece sobre o SCX legado)
296:         *-- Grupo_Saida legado: SAIR -> Encerrar
297:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
298:         WITH loc_oPagina.cnt_4c_Saida
299:             .Top         = 29
300:             .Left        = 917
301:             .Width       = 90
302:             .Height      = 85
303:             .BackStyle = 1
304:             .BackColor = RGB(255, 255, 255)
305:             .BorderWidth = 0
306:             .Visible     = .T.
307:         ENDWITH
308: 
309:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
310:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
311:             .Caption         = "Encerrar"
312:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
313:             .PicturePosition = 13
314:             .Top             = 5
315:             .Left            = 5
316:             .Width           = 75
317:             .Height          = 75
318:             .BackColor       = RGB(255, 255, 255)
319:             .ForeColor       = RGB(90, 90, 90)
320:             .FontName        = "Comic Sans MS"
321:             .FontSize        = 8
322:             .FontBold        = .T.
323:             .FontItalic      = .T.
324:             .Themes          = .F.
325:             .SpecialEffect   = 0
326:             .MousePointer    = 15
327:             .WordWrap        = .T.
328:             .AutoSize        = .F.
329:             .Visible         = .T.
330:         ENDWITH
331:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
332: 
333:         *-- Grid de listagem (Grade no legado: Top=108, Left=18, Width=959, Height=470)
334:         *-- Compensacao PageFrame: Top = 108+29 = 137. Dados carregados por CarregarLista().
335:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
336:         loc_oGrid = loc_oPagina.grd_4c_Lista
337:         WITH loc_oGrid
338:             .Top                = 137
339:             .Left               = 18
340:             .Width              = 959
341:             .Height             = 470
342:             .FontName           = "Verdana"
343:             .FontSize           = 8
344:             .ForeColor          = RGB(90, 90, 90)
345:             .BackColor          = RGB(255, 255, 255)
346:             .GridLineColor      = RGB(238, 238, 238)
347:             .GridLines          = 3
348:             .HighlightBackColor = RGB(255, 255, 255)
349:             .HighlightForeColor = RGB(15, 41, 104)
350:             .HighlightStyle     = 2
351:             .DeleteMark         = .F.
352:             .RecordMark         = .F.
353:             .RowHeight          = 16
354:             .ScrollBars         = 2
355:             .Visible            = .T.
356:         ENDWITH
357:         BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GridListaAfterRowColChange")
358: 
359:         THIS.TornarControlesVisiveis(loc_oPagina)
360:     ENDPROC
361: 
362:     *===========================================================================
363:     * ConfigurarPaginaDados - Configura Page2 (grade de clientes da selecao):
364:     * cabecalho (regra CLAUDE.md #11), container de botoes de acao, campos
365:     * Say2/Get_descs, Say1/Get_icli/Get_dicli, getCpf, shape, botoes
366:     * Limpa/Exclui e GridC. Lookups/validacoes dos campos ficam em
367:     * ValidarIcliLostFocus/ValidarDicliLostFocus/ValidarCpfLostFocus.
368:     *===========================================================================
369:     PROTECTED PROCEDURE ConfigurarPaginaDados()
370:         LOCAL loc_oPagina
371:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
372: 
373:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
374: 
375:         *-- Container Cabecalho (regra CLAUDE.md #11 - faixa nas DUAS paginas)
376:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
377:         WITH loc_oPagina.cnt_4c_Cabecalho
378:             .Top         = 29
379:             .Left        = 0
380:             .Width       = THIS.Width
381:             .Height      = 80
382:             .BackColor   = RGB(100, 100, 100)
383:             .BorderWidth = 0
384:             .Visible     = .T.
385:         ENDWITH
386: 
387:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
388:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
389:             .Caption   = THIS.Caption
390:             .Top       = 15
391:             .Left      = 10
392:             .Width     = 769
393:             .Height    = 40
394:             .FontName  = "Tahoma"
395:             .FontSize  = 16
396:             .FontBold  = .T.
397:             .ForeColor = RGB(0, 0, 0)
398:             .BackStyle = 0
399:             .AutoSize  = .F.
400:             .Visible   = .T.
401:         ENDWITH
402: 
403:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
404:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
405:             .Caption   = THIS.Caption
406:             .Top       = 18
407:             .Left      = 10
408:             .Width     = 769
409:             .Height    = 46
410:             .FontName  = "Tahoma"
411:             .FontSize  = 16
412:             .FontBold  = .T.
413:             .ForeColor = RGB(255, 255, 255)
414:             .BackStyle = 0
415:             .AutoSize  = .F.
416:             .Visible   = .T.
417:         ENDWITH
418: 
419:         *-- Container Botoes de Acao (Grupo_Salva no legado: Left=814, Top=13, Width=160, Height=85)

*-- Linhas 453 a 520:
453:             .AutoSize        = .F.
454:             .Visible         = .T.
455:         ENDWITH
456:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
457: 
458:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
459:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
460:             .Caption         = "Encerrar"
461:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
462:             .PicturePosition = 13
463:             .Top             = 5
464:             .Left            = 80
465:             .Width           = 75
466:             .Height          = 75
467:             .BackColor       = RGB(255, 255, 255)
468:             .ForeColor       = RGB(90, 90, 90)
469:             .FontName        = "Comic Sans MS"
470:             .FontSize        = 8
471:             .FontBold        = .T.
472:             .FontItalic      = .T.
473:             .Themes          = .F.
474:             .SpecialEffect   = 0
475:             .MousePointer    = 15
476:             .WordWrap        = .T.
477:             .AutoSize        = .F.
478:             .Visible         = .T.
479:         ENDWITH
480:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
481: 
482:         *-- Label Descricao (Say2 no legado) - visivel so no modo PROCURAR
483:         *-- (Grupo_op.Click troca Say1/Get_icli/Get_dicli <-> Say2/Get_descs)
484:         loc_oPagina.AddObject("lbl_4c_Label2", "Label")
485:         WITH loc_oPagina.lbl_4c_Label2
486:             .Caption   = "Descri" + CHR(231) + CHR(227) + "o : "
487:             .Top       = 46
488:             .Left      = 85
489:             .Width     = 65
490:             .Height    = 17
491:             .FontName  = "Tahoma"
492:             .FontSize  = 8
493:             .ForeColor = RGB(90, 90, 90)
494:             .BackStyle = 0
495:             .AutoSize  = .F.
496:             .Alignment = 0
497:             .Visible   = .F.
498:         ENDWITH
499: 
500:         *-- TextBox Descricao (Get_descs no legado) - idem, modo PROCURAR
501:         loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
502:         WITH loc_oPagina.txt_4c_Descricao
503:             .Top           = 43
504:             .Left          = 154
505:             .Width         = 220
506:             .Height        = 23
507:             .SpecialEffect = 1
508:             .Value         = ""
509:             .Visible       = .F.
510:         ENDWITH
511: 
512:         *-- Label Procura (Say1 no legado) - barra de busca de cliente
513:         loc_oPagina.AddObject("lbl_4c_Label1", "Label")
514:         WITH loc_oPagina.lbl_4c_Label1
515:             .Caption   = "Procura :"
516:             .Top       = 571
517:             .Left      = 31
518:             .Width     = 70
519:             .Height    = 17
520:             .FontName  = "Tahoma"

*-- Linhas 554 a 684:
554:             .Value         = ""
555:             .Visible       = .T.
556:         ENDWITH
557:         BINDEVENT(loc_oPagina.txt_4c_Icli,  "LostFocus", THIS, "ValidarIcliLostFocus")
558:         BINDEVENT(loc_oPagina.txt_4c_Dicli, "LostFocus", THIS, "ValidarDicliLostFocus")
559: 
560:         *-- TextBox CPF/CNPJ (getCpf no legado) - busca/inclusao por CPF ou CNPJ
561:         *-- plprocurar=.T. no legado: campo de busca por exemplo (msv_procurar)
562:         loc_oPagina.AddObject("txt_4c_Cpf", "TextBox")
563:         WITH loc_oPagina.txt_4c_Cpf
564:             .Top               = 567
565:             .Left              = 538
566:             .Width             = 140
567:             .Height            = 23
568:             .Format            = "K"
569:             .SpecialEffect     = 1
570:             .DisabledBackColor = RGB(255, 255, 255)
571:             .Value             = ""
572:             .Visible           = .T.
573:         ENDWITH
574:         BINDEVENT(loc_oPagina.txt_4c_Cpf, "LostFocus", THIS, "ValidarCpfLostFocus")
575: 
576:         *-- Shape decorativo do bloco Limpa Selecao/Exclui Conta (shpLimpaSelecao
577:         *-- no legado). So aparece junto dos botoes, nos modos INCLUIR/ALTERAR
578:         *-- (ver Grupo_op.Click no legado - toggle fica no funil de modo, Fase 7/8)
579:         loc_oPagina.AddObject("shp_4c_ShpLimpaSelecao", "Shape")
580:         WITH loc_oPagina.shp_4c_ShpLimpaSelecao
581:             .Top           = 42
582:             .Left          = 718
583:             .Width         = 91
584:             .Height        = 110
585:             .BackStyle     = 0
586:             .BorderStyle   = 0
587:             .SpecialEffect = 1
588:             .BorderColor   = RGB(136, 189, 188)
589:             .Visible       = .F.
590:         ENDWITH
591: 
592:         *-- Botao Limpa Selecao (btnLimpaSelecao no legado) - apaga TODOS os
593:         *-- clientes selecionados para o criterio de mailing atual
594:         loc_oPagina.AddObject("cmd_4c_BtnLimpaSelecao", "CommandButton")
595:         WITH loc_oPagina.cmd_4c_BtnLimpaSelecao
596:             .Caption         = "Limpa Sele" + CHR(231) + CHR(227) + "o"
597:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
598:             .PicturePosition = 13
599:             .ToolTipText     = "Limpa Sele" + CHR(231) + CHR(227) + "o"
600:             .Top             = 47
601:             .Left            = 744
602:             .Width           = 75
603:             .Height          = 75
604:             .BackColor       = RGB(255, 255, 255)
605:             .ForeColor       = RGB(90, 90, 90)
606:             .FontName        = "Comic Sans MS"
607:             .FontSize        = 8
608:             .FontBold        = .T.
609:             .FontItalic      = .T.
610:             .Themes          = .F.
611:             .SpecialEffect   = 0
612:             .MousePointer    = 15
613:             .WordWrap        = .T.
614:             .AutoSize        = .F.
615:             .Visible         = .F.
616:         ENDWITH
617:         BINDEVENT(loc_oPagina.cmd_4c_BtnLimpaSelecao, "Click", THIS, "BtnLimpaSelecaoClick")
618: 
619:         *-- Botao Exclui Conta (btnExcluiConta no legado) - exclui so o cliente
620:         *-- selecionado na grade (grd_4c_Dados)
621:         loc_oPagina.AddObject("cmd_4c_BtnExcluiConta", "CommandButton")
622:         WITH loc_oPagina.cmd_4c_BtnExcluiConta
623:             .Caption         = ""
624:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
625:             .PicturePosition = 13
626:             .ToolTipText     = "Exclui Conta"
627:             .Top             = 524
628:             .Left            = 701
629:             .Width           = 75
630:             .Height          = 75
631:             .BackColor       = RGB(255, 255, 255)
632:             .ForeColor       = RGB(90, 90, 90)
633:             .FontName        = "Comic Sans MS"
634:             .FontSize        = 8
635:             .FontBold        = .T.
636:             .FontItalic      = .T.
637:             .Themes          = .F.
638:             .SpecialEffect   = 0
639:             .MousePointer    = 15
640:             .WordWrap        = .T.
641:             .AutoSize        = .F.
642:             .Visible         = .F.
643:         ENDWITH
644:         BINDEVENT(loc_oPagina.cmd_4c_BtnExcluiConta, "Click", THIS, "BtnExcluiContaClick")
645: 
646:         *-- Grade de clientes selecionados (GridC no legado: Top=45, Left=85,
647:         *-- Width=613, Height=490). RecordSource/ControlSource ficam para
648:         *-- CarregarGradeSelecao() - o cursor ainda nao existe aqui (regra #41).
649:         loc_oPagina.AddObject("grd_4c_Dados", "Grid")
650:         WITH loc_oPagina.grd_4c_Dados
651:             .Top                = 74
652:             .Left               = 85
653:             .Width              = 613
654:             .Height             = 490
655:             .ColumnCount        = 3
656:             .FontName           = "Tahoma"
657:             .FontSize           = 8
658:             .ForeColor          = RGB(0, 0, 0)
659:             .GridLineColor      = RGB(238, 238, 238)
660:             .AllowHeaderSizing  = .F.
661:             .AllowRowSizing     = .F.
662:             .DeleteMark         = .F.
663:             .RecordMark         = .F.
664:             .ScrollBars         = 2
665:             .ReadOnly           = .T.
666:             .Visible            = .T.
667: 
668:             .Column1.Width      = 80
669:             .Column1.Movable    = .F.
670:             .Column1.Resizable  = .F.
671:             .Column1.ReadOnly   = .T.
672:             .Column1.FontName   = "Tahoma"
673:             .Column1.ForeColor  = RGB(0, 0, 0)
674:             .Column1.Header1.FontName   = "Tahoma"
675:             .Column1.Header1.FontSize   = 8
676:             .Column1.Header1.Alignment  = 2
677:             .Column1.Header1.BackColor  = RGB(220, 255, 220)
678:             .Column1.Header1.Caption    = "Conta"
679: 
680:             .Column2.Width      = 360
681:             .Column2.Movable    = .F.
682:             .Column2.Resizable  = .F.
683:             .Column2.ReadOnly   = .T.
684:             .Column2.FontName   = "Tahoma"

*-- Linhas 701 a 758:
701:             .Column3.Header1.BackColor  = RGB(240, 240, 240)
702:             .Column3.Header1.Caption    = "CPF / CNPJ"
703:         ENDWITH
704:         BINDEVENT(loc_oPagina.grd_4c_Dados.Column1.Header1, "Click", THIS, "HeaderContaClick")
705:         BINDEVENT(loc_oPagina.grd_4c_Dados.Column2.Header1, "Click", THIS, "HeaderNomeClick")
706:         BINDEVENT(loc_oPagina.grd_4c_Dados.Column3.Header1, "Click", THIS, "HeaderCpfClick")
707:         BINDEVENT(loc_oPagina.grd_4c_Dados.Column1.Text1, "KeyPress", THIS, "GradeSelecaoKeyPress")
708:         BINDEVENT(loc_oPagina.grd_4c_Dados.Column2.Text1, "KeyPress", THIS, "GradeSelecaoKeyPress")
709:         BINDEVENT(loc_oPagina.grd_4c_Dados.Column3.Text1, "KeyPress", THIS, "GradeSelecaoKeyPress")
710: 
711:         THIS.TornarControlesVisiveis(loc_oPagina)
712:     ENDPROC
713: 
714:     *===========================================================================
715:     * CarregarLista - Carrega cursor de SigMlItn (criterios de mailing) no grid
716:     * da Page1. Colunas e titulos conforme pColuna() do Init legado.
717:     *===========================================================================
718:     PROCEDURE CarregarLista()
719:         LOCAL loc_lResultado, loc_oGrid
720:         loc_lResultado = .F.
721: 
722:         TRY
723:             IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
724:                 IF USED("cursor_4c_Dados")
725:                     USE IN cursor_4c_Dados
726:                 ENDIF
727:                 CREATE CURSOR cursor_4c_Dados (codigos C(10), descs C(30), usuins C(10), datins T, nregis N(8,0))
728:                 INSERT INTO cursor_4c_Dados VALUES ("0000000001", "Mailing Teste", "teste", DATETIME(), 0)
729:                 loc_lResultado = .T.
730:             ELSE
731:                 IF THIS.this_oBusinessObject.Buscar("")
732:                     IF PEMSTATUS(THIS.pgf_4c_Paginas.Page1, "grd_4c_Lista", 5)
733:                         loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
734: 
735:                         loc_oGrid.ColumnCount  = 5
736:                         loc_oGrid.RecordSource = "cursor_4c_Dados"
737:                         loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.codigos"
738:                         loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"
739:                         loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.usuins"
740:                         loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.datins"
741:                         loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.nregis"
742: 
743:                         loc_oGrid.Column1.Width = 80
744:                         loc_oGrid.Column2.Width = 220
745:                         loc_oGrid.Column3.Width = 80
746:                         loc_oGrid.Column4.Width = 80
747:                         loc_oGrid.Column5.Width = 80
748: 
749:                         loc_oGrid.Column1.ReadOnly = .T.
750:                         loc_oGrid.Column2.ReadOnly = .T.
751:                         loc_oGrid.Column3.ReadOnly = .T.
752:                         loc_oGrid.Column4.ReadOnly = .T.
753:                         loc_oGrid.Column5.ReadOnly = .T.
754: 
755:                         loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
756:                         loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
757:                         loc_oGrid.Column3.Header1.Caption = "Usu" + CHR(225) + "rio"
758:                         loc_oGrid.Column4.Header1.Caption = "Data Entrada"

*-- Linhas 777 a 891:
777:     *===========================================================================
778:     * AlternarPagina - Alterna entre Page1 (Lista) e Page2 (Dados)
779:     *===========================================================================
780:     PROCEDURE AlternarPagina(par_nPagina)
781:         LOCAL loc_lResultado, loc_oBotaoConfirmar
782:         loc_lResultado = .F.
783: 
784:         TRY
785:             IF VARTYPE(par_nPagina) = "N" AND par_nPagina >= 1 AND par_nPagina <= 2
786:                 THIS.pgf_4c_Paginas.ActivePage = par_nPagina
787: 
788:                 IF par_nPagina = 1
789:                     THIS.this_cModoAtual = "LISTA"
790: 
791:                     *-- funil de volta: desfaz o Caption "Ok" deixado pelo
792:                     *-- modo BUSCAR (legado: loGBotaosalva.Salva.Caption = '\<Ok')
793:                     *-- e limpa os campos de busca da Page2 (regra CLAUDE.md #40)
794:                     loc_oBotaoConfirmar = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar
795:                     IF VARTYPE(loc_oBotaoConfirmar) = "O"
796:                         loc_oBotaoConfirmar.Caption = "Confirmar"
797:                     ENDIF
798:                     THIS.LimparCampos()
799: 
800:                     THIS.CarregarLista()
801:                 ENDIF
802: 
803:                 loc_lResultado = .T.
804:             ENDIF
805:         CATCH TO loException
806:             MostrarErro(loException, "FormSigMdMll.AlternarPagina")
807:             loc_lResultado = .F.
808:         ENDTRY
809: 
810:         RETURN loc_lResultado
811:     ENDPROC
812: 
813:     *===========================================================================
814:     * GridListaAfterRowColChange - Reavalia estado dos botoes ao mudar de linha
815:     *===========================================================================
816:     PROCEDURE GridListaAfterRowColChange(par_nColIndex)
817:         THIS.AjustarBotoesModo()
818:     ENDPROC
819: 
820:     *===========================================================================
821:     * AjustarBotoesModo - Habilita Visualizar/Alterar/Excluir so com registro
822:     * selecionado na grade (legado: Grupo_op.Click testa Eof('crSigMlItn'))
823:     *===========================================================================
824:     PROTECTED PROCEDURE AjustarBotoesModo()
825:         LOCAL loc_lTemRegistro, loc_oBotoes
826: 
827:         loc_lTemRegistro = USED("cursor_4c_Dados") AND ;
828:             RECCOUNT("cursor_4c_Dados") > 0 AND ;
829:             !EOF("cursor_4c_Dados")
830: 
831:         loc_oBotoes = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
832: 
833:         IF VARTYPE(loc_oBotoes) = "O"
834:             IF PEMSTATUS(loc_oBotoes, "cmd_4c_Visualizar", 5)
835:                 loc_oBotoes.cmd_4c_Visualizar.Enabled = loc_lTemRegistro
836:             ENDIF
837:             IF PEMSTATUS(loc_oBotoes, "cmd_4c_Alterar", 5)
838:                 loc_oBotoes.cmd_4c_Alterar.Enabled = loc_lTemRegistro
839:             ENDIF
840:             IF PEMSTATUS(loc_oBotoes, "cmd_4c_Excluir", 5)
841:                 loc_oBotoes.cmd_4c_Excluir.Enabled = loc_lTemRegistro
842:             ENDIF
843:         ENDIF
844:     ENDPROC
845: 
846:     *===========================================================================
847:     * BtnIncluirClick - Grupo_op.Click(1)/Inserir no legado. Prepara novo
848:     * criterio de mailing (Replace Codigos/Ativos/UsuIns/DatIns/.../Espelhos)
849:     * e navega para Page2 ja com a grade de selecao (vazia) montada.
850:     *===========================================================================
851:     PROCEDURE BtnIncluirClick()
852:         LOCAL loc_lSucesso
853:         loc_lSucesso = .F.
854: 
855:         TRY
856:             THIS.this_oBusinessObject.NovoRegistro()
857: 
858:             *-- legado: Replace Codigos/Ativos/UsuIns/DatIns/DatAlts/Ults/DtEnts/
859:             *-- Unificas/Espelhos In crSigMlItn (Grupo_op.Click, pcEscolha='INSERIR')
860:             THIS.this_oBusinessObject.this_cCodigo            = SUBSTR(SYS(2015), 3, 10)
861:             THIS.this_oBusinessObject.this_cDescricao         = ""
862:             THIS.this_oBusinessObject.this_lAtivo             = .T.
863:             THIS.this_oBusinessObject.this_cUsuarioInsercao   = gc_4c_UsuarioLogado
864:             THIS.this_oBusinessObject.this_dDataInsercao      = DATETIME()
865:             THIS.this_oBusinessObject.this_cUsuarioAlteracao  = ""
866:             THIS.this_oBusinessObject.this_dDataAlteracao     = {}
867:             THIS.this_oBusinessObject.this_dUltimaAtualizacao = {}
868:             THIS.this_oBusinessObject.this_dDataEntrada       = {}
869:             THIS.this_oBusinessObject.this_cUnificado         = ""
870:             THIS.this_oBusinessObject.this_cEspelho           = "SigMdMll"
871:             THIS.this_oBusinessObject.this_nNumeroRegistros   = 0
872: 
873:             THIS.this_cModoAtual  = "INCLUIR"
874:             THIS.this_nOrdemGrade = 2
875: 
876:             *-- regra CLAUDE.md #21: trocar a pagina ANTES de popular a grade
877:             THIS.AlternarPagina(2)
878: 
879:             THIS.AjustarVisibilidadeBusca(.F.)
880:             THIS.AjustarBotoesEdicaoSelecao(.T.)
881:             THIS.HabilitarCampos(.T.)
882:             THIS.LimparCampos()
883:             THIS.BOParaForm()
884:             THIS.CarregarGradeSelecao()
885: 
886:             loc_lSucesso = .T.
887:         CATCH TO loException
888:             MostrarErro(loException, "FormSigMdMll.BtnIncluirClick")
889:             loc_lSucesso = .F.
890:         ENDTRY
891: 

*-- Linhas 899 a 1362:
899:     * fato fica no Confirmar (Grupo_Salva.Salva.Click), implementado em
900:     * BtnSalvarClick.
901:     *===========================================================================
902:     PROCEDURE BtnAlterarClick()
903:         RETURN THIS.PrepararModoExistente("ALTERAR")
904:     ENDPROC
905: 
906:     PROCEDURE BtnVisualizarClick()
907:         RETURN THIS.PrepararModoExistente("VISUALIZAR")
908:     ENDPROC
909: 
910:     PROCEDURE BtnExcluirClick()
911:         RETURN THIS.PrepararModoExistente("EXCLUIR")
912:     ENDPROC
913: 
914:     *===========================================================================
915:     * BtnBuscarClick - Pagina.Lista.btnBuscar.Click no legado. Abre a Page2
916:     * em modo BUSCAR (legado: pcEscolha='PROCURAR', Buscar=.T., GridOrder=1/
917:     * IClis) sobre o criterio selecionado na Lista, sem alterar SigMlCab -
918:     * os handlers de Icli/Dicli/Cpf passam a LOCALIZAR (nao incluir) na
919:     * grade quando this_cModoAtual == "BUSCAR" (ver ValidarIcliLostFocus).
920:     *===========================================================================
921:     PROCEDURE BtnBuscarClick()
922:         LOCAL loc_lSucesso, loc_oBotaoConfirmar
923:         loc_lSucesso = .F.
924: 
925:         TRY
926:             IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
927:                 THIS.this_oBusinessObject.CarregarDoCursor("cursor_4c_Dados")
928:             ENDIF
929: 
930:             THIS.this_nOrdemGrade = 1
931:             THIS.this_cModoAtual  = "BUSCAR"
932: 
933:             THIS.AlternarPagina(2)
934: 
935:             *-- legado: loGBotaosalva.Salva.Caption = '\<Ok'
936:             loc_oBotaoConfirmar = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar
937:             IF VARTYPE(loc_oBotaoConfirmar) = "O"
938:                 loc_oBotaoConfirmar.Caption = "Ok"
939:             ENDIF
940: 
941:             THIS.AjustarVisibilidadeBusca(.F.)
942:             THIS.AjustarBotoesEdicaoSelecao(.F.)
943:             THIS.HabilitarCampos(.T.)
944:             THIS.LimparCampos()
945:             THIS.BOParaForm()
946:             THIS.CarregarGradeSelecao()
947: 
948:             loc_lSucesso = .T.
949:         CATCH TO loException
950:             MostrarErro(loException, "FormSigMdMll.BtnBuscarClick")
951:             loc_lSucesso = .F.
952:         ENDTRY
953: 
954:         RETURN loc_lSucesso
955:     ENDPROC
956: 
957:     *===========================================================================
958:     * BtnEncerrarClick - cnt_4c_Saida.cmd_4c_Encerrar (botao canonico do
959:     * projeto, CLAUDE.md regra #10 - nao existe equivalente no SCX legado).
960:     *===========================================================================
961:     PROCEDURE BtnEncerrarClick()
962:         THIS.Release()
963:     ENDPROC
964: 
965:     *===========================================================================
966:     * BtnSalvarClick - Grupo_Salva.Salva.Click (Confirmar) no legado. Modo
967:     * BUSCAR: so fecha (as inclusoes/exclusoes de clientes ja foram gravadas
968:     * direto pelos handlers de Icli/Dicli/Cpf/btnExcluiConta/btnLimpaSelecao).
969:     * Modo EXCLUIR: efetiva a exclusao do criterio + clientes (SigMlItn +
970:     * SigMlCab). Modos INCLUIR/ALTERAR: grava a descricao do criterio.
971:     * VISUALIZAR: so fecha. O form NAO precisa de ELSE (regra CLAUDE.md #20 -
972:     * Salvar()/Excluir() ja exibem a falha quando this_lErroExibido = .F.).
973:     *===========================================================================
974:     PROCEDURE BtnSalvarClick()
975:         LOCAL loc_lSucesso
976:         loc_lSucesso = .F.
977: 
978:         TRY
979:             DO CASE
980:             CASE THIS.this_cModoAtual == "BUSCAR"
981:                 loc_lSucesso = .T.
982: 
983:             CASE THIS.this_cModoAtual == "EXCLUIR"
984:                 loc_lSucesso = THIS.this_oBusinessObject.Excluir()
985: 
986:             CASE INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
987:                 THIS.FormParaBO()
988:                 loc_lSucesso = THIS.this_oBusinessObject.Salvar()
989: 
990:             OTHERWISE
991:                 *-- VISUALIZAR/CONSULTAR: Confirmar so fecha, sem gravar
992:                 loc_lSucesso = .T.
993:             ENDCASE
994: 
995:             IF loc_lSucesso
996:                 THIS.AlternarPagina(1)
997:             ENDIF
998:         CATCH TO loException
999:             MostrarErro(loException, "FormSigMdMll.BtnSalvarClick")
1000:             loc_lSucesso = .F.
1001:         ENDTRY
1002: 
1003:         RETURN loc_lSucesso
1004:     ENDPROC
1005: 
1006:     *===========================================================================
1007:     * BtnCancelarClick - Grupo_Salva.Cancelar.Click no legado. Desfaz o
1008:     * estado de edicao do BO (regra: EditarRegistro() exige
1009:     * this_lNovoRegistro = .F. - sem este reset, Alterar apos um Incluir
1010:     * cancelado falharia com "Nao ha registro para editar") e volta a Lista.
1011:     *===========================================================================
1012:     PROCEDURE BtnCancelarClick()
1013:         THIS.this_oBusinessObject.CancelarEdicao()
1014:         RETURN THIS.AlternarPagina(1)
1015:     ENDPROC
1016: 
1017:     *===========================================================================
1018:     * PrepararModoExistente - Carrega o criterio selecionado na Lista para o
1019:     * BO (equivalente a operar no registro corrente de crSigMlItn), marca
1020:     * UsuAlts/DatAlts (legado: Inlist(pcEscolha,'CONSULTAR','ALTERAR','EXCLUIR'))
1021:     * e navega para Page2 com a grade de selecao montada.
1022:     *===========================================================================
1023:     PROTECTED PROCEDURE PrepararModoExistente(par_cModo)
1024:         LOCAL loc_lSucesso, loc_lTemSelecao
1025:         loc_lSucesso = .F.
1026: 
1027:         TRY
1028:             loc_lTemSelecao = USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1029: 
1030:             IF loc_lTemSelecao
1031:                 THIS.this_oBusinessObject.CarregarDoCursor("cursor_4c_Dados")
1032:                 THIS.this_oBusinessObject.EditarRegistro()
1033: 
1034:                 THIS.this_oBusinessObject.this_cUsuarioAlteracao = gc_4c_UsuarioLogado
1035:                 THIS.this_oBusinessObject.this_dDataAlteracao    = DATETIME()
1036: 
1037:                 THIS.this_cModoAtual  = par_cModo
1038:                 THIS.this_nOrdemGrade = 2
1039: 
1040:                 *-- regra CLAUDE.md #21: trocar a pagina ANTES de popular a grade
1041:                 THIS.AlternarPagina(2)
1042: 
1043:                 THIS.AjustarVisibilidadeBusca(.F.)
1044:                 THIS.AjustarBotoesEdicaoSelecao(par_cModo == "ALTERAR")
1045:                 THIS.HabilitarCampos(par_cModo == "ALTERAR")
1046:                 THIS.LimparCampos()
1047:                 THIS.BOParaForm()
1048:                 THIS.CarregarGradeSelecao()
1049: 
1050:                 loc_lSucesso = .T.
1051:             ENDIF
1052:         CATCH TO loException
1053:             MostrarErro(loException, "FormSigMdMll.PrepararModoExistente")
1054:             loc_lSucesso = .F.
1055:         ENDTRY
1056: 
1057:         RETURN loc_lSucesso
1058:     ENDPROC
1059: 
1060:     *===========================================================================
1061:     * AjustarVisibilidadeBusca - Say1/Get_Icli/Get_Dicli <-> Say2/Get_Descs no
1062:     * legado (Grupo_op.Click: pcEscolha='PROCURAR' usa Say2/Get_Descs; os
1063:     * demais modos usam Say1/Get_Icli/Get_Dicli). Desfaz o estado deixado
1064:     * pelo BtnBuscarClick ao entrar em INCLUIR/ALTERAR/VISUALIZAR/EXCLUIR.
1065:     *===========================================================================
1066:     PROTECTED PROCEDURE AjustarVisibilidadeBusca(par_lModoProcurar)
1067:         LOCAL loc_oPagina
1068:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1069: 
1070:         loc_oPagina.lbl_4c_Label2.Visible    = par_lModoProcurar
1071:         loc_oPagina.txt_4c_Descricao.Visible = par_lModoProcurar
1072:         loc_oPagina.lbl_4c_Label1.Visible    = !par_lModoProcurar
1073:         loc_oPagina.txt_4c_Icli.Visible      = !par_lModoProcurar
1074:         loc_oPagina.txt_4c_Dicli.Visible     = !par_lModoProcurar
1075:     ENDPROC
1076: 
1077:     *===========================================================================
1078:     * AjustarBotoesEdicaoSelecao - shpLimpaSelecao/btnLimpaSelecao/
1079:     * btnExcluiConta no legado: visiveis so quando llIns =
1080:     * Inlist(pcEscolha,'INSERIR','ALTERAR') (Grupo_op.Click).
1081:     *===========================================================================
1082:     PROTECTED PROCEDURE AjustarBotoesEdicaoSelecao(par_lMostrar)
1083:         LOCAL loc_oPagina
1084:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1085: 
1086:         loc_oPagina.shp_4c_ShpLimpaSelecao.Visible = par_lMostrar
1087:         loc_oPagina.cmd_4c_BtnLimpaSelecao.Visible = par_lMostrar
1088:         loc_oPagina.cmd_4c_BtnExcluiConta.Visible  = par_lMostrar
1089:     ENDPROC
1090: 
1091:     *===========================================================================
1092:     * FormParaBO - Transfere dados do Form para Business Object. Unico campo
1093:     * de dados da entidade exposto na tela (Say2/Get_descs no legado) -
1094:     * este_cCodigo/this_lAtivo/etc sao atribuidos direto em BtnIncluirClick/
1095:     * PrepararModoExistente (nao vem de TextBox).
1096:     *===========================================================================
1097:     PROCEDURE FormParaBO()
1098:         LOCAL loc_oPagina
1099:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1100: 
1101:         WITH THIS.this_oBusinessObject
1102:             .this_cDescricao = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)
1103:         ENDWITH
1104:     ENDPROC
1105: 
1106:     *===========================================================================
1107:     * BOParaForm - Transfere dados do Business Object para Form
1108:     *===========================================================================
1109:     PROCEDURE BOParaForm()
1110:         LOCAL loc_oPagina
1111:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1112: 
1113:         WITH THIS.this_oBusinessObject
1114:             loc_oPagina.txt_4c_Descricao.Value = .this_cDescricao
1115:         ENDWITH
1116:     ENDPROC
1117: 
1118:     *===========================================================================
1119:     * HabilitarCampos - Habilita/desabilita os campos de busca/inclusao de
1120:     * clientes da Page2 (Get_icli/Get_dicli/getCpf/Get_descs no legado).
1121:     * Legado: Consultar/Excluir mandam o foco para Grupo_Salva.Salva (so
1122:     * fecham), enquanto Incluir/Alterar/Buscar vao para Get_Icli/Get_Descs -
1123:     * so estes ultimos aceitam digitacao.
1124:     *===========================================================================
1125:     PROCEDURE HabilitarCampos(par_lHabilitar)
1126:         LOCAL loc_oPagina
1127:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1128: 
1129:         loc_oPagina.txt_4c_Descricao.ReadOnly = !par_lHabilitar
1130:         loc_oPagina.txt_4c_Icli.ReadOnly      = !par_lHabilitar
1131:         loc_oPagina.txt_4c_Dicli.ReadOnly     = !par_lHabilitar
1132:         loc_oPagina.txt_4c_Cpf.ReadOnly       = !par_lHabilitar
1133:     ENDPROC
1134: 
1135:     *===========================================================================
1136:     * LimparCampos - Limpa os campos de busca/inclusao de clientes da Page2.
1137:     * txt_4c_Descricao eh limpo via BOParaForm() (reflete this_cDescricao);
1138:     * os demais sao scratch de busca, sem property no BO.
1139:     *===========================================================================
1140:     PROCEDURE LimparCampos()
1141:         LOCAL loc_oPagina
1142:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1143: 
1144:         loc_oPagina.txt_4c_Icli.Value  = ""
1145:         loc_oPagina.txt_4c_Dicli.Value = ""
1146:         loc_oPagina.txt_4c_Cpf.Value   = ""
1147:     ENDPROC
1148: 
1149:     *===========================================================================
1150:     * CarregarGradeSelecao - Carrega cursor_4c_Selecao (espelho de SigMlCab
1151:     * filtrado pelo Codigos do criterio atual) e vincula grd_4c_Dados.
1152:     * Equivalente a MontaGrades no legado.
1153:     *===========================================================================
1154:     PROTECTED PROCEDURE CarregarGradeSelecao()
1155:         LOCAL loc_lResultado, loc_oGrid, loc_cCodigo
1156:         loc_lResultado = .F.
1157: 
1158:         TRY
1159:             IF USED("cursor_4c_Selecao")
1160:                 USE IN cursor_4c_Selecao
1161:             ENDIF
1162: 
1163:             IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
1164:                 CREATE CURSOR cursor_4c_Selecao (iclis C(10), rclis C(50), cpfs C(20))
1165:                 INDEX ON UPPER(iclis) TAG iclis
1166:                 INDEX ON UPPER(rclis) TAG rclis
1167:                 INDEX ON UPPER(cpfs)  TAG cpfs
1168:                 loc_lResultado = .T.
1169:             ELSE
1170:                 loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigo)
1171: 
1172:                 IF SQLEXEC(gnConnHandle, "SELECT * FROM SigMlCab WHERE codigos = " + ;
1173:                         EscaparSQL(loc_cCodigo), "cursor_4c_Selecao") >= 0
1174: 
1175:                     SELECT cursor_4c_Selecao
1176:                     INDEX ON UPPER(iclis) TAG iclis
1177:                     INDEX ON UPPER(rclis) TAG rclis
1178:                     INDEX ON UPPER(cpfs)  TAG cpfs
1179: 
1180:                     loc_lResultado = .T.
1181:                 ELSE
1182:                     MostrarErro("Erro ao carregar clientes da sele" + CHR(231) + CHR(227) + "o:" + ;
1183:                         CHR(13) + CapturarErroSQL(), "FormSigMdMll.CarregarGradeSelecao")
1184:                 ENDIF
1185:             ENDIF
1186: 
1187:             IF loc_lResultado AND PEMSTATUS(THIS.pgf_4c_Paginas.Page2, "grd_4c_Dados", 5)
1188:                 loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Dados
1189:                 loc_oGrid.ColumnCount = 3
1190:                 loc_oGrid.RecordSource = "cursor_4c_Selecao"
1191:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Selecao.iclis"
1192:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Selecao.rclis"
1193:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Selecao.cpfs"
1194:                 loc_oGrid.Column1.Width = 80
1195:                 loc_oGrid.Column2.Width = 360
1196:                 loc_oGrid.Column3.Width = 140
1197:                 loc_oGrid.Column1.Header1.Caption = "Conta"
1198:                 loc_oGrid.Column2.Header1.Caption = "Nome"
1199:                 loc_oGrid.Column3.Header1.Caption = "CPF / CNPJ"
1200: 
1201:                 THIS.OrdenarGradeSelecao(THIS.this_nOrdemGrade)
1202:             ENDIF
1203:         CATCH TO loException
1204:             MostrarErro(loException, "FormSigMdMll.CarregarGradeSelecao")
1205:             loc_lResultado = .F.
1206:         ENDTRY
1207: 
1208:         RETURN loc_lResultado
1209:     ENDPROC
1210: 
1211:     *===========================================================================
1212:     * OrdenarGradeSelecao - Troca a ordem ativa da grade (Conta/Nome/CPF) e
1213:     * realca o cabecalho da coluna ativa. Equivalente a AcertaGrades.
1214:     *===========================================================================
1215:     PROTECTED PROCEDURE OrdenarGradeSelecao(par_nColuna)
1216:         LOCAL loc_oGrid, loc_cTag, loc_nI, loc_cNumero
1217: 
1218:         IF !USED("cursor_4c_Selecao")
1219:             RETURN
1220:         ENDIF
1221: 
1222:         IF VARTYPE(par_nColuna) != "N" OR par_nColuna < 1 OR par_nColuna > 3
1223:             par_nColuna = 1
1224:         ENDIF
1225: 
1226:         THIS.this_nOrdemGrade = par_nColuna
1227: 
1228:         DO CASE
1229:             CASE par_nColuna = 1
1230:                 loc_cTag = "iclis"
1231:             CASE par_nColuna = 2
1232:                 loc_cTag = "rclis"
1233:             OTHERWISE
1234:                 loc_cTag = "cpfs"
1235:         ENDCASE
1236: 
1237:         SELECT cursor_4c_Selecao
1238:         SET ORDER TO (loc_cTag)
1239:         GO TOP
1240: 
1241:         IF PEMSTATUS(THIS.pgf_4c_Paginas.Page2, "grd_4c_Dados", 5)
1242:             loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Dados
1243: 
1244:             FOR loc_nI = 1 TO loc_oGrid.ColumnCount
1245:                 loc_cNumero = ALLTRIM(STR(loc_nI))
1246:                 IF loc_nI = par_nColuna
1247:                     STORE RGB(220, 255, 220) TO ("loc_oGrid.Column" + loc_cNumero + ".Header1.BackColor")
1248:                 ELSE
1249:                     STORE RGB(240, 240, 240) TO ("loc_oGrid.Column" + loc_cNumero + ".Header1.BackColor")
1250:                 ENDIF
1251:             ENDFOR
1252: 
1253:             loc_oGrid.Refresh()
1254:         ENDIF
1255:     ENDPROC
1256: 
1257:     *===========================================================================
1258:     * LocalizarNaSelecao - Modo BUSCAR: localiza (seek aproximado) um cliente
1259:     * JA selecionado na grade, sem consultar o cadastro mestre de clientes.
1260:     *===========================================================================
1261:     PROTECTED PROCEDURE LocalizarNaSelecao(par_cValor, par_cCampo, par_nColuna)
1262:         IF !USED("cursor_4c_Selecao")
1263:             RETURN
1264:         ENDIF
1265: 
1266:         SELECT cursor_4c_Selecao
1267:         SET ORDER TO (par_cCampo)
1268:         SET NEAR ON
1269:         SEEK UPPER(ALLTRIM(par_cValor))
1270:         SET NEAR OFF
1271: 
1272:         IF FOUND()
1273:             WAIT WINDOW "Registro Encontrado!!!" NOWAIT TIMEOUT .2
1274:         ELSE
1275:             WAIT WINDOW "Registro N" + CHR(227) + "O Encontrado!!!" NOWAIT TIMEOUT .2
1276:         ENDIF
1277: 
1278:         THIS.OrdenarGradeSelecao(par_nColuna)
1279:     ENDPROC
1280: 
1281:     *===========================================================================
1282:     * ResolverClienteViaBusca - Lookup no cadastro mestre de clientes (SigCdCli)
1283:     * via FormBuscaAuxiliar. Devolve o codigo (IClis) resolvido ou "" se o
1284:     * usuario cancelou/nao encontrou nada.
1285:     *===========================================================================
1286:     PROTECTED PROCEDURE ResolverClienteViaBusca(par_cCampo, par_cValor, par_cTitulo)
1287:         LOCAL loc_oBusca, loc_cResolvido
1288:         loc_cResolvido = ""
1289: 
1290:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1291:             "SigCdCli", "cursor_4c_BuscaCliente", par_cCampo, par_cValor, par_cTitulo)
1292: 
1293:         IF VARTYPE(loc_oBusca) = "O"
1294:             IF !loc_oBusca.this_lAchouRegistro
1295:                 loc_oBusca.mAddColuna("iclis",  "", "C" + CHR(243) + "digo")
1296:                 loc_oBusca.mAddColuna("rclis",  "", "Descri" + CHR(231) + CHR(227) + "o")
1297:                 loc_oBusca.mAddColuna("grupos", "", "Grupo")
1298:                 loc_oBusca.mAddColuna("cpfs",   "", "CPF/CNPJ")
1299:                 loc_oBusca.Show()
1300:             ENDIF
1301: 
1302:             IF (loc_oBusca.this_lAchouRegistro OR loc_oBusca.this_lSelecionou) AND USED("cursor_4c_BuscaCliente")
1303:                 loc_cResolvido = ALLTRIM(cursor_4c_BuscaCliente.iclis)
1304:             ENDIF
1305: 
1306:             loc_oBusca.Release()
1307:         ENDIF
1308: 
1309:         IF USED("cursor_4c_BuscaCliente")
1310:             USE IN cursor_4c_BuscaCliente
1311:         ENDIF
1312: 
1313:         RETURN loc_cResolvido
1314:     ENDPROC
1315: 
1316:     *===========================================================================
1317:     * AdicionarClienteSelecao - Se o cliente (IClis) ja esta na grade, apenas
1318:     * localiza e realca. Senao, confirma com o usuario e inclui uma copia do
1319:     * cadastro do cliente em SigMlCab para o criterio de mailing atual
1320:     * (equivalente ao Scatter/Gather Memvar do legado via Append Blank).
1321:     *===========================================================================
1322:     PROTECTED PROCEDURE AdicionarClienteSelecao(par_cIClis)
1323:         LOCAL loc_lSucesso, loc_lJaExiste, loc_lConfirmou, loc_cCodigo, loc_cSQL, loc_nResultado
1324:         loc_lSucesso  = .F.
1325:         loc_lJaExiste = .F.
1326: 
1327:         IF EMPTY(par_cIClis)
1328:             RETURN .F.
1329:         ENDIF
1330: 
1331:         TRY
1332:             IF USED("cursor_4c_Selecao")
1333:                 SELECT cursor_4c_Selecao
1334:                 SET ORDER TO iclis
1335:                 loc_lJaExiste = SEEK(UPPER(ALLTRIM(par_cIClis)))
1336:             ENDIF
1337: 
1338:             IF loc_lJaExiste
1339:                 THIS.OrdenarGradeSelecao(1)
1340:                 loc_lSucesso = .T.
1341:             ELSE
1342:                 loc_lConfirmou = MsgConfirma("Cliente n" + CHR(227) + "o localizado. Deseja incluir?", ;
1343:                     "Sele" + CHR(231) + CHR(227) + "o de Mailing")
1344: 
1345:                 IF loc_lConfirmou
1346:                     loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigo)
1347: 
1348:                     TEXT TO loc_cSQL TEXTMERGE NOSHOW
1349:                         INSERT INTO SigMlCab (
1350:                             bairs, ceps, compls, estas, faxs, grupos, iclis, mes, nums, rclis,
1351:                             tel1s, tel2s, cidas, endes, nascs, profiss, sexos, ultcomps, aptos,
1352:                             opdest, dtncons, conjuges, dtcasas, situas, dataincs, cpfs,
1353:                             cidchaves, codigos, desdtcom, teldtcom
1354:                         )
1355:                         SELECT
1356:                             bairs, ceps, compls, estas, faxs, grupos, iclis,
1357:                             CASE WHEN nascs IS NULL THEN '' ELSE RIGHT('0' + CAST(MONTH(nascs) AS VARCHAR(2)), 2) END,
1358:                             nums, rclis, tel1s, tel2s, cidas, endes, nascs, profiss, sexos, ultcomps, aptos,
1359:                             1, dtncons, conjuges, dtcasas, situas, dataincs, cpfs,
1360:                             <<EscaparSQL(fUniqueIds())>>, <<EscaparSQL(loc_cCodigo)>>, '', ''
1361:                         FROM SigCdCli
1362:                         WHERE iclis = <<EscaparSQL(par_cIClis)>>

*-- Linhas 1368 a 1636:
1368:                         THIS.CarregarGradeSelecao()
1369:                         loc_lSucesso = .T.
1370:                     ELSE
1371:                         MsgAviso("Cliente n" + CHR(227) + "o encontrado no cadastro!", "Aten" + CHR(231) + CHR(227) + "o")
1372:                     ENDIF
1373:                 ENDIF
1374:             ENDIF
1375:         CATCH TO loException
1376:             MostrarErro(loException, "FormSigMdMll.AdicionarClienteSelecao")
1377:             loc_lSucesso = .F.
1378:         ENDTRY
1379: 
1380:         RETURN loc_lSucesso
1381:     ENDPROC
1382: 
1383:     *===========================================================================
1384:     * ValidarIcliLostFocus - txt_4c_Icli (Get_icli no legado). Modo BUSCAR:
1385:     * localiza na grade. Demais modos: resolve no cadastro mestre e inclui.
1386:     *===========================================================================
1387:     PROCEDURE ValidarIcliLostFocus()
1388:         LOCAL loc_oPagina, loc_cValor, loc_cResolvido
1389:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1390:         loc_cValor  = ALLTRIM(loc_oPagina.txt_4c_Icli.Value)
1391: 
1392:         IF !EMPTY(loc_cValor)
1393:             TRY
1394:                 IF THIS.this_cModoAtual == "BUSCAR"
1395:                     THIS.LocalizarNaSelecao(loc_cValor, "iclis", 1)
1396:                 ELSE
1397:                     loc_cResolvido = THIS.ResolverClienteViaBusca("iclis", loc_cValor, "Sele" + CHR(231) + CHR(227) + "o")
1398:                     IF !EMPTY(loc_cResolvido)
1399:                         THIS.AdicionarClienteSelecao(loc_cResolvido)
1400:                     ENDIF
1401:                 ENDIF
1402:             CATCH TO loException
1403:                 MostrarErro(loException, "FormSigMdMll.ValidarIcliLostFocus")
1404:             ENDTRY
1405:         ENDIF
1406: 
1407:         loc_oPagina.txt_4c_Icli.Value = ""
1408:     ENDPROC
1409: 
1410:     *===========================================================================
1411:     * ValidarDicliLostFocus - txt_4c_Dicli (Get_dicli no legado). Mesma regra
1412:     * do Icli, buscando/incluindo por nome (RClis).
1413:     *===========================================================================
1414:     PROCEDURE ValidarDicliLostFocus()
1415:         LOCAL loc_oPagina, loc_cValor, loc_cResolvido
1416:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1417:         loc_cValor  = ALLTRIM(loc_oPagina.txt_4c_Dicli.Value)
1418: 
1419:         IF !EMPTY(loc_cValor)
1420:             TRY
1421:                 IF THIS.this_cModoAtual == "BUSCAR"
1422:                     THIS.LocalizarNaSelecao(loc_cValor, "rclis", 2)
1423:                 ELSE
1424:                     loc_cResolvido = THIS.ResolverClienteViaBusca("rclis", loc_cValor, "Sele" + CHR(231) + CHR(227) + "o")
1425:                     IF !EMPTY(loc_cResolvido)
1426:                         THIS.AdicionarClienteSelecao(loc_cResolvido)
1427:                     ENDIF
1428:                 ENDIF
1429:             CATCH TO loException
1430:                 MostrarErro(loException, "FormSigMdMll.ValidarDicliLostFocus")
1431:             ENDTRY
1432:         ENDIF
1433: 
1434:         loc_oPagina.txt_4c_Dicli.Value = ""
1435:     ENDPROC
1436: 
1437:     *===========================================================================
1438:     * ValidarCpfLostFocus - txt_4c_Cpf (getCpf no legado). Normaliza a
1439:     * mascara (CPF 11 digitos / CNPJ 14 digitos), valida o digito verificador
1440:     * e so depois busca/inclui (modo BUSCAR localiza; demais modos incluem).
1441:     *===========================================================================
1442:     PROCEDURE ValidarCpfLostFocus()
1443:         LOCAL loc_oPagina, loc_cValor, loc_cLimpo, loc_cFormatado, loc_lValido, loc_cResolvido
1444:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1445:         loc_cValor  = ALLTRIM(loc_oPagina.txt_4c_Cpf.Value)
1446: 
1447:         IF !EMPTY(loc_cValor)
1448:             loc_cLimpo = STRTRAN(STRTRAN(STRTRAN(loc_cValor, ".", ""), "-", ""), "/", "")
1449: 
1450:             IF !EMPTY(loc_cLimpo)
1451:                 loc_cFormatado = TRANSFORM(loc_cLimpo, ;
1452:                     IIF(LEN(loc_cLimpo) != 14, "@R 999.999.999-99", "@R 99.999.999/9999-99"))
1453: 
1454:                 loc_lValido = IIF(LEN(loc_cLimpo) = 14, ValidarCNPJ(loc_cLimpo), ValidarCPF(loc_cLimpo))
1455: 
1456:                 IF !loc_lValido
1457:                     MsgAviso("CPF/CNPJ Inv" + CHR(225) + "lido!!!", "Aten" + CHR(231) + CHR(227) + "o")
1458:                 ELSE
1459:                     TRY
1460:                         IF THIS.this_cModoAtual == "BUSCAR"
1461:                             THIS.LocalizarNaSelecao(loc_cFormatado, "cpfs", 3)
1462:                         ELSE
1463:                             loc_cResolvido = THIS.ResolverClienteViaBusca("cpfs", loc_cFormatado, "Sele" + CHR(231) + CHR(227) + "o")
1464:                             IF !EMPTY(loc_cResolvido)
1465:                                 THIS.AdicionarClienteSelecao(loc_cResolvido)
1466:                             ELSE
1467:                                 MsgAviso("CPF/CNPJ N" + CHR(227) + "o Encontrado!!!", "Aten" + CHR(231) + CHR(227) + "o")
1468:                             ENDIF
1469:                         ENDIF
1470:                     CATCH TO loException
1471:                         MostrarErro(loException, "FormSigMdMll.ValidarCpfLostFocus")
1472:                     ENDTRY
1473:                 ENDIF
1474:             ENDIF
1475:         ENDIF
1476: 
1477:         loc_oPagina.txt_4c_Cpf.Value = ""
1478:     ENDPROC
1479: 
1480:     *===========================================================================
1481:     * BtnLimpaSelecaoClick - btnLimpaSelecao no legado. Apaga TODOS os
1482:     * clientes selecionados para o criterio de mailing atual.
1483:     *===========================================================================
1484:     PROCEDURE BtnLimpaSelecaoClick()
1485:         LOCAL loc_cCodigo, loc_cSQL, loc_nResultado
1486: 
1487:         IF MsgConfirma("Deseja Limpar a Sele" + CHR(231) + CHR(227) + "o?", "Sele" + CHR(231) + CHR(227) + "o de Mailing")
1488:             TRY
1489:                 loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigo)
1490:                 loc_cSQL    = "DELETE FROM SigMlCab WHERE codigos = " + EscaparSQL(loc_cCodigo)
1491: 
1492:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
1493: 
1494:                 IF loc_nResultado >= 0
1495:                     THIS.CarregarGradeSelecao()
1496:                 ELSE
1497:                     MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o")
1498:                 ENDIF
1499:             CATCH TO loException
1500:                 MostrarErro(loException, "FormSigMdMll.BtnLimpaSelecaoClick")
1501:             ENDTRY
1502:         ENDIF
1503:     ENDPROC
1504: 
1505:     *===========================================================================
1506:     * BtnExcluiContaClick - btnExcluiConta no legado. Exclui so o cliente
1507:     * selecionado (linha corrente) na grade grd_4c_Dados.
1508:     *===========================================================================
1509:     PROCEDURE BtnExcluiContaClick()
1510:         LOCAL loc_cCodigo, loc_cIClis, loc_cSQL, loc_nResultado
1511: 
1512:         IF !USED("cursor_4c_Selecao") OR EOF("cursor_4c_Selecao")
1513:             RETURN
1514:         ENDIF
1515: 
1516:         IF MsgConfirma("Deseja Excluir a Conta Desta Sele" + CHR(231) + CHR(227) + "o?", "Sele" + CHR(231) + CHR(227) + "o de Mailing")
1517:             TRY
1518:                 loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigo)
1519:                 loc_cIClis  = ALLTRIM(cursor_4c_Selecao.iclis)
1520: 
1521:                 loc_cSQL = "DELETE FROM SigMlCab WHERE iclis = " + EscaparSQL(loc_cIClis) + ;
1522:                     " AND codigos = " + EscaparSQL(loc_cCodigo)
1523: 
1524:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
1525: 
1526:                 IF loc_nResultado >= 0
1527:                     THIS.CarregarGradeSelecao()
1528:                 ELSE
1529:                     MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o")
1530:                 ENDIF
1531:             CATCH TO loException
1532:                 MostrarErro(loException, "FormSigMdMll.BtnExcluiContaClick")
1533:             ENDTRY
1534:         ENDIF
1535:     ENDPROC
1536: 
1537:     *===========================================================================
1538:     * HeaderContaClick/HeaderNomeClick/HeaderCpfClick - Header1.Click de cada
1539:     * coluna da grade (Column1/2/3.Header1 no legado) - reordena a grade.
1540:     *===========================================================================
1541:     PROCEDURE HeaderContaClick()
1542:         THIS.OrdenarGradeSelecao(1)
1543:     ENDPROC
1544: 
1545:     PROCEDURE HeaderNomeClick()
1546:         THIS.OrdenarGradeSelecao(2)
1547:     ENDPROC
1548: 
1549:     PROCEDURE HeaderCpfClick()
1550:         THIS.OrdenarGradeSelecao(3)
1551:     ENDPROC
1552: 
1553:     *===========================================================================
1554:     * GradeSelecaoKeyPress - Column.Text1.KeyPress das 3 colunas da grade.
1555:     * Tab (nKeyCode=9) manda o foco para txt_4c_Cpf, igual ao legado.
1556:     *===========================================================================
1557:     PROCEDURE GradeSelecaoKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1558:         IF par_nKeyCode = 9
1559:             THIS.pgf_4c_Paginas.Page2.txt_4c_Cpf.SetFocus()
1560:         ENDIF
1561:     ENDPROC
1562: 
1563:     *===========================================================================
1564:     * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
1565:     *===========================================================================
1566:     PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
1567:         TRY
1568:             WITH par_oGrid
1569:                 .FontName = "Tahoma"
1570:                 .FontSize = 8
1571:             ENDWITH
1572:         CATCH TO loException
1573:             MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
1574:                 "FormSigMdMll.FormatarGridLista")
1575:         ENDTRY
1576:     ENDPROC
1577: 
1578:     *===========================================================================
1579:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
1580:     * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
1581:     *===========================================================================
1582:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1583:         LOCAL loc_nI, loc_oObjeto, loc_nP, loc_cNome
1584: 
1585:         FOR loc_nI = 1 TO par_oContainer.ControlCount
1586:             loc_oObjeto = par_oContainer.Controls(loc_nI)
1587: 
1588:             IF VARTYPE(loc_oObjeto) = "O"
1589:                 loc_cNome = UPPER(loc_oObjeto.Name)
1590: 
1591:                 *-- Campos que o legado mantem ocultos por padrao:
1592:                 *-- Say2/Get_descs (lbl_4c_Label2/txt_4c_Descricao) so aparecem
1593:                 *-- no modo "PROCURAR"; shpLimpaSelecao/btnLimpaSelecao/
1594:                 *-- btnExcluiConta (shp_4c_ShpLimpaSelecao/cmd_4c_BtnLimpaSelecao/
1595:                 *-- cmd_4c_BtnExcluiConta) so aparecem em INCLUIR/ALTERAR
1596:                 *-- (Grupo_op.Click no legado). Nao forcar Visible=.T. aqui.
1597:                 IF INLIST(loc_cNome, "LBL_4C_LABEL2", "TXT_4C_DESCRICAO", ;
1598:                         "SHP_4C_SHPLIMPASELECAO", "CMD_4C_BTNLIMPASELECAO", "CMD_4C_BTNEXCLUICONTA")
1599:                     LOOP
1600:                 ENDIF
1601: 
1602:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
1603:                     loc_oObjeto.Visible = .T.
1604:                 ENDIF
1605: 
1606:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
1607:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
1608:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
1609:                     ENDFOR
1610:                 ENDIF
1611: 
1612:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
1613:                     THIS.TornarControlesVisiveis(loc_oObjeto)
1614:                 ENDIF
1615:             ENDIF
1616:         ENDFOR
1617:     ENDPROC
1618: 
1619:     *===========================================================================
1620:     * Destroy - Libera cursores abertos pelo form
1621:     *===========================================================================
1622:     PROCEDURE Destroy()
1623:         IF USED("cursor_4c_Dados")
1624:             USE IN cursor_4c_Dados
1625:         ENDIF
1626:         IF USED("cursor_4c_Selecao")
1627:             USE IN cursor_4c_Selecao
1628:         ENDIF
1629:         IF USED("cursor_4c_BuscaCliente")
1630:             USE IN cursor_4c_BuscaCliente
1631:         ENDIF
1632: 
1633:         DODEFAULT()
1634:     ENDPROC
1635: 
1636: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigMdMllBO.prg):
*====================================================================
* SigMdMllBO.prg
*
* Business Object para Selecao Manual de Mailing
* Tabela: SigMlItn (cabecalho/criterios da selecao de mailing)
* Herda de: BusinessBase
*
* NOTA: A tabela SigMlItn tem ~90 colunas NOT NULL que nao sao
* expostas na tela deste form (sao criterios de selecao automatica
* de outro fluxo). O legado grava o registro INTEIRO via AddCursor
* (SELECT * + Update do cursor), entao essas colunas sempre foram
* persistidas com os valores BLANK do APPEND BLANK. Inserir() replica
* isso explicitamente (regra CLAUDE.md #22), senao o INSERT inteiro
* eh rejeitado pelo SQL Server (coluna NOT NULL sem valor).
*====================================================================

DEFINE CLASS SigMdMllBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigMlItn)
    this_cCodigo             = ""    && codigos char(10) - PK
    this_cDescricao          = ""    && descs char(30)
    this_lAtivo              = .F.   && ativos bit
    this_cUsuarioInsercao    = ""    && usuins char(10)
    this_dDataInsercao       = {}    && datins datetime
    this_cUsuarioAlteracao   = ""    && usualts char(10)
    this_dDataAlteracao      = {}    && datalts datetime
    this_dUltimaAtualizacao  = {}    && ults datetime
    this_dDataEntrada        = {}    && dtents datetime
    this_cUnificado          = ""    && unificas text
    this_cEspelho            = ""    && espelhos char(8)
    this_nNumeroRegistros    = 0     && nregis numeric(8,0)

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
            MostrarErro(loException, "SigMdMllBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCodigo)
    ENDPROC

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
                THIS.this_cCodigo            = TratarNulo(codigos, "")
                THIS.this_cDescricao         = TratarNulo(descs,   "")
                THIS.this_lAtivo             = ConverterParaLogico(ativos)
                THIS.this_cUsuarioInsercao   = TratarNulo(usuins,  "")
                THIS.this_dDataInsercao      = TratarNulo(datins,  {})
                THIS.this_cUsuarioAlteracao  = TratarNulo(usualts, "")
                THIS.this_dDataAlteracao     = TratarNulo(datalts, {})
                THIS.this_dUltimaAtualizacao = TratarNulo(ults,    {})
                THIS.this_dDataEntrada       = TratarNulo(dtents,  {})
                THIS.this_cUnificado         = TratarNulo(unificas, "")
                THIS.this_cEspelho           = TratarNulo(espelhos, "")
                THIS.this_nNumeroRegistros   = TratarNulo(nregis,   0)
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigMdMllBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigMlItn
    *
    * Cobre TODA coluna NOT NULL da tabela (regra #22): as colunas sem
    * property no BO sao criterios de selecao automatica que este form
    * nao expoe - recebem o mesmo valor BLANK que o legado gravava via
    * AddCursor/Append Blank. cidchaves (NOT NULL, nao-PK) recebe
    * fUniqueIds() porque o legado usa esse padrao para colunas-chave
    * Fortyus sem valor de tela (nunca string vazia, senao colide).
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigMlItn (
                    codigos, descs, ativos, usuins, datins, usualts, datalts, ults, dtents, unificas,
                    espelhos, nregis, anivfs, anivis, cadas, cemps, cepfs, cepis, cidades, ckanis,
                    ckcads, ckceps, ckcids, ckemps, ckests, ckfnoms, cknomes, ckprofs, ckrsocs, cksexs,
                    ckults, demps, destis, ests, faixafs, faixais, nomes, opsexs, optceps, optnrs,
                    optults, profs, rsocs, ckclass, cksituas, classifis, classifss, situas, ckregis, cksitua,
                    opsitua, regifs, regiis, situa, linhas, ckcivils, opanis, ckdtents, cklinhas, tabufs,
                    opcivis, bairs, ckbairs, estados, ckvends, vends, cidchaves, ckidade, idadefs, idadeis,
                    opidade, cparents, ckdtatus, opendes, cktlmk, optlmk, ckncomp, ckultcom, ckpais, paises,
                    ckmov, dopes, endigual, valosf, valosi, ckconjuge, conjuge, ckpubls, cksegs, fpubls,
                    codsegs
                )
                VALUES (
                    <<EscaparSQL(THIS.this_cCodigo)>>, <<EscaparSQL(THIS.this_cDescricao)>>, <<IIF(THIS.this_lAtivo, 1, 0)>>, <<EscaparSQL(THIS.this_cUsuarioInsercao)>>, <<FormatarDataSQL(THIS.this_dDataInsercao)>>, <<EscaparSQL(THIS.this_cUsuarioAlteracao)>>, <<FormatarDataSQL(THIS.this_dDataAlteracao)>>, <<FormatarDataSQL(THIS.this_dUltimaAtualizacao)>>, <<FormatarDataSQL(THIS.this_dDataEntrada)>>, <<IIF(EMPTY(THIS.this_cUnificado), "NULL", EscaparSQL(THIS.this_cUnificado))>>,
                    <<EscaparSQL(THIS.this_cEspelho)>>, <<FormatarNumeroSQL(THIS.this_nNumeroRegistros, 0)>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0,
                    0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                    0, <<EscaparSQL("")>>, 0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, 0,
                    0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, 0,
                    0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, 0, 0, <<EscaparSQL("")>>,
                    0, <<EscaparSQL("")>>, 0, <<EscaparSQL("")>>, 0, <<EscaparSQL("")>>, <<EscaparSQL(fUniqueIds())>>, 0, 0, 0,
                    0, <<EscaparSQL("")>>, 0, 0, 0, 0, 0, 0, 0, <<EscaparSQL("")>>,
                    0, <<EscaparSQL("")>>, 0, <<FormatarNumeroSQL(0, 2)>>, <<FormatarNumeroSQL(0, 2)>>, 0, <<EscaparSQL("")>>, 0, 0, <<EscaparSQL("")>>,
                    <<EscaparSQL("")>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir sele" + CHR(231) + CHR(227) + "o de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigMdMllBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigMlItn
    *
    * Atualiza apenas as colunas editaveis por este form (as mesmas que
    * tem property no BO). codigos (PK), usuins e datins sao definidos
    * so na insercao e nunca retocados no Update, igual ao legado
    * (Replace UsuAlts/DatAlts no Click do Grupo_op; Replace NRegis em
    * mAtivapagina1).
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigMlItn
                SET descs    = <<EscaparSQL(THIS.this_cDescricao)>>,
                    ativos   = <<IIF(THIS.this_lAtivo, 1, 0)>>,
                    usualts  = <<EscaparSQL(THIS.this_cUsuarioAlteracao)>>,
                    datalts  = <<FormatarDataSQL(THIS.this_dDataAlteracao)>>,
                    ults     = <<FormatarDataSQL(THIS.this_dUltimaAtualizacao)>>,
                    dtents   = <<FormatarDataSQL(THIS.this_dDataEntrada)>>,
                    unificas = <<IIF(EMPTY(THIS.this_cUnificado), "NULL", EscaparSQL(THIS.this_cUnificado))>>,
                    espelhos = <<EscaparSQL(THIS.this_cEspelho)>>,
                    nregis   = <<FormatarNumeroSQL(THIS.this_nNumeroRegistros, 0)>>
                WHERE codigos = <<EscaparSQL(THIS.this_cCodigo)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar sele" + CHR(231) + CHR(227) + "o de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigMdMllBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui o criterio de mailing (SigMlItn) e os
    * clientes ja selecionados para ele (SigMlCab). Legado: Grupo_Salva.
    * Salva.Click fazia "Delete From SigMlCab Where Codigos = ?pCod"
    * quando ThisForm.Excluiu, e a classe base do Grupo_op.Click excluia
    * o registro de crSigMlItn via TableUpdate - aqui os dois DELETEs sao
    * explicitos, na mesma ordem (filho antes do pai).
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigMlCab WHERE codigos = " + EscaparSQL(THIS.this_cCodigo)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                loc_cSQL = "DELETE FROM SigMlItn WHERE codigos = " + EscaparSQL(THIS.this_cCodigo)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("DELETE")
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao excluir sele" + CHR(231) + CHR(227) + "o de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ELSE
                MostrarErro("Erro ao excluir clientes da sele" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "SigMdMllBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

