# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (2)
- [GRID-HEADER] Header Caption 'Descrição' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Localização, Código, . Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Descrição' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Localização, Código, . Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES VISUAIS
- [ALINHAMENTO] Botoes cmd_4c_* com Top diferente no mesmo grupo horizontal
  - Identificar Top mais frequente no grupo, alinhar os desalinhados
- [ALINHAMENTO-CONTAINER] Botoes no mesmo container cnt_4c_* com Top diferente
- [TITULO-NAO-PROPAGADO] Caption do form nao propagado para lbl_4c_Sombra/lbl_4c_Titulo
- [CHECKBOX-TIPO] CheckBox.Value tipo inconsistente (.F. vs 0/1)
- [FONTNAME-ERRADO] FontName 'Comic Sans MS' numa tela cujo dump legado NAO declara essa fonte - trocar por 'Tahoma' SO nas linhas apontadas, nunca "todas as ocorrencias" (Erro178: o legado do SIGCDPRO declara Comic Sans MS nos 8 botoes de navegacao, e a troca em massa virou regressao de PILAR 1)

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos


## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcNv2.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (1380 linhas total):

*-- Linhas 47 a 56:
47:                     "FormSigLcNv2.InicializarForm")
48:             ELSE
49:                 THIS.ConfigurarPageFrame()
50:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
51:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
52:                 THIS.pgf_4c_Paginas.Visible = .T.
53:                 THIS.pgf_4c_Paginas.ActivePage = 1
54:                 THIS.this_cModoAtual = "LISTA"
55: 
56:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI

*-- Linhas 80 a 99:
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

*-- Linhas 114 a 151:
114:         *-- Container Cabecalho (cntSombra no legado) - Top=2+29=31
115:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
116:         WITH loc_oPagina.cnt_4c_Cabecalho
117:             .Top         = 31
118:             .Left        = 0
119:             .Width       = THIS.Width
120:             .Height      = 80
121:             .BackColor   = RGB(100, 100, 100)
122:             .BorderWidth = 0
123:             .Visible     = .T.
124:         ENDWITH
125: 
126:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
127:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
128:             .Caption   = THIS.Caption
129:             .Top       = 15
130:             .Left      = 10
131:             .Width     = 769
132:             .Height    = 40
133:             .FontName  = "Tahoma"
134:             .FontSize  = 16
135:             .FontBold  = .T.
136:             .ForeColor = RGB(0, 0, 0)
137:             .BackStyle = 0
138:             .AutoSize  = .F.
139:             .Visible   = .T.
140:         ENDWITH
141: 
142:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
143:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
144:             .Caption   = THIS.Caption
145:             .Top       = 18
146:             .Left      = 10
147:             .Width     = 769
148:             .Height    = 46
149:             .FontName  = "Tahoma"
150:             .FontSize  = 16
151:             .FontBold  = .T.

*-- Linhas 158 a 182:
158:         *-- Container Botoes CRUD (Grupo_op no legado) - canonico Left=542, Top=29
159:         loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
160:         WITH loc_oPagina.cnt_4c_Botoes
161:             .Top         = 29
162:             .Left        = 542
163:             .Width       = 390
164:             .Height      = 85
165:             .BackStyle   = 0
166:             .BorderWidth = 0
167:             .Visible     = .T.
168:         ENDWITH
169: 
170:         *-- Botao Incluir (Left=5)
171:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Incluir", "CommandButton")
172:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir
173:             .Caption         = "Incluir"
174:             .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
175:             .PicturePosition = 13
176:             .Top             = 5
177:             .Left            = 5
178:             .Width           = 75
179:             .Height          = 75
180:             .FontName        = "Tahoma"
181:             .FontBold        = .T.
182:             .FontItalic      = .T.

*-- Linhas 190 a 207:
190:             .AutoSize        = .F.
191:             .Visible         = .T.
192:         ENDWITH
193:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
194: 
195:         *-- Botao Visualizar (Left=80)
196:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
197:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
198:             .Caption         = "Visualizar"
199:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
200:             .PicturePosition = 13
201:             .Top             = 5
202:             .Left            = 80
203:             .Width           = 75
204:             .Height          = 75
205:             .FontName        = "Tahoma"
206:             .FontBold        = .T.
207:             .FontItalic      = .T.

*-- Linhas 215 a 232:
215:             .AutoSize        = .F.
216:             .Visible         = .T.
217:         ENDWITH
218:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
219: 
220:         *-- Botao Alterar (Left=155)
221:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
222:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
223:             .Caption         = "Alterar"
224:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
225:             .PicturePosition = 13
226:             .Top             = 5
227:             .Left            = 155
228:             .Width           = 75
229:             .Height          = 75
230:             .FontName        = "Tahoma"
231:             .FontBold        = .T.
232:             .FontItalic      = .T.

*-- Linhas 240 a 257:
240:             .AutoSize        = .F.
241:             .Visible         = .T.
242:         ENDWITH
243:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
244: 
245:         *-- Botao Excluir (Left=230)
246:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
247:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
248:             .Caption         = "Excluir"
249:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
250:             .PicturePosition = 13
251:             .Top             = 5
252:             .Left            = 230
253:             .Width           = 75
254:             .Height          = 75
255:             .FontName        = "Tahoma"
256:             .FontBold        = .T.
257:             .FontItalic      = .T.

*-- Linhas 265 a 282:
265:             .AutoSize        = .F.
266:             .Visible         = .T.
267:         ENDWITH
268:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
269: 
270:         *-- Botao Buscar (Left=305)
271:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
272:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
273:             .Caption         = "Buscar"
274:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
275:             .PicturePosition = 13
276:             .Top             = 5
277:             .Left            = 305
278:             .Width           = 75
279:             .Height          = 75
280:             .FontName        = "Tahoma"
281:             .FontBold        = .T.
282:             .FontItalic      = .T.

*-- Linhas 290 a 319:
290:             .AutoSize        = .F.
291:             .Visible         = .T.
292:         ENDWITH
293:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
294: 
295:         *-- Container Saida - PADRAO CANONICO (prevalece sobre legado, CLAUDE.md regra #10)
296:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
297:         WITH loc_oPagina.cnt_4c_Saida
298:             .Top         = 29
299:             .Left        = 917
300:             .Width       = 90
301:             .Height      = 85
302:             .BackStyle   = 0
303:             .BorderWidth = 0
304:             .Visible     = .T.
305:         ENDWITH
306: 
307:         *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
308:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
309:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
310:             .Caption         = "Encerrar"
311:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
312:             .PicturePosition = 13
313:             .Top             = 5
314:             .Left            = 5
315:             .Width           = 75
316:             .Height          = 75
317:             .FontName        = "Tahoma"
318:             .FontBold        = .T.
319:             .FontItalic      = .T.

*-- Linhas 327 a 345:
327:             .AutoSize        = .F.
328:             .Visible         = .T.
329:         ENDWITH
330:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
331: 
332:         *-- Grid de listagem (Top=117=88+29, Left=26, Width=890, Height=498)
333:         *-- Colunas Cods/Descs per Init.pColuna do legado (widths 080/150)
334:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
335:         loc_oGrid = loc_oPagina.grd_4c_Lista
336:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
337:         loc_oGrid.ColumnCount = 2
338:         WITH loc_oGrid
339:             .Top                = 117
340:             .Left               = 26
341:             .Width              = 890
342:             .Height             = 498
343:             .FontName           = "Verdana"
344:             .FontSize           = 8
345:             .ForeColor          = RGB(90, 90, 90)

*-- Linhas 356 a 366:
356:             .ReadOnly           = .T.
357:             .Visible            = .T.
358:             .Column1.Width           = 80
359:             .Column1.Header1.Caption = "C" + CHR(243) + "digo"
360:             .Column2.Width           = 150
361:             .Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
362:         ENDWITH
363:         BINDEVENT(loc_oGrid, "DblClick", THIS, "BtnVisualizarClick")
364: 
365:         THIS.TornarControlesVisiveis(loc_oPagina)
366:     ENDPROC

*-- Linhas 381 a 418:
381:         *-- de botao (Top 29..33) sao criados DEPOIS para desenhar por cima.
382:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
383:         WITH loc_oPagina.cnt_4c_Cabecalho
384:             .Top         = 29
385:             .Left        = 0
386:             .Width       = THIS.Width
387:             .Height      = 80
388:             .BackColor   = RGB(100, 100, 100)
389:             .BorderWidth = 0
390:             .Visible     = .T.
391:         ENDWITH
392: 
393:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
394:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
395:             .Caption   = THIS.Caption
396:             .Top       = 15
397:             .Left      = 10
398:             .Width     = 769
399:             .Height    = 40
400:             .FontName  = "Tahoma"
401:             .FontSize  = 16
402:             .FontBold  = .T.
403:             .ForeColor = RGB(0, 0, 0)
404:             .BackStyle = 0
405:             .AutoSize  = .F.
406:             .Visible   = .T.
407:         ENDWITH
408: 
409:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
410:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
411:             .Caption   = THIS.Caption
412:             .Top       = 18
413:             .Left      = 10
414:             .Width     = 769
415:             .Height    = 46
416:             .FontName  = "Tahoma"
417:             .FontSize  = 16
418:             .FontBold  = .T.

*-- Linhas 426 a 451:
426:         *-- Criado DEPOIS do cabecalho para desenhar por cima (regra #11)
427:         loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
428:         WITH loc_oPagina.cnt_4c_BotoesAcao
429:             .Top         = 33
430:             .Left        = 842
431:             .Width       = 160
432:             .Height      = 85
433:             .BackStyle = 0
434:             .BackColor   = RGB(255, 255, 255)
435:             .BorderWidth = 0
436:             .Visible     = .T.
437:         ENDWITH
438: 
439:         *-- Botao Confirmar (Grupo_Salva.Salva no legado, Left=5)
440:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
441:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
442:             .Caption         = "Confirmar"
443:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
444:             .PicturePosition = 13
445:             .Top             = 5
446:             .Left            = 5
447:             .Width           = 75
448:             .Height          = 75
449:             .FontName        = "Tahoma"
450:             .FontBold        = .T.
451:             .FontItalic      = .T.

*-- Linhas 459 a 476:
459:             .AutoSize        = .F.
460:             .Visible         = .T.
461:         ENDWITH
462:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
463: 
464:         *-- Botao Cancelar (Grupo_Salva.Cancelar no legado, Left=80)
465:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
466:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
467:             .Caption         = "Encerrar"
468:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
469:             .PicturePosition = 13
470:             .Top             = 5
471:             .Left            = 80
472:             .Width           = 75
473:             .Height          = 75
474:             .FontName        = "Tahoma"
475:             .FontBold        = .T.
476:             .FontItalic      = .T.

*-- Linhas 484 a 500:
484:             .AutoSize        = .F.
485:             .Visible         = .T.
486:         ENDWITH
487:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
488: 
489:         *-- Label "Codigo :" (Say1 no legado, Top=141+29=170) - classe say
490:         *-- pura: sem Width/Alignment no dump -> AutoSize/esquerda (regra #23)
491:         loc_oPagina.AddObject("lbl_4c_Label1", "Label")
492:         WITH loc_oPagina.lbl_4c_Label1
493:             .Caption   = "C" + CHR(243) + "digo :"
494:             .Top       = 170
495:             .Left      = 396
496:             .Width     = 43
497:             .Height    = 17
498:             .Alignment = 0
499:             .FontName  = "Tahoma"
500:             .FontSize  = 8

*-- Linhas 509 a 535:
509:         *-- char(2), chave de negocio (getCods.plprocurar = .T. no legado)
510:         loc_oPagina.AddObject("txt_4c_Codigo", "TextBox")
511:         WITH loc_oPagina.txt_4c_Codigo
512:             .Top           = 166
513:             .Left          = 443
514:             .Width         = 31
515:             .Height        = 24
516:             .MaxLength     = 2
517:             .Format        = "K!"
518:             .SpecialEffect = 1
519:             .FontName      = "Tahoma"
520:             .FontSize      = 8
521:             .Value         = ""
522:             .Visible       = .T.
523:         ENDWITH
524: 
525:         *-- Label "Descricao :" (Say2 no legado, Top=167+29=196)
526:         loc_oPagina.AddObject("lbl_4c_Label2", "Label")
527:         WITH loc_oPagina.lbl_4c_Label2
528:             .Caption   = "Descri" + CHR(231) + CHR(227) + "o :"
529:             .Top       = 196
530:             .Left      = 383
531:             .Width     = 56
532:             .Height    = 17
533:             .Alignment = 0
534:             .FontName  = "Tahoma"
535:             .FontSize  = 8

*-- Linhas 543 a 552:
543:         *-- TextBox Descricao (getDescs no legado, Top=163+29=192) - SigLcNv2.descs char(20)
544:         loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
545:         WITH loc_oPagina.txt_4c_Descricao
546:             .Top           = 192
547:             .Left          = 443
548:             .Width         = 179
549:             .Height        = 24
550:             .MaxLength     = 20
551:             .Format        = "K!"
552:             .SpecialEffect = 1

*-- Linhas 558 a 582:
558: 
559:         *-- Grade de Niveis (grdNivel no legado, Top=190+29=219, Left=357,
560:         *-- Width=320, Height=387). Mostra TODOS os niveis de SigLcNv1,
561:         *-- marcados (checkbox) conforme o XML gravado em Nivel. NAO vincula
562:         *-- RecordSource/ControlSource aqui: cursor_4c_Niveis so existe apos
563:         *-- SigLcNv2BO.CarregarGradeNiveis() rodar (CarregarGradeNiveis do
564:         *-- Form, chamado por Incluir/Alterar/Visualizar) - bind fica la.
565:         loc_oPagina.AddObject("grd_4c_Dados", "Grid")
566:         loc_oGrid = loc_oPagina.grd_4c_Dados
567: 
568:         *-- DESFAZER auto-bind ANTES do ColumnCount (regra #18 - grid nasce
569:         *-- ligado ao alias da work area corrente; com coluna ja vinculada a
570:         *-- campo incompativel, o AddObject do CheckBox na Column3 estoura
571:         *-- "Data type mismatch" e InicializarForm devolve .F.)
572:         loc_oGrid.RecordSourceType = 1
573:         loc_oGrid.RecordSource     = ""
574: 
575:         WITH loc_oGrid
576:             .Top           = 219
577:             .Left          = 357
578:             .Width         = 320
579:             .Height        = 387
580:             .FontName      = "Tahoma"
581:             .FontSize      = 8
582:             .DeleteMark    = .F.

*-- Linhas 600 a 608:
600:             .Header1.FontName  = "Tahoma"
601:             .Header1.FontSize  = 8
602:             .Header1.Alignment = 2
603:             .Header1.Caption   = "Localiza" + CHR(231) + CHR(227) + "o"
604:             .Text1.FontName    = "Tahoma"
605:             .Text1.FontSize    = 8
606:             .Text1.Alignment   = 3
607:             .Text1.BorderStyle = 0
608:             .Text1.Margin      = 0

*-- Linhas 622 a 674:
622:             .Header1.FontName  = "Tahoma"
623:             .Header1.FontSize  = 8
624:             .Header1.Alignment = 2
625:             .Header1.Caption   = "C" + CHR(243) + "digo"
626:             .Text1.FontName    = "Tahoma"
627:             .Text1.FontSize    = 8
628:             .Text1.BorderStyle = 0
629:             .Text1.Margin      = 0
630:             .Text1.ReadOnly    = .T.
631:             .Text1.ForeColor   = RGB(0, 0, 0)
632:             .Text1.BackColor   = RGB(255, 255, 255)
633:         ENDWITH
634: 
635:         *-- Column3 - Marcas (checkbox). ColumnOrder=1 (1a posicao visual -
636:         *-- igual ao legado, onde Column3.ControlSource=Marcas eh a 1a col)
637:         WITH loc_oGrid.Column3
638:             .FontName         = "Tahoma"
639:             .FontSize         = 8
640:             .ColumnOrder      = 1
641:             .Width            = 17
642:             .Header1.FontName = "Tahoma"
643:             .Header1.FontSize = 8
644:             .Header1.Caption  = ""
645:         ENDWITH
646: 
647:         *-- CheckBox via AddObject + CurrentControl (regra #18) - sem isto a
648:         *-- coluna continua desenhando Text1 e o checkbox nunca aparece.
649:         loc_oGrid.Column3.AddObject("chk_4c_Check1", "CheckBox")
650:         WITH loc_oGrid.Column3.chk_4c_Check1
651:             .Top       = 1
652:             .Left      = 1
653:             .Height    = 14
654:             .Width     = 14
655:             .FontName  = "Tahoma"
656:             .FontSize  = 8
657:             .Alignment = 0
658:             .Caption   = ""
659:             *-- .Value NUMERICO: a coluna liga em cursor_4c_Niveis.Marcas
660:             *-- N(1,0) - CheckBox nasce com .Value LOGICO (.F.) e, sem isto,
661:             *-- o bind do ControlSource estoura "Data type mismatch".
662:             .Value     = 0
663:             .Visible   = .T.
664:         ENDWITH
665:         loc_oGrid.Column3.CurrentControl = "chk_4c_Check1"
666:         loc_oGrid.Column3.Sparse         = .F.
667:         loc_oGrid.Column3.ReadOnly       = .F.
668: 
669:         *-- Toggle do checkbox (Check1.Click/MouseDown/MouseUp/KeyPress do
670:         *-- legado): o Click nativo eh suprimido (NODEFAULT) e o valor
671:         *-- alterna por codigo no KeyPress (Enter/Espaco) - MouseUp simula
672:         *-- Enter para o clique do mouse tambem alternar.
673:         BINDEVENT(loc_oGrid.Column3.chk_4c_Check1, "Click",     THIS, "ChkNivelClick")
674:         BINDEVENT(loc_oGrid.Column3.chk_4c_Check1, "MouseDown", THIS, "ChkNivelMouseDown")

*-- Linhas 735 a 744:
735:                 loc_oGrid.Column2.Width = 150
736: 
737:                 *-- Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
738:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
739:                 loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
740:                 loc_lResultado = .T.
741:             ENDIF
742: 
743:         CATCH TO loException
744:             MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;

*-- Linhas 807 a 834:
807:         *-- AddObject na Column3 (o CurrentControl seguinte estouraria
808:         *-- "Unknown member CHK_4C_CHECK1" e a marcacao sumiria da tela).
809:         *-- Column3 volta para Text1 porque RecordSource auto-liga por
810:         *-- POSICAO: com o CheckBox como CurrentControl, a 3a posicao do
811:         *-- cursor (descs, char) colide com o Value numerico - "Data type
812:         *-- mismatch".
813:         loc_oGrid.Column3.CurrentControl = "Text1"
814:         loc_oGrid.RecordSource = ""
815: 
816:         IF THIS.this_oBusinessObject.CarregarGradeNiveis()
817:             loc_oGrid.RecordSource = "cursor_4c_Niveis"
818:             loc_oGrid.Column1.ControlSource = "cursor_4c_Niveis.descs"
819:             loc_oGrid.Column2.ControlSource = "cursor_4c_Niveis.cods"
820:             loc_oGrid.Column3.ControlSource = "cursor_4c_Niveis.Marcas"
821: 
822:             loc_oGrid.Column1.Width           = 228
823:             loc_oGrid.Column1.Header1.Caption = "Localiza" + CHR(231) + CHR(227) + "o"
824: 
825:             loc_oGrid.Column2.Width           = 50
826:             loc_oGrid.Column2.Header1.Caption = "C" + CHR(243) + "digo"
827: 
828:             loc_oGrid.Column3.Width           = 17
829:             loc_oGrid.Column3.Header1.Caption = ""
830:             loc_oGrid.Column3.CurrentControl  = "chk_4c_Check1"
831:             loc_oGrid.Column3.Sparse          = .F.
832: 
833:             SELECT cursor_4c_Niveis
834:             GO TOP

*-- Linhas 841 a 849:
841:     ENDPROC
842: 
843:     *===========================================================================
844:     * ChkNivelClick/MouseDown/MouseUp/KeyPress - toggle do checkbox Marcas
845:     * (Column3.Check1 do legado). O Click/MouseDown nativos sao suprimidos
846:     * (NODEFAULT) e o valor alterna por codigo no KeyPress (Enter/Espaco);
847:     * MouseUp simula Enter para o clique do mouse tambem alternar.
848:     *===========================================================================
849:     PROCEDURE ChkNivelClick()

*-- Linhas 931 a 939:
931:         loc_oPagina.txt_4c_Descricao.Enabled = par_lHabilitar AND ;
932:             INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
933: 
934:         loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = par_lHabilitar
935:     ENDPROC
936: 
937:     *===========================================================================
938:     * PosicionarFocoDados - Do Case do fim de Pagina.Lista.Grupo_op.Click
939:     * (SIGLCNV2.SCX):

*-- Linhas 956 a 968:
956:                 loc_oAlvo = loc_oPagina.txt_4c_Descricao
957: 
958:             OTHERWISE
959:                 loc_oAlvo = loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
960:         ENDCASE
961: 
962:         IF VARTYPE(loc_oAlvo) = "O" AND !(loc_oAlvo.Enabled AND loc_oAlvo.Visible)
963:             loc_oAlvo = loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
964:         ENDIF
965: 
966:         IF VARTYPE(loc_oAlvo) = "O" AND loc_oAlvo.Enabled AND loc_oAlvo.Visible
967:             loc_oAlvo.SetFocus()
968:         ENDIF

*-- Linhas 1024 a 1032:
1024:     * Page2 (Dados): Confirmar desabilitado em VISUALIZAR (padrao do sistema
1025:     * novo para o modo consulta - PosicionarFocoDados conta com isso);
1026:     * Cancelar SEMPRE habilitado, senao o usuario fica preso na ficha.
1027:     * Grade de niveis: a coluna do CheckBox (Marcas) so aceita clique em
1028:     * INCLUIR/ALTERAR - Column3.Check1.When do legado eh
1029:     * InList(pcEscolha,'INSERIR','ALTERAR'). Column.ReadOnly DEPOIS do
1030:     * Grid.ReadOnly (regra #18 - o do grid propaga e sobrescreve a coluna).
1031:     *
1032:     * PUBLIC: TesteAutomatico.prg chama THIS.oForm.AjustarBotoesPorModo() de

*-- Linhas 1045 a 1067:
1045:                 RECCOUNT("cursor_4c_Dados") > 0 AND !EOF("cursor_4c_Dados")
1046: 
1047:             WITH loc_oPg1.cnt_4c_Botoes
1048:                 .cmd_4c_Incluir.Enabled    = loc_lLista
1049:                 .cmd_4c_Visualizar.Enabled = loc_lTemRegistro
1050:                 .cmd_4c_Alterar.Enabled    = loc_lTemRegistro
1051:                 .cmd_4c_Excluir.Enabled    = loc_lTemRegistro
1052:                 .cmd_4c_Buscar.Enabled     = loc_lLista
1053:                 .Visible                   = .T.
1054:             ENDWITH
1055: 
1056:             *-- Encerrar NUNCA desabilita: eh a unica saida da tela
1057:             loc_oPg1.cnt_4c_Saida.cmd_4c_Encerrar.Enabled = .T.
1058:             loc_oPg1.cnt_4c_Saida.Visible                 = .T.
1059: 
1060:             WITH loc_oPg2.cnt_4c_BotoesAcao
1061:                 .cmd_4c_Confirmar.Enabled = (THIS.this_cModoAtual != "VISUALIZAR")
1062:                 .cmd_4c_Cancelar.Enabled  = .T.
1063:                 .Visible                  = .T.
1064:             ENDWITH
1065: 
1066:             loc_lEditando = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
1067:             loc_oGrid     = loc_oPg2.grd_4c_Dados


### BO (C:\4c\projeto\app\classes\SigLcNv2BO.prg):
*====================================================================
* SigLcNv2BO.prg
*
* Business Object para Cadastro de Nivel de Localizacao
* Tabela principal: SigLcNv2 (cidchaves PK Fortyus, cods chave de negocio)
* Nivel (text) guarda em XML os registros marcados de SigLcNv1
* (fCursorToXml/fXmlToCursor - ver MontaGradeNivel no form)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcNv2BO AS BusinessBase

    *-- Propriedades da entidade (SigLcNv2)
    this_cCidchaves = ""   && cidchaves char(20) - PK tecnica (UUID fUniqueIds)
    this_cCods      = ""   && cods char(2)       - codigo
    this_cDescs     = ""   && descs char(20)     - descricao
    this_cNivel     = ""   && nivel text         - XML dos niveis marcados (CrSigLcNv1)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigLcNv2"
        THIS.this_cCampoChave = "cidchaves"
        RETURN .T.
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidchaves)
    ENDPROC

    *====================================================================
    * LimparDados - Limpa propriedades da entidade (chamado por
    * NovoRegistro/CancelarEdicao da BusinessBase). Sem este override,
    * this_cCidchaves/this_cNivel de um registro anterior (Alterar/
    * Visualizar) vazam para o proximo Incluir.
    *====================================================================
    PROCEDURE LimparDados()
        DODEFAULT()
        THIS.this_cCidchaves = ""
        THIS.this_cCods      = ""
        THIS.this_cDescs     = ""
        THIS.this_cNivel     = ""
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Mapeia campos do cursor crSigLcNv2 para as
    * propriedades do BO
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidchaves = NVL(cidchaves, "")
            THIS.this_cCods      = NVL(cods, "")
            THIS.this_cDescs     = NVL(descs, "")
            THIS.this_cNivel     = NVL(nivel, "")
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * ValidarDados - Transcrito de Pagina.Dados.Grupo_Salva.Salva.Click
    * (SIGLCNV2.SCX):
    *   1) Codigo obrigatorio ("Codigo Invalido!!!")
    *   2) Descricao obrigatoria ("Descricao Invalida!!!")
    *   3) Em INSERIR, nao pode existir outro registro com o mesmo Codigo
    *      (lcQuery "Select Cods From SigLcNv2 Where Cods = ...")
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cSQL, loc_nResultado
        loc_lValido = .T.

        IF EMPTY(ALLTRIM(THIS.this_cCods))
            THIS.this_cMensagemErro = "C" + CHR(243) + "digo Inv" + CHR(225) + "lido!!!"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND EMPTY(ALLTRIM(THIS.this_cDescs))
            THIS.this_cMensagemErro = "Descri" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND THIS.this_lNovoRegistro
            TRY
                loc_cSQL = "SELECT Cods FROM SigLcNv2 WHERE Cods = " + EscaparSQL(ALLTRIM(THIS.this_cCods))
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
    * MontarXMLNiveis - Serializa cursor_4c_Niveis (grade de marcacao da
    * Page2, montada por CarregarGradeNiveis) para this_cNivel. Transcrito
    * de Pagina.Dados.Grupo_Salva.Salva.Click (SIGLCNV2.SCX):
    *   Replace all PkChaves With lcChaves in CrSigLcNv1
    *   = fCursorToXml('CrSigLcNv1', @lcXML, .f., .f., 0)
    * CURSORTOXML com SCHEMA (nSchemaFlag=1): sem schema, XMLTOCURSOR
    * (fxmltocursor.prg, regra #27) infere tipo pelo conteudo e estraga
    * zero a esquerda / vira Logico - quem grava tem de gravar com schema.
    *====================================================================
    PROTECTED PROCEDURE MontarXMLNiveis()
        LOCAL loc_cXML
        loc_cXML = ""

        IF USED("cursor_4c_Niveis")
            SELECT cursor_4c_Niveis
            REPLACE ALL pkchaves WITH PADR(THIS.this_cCidchaves, 20)
            GO TOP
            CURSORTOXML("cursor_4c_Niveis", "loc_cXML", 1, 512, 1, "SchNiveis")
        ENDIF

        THIS.this_cNivel = loc_cXML
    ENDPROC

    *====================================================================
    * Inserir - INSERT em SigLcNv2. Gera cidchaves via fUniqueIds()
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cCidchaves = fUniqueIds()
            THIS.MontarXMLNiveis()

            loc_cSQL = "INSERT INTO SigLcNv2 (cidchaves, cods, descs, nivel) VALUES (" + ;
                EscaparSQL(THIS.this_cCidchaves)      + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCods))  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cDescs)) + ", " + ;
                EscaparSQL(THIS.this_cNivel)          + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE em SigLcNv2 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.MontarXMLNiveis()

            loc_cSQL = "UPDATE SigLcNv2 SET" + ;
                " cods = "  + EscaparSQL(ALLTRIM(THIS.this_cCods))  + "," + ;
                " descs = " + EscaparSQL(ALLTRIM(THIS.this_cDescs)) + "," + ;
                " nivel = " + EscaparSQL(THIS.this_cNivel) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - DELETE em SigLcNv2 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigLcNv2 WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao excluir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Lista registros no cursor_4c_Dados (grid da Lista).
    * Fiel ao legado (AddCursor), ordenado por Cods (campo de
    * busca/procura - getCods.plprocurar = .T., msv_procurar faz
    * LocateCursor por Cods). Nivel (memo XML) nao entra na lista.
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs FROM SigLcNv2"

            IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY cods"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega um registro pela chave primaria
    * (cidchaves). Inclui Nivel (XML das marcas de SigLcNv1) para
    * reconstruir a grade de marcacao no form.
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCidchaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs, nivel FROM SigLcNv2" + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(par_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
                loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                THIS.this_lNovoRegistro = .F.
            ENDIF

            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarGradeNiveis - Monta cursor_4c_Niveis com TODOS os niveis
    * de SigLcNv1 (Marcas=0) e sobrepoe as marcas gravadas em
    * this_cNivel (XML). Transcrito de montagradenivel +
    * Pagina.Lista.Grupo_op.Click (SIGLCNV2.SCX):
    *   Select 0 as Marcas, Cods, Descs, cidchaves, Space(20) as PkChaves
    *       from SigLcNv1
    *   (If Not Empty(Nivel)) fXmlToCursor + Update ... Set Marcas Where Cods
    * Chamado pelo Form ao entrar na Page2 (Incluir/Alterar/Visualizar).
    *====================================================================
    PROCEDURE CarregarGradeNiveis()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cCods, loc_lMarcado
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT CAST(0 AS INT) AS Marcas, cods, descs, cidchaves," + ;
                " CAST(SPACE(20) AS CHAR(20)) AS pkchaves FROM SigLcNv1 ORDER BY cods"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_NiveisSQL")

            IF loc_nResultado >= 0
                *-- Cursor de SQL pass-through nasce SOMENTE-LEITURA: o
                *-- CheckBox da Column3 (Marcas) renderiza mas a celula nunca
                *-- entra em edicao, e o UPDATE das marcas abaixo, o REPLACE
                *-- do toggle (ChkNivelKeyPress) e o REPLACE ALL de pkchaves
                *-- em MontarXMLNiveis estourariam "cursor is read-only".
                *-- Converter para cursor LOCAL READWRITE (a grade eh
                *-- desvinculada pelo Form ANTES desta chamada, senao fechar
                *-- o alias destruiria o chk_4c_Check1 da Column3).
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
                        loc_cCods = PADR(NVL(cursor_4c_NiveisAux.Cods, ""), 2)

                        IF VARTYPE(cursor_4c_NiveisAux.Marcas) = "L"
                            loc_lMarcado = cursor_4c_NiveisAux.Marcas
                        ELSE
                            loc_lMarcado = (NVL(cursor_4c_NiveisAux.Marcas, 0) <> 0)
                        ENDIF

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

ENDDEFINE

