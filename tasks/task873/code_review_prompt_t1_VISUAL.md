# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (6)
- [LAYOUT-POSITION] Controle 'lbl_periodo' (parent: SIGREMEF): Top original=124 vs migrado 'lbl_4c_Lbl_periodo' Top=39 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'lbl_periodo_a' (parent: SIGREMEF): Top original=126 vs migrado 'lbl_4c_Lbl_periodo_a' Top=41 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opcao_Operacao' (parent: SIGREMEF): Top original=227 vs migrado 'obj_4c_Opcao_Operacao' Top=5 (diff=222px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opcao_Operacao' (parent: SIGREMEF): Left original=277 vs migrado 'obj_4c_Opcao_Operacao' Left=5 (diff=272px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opcao_Saldo' (parent: SIGREMEF): Top original=247 vs migrado 'obj_4c_Opcao_Saldo' Top=5 (diff=242px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Opcao_Saldo' (parent: SIGREMEF): Left original=277 vs migrado 'obj_4c_Opcao_Saldo' Left=5 (diff=272px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\relatorios\Formsigremef.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (2129 linhas total):

*-- Linhas 14 a 22:
14: * FASE 4/8 - Form - Campos de Filtro (Page1)
15: *   * ConfigurarPaginaLista() - campos de filtro transcritos do SCX legado
16: *     (Empresa, Periodo, Grupo/Conta do Estoque, Fornecedor, Operacao, Saldo).
17: *     Top de cada controle = Top original - 85 (PageFrame.Top=85).
18: *   * AlternarPagina()         - funil de navegacao entre as Pages
19: *     (PageCount = 1: o legado tem uma unica superficie de filtros)
20: *   * TabIndex de todos os 21 controles transcrito do SCX legado
21: *     (ordem de tabulacao identica ao original - PILAR 1)
22: *

*-- Linhas 139 a 147:
139:         loc_lSucesso   = .F.
140:         loc_lContinuar = .T.
141:         TRY
142:             THIS.Caption = "Rel. de Movimenta" + CHR(231) + CHR(227) + "o de " + ;
143:                            "Estoque p/ Fornecedor"
144: 
145:             IF TYPE("gc_4c_CaminhoIcones") = "U"
146:                 gc_4c_CaminhoIcones = ""
147:             ENDIF

*-- Linhas 193 a 202:
193:                 *-- Fornecedor) e dependencia Opcao_Operacao -> Opcao_Saldo
194:                 THIS.ConfigurarEventos()
195: 
196:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
197:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
198: 
199:                 *-- Estado derivado da tela, no FUNIL (Fase 8): o When das 4
200:                 *-- descricoes (so aceitam digitacao com o codigo vazio), a
201:                 *-- dependencia Operacao -> Saldo e os botoes do relatorio.
202:                 THIS.AtualizarEstadoDescricoes()

*-- Linhas 230 a 271:
230:     PROTECTED PROCEDURE ConfigurarCabecalho()
231:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
232:         WITH THIS.cnt_4c_Cabecalho
233:             .Top         = 0
234:             .Left        = 0
235:             .Width       = THIS.Width
236:             .Height      = 80
237:             .BackStyle   = 1
238:             .BackColor   = RGB(100, 100, 100)
239:             .BorderWidth = 0
240:             .Visible     = .T.
241: 
242:             *-- Sombra deslocada 2px para efeito 3D do texto branco
243:             .AddObject("lbl_4c_Sombra", "Label")
244:             WITH .lbl_4c_Sombra
245:                 .Top       = 22
246:                 .Left      = 22
247:                 .Width     = THIS.Width
248:                 .Height    = 30
249:                 .Caption   = "Rel. de Movimenta" + CHR(231) + CHR(227) + "o de " + ;
250:                              "Estoque p/ Fornecedor"
251:                 .FontName  = "Tahoma"
252:                 .FontSize  = 14
253:                 .FontBold  = .T.
254:                 .ForeColor = RGB(0, 0, 0)
255:                 .BackStyle = 0
256:                 .Visible   = .T.
257:             ENDWITH
258: 
259:             *-- Titulo em branco (sobre a sombra)
260:             .AddObject("lbl_4c_Titulo", "Label")
261:             WITH .lbl_4c_Titulo
262:                 .Top       = 20
263:                 .Left      = 20
264:                 .Width     = THIS.Width
265:                 .Height    = 30
266:                 .Caption   = "Rel. de Movimenta" + CHR(231) + CHR(227) + "o de " + ;
267:                              "Estoque p/ Fornecedor"
268:                 .FontName  = "Tahoma"
269:                 .FontSize  = 14
270:                 .FontBold  = .T.
271:                 .ForeColor = RGB(255, 255, 255)

*-- Linhas 284 a 310:
284:     PROTECTED PROCEDURE ConfigurarBotoes()
285:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
286:         WITH THIS.cmg_4c_Botoes
287:             .Top           = 0
288:             .Left          = 529
289:             .Width         = 273
290:             .Height        = 80
291:             .ButtonCount   = 4
292:             .BackStyle     = 0
293:             .BorderStyle   = 0
294:             .BorderColor   = RGB(136, 189, 188)
295:             .SpecialEffect = 1
296:             .Themes        = .F.
297:             .Visible       = .T.
298: 
299:             *-- Visualizar (preview em tela)
300:             WITH .Buttons(1)
301:                 .Top             = 5
302:                 .Left            = 5
303:                 .Width           = 65
304:                 .Height          = 70
305:                 .Caption         = "Visualizar"
306:                 .FontName        = "Comic Sans MS"
307:                 .FontSize        = 8
308:                 .FontBold        = .T.
309:                 .FontItalic      = .T.
310:                 .BackColor       = RGB(255, 255, 255)

*-- Linhas 320 a 332:
320: 
321:             *-- Imprimir (impressora com dialogo)
322:             WITH .Buttons(2)
323:                 .Top             = 5
324:                 .Left            = 71
325:                 .Width           = 65
326:                 .Height          = 70
327:                 .Caption         = "Imprimir"
328:                 .FontName        = "Comic Sans MS"
329:                 .FontBold        = .T.
330:                 .FontItalic      = .T.
331:                 .FontSize        = 8
332:                 .BackColor       = RGB(255, 255, 255)

*-- Linhas 342 a 354:
342: 
343:             *-- Arquivos Email (geracao de planilha - nome interno legado "DocExcel")
344:             WITH .Buttons(3)
345:                 .Top             = 5
346:                 .Left            = 137
347:                 .Width           = 65
348:                 .Height          = 70
349:                 .Caption         = "\<Arquivos Email"
350:                 .WordWrap        = .T.
351:                 .FontName        = "Comic Sans MS"
352:                 .FontBold        = .T.
353:                 .FontItalic      = .T.
354:                 .FontSize        = 8

*-- Linhas 365 a 377:
365: 
366:             *-- Encerrar (fechar form - Cancel=.T. dispara no ESC)
367:             WITH .Buttons(4)
368:                 .Top             = 5
369:                 .Left            = 203
370:                 .Width           = 65
371:                 .Height          = 70
372:                 .Caption         = "Encerrar"
373:                 .WordWrap        = .T.
374:                 .Cancel          = .T.
375:                 .FontName        = "Comic Sans MS"
376:                 .FontBold        = .T.
377:                 .FontItalic      = .T.

*-- Linhas 403 a 418:
403:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
404:         loc_oPgf.PageCount = 1
405: 
406:         loc_oPgf.Top    = 85
407:         loc_oPgf.Left   = -1
408:         loc_oPgf.Width  = THIS.Width + 2
409:         loc_oPgf.Height = THIS.Height - 85
410:         loc_oPgf.Tabs   = .F.
411: 
412:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
413:         loc_oPgf.Page1.Caption   = "Filtros"
414:         loc_oPgf.Page1.FontName  = "Tahoma"
415:         loc_oPgf.Page1.FontSize  = 8
416:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
417:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
418:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)

*-- Linhas 479 a 507:
479:         ENDIF
480: 
481:         *-- ===== EMPRESA (legado Say3 Top=99->14, Get_Empresa Top=96->11, Get_Dempresa Top=96->11) =====
482:         loc_oPagina.AddObject("lbl_4c_Label3", "Label")
483:         WITH loc_oPagina.lbl_4c_Label3
484:             .Top       = 14
485:             .Left      = 223
486:             .TabIndex  = 13
487:             .Width     = 50
488:             .Height    = 15
489:             .AutoSize  = .F.
490:             .Alignment = 0
491:             .Caption   = "Empresa :"
492:             .FontName  = "Tahoma"
493:             .FontSize  = 8
494:             .ForeColor = RGB(90, 90, 90)
495:             .BackStyle = 0
496:             .Visible   = .T.
497:         ENDWITH
498: 
499:         loc_oPagina.AddObject("txt_4c_Empresa", "TextBox")
500:         WITH loc_oPagina.txt_4c_Empresa
501:             .Top       = 11
502:             .Left      = 277
503:             .TabIndex  = 1
504:             .Width     = 33
505:             .Height    = 23
506:             .MaxLength = 3
507:             .Value     = IIF(TYPE("go_4c_Sistema") = "O", go_4c_Sistema.cCodEmpresa, "")

*-- Linhas 514 a 523:
514: 
515:         loc_oPagina.AddObject("txt_4c_Dempresa", "TextBox")
516:         WITH loc_oPagina.txt_4c_Dempresa
517:             .Top       = 11
518:             .Left      = 312
519:             .TabIndex  = 2
520:             .Width     = 284
521:             .Height    = 23
522:             .Value     = ""
523:             .FontName  = "Tahoma"

*-- Linhas 529 a 557:
529:         ENDWITH
530: 
531:         *-- ===== PERIODO (legado lbl_periodo Top=124->39, get_ldDtIni Top=121->36, get_ldDtFim Top=121->36) =====
532:         loc_oPagina.AddObject("lbl_4c_Lbl_periodo", "Label")
533:         WITH loc_oPagina.lbl_4c_Lbl_periodo
534:             .Top       = 39
535:             .Left      = 228
536:             .TabIndex  = 19
537:             .Width     = 45
538:             .Height    = 15
539:             .AutoSize  = .F.
540:             .Alignment = 0
541:             .Caption   = "Per" + CHR(237) + "odo :"
542:             .FontName  = "Tahoma"
543:             .FontSize  = 8
544:             .ForeColor = RGB(90, 90, 90)
545:             .BackStyle = 0
546:             .Visible   = .T.
547:         ENDWITH
548: 
549:         loc_oPagina.AddObject("txt_4c__ldDtIni", "TextBox")
550:         WITH loc_oPagina.txt_4c__ldDtIni
551:             .Top           = 36
552:             .Left          = 277
553:             .TabIndex      = 3
554:             .Width         = 80
555:             .Height        = 23
556:             .Value         = DATE()
557:             .InputMask     = "99/99/9999"

*-- Linhas 563 a 591:
563:             .Visible       = .T.
564:         ENDWITH
565: 
566:         loc_oPagina.AddObject("lbl_4c_Lbl_periodo_a", "Label")
567:         WITH loc_oPagina.lbl_4c_Lbl_periodo_a
568:             .Top       = 41
569:             .Left      = 361
570:             .TabIndex  = 21
571:             .Width     = 8
572:             .Height    = 15
573:             .AutoSize  = .F.
574:             .Alignment = 0
575:             .Caption   = CHR(224)
576:             .FontName  = "Tahoma"
577:             .FontSize  = 8
578:             .ForeColor = RGB(90, 90, 90)
579:             .BackStyle = 0
580:             .Visible   = .T.
581:         ENDWITH
582: 
583:         loc_oPagina.AddObject("txt_4c__ldDtFim", "TextBox")
584:         WITH loc_oPagina.txt_4c__ldDtFim
585:             .Top           = 36
586:             .Left          = 373
587:             .TabIndex      = 4
588:             .Width         = 80
589:             .Height        = 23
590:             .Value         = DATE()
591:             .InputMask     = "99/99/9999"

*-- Linhas 598 a 626:
598:         ENDWITH
599: 
600:         *-- ===== FORNECEDOR (legado Say4 Top=149->64, get_cd_Forn Top=146->61, get_ds_Forn Top=146->61) =====
601:         loc_oPagina.AddObject("lbl_4c_Label4", "Label")
602:         WITH loc_oPagina.lbl_4c_Label4
603:             .Top       = 64
604:             .Left      = 209
605:             .TabIndex  = 17
606:             .Width     = 64
607:             .Height    = 15
608:             .AutoSize  = .F.
609:             .Alignment = 0
610:             .Caption   = "Fornecedor :"
611:             .FontName  = "Tahoma"
612:             .FontSize  = 8
613:             .ForeColor = RGB(90, 90, 90)
614:             .BackStyle = 0
615:             .Visible   = .T.
616:         ENDWITH
617: 
618:         loc_oPagina.AddObject("txt_4c__cd_Forn", "TextBox")
619:         WITH loc_oPagina.txt_4c__cd_Forn
620:             .Top           = 61
621:             .Left          = 277
622:             .TabIndex      = 5
623:             .Width         = 80
624:             .Height        = 25
625:             .Value         = ""
626:             .MaxLength     = 10

*-- Linhas 638 a 647:
638: 
639:         loc_oPagina.AddObject("txt_4c__ds_Forn", "TextBox")
640:         WITH loc_oPagina.txt_4c__ds_Forn
641:             .Top           = 61
642:             .Left          = 359
643:             .TabIndex      = 6
644:             .Width         = 290
645:             .Height        = 25
646:             .Value         = ""
647:             .MaxLength     = 40

*-- Linhas 656 a 684:
656:         ENDWITH
657: 
658:         *-- ===== GRUPO DO ESTOQUE (legado Say2 Top=177->92, get_Cd_GrEstoque Top=173->88, get_Ds_GrEstoque Top=173->88) =====
659:         loc_oPagina.AddObject("lbl_4c_Label2", "Label")
660:         WITH loc_oPagina.lbl_4c_Label2
661:             .Top       = 92
662:             .Left      = 175
663:             .TabIndex  = 16
664:             .Width     = 98
665:             .Height    = 15
666:             .AutoSize  = .F.
667:             .Alignment = 0
668:             .Caption   = "Grupo  do Estoque :"
669:             .FontName  = "Tahoma"
670:             .FontSize  = 8
671:             .ForeColor = RGB(90, 90, 90)
672:             .BackStyle = 0
673:             .Visible   = .T.
674:         ENDWITH
675: 
676:         loc_oPagina.AddObject("txt_4c__Cd_GrEstoque", "TextBox")
677:         WITH loc_oPagina.txt_4c__Cd_GrEstoque
678:             .Top           = 88
679:             .Left          = 277
680:             .TabIndex      = 7
681:             .Width         = 80
682:             .Height        = 25
683:             .Value         = loc_cCdGrEstoque
684:             .MaxLength     = 10

*-- Linhas 693 a 702:
693: 
694:         loc_oPagina.AddObject("txt_4c__Ds_GrEstoque", "TextBox")
695:         WITH loc_oPagina.txt_4c__Ds_GrEstoque
696:             .Top           = 88
697:             .Left          = 359
698:             .TabIndex      = 8
699:             .Width         = 150
700:             .Height        = 25
701:             .Value         = loc_cDsGrEstoque
702:             .MaxLength     = 20

*-- Linhas 711 a 756:
711:         ENDWITH
712: 
713:         *-- ===== Espacador decorativo (legado Say1 " ", Top=162->77) =====
714:         loc_oPagina.AddObject("lbl_4c_Label1", "Label")
715:         WITH loc_oPagina.lbl_4c_Label1
716:             .Top       = 77
717:             .Left      = 139
718:             .TabIndex  = 15
719:             .Width     = 5
720:             .Height    = 15
721:             .AutoSize  = .F.
722:             .Alignment = 0
723:             .Caption   = " "
724:             .FontName  = "Tahoma"
725:             .FontSize  = 8
726:             .BackStyle = 0
727:             .Visible   = .T.
728:         ENDWITH
729: 
730:         *-- ===== CONTA DO ESTOQUE (legado Say7 Top=203->118, Get_Cd_Estoque Top=200->115, Get_Ds_Estoque Top=200->115) =====
731:         loc_oPagina.AddObject("lbl_4c_Label7", "Label")
732:         WITH loc_oPagina.lbl_4c_Label7
733:             .Top       = 118
734:             .Left      = 178
735:             .TabIndex  = 18
736:             .Width     = 95
737:             .Height    = 15
738:             .AutoSize  = .F.
739:             .Alignment = 0
740:             .Caption   = "Conta do Estoque :"
741:             .FontName  = "Tahoma"
742:             .FontSize  = 8
743:             .ForeColor = RGB(90, 90, 90)
744:             .BackStyle = 0
745:             .Visible   = .T.
746:         ENDWITH
747: 
748:         loc_oPagina.AddObject("txt_4c_Cd_Estoque", "TextBox")
749:         WITH loc_oPagina.txt_4c_Cd_Estoque
750:             .Top           = 115
751:             .Left          = 277
752:             .TabIndex      = 9
753:             .Width         = 80
754:             .Height        = 25
755:             .Value         = loc_cCdEstoque
756:             .MaxLength     = 10

*-- Linhas 768 a 777:
768: 
769:         loc_oPagina.AddObject("txt_4c_Ds_Estoque", "TextBox")
770:         WITH loc_oPagina.txt_4c_Ds_Estoque
771:             .Top           = 115
772:             .Left          = 359
773:             .TabIndex      = 10
774:             .Width         = 290
775:             .Height        = 25
776:             .Value         = loc_cDsEstoque
777:             .MaxLength     = 40

*-- Linhas 786 a 850:
786:         ENDWITH
787: 
788:         *-- ===== OPERACAO (legado Say5 "Opcao :" Top=231->146, Opcao_Operacao Top=227->142) =====
789:         loc_oPagina.AddObject("lbl_4c_Label5", "Label")
790:         WITH loc_oPagina.lbl_4c_Label5
791:             .Top       = 146
792:             .Left      = 233
793:             .TabIndex  = 14
794:             .Width     = 40
795:             .Height    = 15
796:             .AutoSize  = .F.
797:             .Alignment = 0
798:             .Caption   = "Op" + CHR(231) + CHR(227) + "o :"
799:             .FontName  = "Tahoma"
800:             .FontSize  = 8
801:             .ForeColor = RGB(90, 90, 90)
802:             .BackStyle = 0
803:             .Visible   = .T.
804:         ENDWITH
805: 
806:         loc_oPagina.AddObject("obj_4c_Opcao_Operacao", "OptionGroup")
807:         WITH loc_oPagina.obj_4c_Opcao_Operacao
808:             .Top         = 142
809:             .Left        = 277
810:             .TabIndex    = 11
811:             .Width       = 195
812:             .Height      = 28
813:             .ButtonCount = 3
814:             .BackStyle   = 0
815:             .BorderStyle = 0
816:             .Themes      = .F.
817:             .Value       = 1
818:             WITH .Buttons(1)
819:                 .Caption   = "Entrada"
820:                 .Top       = 5
821:                 .Left      = 5
822:                 .Width     = 65
823:                 .Height    = 17
824:                 .FontName  = "Comic Sans MS"
825:                 .FontSize  = 8
826:                 .BackStyle = 0
827:                 .ForeColor = RGB(90, 90, 90)
828:                 .Visible   = .T.
829:             ENDWITH
830:             WITH .Buttons(2)
831:                 .Caption   = "Sa" + CHR(237) + "da"
832:                 .Top       = 5
833:                 .Left      = 72
834:                 .Width     = 55
835:                 .Height    = 17
836:                 .FontName  = "Comic Sans MS"
837:                 .FontSize  = 8
838:                 .BackStyle = 0
839:                 .ForeColor = RGB(90, 90, 90)
840:                 .Visible   = .T.
841:             ENDWITH
842:             WITH .Buttons(3)
843:                 .Caption   = "Ambas"
844:                 .Top       = 6
845:                 .Left      = 129
846:                 .Width     = 61
847:                 .Height    = 17
848:                 .FontName  = "Comic Sans MS"
849:                 .FontSize  = 8
850:                 .BackStyle = 0

*-- Linhas 856 a 909:
856:         ENDWITH
857: 
858:         *-- ===== SALDO ANTERIOR (legado Say6 "Saldo :" Top=253->168, Opcao_Saldo Top=247->162) =====
859:         loc_oPagina.AddObject("lbl_4c_Label6", "Label")
860:         WITH loc_oPagina.lbl_4c_Label6
861:             .Top       = 168
862:             .Left      = 238
863:             .TabIndex  = 20
864:             .Width     = 35
865:             .Height    = 15
866:             .AutoSize  = .F.
867:             .Alignment = 0
868:             .Caption   = "Saldo :"
869:             .FontName  = "Tahoma"
870:             .FontSize  = 8
871:             .ForeColor = RGB(90, 90, 90)
872:             .BackStyle = 0
873:             .Visible   = .T.
874:         ENDWITH
875: 
876:         loc_oPagina.AddObject("obj_4c_Opcao_Saldo", "OptionGroup")
877:         WITH loc_oPagina.obj_4c_Opcao_Saldo
878:             .Top         = 162
879:             .Left        = 277
880:             .TabIndex    = 12
881:             .Width       = 118
882:             .Height      = 27
883:             .ButtonCount = 2
884:             .BackStyle   = 0
885:             .BorderStyle = 0
886:             .Themes      = .F.
887:             .Value       = 2
888:             .Enabled     = .F.
889:             WITH .Buttons(1)
890:                 .Caption   = "Sim"
891:                 .Top       = 5
892:                 .Left      = 5
893:                 .Width     = 41
894:                 .Height    = 17
895:                 .FontName  = "Comic Sans MS"
896:                 .FontSize  = 8
897:                 .BackStyle = 0
898:                 .ForeColor = RGB(90, 90, 90)
899:                 .Visible   = .T.
900:             ENDWITH
901:             WITH .Buttons(2)
902:                 .Caption   = "N" + CHR(227) + "o"
903:                 .Top       = 5
904:                 .Left      = 72
905:                 .Width     = 41
906:                 .Height    = 17
907:                 .FontName  = "Comic Sans MS"
908:                 .FontSize  = 8
909:                 .BackStyle = 0

*-- Linhas 1125 a 1134:
1125:                 IF VARTYPE(loc_oBusca) = "O"
1126:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEmpresa"
1127:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1128:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1129:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1130:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
1131:                     loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
1132:                     loc_oBusca.Show()
1133:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpresa")
1134:                         SELECT cursor_4c_BuscaEmpresa

*-- Linhas 1248 a 1257:
1248:                 IF VARTYPE(loc_oBusca) = "O"
1249:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaGrEstoque"
1250:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1251:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1252:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1253:                     loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
1254:                     loc_oBusca.mAddColuna("descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
1255:                     loc_oBusca.Show()
1256:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrEstoque")
1257:                         SELECT cursor_4c_BuscaGrEstoque

*-- Linhas 1381 a 1390:
1381:                 IF VARTYPE(loc_oBusca) = "O"
1382:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaCdEstoque"
1383:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1384:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1385:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1386:                     loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
1387:                     loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
1388:                     loc_oBusca.Show()
1389:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCdEstoque")
1390:                         SELECT cursor_4c_BuscaCdEstoque

*-- Linhas 1520 a 1529:
1520:                 IF VARTYPE(loc_oBusca) = "O"
1521:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaCdForn"
1522:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1523:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1524:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1525:                     loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
1526:                     loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
1527:                     loc_oBusca.Show()
1528:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCdForn")
1529:                         SELECT cursor_4c_BuscaCdForn

*-- Linhas 1923 a 1960:
1923:             loc_oPagina = THIS.pgf_4c_Paginas.Page1
1924:             WITH THIS.this_oRelatorio
1925:                 IF VARTYPE(loc_oPagina.txt_4c_Empresa) = "O"
1926:                     loc_oPagina.txt_4c_Empresa.Value = .this_cEmpresa
1927:                 ENDIF
1928:                 IF VARTYPE(loc_oPagina.txt_4c_Dempresa) = "O"
1929:                     loc_oPagina.txt_4c_Dempresa.Value = .this_cDescEmpresa
1930:                 ENDIF
1931:                 IF VARTYPE(loc_oPagina.txt_4c__ldDtIni) = "O"
1932:                     loc_oPagina.txt_4c__ldDtIni.Value = ;
1933:                         IIF(EMPTY(.this_dDtIni), DATE(), ConverterParaData(.this_dDtIni))
1934:                 ENDIF
1935:                 IF VARTYPE(loc_oPagina.txt_4c__ldDtFim) = "O"
1936:                     loc_oPagina.txt_4c__ldDtFim.Value = ;
1937:                         IIF(EMPTY(.this_dDtFim), DATE(), ConverterParaData(.this_dDtFim))
1938:                 ENDIF
1939:                 IF VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
1940:                     loc_oPagina.txt_4c__Cd_GrEstoque.Value = .this_cCdGrEstoque
1941:                 ENDIF
1942:                 IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O"
1943:                     loc_oPagina.txt_4c__Ds_GrEstoque.Value = .this_cDsGrEstoque
1944:                 ENDIF
1945:                 IF VARTYPE(loc_oPagina.txt_4c_Cd_Estoque) = "O"
1946:                     loc_oPagina.txt_4c_Cd_Estoque.Value = .this_cCdEstoque
1947:                 ENDIF
1948:                 IF VARTYPE(loc_oPagina.txt_4c_Ds_Estoque) = "O"
1949:                     loc_oPagina.txt_4c_Ds_Estoque.Value = .this_cDsEstoque
1950:                 ENDIF
1951:                 IF VARTYPE(loc_oPagina.txt_4c__cd_Forn) = "O"
1952:                     loc_oPagina.txt_4c__cd_Forn.Value = .this_cCdForn
1953:                 ENDIF
1954:                 IF VARTYPE(loc_oPagina.txt_4c__ds_Forn) = "O"
1955:                     loc_oPagina.txt_4c__ds_Forn.Value = .this_cDsForn
1956:                 ENDIF
1957:                 IF VARTYPE(loc_oPagina.obj_4c_Opcao_Operacao) = "O"
1958:                     loc_oPagina.obj_4c_Opcao_Operacao.Value = ;
1959:                         IIF(BETWEEN(.this_nOperacao, 1, 3), .this_nOperacao, 1)
1960:                 ENDIF


### BO (C:\4c\projeto\app\classes\sigremefBO.prg):
*==============================================================================
* SIGREMEFBO.PRG
* Business Object para Relatorio de Movimentacao de Estoque p/ Fornecedor (SIGREMEF)
* Herda de RelatorioBase
*
* Tabelas principais: SigMvHst (historico de movimentacao de estoque)
*                      SigCdPro (produtos, para localizar a unidade/fornecedor)
*
* Filtros:
*   - Empresa        (codigo + descricao - Cemps/Razas de SigCdEmp)
*   - Periodo         (data inicial / data final)
*   - Grupo do Estoque (codigo + descricao - Codigos/Descrs de SigCdGcr)
*   - Conta do Estoque (codigo + descricao - Iclis/Rclis de SigCdCli, filtrado por Grupos)
*   - Fornecedor       (codigo + descricao - Iclis/Rclis de SigCdCli, filtrado por grpadfors)
*   - Operacao         (OptionGroup: 1=Entrada, 2=Saida, 3=Ambas)
*   - Saldo Anterior   (OptionGroup: 1=Sim, 2=Nao - habilitado so quando Operacao=Ambas)
*==============================================================================

DEFINE CLASS sigremefBO AS RelatorioBase

    *-- Filtro: empresa (Get_Empresa/Get_Dempresa do legado)
    this_cEmpresa       = ""
    this_cDescEmpresa   = ""

    *-- Filtro: periodo (get_ldDtIni/get_ldDtFim do legado)
    this_dDtIni         = {}
    this_dDtFim         = {}

    *-- Filtro: grupo do estoque (get_Cd_GrEstoque/get_Ds_GrEstoque do legado)
    this_cCdGrEstoque   = ""
    this_cDsGrEstoque   = ""

    *-- Filtro: conta do estoque (Get_Cd_Estoque/Get_Ds_Estoque do legado)
    this_cCdEstoque     = ""
    this_cDsEstoque     = ""

    *-- Filtro: fornecedor (get_cd_Forn/get_ds_Forn do legado)
    this_cCdForn        = ""
    this_cDsForn        = ""

    *-- Filtro: operacao (Opcao_Operacao do legado - 1=Entrada, 2=Saida, 3=Ambas)
    this_nOperacao      = 1

    *-- Filtro: saldo anterior (Opcao_Saldo do legado - 1=Sim, 2=Nao)
    this_nSaldo         = 2

    *-- Nome do cursor de saida populado por PrepararDados()
    *-- Deve bater com o cursor que o FRX legado (SigReMef.frx) espera -
    *-- no legado, o Select Tempo / Go Top imediatamente antes do Report Form.
    this_cCursorDados   = "Tempo"

    *-- Nome-base do FRX legado (gc_4c_CaminhoReports + this_cArquivoRelatorio)
    this_cArquivoRelatorio = "SigReMef"
    this_cTituloRelatorio  = ""

    *-- Grupo padrao de fornecedores (SigCdPam.grpadfors) - usado pelo Form no
    *-- lookup/validacao do campo Fornecedor (Get_cd_Forn/get_ds_Forn do legado
    *-- usam "Grupo = CrSigCdPam.grpadfors").
    this_cGrupoPadraoFornecedor = ""

    *--------------------------------------------------------------------------
    * Init - Configura BO do relatorio de movimentacao de estoque por fornecedor
    * Carrega os padroes de Grupo/Conta do Estoque e o Grupo padrao de
    * Fornecedores a partir de SigCdPam (equivalente ao PROCEDURE Init do SCX
    * legado, que fazia o mesmo SqlExecute e preenchia os TextBox direto).
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_nResult, loc_oErro

        loc_lSucesso = .F.

        THIS.this_cTabela          = "SigMvHst"
        THIS.this_cCampoChave      = ""
        THIS.this_cTituloRelatorio = "Movimenta" + CHR(231) + CHR(227) + "o de Estoque"

        TRY
            IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                loc_lSucesso = .T.
            ELSE
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT grupoests, contaests, grpadfors FROM SigCdPam", ;
                    "cursor_4c_SigremefPam")

                IF loc_nResult < 1
                    THIS.this_cMensagemErro = "Favor reinicializar o processo."
                ELSE
                    SELECT cursor_4c_SigremefPam
                    GO TOP
                    IF !EOF()
                        THIS.this_cCdGrEstoque           = ALLTRIM(NVL(grupoests, ""))
                        THIS.this_cCdEstoque             = ALLTRIM(NVL(contaests, ""))
                        THIS.this_cGrupoPadraoFornecedor = ALLTRIM(NVL(grpadfors, ""))
                    ENDIF
                    USE IN cursor_4c_SigremefPam

                    *-- Descricao do grupo de estoque padrao (SigCdGcr.descrs)
                    IF !EMPTY(THIS.this_cCdGrEstoque)
                        loc_nResult = SQLEXEC(gnConnHandle, ;
                            "SELECT descrs FROM SigCdGcr WHERE codigos = " + EscaparSQL(THIS.this_cCdGrEstoque), ;
                            "cursor_4c_SigremefGcr")
                        IF loc_nResult > 0
                            SELECT cursor_4c_SigremefGcr
                            GO TOP
                            IF !EOF()
                                THIS.this_cDsGrEstoque = ALLTRIM(NVL(descrs, ""))
                            ENDIF
                            USE IN cursor_4c_SigremefGcr
                        ENDIF
                    ENDIF

                    *-- Descricao da conta do estoque padrao (SigCdCli.rclis),
                    *-- filtrada pelo grupo padrao - equivalente ao TmpCli do legado
                    IF !EMPTY(THIS.this_cCdGrEstoque) AND !EMPTY(THIS.this_cCdEstoque)
                        loc_nResult = SQLEXEC(gnConnHandle, ;
                            "SELECT rclis FROM SigCdCli WHERE grupos = " + EscaparSQL(THIS.this_cCdGrEstoque) + ;
                            " AND iclis = " + EscaparSQL(THIS.this_cCdEstoque), ;
                            "cursor_4c_SigremefCli")
                        IF loc_nResult > 0
                            SELECT cursor_4c_SigremefCli
                            GO TOP
                            IF !EOF()
                                THIS.this_cDsEstoque = ALLTRIM(NVL(rclis, ""))
                            ENDIF
                            USE IN cursor_4c_SigremefCli
                        ENDIF
                    ENDIF

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigremefBO.Init")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        *-- Cursores de trabalho usados por PrepararDados() - criados uma unica
        *-- vez (equivalente aos Create Cursor do Init legado). PrepararDados os
        *-- ZAPa a cada execucao, porque Visualizar/Imprimir/GerarExcel podem
        *-- rodar mais de uma vez no mesmo BO (regra #52 - TABLEREVERT/USE IN
        *-- so em cursor com buffering; aqui so ZAP, sem TABLEREVERT).
        IF !USED("CsTotUnis")
            CREATE CURSOR CsTotUnis (cunis C(3), TEQtds N(12,3), TSQtds N(12,3), SaldAnt N(12,3), SaldFin N(12,3))
            INDEX ON cunis TAG cunis
        ENDIF
        IF !USED("csResumo")
            CREATE CURSOR csResumo (Titulo1 M(4), Titulo2 M(4), Titulo3 M(4), Titulo4 M(4), Titulo5 M(4), ;
                                     Campo1 M(4), Campo2 M(4), Campo3 M(4), Campo4 M(4), Campo5 M(4))
        ENDIF
        IF !USED("Tempo")
            CREATE CURSOR Tempo (datas D, dopes C(20), qtds N(10,3), saldos N(10,3), opers C(1), ;
                                  emps C(3), numes N(6), ifors C(10), cunis C(3))
            INDEX ON cunis TAG grunids
            INDEX ON ifors + cunis TAG congrunids
            INDEX ON datas TAG datas
        ENDIF

        IF !loc_lSucesso
            RETURN .F.
        ENDIF

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta os cursores Tempo/csResumo/csCabecalho consultados
    * pelo FRX legado (SigReMef.frx), a partir dos filtros do form.
    * Equivalente ao PROCEDURE processamento do SCX legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cEmpresa, loc_dDtIni, loc_dDtFim, loc_nSaldo, loc_nOperacao
        LOCAL loc_cForn, loc_cDForn, loc_cGrupo, loc_cConta
        LOCAL loc_dDtIniEf, loc_dDtFimEf, loc_dDtAntEf, loc_dDtIniT, loc_dDtFimT, loc_dDtAntT
        LOCAL loc_cSQL, loc_cWhere, loc_nResult
        LOCAL loc_cNomeEmpresa, loc_cTitulo, loc_cPeriodo, loc_cFornecedor
        LOCAL loc_cGruIni, loc_cCntIni, loc_cWherePro, loc_cCodPro, loc_cChaveGruConta
        LOCAL loc_nArray, loc_lCabec, loc_nVez, loc_nSaldoAnt

        loc_lSucesso = .F.

        TRY
            loc_cEmpresa  = ALLTRIM(THIS.this_cEmpresa)
            loc_dDtIni    = THIS.this_dDtIni
            loc_dDtFim    = THIS.this_dDtFim
            loc_nSaldo    = THIS.this_nSaldo
            loc_nOperacao = THIS.this_nOperacao
            loc_cForn     = ALLTRIM(THIS.this_cCdForn)
            loc_cDForn    = ALLTRIM(THIS.this_cDsForn)
            loc_cGrupo    = ALLTRIM(THIS.this_cCdGrEstoque)
            loc_cConta    = ALLTRIM(THIS.this_cCdEstoque)

            *-- Limpa cursores de execucoes anteriores (equivalente aos Zap In do legado)
            SELECT CsTotUnis
            ZAP
            SELECT csResumo
            ZAP
            SELECT Tempo
            ZAP
            IF USED("csCabecalho")
                USE IN csCabecalho
            ENDIF
            IF USED("cursor_4c_SigremefEmp")
                USE IN cursor_4c_SigremefEmp
            ENDIF
            IF USED("CrSigCdPro")
                USE IN CrSigCdPro
            ENDIF
            IF USED("CrSigMvHst")
                USE IN CrSigMvHst
            ENDIF
            IF USED("TmpHisP")
                USE IN TmpHisP
            ENDIF
            IF USED("TmpHisM")
                USE IN TmpHisM
            ENDIF

            *-- Limites do periodo em datetime 00:00:00/23:59:59 - equivalente
            *-- aos {^...000000}/{^...235959} do legado (com o mesmo guard de
            *-- data minima 01/01/1900)
            loc_dDtIniEf = MAX(loc_dDtIni, CTOD("01/01/1900"))
            loc_dDtFimEf = MAX(loc_dDtFim, CTOD("01/01/1900"))
            loc_dDtAntEf = MAX(loc_dDtIni - 1, CTOD("01/01/1900"))

            loc_dDtIniT = DATETIME(YEAR(loc_dDtIniEf), MONTH(loc_dDtIniEf), DAY(loc_dDtIniEf), 0, 0, 0)
            loc_dDtFimT = DATETIME(YEAR(loc_dDtFimEf), MONTH(loc_dDtFimEf), DAY(loc_dDtFimEf), 23, 59, 59)
            loc_dDtAntT = DATETIME(YEAR(loc_dDtAntEf), MONTH(loc_dDtAntEf), DAY(loc_dDtAntEf), 23, 59, 59)

            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(loc_cEmpresa), ;
                "cursor_4c_SigremefEmp")

            IF loc_nResult < 1
                THIS.this_cMensagemErro = "Falha ao buscar dados da empresa."
            ELSE
                SELECT cursor_4c_SigremefEmp
                GO TOP

                loc_cNomeEmpresa = IIF(!EMPTY(NVL(razas, "")), ALLTRIM(razas), "")
                loc_cTitulo      = THIS.this_cTituloRelatorio
                loc_cPeriodo     = "Per" + CHR(237) + "odo: " + DTOC(loc_dDtIniEf) + " " + CHR(224) + " " + DTOC(loc_dDtFimEf)
                loc_cFornecedor  = "Fornecedor : " + IIF(!EMPTY(loc_cForn), loc_cForn + " - " + loc_cDForn, "Todos")

                USE IN cursor_4c_SigremefEmp

                loc_lSucesso = .T.

                *-- Saldo Anterior - equivalente ao bloco "If lnSaldo = 1" do legado
                IF loc_nSaldo = 1

                    loc_cGruIni = IIF(!EMPTY(loc_cGrupo), loc_cGrupo, "")
                    loc_cCntIni = IIF(!EMPTY(loc_cConta), loc_cConta, "")

                    *-- empgruests = emps(3) + grupoests(10) + contaests(10) -
                    *-- chave POSICIONAL (regra #42): PADR explicito em cada
                    *-- parte, nunca ALLTRIM, senao a consulta nunca casa e
                    *-- devolve zero linhas em silencio.
                    loc_cChaveGruConta = PADR(loc_cEmpresa, 3) + PADR(loc_cGruIni, 10) + PADR(loc_cCntIni, 10)

                    loc_cWherePro = "cpros Between " + EscaparSQL(SPACE(14)) + " And " + EscaparSQL(REPLICATE(CHR(254), 14))
                    IF !EMPTY(loc_cForn)
                        loc_cWherePro = loc_cWherePro + " And ifors = " + EscaparSQL(loc_cForn)
                    ENDIF

                    loc_nResult = SQLEXEC(gnConnHandle, ;
                        "SELECT cpros, dpros, ifors, cunis FROM SigCdPro WHERE " + loc_cWherePro + " ORDER BY cpros", ;
                        "CrSigCdPro")

                    IF loc_nResult < 1
                        THIS.this_cMensagemErro = "Falha ao buscar produtos para o c" + CHR(225) + "lculo do saldo anterior."
                        loc_lSucesso = .F.
                    ELSE
                        SELECT CrSigCdPro
                        GO TOP
                        SCAN
                            loc_cCodPro = CrSigCdPro.cpros

                            IF USED("CrSigMvHst")
                                USE IN CrSigMvHst
                            ENDIF

                            loc_nResult = SQLEXEC(gnConnHandle, ;
                                "SELECT TOP 1 sqtds FROM SigMvHst WHERE empgruests = " + EscaparSQL(loc_cChaveGruConta) + ;
                                " AND cpros = " + EscaparSQL(loc_cCodPro) + " AND sqtds <> 0 AND datas <= " + FormatarDataSQL(loc_dDtAntT) + ;
                                " ORDER BY cidchaves DESC", ;
                                "CrSigMvHst")

                            IF loc_nResult < 0
                                THIS.this_cMensagemErro = "Falha ao buscar saldo anterior do produto " + ALLTRIM(loc_cCodPro) + "."
                                loc_lSucesso = .F.
                                EXIT
                            ENDIF

                            SELECT CrSigMvHst
                            GO TOP

                            IF !EOF()
                                SELECT Tempo
                                IF EMPTY(loc_cForn)
                                    SET ORDER TO grunids
                                    =SEEK(CrSigCdPro.cunis, "Tempo", "grunids")
                                ELSE
                                    SET ORDER TO congrunids
                                    =SEEK(loc_cForn + CrSigCdPro.cunis, "Tempo", "congrunids")
                                ENDIF
                                IF EOF()
                                    INSERT INTO Tempo (datas, dopes, emps, cunis, ifors) VALUES ;
                                        (loc_dDtIniEf - 1, "Saldo Anterior", loc_cEmpresa, CrSigCdPro.cunis, loc_cForn)
                                ENDIF
                                REPLACE Tempo.qtds WITH Tempo.qtds + CrSigMvHst.sqtds
                            ENDIF

                            SELECT CrSigCdPro
                        ENDSCAN

                        IF USED("CrSigMvHst")
                            USE IN CrSigMvHst
                        ENDIF
                        IF USED("CrSigCdPro")
                            USE IN CrSigCdPro
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF

            IF loc_lSucesso

                *-- Movimentacao do periodo (SigMvHst JOIN SigCdPro)
                loc_cWhere = "a.emps = " + EscaparSQL(loc_cEmpresa) + ;
                    " And a.datas Between " + FormatarDataSQL(loc_dDtIniT) + " And " + FormatarDataSQL(loc_dDtFimT)
                IF !EMPTY(loc_cForn)
                    loc_cWhere = loc_cWhere + " And b.ifors = " + EscaparSQL(loc_cForn)
                ENDIF
                DO CASE
                    CASE loc_nOperacao = 1
                        loc_cWhere = loc_cWhere + " And a.opers = 'E'"
                    CASE loc_nOperacao = 2
                        loc_cWhere = loc_cWhere + " And a.opers = 'S'"
                ENDCASE

                loc_cSQL = "SELECT a.emps, a.dopes, a.numes, a.datas, a.qtds, a.opers, b.cunis, b.ifors " + ;
                    "FROM SigMvHst a INNER JOIN SigCdPro b ON a.cpros = b.cpros " + ;
                    "WHERE " + loc_cWhere

                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "TmpHisP")

                IF loc_nResult < 0
                    THIS.this_cMensagemErro = "Falha ao buscar movimenta" + CHR(231) + CHR(227) + "o de estoque."
                    loc_lSucesso = .F.
                ELSE

                    *-- Agregacao local (equivalente ao Select...Group By...Having do legado)
                    SELECT emps, dopes, numes, MAX(datas) AS datas, ;
                        SUM(qtds * IIF(opers = "S", -1, 1)) AS qtds, cunis, ifors ;
                        FROM TmpHisP ;
                        GROUP BY 1, 2, 3, 6, 7 ;
                        HAVING SUM(qtds * IIF(opers = "S", -1, 1)) <> 0 ;
                        INTO CURSOR TmpHisM READWRITE ;
                        ORDER BY 4

                    USE IN TmpHisP

                    SELECT TmpHisM
                    GO TOP
                    SCAN
                        SCATTER MEMVAR
                        SELECT Tempo
                        APPEND BLANK
                        GATHER MEMVAR
                        REPLACE Tempo.opers WITH IIF(TmpHisM.qtds < 0, "S", "E")
                        REPLACE Tempo.qtds  WITH ABS(TmpHisM.qtds)
                        IF !SEEK(TmpHisM.cunis, "CsTotUnis", "cunis")
                            INSERT INTO CsTotUnis (cunis, TEQtds, TSQtds, SaldAnt) VALUES (TmpHisM.cunis, 0, 0, 0)
                        ENDIF
                        SELECT CsTotUnis
                        REPLACE CsTotUnis.TEQtds WITH CsTotUnis.TEQtds + IIF(TmpHisM.qtds > 0, TmpHisM.qtds, 0)
                        REPLACE CsTotUnis.TSQtds WITH CsTotUnis.TSQtds + IIF(TmpHisM.qtds < 0, ABS(TmpHisM.qtds), 0)

                        SELECT TmpHisM
                    ENDSCAN

                    USE IN TmpHisM

                    IF loc_nSaldo = 1
                        SELECT Tempo
                        SCAN
                            IF !SEEK(Tempo.cunis, "CsTotUnis", "cunis")
                                IF Tempo.dopes = PADR("Saldo Anterior", 20)
                                    INSERT INTO CsTotUnis (cunis, TEQtds, TSQtds, SaldAnt, SaldFin) ;
                                        VALUES (Tempo.cunis, 0, 0, Tempo.qtds, Tempo.qtds)
                                ENDIF
                            ELSE
                                IF Tempo.dopes = PADR("Saldo Anterior", 20)
                                    REPLACE CsTotUnis.SaldAnt WITH CsTotUnis.SaldAnt + Tempo.qtds
                                    REPLACE CsTotUnis.SaldFin WITH (CsTotUnis.SaldFin + (CsTotUnis.SaldAnt + CsTotUnis.TEQtds)) - CsTotUnis.TSQtds
                                ENDIF
                            ENDIF
                            SELECT Tempo
                        ENDSCAN
                    ENDIF

                    SELECT Tempo
                    GO TOP

                    IF !EOF("Tempo")
                        loc_nVez      = 0
                        loc_nSaldoAnt = 0
                        SELECT Tempo
                        SET ORDER TO datas
                        SCAN
                            IF loc_nVez = 0
                                REPLACE Tempo.saldos WITH loc_nSaldoAnt + IIF(Tempo.opers = "S", -1, 1) * Tempo.qtds
                                loc_nVez = 1
                            ELSE
                                IF Tempo.opers = "E"
                                    REPLACE Tempo.saldos WITH loc_nSaldoAnt + Tempo.qtds
                                ELSE
                                    REPLACE Tempo.saldos WITH loc_nSaldoAnt - Tempo.qtds
                                ENDIF
                            ENDIF
                            loc_nSaldoAnt = Tempo.saldos
                        ENDSCAN

                        IF USED("csCabecalho")
                            USE IN csCabecalho
                        ENDIF
                        CREATE CURSOR csCabecalho (NomeEmpresa C(80), Titulo C(80), Periodo C(80), Fornecedor C(80))
                        INSERT INTO csCabecalho (NomeEmpresa, Titulo, Periodo, Fornecedor) VALUES ;
                            (loc_cNomeEmpresa, loc_cTitulo, loc_cPeriodo, loc_cFornecedor)

                        loc_nArray = IIF(loc_nOperacao = 3 AND loc_nSaldo = 1, 4, ;
                                         IIF(loc_nOperacao = 3, 2, 1))

                        loc_lCabec = .T.
                        SELECT CsTotUnis
                        SCAN
                            SELECT csResumo
                            DO CASE
                                CASE loc_nArray = 4
                                    IF loc_lCabec
                                        loc_lCabec = .F.
                                        INSERT INTO csResumo (Titulo1) VALUES ("Unidade")
                                        REPLACE csResumo.Titulo2 WITH "Saldo Anterior"
                                        REPLACE csResumo.Titulo3 WITH "Total Entradas"
                                        REPLACE csResumo.Titulo4 WITH " Total Sa" + CHR(237) + "das "
                                        REPLACE csResumo.Titulo5 WITH "    Saldo     "
                                    ENDIF
                                    REPLACE csResumo.Campo1 WITH csResumo.Campo1 + CsTotUnis.cunis + CHR(13) + CHR(10), ;
                                            csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.SaldAnt, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo3 WITH csResumo.Campo3 + ALLTRIM(TRANSFORM(CsTotUnis.TEQtds, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo4 WITH csResumo.Campo4 + ALLTRIM(TRANSFORM(CsTotUnis.TSQtds, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo5 WITH csResumo.Campo5 + ALLTRIM(TRANSFORM(CsTotUnis.SaldFin, "9999,999.999")) + CHR(13) + CHR(10)
                                CASE loc_nArray = 2
                                    IF loc_lCabec
                                        loc_lCabec = .F.
                                        INSERT INTO csResumo (Titulo1) VALUES ("Unidade")
                                        REPLACE csResumo.Titulo2 WITH "Total Entradas"
                                        REPLACE csResumo.Titulo3 WITH " Total Sa" + CHR(237) + "das "
                                    ENDIF
                                    REPLACE csResumo.Campo1 WITH csResumo.Campo1 + CsTotUnis.cunis + CHR(13) + CHR(10), ;
                                            csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.TEQtds, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo3 WITH csResumo.Campo3 + ALLTRIM(TRANSFORM(CsTotUnis.TSQtds, "9999,999.999")) + CHR(13) + CHR(10)
                                OTHERWISE
                                    IF loc_lCabec
                                        loc_lCabec = .F.
                                        INSERT INTO csResumo (Titulo1) VALUES ("Unidade")
                                        IF loc_nOperacao = 1
                                            REPLACE csResumo.Titulo2 WITH "Total Entradas"
                                        ELSE
                                            REPLACE csResumo.Titulo2 WITH " Total Sa" + CHR(237) + "das "
                                        ENDIF
                                    ENDIF
                                    REPLACE csResumo.Campo1 WITH csResumo.Campo1 + CsTotUnis.cunis + CHR(13) + CHR(10)
                                    IF loc_nOperacao = 1
                                        REPLACE csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.TEQtds, "9999,999.999")) + CHR(13) + CHR(10)
                                    ELSE
                                        REPLACE csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.TSQtds, "9999,999.999")) + CHR(13) + CHR(10)
                                    ENDIF
                            ENDCASE

                            SELECT CsTotUnis
                        ENDSCAN
                    ENDIF

                    SELECT Tempo
                    GO TOP

                    *-- Cursor-empty guard: sem isto, loc_lSucesso = .T. com
                    *-- Tempo vazio abriria preview em branco sem avisar o
                    *-- usuario (regra do Pattern #167).
                    IF RECCOUNT("Tempo") = 0
                        THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                        loc_lSucesso = .F.
                    ELSE
                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela
    * Equivalente ao PROCEDURE visualizacao do legado
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PREVIEW")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio com dialogo de selecao de impressora
    * Equivalente ao PROCEDURE impressao do legado
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER_PROMPT")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio para planilha (REPORT FORM ... ASCII)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = SYS(5) + CURDIR() + "SigReMef_" + ;
                               STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "ASCII", loc_cArquivo)
                IF FILE(loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a ultima mensagem de erro
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Identificador do relatorio (filtros atuais), usado
    * para fins de auditoria/depuracao.
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave
        loc_cChave = "RELMEF|" + ;
                     ALLTRIM(THIS.this_cEmpresa) + "|" + ;
                     IIF(EMPTY(THIS.this_dDtIni), "        ", DTOS(THIS.this_dDtIni)) + "|" + ;
                     IIF(EMPTY(THIS.this_dDtFim), "        ", DTOS(THIS.this_dDtFim)) + "|" + ;
                     ALLTRIM(THIS.this_cCdGrEstoque) + "|" + ;
                     ALLTRIM(THIS.this_cCdEstoque) + "|" + ;
                     ALLTRIM(THIS.this_cCdForn) + "|" + ;
                     TRANSFORM(THIS.this_nOperacao) + "|" + ;
                     TRANSFORM(THIS.this_nSaldo)
        RETURN loc_cChave
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera os cursores de trabalho do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("Tempo")
            USE IN Tempo
        ENDIF
        IF USED("csResumo")
            USE IN csResumo
        ENDIF
        IF USED("CsTotUnis")
            USE IN CsTotUnis
        ENDIF
        IF USED("csCabecalho")
            USE IN csCabecalho
        ENDIF
        IF USED("cursor_4c_SigremefPam")
            USE IN cursor_4c_SigremefPam
        ENDIF
        IF USED("cursor_4c_SigremefGcr")
            USE IN cursor_4c_SigremefGcr
        ENDIF
        IF USED("cursor_4c_SigremefCli")
            USE IN cursor_4c_SigremefCli
        ENDIF
        IF USED("cursor_4c_SigremefEmp")
            USE IN cursor_4c_SigremefEmp
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE

