# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (4)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'EMPDOPNUMS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CIDCHAVES, EMPDNPS, QTDELIDO, ORIGEMS, CBARS, CONTAS, DTMOVS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DOPES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CIDCHAVES, EMPDNPS, QTDELIDO, ORIGEMS, CBARS, CONTAS, DTMOVS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CPROS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CIDCHAVES, EMPDNPS, QTDELIDO, ORIGEMS, CBARS, CONTAS, DTMOVS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ETIQS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CIDCHAVES, EMPDNPS, QTDELIDO, ORIGEMS, CBARS, CONTAS, DTMOVS

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES SQL
- [GRID-SQL] Campos no ControlSource que nao existem no CREATE CURSOR/SELECT
- [SQL-COLUNA] Nomes de colunas que NAO existem na tabela (validado contra banco real)
  - A mensagem mostra colunas VALIDAS - usar nome EXATO
  - Se sugere "voce quis dizer 'X'?", usar X
- [SQL-TABELA] Tabela inventada que nao existe no original
- [SQL-ASPAS] Aspas duplicadas ou concatenacao sem EscaparSQL
  - EscaparSQL() JA retorna com aspas. FormatarDataSQL() idem.
- [SQL-FILTRO-INVENTADO] Condicao WHERE inventada pela LLM - REMOVER
- [TRANSACAO-AVULSA] COMMIT/ROLLBACK sem BEGIN TRANSACTION - REMOVER

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos

### LINHAS SQL/CONTROLSOURCE DO CODIGO ORIGINAL (referencia):
  DeleteMark = .F.
  Column1.ControlSource = "CodBarra"
  Column2.ControlSource = "CPros"
  Column3.ControlSource = "Dopes"
  Column4.ControlSource = "Numes"
  Column5.ControlSource = "QtdeLido"
Select TmpBaixa
Select TmpEnc
Select crSigOpEtq
		Insert Into TmpBaixa (CodBarra, CPros, Dopes, Numes, Qtde, Nops, QtdeLido, GrupoOs, ContaOs) ;
Select TmpBaixa
lcQryEest = [Select * From SigMvCab Where cIdChaves = ?pIds]
		Select crSigCdOpd
			.Column1.ControlSource = 'TmpBaixa.CodBarra'
			.Column2.ControlSource = 'TmpBaixa.Cpros'
			.Column3.ControlSource = 'TmpBaixa.Dopes'
			.Column4.ControlSource = 'TmpBaixa.Numes'
			.Column5.ControlSource = 'TmpBaixa.QtdeLido'
	Select crSigCdOpd
	If Not Seek(_Chave) Or (crSigCdOpd.Etiqs <> 1)
		Select TmpEnc
Select TmpBaixa
Select TmpEnc
lcSql = [Select GrupoDs, ContaDs From SigCdNec Where EmpDnPs = ']+lcEDN+[']
=ThisForm.Podatamgr.Sqlexecute(lcSql,'TmpNens')
Select TmpBaixa
	Select TmpBaixa
Select xGrava
Select Distinct Grupods, Contads ;
  From TmpBaixa ;
Select xCabec
	Insert Into crSigMvCab (Emps, Dopes, Numes, MascNum, Datas, Datars, Usuars, Grupoos, Contaos, ;
	Select TmpBaixa
		Insert Into crSigMvItn (CItens, Emps, Dopes, Numes, CPros, Qtds, Cunis, DPros, Opers, ;
		Insert Into crSigMvHst (Usuars, Datas, Datars, Emps, Empos, Dopes, Numes, Cpros, Qtds, Opers, Grupos, Estos, ;
		Insert Into crSigMvHst (Usuars, Datas, Datars, Emps, Empos, Dopes, Numes, Cpros, Qtds, Opers, Grupos, Estos, ;
		lcQuery = [Update SigOpEtq ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpEtq') < 1)
Select Min(Datas) as Datas From CrSigMvCab Into Cursor TmpGdm
If Not ThisForm.poDataMgr.Update('crSigMvCab')
	=MessageBox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conexão (Update - crSigMvCab)')
	If Not ThisForm.poDataMgr.Update('crSigMvItn')
		=MessageBox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conexão (Update - crSigMvItn)')
	If Not ThisForm.poDataMgr.Update('crSigMvHst')
		=MessageBox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conexão (Update - crSigMvHst)')

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigIdVfn.prg) - TRECHOS RELEVANTES PARA PASS SQL (2036 linhas total):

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

*-- Linhas 394 a 442:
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

*-- Linhas 450 a 484:
450: 
451:         IF THIS.this_oBusinessObject.BuscarOperacoes()
452:             IF USED("cursor_4c_Opd")
453:                 SELECT cursor_4c_Opd
454:                 INDEX ON Dopps  TAG c4cOpdDps
455:                 INDEX ON Ndopps TAG c4cOpdNds
456:                 loc_lSucesso = .T.
457:             ENDIF
458:         ENDIF
459: 
460:         RETURN loc_lSucesso
461:     ENDPROC
462: 
463:     *==========================================================================
464:     * ConfigurarGrade
465:     * Grade de etiquetas conferidas (SIGIDVFN.Grade no legado).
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

*-- Linhas 494 a 530:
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

*-- Linhas 540 a 558:
540: 
541:         *-- Coluna 2: Produto
542:         WITH loc_oGrid.Column2
543:             .ControlSource     = "cursor_4c_Dados.CPros"
544:             .Width             = 108
545:             .FontName          = "Tahoma"
546:             .FontSize          = 8
547:             .Movable           = .F.
548:             .Resizable         = .F.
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

*-- Linhas 568 a 586:
568: 
569:         *-- Coluna 3: Operacao de origem da etiqueta
570:         WITH loc_oGrid.Column3
571:             .ControlSource     = "cursor_4c_Dados.Dopes"
572:             .Width             = 154
573:             .FontName          = "Tahoma"
574:             .FontSize          = 8
575:             .Movable           = .F.
576:             .Resizable         = .F.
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

*-- Linhas 596 a 614:
596: 
597:         *-- Coluna 4: Numero da operacao de origem
598:         WITH loc_oGrid.Column4
599:             .ControlSource     = "cursor_4c_Dados.Numes"
600:             .Width             = 61
601:             .FontName          = "Tahoma"
602:             .FontSize          = 8
603:             .Movable           = .F.
604:             .Resizable         = .F.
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

*-- Linhas 624 a 642:
624: 
625:         *-- Coluna 5: Quantidade lida
626:         WITH loc_oGrid.Column5
627:             .ControlSource     = "cursor_4c_Dados.QtdeLido"
628:             .Width             = 75
629:             .FontName          = "Tahoma"
630:             .FontSize          = 8
631:             .Movable           = .F.
632:             .Resizable         = .F.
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

*-- Linhas 727 a 823:
727:     *
728:     * A chave de SigOpEtq eh POSICIONAL (CLAUDE.md regra #42):
729:     *   empdopnums char(29) = emps char(3) + dopes char(20) + Str(numes, 6)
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
750:                          PADR(cursor_4c_Enc.Dopps, 20) + ;
751:                          STR(cursor_4c_Enc.Numps, 6)
752: 
753:             IF THIS.this_oBusinessObject.BuscarEtiquetas(loc_cChave)
754:                 IF USED("cursor_4c_Etiquetas")
755:                     SELECT cursor_4c_Etiquetas
756:                     SCAN
757:                         loc_nQtEti = TratarNulo(cursor_4c_Etiquetas.qtds, 0)
758: 
759:                         IF loc_nQtEti <> 0
760:                             INSERT INTO cursor_4c_Dados ;
761:                                 (CodBarra, CPros, Dopes, Numes, Qtde, Nops, ;
762:                                  QtdeLido, GrupoOs, ContaOs) ;
763:                                 VALUES ( ;
764:                                  TratarNulo(cursor_4c_Etiquetas.cbars,  0), ;
765:                                  TratarNulo(cursor_4c_Etiquetas.cpros,  ""), ;
766:                                  TratarNulo(cursor_4c_Etiquetas.dopeos, ""), ;
767:                                  TratarNulo(cursor_4c_Etiquetas.numeos, 0), ;
768:                                  loc_nQtEti, ;
769:                                  TratarNulo(cursor_4c_Etiquetas.nops,   0), ;
770:                                  loc_nQtEti, ;
771:                                  TratarNulo(cursor_4c_Etiquetas.grupos, ""), ;
772:                                  TratarNulo(cursor_4c_Etiquetas.contas, ""))
773: 
774:                             *-- INSERT INTO troca a area de trabalho corrente:
775:                             *-- voltar ao cursor de origem para o SCAN seguir
776:                             SELECT cursor_4c_Etiquetas
777:                         ENDIF
778:                     ENDSCAN
779:                 ENDIF
780: 
781:                 loc_lSucesso = .T.
782:             ENDIF
783: 
784:             THIS.AtualizarGrade()
785: 
786:             SELECT cursor_4c_Dados
787:             IF EOF()
788:                 MsgAviso("Nenhuma Etiqueta Selecionada Nesta Opera" + ;
789:                          CHR(231) + CHR(227) + "o!!!", ;
790:                          "Aten" + CHR(231) + CHR(227) + "o")
791:             ELSE
792:                 THIS.cmd_4c_Ok.Enabled = .T.
793:             ENDIF
794: 
795:         CATCH TO loc_oErro
796:             loc_lSucesso = .F.
797:             MsgErro(loc_oErro.Message + CHR(13) + ;
798:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
799:                     "Procedure: " + loc_oErro.Procedure, ;
800:                     "Erro em FormSigIdVfn.CarregarDados")
801:         ENDTRY
802: 
803:         RETURN loc_lSucesso
804:     ENDPROC
805: 
806:     *==========================================================================
807:     * AtualizarGrade
808:     * Funil unico de repintura (legado: Select TmpBaixa / Go Top /
809:     * ThisForm.Grade.Refresh em Get_Leitura.LostFocus).
810:     *
811:     * Grade ligada a cursor nao passa a exibir sozinha as linhas inseridas
812:     * depois: sem GO TOP + Refresh ela fica visualmente VAZIA com o cursor
813:     * cheio (CLAUDE.md regra #21).
814:     *==========================================================================
815:     PROCEDURE AtualizarGrade()
816:         IF USED("cursor_4c_Dados")
817:             GO TOP IN cursor_4c_Dados
818:         ENDIF
819: 
820:         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
821:             THIS.grd_4c_Dados.Refresh()
822:         ENDIF
823:     ENDPROC

*-- Linhas 868 a 886:
868:                              CHR(225) + "lida!!!", "")
869:                 ELSE
870:                     IF loc_nNumes <> 0
871:                         SELECT cursor_4c_Enc
872:                         ZAP
873:                         APPEND BLANK
874:                         REPLACE Dopps WITH cursor_4c_Opd.Dopps, ;
875:                                 Numps WITH loc_nNumes IN cursor_4c_Enc
876: 
877:                         THIS.CarregarLista()
878:                     ENDIF
879:                 ENDIF
880:             ENDIF
881: 
882:         CATCH TO loc_oErro
883:             MsgErro(loc_oErro.Message + CHR(13) + ;
884:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
885:                     "Procedure: " + loc_oErro.Procedure, ;
886:                     "Erro em FormSigIdVfn.ValidarLeitura")

*-- Linhas 1193 a 1267:
1193:         loc_cFiltro = ""
1194: 
1195:         IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(ALLTRIM(par_cGrupo))
1196:             loc_cFiltro = "grupos = " + EscaparSQL(ALLTRIM(par_cGrupo))
1197:         ENDIF
1198: 
1199:         RETURN loc_cFiltro
1200:     ENDFUNC
1201: 
1202:     *==========================================================================
1203:     * BuscarExato - match EXATO de codigo/descricao na tabela de lookup
1204:     * Devolve .T. e deixa o par encontrado em this_cLkpCod / this_cLkpDesc.
1205:     * Cursor proprio (cursor_4c_LkpExato) para nao tocar nos cursores da grade.
1206:     *==========================================================================
1207:     PROTECTED FUNCTION BuscarExato(par_cTabela, par_cCampoCod, par_cCampoDesc, ;
1208:                                    par_cCampoBusca, par_cValor, par_cFiltroExtra)
1209:         LOCAL loc_cSQL, loc_nResultado, loc_lAchou, loc_oErro
1210: 
1211:         loc_lAchou         = .F.
1212:         THIS.this_cLkpCod  = ""
1213:         THIS.this_cLkpDesc = ""
1214: 
1215:         TRY
1216:             IF USED("cursor_4c_LkpExato")
1217:                 USE IN SELECT("cursor_4c_LkpExato")
1218:             ENDIF
1219: 
1220:             loc_cSQL = "SELECT TOP 1 " + par_cCampoCod + " AS Cods, " + ;
1221:                        par_cCampoDesc + " AS Descs" + ;
1222:                        " FROM " + par_cTabela + ;
1223:                        " WHERE " + par_cCampoBusca + " = " + ;
1224:                        EscaparSQL(ALLTRIM(par_cValor))
1225: 
1226:             IF VARTYPE(par_cFiltroExtra) = "C" AND !EMPTY(par_cFiltroExtra)
1227:                 loc_cSQL = loc_cSQL + " AND (" + par_cFiltroExtra + ")"
1228:             ENDIF
1229: 
1230:             loc_cSQL = loc_cSQL + " ORDER BY " + par_cCampoCod
1231: 
1232:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LkpExato")
1233: 
1234:             IF loc_nResultado > 0 AND USED("cursor_4c_LkpExato") ;
1235:                AND RECCOUNT("cursor_4c_LkpExato") > 0
1236:                 SELECT cursor_4c_LkpExato
1237:                 GO TOP
1238:                 THIS.this_cLkpCod  = ALLTRIM(NVL(cursor_4c_LkpExato.Cods, ""))
1239:                 THIS.this_cLkpDesc = ALLTRIM(NVL(cursor_4c_LkpExato.Descs, ""))
1240:                 loc_lAchou = .T.
1241:             ENDIF
1242: 
1243:             IF USED("cursor_4c_LkpExato")
1244:                 USE IN SELECT("cursor_4c_LkpExato")
1245:             ENDIF
1246:         CATCH TO loc_oErro
1247:             MsgErro(loc_oErro.Message + CHR(13) + ;
1248:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1249:                     "Procedure: " + loc_oErro.Procedure, ;
1250:                     "Erro em FormSigIdVfn.BuscarExato")
1251:             IF USED("cursor_4c_LkpExato")
1252:                 USE IN SELECT("cursor_4c_LkpExato")
1253:             ENDIF
1254:         ENDTRY
1255: 
1256:         RETURN loc_lAchou
1257:     ENDFUNC
1258: 
1259:     *==========================================================================
1260:     * TemAcessoGrupo / TemAcessoConta - checagem de permissao do legado
1261:     * fAcessoContab / fAcessoContas chamadas SEM os TextBox: nesse modo nao ha
1262:     * UI nem auto-preenchimento, apenas o cruzamento SigSyAgc/SigCdAcG/SigCdAcc
1263:     * que decide o que o usuario enxerga. Falha ao avaliar a permissao NEGA o
1264:     * acesso (nunca libera em silencio) e o erro eh exibido (regra #9).
1265:     *==========================================================================
1266:     PROTECTED FUNCTION TemAcessoGrupo(par_cGrupo)
1267:         LOCAL loc_lTem, loc_cUsuario, loc_oErro

*-- Linhas 1383 a 1404:
1383:     *      -> SetFocus(Get_Leitura) + aborta
1384:     *   3) lcEDN  = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)
1385:     *      lcNota = Transform(TmpEnc.Numps, "@L 999999")
1386:     *      Select GrupoDs, ContaDs From SigCdNec Where EmpDnPs = lcEDN
1387:     *   4) Scan em TmpBaixa validando cada etiqueta e marcando o destino
1388:     *   5) Falhou -> Zap TmpBaixa, limpa Get_Leitura, SetFocus, aborta
1389:     *   6) Gravacao (SigMvCab/SigMvItn/SigMvHst + Update SigOpEtq) e Release
1390:     *
1391:     * NENHUM RETURN dentro do TRY (CLAUDE.md regra #1): os "Return 0" do
1392:     * legado viram o encadeamento de IF loc_lSegue, e o RETURN unico fica
1393:     * depois do ENDTRY.
1394:     *
1395:     * PASSO 1.5 (acrescimo ao legado, exigido pela regra do projeto "NUNCA
1396:     * reportar sucesso quando nao houve o que gravar" - Erro148): com a grade
1397:     * sem nenhuma linha de QtdeLido <> 0, o legado percorria o Scan sem
1398:     * reprovar nada, montava um xCabec VAZIO, nao gravava NADA e ainda assim
1399:     * fechava a tela - o usuario saia convencido de ter gravado. Aqui a
1400:     * contagem eh feita ANTES da confirmacao, para nao perguntar ao usuario
1401:     * sobre uma gravacao que nao tem conteudo.
1402:     *==========================================================================
1403:     PROCEDURE BtnOkClickExec()
1404:         LOCAL loc_lSegue, loc_cGrupo, loc_cConta, loc_cEmpDnPs, loc_cNota

*-- Linhas 1435 a 1453:
1435:                 loc_nLinhas = 0
1436: 
1437:                 IF USED("cursor_4c_Dados")
1438:                     SELECT cursor_4c_Dados
1439:                     loc_nRecAnt = RECNO()
1440:                     COUNT FOR QtdeLido <> 0 TO loc_nLinhas
1441: 
1442:                     *-- COUNT deixa o ponteiro em EOF: repor para a grade nao
1443:                     *-- mudar de linha por causa da contagem
1444:                     IF BETWEEN(loc_nRecAnt, 1, RECCOUNT())
1445:                         GO loc_nRecAnt
1446:                     ELSE
1447:                         GO TOP
1448:                     ENDIF
1449:                 ENDIF
1450: 
1451:                 IF loc_nLinhas = 0
1452:                     MsgAviso("Nenhuma Etiqueta conferida para gravar!!!", ;
1453:                              "Aten" + CHR(231) + CHR(227) + "o")

*-- Linhas 1469 a 1514:
1469: 
1470:             *-- 3) Chave e numero da nota da operacao conferida
1471:             IF loc_lSegue
1472:                 SELECT cursor_4c_Enc
1473:                 GO TOP
1474: 
1475:                 *-- Chave POSICIONAL de SigCdNec (CLAUDE.md regra #42):
1476:                 *--   empdnps char(33) = emps char(3) + dopes char(20) +
1477:                 *--                      Str(numps, 10)
1478:                 *-- 3 + 20 + 10 = 33. PADR explicito em cada parte: com
1479:                 *-- ALLTRIM a chave encurta, o SELECT devolve ZERO linhas sem
1480:                 *-- erro nenhum e TODA etiqueta seria recusada como
1481:                 *-- "ja foi Movimentada".
1482:                 loc_cEmpDnPs = PADR(go_4c_Sistema.cCodEmpresa, 3) + ;
1483:                                PADR(cursor_4c_Enc.Dopps, 20) + ;
1484:                                STR(cursor_4c_Enc.Numps, 10)
1485: 
1486:                 *-- lcNota = Transform(TmpEnc.Numps, "@L 999999") - 6 digitos
1487:                 *-- com zeros a esquerda, que eh a largura de SigMvCab.notas
1488:                 loc_cNota = TRANSFORM(cursor_4c_Enc.Numps, "@L 999999")
1489: 
1490:                 IF !THIS.this_oBusinessObject.BuscarDestinoEncerramento(loc_cEmpDnPs)
1491:                     *-- Falha de SQL: o BO ja exibiu a mensagem
1492:                     loc_lSegue = .F.
1493:                 ENDIF
1494:             ENDIF
1495: 
1496:             *-- 4) e 5) Validacao etiqueta a etiqueta
1497:             IF loc_lSegue
1498:                 IF !THIS.ValidarEtiquetasConferencia(loc_cGrupo, loc_cConta)
1499:                     *-- Legado: Select TmpBaixa / Zap / Get_Leitura.Value = ""
1500:                     *-- / Get_Leitura.SetFocus / Return 0 - a conferencia
1501:                     *-- inteira eh descartada e o operador recomeca lendo a
1502:                     *-- operacao de novo. Esse ramo eh o BtnCancelarClick.
1503:                     THIS.BtnCancelarClick()
1504:                     THIS.txt_4c_Leitura.SetFocus()
1505:                     loc_lSegue = .F.
1506:                 ENDIF
1507:             ENDIF
1508: 
1509:             *-- 6) Gravacao
1510:             IF loc_lSegue
1511:                 IF THIS.this_oBusinessObject.GravarConferencia(loc_cGrupo, ;
1512:                                                                loc_cConta, ;
1513:                                                                loc_cNota)
1514:                     *-- Legado: ThisForm.Release (sem mensagem de sucesso)

*-- Linhas 1543 a 1581:
1543:     * ValidarEtiquetasConferencia
1544:     * Transcricao do Scan de validacao do Ok.Click legado:
1545:     *
1546:     *   Select TmpBaixa
1547:     *   Scan
1548:     *       If ( GrupoOs + ContaOs = _lcGrupo + _lcConta )
1549:     *           MessageBox('A Etiqueta '+Str(CodBarra)+' ja esta no Estoque
1550:     *                       Informado!!!')  / llRetorno = .f. / Exit
1551:     *       If ( Grupoos + Contaos <> TmpNens.GrupoDs + TmpNens.ContaDs)
1552:     *           MessageBox('A Etiqueta '+Str(CodBarra)+' ja foi
1553:     *                       Movimentada!!!') / llRetorno = .f. / Exit
1554:     *       Replace GrupoDs With _lcGrupo, ContaDs With _lcConta In TmpBaixa
1555:     *   EndScan
1556:     *
1557:     * As DUAS comparacoes sao de chave POSICIONAL (grupo char(10) + conta
1558:     * char(10) = 20): PADR nas partes e o operador == (comparacao exata,
1559:     * imune a SET EXACT). No legado os dois lados ja vinham padronizados em
1560:     * char(10) porque os TextBox eram preenchidos a partir do cursor; aqui os
1561:     * lookups gravam o valor com ALLTRIM, e form com DataSession = 2 nasce com
1562:     * SET EXACT OFF - com "=" cru a comparacao mediria 20 caracteres contra 6
1563:     * e nunca casaria, liberando etiqueta que o legado recusa.
1564:     *
1565:     * O Replace eh o que marca o DESTINO de cada etiqueta, e eh por ele que a
1566:     * gravacao agrupa depois (Select Distinct Grupods, Contads); por isso roda
1567:     * aqui e nao no BO.
1568:     *
1569:     * PUBLIC: chamado por BtnOkClickExec e sem motivo para ser protegido
1570:     * (regra #51 - metodo chamado de fora nunca pode ser PROTECTED em nivel
1571:     * nenhum da heranca).
1572:     *==========================================================================
1573:     FUNCTION ValidarEtiquetasConferencia(par_cGrupo, par_cConta)
1574:         LOCAL loc_lRetorno, loc_cDestino, loc_cPrevisto, loc_cAtual, loc_cBarra
1575: 
1576:         loc_lRetorno = .T.
1577: 
1578:         IF !USED("cursor_4c_Dados")
1579:             RETURN .F.
1580:         ENDIF
1581: 

*-- Linhas 1590 a 1608:
1590:         loc_cPrevisto = PADR(ALLTRIM(THIS.this_oBusinessObject.this_cGrupoNec), 10) + ;
1591:                         PADR(ALLTRIM(THIS.this_oBusinessObject.this_cContaNec), 10)
1592: 
1593:         SELECT cursor_4c_Dados
1594:         SCAN
1595:             loc_cAtual = PADR(cursor_4c_Dados.GrupoOs, 10) + ;
1596:                          PADR(cursor_4c_Dados.ContaOs, 10)
1597:             loc_cBarra = ALLTRIM(STR(cursor_4c_Dados.CodBarra))
1598: 
1599:             IF loc_cAtual == loc_cDestino
1600:                 MsgAviso("A Etiqueta " + loc_cBarra + " j" + CHR(225) + ;
1601:                          " est" + CHR(225) + " no Estoque Informado!!!", ;
1602:                          "Aten" + CHR(231) + CHR(227) + "o")
1603:                 loc_lRetorno = .F.
1604:                 EXIT
1605:             ENDIF
1606: 
1607:             IF !(loc_cAtual == loc_cPrevisto)
1608:                 MsgAviso("A Etiqueta " + loc_cBarra + " j" + CHR(225) + ;

*-- Linhas 1653 a 1678:
1653:                 THIS.CriarCursores()
1654:             ENDIF
1655: 
1656:             SELECT cursor_4c_Enc
1657:             GO TOP
1658:             loc_cDopps = ALLTRIM(cursor_4c_Enc.Dopps)
1659:             loc_nNumps = TratarNulo(cursor_4c_Enc.Numps, 0)
1660: 
1661:             IF EMPTY(loc_cDopps) OR loc_nNumps = 0
1662:                 *-- Sem operacao lida: a grade fica vazia, sem consultar nada
1663:                 SELECT cursor_4c_Dados
1664:                 ZAP
1665:                 loc_lSucesso = .T.
1666:             ELSE
1667:                 loc_lSucesso = THIS.CarregarDados()
1668:             ENDIF
1669: 
1670:             THIS.AtualizarGrade()
1671: 
1672:         CATCH TO loc_oErro
1673:             loc_lSucesso = .F.
1674:             MsgErro(loc_oErro.Message + CHR(13) + ;
1675:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1676:                     "Procedure: " + loc_oErro.Procedure, ;
1677:                     "Erro em FormSigIdVfn.CarregarLista")
1678:         ENDTRY

*-- Linhas 1748 a 1766:
1748:     * para manter em sincronia.
1749:     *
1750:     * .Refresh() em cada controle porque o form tem DataSession = 2 e os
1751:     * TextBox nao tem ControlSource: sem Refresh o valor novo so apareceria no
1752:     * proximo repaint da janela.
1753:     *
1754:     * PROTECTED pelo mesmo motivo de FormParaBO - hook herdado de FormBase.
1755:     *==========================================================================
1756:     PROTECTED FUNCTION BOParaForm()
1757:         LOCAL loc_lSucesso, loc_oBO, loc_oErro
1758:         loc_lSucesso = .F.
1759: 
1760:         TRY
1761:             loc_oBO = THIS.this_oBusinessObject
1762: 
1763:             IF VARTYPE(loc_oBO) != "O"
1764:                 MsgErro("Business Object n" + CHR(227) + "o dispon" + ;
1765:                         CHR(237) + "vel.", ;
1766:                         "Erro em FormSigIdVfn.BOParaForm")

*-- Linhas 1822 a 1840:
1822:             ENDIF
1823: 
1824:             *-- Legado (Load): TmpEnc com UM registro em branco
1825:             SELECT cursor_4c_Enc
1826:             ZAP
1827:             APPEND BLANK
1828: 
1829:             *-- Com cursor_4c_Enc em branco, CarregarLista apenas esvazia a
1830:             *-- grade e repinta - sem consultar SigOpEtq
1831:             THIS.CarregarLista()
1832:             THIS.HabilitarCampos()
1833: 
1834:         CATCH TO loc_oErro
1835:             MsgErro(loc_oErro.Message + CHR(13) + ;
1836:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1837:                     "Procedure: " + loc_oErro.Procedure, ;
1838:                     "Erro em FormSigIdVfn.LimparCampos")
1839:         ENDTRY
1840:     ENDPROC

*-- Linhas 1849 a 1887:
1849:     * etiqueta eh recusada:
1850:     *
1851:     *   If Not llRetorno
1852:     *       Select TmpBaixa
1853:     *       Zap
1854:     *       Thisform.Get_Leitura.Value = ''
1855:     *       ThisForm.Get_Leitura.SetFocus
1856:     *       Return 0
1857:     *   EndIf
1858:     *
1859:     * Esse ramo esta aqui, nomeado e com um unico dono, e eh chamado por
1860:     * BtnOkClickExec. Grupo e conta de estoque NAO sao limpos - o legado so
1861:     * limpa a leitura, mantendo na tela o estoque que o operador escolheu para
1862:     * que ele apenas releia a operacao.
1863:     *
1864:     * PUBLIC (sem PROTECTED) porque eh chamado de fora da classe pelo harness
1865:     * de teste (CLAUDE.md regra #3/#51).
1866:     *==========================================================================
1867:     PROCEDURE BtnCancelarClick()
1868:         LOCAL loc_oErro
1869: 
1870:         TRY
1871:             IF USED("cursor_4c_Dados")
1872:                 SELECT cursor_4c_Dados
1873:                 ZAP
1874:             ENDIF
1875: 
1876:             THIS.txt_4c_Leitura.Value = ""
1877:             THIS.txt_4c_Leitura.Refresh()
1878: 
1879:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
1880:                 THIS.this_oBusinessObject.this_cLeitura = ""
1881:             ENDIF
1882: 
1883:             *-- Repinta a grade esvaziada (regra #21). NAO usa CarregarLista:
1884:             *-- cursor_4c_Enc continua com a operacao lida (o legado nao o
1885:             *-- zera aqui) e a carga seria refeita, desfazendo o descarte.
1886:             THIS.AtualizarGrade()
1887:             THIS.HabilitarCampos()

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

