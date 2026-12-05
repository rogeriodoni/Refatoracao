# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (2)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DO' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CPROS, CUNIS, ACRESCS, VALORS, TPFTIOS, ARREDCS, TPCALCPS, MOEMRKAPS, CODS, CGRUS, MATS, CITEM2, CODTAMS, TAG, MATSUBS, QTEQUALPS, RESPCADS, PRECOPS, UTILIZAS, MTPRIMAS, CUNIPS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'QUANDO' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CPROS, CUNIS, ACRESCS, VALORS, TPFTIOS, ARREDCS, TPCALCPS, MOEMRKAPS, CODS, CGRUS, MATS, CITEM2, CODTAMS, TAG, MATSUBS, QTEQUALPS, RESPCADS, PRECOPS, UTILIZAS, MTPRIMAS, CUNIPS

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
  ControlSource = ""
  ControlSource = ""
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  Column3.ControlSource = ""
  Column4.ControlSource = ""
  Column5.ControlSource = ""
Select LocalCompo
	Select LocalCompo
	Select * From LocalCompo Where Not Empty(mats) Into Cursor ItCompo ReadWrite
	Select ItCompo 
		lcQuery = [Select a.cUnis, a.cUnips, b.BPesos, A.Moevs ] + ;
					[From SigCdPro a, SigCdGrp b ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSomaGru') < 1)
			lcSql = [Select Fators From SigCdUni Where Cunis = ']+Iif(CrSomaGru.bPesos=1,CrSomaGru.Cunis,CrSomagru.CUnips)+[']
			=ThisForm.Podatamgr.Sqlexecute(lcsql,'LocalUni')
			Select LocalCompo
		Select ItCompo
Select LocalPro
Select Cgrus, Moeds, Pcuss, Qtds From LocalCompo Into cursor crtmp
Select crTmp
		Select TotGrupo
			Insert Into TotGrupo (Grupo, ValGrupo, Moeda, Estimado ) Values ;
Select Cgrus as Grupo, Mats as CPros, Moeds as Moeda, ;
  From LocalCompo ;
	lcSql = [Select * From SigPrFti Where Cods = ']+MarkCus+[']
	ThisForm.Podatamgr.Sqlexecute(lcSql,'TmpFtio')
	Select TmpFtio
		lcSql = [Select a.*, b.Dgrus From SigPrFto a, SigCdGrp b Where a.Cods = ']+MarkCus+[' And ]+;
		ThisForm.Podatamgr.Sqlexecute(lcSql,'TmpFtioC')
			Select LocalTGrupo
				Select TmpFtioC
					Select CsGrade
			Select CsGrade
		lcSql = [Select a.*, b.Dpros From SigPrFto a, SigCdPro b Where a.Cods = ']+MarkCus+[' And ]+;
		ThisForm.Podatamgr.Sqlexecute(lcSql,'TmpFtioC')
		Select TmpFtioC
			Select CsGrade
	lcSql = [Select * From SigPrFti Where Cods = ']+MarkVen+[']
	ThisForm.Podatamgr.Sqlexecute(lcSql,'TmpFtio')
	Select TmpFtio
		lcSql = [Select a.*, b.Dgrus From SigPrFto a, SigCdGrp b Where a.Cods = ']+MarkVen+[' And ]+;
		ThisForm.Podatamgr.Sqlexecute(lcSql,'TmpFtioC')
			Select LocalTGrupo
				Select TmpFtioC
					Select CsGrade
			Select CsGrade
		lcSql = [Select a.*, b.Dpros From SigPrFto a, SigCdPro b Where a.Cods = ']+MarkVen+[' And ]+;
		ThisForm.Podatamgr.Sqlexecute(lcSql,'TmpFtioC')
		Select TmpFtioC
			Select CsGrade
	lcQuery = [Select a.CPros, a.PVens, a.Pcuss, a.margems, a.Cftiocs, a.Cftios, a.custofs, a.pvideals, a.PesoMs, a.pftiocs, a.pftios, a.Moecs, a.Moepcs, ] +;
				[a.Moevs, a.MoeCusfs, a.Moedas, a.Mftios, a.MarkupA, a.cgrus, a.Fcustos From SigCdPro a Where a.CPros = '] + lcpro + [']
	thisform.poDataMgr.sqlexecute(lcquery,'LocalPro')
	lcQuery = [Select * From SigSubCp Where CPros = '] + lcpro + [' Order By Mats]
	thisform.poDataMgr.sqlexecute(lcquery,'crSigSubCp')
	lcQuery = [Select a.*, c.chkInstalas From SigPrCpo a Inner Join SigCdPro b On a.Mats = b.Cpros Inner Join SigCdGrp c On b.Cgrus = c.Cgrus Where a.CPros = '] + lcpro + [' Order By a.Mats]
	thisform.poDataMgr.sqlexecute(lcquery,'TmpCompo')
	lStrQuery = [Select a.CPros, a.DPros, a.DPro3s, a.CGrus, a.MontaDescs, b.MtPrimas, Space(20) as Tipos, 1 as Custos, ] +;
				 [From SigCdPro a, SigCdGrp b ] + ;
	If ThisForm.poDataMgr.SqlExecute(lStrQuery,'CrMtPrima') < 1
	Select CrMtPrima
	Select CrSigSubMv 
	Select  a.CPros, a.Mats, a.DPros, a.Qtds, a.cunis as UniCompos, a.Pesos, a.CuniPs, a.Moevs as Moeds, Space(15) as Reffs, ;
			from CrSigSubMv a ;
			left join TmpCompo b on a.cpros=b.cpros and a.mats=b.mats ;
			left join crMtPrima c on c.cpros = a.mats ;
		lcQuery = [Select distinct a.CPros, a.Mats, b.DPros, a.UniCompos, a.CuniPs, b.Moevs as Moeds, ] +;
				[From SigPrCpo a inner join SigCdPro b on a.Mats = b.CPros ] +;
				[left join SigSubCp c on a.mats = c.matsubs and a.cpros = c.cpros And c.CodTams = '] + pCodTams + [' ] +;
				[Inner Join SigCdGrp d On b.Cgrus = d.Cgrus ] +;
		thisform.poDataMgr.sqlexecute(lcquery,'LocalCompo')
	Select LocalCompo
	thisform.grdCompo.column1.ControlSource = [LocalCompo.mats]
	thisform.grdCompo.column2.ControlSource = [LocalCompo.DPros]
	thisform.grdCompo.column3.ControlSource = [LocalCompo.unicompos]
	thisform.grdCompo.column4.ControlSource = [LocalCompo.Pcuss]
	thisform.grdCompo.column5.ControlSource = [LocalCompo.qtds]
	thisform.grdCompo.column6.ControlSource = [iif(LocalCompo.chkInstalas=2, LocalCompo.Pesos, LocalCompo.Qtds) * LocalCompo.Pcuss] &&[LocalCompo.totascus]
	thisform.grdCompo.column7.ControlSource = [LocalCompo.moeds]
	thisform.grdCompo.column8.ControlSource = [LocalCompo.matsubs]
	thisform.grdCompo.column9.ControlSource = [LocalCompo.Pesos]
	thisform.grdCompo.column10.ControlSource = [LocalCompo.CuniPs]
	Select LocalCompo
Select CrMtPrima
=Seek(LocalCompo.mats,'CrMtPrima','cpros')
		Select mats, dcompos, pcompos, unicompos, moeds, CuniPs from crSigSubCp where matsubs = LocalCompo.matsubs ;
		Select mats, dcompos, pcompos, unicompos, moeds, CuniPs from TmpCompo where mats = LocalCompo.matsubs into cursor TmpSub
		Select TmpSub
		If !Seek(this.Value, 'TmpSub', 'mats')
		=Seek(Padr(This.Value, 14), [CrMtPrima], [CPros])
		Select CrMtPrima
		If Not Seek(Padr(This.Value, 14), [CrMtPrima], [CPros])
				Select CrMtPrima
		Select CrMtPrima
		Select mats, dcompos, pcompos, unicompos, moeds from crSigSubCp where matsubs = LocalCompo.matsubs ;
		Select mats, dcompos, pcompos, unicompos, moeds from TmpCompo where mats = LocalCompo.matsubs into cursor TmpSub
		Select TmpSub
		If !Seek(this.Value, 'TmpSub', 'dcompos')
		Select CrMtPrima
		If Not Seek(This.Value, [CrMtPrima], [DPros])
				Select CrMtPrima
		Select CrMtPrima
	lcQuery = [Select b.Fators, qtequalps, a.PesoMs, a.cGrus, c.respcads, b.blqqtdfrac, a.CUnis ] + ;
			    [From SigCdPro a, SigCdUni b, SigCdGrp c ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crTmp') < 1)
	Select LocalCompo
	lcQuery = [Select b.Fators,qtequalps, a.PesoMs, a.cGrus, c.respcads  ] + ;
			    [From SigCdPro a, SigCdUni b, SigCdGrp c ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crTmp') < 1)
Select LocalCompo
	Insert Into LocalCompo (Cpros, matsubs) Values (thisform.Cpros, '')
Select LocalCompo
	Delete
Delete For cItem2 = thisform.citem and cpros = thisform.cpros in CrSigSubMv
Select LocalCompo 
	Select CrSigSubMv
	Select crTpmMvItn
Select *, pVens as pcompos from LocalCompo into cursor crGrade readwrite
	lStrQuery = [Select cpros, dpros ] + ;
				[From SigCdPro ] + ;
	If ThisForm.poDataMgr.SqlExecute(lStrQuery,'LocalPro') < 1

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigSubCp.prg) - TRECHOS RELEVANTES PARA PASS SQL (2464 linhas total):

*-- Linhas 84 a 102:
84: * O que a Fase 7 acrescentou:
85: *   - RecalcularCustoComposicao() - o "thisform.calccusto()" que faltava no
86: *     fim do cmdCompoIexcluir.Click
87: *   - o cursor crGrade ("Select *, pVens as pcompos from LocalCompo"), que o
88: *     btnConfirmar.Click monta para o form PAI ler em calc_valite()
89: *
90: * Fase 8 (esta) CONSOLIDA a tela. O que faltava era tudo o que o Init legado
91: * faz ANTES de montar os controles e DEPOIS de montar a grade, e sem isso a
92: * tela abria inutilizavel: as quatro permissoes (this_lPermiteVerCusto /
93: * PermiteCadPro / PermiteConfirmar / PermiteEditarGrade) eram LIDAS pelos
94: * Configurar* e NUNCA ESCRITAS por ninguem - valiam .F. para sempre, deixando
95: * os tres grupos de botao cinza e as colunas de custo com Width = 0; e o
96: * cursor da grade era criado VAZIO e jamais populado.
97: *
98: * Metodos desta fase:
99: *   - CarregarLista()            funil UNICO de carga da grade: delega ao BO
100: *                                (CarregarComposicaoDoItem, com os DOIS
101: *                                caminhos do LocalCompo legado), reposiciona,
102: *                                repinta e reaplica os dois funis abaixo

*-- Linhas 185 a 203:
185:     *==========================================================================
186:     * Init - Recebe o contexto do form PAI e o desabilita enquanto o dialogo
187:     * estiver aberto (With ThisForm / .ParentForm = pform / .ParentForm.Enabled
188:     * = .f. do legado). A leitura das colunas do produto/operacao, o SELECT
189:     * que monta a grade (LocalCompo) e o calculo de preco do legado ficam
190:     * para o metodo que carrega os dados do chamador, em fase posterior -
191:     * aqui o contexto so e recebido e guardado.
192:     *
193:     * RETURN fica FORA do TRY/CATCH (regra #1) - DODEFAULT() aciona
194:     * chama DODEFAULT(), nunca InicializarForm() direto - Problema 8).
195:     *==========================================================================
196:     PROCEDURE Init()
197:         LPARAMETERS par_oParentForm, par_cCpros, par_nCitem, par_nDataSessionPai, par_cCodTams
198: 
199:         LOCAL loc_oErro
200:         TRY
201:             THIS.Caption = "Substitui" + CHR(231) + CHR(227) + "o de Composi" + CHR(231) + CHR(227) + "o"
202: 
203:             IF VARTYPE(par_oParentForm) = "O" AND !ISNULL(par_oParentForm)

*-- Linhas 292 a 310:
292:                 *--
293:                 *-- CarregarContextoDoPai NAO consulta o banco (le cursores ja
294:                 *-- abertos pelo chamador) e roda sempre; CarregarProdutoPai
295:                 *-- faz SQLEXEC e eh pulada quando nao ha banco.
296:                 THIS.this_oBusinessObject.CarregarContextoDoPai(THIS.this_oParentForm)
297: 
298:                 IF !THIS.EmModoSemBanco()
299:                     THIS.this_oBusinessObject.CarregarProdutoPai()
300:                 ENDIF
301: 
302:                 *-- fChecaAcesso + InList(Op_Escolha, ...) do Init legado. O
303:                 *-- resultado fica NO BO; os Configurar* abaixo nao decidem
304:                 *-- Enabled nenhum (quem aplica eh AjustarBotoesPorModo /
305:                 *-- HabilitarCampos, depois desta apuracao).
306:                 THIS.this_oBusinessObject.ResolverPermissoes()
307: 
308:                 *-- Catalogos usados pelos lookups de Material da grade
309:                 *-- (Fase 6) - so dependem de this_cCpros + gnConnHandle,
310:                 *-- nao de cursor nenhum do form PAI (ver CarregarCatalogo-

*-- Linhas 493 a 525:
493:     * este cursor.
494:     *
495:     * Ordem respeitada (regra dos forms OPERACIONAIS / Problema 48):
496:     * ColumnCount -> RecordSource -> ControlSource -> Width -> Header -
497:     * mexer em RecordSource/ControlSource DEPOIS da Width zera a largura.
498:     * Column.ReadOnly vem DEPOIS de Grid.ReadOnly (regra #18).
499:     *==========================================================================
500:     PROTECTED PROCEDURE ConfigurarGrid()
501:         LOCAL loc_cCursor, loc_oGrid
502: 
503:         loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
504: 
505:         IF USED(loc_cCursor)
506:             USE IN (loc_cCursor)
507:         ENDIF
508: 
509:         SET NULL ON
510:         CREATE CURSOR (loc_cCursor) ;
511:             (cpros C(14), mats C(14), dpros C(65), qtds N(9,3), ;
512:              unicompos C(3), pesos N(8,3), cunips C(3), moeds C(3), ;
513:              reffs C(15), totas N(11,2), matsubs C(14), cidchaves C(20), ;
514:              pcuss N(15,6), totascus N(15,4), cgrus C(3), cats C(3), ;
515:              grupos C(10), ordems N(2,0), matriz C(14), pvens N(11,5), ;
516:              chkinstalas N(1,0), etiqs C(1), tipos C(20))
517:         SET NULL OFF
518: 
519:         THIS.AddObject("grd_4c_Dados", "Grid")
520: 
521:         WITH THIS.grd_4c_Dados
522:             .Top           = 152
523:             .Left          = 3
524:             .Width         = 957
525:             .Height        = 407

*-- Linhas 545 a 582:
545:             *-- seria declarar SplitBar = .F. em tempo de PROJETO (subclasse
546:             *-- de Grid, como classes\gridbase.prg faz).
547:             .RecordMark    = .F.
548:             .DeleteMark    = .F.
549:             .GridLineColor = RGB(238, 238, 238)
550:             .ReadOnly      = .F.
551:             .ColumnCount   = 10
552:             .RecordSource  = loc_cCursor
553:         ENDWITH
554: 
555:         loc_oGrid = THIS.grd_4c_Dados
556: 
557:         loc_oGrid.Column1.ControlSource  = loc_cCursor + ".mats"
558:         loc_oGrid.Column2.ControlSource  = loc_cCursor + ".dpros"
559:         loc_oGrid.Column3.ControlSource  = loc_cCursor + ".unicompos"
560:         loc_oGrid.Column4.ControlSource  = loc_cCursor + ".pcuss"
561:         loc_oGrid.Column5.ControlSource  = loc_cCursor + ".qtds"
562:         loc_oGrid.Column6.ControlSource  = "IIF(" + loc_cCursor + ".chkinstalas = 2, " + ;
563:             loc_cCursor + ".pesos, " + loc_cCursor + ".qtds) * " + loc_cCursor + ".pcuss"
564:         loc_oGrid.Column7.ControlSource  = loc_cCursor + ".moeds"
565:         loc_oGrid.Column8.ControlSource  = loc_cCursor + ".matsubs"
566:         loc_oGrid.Column9.ControlSource  = loc_cCursor + ".pesos"
567:         loc_oGrid.Column10.ControlSource = loc_cCursor + ".cunips"
568: 
569:         WITH loc_oGrid.Column1
570:             .Width       = 108
571:             .ColumnOrder = 1
572:             .Movable     = .F.
573:             .Resizable   = .F.
574:             .FontName    = "Tahoma"
575:             .FontSize    = 8
576:             .Header1.Caption   = "Material"
577:             .Header1.Alignment = 2
578:             .Header1.ForeColor = RGB(36, 84, 155)
579:             .Text1.BorderStyle = 0
580:             .Text1.Margin      = 0
581:             .Text1.MaxLength   = 10
582:             .Text1.ForeColor   = RGB(0, 0, 0)

*-- Linhas 815 a 842:
815:     *==========================================================================
816:     * BtnInserirItemClick - cmdCompoInserir.Click do legado: so insere linha
817:     * em branco se NAO houver nenhuma linha vazia ainda (Locate For
818:     * Empty(Mats) / If Eof(...) Insert). PUBLIC - BINDEVENT exige (regra #3).
819:     *==========================================================================
820:     PROCEDURE BtnInserirItemClick()
821:         LOCAL loc_cCursor, loc_oErro
822: 
823:         TRY
824:             loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
825: 
826:             IF USED(loc_cCursor)
827:                 SELECT (loc_cCursor)
828:                 GO TOP
829:                 LOCATE FOR EMPTY(mats)
830: 
831:                 IF EOF()
832:                     APPEND BLANK
833:                     REPLACE cpros   WITH THIS.this_oBusinessObject.this_cCpros, ;
834:                             matsubs WITH "" ;
835:                         IN (loc_cCursor)
836:                     THIS.this_oBusinessObject.this_cAntCPro = ""
837:                 ENDIF
838: 
839:                 THIS.grd_4c_Dados.Refresh()
840: 
841:                 *-- A linha nova muda o "!Eof(LocalCompo)" do When do
842:                 *-- btnCadPro: reaplicar o funil (regra #40). Sem isto, o

*-- Linhas 853 a 889:
853:     ENDPROC
854: 
855:     *==========================================================================
856:     * BtnExcluirItemClick - cmdCompoIexcluir.Click do legado: Delete da
857:     * linha corrente + navegacao (Skip/Skip -1/Goto Bottom) IDENTICOS ao
858:     * dump, seguidos do "thisform.calccusto()" (funil
859:     * RecalcularCustoComposicao, logo abaixo) e do Refresh/SetFocus da
860:     * grade - na MESMA ordem do legado. O Total de cada linha (Column6)
861:     * nao depende do recalculo porque o ControlSource dele e uma EXPRESSAO
862:     * (nao um campo), e se autoatualiza no Refresh().
863:     *==========================================================================
864:     PROCEDURE BtnExcluirItemClick()
865:         LOCAL loc_cCursor, loc_oErro
866: 
867:         TRY
868:             loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
869: 
870:             IF USED(loc_cCursor)
871:                 SELECT (loc_cCursor)
872: 
873:                 IF !EOF()
874:                     DELETE
875:                 ENDIF
876: 
877:                 IF !EOF()
878:                     SKIP
879:                     SKIP -1
880:                 ENDIF
881: 
882:                 GO BOTTOM
883: 
884:                 *-- "thisform.calccusto()" do legado, na MESMA posicao: depois
885:                 *-- do Goto Bottom e ANTES do Refresh da grade.
886:                 THIS.RecalcularCustoComposicao()
887: 
888:                 THIS.grd_4c_Dados.Refresh()
889: 

*-- Linhas 906 a 934:
906:     *
907:     *   lnunits = 0
908:     *   lnpcus  = 0
909:     *   Select LocalCompo
910:     *   Go top
911:     *   thisform.calcpreco()
912:     *
913:     * As duas primeiras sao VESTIGIAIS neste SCX: "lnunits" e "lnpcus" sao
914:     * atribuidas aqui e nao sao LIDAS em ponto nenhum do dump (as duas
915:     * unicas ocorrencias de cada nome nas 2.496 linhas sao essas). Por isso
916:     * nao viram property do BO - guardar estado que ninguem le seria
917:     * inventar superficie que o legado nao tem.
918:     *
919:     * O reposicionamento (Select LocalCompo + Go top) eh o que o legado
920:     * exige antes de recalcular, porque CalcPreco varre a composicao a
921:     * partir do topo; vem acompanhado do repaint da grade, que o cursor NAO
922:     * faz sozinho (CLAUDE.md regra #21a).
923:     *
924:     * O recalculo de preco em si - CalcPreco -> TotalPlan -> TotalGrupo, e o
925:     * ramo TpCalcPs = 3, que delega a CalcPreMoe - depende de tres coisas
926:     * que esta tela ainda nao alcanca: os cursores do form PAI (crSigCdPac /
927:     * crSigCdPam / crSigCdOpe, ver cabecalho do arquivo), as cotacoes do dia
928:     * (fBuscarCotacao / fArredondamento, funcoes GLOBAIS do Fortyus ausentes
929:     * do acervo) e o proprio CalcPreMoe, que NAO consta do dump do SCX.
930:     * Entra na fase que integra o chamador real: transcrever a formula com
931:     * cotacao chutada gravaria preco errado em silencio, o pior resultado
932:     * possivel (CLAUDE.md regra #17).
933:     *
934:     * PUBLIC - chamado de fora da classe pelos handlers de botao (regra #3).

*-- Linhas 940 a 958:
940:             loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
941: 
942:             IF USED(loc_cCursor)
943:                 SELECT (loc_cCursor)
944:                 GO TOP
945: 
946:                 THIS.grd_4c_Dados.Refresh()
947:             ENDIF
948:         CATCH TO loc_oErro
949:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
950:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Recalcular Custo")
951:         ENDTRY
952:     ENDPROC
953: 
954:     *==========================================================================
955:     * ConfigurarBotoesAcao - obj_4c_CntBotoes (cntBotoes: Salvar/Cancelar)
956:     * e cmd_4c_BtnCadPro (botao standalone "Cadastro de Produtos"),
957:     * EXATOS do dump. Themes = .T. + DisabledPicture em btnCadPro (regra
958:     * #99 do CLAUDE.md - standalone CommandButton com Picture precisa

*-- Linhas 1447 a 1465:
1447:     * e a comparacao "preco mudou?" do Confirmar nunca a veria.
1448:     *
1449:     * getDPro3s NAO eh lido de volta: no legado o campo nao tem Valid nem
1450:     * ControlSource e a Descricao Completa so EXIBE o DPro3s da
1451:     * materia-prima da linha corrente. Ler o EditBox aqui inventaria uma
1452:     * entrada de dados que o legado nao tem.
1453:     *
1454:     * FUNCTION, nao PROCEDURE: o retorno eh o que permite ao Confirmar
1455:     * ABORTAR a gravacao se a transferencia falhar. Sem isso, um erro aqui
1456:     * cairia no CATCH e o Confirmar seguiria gravando com os valores
1457:     * ANTIGOS do BO, em silencio.
1458:     *
1459:     * PROTECTED EXPLICITO pelo mesmo motivo de BOParaForm: FormBase.prg
1460:     * declara "PROTECTED PROCEDURE FormParaBO" (linha 285) e a subclasse nao
1461:     * alarga o escopo. Acionado so por THIS., aqui do BtnConfirmarClick.
1462:     *==========================================================================
1463:     PROTECTED FUNCTION FormParaBO()
1464:         LOCAL loc_oCnt, loc_lSucesso, loc_oErro
1465:         loc_lSucesso = .F.

*-- Linhas 1564 a 1582:
1564:     * DIRETOS do form (Parent = SIGSUBCP no dump, nao do Container1).
1565:     * Valores EXATOS do dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.Say15 e
1566:     * SIGSUBCP.getDPro3s). getDPro3s eh populado por GradeAfterRowColChange
1567:     * (Fase 6) - nunca ligado por ControlSource, igual ao legado
1568:     * ("thisform.getDPro3s.Value = crMtPrima.DPro3s" no AfterRowColChange).
1569:     *==========================================================================
1570:     PROTECTED PROCEDURE ConfigurarDescricaoCompleta()
1571:         THIS.AddObject("lbl_4c_Label15", "Label")
1572:         WITH THIS.lbl_4c_Label15
1573:             .FontBold  = .T.
1574:             .FontName  = "Tahoma"
1575:             .FontSize  = 8
1576:             .AutoSize  = .F.
1577:             .Alignment = 0
1578:             .BackStyle = 0
1579:             .Caption   = "Descri" + CHR(231) + CHR(227) + "o Completa :"
1580:             .Top       = 573
1581:             .Left      = 36
1582:             .Width     = 120

*-- Linhas 1631 a 1649:
1631: 
1632:         *-- Moeda (SigCdMoe CMoes/DMoes) - reusa a classe generica do
1633:         *-- catalogo (classes\textboxgridlookup.PRG), ja ligada por
1634:         *-- ControlSource a cursor_4c_Compo.moeds (ConfigurarGrid, Fase 4).
1635:         loc_oGrid.Column7.AddObject("txt_4c_Moeda", "TextBoxGridMoedas")
1636:         loc_oGrid.Column7.CurrentControl = "txt_4c_Moeda"
1637:         loc_oGrid.Column7.Sparse         = .F.
1638: 
1639:         *-- ReadOnly da coluna DEPOIS do ReadOnly do Grid (regra #18) - as
1640:         *-- tres colunas sao editaveis no legado (nenhuma declara When .F.).
1641:         loc_oGrid.Column1.ReadOnly = .F.
1642:         loc_oGrid.Column2.ReadOnly = .F.
1643:         loc_oGrid.Column7.ReadOnly = .F.
1644: 
1645:         BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GradeAfterRowColChange")
1646:     ENDPROC
1647: 
1648:     *==========================================================================
1649:     * GradeAfterRowColChange - grdCompo.AfterRowColChange do legado

*-- Linhas 1841 a 1859:
1841: 
1842:         par_oTxt.Value = IIF(par_cPapel == "COD", loc_cCpros, loc_cDpros)
1843: 
1844:         SELECT (loc_cCursor)
1845: 
1846:         IF par_cPapel == "COD"
1847:             REPLACE mats WITH loc_cCpros, ;
1848:                     unicompos WITH loc_cUnicompos, ;
1849:                     CuniPs WITH loc_cUniPs, ;
1850:                     dpros WITH loc_cDpros, ;
1851:                     moeds WITH loc_cMoeds, ;
1852:                     pcuss WITH loc_nPcuss, ;
1853:                     pvens WITH loc_nPvens, ;
1854:                     totascus WITH VAL(STR(IIF(chkinstalas = 2, pesos, qtds) * loc_nPcuss, 12, 4))
1855:         ELSE
1856:             REPLACE mats WITH loc_cCpros, ;
1857:                     unicompos WITH loc_cUnicompos, ;
1858:                     dpros WITH loc_cDpros, ;
1859:                     moeds WITH loc_cMoeds, ;

*-- Linhas 1985 a 2044:
1985:     * legado:
1986:     *
1987:     *   <monta LocalCompo pelos dois caminhos>   -> BO.CarregarComposicaoDoItem
1988:     *   Select LocalCompo
1989:     *   Go top
1990:     *   thisform.grdCompo.RecordSource = [LocalCompo]
1991:     *   thisform.grdCompo.columnN.ControlSource = [LocalCompo.<col>]   (10x)
1992:     *   If !thisform.container1.Visible -> column4/column6 Width=0+Enabled=.f.
1993:     *   thisform.Refresh()
1994:     *   thisform.grdCompo.column1.SetFocus()
1995:     *
1996:     * Por que FUNIL e nao codigo solto no Init: popular um cursor NAO repinta
1997:     * a grade ligada a ele (regra #21a), e a tela tem tres caminhos que
1998:     * mexem nas linhas (abertura, Inserir Item e Excluir Item). Com o
1999:     * reposicionamento e o Refresh em UM lugar, nenhum caminho pode
2000:     * esquece-los - a grade ficaria visualmente vazia com o cursor cheio, e
2001:     * o sintoma ("a tela nao traz dados") mandaria o diagnostico para
2002:     * SQL/permissao.
2003:     *
2004:     * O rebind das 10 colunas NAO eh repetido aqui: ConfigurarGrid ja fez o
2005:     * bind e a carga entra por ZAP + APPEND FROM DBF() no MESMO alias
2006:     * (BO.CarregarComposicaoDoItem), que preserva RecordSource,
2007:     * ControlSource e - o que mais importa - o CurrentControl das colunas
2008:     * 1/2/7, onde moram os TextBox de lookup instalados por
2009:     * ConfigurarLookupsGrade. Reatribuir RecordSource aqui, como o legado
2010:     * faz, destruiria esses tres controles (mexer no bind recria os objetos
2011:     * Column) e tambem zeraria a Width de cada coluna.
2012:     *
2013:     * PUBLIC - chamado por InicializarForm e pelos handlers de linha
2014:     * (regra #51; o harness de teste tambem o chama de fora).
2015:     *==========================================================================
2016:     FUNCTION CarregarLista()
2017:         LOCAL loc_cCursor, loc_lSucesso, loc_oErro
2018:         loc_lSucesso = .F.
2019: 
2020:         TRY
2021:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
2022:                 loc_lSucesso = THIS.this_oBusinessObject.CarregarComposicaoDoItem()
2023: 
2024:                 loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
2025: 
2026:                 *-- "Select LocalCompo / Go top" + repaint. O cursor nao
2027:                 *-- repinta a grade sozinho (regra #21a).
2028:                 IF USED(loc_cCursor)
2029:                     SELECT (loc_cCursor)
2030:                     GO TOP
2031:                 ENDIF
2032: 
2033:                 *-- Largura/Enabled das colunas de custo e Visible do painel:
2034:                 *-- dependem do acesso "CUSCOMPO", apurado em
2035:                 *-- ResolverPermissoes. Reaplicado aqui porque o Refresh da
2036:                 *-- grade vem logo depois.
2037:                 THIS.HabilitarCampos(THIS.this_oBusinessObject.this_lPermiteEditarGrade)
2038: 
2039:                 THIS.grd_4c_Dados.Refresh()
2040: 
2041:                 *-- "Return !Eof('LocalCompo')" - o When do btnCadPro muda
2042:                 *-- junto com a linha corrente.
2043:                 THIS.AjustarBotoesPorModo()
2044:             ENDIF

*-- Linhas 2274 a 2315:
2274:                     AND USED(loc_cCursorItemPai) ;
2275:                     AND USED(loc_cCursorCabPai) AND USED(loc_cCursorOpePai)
2276: 
2277:                 SELECT (loc_cCursorMvPai)
2278:                 DELETE FOR cItem2 = THIS.this_oBusinessObject.this_nCitem ;
2279:                     AND cpros = THIS.this_oBusinessObject.this_cCpros
2280: 
2281:                 SELECT (loc_cCursorOpePai)
2282:                 loc_cOpe = IIF(Opers = THIS.this_oBusinessObject.this_nOperEntrada, ;
2283:                         THIS.this_oBusinessObject.this_cOperEntrada, ;
2284:                     IIF(Opers = THIS.this_oBusinessObject.this_nOperSaida, ;
2285:                         THIS.this_oBusinessObject.this_cOperSaida, ;
2286:                     IIF(Opers = THIS.this_oBusinessObject.this_nOperPadrao, OpePads, ;
2287:                         EVALUATE(loc_cCursorItemPai + ".Opers"))))
2288: 
2289:                 SELECT (loc_cCursorCabPai)
2290:                 loc_cEpn = PADR(Emps, THIS.this_oBusinessObject.this_nTamEmps) + ;
2291:                     PADR(Dopes, THIS.this_oBusinessObject.this_nTamDopes) + ;
2292:                     STR(Numes, THIS.this_oBusinessObject.this_nTamNumes)
2293: 
2294:                 SELECT (loc_cCursor)
2295:                 SCAN
2296:                     IF EMPTY(mats)
2297:                         LOOP
2298:                     ENDIF
2299: 
2300:                     SELECT (loc_cCursorMvPai)
2301:                     APPEND BLANK
2302:                     REPLACE CItens     WITH 0, ;
2303:                             CPros      WITH EVALUATE(loc_cCursor + ".cpros"), ;
2304:                             DPros      WITH EVALUATE(loc_cCursor + ".dpros"), ;
2305:                             Opers      WITH loc_cOpe, ;
2306:                             CUnis      WITH EVALUATE(loc_cCursor + ".unicompos"), ;
2307:                             Qtds       WITH EVALUATE(loc_cCursor + ".qtds"), ;
2308:                             Pesos      WITH EVALUATE(loc_cCursor + ".pesos"), ;
2309:                             Cunips     WITH EVALUATE(loc_cCursor + ".cunips"), ;
2310:                             UniVals    WITH EVALUATE(loc_cCursor + ".pcuss"), ;
2311:                             MoeVs      WITH EVALUATE(loc_cCursor + ".moeds"), ;
2312:                             units      WITH EVALUATE(loc_cCursor + ".pcuss"), ;
2313:                             totas      WITH VAL(STR(IIF(EVALUATE(loc_cCursor + ".chkinstalas") = 2, ;
2314:                                 EVALUATE(loc_cCursor + ".pesos"), EVALUATE(loc_cCursor + ".qtds")) * ;
2315:                                 EVALUATE(loc_cCursor + ".pcuss"), 12, 4)), ;

*-- Linhas 2327 a 2381:
2327:                             cidchaves  WITH fUniqueIds(), ;
2328:                             Matriz     WITH EVALUATE(loc_cCursor + ".matriz")
2329: 
2330:                     SELECT (loc_cCursor)
2331:                 ENDSCAN
2332: 
2333:                 loc_nCustoAnt = THIS.this_oBusinessObject.this_nPcus
2334:                 loc_nCustoNvo = THIS.this_oBusinessObject.this_nPcusn
2335:                 loc_nVendaAnt = THIS.this_oBusinessObject.this_nPvensAnterior
2336:                 loc_nVendaNvo = THIS.this_oBusinessObject.this_nPvensn
2337: 
2338:                 loc_lPerguntaPreco = (loc_nCustoAnt != loc_nCustoNvo OR loc_nVendaAnt != loc_nVendaNvo) AND ;
2339:                     (THIS.this_oBusinessObject.this_lAutPrecoPai OR ;
2340:                      (!EMPTY(EVALUATE(loc_cCursorItemPai + ".Utilizas")) AND ;
2341:                         EVALUATE(loc_cCursorItemPai + ".Utilizas") < THIS.this_oBusinessObject.this_nLimiteUtilizas) OR ;
2342:                      (EVALUATE(loc_cCursorOpePai + ".EPrecos") = THIS.this_oBusinessObject.this_nEPrecoLivre AND ;
2343:                         EVALUATE(loc_cCursorOpePai + ".PrecoPs") = THIS.this_oBusinessObject.this_nPrecoEspecial AND ;
2344:                         EVALUATE(loc_cCursorItemPai + ".Utilizas") < THIS.this_oBusinessObject.this_nLimiteUtilizas))
2345: 
2346:                 IF loc_lPerguntaPreco AND MsgConfirma(THIS.this_oBusinessObject.this_cMsgAtualizaPreco, "Aviso")
2347:                     SELECT (loc_cCursorItemPai)
2348:                     REPLACE units WITH IIF(INLIST(EVALUATE(loc_cCursorOpePai + ".PrecoPs"), ;
2349:                                 THIS.this_oBusinessObject.this_nPrecoPorCusto, THIS.this_oBusinessObject.this_nPrecoEspecial), ;
2350:                             loc_nCustoNvo, loc_nVendaNvo), ;
2351:                         Utilizas WITH Utilizas + THIS.this_oBusinessObject.this_nLimiteUtilizas
2352:                 ENDIF
2353: 
2354:                 *-- "Select *, pVens as pcompos from LocalCompo into cursor
2355:                 *-- crGrade readwrite" - o cursor que o form PAI le em
2356:                 *-- calc_valite() para refazer o valor do item. O proprio
2357:                 *-- legado registra em comentario ("Tiago - 10/08/11 - tava
2358:                 *-- pcuss as pcompos") que o apelido pcompos vem de pVens, e
2359:                 *-- NAO de pcuss: transcrito literal, sem "corrigir".
2360:                 *-- O nome crGrade eh do Fortyus e fica PRESERVADO (GRUPO P do
2361:                 *-- BO) - renomear quebraria o contrato com o pai.
2362:                 IF USED(loc_cCursorGradePai)
2363:                     USE IN (loc_cCursorGradePai)
2364:                 ENDIF
2365: 
2366:                 SELECT *, pVens AS pcompos FROM (loc_cCursor) ;
2367:                     INTO CURSOR (loc_cCursorGradePai) READWRITE
2368: 
2369:                 IF VARTYPE(THIS.this_oParentForm) = "O" AND !ISNULL(THIS.this_oParentForm) AND ;
2370:                         PEMSTATUS(THIS.this_oParentForm, "calc_valite", 5)
2371:                     THIS.this_oParentForm.calc_valite()
2372:                 ENDIF
2373: 
2374:                 THIS.this_oBusinessObject.this_lConfirmado = .T.
2375:                 THIS.Release()
2376:             ELSE
2377:                 *-- So avisa quando a causa foi a AUSENCIA dos cursores do
2378:                 *-- movimento. FormParaBO falhando ja exibiu o proprio erro -
2379:                 *-- repetir aqui daria ao usuario um diagnostico errado
2380:                 *-- ("nao achei o movimento" quando o movimento estava la).
2381:                 IF loc_lProsseguir

*-- Linhas 2394 a 2412:
2394:     * BtnCadProClick - btnCadPro.Click do legado: abre o cadastro de
2395:     * produtos (DO Form SigOpRef, ja migrado como FormSigOpRef) para o
2396:     * material da linha corrente e, se o usuario gerar um codigo novo,
2397:     * substitui mats/dpros na linha. A consulta "Select cpros, dpros From
2398:     * SigCdPro" do legado mora no BO (ObterDescricaoProduto) - o Form so
2399:     * decide o que fazer com o resultado.
2400:     *==========================================================================
2401:     PROCEDURE BtnCadProClick()
2402:         LOCAL loc_cCursor, loc_cCodProdOrigem, loc_oDialogo, loc_cCodPro, ;
2403:             loc_cDescricaoProduto, loc_oErro
2404: 
2405:         TRY
2406:             loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
2407: 
2408:             IF USED(loc_cCursor) AND !EOF(loc_cCursor)
2409:                 loc_cCodProdOrigem = EVALUATE(loc_cCursor + ".mats")
2410: 
2411:                 loc_oDialogo = CREATEOBJECT("FormSigOpRef", loc_cCodProdOrigem, ;
2412:                     THIS.this_oBusinessObject.this_nOpeItSituas, .F., ;

*-- Linhas 2424 a 2442:
2424:                         loc_cDescricaoProduto = THIS.this_oBusinessObject.ObterDescricaoProduto(loc_cCodPro)
2425: 
2426:                         IF !EMPTY(loc_cDescricaoProduto)
2427:                             SELECT (loc_cCursor)
2428:                             REPLACE mats  WITH loc_cCodPro, ;
2429:                                     dpros WITH loc_cDescricaoProduto
2430: 
2431:                             THIS.grd_4c_Dados.Refresh()
2432:                         ELSE
2433:                             MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o")
2434:                         ENDIF
2435:                     ENDIF
2436:                 ENDIF
2437:             ENDIF
2438:         CATCH TO loc_oErro
2439:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2440:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Cadastrar Produto")
2441:         ENDTRY
2442:     ENDPROC

