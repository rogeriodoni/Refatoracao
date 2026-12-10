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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigIdVfn.prg) - TRECHOS RELEVANTES PARA PASS SQL (2032 linhas total):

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

*-- Linhas 446 a 480:
446: 
447:         IF THIS.this_oBusinessObject.BuscarOperacoes()
448:             IF USED("cursor_4c_Opd")
449:                 SELECT cursor_4c_Opd
450:                 INDEX ON Dopps  TAG c4cOpdDps
451:                 INDEX ON Ndopps TAG c4cOpdNds
452:                 loc_lSucesso = .T.
453:             ENDIF
454:         ENDIF
455: 
456:         RETURN loc_lSucesso
457:     ENDPROC
458: 
459:     *==========================================================================
460:     * ConfigurarGrade
461:     * Grade de etiquetas conferidas (SIGIDVFN.Grade no legado).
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

*-- Linhas 490 a 526:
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

*-- Linhas 536 a 554:
536: 
537:         *-- Coluna 2: Produto
538:         WITH loc_oGrid.Column2
539:             .ControlSource     = "cursor_4c_Dados.CPros"
540:             .Width             = 108
541:             .FontName          = "Tahoma"
542:             .FontSize          = 8
543:             .Movable           = .F.
544:             .Resizable         = .F.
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

*-- Linhas 564 a 582:
564: 
565:         *-- Coluna 3: Operacao de origem da etiqueta
566:         WITH loc_oGrid.Column3
567:             .ControlSource     = "cursor_4c_Dados.Dopes"
568:             .Width             = 154
569:             .FontName          = "Tahoma"
570:             .FontSize          = 8
571:             .Movable           = .F.
572:             .Resizable         = .F.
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

*-- Linhas 592 a 610:
592: 
593:         *-- Coluna 4: Numero da operacao de origem
594:         WITH loc_oGrid.Column4
595:             .ControlSource     = "cursor_4c_Dados.Numes"
596:             .Width             = 61
597:             .FontName          = "Tahoma"
598:             .FontSize          = 8
599:             .Movable           = .F.
600:             .Resizable         = .F.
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

*-- Linhas 620 a 638:
620: 
621:         *-- Coluna 5: Quantidade lida
622:         WITH loc_oGrid.Column5
623:             .ControlSource     = "cursor_4c_Dados.QtdeLido"
624:             .Width             = 75
625:             .FontName          = "Tahoma"
626:             .FontSize          = 8
627:             .Movable           = .F.
628:             .Resizable         = .F.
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

*-- Linhas 723 a 819:
723:     *
724:     * A chave de SigOpEtq eh POSICIONAL (CLAUDE.md regra #42):
725:     *   empdopnums char(29) = emps char(3) + dopes char(20) + Str(numes, 6)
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
746:                          PADR(cursor_4c_Enc.Dopps, 20) + ;
747:                          STR(cursor_4c_Enc.Numps, 6)
748: 
749:             IF THIS.this_oBusinessObject.BuscarEtiquetas(loc_cChave)
750:                 IF USED("cursor_4c_Etiquetas")
751:                     SELECT cursor_4c_Etiquetas
752:                     SCAN
753:                         loc_nQtEti = TratarNulo(cursor_4c_Etiquetas.qtds, 0)
754: 
755:                         IF loc_nQtEti <> 0
756:                             INSERT INTO cursor_4c_Dados ;
757:                                 (CodBarra, CPros, Dopes, Numes, Qtde, Nops, ;
758:                                  QtdeLido, GrupoOs, ContaOs) ;
759:                                 VALUES ( ;
760:                                  TratarNulo(cursor_4c_Etiquetas.cbars,  0), ;
761:                                  TratarNulo(cursor_4c_Etiquetas.cpros,  ""), ;
762:                                  TratarNulo(cursor_4c_Etiquetas.dopeos, ""), ;
763:                                  TratarNulo(cursor_4c_Etiquetas.numeos, 0), ;
764:                                  loc_nQtEti, ;
765:                                  TratarNulo(cursor_4c_Etiquetas.nops,   0), ;
766:                                  loc_nQtEti, ;
767:                                  TratarNulo(cursor_4c_Etiquetas.grupos, ""), ;
768:                                  TratarNulo(cursor_4c_Etiquetas.contas, ""))
769: 
770:                             *-- INSERT INTO troca a area de trabalho corrente:
771:                             *-- voltar ao cursor de origem para o SCAN seguir
772:                             SELECT cursor_4c_Etiquetas
773:                         ENDIF
774:                     ENDSCAN
775:                 ENDIF
776: 
777:                 loc_lSucesso = .T.
778:             ENDIF
779: 
780:             THIS.AtualizarGrade()
781: 
782:             SELECT cursor_4c_Dados
783:             IF EOF()
784:                 MsgAviso("Nenhuma Etiqueta Selecionada Nesta Opera" + ;
785:                          CHR(231) + CHR(227) + "o!!!", ;
786:                          "Aten" + CHR(231) + CHR(227) + "o")
787:             ELSE
788:                 THIS.cmd_4c_Ok.Enabled = .T.
789:             ENDIF
790: 
791:         CATCH TO loc_oErro
792:             loc_lSucesso = .F.
793:             MsgErro(loc_oErro.Message + CHR(13) + ;
794:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
795:                     "Procedure: " + loc_oErro.Procedure, ;
796:                     "Erro em FormSigIdVfn.CarregarDados")
797:         ENDTRY
798: 
799:         RETURN loc_lSucesso
800:     ENDPROC
801: 
802:     *==========================================================================
803:     * AtualizarGrade
804:     * Funil unico de repintura (legado: Select TmpBaixa / Go Top /
805:     * ThisForm.Grade.Refresh em Get_Leitura.LostFocus).
806:     *
807:     * Grade ligada a cursor nao passa a exibir sozinha as linhas inseridas
808:     * depois: sem GO TOP + Refresh ela fica visualmente VAZIA com o cursor
809:     * cheio (CLAUDE.md regra #21).
810:     *==========================================================================
811:     PROCEDURE AtualizarGrade()
812:         IF USED("cursor_4c_Dados")
813:             GO TOP IN cursor_4c_Dados
814:         ENDIF
815: 
816:         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
817:             THIS.grd_4c_Dados.Refresh()
818:         ENDIF
819:     ENDPROC

*-- Linhas 864 a 882:
864:                              CHR(225) + "lida!!!", "")
865:                 ELSE
866:                     IF loc_nNumes <> 0
867:                         SELECT cursor_4c_Enc
868:                         ZAP
869:                         APPEND BLANK
870:                         REPLACE Dopps WITH cursor_4c_Opd.Dopps, ;
871:                                 Numps WITH loc_nNumes IN cursor_4c_Enc
872: 
873:                         THIS.CarregarLista()
874:                     ENDIF
875:                 ENDIF
876:             ENDIF
877: 
878:         CATCH TO loc_oErro
879:             MsgErro(loc_oErro.Message + CHR(13) + ;
880:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
881:                     "Procedure: " + loc_oErro.Procedure, ;
882:                     "Erro em FormSigIdVfn.ValidarLeitura")

*-- Linhas 1189 a 1263:
1189:         loc_cFiltro = ""
1190: 
1191:         IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(ALLTRIM(par_cGrupo))
1192:             loc_cFiltro = "grupos = " + EscaparSQL(ALLTRIM(par_cGrupo))
1193:         ENDIF
1194: 
1195:         RETURN loc_cFiltro
1196:     ENDFUNC
1197: 
1198:     *==========================================================================
1199:     * BuscarExato - match EXATO de codigo/descricao na tabela de lookup
1200:     * Devolve .T. e deixa o par encontrado em this_cLkpCod / this_cLkpDesc.
1201:     * Cursor proprio (cursor_4c_LkpExato) para nao tocar nos cursores da grade.
1202:     *==========================================================================
1203:     PROTECTED FUNCTION BuscarExato(par_cTabela, par_cCampoCod, par_cCampoDesc, ;
1204:                                    par_cCampoBusca, par_cValor, par_cFiltroExtra)
1205:         LOCAL loc_cSQL, loc_nResultado, loc_lAchou, loc_oErro
1206: 
1207:         loc_lAchou         = .F.
1208:         THIS.this_cLkpCod  = ""
1209:         THIS.this_cLkpDesc = ""
1210: 
1211:         TRY
1212:             IF USED("cursor_4c_LkpExato")
1213:                 USE IN SELECT("cursor_4c_LkpExato")
1214:             ENDIF
1215: 
1216:             loc_cSQL = "SELECT TOP 1 " + par_cCampoCod + " AS Cods, " + ;
1217:                        par_cCampoDesc + " AS Descs" + ;
1218:                        " FROM " + par_cTabela + ;
1219:                        " WHERE " + par_cCampoBusca + " = " + ;
1220:                        EscaparSQL(ALLTRIM(par_cValor))
1221: 
1222:             IF VARTYPE(par_cFiltroExtra) = "C" AND !EMPTY(par_cFiltroExtra)
1223:                 loc_cSQL = loc_cSQL + " AND (" + par_cFiltroExtra + ")"
1224:             ENDIF
1225: 
1226:             loc_cSQL = loc_cSQL + " ORDER BY " + par_cCampoCod
1227: 
1228:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LkpExato")
1229: 
1230:             IF loc_nResultado > 0 AND USED("cursor_4c_LkpExato") ;
1231:                AND RECCOUNT("cursor_4c_LkpExato") > 0
1232:                 SELECT cursor_4c_LkpExato
1233:                 GO TOP
1234:                 THIS.this_cLkpCod  = ALLTRIM(NVL(cursor_4c_LkpExato.Cods, ""))
1235:                 THIS.this_cLkpDesc = ALLTRIM(NVL(cursor_4c_LkpExato.Descs, ""))
1236:                 loc_lAchou = .T.
1237:             ENDIF
1238: 
1239:             IF USED("cursor_4c_LkpExato")
1240:                 USE IN SELECT("cursor_4c_LkpExato")
1241:             ENDIF
1242:         CATCH TO loc_oErro
1243:             MsgErro(loc_oErro.Message + CHR(13) + ;
1244:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1245:                     "Procedure: " + loc_oErro.Procedure, ;
1246:                     "Erro em FormSigIdVfn.BuscarExato")
1247:             IF USED("cursor_4c_LkpExato")
1248:                 USE IN SELECT("cursor_4c_LkpExato")
1249:             ENDIF
1250:         ENDTRY
1251: 
1252:         RETURN loc_lAchou
1253:     ENDFUNC
1254: 
1255:     *==========================================================================
1256:     * TemAcessoGrupo / TemAcessoConta - checagem de permissao do legado
1257:     * fAcessoContab / fAcessoContas chamadas SEM os TextBox: nesse modo nao ha
1258:     * UI nem auto-preenchimento, apenas o cruzamento SigSyAgc/SigCdAcG/SigCdAcc
1259:     * que decide o que o usuario enxerga. Falha ao avaliar a permissao NEGA o
1260:     * acesso (nunca libera em silencio) e o erro eh exibido (regra #9).
1261:     *==========================================================================
1262:     PROTECTED FUNCTION TemAcessoGrupo(par_cGrupo)
1263:         LOCAL loc_lTem, loc_cUsuario, loc_oErro

*-- Linhas 1379 a 1400:
1379:     *      -> SetFocus(Get_Leitura) + aborta
1380:     *   3) lcEDN  = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)
1381:     *      lcNota = Transform(TmpEnc.Numps, "@L 999999")
1382:     *      Select GrupoDs, ContaDs From SigCdNec Where EmpDnPs = lcEDN
1383:     *   4) Scan em TmpBaixa validando cada etiqueta e marcando o destino
1384:     *   5) Falhou -> Zap TmpBaixa, limpa Get_Leitura, SetFocus, aborta
1385:     *   6) Gravacao (SigMvCab/SigMvItn/SigMvHst + Update SigOpEtq) e Release
1386:     *
1387:     * NENHUM RETURN dentro do TRY (CLAUDE.md regra #1): os "Return 0" do
1388:     * legado viram o encadeamento de IF loc_lSegue, e o RETURN unico fica
1389:     * depois do ENDTRY.
1390:     *
1391:     * PASSO 1.5 (acrescimo ao legado, exigido pela regra do projeto "NUNCA
1392:     * reportar sucesso quando nao houve o que gravar" - Erro148): com a grade
1393:     * sem nenhuma linha de QtdeLido <> 0, o legado percorria o Scan sem
1394:     * reprovar nada, montava um xCabec VAZIO, nao gravava NADA e ainda assim
1395:     * fechava a tela - o usuario saia convencido de ter gravado. Aqui a
1396:     * contagem eh feita ANTES da confirmacao, para nao perguntar ao usuario
1397:     * sobre uma gravacao que nao tem conteudo.
1398:     *==========================================================================
1399:     PROCEDURE BtnOkClickExec()
1400:         LOCAL loc_lSegue, loc_cGrupo, loc_cConta, loc_cEmpDnPs, loc_cNota

*-- Linhas 1431 a 1449:
1431:                 loc_nLinhas = 0
1432: 
1433:                 IF USED("cursor_4c_Dados")
1434:                     SELECT cursor_4c_Dados
1435:                     loc_nRecAnt = RECNO()
1436:                     COUNT FOR QtdeLido <> 0 TO loc_nLinhas
1437: 
1438:                     *-- COUNT deixa o ponteiro em EOF: repor para a grade nao
1439:                     *-- mudar de linha por causa da contagem
1440:                     IF BETWEEN(loc_nRecAnt, 1, RECCOUNT())
1441:                         GO loc_nRecAnt
1442:                     ELSE
1443:                         GO TOP
1444:                     ENDIF
1445:                 ENDIF
1446: 
1447:                 IF loc_nLinhas = 0
1448:                     MsgAviso("Nenhuma Etiqueta conferida para gravar!!!", ;
1449:                              "Aten" + CHR(231) + CHR(227) + "o")

*-- Linhas 1465 a 1510:
1465: 
1466:             *-- 3) Chave e numero da nota da operacao conferida
1467:             IF loc_lSegue
1468:                 SELECT cursor_4c_Enc
1469:                 GO TOP
1470: 
1471:                 *-- Chave POSICIONAL de SigCdNec (CLAUDE.md regra #42):
1472:                 *--   empdnps char(33) = emps char(3) + dopes char(20) +
1473:                 *--                      Str(numps, 10)
1474:                 *-- 3 + 20 + 10 = 33. PADR explicito em cada parte: com
1475:                 *-- ALLTRIM a chave encurta, o SELECT devolve ZERO linhas sem
1476:                 *-- erro nenhum e TODA etiqueta seria recusada como
1477:                 *-- "ja foi Movimentada".
1478:                 loc_cEmpDnPs = PADR(go_4c_Sistema.cCodEmpresa, 3) + ;
1479:                                PADR(cursor_4c_Enc.Dopps, 20) + ;
1480:                                STR(cursor_4c_Enc.Numps, 10)
1481: 
1482:                 *-- lcNota = Transform(TmpEnc.Numps, "@L 999999") - 6 digitos
1483:                 *-- com zeros a esquerda, que eh a largura de SigMvCab.notas
1484:                 loc_cNota = TRANSFORM(cursor_4c_Enc.Numps, "@L 999999")
1485: 
1486:                 IF !THIS.this_oBusinessObject.BuscarDestinoEncerramento(loc_cEmpDnPs)
1487:                     *-- Falha de SQL: o BO ja exibiu a mensagem
1488:                     loc_lSegue = .F.
1489:                 ENDIF
1490:             ENDIF
1491: 
1492:             *-- 4) e 5) Validacao etiqueta a etiqueta
1493:             IF loc_lSegue
1494:                 IF !THIS.ValidarEtiquetasConferencia(loc_cGrupo, loc_cConta)
1495:                     *-- Legado: Select TmpBaixa / Zap / Get_Leitura.Value = ""
1496:                     *-- / Get_Leitura.SetFocus / Return 0 - a conferencia
1497:                     *-- inteira eh descartada e o operador recomeca lendo a
1498:                     *-- operacao de novo. Esse ramo eh o BtnCancelarClick.
1499:                     THIS.BtnCancelarClick()
1500:                     THIS.txt_4c_Leitura.SetFocus()
1501:                     loc_lSegue = .F.
1502:                 ENDIF
1503:             ENDIF
1504: 
1505:             *-- 6) Gravacao
1506:             IF loc_lSegue
1507:                 IF THIS.this_oBusinessObject.GravarConferencia(loc_cGrupo, ;
1508:                                                                loc_cConta, ;
1509:                                                                loc_cNota)
1510:                     *-- Legado: ThisForm.Release (sem mensagem de sucesso)

*-- Linhas 1539 a 1577:
1539:     * ValidarEtiquetasConferencia
1540:     * Transcricao do Scan de validacao do Ok.Click legado:
1541:     *
1542:     *   Select TmpBaixa
1543:     *   Scan
1544:     *       If ( GrupoOs + ContaOs = _lcGrupo + _lcConta )
1545:     *           MessageBox('A Etiqueta '+Str(CodBarra)+' ja esta no Estoque
1546:     *                       Informado!!!')  / llRetorno = .f. / Exit
1547:     *       If ( Grupoos + Contaos <> TmpNens.GrupoDs + TmpNens.ContaDs)
1548:     *           MessageBox('A Etiqueta '+Str(CodBarra)+' ja foi
1549:     *                       Movimentada!!!') / llRetorno = .f. / Exit
1550:     *       Replace GrupoDs With _lcGrupo, ContaDs With _lcConta In TmpBaixa
1551:     *   EndScan
1552:     *
1553:     * As DUAS comparacoes sao de chave POSICIONAL (grupo char(10) + conta
1554:     * char(10) = 20): PADR nas partes e o operador == (comparacao exata,
1555:     * imune a SET EXACT). No legado os dois lados ja vinham padronizados em
1556:     * char(10) porque os TextBox eram preenchidos a partir do cursor; aqui os
1557:     * lookups gravam o valor com ALLTRIM, e form com DataSession = 2 nasce com
1558:     * SET EXACT OFF - com "=" cru a comparacao mediria 20 caracteres contra 6
1559:     * e nunca casaria, liberando etiqueta que o legado recusa.
1560:     *
1561:     * O Replace eh o que marca o DESTINO de cada etiqueta, e eh por ele que a
1562:     * gravacao agrupa depois (Select Distinct Grupods, Contads); por isso roda
1563:     * aqui e nao no BO.
1564:     *
1565:     * PUBLIC: chamado por BtnOkClickExec e sem motivo para ser protegido
1566:     * (regra #51 - metodo chamado de fora nunca pode ser PROTECTED em nivel
1567:     * nenhum da heranca).
1568:     *==========================================================================
1569:     FUNCTION ValidarEtiquetasConferencia(par_cGrupo, par_cConta)
1570:         LOCAL loc_lRetorno, loc_cDestino, loc_cPrevisto, loc_cAtual, loc_cBarra
1571: 
1572:         loc_lRetorno = .T.
1573: 
1574:         IF !USED("cursor_4c_Dados")
1575:             RETURN .F.
1576:         ENDIF
1577: 

*-- Linhas 1586 a 1604:
1586:         loc_cPrevisto = PADR(ALLTRIM(THIS.this_oBusinessObject.this_cGrupoNec), 10) + ;
1587:                         PADR(ALLTRIM(THIS.this_oBusinessObject.this_cContaNec), 10)
1588: 
1589:         SELECT cursor_4c_Dados
1590:         SCAN
1591:             loc_cAtual = PADR(cursor_4c_Dados.GrupoOs, 10) + ;
1592:                          PADR(cursor_4c_Dados.ContaOs, 10)
1593:             loc_cBarra = ALLTRIM(STR(cursor_4c_Dados.CodBarra))
1594: 
1595:             IF loc_cAtual == loc_cDestino
1596:                 MsgAviso("A Etiqueta " + loc_cBarra + " j" + CHR(225) + ;
1597:                          " est" + CHR(225) + " no Estoque Informado!!!", ;
1598:                          "Aten" + CHR(231) + CHR(227) + "o")
1599:                 loc_lRetorno = .F.
1600:                 EXIT
1601:             ENDIF
1602: 
1603:             IF !(loc_cAtual == loc_cPrevisto)
1604:                 MsgAviso("A Etiqueta " + loc_cBarra + " j" + CHR(225) + ;

*-- Linhas 1649 a 1674:
1649:                 THIS.CriarCursores()
1650:             ENDIF
1651: 
1652:             SELECT cursor_4c_Enc
1653:             GO TOP
1654:             loc_cDopps = ALLTRIM(cursor_4c_Enc.Dopps)
1655:             loc_nNumps = TratarNulo(cursor_4c_Enc.Numps, 0)
1656: 
1657:             IF EMPTY(loc_cDopps) OR loc_nNumps = 0
1658:                 *-- Sem operacao lida: a grade fica vazia, sem consultar nada
1659:                 SELECT cursor_4c_Dados
1660:                 ZAP
1661:                 loc_lSucesso = .T.
1662:             ELSE
1663:                 loc_lSucesso = THIS.CarregarDados()
1664:             ENDIF
1665: 
1666:             THIS.AtualizarGrade()
1667: 
1668:         CATCH TO loc_oErro
1669:             loc_lSucesso = .F.
1670:             MsgErro(loc_oErro.Message + CHR(13) + ;
1671:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1672:                     "Procedure: " + loc_oErro.Procedure, ;
1673:                     "Erro em FormSigIdVfn.CarregarLista")
1674:         ENDTRY

*-- Linhas 1744 a 1762:
1744:     * para manter em sincronia.
1745:     *
1746:     * .Refresh() em cada controle porque o form tem DataSession = 2 e os
1747:     * TextBox nao tem ControlSource: sem Refresh o valor novo so apareceria no
1748:     * proximo repaint da janela.
1749:     *
1750:     * PROTECTED pelo mesmo motivo de FormParaBO - hook herdado de FormBase.
1751:     *==========================================================================
1752:     PROTECTED FUNCTION BOParaForm()
1753:         LOCAL loc_lSucesso, loc_oBO, loc_oErro
1754:         loc_lSucesso = .F.
1755: 
1756:         TRY
1757:             loc_oBO = THIS.this_oBusinessObject
1758: 
1759:             IF VARTYPE(loc_oBO) != "O"
1760:                 MsgErro("Business Object n" + CHR(227) + "o dispon" + ;
1761:                         CHR(237) + "vel.", ;
1762:                         "Erro em FormSigIdVfn.BOParaForm")

*-- Linhas 1818 a 1836:
1818:             ENDIF
1819: 
1820:             *-- Legado (Load): TmpEnc com UM registro em branco
1821:             SELECT cursor_4c_Enc
1822:             ZAP
1823:             APPEND BLANK
1824: 
1825:             *-- Com cursor_4c_Enc em branco, CarregarLista apenas esvazia a
1826:             *-- grade e repinta - sem consultar SigOpEtq
1827:             THIS.CarregarLista()
1828:             THIS.HabilitarCampos()
1829: 
1830:         CATCH TO loc_oErro
1831:             MsgErro(loc_oErro.Message + CHR(13) + ;
1832:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1833:                     "Procedure: " + loc_oErro.Procedure, ;
1834:                     "Erro em FormSigIdVfn.LimparCampos")
1835:         ENDTRY
1836:     ENDPROC

*-- Linhas 1845 a 1883:
1845:     * etiqueta eh recusada:
1846:     *
1847:     *   If Not llRetorno
1848:     *       Select TmpBaixa
1849:     *       Zap
1850:     *       Thisform.Get_Leitura.Value = ''
1851:     *       ThisForm.Get_Leitura.SetFocus
1852:     *       Return 0
1853:     *   EndIf
1854:     *
1855:     * Esse ramo esta aqui, nomeado e com um unico dono, e eh chamado por
1856:     * BtnOkClickExec. Grupo e conta de estoque NAO sao limpos - o legado so
1857:     * limpa a leitura, mantendo na tela o estoque que o operador escolheu para
1858:     * que ele apenas releia a operacao.
1859:     *
1860:     * PUBLIC (sem PROTECTED) porque eh chamado de fora da classe pelo harness
1861:     * de teste (CLAUDE.md regra #3/#51).
1862:     *==========================================================================
1863:     PROCEDURE BtnCancelarClick()
1864:         LOCAL loc_oErro
1865: 
1866:         TRY
1867:             IF USED("cursor_4c_Dados")
1868:                 SELECT cursor_4c_Dados
1869:                 ZAP
1870:             ENDIF
1871: 
1872:             THIS.txt_4c_Leitura.Value = ""
1873:             THIS.txt_4c_Leitura.Refresh()
1874: 
1875:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
1876:                 THIS.this_oBusinessObject.this_cLeitura = ""
1877:             ENDIF
1878: 
1879:             *-- Repinta a grade esvaziada (regra #21). NAO usa CarregarLista:
1880:             *-- cursor_4c_Enc continua com a operacao lida (o legado nao o
1881:             *-- zera aqui) e a carga seria refeita, desfazendo o descarte.
1882:             THIS.AtualizarGrade()
1883:             THIS.HabilitarCampos()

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

