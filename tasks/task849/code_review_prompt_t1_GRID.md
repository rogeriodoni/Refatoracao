# CODE REVIEW - PASS GRID: Grid/Cursor Configuration

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Grid/Cursor Configuration**.

## PROBLEMAS DETECTADOS (1)
- [GRID-RECORDSOURCE-AUTOBIND] Linha 505: RecordSource reatribuido mas ControlSource NAO redefinido nas proximas linhas. VFP faz auto-bind pela ordem dos campos do cursor, ignorando ControlSource anterior. CORRIGIR: Re-definir .ControlSource de TODAS as colunas APOS .RecordSource = ...

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES GRID/CURSOR
- [MADDCOLUNA] mAddColuna com parametro numerico. Assinatura: (campo, mascara, titulo) - TODOS strings
- [GRID-HEADERS] Apos RecordSource, Header1.Caption resetado para nome do campo. REDEFINIR todos os captions
- [SQLEXEC-GRID] SQLEXEC direto no cursor do Grid destroi colunas. Usar cursor temp + ZAP + APPEND
- [CREATE-CURSOR-NULL] SET NULL ON antes de CREATE CURSOR (APPEND de dados com NULL falha)
- [RECORDSOURCE-WITH] RecordSource/ColumnCount FORA do WITH block (dentro causa "Unknown member COLUMN1")
- [CURSOR-DUPLICADO] CREATE CURSOR duplicado com ordem diferente de campos
- [GRID-RECORDSOURCE-AUTOBIND] Apos .RecordSource =, REDEFINIR .ControlSource de TODAS as colunas

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos


## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigIdVfn.prg) - TRECHOS RELEVANTES PARA PASS GRID (2032 linhas total):

*-- Linhas 73 a 91:
73:     * monta a estrutura visual: cabecalho, grade de etiquetas e botoes de acao.
74:     *
75:     * CriarCursores() roda ANTES de ConfigurarPageFrame() porque a grade liga
76:     * RecordSource / Column.ControlSource / DynamicForeColor em
77:     * cursor_4c_Dados: alias inexistente estoura "Alias ... is not found"
78:     * dentro deste TRY e a tela nao abre (CLAUDE.md regra #41).
79:     *==========================================================================
80:     PROTECTED PROCEDURE InicializarForm()
81:         LOCAL loc_lSucesso, loc_oErro
82:         loc_lSucesso = .F.
83: 
84:         TRY
85:             THIS.this_oBusinessObject = CREATEOBJECT("SigIdVfnBO")
86: 
87:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
88:                 MsgErro("Erro ao criar SigIdVfnBO." + CHR(13) + ;
89:                         "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
90:                         "Erro em FormSigIdVfn.InicializarForm")
91:             ELSE

*-- Linhas 394 a 439:
394:     * trabalho ANTES do Init. Estrutura, larguras e TAGs transcritos campo a
395:     * campo do legado:
396:     *
397:     *   Create Cursor TmpEnc   (Dopps c(20), Numps n(10))
398:     *   Index On Dopps + Str(Numps, 10) Tag TmpEnc
399:     *   Append Blank
400:     *
401:     *   Create Cursor TmpBaixa (CodBarra n(8), CPros c(14), Dopes c(20),
402:     *                           Numes n(6), Qtde n(12,3), QtdeLido n(12,3),
403:     *                           Nops n(10), Grupods c(10), Contads c(10),
404:     *                           GrupoOs c(10), ContaOs c(10))
405:     *   Index On Grupods + Contads Tag GruConta
406:     *   Index On CodBarra          Tag CodBarra
407:     *
408:     * TmpEnc  -> cursor_4c_Enc   (operacao/numero lidos no codigo de barras)
409:     * TmpBaixa-> cursor_4c_Dados (linhas exibidas na grade)
410:     *
411:     * O legado NAO chama fConfigGeral() aqui por nossa conta: o wrapper
412:     * utils\fconfiggeral.prg existe apenas para o p-code dos VCX Fortyus - a
413:     * configuracao global do sistema novo vem de config.prg / main.prg.
414:     *==========================================================================
415:     PROTECTED PROCEDURE CriarCursores()
416:         IF !USED("cursor_4c_Enc")
417:             CREATE CURSOR cursor_4c_Enc (Dopps C(20), Numps N(10))
418:             INDEX ON Dopps + STR(Numps, 10) TAG cur4cEnc
419:             SET ORDER TO
420:             APPEND BLANK
421:         ENDIF
422: 
423:         IF !USED("cursor_4c_Dados")
424:             CREATE CURSOR cursor_4c_Dados ( ;
425:                 CodBarra N(8),    CPros    C(14),  Dopes   C(20), ;
426:                 Numes    N(6),    Qtde     N(12,3), ;
427:                 QtdeLido N(12,3), Nops     N(10), ;
428:                 Grupods  C(10),   Contads  C(10), ;
429:                 GrupoOs  C(10),   ContaOs  C(10))
430:             INDEX ON Grupods + Contads TAG GruConta
431:             INDEX ON CodBarra          TAG CodBarra
432:         ENDIF
433:     ENDPROC
434: 
435:     *==========================================================================
436:     * CarregarOperacoes
437:     * Cache local de SigCdOpd (legado: crSigCdOpd), usado pela validacao do
438:     * codigo de barras em ValidarLeitura. Indexado por Dopps (codigo alfa da
439:     * operacao, nao usado nesta fase) e por Ndopps (codigo numerico de 2

*-- Linhas 462 a 539:
462:     * Geometria, fontes, cores e larguras de coluna transcritas do dump.
463:     *
464:     * Ordem canonica do bind (CLAUDE.md regra #41 / Problema 48): fontes e
465:     * propriedades do GRID -> ColumnCount -> RecordSource -> ControlSource ->
466:     * Width -> Header1.Caption. Mexer em RecordSource (ou na fonte do grid)
467:     * DEPOIS de definir as larguras faz o VFP9 recalcular tudo para o default
468:     * 90 e a grade abre fora do tamanho do SCX.
469:     *
470:     * Column.ReadOnly vai DEPOIS de Grid.ReadOnly, que propaga para as colunas
471:     * e sobrescreveria o valor (CLAUDE.md regra #18).
472:     *==========================================================================
473:     PROTECTED PROCEDURE ConfigurarGrade()
474:         LOCAL loc_oGrid, loc_cDynForeColor
475: 
476:         *-- DynamicForeColor do legado: linha ja lida sai em azul
477:         *-- Iif( TmpBaixa.QtdeLido#0, Rgb( 0,0,255 ), Rgb( 0,0,0 ) )
478:         loc_cDynForeColor = "IIF(cursor_4c_Dados.QtdeLido <> 0, " + ;
479:                             "RGB(0, 0, 255), RGB(0, 0, 0))"
480: 
481:         THIS.AddObject("grd_4c_Dados", "Grid")
482:         loc_oGrid = THIS.grd_4c_Dados
483: 
484:         WITH loc_oGrid
485:             .Top               = 202
486:             .Left              = 91
487:             .Width             = 507
488:             .Height            = 242
489:             .FontName          = "Tahoma"
490:             .FontSize          = 8
491:             .AllowHeaderSizing = .F.
492:             .AllowRowSizing    = .F.
493:             *-- RecordMark/DeleteMark = .F.: padrao obrigatorio das grades
494:             *-- criadas por AddObject em form OPERACIONAL (o legado nao
495:             *-- declara RecordMark, herdando .T. do grid base)
496:             .RecordMark        = .F.
497:             .DeleteMark        = .F.
498:             .Panel             = 1
499:             .ReadOnly          = .T.
500:             .RowHeight         = 17
501:             .ScrollBars        = 2
502:             .TabIndex          = 6
503:             .GridLineColor     = RGB(238, 238, 238)
504:             .ColumnCount       = 5
505:             .RecordSource      = "cursor_4c_Dados"
506:             .Visible           = .T.
507:         ENDWITH
508: 
509:         *-- Coluna 1: Codigo de Barras
510:         WITH loc_oGrid.Column1
511:             .ControlSource     = "cursor_4c_Dados.CodBarra"
512:             .Width             = 75
513:             .FontName          = "Tahoma"
514:             .FontSize          = 8
515:             .Movable           = .F.
516:             .Resizable         = .F.
517:             .ReadOnly          = .T.
518:             .Visible           = .T.
519:             .DynamicForeColor  = loc_cDynForeColor
520:             .Header1.Caption   = "C" + CHR(243) + "d. Barra"
521:             .Header1.Alignment = 2
522:             .Header1.FontName  = "Tahoma"
523:             .Header1.FontSize  = 8
524:             .Header1.ForeColor = RGB(36, 84, 155)
525:             WITH .Text1
526:                 .FontName    = "Tahoma"
527:                 .FontSize    = 8
528:                 .BorderStyle = 0
529:                 .Margin      = 0
530:                 .ReadOnly    = .T.
531:                 .ForeColor   = RGB(0, 0, 0)
532:                 .BackColor   = RGB(255, 255, 255)
533:                 .Visible     = .T.
534:             ENDWITH
535:         ENDWITH
536: 
537:         *-- Coluna 2: Produto
538:         WITH loc_oGrid.Column2
539:             .ControlSource     = "cursor_4c_Dados.CPros"

*-- Linhas 545 a 567:
545:             .ReadOnly          = .T.
546:             .Visible           = .T.
547:             .DynamicForeColor  = loc_cDynForeColor
548:             .Header1.Caption   = "Produto"
549:             .Header1.Alignment = 2
550:             .Header1.FontName  = "Tahoma"
551:             .Header1.FontSize  = 8
552:             .Header1.ForeColor = RGB(36, 84, 155)
553:             WITH .Text1
554:                 .FontName    = "Tahoma"
555:                 .FontSize    = 8
556:                 .BorderStyle = 0
557:                 .Margin      = 0
558:                 .ReadOnly    = .T.
559:                 .ForeColor   = RGB(0, 0, 0)
560:                 .BackColor   = RGB(255, 255, 255)
561:                 .Visible     = .T.
562:             ENDWITH
563:         ENDWITH
564: 
565:         *-- Coluna 3: Operacao de origem da etiqueta
566:         WITH loc_oGrid.Column3
567:             .ControlSource     = "cursor_4c_Dados.Dopes"

*-- Linhas 573 a 595:
573:             .ReadOnly          = .T.
574:             .Visible           = .T.
575:             .DynamicForeColor  = loc_cDynForeColor
576:             .Header1.Caption   = "Opera" + CHR(231) + CHR(227) + "o"
577:             .Header1.Alignment = 2
578:             .Header1.FontName  = "Tahoma"
579:             .Header1.FontSize  = 8
580:             .Header1.ForeColor = RGB(36, 84, 155)
581:             WITH .Text1
582:                 .FontName    = "Tahoma"
583:                 .FontSize    = 8
584:                 .BorderStyle = 0
585:                 .Margin      = 0
586:                 .ReadOnly    = .T.
587:                 .ForeColor   = RGB(0, 0, 0)
588:                 .BackColor   = RGB(255, 255, 255)
589:                 .Visible     = .T.
590:             ENDWITH
591:         ENDWITH
592: 
593:         *-- Coluna 4: Numero da operacao de origem
594:         WITH loc_oGrid.Column4
595:             .ControlSource     = "cursor_4c_Dados.Numes"

*-- Linhas 601 a 623:
601:             .ReadOnly          = .T.
602:             .Visible           = .T.
603:             .DynamicForeColor  = loc_cDynForeColor
604:             .Header1.Caption   = "N" + CHR(250) + "mero"
605:             .Header1.Alignment = 2
606:             .Header1.FontName  = "Tahoma"
607:             .Header1.FontSize  = 8
608:             .Header1.ForeColor = RGB(36, 84, 155)
609:             WITH .Text1
610:                 .FontName    = "Tahoma"
611:                 .FontSize    = 8
612:                 .BorderStyle = 0
613:                 .Margin      = 0
614:                 .ReadOnly    = .T.
615:                 .ForeColor   = RGB(0, 0, 0)
616:                 .BackColor   = RGB(255, 255, 255)
617:                 .Visible     = .T.
618:             ENDWITH
619:         ENDWITH
620: 
621:         *-- Coluna 5: Quantidade lida
622:         WITH loc_oGrid.Column5
623:             .ControlSource     = "cursor_4c_Dados.QtdeLido"

*-- Linhas 629 a 651:
629:             .ReadOnly          = .T.
630:             .Visible           = .T.
631:             .DynamicForeColor  = loc_cDynForeColor
632:             .Header1.Caption   = "Qtde."
633:             .Header1.Alignment = 2
634:             .Header1.FontName  = "Tahoma"
635:             .Header1.FontSize  = 8
636:             .Header1.ForeColor = RGB(36, 84, 155)
637:             WITH .Text1
638:                 .FontName    = "Tahoma"
639:                 .FontSize    = 8
640:                 .BorderStyle = 0
641:                 .Margin      = 0
642:                 .ReadOnly    = .T.
643:                 .ForeColor   = RGB(0, 0, 0)
644:                 .BackColor   = RGB(255, 255, 255)
645:                 .Visible     = .T.
646:             ENDWITH
647:         ENDWITH
648:     ENDPROC
649: 
650:     *==========================================================================
651:     * ConfigurarBotoesAcao

*-- Linhas 726 a 745:
726:     * PADR explicito em cada parte - ALLTRIM encurtaria a chave, o SELECT
727:     * devolveria ZERO linhas sem erro nenhum e a grade ficaria sempre vazia.
728:     *
729:     * ZAP (e nao USE IN + CREATE CURSOR) preserva a estrutura do cursor e,
730:     * com ela, RecordSource / ControlSource / DynamicForeColor da grade. Nao
731:     * precisa de guarda de SAFETY porque FormBase.Init() ja executa
732:     * SET SAFETY OFF dentro da datasession privada deste form.
733:     *==========================================================================
734:     PROCEDURE CarregarDados()
735:         LOCAL loc_lSucesso, loc_cChave, loc_nQtEti, loc_oErro
736:         loc_lSucesso = .F.
737: 
738:         TRY
739:             SELECT cursor_4c_Dados
740:             ZAP
741: 
742:             SELECT cursor_4c_Enc
743:             GO TOP
744: 
745:             loc_cChave = PADR(go_4c_Sistema.cCodEmpresa, 3) + ;

*-- Linhas 813 a 832:
813:             GO TOP IN cursor_4c_Dados
814:         ENDIF
815: 
816:         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
817:             THIS.grd_4c_Dados.Refresh()
818:         ENDIF
819:     ENDPROC
820: 
821:     *==========================================================================
822:     * ValidarLeitura
823:     * Legado: Get_Leitura.Valid + Get_Leitura.LostFocus (combinados num unico
824:     * handler de LostFocus - CLAUDE.md regra #47).
825:     *
826:     *   _Oper = Left(Alltrim(This.Value), 2)
827:     *   Set Order To NDopps / Seek(_Chave) / Etiqs <> 1 -> "Operacao Invalida"
828:     *   _Numes = Val(Right(Alltrim(This.Value), 10))
829:     *   Zap + Append Blank em TmpEnc com Dopps/Numps, chama CarregaBars()
830:     *
831:     * cursor_4c_Opd.Ndopps eh numeric(3,0) (CLAUDE.md regra #42/schema.sql) -
832:     * VAL(loc_cOper) converte o prefixo de 2 digitos antes do SEEK.

*-- Linhas 1974 a 1992:
1974:     *
1975:     * USE IN fecha o alias mesmo com buffer sujo; TABLEREVERT so eh valido com
1976:     * buffering ligado e aqui os cursores nascem com Buffering = 1 (default de
1977:     * CREATE CURSOR / SELECT ... INTO CURSOR), onde ele dispara o erro 1586 -
1978:     * CLAUDE.md regra #52.
1979:     *==========================================================================
1980:     PROCEDURE Destroy()
1981:         IF USED("cursor_4c_Etiquetas")
1982:             USE IN cursor_4c_Etiquetas
1983:         ENDIF
1984: 
1985:         *-- Cursores de apoio da gravacao (SigCdNec/SigCdPam/SigCdPac/SigCdOpe/
1986:         *-- SigCdPro/SigOpEtq). Os metodos do BO ja os fecham no caminho
1987:         *-- normal; aqui eh a rede de seguranca para quando um deles abortar
1988:         *-- com o alias aberto.
1989:         IF USED("cursor_4c_Nec")
1990:             USE IN cursor_4c_Nec
1991:         ENDIF
1992: 

