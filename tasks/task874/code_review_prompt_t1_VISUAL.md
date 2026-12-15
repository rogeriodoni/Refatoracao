# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (8)
- [LAYOUT-POSITION] Controle 'lbl_estoque' (parent: SIGREMGR): Top original=195 vs migrado 'lbl_4c_Lbl_estoque' Top=115 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'lbl_empresa' (parent: SIGREMGR): Top original=114 vs migrado 'lbl_4c_Lbl_empresa' Top=34 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'lbl_moeda' (parent: SIGREMGR): Top original=88 vs migrado 'lbl_4c_Lbl_moeda' Top=8 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'lbl_periodo' (parent: SIGREMGR): Top original=141 vs migrado 'lbl_4c_Lbl_periodo' Top=61 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'lbl_periodo_a' (parent: SIGREMGR): Top original=141 vs migrado 'lbl_4c_Lbl_periodo_a' Top=61 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'lbl_grupo' (parent: SIGREMGR): Top original=222 vs migrado 'lbl_4c_Lbl_grupo' Top=142 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'fwoption1' (parent: SIGREMGR): Top original=268 vs migrado 'obj_4c_Fwoption1' Top=4 (diff=264px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'fwoption1' (parent: SIGREMGR): Left original=273 vs migrado 'obj_4c_Fwoption1' Left=5 (diff=268px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGREMGR.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (2666 linhas total):

*-- Linhas 26 a 34:
26: *   * Destroy()             - libera o BO e delega para FormBase.Destroy()
27: *
28: * OFFSET DE TOP PARA OS CONTROLES DE FILTRO (Fases 4 a 6)
29: *   pgf_4c_Paginas.Top = 80, logo todo controle criado em
30: *   pgf_4c_Paginas.Page1 usa:  Top_migrado = Top_legado - 80
31: *   O valor 80 (e nao 85) vem do proprio SCX: o controle mais alto da tela
32: *   legada eh get_cd_moeda / get_ds_moeda em Top = 84, que com offset 85
33: *   cairia em Top = -1 e seria RECORTADO pela Page. Com offset 80 ele fica em
34: *   Top = 4, logo abaixo da faixa do cabecalho (que tem Height = 80).

*-- Linhas 205 a 213:
205:         loc_lContinuar = .T.
206: 
207:         TRY
208:             THIS.Caption = "Relat" + CHR(243) + "rio de Movimenta" + ;
209:                            CHR(231) + CHR(227) + "o por Grupo"
210: 
211:             IF TYPE("gc_4c_CaminhoIcones") = "U"
212:                 gc_4c_CaminhoIcones = ""
213:             ENDIF

*-- Linhas 284 a 293:
284:                 *-- cabecalho FASE 8/8
285:                 THIS.AjustarBotoesPorModo()
286: 
287:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
288:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
289: 
290:                 THIS.AlternarPagina(1)
291: 
292:                 *-- NUNCA atribuir THIS.Visible = .T. aqui: InicializarForm roda
293:                 *-- DENTRO do CREATEOBJECT, antes do Show(), e exibir a janela

*-- Linhas 323 a 366:
323:     PROTECTED PROCEDURE ConfigurarCabecalho()
324:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
325:         WITH THIS.cnt_4c_Cabecalho
326:             .Top         = 0
327:             .Left        = 0
328:             .Width       = THIS.Width
329:             .Height      = 80
330:             .BackStyle   = 1
331:             .BackColor   = RGB(100, 100, 100)
332:             .BorderWidth = 0
333:             .Visible     = .T.
334: 
335:             *-- Sombra (preta, deslocada 2px) - lblSombra legado
336:             .AddObject("lbl_4c_Sombra", "Label")
337:             WITH .lbl_4c_Sombra
338:                 .Top       = 22
339:                 .Left      = 22
340:                 .Width     = THIS.Width
341:                 .Height    = 30
342:                 .AutoSize  = .F.
343:                 .Caption   = "Relat" + CHR(243) + "rio de Movimenta" + ;
344:                              CHR(231) + CHR(227) + "o por Grupo"
345:                 .FontName  = "Tahoma"
346:                 .FontSize  = 14
347:                 .FontBold  = .T.
348:                 .ForeColor = RGB(0, 0, 0)
349:                 .BackStyle = 0
350:                 .Visible   = .T.
351:             ENDWITH
352: 
353:             *-- Titulo (branco, sobre a sombra) - lblTitulo legado
354:             .AddObject("lbl_4c_Titulo", "Label")
355:             WITH .lbl_4c_Titulo
356:                 .Top       = 20
357:                 .Left      = 20
358:                 .Width     = THIS.Width
359:                 .Height    = 30
360:                 .AutoSize  = .F.
361:                 .Caption   = "Relat" + CHR(243) + "rio de Movimenta" + ;
362:                              CHR(231) + CHR(227) + "o por Grupo"
363:                 .FontName  = "Tahoma"
364:                 .FontSize  = 14
365:                 .FontBold  = .T.
366:                 .ForeColor = RGB(255, 255, 255)

*-- Linhas 372 a 411:
372: 
373:     *--------------------------------------------------------------------------
374:     * ConfigurarBotoes - CommandGroup dos botoes do relatorio (btnReport legado)
375:     *   Geometria do grupo transcrita do SCX (btnReport.Left=526,
376:     *   btnReport.Top=3); Width/Height nao sao sobrescritos pelo SCX, entao
377:     *   valem os do framework (273 x 80). Os quatro botoes tambem vem do SCX:
378:     *   Visualiza/Imprime/DocExcel/Sair em Top=2 e Left=6/72/138/204, com a
379:     *   Width/Height do framework (65 x 70) - 204+65 = 269, dentro dos 273 do
380:     *   grupo (nenhum botao sai cortado).
381:     *   O rotulo visual canonico do terceiro botao eh "Arquivos Email" (o nome
382:     *   interno legado "DocExcel" eh apenas o Name do objeto).
383:     *   Os eventos Click sao vinculados nas fases de eventos.
384:     *--------------------------------------------------------------------------
385:     PROTECTED PROCEDURE ConfigurarBotoes()
386:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
387:         WITH THIS.cmg_4c_Botoes
388:             .Top           = 3
389:             .Left          = 526
390:             .Width         = 273
391:             .Height        = 80
392:             .ButtonCount   = 4
393:             .BackStyle     = 0
394:             .BorderStyle   = 0
395:             .BorderColor   = RGB(136, 189, 188)
396:             .SpecialEffect = 1
397:             .Themes        = .F.
398:             .Visible       = .T.
399: 
400:             *-- Visualiza - PROCEDURE visualizacao legado (Report Form Preview)
401:             WITH .Buttons(1)
402:                 .Top             = 2
403:                 .Left            = 6
404:                 .Width           = 65
405:                 .Height          = 70
406:                 .Caption         = "\<Visualizar"
407:                 .FontName        = "Comic Sans MS"
408:                 .FontSize        = 8
409:                 .FontBold        = .T.
410:                 .FontItalic      = .T.
411:                 .BackColor       = RGB(255, 255, 255)

*-- Linhas 423 a 435:
423: 
424:             *-- Imprime - PROCEDURE impressao legado (To Printer Prompt)
425:             WITH .Buttons(2)
426:                 .Top             = 2
427:                 .Left            = 72
428:                 .Width           = 65
429:                 .Height          = 70
430:                 .Caption         = "\<Imprimir"
431:                 .FontName        = "Comic Sans MS"
432:                 .FontSize        = 8
433:                 .FontBold        = .T.
434:                 .FontItalic      = .T.
435:                 .BackColor       = RGB(255, 255, 255)

*-- Linhas 446 a 458:
446: 
447:             *-- DocExcel - geracao do arquivo para envio (rotulo "Arquivos Email")
448:             WITH .Buttons(3)
449:                 .Top             = 2
450:                 .Left            = 138
451:                 .Width           = 65
452:                 .Height          = 70
453:                 .Caption         = "\<Arquivos Email"
454:                 .WordWrap        = .T.
455:                 .FontName        = "Comic Sans MS"
456:                 .FontSize        = 8
457:                 .FontBold        = .T.
458:                 .FontItalic      = .T.

*-- Linhas 469 a 481:
469: 
470:             *-- Sair - PROCEDURE sair legado (Cancel=.T. para responder ao ESC)
471:             WITH .Buttons(4)
472:                 .Top             = 2
473:                 .Left            = 204
474:                 .Width           = 65
475:                 .Height          = 70
476:                 .Caption         = "\<Encerrar"
477:                 .WordWrap        = .T.
478:                 .Cancel          = .T.
479:                 .FontName        = "Comic Sans MS"
480:                 .FontSize        = 8
481:                 .FontBold        = .T.

*-- Linhas 513 a 530:
513:         *-- PageCount OBRIGATORIAMENTE antes de referenciar Page1
514:         loc_oPgf.PageCount = 1
515: 
516:         loc_oPgf.Top    = 80
517:         loc_oPgf.Left   = -1
518:         loc_oPgf.Width  = THIS.Width + 2
519:         loc_oPgf.Height = THIS.Height - 80
520:         loc_oPgf.Tabs   = .F.
521: 
522:         *-- Page1 configurada FORA de WITH (referencia direta). PageFrame nao
523:         *-- tem BackColor/ForeColor/BackStyle; a Page tem - por isso a cor e a
524:         *-- textura de fundo vao na Page, nunca no PageFrame.
525:         loc_oPgf.Page1.Caption   = "Filtros"
526:         loc_oPgf.Page1.FontName  = "Tahoma"
527:         loc_oPgf.Page1.FontSize  = 8
528:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
529:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
530:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)

*-- Linhas 551 a 578:
551:         loc_oPag = THIS.pgf_4c_Paginas.Page1
552: 
553:         *-- Moeda (lookup SigCdMoe: get_cd_moeda / get_ds_moeda do legado)
554:         loc_oPag.AddObject("lbl_4c_Lbl_moeda", "Label")
555:         WITH loc_oPag.lbl_4c_Lbl_moeda
556:             .Top       = 8
557:             .Left      = 233
558:             .Width     = 41
559:             .Height    = 15
560:             .AutoSize  = .F.
561:             .Alignment = 0
562:             .Caption   = "Moeda :"
563:             .FontName  = "Tahoma"
564:             .FontSize  = 8
565:             .BackStyle = 0
566:             .ForeColor = RGB(90, 90, 90)
567:             .Visible   = .T.
568:         ENDWITH
569: 
570:         loc_oPag.AddObject("txt_4c__cd_moeda", "TextBox")
571:         WITH loc_oPag.txt_4c__cd_moeda
572:             .Top           = 4
573:             .Left          = 278
574:             .Width         = 31
575:             .Height        = 23
576:             .Value         = ""
577:             .FontName      = "Tahoma"
578:             .FontSize      = 9

*-- Linhas 588 a 631:
588: 
589:         loc_oPag.AddObject("txt_4c__ds_moeda", "TextBox")
590:         WITH loc_oPag.txt_4c__ds_moeda
591:             .Top       = 4
592:             .Left      = 360
593:             .Width     = 115
594:             .Height    = 23
595:             .Value     = ""
596:             .FontName  = "Tahoma"
597:             .FontSize  = 8
598:             .Format    = "K"
599:             .MaxLength = 15
600:             .ForeColor = RGB(0, 0, 0)
601:             .Visible   = .T.
602:         ENDWITH
603: 
604:         *-- Empresa (lookup SigCdEmp: getCdEmpresa / getDsEmpresa do legado)
605:         loc_oPag.AddObject("lbl_4c_Lbl_empresa", "Label")
606:         WITH loc_oPag.lbl_4c_Lbl_empresa
607:             .Top       = 34
608:             .Left      = 224
609:             .Width     = 50
610:             .Height    = 15
611:             .AutoSize  = .F.
612:             .Alignment = 0
613:             .Caption   = "Empresa :"
614:             .FontName  = "Tahoma"
615:             .FontSize  = 8
616:             .BackStyle = 0
617:             .ForeColor = RGB(90, 90, 90)
618:             .Visible   = .T.
619:         ENDWITH
620: 
621:         *-- MaxLength = 3 obrigatorio: SigCdEmp.Cemps eh char(3) e codigo mais
622:         *-- curto nao casa o WHERE da consulta do relatorio.
623:         loc_oPag.AddObject("txt_4c_CdEmpresa", "TextBox")
624:         WITH loc_oPag.txt_4c_CdEmpresa
625:             .Top       = 29
626:             .Left      = 278
627:             .Width     = 31
628:             .Height    = 25
629:             .Value     = ""
630:             .FontName  = "Tahoma"
631:             .FontSize  = 8

*-- Linhas 638 a 647:
638: 
639:         loc_oPag.AddObject("txt_4c_DsEmpresa", "TextBox")
640:         WITH loc_oPag.txt_4c_DsEmpresa
641:             .Top       = 29
642:             .Left      = 360
643:             .Width     = 290
644:             .Height    = 25
645:             .Value     = ""
646:             .FontName  = "Tahoma"
647:             .FontSize  = 8

*-- Linhas 653 a 683:
653: 
654:         *-- Periodo (get_dt_inicial / get_dt_final do legado - classe
655:         *-- fweditdata; sem lookup, so par de datas)
656:         loc_oPag.AddObject("lbl_4c_Lbl_periodo", "Label")
657:         WITH loc_oPag.lbl_4c_Lbl_periodo
658:             .Top       = 61
659:             .Left      = 229
660:             .Width     = 45
661:             .Height    = 15
662:             .AutoSize  = .F.
663:             .Alignment = 0
664:             .Caption   = "Per" + CHR(237) + "odo :"
665:             .FontName  = "Tahoma"
666:             .FontSize  = 8
667:             .BackStyle = 0
668:             .ForeColor = RGB(90, 90, 90)
669:             .Visible   = .T.
670:         ENDWITH
671: 
672:         *-- Alignment = 3 (centralizado) vem da classe fweditdata do framework,
673:         *-- que eh a classe dos dois campos de data no SCX; o default do
674:         *-- TextBox base eh 0 e deixaria a data encostada a esquerda.
675:         loc_oPag.AddObject("txt_4c__dt_inicial", "TextBox")
676:         WITH loc_oPag.txt_4c__dt_inicial
677:             .Top       = 56
678:             .Left      = 278
679:             .Width     = 80
680:             .Height    = 25
681:             .Value     = {}
682:             .FontName  = "Tahoma"
683:             .FontSize  = 8

*-- Linhas 689 a 716:
689:             .Visible   = .T.
690:         ENDWITH
691: 
692:         loc_oPag.AddObject("lbl_4c_Lbl_periodo_a", "Label")
693:         WITH loc_oPag.lbl_4c_Lbl_periodo_a
694:             .Top       = 61
695:             .Left      = 363
696:             .Width     = 8
697:             .Height    = 15
698:             .AutoSize  = .F.
699:             .Alignment = 0
700:             .Caption   = "a"
701:             .FontName  = "Tahoma"
702:             .FontSize  = 8
703:             .BackStyle = 0
704:             .ForeColor = RGB(90, 90, 90)
705:             .Visible   = .T.
706:         ENDWITH
707: 
708:         loc_oPag.AddObject("txt_4c__dt_final", "TextBox")
709:         WITH loc_oPag.txt_4c__dt_final
710:             .Top       = 56
711:             .Left      = 378
712:             .Width     = 80
713:             .Height    = 25
714:             .Value     = {}
715:             .FontName  = "Tahoma"
716:             .FontSize  = 8

*-- Linhas 725 a 752:
725:         *-- Grupo de Estoque contabil (lookup fAcessoContab: get_Cd_GrEstoque
726:         *-- / get_Ds_GrEstoque do legado - grupo do plano de contas, nivel
727:         *-- acima da Conta de Estoque que a Fase 5 acrescenta)
728:         loc_oPag.AddObject("lbl_4c_Label1", "Label")
729:         WITH loc_oPag.lbl_4c_Label1
730:             .Top       = 88
731:             .Left      = 179
732:             .Width     = 95
733:             .Height    = 15
734:             .AutoSize  = .F.
735:             .Alignment = 0
736:             .Caption   = "Grupo de Estoque :"
737:             .FontName  = "Tahoma"
738:             .FontSize  = 8
739:             .BackStyle = 0
740:             .ForeColor = RGB(90, 90, 90)
741:             .Visible   = .T.
742:         ENDWITH
743: 
744:         loc_oPag.AddObject("txt_4c__Cd_GrEstoque", "TextBox")
745:         WITH loc_oPag.txt_4c__Cd_GrEstoque
746:             .Top       = 83
747:             .Left      = 278
748:             .Width     = 80
749:             .Height    = 25
750:             .Value     = ""
751:             .FontName  = "Tahoma"
752:             .FontSize  = 8

*-- Linhas 758 a 767:
758: 
759:         loc_oPag.AddObject("txt_4c__Ds_GrEstoque", "TextBox")
760:         WITH loc_oPag.txt_4c__Ds_GrEstoque
761:             .Top       = 83
762:             .Left      = 360
763:             .Width     = 290
764:             .Height    = 25
765:             .Value     = ""
766:             .FontName  = "Tahoma"
767:             .FontSize  = 8

*-- Linhas 819 a 852:
819:         *-- O label vem ANTES do campo de proposito: a caixa do Label eh
820:         *-- transparente (BackStyle = 0) e, criada depois, bloquearia o clique
821:         *-- no TextBox vizinho.
822:         loc_oPag.AddObject("lbl_4c_Lbl_estoque", "Label")
823:         WITH loc_oPag.lbl_4c_Lbl_estoque
824:             .Top       = 115
825:             .Left      = 179
826:             .Width     = 95
827:             .Height    = 15
828:             *-- AutoSize = .F. mesmo o dump declarando .T.: em Label criado por
829:             *-- AddObject o AutoSize eh no-op (a Width fica nos 100 do default)
830:             *-- e, com WordWrap, ainda descarta a Height. Width/Height acima
831:             *-- sao os que o Form Designer ja calculou, logo fixa-los eh
832:             *-- reproducao fiel. Alignment = 0 porque a classe say desenha da
833:             *-- esquerda - encostar o texto a direita o jogaria dentro do campo.
834:             .AutoSize  = .F.
835:             .Alignment = 0
836:             .Caption   = "Conta de Estoque :"
837:             .FontName  = "Tahoma"
838:             .FontSize  = 8
839:             .BackStyle = 0
840:             .ForeColor = RGB(90, 90, 90)
841:             .Visible   = .T.
842:         ENDWITH
843: 
844:         loc_oPag.AddObject("txt_4c__cd_estoque", "TextBox")
845:         WITH loc_oPag.txt_4c__cd_estoque
846:             .Top           = 110
847:             .Left          = 278
848:             .Width         = 80
849:             .Height        = 25
850:             .Value         = ""
851:             .FontName      = "Tahoma"
852:             .FontSize      = 9

*-- Linhas 862 a 871:
862: 
863:         loc_oPag.AddObject("txt_4c__ds_estoque", "TextBox")
864:         WITH loc_oPag.txt_4c__ds_estoque
865:             .Top       = 110
866:             .Left      = 360
867:             .Width     = 290
868:             .Height    = 25
869:             .Value     = ""
870:             .FontName  = "Tahoma"
871:             .FontSize  = 8

*-- Linhas 878 a 905:
878:         *-- Grupo de Produto (lookup fwBuscaExt sobre SigCdGrp: get_grupo /
879:         *-- get_grupo_desc do legado - alimenta SigCdPro.Cgrus no
880:         *-- processamento; MaxLength 3 = largura de SigCdGrp.cgrus)
881:         loc_oPag.AddObject("lbl_4c_Lbl_grupo", "Label")
882:         WITH loc_oPag.lbl_4c_Lbl_grupo
883:             .Top       = 142
884:             .Left      = 180
885:             .Width     = 94
886:             .Height    = 15
887:             .AutoSize  = .F.
888:             .Alignment = 0
889:             .Caption   = "Grupo de Produto :"
890:             .FontName  = "Tahoma"
891:             .FontSize  = 8
892:             .BackStyle = 0
893:             .ForeColor = RGB(90, 90, 90)
894:             .Visible   = .T.
895:         ENDWITH
896: 
897:         loc_oPag.AddObject("txt_4c__grupo", "TextBox")
898:         WITH loc_oPag.txt_4c__grupo
899:             .Top           = 137
900:             .Left          = 278
901:             .Width         = 31
902:             .Height        = 25
903:             .Value         = ""
904:             .FontName      = "Tahoma"
905:             .FontSize      = 9

*-- Linhas 915 a 924:
915: 
916:         loc_oPag.AddObject("txt_4c__grupo_desc", "TextBox")
917:         WITH loc_oPag.txt_4c__grupo_desc
918:             .Top       = 137
919:             .Left      = 360
920:             .Width     = 290
921:             .Height    = 25
922:             .Value     = ""
923:             .FontName  = "Tahoma"
924:             .FontSize  = 8

*-- Linhas 935 a 962:
935:         *-- classe say, que cortariam "Fornecedor :"). Width = 64 eh o que
936:         *-- cabe o texto e ainda termina em 274, 4px antes do campo em 278 -
937:         *-- o mesmo vao que os labels irmaos deixam.
938:         loc_oPag.AddObject("lbl_4c_Label3", "Label")
939:         WITH loc_oPag.lbl_4c_Label3
940:             .Top       = 167
941:             .Left      = 210
942:             .Width     = 64
943:             .Height    = 15
944:             .AutoSize  = .F.
945:             .Alignment = 0
946:             .Caption   = "Fornecedor :"
947:             .FontName  = "Tahoma"
948:             .FontSize  = 8
949:             .BackStyle = 0
950:             .ForeColor = RGB(90, 90, 90)
951:             .Visible   = .T.
952:         ENDWITH
953: 
954:         loc_oPag.AddObject("txt_4c_Fornecedor", "TextBox")
955:         WITH loc_oPag.txt_4c_Fornecedor
956:             .Top               = 164
957:             .Left              = 278
958:             .Width             = 80
959:             .Height            = 23
960:             .Value             = ""
961:             .FontName          = "Tahoma"
962:             .FontSize          = 8

*-- Linhas 971 a 980:
971: 
972:         loc_oPag.AddObject("txt_4c_DesFornecedor", "TextBox")
973:         WITH loc_oPag.txt_4c_DesFornecedor
974:             .Top               = 164
975:             .Left              = 360
976:             .Width             = 290
977:             .Height            = 23
978:             .Value             = ""
979:             .FontName          = "Tahoma"
980:             .FontSize          = 8

*-- Linhas 996 a 1012:
996:         *-- sobre a borda do grupo em 273. Sobreposicao HERDADA do SCX e
997:         *-- inofensiva: o grupo eh transparente (BackStyle = 0) e o primeiro
998:         *-- radio comeca em 273+5 = 278.
999:         loc_oPag.AddObject("lbl_4c_Label2", "Label")
1000:         WITH loc_oPag.lbl_4c_Label2
1001:             .Top       = 192
1002:             .Left      = 238
1003:             .Width     = 36
1004:             .Height    = 15
1005:             .AutoSize  = .F.
1006:             .Alignment = 0
1007:             .Caption   = "Pre" + CHR(231) + "o :"
1008:             .FontName  = "Tahoma"
1009:             .FontSize  = 8
1010:             .BackStyle = 0
1011:             .ForeColor = RGB(90, 90, 90)
1012:             .Visible   = .T.

*-- Linhas 1018 a 1027:
1018:             *-- alterar ButtonCount recria os OptionButton e descartaria tudo
1019:             *-- o que ja tivesse sido configurado neles.
1020:             .ButtonCount = 3
1021:             .Top         = 188
1022:             .Left        = 273
1023:             .Width       = 234
1024:             .Height      = 25
1025:             .BackStyle   = 0
1026:             .BorderStyle = 0
1027:             .Themes      = .F.

*-- Linhas 1033 a 1071:
1033:             .Value       = 1
1034: 
1035:             WITH .Buttons(1)
1036:                 .Caption           = "\<Custo"
1037:                 .Top               = 4
1038:                 .Left              = 5
1039:                 .Width             = 63
1040:                 .Height            = 17
1041:                 .FontName          = "Comic Sans MS"
1042:                 .FontSize          = 8
1043:                 .BackStyle         = 0
1044:                 .ForeColor         = RGB(90, 90, 90)
1045:                 .DisabledForeColor = RGB(128, 128, 128)
1046:                 .Themes            = .F.
1047:             ENDWITH
1048: 
1049:             WITH .Buttons(2)
1050:                 .Caption           = "\<Venda"
1051:                 .Top               = 4
1052:                 .Left              = 72
1053:                 .Width             = 63
1054:                 .Height            = 17
1055:                 .FontName          = "Comic Sans MS"
1056:                 .FontSize          = 8
1057:                 .BackStyle         = 0
1058:                 .ForeColor         = RGB(90, 90, 90)
1059:                 .DisabledForeColor = RGB(128, 128, 128)
1060:                 .Themes            = .F.
1061:             ENDWITH
1062: 
1063:             WITH .Buttons(3)
1064:                 .Caption           = "Valor \<M" + CHR(233) + "dio"
1065:                 .Top               = 4
1066:                 .Left              = 140
1067:                 .Width             = 83
1068:                 .Height            = 17
1069:                 .FontName          = "Comic Sans MS"
1070:                 .FontSize          = 8
1071:                 .BackStyle         = 0

*-- Linhas 1328 a 1337:
1328:                 IF VARTYPE(loc_oBusca) = "O"
1329:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaMoeda"
1330:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1331:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1332:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1333:                     loc_oBusca.mAddColuna("cmoes", "", "C" + CHR(243) + "digo")
1334:                     loc_oBusca.mAddColuna("dmoes", "", "Descri" + CHR(231) + CHR(227) + "o")
1335:                     loc_oBusca.Show()
1336:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaMoeda")
1337:                         SELECT cursor_4c_BuscaMoeda

*-- Linhas 1496 a 1505:
1496:                 IF VARTYPE(loc_oBusca) = "O"
1497:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEmpresa"
1498:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1499:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1500:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1501:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
1502:                     loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
1503:                     loc_oBusca.Show()
1504:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpresa")
1505:                         SELECT cursor_4c_BuscaEmpresa

*-- Linhas 1665 a 1674:
1665:                 IF VARTYPE(loc_oBusca) = "O"
1666:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaGrEstoque"
1667:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1668:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1669:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1670:                     loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
1671:                     loc_oBusca.mAddColuna("descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
1672:                     loc_oBusca.Show()
1673:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrEstoque")
1674:                         SELECT cursor_4c_BuscaGrEstoque

*-- Linhas 1850 a 1859:
1850:                 IF VARTYPE(loc_oBusca) = "O"
1851:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstoque"
1852:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1853:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1854:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1855:                     loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
1856:                     loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
1857:                     loc_oBusca.Show()
1858:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstoque")
1859:                         SELECT cursor_4c_BuscaEstoque

*-- Linhas 2017 a 2026:
2017:                 IF VARTYPE(loc_oBusca) = "O"
2018:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaGrupo"
2019:                     loc_oBusca.this_cTitulo        = loc_cTitulo
2020:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
2021:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
2022:                     loc_oBusca.mAddColuna("cgrus", "", "C" + CHR(243) + "digo")
2023:                     loc_oBusca.mAddColuna("dgrus", "", "Descri" + CHR(231) + CHR(227) + "o")
2024:                     loc_oBusca.Show()
2025:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrupo")
2026:                         SELECT cursor_4c_BuscaGrupo

*-- Linhas 2212 a 2221:
2212:                 IF VARTYPE(loc_oBusca) = "O"
2213:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaForn"
2214:                     loc_oBusca.this_cTitulo        = loc_cTitulo
2215:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
2216:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
2217:                     loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
2218:                     loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
2219:                     loc_oBusca.Show()
2220:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaForn")
2221:                         SELECT cursor_4c_BuscaForn


### BO (C:\4c\projeto\app\classes\SIGREMGRBO.prg):
*==============================================================================
* SIGREMGRBO.PRG
* Business Object para o Relatorio de Movimentacao por Grupo
* Herda de RelatorioBase
*
* Tabelas consultadas (fases seguintes): SigMvHst (movimentacao), SigCdPro
*   (produtos), SigCdEmp (empresa logada), SigCdPam (parametro geral - grupo
*   padrao de acesso a fornecedor), SigCdMoe (moedas), SigCdGrp (grupos)
* Cursor final consumido pelo FRX legado (SigReMgr.frx): "Tempo"
*==============================================================================

DEFINE CLASS SIGREMGRBO AS RelatorioBase

    *-- Filtro: Grupo de Estoque (rotulo da tela) - mapeia para SigMvHst.Estos
    this_cGrupoEstoque         = ""
    this_cGrupoEstoqueDesc     = ""

    *-- Filtro: Conta de Estoque (rotulo da tela) - mapeia para SigMvHst.Grupos
    this_cContaEstoque         = ""
    this_cContaEstoqueDesc     = ""

    *-- Filtro: Empresa (SigCdEmp.Cemps / Razas)
    this_cCdEmpresa            = ""
    this_cDsEmpresa            = ""

    *-- Filtro: Moeda (SigCdMoe.Cmoes / Dmoes)
    this_cCdMoeda              = ""
    this_cDsMoeda              = ""

    *-- Filtro: Periodo de movimentacao (SigMvHst.Datas)
    this_dDtInicial            = {}
    this_dDtFinal              = {}

    *-- Filtro: Grupo de Produto (SigCdPro.Cgrus / SigCdGrp.Dgrus)
    this_cGrupoProduto         = ""
    this_cGrupoProdutoDesc     = ""

    *-- Filtro: Tipo de Valor (OptionGroup fwoption1 - 1=Custo, 2=Venda, 3=Valor Medio)
    this_nTipoValor            = 1

    *-- Filtro: Fornecedor (SigCdCli.Iclis / Rclis, validado contra o grupo de
    *   acesso padrao em SigCdPam.Grpadfors)
    this_cFornecedor           = ""
    this_cDesFornecedor        = ""

    *-- Auxiliares equivalentes ao CrSigCdEmp/CrSigCdPam do Init legado
    *   (carregados em PrepararDados, nao aqui no Init, para o BO poder ser
    *   instanciado sem conexao ativa - ver ValidarUIFidelity/gb_4c_ModoTeste)
    this_cNomeEmpresaLogada    = ""
    this_cGrupoFornecedorPadrao = ""
    this_lAuxiliaresCarregados = .F.

    *-- Textos de cabecalho do relatorio (equivalentes a lcTit1/lcTit2/lcPeri
    *   do legado - a propria Tempo carrega esses textos em cada linha)
    this_cTitulo1              = ""
    this_cTitulo2              = ""
    this_cPeriodoTexto         = ""

    *-- Cursor de dados consumido pelo FRX (equivalente ao cursor Tempo legado)
    this_cCursorDados          = "Tempo"

    *-- Configuracao do relatorio
    this_cFRXPath              = ""
    this_cTituloRel             = ""

    *--------------------------------------------------------------------------
    * Init - Define caminho do FRX e titulo do relatorio.
    *   Nao executa SQL aqui (equivalente ao Init legado que carregava
    *   CrSigCdEmp/CrSigCdPam) para permitir instanciar o BO sem conexao ativa
    *   (ValidarUIFidelity/gb_4c_ModoTeste); essas cargas ficam em
    *   PrepararDados (fase seguinte).
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            IF DODEFAULT()
                IF TYPE("gc_4c_CaminhoReports") = "U"
                    gc_4c_CaminhoReports = ""
                ENDIF
                THIS.this_cFRXPath   = gc_4c_CaminhoReports + "SigReMgr.frx"
                THIS.this_cTituloRel = "Relat" + CHR(243) + "rio de Movimenta" + ;
                                       CHR(231) + CHR(227) + "o por Grupo"
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarAuxiliares - Equivalente ao CrSigCdEmp/CrSigCdPam do Init legado
    *   (nome da empresa logada - SigCdEmp.razas onde cemps = empresa logada -
    *   e grupo padrao de acesso a fornecedor - SigCdPam.grpadfors). PUBLICO
    *   (nao PROTECTED) porque o Form precisa do grupo padrao ANTES de
    *   PrepararDados rodar: a validacao do campo Fornecedor dispara ao
    *   digitar/sair do campo, nao so ao clicar Visualizar/Imprimir.
    *   Idempotente - so consulta o banco na primeira chamada.
    *--------------------------------------------------------------------------
    FUNCTION CarregarAuxiliares()
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_oErro

        IF THIS.this_lAuxiliaresCarregados
            RETURN .T.
        ENDIF

        loc_lSucesso = .F.
        TRY
            IF USED("cursor_4c_SigremgrEmp")
                USE IN cursor_4c_SigremgrEmp
            ENDIF
            loc_cSQL = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
                EscaparSQL(PADR(ALLTRIM(go_4c_Sistema.cCodEmpresa), 3))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrEmp")

            IF loc_nResultado < 1
                MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o")
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (SigCdEmp)"
            ELSE
                SELECT cursor_4c_SigremgrEmp
                GO TOP
                THIS.this_cNomeEmpresaLogada = IIF(!EOF() AND !EMPTY(razas), ALLTRIM(razas), "")
                USE IN cursor_4c_SigremgrEmp

                IF USED("cursor_4c_SigremgrPam")
                    USE IN cursor_4c_SigremgrPam
                ENDIF
                loc_cSQL = "SELECT grpadfors FROM SigCdPam"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrPam")

                IF loc_nResultado < 1
                    MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o")
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (SigCdPam)"
                ELSE
                    SELECT cursor_4c_SigremgrPam
                    GO TOP
                    THIS.this_cGrupoFornecedorPadrao = IIF(!EOF(), ALLTRIM(grpadfors), "")
                    USE IN cursor_4c_SigremgrPam

                    THIS.this_lAuxiliaresCarregados = .T.
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "CarregarAuxiliares")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * PrepararDados - Equivalente ao PROCEDURE processamento do legado.
    *   Monta o cursor "Tempo" (mesmo nome do legado - este.this_cCursorDados -
    *   consumido diretamente pelo SigReMgr.frx) com entradas/saidas de
    *   SigMvHst por produto, no periodo informado, e recalcula saldo anterior
    *   e saldo atual por produto. Sem TRY/CATCH (regra #1 - erros de SQL sao
    *   verificados pelo retorno do SQLEXEC, nao por excecao).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION PrepararDados()
        LOCAL loc_lSucesso, loc_dDatIni, loc_dDatFin, loc_tDatIniIni, loc_tDatFinFim, loc_tDatAtuFim
        LOCAL loc_cGrEsto, loc_cGrCont, loc_cGrProd, loc_cMoed, loc_cEmpr, loc_cForn, loc_nTipVal
        LOCAL loc_cNEmp, loc_cTit1, loc_cTit2, loc_cPeri
        LOCAL loc_cEmpIni, loc_cEmpFim, loc_cGruIni, loc_cGruFim, loc_cEstIni, loc_cEstFim
        LOCAL loc_cChaveIni, loc_cChaveFim, loc_cSQL, loc_nResultado, loc_oBarra
        LOCAL loc_cEmps, loc_cGrupos, loc_cEstos, loc_cCpros, loc_cMoedaLnh
        LOCAL loc_nUnitario, loc_nSalAnt, loc_nSalAtu, loc_nCotE, loc_nCotC

        THIS.this_cMensagemErro = ""

        IF !THIS.CarregarAuxiliares()
            RETURN .F.
        ENDIF
        loc_cNEmp = THIS.this_cNomeEmpresaLogada

        *-- Filtros informados na tela
        loc_dDatIni = THIS.this_dDtInicial
        loc_dDatFin = THIS.this_dDtFinal
        loc_cGrEsto = ALLTRIM(THIS.this_cGrupoEstoque)        && SigMvHst.Estos
        loc_cGrCont = ALLTRIM(THIS.this_cContaEstoque)        && SigMvHst.Grupos
        loc_cGrProd = ALLTRIM(THIS.this_cGrupoProduto)        && SigCdPro.Cgrus
        loc_cMoed   = ALLTRIM(THIS.this_cCdMoeda)
        loc_cEmpr   = ALLTRIM(THIS.this_cCdEmpresa)
        loc_cForn   = ALLTRIM(THIS.this_cFornecedor)
        loc_nTipVal = THIS.this_nTipoValor

        *-- Periodo - equivalente aos literais {^...} do legado (Max com
        *-- 01/01/1900 quando a data nao foi informada): inicio do dia
        *-- inicial, fim do dia final e fim do dia SEGUINTE ao final (usado
        *-- so na 2a consulta de saldo, a "atual")
        loc_dDatIni = MAX(loc_dDatIni, CTOD("01/01/1900"))
        loc_dDatFin = MAX(loc_dDatFin, CTOD("01/01/1900"))
        loc_tDatIniIni = DATETIME(YEAR(loc_dDatIni), MONTH(loc_dDatIni), DAY(loc_dDatIni), 0, 0, 0)
        loc_tDatFinFim = DATETIME(YEAR(loc_dDatFin), MONTH(loc_dDatFin), DAY(loc_dDatFin), 23, 59, 59)
        loc_tDatAtuFim = DATETIME(YEAR(loc_dDatFin + 1), MONTH(loc_dDatFin + 1), DAY(loc_dDatFin + 1), 23, 59, 59)

        *-- Textos de cabecalho do relatorio (Tempo.titulo1/titulo2/periodo)
        loc_cTit1 = "Movimenta" + CHR(231) + CHR(227) + "o por Grupo"
        loc_cTit2 = IIF(EMPTY(loc_cEmpr), "", ALLTRIM(loc_cEmpr) + " - " + ALLTRIM(loc_cNEmp))
        IF EMPTY(loc_cTit2)
            loc_cTit2 = loc_cTit2 + IIF(EMPTY(loc_cMoed), "", ALLTRIM(loc_cMoed) + " - " + ALLTRIM(THIS.this_cDsMoeda))
        ELSE
            loc_cTit2 = loc_cTit2 + IIF(EMPTY(loc_cMoed), "", " - " + ALLTRIM(loc_cMoed) + " - " + ALLTRIM(THIS.this_cDsMoeda))
        ENDIF
        loc_cTit2 = loc_cTit2 + ;
            IIF(EMPTY(loc_cGrEsto), "", CHR(13) + ALLTRIM(loc_cGrEsto) + " - " + ALLTRIM(THIS.this_cGrupoEstoqueDesc)) + ;
            IIF(EMPTY(loc_cGrCont), "", CHR(13) + ALLTRIM(loc_cGrCont) + " - " + ALLTRIM(THIS.this_cContaEstoqueDesc)) + ;
            IIF(EMPTY(loc_cGrProd), "", CHR(13) + ALLTRIM(loc_cGrProd) + " - " + ALLTRIM(THIS.this_cGrupoProdutoDesc)) + ;
            CHR(13) + IIF(loc_nTipVal = 1, "Pre" + CHR(231) + "o de Custo", ;
                IIF(loc_nTipVal = 2, "Pre" + CHR(231) + "o de Venda", "Pre" + CHR(231) + "o M" + CHR(233) + "dio")) + ;
            CHR(13) + IIF(EMPTY(loc_cForn), "", ALLTRIM(loc_cForn) + " - " + ALLTRIM(THIS.this_cDesFornecedor))
        loc_cPeri = "Per" + CHR(237) + "odo : " + DTOC(loc_dDatIni) + " " + CHR(224) + " " + DTOC(loc_dDatFin)

        THIS.this_cTitulo1      = loc_cTit1
        THIS.this_cTitulo2      = loc_cTit2
        THIS.this_cPeriodoTexto = loc_cPeri

        *-- Faixa de Empresa+Conta(Grupos)+Estoque (SigMvHst.EmpGruEsts char(23)
        *-- = Emps(3)+Grupos(10)+Estos(10)) - filtro vazio abre a faixa inteira.
        *-- PADR explicito (regra #42 - chave posicional): o TextBox do filtro
        *-- nao chega com padding fixo como no legado
        loc_cEmpIni = IIF(!EMPTY(loc_cEmpr), PADR(loc_cEmpr, 3), SPACE(3))
        loc_cEmpFim = IIF(!EMPTY(loc_cEmpr), PADR(loc_cEmpr, 3), REPLICATE(CHR(254), 3))
        loc_cGruIni = IIF(!EMPTY(loc_cGrCont), PADR(loc_cGrCont, 10), SPACE(10))
        loc_cGruFim = IIF(!EMPTY(loc_cGrCont), PADR(loc_cGrCont, 10), REPLICATE(CHR(254), 10))
        loc_cEstIni = IIF(!EMPTY(loc_cGrEsto), PADR(loc_cGrEsto, 10), SPACE(10))
        loc_cEstFim = IIF(!EMPTY(loc_cGrEsto), PADR(loc_cGrEsto, 10), REPLICATE(CHR(254), 10))
        loc_cChaveIni = loc_cEmpIni + loc_cGruIni + loc_cEstIni
        loc_cChaveFim = loc_cEmpFim + loc_cGruFim + loc_cEstFim

        WAIT WINDOW "Aguarde! Selecionando as movimenta" + CHR(231) + CHR(245) + "es..." NOWAIT

        *-- Movimentacoes do periodo (SigMvHst) - equivalente ao TmpHis legado
        IF USED("cursor_4c_SigremgrHis")
            USE IN cursor_4c_SigremgrHis
        ENDIF
        loc_cSQL = "SELECT emps, grupos, estos, cpros, opers, qtds, moedmeds, moedas," + ;
            " unitmeds, datas, sqtds FROM SigMvHst" + ;
            " WHERE cpros BETWEEN " + EscaparSQL(SPACE(14)) + " AND " + EscaparSQL(REPLICATE(CHR(254), 14)) + ;
            " AND empgruests BETWEEN " + EscaparSQL(loc_cChaveIni) + " AND " + EscaparSQL(loc_cChaveFim) + ;
            " AND datas BETWEEN " + FormatarDataSQL(loc_tDatIniIni) + " AND " + FormatarDataSQL(loc_tDatFinFim)
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrHis")
        WAIT CLEAR
        IF loc_nResultado < 1
            THIS.this_cMensagemErro = "Erro ao selecionar as movimenta" + CHR(231) + CHR(245) + "es."
            RETURN .F.
        ENDIF
        SELECT cursor_4c_SigremgrHis
        INDEX ON cpros TAG cpros

        WAIT WINDOW "Aguarde! Selecionando os produtos..." NOWAIT

        *-- Produtos da faixa/grupo/fornecedor informados - equivalente ao
        *-- TmpPro legado
        IF USED("cursor_4c_SigremgrPro")
            USE IN cursor_4c_SigremgrPro
        ENDIF
        loc_cSQL = "SELECT cpros, dpros, cgrus, pcuss, pvens FROM SigCdPro" + ;
            " WHERE cpros BETWEEN " + EscaparSQL(SPACE(14)) + " AND " + EscaparSQL(REPLICATE(CHR(254), 14))
        IF !EMPTY(loc_cGrProd)
            loc_cSQL = loc_cSQL + " AND cgrus = " + EscaparSQL(loc_cGrProd)
        ENDIF
        IF !EMPTY(loc_cForn)
            loc_cSQL = loc_cSQL + " AND ifors = " + EscaparSQL(loc_cForn)
        ENDIF
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrPro")
        WAIT CLEAR
        IF loc_nResultado < 1
            THIS.this_cMensagemErro = "Erro ao selecionar os produtos."
            RETURN .F.
        ENDIF
        SELECT cursor_4c_SigremgrPro
        INDEX ON cpros TAG cpros

        WAIT WINDOW "Aguarde! Processando registros..." NOWAIT

        *-- Totaliza entrada/saida por Empresa+Conta+Estoque+GrupoProduto+
        *-- Produto (equivalente ao TempHis legado)
        IF USED("cursor_4c_SigremgrAgr")
            USE IN cursor_4c_SigremgrAgr
        ENDIF
        SELECT a.emps, a.grupos, a.estos, b.cgrus, a.cpros, ;
                MAX(b.dpros) AS dpros, SUM(IIF(a.opers = "E", a.qtds, 0)) AS entrada, ;
                SUM(IIF(a.opers = "E", 0, a.qtds)) AS saida, ;
                MAX(IIF(m.loc_nTipVal = 3, a.moedmeds, a.moedas)) AS moedas, ;
                MAX(IIF(m.loc_nTipVal = 1, b.pcuss, IIF(m.loc_nTipVal = 2, b.pvens, a.unitmeds))) AS unitario, ;
                000000000.000 AS salantes, 000000000.000 AS salatus, SPACE(40) AS nomeemp, ;
                SPACE(40) AS periodo, SPACE(132) AS titulo1, SPACE(132) AS titulo2 ;
            FROM cursor_4c_SigremgrHis a, cursor_4c_SigremgrPro b ;
            WHERE a.cpros = b.cpros ;
            GROUP BY 1, 2, 3, 4, 5 ;
            ORDER BY 1, 2, 3, 4, 5 ;
            INTO CURSOR cursor_4c_SigremgrAgr

        *-- Cursor final por Produto (um registro por cpros) - mesmo nome do
        *-- legado ("Tempo" = THIS.this_cCursorDados), consumido pelo FRX
        IF USED("Tempo")
            USE IN Tempo
        ENDIF
        SELECT cpros, MAX(emps) AS emps, MAX(grupos) AS grupos, MAX(estos) AS estos, MAX(cgrus) AS cgrus, ;
                MAX(dpros) AS dpros, SPACE(40) AS rclis, SUM(entrada) AS entrada, SUM(saida) AS saida, ;
                MAX(moedas) AS moedas, MAX(unitario) AS unitario, MAX(salantes) AS salantes, MAX(salatus) AS salatus, ;
                MAX(nomeemp) AS nomeemp, MAX(periodo) AS periodo, MAX(titulo1) AS titulo1, MAX(titulo2) AS titulo2 ;
            FROM cursor_4c_SigremgrAgr ;
            GROUP BY cpros ;
            ORDER BY 1, 2, 3, 4, 5 ;
            INTO CURSOR Tempo READWRITE

        SELECT Tempo
        INDEX ON emps + grupos + estos + cgrus + cpros TAG cods
        GO TOP

        *-- Recalcula saldo anterior/atual por produto - o sistema novo eh
        *-- SEMPRE SQL Server (gnConnHandle); o ramo "foxpro" (tabela DBF
        *-- local) do legado nao se aplica e foi omitido
        loc_oBarra = CREATEOBJECT("fwprogressbar", "Aguarde! Recalculando Saldos...", RECCOUNT("Tempo"))
        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Show()
        ENDIF

        SELECT Tempo
        SCAN
            loc_cEmps     = Tempo.emps
            loc_cGrupos   = Tempo.grupos
            loc_cEstos    = Tempo.estos
            loc_cCpros    = Tempo.cpros
            loc_cMoedaLnh = Tempo.moedas
            loc_nUnitario = Tempo.unitario
            loc_nSalAnt   = 0
            loc_nSalAtu   = 0

            IF VARTYPE(loc_oBarra) = "O"
                loc_oBarra.SubTitulo.Caption = ALLTRIM(loc_cCpros) + " : " + ALLTRIM(Tempo.dpros)
                loc_oBarra.Update(.T.)
            ENDIF

            *-- Saldo ANTERIOR - ultimo registro com Datas < inicio do periodo
            IF USED("cursor_4c_SigremgrHisAnt")
                USE IN cursor_4c_SigremgrHisAnt
            ENDIF
            loc_cSQL = "SELECT TOP 1 empgruests, cpros, cidchaves, sqtds FROM SigMvHst" + ;
                " WHERE empgruests = " + EscaparSQL(PADR(loc_cEmps, 3) + PADR(loc_cGrupos, 10) + PADR(loc_cEstos, 10)) + ;
                " AND cpros = " + EscaparSQL(loc_cCpros) + ;
                " AND datas < " + FormatarDataSQL(loc_tDatIniIni) + ;
                " ORDER BY empgruests ASC, cpros ASC, cidchaves DESC"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrHisAnt")
            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "Erro ao calcular o saldo anterior."
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                SELECT Tempo
                RETURN .F.
            ENDIF
            SELECT cursor_4c_SigremgrHisAnt
            GO TOP
            IF !EOF()
                loc_nSalAnt = sqtds
            ENDIF

            *-- Saldo ATUAL - ultimo registro com Datas < fim do dia SEGUINTE
            *-- ao final do periodo
            IF USED("cursor_4c_SigremgrHisAtu")
                USE IN cursor_4c_SigremgrHisAtu
            ENDIF
            loc_cSQL = "SELECT TOP 1 empgruests, cpros, cidchaves, sqtds FROM SigMvHst" + ;
                " WHERE empgruests = " + EscaparSQL(PADR(loc_cEmps, 3) + PADR(loc_cGrupos, 10) + PADR(loc_cEstos, 10)) + ;
                " AND cpros = " + EscaparSQL(loc_cCpros) + ;
                " AND datas < " + FormatarDataSQL(loc_tDatAtuFim) + ;
                " ORDER BY empgruests ASC, cpros ASC, cidchaves DESC"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrHisAtu")
            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "Erro ao calcular o saldo atual."
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                SELECT Tempo
                RETURN .F.
            ENDIF
            SELECT cursor_4c_SigremgrHisAtu
            GO TOP
            IF !EOF()
                loc_nSalAtu = sqtds
            ENDIF

            *-- Conversao de moeda: cotacao de hoje da moeda da linha sobre a
            *-- cotacao, na data final do periodo, da moeda escolhida no filtro
            loc_nCotE = THIS.CarregarCambio(loc_cMoedaLnh, DATE())
            loc_nCotC = THIS.CarregarCambio(loc_cMoed, loc_dDatFin)
            loc_nUnitario = ROUND(loc_nUnitario * loc_nCotE / loc_nCotC, 2)

            SELECT Tempo
            REPLACE salantes WITH loc_nSalAnt, ;
                    salatus  WITH loc_nSalAtu, ;
                    unitario WITH loc_nUnitario, ;
                    nomeemp  WITH loc_cNEmp, ;
                    periodo  WITH loc_cPeri, ;
                    titulo1  WITH loc_cTit1, ;
                    titulo2  WITH loc_cTit2
        ENDSCAN

        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Complete(.T.)
            loc_oBarra.Release()
        ENDIF

        SELECT Tempo
        GO TOP

        *-- Cursor-empty guard (Pattern #167) - sem isto, loc_lSucesso=.T. com
        *-- Tempo vazio faria o REPORT FORM renderizar preview em branco, sem
        *-- mensagem nenhuma para o usuario
        IF RECCOUNT("Tempo") = 0
            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
            loc_lSucesso = .F.
        ELSE
            loc_lSucesso = .T.
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * CarregarCambio - Retorna a cotacao da moeda na data informada.
    *   Equivalente a fBuscarCotacao(moeda, data, poDataMgr) do legado (nao
    *   portado). Usa cursores SigCdCot/SigCdMoe carregados sob demanda, no
    *   mesmo padrao do sigrem3sBO.CarregarCambio.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarCambio(par_cMoeda, par_dData)
        LOCAL loc_nCotacao, loc_cMoeda, loc_dData, loc_cSQL, loc_nResultado, loc_oErro
        loc_nCotacao = 0
        loc_cMoeda   = ALLTRIM(par_cMoeda)
        loc_dData    = IIF(EMPTY(par_dData), DATE(), par_dData)

        IF EMPTY(loc_cMoeda)
            RETURN 1
        ENDIF

        TRY
            IF !USED("cursor_4c_SigremgrMoe")
                loc_cSQL = "SELECT cmoes, cotas FROM SigCdMoe"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrMoe")
                IF loc_nResultado > 0
                    SELECT cursor_4c_SigremgrMoe
                    INDEX ON cmoes TAG cmoes
                ENDIF
            ENDIF

            IF !USED("cursor_4c_SigremgrCot")
                loc_cSQL = "SELECT cmoes, datas, valos FROM SigCdCot"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrCot")
                IF loc_nResultado > 0
                    SELECT cursor_4c_SigremgrCot
                    INDEX ON cmoes + DTOS(datas) TAG cmoedata
                ENDIF
            ENDIF

            IF USED("cursor_4c_SigremgrMoe")
                SELECT cursor_4c_SigremgrMoe
                SET ORDER TO cmoes
                IF SEEK(loc_cMoeda) AND cotas <> 0
                    IF USED("cursor_4c_SigremgrCot")
                        SELECT cursor_4c_SigremgrCot
                        SET ORDER TO cmoedata DESCENDING
                        SET NEAR ON
                        SEEK loc_cMoeda + DTOS(loc_dData)
                        SET NEAR OFF
                        IF !EOF() AND ALLTRIM(cmoes) = loc_cMoeda
                            loc_nCotacao = valos
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            SET NEAR OFF
        ENDTRY

        RETURN IIF(loc_nCotacao = 0, 1, loc_nCotacao)
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela
    *--------------------------------------------------------------------------
    FUNCTION Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    IF FILE(THIS.this_cFRXPath)
                        SELECT (THIS.this_cCursorDados)
                        GO TOP
                        THIS.ReportFormIsolado(THIS.this_cFRXPath, "PREVIEW")
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado: " + THIS.this_cFRXPath
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio com dialogo de selecao de impressora
    *--------------------------------------------------------------------------
    FUNCTION Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    IF FILE(THIS.this_cFRXPath)
                        SELECT (THIS.this_cCursorDados)
                        GO TOP
                        THIS.ReportFormIsolado(THIS.this_cFRXPath, "PRINTER_PROMPT")
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado: " + THIS.this_cFRXPath
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio para arquivo ASCII (.xls)
    *--------------------------------------------------------------------------
    FUNCTION GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    IF FILE(THIS.this_cFRXPath)
                        SELECT (THIS.this_cCursorDados)
                        GO TOP
                        loc_cArquivo = SYS(5) + CURDIR() + "SigReMgr_" + ;
                            STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                        THIS.ReportFormIsolado(THIS.this_cFRXPath, "ASCII", loc_cArquivo)
                        IF FILE(loc_cArquivo)
                            MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                        ENDIF
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado: " + THIS.this_cFRXPath
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a mensagem do ultimo erro ocorrido
    *--------------------------------------------------------------------------
    FUNCTION ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDFUNC

    *--------------------------------------------------------------------------
    * Destroy - Fecha todos os cursores abertos pelo relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_aCursores, loc_nI
        loc_aCursores = "cursor_4c_SigremgrEmp,cursor_4c_SigremgrPam,cursor_4c_SigremgrHis," + ;
            "cursor_4c_SigremgrPro,cursor_4c_SigremgrAgr,Tempo,cursor_4c_SigremgrHisAnt," + ;
            "cursor_4c_SigremgrHisAtu,cursor_4c_SigremgrMoe,cursor_4c_SigremgrCot"
        FOR loc_nI = 1 TO GETWORDCOUNT(loc_aCursores, ",")
            IF USED(GETWORDNUM(loc_aCursores, loc_nI, ","))
                USE IN (GETWORDNUM(loc_aCursores, loc_nI, ","))
            ENDIF
        ENDFOR
        DODEFAULT()
    ENDPROC


    *--------------------------------------------------------------------------
    * Visualizar - Exibe relatorio em preview na tela (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        PREVIEW NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime relatorio com dialogo de impressora (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO PRINTER PROMPT NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta relatorio para arquivo ASCII (Excel) (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "SIGREMGR_" + ;
                                   STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO FILE (loc_cArquivo) NOCONSOLE ASCII
                    IF FILE(loc_cArquivo)
                        MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                    ENDIF
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

