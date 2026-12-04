# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (3)
- [ALINHAMENTO] Botao 'cmd_4c_Command2' tem Top=246 mas grupo usa Top=248 (diferenca de 2px)
- [ALINHAMENTO] Botao 'cmd_4c_AdiHora' tem Top=365 mas grupo usa Top=364 (diferenca de 1px)
- [TITULO-NAO-PROPAGADO] Form define Caption mas NAO propaga para lbl_4c_Sombra/lbl_4c_Titulo. O titulo na tela ficara incorreto (ex: 'Cadastro de Testes' ao inves do titulo real). CORRIGIR: No InicializarForm, APOS ConfigurarPageFrame, adicionar: THIS.pgf_4c_Paginas.Page1.cnt_4c_Sombra.lbl_4c_Sombra.Caption = THIS.Caption (e idem para lbl_4c_Titulo)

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

### FORM (C:\4c\projeto\app\forms\operacionais\Formsigmefis.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (2667 linhas total):

*-- Linhas 53 a 61:
53: * ReducaoZ(), mesma rotina de hardware ja usada em CmdReducaoZClick) e
54: * Cancela (so fecha). cnt_4c_Txt ganha o Label generico que CmdReducaoZClick
55: * (Fase 4) ja usava como "Aguarde Leitura Fiscal..." - a referencia existente
56: * foi renomeada de ".Label1" para ".lbl_4c_Label1" (PILAR 3). Sem lookups
57: * nesta fase: o dump do SIGMEFIS.SCX nao tem nenhuma ocorrencia de
58: * fwBuscaExt/fwBuscaSel/sigacess/CreateObject de busca (conferido em
59: * tasks\task825\sigmefis_form_codigo_fonte.txt - o unico CreateObject do
60: * form inteiro e o fSqlConector da conexao, resolvido na Fase 3).
61: *

*-- Linhas 134 a 142:
134:         loc_lSucesso = .F.
135: 
136:         TRY
137:             THIS.Caption = "Administra" + CHR(231) + CHR(227) + "o da Impressora Fiscal"
138:             THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
139: 
140:             THIS.this_oBusinessObject = CREATEOBJECT("sigmefisBO")
141:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
142:                 THIS.ConfigurarPageFrame()

*-- Linhas 166 a 174:
166:                 *-- fChecaAcesso('SIGOPPOP') esta COMENTADO no SCX), entao
167:                 *-- Transferencia entre Locais nunca aparece - transcrito como
168:                 *-- esta, sem "corrigir" para o que o nome do botao sugere.
169:                 THIS.cmd_4c_CmdTrans.Visible = .F.
170: 
171:                 *-- Ultima linha do Init legado, depois do DoDefault()
172:                 THIS.AjustarAcessoBotoes()
173: 
174:                 loc_lSucesso = .T.

*-- Linhas 252 a 505:
252:     PROTECTED PROCEDURE ConfigurarContainerImpChe()
253:         THIS.AddObject("cnt_4c_ImpChe", "Container")
254:         WITH THIS.cnt_4c_ImpChe
255:             .Top     = 160
256:             .Left    = 183
257:             .Width   = 453
258:             .Height  = 152
259:             .Visible = .F.
260:         ENDWITH
261: 
262:         WITH THIS.cnt_4c_ImpChe
263:             .AddObject("lbl_4c_Titulo", "Label")
264:             WITH .lbl_4c_Titulo
265:                 .Top       = 15
266:                 .Left      = 6
267:                 .AutoSize  = .F.
268:                 .Width     = 255
269:                 .Height    = 17
270:                 .BackStyle = 0
271:                 .Alignment = 0
272:                 .ForeColor = RGB(90, 90, 90)
273:                 .Caption   = "Impress" + CHR(227) + "o de Cheque Avulso"
274:             ENDWITH
275: 
276:             .AddObject("lin_4c_Line1", "Line")
277:             WITH .lin_4c_Line1
278:                 .Top    = 36
279:                 .Left   = 6
280:                 .Width  = 255
281:                 .Height = 0
282:             ENDWITH
283: 
284:             .AddObject("lbl_4c_Banco", "Label")
285:             WITH .lbl_4c_Banco
286:                 .Top       = 64
287:                 .Left      = 58
288:                 .Width     = 46
289:                 .Height    = 17
290:                 .BackStyle = 0
291:                 .Alignment = 0
292:                 .ForeColor = RGB(90, 90, 90)
293:                 .Caption   = "Banco : "
294:             ENDWITH
295: 
296:             .AddObject("txt_4c_Banco", "TextBox")
297:             WITH .txt_4c_Banco
298:                 .Top       = 61
299:                 .Left      = 105
300:                 .Width     = 31
301:                 .Height    = 23
302:                 .Value     = 0
303:             ENDWITH
304: 
305:             .AddObject("lbl_4c_Valor", "Label")
306:             WITH .lbl_4c_Valor
307:                 .Top       = 91
308:                 .Left      = 63
309:                 .Width     = 39
310:                 .Height    = 17
311:                 .BackStyle = 0
312:                 .Alignment = 0
313:                 .ForeColor = RGB(90, 90, 90)
314:                 .Caption   = "Valor : "
315:             ENDWITH
316: 
317:             .AddObject("txt_4c_Valor", "TextBox")
318:             WITH .txt_4c_Valor
319:                 .Top       = 88
320:                 .Left      = 105
321:                 .Width     = 108
322:                 .Height    = 23
323:                 .Value     = 0
324:             ENDWITH
325: 
326:             .AddObject("lbl_4c_Data", "Label")
327:             WITH .lbl_4c_Data
328:                 .Top       = 117
329:                 .Left      = 65
330:                 .Width     = 39
331:                 .Height    = 17
332:                 .BackStyle = 0
333:                 .Alignment = 0
334:                 .ForeColor = RGB(90, 90, 90)
335:                 .Caption   = "Data : "
336:             ENDWITH
337: 
338:             .AddObject("txt_4c_DtVenc", "TextBox")
339:             WITH .txt_4c_DtVenc
340:                 .Top       = 114
341:                 .Left      = 105
342:                 .Width     = 90
343:                 .Height    = 23
344:                 .Value     = {}
345:             ENDWITH
346: 
347:             .AddObject("shp_4c_Shape1", "Shape")
348:             WITH .shp_4c_Shape1
349:                 .Top    = 12
350:                 .Left   = 271
351:                 .Width  = 173
352:                 .Height = 110
353:             ENDWITH
354: 
355:             .AddObject("cmd_4c_Ok", "CommandButton")
356:             WITH .cmd_4c_Ok
357:                 .Top     = 17
358:                 .Left    = 276
359:                 .Width   = 80
360:                 .Height  = 100
361:                 .Caption = "\<Ok"
362:             ENDWITH
363:             BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdImpCheOkClick")
364: 
365:             .AddObject("cmd_4c_CmdSair", "CommandButton")
366:             WITH .cmd_4c_CmdSair
367:                 .Top     = 17
368:                 .Left    = 358
369:                 .Width   = 80
370:                 .Height  = 100
371:                 .Caption = "\<Encerrar"
372:             ENDWITH
373:             BINDEVENT(.cmd_4c_CmdSair, "Click", THIS, "CmdImpCheCmdSairClick")
374:         ENDWITH
375:     ENDPROC
376: 
377:     *--------------------------------------------------------------------------
378:     * cnt_4c_Rodape - Cadastro do rodape do cupom fiscal (SIG.CntRodape)
379:     *--------------------------------------------------------------------------
380:     PROTECTED PROCEDURE ConfigurarContainerRodape()
381:         THIS.AddObject("cnt_4c_Rodape", "Container")
382:         WITH THIS.cnt_4c_Rodape
383:             .Top     = 166
384:             .Left    = 239
385:             .Width   = 409
386:             .Height  = 218
387:             .Visible = .F.
388:         ENDWITH
389: 
390:         WITH THIS.cnt_4c_Rodape
391:             .AddObject("lbl_4c_Titulo", "Label")
392:             WITH .lbl_4c_Titulo
393:                 .Top       = 5
394:                 .Left      = 17
395:                 .AutoSize  = .F.
396:                 .Width     = 200
397:                 .Height    = 17
398:                 .BackStyle = 0
399:                 .Alignment = 0
400:                 .ForeColor = RGB(90, 90, 90)
401:                 .Caption   = "Rodap" + CHR(233)
402:             ENDWITH
403: 
404:             .AddObject("txt_4c_Rodape1", "TextBox")
405:             WITH .txt_4c_Rodape1
406:                 .Top       = 20
407:                 .Left      = 16
408:                 .Width     = 290
409:                 .Height    = 23
410:                 .MaxLength = 40
411:                 .Value     = ""
412:             ENDWITH
413: 
414:             .AddObject("txt_4c_Rodape2", "TextBox")
415:             WITH .txt_4c_Rodape2
416:                 .Top       = 44
417:                 .Left      = 16
418:                 .Width     = 290
419:                 .Height    = 23
420:                 .MaxLength = 40
421:                 .Value     = ""
422:             ENDWITH
423: 
424:             .AddObject("txt_4c_Rodape3", "TextBox")
425:             WITH .txt_4c_Rodape3
426:                 .Top       = 68
427:                 .Left      = 16
428:                 .Width     = 290
429:                 .Height    = 23
430:                 .MaxLength = 40
431:                 .Value     = ""
432:             ENDWITH
433: 
434:             .AddObject("txt_4c_Rodape4", "TextBox")
435:             WITH .txt_4c_Rodape4
436:                 .Top       = 92
437:                 .Left      = 16
438:                 .Width     = 290
439:                 .Height    = 23
440:                 .MaxLength = 40
441:                 .Value     = ""
442:             ENDWITH
443: 
444:             .AddObject("txt_4c_Rodape5", "TextBox")
445:             WITH .txt_4c_Rodape5
446:                 .Top       = 116
447:                 .Left      = 16
448:                 .Width     = 290
449:                 .Height    = 23
450:                 .MaxLength = 40
451:                 .Value     = ""
452:             ENDWITH
453: 
454:             .AddObject("txt_4c_Rodape6", "TextBox")
455:             WITH .txt_4c_Rodape6
456:                 .Top       = 139
457:                 .Left      = 16
458:                 .Width     = 290
459:                 .Height    = 23
460:                 .MaxLength = 40
461:                 .Value     = ""
462:             ENDWITH
463: 
464:             .AddObject("txt_4c_Rodape7", "TextBox")
465:             WITH .txt_4c_Rodape7
466:                 .Top       = 162
467:                 .Left      = 16
468:                 .Width     = 290
469:                 .Height    = 23
470:                 .MaxLength = 40
471:                 .Value     = ""
472:             ENDWITH
473: 
474:             .AddObject("txt_4c_Rodape8", "TextBox")
475:             WITH .txt_4c_Rodape8
476:                 .Top       = 185
477:                 .Left      = 16
478:                 .Width     = 290
479:                 .Height    = 23
480:                 .MaxLength = 40
481:                 .Value     = ""
482:             ENDWITH
483: 
484:             .AddObject("shp_4c_Shape1", "Shape")
485:             WITH .shp_4c_Shape1
486:                 .Top    = 7
487:                 .Left   = 310
488:                 .Width  = 90
489:                 .Height = 110
490:             ENDWITH
491: 
492:             .AddObject("cmd_4c_Ok", "CommandButton")
493:             WITH .cmd_4c_Ok
494:                 .Top     = 12
495:                 .Left    = 315
496:                 .Width   = 80
497:                 .Height  = 100
498:                 .Caption = "\<Ok"
499:             ENDWITH
500:             BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdRodapeOkClick")
501:         ENDWITH
502:     ENDPROC
503: 
504:     *--------------------------------------------------------------------------
505:     * cnt_4c_Transa - Transacoes TEF efetuadas (SIG.CntTransa)

*-- Linhas 531 a 655:
531: 
532:         THIS.AddObject("cnt_4c_Transa", "Container")
533:         WITH THIS.cnt_4c_Transa
534:             .Top     = 159
535:             .Left    = 126
536:             .Width   = 547
537:             .Height  = 282
538:             .Visible = .F.
539:         ENDWITH
540: 
541:         WITH THIS.cnt_4c_Transa
542:             .AddObject("lbl_4c_Titulo", "Label")
543:             WITH .lbl_4c_Titulo
544:                 .Top       = 10
545:                 .Left      = 10
546:                 .AutoSize  = .F.
547:                 .Width     = 300
548:                 .Height    = 17
549:                 .BackStyle = 0
550:                 .Alignment = 0
551:                 .ForeColor = RGB(90, 90, 90)
552:                 .Caption   = "Transa" + CHR(231) + CHR(245) + "es Efetuadas"
553:             ENDWITH
554: 
555:             .AddObject("lin_4c_Line1", "Line")
556:             WITH .lin_4c_Line1
557:                 .Top    = 31
558:                 .Left   = 10
559:                 .Width  = 332
560:                 .Height = 0
561:             ENDWITH
562: 
563:             .AddObject("shp_4c_Shape2", "Shape")
564:             WITH .shp_4c_Shape2
565:                 .Top    = 12
566:                 .Left   = 360
567:                 .Width  = 90
568:                 .Height = 110
569:             ENDWITH
570: 
571:             .AddObject("cmd_4c_Tef", "CommandButton")
572:             WITH .cmd_4c_Tef
573:                 .Top     = 17
574:                 .Left    = 365
575:                 .Width   = 80
576:                 .Height  = 100
577:                 .Caption = "\<Tef"
578:             ENDWITH
579:             BINDEVENT(.cmd_4c_Tef, "Click", THIS, "CmdTefClick")
580: 
581:             .AddObject("shp_4c_Shape1", "Shape")
582:             WITH .shp_4c_Shape1
583:                 .Top    = 12
584:                 .Left   = 449
585:                 .Width  = 90
586:                 .Height = 110
587:             ENDWITH
588: 
589:             .AddObject("cmd_4c_Ok", "CommandButton")
590:             WITH .cmd_4c_Ok
591:                 .Top     = 17
592:                 .Left    = 454
593:                 .Width   = 80
594:                 .Height  = 100
595:                 .Caption = "\<Ok"
596:             ENDWITH
597:             BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdTransaOkClick")
598:         ENDWITH
599: 
600:         *-- Cnt_periodo (SIG.CntTransa.Cnt_periodo) - filtro de datas da grade
601:         THIS.cnt_4c_Transa.AddObject("cnt_4c_Periodo", "Container")
602:         WITH THIS.cnt_4c_Transa.cnt_4c_Periodo
603:             .Top         = 40
604:             .Left        = 11
605:             .Width       = 267
606:             .Height      = 36
607:             .BackStyle   = 0
608:             .BorderWidth = 0
609:             .Visible     = .T.
610:         ENDWITH
611: 
612:         WITH THIS.cnt_4c_Transa.cnt_4c_Periodo
613:             .AddObject("lbl_4c_Label1", "Label")
614:             WITH .lbl_4c_Label1
615:                 .Top       = 9
616:                 .Left      = 11
617:                 .Width     = 58
618:                 .Height    = 15
619:                 .BackStyle = 0
620:                 .Alignment = 0
621:                 .ForeColor = RGB(90, 90, 90)
622:                 .Caption   = "Per" + CHR(237) + "odo : "
623:             ENDWITH
624: 
625:             .AddObject("txt_4c_Dt_inicial", "TextBox")
626:             WITH .txt_4c_Dt_inicial
627:                 .Top    = 6
628:                 .Left   = 73
629:                 .Width  = 80
630:                 .Height = 23
631:                 .Value  = {}
632:             ENDWITH
633:             BINDEVENT(.txt_4c_Dt_inicial, "LostFocus", THIS, "ValidarDtInicial")
634: 
635:             .AddObject("lbl_4c_Label2", "Label")
636:             WITH .lbl_4c_Label2
637:                 .Top       = 9
638:                 .Left      = 158
639:                 .Width     = 15
640:                 .Height    = 15
641:                 .BackStyle = 0
642:                 .Alignment = 0
643:                 .ForeColor = RGB(90, 90, 90)
644:                 .Caption   = "a"
645:             ENDWITH
646: 
647:             .AddObject("txt_4c_Dt_final", "TextBox")
648:             WITH .txt_4c_Dt_final
649:                 .Top    = 6
650:                 .Left   = 170
651:                 .Width  = 80
652:                 .Height = 23
653:                 .Value  = {}
654:             ENDWITH
655:             BINDEVENT(.txt_4c_Dt_final, "LostFocus", THIS, "ValidarDtFinal")

*-- Linhas 665 a 674:
665:         THIS.cnt_4c_Transa.AddObject("grd_4c_Dados", "Grid")
666: 
667:         WITH THIS.cnt_4c_Transa.grd_4c_Dados
668:             .Top         = 85
669:             .Left        = 12
670:             .Width       = 519
671:             .Height      = 150
672:             .ReadOnly     = .T.
673:             .FontSize     = 8
674:             .RecordMark   = .F.

*-- Linhas 687 a 774:
687:             .Column1.Movable           = .F.
688:             .Column1.Resizable         = .F.
689:             .Column1.Width             = 75
690:             .Column1.Header1.Caption   = "Valor"
691:             .Column1.Header1.Alignment = 2
692: 
693:             .Column2.ControlSource     = "cursor_4c_Transacoes.cnMRedes"
694:             .Column2.Movable           = .F.
695:             .Column2.Resizable         = .F.
696:             .Column2.Width             = 75
697:             .Column2.Header1.Caption   = "Adquirente"
698:             .Column2.Header1.Alignment = 2
699: 
700:             .Column3.ControlSource     = "cursor_4c_Transacoes.cTpTrans"
701:             .Column3.Movable           = .F.
702:             .Column3.Resizable         = .F.
703:             .Column3.Width             = 75
704:             .Column3.Header1.Caption   = "Tipo Trans"
705:             .Column3.Header1.Alignment = 2
706: 
707:             .Column4.ControlSource     = "cursor_4c_Transacoes.cnNsus"
708:             .Column4.Movable           = .F.
709:             .Column4.Resizable         = .F.
710:             .Column4.Width             = 78
711:             .Column4.Header1.Caption   = "NSU"
712:             .Column4.Header1.Alignment = 2
713: 
714:             .Column5.ControlSource     = "cursor_4c_Transacoes.cnAutoriza"
715:             .Column5.Movable           = .F.
716:             .Column5.Resizable         = .F.
717:             .Column5.Width             = 78
718:             .Column5.Header1.Caption   = "Autoriza" + CHR(231) + CHR(227) + "o"
719:             .Column5.Header1.Alignment = 2
720: 
721:             .Column6.ControlSource     = "cursor_4c_Transacoes.cQtdParcs"
722:             .Column6.Movable           = .F.
723:             .Column6.Resizable         = .F.
724:             .Column6.Width             = 78
725:             .Column6.Header1.Caption   = "Qtde Parcs"
726:             .Column6.Header1.Alignment = 2
727: 
728:             .Column7.ControlSource     = "cursor_4c_Transacoes.cnDtTrans"
729:             .Column7.Movable           = .F.
730:             .Column7.Resizable         = .F.
731:             .Column7.Width             = 65
732:             .Column7.Alignment         = 2
733:             .Column7.Header1.Caption   = "Data"
734:             .Column7.Header1.Alignment = 2
735:             .Column7.Text1.Alignment   = 2
736: 
737:             .Column8.ControlSource     = "cursor_4c_Transacoes.cnHrTrans"
738:             .Column8.Movable           = .F.
739:             .Column8.Resizable         = .F.
740:             .Column8.Width             = 55
741:             .Column8.Header1.Caption   = "Hora"
742:             .Column8.Header1.Alignment = 2
743: 
744:             .Column9.ControlSource     = "cursor_4c_Transacoes.cnBandeira"
745:             .Column9.Movable           = .F.
746:             .Column9.Resizable         = .F.
747:             .Column9.Width             = 55
748:             .Column9.Header1.Caption   = "Bandeira"
749:             .Column9.Header1.Alignment = 2
750: 
751:             .Column10.ControlSource     = "cursor_4c_Transacoes.cCupomNvs"
752:             .Column10.Movable           = .F.
753:             .Column10.Resizable         = .F.
754:             .Column10.Width             = 70
755:             .Column10.Header1.Caption   = "Rede"
756:             .Column10.Header1.Alignment = 2
757: 
758:             .Column11.ControlSource     = "cursor_4c_Transacoes.cnCupoms"
759:             .Column11.Movable           = .F.
760:             .Column11.Resizable         = .F.
761:             .Column11.Width             = 60
762:             .Column11.Header1.Caption   = "Cupom"
763:             .Column11.Header1.Alignment = 2
764: 
765:             .Column12.ControlSource     = "cursor_4c_Transacoes.cDopes"
766:             .Column12.Movable           = .F.
767:             .Column12.Resizable         = .F.
768:             .Column12.Width             = 120
769:             .Column12.Header1.Caption   = "Opera" + CHR(231) + CHR(227) + "o"
770:             .Column12.Header1.Alignment = 2
771: 
772:             .FontSize = 8
773:             .SetAll("DynamicForeColor", ;
774:                 "IIF(cursor_4c_Transacoes.lCancel, RGB(255,0,0), RGB(0,0,0))", "Column")

*-- Linhas 783 a 869:
783:     PROTECTED PROCEDURE ConfigurarContainerReducao()
784:         THIS.AddObject("cnt_4c_Reducao", "Container")
785:         WITH THIS.cnt_4c_Reducao
786:             .Top     = 0
787:             .Left    = 0
788:             .Width   = THIS.Width
789:             .Height  = THIS.Height
790:             .Visible = .F.
791:         ENDWITH
792: 
793:         WITH THIS.cnt_4c_Reducao
794:             .AddObject("lbl_4c_Label1", "Label")
795:             WITH .lbl_4c_Label1
796:                 .Top       = 171
797:                 .Left      = 169
798:                 .AutoSize  = .F.
799:                 .WordWrap  = .T.
800:                 .Width     = 461
801:                 .Height    = 257
802:                 .BackStyle = 0
803:                 .Alignment = 0
804:                 .ForeColor = RGB(90, 90, 90)
805:                 .Caption   = "Esta Opera" + CHR(231) + CHR(227) + "o ir" + CHR(225) + " Encerrar as Vendas do Dia. Novas Vendas s" + ;
806:                     CHR(243) + " poder" + CHR(227) + "o ser feitas Amanh" + CHR(227) + "." + SPACE(60) + ;
807:                     "Confirma o Fechamento?"
808:             ENDWITH
809: 
810:             .AddObject("shp_4c_Shape3", "Shape")
811:             WITH .shp_4c_Shape3
812:                 .Top    = 12
813:                 .Left   = 618
814:                 .Width  = 172
815:                 .Height = 110
816:             ENDWITH
817: 
818:             .AddObject("cmd_4c_Ok", "CommandButton")
819:             WITH .cmd_4c_Ok
820:                 .Top     = 17
821:                 .Left    = 623
822:                 .Width   = 80
823:                 .Height  = 100
824:                 .Caption = "\<Ok"
825:             ENDWITH
826:             BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdReducaoOkClick")
827: 
828:             .AddObject("cmd_4c_Cancela", "CommandButton")
829:             WITH .cmd_4c_Cancela
830:                 .Top     = 17
831:                 .Left    = 704
832:                 .Width   = 80
833:                 .Height  = 100
834:                 .Caption = "\<Cancelar"
835:             ENDWITH
836:             BINDEVENT(.cmd_4c_Cancela, "Click", THIS, "CmdReducaoCancelaClick")
837:         ENDWITH
838:     ENDPROC
839: 
840:     *--------------------------------------------------------------------------
841:     * cnt_4c_Txt - Container auxiliar de texto (SIG.CntTxt, ocupa o form)
842:     *--------------------------------------------------------------------------
843:     PROTECTED PROCEDURE ConfigurarContainerTxt()
844:         THIS.AddObject("cnt_4c_Txt", "Container")
845:         WITH THIS.cnt_4c_Txt
846:             .Top     = 0
847:             .Left    = 0
848:             .Width   = THIS.Width
849:             .Height  = THIS.Height
850:             .Visible = .F.
851:         ENDWITH
852: 
853:         WITH THIS.cnt_4c_Txt
854:             .AddObject("lbl_4c_Label1", "Label")
855:             WITH .lbl_4c_Label1
856:                 .Top       = 24
857:                 .Left      = 6
858:                 .AutoSize  = .F.
859:                 .Width     = 524
860:                 .Height    = 22
861:                 .BackStyle = 0
862:                 .Alignment = 0
863:                 .ForeColor = RGB(90, 90, 90)
864:                 .Caption   = ""
865:             ENDWITH
866:         ENDWITH
867:     ENDPROC
868: 
869:     *--------------------------------------------------------------------------

*-- Linhas 892 a 902:
892:                     LOOP
893:                 ENDIF
894: 
895:                 IF INLIST(UPPER(loc_oObjeto.Name), "CMD_4C_FISLEITURA", "CMD_4C_CADFINALIZA", ;
896:                         "CMD_4C_FINBEMATECH", "CMD_4C_RECUPOM", "CMD_4C_RETEF", ;
897:                         "CMD_4C_EXCNFIS", "CMD_4C_CMDTRANS", "CMD_4C_TRANSACAO")
898:                     *-- Botao que nasce oculto no legado (depende do modelo de
899:                     *-- impressora fiscal configurado) - nao forcar Visible=.T.
900:                     LOOP
901:                 ENDIF
902: 

*-- Linhas 925 a 1368:
925:     *--------------------------------------------------------------------------
926:     PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
927:         DO CASE
928:             CASE par_nKeyCode = -1 AND THIS.cmd_4c_RelatX.Visible
929:                 NODEFAULT
930:                 THIS.cmd_4c_RelatX.Click()
931: 
932:             CASE par_nKeyCode = -2 AND THIS.cmd_4c_ReducaoZ.Visible
933:                 NODEFAULT
934:                 THIS.cmd_4c_ReducaoZ.Click()
935: 
936:             CASE par_nKeyCode = -3 AND THIS.cmd_4c_RotStatus.Visible
937:                 NODEFAULT
938:                 THIS.cmd_4c_RotStatus.Click()
939: 
940:             CASE par_nKeyCode = -4 AND THIS.cmd_4c_AbreGaveta.Visible
941:                 NODEFAULT
942:                 THIS.cmd_4c_AbreGaveta.Click()
943: 
944:             CASE par_nKeyCode = -5 AND THIS.cmd_4c_ImprChe.Visible
945:                 NODEFAULT
946:                 THIS.cmd_4c_ImprChe.Click()
947: 
948:             CASE par_nKeyCode = -6 AND THIS.cmd_4c_FisLeitura.Visible
949:                 NODEFAULT
950:                 THIS.cmd_4c_FisLeitura.Click()
951: 
952:             CASE par_nKeyCode = -7
953:                 NODEFAULT
954:                 THIS.cmd_4c_Transacao.Click()
955: 
956:             CASE par_nKeyCode = -8 AND THIS.cmd_4c_CmdExpulsa.Visible
957:                 NODEFAULT
958:                 THIS.cmd_4c_CmdExpulsa.Click()
959: 
960:             CASE par_nKeyCode = 95 AND THIS.cmd_4c_ReCupom.Visible
961:                 NODEFAULT
962:                 THIS.cmd_4c_ReCupom.Click()
963: 
964:             CASE par_nKeyCode = 96 AND THIS.cmd_4c_ReTEF.Visible
965:                 NODEFAULT
966:                 THIS.cmd_4c_ReTEF.Click()
967: 
968:             CASE par_nKeyCode = 98 AND THIS.cmd_4c_ExcNFis.Visible
969:                 NODEFAULT
970:                 THIS.cmd_4c_ExcNFis.Click()
971:         ENDCASE
972:     ENDPROC
973: 
974:     *--------------------------------------------------------------------------
975:     * ConfigurarBotoesPrincipais - barra de acoes do painel (filhos diretos do
976:     * form no legado, SIG.RelatX .. SIG.EnviaESTOQUE + SIG.Sair). Posicao,
977:     * tamanho e Visible inicial sao EXATOS ao SCX original (layout.json).
978:     *--------------------------------------------------------------------------
979:     PROTECTED PROCEDURE ConfigurarBotoesPrincipais()
980:         THIS.AddObject("cmd_4c_RelatX", "CommandButton")
981:         WITH THIS.cmd_4c_RelatX
982:             .Top = 16
983:             .Left = 165
984:             .Width = 80
985:             .Height = 100
986:             .Caption = "Leitura \<X"
987:             .Visible = .T.
988:         ENDWITH
989:         BINDEVENT(THIS.cmd_4c_RelatX, "Click", THIS, "CmdRelatXClick")
990: 
991:         THIS.AddObject("cmd_4c_ReducaoZ", "CommandButton")
992:         WITH THIS.cmd_4c_ReducaoZ
993:             .Top = 16
994:             .Left = 263
995:             .Width = 80
996:             .Height = 100
997:             .Caption = "Redu" + CHR(231) + CHR(227) + "o \<Z"
998:             .Visible = .T.
999:         ENDWITH
1000:         BINDEVENT(THIS.cmd_4c_ReducaoZ, "Click", THIS, "CmdReducaoZClick")
1001: 
1002:         THIS.AddObject("cmd_4c_RotStatus", "CommandButton")
1003:         WITH THIS.cmd_4c_RotStatus
1004:             .Top = 16
1005:             .Left = 67
1006:             .Width = 80
1007:             .Height = 100
1008:             .Caption = "<F4>\<Status"
1009:             .Visible = .T.
1010:         ENDWITH
1011:         BINDEVENT(THIS.cmd_4c_RotStatus, "Click", THIS, "CmdRotStatusClick")
1012: 
1013:         THIS.AddObject("cmd_4c_AdiHora", "CommandButton")
1014:         WITH THIS.cmd_4c_AdiHora
1015:             .Top = 365
1016:             .Left = 557
1017:             .Width = 80
1018:             .Height = 100
1019:             .Caption = "Adianta U\<ma Hora"
1020:             .Visible = .T.
1021:         ENDWITH
1022:         BINDEVENT(THIS.cmd_4c_AdiHora, "Click", THIS, "CmdAdiHoraClick")
1023: 
1024:         THIS.AddObject("cmd_4c_AtraHora", "CommandButton")
1025:         WITH THIS.cmd_4c_AtraHora
1026:             .Top = 132
1027:             .Left = 361
1028:             .Width = 80
1029:             .Height = 100
1030:             .Caption = "A\<trasa Uma Hora"
1031:             .Visible = .T.
1032:         ENDWITH
1033:         BINDEVENT(THIS.cmd_4c_AtraHora, "Click", THIS, "CmdAtraHoraClick")
1034: 
1035:         THIS.AddObject("cmd_4c_VendaCancel", "CommandButton")
1036:         WITH THIS.cmd_4c_VendaCancel
1037:             .Top = 248
1038:             .Left = 67
1039:             .Width = 80
1040:             .Height = 100
1041:             .Caption = "\<Cancela Venda"
1042:             .Visible = .T.
1043:         ENDWITH
1044:         BINDEVENT(THIS.cmd_4c_VendaCancel, "Click", THIS, "CmdVendaCancelClick")
1045: 
1046:         THIS.AddObject("cmd_4c_FisOper", "CommandButton")
1047:         WITH THIS.cmd_4c_FisOper
1048:             .Top = 364
1049:             .Left = 67
1050:             .Width = 80
1051:             .Height = 100
1052:             .Caption = "Programa \<Operador"
1053:             .Visible = .T.
1054:         ENDWITH
1055:         BINDEVENT(THIS.cmd_4c_FisOper, "Click", THIS, "CmdFisOperClick")
1056: 
1057:         THIS.AddObject("cmd_4c_SigFiNv", "CommandButton")
1058:         WITH THIS.cmd_4c_SigFiNv
1059:             .Top = 132
1060:             .Left = 557
1061:             .Width = 80
1062:             .Height = 100
1063:             .Caption = "\<Finaliza Venda Incompleta"
1064:             .Visible = .T.
1065:         ENDWITH
1066:         BINDEVENT(THIS.cmd_4c_SigFiNv, "Click", THIS, "CmdSigFiNvClick")
1067: 
1068:         THIS.AddObject("cmd_4c_Rodape", "CommandButton")
1069:         WITH THIS.cmd_4c_Rodape
1070:             .Top = 479
1071:             .Left = 67
1072:             .Width = 80
1073:             .Height = 100
1074:             .Caption = "Cadastro de \<Rodap" + CHR(233)
1075:             .Visible = .T.
1076:         ENDWITH
1077:         BINDEVENT(THIS.cmd_4c_Rodape, "Click", THIS, "CmdRodapeClick")
1078: 
1079:         THIS.AddObject("cmd_4c_FisLeitura", "CommandButton")
1080:         WITH THIS.cmd_4c_FisLeitura
1081:             .Top = 132
1082:             .Left = 652
1083:             .Width = 80
1084:             .Height = 100
1085:             .Caption = "<F7>\<Leitura Mem" + CHR(243) + "ria Fiscal"
1086:             .Visible = .F.
1087:         ENDWITH
1088:         BINDEVENT(THIS.cmd_4c_FisLeitura, "Click", THIS, "CmdFisLeituraClick")
1089: 
1090:         THIS.AddObject("cmd_4c_CadFinaliza", "CommandButton")
1091:         WITH THIS.cmd_4c_CadFinaliza
1092:             .Top = 479
1093:             .Left = 263
1094:             .Width = 80
1095:             .Height = 100
1096:             .Caption = "C\<adastro Finalizadoras"
1097:             .Visible = .F.
1098:         ENDWITH
1099:         BINDEVENT(THIS.cmd_4c_CadFinaliza, "Click", THIS, "CmdCadFinalizaClick")
1100: 
1101:         THIS.AddObject("cmd_4c_FinalCupVinc", "CommandButton")
1102:         WITH THIS.cmd_4c_FinalCupVinc
1103:             .Top = 248
1104:             .Left = 165
1105:             .Width = 80
1106:             .Height = 100
1107:             .Caption = "Finaliza C\<upom Vinculado"
1108:             .Visible = .T.
1109:         ENDWITH
1110:         BINDEVENT(THIS.cmd_4c_FinalCupVinc, "Click", THIS, "CmdFinalCupVincClick")
1111: 
1112:         THIS.AddObject("cmd_4c_FechaCupom", "CommandButton")
1113:         WITH THIS.cmd_4c_FechaCupom
1114:             .Top = 248
1115:             .Left = 263
1116:             .Width = 80
1117:             .Height = 100
1118:             .Caption = "F\<echa Cupom "
1119:             .Visible = .T.
1120:         ENDWITH
1121:         BINDEVENT(THIS.cmd_4c_FechaCupom, "Click", THIS, "CmdFechaCupomClick")
1122: 
1123:         THIS.AddObject("cmd_4c_AbreGaveta", "CommandButton")
1124:         WITH THIS.cmd_4c_AbreGaveta
1125:             .Top = 248
1126:             .Left = 557
1127:             .Width = 80
1128:             .Height = 100
1129:             .Caption = "<F5>Abre \<Gaveta"
1130:             .Visible = .T.
1131:         ENDWITH
1132:         BINDEVENT(THIS.cmd_4c_AbreGaveta, "Click", THIS, "CmdAbreGavetaClick")
1133: 
1134:         THIS.AddObject("cmd_4c_ImprChe", "CommandButton")
1135:         WITH THIS.cmd_4c_ImprChe
1136:             .Top = 364
1137:             .Left = 263
1138:             .Width = 80
1139:             .Height = 100
1140:             .Caption = "<F6>Imprime C\<hq"
1141:             .Visible = .T.
1142:         ENDWITH
1143:         BINDEVENT(THIS.cmd_4c_ImprChe, "Click", THIS, "CmdImprCheClick")
1144: 
1145:         THIS.AddObject("cmd_4c_FinBematech", "CommandButton")
1146:         WITH THIS.cmd_4c_FinBematech
1147:             .Top = 479
1148:             .Left = 165
1149:             .Width = 80
1150:             .Height = 100
1151:             .Caption = "F\<inalizadora BEMATECH"
1152:             .Visible = .F.
1153:         ENDWITH
1154:         BINDEVENT(THIS.cmd_4c_FinBematech, "Click", THIS, "CmdFinBematechClick")
1155: 
1156:         THIS.AddObject("cmd_4c_CmdExpulsa", "CommandButton")
1157:         WITH THIS.cmd_4c_CmdExpulsa
1158:             .Top = 364
1159:             .Left = 165
1160:             .Width = 80
1161:             .Height = 100
1162:             .Caption = "<F9> Expulsa Cheque"
1163:             .Visible = .T.
1164:         ENDWITH
1165:         BINDEVENT(THIS.cmd_4c_CmdExpulsa, "Click", THIS, "CmdExpulsarChequeClick")
1166: 
1167:         THIS.AddObject("cmd_4c_ReCupom", "CommandButton")
1168:         WITH THIS.cmd_4c_ReCupom
1169:             .Top = 248
1170:             .Left = 361
1171:             .Width = 80
1172:             .Height = 100
1173:             .Caption = "<Crt+F2> Cupom A\<dicional"
1174:             .Visible = .F.
1175:         ENDWITH
1176:         BINDEVENT(THIS.cmd_4c_ReCupom, "Click", THIS, "CmdReCupomClick")
1177: 
1178:         THIS.AddObject("cmd_4c_ReTEF", "CommandButton")
1179:         WITH THIS.cmd_4c_ReTEF
1180:             .Top = 16
1181:             .Left = 557
1182:             .Width = 80
1183:             .Height = 100
1184:             .Caption = "<Crt+F3> Reimp TEF"
1185:             .Visible = .F.
1186:         ENDWITH
1187:         BINDEVENT(THIS.cmd_4c_ReTEF, "Click", THIS, "CmdReTEFClick")
1188: 
1189:         THIS.AddObject("cmd_4c_ExcNFis", "CommandButton")
1190:         WITH THIS.cmd_4c_ExcNFis
1191:             .Top = 132
1192:             .Left = 459
1193:             .Width = 80
1194:             .Height = 100
1195:             .Caption = "<Crt+F5> Canc Comp N Fiscal"
1196:             .Visible = .F.
1197:         ENDWITH
1198:         BINDEVENT(THIS.cmd_4c_ExcNFis, "Click", THIS, "CmdExcNFisClick")
1199: 
1200:         THIS.AddObject("cmd_4c_CmdTrans", "CommandButton")
1201:         WITH THIS.cmd_4c_CmdTrans
1202:             .Top = 248
1203:             .Left = 459
1204:             .Width = 80
1205:             .Height = 100
1206:             .Caption = "T\<ransfer" + CHR(234) + "ncia entre Locais"
1207:             .Visible = .F.
1208:         ENDWITH
1209:         BINDEVENT(THIS.cmd_4c_CmdTrans, "Click", THIS, "CmdTransferenciaLocaisClick")
1210: 
1211:         THIS.AddObject("cmd_4c_Command1", "CommandButton")
1212:         WITH THIS.cmd_4c_Command1
1213:             .Top = 364
1214:             .Left = 459
1215:             .Width = 80
1216:             .Height = 100
1217:             .Caption = "Verifica \<PinPad"
1218:             .Visible = .T.
1219:         ENDWITH
1220:         BINDEVENT(THIS.cmd_4c_Command1, "Click", THIS, "CmdVerificarPinPadClick")
1221: 
1222:         THIS.AddObject("cmd_4c_CmdCupom", "CommandButton")
1223:         WITH THIS.cmd_4c_CmdCupom
1224:             .Top = 132
1225:             .Left = 165
1226:             .Width = 80
1227:             .Height = 100
1228:             .Caption = "\<Visualiza" + CHR(231) + CHR(227) + "o de Cupom"
1229:             .Visible = .T.
1230:         ENDWITH
1231:         BINDEVENT(THIS.cmd_4c_CmdCupom, "Click", THIS, "CmdVisualizarCupomClick")
1232: 
1233:         THIS.AddObject("cmd_4c_Command2", "CommandButton")
1234:         WITH THIS.cmd_4c_Command2
1235:             .Top = 246
1236:             .Left = 653
1237:             .Width = 80
1238:             .Height = 100
1239:             .Caption = "\<Inicializa Movimento"
1240:             .Visible = .T.
1241:         ENDWITH
1242:         BINDEVENT(THIS.cmd_4c_Command2, "Click", THIS, "CmdInicializarMovimentoClick")
1243: 
1244:         THIS.AddObject("cmd_4c_Command3", "CommandButton")
1245:         WITH THIS.cmd_4c_Command3
1246:             .Top = 364
1247:             .Left = 361
1248:             .Width = 80
1249:             .Height = 100
1250:             .Caption = "\<RFD"
1251:             .Visible = .T.
1252:         ENDWITH
1253:         BINDEVENT(THIS.cmd_4c_Command3, "Click", THIS, "CmdRfdClick")
1254: 
1255:         THIS.AddObject("cmd_4c_Command4", "CommandButton")
1256:         WITH THIS.cmd_4c_Command4
1257:             .Top = 364
1258:             .Left = 654
1259:             .Width = 80
1260:             .Height = 100
1261:             .Caption = "Cadastro de RFD"
1262:             .Visible = .T.
1263:         ENDWITH
1264:         BINDEVENT(THIS.cmd_4c_Command4, "Click", THIS, "CmdCadastroRfdClick")
1265: 
1266:         THIS.AddObject("cmd_4c_Command5", "CommandButton")
1267:         WITH THIS.cmd_4c_Command5
1268:             .Top = 132
1269:             .Left = 67
1270:             .Width = 80
1271:             .Height = 100
1272:             .Caption = "\<MFD - TDM Cotepe52"
1273:             .Visible = .T.
1274:         ENDWITH
1275:         BINDEVENT(THIS.cmd_4c_Command5, "Click", THIS, "CmdMfdCotepe52Click")
1276: 
1277:         THIS.AddObject("cmd_4c_Sair", "CommandButton")
1278:         WITH THIS.cmd_4c_Sair
1279:             .Top = 17
1280:             .Left = 706
1281:             .Width = 75
1282:             .Height = 75
1283:             .Caption = "\<Encerrar"
1284:             .Visible = .T.
1285:         ENDWITH
1286:         BINDEVENT(THIS.cmd_4c_Sair, "Click", THIS, "CmdSairClick")
1287: 
1288:         THIS.AddObject("cmd_4c_Command6", "CommandButton")
1289:         WITH THIS.cmd_4c_Command6
1290:             .Top = 479
1291:             .Left = 557
1292:             .Width = 80
1293:             .Height = 100
1294:             .Caption = "Cadastro Tributos"
1295:             .Visible = .T.
1296:         ENDWITH
1297:         BINDEVENT(THIS.cmd_4c_Command6, "Click", THIS, "CmdCadastroTributosClick")
1298: 
1299:         THIS.AddObject("cmd_4c_Command7", "CommandButton")
1300:         WITH THIS.cmd_4c_Command7
1301:             .Top = 479
1302:             .Left = 361
1303:             .Width = 80
1304:             .Height = 100
1305:             .Caption = "Cadastro Forma Pagto"
1306:             .Visible = .T.
1307:         ENDWITH
1308:         BINDEVENT(THIS.cmd_4c_Command7, "Click", THIS, "CmdCadastroFormaPagtoClick")
1309: 
1310:         THIS.AddObject("cmd_4c_Command8", "CommandButton")
1311:         WITH THIS.cmd_4c_Command8
1312:             .Top = 479
1313:             .Left = 654
1314:             .Width = 80
1315:             .Height = 100
1316:             .Caption = "Cadastro N" + CHR(227) + "o Fiscal"
1317:             .Visible = .T.
1318:         ENDWITH
1319:         BINDEVENT(THIS.cmd_4c_Command8, "Click", THIS, "CmdCadastroNaoFiscalClick")
1320: 
1321:         THIS.AddObject("cmd_4c_CmdRelGer", "CommandButton")
1322:         WITH THIS.cmd_4c_CmdRelGer
1323:             .Top = 479
1324:             .Left = 459
1325:             .Width = 80
1326:             .Height = 100
1327:             .Caption = "Cadastro Rel Gerencial"
1328:             .Visible = .T.
1329:         ENDWITH
1330:         BINDEVENT(THIS.cmd_4c_CmdRelGer, "Click", THIS, "CmdCadastroRelGerencialClick")
1331: 
1332:         THIS.AddObject("cmd_4c_Transacao", "CommandButton")
1333:         WITH THIS.cmd_4c_Transacao
1334:             .Top = 16
1335:             .Left = 460
1336:             .Width = 80
1337:             .Height = 100
1338:             .Caption = "<F8>\<Transa" + CHR(231) + CHR(245) + "es Efetuadas"
1339:             .Visible = .F.
1340:         ENDWITH
1341:         BINDEVENT(THIS.cmd_4c_Transacao, "Click", THIS, "CmdTransacaoClick")
1342: 
1343:         THIS.AddObject("cmd_4c_Command10", "CommandButton")
1344:         WITH THIS.cmd_4c_Command10
1345:             .Top = 16
1346:             .Left = 362
1347:             .Width = 80
1348:             .Height = 100
1349:             .Caption = "Comandos ADM TEF"
1350:             .Visible = .T.
1351:         ENDWITH
1352:         BINDEVENT(THIS.cmd_4c_Command10, "Click", THIS, "CmdComandosAdmTefClick")
1353: 
1354:         THIS.AddObject("cmd_4c_EnviaESTOQUE", "CommandButton")
1355:         WITH THIS.cmd_4c_EnviaESTOQUE
1356:             .Top = 132
1357:             .Left = 265
1358:             .Width = 80
1359:             .Height = 100
1360:             .Caption = "Gerar XML ao FISCO - ESTOQUE"
1361:             .Visible = .T.
1362:         ENDWITH
1363:         BINDEVENT(THIS.cmd_4c_EnviaESTOQUE, "Click", THIS, "CmdEnviaEstoqueClick")
1364:     ENDPROC
1365: 
1366:     *--------------------------------------------------------------------------
1367:     * AjustarAcessoBotoes - transcricao do "PROCEDURE habilitabotao" do legado
1368:     * (296 linhas do SCX), que o legado chama no FIM do Init e de novo a cada

*-- Linhas 1413 a 1477:
1413:         * 1. bloco "With Thisform" do habilitabotao
1414:         *======================================================================
1415:         WITH THIS
1416:             .cmd_4c_RelatX.Enabled       = fChecaAcesso("RELATX")
1417:             .cmd_4c_RelatX.Visible       = .cmd_4c_RelatX.Enabled
1418: 
1419:             .cmd_4c_ReducaoZ.Enabled     = fChecaAcesso("REDUCAOZ")
1420:             .cmd_4c_ReducaoZ.Visible     = .cmd_4c_ReducaoZ.Enabled
1421: 
1422:             .cmd_4c_RotStatus.Enabled    = fChecaAcesso("ROTSTATUS")
1423:             .cmd_4c_RotStatus.Visible    = .cmd_4c_RotStatus.Enabled
1424: 
1425:             .cmd_4c_AdiHora.Enabled      = fChecaAcesso("ADIHORA") AND loc_nPafEcfs <> 1
1426:             .cmd_4c_AdiHora.Visible      = .cmd_4c_AdiHora.Enabled
1427: 
1428:             .cmd_4c_AtraHora.Enabled     = fChecaAcesso("ATRAHORA") AND loc_nPafEcfs <> 1
1429:             .cmd_4c_AtraHora.Visible     = .cmd_4c_AtraHora.Enabled
1430: 
1431:             .cmd_4c_VendaCancel.Enabled  = fChecaAcesso("VENDACANCEL") AND loc_nPafEcfs <> 1
1432:             .cmd_4c_VendaCancel.Visible  = .cmd_4c_VendaCancel.Enabled
1433: 
1434:             .cmd_4c_FisLeitura.Enabled   = fChecaAcesso("SIGFIMEF") AND loc_nPafEcfs <> 1
1435:             .cmd_4c_FisLeitura.Visible   = .cmd_4c_FisLeitura.Enabled
1436: 
1437:             .cmd_4c_FinalCupVinc.Enabled = fChecaAcesso("CUPVINC") AND loc_nPafEcfs <> 1
1438:             .cmd_4c_FinalCupVinc.Visible = .cmd_4c_FinalCupVinc.Enabled
1439: 
1440:             .cmd_4c_CadFinaliza.Enabled  = fChecaAcesso("FINALIZA") AND loc_nPafEcfs <> 1
1441:             .cmd_4c_CadFinaliza.Visible  = .cmd_4c_CadFinaliza.Enabled
1442: 
1443:             *-- Transacao: o legado liga INCONDICIONALMENTE aqui (o ramo
1444:             *-- "S/IMPRESSORA" do DO CASE e o unico que reavalia)
1445:             .cmd_4c_Transacao.Enabled    = .T.
1446:             .cmd_4c_Transacao.Visible    = .cmd_4c_Transacao.Enabled
1447: 
1448:             *-- CmdCupom nasce oculto e so o DO CASE o expoe, e so quando a ECF
1449:             *-- identificada em SigFiMpF tem MFD (ImpMfds = 1)
1450:             .cmd_4c_CmdCupom.Visible     = .F.
1451: 
1452:             .cmd_4c_Command1.Enabled     = (loc_nPafEcfs <> 1)
1453:             .cmd_4c_Command1.Visible     = .cmd_4c_Command1.Enabled
1454: 
1455:             .cmd_4c_Command2.Visible     = .F.
1456: 
1457:             .cmd_4c_Command3.Enabled     = fChecaAcesso("SIGPROEF", "RFD") AND loc_nPafEcfs <> 1
1458:             .cmd_4c_Command3.Visible     = .cmd_4c_Command3.Enabled
1459: 
1460:             .cmd_4c_Command4.Enabled     = (loc_nPafEcfs <> 1)
1461:             .cmd_4c_Command4.Visible     = .cmd_4c_Command4.Enabled
1462: 
1463:             .cmd_4c_Command5.Visible     = .F.
1464:             .cmd_4c_Command6.Visible     = .F.
1465:             .cmd_4c_Command7.Visible     = .F.
1466:             .cmd_4c_Command8.Visible     = .F.
1467:             .cmd_4c_CmdRelGer.Visible    = .F.
1468: 
1469:             *-- "EnviaESTOQUE.Enabled=(crEmp.estas='SC')": a geracao de XML de
1470:             *-- estoque ao fisco e exigencia de Santa Catarina
1471:             .cmd_4c_EnviaESTOQUE.Enabled = (UPPER(ALLTRIM(NVL(loc_oBO.this_cEstado, ""))) == "SC")
1472:             .cmd_4c_EnviaESTOQUE.Visible = .cmd_4c_EnviaESTOQUE.Enabled
1473:         ENDWITH
1474: 
1475:         *======================================================================
1476:         * llcmdCupom - "Visualizacao de Cupom" so aparece quando a ECF
1477:         * identificada pelo numero de fabricacao tem MFD (SigFiMpF.ImpMfds = 1)

*-- Linhas 1493 a 1727:
1493:         DO CASE
1494:             CASE loc_cImps == "SWEDA" OR loc_cImps == "ELGIN"
1495:                 WITH THIS
1496:                     .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV")
1497:                     .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
1498:                     .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE")
1499:                     .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
1500:                     .cmd_4c_FisOper.Enabled     = .F.
1501:                     .cmd_4c_FisOper.Visible     = .F.
1502:                     .cmd_4c_FechaCupom.Enabled  = .F.
1503:                     .cmd_4c_FechaCupom.Visible  = .F.
1504:                     .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA")
1505:                     .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
1506:                     .cmd_4c_ReCupom.Enabled     = .F.
1507:                     .cmd_4c_ReCupom.Visible     = .F.
1508:                     .cmd_4c_ReTEF.Enabled       = .F.
1509:                     .cmd_4c_ReTEF.Visible       = .F.
1510:                     .cmd_4c_ExcNFis.Enabled     = .F.
1511:                     .cmd_4c_ExcNFis.Visible     = .F.
1512:                     .cmd_4c_ImprChe.Enabled     = .F.
1513:                     .cmd_4c_ImprChe.Visible     = .F.
1514:                     .cmd_4c_CmdCupom.Visible    = loc_lCmdCupom
1515:                 ENDWITH
1516: 
1517:             CASE loc_cImps == "NSWEDA"
1518:                 WITH THIS
1519:                     .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV")
1520:                     .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
1521:                     .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE")
1522:                     .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
1523:                     .cmd_4c_FisOper.Enabled     = .F.
1524:                     .cmd_4c_FisOper.Visible     = .F.
1525:                     .cmd_4c_FechaCupom.Enabled  = .F.
1526:                     .cmd_4c_FechaCupom.Visible  = .F.
1527:                     .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA")
1528:                     .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
1529:                     .cmd_4c_ReCupom.Enabled     = fChecaAcesso("RECUPOM")
1530:                     .cmd_4c_ReCupom.Visible     = .cmd_4c_ReCupom.Enabled
1531:                     .cmd_4c_ReTEF.Enabled       = .F.
1532:                     .cmd_4c_ReTEF.Visible       = .F.
1533:                     .cmd_4c_ExcNFis.Enabled     = .F.
1534:                     .cmd_4c_ExcNFis.Visible     = .F.
1535:                     .cmd_4c_ImprChe.Enabled     = .F.
1536:                     .cmd_4c_ImprChe.Visible     = .F.
1537:                     .cmd_4c_CmdCupom.Visible    = loc_lCmdCupom
1538:                     .cmd_4c_Command3.Enabled    = fChecaAcesso("SIGPROEF", "RFD")
1539:                     .cmd_4c_Command3.Visible    = .cmd_4c_Command3.Enabled
1540:                     .cmd_4c_Command5.Enabled    = fChecaAcesso("SIGPROEF", "MFD")
1541:                     .cmd_4c_Command5.Visible    = .cmd_4c_Command5.Enabled
1542:                     .cmd_4c_Command6.Enabled    = fChecaAcesso("SIGPROEF", "ALIQUOTA")
1543:                     .cmd_4c_Command6.Visible    = .cmd_4c_Command6.Enabled
1544:                     .cmd_4c_Command7.Enabled    = fChecaAcesso("SIGPROEF", "PAGAMENTO")
1545:                     .cmd_4c_Command7.Visible    = .cmd_4c_Command7.Enabled
1546:                     .cmd_4c_Command8.Enabled    = fChecaAcesso("SIGPROEF", "NFISCAL")
1547:                     .cmd_4c_Command8.Visible    = .cmd_4c_Command8.Enabled
1548:                     .cmd_4c_CmdRelGer.Enabled   = fChecaAcesso("SIGPROEF", "RELGER")
1549:                     .cmd_4c_CmdRelGer.Visible   = .cmd_4c_CmdRelGer.Enabled
1550:                 ENDWITH
1551: 
1552:             CASE loc_cImps == "BEMATECH"
1553:                 WITH THIS
1554:                     .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV")
1555:                     .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
1556:                     .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE")
1557:                     .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
1558:                     .cmd_4c_FisOper.Enabled     = .F.
1559:                     .cmd_4c_FisOper.Visible     = .F.
1560:                     .cmd_4c_FechaCupom.Enabled  = .F.
1561:                     .cmd_4c_FechaCupom.Visible  = .F.
1562:                     .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA")
1563:                     .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
1564:                     .cmd_4c_ImprChe.Enabled     = .F.
1565:                     .cmd_4c_ImprChe.Visible     = .F.
1566:                     .cmd_4c_ReCupom.Enabled     = .F.
1567:                     .cmd_4c_ReCupom.Visible     = .F.
1568:                     .cmd_4c_ReTEF.Enabled       = .F.
1569:                     .cmd_4c_ReTEF.Visible       = .F.
1570:                     .cmd_4c_ExcNFis.Enabled     = .F.
1571:                     .cmd_4c_ExcNFis.Visible     = .F.
1572:                     .cmd_4c_FinBematech.Enabled = fChecaAcesso("FINBEMATEC")
1573:                     .cmd_4c_FinBematech.Visible = .cmd_4c_FinBematech.Enabled
1574:                     .cmd_4c_Command3.Enabled    = fChecaAcesso("SIGPROEF", "RFD")
1575:                     .cmd_4c_Command3.Visible    = .cmd_4c_Command3.Enabled
1576:                     .cmd_4c_Command6.Enabled    = fChecaAcesso("SIGPROEF", "ALIQUOTA")
1577:                     .cmd_4c_Command6.Visible    = .cmd_4c_Command6.Enabled
1578:                     .cmd_4c_Command7.Enabled    = fChecaAcesso("SIGPROEF", "PAGAMENTO")
1579:                     .cmd_4c_Command7.Visible    = .cmd_4c_Command7.Enabled
1580:                     .cmd_4c_Command8.Enabled    = fChecaAcesso("SIGPROEF", "NFISCAL")
1581:                     .cmd_4c_Command8.Visible    = .cmd_4c_Command8.Enabled
1582:                 ENDWITH
1583: 
1584:             CASE loc_cImps == "BEMA8501"
1585:                 WITH THIS
1586:                     .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV") AND loc_nPafEcfs <> 1
1587:                     .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
1588:                     .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE") AND loc_nPafEcfs <> 1
1589:                     .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
1590:                     .cmd_4c_FisOper.Enabled     = .F.
1591:                     .cmd_4c_FisOper.Visible     = .F.
1592:                     .cmd_4c_FechaCupom.Enabled  = .F.
1593:                     .cmd_4c_FechaCupom.Visible  = .F.
1594:                     .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA") AND loc_nPafEcfs <> 1
1595:                     .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
1596:                     .cmd_4c_ImprChe.Enabled     = (loc_nPafEcfs <> 1)
1597:                     .cmd_4c_ImprChe.Visible     = (loc_nPafEcfs <> 1)
1598:                     .cmd_4c_ReCupom.Enabled     = fChecaAcesso("RECUPOM") AND loc_nPafEcfs <> 1
1599:                     .cmd_4c_ReCupom.Visible     = .cmd_4c_ReCupom.Enabled
1600:                     .cmd_4c_ReTEF.Enabled       = fChecaAcesso("RETEF")
1601:                     .cmd_4c_ReTEF.Visible       = .cmd_4c_ReTEF.Enabled
1602:                     .cmd_4c_ExcNFis.Enabled     = fChecaAcesso("EXCNF") AND loc_nPafEcfs <> 1
1603:                     .cmd_4c_ExcNFis.Visible     = .cmd_4c_ExcNFis.Enabled
1604:                     .cmd_4c_FinBematech.Enabled = fChecaAcesso("FINBEMATEC") AND loc_nPafEcfs <> 1
1605:                     .cmd_4c_FinBematech.Visible = .cmd_4c_FinBematech.Enabled
1606:                     .cmd_4c_CmdCupom.Visible    = loc_lCmdCupom
1607:                     .cmd_4c_Command3.Enabled    = fChecaAcesso("SIGPROEF", "RFD") AND loc_nPafEcfs <> 1
1608:                     .cmd_4c_Command3.Visible    = .cmd_4c_Command3.Enabled
1609:                     .cmd_4c_Command5.Enabled    = fChecaAcesso("SIGPROEF", "MFD") AND loc_lCmdCupom
1610:                     .cmd_4c_Command5.Visible    = .cmd_4c_Command5.Enabled
1611:                     .cmd_4c_Command6.Enabled    = fChecaAcesso("SIGPROEF", "ALIQUOTA") AND loc_nPafEcfs <> 1
1612:                     .cmd_4c_Command6.Visible    = .cmd_4c_Command6.Enabled
1613:                     .cmd_4c_Command7.Enabled    = fChecaAcesso("SIGPROEF", "PAGAMENTO") AND loc_nPafEcfs <> 1
1614:                     .cmd_4c_Command7.Visible    = .cmd_4c_Command7.Enabled
1615:                     .cmd_4c_Command8.Enabled    = fChecaAcesso("SIGPROEF", "NFISCAL") AND loc_nPafEcfs <> 1
1616:                     .cmd_4c_Command8.Visible    = .cmd_4c_Command8.Enabled
1617:                     .cmd_4c_CmdRelGer.Enabled   = fChecaAcesso("SIGPROEF", "RELGER") AND loc_nPafEcfs <> 1
1618:                     .cmd_4c_CmdRelGer.Visible   = .cmd_4c_CmdRelGer.Enabled
1619:                 ENDWITH
1620: 
1621:             CASE loc_cImps == "DARUMA" OR loc_cImps == "EPSON"
1622:                 WITH THIS
1623:                     .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV") AND loc_nPafEcfs <> 1
1624:                     .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
1625:                     .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE") AND loc_nPafEcfs <> 1
1626:                     .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
1627:                     .cmd_4c_FisOper.Enabled     = .F.
1628:                     .cmd_4c_FisOper.Visible     = .F.
1629:                     .cmd_4c_FechaCupom.Enabled  = .F.
1630:                     .cmd_4c_FechaCupom.Visible  = .F.
1631:                     .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA") AND loc_nPafEcfs <> 1
1632:                     .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
1633:                     .cmd_4c_ImprChe.Enabled     = .F.
1634:                     .cmd_4c_ImprChe.Visible     = .F.
1635:                     .cmd_4c_ReCupom.Enabled     = fChecaAcesso("RECUPOM") AND loc_nPafEcfs <> 1
1636:                     .cmd_4c_ReCupom.Visible     = .cmd_4c_ReCupom.Enabled
1637:                     .cmd_4c_ReTEF.Enabled       = fChecaAcesso("RETEF")
1638:                     .cmd_4c_ReTEF.Visible       = .cmd_4c_ReTEF.Enabled
1639:                     .cmd_4c_CmdCupom.Visible    = loc_lCmdCupom
1640:                     *-- "Inicializa Movimento" so na EPSON
1641:                     .cmd_4c_Command2.Visible    = (loc_cImps == "EPSON")
1642:                     .cmd_4c_Command3.Enabled    = fChecaAcesso("SIGPROEF", "RFD") AND loc_nPafEcfs <> 1
1643:                     .cmd_4c_Command3.Visible    = .cmd_4c_Command3.Enabled
1644:                     .cmd_4c_Command5.Enabled    = fChecaAcesso("SIGPROEF", "MFD") AND loc_lCmdCupom
1645:                     .cmd_4c_Command5.Visible    = .cmd_4c_Command5.Enabled
1646:                     .cmd_4c_Command6.Enabled    = fChecaAcesso("SIGPROEF", "ALIQUOTA") AND loc_nPafEcfs <> 1
1647:                     .cmd_4c_Command6.Visible    = .cmd_4c_Command6.Enabled
1648:                     .cmd_4c_Command7.Enabled    = fChecaAcesso("SIGPROEF", "PAGAMENTO") AND loc_nPafEcfs <> 1
1649:                     .cmd_4c_Command7.Visible    = .cmd_4c_Command7.Enabled
1650:                     .cmd_4c_Command8.Enabled    = fChecaAcesso("SIGPROEF", "NFISCAL") AND loc_nPafEcfs <> 1
1651:                     .cmd_4c_Command8.Visible    = .cmd_4c_Command8.Enabled
1652:                     .cmd_4c_CmdRelGer.Enabled   = fChecaAcesso("SIGPROEF", "RELGER") AND loc_nPafEcfs <> 1
1653:                     .cmd_4c_CmdRelGer.Visible   = .cmd_4c_CmdRelGer.Enabled
1654:                 ENDWITH
1655: 
1656:             CASE loc_cImps == "DATAREGIS" OR loc_cImps == "NDATAREGIS"
1657:                 WITH THIS
1658:                     .cmd_4c_SigFiNv.Enabled     = fChecaAcesso("SIGFINV")
1659:                     .cmd_4c_SigFiNv.Visible     = .cmd_4c_SigFiNv.Enabled
1660:                     .cmd_4c_Rodape.Enabled      = fChecaAcesso("RODAPE")
1661:                     .cmd_4c_Rodape.Visible      = .cmd_4c_Rodape.Enabled
1662:                     *-- unico ramo em que "Programa Operador" fica disponivel
1663:                     .cmd_4c_FisOper.Enabled     = fChecaAcesso("FISOPER")
1664:                     .cmd_4c_FisOper.Visible     = .cmd_4c_FisOper.Enabled
1665:                     .cmd_4c_FechaCupom.Enabled  = .F.
1666:                     .cmd_4c_FechaCupom.Visible  = .F.
1667:                     .cmd_4c_AbreGaveta.Enabled  = fChecaAcesso("GAVETA")
1668:                     .cmd_4c_AbreGaveta.Visible  = .cmd_4c_AbreGaveta.Enabled
1669:                     .cmd_4c_ReCupom.Enabled     = .F.
1670:                     .cmd_4c_ReCupom.Visible     = .F.
1671:                     .cmd_4c_ReTEF.Enabled       = .F.
1672:                     .cmd_4c_ReTEF.Visible       = .F.
1673:                     .cmd_4c_ExcNFis.Enabled     = .F.
1674:                     .cmd_4c_ExcNFis.Visible     = .F.
1675:                     .cmd_4c_ImprChe.Enabled     = fChecaAcesso("IMPRCHE")
1676:                     .cmd_4c_ImprChe.Visible     = fChecaAcesso("IMPRCHE")
1677:                     .cmd_4c_Command3.Enabled    = fChecaAcesso("SIGPROEF", "RFD")
1678:                     .cmd_4c_Command3.Visible    = .cmd_4c_Command3.Enabled
1679:                 ENDWITH
1680: 
1681:             CASE loc_lSemImpressora
1682:                 *-- Sem ECF configurada: o legado esconde TODO o bloco fiscal e
1683:                 *-- deixa so Gaveta, Imprime Cheque e (com SisTef=1) Transacoes
1684:                 WITH THIS
1685:                     .cmd_4c_SigFiNv.Visible      = .F.
1686:                     .cmd_4c_FisOper.Visible      = .F.
1687:                     .cmd_4c_Rodape.Visible       = .F.
1688:                     .cmd_4c_FechaCupom.Visible   = .F.
1689:                     .cmd_4c_ReCupom.Visible      = .F.
1690:                     .cmd_4c_ReTEF.Visible        = .F.
1691:                     .cmd_4c_ExcNFis.Visible      = .F.
1692:                     .cmd_4c_RelatX.Visible       = .F.
1693:                     .cmd_4c_ReducaoZ.Visible     = .F.
1694:                     .cmd_4c_RotStatus.Visible    = .F.
1695:                     .cmd_4c_AdiHora.Visible      = .F.
1696:                     .cmd_4c_AtraHora.Visible     = .F.
1697:                     .cmd_4c_VendaCancel.Visible  = .F.
1698:                     .cmd_4c_FisLeitura.Visible   = .F.
1699:                     .cmd_4c_FinalCupVinc.Visible = .F.
1700:                     .cmd_4c_CadFinaliza.Visible  = .F.
1701:                     IF VARTYPE(loc_oBO.this_nSistef) = "L"
1702:                         .cmd_4c_Transacao.Visible = loc_oBO.this_nSistef
1703:                     ELSE
1704:                         .cmd_4c_Transacao.Visible = (NVL(loc_oBO.this_nSistef, 0) = 1)
1705:                     ENDIF
1706:                     .cmd_4c_CmdCupom.Visible     = .F.
1707:                     .cmd_4c_EnviaESTOQUE.Visible = .F.
1708: 
1709:                     .cmd_4c_AbreGaveta.Enabled   = fChecaAcesso("GAVETA")
1710:                     .cmd_4c_AbreGaveta.Visible   = .cmd_4c_AbreGaveta.Enabled
1711:                     .cmd_4c_ImprChe.Enabled      = fChecaAcesso("IMPRCHE")
1712:                     .cmd_4c_ImprChe.Visible      = .cmd_4c_ImprChe.Enabled
1713:                 ENDWITH
1714:         ENDCASE
1715: 
1716:         *======================================================================
1717:         * 3. Expulsa Cheque: so aparece com leitora Perto instalada na ECF
1718:         * identificada (SigFiMpF.Pertos). IdentificarImpressora zera a
1719:         * propriedade quando a consulta nao casa, que e o mesmo caminho do
1720:         * "Else ThisForm.CmdExpulsa.Visible = .f." do legado.
1721:         *======================================================================
1722:         THIS.cmd_4c_CmdExpulsa.Visible = loc_oBO.this_lPertos
1723:     ENDPROC
1724: 
1725:     *--------------------------------------------------------------------------
1726:     * AbrirFormIndisponivel - aviso honesto quando o Click aponta para um form
1727:     * legado (Do Form <X>) que ainda nao tem equivalente migrado no novo

*-- Linhas 1883 a 1896:
1883:                    (SUBSTR(loc_cVerStatus, 1, 1) = "O" AND SUBSTR(loc_cVerStatus, 6, 1) = "R")
1884:                     WITH THIS.cnt_4c_Txt
1885:                         .Visible = .T.
1886:                         .lbl_4c_Label1.Caption = "Aguarde Leitura Fiscal e Impress" + CHR(227) + "o Redu" + CHR(231) + CHR(227) + "o Z !!"
1887:                         .ZOrder()
1888:                     ENDWITH
1889:                     loc_lReducaoZ = ReducaoZ(THIS.obj_4c_OModem)
1890:                     THIS.cnt_4c_Txt.Visible = .F.
1891:                     THIS.cmd_4c_ReducaoZ.ZOrder()
1892:                 ELSE
1893:                     IF SUBSTR(loc_cVerStatus, 1, 1) = "L" AND SUBSTR(loc_cVerStatus, 6, 1) = "K"
1894:                         *-- "Thisform.DesaBotao" do ReducaoZ.Click legado
1895:                         THIS.DesabilitarBotoesPrincipais()
1896:                         THIS.cnt_4c_Reducao.Visible = .T.

*-- Linhas 1918 a 1940:
1918: 
1919:             WITH THIS.cnt_4c_Txt
1920:                 .Visible = .T.
1921:                 .lbl_4c_Label1.Caption = "Aguarde Leitura Fiscal e Impress" + CHR(227) + "o Redu" + CHR(231) + CHR(227) + "o Z !!"
1922:                 .ZOrder()
1923:             ENDWITH
1924: 
1925:             loc_lReducaoZ = ReducaoZ(THIS.obj_4c_OModem)
1926: 
1927:             IF loc_lReducaoZ
1928:                 THIS.AbrirFormIndisponivel("Gera" + CHR(231) + CHR(227) + "o do XML de Redu" + CHR(231) + CHR(227) + "o Z (SigRePaf/SigFiPaf)")
1929:             ENDIF
1930: 
1931:             THIS.cnt_4c_Txt.Visible = .F.
1932:             THIS.cmd_4c_ReducaoZ.ZOrder()
1933:         ENDIF
1934: 
1935:         THIS.cmd_4c_CmdTrans.Visible = .F.
1936:     ENDPROC
1937: 
1938:     *--------------------------------------------------------------------------
1939:     * CmdRotStatusClick - Verifica status da impressora fiscal (F4). Hardware.
1940:     *--------------------------------------------------------------------------

*-- Linhas 2050 a 2059:
2050: 
2051:         loc_oPainel.Visible = .F.
2052:         THIS.AjustarAcessoBotoes()
2053:         THIS.cmd_4c_Rodape.ZOrder()
2054:         THIS.cmd_4c_Rodape.SetFocus()
2055: 
2056:         IF !loc_lSucesso
2057:             MsgErro("Erro na altera" + CHR(231) + CHR(227) + "o dos dados do rodap" + CHR(233) + ".", "Erro")
2058:         ENDIF
2059:     ENDPROC

*-- Linhas 2199 a 2208:
2199:     PROCEDURE CmdImpCheCmdSairClick()
2200:         THIS.cnt_4c_ImpChe.Visible = .F.
2201:         THIS.AjustarAcessoBotoes()
2202:         THIS.cmd_4c_ImprChe.ZOrder()
2203:         THIS.cmd_4c_ImprChe.SetFocus()
2204:     ENDPROC
2205: 
2206:     *--------------------------------------------------------------------------
2207:     * CmdFinBematechClick - "SIG.FinBematech.Click": grava as finalizadoras de
2208:     * SigFiNal DENTRO da impressora Bematech. O legado le o modelo configurado,

*-- Linhas 2562 a 2582:
2562:         loc_lReducaoZ = ReducaoZ(THIS.obj_4c_OModem)
2563:         THIS.AjustarAcessoBotoes()
2564:         THIS.cnt_4c_Reducao.Visible = .F.
2565:         THIS.cmd_4c_ReducaoZ.ZOrder()
2566:         THIS.cmd_4c_ReducaoZ.SetFocus()
2567:     ENDPROC
2568: 
2569:     *--------------------------------------------------------------------------
2570:     * CmdReducaoCancelaClick - "SIG.CntReducao.Cancela.Click": desiste da
2571:     * Reducao Z sem chamar a impressora.
2572:     *--------------------------------------------------------------------------
2573:     PROCEDURE CmdReducaoCancelaClick()
2574:         THIS.AjustarAcessoBotoes()
2575:         THIS.cnt_4c_Reducao.Visible = .F.
2576:         THIS.cmd_4c_ReducaoZ.ZOrder()
2577:         THIS.cmd_4c_ReducaoZ.SetFocus()
2578:     ENDPROC
2579: 
2580:     *--------------------------------------------------------------------------
2581:     * DesabilitarBotoesPrincipais - "DesaBotao" do legado: desliga as 22 acoes
2582:     * da barra principal enquanto um painel flutuante esta aberto. Transcrito

*-- Linhas 2588 a 2617:
2588:     *--------------------------------------------------------------------------
2589:     PROCEDURE DesabilitarBotoesPrincipais()
2590:         WITH THIS
2591:             .cmd_4c_RelatX.Enabled       = .F.
2592:             .cmd_4c_ReducaoZ.Enabled     = .F.
2593:             .cmd_4c_RotStatus.Enabled    = .F.
2594:             .cmd_4c_AdiHora.Enabled      = .F.
2595:             .cmd_4c_AtraHora.Enabled     = .F.
2596:             .cmd_4c_VendaCancel.Enabled  = .F.
2597:             .cmd_4c_SigFiNv.Enabled      = .F.
2598:             .cmd_4c_FisLeitura.Enabled   = .F.
2599:             .cmd_4c_FinalCupVinc.Enabled = .F.
2600:             .cmd_4c_CadFinaliza.Enabled  = .F.
2601:             .cmd_4c_Rodape.Enabled       = .F.
2602:             .cmd_4c_FisOper.Enabled      = .F.
2603:             .cmd_4c_FechaCupom.Enabled   = .F.
2604:             .cmd_4c_FinBematech.Enabled  = .F.
2605:             .cmd_4c_AbreGaveta.Enabled   = .F.
2606:             .cmd_4c_ImprChe.Enabled      = .F.
2607:             .cmd_4c_ReCupom.Enabled      = .F.
2608:             .cmd_4c_ReTEF.Enabled        = .F.
2609:             .cmd_4c_ExcNFis.Enabled      = .F.
2610:             .cmd_4c_Transacao.Enabled    = .F.
2611:             .cmd_4c_CmdRelGer.Enabled    = .F.
2612:             .cmd_4c_EnviaESTOQUE.Enabled = .F.
2613:         ENDWITH
2614:     ENDPROC
2615: 
2616:     *--------------------------------------------------------------------------
2617:     * CmdComandosAdmTefClick - Comandos ADM TEF. Fluxo de confirmacao/cancelamento


### BO (C:\4c\projeto\app\classes\sigmefisBO.prg):
*==============================================================================
* sigmefisBO.prg - Business Object para Administracao da Impressora Fiscal
* Herda de: BusinessBase
* Form original: SIGMEFIS.SCX ("SIG" - Administracao da Impressora Fiscal)
* Tipo: OPERACIONAL (painel de administracao PAF-ECF / TEF / impressora fiscal)
*
* Entidade persistida: SigFiRod (rodape de cupom fiscal, PK cidchaves)
* Demais propriedades espelham parametros de sistema (SigCdPam/SigCdPac) e
* estado de sessao (cOperacao/NoCaixa do legado) usados pelos metodos
* operacionais do painel (TEF, reducao Z, leitura X, cadastros auxiliares).
*==============================================================================
DEFINE CLASS sigmefisBO AS BusinessBase

    *-- Rodape do cupom fiscal (SigFiRod) - chave primaria
    this_cCidChaves    = ""   && cidchaves char(20) - PK Fortyus

    *-- Linhas do rodape (SigFiRod.rodape1..rodape8, char(40) cada)
    this_cRodape1      = ""
    this_cRodape2      = ""
    this_cRodape3      = ""
    this_cRodape4      = ""
    this_cRodape5      = ""
    this_cRodape6      = ""
    this_cRodape7      = ""
    this_cRodape8      = ""

    *-- Parametros de sistema (SigCdPam) carregados no Init
    this_nNcChequePs   = 0    && ncchequeps numeric(1,0) - permite impressao de cheque
    this_nSistef       = 0    && sistef numeric(1,0) - tipo de integracao TEF (0/3/4)
    this_cNumIps       = ""   && numips char(15) - numero de inscricao do PAF-ECF

    *-- Parametros de sistema (SigCdPac) carregados no Init
    this_cVerSitefs    = ""   && versitefs char(10) - versao do SiTef instalada
    this_nPafEcfs      = 0    && pafecfs numeric(1,0) - flag de operacao em PAF-ECF

    *-- Configuracao LOCAL da impressora fiscal (SetFiscal.Ini), lida por
    *-- CarregarConfiguracaoFiscal() - equivalente ao fLerFiscal() do legado,
    *-- que NAO e hardware: le um arquivo .INI do disco (mesmo caminho que
    *-- FisBO.CarregarDeArquivo ja porta para o Cadastro de Impressora Fiscal).
    this_cImpressora   = ""   && crSigFiFis.Imps - modelo da ECF configurada

    *-- Empresa corrente (SigCdEmp.estas) e contagem de SigFiRx sem copia,
    *-- ambas lidas no Init do legado e consumidas por HabilitaBotao
    this_cEstado         = ""  && estas char(2) - UF da empresa (EnviaESTOQUE so em SC)
    this_nQtdRxSemCopia  = 0   && Count(*) de SigFiRx Where Copias = 0

    *-- Caracteristicas da ECF identificada em SigFiMpF pelo numero de
    *-- fabricacao (IdentificarImpressora). Sem leitura de hardware o numero
    *-- vem vazio, a consulta nao casa e tudo fica no default - exatamente o
    *-- caminho "impressora nao identificada" que o legado tambem percorre.
    this_nImpMfds      = 0     && impmfds numeric(1,0) - ECF com MFD
    this_lPertos       = .F.   && pertos bit - leitora de cheque Perto instalada
    this_lImpChes      = .F.   && impches bit - ECF imprime cheque
    this_cNoCaixaEcf   = ""    && cncaixas char(3) - numero do caixa (PDV) da ECF

    *-- Estado de sessao da operacao (equivalente a Thisform.cOperacao/NoCaixa)
    this_cOperacao     = ""   && cOperacao - identifica a transacao TEF em andamento
    this_cNoCaixa      = "001" && NoCaixa - numero do caixa (PDV) corrente

    *--------------------------------------------------------------------------
    * Init - Define a entidade principal (SigFiRod) e carrega os parametros
    * de sistema (SigCdPam/SigCdPac) usados pelos metodos operacionais.
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        THIS.this_cTabela     = "SigFiRod"
        THIS.this_cCampoChave = "cidchaves"

        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Retorna a chave primaria (cidchaves) do rodape
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Carrega propriedades do BO a partir do cursor
    * crSigFiRod (unica linha de configuracao de rodape do cupom fiscal).
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cCidChaves = TratarNulo(cidchaves, "C")
                THIS.this_cRodape1   = TratarNulo(rodape1,   "C")
                THIS.this_cRodape2   = TratarNulo(rodape2,   "C")
                THIS.this_cRodape3   = TratarNulo(rodape3,   "C")
                THIS.this_cRodape4   = TratarNulo(rodape4,   "C")
                THIS.this_cRodape5   = TratarNulo(rodape5,   "C")
                THIS.this_cRodape6   = TratarNulo(rodape6,   "C")
                THIS.this_cRodape7   = TratarNulo(rodape7,   "C")
                THIS.this_cRodape8   = TratarNulo(rodape8,   "C")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "sigmefisBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir - Cria a linha unica de SigFiRod (regra do legado: se o cursor
    * vier vazio no Init, o form faz Append Blank + Replace cidchaves com
    * fUniqueIds() antes de editar). A chave e gerada aqui quando ausente.
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cCidChaves = ALLTRIM(fUniqueIds())
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigFiRod (cidchaves, rodape1, rodape2, rodape3, rodape4, rodape5, rodape6, rodape7, rodape8)
                VALUES (
                    <<EscaparSQL(THIS.this_cCidChaves)>>,
                    <<EscaparSQL(THIS.this_cRodape1)>>,
                    <<EscaparSQL(THIS.this_cRodape2)>>,
                    <<EscaparSQL(THIS.this_cRodape3)>>,
                    <<EscaparSQL(THIS.this_cRodape4)>>,
                    <<EscaparSQL(THIS.this_cRodape5)>>,
                    <<EscaparSQL(THIS.this_cRodape6)>>,
                    <<EscaparSQL(THIS.this_cRodape7)>>,
                    <<EscaparSQL(THIS.this_cRodape8)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir rodap" + CHR(233) + " do cupom fiscal:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "sigmefisBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Atualizar - Grava as 8 linhas do rodape (equivalente ao
    * poDataMgr.UpDate('crSigFiRod') do CntRodape.Ok do legado)
    *--------------------------------------------------------------------------
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigFiRod
                SET rodape1 = <<EscaparSQL(THIS.this_cRodape1)>>,
                    rodape2 = <<EscaparSQL(THIS.this_cRodape2)>>,
                    rodape3 = <<EscaparSQL(THIS.this_cRodape3)>>,
                    rodape4 = <<EscaparSQL(THIS.this_cRodape4)>>,
                    rodape5 = <<EscaparSQL(THIS.this_cRodape5)>>,
                    rodape6 = <<EscaparSQL(THIS.this_cRodape6)>>,
                    rodape7 = <<EscaparSQL(THIS.this_cRodape7)>>,
                    rodape8 = <<EscaparSQL(THIS.this_cRodape8)>>
                WHERE cidchaves = <<EscaparSQL(THIS.this_cCidChaves)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar rodap" + CHR(233) + " do cupom fiscal:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "sigmefisBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarTransacoes - Equivalente ao metodo SqlDados() do legado: consulta
    * SigFiTef no periodo informado e repovoa cursor_4c_Transacoes (cursor de
    * grade do Formsigmefis, criado em ConfigurarContainerTransa). E a UNICA
    * parte de "Transacoes Efetuadas" que nao depende de porta serial/TEF -
    * o resto do painel fiscal e hardware (regra #27).
    *
    * SQLEXEC roda sobre um cursor TEMPORARIO (nunca sobre o alias que o Grid
    * usa como RecordSource - regra do Erro179/CLAUDE.md) e o resultado e
    * transformado linha a linha para o formato que a grade espera
    * (valor/100, data convertida, flag de cancelamento).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarTransacoes(par_dInicio, par_dFim)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cValor, loc_cData
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_TransacoesTmp")
                USE IN cursor_4c_TransacoesTmp
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT DISTINCT a.cemps, a.cdopes, a.cncupoms, a.cnidents, a.ccupomnvs,
                       a.cnnsus, a.cnvalors, a.cndttrans, a.cnhrtrans, a.cstatus,
                       a.fpags, a.cnmredes, a.ctptrans, a.cnautoriza, a.cqtdparcs,
                       a.cnbandeira
                FROM SigFiTef a
                WHERE a.cndttransi BETWEEN <<EscaparSQL(DTOS(par_dInicio))>> AND <<EscaparSQL(DTOS(par_dFim))>>
                  AND a.ctipos = <<EscaparSQL("R")>>
                  AND (a.cheaders = <<EscaparSQL("CRT")>> OR a.cheaders = <<EscaparSQL("CHQ")>>)
                  AND NOT a.cnnsus = <<EscaparSQL(SPACE(3))>>
                ORDER BY a.cndttrans, a.cnhrtrans
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TransacoesTmp")

            IF USED("cursor_4c_Transacoes")
                SELECT cursor_4c_Transacoes
                ZAP
            ENDIF

            IF loc_nResultado >= 0 AND USED("cursor_4c_TransacoesTmp")
                SELECT cursor_4c_TransacoesTmp
                SCAN
                    loc_cValor = STRTRAN(TratarNulo(cnvalors, "C"), ",", "")
                    loc_cData  = TratarNulo(cndttrans, "C")

                    SELECT cursor_4c_Transacoes
                    APPEND BLANK
                    REPLACE cDopes      WITH TratarNulo(cursor_4c_TransacoesTmp.cdopes, "C"), ;
                            cnCupoms    WITH TratarNulo(cursor_4c_TransacoesTmp.cncupoms, "C"), ;
                            cCupomNvs   WITH TratarNulo(cursor_4c_TransacoesTmp.ccupomnvs, "C"), ;
                            cnNsus      WITH LEFT(TratarNulo(cursor_4c_TransacoesTmp.cnnsus, "C"), 12), ;
                            cnValors    WITH ROUND(VAL(loc_cValor) / 100, 2), ;
                            cnHrTrans   WITH TRANSFORM(TratarNulo(cursor_4c_TransacoesTmp.cnhrtrans, "C"), "@R xx:xx:xx"), ;
                            cStatus     WITH TratarNulo(cursor_4c_TransacoesTmp.cstatus, "C"), ;
                            FPags       WITH TratarNulo(cursor_4c_TransacoesTmp.fpags, "C"), ;
                            cnIdents    WITH TratarNulo(cursor_4c_TransacoesTmp.cnidents, "C"), ;
                            cnMRedes    WITH TratarNulo(cursor_4c_TransacoesTmp.cnmredes, "C"), ;
                            cTpTrans    WITH TratarNulo(cursor_4c_TransacoesTmp.ctptrans, "C"), ;
                            cnAutoriza  WITH TratarNulo(cursor_4c_TransacoesTmp.cnautoriza, "C"), ;
                            cnBandeira  WITH TratarNulo(cursor_4c_TransacoesTmp.cnbandeira, "C"), ;
                            cQtdParcs   WITH TratarNulo(cursor_4c_TransacoesTmp.cqtdparcs, "C"), ;
                            lCancel     WITH (TratarNulo(cursor_4c_TransacoesTmp.cstatus, "C") = "CNC")

                    IF LEN(ALLTRIM(loc_cData)) >= 8
                        REPLACE cnDtTrans WITH CTOD(SUBSTR(loc_cData, 1, 2) + "/" + ;
                            SUBSTR(loc_cData, 3, 2) + "/" + RIGHT(loc_cData, 4))
                    ENDIF
                ENDSCAN

                USE IN cursor_4c_TransacoesTmp
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao consultar transa" + CHR(231) + CHR(245) + "es TEF:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar transa" + CHR(231) + CHR(245) + "es:" + CHR(13) + loException.Message, "sigmefisBO.BuscarTransacoes")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarParametros - reproduz os QUATRO SqlExecute do Init legado, que a
    * migracao havia perdido: as propriedades existiam DECLARADAS e nunca eram
    * escritas, e HabilitaBotao as le - entao PafEcfs valia sempre 0 e metade
    * das regras de acesso do painel ficava invertida, sem erro nenhum.
    *
    *   .SqlExecute([Select ncchequeps,Sistef,NumIps From SigCdPam],"crSigCdPam")
    *   .SqlExecute([Select VerSitefs, PafEcfs From SigCdPac],"crSigCdPac")
    *   .SqlExecute([Select Count(*) As Qtds from SigFiRx Where Copias = 0],"csSigFiRx")
    *   .SqlExecute([Select estas From SigCdemp where cemps = <_EMPR>],"crEmp")
    *
    * SigCdPam e SigCdPac sao tabelas de linha UNICA de parametro - o legado
    * consulta as duas SEM WHERE e e assim que fica (nenhuma das duas tem
    * coluna de empresa). A de empresa usa go_4c_Sistema.cCodEmpresa, que
    * substitui _EMPR nesta arquitetura, e a coluna de codigo de SigCdEmp e
    * cemps, NAO emps (CLAUDE.md regra #48).
    *
    * Colunas numeric(1,0) chegam NUMERICAS: o 2o argumento de TratarNulo e o
    * VALOR PADRAO, nao um nome de tipo - por isso 0 e "" aqui.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarParametros()
        LOCAL loc_lSucesso, loc_nResultado, loc_cSQL
        loc_lSucesso = .F.

        TRY
            *-- SigCdPam: parametros de TEF / impressao de cheque
            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT ncchequeps, sistef, numips FROM SigCdPam", "cursor_4c_Pam")
            IF loc_nResultado >= 0 AND USED("cursor_4c_Pam") AND !EOF("cursor_4c_Pam")
                SELECT cursor_4c_Pam
                GO TOP
                THIS.this_nNcChequePs = TratarNulo(cursor_4c_Pam.ncchequeps, 0)
                THIS.this_nSistef     = TratarNulo(cursor_4c_Pam.sistef, 0)
                THIS.this_cNumIps     = ALLTRIM(TratarNulo(cursor_4c_Pam.numips, ""))
            ENDIF
            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF

            *-- SigCdPac: versao do SiTef e flag de operacao em PAF-ECF
            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT versitefs, pafecfs FROM SigCdPac", "cursor_4c_Pac")
            IF loc_nResultado >= 0 AND USED("cursor_4c_Pac") AND !EOF("cursor_4c_Pac")
                SELECT cursor_4c_Pac
                GO TOP
                THIS.this_cVerSitefs = ALLTRIM(TratarNulo(cursor_4c_Pac.versitefs, ""))
                THIS.this_nPafEcfs   = TratarNulo(cursor_4c_Pac.pafecfs, 0)
            ENDIF
            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF

            *-- SigFiRx sem copia: o legado usa a contagem para decidir a
            *-- visibilidade do botao de Transferencia entre Locais
            IF USED("cursor_4c_RxQtd")
                USE IN cursor_4c_RxQtd
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT COUNT(*) AS qtds FROM SigFiRx WHERE copias = 0", "cursor_4c_RxQtd")
            IF loc_nResultado >= 0 AND USED("cursor_4c_RxQtd") AND !EOF("cursor_4c_RxQtd")
                SELECT cursor_4c_RxQtd
                GO TOP
                THIS.this_nQtdRxSemCopia = TratarNulo(cursor_4c_RxQtd.qtds, 0)
            ENDIF
            IF USED("cursor_4c_RxQtd")
                USE IN cursor_4c_RxQtd
            ENDIF

            *-- UF da empresa corrente (EnviaESTOQUE so vale em Santa Catarina)
            IF USED("cursor_4c_EmpEst")
                USE IN cursor_4c_EmpEst
            ENDIF
            loc_cSQL = "SELECT estas FROM SigCdEmp WHERE cemps = " + ;
                EscaparSQL(ALLTRIM(go_4c_Sistema.cCodEmpresa))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpEst")
            IF loc_nResultado >= 0 AND USED("cursor_4c_EmpEst") AND !EOF("cursor_4c_EmpEst")
                SELECT cursor_4c_EmpEst
                GO TOP
                THIS.this_cEstado = ALLTRIM(TratarNulo(cursor_4c_EmpEst.estas, ""))
            ENDIF
            IF USED("cursor_4c_EmpEst")
                USE IN cursor_4c_EmpEst
            ENDIF

            loc_lSucesso = .T.

        CATCH TO loException
            MostrarErro("Erro ao carregar par" + CHR(226) + "metros do sistema:" + CHR(13) + ;
                loException.Message, "sigmefisBO.CarregarParametros")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarConfiguracaoFiscal - equivalente ao fLerFiscal() do legado.
    *
    * fLerFiscal() era funcao GLOBAL do Fortyus (SIGFUNCS.PRG) e nao veio no
    * acervo, mas NAO e rotina de hardware: ela le o arquivo LOCAL
    * SetFiscal.Ini (formato SDF) para o cursor crSigFiFis. A mesma leitura ja
    * esta portada em FisBO.CarregarDeArquivo (Cadastro de Impressora Fiscal) e
    * a estrutura do cursor e transcrita de la. Chamar fLerFiscal() direto
    * estourava "File does not exist" em RUNTIME (CLAUDE.md regra #13) nos sete
    * botoes do painel que dependiam dele.
    *
    * O cursor conserva o NOME legado crSigFiFis porque os metodos do painel
    * que o consultam o leem por esse alias, como o resto do acervo migrado.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarConfiguracaoFiscal()
        LOCAL loc_lSucesso, loc_cArquivo
        loc_lSucesso = .F.

        TRY
            loc_cArquivo = SYS(5) + SYS(2003) + "\SetFiscal.Ini"

            IF !USED("crSigFiFis")
                CREATE CURSOR crSigFiFis (Portas N(1), Hands C(20), Settings C(20), ;
                    Dtrs L, Rtss L, Imps C(20), Termicas L)
            ENDIF

            SELECT crSigFiFis
            ZAP

            IF FILE(loc_cArquivo)
                APPEND FROM (loc_cArquivo) TYPE SDF
            ENDIF

            SELECT crSigFiFis
            GO TOP
            IF EOF()
                APPEND BLANK
            ENDIF

            *-- Defaults do legado (mesmos de FisBO.CarregarDeArquivo): EMPTY()
            *-- em vez de "= Space(20)" para ficar imune a SET EXACT
            IF EMPTY(crSigFiFis.Settings)
                REPLACE crSigFiFis.Settings WITH "9600,n,8,1"
            ENDIF
            IF EMPTY(crSigFiFis.Imps)
                REPLACE crSigFiFis.Imps WITH "Em Branco   "
            ENDIF
            IF EMPTY(crSigFiFis.Hands)
                REPLACE crSigFiFis.Hands WITH "Em Branco   "
            ENDIF

            THIS.this_cImpressora = ALLTRIM(TratarNulo(crSigFiFis.Imps, ""))

            loc_lSucesso = .T.

        CATCH TO loException
            MostrarErro("Erro ao ler a configura" + CHR(231) + CHR(227) + "o da impressora fiscal" + ;
                " (SetFiscal.Ini):" + CHR(13) + loException.Message, ;
                "sigmefisBO.CarregarConfiguracaoFiscal")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * IdentificarImpressora - transcreve o bloco de SigFiMpF do HabilitaBotao
    * legado: com o numero de fabricacao lido da ECF, consulta SigFiMpF e
    * guarda as tres caracteristicas que decidem visibilidade de botao
    * (ImpMfds -> Visualizacao de Cupom / MFD, Pertos -> Expulsa Cheque,
    * ImpChes -> impressao de cheque) mais o numero do caixa.
    *
    * pertos/impches sao colunas bit: o driver ODBC devolve ora Logico, ora
    * Numerico, entao a leitura passa por ConverterParaLogico (regra #13).
    *
    * Sem leitura de hardware (LeituraFab devolve "" - ver utils\leiturafab.prg)
    * a consulta nao casa com nenhum numero real e tudo fica no default: e o
    * MESMO caminho "impressora nao identificada" que o legado percorre, e nao
    * um valor fabricado (regra #27).
    *--------------------------------------------------------------------------
    PROCEDURE IdentificarImpressora(par_cNoFabricacao)
        LOCAL loc_lAchou, loc_nResultado, loc_cSQL, loc_cFab
        loc_lAchou = .F.

        THIS.this_nImpMfds    = 0
        THIS.this_lPertos     = .F.
        THIS.this_lImpChes    = .F.
        THIS.this_cNoCaixaEcf = ""

        TRY
            loc_cFab = ALLTRIM(IIF(VARTYPE(par_cNoFabricacao) = "C", par_cNoFabricacao, ""))

            IF USED("cursor_4c_SigFiMpF")
                USE IN cursor_4c_SigFiMpF
            ENDIF

            loc_cSQL = "SELECT cncaixas, impmfds, pertos, impches FROM SigFiMpF" + ;
                " WHERE cimpfabs = " + EscaparSQL(loc_cFab)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigFiMpF")

            IF loc_nResultado >= 0 AND USED("cursor_4c_SigFiMpF") AND !EOF("cursor_4c_SigFiMpF")
                SELECT cursor_4c_SigFiMpF
                GO TOP
                THIS.this_cNoCaixaEcf = ALLTRIM(TratarNulo(cursor_4c_SigFiMpF.cncaixas, ""))
                THIS.this_nImpMfds    = TratarNulo(cursor_4c_SigFiMpF.impmfds, 0)
                THIS.this_lPertos     = ConverterParaLogico(cursor_4c_SigFiMpF.pertos)
                THIS.this_lImpChes    = ConverterParaLogico(cursor_4c_SigFiMpF.impches)
                loc_lAchou = .T.
            ENDIF

            IF USED("cursor_4c_SigFiMpF")
                USE IN cursor_4c_SigFiMpF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao identificar a impressora fiscal (SigFiMpF):" + CHR(13) + ;
                loException.Message, "sigmefisBO.IdentificarImpressora")
        ENDTRY

        RETURN loc_lAchou
    ENDPROC

ENDDEFINE

