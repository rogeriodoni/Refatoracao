# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (2)
- [METODO-INEXISTENTE] Metodo 'THIS.KeyPress()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [GRID-HEADER] Header Caption 'Descrição' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Localização, Código, . Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.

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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcNv4.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1240 linhas total):

*-- Linhas 24 a 149:
24:     *===========================================================================
25:     * Init - Inicializa o formulario
26:     * REGRA CRITICA: Apenas RETURN DODEFAULT()
27:     * FormBase.Init() ja chama InicializarForm() - NAO duplicar a chamada!
28:     *===========================================================================
29:     PROCEDURE Init()
30:         RETURN DODEFAULT()
31:     ENDPROC
32: 
33:     *===========================================================================
34:     * InicializarForm - Configura estrutura completa
35:     * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
36:     *===========================================================================
37:     PROTECTED PROCEDURE InicializarForm()
38:         LOCAL loc_lSucesso
39:         loc_lSucesso = .F.
40: 
41:         TRY
42:             THIS.this_oBusinessObject = CREATEOBJECT("SigLcNv4BO")
43: 
44:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
45:                 MostrarErro("Erro ao criar SigLcNv4BO" + CHR(13) + ;
46:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
47:                     "FormSigLcNv4.InicializarForm")
48:             ELSE
49:                 THIS.ConfigurarPageFrame()
50:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
51:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
52:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
53:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
54:                 THIS.pgf_4c_Paginas.Visible = .T.
55:                 THIS.pgf_4c_Paginas.ActivePage = 1
56:                 THIS.this_cModoAtual = "LISTA"
57: 
58:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
59:                     THIS.CarregarLista()
60:                 ENDIF
61: 
62:                 loc_lSucesso = .T.
63:             ENDIF
64: 
65:         CATCH TO loException
66:             MostrarErro("Erro ao inicializar FormSigLcNv4:" + CHR(13) + ;
67:                 loException.Message + CHR(13) + ;
68:                 "Linha: " + TRANSFORM(loException.LineNo), ;
69:                 "FormSigLcNv4.InicializarForm")
70:         ENDTRY
71: 
72:         RETURN loc_lSucesso
73:     ENDPROC
74: 
75:     *===========================================================================
76:     * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
77:     * Top=-29 para esconder abas; controles compensam +29 no Top
78:     *===========================================================================
79:     PROTECTED PROCEDURE ConfigurarPageFrame()
80:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
81: 
82:         WITH THIS.pgf_4c_Paginas
83:             .PageCount = 2
84:             .Top       = -29
85:             .Left      = 0
86:             .Width     = THIS.Width
87:             .Height    = THIS.Height + 29
88:             .Tabs      = .F.
89:             .Visible   = .T.
90: 
91:             .Page1.Caption   = "Lista"
92:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
93:             .Page1.BackColor = RGB(255, 255, 255)
94: 
95:             .Page2.Caption   = "Dados"
96:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
97:             .Page2.BackColor = RGB(255, 255, 255)
98:         ENDWITH
99: 
100:         THIS.ConfigurarPaginaLista()
101:         THIS.ConfigurarPaginaDados()
102:     ENDPROC
103: 
104:     *===========================================================================
105:     * ConfigurarPaginaLista - Page1 (Lista): faixa de cabecalho + Grid de
106:     * niveis de localizacao (cods/descs) + botoes CRUD (Incluir, Visualizar,
107:     * Alterar, Excluir, Buscar) + container de saida (Encerrar).
108:     *===========================================================================
109:     PROTECTED PROCEDURE ConfigurarPaginaLista()
110:         LOCAL loc_oPagina
111:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
112: 
113:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
114: 
115:         *-- Container Cabecalho (cntSombra no legado) - faixa cinza do topo
116:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
117:         WITH loc_oPagina.cnt_4c_Cabecalho
118:             .Top         = 29
119:             .Left        = 0
120:             .Width       = THIS.Width
121:             .Height      = 80
122:             .BackColor   = RGB(100, 100, 100)
123:             .BorderWidth = 0
124:             .Visible     = .T.
125:         ENDWITH
126: 
127:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
128:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
129:             .Caption   = THIS.Caption
130:             .Top       = 15
131:             .Left      = 10
132:             .Width     = 769
133:             .Height    = 40
134:             .FontName  = "Tahoma"
135:             .FontSize  = 16
136:             .FontBold  = .T.
137:             .ForeColor = RGB(0, 0, 0)
138:             .BackStyle = 0
139:             .AutoSize  = .F.
140:             .Visible   = .T.
141:         ENDWITH
142: 
143:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
144:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
145:             .Caption   = THIS.Caption
146:             .Top       = 18
147:             .Left      = 10
148:             .Width     = 769
149:             .Height    = 46

*-- Linhas 192 a 409:
192:             .AutoSize        = .F.
193:             .Visible         = .T.
194:         ENDWITH
195:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
196: 
197:         *-- Botao Visualizar (Left=80)
198:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
199:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
200:             .Caption         = "Visualizar"
201:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
202:             .PicturePosition = 13
203:             .Top             = 5
204:             .Left            = 80
205:             .Width           = 75
206:             .Height          = 75
207:             .FontName        = "Comic Sans MS"
208:             .FontBold        = .T.
209:             .FontItalic      = .T.
210:             .FontSize        = 8
211:             .ForeColor       = RGB(90, 90, 90)
212:             .BackColor       = RGB(255, 255, 255)
213:             .Themes          = .F.
214:             .SpecialEffect   = 0
215:             .MousePointer    = 15
216:             .WordWrap        = .T.
217:             .AutoSize        = .F.
218:             .Visible         = .T.
219:         ENDWITH
220:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
221: 
222:         *-- Botao Alterar (Left=155)
223:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
224:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
225:             .Caption         = "Alterar"
226:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
227:             .PicturePosition = 13
228:             .Top             = 5
229:             .Left            = 155
230:             .Width           = 75
231:             .Height          = 75
232:             .FontName        = "Comic Sans MS"
233:             .FontBold        = .T.
234:             .FontItalic      = .T.
235:             .FontSize        = 8
236:             .ForeColor       = RGB(90, 90, 90)
237:             .BackColor       = RGB(255, 255, 255)
238:             .Themes          = .F.
239:             .SpecialEffect   = 0
240:             .MousePointer    = 15
241:             .WordWrap        = .T.
242:             .AutoSize        = .F.
243:             .Visible         = .T.
244:         ENDWITH
245:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
246: 
247:         *-- Botao Excluir (Left=230)
248:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
249:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
250:             .Caption         = "Excluir"
251:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
252:             .PicturePosition = 13
253:             .Top             = 5
254:             .Left            = 230
255:             .Width           = 75
256:             .Height          = 75
257:             .FontName        = "Comic Sans MS"
258:             .FontBold        = .T.
259:             .FontItalic      = .T.
260:             .FontSize        = 8
261:             .ForeColor       = RGB(90, 90, 90)
262:             .BackColor       = RGB(255, 255, 255)
263:             .Themes          = .F.
264:             .SpecialEffect   = 0
265:             .MousePointer    = 15
266:             .WordWrap        = .T.
267:             .AutoSize        = .F.
268:             .Visible         = .T.
269:         ENDWITH
270:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
271: 
272:         *-- Botao Buscar (Left=305)
273:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
274:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
275:             .Caption         = "Buscar"
276:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
277:             .PicturePosition = 13
278:             .Top             = 5
279:             .Left            = 305
280:             .Width           = 75
281:             .Height          = 75
282:             .FontName        = "Comic Sans MS"
283:             .FontBold        = .T.
284:             .FontItalic      = .T.
285:             .FontSize        = 8
286:             .ForeColor       = RGB(90, 90, 90)
287:             .BackColor       = RGB(255, 255, 255)
288:             .Themes          = .F.
289:             .SpecialEffect   = 0
290:             .MousePointer    = 15
291:             .WordWrap        = .T.
292:             .AutoSize        = .F.
293:             .Visible         = .T.
294:         ENDWITH
295:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
296: 
297:         *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10, prevalece sobre o legado)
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
309:         *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
310:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
311:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
312:             .Caption         = "Encerrar"
313:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
314:             .PicturePosition = 13
315:             .Top             = 5
316:             .Left            = 5
317:             .Width           = 75
318:             .Height          = 75
319:             .FontName        = "Comic Sans MS"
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
334:         *-- Grid de listagem dos niveis de localizacao (cods/descs)
335:         *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
336:         *-- Width=880: nao sobrepoe cnt_4c_Saida (Left=917), margem de 11px
337:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
338:         *-- ColumnCount FORA do WITH (regra #36: dentro do WITH nao cria colunas imediatamente)
339:         loc_oPagina.grd_4c_Lista.ColumnCount = 2
340:         WITH loc_oPagina.grd_4c_Lista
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
360:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
361: 
362:         THIS.TornarControlesVisiveis(loc_oPagina)
363:     ENDPROC
364: 
365:     *===========================================================================
366:     * ConfigurarPaginaDados - Estrutura base da Page2 (Dados)
367:     * Cabecalho + container de botoes de acao (vazio - botoes/campos em fases futuras)
368:     *===========================================================================
369:     PROTECTED PROCEDURE ConfigurarPaginaDados()
370:         LOCAL loc_oPagina
371:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
372: 
373:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
374: 
375:         *-- Cabecalho cinza (identico ao da pagina Lista) - CLAUDE.md regra #11
376:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
377:         WITH loc_oPagina.cnt_4c_Cabecalho
378:             .Top         = 29
379:             .Left        = 0
380:             .Width       = THIS.Width
381:             .Height      = 80
382:             .BackColor   = RGB(100, 100, 100)
383:             .BorderWidth = 0
384:             .Visible     = .T.
385: 
386:             .AddObject("lbl_4c_Sombra", "Label")
387:             WITH .lbl_4c_Sombra
388:                 .Caption   = THIS.Caption
389:                 .Top       = 15
390:                 .Left      = 10
391:                 .Width     = THIS.Width
392:                 .Height    = 40
393:                 .FontName  = "Tahoma"
394:                 .FontSize  = 16
395:                 .FontBold  = .T.
396:                 .ForeColor = RGB(0, 0, 0)
397:                 .BackStyle = 0
398:                 .AutoSize  = .F.
399:                 .Visible   = .T.
400:             ENDWITH
401: 
402:             .AddObject("lbl_4c_Titulo", "Label")
403:             WITH .lbl_4c_Titulo
404:                 .Caption   = THIS.Caption
405:                 .Top       = 18
406:                 .Left      = 10
407:                 .Width     = THIS.Width
408:                 .Height    = 46
409:                 .FontName  = "Tahoma"

*-- Linhas 419 a 523:
419:         *-- Container BotoesAcao (Grupo_Salva no legado: Left=817, Top=11, Width=160, Height=85)
420:         *-- Com compensacao PageFrame +29: Top=40 (11+29)
421:         *-- Confirmar (BtnSalvarClick) e Cancelar (BtnCancelarClick) sao
422:         *-- criados logo abaixo, ja com o BINDEVENT de Click
423:         loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
424:         WITH loc_oPagina.cnt_4c_BotoesAcao
425:             .Top         = 40
426:             .Left        = 817
427:             .Width       = 160
428:             .Height      = 85
429:             .BackStyle = 1
430:             .BackColor = RGB(255, 255, 255)
431:             .BorderWidth = 0
432:             .Visible     = .T.
433:         ENDWITH
434: 
435:         *-- Botao Confirmar (Left=5)
436:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
437:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
438:             .Caption         = "Confirmar"
439:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
440:             .PicturePosition = 13
441:             .Top             = 5
442:             .Left            = 5
443:             .Width           = 75
444:             .Height          = 75
445:             .FontName        = "Comic Sans MS"
446:             .FontBold        = .T.
447:             .FontItalic      = .T.
448:             .FontSize        = 8
449:             .ForeColor       = RGB(90, 90, 90)
450:             .BackColor       = RGB(255, 255, 255)
451:             .Themes          = .F.
452:             .SpecialEffect   = 0
453:             .MousePointer    = 15
454:             .WordWrap        = .T.
455:             .AutoSize        = .F.
456:             .Visible         = .T.
457:         ENDWITH
458:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
459: 
460:         *-- Botao Cancelar (Left=80)
461:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
462:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
463:             .Caption         = "Encerrar"
464:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
465:             .PicturePosition = 13
466:             .Top             = 5
467:             .Left            = 80
468:             .Width           = 75
469:             .Height          = 75
470:             .FontName        = "Comic Sans MS"
471:             .FontBold        = .T.
472:             .FontItalic      = .T.
473:             .FontSize        = 8
474:             .ForeColor       = RGB(90, 90, 90)
475:             .BackColor       = RGB(255, 255, 255)
476:             .Themes          = .F.
477:             .SpecialEffect   = 0
478:             .MousePointer    = 15
479:             .WordWrap        = .T.
480:             .AutoSize        = .F.
481:             .Visible         = .T.
482:         ENDWITH
483:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
484: 
485:         *----------------------------------------------------------------------
486:         *-- CAMPOS PARTE 1/2 - Say1/getCods (Codigo do Nivel de Localizacao)
487:         *-- Compensacao PageFrame.Top=-29: Top_migrado = Top_legado + 29
488:         *----------------------------------------------------------------------
489: 
490:         *-- Label "Codigo :" (Say1, top 141+29=170, left=397)
491:         loc_oPagina.AddObject("lbl_4c_Codigo", "Label")
492:         WITH loc_oPagina.lbl_4c_Codigo
493:             .Caption   = "C" + CHR(243) + "digo :"
494:             .Top       = 170
495:             .Left      = 397
496:             .Width     = 42
497:             .Height    = 17
498:             .FontName  = "Tahoma"
499:             .FontSize  = 8
500:             .FontBold  = .F.
501:             .ForeColor = RGB(90, 90, 90)
502:             .BackStyle = 0
503:             .AutoSize  = .F.
504:             .Visible   = .T.
505:         ENDWITH
506: 
507:         *-- TextBox Codigo (getCods, top 137+29=166, left=443, width=44, height=24)
508:         *-- plprocurar=.T. no legado: editavel em INSERIR/PROCURAR, bloqueado em ALTERAR
509:         *-- (HabilitarCampos/AjustarBotoesPorModo ficam para fase de botoes/validacao)
510:         loc_oPagina.AddObject("txt_4c_Codigo", "TextBox")
511:         WITH loc_oPagina.txt_4c_Codigo
512:             .Value         = ""
513:             .Top           = 166
514:             .Left          = 443
515:             .Width         = 44
516:             .Height        = 24
517:             .MaxLength     = 4
518:             .FontName      = "Tahoma"
519:             .FontSize      = 8
520:             .Format        = "K!"
521:             .SpecialEffect = 1
522:             .Visible       = .T.
523:         ENDWITH

*-- Linhas 602 a 1144:
602: 
603:         *-- Column3 (Marcas) - checkbox de marcacao (regra #18: AddObject +
604:         *-- CurrentControl + Sparse=.F. + ReadOnly=.F. DEPOIS do Grid.ReadOnly).
605:         *-- A criacao, as propriedades e os 4 BINDEVENT ficam no instalador
606:         *-- IDEMPOTENTE, que VincularGradeNiveis re-chama a cada revinculo.
607:         THIS.GarantirCheckBoxNivel()
608:         loc_oPagina.grd_4c_Nivel.Column3.ReadOnly = .F.
609: 
610:         THIS.TornarControlesVisiveis(loc_oPagina)
611:     ENDPROC
612: 
613:     *===========================================================================
614:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
615:     * Percorre Controls() de containers e Pages() de PageFrames
616:     *===========================================================================
617:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
618:         LOCAL loc_nI, loc_oObjeto, loc_nP
619: 
620:         FOR loc_nI = 1 TO par_oContainer.ControlCount
621:             loc_oObjeto = par_oContainer.Controls(loc_nI)
622: 
623:             IF VARTYPE(loc_oObjeto) = "O"
624:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
625:                     loc_oObjeto.Visible = .T.
626:                 ENDIF
627: 
628:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
629:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
630:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
631:                     ENDFOR
632:                 ENDIF
633: 
634:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
635:                     THIS.TornarControlesVisiveis(loc_oObjeto)
636:                 ENDIF
637:             ENDIF
638:         ENDFOR
639:     ENDPROC
640: 
641:     *===========================================================================
642:     * CarregarLista - Popula cursor_4c_Dados (SigLcNv4BO.Buscar) e liga o
643:     * Grid da Page1. ControlSource/Header APOS RecordSource (regras #41/#48:
644:     * ligar antes do cursor existir estoura "Alias is not found" no Init; o
645:     * RecordSource reseta Header/ControlSource atribuidos antes dele).
646:     *===========================================================================
647:     PROCEDURE CarregarLista()
648:         LOCAL loc_lResultado, loc_oGrid
649:         loc_lResultado = .F.
650: 
651:         TRY
652:             IF !THIS.this_oBusinessObject.Buscar("")
653:                 loc_lResultado = .F.
654:             ELSE
655:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
656: 
657:                 loc_oGrid.ColumnCount  = 2
658:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
659: 
660:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.cods"
661:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"
662: 
663:                 loc_oGrid.Column1.Width = 80
664:                 loc_oGrid.Column2.Width = 795
665: 
666:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
667:                 loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
668: 
669:                 THIS.FormatarGridLista(loc_oGrid)
670:                 loc_lResultado = .T.
671:             ENDIF
672: 
673:         CATCH TO loException
674:             MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
675:                 "Linha: " + TRANSFORM(loException.LineNo), ;
676:                 "FormSigLcNv4.CarregarLista")
677:             loc_lResultado = .F.
678:         ENDTRY
679: 
680:         RETURN loc_lResultado
681:     ENDPROC
682: 
683:     *===========================================================================
684:     * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
685:     *===========================================================================
686:     PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
687:         TRY
688:             WITH par_oGrid
689:                 .FontName = "Tahoma"
690:                 .FontSize = 8
691:             ENDWITH
692:         CATCH TO loException
693:             MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
694:                 "FormSigLcNv4.FormatarGridLista")
695:         ENDTRY
696:     ENDPROC
697: 
698:     *===========================================================================
699:     * VincularGradeNiveis - Popula cursor_4c_Niveis (BO.CarregarGradeNiveis,
700:     * que ja mescla this_cNivel/XML nas marcas) e liga o Grid de niveis de
701:     * localizacao (SigLcNv3) da Page2. RecordSource/ControlSource/Header SO
702:     * depois de o cursor existir (regra #41) - por isso nao entra em
703:     * ConfigurarPaginaDados. Chamado por BtnIncluirClick/BtnAlterarClick/
704:     * BtnVisualizarClick/BtnBuscarClick, sempre com a Page2 ja ativa.
705:     *===========================================================================
706:     PROCEDURE VincularGradeNiveis()
707:         LOCAL loc_lResultado, loc_oGrid
708:         loc_lResultado = .F.
709: 
710:         TRY
711:             loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel
712: 
713:             *-- Desvincula a grade ANTES de o BO derrubar/recriar o cursor
714:             *-- (legado: "This.parent.parent.Dados.grdNivel.RecordSource = []").
715:             *-- Fechar (USE IN) o alias que eh RecordSource de um Grid ARRASA a
716:             *-- celula da coluna: medido no VFP9 em 2026-12-09, ColumnCount e o
717:             *-- proprio objeto sobrevivem mas o CurrentControl volta VAZIO; em
718:             *-- outra medicao do projeto o objeto do Column.AddObject foi
719:             *-- destruido junto. Nos dois casos a Column3 volta a desenhar o
720:             *-- Text1 com 0/1 cru, sem como marcar linha nenhuma - sem erro e
721:             *-- sem log. Medido tambem que RecordSource = "" NAO arrasa nada
722:             *-- (ColumnCount=3, objeto vivo), por isso desvincular aqui eh
723:             *-- seguro; o GarantirCheckBoxNivel abaixo repoe a celula.
724:             loc_oGrid.RecordSource = ""
725: 
726:             IF !THIS.this_oBusinessObject.CarregarGradeNiveis()
727:                 loc_lResultado = .F.
728:             ELSE
729:                 loc_oGrid.ColumnCount  = 3
730:                 loc_oGrid.RecordSource = "cursor_4c_Niveis"
731: 
732:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Niveis.descs"
733:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Niveis.cods"
734:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Niveis.marcas"
735: 
736:                 loc_oGrid.Column1.Width = 190
737:                 loc_oGrid.Column2.Width = 60
738:                 loc_oGrid.Column3.Width = 50
739: 
740:                 loc_oGrid.Column1.Header1.Caption = "Localiza" + CHR(231) + CHR(227) + "o"
741:                 loc_oGrid.Column2.Header1.Caption = "C" + CHR(243) + "digo"
742:                 loc_oGrid.Column3.Header1.Caption = ""
743: 
744:                 *-- Repoe a celula da Column3 (CurrentControl/Sparse) e, se o
745:                 *-- USE IN do BO tiver levado o objeto, recria o checkbox com
746:                 *-- os 4 BINDEVENT do legado.
747:                 THIS.GarantirCheckBoxNivel()
748: 
749:                 *-- Column3.ReadOnly: so marca em INCLUIR/ALTERAR (legado:
750:                 *-- Check1.When = InList(pcEscolha,'INSERIR','ALTERAR'))
751:                 loc_oGrid.Column3.ReadOnly = !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
752: 
753:                 loc_oGrid.Refresh()
754:                 loc_lResultado = .T.
755:             ENDIF
756: 
757:         CATCH TO loException
758:             MostrarErro("Erro ao carregar n" + CHR(237) + "veis de localiza" + CHR(231) + CHR(227) + "o:" + ;
759:                 CHR(13) + loException.Message + CHR(13) + ;
760:                 "Linha: " + TRANSFORM(loException.LineNo), ;
761:                 "FormSigLcNv4.VincularGradeNiveis")
762:             loc_lResultado = .F.
763:         ENDTRY
764: 
765:         RETURN loc_lResultado
766:     ENDPROC
767: 
768:     *===========================================================================
769:     * GarantirCheckBoxNivel - Instalador IDEMPOTENTE do CheckBox de marcacao
770:     * da Column3 da grade de niveis (legado: grdNivel.Column3.Check1).
771:     * Chamado em DOIS pontos: na criacao (ConfigurarPaginaDados) e a cada
772:     * revinculo (VincularGradeNiveis) - o BO derruba e recria cursor_4c_Niveis,
773:     * e isso zera o CurrentControl da coluna (podendo levar tambem o objeto do
774:     * Column.AddObject), por isso a instalacao nao pode viver so na
775:     * configuracao. O PEMSTATUS eh o gate: AddObject repetido estouraria.
776:     * NAO atribuir .Value aqui: na 2a passada o ControlSource da coluna ja
777:     * esta ligado e a atribuicao gravaria na linha corrente do cursor.
778:     *===========================================================================
779:     PROTECTED PROCEDURE GarantirCheckBoxNivel()
780:         LOCAL loc_oColuna, loc_lNova
781: 
782:         loc_oColuna = THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel.Columns(3)
783:         loc_lNova   = !PEMSTATUS(loc_oColuna, "chk_4c_Check1", 5)
784: 
785:         IF loc_lNova
786:             loc_oColuna.AddObject("chk_4c_Check1", "CheckBox")
787: 
788:             WITH loc_oColuna.chk_4c_Check1
789:                 .Caption = ""
790:                 .Visible = .T.
791:             ENDWITH
792: 
793:             *-- Os 4 handlers do legado (Column3.Check1): o binding nativo do
794:             *-- CheckBox de coluna NAO alterna o valor - Click e MouseDown
795:             *-- suprimem o toggle padrao (NODEFAULT), MouseUp e KeyPress
796:             *-- alternam a marca por codigo. Vao JUNTO com o AddObject: objeto
797:             *-- recriado eh outro objeto e as ligacoes antigas morreram.
798:             BINDEVENT(loc_oColuna.chk_4c_Check1, "Click",     THIS, "ChkNivelClick")
799:             BINDEVENT(loc_oColuna.chk_4c_Check1, "MouseDown", THIS, "ChkNivelMouseDown")
800:             BINDEVENT(loc_oColuna.chk_4c_Check1, "MouseUp",   THIS, "ChkNivelMouseUp")
801:             BINDEVENT(loc_oColuna.chk_4c_Check1, "KeyPress",  THIS, "ChkNivelKeyPress")
802:         ENDIF
803: 
804:         *-- Sempre (regra #18): sem CurrentControl a coluna segue desenhando
805:         *-- o Text1 dela; sem Sparse=.F. o checkbox so aparece na linha ativa
806:         loc_oColuna.CurrentControl = "chk_4c_Check1"
807:         loc_oColuna.Sparse         = .F.
808:     ENDPROC
809: 
810:     *===========================================================================
811:     * FocarCampoInicial - Do Case final de Pagina.Lista.Grupo_op.Click
812:     * (SIGLCNV4.SCX): INSERIR/PROCURAR -> getCods, ALTERAR -> getDescs,
813:     * Otherwise (CONSULTAR) -> Grupo_Salva.Salva. SetFocus em controle
814:     * desabilitado/invisivel estoura em runtime, entao cada destino eh
815:     * conferido antes: em VISUALIZAR o Confirmar fica desabilitado
816:     * (AjustarBotoesPorModo) e o foco vai para o Cancelar.
817:     *===========================================================================
818:     PROTECTED PROCEDURE FocarCampoInicial()
819:         LOCAL loc_oPagina, loc_oDestino
820: 
821:         loc_oPagina  = THIS.pgf_4c_Paginas.Page2
822:         loc_oDestino = .NULL.
823: 
824:         DO CASE
825:             CASE INLIST(THIS.this_cModoAtual, "INCLUIR", "PROCURAR")
826:                 loc_oDestino = loc_oPagina.txt_4c_Codigo
827: 
828:             CASE THIS.this_cModoAtual == "ALTERAR"
829:                 loc_oDestino = loc_oPagina.txt_4c_Descricao
830: 
831:             OTHERWISE
832:                 IF loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled
833:                     loc_oDestino = loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
834:                 ELSE
835:                     loc_oDestino = loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
836:                 ENDIF
837:         ENDCASE
838: 
839:         IF VARTYPE(loc_oDestino) = "O" AND loc_oDestino.Enabled AND loc_oDestino.Visible
840:             loc_oDestino.SetFocus()
841:         ENDIF
842:     ENDPROC
843: 
844:     *===========================================================================
845:     * LimparCampos - Override de FormBase (hook PROTECTED vazio). Limpa os
846:     * campos editaveis da Page2 (Codigo/Descricao). Chamado por
847:     * BtnIncluirClick/BtnBuscarClick antes de entrar em modo INCLUIR/PROCURAR.
848:     *===========================================================================
849:     PROTECTED PROCEDURE LimparCampos()
850:         LOCAL loc_oPagina
851:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
852: 
853:         loc_oPagina.txt_4c_Codigo.Value    = ""
854:         loc_oPagina.txt_4c_Descricao.Value = ""
855:     ENDPROC
856: 
857:     *===========================================================================
858:     * BOParaForm - Override de FormBase (hook PROTECTED vazio). Transfere
859:     * as propriedades do BO (ja carregadas via CarregarPorCodigo) para os
860:     * campos da Page2. Chamado por BtnAlterarClick/BtnVisualizarClick.
861:     *===========================================================================
862:     PROTECTED PROCEDURE BOParaForm()
863:         LOCAL loc_oPagina
864:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
865: 
866:         loc_oPagina.txt_4c_Codigo.Value    = THIS.this_oBusinessObject.this_cCodigo
867:         loc_oPagina.txt_4c_Descricao.Value = THIS.this_oBusinessObject.this_cDescricao
868:     ENDPROC
869: 
870:     *===========================================================================
871:     * FormParaBO - Override de FormBase (hook PROTECTED vazio). Transfere
872:     * os campos digitados da Page2 para o BO antes de Salvar(). A marcacao
873:     * dos niveis (cursor_4c_Niveis) ja esta no BO.MontarXMLNiveis(), chamada
874:     * internamente por Inserir()/Atualizar() - nao precisa repetir aqui.
875:     *===========================================================================
876:     PROTECTED PROCEDURE FormParaBO()
877:         LOCAL loc_oPagina
878:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
879: 
880:         THIS.this_oBusinessObject.this_cCodigo    = ALLTRIM(loc_oPagina.txt_4c_Codigo.Value)
881:         THIS.this_oBusinessObject.this_cDescricao = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)
882:     ENDPROC
883: 
884:     *===========================================================================
885:     * HabilitarCampos - Habilita/desabilita os campos editaveis da Page2.
886:     * Transcrito do When de cada campo (SIGLCNV4.SCX):
887:     *   getCods.When  = InList(pcEscolha,'INSERIR','PROCURAR')   (plprocurar=.T.)
888:     *   getDescs.When = generico fwget (plProcurar nao setado)  = InList(pcEscolha,'INSERIR','ALTERAR')
889:     * Em PROCURAR (busca por exemplo, BtnBuscarClick), Codigo fica editavel
890:     * para digitar o valor buscado e Descricao fica desabilitada.
891:     *===========================================================================
892:     PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
893:         LOCAL loc_oPagina
894:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
895: 
896:         loc_oPagina.txt_4c_Codigo.Enabled    = par_lHabilitar AND INLIST(THIS.this_cModoAtual, "INCLUIR", "PROCURAR")
897:         loc_oPagina.txt_4c_Descricao.Enabled = par_lHabilitar AND INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
898:     ENDPROC
899: 
900:     *===========================================================================
901:     * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
902:     * Ao voltar para Page1, recarrega a lista. Override de FormBase.AlternarPagina
903:     * (regra #40: a chamada de AjustarBotoesPorModo mora no FUNIL, nao so nos
904:     * botoes que entram em edicao - senao os botoes CRUD da Page1 ficam
905:     * desabilitados para sempre depois do primeiro Incluir/Alterar).
906:     *===========================================================================
907:     PROCEDURE AlternarPagina(par_nPagina)
908:         LOCAL loc_lResultado
909:         loc_lResultado = .F.
910: 
911:         TRY
912:             IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
913:                 MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + TRANSFORM(par_nPagina))
914:             ELSE
915:                 THIS.pgf_4c_Paginas.ActivePage = par_nPagina
916: 
917:                 IF par_nPagina = 1
918:                     THIS.this_cModoAtual = "LISTA"
919:                     THIS.CarregarLista()
920:                 ENDIF
921: 
922:                 THIS.AjustarBotoesPorModo()
923: 
924:                 loc_lResultado = .T.
925:             ENDIF
926: 
927:         CATCH TO loException
928:             MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
929:                 "FormSigLcNv4.AlternarPagina")
930:         ENDTRY
931: 
932:         RETURN loc_lResultado
933:     ENDPROC
934: 
935:     *===========================================================================
936:     * AjustarBotoesPorModo - Habilita/desabilita os 5 botoes CRUD da Page1
937:     * conforme this_cModoAtual. Em modo LISTA ficam habilitados; em
938:     * INCLUIR/ALTERAR/VISUALIZAR/PROCURAR ficam desabilitados (o usuario
939:     * esta na Page2). PUBLIC: harness de TesteAutomatico.prg chama direto
940:     * de fora (regra #3).
941:     *===========================================================================
942:     PROCEDURE AjustarBotoesPorModo()
943:         LOCAL loc_oBotoesLista, loc_oBotoesAcao, loc_lModoLista
944: 
945:         loc_oBotoesLista = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
946:         loc_oBotoesAcao  = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao
947:         loc_lModoLista   = (THIS.this_cModoAtual == "LISTA")
948: 
949:         loc_oBotoesLista.cmd_4c_Incluir.Enabled    = loc_lModoLista
950:         loc_oBotoesLista.cmd_4c_Visualizar.Enabled = loc_lModoLista
951:         loc_oBotoesLista.cmd_4c_Alterar.Enabled    = loc_lModoLista
952:         loc_oBotoesLista.cmd_4c_Excluir.Enabled    = loc_lModoLista
953:         loc_oBotoesLista.cmd_4c_Buscar.Enabled     = loc_lModoLista
954: 
955:         *-- Salva.Enabled legado = Not(pcEscolha==CONSULTAR): habilitado em
956:         *-- INCLUIR/ALTERAR/PROCURAR, desabilitado so em VISUALIZAR
957:         loc_oBotoesAcao.cmd_4c_Confirmar.Enabled = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "PROCURAR")
958:         loc_oBotoesAcao.cmd_4c_Cancelar.Enabled  = .T.
959:     ENDPROC
960: 
961:     *===========================================================================
962:     * BtnIncluirClick - Prepara o BO para inclusao e vai para a Page2.
963:     * Transcrito de Pagina.Lista.Grupo_op.Click com This.Value=1 (frmcadastro:
964:     * pcEscolha=[INSERIR] + NewReg) + o bloco proprio do SCX, que revincula a
965:     * grade de niveis e poe o foco em getCods.
966:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
967:     *===========================================================================
968:     PROCEDURE BtnIncluirClick()
969:         THIS.this_oBusinessObject.NovoRegistro()
970:         THIS.LimparCampos()
971:         THIS.this_cModoAtual = "INCLUIR"
972:         THIS.HabilitarCampos(.T.)
973:         THIS.AjustarBotoesPorModo()
974:         THIS.AlternarPagina(2)
975:         THIS.VincularGradeNiveis()
976:         THIS.FocarCampoInicial()
977:     ENDPROC
978: 
979:     *===========================================================================
980:     * BtnVisualizarClick - Carrega o registro selecionado em modo
981:     * somente leitura e vai para a Page2
982:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
983:     *===========================================================================
984:     PROCEDURE BtnVisualizarClick()
985:         LOCAL loc_cChave
986:         loc_cChave = ""
987: 
988:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
989:             SELECT cursor_4c_Dados
990:             loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
991:         ENDIF
992: 
993:         IF EMPTY(loc_cChave)
994:             MsgAviso("Selecione um registro para visualizar.")
995:         ELSE
996:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
997:                 THIS.this_cModoAtual = "VISUALIZAR"
998:                 THIS.BOParaForm()
999:                 THIS.HabilitarCampos(.F.)
1000:                 THIS.AjustarBotoesPorModo()
1001:                 THIS.AlternarPagina(2)
1002:                 THIS.VincularGradeNiveis()
1003:                 THIS.FocarCampoInicial()
1004:             ENDIF
1005:         ENDIF
1006:     ENDPROC
1007: 
1008:     *===========================================================================
1009:     * BtnAlterarClick - Carrega o registro selecionado para edicao e vai
1010:     * para a Page2
1011:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1012:     *===========================================================================
1013:     PROCEDURE BtnAlterarClick()
1014:         LOCAL loc_cChave
1015:         loc_cChave = ""
1016: 
1017:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1018:             SELECT cursor_4c_Dados
1019:             loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
1020:         ENDIF
1021: 
1022:         IF EMPTY(loc_cChave)
1023:             MsgAviso("Selecione um registro para alterar.")
1024:         ELSE
1025:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1026:                 THIS.this_oBusinessObject.EditarRegistro()
1027:                 THIS.this_cModoAtual = "ALTERAR"
1028:                 THIS.BOParaForm()
1029:                 THIS.HabilitarCampos(.T.)
1030:                 THIS.AjustarBotoesPorModo()
1031:                 THIS.AlternarPagina(2)
1032:                 THIS.VincularGradeNiveis()
1033:                 THIS.FocarCampoInicial()
1034:             ENDIF
1035:         ENDIF
1036:     ENDPROC
1037: 
1038:     *===========================================================================
1039:     * BtnExcluirClick - Exclui o registro selecionado, com confirmacao
1040:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1041:     *===========================================================================
1042:     PROCEDURE BtnExcluirClick()
1043:         LOCAL loc_cChave, loc_cCodigo
1044:         loc_cChave  = ""
1045:         loc_cCodigo = ""
1046: 
1047:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1048:             SELECT cursor_4c_Dados
1049:             loc_cChave  = ALLTRIM(cursor_4c_Dados.cidchaves)
1050:             loc_cCodigo = ALLTRIM(cursor_4c_Dados.cods)
1051:         ENDIF
1052: 
1053:         IF EMPTY(loc_cChave)
1054:             MsgAviso("Selecione um registro para excluir.")
1055:         ELSE
1056:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1057:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do n" + CHR(237) + "vel [" + loc_cCodigo + "]?", ;
1058:                     "Confirmar Exclus" + CHR(227) + "o")
1059:                     IF THIS.this_oBusinessObject.Excluir()
1060:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
1061:                         THIS.CarregarLista()
1062:                     ENDIF
1063:                 ENDIF
1064:             ENDIF
1065:         ENDIF
1066:     ENDPROC
1067: 
1068:     *===========================================================================
1069:     * BtnBuscarClick - Busca por exemplo (NAO abre picker). Transcrito de
1070:     * Pagina.Dados.Procedure (SIGLCNV4: "If Not Empty(getCods.Value)
1071:     * ThisForm.poDataMgr.LocateCursor('crSigLcNv4','Cods',getCods.Value)")
1072:     * e getCods.When = InList(pcEscolha,'INSERIR','PROCURAR'): poe o form em
1073:     * modo PROCURAR, limpa a ficha e vai para a Page2 - quem localiza o
1074:     * registro digitado eh o Confirmar (BtnSalvarClick, ramo PROCURAR).
1075:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1076:     *===========================================================================
1077:     PROCEDURE BtnBuscarClick()
1078:         THIS.this_oBusinessObject.NovoRegistro()
1079:         THIS.LimparCampos()
1080:         THIS.this_cModoAtual = "PROCURAR"
1081:         THIS.HabilitarCampos(.T.)
1082:         THIS.AjustarBotoesPorModo()
1083:         THIS.AlternarPagina(2)
1084:         THIS.VincularGradeNiveis()
1085:         THIS.FocarCampoInicial()
1086:     ENDPROC
1087: 
1088:     *===========================================================================
1089:     * BtnEncerrarClick - Fecha o formulario
1090:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1091:     *===========================================================================
1092:     PROCEDURE BtnEncerrarClick()
1093:         THIS.Release()
1094:     ENDPROC
1095: 
1096:     *===========================================================================
1097:     * BtnSalvarClick - Confirma a acao atual (Pagina.Dados). Transcrito de
1098:     * Grupo_Salva.Salva.Click (SIGLCNV4.SCX): em modo PROCURAR nao grava -
1099:     * localiza o Codigo digitado em cursor_4c_Dados (msv_procurar faz
1100:     * LocateCursor por Cods) e volta para a Lista. Em INCLUIR/ALTERAR,
1101:     * valida e salva via BO.
1102:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1103:     *===========================================================================
1104:     PROCEDURE BtnSalvarClick()
1105:         LOCAL loc_cCodigo
1106: 
1107:         IF THIS.this_cModoAtual == "PROCURAR"
1108:             loc_cCodigo = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c_Codigo.Value)
1109: 
1110:             *-- Busca por exemplo NAO grava: desfaz o NovoRegistro() que
1111:             *-- BtnBuscarClick usou so para limpar a ficha, senao o BO fica
1112:             *-- com this_lEmEdicao = .T. depois de uma simples consulta.
1113:             THIS.this_oBusinessObject.CancelarEdicao()
1114:             THIS.AlternarPagina(1)
1115: 
1116:             IF !EMPTY(loc_cCodigo) AND USED("cursor_4c_Dados")
1117:                 SELECT cursor_4c_Dados
1118:                 LOCATE FOR ALLTRIM(cods) == loc_cCodigo
1119: 
1120:                 *-- LOCATE que nao acha deixa o ponteiro em EOF() e a grade
1121:                 *-- aparece VAZIA - o usuario leria isso como "a lista sumiu".
1122:                 *-- Nao achar nao eh erro (regra #50): volta para o topo e a
1123:                 *-- lista inteira continua a vista.
1124:                 IF !FOUND()
1125:                     GO TOP IN cursor_4c_Dados
1126:                 ENDIF
1127: 
1128:                 THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
1129:             ENDIF
1130: 
1131:             RETURN
1132:         ENDIF
1133: 
1134:         IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
1135:             RETURN
1136:         ENDIF
1137: 
1138:         THIS.FormParaBO()
1139: 
1140:         IF THIS.this_oBusinessObject.Salvar()
1141:             MsgInfo("Registro salvo com sucesso!")
1142:             THIS.AlternarPagina(1)
1143:         ENDIF
1144:     ENDPROC

*-- Linhas 1152 a 1240:
1152:     * this_lNovoRegistro preso do fluxo anterior.
1153:     * O modo e o recarregamento da lista moram em AlternarPagina(1) (regra
1154:     * #40, o FUNIL de volta) - repetir aqui dispararia um 2o SQLEXEC.
1155:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1156:     *===========================================================================
1157:     PROCEDURE BtnCancelarClick()
1158:         THIS.this_oBusinessObject.CancelarEdicao()
1159:         THIS.AlternarPagina(1)
1160:     ENDPROC
1161: 
1162:     *===========================================================================
1163:     * ChkNivelClick - Suprime o toggle nativo (legado: Column3.Check1.Click =
1164:     * NoDefault). Sem este handler o valor pode alternar duas vezes e nada
1165:     * muda na tela.
1166:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1167:     *===========================================================================
1168:     PROCEDURE ChkNivelClick()
1169:         NODEFAULT
1170:     ENDPROC
1171: 
1172:     *===========================================================================
1173:     * ChkNivelMouseDown - Suprime o toggle nativo do botao do mouse
1174:     * (legado: Column3.Check1.MouseDown = LParameters ... / NoDefault)
1175:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1176:     *===========================================================================
1177:     PROCEDURE ChkNivelMouseDown(par_nButton, par_nShift, par_nXCoord, par_nYCoord)
1178:         NODEFAULT
1179:     ENDPROC
1180: 
1181:     *===========================================================================
1182:     * ChkNivelMouseUp - Alterna a marca no clique do mouse. Transcrito de
1183:     * Column3.Check1.MouseUp (SIGLCNV4.SCX): "This.KeyPress(13,0) / NoDefault"
1184:     * - eh o clique SIMPLES que marca, nao o duplo.
1185:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1186:     *===========================================================================
1187:     PROCEDURE ChkNivelMouseUp(par_nButton, par_nShift, par_nXCoord, par_nYCoord)
1188:         THIS.ChkNivelKeyPress(13, 0)
1189:         NODEFAULT
1190:     ENDPROC
1191: 
1192:     *===========================================================================
1193:     * ChkNivelKeyPress - Alterna a marcacao do nivel com Enter(13) ou
1194:     * Espaco(32). Transcrito de Column3.Check1.KeyPress (SIGLCNV4.SCX):
1195:     *   Replace crSigLcNv3.Marcas With IIf(crSigLcNv3.Marcas == 0,1,0)
1196:     * A trava de modo vem do Check1.When do legado
1197:     * (InList(pcEscolha,'INSERIR','ALTERAR')) e mora AQUI DENTRO: BINDEVENT
1198:     * descarta o retorno do delegate, entao um When ligado por BINDEVENT nao
1199:     * bloquearia a edicao.
1200:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1201:     *===========================================================================
1202:     PROCEDURE ChkNivelKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1203:         LOCAL loc_nMarca
1204: 
1205:         IF INLIST(par_nKeyCode, 13, 32) ;
1206:                 AND INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR") ;
1207:                 AND USED("cursor_4c_Niveis") AND !EOF("cursor_4c_Niveis")
1208: 
1209:             loc_nMarca = IIF(cursor_4c_Niveis.Marcas = 0, 1, 0)
1210:             REPLACE cursor_4c_Niveis.Marcas WITH loc_nMarca IN cursor_4c_Niveis
1211: 
1212:             THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel.Refresh()
1213:             NODEFAULT
1214:         ENDIF
1215:     ENDPROC
1216: 
1217:     *===========================================================================
1218:     * Destroy - Libera recursos ao fechar o formulario
1219:     *===========================================================================
1220:     PROCEDURE Destroy()
1221:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1222:             THIS.this_oBusinessObject = .NULL.
1223:         ENDIF
1224: 
1225:         IF USED("cursor_4c_Dados")
1226:             USE IN cursor_4c_Dados
1227:         ENDIF
1228: 
1229:         IF USED("cursor_4c_Carrega")
1230:             USE IN cursor_4c_Carrega
1231:         ENDIF
1232: 
1233:         IF USED("cursor_4c_Niveis")
1234:             USE IN cursor_4c_Niveis
1235:         ENDIF
1236: 
1237:         DODEFAULT()
1238:     ENDPROC
1239: 
1240: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigLcNv4BO.prg):
*====================================================================
* SigLcNv4BO.prg
*
* Business Object para Nivel de Localizacao (Cadastro de Nivel de
* Localizacao - legado SIGLCNV4)
* Tabela principal: SigLcNv4 (cidchaves PK)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcNv4BO AS BusinessBase

	*-- Propriedades da entidade (tabela: SigLcNv4)
	this_cCidChaves   = ""   && cidchaves char(20) - PK (ID unico gerado por fUniqueIds)
	this_cCodigo      = ""   && cods char(4)       - Codigo do Nivel de Localizacao
	this_cDescricao   = ""   && descs char(20)     - Descricao do Nivel de Localizacao
	this_cNivel       = ""   && nivel text (memo)  - XML com os registros de SigLcNv3 marcados (Marcas) para este Nivel

	*====================================================================
	* Init - Inicializa Business Object
	*====================================================================
	PROCEDURE Init()
		DODEFAULT()
		THIS.this_cTabela     = "SigLcNv4"
		THIS.this_cCampoChave = "cidchaves"
		RETURN .T.
	ENDPROC

	*====================================================================
	* ObterChavePrimaria - Retorna chave primaria para auditoria
	*====================================================================
	PROTECTED PROCEDURE ObterChavePrimaria()
		RETURN ALLTRIM(THIS.this_cCidChaves)
	ENDPROC

	*====================================================================
	* LimparDados - Limpa propriedades da entidade (chamado por
	* NovoRegistro/CancelarEdicao da BusinessBase). Sem este override,
	* this_cCidChaves/this_cNivel de um registro anterior (Alterar/
	* Visualizar) vazam para o proximo Incluir.
	*====================================================================
	PROCEDURE LimparDados()
		DODEFAULT()
		THIS.this_cCidChaves = ""
		THIS.this_cCodigo    = ""
		THIS.this_cDescricao = ""
		THIS.this_cNivel     = ""
	ENDPROC

	*====================================================================
	* ValidarDados - Transcrito de Pagina.Dados.Grupo_Salva.Salva.Click
	* (SIGLCNV4.SCX):
	*   1) Codigo obrigatorio ("Codigo Invalido!!!")
	*   2) Descricao obrigatoria ("Descricao Invalida!!!")
	*   3) Em INSERIR, nao pode existir outro registro com o mesmo Codigo
	*      (lcQuery "Select Cods From SigLcNv4 Where Cods = ...")
	*====================================================================
	PROCEDURE ValidarDados()
		LOCAL loc_lValido, loc_cSQL, loc_nResultado
		loc_lValido = .T.

		IF EMPTY(ALLTRIM(THIS.this_cCodigo))
			THIS.this_cMensagemErro = "C" + CHR(243) + "digo Inv" + CHR(225) + "lido!!!"
			loc_lValido = .F.
		ENDIF

		IF loc_lValido AND EMPTY(ALLTRIM(THIS.this_cDescricao))
			THIS.this_cMensagemErro = "Descri" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
			loc_lValido = .F.
		ENDIF

		IF loc_lValido AND THIS.this_lNovoRegistro
			TRY
				loc_cSQL = "SELECT cidchaves FROM SigLcNv4 WHERE RTRIM(cods) = " + ;
				           EscaparSQL(ALLTRIM(THIS.this_cCodigo))
				loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Duplicata")

				IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Duplicata") > 0
					THIS.this_cMensagemErro = "C" + CHR(243) + "digo J" + CHR(225) + " Cadastrado!!!"
					loc_lValido = .F.
				ENDIF
			CATCH TO loc_oErro
				THIS.this_cMensagemErro = loc_oErro.Message
				loc_lValido = .F.
			ENDTRY

			IF USED("cursor_4c_Duplicata")
				USE IN cursor_4c_Duplicata
			ENDIF
		ENDIF

		RETURN loc_lValido
	ENDPROC

	*====================================================================
	* MarcaNivelComoNumero / CodigoNivelComoTexto - leitura TIPO-SEGURA das
	* colunas que voltam do fXmlToCursor.
	*
	* O XMLTOCURSOR nativo INFERE o tipo quando o XML nao traz schema XSD.
	* MEDIDO no VFP9 em 2026-11-08 (automation\medir_xml_schema.prg), com
	* origem Cods C(2) = "01" / Marcas N(1) = 1:
	*
	*   XML COM schema -> Marcas = N , Cods = C "01"   (fiel)
	*   XML SEM schema -> Marcas = L , Cods = N  1     (estragado)
	*
	* Quem grava sempre passa cSchemaName (MontarXMLNiveis), entao o caso
	* normal eh o da 1a linha e a semantica destes helpers eh identica a de
	* ler a coluna direto. Eles existem para que UM registro antigo sem
	* schema nao derrube a tela toda: sem eles, PADR() sobre Cods numerico
	* estoura erro 11 e "Marcas <> 0" sobre Logico estoura
	* "Operator/operand type mismatch". Mesmo par de helpers do
	* SigOpLclBO (MarcaComoNumero/ComoTexto), aqui com a reposicao do zero
	* a esquerda, que la nao cabia.
	*====================================================================
	PROTECTED PROCEDURE MarcaNivelComoNumero(par_uValor)
		LOCAL loc_nMarca, loc_cTipo

		loc_nMarca = 0
		loc_cTipo  = VARTYPE(par_uValor)

		DO CASE
			CASE ISNULL(par_uValor)
				loc_nMarca = 0
			CASE loc_cTipo = "N"
				loc_nMarca = IIF(par_uValor <> 0, 1, 0)
			CASE loc_cTipo = "L"
				loc_nMarca = IIF(par_uValor, 1, 0)
			CASE loc_cTipo = "C"
				*-- "1"/"S"/"T"/".T." contam como marcado
				loc_nMarca = IIF(INLIST(UPPER(LEFT(ALLTRIM(par_uValor) + " ", 1)), "1", "S", "T"), 1, 0)
			OTHERWISE
				loc_nMarca = 0
		ENDCASE

		RETURN loc_nMarca
	ENDPROC

	*-- Devolve o codigo do nivel no formato da coluna SigLcNv3.cods:
	*-- char(2) com zero a esquerda, pronto para comparar no WHERE.
	PROTECTED PROCEDURE CodigoNivelComoTexto(par_uValor)
		LOCAL loc_cTexto, loc_cTipo

		loc_cTexto = ""
		loc_cTipo  = VARTYPE(par_uValor)

		DO CASE
			CASE ISNULL(par_uValor)
				loc_cTexto = ""
			CASE loc_cTipo = "C"
				loc_cTexto = ALLTRIM(par_uValor)
			CASE loc_cTipo = "N"
				*-- XML sem schema leu "01" como 1: repoe o zero usando a
				*-- largura REAL da coluna (char(2)), nao um palpite
				loc_cTexto = PADL(ALLTRIM(TRANSFORM(par_uValor)), 2, "0")
			CASE loc_cTipo = "L"
				loc_cTexto = IIF(par_uValor, "1", "0")
			OTHERWISE
				loc_cTexto = ""
		ENDCASE

		RETURN PADR(loc_cTexto, 2)
	ENDPROC

	*====================================================================
	* MontarXMLNiveis - Serializa cursor_4c_Niveis (grade de marcacao da
	* Page2, montada por CarregarGradeNiveis) para this_cNivel. Transcrito
	* de Pagina.Dados.Grupo_Salva.Salva.Click (SIGLCNV4.SCX):
	*   Replace all PkChaves With lcChaves in CrSigLcNv3
	*   = fCursorToXml('CrSigLcNv3', @lcXML, .f., .f., 0)
	* CURSORTOXML(alias, cVar, nOutputFormat, nFlags, nRecords, cSchemaName):
	* o 6o argumento eh o que garante o schema - sem ele o XMLTOCURSOR
	* (fxmltocursor.prg, regra #27) infere tipo pelo conteudo e estraga
	* zero a esquerda / vira Logico. Quem grava tem de gravar com schema.
	*
	* nFlags = 0 e nRecords = 0 sao OBRIGATORIOS. MEDIDO no VFP9 em
	* 2026-12-09 (automation\medir_cursortoxml_flags.prg), cursor de 3 linhas:
	*
	*   nFlags  nRecords  resultado
	*   ------  --------  -----------------------------------------
	*   512     0 ou 1    len = 0  -> XML **VAZIO**, nada eh gravado
	*     0        1      344 chars, **1 linha** so
	*     0        0      658 chars, 3 linhas, schema OK, round-trip
	*                     pelo proprio fXmlToCursor devolve N/C fieis
	*
	* Ou seja: nFlags = 512 faz a funcao devolver string vazia em
	* silencio - compila limpo, nao estoura, e a marcacao de niveis do
	* usuario NUNCA chega ao banco (a coluna <nivel> fica em branco).
	*====================================================================
	PROTECTED PROCEDURE MontarXMLNiveis()
		LOCAL loc_cXML
		loc_cXML = ""

		IF USED("cursor_4c_Niveis")
			SELECT cursor_4c_Niveis
			REPLACE ALL pkchaves WITH PADR(THIS.this_cCidChaves, 20)
			GO TOP
			CURSORTOXML("cursor_4c_Niveis", "loc_cXML", 1, 0, 0, "SchNiveis")

			*-- A atribuicao fica DENTRO do IF: com o cursor fechado,
			*-- escrever "" aqui faria o UPDATE de Atualizar() APAGAR o
			*-- XML ja gravado do registro (perda silenciosa).
			THIS.this_cNivel = loc_cXML
		ENDIF
	ENDPROC

	*====================================================================
	* CarregarGradeNiveis - Monta cursor_4c_Niveis com TODOS os niveis
	* de SigLcNv3 (Marcas=0) e sobrepoe as marcas gravadas em
	* this_cNivel (XML). Transcrito de montagradenivel +
	* Pagina.Lista.Grupo_op.Click (SIGLCNV4.SCX):
	*   Select 0 as Marcas, Cods, Descs, cidchaves, Space(20) as PkChaves
	*       from SigLcNv3
	*   (If Not Empty(Nivel)) fXmlToCursor + Update ... Set Marcas Where Cods
	* Chamado pelo Form ao entrar na Page2 (Incluir/Alterar/Visualizar).
	*====================================================================
	PROCEDURE CarregarGradeNiveis()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cCods, loc_lMarcado
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT CAST(0 AS INT) AS Marcas, cods, descs, cidchaves," + ;
				" CAST(SPACE(20) AS CHAR(20)) AS pkchaves FROM SigLcNv3 ORDER BY cods"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_NiveisSQL")

			IF loc_nResultado >= 0
				*-- Cursor de SQL pass-through nasce SOMENTE-LEITURA: converter
				*-- para cursor LOCAL READWRITE (a grade eh desvinculada pelo
				*-- Form ANTES desta chamada, senao fechar o alias destruiria
				*-- o chk_4c_Check1 da Column3).
				IF USED("cursor_4c_Niveis")
					USE IN cursor_4c_Niveis
				ENDIF

				SELECT * FROM cursor_4c_NiveisSQL ;
					INTO CURSOR cursor_4c_Niveis READWRITE

				IF USED("cursor_4c_NiveisSQL")
					USE IN cursor_4c_NiveisSQL
				ENDIF

				IF !EMPTY(ALLTRIM(NVL(THIS.this_cNivel, ""))) ;
					AND fXmlToCursor(THIS.this_cNivel, "cursor_4c_NiveisAux", .F.) >= 0 ;
					AND USED("cursor_4c_NiveisAux")

					SELECT cursor_4c_NiveisAux
					SCAN
						*-- Cods/Marcas chegam com o tipo que o XML ditou. Um
						*-- registro cujo <nivel> foi gravado SEM schema volta
						*-- com Cods NUMERICO (medido em
						*-- automation\medir_xml_schema.prg, 2026-11-08) - e
						*-- PADR() com argumento numerico estoura erro 11
						*-- ("Function argument value, type, or count is
						*-- invalid") e ABORTA Alterar/Visualizar inteiro.
						*-- Aqui a largura do destino eh conhecida pelo schema
						*-- (SigLcNv3.cods = char(2)), entao repor o zero a
						*-- esquerda eh determinado, nao chute - ao contrario
						*-- do wrapper fxmltocursor.prg, que nao a conhece.
						loc_cCods = THIS.CodigoNivelComoTexto(cursor_4c_NiveisAux.Cods)
						loc_lMarcado = (THIS.MarcaNivelComoNumero(cursor_4c_NiveisAux.Marcas) <> 0)

						IF loc_lMarcado
							UPDATE cursor_4c_Niveis SET Marcas = 1 WHERE cods = m.loc_cCods
						ENDIF

						SELECT cursor_4c_NiveisAux
					ENDSCAN
				ENDIF

				IF USED("cursor_4c_NiveisAux")
					USE IN cursor_4c_NiveisAux
				ENDIF

				SELECT cursor_4c_Niveis
				GO TOP
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao carregar n" + CHR(237) + "veis:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao carregar n" + CHR(237) + "veis:" + CHR(13) + loc_oErro.Message, "Erro")
			IF USED("cursor_4c_NiveisAux")
				USE IN cursor_4c_NiveisAux
			ENDIF
			IF USED("cursor_4c_NiveisSQL")
				USE IN cursor_4c_NiveisSQL
			ENDIF
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Buscar - Carrega lista de niveis de localizacao no cursor_4c_Dados
	* (cursor so com cidchaves/cods/descs - nivel eh XML grande, nao entra
	* na grade de lista)
	*====================================================================
	PROCEDURE Buscar(par_cFiltro)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF EMPTY(par_cFiltro)
				loc_cSQL = "SELECT cidchaves, cods, descs" + ;
				           " FROM SigLcNv4" + ;
				           " ORDER BY cods"
			ELSE
				loc_cSQL = "SELECT cidchaves, cods, descs" + ;
				           " FROM SigLcNv4" + ;
				           " WHERE RTRIM(cods) = " + EscaparSQL(ALLTRIM(par_cFiltro)) + ;
				           " ORDER BY cods"
			ENDIF

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
			IF loc_nResultado >= 0
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao buscar n" + CHR(237) + "veis de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao buscar n" + CHR(237) + "veis de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarPorCodigo - Carrega um registro pelo cidchaves (PK)
	*====================================================================
	PROCEDURE CarregarPorCodigo(par_cCidChaves)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, cods, descs, nivel" + ;
			           " FROM SigLcNv4" + ;
			           " WHERE RTRIM(cidchaves) = " + EscaparSQL(ALLTRIM(par_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
			IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
				loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
				THIS.this_lNovoRegistro = .F.
			ENDIF

			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao carregar n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarDoCursor - Mapeia campos do cursor para propriedades do BO
	*====================================================================
	PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
		LOCAL loc_lSucesso
		loc_lSucesso = .F.

		IF USED(par_cAliasCursor)
			SELECT (par_cAliasCursor)
			THIS.this_cCidChaves = TratarNulo(cidchaves, "")
			THIS.this_cCodigo    = TratarNulo(cods, "")
			THIS.this_cDescricao = TratarNulo(descs, "")
			THIS.this_cNivel     = TratarNulo(nivel, "")
			loc_lSucesso = .T.
		ENDIF

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Inserir - INSERT na tabela SigLcNv4
	*
	* Regra do legado (Pagina.Dados.Grupo_Salva.Salva.Click): no INSERIR, o
	* codigo digitado nao pode repetir um ja cadastrado (cods nao eh PK -
	* a PK tecnica eh cidchaves - entao sem esta checagem o SQL Server
	* aceitaria duas linhas com o mesmo codigo).
	*====================================================================
	PROTECTED PROCEDURE Inserir()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.this_cCidChaves = LEFT(fUniqueIds(), 20)
			THIS.MontarXMLNiveis()

			loc_cSQL = "INSERT INTO SigLcNv4 (cidchaves, cods, descs, nivel)" + ;
			           " VALUES (" + ;
			           EscaparSQL(THIS.this_cCidChaves) + "," + ;
			           EscaparSQL(LEFT(ALLTRIM(THIS.this_cCodigo), 4)) + "," + ;
			           EscaparSQL(LEFT(ALLTRIM(THIS.this_cDescricao), 20)) + "," + ;
			           EscaparSQL(THIS.this_cNivel) + ;
			           ")"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("INSERT")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao inserir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao inserir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Atualizar - UPDATE na tabela SigLcNv4
	*====================================================================
	PROTECTED PROCEDURE Atualizar()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.MontarXMLNiveis()

			loc_cSQL = "UPDATE SigLcNv4 SET" + ;
			           " cods = " + EscaparSQL(LEFT(ALLTRIM(THIS.this_cCodigo), 4)) + "," + ;
			           " descs = " + EscaparSQL(LEFT(ALLTRIM(THIS.this_cDescricao), 20)) + "," + ;
			           " nivel = " + EscaparSQL(THIS.this_cNivel) + ;
			           " WHERE RTRIM(cidchaves) = " + EscaparSQL(ALLTRIM(THIS.this_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("UPDATE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao atualizar n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao atualizar n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* ExecutarExclusao - DELETE da tabela SigLcNv4
	*====================================================================
	PROTECTED PROCEDURE ExecutarExclusao()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "DELETE FROM SigLcNv4 WHERE RTRIM(cidchaves) = " + ;
			           EscaparSQL(ALLTRIM(THIS.this_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("DELETE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao excluir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao excluir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

ENDDEFINE

