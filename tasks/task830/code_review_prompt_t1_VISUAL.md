# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (1)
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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGREPPD.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (3489 linhas total):

*-- Linhas 63 a 71:
63: *     ConfigurarCamposGrdGrupo() / ConfigurarCamposFSintetico() /
64: *     ConfigurarCamposResumo() / ConfigurarCamposPeriodo()
65: *   * AdicionarLabelFiltro() / AdicionarTextBoxFiltro() /
66: *     AdicionarCheckBoxFiltro() / AdicionarGrupoOpcoesFiltro() /
67: *     AdicionarOpcaoSimNao()        (helpers de criacao dos controles)
68: *   Cobertura: 104 dos 204 controles de filtro do legado (94 criados aqui e
69: *   os 10 labels de grade que a Fase 4 ja tinha criado). Geometria, legenda,
70: *   Format/InputMask/MaxLength/Alignment, SpecialEffect e Value inicial (0
71: *   numerico, {} data) transcritos do dump controle a controle.

*-- Linhas 85 a 93:
85: *     delega para FormParaRelatorio(), FONTE UNICA das ~90 atribuicoes.
86: *   * BOParaForm(): hook PROTECTED de FormBase (chamado por FormBase.Cancelar)
87: *     - contrapartida EXATA de FormParaRelatorio, repondo nos controles os
88: *     valores guardados no BO (logico -> CheckBox numerico, indice 1-based em
89: *     OptionGroup via AplicarValorGrupo, data via ConverterParaData).
90: *   * AplicarValorGrupo(): helper de BOParaForm que respeita a faixa
91: *     1..ButtonCount do OptionGroup.
92: *   * BtnCancelarClick(): abandona a geracao em curso (limpa o residuo de erro
93: *     do form e do BO e repinta a pagina pelo funil do legado), sem apagar os

*-- Linhas 140 a 148:
140:         loc_lSucesso  = .F.
141:         loc_lContinuar = .T.
142:         TRY
143:             THIS.Caption = IIF(THIS.this_lEncerrada, ;
144:                 "An" + CHR(225) + "lise de O.P. Encerrada", ;
145:                 "An" + CHR(225) + "lise de O.P. Pendente")
146: 
147:             IF TYPE("gc_4c_CaminhoIcones") = "U"
148:                 gc_4c_CaminhoIcones = ""

*-- Linhas 227 a 269:
227:     PROTECTED PROCEDURE ConfigurarCabecalho()
228:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
229:         WITH THIS.cnt_4c_Cabecalho
230:             .Top         = 0
231:             .Left        = 0
232:             .Width       = THIS.Width
233:             .Height      = 80
234:             .BackStyle   = 1
235:             .BackColor   = RGB(100, 100, 100)
236:             .BorderWidth = 0
237:             .Visible     = .T.
238: 
239:             *-- Sombra deslocada 2px para efeito 3D do texto branco
240:             .AddObject("lbl_4c_Sombra", "Label")
241:             WITH .lbl_4c_Sombra
242:                 .Top       = 22
243:                 .Left      = 22
244:                 .Width     = THIS.Width
245:                 .Height    = 30
246:                 .AutoSize  = .F.
247:                 .Caption   = THIS.Caption
248:                 .FontName  = "Tahoma"
249:                 .FontSize  = 14
250:                 .FontBold  = .T.
251:                 .ForeColor = RGB(0, 0, 0)
252:                 .BackStyle = 0
253:                 .Visible   = .T.
254:             ENDWITH
255: 
256:             *-- Titulo em branco (sobre a sombra)
257:             .AddObject("lbl_4c_Titulo", "Label")
258:             WITH .lbl_4c_Titulo
259:                 .Top       = 20
260:                 .Left      = 20
261:                 .Width     = THIS.Width
262:                 .Height    = 30
263:                 .AutoSize  = .F.
264:                 .Caption   = THIS.Caption
265:                 .FontName  = "Tahoma"
266:                 .FontSize  = 14
267:                 .FontBold  = .T.
268:                 .ForeColor = RGB(255, 255, 255)
269:                 .BackStyle = 0

*-- Linhas 281 a 307:
281:     PROTECTED PROCEDURE ConfigurarBotoes()
282:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
283:         WITH THIS.cmg_4c_Botoes
284:             .Top           = 0
285:             .Left          = 529
286:             .Width         = 273
287:             .Height        = 80
288:             .ButtonCount   = 4
289:             .BackStyle     = 0
290:             .BorderStyle   = 0
291:             .BorderColor   = RGB(136, 189, 188)
292:             .SpecialEffect = 1
293:             .Themes        = .F.
294:             .Visible       = .T.
295: 
296:             *-- Visualizar (preview em tela)
297:             WITH .Buttons(1)
298:                 .Top             = 5
299:                 .Left            = 5
300:                 .Width           = 65
301:                 .Height          = 70
302:                 .Caption         = "Visualizar"
303:                 .FontName        = "Comic Sans MS"
304:                 .FontSize        = 8
305:                 .FontBold        = .T.
306:                 .FontItalic      = .T.
307:                 .BackColor       = RGB(255, 255, 255)

*-- Linhas 317 a 329:
317: 
318:             *-- Imprimir (impressora com dialogo)
319:             WITH .Buttons(2)
320:                 .Top             = 5
321:                 .Left            = 71
322:                 .Width           = 65
323:                 .Height          = 70
324:                 .Caption         = "Imprimir"
325:                 .FontName        = "Comic Sans MS"
326:                 .FontBold        = .T.
327:                 .FontItalic      = .T.
328:                 .FontSize        = 8
329:                 .BackColor       = RGB(255, 255, 255)

*-- Linhas 339 a 351:
339: 
340:             *-- Arquivos Email (documento / exporta cursor para arquivo texto)
341:             WITH .Buttons(3)
342:                 .Top             = 5
343:                 .Left            = 137
344:                 .Width           = 65
345:                 .Height          = 70
346:                 .Caption         = "\<Arquivos Email"
347:                 .WordWrap        = .T.
348:                 .FontName        = "Comic Sans MS"
349:                 .FontBold        = .T.
350:                 .FontItalic      = .T.
351:                 .FontSize        = 8

*-- Linhas 362 a 374:
362: 
363:             *-- Encerrar (fechar form - Cancel=.T. dispara no ESC)
364:             WITH .Buttons(4)
365:                 .Top             = 5
366:                 .Left            = 203
367:                 .Width           = 65
368:                 .Height          = 70
369:                 .Caption         = "Encerrar"
370:                 .WordWrap        = .T.
371:                 .Cancel          = .T.
372:                 .FontName        = "Comic Sans MS"
373:                 .FontBold        = .T.
374:                 .FontItalic      = .T.

*-- Linhas 410 a 425:
410:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
411:         loc_oPgf.PageCount = 1
412: 
413:         loc_oPgf.Top    = 85
414:         loc_oPgf.Left   = -1
415:         loc_oPgf.Width  = THIS.Width + 2
416:         loc_oPgf.Height = THIS.Height - 85
417:         loc_oPgf.Tabs   = .F.
418: 
419:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
420:         loc_oPgf.Page1.Caption   = "Filtros"
421:         loc_oPgf.Page1.FontName  = "Tahoma"
422:         loc_oPgf.Page1.FontSize  = 8
423:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
424:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
425:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)

*-- Linhas 454 a 687:
454:         WITH loc_oPg.obj_4c_Get_Tipo
455:             .ButtonCount   = 17
456:             .BackStyle     = 0
457:             .Top           = 0
458:             .Left          = 24
459:             .Width         = 732
460:             .Height        = 110
461:             .SpecialEffect = 1
462:             .BackColor     = RGB(255, 255, 255)
463:             .BorderColor   = RGB(90, 90, 90)
464:             .Visible       = .T.
465: 
466:             WITH .Buttons(1)
467:                 .FontName  = "Comic Sans MS"
468:                 .FontSize  = 8
469:                 .BackStyle = 0
470:                 .Caption   = "Por \<Conta"
471:                 .Top       = 12
472:                 .Left      = 12
473:                 .Width     = 66
474:                 .Height    = 15
475:                 .AutoSize  = .T.
476:                 .ForeColor = RGB(90, 90, 90)
477:             ENDWITH
478: 
479:             WITH .Buttons(2)
480:                 .FontName  = "Comic Sans MS"
481:                 .FontSize  = 8
482:                 .BackStyle = 0
483:                 .Caption   = "Por \<Pedido"
484:                 .Top       = 35
485:                 .Left      = 12
486:                 .Width     = 69
487:                 .Height    = 15
488:                 .AutoSize  = .T.
489:                 .ForeColor = RGB(90, 90, 90)
490:             ENDWITH
491: 
492:             WITH .Buttons(3)
493:                 .FontName  = "Comic Sans MS"
494:                 .FontSize  = 8
495:                 .BackStyle = 0
496:                 .Caption   = "Por Pro\<duto"
497:                 .Top       = 59
498:                 .Left      = 12
499:                 .Width     = 75
500:                 .Height    = 15
501:                 .AutoSize  = .T.
502:                 .ForeColor = RGB(90, 90, 90)
503:                 .WordWrap        = .T.
504:             ENDWITH
505: 
506:             WITH .Buttons(4)
507:                 .FontName  = "Comic Sans MS"
508:                 .FontSize  = 8
509:                 .BackStyle = 0
510:                 .Caption   = "Por Previ\<s" + CHR(227) + "o"
511:                 .Top       = 82
512:                 .Left      = 12
513:                 .Width     = 78
514:                 .Height    = 15
515:                 .AutoSize  = .T.
516:                 .ForeColor = RGB(90, 90, 90)
517:                 .WordWrap        = .T.
518:             ENDWITH
519: 
520:             WITH .Buttons(5)
521:                 .FontName  = "Comic Sans MS"
522:                 .FontSize  = 8
523:                 .BackStyle = 0
524:                 .Caption   = "Por \<Funcion" + CHR(225) + "rio"
525:                 .Top       = 12
526:                 .Left      = 118
527:                 .Width     = 92
528:                 .Height    = 15
529:                 .AutoSize  = .T.
530:                 .ForeColor = RGB(90, 90, 90)
531:             ENDWITH
532: 
533:             WITH .Buttons(6)
534:                 .FontName  = "Comic Sans MS"
535:                 .FontSize  = 8
536:                 .BackStyle = 0
537:                 .Caption   = "Por \<Envelope"
538:                 .Top       = 35
539:                 .Left      = 118
540:                 .Width     = 81
541:                 .Height    = 15
542:                 .AutoSize  = .T.
543:                 .ForeColor = RGB(90, 90, 90)
544:             ENDWITH
545: 
546:             WITH .Buttons(7)
547:                 .FontName  = "Comic Sans MS"
548:                 .FontSize  = 8
549:                 .BackStyle = 0
550:                 .Caption   = "Por \<OP"
551:                 .Top       = 59
552:                 .Left      = 118
553:                 .Width     = 51
554:                 .Height    = 15
555:                 .AutoSize  = .T.
556:                 .ForeColor = RGB(90, 90, 90)
557:             ENDWITH
558: 
559:             WITH .Buttons(8)
560:                 .FontName  = "Comic Sans MS"
561:                 .FontSize  = 8
562:                 .BackStyle = 0
563:                 .Caption   = "\<Geral"
564:                 .Top       = 82
565:                 .Left      = 118
566:                 .Width     = 43
567:                 .Height    = 15
568:                 .AutoSize  = .T.
569:                 .ForeColor = RGB(90, 90, 90)
570:             ENDWITH
571: 
572:             WITH .Buttons(9)
573:                 .FontName  = "Comic Sans MS"
574:                 .FontSize  = 8
575:                 .BackStyle = 0
576:                 .Caption   = "Por Fase Si\<nt" + CHR(233) + "tico"
577:                 .Top       = 12
578:                 .Left      = 241
579:                 .Width     = 104
580:                 .Height    = 15
581:                 .AutoSize  = .T.
582:                 .ForeColor = RGB(90, 90, 90)
583:             ENDWITH
584: 
585:             WITH .Buttons(10)
586:                 .FontName  = "Comic Sans MS"
587:                 .FontSize  = 8
588:                 .BackStyle = 0
589:                 .Caption   = "Por Fase Ana\<l" + CHR(237) + "tico"
590:                 .Top       = 35
591:                 .Left      = 241
592:                 .Width     = 103
593:                 .Height    = 15
594:                 .AutoSize  = .T.
595:                 .ForeColor = RGB(90, 90, 90)
596:             ENDWITH
597: 
598:             WITH .Buttons(11)
599:                 .FontName  = "Comic Sans MS"
600:                 .FontSize  = 8
601:                 .BackStyle = 0
602:                 .Caption   = "Dt.Ent\<rega Pedido"
603:                 .Top       = 59
604:                 .Left      = 241
605:                 .Width     = 106
606:                 .Height    = 15
607:                 .AutoSize  = .T.
608:                 .ForeColor = RGB(90, 90, 90)
609:             ENDWITH
610: 
611:             WITH .Buttons(12)
612:                 .FontName  = "Comic Sans MS"
613:                 .FontSize  = 8
614:                 .BackStyle = 0
615:                 .Caption   = "Resu\<mo Produtos"
616:                 .Top       = 82
617:                 .Left      = 241
618:                 .Width     = 102
619:                 .Height    = 15
620:                 .AutoSize  = .T.
621:                 .ForeColor = RGB(90, 90, 90)
622:             ENDWITH
623: 
624:             WITH .Buttons(13)
625:                 .FontName  = "Comic Sans MS"
626:                 .FontSize  = 8
627:                 .BackStyle = 0
628:                 .Caption   = "Res\<umo Composi" + CHR(231) + CHR(227) + "o"
629:                 .Top       = 12
630:                 .Left      = 388
631:                 .Width     = 116
632:                 .Height    = 15
633:                 .AutoSize  = .T.
634:                 .ForeColor = RGB(90, 90, 90)
635:             ENDWITH
636: 
637:             WITH .Buttons(14)
638:                 .FontName  = "Comic Sans MS"
639:                 .FontSize  = 8
640:                 .BackStyle = 0
641:                 .Caption   = "Por Op S\<int" + CHR(233) + "tico"
642:                 .Top       = 35
643:                 .Left      = 388
644:                 .Width     = 95
645:                 .Height    = 15
646:                 .AutoSize  = .T.
647:                 .ForeColor = RGB(90, 90, 90)
648:             ENDWITH
649: 
650:             WITH .Buttons(15)
651:                 .FontName  = "Comic Sans MS"
652:                 .FontSize  = 8
653:                 .BackStyle = 0
654:                 .Caption   = "Por Grande Grupo"
655:                 .Top       = 59
656:                 .Left      = 388
657:                 .Width     = 104
658:                 .Height    = 15
659:                 .AutoSize  = .T.
660:                 .ForeColor = RGB(90, 90, 90)
661:             ENDWITH
662: 
663:             WITH .Buttons(16)
664:                 .FontName  = "Comic Sans MS"
665:                 .FontSize  = 8
666:                 .BackStyle = 0
667:                 .Caption   = "Resumo de Material"
668:                 .Top       = 82
669:                 .Left      = 388
670:                 .Width     = 112
671:                 .Height    = 15
672:                 .AutoSize  = .T.
673:                 .ForeColor = RGB(90, 90, 90)
674:             ENDWITH
675: 
676:             WITH .Buttons(17)
677:                 .FontName  = "Comic Sans MS"
678:                 .FontSize  = 8
679:                 .BackStyle = 0
680:                 .Caption   = "Dt.Ent\<rega Pedido Conserto"
681:                 .Top       = 12
682:                 .Left      = 556
683:                 .Width     = 153
684:                 .Height    = 15
685:                 .AutoSize  = .T.
686:                 .ForeColor = RGB(90, 90, 90)
687:             ENDWITH

*-- Linhas 706 a 858:
706:         *-- entram nas Fases 5/6/8). Todos OCULTOS, como o SCX legado declara.
707:         loc_oPg.AddObject("cnt_4c_Produto", "Container")
708:         WITH loc_oPg.cnt_4c_Produto
709:             .Top           = 111
710:             .Left          = 26
711:             .Width         = 979
712:             .Height        = 325
713:             .BackStyle     = 1
714:             .BackColor     = RGB(255, 255, 255)
715:             .SpecialEffect = 2
716:             .BorderWidth   = 0
717:             .Visible       = .F.
718:         ENDWITH
719: 
720:         loc_oPg.AddObject("cnt_4c_Geral", "Container")
721:         WITH loc_oPg.cnt_4c_Geral
722:             .Top           = 111
723:             .Left          = 26
724:             .Width         = 979
725:             .Height        = 222
726:             .BackStyle     = 1
727:             .BackColor     = RGB(255, 255, 255)
728:             .SpecialEffect = 2
729:             .BorderWidth   = 0
730:             .Visible       = .F.
731:         ENDWITH
732: 
733:         loc_oPg.AddObject("cnt_4c__Observacao", "Container")
734:         WITH loc_oPg.cnt_4c__Observacao
735:             .Top           = 111
736:             .Left          = 27
737:             .Width         = 979
738:             .Height        = 35
739:             .BackStyle     = 1
740:             .BackColor     = RGB(255, 255, 255)
741:             .SpecialEffect = 2
742:             .BorderWidth   = 0
743:             .Visible       = .F.
744:         ENDWITH
745: 
746:         loc_oPg.AddObject("cnt_4c_SelTpGOp", "Container")
747:         WITH loc_oPg.cnt_4c_SelTpGOp
748:             .Top           = 111
749:             .Left          = 27
750:             .Width         = 979
751:             .Height        = 33
752:             .BackStyle     = 1
753:             .BackColor     = RGB(255, 255, 255)
754:             .SpecialEffect = 2
755:             .BorderWidth   = 0
756:             .Visible       = .F.
757:         ENDWITH
758: 
759:         loc_oPg.AddObject("cnt_4c_Envelope", "Container")
760:         WITH loc_oPg.cnt_4c_Envelope
761:             .Top           = 111
762:             .Left          = 26
763:             .Width         = 979
764:             .Height        = 199
765:             .BackStyle     = 1
766:             .BackColor     = RGB(255, 255, 255)
767:             .SpecialEffect = 2
768:             .BorderWidth   = 0
769:             .Visible       = .F.
770:         ENDWITH
771: 
772:         loc_oPg.AddObject("cnt_4c_Pedido", "Container")
773:         WITH loc_oPg.cnt_4c_Pedido
774:             .Top           = 111
775:             .Left          = 27
776:             .Width         = 979
777:             .Height        = 189
778:             .BackStyle     = 1
779:             .BackColor     = RGB(255, 255, 255)
780:             .SpecialEffect = 2
781:             .BorderWidth   = 0
782:             .Visible       = .F.
783:         ENDWITH
784: 
785:         loc_oPg.AddObject("cnt_4c_GrdGrupo", "Container")
786:         WITH loc_oPg.cnt_4c_GrdGrupo
787:             .Top           = 111
788:             .Left          = 26
789:             .Width         = 979
790:             .Height        = 239
791:             .BackStyle     = 1
792:             .BackColor     = RGB(255, 255, 255)
793:             .SpecialEffect = 0
794:             .BorderWidth   = 0
795:             .Visible       = .F.
796:         ENDWITH
797: 
798:         loc_oPg.AddObject("cnt_4c_FSintetico", "Container")
799:         WITH loc_oPg.cnt_4c_FSintetico
800:             .Top           = 111
801:             .Left          = 26
802:             .Width         = 979
803:             .Height        = 238
804:             .BackStyle     = 1
805:             .BackColor     = RGB(255, 255, 255)
806:             .SpecialEffect = 2
807:             .BorderWidth   = 0
808:             .Visible       = .F.
809:         ENDWITH
810: 
811:         loc_oPg.AddObject("cnt_4c_Resumo", "Container")
812:         WITH loc_oPg.cnt_4c_Resumo
813:             .Top           = 111
814:             .Left          = 27
815:             .Width         = 979
816:             .Height        = 188
817:             .BackStyle     = 1
818:             .BackColor     = RGB(255, 255, 255)
819:             .SpecialEffect = 2
820:             .BorderWidth   = 0
821:             .Visible       = .F.
822:         ENDWITH
823: 
824:         loc_oPg.AddObject("cnt_4c_Conta", "Container")
825:         WITH loc_oPg.cnt_4c_Conta
826:             .Top           = 111
827:             .Left          = 26
828:             .Width         = 979
829:             .Height        = 325
830:             .BackStyle     = 1
831:             .BackColor     = RGB(255, 255, 255)
832:             .SpecialEffect = 2
833:             .BorderWidth   = 0
834:             .Visible       = .F.
835:         ENDWITH
836: 
837:         loc_oPg.AddObject("cnt_4c_FaseSA", "Container")
838:         WITH loc_oPg.cnt_4c_FaseSA
839:             .Top           = 111
840:             .Left          = 26
841:             .Width         = 979
842:             .Height        = 326
843:             .BackStyle     = 1
844:             .BackColor     = RGB(255, 255, 255)
845:             .SpecialEffect = 2
846:             .BorderWidth   = 0
847:             .Visible       = .F.
848:         ENDWITH
849: 
850:         loc_oPg.AddObject("cnt_4c_Previsao", "Container")
851:         WITH loc_oPg.cnt_4c_Previsao
852:             .Top           = 111
853:             .Left          = 24
854:             .Width         = 979
855:             .Height        = 189
856:             .BackStyle     = 1
857:             .BackColor     = RGB(255, 255, 255)
858:             .SpecialEffect = 2

*-- Linhas 865 a 874:
865:         *-- conforme ThisForm.Flag; aqui equivale a this_lEncerrada.
866:         loc_oPg.AddObject("cnt_4c__Periodo", "Container")
867:         WITH loc_oPg.cnt_4c__Periodo
868:             .Top           = 442
869:             .Left          = 432
870:             .Width         = 192
871:             .Height        = 47
872:             .BackStyle     = 1
873:             .BackColor     = RGB(255, 255, 255)
874:             .SpecialEffect = 2

*-- Linhas 880 a 888:
880: 
881:     *--------------------------------------------------------------------------
882:     * ConfigurarPaginaDados - FASE 5/8: campos (TextBox/Label/OptionGroup/
883:     *   CheckBox) dos containers de filtro.
884:     *
885:     *   Em form REPORT nao existe Page2 de Dados como nos cadastros CRUD: os
886:     *   CAMPOS deste form sao os filtros que o usuario preenche antes de
887:     *   Visualizar/Imprimir, e eles moram nos 13 containers que o Get_Tipo
888:     *   alterna. ConfigurarPaginaDados e o metodo canonico do pipeline para

*-- Linhas 949 a 987:
949:         LOCAL loc_oCnt
950:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Produto
951: 
952:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Produto :", 8, 62, 47, 15)
953:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Produto",  "", 4, 112, 108, 23, "K", "", 14)
954:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dproduto", "", 4, 223, 265, 23, "K", "", 40)
955: 
956:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label10", "Equivalente :", 8, 513, 65, 15)
957:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Equivalente", "", 4, 581, 108, 23, "K!", "", 14, 0, 1, 9)
958: 
959:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_grupo", "Grupo :", 34, 71, 38, 15)
960:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__cd_grupo", "", 30, 112,  52, 23, "K!", "", 3, 0, 1, 9)
961:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ds_grupo", "", 30, 167, 184, 23, "K!", "", 20)
962: 
963:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label11", "Subgrupo :", 59, 54, 55, 15)
964:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__cd_sgrupo", "", 56, 112,  52, 23, "K!", "", 6, 0, 1, 9)
965:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ds_sgrupo", "", 56, 167, 184, 23, "K!", "", 20)
966: 
967:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_ref_fornecedor", "Ref. Fornecedor :", 87, 21, 88, 15)
968:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ref_fornecedor", "", 82, 112, 138, 23, "K!", "", 20, 0, 1, 9)
969: 
970:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Promo" + CHR(231) + CHR(227) + "o :", 111, 53, 56, 15)
971:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__promo", "", 108, 112, 214, 23, "K!", "", 25, 0, 1, 9)
972: 
973:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label16", "Linha :", 137, 75, 34, 15)
974:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Lin", "", 134, 112, 94, 23, "K", "", 10)
975: 
976:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Grupo de Venda :", 164, 23, 86, 15)
977:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Col", "", 160, 112, 94, 23, "K", "", 10)
978: 
979:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label5", "Tipo de Op :", 189, 48, 61, 15)
980:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 186, 112, 94, 23, "K")
981: 
982:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Imagem :", 214, 62, 47, 15)
983: 
984:         *-- Opt_Foto (2 opcoes Sim/Nao - o dump nao declara Caption dos Option
985:         *   e o legado usa o Value como flag numerico)
986:         THIS.AdicionarOpcaoSimNao(loc_oCnt, "obj_4c_Opt_Foto", 213, 111, 100, 23)
987:     ENDPROC

*-- Linhas 994 a 1009:
994:         LOCAL loc_oCnt
995:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Geral
996: 
997:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 7, 18, 61, 15)
998:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 4, 82, 82, 23, "K")
999: 
1000:         *-- Opt_ImpObs (CheckBox "Imprime Observacao", Value = 0 no dump)
1001:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Opt_ImpObs", ;
1002:             "Imprime Observa" + CHR(231) + CHR(227) + "o", 32, 83, 117, 15, 0)
1003: 
1004:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Ordem:", 51, 41, 38, 15)
1005: 
1006:         *-- Opt_Geral (4 opcoes de ordenacao do relatorio Geral)
1007:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Geral", 52, 83, 120, 84, 4, 1, 1)
1008:     ENDPROC
1009: 

*-- Linhas 1020 a 1028:
1020:         LOCAL loc_oCnt
1021:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c__Observacao
1022: 
1023:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", ;
1024:             "C" + CHR(243) + "digo de Observa" + CHR(231) + CHR(227) + "o :", 10, 40, 118, 15)
1025: 
1026:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_CodObs", 0, 6, 161, 32, 23, "", "999", 0, 3)
1027:         loc_oCnt.txt_4c_CodObs.Margin = 0
1028: 

*-- Linhas 1039 a 1047:
1039:         LOCAL loc_oCnt
1040:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_SelTpGOp
1041: 
1042:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 8, 27, 61, 15)
1043:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 5, 93, 82, 23, "K")
1044:     ENDPROC
1045: 
1046:     *--------------------------------------------------------------------------
1047:     * ConfigurarCamposEnvelope - campos do container cnt_4c_Envelope (filtro

*-- Linhas 1056 a 1079:
1056:         LOCAL loc_oCnt
1057:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Envelope
1058: 
1059:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "OP :", 12, 69, 23, 15)
1060:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Envelope", 0, 8, 96, 55, 23, "K", "999999", 0, 3)
1061: 
1062:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 38, 31, 61, 15)
1063:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 34, 96, 82, 23, "K")
1064: 
1065:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label22", ;
1066:             "Classifica" + CHR(231) + CHR(227) + "o :", 64, 22, 70, 15)
1067:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Class", "", 60, 96, 31, 23, "K", "", 3)
1068: 
1069:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__tipo", "Impress" + CHR(227) + "o :", 93, 33, 59, 15)
1070: 
1071:         *-- TipoOp (5 opcoes de formato de impressao do envelope)
1072:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_TipoOp", 87, 96, 133, 103, 5, 1, 1)
1073: 
1074:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label25", "Job :", 10, 261, 26, 15)
1075:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Job",  "", 7, 295,  80, 21, "K", "", 10, 0, 1, 9)
1076:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Djob", "", 7, 377, 304, 21, "K", "", 40)
1077:         loc_oCnt.txt_4c_Job.Themes  = .F.
1078:         loc_oCnt.txt_4c_Djob.Themes = .F.
1079:     ENDPROC

*-- Linhas 1087 a 1128:
1087:         LOCAL loc_oCnt
1088:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Pedido
1089: 
1090:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Pedido :", 8, 42, 41, 15)
1091:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", "", 5,  87, 154, 23, "K", "", 20, 3)
1092:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Numero", 0, 5, 247,  55, 23, "K", "999999", 0, 3)
1093: 
1094:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Documento :", 33, 20, 63, 15)
1095:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Documento", "", 29, 87, 52, 23, "", "", 6, 3)
1096: 
1097:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Imagem :", 57, 36, 47, 15)
1098:         THIS.AdicionarOpcaoSimNao(loc_oCnt, "obj_4c_Opt_Foto", 55, 79, 100, 23)
1099: 
1100:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 82, 22, 61, 15)
1101:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 79, 86, 82, 23, "K")
1102:     ENDPROC
1103: 
1104:     *--------------------------------------------------------------------------
1105:     * ConfigurarCamposGrdGrupo - campos do container cnt_4c_GrdGrupo (filtro
1106:     *   "Por \<Funcionario"). O par label/grade "Movimentacao" ja foi criado
1107:     *   na Fase 4.
1108:     *--------------------------------------------------------------------------
1109:     PROTECTED PROCEDURE ConfigurarCamposGrdGrupo()
1110:         LOCAL loc_oCnt
1111:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_GrdGrupo
1112: 
1113:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Grupo", "Fase :", 7, 47, 32, 15)
1114:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 4, 82, 82, 23, "K", "", 10)
1115: 
1116:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 33, 18, 61, 15)
1117:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 30, 82, 82, 23, "K")
1118: 
1119:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Conta", "Funcion" + CHR(225) + "rio:", 59, 18, 61, 15)
1120:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 56,  82,  82, 23, "K", "", 10)
1121:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 56, 167, 282, 23, "K", "", 50)
1122: 
1123:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Quebra :", 83, 34, 45, 15)
1124: 
1125:         *-- Opt_quebra (4 opcoes de quebra do relatorio por funcionario)
1126:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_quebra", 80, 77, 105, 83, 4, 1, 0)
1127:     ENDPROC
1128: 

*-- Linhas 1145 a 1241:
1145:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_FSintetico
1146: 
1147:         *-- Grupo / Conta do cliente
1148:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Grupo/Conta :", 12, 20, 71, 15)
1149:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo",  "", 8,  95,  82, 23, "K", "", 10)
1150:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__Conta", "/", 7, 179, 9, 23, 14)
1151:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 8, 190,  82, 23, "K", "", 10)
1152:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 8, 274, 309, 23, "K", "", 50)
1153: 
1154:         *-- Pedido + numero
1155:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Pedido :", 37, 50, 41, 15)
1156:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", "", 34,  95, 154, 23, "K", "", 20, 3)
1157:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Numero", 0, 34, 254,  55, 23, "K", "999999", 0, 3)
1158: 
1159:         *-- Vencimento do pedido (intervalo de datas - classe fweditdata)
1160:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", "Venc. Ped. :", 38, 342, 61, 15)
1161:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_inicial", {}, 34, 406, 82, 23, "K", "", 10, 3)
1162:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 38, 493, 8, 15)
1163:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_final",   {}, 34, 503, 80, 23, "K", "", 10, 3)
1164: 
1165:         *-- Classificacao
1166:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label22", ;
1167:             "Classifica" + CHR(231) + CHR(227) + "o :", 63, 21, 70, 15)
1168:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Class", "", 60, 95, 31, 23, "K", "", 3)
1169: 
1170:         *-- Tipo de OP
1171:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 89, 30, 61, 15)
1172:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 86, 95, 82, 23, "K")
1173: 
1174:         *-- opt_tppro (3 opcoes de tipo de produto; Value = 3 "Geral" no dump)
1175:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Produto :", 117, 44, 47, 15)
1176:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_tppro", 112, 95, 131, 61, 3, 3, 1)
1177:         WITH loc_oCnt.obj_4c_Opt_tppro
1178:             .BorderStyle = 1
1179:             WITH .Buttons(1)
1180:                 .Caption = "C/ Crava" + CHR(231) + CHR(227) + "o em Cera"
1181:                 .FontName        = "Comic Sans MS"
1182:                 .FontSize        = 8
1183:                 .Top     = 5
1184:                 .Left    = 5
1185:                 .Width   = 121
1186:                 .Height  = 15
1187:             ENDWITH
1188:             WITH .Buttons(2)
1189:                 .Caption = "Outros"
1190:                 .FontName        = "Comic Sans MS"
1191:                 .FontSize        = 8
1192:                 .Top     = 22
1193:                 .Left    = 5
1194:             ENDWITH
1195:             WITH .Buttons(3)
1196:                 .Caption = "Geral"
1197:                 .FontName        = "Comic Sans MS"
1198:                 .FontSize        = 8
1199:                 .Top     = 39
1200:                 .Left    = 5
1201:                 .Width   = 61
1202:                 .Height  = 17
1203:                 .WordWrap        = .T.
1204:             ENDWITH
1205:         ENDWITH
1206: 
1207:         *-- Opt_Ordem (2 opcoes de ordenacao) + label OPACO "Ordem:"
1208:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Ordem", 176, 95, 156, 42, 2, 1, 1)
1209:         WITH loc_oCnt.obj_4c_Opt_Ordem
1210:             WITH .Buttons(1)
1211:                 .Caption = "Fase"
1212:                 .FontName        = "Comic Sans MS"
1213:                 .FontSize        = 8
1214:                 .Top     = 5
1215:                 .Left    = 6
1216:                 .Width   = 41
1217:                 .Height  = 15
1218:             ENDWITH
1219:             WITH .Buttons(2)
1220:                 *-- Legenda transcrita LITERALMENTE do dump, inclusive o erro
1221:                 *   de grafia do legado ("Desci" em vez de "Descri")
1222:                 .Caption = "Desci" + CHR(231) + CHR(227) + "o Fase"
1223:                 .FontName        = "Comic Sans MS"
1224:                 .FontSize        = 8
1225:                 .Top     = 23
1226:                 .Left    = 6
1227:                 .Width   = 86
1228:                 .Height  = 15
1229:             ENDWITH
1230:         ENDWITH
1231: 
1232:         loc_oCnt.AddObject("lbl_4c_Label5", "Label")
1233:         WITH loc_oCnt.lbl_4c_Label5
1234:             .Caption   = "Ordem:"
1235:             .Top       = 177
1236:             .Left      = 53
1237:             .Width     = 38
1238:             .Height    = 15
1239:             .FontName  = "Tahoma"
1240:             .FontSize  = 8
1241:             .FontBold  = .F.

*-- Linhas 1256 a 1275:
1256:         LOCAL loc_oCnt
1257:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Resumo
1258: 
1259:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 21, 38, 61, 15)
1260:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 18, 102, 82, 23, "K")
1261: 
1262:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase :", 46, 67, 32, 15)
1263:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 43, 102, 82, 23, "K", "", 10)
1264: 
1265:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Componente :", 72, 29, 70, 15)
1266:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Produto",  "", 68, 102, 108, 23, "K", "", 14)
1267:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dproduto", "", 68, 212, 265, 23, "K", "", 40)
1268: 
1269:         *-- Chk_QuebraOp (CheckBox logico: Value = .F. no dump)
1270:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_QuebraOp", ;
1271:             "Quebrar por OP", 97, 102, 94, 15, 0)
1272:     ENDPROC
1273: 
1274:     *--------------------------------------------------------------------------
1275:     * ConfigurarCamposPeriodo - campos do container cnt_4c__Periodo (periodo

*-- Linhas 1287 a 1592:
1287:         LOCAL loc_oCnt
1288:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c__Periodo
1289: 
1290:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", ;
1291:             "Per" + CHR(237) + "odo de Encerramento", 3, 11, 145, 15, 8, .T.)
1292: 
1293:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DtI", {}, 19,  8, 80, 23, "K", "", 10, 3, 0)
1294:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 22, 90, 8, 15)
1295:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DtF", {}, 19, 99, 80, 23, "K", "", 10, 3, 0)
1296:     ENDPROC
1297: 
1298:     *--------------------------------------------------------------------------
1299:     * ConfigurarCamposConta - FASE 6/8: campos do container cnt_4c_Conta
1300:     *   (filtro "Por \<Conta"). O par label/grade "Movimentacao" ja foi criado
1301:     *   na Fase 4 (CriarGradeMovimentacao).
1302:     *
1303:     *   mapeamento.json gera o MESMO nome "lbl_4c_Label2"/"lbl_4c_Label3" para
1304:     *   dois controles diferentes do dump (Say2/Label2 e Say3/Label3 - regra
1305:     *   feedback_gerador_mapeamento_tipo_unknown_colide_target): os separadores
1306:     *   "a" (CHR(224)) entre os pares de data ficam "lbl_4c_Lbl_periodo_a1" e
1307:     *   "lbl_4c_Lbl_periodo_a2" em vez do nome colidido.
1308:     *
1309:     *   Get_Documento/Get_Envelope sao NUMERICOS no dump so quando o BO declara
1310:     *   a property como tal - aqui Documento e Envelope sao this_cDocumentoConta
1311:     *   (character, MaxLength 6) e this_nEnvelopeConta (numerico, InputMask
1312:     *   "999999"), exatamente como o SCX declara.
1313:     *--------------------------------------------------------------------------
1314:     PROTECTED PROCEDURE ConfigurarCamposConta()
1315:         LOCAL loc_oCnt
1316:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Conta
1317: 
1318:         *-- Vencimento do Pedido (intervalo de datas)
1319:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_Ped", "Vencto Pedido :", 8, 22, 77, 15)
1320:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Datai", {}, 4, 104, 80, 23, "K", "", 10, 3)
1321:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a1", CHR(224), 7, 190, 8, 17)
1322:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dataf", {}, 4, 203, 80, 23, "K", "", 10, 3)
1323: 
1324:         *-- Vencimento da OP (intervalo de datas)
1325:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__vop", "Vencto OP :", 33, 40, 59, 15)
1326:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpI", {}, 29, 104, 80, 23, "K", "", 10, 3)
1327:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a2", CHR(224), 32, 190, 8, 17)
1328:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpf", {}, 29, 203, 80, 23, "K", "", 10, 3)
1329: 
1330:         *-- Documento / OP (Envelope) - linha superior direita
1331:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "Documento :", 8, 328, 63, 15)
1332:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Documento", "", 4, 396, 55, 23, "", "", 6, 3)
1333: 
1334:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "OP :", 33, 368, 23, 15)
1335:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Envelope", 0, 29, 396, 55, 23, "K", "999999", 0, 3)
1336: 
1337:         *-- Grupo / Tipo de OP
1338:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Grupo :", 57, 61, 38, 15)
1339:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 54, 104, 80, 23, "", "", 10)
1340: 
1341:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label7", "Tipo de OP :", 57, 330, 61, 15)
1342:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 54, 396, 80, 23, "K")
1343: 
1344:         *-- Conta
1345:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Conta :", 83, 61, 38, 15)
1346:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 79, 104,  80, 23, "", "", 10)
1347:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 79, 186, 290, 23, "", "", 50)
1348: 
1349:         *-- Cliente (IClis/RClis - SigCdCli.iclis char(10) / rclis char(50))
1350:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label10", "Cliente :", 108, 57, 42, 15)
1351:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_IClis", "", 104, 104,  80, 23, "", "", 10)
1352:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_RClis", "", 104, 186, 290, 23, "", "", 50)
1353: 
1354:         *-- Vendedor
1355:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label11", "Vendedor :", 133, 44, 55, 15)
1356:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Vends",  "", 129, 104,  80, 23)
1357:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DVends", "", 129, 186, 290, 23)
1358: 
1359:         *-- Produto
1360:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label8", "Produto :", 158, 52, 47, 15)
1361:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Produto",  "", 154, 104, 108, 23, "", "", 14)
1362:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dproduto", "", 154, 214, 262, 23, "", "", 40)
1363: 
1364:         *-- Unidade (filtra componentes) - SigCdUni.cunis char(3) / dunis char(20)
1365:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label9", "Unidade :", 184, 51, 48, 15)
1366:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Cuni", "", 180, 104,  31, 23, "", "", 3)
1367:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Duni", "", 180, 137, 175, 23, "", "", 20)
1368: 
1369:         *-- Ordem (4 opcoes - geometria transcrita do dump, nao uniforme)
1370:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label5", "Ordem:", 207, 61, 38, 15)
1371:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Ordem", 206, 104, 208, 82, 4, 1, 1)
1372:         WITH loc_oCnt.obj_4c_Opt_Ordem
1373:             WITH .Buttons(1)
1374:                 .Caption = "Fase + Op"
1375:                 .FontName        = "Comic Sans MS"
1376:                 .FontSize        = 8
1377:                 .Top     = 5
1378:                 .Left    = 6
1379:                 .Width   = 69
1380:                 .Height  = 15
1381:             ENDWITH
1382:             WITH .Buttons(2)
1383:                 .Caption = "Fase + Prev + Cli + Produto"
1384:                 .FontName        = "Comic Sans MS"
1385:                 .FontSize        = 8
1386:                 .Top     = 23
1387:                 .Left    = 6
1388:                 .Width   = 154
1389:                 .Height  = 15
1390:             ENDWITH
1391:             WITH .Buttons(3)
1392:                 .Caption = "Fase + Prev + Pedido + Op"
1393:                 .FontName        = "Comic Sans MS"
1394:                 .FontSize        = 8
1395:                 .Top     = 41
1396:                 .Left    = 6
1397:                 .Width   = 151
1398:                 .Height  = 15
1399:                 .WordWrap        = .T.
1400:             ENDWITH
1401:             WITH .Buttons(4)
1402:                 .Caption = "Fase + Func + Cli + Produto"
1403:                 .FontName        = "Comic Sans MS"
1404:                 .FontSize        = 8
1405:                 .Top     = 59
1406:                 .Left    = 6
1407:                 .Width   = 155
1408:                 .Height  = 15
1409:                 .WordWrap        = .T.
1410:             ENDWITH
1411:         ENDWITH
1412: 
1413:         *-- Imagem (Sim/Nao, Value=1 "Sim" - igual ao Opt_Foto de Produto/Pedido)
1414:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Imagem :", 207, 372, 47, 15)
1415:         THIS.AdicionarOpcaoSimNao(loc_oCnt, "obj_4c_Opt_Foto", 205, 412, 100, 23)
1416: 
1417:         *-- Componentes (Sim/Nao, mas Value=2 "Nao" por default - nao pode usar
1418:         *   o helper AdicionarOpcaoSimNao, que fixa Value=1)
1419:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label6", "Componentes :", 229, 344, 75, 15)
1420:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Compo", 225, 412, 100, 23, 2, 2, 0)
1421:         WITH loc_oCnt.obj_4c_Opt_Compo
1422:             .Buttons(1).Caption = "Sim"
1423:             .Buttons(2).Caption = "N" + CHR(227) + "o"
1424:         ENDWITH
1425: 
1426:         *-- Checkboxes de rodape (peso)
1427:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_ChkPesVars", ;
1428:             "Apenas Peso Vari" + CHR(225) + "vel", 295, 103, 121, 15, 0)
1429:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_PesoReal", ;
1430:             "Imprime Peso Real", 295, 253, 106, 15, 0)
1431:     ENDPROC
1432: 
1433:     *--------------------------------------------------------------------------
1434:     * ConfigurarCamposFaseSA - FASE 6/8: campos do container cnt_4c_FaseSA
1435:     *   (filtro "Por Fase Ana\<litico"). O par label/grade "Movimentacao" ja
1436:     *   foi criado na Fase 4.
1437:     *
1438:     *   Mesma colisao de nome do mapeamento.json que o cnt_4c_Conta: Say1
1439:     *   ("OP :") e Label1 (separador "a") colidiam em "lbl_4c_Label1" - o
1440:     *   separador fica "lbl_4c_Lbl_periodo_a1" (e o de VOpI/VOpf,
1441:     *   "lbl_4c_Lbl_periodo_a2", por simetria - esse nao colidia no dump mas
1442:     *   fica consistente com o outro). Get_grupo ("Fase Atual :") e Get_GrupoP
1443:     *   ("Grupo de Produto :") TAMBEM colidiam em "txt_4c_Grupo": o primeiro
1444:     *   vira "txt_4c_FaseAtual" (casa com this_cFaseAtualFaseSA) e o segundo
1445:     *   fica com "txt_4c_Grupo" (casa com this_cGrupoProdutoFaseSA e com o
1446:     *   txt_4c__grupo_desc vizinho).
1447:     *--------------------------------------------------------------------------
1448:     PROTECTED PROCEDURE ConfigurarCamposFaseSA()
1449:         LOCAL loc_oCnt
1450:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_FaseSA
1451: 
1452:         *-- OP / Tipo de OP / Pedido (linha superior)
1453:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label1", "OP :", 8, 108, 23, 15)
1454:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Nop", 0, 4, 135, 55, 23, "K", "999999", 0, 3)
1455: 
1456:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label5", "Tipo de OP :", 8, 200, 61, 15)
1457:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 4, 273, 80, 23, "K")
1458: 
1459:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label7", "Pedido :", 8, 371, 41, 15)
1460:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Pedido", 0, 4, 415, 55, 23, "K", "999999", 0, 3)
1461: 
1462:         *-- Vencimento do Pedido (intervalo de datas)
1463:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_envelope", "Vencimento Pedido :", 34, 32, 99, 15)
1464:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Datai", {}, 30, 135, 80, 23, "K", "", 10, 3)
1465:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a1", CHR(224), 33, 220, 8, 17)
1466:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dataf", {}, 30, 233, 80, 23, "K", "", 10, 3)
1467: 
1468:         *-- Vencimento da OP (intervalo de datas)
1469:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__vop", "Vencimento da OP :", 60, 35, 96, 15)
1470:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpI", {}, 56, 135, 80, 23, "K", "", 10, 3)
1471:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a2", CHR(224), 59, 220, 8, 17)
1472:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_VOpf", {}, 56, 233, 80, 23, "K", "", 10, 3)
1473:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_vencOp", "Imprimir Vencimento", 60, 317, 114, 15, 0)
1474: 
1475:         *-- Fase Atual / Fase Seguinte
1476:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase Atual :", 85, 71, 60, 15)
1477:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_FaseAtual", "", 82, 135, 80, 23, "", "", 10)
1478: 
1479:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label4", "Fase Seguinte :", 85, 244, 77, 15)
1480:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Fase", "", 82, 324, 80, 23, "", "", 10)
1481: 
1482:         *-- Funcionario
1483:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label9", "Funcion" + CHR(225) + "rio:", 111, 70, 61, 15)
1484:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_CFuncs", "", 108, 135,  80, 23)
1485:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DFuncs", "", 108, 218, 290, 23)
1486: 
1487:         *-- Cliente (conta)
1488:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label8", "Cliente :", 138, 89, 42, 15)
1489:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Conta",  "", 134, 135,  80, 23)
1490:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dconta", "", 134, 218, 290, 23)
1491: 
1492:         *-- Ref. Fornecedor + Tipo (Similaridade/Identica)
1493:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_ref_fornecedor", "Ref. Fornecedor :", 165, 43, 88, 15)
1494:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__ref_fornecedor", "", 160, 135, 138, 23, "K!", "", 20, 0, 1, 9)
1495: 
1496:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_TpReffs", 161, 274, 185, 23, 2, 1, 0)
1497:         WITH loc_oCnt.obj_4c_Opt_TpReffs
1498:             WITH .Buttons(1)
1499:                 .Caption = "Similariedade"
1500:                 .FontName        = "Comic Sans MS"
1501:                 .FontSize        = 8
1502:                 .Top     = 3
1503:                 .Left    = 5
1504:                 .Width   = 80
1505:                 .Height  = 15
1506:             ENDWITH
1507:             WITH .Buttons(2)
1508:                 .Caption = "Id" + CHR(234) + "ntica"
1509:                 .FontName        = "Comic Sans MS"
1510:                 .FontSize        = 8
1511:                 .Top     = 3
1512:                 .Left    = 109
1513:                 .Width   = 57
1514:                 .Height  = 15
1515:             ENDWITH
1516:         ENDWITH
1517: 
1518:         *-- Grupo de Produto + Subgrupo
1519:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_grupo", "Grupo de Produto :", 189, 37, 94, 15)
1520:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 186, 135, 31, 23, "K!", "", 3, 0, 1, 9)
1521:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__grupo_desc", "", 186, 169, 174, 23, "K!", "", 20)
1522: 
1523:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label6", "Subgrupo :", 214, 76, 55, 15)
1524:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_CSgrus", "", 211, 135,  52, 23, "K!", "", 6, 0, 1, 9)
1525:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_DSgrus", "", 211, 189, 154, 23, "K!", "", 20)
1526: 
1527:         *-- Imprime Foto (CheckBox numerico - this_nFotoFaseSA)
1528:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Opt_Foto", "Imprime Foto", 219, 377, 81, 15, 0)
1529: 
1530:         *-- Checkboxes de rodape (coluna direita)
1531:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_descricao", ;
1532:             "Imprime Descri" + CHR(231) + CHR(227) + "o do Produto", 236, 377, 161, 15, 0)
1533:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Tipo_material", "Quebra por Tipo", 253, 377, 96, 15, 0)
1534:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Resumo", ;
1535:             "Resumo de Composi" + CHR(231) + CHR(227) + "o", 270, 377, 131, 15, 0)
1536:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_ChkResFuncs", "Resumo por Funcion" + CHR(225) + "rios", 287, 377, 138, 15, 0)
1537:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_Fase", ;
1538:             "Analisar Sequ" + CHR(234) + "ncia Produtiva", 304, 377, 157, 15, 0)
1539: 
1540:         *-- Ordem (5 opcoes - geometria transcrita do dump, nao uniforme)
1541:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label2", "Ordem:", 237, 93, 38, 15)
1542:         THIS.AdicionarGrupoOpcoesFiltro(loc_oCnt, "obj_4c_Opt_Ordem", 237, 135, 208, 82, 5, 1, 1)
1543:         WITH loc_oCnt.obj_4c_Opt_Ordem
1544:             WITH .Buttons(1)
1545:                 .Caption = "Fase + Op"
1546:                 .FontName        = "Comic Sans MS"
1547:                 .FontSize        = 8
1548:                 .Top     = 3
1549:                 .Left    = 6
1550:                 .Width   = 69
1551:                 .Height  = 15
1552:             ENDWITH
1553:             WITH .Buttons(2)
1554:                 .Caption = "Fase + Prev + Cli + Produto"
1555:                 .FontName        = "Comic Sans MS"
1556:                 .FontSize        = 8
1557:                 .Top     = 18
1558:                 .Left    = 6
1559:                 .Width   = 154
1560:                 .Height  = 15
1561:             ENDWITH
1562:             WITH .Buttons(3)
1563:                 .Caption = "Fase + Prev + Pedido + Op"
1564:                 .FontName        = "Comic Sans MS"
1565:                 .FontSize        = 8
1566:                 .Top     = 33
1567:                 .Left    = 6
1568:                 .Width   = 151
1569:                 .Height  = 15
1570:                 .WordWrap        = .T.
1571:             ENDWITH
1572:             WITH .Buttons(4)
1573:                 .Caption = "Fase + Func + Cli + Produto"
1574:                 .FontName        = "Comic Sans MS"
1575:                 .FontSize        = 8
1576:                 .Top     = 48
1577:                 .Left    = 6
1578:                 .Width   = 155
1579:                 .Height  = 15
1580:                 .WordWrap        = .T.
1581:             ENDWITH
1582:             WITH .Buttons(5)
1583:                 .Caption = "Op + Fase"
1584:                 .FontName        = "Comic Sans MS"
1585:                 .FontSize        = 8
1586:                 .Top     = 64
1587:                 .Left    = 6
1588:                 .Width   = 69
1589:                 .Height  = 15
1590:             ENDWITH
1591:         ENDWITH
1592:     ENDPROC

*-- Linhas 1606 a 1654:
1606:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Previsao
1607: 
1608:         *-- Empresa
1609:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label6", "Empresa :", 12, 33, 47, 15)
1610:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Empresa", "", 9, 86, 33, 21)
1611:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Dempresa", "", 9, 121, 351, 21)
1612: 
1613:         *-- Periodo (intervalo de datas)
1614:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo", "Per" + CHR(237) + "odo :", 37, 38, 45, 15)
1615:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_inicial", {}, 33, 86, 82, 23, "K")
1616:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Lbl_periodo_a", CHR(224), 37, 173, 8, 15)
1617:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c__dt_final", {}, 33, 183, 80, 23, "K")
1618: 
1619:         *-- Fase
1620:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Say_pedido", "Fase :", 63, 51, 32, 15)
1621:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Grupo", "", 59, 86, 82, 23, "", "", 10)
1622: 
1623:         *-- Tipo de OP
1624:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c_Label3", "Tipo de OP :", 89, 22, 61, 15)
1625:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_TgOps", "", 85, 86, 82, 23, "K")
1626: 
1627:         *-- UF / Estado
1628:         THIS.AdicionarLabelFiltro(loc_oCnt, "lbl_4c__end9", "UF :", 113, 61, 22, 15)
1629:         THIS.AdicionarTextBoxFiltro(loc_oCnt, "txt_4c_Estado", "", 109, 86, 24, 23, "K!")
1630: 
1631:         *-- Imprime Descricao do Produto
1632:         THIS.AdicionarCheckBoxFiltro(loc_oCnt, "chk_4c_Chk_descricao", ;
1633:             "Imprime Descri" + CHR(231) + CHR(227) + "o do Produto", 136, 86, 161, 15, 0)
1634:     ENDPROC
1635: 
1636:     *--------------------------------------------------------------------------
1637:     * AdicionarCheckBoxFiltro - helper: cria CheckBox de filtro dentro de um
1638:     *   container. Value SEMPRE numerico (0/1): CheckBox nasce com .Value
1639:     *   numerico e misturar com logico dispara "Operator/operand type
1640:     *   mismatch". AutoSize = .F. explicito porque AutoSize e no-op em
1641:     *   CheckBox criado por AddObject - Width/Height vem do SCX.
1642:     *--------------------------------------------------------------------------
1643:     PROTECTED PROCEDURE AdicionarCheckBoxFiltro(par_oCnt, par_cNome, par_cCaption, ;
1644:             par_nTop, par_nLeft, par_nWidth, par_nHeight, par_nValor)
1645:         par_oCnt.AddObject(par_cNome, "CheckBox")
1646:         WITH EVALUATE("par_oCnt." + par_cNome)
1647:             .Caption   = par_cCaption
1648:             .Top       = par_nTop
1649:             .Left      = par_nLeft
1650:             .Width     = par_nWidth
1651:             .Height    = par_nHeight
1652:             .FontName  = "Tahoma"
1653:             .FontSize  = 8
1654:             .Alignment = 0

*-- Linhas 1685 a 1694:
1685: 
1686:         WITH loc_oGrupo
1687:             .ButtonCount   = par_nBotoes
1688:             .Top           = par_nTop
1689:             .Left          = par_nLeft
1690:             .Width         = par_nWidth
1691:             .Height        = par_nHeight
1692:             .BackStyle     = 0
1693:             .SpecialEffect = par_nSpecialEffect
1694:             .Value         = par_nValor

*-- Linhas 1717 a 1726:
1717:             par_nTop, par_nLeft, par_nWidth, par_nHeight, 2, 1, 0)
1718: 
1719:         loc_oGrupo = EVALUATE("par_oCnt." + par_cNome)
1720:         loc_oGrupo.Buttons(1).Caption = "Sim"
1721:         loc_oGrupo.Buttons(2).Caption = "N" + CHR(227) + "o"
1722:     ENDPROC
1723: 
1724:     *--------------------------------------------------------------------------
1725:     * AdicionarLabelFiltro - helper: cria Label de dados dentro de um
1726:     *   container de filtro (Say do legado). A classe say do Framework e

*-- Linhas 1758 a 1768:
1758: 
1759:         par_oCnt.AddObject(par_cNome, "Label")
1760:         WITH EVALUATE("par_oCnt." + par_cNome)
1761:             .Caption   = par_cCaption
1762:             .Top       = par_nTop
1763:             .Left      = par_nLeft
1764:             .Width     = par_nWidth
1765:             .Height    = par_nHeight
1766:             .FontName  = "Tahoma"
1767:             .FontSize  = loc_nFontSize
1768:             .FontBold  = loc_lBold

*-- Linhas 1819 a 1828:
1819:         par_oCnt.AddObject(par_cNome, "TextBox")
1820:         WITH EVALUATE("par_oCnt." + par_cNome)
1821:             .Value         = par_uValorInicial
1822:             .Top           = par_nTop
1823:             .Left          = par_nLeft
1824:             .Width         = par_nWidth
1825:             .Height        = par_nHeight
1826:             .FontName      = "Tahoma"
1827:             .FontSize      = loc_nFontSize
1828:             .SpecialEffect = loc_nSpecialEffect

*-- Linhas 1937 a 1949:
1937:         *-- Label "Movimentacao" (Label1/Label2 do dump, Tahoma 8 bold).
1938:         *   AutoSize = .F. explicito: AutoSize eh no-op em Label criado por
1939:         *   AddObject, e Width/Height vem transcritos do SCX.
1940:         par_oCnt.AddObject("lbl_4c_Movimentacao", "Label")
1941:         WITH par_oCnt.lbl_4c_Movimentacao
1942:             .Caption       = "Movimenta" + CHR(231) + CHR(227) + "o"
1943:             .Top           = par_nLblTop
1944:             .Left          = par_nLblLeft
1945:             .Width         = par_nLblWidth
1946:             .Height        = par_nLblHeight
1947:             .FontName      = "Tahoma"
1948:             .FontSize      = 8
1949:             .FontBold      = .T.

*-- Linhas 1962 a 1971:
1962:         loc_oGrd.ColumnCount = 3
1963: 
1964:         WITH loc_oGrd
1965:             .Top            = par_nGrdTop
1966:             .Left           = par_nGrdLeft
1967:             .Width          = par_nGrdWidth
1968:             .Height         = par_nGrdHeight
1969:             .FontName       = "Tahoma"
1970:             .FontSize       = 8
1971:             .AllowRowSizing = .F.

*-- Linhas 1983 a 2001:
1983:             .Visible        = .T.
1984:         ENDWITH
1985: 
1986:         *-- Column1 = Marca: CheckBox exige AddObject + CurrentControl +
1987:         *   Sparse = .F. (sem CurrentControl a coluna segue desenhando o Text1;
1988:         *   sem Sparse o controle so aparece na linha corrente)
1989:         loc_oGrd.Column1.AddObject("chk_4c_Marca", "CheckBox")
1990:         WITH loc_oGrd.Column1.chk_4c_Marca
1991:             .Caption   = ""
1992:             .FontName  = "Tahoma"
1993:             .FontSize  = 8
1994:             .Alignment = 0
1995:             .Top       = 23
1996:             .Left      = 35
1997:             .Height    = 17
1998:             .Width     = 60
1999:             .AutoSize  = .F.
2000:             .Enabled   = .T.
2001:             .Visible   = .T.

*-- Linhas 2048 a 2065:
2048:         *   entre os containers no proprio dump: Envelope usa "Selecionar
2049:         *   Tudo"/"Desmarca Tudo" (os unicos com FontSize 7), os demais usam
2050:         *   "Seleciona Tudo"/"Apaga Tudo".
2051:         THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_SelTudoMov", par_nSelTop, par_nSelLeft, ;
2052:             par_nFontBtn, par_lPicPos, "geral_sel_pasta_26.jpg", ;
2053:             IIF(par_nFontBtn = 7, "Selecionar Tudo", "Seleciona Tudo"))
2054:         BINDEVENT(par_oCnt.cmd_4c_SelTudoMov, "Click", THIS, "BtnMarcarTudoMovimentacaoClick")
2055: 
2056:         *-- Botao "Apaga Tudo" (apaga do legado)
2057:         THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_ApagaMov", par_nApgTop, par_nApgLeft, ;
2058:             par_nFontBtn, par_lPicPos, "geral_pasta_26.jpg", ;
2059:             IIF(par_nFontBtn = 7, "Desmarca Tudo", "Apaga Tudo"))
2060:         BINDEVENT(par_oCnt.cmd_4c_ApagaMov, "Click", THIS, "BtnDesmarcarTudoMovimentacaoClick")
2061:     ENDPROC
2062: 
2063:     *--------------------------------------------------------------------------
2064:     * CriarGradeOpPendente - cria o par label "OP" + grade GrdNop e os dois
2065:     *   botoes de marcacao (Command2 = selecionar, Command1 = desmarcar).

*-- Linhas 2080 a 2092:
2080:         LOCAL loc_oGrd
2081: 
2082:         *-- Label "OP" (Label2 do dump)
2083:         par_oCnt.AddObject("lbl_4c_OpPendente", "Label")
2084:         WITH par_oCnt.lbl_4c_OpPendente
2085:             .Caption       = "OP"
2086:             .Top           = par_nLblTop
2087:             .Left          = par_nLblLeft
2088:             .Width         = par_nLblWidth
2089:             .Height        = par_nLblHeight
2090:             .FontName      = "Tahoma"
2091:             .FontSize      = 8
2092:             .FontBold      = .T.

*-- Linhas 2103 a 2112:
2103:         loc_oGrd.ColumnCount = 2
2104: 
2105:         WITH loc_oGrd
2106:             .Top            = par_nGrdTop
2107:             .Left           = par_nGrdLeft
2108:             .Width          = par_nGrdWidth
2109:             .Height         = par_nGrdHeight
2110:             .FontName       = "Tahoma"
2111:             .FontSize       = 8
2112:             .AllowRowSizing = .F.

*-- Linhas 2123 a 2138:
2123:             .Visible        = .T.
2124:         ENDWITH
2125: 
2126:         loc_oGrd.Column1.AddObject("chk_4c_Marca", "CheckBox")
2127:         WITH loc_oGrd.Column1.chk_4c_Marca
2128:             .Caption   = ""
2129:             .FontName  = "Tahoma"
2130:             .FontSize  = 8
2131:             .Alignment = 0
2132:             .Top       = 23
2133:             .Left      = 35
2134:             .Height    = 17
2135:             .Width     = 60
2136:             .AutoSize  = .F.
2137:             .Enabled   = .T.
2138:             .Visible   = .T.

*-- Linhas 2164 a 2179:
2164:         ENDWITH
2165: 
2166:         *-- Command2 do legado = "Selecionar Tudo" (PicturePosition = 1 no dump)
2167:         THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_SelTudoOp", par_nSelTop, par_nSelLeft, ;
2168:             par_nFontBtn, .T., "geral_sel_pasta_26.jpg", "Selecionar Tudo")
2169:         BINDEVENT(par_oCnt.cmd_4c_SelTudoOp, "Click", THIS, "BtnMarcarTudoOpClick")
2170: 
2171:         *-- Command1 do legado = "Desmarca Tudo"
2172:         THIS.CriarBotaoMarcacao(par_oCnt, "cmd_4c_ApagaOp", par_nApgTop, par_nApgLeft, ;
2173:             par_nFontBtn, .T., "geral_pasta_26.jpg", "Desmarca Tudo")
2174:         BINDEVENT(par_oCnt.cmd_4c_ApagaOp, "Click", THIS, "BtnDesmarcarTudoOpClick")
2175:     ENDPROC
2176: 
2177:     *--------------------------------------------------------------------------
2178:     * CriarBotaoMarcacao - CommandButton icone-only ao lado de uma grade de
2179:     *   selecao (SelTudo/apaga/Command1/Command2 do legado).

*-- Linhas 2196 a 2206:
2196:         loc_oBtn = EVALUATE("par_oCnt." + par_cNome)
2197: 
2198:         WITH loc_oBtn
2199:             .Caption           = ""
2200:             .Top               = par_nTop
2201:             .Left              = par_nLeft
2202:             .Height            = 40
2203:             .Width             = 40
2204:             .FontName          = "Verdana"
2205:             .FontSize          = par_nFontSize
2206:             .FontBold          = .F.

*-- Linhas 2239 a 2251:
2239:         LOCAL loc_oGrd
2240: 
2241:         *-- Label "Componentes do Produto" (lbl_composicao do dump)
2242:         par_oCnt.AddObject("lbl_4c_Composicao", "Label")
2243:         WITH par_oCnt.lbl_4c_Composicao
2244:             .Caption    = "Componentes do Produto"
2245:             .Top        = 209
2246:             .Left       = 375
2247:             .Width      = 145
2248:             .Height     = 15
2249:             .FontName   = "Tahoma"
2250:             .FontSize   = 8
2251:             .FontBold   = .T.

*-- Linhas 2262 a 2271:
2262:         loc_oGrd.ColumnCount = 3
2263: 
2264:         WITH loc_oGrd
2265:             .Top               = 225
2266:             .Left              = 375
2267:             .Width             = 392
2268:             .Height            = 92
2269:             .FontName          = "Tahoma"
2270:             .FontSize          = 8
2271:             .AllowHeaderSizing = .T.

*-- Linhas 2293 a 2301:
2293:             .FontName  = "Tahoma"
2294:             .FontSize  = 8
2295:             .Alignment = 2
2296:             .Caption   = "Item"
2297:             .ForeColor = RGB(90, 90, 90)
2298:         ENDWITH
2299:         WITH loc_oGrd.Column1.Text1
2300:             .FontName    = "Tahoma"
2301:             .BorderStyle = 0

*-- Linhas 2318 a 2326:
2318:             .FontName  = "Tahoma"
2319:             .FontSize  = 8
2320:             .Alignment = 2
2321:             .Caption   = "Descri" + CHR(231) + CHR(227) + "o"
2322:             .ForeColor = RGB(90, 90, 90)
2323:         ENDWITH
2324:         WITH loc_oGrd.Column2.Text1
2325:             .FontName    = "Tahoma"
2326:             .BorderStyle = 0

*-- Linhas 2342 a 2350:
2342:         WITH loc_oGrd.Column3.Header1
2343:             .FontName  = "Tahoma"
2344:             .FontSize  = 8
2345:             .Caption   = "Grupo"
2346:             .ForeColor = RGB(90, 90, 90)
2347:         ENDWITH
2348:         WITH loc_oGrd.Column3.Text1
2349:             .FontName    = "Tahoma"
2350:             .BorderStyle = 0

*-- Linhas 2499 a 2509:
2499: 
2500:             *-- Headers do dump (HeaderHeight = 0 os mantem ocultos, mas o
2501:             *   legado declara estes captions)
2502:             .Column1.Header1.Caption   = ""
2503:             .Column1.Header1.ForeColor = RGB(90, 90, 90)
2504:             .Column2.Header1.Caption   = "Descrs"
2505:             .Column2.Header1.ForeColor = RGB(90, 90, 90)
2506:             .Column3.Header1.ForeColor = RGB(90, 90, 90)
2507: 
2508:             *-- Grid.ReadOnly propaga: as colunas vem DEPOIS dele
2509:             .ReadOnly = .F.

*-- Linhas 2537 a 2547:
2537:             .Column1.Width = 15
2538:             .Column2.Width = 72
2539: 
2540:             .Column1.Header1.Caption   = ""
2541:             .Column1.Header1.ForeColor = RGB(90, 90, 90)
2542:             .Column2.Header1.Caption   = "Descrs"
2543:             .Column2.Header1.ForeColor = RGB(90, 90, 90)
2544: 
2545:             .ReadOnly = .F.
2546:             IF PEMSTATUS(.Column1, "chk_4c_Marca", 5)
2547:                 .Column1.Sparse         = .F.

*-- Linhas 2574 a 2588:
2574:             .Column2.Width = 256
2575:             .Column3.Width = 33
2576: 
2577:             .Column1.Header1.Caption   = "Item"
2578:             .Column1.Header1.Alignment = 2
2579:             .Column1.Header1.ForeColor = RGB(90, 90, 90)
2580:             .Column2.Header1.Caption   = "Descri" + CHR(231) + CHR(227) + "o"
2581:             .Column2.Header1.Alignment = 2
2582:             .Column2.Header1.ForeColor = RGB(90, 90, 90)
2583:             .Column3.Header1.Caption   = "Grupo"
2584:             .Column3.Header1.ForeColor = RGB(90, 90, 90)
2585: 
2586:             .ReadOnly         = .F.
2587:             .Column1.ReadOnly = .F.
2588:             .Column2.ReadOnly = .F.

*-- Linhas 2708 a 2716:
2708:     *   Say_Grupo/Say_Conta (labels "Fase :"/"Funcion" + CHR(225) + "rio:"
2709:     *   que o container Conta reusa no modo "Por Funcionario", ramo 5) nao
2710:     *   foram criados nas fases anteriores - so Say2/Say3 ("Grupo :"/
2711:     *   "Conta :", migrados como lbl_4c_Label2/lbl_4c_Label3) existem. Os
2712:     *   dois toggles ficam guardados por PEMSTATUS para nao quebrar o Init
2713:     *   enquanto esse par nao for adicionado em ConfigurarCamposConta.
2714:     *--------------------------------------------------------------------------
2715:     PROCEDURE ObjGetTipoInteractiveChange()
2716:         LOCAL loc_oPg, loc_oConta, loc_oObs, loc_nTipo

*-- Linhas 2735 a 2743:
2735:         loc_oPg.cnt_4c_GrdGrupo.Visible    = .F.
2736:         loc_oPg.cnt_4c_SelTpGOp.Visible    = .F.
2737:         loc_oObs.Visible = .T.
2738:         loc_oObs.Top     = 92
2739: 
2740:         loc_oConta.chk_4c_Chk_PesoReal.Visible = .F.
2741:         loc_oConta.txt_4c_IClis.Enabled        = .F.
2742:         loc_oConta.txt_4c_RClis.Enabled        = .F.
2743: 

*-- Linhas 2761 a 2907:
2761:         DO CASE
2762:             CASE loc_nTipo = 1
2763:                 loc_oConta.Visible = .T.
2764:                 IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Grupo", 5)
2765:                     loc_oConta.lbl_4c_Say_Grupo.Visible = .F.
2766:                 ENDIF
2767:                 IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Conta", 5)
2768:                     loc_oConta.lbl_4c_Say_Conta.Visible = .F.
2769:                 ENDIF
2770:                 loc_oConta.lbl_4c_Label2.Visible         = .T.
2771:                 loc_oConta.lbl_4c_Label3.Visible         = .T.
2772:                 loc_oConta.lbl_4c_Label4.Visible         = .T.
2773:                 loc_oConta.txt_4c_VOpI.Visible           = .T.
2774:                 loc_oConta.txt_4c_VOpf.Visible           = .T.
2775:                 loc_oConta.txt_4c_Datai.Visible          = .T.
2776:                 loc_oConta.txt_4c_Dataf.Visible          = .T.
2777:                 loc_oConta.lbl_4c__vop.Visible           = .T.
2778:                 loc_oConta.lbl_4c_Say_Ped.Visible        = .T.
2779:                 loc_oConta.lbl_4c_Lbl_periodo_a2.Visible = .T.
2780:                 loc_oConta.lbl_4c_Lbl_periodo_a1.Visible = .T.
2781:                 loc_oObs.Top  = loc_oConta.Top + loc_oConta.Height + 2
2782:                 loc_oObs.Left = loc_oConta.Left
2783:                 loc_oConta.obj_4c_Opt_Foto.Visible = .T.
2784:                 loc_oConta.txt_4c_Grupo.SetFocus()
2785: 
2786:             CASE loc_nTipo = 2
2787:                 loc_oPg.cnt_4c_Pedido.Visible = .T.
2788:                 loc_oObs.Visible = .F.
2789:                 loc_oPg.cnt_4c_Pedido.lbl_4c_Label2.Visible       = .T.
2790:                 loc_oPg.cnt_4c_Pedido.obj_4c_Opt_Foto.Visible     = .T.
2791:                 loc_oPg.cnt_4c_Pedido.grd_4c_Movimentacao.Visible = .T.
2792:                 loc_oPg.cnt_4c_Pedido.cmd_4c_SelTudoMov.Visible   = .T.
2793:                 loc_oPg.cnt_4c_Pedido.cmd_4c_ApagaMov.Visible     = .T.
2794:                 loc_oPg.cnt_4c_Pedido.txt_4c_Pedido.SetFocus()
2795: 
2796:             CASE loc_nTipo = 3
2797:                 THIS.CriarCursorComposicao()
2798:                 IF USED("cursor_4c_Composicao")
2799:                     THIS.VincularGradeComposicao(loc_oPg.cnt_4c_Produto.grd_4c_Composicao, ;
2800:                         "cursor_4c_Composicao")
2801:                 ENDIF
2802:                 loc_oPg.cnt_4c_Produto.Visible = .T.
2803:                 loc_oObs.Top  = loc_oPg.cnt_4c_Produto.Top + loc_oPg.cnt_4c_Produto.Height + 2
2804:                 loc_oObs.Left = loc_oPg.cnt_4c_Produto.Left
2805:                 loc_oPg.cnt_4c_Produto.txt_4c_Produto.SetFocus()
2806: 
2807:             CASE INLIST(loc_nTipo, 4, 12)
2808:                 loc_oPg.cnt_4c_SelTpGOp.Visible = .T.
2809:                 loc_oObs.Top  = loc_oPg.cnt_4c_SelTpGOp.Top + loc_oPg.cnt_4c_SelTpGOp.Height + 2
2810:                 loc_oObs.Left = loc_oPg.cnt_4c_SelTpGOp.Left
2811:                 loc_oPg.cnt_4c_SelTpGOp.txt_4c_TgOps.SetFocus()
2812: 
2813:             CASE loc_nTipo = 5
2814:                 loc_oConta.Visible = .T.
2815:                 IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Grupo", 5)
2816:                     loc_oConta.lbl_4c_Say_Grupo.Visible = .T.
2817:                 ENDIF
2818:                 IF PEMSTATUS(loc_oConta, "lbl_4c_Say_Conta", 5)
2819:                     loc_oConta.lbl_4c_Say_Conta.Visible = .T.
2820:                 ENDIF
2821:                 loc_oConta.chk_4c_Chk_PesoReal.Visible   = .T.
2822:                 loc_oConta.lbl_4c_Label2.Visible          = .F.
2823:                 loc_oConta.lbl_4c_Label3.Visible          = .F.
2824:                 loc_oConta.lbl_4c_Label4.Visible          = .T.
2825:                 loc_oConta.txt_4c_VOpI.Visible            = .F.
2826:                 loc_oConta.txt_4c_VOpf.Visible            = .F.
2827:                 loc_oConta.txt_4c_Datai.Visible           = .F.
2828:                 loc_oConta.txt_4c_Dataf.Visible           = .F.
2829:                 loc_oConta.lbl_4c__vop.Visible            = .F.
2830:                 loc_oConta.lbl_4c_Say_Ped.Visible         = .F.
2831:                 loc_oConta.lbl_4c_Lbl_periodo_a2.Visible  = .F.
2832:                 loc_oConta.lbl_4c_Lbl_periodo_a1.Visible  = .F.
2833:                 loc_oObs.Top  = loc_oConta.Top + loc_oConta.Height + 2
2834:                 loc_oObs.Left = loc_oConta.Left
2835:                 loc_oConta.obj_4c_Opt_Foto.Visible = .T.
2836:                 loc_oConta.txt_4c_IClis.Enabled    = .T.
2837:                 loc_oConta.txt_4c_RClis.Enabled    = .T.
2838:                 loc_oConta.txt_4c_Grupo.SetFocus()
2839: 
2840:             CASE loc_nTipo = 6
2841:                 loc_oPg.cnt_4c_Envelope.Visible = .T.
2842:                 loc_oPg.cnt_4c_Envelope.lbl_4c_Say_envelope.Caption = "Envelope : "
2843:                 loc_oPg.cnt_4c_Envelope.lbl_4c__tipo.Visible        = .F.
2844:                 loc_oPg.cnt_4c_Envelope.obj_4c_TipoOp.Visible       = .F.
2845:                 loc_oObs.Top  = loc_oPg.cnt_4c_Envelope.Top + loc_oPg.cnt_4c_Envelope.Height + 2
2846:                 loc_oObs.Left = loc_oPg.cnt_4c_Envelope.Left
2847:                 loc_oPg.cnt_4c_Envelope.txt_4c_Envelope.SetFocus()
2848: 
2849:             CASE loc_nTipo = 7
2850:                 THIS.CarregarGradeOpPendente()
2851:                 loc_oPg.cnt_4c_Envelope.Visible = .T.
2852:                 loc_oPg.cnt_4c_Envelope.lbl_4c_Say_envelope.Caption = "O.P. : "
2853:                 loc_oPg.cnt_4c_Envelope.lbl_4c__tipo.Visible        = .T.
2854:                 loc_oPg.cnt_4c_Envelope.obj_4c_TipoOp.Visible       = .T.
2855:                 loc_oObs.Top  = loc_oPg.cnt_4c_Envelope.Top + loc_oPg.cnt_4c_Envelope.Height + 2
2856:                 loc_oObs.Left = loc_oPg.cnt_4c_Envelope.Left
2857:                 loc_oPg.cnt_4c_Envelope.txt_4c_Envelope.SetFocus()
2858: 
2859:             CASE loc_nTipo = 8
2860:                 loc_oPg.cnt_4c_Geral.Visible = .T.
2861:                 loc_oObs.Top  = loc_oPg.cnt_4c_Geral.Top + loc_oPg.cnt_4c_Geral.Height + 2
2862:                 loc_oObs.Left = loc_oPg.cnt_4c_Geral.Left
2863: 
2864:             CASE loc_nTipo = 9
2865:                 THIS.CarregarGradeOpPendente()
2866:                 loc_oPg.cnt_4c_FSintetico.Visible = .T.
2867:                 loc_oObs.Top  = loc_oPg.cnt_4c_FSintetico.Top + loc_oPg.cnt_4c_FSintetico.Height + 2
2868:                 loc_oObs.Left = loc_oPg.cnt_4c_FSintetico.Left
2869:                 loc_oPg.cnt_4c_FSintetico.txt_4c_Grupo.SetFocus()
2870: 
2871:             CASE loc_nTipo = 10
2872:                 loc_oPg.cnt_4c_FaseSA.Visible = .T.
2873:                 loc_oObs.Top  = loc_oPg.cnt_4c_FaseSA.Top + loc_oPg.cnt_4c_FaseSA.Height + 2
2874:                 loc_oObs.Left = loc_oPg.cnt_4c_FaseSA.Left
2875:                 loc_oPg.cnt_4c_FaseSA.txt_4c_Nop.SetFocus()
2876: 
2877:             CASE INLIST(loc_nTipo, 11, 17)
2878:                 loc_oPg.cnt_4c_Previsao.Visible = .T.
2879:                 loc_oPg.cnt_4c_Previsao.txt_4c__dt_inicial.Value = CTOD("")
2880:                 loc_oPg.cnt_4c_Previsao.txt_4c__dt_final.Value   = CTOD("31/12/9999")
2881:                 loc_oObs.Top  = loc_oPg.cnt_4c_Previsao.Top + loc_oPg.cnt_4c_Previsao.Height + 2
2882:                 loc_oObs.Left = loc_oPg.cnt_4c_Previsao.Left
2883:                 loc_oPg.cnt_4c_Previsao.txt_4c_Grupo.SetFocus()
2884: 
2885:             CASE loc_nTipo = 13
2886:                 loc_oPg.cnt_4c_Resumo.Visible = .T.
2887:                 loc_oObs.Top  = loc_oPg.cnt_4c_Resumo.Top + loc_oPg.cnt_4c_Resumo.Height + 1
2888:                 loc_oObs.Left = loc_oPg.cnt_4c_Resumo.Left
2889:                 loc_oPg.cnt_4c_Resumo.chk_4c_Chk_QuebraOp.SetFocus()
2890: 
2891:             CASE loc_nTipo = 14
2892:                 loc_oPg.cnt_4c_Pedido.Visible = .T.
2893:                 loc_oObs.Top  = loc_oPg.cnt_4c_Pedido.Top + loc_oPg.cnt_4c_Pedido.Height + 1
2894:                 loc_oObs.Left = loc_oPg.cnt_4c_Pedido.Left
2895:                 loc_oPg.cnt_4c_Pedido.lbl_4c_Label2.Visible   = .F.
2896:                 loc_oPg.cnt_4c_Pedido.obj_4c_Opt_Foto.Visible = .F.
2897:                 loc_oPg.cnt_4c_Pedido.txt_4c_Pedido.SetFocus()
2898: 
2899:             CASE INLIST(loc_nTipo, 15, 16)
2900:                 loc_oPg.cnt_4c_GrdGrupo.Visible = .T.
2901:                 loc_oObs.Top  = loc_oPg.cnt_4c_GrdGrupo.Top + loc_oPg.cnt_4c_GrdGrupo.Height + 1
2902:                 loc_oObs.Left = loc_oPg.cnt_4c_GrdGrupo.Left
2903:                 loc_oPg.cnt_4c_GrdGrupo.txt_4c_Grupo.SetFocus()
2904:         ENDCASE
2905: 
2906:         THIS.Refresh()
2907:         THIS.LockScreen = .F.

*-- Linhas 2925 a 2934:
2925:     *   corrente (this_nTipo), entao preencher as demais e inofensivo e
2926:     *   evita ficar sincronizando campo a campo conforme o Get_Tipo muda.
2927:     *
2928:     *   CheckBox (Value numerico) convertido para LOGICAL com "= 1" (regra
2929:     *   CLAUDE.md - CheckBox.Value NUNCA atribuido direto a property .F./.T.).
2930:     *   OptionGroup.Value (indice 1-based) copiado DIRETO para property
2931:     *   numerica - nunca convertido para logico (regra #188).
2932:     *--------------------------------------------------------------------------
2933:     PROCEDURE FormParaRelatorio()
2934:         LOCAL loc_oPg, loc_oBO, loc_oCnt

*-- Linhas 3237 a 3251:
3237:     *       um campo e gerar de novo sem redigitar o resto.
3238:     *
3239:     *   Conversoes - sao as INVERSAS das da ida, nao atribuicoes diretas:
3240:     *     - property LOGICA -> CheckBox.Value NUMERICO com IIF(x, 1, 0).
3241:     *       CheckBox.Value e numerico nestes containers
3242:     *       (AdicionarCheckBoxFiltro cria com .Value numerico); atribuir
3243:     *       .T./.F. mudaria o TIPO do controle e o "= 1" da volta passaria a
3244:     *       estourar type mismatch.
3245:     *     - property NUMERICA de CheckBox (chk_4c_Opt_Foto da faseSA, que no
3246:     *       dump e CheckBox e nao OptionGroup) -> IIF(x = 1, 1, 0), para
3247:     *       nunca sair da faixa 0/1 que o controle aceita.
3248:     *     - property NUMERICA de OptionGroup -> THIS.AplicarValorGrupo(), que
3249:     *       respeita o indice 1-based (ver o helper).
3250:     *     - property DATE -> ConverterParaData(), que normaliza DATE/DATETIME/
3251:     *       CHAR: atribuir DATETIME a TextBox criado com {} faz a comparacao

*-- Linhas 3396 a 3404:
3396:                 loc_oCnt.txt_4c_DFuncs.Value          = loc_oBO.this_cDFuncionarioFaseSA
3397:                 loc_oCnt.txt_4c__ref_fornecedor.Value = loc_oBO.this_cRefFornecedorFaseSA
3398:                 THIS.AplicarValorGrupo(loc_oCnt.obj_4c_Opt_TpReffs, loc_oBO.this_nTpReffsFaseSA)
3399:                 *-- Opt_Foto da faseSA e CheckBox no dump (nao OptionGroup),
3400:                 *   com property NUMERICA no BO - faixa 0/1, igual na ida
3401:                 loc_oCnt.chk_4c_Opt_Foto.Value        = IIF(loc_oBO.this_nFotoFaseSA = 1, 1, 0)
3402:                 loc_oCnt.chk_4c_ChkResFuncs.Value     = IIF(loc_oBO.this_lResFuncionariosFaseSA, 1, 0)
3403: 
3404:                 *-- Cnt_Periodo (periodo de encerramento - so com this_lEncerrada)

