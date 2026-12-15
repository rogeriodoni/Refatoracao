# CODE REVIEW - PASS GRID: Grid/Cursor Configuration

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Grid/Cursor Configuration**.

## PROBLEMAS DETECTADOS (1)
- [GRID-RECORDSOURCE-AUTOBIND] Linha 509: RecordSource reatribuido mas ControlSource NAO redefinido nas proximas linhas. VFP faz auto-bind pela ordem dos campos do cursor, ignorando ControlSource anterior. CORRIGIR: Re-definir .ControlSource de TODAS as colunas APOS .RecordSource = ...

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigIdVfn.prg) - TRECHOS RELEVANTES PARA PASS GRID (2036 linhas total):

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

*-- Linhas 394 a 448:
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
417:             SET NULL ON
418:             CREATE CURSOR cursor_4c_Enc (Dopps C(20), Numps N(10))
419:             SET NULL OFF
420:             INDEX ON Dopps + STR(Numps, 10) TAG cur4cEnc
421:             SET ORDER TO
422:             APPEND BLANK
423:         ENDIF
424: 
425:         IF !USED("cursor_4c_Dados")
426:             SET NULL ON
427:             CREATE CURSOR cursor_4c_Dados ( ;
428:                 CodBarra N(8),    CPros    C(14),  Dopes   C(20), ;
429:                 Numes    N(6),    Qtde     N(12,3), ;
430:                 QtdeLido N(12,3), Nops     N(10), ;
431:                 Grupods  C(10),   Contads  C(10), ;
432:                 GrupoOs  C(10),   ContaOs  C(10))
433:             SET NULL OFF
434:             INDEX ON Grupods + Contads TAG GruConta
435:             INDEX ON CodBarra          TAG CodBarra
436:         ENDIF
437:     ENDPROC
438: 
439:     *==========================================================================
440:     * CarregarOperacoes
441:     * Cache local de SigCdOpd (legado: crSigCdOpd), usado pela validacao do
442:     * codigo de barras em ValidarLeitura. Indexado por Dopps (codigo alfa da
443:     * operacao, nao usado nesta fase) e por Ndopps (codigo numerico de 2
444:     * digitos lido no inicio do codigo de barras - legado:
445:     * Set Order To NDopps / Seek(_Chave)).
446:     *==========================================================================
447:     PROTECTED PROCEDURE CarregarOperacoes()
448:         LOCAL loc_lSucesso

*-- Linhas 466 a 543:
466:     * Geometria, fontes, cores e larguras de coluna transcritas do dump.
467:     *
468:     * Ordem canonica do bind (CLAUDE.md regra #41 / Problema 48): fontes e
469:     * propriedades do GRID -> ColumnCount -> RecordSource -> ControlSource ->
470:     * Width -> Header1.Caption. Mexer em RecordSource (ou na fonte do grid)
471:     * DEPOIS de definir as larguras faz o VFP9 recalcular tudo para o default
472:     * 90 e a grade abre fora do tamanho do SCX.
473:     *
474:     * Column.ReadOnly vai DEPOIS de Grid.ReadOnly, que propaga para as colunas
475:     * e sobrescreveria o valor (CLAUDE.md regra #18).
476:     *==========================================================================
477:     PROTECTED PROCEDURE ConfigurarGrade()
478:         LOCAL loc_oGrid, loc_cDynForeColor
479: 
480:         *-- DynamicForeColor do legado: linha ja lida sai em azul
481:         *-- Iif( TmpBaixa.QtdeLido#0, Rgb( 0,0,255 ), Rgb( 0,0,0 ) )
482:         loc_cDynForeColor = "IIF(cursor_4c_Dados.QtdeLido <> 0, " + ;
483:                             "RGB(0, 0, 255), RGB(0, 0, 0))"
484: 
485:         THIS.AddObject("grd_4c_Dados", "Grid")
486:         loc_oGrid = THIS.grd_4c_Dados
487: 
488:         WITH loc_oGrid
489:             .Top               = 202
490:             .Left              = 91
491:             .Width             = 507
492:             .Height            = 242
493:             .FontName          = "Tahoma"
494:             .FontSize          = 8
495:             .AllowHeaderSizing = .F.
496:             .AllowRowSizing    = .F.
497:             *-- RecordMark/DeleteMark = .F.: padrao obrigatorio das grades
498:             *-- criadas por AddObject em form OPERACIONAL (o legado nao
499:             *-- declara RecordMark, herdando .T. do grid base)
500:             .RecordMark        = .F.
501:             .DeleteMark        = .F.
502:             .Panel             = 1
503:             .ReadOnly          = .T.
504:             .RowHeight         = 17
505:             .ScrollBars        = 2
506:             .TabIndex          = 6
507:             .GridLineColor     = RGB(238, 238, 238)
508:             .ColumnCount       = 5
509:             .RecordSource      = "cursor_4c_Dados"
510:             .Visible           = .T.
511:         ENDWITH
512: 
513:         *-- Coluna 1: Codigo de Barras
514:         WITH loc_oGrid.Column1
515:             .ControlSource     = "cursor_4c_Dados.CodBarra"
516:             .Width             = 75
517:             .FontName          = "Tahoma"
518:             .FontSize          = 8
519:             .Movable           = .F.
520:             .Resizable         = .F.
521:             .ReadOnly          = .T.
522:             .Visible           = .T.
523:             .DynamicForeColor  = loc_cDynForeColor
524:             .Header1.Caption   = "C" + CHR(243) + "d. Barra"
525:             .Header1.Alignment = 2
526:             .Header1.FontName  = "Tahoma"
527:             .Header1.FontSize  = 8
528:             .Header1.ForeColor = RGB(36, 84, 155)
529:             WITH .Text1
530:                 .FontName    = "Tahoma"
531:                 .FontSize    = 8
532:                 .BorderStyle = 0
533:                 .Margin      = 0
534:                 .ReadOnly    = .T.
535:                 .ForeColor   = RGB(0, 0, 0)
536:                 .BackColor   = RGB(255, 255, 255)
537:                 .Visible     = .T.
538:             ENDWITH
539:         ENDWITH
540: 
541:         *-- Coluna 2: Produto
542:         WITH loc_oGrid.Column2
543:             .ControlSource     = "cursor_4c_Dados.CPros"

*-- Linhas 549 a 571:
549:             .ReadOnly          = .T.
550:             .Visible           = .T.
551:             .DynamicForeColor  = loc_cDynForeColor
552:             .Header1.Caption   = "Produto"
553:             .Header1.Alignment = 2
554:             .Header1.FontName  = "Tahoma"
555:             .Header1.FontSize  = 8
556:             .Header1.ForeColor = RGB(36, 84, 155)
557:             WITH .Text1
558:                 .FontName    = "Tahoma"
559:                 .FontSize    = 8
560:                 .BorderStyle = 0
561:                 .Margin      = 0
562:                 .ReadOnly    = .T.
563:                 .ForeColor   = RGB(0, 0, 0)
564:                 .BackColor   = RGB(255, 255, 255)
565:                 .Visible     = .T.
566:             ENDWITH
567:         ENDWITH
568: 
569:         *-- Coluna 3: Operacao de origem da etiqueta
570:         WITH loc_oGrid.Column3
571:             .ControlSource     = "cursor_4c_Dados.Dopes"

*-- Linhas 577 a 599:
577:             .ReadOnly          = .T.
578:             .Visible           = .T.
579:             .DynamicForeColor  = loc_cDynForeColor
580:             .Header1.Caption   = "Opera" + CHR(231) + CHR(227) + "o"
581:             .Header1.Alignment = 2
582:             .Header1.FontName  = "Tahoma"
583:             .Header1.FontSize  = 8
584:             .Header1.ForeColor = RGB(36, 84, 155)
585:             WITH .Text1
586:                 .FontName    = "Tahoma"
587:                 .FontSize    = 8
588:                 .BorderStyle = 0
589:                 .Margin      = 0
590:                 .ReadOnly    = .T.
591:                 .ForeColor   = RGB(0, 0, 0)
592:                 .BackColor   = RGB(255, 255, 255)
593:                 .Visible     = .T.
594:             ENDWITH
595:         ENDWITH
596: 
597:         *-- Coluna 4: Numero da operacao de origem
598:         WITH loc_oGrid.Column4
599:             .ControlSource     = "cursor_4c_Dados.Numes"

*-- Linhas 605 a 627:
605:             .ReadOnly          = .T.
606:             .Visible           = .T.
607:             .DynamicForeColor  = loc_cDynForeColor
608:             .Header1.Caption   = "N" + CHR(250) + "mero"
609:             .Header1.Alignment = 2
610:             .Header1.FontName  = "Tahoma"
611:             .Header1.FontSize  = 8
612:             .Header1.ForeColor = RGB(36, 84, 155)
613:             WITH .Text1
614:                 .FontName    = "Tahoma"
615:                 .FontSize    = 8
616:                 .BorderStyle = 0
617:                 .Margin      = 0
618:                 .ReadOnly    = .T.
619:                 .ForeColor   = RGB(0, 0, 0)
620:                 .BackColor   = RGB(255, 255, 255)
621:                 .Visible     = .T.
622:             ENDWITH
623:         ENDWITH
624: 
625:         *-- Coluna 5: Quantidade lida
626:         WITH loc_oGrid.Column5
627:             .ControlSource     = "cursor_4c_Dados.QtdeLido"

*-- Linhas 633 a 655:
633:             .ReadOnly          = .T.
634:             .Visible           = .T.
635:             .DynamicForeColor  = loc_cDynForeColor
636:             .Header1.Caption   = "Qtde."
637:             .Header1.Alignment = 2
638:             .Header1.FontName  = "Tahoma"
639:             .Header1.FontSize  = 8
640:             .Header1.ForeColor = RGB(36, 84, 155)
641:             WITH .Text1
642:                 .FontName    = "Tahoma"
643:                 .FontSize    = 8
644:                 .BorderStyle = 0
645:                 .Margin      = 0
646:                 .ReadOnly    = .T.
647:                 .ForeColor   = RGB(0, 0, 0)
648:                 .BackColor   = RGB(255, 255, 255)
649:                 .Visible     = .T.
650:             ENDWITH
651:         ENDWITH
652:     ENDPROC
653: 
654:     *==========================================================================
655:     * ConfigurarBotoesAcao

*-- Linhas 730 a 749:
730:     * PADR explicito em cada parte - ALLTRIM encurtaria a chave, o SELECT
731:     * devolveria ZERO linhas sem erro nenhum e a grade ficaria sempre vazia.
732:     *
733:     * ZAP (e nao USE IN + CREATE CURSOR) preserva a estrutura do cursor e,
734:     * com ela, RecordSource / ControlSource / DynamicForeColor da grade. Nao
735:     * precisa de guarda de SAFETY porque FormBase.Init() ja executa
736:     * SET SAFETY OFF dentro da datasession privada deste form.
737:     *==========================================================================
738:     PROCEDURE CarregarDados()
739:         LOCAL loc_lSucesso, loc_cChave, loc_nQtEti, loc_oErro
740:         loc_lSucesso = .F.
741: 
742:         TRY
743:             SELECT cursor_4c_Dados
744:             ZAP
745: 
746:             SELECT cursor_4c_Enc
747:             GO TOP
748: 
749:             loc_cChave = PADR(go_4c_Sistema.cCodEmpresa, 3) + ;

*-- Linhas 817 a 836:
817:             GO TOP IN cursor_4c_Dados
818:         ENDIF
819: 
820:         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
821:             THIS.grd_4c_Dados.Refresh()
822:         ENDIF
823:     ENDPROC
824: 
825:     *==========================================================================
826:     * ValidarLeitura
827:     * Legado: Get_Leitura.Valid + Get_Leitura.LostFocus (combinados num unico
828:     * handler de LostFocus - CLAUDE.md regra #47).
829:     *
830:     *   _Oper = Left(Alltrim(This.Value), 2)
831:     *   Set Order To NDopps / Seek(_Chave) / Etiqs <> 1 -> "Operacao Invalida"
832:     *   _Numes = Val(Right(Alltrim(This.Value), 10))
833:     *   Zap + Append Blank em TmpEnc com Dopps/Numps, chama CarregaBars()
834:     *
835:     * cursor_4c_Opd.Ndopps eh numeric(3,0) (CLAUDE.md regra #42/schema.sql) -
836:     * VAL(loc_cOper) converte o prefixo de 2 digitos antes do SEEK.

*-- Linhas 1978 a 1996:
1978:     *
1979:     * USE IN fecha o alias mesmo com buffer sujo; TABLEREVERT so eh valido com
1980:     * buffering ligado e aqui os cursores nascem com Buffering = 1 (default de
1981:     * CREATE CURSOR / SELECT ... INTO CURSOR), onde ele dispara o erro 1586 -
1982:     * CLAUDE.md regra #52.
1983:     *==========================================================================
1984:     PROCEDURE Destroy()
1985:         IF USED("cursor_4c_Etiquetas")
1986:             USE IN cursor_4c_Etiquetas
1987:         ENDIF
1988: 
1989:         *-- Cursores de apoio da gravacao (SigCdNec/SigCdPam/SigCdPac/SigCdOpe/
1990:         *-- SigCdPro/SigOpEtq). Os metodos do BO ja os fecham no caminho
1991:         *-- normal; aqui eh a rede de seguranca para quando um deles abortar
1992:         *-- com o alias aberto.
1993:         IF USED("cursor_4c_Nec")
1994:             USE IN cursor_4c_Nec
1995:         ENDIF
1996: 

