# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (4)
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_SelPedra' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_TmpCabec' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_TmpItens' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [LAYOUT-POSITION] Controle 'Conta' (parent: SIGIDISV): Left original=138 vs migrado 'lbl_4c_Conta' Left=95 (diff=43px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigIdIsv.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (2161 linhas total):

*-- Linhas 18 a 26:
18: *
19: * FASE 3/8 - Estrutura Base: DEFINE CLASS, Init/Destroy/InicializarForm,
20: * cabecalho e containers de agrupamento de campos VAZIOS.
21: * FASE 4/8 - Barra de acao: cmd_4c_Processar e cmd_4c_Encerrar (os dois
22: * unicos botoes do SCX), mais BtnEncerrarClick (Cancelar.Click do legado).
23: * FASE 5/8 - Campos Principais (Parte 1/2): periodo de emissao (GetDataei/
24: * GetDataef), prazo de entrega (GetDatapi/GetDatapf), Movimentacao
25: * (cnt_4c_Operacao: Get_Operacao/Get_Operacaoi/Get_Operacaof) e Tipo de O.S.
26: * (cnt_4c_Container1: Get_TpGOp), mais GetPrevisao (previsao de entrega

*-- Linhas 133 a 147:
133:                 IF THIS.this_lGerarPorTipo
134:                     loc_cCaption = loc_cCaption + " por Tipo"
135:                 ENDIF
136:                 THIS.Caption = loc_cCaption
137: 
138:                 THIS.ConfigurarPageFrame()
139: 
140:                 THIS.ConfigurarCabecalho()
141:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
142:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
143:                 THIS.ConfigurarShapes()
144:                 THIS.ConfigurarPaginaLista()
145:                 THIS.ConfigurarBotoes()
146: 
147:                 *-- Replica o restante do Init legado (apos o .AddCursor e as

*-- Linhas 183 a 234:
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
195:             .AddObject("lbl_4c_Sombra", "Label")
196:             WITH .lbl_4c_Sombra
197:                 .AutoSize      = .F.
198:                 .FontBold      = .T.
199:                 .FontName      = "Tahoma"
200:                 .FontSize      = 18
201:                 .FontUnderline = .F.
202:                 .WordWrap      = .T.
203:                 .Alignment     = 0
204:                 .BackStyle     = 0
205:                 .Height        = 40
206:                 .Left          = 10
207:                 .Top           = 18
208:                 .Width         = THIS.Width
209:                 .ForeColor     = RGB(0, 0, 0)
210:                 .Caption       = THIS.Caption
211:                 .Visible       = .T.
212:             ENDWITH
213: 
214:             .AddObject("lbl_4c_Titulo", "Label")
215:             WITH .lbl_4c_Titulo
216:                 .AutoSize      = .F.
217:                 .FontBold      = .T.
218:                 .FontName      = "Tahoma"
219:                 .FontSize      = 18
220:                 .FontUnderline = .F.
221:                 .WordWrap      = .T.
222:                 .Alignment     = 0
223:                 .BackStyle     = 0
224:                 .Height        = 46
225:                 .Left          = 10
226:                 .Top           = 17
227:                 .Width         = THIS.Width
228:                 .ForeColor     = RGB(255, 255, 255)
229:                 .Caption       = THIS.Caption
230:                 .Visible       = .T.
231:             ENDWITH
232:         ENDWITH
233:     ENDPROC
234: 

*-- Linhas 243 a 264:
243:     PROTECTED PROCEDURE ConfigurarShapes()
244:         THIS.AddObject("shp_4c_Shape5", "Shape")
245:         WITH THIS.shp_4c_Shape5
246:             .Top         = 11
247:             .Left        = 494
248:             .Width       = 22
249:             .Height      = 25
250:             .BackStyle   = 0
251:             .BorderStyle = 0
252:             .BorderColor = RGB(136, 189, 188)
253:             .Visible     = .T.
254:         ENDWITH
255: 
256:         THIS.AddObject("shp_4c_Shape3", "Shape")
257:         WITH THIS.shp_4c_Shape3
258:             .Top         = 250
259:             .Left        = 6
260:             .Width       = 660
261:             .Height      = 33
262:             .BackStyle   = 0
263:             .SpecialEffect = 1
264:             .BackColor   = RGB(255, 255, 255)

*-- Linhas 289 a 361:
289:         *-- .T. quando pGerTipo)
290:         THIS.AddObject("cnt_4c_Container1", "Container")
291:         WITH THIS.cnt_4c_Container1
292:             .Top         = 139
293:             .Left        = 139
294:             .Width       = 346
295:             .Height      = 25
296:             .BackStyle   = 0
297:             .BorderWidth = 0
298:             .Enabled     = THIS.this_lGerarPorTipo
299:             .Visible     = .T.
300:         ENDWITH
301: 
302:         *-- Operacao: codigo + faixa de/ate (Get_Operacao/Get_Operacaoi/Get_Operacaof)
303:         THIS.AddObject("cnt_4c_Operacao", "Container")
304:         WITH THIS.cnt_4c_Operacao
305:             .Top         = 164
306:             .Left        = 139
307:             .Width       = 342
308:             .Height      = 30
309:             .BackStyle   = 0
310:             .BorderWidth = 0
311:             .Visible     = .T.
312:         ENDWITH
313: 
314:         *-- Conta: grupo/conta/descricao - filtro de movimentacao (compradora)
315:         THIS.AddObject("cnt_4c_Conta", "Container")
316:         WITH THIS.cnt_4c_Conta
317:             .Top         = 191
318:             .Left        = 138
319:             .Width       = 531
320:             .Height      = 30
321:             .BackStyle   = 0
322:             .BorderWidth = 0
323:             .Visible     = .T.
324:         ENDWITH
325: 
326:         *-- Responsavel: grupo/conta/descricao do vendedor
327:         THIS.AddObject("cnt_4c_Responsavel", "Container")
328:         WITH THIS.cnt_4c_Responsavel
329:             .Top         = 218
330:             .Left        = 138
331:             .Width       = 531
332:             .Height      = 29
333:             .BackStyle   = 0
334:             .BorderWidth = 0
335:             .Visible     = .T.
336:         ENDWITH
337: 
338:         *-- Usuario: usuario que gerou a OS original (Get_Usuario)
339:         THIS.AddObject("cnt_4c_Usuario", "Container")
340:         WITH THIS.cnt_4c_Usuario
341:             .Top         = 252
342:             .Left        = 550
343:             .Width       = 86
344:             .Height      = 29
345:             .BackStyle   = 0
346:             .BorderWidth = 0
347:             .Visible     = .T.
348:         ENDWITH
349: 
350:         *-- Op: numero manual da OS (GetNop) - visibilidade condicional
351:         *-- (GlobAutos = 2) sera ajustada numa fase posterior, quando os
352:         *-- parametros do sistema (SigCdPam) ja estiverem carregados.
353:         THIS.AddObject("cnt_4c_Op", "Container")
354:         WITH THIS.cnt_4c_Op
355:             .Top         = 250
356:             .Left        = 266
357:             .Width       = 156
358:             .Height      = 33
359:             .BackStyle   = 0
360:             .BorderWidth = 0
361:             .Visible     = .T.

*-- Linhas 376 a 393:
376:     *--------------------------------------------------------------------------
377:     PROTECTED PROCEDURE ConfigurarCamposPrincipais()
378:         *-- Label1: "Periodo de Emissao :"
379:         THIS.AddObject("lbl_4c_PeriodoEmissao", "Label")
380:         WITH THIS.lbl_4c_PeriodoEmissao
381:             .AutoSize  = .F.
382:             .FontName  = "Tahoma"
383:             .FontSize  = 8
384:             .BackStyle = 0
385:             .Caption   = "Per" + CHR(237) + "odo de Emiss" + CHR(227) + "o :"
386:             .Height    = 15
387:             .Left      = 32
388:             .Top       = 90
389:             .Width     = 101
390:             .ForeColor = RGB(90, 90, 90)
391:             .BackColor = RGB(255, 255, 255)
392:             .Visible   = .T.
393:         ENDWITH

*-- Linhas 399 a 457:
399:             .Value         = {}
400:             .Format        = "K"
401:             .Height        = 23
402:             .Left          = 142
403:             .SpecialEffect = 1
404:             .Top           = 86
405:             .Width         = 77
406:             .BackColor     = RGB(255, 255, 255)
407:             .Visible       = .T.
408:         ENDWITH
409: 
410:         *-- GetDataef
411:         THIS.AddObject("txt_4c_DataEmissaoFim", "TextBox")
412:         WITH THIS.txt_4c_DataEmissaoFim
413:             .Alignment     = 3
414:             .Value         = {}
415:             .Format        = "K"
416:             .Height        = 23
417:             .Left          = 248
418:             .SpecialEffect = 1
419:             .Top           = 86
420:             .Width         = 77
421:             .BackColor     = RGB(255, 255, 255)
422:             .Visible       = .T.
423:         ENDWITH
424: 
425:         *-- Label2: "ate" (entre GetDataei e GetDataef)
426:         THIS.AddObject("lbl_4c_PeriodoEmissaoAte", "Label")
427:         WITH THIS.lbl_4c_PeriodoEmissaoAte
428:             .AutoSize  = .F.
429:             .FontName  = "Tahoma"
430:             .FontSize  = 8
431:             .BackStyle = 0
432:             .Caption   = "at" + CHR(233)
433:             .Height    = 15
434:             .Left      = 224
435:             .Top       = 90
436:             .Width     = 18
437:             .ForeColor = RGB(90, 90, 90)
438:             .BackColor = RGB(255, 255, 255)
439:             .Visible   = .T.
440:         ENDWITH
441: 
442:         *-- Label3: "Previsao de Entrega :" (filtro de prazo de entrega)
443:         THIS.AddObject("lbl_4c_PrazoEntrega", "Label")
444:         WITH THIS.lbl_4c_PrazoEntrega
445:             .AutoSize  = .F.
446:             .FontName  = "Tahoma"
447:             .FontSize  = 8
448:             .BackStyle = 0
449:             .Caption   = "Previs" + CHR(227) + "o de Entrega :"
450:             .Height    = 15
451:             .Left      = 27
452:             .Top       = 117
453:             .Width     = 106
454:             .ForeColor = RGB(90, 90, 90)
455:             .BackColor = RGB(255, 255, 255)
456:             .Visible   = .T.
457:         ENDWITH

*-- Linhas 463 a 540:
463:             .Value         = {}
464:             .Format        = "K"
465:             .Height        = 23
466:             .Left          = 142
467:             .SpecialEffect = 1
468:             .Top           = 113
469:             .Width         = 77
470:             .BackColor     = RGB(255, 255, 255)
471:             .Visible       = .T.
472:         ENDWITH
473: 
474:         *-- GetDatapf
475:         THIS.AddObject("txt_4c_PrazoEntregaFim", "TextBox")
476:         WITH THIS.txt_4c_PrazoEntregaFim
477:             .Alignment     = 3
478:             .Value         = {}
479:             .Format        = "K"
480:             .Height        = 23
481:             .Left          = 248
482:             .SpecialEffect = 1
483:             .Top           = 113
484:             .Width         = 77
485:             .BackColor     = RGB(255, 255, 255)
486:             .Visible       = .T.
487:         ENDWITH
488: 
489:         *-- Label4: "ate" (entre GetDatapi e GetDatapf)
490:         THIS.AddObject("lbl_4c_PrazoEntregaAte", "Label")
491:         WITH THIS.lbl_4c_PrazoEntregaAte
492:             .AutoSize  = .F.
493:             .FontName  = "Tahoma"
494:             .FontSize  = 8
495:             .BackStyle = 0
496:             .Caption   = "at" + CHR(233)
497:             .Height    = 15
498:             .Left      = 224
499:             .Top       = 117
500:             .Width     = 18
501:             .ForeColor = RGB(90, 90, 90)
502:             .BackColor = RGB(255, 255, 255)
503:             .Visible   = .T.
504:         ENDWITH
505: 
506:         *-- TxtPedido: "Movimentacao :" (label do bloco cnt_4c_Operacao)
507:         THIS.AddObject("lbl_4c_Movimentacao", "Label")
508:         WITH THIS.lbl_4c_Movimentacao
509:             .AutoSize  = .F.
510:             .FontName  = "Tahoma"
511:             .FontSize  = 8
512:             .Alignment = 0
513:             .BackStyle = 0
514:             .Caption   = "Movimenta" + CHR(231) + CHR(227) + "o :"
515:             .Height    = 15
516:             .Left      = 55
517:             .Top       = 172
518:             .Width     = 78
519:             .ForeColor = RGB(90, 90, 90)
520:             .BackColor = RGB(255, 255, 255)
521:             .Visible   = .T.
522:         ENDWITH
523: 
524:         *-- Label5: "Tipo de O.S.:" (label do bloco cnt_4c_Container1)
525:         THIS.AddObject("lbl_4c_TipoOS", "Label")
526:         WITH THIS.lbl_4c_TipoOS
527:             .AutoSize  = .F.
528:             .FontName  = "Tahoma"
529:             .FontSize  = 8
530:             .Alignment = 0
531:             .BackStyle = 0
532:             .Caption   = "Tipo de O.S.:"
533:             .Height    = 15
534:             .Left      = 67
535:             .Top       = 144
536:             .Width     = 66
537:             .ForeColor = RGB(90, 90, 90)
538:             .Visible   = .T.
539:         ENDWITH
540: 

*-- Linhas 553 a 579:
553:             .FontName      = "Courier New"
554:             .Value         = ""
555:             .Height        = 23
556:             .Left          = 3
557:             .Margin        = 2
558:             .MaxLength     = 20
559:             .SpecialEffect = 1
560:             .Top           = 3
561:             .Width         = 151
562:             .Visible       = .T.
563:         ENDWITH
564: 
565:         THIS.cnt_4c_Operacao.AddObject("lbl_4c_OperacaoDe", "Label")
566:         WITH THIS.cnt_4c_Operacao.lbl_4c_OperacaoDe
567:             .AutoSize  = .F.
568:             .FontName  = "Tahoma"
569:             .FontSize  = 8
570:             .BackStyle = 0
571:             .Caption   = "de :"
572:             .Height    = 15
573:             .Left      = 174
574:             .Top       = 8
575:             .Width     = 21
576:             .ForeColor = RGB(90, 90, 90)
577:             .Visible   = .T.
578:         ENDWITH
579: 

*-- Linhas 585 a 610:
585:             .Format        = "K"
586:             .Height        = 23
587:             .InputMask     = "999999"
588:             .Left          = 199
589:             .MaxLength     = 6
590:             .SpecialEffect = 1
591:             .Top           = 3
592:             .Width         = 55
593:             .Visible       = .T.
594:         ENDWITH
595: 
596:         THIS.cnt_4c_Operacao.AddObject("lbl_4c_OperacaoAte", "Label")
597:         WITH THIS.cnt_4c_Operacao.lbl_4c_OperacaoAte
598:             .AutoSize  = .F.
599:             .FontName  = "Tahoma"
600:             .FontSize  = 8
601:             .BackStyle = 0
602:             .Caption   = "at" + CHR(233)
603:             .Height    = 15
604:             .Left      = 260
605:             .Top       = 8
606:             .Width     = 18
607:             .ForeColor = RGB(90, 90, 90)
608:             .Visible   = .T.
609:         ENDWITH
610: 

*-- Linhas 616 a 663:
616:             .Format        = "K"
617:             .Height        = 23
618:             .InputMask     = "999999"
619:             .Left          = 283
620:             .MaxLength     = 6
621:             .SpecialEffect = 1
622:             .Top           = 3
623:             .Width         = 55
624:             .Visible       = .T.
625:         ENDWITH
626: 
627:         *-- Controle interno de cnt_4c_Container1 (Tipo de O.S.): Get_TpGOp.
628:         THIS.cnt_4c_Container1.AddObject("txt_4c_TipoGeracaoOS", "TextBox")
629:         WITH THIS.cnt_4c_Container1.txt_4c_TipoGeracaoOS
630:             .FontName      = "Courier New"
631:             .Value         = ""
632:             .Height        = 23
633:             .Left          = 3
634:             .Margin        = 2
635:             .MaxLength     = 10
636:             .SpecialEffect = 1
637:             .Top           = 1
638:             .Width         = 80
639:             .Visible       = .T.
640:         ENDWITH
641: 
642:         *-- Label8 (Form): "Previsao de Entrega :" - legenda do campo que
643:         *-- carimba a previsao nas OS geradas (bloco do rodape, dentro da
644:         *-- moldura shp_4c_Shape3). NAO confundir com lbl_4c_PrazoEntrega
645:         *-- (Label3, Top=117), que rotula a FAIXA de filtro: o legado tem os
646:         *-- dois labels com o MESMO Caption e Tops diferentes.
647:         *-- ForeColor transcrito do dump (0,0,0 - este Label declara a cor,
648:         *-- ao contrario dos irmaos, que usam o canonico 90,90,90).
649:         THIS.AddObject("lbl_4c_PrevisaoEntrega", "Label")
650:         WITH THIS.lbl_4c_PrevisaoEntrega
651:             .AutoSize  = .F.
652:             .FontName  = "Tahoma"
653:             .FontSize  = 8
654:             .BackStyle = 0
655:             .Caption   = "Previs" + CHR(227) + "o de Entrega :"
656:             .Height    = 15
657:             .Left      = 15
658:             .Top       = 259
659:             .Width     = 106
660:             .ForeColor = RGB(0, 0, 0)
661:             .BackColor = RGB(255, 255, 255)
662:             .Visible   = .T.
663:         ENDWITH

*-- Linhas 679 a 689:
679:             .Value         = {}
680:             .Format        = "K"
681:             .Height        = 23
682:             .Left          = 142
683:             .SpecialEffect = 1
684:             .Top           = 255
685:             .Width         = 77
686:             .BorderColor   = RGB(36, 84, 155)
687:             .Visible       = .T.
688:         ENDWITH
689:     ENDPROC

*-- Linhas 700 a 729:
700:     * Labels6/7/9 (Form) e Label8 (Cnt_Op) sao transcritos do dump: Label6
701:     * "Conta :" e Label7 "Vendedor :" usam o ForeColor canonico (90,90,90),
702:     * mas Label9 "Usuario :" usa ForeColor = 0,0,0 (preto) porque, junto com
703:     * Cnt_Op e lbl_4c_PrevisaoEntrega (Fase 5), fica DENTRO da moldura
704:     * shp_4c_Shape3 (Top 250..283) - o dump declara esses tres com a mesma
705:     * cor preta, diferente do resto da tela.
706:     *
707:     * Get_grupo/Get_conta/Get_dconta/Get_Usuario sao classe fwget
708:     * (framework.vcx): o SCX nao sobrescreve Height nem Format nestes 4
709:     * controles, logo valem os defaults da CLASSE (Height=23, Format="K" -
710:     * regra CLAUDE.md #54), nao os 18px/sem-Format que o migrador costuma
711:     * inventar.
712:     *--------------------------------------------------------------------------
713:     PROTECTED PROCEDURE ConfigurarCamposContas()
714:         *-- Label6: "Conta :" (rotulo de cnt_4c_Conta)
715:         THIS.AddObject("lbl_4c_Conta", "Label")
716:         WITH THIS.lbl_4c_Conta
717:             .AutoSize  = .F.
718:             .FontName  = "Tahoma"
719:             .FontSize  = 8
720:             .BackStyle = 0
721:             .Caption   = "Conta :"
722:             .Height    = 15
723:             .Left      = 95
724:             .Top       = 199
725:             .Width     = 38
726:             .ForeColor = RGB(90, 90, 90)
727:             .BackColor = RGB(255, 255, 255)
728:             .Visible   = .T.
729:         ENDWITH

*-- Linhas 736 a 789:
736:             .Value     = ""
737:             .Format    = "K"
738:             .Height    = 23
739:             .Left      = 3
740:             .SpecialEffect = 1
741:             .Top       = 3
742:             .Width     = 80
743:             .Visible   = .T.
744:         ENDWITH
745: 
746:         THIS.cnt_4c_Conta.AddObject("txt_4c_Conta", "TextBox")
747:         WITH THIS.cnt_4c_Conta.txt_4c_Conta
748:             .FontName  = "Tahoma"
749:             .FontSize  = 8
750:             .Value     = ""
751:             .Format    = "K"
752:             .Height    = 23
753:             .Left      = 86
754:             .SpecialEffect = 1
755:             .Top       = 3
756:             .Width     = 80
757:             .Visible   = .T.
758:         ENDWITH
759: 
760:         THIS.cnt_4c_Conta.AddObject("txt_4c_DescricaoConta", "TextBox")
761:         WITH THIS.cnt_4c_Conta.txt_4c_DescricaoConta
762:             .FontName  = "Tahoma"
763:             .FontSize  = 8
764:             .Value     = ""
765:             .Format    = "K"
766:             .Height    = 23
767:             .Left      = 168
768:             .SpecialEffect = 1
769:             .Top       = 3
770:             .Width     = 360
771:             .Visible   = .T.
772:         ENDWITH
773: 
774:         *-- Label7: "Vendedor :" (rotulo de cnt_4c_Responsavel)
775:         THIS.AddObject("lbl_4c_Vendedor", "Label")
776:         WITH THIS.lbl_4c_Vendedor
777:             .AutoSize  = .F.
778:             .FontName  = "Tahoma"
779:             .FontSize  = 8
780:             .BackStyle = 0
781:             .Caption   = "Vendedor :"
782:             .Height    = 15
783:             .Left      = 78
784:             .Top       = 225
785:             .Width     = 55
786:             .ForeColor = RGB(90, 90, 90)
787:             .BackColor = RGB(255, 255, 255)
788:             .Visible   = .T.
789:         ENDWITH

*-- Linhas 796 a 850:
796:             .Value     = ""
797:             .Format    = "K"
798:             .Height    = 23
799:             .Left      = 3
800:             .SpecialEffect = 1
801:             .Top       = 3
802:             .Width     = 80
803:             .Visible   = .T.
804:         ENDWITH
805: 
806:         THIS.cnt_4c_Responsavel.AddObject("txt_4c_Vendedor", "TextBox")
807:         WITH THIS.cnt_4c_Responsavel.txt_4c_Vendedor
808:             .FontName  = "Tahoma"
809:             .FontSize  = 8
810:             .Value     = ""
811:             .Format    = "K"
812:             .Height    = 23
813:             .Left      = 86
814:             .SpecialEffect = 1
815:             .Top       = 3
816:             .Width     = 80
817:             .Visible   = .T.
818:         ENDWITH
819: 
820:         THIS.cnt_4c_Responsavel.AddObject("txt_4c_DescricaoVend", "TextBox")
821:         WITH THIS.cnt_4c_Responsavel.txt_4c_DescricaoVend
822:             .FontName  = "Tahoma"
823:             .FontSize  = 8
824:             .Value     = ""
825:             .Format    = "K"
826:             .Height    = 23
827:             .Left      = 168
828:             .SpecialEffect = 1
829:             .Top       = 3
830:             .Width     = 360
831:             .Visible   = .T.
832:         ENDWITH
833: 
834:         *-- Label9 (Form): "Usuario :" - ForeColor preto (dentro da moldura
835:         *-- shp_4c_Shape3, igual ao Label8/lbl_4c_PrevisaoEntrega da Fase 5)
836:         THIS.AddObject("lbl_4c_Usuario", "Label")
837:         WITH THIS.lbl_4c_Usuario
838:             .AutoSize  = .F.
839:             .FontName  = "Tahoma"
840:             .FontSize  = 8
841:             .BackStyle = 0
842:             .Caption   = "Usu" + CHR(225) + "rio :"
843:             .Height    = 15
844:             .Left      = 495
845:             .Top       = 259
846:             .Width     = 45
847:             .ForeColor = RGB(0, 0, 0)
848:             .BackColor = RGB(255, 255, 255)
849:             .Visible   = .T.
850:         ENDWITH

*-- Linhas 857 a 885:
857:             .Value     = ""
858:             .Format    = "K"
859:             .Height    = 23
860:             .Left      = 3
861:             .MaxLength = 10
862:             .SpecialEffect = 1
863:             .Top       = 3
864:             .Width     = 80
865:             .Visible   = .T.
866:         ENDWITH
867: 
868:         *-- cnt_4c_Op: Label8 ("No. da OS :") + GetNop (numero manual da OS).
869:         *-- GetNop e' textbox puro (nao fwget) e o SCX NAO declara Format -
870:         *-- por isso, ao contrario dos fwget acima, nao leva Format = "K".
871:         THIS.cnt_4c_Op.AddObject("lbl_4c_NumeroOS", "Label")
872:         WITH THIS.cnt_4c_Op.lbl_4c_NumeroOS
873:             .AutoSize  = .F.
874:             .FontName  = "Tahoma"
875:             .FontSize  = 8
876:             .BackStyle = 0
877:             .Caption   = "No. da OS :"
878:             .Height    = 15
879:             .Left      = 12
880:             .Top       = 9
881:             .Width     = 58
882:             .ForeColor = RGB(90, 90, 90)
883:             .Visible   = .T.
884:         ENDWITH
885: 

*-- Linhas 891 a 902:
891:             .Value         = 0
892:             .Height        = 23
893:             .InputMask     = "999999"
894:             .Left          = 84
895:             .MaxLength     = 6
896:             .SpecialEffect = 1
897:             .Top           = 5
898:             .Width         = 59
899:             .Visible       = .T.
900:         ENDWITH
901: 
902:         *-- Lookups (Enter/Tab = 13/9; grupo tambem aceita F4 = 115, igual aos

*-- Linhas 933 a 951:
933:     * DENTRO dela - precisam ser desenhados POR CIMA (CLAUDE.md regra #11).
934:     *--------------------------------------------------------------------------
935:     PROTECTED PROCEDURE ConfigurarBotoes()
936:         *-- cmd_4c_Encerrar (objeto "Cancelar" do legado, Caption "Encerrar").
937:         *-- Cancel = .T. faz o ESC aciona-lo - e' a UNICA saida do form, porque
938:         *-- ControlBox e Closable sao .F. Criado ANTES do Processar para que a
939:         *-- ordem de tabulacao siga os TabIndex do dump (22 antes de 23).
940:         THIS.AddObject("cmd_4c_Encerrar", "CommandButton")
941:         WITH THIS.cmd_4c_Encerrar
942:             .Top             = 2
943:             .Left            = 631
944:             .Width           = 75
945:             .Height          = 75
946:             .Caption         = "Encerrar"
947:             .Cancel          = .T.
948:             .TabIndex        = 22
949:             .FontName        = "Comic Sans MS"
950:             .FontSize        = 8
951:             .FontBold        = .T.

*-- Linhas 962 a 978:
962:             .Visible         = .T.
963:         ENDWITH
964: 
965:         *-- cmd_4c_Processar - o "\<" do Caption preserva o atalho Alt+P do
966:         *-- legado ("\<Processar" no dump).
967:         THIS.AddObject("cmd_4c_Processar", "CommandButton")
968:         WITH THIS.cmd_4c_Processar
969:             .Top             = 2
970:             .Left            = 556
971:             .Width           = 75
972:             .Height          = 75
973:             .Caption         = "\<Processar"
974:             .TabIndex        = 23
975:             .FontName        = "Comic Sans MS"
976:             .FontSize        = 8
977:             .FontBold        = .T.
978:             .FontItalic      = .T.

*-- Linhas 988 a 997:
988:             .Visible         = .T.
989:         ENDWITH
990: 
991:         BINDEVENT(THIS.cmd_4c_Encerrar,  "Click", THIS, "BtnEncerrarClick")
992:         BINDEVENT(THIS.cmd_4c_Processar, "Click", THIS, "BtnProcessarClick")
993:     ENDPROC
994: 
995:     *--------------------------------------------------------------------------
996:     * BtnEncerrarClick - Cancelar.Click do legado, que e' "ThisForm.Release".
997:     * PUBLIC (sem PROTECTED) porque BINDEVENT nao alcanca metodo protegido -

*-- Linhas 1203 a 1240:
1203:                 ENDIF
1204:                 loc_cCondPrazo = "a.PrazoEnts BETWEEN " + FormatarDataSQL(loc_dPDpi) + " AND " + FormatarDataSQL(loc_dPDpf) + " AND "
1205:             ENDIF
1206:         ENDIF
1207: 
1208:         IF USED("cursor_4c_SelPedra")
1209:             USE IN cursor_4c_SelPedra
1210:         ENDIF
1211:         CREATE CURSOR cursor_4c_SelPedra (Cpros C(14), Dpros C(40), Cunis C(3), Qtds N(12,3), Cpro2s C(14))
1212: 
1213:         IF USED("cursor_4c_TmpCabec")
1214:             USE IN cursor_4c_TmpCabec
1215:         ENDIF
1216:         CREATE CURSOR cursor_4c_TmpCabec (Flag L, Emps C(3), Dopes C(20), Numes N(6), Grupo C(10), Conta C(10),;
1217:             Datas D NULL, Entregas D NULL, Grupov C(10), Contav C(10), Obs M NULL,;
1218:             Peso N(12,2), nEnvs N(10), GrupoDs C(10), ContaDs C(10), CarPesos N(1), Dconta C(50))
1219:         INDEX ON Emps + Dopes + STR(Numes, 6) TAG Empdopnum
1220:         SET ORDER TO Empdopnum
1221: 
1222:         IF USED("cursor_4c_TmpItens")
1223:             USE IN cursor_4c_TmpItens
1224:         ENDIF
1225:         CREATE CURSOR cursor_4c_TmpItens (Emps C(3), Dopes C(20), Numes N(6), Cpros C(14), Qtds N(12,3), Saldo N(12,3), Cbars N(14),;
1226:             Peso N(9,3), Obs M NULL, Linhas C(10), CodCors C(4), CodTams C(4), Citens N(4), Notas C(6), Dpros C(40), EmpDopSubn C(29))
1227:         INDEX ON Linhas + Cpros TAG LinPro
1228:         INDEX ON Cpros TAG Cpros
1229:         INDEX ON Emps + Dopes + STR(Numes, 6) TAG Empdopnum
1230:         SET ORDER TO Empdopnum
1231: 
1232:         SELECT cursor_4c_Operacoes
1233:         GO TOP
1234:         IF !EMPTY(loc_cOperacao)
1235:             SEEK loc_cOperacao
1236:         ENDIF
1237: 
1238:         SCAN WHILE !EOF()
1239:             *-- Tiago - 17/04/2012 - Vianna - Checa acesso do usuario dos tipos de producao
1240:             IF THIS.this_lGerarPorTipo AND cursor_4c_Operacoes.CodTgOps <> loc_cTipoGeracaoOS

*-- Linhas 1403 a 1423:
1403:                                     loc_nPeso = cursor_4c_MatPrincipal.Pesoms
1404:                                 ENDIF
1405:                             ENDIF
1406: 
1407:                             IF loc_nSaldo <> 0
1408:                                 SELECT cursor_4c_TmpItens
1409:                                 APPEND BLANK
1410:                                 REPLACE Emps WITH cursor_4c_TempEest.Emps, ;
1411:                                     Dopes      WITH cursor_4c_TempEest.Dopes, ;
1412:                                     Numes      WITH cursor_4c_TempEest.Numes, ;
1413:                                     Cpros      WITH cursor_4c_TempEestI.Cpros, ;
1414:                                     Qtds       WITH cursor_4c_TempEestI.Qtds, ;
1415:                                     Saldo      WITH loc_nSaldo, ;
1416:                                     Obs        WITH cursor_4c_TempEestI.Obs, ;
1417:                                     Peso       WITH loc_nPeso, ;
1418:                                     Linhas     WITH cursor_4c_SigCdProItem.Linhas, ;
1419:                                     Citens     WITH cursor_4c_TempEestI.Citens, ;
1420:                                     Notas      WITH cursor_4c_TempEestI.Notas, ;
1421:                                     Dpros      WITH cursor_4c_TempEestI.Dpros, ;
1422:                                     Cbars      WITH IIF(cursor_4c_Operacoes.CarcBars = 1, cursor_4c_TempEestI.codbarras, 0), ;
1423:                                     EmpDopSubn WITH loc_cEDNSubn

*-- Linhas 1430 a 1450:
1430:                             SCAN
1431:                                 loc_nBaixa = IIF(QtBaixas > 0 AND QtBaixas >= QtProds, QtBaixas - QtProds, 0) + QtProds
1432:                                 loc_nSaldo = cursor_4c_Esti2.Qtds - loc_nBaixa
1433:                                 loc_nPeso  = IIF(EMPTY(loc_nPesos), cursor_4c_SigCdProItem.Pesoms, loc_nPesos)
1434:                                 IF loc_nSaldo <> 0
1435:                                     SELECT cursor_4c_TmpItens
1436:                                     APPEND BLANK
1437:                                     REPLACE Emps WITH cursor_4c_TempEest.Emps, ;
1438:                                         Dopes      WITH cursor_4c_TempEest.Dopes, ;
1439:                                         Numes      WITH cursor_4c_TempEest.Numes, ;
1440:                                         Cpros      WITH cursor_4c_Esti2.Cpros, ;
1441:                                         Qtds       WITH cursor_4c_Esti2.Qtds, ;
1442:                                         Saldo      WITH loc_nSaldo, ;
1443:                                         Obs        WITH cursor_4c_TempEestI.Obs, ;
1444:                                         Peso       WITH loc_nPeso, ;
1445:                                         Linhas     WITH cursor_4c_SigCdProItem.Linhas, ;
1446:                                         CodCors    WITH cursor_4c_Esti2.CodCors, ;
1447:                                         CodTams    WITH cursor_4c_Esti2.CodTams, ;
1448:                                         Citens     WITH cursor_4c_Esti2.Citens, ;
1449:                                         Notas      WITH cursor_4c_TempEestI.Notas, ;
1450:                                         Dpros      WITH cursor_4c_TempEestI.Dpros, ;

*-- Linhas 1470 a 1490:
1470:                     IF loc_nResultado < 1 OR !USED("cursor_4c_LocalCli")
1471:                         MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (CursorQuery - LocalCli)")
1472:                         RETURN
1473:                     ENDIF
1474: 
1475:                     SELECT cursor_4c_TmpCabec
1476:                     APPEND BLANK
1477:                     REPLACE Flag WITH .T., ;
1478:                         Emps     WITH cursor_4c_TempEest.Emps, ;
1479:                         Dopes    WITH cursor_4c_TempEest.Dopes, ;
1480:                         Numes    WITH cursor_4c_TempEest.Numes, ;
1481:                         Grupo    WITH loc_cGrupoG, ;
1482:                         Conta    WITH loc_cContaG, ;
1483:                         Grupov   WITH cursor_4c_TempEest.GrVends, ;
1484:                         Contav   WITH cursor_4c_TempEest.Vends, ;
1485:                         Datas    WITH cursor_4c_TempEest.Datas, ;
1486:                         Entregas WITH cursor_4c_TempEest.PrazoEnts, ;
1487:                         Peso     WITH loc_nTPeso, ;
1488:                         Obs      WITH cursor_4c_TempEest.Obses, ;
1489:                         nEnvs    WITH VAL(STR(cursor_4c_Operacoes.DigEnves, 1) + TRANSFORM(cursor_4c_TempEest.Numes, "@L 999999")), ;
1490:                         GrupoDs  WITH cursor_4c_TempEest.GrupoDs, ;

*-- Linhas 1500 a 1535:
1500:             IF !EMPTY(loc_cOperacao)
1501:                 EXIT
1502:             ENDIF
1503:         ENDSCAN
1504: 
1505:         SELECT cursor_4c_TmpCabec
1506:         GO TOP
1507: 
1508:         SELECT cursor_4c_TmpItens
1509:         GO TOP
1510: 
1511:         SELECT cursor_4c_Operacoes
1512:         SET KEY TO
1513: 
1514:         *-- Do Form SigIdIse (exibicao + TableUpdate das OS geradas) fica fora
1515:         *-- do escopo desta task - ver cabecalho de SigIdIsvBO.prg. TmpCabec/
1516:         *-- TmpItens ja estao montados e corretos; aqui so se reporta o
1517:         *-- resultado da selecao.
1518:         IF !EOF("cursor_4c_TmpItens") AND !EOF("cursor_4c_TmpCabec")
1519:             MsgInfo(ALLTRIM(TRANSFORM(RECCOUNT("cursor_4c_TmpCabec"))) + " ordem(ns) de servi" + CHR(231) + CHR(227) + "o selecionada(s) para processar, " + ;
1520:                 ALLTRIM(TRANSFORM(RECCOUNT("cursor_4c_TmpItens"))) + " item(ns) no total.", "Processar")
1521:         ELSE
1522:             MsgAviso("Nenhum item selecionado para processar...", "")
1523:             THIS.txt_4c_DataEmissaoIni.SetFocus()
1524:         ENDIF
1525:     ENDPROC
1526: 
1527:     *==========================================================================
1528:     * Conta - Grupo/Conta/Descricao (filtro de movimentacao "compradora").
1529:     * Legado: Conta.Get_grupo.Valid chama fAcessoContab (validacao de acesso
1530:     * ao grupo contabil, SigCdGcr); Conta.Get_conta.Valid/Get_dconta.Valid
1531:     * chamam fAcessoContas (acesso a conta corrente, SigCdCli, filtrado pelo
1532:     * Grupo). As duas ja existem portadas em utils\functions.prg com o MESMO
1533:     * contrato do legado (pCod/pDsc preenchidos quando achado; abrem o
1534:     * picker FormBuscaSimples internamente quando nao achado exato) - padrao
1535:     * ja usado em FormSigIdIsc (mesma familia de forms).

*-- Linhas 2140 a 2148:
2140:     * Encerrar fica SEMPRE habilitado: com ControlBox = .F. e Closable = .F.
2141:     * ele e' a UNICA saida da tela - desabilita-lo prenderia o usuario.
2142:     *
2143:     * cmd_4c_Processar tem Caption ("\<Processar") e DisabledPicture definida,
2144:     * entao continua desenhando o icone enquanto desabilitado - o problema de
2145:     * botao icone-only sem icone em Enabled = .F. nao se aplica aqui.
2146:     *
2147:     * PUBLIC de proposito: o harness de teste chama este metodo de FORA da
2148:     * classe depois de atribuir this_cModoAtual (CLAUDE.md regra #3), por isso

*-- Linhas 2154 a 2161:
2154: 
2155:         loc_lProcessando = (UPPER(ALLTRIM(THIS.this_cModoAtual)) == "PROCESSANDO")
2156: 
2157:         THIS.cmd_4c_Processar.Enabled = !loc_lProcessando
2158:         THIS.cmd_4c_Encerrar.Enabled  = .T.
2159:     ENDPROC
2160: 
2161: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigIdIsvBO.prg):
*==============================================================================
* SIGIDISVBO.PRG
* Business Object para Gerar Industrializacao de Servico (SigIdIsv)
* Herda de: BusinessBase
* Tabela base das Ordens de Servico geradas: SigMvItn
*==============================================================================

DEFINE CLASS SigIdIsvBO AS BusinessBase

    *-- Parametros recebidos do form chamador (LParameters _PedEnCom, lcNomeFrm1, pGerTipo)
    this_lEncomenda       = .F.      && _PedEnCom - .T. = Encomenda, .F. = Pronta Entrega
    this_lGerarPorTipo    = .F.      && pGerTipo - .T. = Gerar Industrializacao por Tipo

    *-- Filtro periodo de emissao (SigMvCab.Datas)
    this_dDataEmissaoIni  = {}       && GetDataei
    this_dDataEmissaoFim  = {}       && GetDataef

    *-- Filtro periodo de previsao de entrega (SigMvCab.PrazoEnts)
    this_dPrazoEntregaIni = {}       && GetDatapi
    this_dPrazoEntregaFim = {}       && GetDatapf

    *-- Movimentacao / Operacao (SigCdOpe.Dopes + faixa de SigMvCab.Numes)
    this_cOperacao        = ""       && Get_Operacao (Dopes)
    this_nOperacaoIni     = 0        && Get_Operacaoi (Numes de)
    this_nOperacaoFim     = 0        && Get_Operacaof (Numes ate)

    *-- Conta (Grupo/Conta "Conta :" - GrupoOs/ContaOs ou GrupoDs/ContaDs conforme Servicos)
    this_cGrupoConta      = ""       && Conta.Get_Grupo
    this_cConta           = ""       && Conta.Get_Conta
    this_cDescricaoConta  = ""       && Conta.Get_dConta (somente exibicao)

    *-- Responsavel/Vendedor (Grupo/Conta "Vendedor :" - SigMvCab.GrVends/Vends)
    this_cGrupoVendedor   = ""       && Responsavel.Get_Grupo
    this_cVendedor        = ""       && Responsavel.Get_Conta
    this_cDescricaoVend   = ""       && Responsavel.Get_dConta (somente exibicao)

    *-- Usuario que gerou a OS original (SigMvCab.Usuars)
    this_cUsuario         = ""       && Usuario.Get_Usuario

    *-- Tipo de geracao da OS (SigInTgo.Codigos) - so habilitado quando this_lGerarPorTipo = .T.
    this_cTipoGeracaoOS   = ""       && Container1.Get_TpGOp

    *-- Numero manual da OS (SigOpPic.Numps) - so exigido quando SigCdPam.GlobAutos = 2
    this_nNumeroOS        = 0        && Cnt_Op.GetNop

    *-- Previsao de entrega da nova OS (default = Date() + SigCdPam.PrevProds)
    this_dPrevisaoEntrega = {}       && GetPrevisao

    *-- Parametros do Sistema (SigCdPam - crSigCdPam no legado, Init:1051)
    this_cGrupoPadraoCliente         = ""   && GrPadClis  char(10)
    this_cGrupoPadraoVendedor        = ""   && GrPadVens  char(10)
    this_nDiasPrevisaoProducao       = 0    && PrevProds  numeric(4,0)
    this_cOperacaoEnvelope           = ""   && DopEnvels  char(20)
    this_cOperacaoEntradaAusente     = ""   && DopEntAus  char(20)
    this_cTipoOpEntradaAusente       = ""   && TpOpEntAus char(15)
    this_nMascaraNumeroOS            = 0    && MascNums   numeric(1,0)
    this_cOperacaoPadraoPads         = ""   && DoppPads   char(20)
    this_cOperacaoPadraoServicos     = ""   && DoppServs  char(20)
    this_cOuroPadrao                 = ""   && Ouros      char(14)
    this_nGeracaoAutomaticaOS        = 0    && GlobAutos  numeric(1,0) - 2 = numero manual (Cnt_Op)
    this_cOperacaoEmpacotamentoHs    = ""   && DopEmpHs   char(20)
    this_cOperacaoRequisicaoCs       = ""   && DopReqCs   char(20)
    this_cOperacaoPedidoCs           = ""   && DopPedcs   char(20)
    this_cOperacaoCompraCs           = ""   && DopComps   char(20)
    this_cOperacaoTransferenciaCps   = ""   && DopTrfCps  char(20)

    *-- Parametros Complementares (SigCdPac - crSigCdPac no legado, Init:1053)
    this_nPesoMedioMaterialPrincipal = 0    && PesMedMtPr numeric(1,0)

    *--------------------------------------------------------------------------
    * Init - Inicializa Business Object
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cTabela     = "SigMvItn"
        THIS.this_cCampoChave = "cidchaves"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Mapeia as propriedades de parametros do sistema a
    * partir de um cursor ja populado (crSigCdPam OU crSigCdPac no legado).
    * SigCdPam e SigCdPac tem colunas DISJUNTAS: cada bloco TYPE() so entra
    * quando a coluna existe no cursor recebido, entao o MESMO metodo serve
    * para os dois SELECTs feitos por CarregarParametrosSistema().
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF VARTYPE(par_cAliasCursor) = "C" AND USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)

            *-- SigCdPam
            IF TYPE(par_cAliasCursor + ".GrPadClis") = "C"
                THIS.this_cGrupoPadraoCliente = NVL(GrPadClis, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".GrPadVens") = "C"
                THIS.this_cGrupoPadraoVendedor = NVL(GrPadVens, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".PrevProds") = "N"
                THIS.this_nDiasPrevisaoProducao = NVL(PrevProds, 0)
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopEnvels") = "C"
                THIS.this_cOperacaoEnvelope = NVL(DopEnvels, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopEntAus") = "C"
                THIS.this_cOperacaoEntradaAusente = NVL(DopEntAus, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".TpOpEntAus") = "C"
                THIS.this_cTipoOpEntradaAusente = NVL(TpOpEntAus, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".MascNums") = "N"
                THIS.this_nMascaraNumeroOS = NVL(MascNums, 0)
            ENDIF
            IF TYPE(par_cAliasCursor + ".DoppPads") = "C"
                THIS.this_cOperacaoPadraoPads = NVL(DoppPads, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DoppServs") = "C"
                THIS.this_cOperacaoPadraoServicos = NVL(DoppServs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".Ouros") = "C"
                THIS.this_cOuroPadrao = NVL(Ouros, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".GlobAutos") = "N"
                THIS.this_nGeracaoAutomaticaOS = NVL(GlobAutos, 0)
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopEmpHs") = "C"
                THIS.this_cOperacaoEmpacotamentoHs = NVL(DopEmpHs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopReqCs") = "C"
                THIS.this_cOperacaoRequisicaoCs = NVL(DopReqCs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopPedcs") = "C"
                THIS.this_cOperacaoPedidoCs = NVL(DopPedcs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopComps") = "C"
                THIS.this_cOperacaoCompraCs = NVL(DopComps, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopTrfCps") = "C"
                THIS.this_cOperacaoTransferenciaCps = NVL(DopTrfCps, "")
            ENDIF

            *-- SigCdPac
            IF TYPE(par_cAliasCursor + ".PesMedMtPr") = "N"
                THIS.this_nPesoMedioMaterialPrincipal = NVL(PesMedMtPr, 0)
            ENDIF

            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarParametrosSistema - Replica Init:1051/1053 do legado
    * (CursorQuery('SigCdPam', 'crSigCdPam', ...) + CursorQuery('SigCdPac',
    * 'crSigCdPac')). Popula this_cGrupoPadraoCliente/this_nDiasPrevisaoProducao/
    * etc, usados pelo form para os defaults de Conta.Get_Grupo, GetPrevisao e
    * visibilidade de Cnt_Op (GlobAutos = 2).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarParametrosSistema()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF

            loc_cSQL = "SELECT GrPadClis, GrPadVens, PrevProds, DopEnvels, DopEntAus," + ;
                " TpOpEntAus, MascNums, DoppPads, DoppServs, Ouros, GlobAutos," + ;
                " DopEmpHs, DopReqCs, DopPedcs, DopComps, DopTrfCps FROM SigCdPam"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Pam")

            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Pam") > 0
                THIS.CarregarDoCursor("cursor_4c_Pam")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao carregar par" + CHR(226) + "metros do sistema (SigCdPam):" + CHR(13) + CapturarErroSQL()
            ENDIF

            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF

            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigCdPac", "cursor_4c_Pac")

            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Pac") > 0
                THIS.CarregarDoCursor("cursor_4c_Pac")
            ENDIF

            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarOperacoes - Replica Init:1001-1020 (TmpOper) do legado: universo
    * de operacoes de Servicos (SigCdOpe.Servicos In (1,2)), com os dados de
    * SigOpCdd usados pelo Processar (OpeGops/CodTgOps).
    *
    * O legado tambem calcula uma coluna Acesso via fAcessoMovmto() - funcao
    * global do Fortyus NAO portada (mesma familia de FormSigIdIsr/FormCLC/
    * SigPrEtqBO/SigOpPckBO) - mas essa coluna nunca filtra o cursor final
    * (TmpOper recebe TODAS as linhas de TmpOper2, independente de Acesso);
    * por isso a omissao aqui nao muda o universo de operacoes exibido.
    *
    * par_lEncomenda: THIS.this_lEncomenda (filtro por Pesos ja documentado
    * no legado, tambem dependente de fAcessoMovmto - nao reproduzido aqui
    * pelo mesmo motivo acima).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarOperacoes()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_Operacoes")
                USE IN cursor_4c_Operacoes
            ENDIF

            loc_cSQL = "SELECT b.OpeGops, a.Dopes, a.NDopes, a.Servicos, a.CarcBars," + ;
                " a.DigEnves, a.Pesos, a.Opers, b.CodTgOps" + ;
                " FROM SigCdOpe a LEFT JOIN SigOpCdd b ON b.Dopes = a.Dopes" + ;
                " WHERE a.Servicos IN (1, 2)"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Operacoes")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Operacoes") > 0
                    SELECT cursor_4c_Operacoes
                    INDEX ON Dopes TAG Dopes
                    GO TOP
                ENDIF
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao buscar opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + CapturarErroSQL()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarTiposGeracao - Replica Init:1027-1042 (CrTmpTpGop) do legado:
    * universo de Tipos de Geracao de OS (SigInTgo), usado pelo Container1
    * quando this_lGerarPorTipo = .T.
    *
    * O legado filtra Where Acesso = 1, com Acesso calculado por
    * fChecaAcesso('SIGPRGLOT', Codigos) - essa funcao ja existe no projeto
    * como stub de compatibilidade (utils\functions.prg) e SEMPRE retorna
    * .T., entao o filtro equivale a trazer TODAS as linhas de SigInTgo.
    *--------------------------------------------------------------------------
    PROCEDURE BuscarTiposGeracao()
        LOCAL loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_TiposGeracao")
                USE IN cursor_4c_TiposGeracao
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT Codigos, Descs, Entpes, Opzers, Dopps FROM SigInTgo", ;
                "cursor_4c_TiposGeracao")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_TiposGeracao") > 0
                    SELECT cursor_4c_TiposGeracao
                    INDEX ON Codigos TAG Codigos
                    GO TOP
                ENDIF
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao buscar tipos de gera" + CHR(231) + CHR(227) + "o de OS:" + CHR(13) + CapturarErroSQL()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ExisteNumeroOS - Replica Cnt_Op.GetNop.Valid do legado: confere se o
    * numero manual de OS (SigOpPic.Numps) ja existe, quando GlobAutos = 2.
    *--------------------------------------------------------------------------
    PROCEDURE ExisteNumeroOS(par_nNumeroOS)
        LOCAL loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        IF VARTYPE(par_nNumeroOS) != "N" OR par_nNumeroOS <= 0
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_NumeroOS")
                USE IN cursor_4c_NumeroOS
            ENDIF

            loc_cSQL = "SELECT Numps FROM SigOpPic WHERE Numps = " + FormatarNumeroSQL(par_nNumeroOS, 0)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_NumeroOS")

            loc_lExiste = (loc_nResultado >= 0 AND RECCOUNT("cursor_4c_NumeroOS") > 0)

            IF USED("cursor_4c_NumeroOS")
                USE IN cursor_4c_NumeroOS
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lExiste = .F.
        ENDTRY

        RETURN loc_lExiste
    ENDPROC

    *--------------------------------------------------------------------------
    * ExisteUsuarioAtivo - Confere se o usuario (SigCdUsu.usuarios) existe e
    * esta ativo. Espelha o filtro do fwbuscaext do legado (Usuario.Get_Usuario
    * .Valid: CreateObject('fwbuscaext', ..., [Not cAtivos='N'])).
    *--------------------------------------------------------------------------
    PROCEDURE ExisteUsuarioAtivo(par_cUsuario)
        LOCAL loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        IF VARTYPE(par_cUsuario) != "C" OR EMPTY(par_cUsuario)
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_ExisteUsu")
                USE IN cursor_4c_ExisteUsu
            ENDIF

            loc_cSQL = "SELECT usuarios FROM SigCdUsu WHERE usuarios = " + EscaparSQL(par_cUsuario) + ;
                " AND NOT cAtivos = 'N'"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ExisteUsu")

            loc_lExiste = (loc_nResultado >= 0 AND RECCOUNT("cursor_4c_ExisteUsu") > 0)

            IF USED("cursor_4c_ExisteUsu")
                USE IN cursor_4c_ExisteUsu
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lExiste = .F.
        ENDTRY

        RETURN loc_lExiste
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Este BO nao sobrescreve Inserir()/Atualizar() (ver
    * decisao abaixo), entao RegistrarAuditoria() nunca chega a chamar este
    * metodo em runtime. Mantido por simetria com o padrao BusinessBase.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ""
    ENDPROC

    *==========================================================================
    * DECISAO DE PROJETO - Inserir() e Atualizar() permanecem com o
    * comportamento herdado de BusinessBase (nao sobrescritos nesta classe)
    *
    * SigIdIsv ("Gerar Industrializacao de Servico") e um form OPERACIONAL de
    * geracao em lote de Ordens de Servico, nao um cadastro de registro unico
    * - nao ha "this_cCodigo" de uma linha para Inserir()/Atualizar() gravar.
    *
    * Conferido no dump (tasks\task848\SigIdIsv_form_codigo_fonte.txt),
    * Processar.Click:
    *   - Create Cursor TmpCabec / TmpItens (linhas 1408/1414) sao CURSORES
    *     LOCAIS - os tres Insert Into do metodo (linhas 1574, 1592, 1615)
    *     gravam nesses cursores locais, nunca em tabela do SQL Server.
    *   - O Init (linhas 992-998) faz .AddCursor('SigMvCab'/'SigMvItn'/...)
    *     no poDataMgr, mas esse objeto e passado ADIANTE: "Do Form SigIdIse
    *     With ThisForm, ThisForm.DataSessionId, ThisForm.poDataMgr, ..."
    *     (linha 1642) - e o form FILHO SigIdIse quem efetivamente grava
    *     SigMvCab/SigMvItn (TableUpdate), fora do escopo desta classe/task.
    *
    * CarregarDoCursor() foi implementado acima (parametros de SigCdPam/
    * SigCdPac). ObterChavePrimaria() tambem foi implementado acima, por
    * simetria, mas nunca e chamado em runtime porque Inserir()/Atualizar()
    * nao gravam aqui.
    *==========================================================================

ENDDEFINE

