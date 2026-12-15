# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (2)
- [LAYOUT-POSITION] Controle 'Cancela' (parent: SIGIDISC.Pagina.Lista.Cnt_Copia): Top original=160 vs migrado 'cmd_4c_Cancelar' Top=5 (diff=155px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Cancela' (parent: SIGIDISC.Pagina.Lista.Cnt_Copia): Left original=261 vs migrado 'cmd_4c_Cancelar' Left=80 (diff=181px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigIdIsc.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (2259 linhas total):

*-- Linhas 69 a 80:
69:             ELSE
70:                 THIS.ConfigurarPageFrame()
71: 
72:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
73:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
74:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
75:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
76: 
77:                 THIS.pgf_4c_Paginas.Visible   = .T.
78:                 THIS.pgf_4c_Paginas.ActivePage = 1
79:                 THIS.this_cModoAtual          = "LISTA"
80: 

*-- Linhas 102 a 121:
102: 
103:         WITH loc_oPgf
104:             .PageCount = 2
105:             .Top       = -29
106:             .Left      = 0
107:             .Width     = THIS.Width
108:             .Height    = THIS.Height + 29
109:             .Tabs      = .F.
110:             .Visible   = .T.
111: 
112:             .Page1.Caption   = "Lista"
113:             .Page1.BackColor = RGB(100, 100, 100)
114:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
115: 
116:             .Page2.Caption   = "Dados"
117:             .Page2.BackColor = RGB(100, 100, 100)
118:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
119:         ENDWITH
120: 
121:         THIS.ConfigurarPaginaLista()

*-- Linhas 134 a 172:
134:         loc_oPg1.AddObject("cnt_4c_Cabecalho", "Container")
135:         loc_oCab = loc_oPg1.cnt_4c_Cabecalho
136:         WITH loc_oCab
137:             .Top         = 29
138:             .Left        = 0
139:             .Width       = THIS.Width
140:             .Height      = 80
141:             .BackColor   = RGB(100, 100, 100)
142:             .BorderWidth = 0
143:             .Visible     = .T.
144:         ENDWITH
145: 
146:         loc_oCab.AddObject("lbl_4c_Sombra", "Label")
147:         WITH loc_oCab.lbl_4c_Sombra
148:             .AutoSize  = .F.
149:             .Caption   = THIS.Caption
150:             .Top       = 15
151:             .Left      = 10
152:             .Width     = THIS.Width
153:             .Height    = 40
154:             .FontName  = "Tahoma"
155:             .FontSize  = 16
156:             .FontBold  = .T.
157:             .ForeColor = RGB(0, 0, 0)
158:             .BackStyle = 0
159:             .Visible   = .T.
160:         ENDWITH
161: 
162:         loc_oCab.AddObject("lbl_4c_Titulo", "Label")
163:         WITH loc_oCab.lbl_4c_Titulo
164:             .AutoSize  = .F.
165:             .Caption   = THIS.Caption
166:             .Top       = 18
167:             .Left      = 10
168:             .Width     = THIS.Width
169:             .Height    = 46
170:             .FontName  = "Tahoma"
171:             .FontSize  = 16
172:             .FontBold  = .T.

*-- Linhas 180 a 204:
180:         loc_oPg1.AddObject("cnt_4c_Botoes", "Container")
181:         loc_oBotoes = loc_oPg1.cnt_4c_Botoes
182:         WITH loc_oBotoes
183:             .Top         = 29
184:             .Left        = 542
185:             .Width       = 390
186:             .Height      = 85
187:             .BackStyle   = 0
188:             .BorderWidth = 0
189:             .Visible     = .T.
190:         ENDWITH
191: 
192:         *-- Botao Incluir (legado: Grupo_op, Left canonico=5)
193:         loc_oBotoes.AddObject("cmd_4c_Incluir", "CommandButton")
194:         WITH loc_oBotoes.cmd_4c_Incluir
195:             .Caption         = "Incluir"
196:             .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
197:             .PicturePosition = 13
198:             .Top             = 5
199:             .Left            = 5
200:             .Width           = 75
201:             .Height          = 75
202:             .FontName        = "Tahoma"
203:             .FontBold        = .T.
204:             .FontItalic      = .T.

*-- Linhas 212 a 229:
212:             .AutoSize        = .F.
213:             .Visible         = .T.
214:         ENDWITH
215:         BINDEVENT(loc_oBotoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
216: 
217:         *-- Botao Visualizar (canonico Left=80)
218:         loc_oBotoes.AddObject("cmd_4c_Visualizar", "CommandButton")
219:         WITH loc_oBotoes.cmd_4c_Visualizar
220:             .Caption         = "Visualizar"
221:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
222:             .PicturePosition = 13
223:             .Top             = 5
224:             .Left            = 80
225:             .Width           = 75
226:             .Height          = 75
227:             .FontName        = "Tahoma"
228:             .FontBold        = .T.
229:             .FontItalic      = .T.

*-- Linhas 237 a 254:
237:             .AutoSize        = .F.
238:             .Visible         = .T.
239:         ENDWITH
240:         BINDEVENT(loc_oBotoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
241: 
242:         *-- Botao Alterar (canonico Left=155)
243:         loc_oBotoes.AddObject("cmd_4c_Alterar", "CommandButton")
244:         WITH loc_oBotoes.cmd_4c_Alterar
245:             .Caption         = "Alterar"
246:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
247:             .PicturePosition = 13
248:             .Top             = 5
249:             .Left            = 155
250:             .Width           = 75
251:             .Height          = 75
252:             .FontName        = "Tahoma"
253:             .FontBold        = .T.
254:             .FontItalic      = .T.

*-- Linhas 262 a 279:
262:             .AutoSize        = .F.
263:             .Visible         = .T.
264:         ENDWITH
265:         BINDEVENT(loc_oBotoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
266: 
267:         *-- Botao Excluir (canonico Left=230)
268:         loc_oBotoes.AddObject("cmd_4c_Excluir", "CommandButton")
269:         WITH loc_oBotoes.cmd_4c_Excluir
270:             .Caption         = "Excluir"
271:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
272:             .PicturePosition = 13
273:             .Top             = 5
274:             .Left            = 230
275:             .Width           = 75
276:             .Height          = 75
277:             .FontName        = "Tahoma"
278:             .FontBold        = .T.
279:             .FontItalic      = .T.

*-- Linhas 287 a 306:
287:             .AutoSize        = .F.
288:             .Visible         = .T.
289:         ENDWITH
290:         BINDEVENT(loc_oBotoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
291: 
292:         *-- Botao Buscar (canonico Left=305)
293:         *-- ATENCAO: legado tem PROCEDURE msv_procurar (Seek por Categoria+Grupo+
294:         *-- Conta) => isto eh BUSCA POR EXEMPLO (nao picker FormBuscaAuxiliar)
295:         loc_oBotoes.AddObject("cmd_4c_Buscar", "CommandButton")
296:         WITH loc_oBotoes.cmd_4c_Buscar
297:             .Caption         = "Buscar"
298:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
299:             .PicturePosition = 13
300:             .Top             = 5
301:             .Left            = 305
302:             .Width           = 75
303:             .Height          = 75
304:             .FontName        = "Tahoma"
305:             .FontBold        = .T.
306:             .FontItalic      = .T.

*-- Linhas 314 a 342:
314:             .AutoSize        = .F.
315:             .Visible         = .T.
316:         ENDWITH
317:         BINDEVENT(loc_oBotoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
318: 
319:         *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10, prevalece sobre o legado)
320:         loc_oPg1.AddObject("cnt_4c_Saida", "Container")
321:         WITH loc_oPg1.cnt_4c_Saida
322:             .Top         = 29
323:             .Left        = 917
324:             .Width       = 90
325:             .Height      = 85
326:             .BackStyle   = 0
327:             .BorderWidth = 0
328:             .Visible     = .T.
329:         ENDWITH
330: 
331:         loc_oPg1.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
332:         WITH loc_oPg1.cnt_4c_Saida.cmd_4c_Encerrar
333:             .Caption         = "Encerrar"
334:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
335:             .PicturePosition = 13
336:             .Top             = 5
337:             .Left            = 5
338:             .Width           = 75
339:             .Height          = 75
340:             .FontName        = "Tahoma"
341:             .FontBold        = .T.
342:             .FontItalic      = .T.

*-- Linhas 350 a 367:
350:             .AutoSize        = .F.
351:             .Visible         = .T.
352:         ENDWITH
353:         BINDEVENT(loc_oPg1.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
354: 
355:         *-- Grid de listagem (legado: Grade, pColuna ccats/grupos/contas/coefs/cmoeds/bases)
356:         *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
357:         loc_oPg1.AddObject("grd_4c_Lista", "Grid")
358:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
359:         loc_oPg1.grd_4c_Lista.ColumnCount = 6
360:         WITH loc_oPg1.grd_4c_Lista
361:             .Top                = 117
362:             .Left               = 26
363:             .Width              = 880
364:             .Height             = 498
365:             .FontName           = "Tahoma"
366:             .FontSize           = 8
367:             .ForeColor          = RGB(90, 90, 90)

*-- Linhas 394 a 432:
394:         loc_oPg2.AddObject("cnt_4c_Cabecalho", "Container")
395:         loc_oCab = loc_oPg2.cnt_4c_Cabecalho
396:         WITH loc_oCab
397:             .Top         = 29
398:             .Left        = 0
399:             .Width       = THIS.Width
400:             .Height      = 80
401:             .BackColor   = RGB(100, 100, 100)
402:             .BorderWidth = 0
403:             .Visible     = .T.
404:         ENDWITH
405: 
406:         loc_oCab.AddObject("lbl_4c_Sombra", "Label")
407:         WITH loc_oCab.lbl_4c_Sombra
408:             .AutoSize  = .F.
409:             .Caption   = THIS.Caption
410:             .Top       = 15
411:             .Left      = 10
412:             .Width     = THIS.Width
413:             .Height    = 40
414:             .FontName  = "Tahoma"
415:             .FontSize  = 16
416:             .FontBold  = .T.
417:             .ForeColor = RGB(0, 0, 0)
418:             .BackStyle = 0
419:             .Visible   = .T.
420:         ENDWITH
421: 
422:         loc_oCab.AddObject("lbl_4c_Titulo", "Label")
423:         WITH loc_oCab.lbl_4c_Titulo
424:             .AutoSize  = .F.
425:             .Caption   = THIS.Caption
426:             .Top       = 18
427:             .Left      = 10
428:             .Width     = THIS.Width
429:             .Height    = 46
430:             .FontName  = "Tahoma"
431:             .FontSize  = 16
432:             .FontBold  = .T.

*-- Linhas 440 a 464:
440:         loc_oPg2.AddObject("cnt_4c_BotoesAcao", "Container")
441:         loc_oBotoesAcao = loc_oPg2.cnt_4c_BotoesAcao
442:         WITH loc_oBotoesAcao
443:             .Top         = 33
444:             .Left        = 842
445:             .Width       = 160
446:             .Height      = 85
447:             .BackStyle   = 0
448:             .BorderWidth = 0
449:             .Visible     = .T.
450:         ENDWITH
451: 
452:         *-- Botao Confirmar (legado: Grupo_Salva.Salva, canonico Left=5)
453:         loc_oBotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
454:         WITH loc_oBotoesAcao.cmd_4c_Confirmar
455:             .Caption         = "Confirmar"
456:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
457:             .PicturePosition = 13
458:             .Top             = 5
459:             .Left            = 5
460:             .Width           = 75
461:             .Height          = 75
462:             .FontName        = "Tahoma"
463:             .FontBold        = .T.
464:             .FontItalic      = .T.

*-- Linhas 472 a 519:
472:             .AutoSize        = .F.
473:             .Visible         = .T.
474:         ENDWITH
475:         BINDEVENT(loc_oBotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
476: 
477:         *-- Botao Cancelar (legado: Grupo_Salva.Cancelar, canonico Left=80)
478:         loc_oBotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
479:         WITH loc_oBotoesAcao.cmd_4c_Cancelar
480:             .Caption         = "Encerrar"
481:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
482:             .PicturePosition = 13
483:             .Top             = 5
484:             .Left            = 80
485:             .Width           = 75
486:             .Height          = 75
487:             .FontName        = "Tahoma"
488:             .FontBold        = .T.
489:             .FontItalic      = .T.
490:             .FontSize        = 8
491:             .ForeColor       = RGB(90, 90, 90)
492:             .BackColor       = RGB(255, 255, 255)
493:             .Themes          = .F.
494:             .SpecialEffect   = 0
495:             .MousePointer    = 15
496:             .WordWrap        = .T.
497:             .AutoSize        = .F.
498:             .Visible         = .T.
499:         ENDWITH
500:         BINDEVENT(loc_oBotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
501: 
502:         *-- Campos de dados (Fase 5/8 - PRIMEIRA METADE, transcritos do dump
503:         *-- SIGIDISC.Pagina.Dados.* com compensacao +29 do PageFrame.Top=-29)
504: 
505:         *----------------------------------------------------------------------
506:         * Categoria (ccats) - Say1.top=164+29=193 left=172 | Get_Ccats.top=161+29=190
507:         * left=232 width=52 | Get_Desc_Cats.top=161+29=190 left=285 width=115
508:         * Lookup: fwBuscaExt SigCdCat.cods/descs (implementado em fase de lookups)
509:         *----------------------------------------------------------------------
510:         loc_oPg2.AddObject("lbl_4c_Categoria", "Label")
511:         WITH loc_oPg2.lbl_4c_Categoria
512:             .Caption   = "Categoria : "
513:             .Top       = 193
514:             .Left      = 172
515:             .Width     = 56
516:             .Height    = 15
517:             .FontName  = "Tahoma"
518:             .FontSize  = 8
519:             .FontBold  = .F.

*-- Linhas 527 a 536:
527:         loc_oPg2.AddObject("txt_4c_Categoria", "TextBox")
528:         WITH loc_oPg2.txt_4c_Categoria
529:             .Value         = ""
530:             .Top           = 190
531:             .Left          = 232
532:             .Width         = 52
533:             .Height        = 23
534:             .FontName      = "Tahoma"
535:             .FontSize      = 8
536:             .MaxLength     = 6

*-- Linhas 544 a 553:
544:         loc_oPg2.AddObject("txt_4c_DescCategoria", "TextBox")
545:         WITH loc_oPg2.txt_4c_DescCategoria
546:             .Value         = ""
547:             .Top           = 190
548:             .Left          = 285
549:             .Width         = 115
550:             .Height        = 23
551:             .FontName      = "Tahoma"
552:             .FontSize      = 8
553:             .MaxLength     = 15

*-- Linhas 563 a 575:
563:         * com AutoSize=.T. no dump - usar AutoSize=.F. e Width/Height do dump,
564:         * regra CLAUDE.md #23) - top=187+29=216 left=230 width=141 height=15
565:         *----------------------------------------------------------------------
566:         loc_oPg2.AddObject("lbl_4c_ProcessoGrupoConta", "Label")
567:         WITH loc_oPg2.lbl_4c_ProcessoGrupoConta
568:             .Caption   = "Processo : Grupo / Conta"
569:             .Top       = 216
570:             .Left      = 230
571:             .Width     = 141
572:             .Height    = 15
573:             .FontName  = "Tahoma"
574:             .FontSize  = 8
575:             .FontBold  = .T.

*-- Linhas 581 a 597:
581:         ENDWITH
582: 
583:         *----------------------------------------------------------------------
584:         * Grupo (grupos) - Get_Grupos.top=202+29=231 left=232 width=80
585:         * Get_Desc_Gru.top=202+29=231 left=314 width=150
586:         * Lookup/validacao: fAcessoContab (implementado em fase de lookups)
587:         *----------------------------------------------------------------------
588:         loc_oPg2.AddObject("txt_4c_Grupo", "TextBox")
589:         WITH loc_oPg2.txt_4c_Grupo
590:             .Value         = ""
591:             .Top           = 231
592:             .Left          = 232
593:             .Width         = 80
594:             .Height        = 23
595:             .FontName      = "Tahoma"
596:             .FontSize      = 8
597:             .MaxLength     = 10

*-- Linhas 605 a 614:
605:         loc_oPg2.AddObject("txt_4c_DescGrupo", "TextBox")
606:         WITH loc_oPg2.txt_4c_DescGrupo
607:             .Value         = ""
608:             .Top           = 231
609:             .Left          = 314
610:             .Width         = 150
611:             .Height        = 23
612:             .FontName      = "Tahoma"
613:             .FontSize      = 8
614:             .MaxLength     = 40

*-- Linhas 620 a 636:
620:         ENDWITH
621: 
622:         *----------------------------------------------------------------------
623:         * Conta (contas) - Get_Contas.top=228+29=257 left=232 width=80
624:         * Get_Desc_Con.top=228+29=257 left=314 width=252
625:         * Lookup/validacao: fAcessoContas (implementado em fase de lookups)
626:         *----------------------------------------------------------------------
627:         loc_oPg2.AddObject("txt_4c_Conta", "TextBox")
628:         WITH loc_oPg2.txt_4c_Conta
629:             .Value         = ""
630:             .Top           = 257
631:             .Left          = 232
632:             .Width         = 80
633:             .Height        = 23
634:             .FontName      = "Tahoma"
635:             .FontSize      = 8
636:             .MaxLength     = 10

*-- Linhas 644 a 653:
644:         loc_oPg2.AddObject("txt_4c_DescConta", "TextBox")
645:         WITH loc_oPg2.txt_4c_DescConta
646:             .Value         = ""
647:             .Top           = 257
648:             .Left          = 314
649:             .Width         = 252
650:             .Height        = 23
651:             .FontName      = "Tahoma"
652:             .FontSize      = 8
653:             .MaxLength     = 50

*-- Linhas 659 a 675:
659:         ENDWITH
660: 
661:         *----------------------------------------------------------------------
662:         * Moeda (cmoeds) - Say4.top=263+29=292 left=187 | Get_Cmoeds.top=260+29=289
663:         * left=232 width=31 | Get_Desc_Moe.top=260+29=289 left=266 width=115
664:         * Lookup: fwBuscaExt SigCdMoe.cmoes/dmoes (implementado em fase de lookups)
665:         *----------------------------------------------------------------------
666:         loc_oPg2.AddObject("lbl_4c_Moeda", "Label")
667:         WITH loc_oPg2.lbl_4c_Moeda
668:             .Caption   = "Moeda : "
669:             .Top       = 292
670:             .Left      = 187
671:             .Width     = 41
672:             .Height    = 15
673:             .FontName  = "Tahoma"
674:             .FontSize  = 8
675:             .FontBold  = .F.

*-- Linhas 683 a 692:
683:         loc_oPg2.AddObject("txt_4c_Moeda", "TextBox")
684:         WITH loc_oPg2.txt_4c_Moeda
685:             .Value         = ""
686:             .Top           = 289
687:             .Left          = 232
688:             .Width         = 31
689:             .Height        = 23
690:             .FontName      = "Tahoma"
691:             .FontSize      = 8
692:             .MaxLength     = 3

*-- Linhas 700 a 709:
700:         loc_oPg2.AddObject("txt_4c_DescMoeda", "TextBox")
701:         WITH loc_oPg2.txt_4c_DescMoeda
702:             .Value         = ""
703:             .Top           = 289
704:             .Left          = 266
705:             .Width         = 115
706:             .Height        = 23
707:             .FontName      = "Tahoma"
708:             .FontSize      = 8
709:             .MaxLength     = 15

*-- Linhas 715 a 731:
715:         ENDWITH
716: 
717:         *----------------------------------------------------------------------
718:         * Coeficiente (coefs numeric(7,4)) - Say5.top=291+29=320 left=165
719:         * Get_Coefs.top=288+29=317 left=232 width=70 height=23 (dump declara
720:         * Height=23, Alignment=3, Format="RK", InputMask="999.9999")
721:         *----------------------------------------------------------------------
722:         loc_oPg2.AddObject("lbl_4c_Coeficiente", "Label")
723:         WITH loc_oPg2.lbl_4c_Coeficiente
724:             .Caption   = "Coeficiente : "
725:             .Top       = 320
726:             .Left      = 165
727:             .Width     = 63
728:             .Height    = 15
729:             .FontName  = "Tahoma"
730:             .FontSize  = 8
731:             .FontBold  = .F.

*-- Linhas 739 a 748:
739:         loc_oPg2.AddObject("txt_4c_Coeficiente", "TextBox")
740:         WITH loc_oPg2.txt_4c_Coeficiente
741:             .Value         = 0
742:             .Top           = 317
743:             .Left          = 232
744:             .Width         = 70
745:             .Height        = 23
746:             .Alignment     = 3
747:             .InputMask     = "999.9999"
748:             .FontName      = "Tahoma"

*-- Linhas 756 a 771:
756: 
757:         *----------------------------------------------------------------------
758:         * Base (bases char(1), lista P/Q/V - Format="M" => InputMask eh a LISTA
759:         * de valores validos, regra CLAUDE.md #24) - Say6.top=291+29=320 left=466
760:         * Get_base.top=288+29=317 left=549 width=17
761:         *----------------------------------------------------------------------
762:         loc_oPg2.AddObject("lbl_4c_Base", "Label")
763:         WITH loc_oPg2.lbl_4c_Base
764:             .Caption   = "Base (P,Q,V) : "
765:             .Top       = 320
766:             .Left      = 466
767:             .Width     = 79
768:             .Height    = 15
769:             .FontName  = "Tahoma"
770:             .FontSize  = 8
771:             .FontBold  = .F.

*-- Linhas 779 a 788:
779:         loc_oPg2.AddObject("txt_4c_Base", "TextBox")
780:         WITH loc_oPg2.txt_4c_Base
781:             .Value         = ""
782:             .Top           = 317
783:             .Left          = 549
784:             .Width         = 17
785:             .Height        = 23
786:             .Format    = "M"
787:             .InputMask = "P,Q,V"
788:             .MaxLength     = 1

*-- Linhas 796 a 813:
796:         ENDWITH
797: 
798:         *----------------------------------------------------------------------
799:         * Grupo Financeiro (grufins) - Say8.top=342+29=371 left=138
800:         * Get_Grufins.top=339+29=368 left=232 width=80
801:         * Get_Desc_GruFin.top=339+29=368 left=314 width=150
802:         * Lookup/validacao: fAcessoContab em SigCdGcr (mesma funcao do Grupo)
803:         *----------------------------------------------------------------------
804:         loc_oPg2.AddObject("lbl_4c_GrupoFinanceiro", "Label")
805:         WITH loc_oPg2.lbl_4c_GrupoFinanceiro
806:             .Caption   = "Grupo Financeiro : "
807:             .Top       = 371
808:             .Left      = 138
809:             .Width     = 90
810:             .Height    = 15
811:             .FontName  = "Tahoma"
812:             .FontSize  = 8
813:             .FontBold  = .F.

*-- Linhas 821 a 830:
821:         loc_oPg2.AddObject("txt_4c_GrupoFinanceiro", "TextBox")
822:         WITH loc_oPg2.txt_4c_GrupoFinanceiro
823:             .Value         = ""
824:             .Top           = 368
825:             .Left          = 232
826:             .Width         = 80
827:             .Height        = 23
828:             .FontName      = "Tahoma"
829:             .FontSize      = 8
830:             .MaxLength     = 10

*-- Linhas 838 a 847:
838:         loc_oPg2.AddObject("txt_4c_DescGrupoFinanceiro", "TextBox")
839:         WITH loc_oPg2.txt_4c_DescGrupoFinanceiro
840:             .Value         = ""
841:             .Top           = 368
842:             .Left          = 314
843:             .Width         = 150
844:             .Height        = 23
845:             .FontName      = "Tahoma"
846:             .FontSize      = 8
847:             .MaxLength     = 40

*-- Linhas 853 a 869:
853:         ENDWITH
854: 
855:         *----------------------------------------------------------------------
856:         * Coeficiente de Retrabalho (coefretrs numeric(7,4)) - Say2.top=317+29=346
857:         * left=136 | Get_CoefR.top=314+29=343 left=232 width=70 height=23
858:         * Alignment=3, Format="RK", InputMask="999.9999"
859:         *----------------------------------------------------------------------
860:         loc_oPg2.AddObject("lbl_4c_CoefRetrabalho", "Label")
861:         WITH loc_oPg2.lbl_4c_CoefRetrabalho
862:             .Caption   = "Coef. Retrabalho : "
863:             .Top       = 346
864:             .Left      = 136
865:             .Width     = 92
866:             .Height    = 15
867:             .FontName  = "Tahoma"
868:             .FontSize  = 8
869:             .FontBold  = .F.

*-- Linhas 877 a 886:
877:         loc_oPg2.AddObject("txt_4c_CoefRetrabalho", "TextBox")
878:         WITH loc_oPg2.txt_4c_CoefRetrabalho
879:             .Value         = 0
880:             .Top           = 343
881:             .Left          = 232
882:             .Width         = 70
883:             .Height        = 23
884:             .Alignment     = 3
885:             .InputMask     = "999.9999"
886:             .FontName      = "Tahoma"

*-- Linhas 893 a 938:
893:         ENDWITH
894: 
895:         *----------------------------------------------------------------------
896:         * Secao "Mao de Obra" - Label2.top=368+29=397 left=234 width=73
897:         * Shape5.top=381+29=410 left=232 width=152 height=30 (moldura)
898:         * Say9 "Item :".top=386+29=415 left=239 | get_Cpros.top=384+29=413
899:         * left=272 width=108 - Produto (this_cProduto, FK SigCdPro.CPros)
900:         *----------------------------------------------------------------------
901:         loc_oPg2.AddObject("shp_4c_MaoDeObra", "Shape")
902:         WITH loc_oPg2.shp_4c_MaoDeObra
903:             .Top           = 410
904:             .Left          = 232
905:             .Width         = 152
906:             .Height        = 30
907:             .BackStyle     = 0
908:             .SpecialEffect = 1
909:             .Visible       = .T.
910:         ENDWITH
911: 
912:         loc_oPg2.AddObject("lbl_4c_MaoDeObra", "Label")
913:         WITH loc_oPg2.lbl_4c_MaoDeObra
914:             .Caption   = "M" + CHR(227) + "o de Obra"
915:             .Top       = 397
916:             .Left      = 234
917:             .Width     = 73
918:             .Height    = 15
919:             .FontName  = "Tahoma"
920:             .FontSize  = 8
921:             .FontBold  = .T.
922:             .ForeColor = RGB(90, 90, 90)
923:             .BackStyle = 0
924:             .AutoSize  = .F.
925:             .Alignment = 0
926:             .Visible   = .T.
927:         ENDWITH
928: 
929:         loc_oPg2.AddObject("lbl_4c_ItemMaoDeObra", "Label")
930:         WITH loc_oPg2.lbl_4c_ItemMaoDeObra
931:             .Caption   = "Item : "
932:             .Top       = 415
933:             .Left      = 239
934:             .Width     = 34
935:             .Height    = 15
936:             .FontName  = "Tahoma"
937:             .FontSize  = 8
938:             .FontBold  = .F.

*-- Linhas 946 a 955:
946:         loc_oPg2.AddObject("txt_4c_Produto", "TextBox")
947:         WITH loc_oPg2.txt_4c_Produto
948:             .Value         = ""
949:             .Top           = 413
950:             .Left          = 272
951:             .Width         = 108
952:             .Height        = 23
953:             .FontName      = "Tahoma"
954:             .FontSize      = 8
955:             .MaxLength     = 14

*-- Linhas 961 a 1006:
961:         ENDWITH
962: 
963:         *----------------------------------------------------------------------
964:         * Secao "Material Principal" - Label3.top=368+29=397 left=394 width=100
965:         * Shape4.top=381+29=410 left=392 width=153 height=30 (moldura)
966:         * Say3 "Item :".top=386+29=415 left=399 | Get_mat.top=384+29=413
967:         * left=432 width=108 - Material (this_cMaterial, FK SigCdPro.CPros)
968:         *----------------------------------------------------------------------
969:         loc_oPg2.AddObject("shp_4c_MaterialPrincipal", "Shape")
970:         WITH loc_oPg2.shp_4c_MaterialPrincipal
971:             .Top           = 410
972:             .Left          = 392
973:             .Width         = 153
974:             .Height        = 30
975:             .BackStyle     = 0
976:             .SpecialEffect = 1
977:             .Visible       = .T.
978:         ENDWITH
979: 
980:         loc_oPg2.AddObject("lbl_4c_MaterialPrincipal", "Label")
981:         WITH loc_oPg2.lbl_4c_MaterialPrincipal
982:             .Caption   = "Material Principal"
983:             .Top       = 397
984:             .Left      = 394
985:             .Width     = 100
986:             .Height    = 15
987:             .FontName  = "Tahoma"
988:             .FontSize  = 8
989:             .FontBold  = .T.
990:             .ForeColor = RGB(90, 90, 90)
991:             .BackStyle = 0
992:             .AutoSize  = .F.
993:             .Alignment = 0
994:             .Visible   = .T.
995:         ENDWITH
996: 
997:         loc_oPg2.AddObject("lbl_4c_ItemMaterial", "Label")
998:         WITH loc_oPg2.lbl_4c_ItemMaterial
999:             .Caption   = "Item : "
1000:             .Top       = 415
1001:             .Left      = 399
1002:             .Width     = 34
1003:             .Height    = 15
1004:             .FontName  = "Tahoma"
1005:             .FontSize  = 8
1006:             .FontBold  = .F.

*-- Linhas 1014 a 1023:
1014:         loc_oPg2.AddObject("txt_4c_Material", "TextBox")
1015:         WITH loc_oPg2.txt_4c_Material
1016:             .Value         = ""
1017:             .Top           = 413
1018:             .Left          = 432
1019:             .Width         = 108
1020:             .Height        = 23
1021:             .FontName      = "Tahoma"
1022:             .FontSize      = 8
1023:             .MaxLength     = 14

*-- Linhas 1129 a 1142:
1129:                 loc_oGrid.Column6.Width = 30
1130: 
1131:                 *-- Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
1132:                 loc_oGrid.Column1.Header1.Caption = "Categoria"
1133:                 loc_oGrid.Column2.Header1.Caption = "Grupo"
1134:                 loc_oGrid.Column3.Header1.Caption = "Conta"
1135:                 loc_oGrid.Column4.Header1.Caption = "Valor"
1136:                 loc_oGrid.Column5.Header1.Caption = "Moeda"
1137:                 loc_oGrid.Column6.Header1.Caption = "Base"
1138: 
1139:                 THIS.FormatarGridLista(loc_oGrid)
1140: 
1141:                 *-- Legado fecha toda carga com Go Top + Grade.Refresh: popular o
1142:                 *-- cursor NAO repinta a grade sozinho (regra #21a). Sem isto a

*-- Linhas 1348 a 1369:
1348:         TRY
1349:             loc_oPg2  = THIS.pgf_4c_Paginas.Page2
1350:             loc_oAlvo = .NULL.
1351: 
1352:             IF THIS.this_cModoAtual = "VISUALIZAR"
1353:                 IF PEMSTATUS(loc_oPg2.cnt_4c_BotoesAcao, "cmd_4c_Cancelar", 5)
1354:                     loc_oAlvo = loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Cancelar
1355:                 ENDIF
1356:             ELSE
1357:                 *-- Ordem de tabulacao do legado na ficha: Categoria, Grupo, Conta
1358:                 loc_aCampos[1] = "txt_4c_Categoria"
1359:                 loc_aCampos[2] = "txt_4c_Grupo"
1360:                 loc_aCampos[3] = "txt_4c_Conta"
1361: 
1362:                 FOR loc_nI = 1 TO ALEN(loc_aCampos)
1363:                     IF PEMSTATUS(loc_oPg2, loc_aCampos[loc_nI], 5)
1364:                         *-- Membro por NOME: EVALUATE para LEITURA (regras #15/#34);
1365:                         *-- Controls("nome") nao existe - Controls eh indexado por numero
1366:                         loc_oAlvo = EVALUATE("loc_oPg2." + loc_aCampos[loc_nI])
1367:                         IF VARTYPE(loc_oAlvo) = "O" AND loc_oAlvo.Enabled AND loc_oAlvo.Visible
1368:                             EXIT
1369:                         ENDIF

*-- Linhas 1636 a 1645:
1636:             loc_oPg2.txt_4c_Produto.Enabled                            = par_lHabilitar
1637:             loc_oPg2.txt_4c_Material.Enabled                            = par_lHabilitar
1638: 
1639:             IF PEMSTATUS(loc_oPg2.cnt_4c_BotoesAcao, "cmd_4c_Confirmar", 5)
1640:                 loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = par_lHabilitar
1641:             ENDIF
1642:         CATCH TO loc_oErro
1643:             MsgErro(loc_oErro.Message, "FormSigIdIsc.HabilitarCampos")
1644:         ENDTRY
1645:     ENDPROC

*-- Linhas 1654 a 1669:
1654:             loc_oBotoes      = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
1655:             loc_lTemRegistro = USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1656: 
1657:             IF PEMSTATUS(loc_oBotoes, "cmd_4c_Visualizar", 5)
1658:                 loc_oBotoes.cmd_4c_Visualizar.Enabled = loc_lTemRegistro
1659:             ENDIF
1660:             IF PEMSTATUS(loc_oBotoes, "cmd_4c_Alterar", 5)
1661:                 loc_oBotoes.cmd_4c_Alterar.Enabled = loc_lTemRegistro
1662:             ENDIF
1663:             IF PEMSTATUS(loc_oBotoes, "cmd_4c_Excluir", 5)
1664:                 loc_oBotoes.cmd_4c_Excluir.Enabled = loc_lTemRegistro
1665:             ENDIF
1666:         CATCH TO loc_oErro
1667:             MsgErro(loc_oErro.Message, "FormSigIdIsc.AjustarBotoesPorModo")
1668:         ENDTRY
1669:     ENDPROC


### BO (C:\4c\projeto\app\classes\SigIdIscBO.prg):
*============================================================================
* SigIdIscBO.prg - Business Object para Indice de Diluicao - Servicos
*
* Tabela: SigCdSvc
* PK: cidchaves (char 20, gerada por fUniqueIds)
* Indice de busca (legado): ccats + grupos + contas (tag CcGruCon)
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*============================================================================

DEFINE CLASS SigIdIscBO AS BusinessBase

    *==========================================================================
    * Propriedades da entidade SigCdSvc (campos do banco)
    *==========================================================================
    this_cChaveUnica               = ""    && cidchaves char(20) - PK gerada por fUniqueIds
    this_cCategoria                = ""    && ccats     char(6)  - Categoria (FK SigCdCat.Cods)
    this_cGrupo                    = ""    && grupos    char(10) - Grupo (FK SigCdGcr.Codigos)
    this_cConta                    = ""    && contas    char(10) - Conta (FK SigCdCli.Iclis)
    this_nCoeficiente              = 0     && coefs     numeric(7,4) - Coeficiente
    this_cMoeda                    = ""    && cmoeds    char(3)  - Moeda (FK SigCdMoe.CMoes)
    this_cBase                     = ""    && bases     char(1)  - Base de calculo (P,Q,V)
    this_cGrupoFinanceiro          = ""    && grufins   char(10) - Grupo Financeiro (FK SigCdGcr.Codigos)
    this_nCoeficienteRetrabalho    = 0     && coefretrs numeric(7,4) - Coeficiente de Retrabalho
    this_cProduto                  = ""    && cpros     char(14) - Produto (FK SigCdPro.CPros)
    this_cMaterial                 = ""    && mats      char(14) - Material Principal (FK SigCdPro.CPros)

    *==========================================================================
    * Init - Configura tabela e campo chave do BusinessBase
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSvc"
            THIS.this_cCampoChave = "cidchaves"
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cChaveUnica)
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Mapeia campos do cursor crSigCdSvc para as propriedades
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cChaveUnica            = NVL(cidchaves, "")
            THIS.this_cCategoria             = NVL(ccats, "")
            THIS.this_cGrupo                 = NVL(grupos, "")
            THIS.this_cConta                 = NVL(contas, "")
            THIS.this_nCoeficiente           = NVL(coefs, 0)
            THIS.this_cMoeda                 = NVL(cmoeds, "")
            THIS.this_cBase                  = NVL(bases, "")
            THIS.this_cGrupoFinanceiro       = NVL(grufins, "")
            THIS.this_nCoeficienteRetrabalho = NVL(coefretrs, 0)
            THIS.this_cProduto               = NVL(cpros, "")
            THIS.this_cMaterial              = NVL(mats, "")
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * Inserir - INSERT em SigCdSvc. Gera cidchaves via fUniqueIds()
    *==========================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cChaveUnica = fUniqueIds()

            loc_cSQL = "INSERT INTO SigCdSvc" + ;
                " (cidchaves, ccats, grupos, contas, coefs, cmoeds," + ;
                " bases, grufins, coefretrs, cpros, mats)" + ;
                " VALUES (" + ;
                EscaparSQL(THIS.this_cChaveUnica)                   + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCategoria))           + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupo))               + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cConta))               + ", " + ;
                FormatarNumeroSQL(THIS.this_nCoeficiente, 4)        + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cMoeda))               + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cBase))                + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupoFinanceiro))     + ", " + ;
                FormatarNumeroSQL(THIS.this_nCoeficienteRetrabalho, 4) + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cProduto))             + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cMaterial))            + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Atualizar - UPDATE em SigCdSvc pela chave primaria (cidchaves)
    *==========================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigCdSvc SET" + ;
                " ccats = "     + EscaparSQL(ALLTRIM(THIS.this_cCategoria))       + "," + ;
                " grupos = "    + EscaparSQL(ALLTRIM(THIS.this_cGrupo))           + "," + ;
                " contas = "    + EscaparSQL(ALLTRIM(THIS.this_cConta))          + "," + ;
                " coefs = "     + FormatarNumeroSQL(THIS.this_nCoeficiente, 4)    + "," + ;
                " cmoeds = "    + EscaparSQL(ALLTRIM(THIS.this_cMoeda))           + "," + ;
                " bases = "     + EscaparSQL(ALLTRIM(THIS.this_cBase))           + "," + ;
                " grufins = "   + EscaparSQL(ALLTRIM(THIS.this_cGrupoFinanceiro)) + "," + ;
                " coefretrs = " + FormatarNumeroSQL(THIS.this_nCoeficienteRetrabalho, 4) + "," + ;
                " cpros = "     + EscaparSQL(ALLTRIM(THIS.this_cProduto))         + "," + ;
                " mats = "      + EscaparSQL(ALLTRIM(THIS.this_cMaterial)) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cChaveUnica))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Buscar - Lista registros no cursor_4c_Dados (grid da Lista)
    * SELECT * (fiel ao legado: lcQrySer = [Select * From SigCdSvc])
    *==========================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, ccats, grupos, contas, coefs, cmoeds," + ;
                " bases, grufins, coefretrs, cpros, mats FROM SigCdSvc"

            IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY ccats, grupos, contas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar " + CHR(237) + "ndices de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar " + CHR(237) + "ndices de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarPorCodigo - Carrega um registro pela chave primaria (cidchaves)
    *==========================================================================
    PROCEDURE CarregarPorCodigo(par_cCidchaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, ccats, grupos, contas, coefs, cmoeds," + ;
                " bases, grufins, coefretrs, cpros, mats" + ;
                " FROM SigCdSvc" + ;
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
            MsgErro("Erro ao carregar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ExecutarExclusao - DELETE em SigCdSvc pela chave primaria (cidchaves)
    *==========================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSvc WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cChaveUnica))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao excluir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

