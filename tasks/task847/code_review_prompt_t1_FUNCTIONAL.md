# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (4)
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarEmps' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarEmpsValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDEmps' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDEmpsValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarOperRets' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarOperRetsValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarOperEnts' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarOperEntsValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.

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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigIdIsr.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1772 linhas total):

*-- Linhas 25 a 152:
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
43:             THIS.this_oBusinessObject = CREATEOBJECT("SigIdIsrBO")
44: 
45:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
46:                 MostrarErro("Erro ao criar SigIdIsrBO" + CHR(13) + ;
47:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
48:                     "FormSigIdIsr.InicializarForm")
49:             ELSE
50:                 THIS.ConfigurarPageFrame()
51:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
52:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
53:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
54:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
55:                 THIS.pgf_4c_Paginas.Visible = .T.
56:                 THIS.pgf_4c_Paginas.ActivePage = 1
57:                 THIS.this_cModoAtual = "LISTA"
58:                 THIS.AjustarBotoesPorModo()
59: 
60:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
61:                     THIS.CarregarLista()
62:                 ENDIF
63: 
64:                 loc_lSucesso = .T.
65:             ENDIF
66: 
67:         CATCH TO loException
68:             MostrarErro("Erro ao inicializar FormSigIdIsr:" + CHR(13) + ;
69:                 loException.Message + CHR(13) + ;
70:                 "Linha: " + TRANSFORM(loException.LineNo), ;
71:                 "FormSigIdIsr.InicializarForm")
72:         ENDTRY
73: 
74:         RETURN loc_lSucesso
75:     ENDPROC
76: 
77:     *===========================================================================
78:     * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
79:     * Top=-29 para esconder abas; controles compensam +29 no Top
80:     *===========================================================================
81:     PROTECTED PROCEDURE ConfigurarPageFrame()
82:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
83: 
84:         WITH THIS.pgf_4c_Paginas
85:             .PageCount = 2
86:             .Top       = -29
87:             .Left      = 0
88:             .Width     = THIS.Width
89:             .Height    = THIS.Height + 29
90:             .Tabs      = .F.
91:             .Visible   = .T.
92: 
93:             .Page1.Caption   = "Lista"
94:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
95:             .Page1.BackColor = RGB(255, 255, 255)
96: 
97:             .Page2.Caption   = "Dados"
98:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
99:             .Page2.BackColor = RGB(255, 255, 255)
100:         ENDWITH
101: 
102:         THIS.ConfigurarPaginaLista()
103:         THIS.ConfigurarPaginaDados()
104:     ENDPROC
105: 
106:     *===========================================================================
107:     * ConfigurarPaginaLista - Estrutura base de Page1 (Lista)
108:     * Fase 3: apenas cabecalho + container de botoes (vazio)
109:     * Fase 4: Grid de listagem + botoes CRUD (cmd_4c_Incluir/Alterar/etc) +
110:     *         cnt_4c_Saida/cmd_4c_Encerrar
111:     *===========================================================================
112:     PROTECTED PROCEDURE ConfigurarPaginaLista()
113:         LOCAL loc_oPagina
114:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
115: 
116:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
117: 
118:         *-- Container Cabecalho (cntSombra no legado) - faixa cinza do titulo
119:         *-- Regra #11 CLAUDE.md: Top=29, Left=0, Width=THIS.Width, Height=80
120:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
121:         WITH loc_oPagina.cnt_4c_Cabecalho
122:             .Top         = 29
123:             .Left        = 0
124:             .Width       = THIS.Width
125:             .Height      = 80
126:             .BackColor   = RGB(100, 100, 100)
127:             .BorderWidth = 0
128:             .Visible     = .T.
129:         ENDWITH
130: 
131:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
132:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
133:             .Caption   = THIS.Caption
134:             .Top       = 15
135:             .Left      = 10
136:             .Width     = THIS.Width - 20
137:             .Height    = 40
138:             .FontName  = "Tahoma"
139:             .FontSize  = 16
140:             .FontBold  = .T.
141:             .ForeColor = RGB(0, 0, 0)
142:             .BackStyle = 0
143:             .AutoSize  = .F.
144:             .Visible   = .T.
145:         ENDWITH
146: 
147:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
148:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
149:             .Caption   = THIS.Caption
150:             .Top       = 18
151:             .Left      = 10
152:             .Width     = THIS.Width - 20

*-- Linhas 196 a 416:
196:             .AutoSize        = .F.
197:             .Visible         = .T.
198:         ENDWITH
199:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
200: 
201:         *-- Botao Visualizar (Left=80)
202:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
203:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
204:             .Caption         = "Visualizar"
205:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
206:             .PicturePosition = 13
207:             .Top             = 5
208:             .Left            = 80
209:             .Width           = 75
210:             .Height          = 75
211:             .FontName        = "Tahoma"
212:             .FontBold        = .T.
213:             .FontItalic      = .T.
214:             .FontSize        = 8
215:             .ForeColor       = RGB(90, 90, 90)
216:             .BackColor       = RGB(255, 255, 255)
217:             .Themes          = .F.
218:             .SpecialEffect   = 0
219:             .MousePointer    = 15
220:             .WordWrap        = .T.
221:             .AutoSize        = .F.
222:             .Visible         = .T.
223:         ENDWITH
224:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
225: 
226:         *-- Botao Alterar (Left=155)
227:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
228:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
229:             .Caption         = "Alterar"
230:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
231:             .PicturePosition = 13
232:             .Top             = 5
233:             .Left            = 155
234:             .Width           = 75
235:             .Height          = 75
236:             .FontName        = "Tahoma"
237:             .FontBold        = .T.
238:             .FontItalic      = .T.
239:             .FontSize        = 8
240:             .ForeColor       = RGB(90, 90, 90)
241:             .BackColor       = RGB(255, 255, 255)
242:             .Themes          = .F.
243:             .SpecialEffect   = 0
244:             .MousePointer    = 15
245:             .WordWrap        = .T.
246:             .AutoSize        = .F.
247:             .Visible         = .T.
248:         ENDWITH
249:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
250: 
251:         *-- Botao Excluir (Left=230)
252:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
253:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
254:             .Caption         = "Excluir"
255:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
256:             .PicturePosition = 13
257:             .Top             = 5
258:             .Left            = 230
259:             .Width           = 75
260:             .Height          = 75
261:             .FontName        = "Tahoma"
262:             .FontBold        = .T.
263:             .FontItalic      = .T.
264:             .FontSize        = 8
265:             .ForeColor       = RGB(90, 90, 90)
266:             .BackColor       = RGB(255, 255, 255)
267:             .Themes          = .F.
268:             .SpecialEffect   = 0
269:             .MousePointer    = 15
270:             .WordWrap        = .T.
271:             .AutoSize        = .F.
272:             .Visible         = .T.
273:         ENDWITH
274:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
275: 
276:         *-- Botao Buscar (Left=305)
277:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
278:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
279:             .Caption         = "Buscar"
280:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
281:             .PicturePosition = 13
282:             .Top             = 5
283:             .Left            = 305
284:             .Width           = 75
285:             .Height          = 75
286:             .FontName        = "Tahoma"
287:             .FontBold        = .T.
288:             .FontItalic      = .T.
289:             .FontSize        = 8
290:             .ForeColor       = RGB(90, 90, 90)
291:             .BackColor       = RGB(255, 255, 255)
292:             .Themes          = .F.
293:             .SpecialEffect   = 0
294:             .MousePointer    = 15
295:             .WordWrap        = .T.
296:             .AutoSize        = .F.
297:             .Visible         = .T.
298:         ENDWITH
299:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
300: 
301:         *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10, prevalece sobre o legado)
302:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
303:         WITH loc_oPagina.cnt_4c_Saida
304:             .Top         = 29
305:             .Left        = 917
306:             .Width       = 90
307:             .Height      = 85
308:             .BackStyle   = 0
309:             .BorderWidth = 0
310:             .Visible     = .T.
311:         ENDWITH
312: 
313:         *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
314:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
315:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
316:             .Caption         = "Encerrar"
317:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
318:             .PicturePosition = 13
319:             .Top             = 5
320:             .Left            = 5
321:             .Width           = 75
322:             .Height          = 75
323:             .FontName        = "Tahoma"
324:             .FontBold        = .T.
325:             .FontItalic      = .T.
326:             .FontSize        = 8
327:             .ForeColor       = RGB(90, 90, 90)
328:             .BackColor       = RGB(255, 255, 255)
329:             .Themes          = .F.
330:             .SpecialEffect   = 0
331:             .MousePointer    = 15
332:             .WordWrap        = .T.
333:             .AutoSize        = .F.
334:             .Visible         = .T.
335:         ENDWITH
336:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
337: 
338:         *-- Grid de listagem de series de RPS (colunas do pColuna do Init legado - regra #35b)
339:         *-- Emps(31,"Emp") Tipos(45,"Tipo") Series(45,"Serie") Descs(220,"Descricao")
340:         *-- OperRets(150,"Operacao de Retorno") OperEnts(150,"Operacao de Entrada")
341:         *-- Canonico framework: Top=117, Left=26, Width=880, Height=498
342:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
343:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
344:         loc_oPagina.grd_4c_Lista.ColumnCount = 6
345:         WITH loc_oPagina.grd_4c_Lista
346:             .Top                = 117
347:             .Left               = 26
348:             .Width              = 880
349:             .Height             = 498
350:             .FontName           = "Verdana"
351:             .FontSize           = 8
352:             .ForeColor          = RGB(90, 90, 90)
353:             .BackColor          = RGB(255, 255, 255)
354:             .GridLineColor      = RGB(238, 238, 238)
355:             .HighlightBackColor = RGB(255, 255, 255)
356:             .HighlightForeColor = RGB(15, 41, 104)
357:             .HighlightStyle     = 2
358:             .DeleteMark         = .F.
359:             .RecordMark         = .F.
360:             .RowHeight          = 16
361:             .ScrollBars         = 2
362:             .GridLines          = 3
363:             .Visible            = .T.
364:         ENDWITH
365:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
366: 
367:         THIS.TornarControlesVisiveis(loc_oPagina)
368:     ENDPROC
369: 
370:     *===========================================================================
371:     * ConfigurarPaginaDados - Estrutura base de Page2 (Dados)
372:     * Fase 3: apenas cabecalho + container de botoes de acao (vazio)
373:     * Fase 5-6: TextBoxes/Labels dos campos (Emps, Tipos, Series, Descs,
374:     *           ProxRps, OperRets, OperEnts) + lookups
375:     *===========================================================================
376:     PROTECTED PROCEDURE ConfigurarPaginaDados()
377:         LOCAL loc_oPagina
378:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
379: 
380:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
381: 
382:         *-- Cabecalho cinza (identico ao da pagina Lista) - CLAUDE.md regra #11
383:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
384:         WITH loc_oPagina.cnt_4c_Cabecalho
385:             .Top         = 29
386:             .Left        = 0
387:             .Width       = THIS.Width
388:             .Height      = 80
389:             .BackColor   = RGB(100, 100, 100)
390:             .BorderWidth = 0
391:             .Visible     = .T.
392: 
393:             .AddObject("lbl_4c_Sombra", "Label")
394:             WITH .lbl_4c_Sombra
395:                 .Caption   = THIS.Caption
396:                 .Top       = 15
397:                 .Left      = 10
398:                 .Width     = THIS.Width
399:                 .Height    = 40
400:                 .FontName  = "Tahoma"
401:                 .FontSize  = 16
402:                 .FontBold  = .T.
403:                 .ForeColor = RGB(0, 0, 0)
404:                 .BackStyle = 0
405:                 .AutoSize  = .F.
406:                 .Visible   = .T.
407:             ENDWITH
408: 
409:             .AddObject("lbl_4c_Titulo", "Label")
410:             WITH .lbl_4c_Titulo
411:                 .Caption   = THIS.Caption
412:                 .Top       = 18
413:                 .Left      = 10
414:                 .Width     = THIS.Width
415:                 .Height    = 46
416:                 .FontName  = "Tahoma"

*-- Linhas 459 a 526:
459:             .MousePointer    = 15
460:             .Visible         = .T.
461:         ENDWITH
462:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
463: 
464:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
465:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
466:             .Caption         = "Encerrar"
467:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
468:             .PicturePosition = 13
469:             .Top             = 5
470:             .Left            = 80
471:             .Width           = 75
472:             .Height          = 75
473:             .BackColor       = RGB(255, 255, 255)
474:             .ForeColor       = RGB(90, 90, 90)
475:             .FontName        = "Tahoma"
476:             .FontBold        = .T.
477:             .FontItalic      = .T.
478:             .FontSize        = 8
479:             .Themes          = .F.
480:             .SpecialEffect   = 0
481:             .WordWrap        = .T.
482:             .AutoSize        = .F.
483:             .MousePointer    = 15
484:             .Visible         = .T.
485:         ENDWITH
486:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
487: 
488:         *----------------------------------------------------------------------
489:         * CAMPO 1: Empresa (Emps) - Label1.top=149+29=178, left=259, width=50
490:         *   getTipos (campo 2) vem antes do Label2 no layout original (TabIndex)
491:         *----------------------------------------------------------------------
492:         loc_oPagina.AddObject("lbl_4c_Label1", "Label")
493:         WITH loc_oPagina.lbl_4c_Label1
494:             .Caption   = "Empresa :"
495:             .Top       = 178
496:             .Left      = 259
497:             .Width     = 50
498:             .Height    = 15
499:             .FontName  = "Tahoma"
500:             .FontSize  = 8
501:             .FontBold  = .F.
502:             .ForeColor = RGB(90, 90, 90)
503:             .BackStyle = 0
504:             .AutoSize  = .F.
505:             .Alignment = 0
506:             .Visible   = .T.
507:         ENDWITH
508: 
509:         *----------------------------------------------------------------------
510:         * CAMPO 2: Tipo (Tipos) - Label2.top=175+29=204, getTipos.top=171+29=200
511:         *   MaxLength=5 (char(5) no schema.sql), Format="K!" transcrito do dump
512:         *----------------------------------------------------------------------
513:         loc_oPagina.AddObject("lbl_4c_Label2", "Label")
514:         WITH loc_oPagina.lbl_4c_Label2
515:             .Caption   = "Tipo :"
516:             .Top       = 204
517:             .Left      = 280
518:             .Width     = 29
519:             .Height    = 15
520:             .FontName  = "Tahoma"
521:             .FontSize  = 8
522:             .FontBold  = .F.
523:             .ForeColor = RGB(90, 90, 90)
524:             .BackStyle = 0
525:             .AutoSize  = .F.
526:             .Alignment = 0

*-- Linhas 649 a 738:
649: 
650:         *----------------------------------------------------------------------
651:         * CAMPO 6: Empresa (getEmps) - Top=145+29=174, Left=313, Width=31, Height=23
652:         *   Nao bindado a FormBuscaAuxiliar classico: fAcessoEmpresa(Usuar,'C',...)
653:         *   do legado eh MODO LOOKUP (5 args) - substituido por SigCdEmp.Cemps/Razas
654:         *   (feedback_facessoempresa_nao_portada). MaxLength=3 (emps char(3)).
655:         *----------------------------------------------------------------------
656:         loc_oPagina.AddObject("txt_4c_Emps", "TextBox")
657:         WITH loc_oPagina.txt_4c_Emps
658:             .Value         = ""
659:             .Top           = 174
660:             .Left          = 313
661:             .Width         = 31
662:             .Height        = 23
663:             .FontName      = "Tahoma"
664:             .FontSize      = 8
665:             .MaxLength     = 3
666:             .BackColor     = RGB(255, 255, 255)
667:             .ForeColor     = RGB(0, 0, 0)
668:             .BorderStyle   = 1
669:             .SpecialEffect = 1
670:             .Visible       = .T.
671:         ENDWITH
672:         BINDEVENT(loc_oPagina.txt_4c_Emps, "LostFocus", THIS, "ValidarEmps")
673:         BINDEVENT(loc_oPagina.txt_4c_Emps, "DblClick", THIS, "AbrirBuscaEmpresa")
674: 
675:         *----------------------------------------------------------------------
676:         * CAMPO 7: Descricao da Empresa (getDEmps) - Top=174, Left=347, Width=290
677:         *   ControlSource="" no legado - nao persiste em SigCdSrp, eh auxiliar de
678:         *   UI (Razas de SigCdEmp). When legado: Empty(getEmps.Value) - so
679:         *   editavel quando o codigo esta vazio (entrada alternativa pela
680:         *   descricao) - replicado via AtualizarEstadoDEmps/ReadOnly.
681:         *----------------------------------------------------------------------
682:         loc_oPagina.AddObject("txt_4c_DEmps", "TextBox")
683:         WITH loc_oPagina.txt_4c_DEmps
684:             .Value         = ""
685:             .Top           = 174
686:             .Left          = 347
687:             .Width         = 290
688:             .Height        = 23
689:             .FontName      = "Tahoma"
690:             .FontSize      = 8
691:             .BackColor     = RGB(255, 255, 255)
692:             .ForeColor     = RGB(0, 0, 0)
693:             .BorderStyle   = 1
694:             .SpecialEffect = 1
695:             .Visible       = .T.
696:         ENDWITH
697:         BINDEVENT(loc_oPagina.txt_4c_DEmps, "LostFocus", THIS, "ValidarDEmps")
698:         BINDEVENT(loc_oPagina.txt_4c_DEmps, "DblClick", THIS, "AbrirBuscaDesEmpresa")
699: 
700:         THIS.AtualizarEstadoDEmps()
701: 
702:         *----------------------------------------------------------------------
703:         * CAMPO 8: Descricao (getDescs) - Label4.top=256 (ja criado). Top=252,
704:         *   Left=313, Width=290, MaxLength=40 (descs char(40)), Format="K!"
705:         *----------------------------------------------------------------------
706:         loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
707:         WITH loc_oPagina.txt_4c_Descricao
708:             .Value         = ""
709:             .Top           = 252
710:             .Left          = 313
711:             .Width         = 290
712:             .Height        = 23
713:             .FontName      = "Tahoma"
714:             .FontSize      = 8
715:             .MaxLength     = 40
716:             .Format        = "K!"
717:             .BackColor     = RGB(255, 255, 255)
718:             .ForeColor     = RGB(0, 0, 0)
719:             .BorderStyle   = 1
720:             .SpecialEffect = 1
721:             .Visible       = .T.
722:         ENDWITH
723: 
724:         *----------------------------------------------------------------------
725:         * CAMPO 9: Operacao de Retorno (Label6.top=279+29=308, getOperRets.top=304)
726:         *   fAcessoMovmto(Usuar, This.Value, This) do legado - substituido por
727:         *   SigCdOpe.Dopes (single-column: Dopes eh PK e descricao ao mesmo
728:         *   tempo - feedback_sigcdope_single_column). MaxLength=20, Format="K!"
729:         *----------------------------------------------------------------------
730:         loc_oPagina.AddObject("lbl_4c_Label6", "Label")
731:         WITH loc_oPagina.lbl_4c_Label6
732:             .Caption   = "Opera" + CHR(231) + CHR(227) + "o de Retorno :"
733:             .Top       = 308
734:             .Left      = 196
735:             .Width     = 113
736:             .Height    = 15
737:             .FontName  = "Tahoma"
738:             .FontSize  = 8

*-- Linhas 761 a 1363:
761:             .SpecialEffect = 1
762:             .Visible       = .T.
763:         ENDWITH
764:         BINDEVENT(loc_oPagina.txt_4c_OperRets, "LostFocus", THIS, "ValidarOperRets")
765:         BINDEVENT(loc_oPagina.txt_4c_OperRets, "DblClick", THIS, "AbrirBuscaOperRets")
766: 
767:         *----------------------------------------------------------------------
768:         * CAMPO 10: Operacao de Entrada (Label7.top=305+29=334, getOperEnts.top=330)
769:         *   fAcessoMovmto(Usuar, This.Value, This) - mesma substituicao acima
770:         *----------------------------------------------------------------------
771:         loc_oPagina.AddObject("lbl_4c_Label7", "Label")
772:         WITH loc_oPagina.lbl_4c_Label7
773:             .Caption   = "Opera" + CHR(231) + CHR(227) + "o de Entrada :"
774:             .Top       = 334
775:             .Left      = 197
776:             .Width     = 112
777:             .Height    = 15
778:             .FontName  = "Tahoma"
779:             .FontSize  = 8
780:             .FontBold  = .F.
781:             .ForeColor = RGB(90, 90, 90)
782:             .BackStyle = 0
783:             .AutoSize  = .F.
784:             .Alignment = 0
785:             .Visible   = .T.
786:         ENDWITH
787: 
788:         loc_oPagina.AddObject("txt_4c_OperEnts", "TextBox")
789:         WITH loc_oPagina.txt_4c_OperEnts
790:             .Value         = ""
791:             .Top           = 330
792:             .Left          = 313
793:             .Width         = 150
794:             .Height        = 23
795:             .FontName      = "Tahoma"
796:             .FontSize      = 8
797:             .MaxLength     = 20
798:             .Format        = "K!"
799:             .BackColor     = RGB(255, 255, 255)
800:             .ForeColor     = RGB(0, 0, 0)
801:             .BorderStyle   = 1
802:             .SpecialEffect = 1
803:             .Visible       = .T.
804:         ENDWITH
805:         BINDEVENT(loc_oPagina.txt_4c_OperEnts, "LostFocus", THIS, "ValidarOperEnts")
806:         BINDEVENT(loc_oPagina.txt_4c_OperEnts, "DblClick", THIS, "AbrirBuscaOperEnts")
807: 
808:         *----------------------------------------------------------------------
809:         * Label8 - "(Servico Tomado)" - anotacao ao lado de OperEnts (Top=334)
810:         *----------------------------------------------------------------------
811:         loc_oPagina.AddObject("lbl_4c_Label8", "Label")
812:         WITH loc_oPagina.lbl_4c_Label8
813:             .Caption   = "(Servi" + CHR(231) + CHR(227) + "o Tomado)"
814:             .Top       = 334
815:             .Left      = 466
816:             .Width     = 86
817:             .Height    = 15
818:             .FontName  = "Tahoma"
819:             .FontSize  = 8
820:             .FontBold  = .F.
821:             .ForeColor = RGB(90, 90, 90)
822:             .BackStyle = 0
823:             .AutoSize  = .F.
824:             .Alignment = 0
825:             .Visible   = .T.
826:         ENDWITH
827: 
828:         THIS.TornarControlesVisiveis(loc_oPagina)
829:     ENDPROC
830: 
831:     *===========================================================================
832:     * AtualizarEstadoDEmps - Simula getDEmps.When do legado.
833:     *   getDEmps.When: Return Empty(ThisForm.Pagina.Dados.getEmps.Value)
834:     *   Campo de descricao so e editavel quando o codigo da empresa esta vazio.
835:     *===========================================================================
836:     PROCEDURE AtualizarEstadoDEmps()
837:         LOCAL loc_oPg
838:         TRY
839:             loc_oPg = THIS.pgf_4c_Paginas.Page2
840:             loc_oPg.txt_4c_DEmps.ReadOnly = !EMPTY(ALLTRIM(loc_oPg.txt_4c_Emps.Value))
841:         CATCH TO loException
842:             MsgErro(loException.Message, "Erro")
843:         ENDTRY
844:     ENDPROC
845: 
846:     *===========================================================================
847:     * ConexaoAtiva - .T. quando gnConnHandle serve para SQLEXEC.
848:     * SQLEXEC com handle INVALIDO nao devolve -1: dispara EXCECAO. Como os
849:     * Validar* abaixo sao handlers de LostFocus (BINDEVENT), a excecao escapa
850:     * do handler e o usuario ve um Program Error cru so por mudar de campo -
851:     * ou a tela fecha, se o Show() estiver dentro de um TRY (regra #29).
852:     * Sem conexao nao se valida nada: o digitado FICA como esta (regra #50).
853:     *===========================================================================
854:     PROTECTED PROCEDURE ConexaoAtiva()
855:         RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
856:     ENDPROC
857: 
858:     *===========================================================================
859:     * LOOKUP - EMPRESA pelo codigo (SigCdEmp.Cemps)
860:     * Equivalente a getEmps.Valid: fAcessoEmpresa(Usuar,'C',...) do legado
861:     * fAcessoEmpresa NAO foi portada (feedback_facessoempresa_nao_portada) -
862:     * substituido por SQL exato + FormBuscaAuxiliar sobre SigCdEmp.
863:     *===========================================================================
864:     PROCEDURE AbrirBuscaEmpresa()
865:         LOCAL loc_cValor, loc_oBusca, loc_oPg
866:         loc_oPg    = THIS.pgf_4c_Paginas.Page2
867:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_Emps.Value)
868:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
869:             "SigCdEmp", "cursor_4c_BuscaEmp", "Cemps", loc_cValor, ;
870:             "Sele" + CHR(231) + CHR(227) + "o de Empresa", ;
871:             .F., .T., "")
872:         IF VARTYPE(loc_oBusca) = "O"
873:             IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
874:                 loc_oPg.txt_4c_Emps.Value  = ALLTRIM(cursor_4c_BuscaEmp.Cemps)
875:                 loc_oPg.txt_4c_DEmps.Value = ALLTRIM(cursor_4c_BuscaEmp.Razas)
876:             ELSE
877:                 IF !loc_oBusca.this_lAchouRegistro
878:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
879:                     loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
880:                     loc_oBusca.Show()
881:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmp")
882:                         loc_oPg.txt_4c_Emps.Value  = ALLTRIM(cursor_4c_BuscaEmp.Cemps)
883:                         loc_oPg.txt_4c_DEmps.Value = ALLTRIM(cursor_4c_BuscaEmp.Razas)
884:                     ENDIF
885:                 ENDIF
886:             ENDIF
887:             loc_oBusca.Release()
888:         ENDIF
889:         IF USED("cursor_4c_BuscaEmp")
890:             USE IN cursor_4c_BuscaEmp
891:         ENDIF
892:         THIS.AtualizarEstadoDEmps()
893:     ENDPROC
894: 
895:     PROCEDURE ValidarEmps()
896:         LOCAL loc_cValor, loc_cSQL, loc_nResultado, loc_oPg
897:         loc_oPg    = THIS.pgf_4c_Paginas.Page2
898:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_Emps.Value)
899:         IF !THIS.ConexaoAtiva()
900:             RETURN
901:         ENDIF
902:         IF EMPTY(loc_cValor)
903:             loc_oPg.txt_4c_DEmps.Value = ""
904:             THIS.AtualizarEstadoDEmps()
905:         ELSE
906:             loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cValor)
907:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpVal")
908:             IF loc_nResultado > 0 AND USED("cursor_4c_EmpVal")
909:                 SELECT cursor_4c_EmpVal
910:                 IF !EOF()
911:                     loc_oPg.txt_4c_DEmps.Value = ALLTRIM(Razas)
912:                 ELSE
913:                     loc_oPg.txt_4c_DEmps.Value = ""
914:                     THIS.AbrirBuscaEmpresa()
915:                 ENDIF
916:             ELSE
917:                 loc_oPg.txt_4c_DEmps.Value = ""
918:                 THIS.AbrirBuscaEmpresa()
919:             ENDIF
920:             IF USED("cursor_4c_EmpVal")
921:                 USE IN cursor_4c_EmpVal
922:             ENDIF
923:             THIS.AtualizarEstadoDEmps()
924:         ENDIF
925:     ENDPROC
926: 
927:     *===========================================================================
928:     * LOOKUP - EMPRESA pela descricao (SigCdEmp.Razas)
929:     * Equivalente a getDEmps.Valid: fAcessoEmpresa(Usuar,'D',...) do legado
930:     *===========================================================================
931:     PROCEDURE AbrirBuscaDesEmpresa()
932:         LOCAL loc_cValor, loc_oBusca, loc_oPg
933:         loc_oPg    = THIS.pgf_4c_Paginas.Page2
934:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_DEmps.Value)
935:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
936:             "SigCdEmp", "cursor_4c_BuscaEmpD", "Razas", loc_cValor, ;
937:             "Sele" + CHR(231) + CHR(227) + "o de Empresa", ;
938:             .F., .T., "")
939:         IF VARTYPE(loc_oBusca) = "O"
940:             IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
941:                 loc_oPg.txt_4c_DEmps.Value = ALLTRIM(cursor_4c_BuscaEmpD.Razas)
942:                 loc_oPg.txt_4c_Emps.Value  = ALLTRIM(cursor_4c_BuscaEmpD.Cemps)
943:             ELSE
944:                 IF !loc_oBusca.this_lAchouRegistro
945:                     loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
946:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
947:                     loc_oBusca.Show()
948:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpD")
949:                         loc_oPg.txt_4c_DEmps.Value = ALLTRIM(cursor_4c_BuscaEmpD.Razas)
950:                         loc_oPg.txt_4c_Emps.Value  = ALLTRIM(cursor_4c_BuscaEmpD.Cemps)
951:                     ENDIF
952:                 ENDIF
953:             ENDIF
954:             loc_oBusca.Release()
955:         ENDIF
956:         IF USED("cursor_4c_BuscaEmpD")
957:             USE IN cursor_4c_BuscaEmpD
958:         ENDIF
959:         THIS.AtualizarEstadoDEmps()
960:     ENDPROC
961: 
962:     PROCEDURE ValidarDEmps()
963:         LOCAL loc_cValor, loc_cSQL, loc_nResultado, loc_oPg
964:         loc_oPg    = THIS.pgf_4c_Paginas.Page2
965:         IF loc_oPg.txt_4c_DEmps.ReadOnly OR !THIS.ConexaoAtiva()
966:             RETURN
967:         ENDIF
968:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_DEmps.Value)
969:         IF EMPTY(loc_cValor)
970:             loc_oPg.txt_4c_Emps.Value = ""
971:             THIS.AtualizarEstadoDEmps()
972:         ELSE
973:             loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp WHERE Razas LIKE " + EscaparSQL(loc_cValor + "%")
974:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpDescVal")
975:             IF loc_nResultado > 0 AND USED("cursor_4c_EmpDescVal")
976:                 SELECT cursor_4c_EmpDescVal
977:                 IF !EOF()
978:                     loc_oPg.txt_4c_Emps.Value  = ALLTRIM(Cemps)
979:                     loc_oPg.txt_4c_DEmps.Value = ALLTRIM(Razas)
980:                 ELSE
981:                     THIS.AbrirBuscaDesEmpresa()
982:                 ENDIF
983:             ELSE
984:                 THIS.AbrirBuscaDesEmpresa()
985:             ENDIF
986:             IF USED("cursor_4c_EmpDescVal")
987:                 USE IN cursor_4c_EmpDescVal
988:             ENDIF
989:             THIS.AtualizarEstadoDEmps()
990:         ENDIF
991:     ENDPROC
992: 
993:     *===========================================================================
994:     * LOOKUP - OPERACAO DE RETORNO (SigCdOpe.Dopes - single-column)
995:     * Equivalente a getOperRets.Valid: fAcessoMovmto(Usuar, This.Value, This)
996:     * fAcessoMovmto NAO foi portada - substituido por SQL exato + FormBuscaAuxiliar
997:     *===========================================================================
998:     PROCEDURE AbrirBuscaOperRets()
999:         LOCAL loc_cValor, loc_oBusca, loc_oPg
1000:         loc_oPg    = THIS.pgf_4c_Paginas.Page2
1001:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_OperRets.Value)
1002:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1003:             "SigCdOpe", "cursor_4c_BuscaOpeR", "Dopes", loc_cValor, ;
1004:             "Sele" + CHR(231) + CHR(227) + "o de Opera" + CHR(231) + CHR(227) + "o", ;
1005:             .F., .T., "")
1006:         IF VARTYPE(loc_oBusca) = "O"
1007:             IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
1008:                 loc_oPg.txt_4c_OperRets.Value = ALLTRIM(cursor_4c_BuscaOpeR.Dopes)
1009:             ELSE
1010:                 IF !loc_oBusca.this_lAchouRegistro
1011:                     loc_oBusca.mAddColuna("Dopes", "", "Opera" + CHR(231) + CHR(227) + "o")
1012:                     loc_oBusca.Show()
1013:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOpeR")
1014:                         loc_oPg.txt_4c_OperRets.Value = ALLTRIM(cursor_4c_BuscaOpeR.Dopes)
1015:                     ENDIF
1016:                 ENDIF
1017:             ENDIF
1018:             loc_oBusca.Release()
1019:         ENDIF
1020:         IF USED("cursor_4c_BuscaOpeR")
1021:             USE IN cursor_4c_BuscaOpeR
1022:         ENDIF
1023:     ENDPROC
1024: 
1025:     PROCEDURE ValidarOperRets()
1026:         LOCAL loc_cValor, loc_cSQL, loc_nResultado, loc_oPg
1027:         loc_oPg    = THIS.pgf_4c_Paginas.Page2
1028:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_OperRets.Value)
1029:         IF EMPTY(loc_cValor) OR !THIS.ConexaoAtiva()
1030:             RETURN
1031:         ENDIF
1032:         loc_cSQL = "SELECT Dopes FROM SigCdOpe WHERE Dopes = " + EscaparSQL(loc_cValor)
1033:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpeRVal")
1034:         IF loc_nResultado > 0 AND USED("cursor_4c_OpeRVal")
1035:             SELECT cursor_4c_OpeRVal
1036:             IF EOF()
1037:                 loc_oPg.txt_4c_OperRets.Value = ""
1038:                 THIS.AbrirBuscaOperRets()
1039:             ENDIF
1040:         ELSE
1041:             loc_oPg.txt_4c_OperRets.Value = ""
1042:             THIS.AbrirBuscaOperRets()
1043:         ENDIF
1044:         IF USED("cursor_4c_OpeRVal")
1045:             USE IN cursor_4c_OpeRVal
1046:         ENDIF
1047:     ENDPROC
1048: 
1049:     *===========================================================================
1050:     * LOOKUP - OPERACAO DE ENTRADA (SigCdOpe.Dopes - single-column)
1051:     * Equivalente a getOperEnts.Valid: fAcessoMovmto(Usuar, This.Value, This)
1052:     *===========================================================================
1053:     PROCEDURE AbrirBuscaOperEnts()
1054:         LOCAL loc_cValor, loc_oBusca, loc_oPg
1055:         loc_oPg    = THIS.pgf_4c_Paginas.Page2
1056:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_OperEnts.Value)
1057:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1058:             "SigCdOpe", "cursor_4c_BuscaOpeE", "Dopes", loc_cValor, ;
1059:             "Sele" + CHR(231) + CHR(227) + "o de Opera" + CHR(231) + CHR(227) + "o", ;
1060:             .F., .T., "")
1061:         IF VARTYPE(loc_oBusca) = "O"
1062:             IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
1063:                 loc_oPg.txt_4c_OperEnts.Value = ALLTRIM(cursor_4c_BuscaOpeE.Dopes)
1064:             ELSE
1065:                 IF !loc_oBusca.this_lAchouRegistro
1066:                     loc_oBusca.mAddColuna("Dopes", "", "Opera" + CHR(231) + CHR(227) + "o")
1067:                     loc_oBusca.Show()
1068:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOpeE")
1069:                         loc_oPg.txt_4c_OperEnts.Value = ALLTRIM(cursor_4c_BuscaOpeE.Dopes)
1070:                     ENDIF
1071:                 ENDIF
1072:             ENDIF
1073:             loc_oBusca.Release()
1074:         ENDIF
1075:         IF USED("cursor_4c_BuscaOpeE")
1076:             USE IN cursor_4c_BuscaOpeE
1077:         ENDIF
1078:     ENDPROC
1079: 
1080:     PROCEDURE ValidarOperEnts()
1081:         LOCAL loc_cValor, loc_cSQL, loc_nResultado, loc_oPg
1082:         loc_oPg    = THIS.pgf_4c_Paginas.Page2
1083:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_OperEnts.Value)
1084:         IF EMPTY(loc_cValor) OR !THIS.ConexaoAtiva()
1085:             RETURN
1086:         ENDIF
1087:         loc_cSQL = "SELECT Dopes FROM SigCdOpe WHERE Dopes = " + EscaparSQL(loc_cValor)
1088:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpeEVal")
1089:         IF loc_nResultado > 0 AND USED("cursor_4c_OpeEVal")
1090:             SELECT cursor_4c_OpeEVal
1091:             IF EOF()
1092:                 loc_oPg.txt_4c_OperEnts.Value = ""
1093:                 THIS.AbrirBuscaOperEnts()
1094:             ENDIF
1095:         ELSE
1096:             loc_oPg.txt_4c_OperEnts.Value = ""
1097:             THIS.AbrirBuscaOperEnts()
1098:         ENDIF
1099:         IF USED("cursor_4c_OpeEVal")
1100:             USE IN cursor_4c_OpeEVal
1101:         ENDIF
1102:     ENDPROC
1103: 
1104:     *===========================================================================
1105:     * BtnIncluirClick - Prepara novo registro e vai para Page2 em modo INCLUIR
1106:     * Legado: pagina.lista.grupo_op.Click(INSERIR) - getProxRps.Value fica em 0
1107:     * (nao consultado em SigSySeq); getEmps/getTipos/getSeries editaveis.
1108:     *===========================================================================
1109:     PROCEDURE BtnIncluirClick()
1110:         TRY
1111:             THIS.this_oBusinessObject.NovoRegistro()
1112:             THIS.this_cModoAtual = "INCLUIR"
1113:             THIS.LimparCampos()
1114:             THIS.HabilitarCampos(.T.)
1115:             THIS.AlternarPagina(2)
1116:             *-- Legado: Case INLIST(pcEscolha,"INSERIR","PROCURAR") -> getEmps.SetFocus
1117:             THIS.pgf_4c_Paginas.Page2.txt_4c_Emps.SetFocus
1118:         CATCH TO loException
1119:             MsgErro(loException.Message, "FormSigIdIsr.BtnIncluirClick")
1120:         ENDTRY
1121:     ENDPROC
1122: 
1123:     *===========================================================================
1124:     * BtnVisualizarClick - Carrega serie selecionada em modo somente leitura
1125:     * Legado: pcEscolha = 'CONSULTAR'
1126:     *===========================================================================
1127:     PROCEDURE BtnVisualizarClick()
1128:         LOCAL loc_cChave
1129:         TRY
1130:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
1131:                 MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
1132:             ELSE
1133:                 SELECT cursor_4c_Dados
1134:                 loc_cChave = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
1135:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1136:                     THIS.this_cModoAtual = "VISUALIZAR"
1137:                     THIS.BOParaForm()
1138:                     THIS.HabilitarCampos(.F.)
1139:                     THIS.AlternarPagina(2)
1140:                 ENDIF
1141:             ENDIF
1142:         CATCH TO loException
1143:             MsgErro(loException.Message, "FormSigIdIsr.BtnVisualizarClick")
1144:         ENDTRY
1145:     ENDPROC
1146: 
1147:     *===========================================================================
1148:     * BtnAlterarClick - Carrega serie selecionada para edicao
1149:     * Legado: pcEscolha = 'ALTERAR' - Emps/Tipos/Series NAO editaveis (sao PK)
1150:     *===========================================================================
1151:     PROCEDURE BtnAlterarClick()
1152:         LOCAL loc_cChave
1153:         TRY
1154:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
1155:                 MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
1156:             ELSE
1157:                 SELECT cursor_4c_Dados
1158:                 loc_cChave = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
1159:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1160:                     THIS.this_oBusinessObject.EditarRegistro()
1161:                     THIS.this_cModoAtual = "ALTERAR"
1162:                     THIS.BOParaForm()
1163:                     THIS.HabilitarCampos(.T.)
1164:                     THIS.AlternarPagina(2)
1165:                     *-- Legado: Case pcEscolha=="ALTERAR" -> getDescs.SetFocus
1166:                     THIS.pgf_4c_Paginas.Page2.txt_4c_Descricao.SetFocus
1167:                 ENDIF
1168:             ENDIF
1169:         CATCH TO loException
1170:             MsgErro(loException.Message, "FormSigIdIsr.BtnAlterarClick")
1171:         ENDTRY
1172:     ENDPROC
1173: 
1174:     *===========================================================================
1175:     * BtnExcluirClick - Confirma e exclui a serie de RPS selecionada
1176:     * Legado: pcEscolha = 'EXCLUIR' (DELETE efetivo no grupo_salva.salva.Click
1177:     * via DoDefault() - aqui o exclusao eh direta, com confirmacao modal)
1178:     * Regra #20 CLAUDE.md: Excluir() ja reporta falha via ExibirFalha;
1179:     * o ELSE aqui so cobre o caso de falha AINDA NAO exibida.
1180:     *===========================================================================
1181:     PROCEDURE BtnExcluirClick()
1182:         LOCAL loc_cChave, loc_cDescricao
1183:         TRY
1184:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
1185:                 MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
1186:             ELSE
1187:                 SELECT cursor_4c_Dados
1188:                 loc_cChave     = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
1189:                 loc_cDescricao = ALLTRIM(cursor_4c_Dados.Descs)
1190: 
1191:                 IF MsgConfirma("Confirma exclus" + CHR(227) + "o da s" + CHR(233) + "rie de RPS" + CHR(13) + ;
1192:                         loc_cDescricao + "?", "Confirmar Exclus" + CHR(227) + "o")
1193:                     IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1194:                         IF THIS.this_oBusinessObject.Excluir()
1195:                             MsgInfo("S" + CHR(233) + "rie de RPS exclu" + CHR(237) + "da com sucesso!", "Sucesso")
1196:                             THIS.CarregarLista()
1197:                         ELSE
1198:                             IF !THIS.this_oBusinessObject.this_lErroExibido
1199:                                 MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel excluir o registro.", "Confirmar")
1200:                             ENDIF
1201:                         ENDIF
1202:                     ENDIF
1203:                 ENDIF
1204:             ENDIF
1205:         CATCH TO loException
1206:             MsgErro(loException.Message, "FormSigIdIsr.BtnExcluirClick")
1207:         ENDTRY
1208:     ENDPROC
1209: 
1210:     *===========================================================================
1211:     * BtnBuscarClick - Entra em modo BUSCA POR EXEMPLO (pcEscolha='PROCURAR')
1212:     * O legado NAO abre picker aqui: o SCX tem PROCEDURE msv_procurar, ou seja
1213:     * o Buscar poe a ficha em branco, habilita SO os campos de chave
1214:     * (getEmps/getTipos/getSeries, cujo When eh INSERIR/PROCURAR), vai para a
1215:     * pagina de Dados com o foco em getEmps (Do Case do grupo_op.Click) e quem
1216:     * EXECUTA a consulta eh o Confirmar -> ExecutarBusca().
1217:     *===========================================================================
1218:     PROCEDURE BtnBuscarClick()
1219:         LOCAL loc_lResultado
1220:         loc_lResultado = .F.
1221: 
1222:         TRY
1223:             THIS.this_oBusinessObject.NovoRegistro()
1224:             THIS.this_cModoAtual = "BUSCAR"
1225:             THIS.LimparCampos()
1226:             THIS.HabilitarCampos(.T.)
1227:             THIS.AlternarPagina(2)
1228:             THIS.pgf_4c_Paginas.Page2.txt_4c_Emps.SetFocus
1229:             loc_lResultado = .T.
1230:         CATCH TO loException
1231:             MsgErro(loException.Message, "FormSigIdIsr.BtnBuscarClick")
1232:         ENDTRY
1233: 
1234:         RETURN loc_lResultado
1235:     ENDPROC
1236: 
1237:     *===========================================================================
1238:     * BtnEncerrarClick - Fecha o formulario (cmd_4c_Encerrar da pagina Lista)
1239:     *===========================================================================
1240:     PROCEDURE BtnEncerrarClick()
1241:         THIS.Release()
1242:     ENDPROC
1243: 
1244:     *===========================================================================
1245:     * BtnSalvarClick - Confirmar da pagina Dados
1246:     * Transcrito de pagina.dados.grupo_salva.salva.Click do legado: em
1247:     * PROCURAR o Confirmar NAO grava, executa a busca; em INSERIR/ALTERAR
1248:     * valida os campos (com o foco no campo recusado) e grava.
1249:     * Regra #20 CLAUDE.md: Salvar() ja reporta a falha via ExibirFalha - o
1250:     * ELSE aqui so cobre o caso de falha AINDA NAO exibida.
1251:     *===========================================================================
1252:     PROCEDURE BtnSalvarClick()
1253:         LOCAL loc_lResultado
1254:         loc_lResultado = .F.
1255: 
1256:         *-- Modo BUSCAR nao grava: executa o msv_procurar do legado
1257:         IF THIS.this_cModoAtual = "BUSCAR"
1258:             RETURN THIS.ExecutarBusca()
1259:         ENDIF
1260: 
1261:         *-- Validacoes FORA do TRY (RETURN proibido dentro de TRY/CATCH)
1262:         IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
1263:             RETURN .F.
1264:         ENDIF
1265: 
1266:         IF !THIS.ValidarPreAcao()
1267:             RETURN .F.
1268:         ENDIF
1269: 
1270:         TRY
1271:             THIS.FormParaBO()
1272: 
1273:             IF THIS.this_oBusinessObject.Salvar()
1274:                 MsgInfo("S" + CHR(233) + "rie de RPS salva com sucesso!", "Confirmar")
1275:                 THIS.AlternarPagina(1)
1276:                 loc_lResultado = .T.
1277:             ELSE
1278:                 IF !THIS.this_oBusinessObject.this_lErroExibido
1279:                     MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel gravar o registro.", ;
1280:                         "Confirmar")
1281:                 ENDIF
1282:             ENDIF
1283: 
1284:         CATCH TO loException
1285:             MsgErro(loException.Message, "FormSigIdIsr.BtnSalvarClick")
1286:         ENDTRY
1287: 
1288:         RETURN loc_lResultado
1289:     ENDPROC
1290: 
1291:     *===========================================================================
1292:     * BtnCancelarClick - Cancelar da pagina Dados
1293:     * Legado (grupo_salva.cancelar.Click): = DoDefault() e, se plCancelar,
1294:     * mAtivaPagina1 - ou seja volta para a Lista e a recarrega.
1295:     *===========================================================================
1296:     PROCEDURE BtnCancelarClick()
1297:         LOCAL loc_lResultado
1298:         loc_lResultado = .F.
1299: 
1300:         TRY
1301:             THIS.this_oBusinessObject.CancelarEdicao()
1302:             THIS.this_cModoAtual = "LISTA"
1303:             THIS.LimparCampos()
1304:             THIS.AlternarPagina(1)
1305:             loc_lResultado = .T.
1306:         CATCH TO loException
1307:             MsgErro(loException.Message, "FormSigIdIsr.BtnCancelarClick")
1308:         ENDTRY
1309: 
1310:         RETURN loc_lResultado
1311:     ENDPROC
1312: 
1313:     *===========================================================================
1314:     * ExecutarBusca - Transcricao de msv_procurar + LocateCursor do legado.
1315:     * O legado monta laCampos SO com os campos NAO VAZIOS (Emps, Tipos,
1316:     * Series, nessa ordem) e chama poDataMgr.LocateCursor('crSigCdSrp',
1317:     * @laCampos): ele NAO filtra a grade, POSICIONA o cursor no primeiro
1318:     * registro que casa. Por isso aqui a lista eh recarregada completa e o
1319:     * cursor eh posicionado com um SCAN - nao com WHERE.
1320:     * Campo vazio nao entra na comparacao; nenhum campo preenchido deixa o
1321:     * cursor no topo. Nao encontrar NAO eh erro (o legado tambem nao avisa).
1322:     *===========================================================================
1323:     PROCEDURE ExecutarBusca()
1324:         LOCAL loc_lResultado, loc_oPg2, loc_cEmps, loc_cTipos, loc_cSeries
1325:         LOCAL loc_nRegistro, loc_lCasa
1326:         loc_lResultado = .F.
1327: 
1328:         TRY
1329:             loc_oPg2    = THIS.pgf_4c_Paginas.Page2
1330:             loc_cEmps   = UPPER(ALLTRIM(loc_oPg2.txt_4c_Emps.Value))
1331:             loc_cTipos  = UPPER(ALLTRIM(loc_oPg2.txt_4c_Tipos.Value))
1332:             loc_cSeries = UPPER(ALLTRIM(loc_oPg2.txt_4c_Series.Value))
1333: 
1334:             THIS.this_cModoAtual = "LISTA"
1335:             THIS.AlternarPagina(1)
1336: 
1337:             loc_nRegistro = 0
1338: 
1339:             IF USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
1340:                 SELECT cursor_4c_Dados
1341:                 GO TOP
1342: 
1343:                 SCAN
1344:                     loc_lCasa = .T.
1345: 
1346:                     IF !EMPTY(loc_cEmps) AND ;
1347:                             UPPER(ALLTRIM(cursor_4c_Dados.emps)) != loc_cEmps
1348:                         loc_lCasa = .F.
1349:                     ENDIF
1350: 
1351:                     IF loc_lCasa AND !EMPTY(loc_cTipos) AND ;
1352:                             UPPER(ALLTRIM(cursor_4c_Dados.tipos)) != loc_cTipos
1353:                         loc_lCasa = .F.
1354:                     ENDIF
1355: 
1356:                     IF loc_lCasa AND !EMPTY(loc_cSeries) AND ;
1357:                             UPPER(ALLTRIM(cursor_4c_Dados.series)) != loc_cSeries
1358:                         loc_lCasa = .F.
1359:                     ENDIF
1360: 
1361:                     IF loc_lCasa
1362:                         loc_nRegistro = RECNO()
1363:                         EXIT

*-- Linhas 1387 a 1668:
1387:     * ValidarPreAcao - Validacoes de grupo_salva.salva.Click do legado, com o
1388:     * FOCO no campo recusado (parte que so a UI sabe fazer). Le os TextBoxes
1389:     * (fonte unica) e nao usa TRY, para que os RETURN de guarda sejam validos.
1390:     * Messagebox(...,48) do legado = exclamacao = MsgAviso.
1391:     * O BO repete as mesmas checagens em ValidarDados() - manter as duas
1392:     * listas sincronizadas.
1393:     *===========================================================================
1394:     PROTECTED PROCEDURE ValidarPreAcao()
1395:         LOCAL loc_oPg2, loc_cEmps, loc_cTipos, loc_cSeries
1396:         LOCAL loc_cOperRets, loc_cOperEnts, loc_cChave
1397: 
1398:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1399: 
1400:         loc_cEmps     = ALLTRIM(loc_oPg2.txt_4c_Emps.Value)
1401:         loc_cTipos    = ALLTRIM(loc_oPg2.txt_4c_Tipos.Value)
1402:         loc_cSeries   = ALLTRIM(loc_oPg2.txt_4c_Series.Value)
1403:         loc_cOperRets = ALLTRIM(loc_oPg2.txt_4c_OperRets.Value)
1404:         loc_cOperEnts = ALLTRIM(loc_oPg2.txt_4c_OperEnts.Value)
1405: 
1406:         IF EMPTY(loc_cEmps)
1407:             MsgAviso("A empresa precisa ser informada...", "")
1408:             loc_oPg2.txt_4c_Emps.SetFocus
1409:             RETURN .F.
1410:         ENDIF
1411: 
1412:         IF EMPTY(loc_cTipos)
1413:             MsgAviso("O tipo da RPS precisa ser informado...", "")
1414:             loc_oPg2.txt_4c_Tipos.SetFocus
1415:             RETURN .F.
1416:         ENDIF
1417: 
1418:         IF EMPTY(loc_cSeries)
1419:             *-- Texto transcrito do legado, inclusive o "percisa" (PILAR 1)
1420:             MsgAviso("A s" + CHR(233) + "rie da RPS percisa ser informada...", "")
1421:             loc_oPg2.txt_4c_Series.SetFocus
1422:             RETURN .F.
1423:         ENDIF
1424: 
1425:         IF EMPTY(loc_cOperRets)
1426:             MsgAviso("A opera" + CHR(231) + CHR(227) + "o de retorno deve ser informada...", "")
1427:             loc_oPg2.txt_4c_OperRets.SetFocus
1428:             RETURN .F.
1429:         ENDIF
1430: 
1431:         IF EMPTY(loc_cOperEnts)
1432:             MsgAviso("A opera" + CHR(231) + CHR(227) + "o de entrada (servi" + CHR(231) + ;
1433:                 "o tomado) deve ser informada...", "")
1434:             loc_oPg2.txt_4c_OperEnts.SetFocus
1435:             RETURN .F.
1436:         ENDIF
1437: 
1438:         IF loc_cOperRets == loc_cOperEnts
1439:             MsgAviso("A opera" + CHR(231) + CHR(227) + "o de entrada (servi" + CHR(231) + ;
1440:                 "o tomado) n" + CHR(227) + "o pode ser igual a opera" + CHR(231) + CHR(227) + ;
1441:                 "o de retorno (servi" + CHR(231) + "o prestado)...", "")
1442:             loc_oPg2.txt_4c_OperEnts.SetFocus
1443:             RETURN .F.
1444:         ENDIF
1445: 
1446:         *-- 'Serie ja cadastrada!' - so em INSERIR, como no legado
1447:         *-- (ChkRegister('SigCdSrp','EmpTipoSer',lcChave)). Chave POSICIONAL:
1448:         *-- PADR nas partes, nunca ALLTRIM (regra #42).
1449:         IF THIS.this_cModoAtual = "INCLUIR"
1450:             loc_cChave = PADR(loc_cEmps, 3) + PADR(loc_cTipos, 5) + PADR(loc_cSeries, 5)
1451:             IF THIS.this_oBusinessObject.ExisteChave(loc_cChave)
1452:                 MsgAviso("S" + CHR(233) + "rie j" + CHR(225) + " cadastrada!", "")
1453:                 loc_oPg2.txt_4c_Series.SetFocus
1454:                 RETURN .F.
1455:             ENDIF
1456:         ENDIF
1457: 
1458:         RETURN .T.
1459:     ENDPROC
1460: 
1461:     *===========================================================================
1462:     * FormParaBO - Transfere os campos da Page2 para as propriedades do BO
1463:     * getDEmps (descricao da empresa) NAO entra: ControlSource vazio no
1464:     * legado, eh auxiliar de UI (Razas de SigCdEmp), nao coluna de SigCdSrp.
1465:     * this_cEmpTipoSer tambem NAO eh tocado aqui - em INCLUIR quem monta eh
1466:     * Inserir() (chave posicional) e em ALTERAR ele vem do registro carregado
1467:     * e eh o WHERE do UPDATE.
1468:     *===========================================================================
1469:     PROTECTED PROCEDURE FormParaBO()
1470:         LOCAL loc_oPg2, loc_oBO
1471: 
1472:         TRY
1473:             loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1474:             loc_oBO  = THIS.this_oBusinessObject
1475: 
1476:             loc_oBO.this_cEmps     = ALLTRIM(loc_oPg2.txt_4c_Emps.Value)
1477:             loc_oBO.this_cTipos    = ALLTRIM(loc_oPg2.txt_4c_Tipos.Value)
1478:             loc_oBO.this_cSeries   = ALLTRIM(loc_oPg2.txt_4c_Series.Value)
1479:             loc_oBO.this_cDescs    = ALLTRIM(loc_oPg2.txt_4c_Descricao.Value)
1480:             loc_oBO.this_cOperRets = ALLTRIM(loc_oPg2.txt_4c_OperRets.Value)
1481:             loc_oBO.this_cOperEnts = ALLTRIM(loc_oPg2.txt_4c_OperEnts.Value)
1482: 
1483:             *-- getProxRps: numerico no cadastro, mas o TextBox pode devolver
1484:             *-- Character conforme o Format - converter sem presumir o tipo
1485:             IF VARTYPE(loc_oPg2.txt_4c_ProxRps.Value) = "N"
1486:                 loc_oBO.this_nProxRps = loc_oPg2.txt_4c_ProxRps.Value
1487:             ELSE
1488:                 loc_oBO.this_nProxRps = ALLTRIM(TRANSFORM(loc_oPg2.txt_4c_ProxRps.Value))
1489:             ENDIF
1490: 
1491:         CATCH TO loException
1492:             MsgErro(loException.Message, "FormSigIdIsr.FormParaBO")
1493:         ENDTRY
1494:     ENDPROC
1495: 
1496:     *===========================================================================
1497:     * AjustarBotoesPorModo - Habilita/desabilita botoes conforme o modo atual.
1498:     * Os 5 botoes CRUD da pagina Lista so valem em modo LISTA; quem REABILITA
1499:     * eh o funil AlternarPagina(1) (CLAUDE.md regra #40 - sem isso o usuario
1500:     * grava, volta para a Lista e encontra os botoes cinza).
1501:     * Confirmar: INCLUIR/ALTERAR/BUSCAR (em VISUALIZAR nao se grava).
1502:     *===========================================================================
1503:     PROCEDURE AjustarBotoesPorModo()
1504:         LOCAL loc_oBotoes, loc_oAcao, loc_lLista
1505: 
1506:         TRY
1507:             loc_oBotoes = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
1508:             loc_oAcao   = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao
1509: 
1510:             loc_lLista = (THIS.this_cModoAtual = "LISTA")
1511: 
1512:             loc_oBotoes.cmd_4c_Incluir.Enabled    = loc_lLista
1513:             loc_oBotoes.cmd_4c_Visualizar.Enabled = loc_lLista
1514:             loc_oBotoes.cmd_4c_Alterar.Enabled    = loc_lLista
1515:             loc_oBotoes.cmd_4c_Excluir.Enabled    = loc_lLista
1516:             loc_oBotoes.cmd_4c_Buscar.Enabled     = loc_lLista
1517: 
1518:             loc_oAcao.cmd_4c_Confirmar.Enabled = ;
1519:                 INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "BUSCAR")
1520:             loc_oAcao.cmd_4c_Cancelar.Enabled  = .T.
1521: 
1522:         CATCH TO loException
1523:             MsgErro(loException.Message, "FormSigIdIsr.AjustarBotoesPorModo")
1524:         ENDTRY
1525:     ENDPROC
1526: 
1527:     *===========================================================================
1528:     * BOParaForm - Transfere propriedades do BO para os campos da Page2
1529:     * getDEmps (descricao da empresa) eh UI-only - busca Razas em SigCdEmp
1530:     *===========================================================================
1531:     PROTECTED PROCEDURE BOParaForm()
1532:         LOCAL loc_oPg2, loc_cSQL, loc_nResultado
1533:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1534: 
1535:         TRY
1536:             loc_oPg2.txt_4c_Emps.Value      = ALLTRIM(THIS.this_oBusinessObject.this_cEmps)
1537:             loc_oPg2.txt_4c_Tipos.Value     = ALLTRIM(THIS.this_oBusinessObject.this_cTipos)
1538:             loc_oPg2.txt_4c_Series.Value    = ALLTRIM(THIS.this_oBusinessObject.this_cSeries)
1539:             loc_oPg2.txt_4c_Descricao.Value = ALLTRIM(THIS.this_oBusinessObject.this_cDescs)
1540:             loc_oPg2.txt_4c_OperRets.Value  = ALLTRIM(THIS.this_oBusinessObject.this_cOperRets)
1541:             loc_oPg2.txt_4c_OperEnts.Value  = ALLTRIM(THIS.this_oBusinessObject.this_cOperEnts)
1542:             loc_oPg2.txt_4c_ProxRps.Value   = THIS.this_oBusinessObject.this_nProxRps
1543: 
1544:             loc_oPg2.txt_4c_DEmps.Value = ""
1545:             IF !EMPTY(ALLTRIM(THIS.this_oBusinessObject.this_cEmps))
1546:                 loc_cSQL = "SELECT Razas FROM SigCdEmp WHERE Cemps = " + ;
1547:                     EscaparSQL(ALLTRIM(THIS.this_oBusinessObject.this_cEmps))
1548:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpBOF")
1549:                 IF loc_nResultado > 0 AND USED("cursor_4c_EmpBOF")
1550:                     SELECT cursor_4c_EmpBOF
1551:                     IF !EOF()
1552:                         loc_oPg2.txt_4c_DEmps.Value = ALLTRIM(Razas)
1553:                     ENDIF
1554:                 ENDIF
1555:                 IF USED("cursor_4c_EmpBOF")
1556:                     USE IN cursor_4c_EmpBOF
1557:                 ENDIF
1558:             ENDIF
1559: 
1560:             THIS.AtualizarEstadoDEmps()
1561:         CATCH TO loException
1562:             MsgErro(loException.Message, "FormSigIdIsr.BOParaForm")
1563:         ENDTRY
1564:     ENDPROC
1565: 
1566:     *===========================================================================
1567:     * LimparCampos - Limpa os campos da Page2 (modo INCLUIR)
1568:     *===========================================================================
1569:     PROTECTED PROCEDURE LimparCampos()
1570:         LOCAL loc_oPg2
1571:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1572: 
1573:         TRY
1574:             loc_oPg2.txt_4c_Emps.Value      = ""
1575:             loc_oPg2.txt_4c_DEmps.Value     = ""
1576:             loc_oPg2.txt_4c_Tipos.Value     = ""
1577:             loc_oPg2.txt_4c_Series.Value    = ""
1578:             loc_oPg2.txt_4c_Descricao.Value = ""
1579:             loc_oPg2.txt_4c_OperRets.Value  = ""
1580:             loc_oPg2.txt_4c_OperEnts.Value  = ""
1581:             loc_oPg2.txt_4c_ProxRps.Value   = 0
1582: 
1583:             THIS.AtualizarEstadoDEmps()
1584:         CATCH TO loException
1585:             MsgErro(loException.Message, "FormSigIdIsr.LimparCampos")
1586:         ENDTRY
1587:     ENDPROC
1588: 
1589:     *===========================================================================
1590:     * HabilitarCampos - Habilita/desabilita campos conforme this_cModoAtual
1591:     * Legado (When de cada campo):
1592:     *   getEmps/getTipos/getSeries: INLIST(pcEscolha,'INSERIR','PROCURAR')
1593:     *   getDescs/getProxRps:        INLIST(pcEscolha,'INSERIR','ALTERAR')
1594:     *   getOperRets/getOperEnts:    INLIST(pcEscolha,"INSERIR","ALTERAR")
1595:     * O modo eh a UNICA autoridade: par_lHabilitar fica na assinatura pelo
1596:     * contrato dos chamadores, mas quem decide eh this_cModoAtual - do
1597:     * contrario VISUALIZAR(.F.) e ALTERAR(.T.) dariam resultados
1598:     * inconsistentes para o mesmo campo. Os botoes vao em AjustarBotoesPorModo.
1599:     *===========================================================================
1600:     PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
1601:         LOCAL loc_oPg2, loc_lModoChave, loc_lModoDados
1602:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1603: 
1604:         TRY
1605:             loc_lModoChave = INLIST(THIS.this_cModoAtual, "INCLUIR", "BUSCAR")
1606:             loc_lModoDados = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
1607: 
1608:             loc_oPg2.txt_4c_Emps.ReadOnly      = !loc_lModoChave
1609:             loc_oPg2.txt_4c_Tipos.ReadOnly     = !loc_lModoChave
1610:             loc_oPg2.txt_4c_Series.ReadOnly    = !loc_lModoChave
1611:             loc_oPg2.txt_4c_Descricao.ReadOnly = !loc_lModoDados
1612:             loc_oPg2.txt_4c_ProxRps.ReadOnly   = !loc_lModoDados
1613:             loc_oPg2.txt_4c_OperRets.ReadOnly  = !loc_lModoDados
1614:             loc_oPg2.txt_4c_OperEnts.ReadOnly  = !loc_lModoDados
1615: 
1616:             THIS.AjustarBotoesPorModo()
1617:             THIS.AtualizarEstadoDEmps()
1618:         CATCH TO loException
1619:             MsgErro(loException.Message, "FormSigIdIsr.HabilitarCampos")
1620:         ENDTRY
1621:     ENDPROC
1622: 
1623:     *===========================================================================
1624:     * CarregarLista - Carrega dados no grid da Page1
1625:     * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
1626:     * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
1627:     *===========================================================================
1628:     PROCEDURE CarregarLista()
1629:         LOCAL loc_lResultado, loc_oGrid
1630:         loc_lResultado = .F.
1631: 
1632:         TRY
1633:             IF !THIS.this_oBusinessObject.Buscar("")
1634:                 loc_lResultado = .F.
1635:             ELSE
1636:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1637: 
1638:                 *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH per Problema 36)
1639:                 loc_oGrid.ColumnCount = 6
1640:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1641: 
1642:                 *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
1643:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.Emps"
1644:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.Tipos"
1645:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.Series"
1646:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.Descs"
1647:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.OperRets"
1648:                 loc_oGrid.Column6.ControlSource = "cursor_4c_Dados.OperEnts"
1649: 
1650:                 *-- Fonte do Grid ANTES das larguras: medido no VFP9 (2026-12-09)
1651:                 *-- que Grid.FontSize = N RESETA toda Column.Width para 45 - com o
1652:                 *-- FormatarGridLista no FIM, as 6 larguras do pColuna legado eram
1653:                 *-- descartadas em silencio e a grade saia toda com 45px.
1654:                 *-- Column.Width vai por ULTIMO (CLAUDE.md regra #35c).
1655:                 THIS.FormatarGridLista(loc_oGrid)
1656: 
1657:                 loc_oGrid.Column1.Width = 31
1658:                 loc_oGrid.Column2.Width = 45
1659:                 loc_oGrid.Column3.Width = 45
1660:                 loc_oGrid.Column4.Width = 220
1661:                 loc_oGrid.Column5.Width = 150
1662:                 loc_oGrid.Column6.Width = 150
1663: 
1664:                 *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
1665:                 *-- Headers do pColuna do Init legado (comportamento.json) - regra #35b
1666:                 loc_oGrid.Column1.Header1.Caption = "Emp"
1667:                 loc_oGrid.Column2.Header1.Caption = "Tipo"
1668:                 loc_oGrid.Column3.Header1.Caption = "S" + CHR(233) + "rie"

*-- Linhas 1687 a 1772:
1687:     * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
1688:     * Ao voltar para Page1, recarrega a lista
1689:     *===========================================================================
1690:     PROCEDURE AlternarPagina(par_nPagina)
1691:         LOCAL loc_lResultado
1692:         loc_lResultado = .F.
1693: 
1694:         TRY
1695:             IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
1696:                 MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + TRANSFORM(par_nPagina))
1697:             ELSE
1698:                 THIS.pgf_4c_Paginas.ActivePage = par_nPagina
1699: 
1700:                 IF par_nPagina = 1
1701:                     THIS.this_cModoAtual = "LISTA"
1702:                     THIS.CarregarLista()
1703:                 ENDIF
1704: 
1705:                 THIS.AjustarBotoesPorModo()
1706: 
1707:                 loc_lResultado = .T.
1708:             ENDIF
1709: 
1710:         CATCH TO loException
1711:             MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
1712:                 "FormSigIdIsr.AlternarPagina")
1713:         ENDTRY
1714: 
1715:         RETURN loc_lResultado
1716:     ENDPROC
1717: 
1718:     *===========================================================================
1719:     * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
1720:     *===========================================================================
1721:     PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
1722:         TRY
1723:             WITH par_oGrid
1724:                 .FontName = "Tahoma"
1725:                 .FontSize = 8
1726:             ENDWITH
1727:         CATCH TO loException
1728:             MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
1729:                 "FormSigIdIsr.FormatarGridLista")
1730:         ENDTRY
1731:     ENDPROC
1732: 
1733:     *===========================================================================
1734:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
1735:     * Percorre Pages de PageFrames e Controls de Containers
1736:     *===========================================================================
1737:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1738:         LOCAL loc_nI, loc_oObjeto, loc_nP
1739: 
1740:         FOR loc_nI = 1 TO par_oContainer.ControlCount
1741:             loc_oObjeto = par_oContainer.Controls(loc_nI)
1742: 
1743:             IF VARTYPE(loc_oObjeto) = "O"
1744:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
1745:                     loc_oObjeto.Visible = .T.
1746:                 ENDIF
1747: 
1748:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
1749:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
1750:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
1751:                     ENDFOR
1752:                 ENDIF
1753: 
1754:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
1755:                     THIS.TornarControlesVisiveis(loc_oObjeto)
1756:                 ENDIF
1757:             ENDIF
1758:         ENDFOR
1759:     ENDPROC
1760: 
1761:     *===========================================================================
1762:     * Destroy - Libera referencias do formulario
1763:     *===========================================================================
1764:     PROCEDURE Destroy()
1765:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1766:             THIS.this_oBusinessObject = .NULL.
1767:         ENDIF
1768: 
1769:         DODEFAULT()
1770:     ENDPROC
1771: 
1772: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigIdIsrBO.prg):
*====================================================================
* SigIdIsrBO.prg
*
* Business Object para Cadastro de Series de RPS
* Tabela: SigCdSrp
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigIdIsrBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigCdSrp)
    this_cEmps       = ""    && emps char(3) - parte da PK (empresa)
    this_cTipos      = ""    && tipos char(5) - parte da PK
    this_cSeries     = ""    && series char(5) - parte da PK
    this_cEmpTipoSer = ""    && emptiposer char(13) - PK (Emps+Tipos+Series, posicional)
    this_cDescs      = ""    && descs char(40)
    this_cOperRets   = ""    && operrets char(20)
    this_cOperEnts   = ""    && operents char(20)
    this_nProxRps    = 0     && Nao persistido em SigCdSrp - sequencial lido/gravado em SigSySeq (Valor = Emps + "RPS" + Series)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSrp"
            THIS.this_cCampoChave = "emptiposer"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigIdIsrBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cEmpTipoSer)
    ENDPROC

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
                THIS.this_cEmps       = TratarNulo(emps,       "C")
                THIS.this_cTipos      = TratarNulo(tipos,      "C")
                THIS.this_cSeries     = TratarNulo(series,     "C")
                THIS.this_cEmpTipoSer = TratarNulo(emptiposer, "C")
                THIS.this_cDescs      = TratarNulo(descs,      "C")
                THIS.this_cOperRets   = TratarNulo(operrets,   "C")
                THIS.this_cOperEnts   = TratarNulo(operents,   "C")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigIdIsrBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega serie de RPS pela chave posicional
    * EmpTipoSer (Emps+Tipos+Series). Reseta this_lNovoRegistro = .F.
    * apos carregar (regra Problema 22 - evita violacao de PK no Alterar)
    * e recarrega this_nProxRps via CarregarProximoRps().
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cChave)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT emps, tipos, series, emptiposer, descs," + ;
                       " operrets, operents" + ;
                       " FROM SigCdSrp" + ;
                       " WHERE emptiposer = " + EscaparSQL(PADR(ALLTRIM(par_cChave), 13))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
                loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                THIS.this_lNovoRegistro = .F.
                THIS.CarregarProximoRps()
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar s" + CHR(233) + "rie de RPS:" + CHR(13) + loException.Message, "SigIdIsrBO.CarregarPorCodigo")
        ENDTRY

        IF USED("cursor_4c_Carrega")
            USE IN cursor_4c_Carrega
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarProximoRps - Le o proximo numero de RPS de SigSySeq
    * (Valor = Emps + 'RPS' + Series, Conteudo). Espelho de leitura de
    * GravarProximoRps. Transcrito de pagina.lista.grupo_op.Click do
    * legado (SIGIDISR.SCX): getProxRps.Value = csAutoriza.Conteudo + 1,
    * ou 1 se a chave nao existir em SigSySeq.
    *====================================================================
    PROCEDURE CarregarProximoRps()
        LOCAL loc_cChave, loc_cSQL, loc_nResultado

        TRY
            loc_cChave = PADR(THIS.this_cEmps, 3) + "RPS" + PADR(THIS.this_cSeries, 5)

            loc_cSQL = "SELECT conteudo FROM SIGSYSEQ WHERE valor = " + EscaparSQL(loc_cChave)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Seq")

            IF loc_nResultado >= 0 AND USED("cursor_4c_Seq") AND RECCOUNT("cursor_4c_Seq") > 0
                SELECT cursor_4c_Seq
                THIS.this_nProxRps = conteudo + 1
            ELSE
                THIS.this_nProxRps = 1
            ENDIF

            IF USED("cursor_4c_Seq")
                USE IN cursor_4c_Seq
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar sequ" + CHR(234) + "ncia de RPS:" + CHR(13) + loException.Message, "SigIdIsrBO.CarregarProximoRps")
        ENDTRY
    ENDPROC

    *====================================================================
    * GravarProximoRps - Grava/atualiza o proximo numero de RPS em
    * SigSySeq (Valor = Emps + 'RPS' + Series, Conteudo = ProxRps - 1).
    * Transcrito de pagina.lista.grupo_op.Click + grupo_salva.salva.Click
    * do legado (SIGIDISR.SCX) - a tabela SigCdSrp NAO guarda o numero
    * do proximo RPS, quem guarda eh SigSySeq.
    *====================================================================
    PROTECTED PROCEDURE GravarProximoRps()
        LOCAL loc_cChave, loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        TRY
            IF (THIS.this_nProxRps - 1) < 0
                THIS.this_nProxRps = 1
            ENDIF

            loc_cChave = PADR(THIS.this_cEmps, 3) + "RPS" + PADR(THIS.this_cSeries, 5)

            loc_cSQL = "SELECT valor FROM SIGSYSEQ WHERE valor = " + EscaparSQL(loc_cChave)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ChkSeq")
            IF loc_nResultado >= 0 AND USED("cursor_4c_ChkSeq")
                loc_lExiste = (RECCOUNT("cursor_4c_ChkSeq") > 0)
                USE IN cursor_4c_ChkSeq
            ENDIF

            IF loc_lExiste
                loc_cSQL = "UPDATE SIGSYSEQ SET conteudo = " + ;
                    FormatarNumeroSQL(THIS.this_nProxRps - 1, 0) + ;
                    " WHERE valor = " + EscaparSQL(loc_cChave)
            ELSE
                loc_cSQL = "INSERT INTO SIGSYSEQ (valor, conteudo, digchecks)" + ;
                    " VALUES (" + EscaparSQL(loc_cChave) + ", " + ;
                    FormatarNumeroSQL(THIS.this_nProxRps - 1, 0) + ", 0)"
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nResultado < 0
                MostrarErro("Erro ao gravar sequ" + CHR(234) + "ncia de RPS:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao gravar sequ" + CHR(234) + "ncia de RPS:" + CHR(13) + loException.Message, "SigIdIsrBO.GravarProximoRps")
        ENDTRY
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigCdSrp
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            *-- Chave posicional: Emps(3) + Tipos(5) + Series(5) = EmpTipoSer(13)
            *-- PADR obrigatorio - ALLTRIM nas partes quebraria o posicionamento
            THIS.this_cEmpTipoSer = THIS.MontarChaveEmpTipoSer()

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigCdSrp (emps, tipos, series, emptiposer, descs, operrets, operents)
                VALUES (
                    <<EscaparSQL(THIS.this_cEmps)>>,
                    <<EscaparSQL(THIS.this_cTipos)>>,
                    <<EscaparSQL(THIS.this_cSeries)>>,
                    <<EscaparSQL(THIS.this_cEmpTipoSer)>>,
                    <<EscaparSQL(THIS.this_cDescs)>>,
                    <<EscaparSQL(THIS.this_cOperRets)>>,
                    <<EscaparSQL(THIS.this_cOperEnts)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.GravarProximoRps()
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir s" + CHR(233) + "rie de RPS:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigIdIsrBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigCdSrp
    * Emps/Tipos/Series/EmpTipoSer formam a PK e nao sao editaveis em
    * modo ALTERAR no legado (getEmps/getTipos/getSeries.When = .F. fora
    * de INSERIR/PROCURAR) - por isso o UPDATE nao os toca.
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigCdSrp
                SET descs    = <<EscaparSQL(THIS.this_cDescs)>>,
                    operrets = <<EscaparSQL(THIS.this_cOperRets)>>,
                    operents = <<EscaparSQL(THIS.this_cOperEnts)>>
                WHERE emptiposer = <<EscaparSQL(THIS.this_cEmpTipoSer)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.GravarProximoRps()
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar s" + CHR(233) + "rie de RPS:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigIdIsrBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC


    *====================================================================
    * MontarChaveEmpTipoSer - Chave POSICIONAL (CLAUDE.md regra #42)
    * Emps char(3) + Tipos char(5) + Series char(5) = EmpTipoSer char(13)
    * Legado: lcChave = crSigCdSrp.Emps+crSigCdSrp.Tipos+crSigCdSrp.Series
    * (os campos do cursor JA chegam com o padding das colunas char) - por
    * isso o PADR eh obrigatorio aqui: ALLTRIM nas partes encurtaria a
    * chave, ela nunca casaria e o SELECT devolveria ZERO linhas em
    * silencio. A soma 3+5+5 = 13 = largura de emptiposer char(13).
    *====================================================================
    PROCEDURE MontarChaveEmpTipoSer()
        RETURN PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cTipos, 5) + ;
            PADR(THIS.this_cSeries, 5)
    ENDPROC

    *====================================================================
    * ExisteChave - Equivalente a poDataMgr.ChkRegister('SigCdSrp',
    * 'EmpTipoSer', lcChave) do legado (grupo_salva.salva.Click):
    * devolve .T. quando a chave JA esta cadastrada.
    * PUBLIC de proposito - o Form chama antes de gravar para reproduzir
    * a mensagem 'Serie ja cadastrada!' com o foco em getSeries (regra #51).
    *====================================================================
    PROCEDURE ExisteChave(par_cChave)
        LOCAL loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        TRY
            IF VARTYPE(par_cChave) = "C" AND !EMPTY(ALLTRIM(par_cChave))
                loc_cSQL = "SELECT emptiposer FROM SigCdSrp WHERE emptiposer = " + ;
                    EscaparSQL(PADR(ALLTRIM(par_cChave), 13))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ChkSrp")
                IF loc_nResultado >= 0 AND USED("cursor_4c_ChkSrp")
                    loc_lExiste = (RECCOUNT("cursor_4c_ChkSrp") > 0)
                ENDIF

                IF USED("cursor_4c_ChkSrp")
                    USE IN cursor_4c_ChkSrp
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao verificar s" + CHR(233) + "rie de RPS:" + CHR(13) + ;
                loException.Message, "SigIdIsrBO.ExisteChave")
        ENDTRY

        RETURN loc_lExiste
    ENDPROC

    *====================================================================
    * Buscar - Carrega a lista de series de RPS em cursor_4c_Dados
    * Legado (Init do SCX): AddCursor sobre [Select * from SigCdSrp],
    * SEM WHERE - a lista abre completa. A ordem das colunas do SELECT
    * segue o pColuna do legado (regra #35b): Emps, Tipos, Series, Descs,
    * OperRets, OperEnts (+ emptiposer, que o Form usa como chave).
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                *-- Sem conexao (harness/ValidandoUI): cursor vazio so para o Grid
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados (emps C(3), tipos C(5), series C(5), ;
                        descs C(40), operrets C(20), operents C(20), emptiposer C(13))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                loc_cSQL = "SELECT emps, tipos, series, descs, operrets, operents," + ;
                    " emptiposer" + ;
                    " FROM SigCdSrp"

                IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
                    loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
                ENDIF

                loc_cSQL = loc_cSQL + " ORDER BY emps, tipos, series"

                *-- Fecha o alias antes do SQLEXEC. O Grid reconfigura
                *-- ColumnCount/RecordSource/ControlSource/Width/Headers logo
                *-- depois, em CarregarLista (Problema 34/48). Sem TABLEREVERT:
                *-- o cursor nasce com Buffering = 1 e TABLEREVERT ali estoura
                *-- erro 1586 (CLAUDE.md regra #52).
                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Erro ao buscar s" + CHR(233) + "ries de RPS:" + ;
                        CHR(13) + CapturarErroSQL()
                    MostrarErro(THIS.this_cMensagemErro, "Erro SQL")
                    THIS.this_lErroExibido = .T.
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar s" + CHR(233) + "ries de RPS:" + CHR(13) + ;
                loException.Message, "SigIdIsrBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ValidarDados - Transcricao das validacoes de
    * pagina.dados.grupo_salva.salva.Click do legado (SIGIDISR.SCX), que
    * so valem em INSERIR/ALTERAR. Preenche this_cMensagemErro; quem
    * EXIBE eh o ExibirFalha do BusinessBase (CLAUDE.md regra #20).
    * O Form repete estas mesmas checagens em ValidarPreAcao() porque o
    * legado tambem posiciona o FOCO no campo recusado - o que so a UI
    * sabe fazer. As duas listas tem de andar juntas.
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cChave
        loc_lValido = .F.

        DO CASE
        CASE EMPTY(ALLTRIM(THIS.this_cEmps))
            THIS.this_cMensagemErro = "A empresa precisa ser informada..."

        CASE EMPTY(ALLTRIM(THIS.this_cTipos))
            THIS.this_cMensagemErro = "O tipo da RPS precisa ser informado..."

        CASE EMPTY(ALLTRIM(THIS.this_cSeries))
            *-- Texto transcrito do legado, inclusive o "percisa" (PILAR 1)
            THIS.this_cMensagemErro = "A s" + CHR(233) + "rie da RPS percisa ser informada..."

        CASE EMPTY(ALLTRIM(THIS.this_cOperRets))
            THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + ;
                "o de retorno deve ser informada..."

        CASE EMPTY(ALLTRIM(THIS.this_cOperEnts))
            THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + "o de entrada (servi" + ;
                CHR(231) + "o tomado) deve ser informada..."

        CASE ALLTRIM(THIS.this_cOperRets) == ALLTRIM(THIS.this_cOperEnts)
            THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + "o de entrada (servi" + ;
                CHR(231) + "o tomado) n" + CHR(227) + "o pode ser igual a opera" + CHR(231) + ;
                CHR(227) + "o de retorno (servi" + CHR(231) + "o prestado)..."

        OTHERWISE
            loc_cChave = THIS.MontarChaveEmpTipoSer()
            IF THIS.this_lNovoRegistro AND THIS.ExisteChave(loc_cChave)
                THIS.this_cMensagemErro = "S" + CHR(233) + "rie j" + CHR(225) + " cadastrada!"
            ELSE
                loc_lValido = .T.
            ENDIF
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *====================================================================
    * LimparDados - Reseta as propriedades da entidade. Chamado por
    * BusinessBase.NovoRegistro(), por CancelarEdicao() (quando eh novo
    * registro) e por Excluir() apos a exclusao efetiva.
    *====================================================================
    PROCEDURE LimparDados()
        DODEFAULT()

        THIS.this_cEmps       = ""
        THIS.this_cTipos      = ""
        THIS.this_cSeries     = ""
        THIS.this_cEmpTipoSer = ""
        THIS.this_cDescs      = ""
        THIS.this_cOperRets   = ""
        THIS.this_cOperEnts   = ""
        THIS.this_nProxRps    = 0

        RETURN .T.
    ENDPROC

    *====================================================================
    * ExecutarExclusao - DELETE do registro em SigCdSrp
    * PROTECTED: de fora o Form chama sempre Excluir() (regra #51).
    * A sequencia em SigSySeq NAO eh removida - o legado tambem nao a
    * remove (so o grupo_salva.salva.Click a grava, em INSERIR/ALTERAR).
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSrp WHERE emptiposer = " + ;
                EscaparSQL(THIS.this_cEmpTipoSer)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao excluir s" + CHR(233) + "rie de RPS:" + CHR(13) + ;
                    CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, ;
                "SigIdIsrBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

