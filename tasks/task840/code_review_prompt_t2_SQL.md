# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (4)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'RESP' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VENCS, OPERS, TIPOS, USUALTS, BCONTAS, RCONTAS, CIDCHAVES, 0, SCONTAS, SGRUPOS, CONTEMS, GRUPEMS, ATIVAS, CONTAS, TITULOS, DOPES, EMPDOPNUMS, EMPS, EMPDNPS, LLERR, NUMOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'USUARIOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VENCS, OPERS, TIPOS, USUALTS, BCONTAS, RCONTAS, CIDCHAVES, 0, SCONTAS, SGRUPOS, CONTEMS, GRUPEMS, ATIVAS, CONTAS, TITULOS, DOPES, EMPDOPNUMS, EMPS, EMPDNPS, LLERR, NUMOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'PERFILTROS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VENCS, OPERS, TIPOS, USUALTS, BCONTAS, RCONTAS, CIDCHAVES, 0, SCONTAS, SGRUPOS, CONTEMS, GRUPEMS, ATIVAS, CONTAS, TITULOS, DOPES, EMPDOPNUMS, EMPS, EMPDNPS, LLERR, NUMOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'GRUPOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VENCS, OPERS, TIPOS, USUALTS, BCONTAS, RCONTAS, CIDCHAVES, 0, SCONTAS, SGRUPOS, CONTEMS, GRUPEMS, ATIVAS, CONTAS, TITULOS, DOPES, EMPDOPNUMS, EMPS, EMPDNPS, LLERR, NUMOS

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
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
lcQueryTit = [Select a.Emps,a.titulos, a.vencs, a.valors, a.valpags, a.moedas, a.CidChaves, a.EmpDopNcs, ]+;
	[From SigMvCpv a ] + ;
	[Left Join SigCdCli b On a.Contems=b.Iclis  ]+;
	[Left Join SigCdCli d On a.Contas=d.Iclis ] +;
	[Left Join SigCdUsu c On a.UsuAlts = c.Usuarios  ]+;
	[Left Join SigOpOpe o On a.dopcs = o.dopes ]+;
	[And a.cidchaves in(Select cidchaves ]+;
	[from SigMvCpv where 0=0 ]+;
	[Select cidchaves ]+;
	[from SigMvCpv where 0=0 ]+;
	[ Union All Select a.Emps, a.titulos, a.vencs, a.valors, a.valpags, a.moedas, a.cidchaves, a.empdopNcs, ]+;
	[From SigMvCcr a ] +;
	[Left Join SigCdCli b On a.Contems=b.Iclis  ]+;
	[Left Join SigCdCli d On a.Contas=d.Iclis ] +;
	[Left Join SigCdUsu c On a.UsuAlts = c.Usuarios  ]+;
	[Left Join SigOpOpe o On a.dopcs = o.dopes ]+;
	[And a.cidchaves in(Select cidchaves ]+;
	[from SigMvCcr where 0=0 ]+;
	[Select cidchaves ]+;
	[from SigMvCcr where 0=0 ]+;
Thisform.podatamgr.SqlExecute(lcQueryTit, 'crTitulos')
Select crTitulos
Update crTitulos Set dias = 0
Update crTitulos Set dias = Date() - Ttod(crTitulos.vencs)
	.colEmp.ControlSource = 'crTitulos.Emps'
	.colTitulo.ControlSource = 'crTitulos.titulos'
	.colEmissor.ControlSource = 'crTitulos.emissor'
	.colVencto.ControlSource = 'crTitulos.vencs'
	.colVlOrig.ControlSource = 'crTitulos.valors'
	.colVlPagar.ControlSource = 'crTitulos.vlpagar'
	.colMoeda.ControlSource = 'crTitulos.moedas'
	.colTitBanc.ControlSource = 'crTitulos.titbans'
	.colDias.ControlSource = 'crTitulos.Dias'
	.colJuros.ControlSource = "Iif(crTitulos.Valors - crTitulos.ValPags = 0,0,Round((crTitulos.Valors * (1 + (crTitulos.Juros / 100)) ^ (date() - Ttod(crTitulos.Vencs))) - crTitulos.Valors ,2))"
	.colUsuario.ControlSource = 'crTitulos.usuconfs'
	.colDopcs.ControlSource = 'crTitulos.dopcs'
	.colUsuOrig.ControlSource = 'crTitulos.usualts'
	.colDepto.ControlSource = 'crTitulos.bContas'
	.colResp.ControlSource = 'crTitulos.rContas'
Select crTitulos
lcQuery = [Select Cemps From SigCdEmp Where Ativas = 1]
If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalEmp]) < 1)
Select LocalEmp
ThisForm.podatamgr.SqlExecute([Select * From SigCdVca], [crSigCdVca])
ThisForm.podatamgr.SqlExecute([Select * From SigCdUsu Where Not cAtivos='N'], [CrSigCdUsu])
Select crSigCdVca
If Seek(lcUsuario,[crSigCdVca],[Resp])
Select crSigCdUsu
If Seek(lcUsuario,[crSigCdUsu],[Usuarios])
lcQueryTit = [Select a.Emps,a.titulos, a.vencs, a.valors, a.valpags, a.moedas, a.CidChaves, a.EmpDopNcs, ]+;
	[From SigMvCpv a ] + ;
	[Left Join SigCdCli b On a.Contems=b.Iclis  ]+;
	[Left Join SigCdCli d On a.Contas=d.Iclis ] +;
	[Left Join SigCdUsu c On a.UsuAlts = c.Usuarios  ]+;
	[Left Join SigOpOpe o On a.dopcs = o.dopes ]+;
	[And a.Titulos in(Select Titulos from SigMvCpv where 0=0 ] + ;
	[ Union All Select a.Emps, a.titulos, a.vencs, a.valors, a.valpags, a.moedas, a.cidchaves, a.empdopNcs, ]+;
	[From SigMvCcr a ] +;
	[Left Join SigCdCli b On a.Contems=b.Iclis  ]+;
	[Left Join SigCdCli d On a.Contas=d.Iclis ] +;
	[Left Join SigCdUsu c On a.UsuAlts = c.Usuarios  ]+;
	[Left Join SigOpOpe o On a.dopcs = o.dopes ]+;
	[And a.Titulos in(Select Titulos from SigMvCcr where 0=0 ] + ;
Select crTitulos
	lcQuery = [Select NDopes, RealPrevs ] + ;
		[From SigOpOpe ] + ;
	If (Thisform.poDataMgr.SqlExecute(lcQuery, 'crSigOpOpe') < 1)
	lcQuery = [Select cIdChaves ] + ;
		[From SigCdPgr ] + ;
	If (Thisform.poDataMgr.SqlExecute(lcQuery, 'crAchou') < 1)
		lcQuery = [Select cIdChaves ] + ;
			[From SigMvCab ] + ;
		If (Thisform.poDataMgr.SqlExecute(lcQuery, 'crAchou') < 1)
		lcQuery = [Select cIdChaves ] + ;
			[From SigCqChm ] + ;
		If (Thisform.poDataMgr.SqlExecute(lcQuery, 'crAchou') < 1)
		lcQuery = [Select cIdChaves ] + ;
			[From SigPrCtb ] + ;
		If (Thisform.poDataMgr.SqlExecute(lcQuery, 'crAchou') < 1)
		lcQuery = [Select cIdChaves ] + ;
			[From SigCdNec ] + ;
		If (Thisform.poDataMgr.SqlExecute(lcQuery, 'crAchou') < 1)
	Select Distinct usuarios ;
	  From crSigCdUsu ;
	select Selecao
	If !Seek(UPPER(this.value))
	Select Distinct resp ;
	  From crSigCdVca ;
	select Selecao
	If !Seek(this.value)
	Select Distinct Deptos ;
	  From crSigCdUsu ;
	select Selecao
	If !Seek(this.value)
	lcQuery = [Select NDopes, RealPrevs From SigOpOpe Where Dopes = ?lcDopc ]
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpOpe') < 1)
	Select crTitulos

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigCnTit.prg) - TRECHOS RELEVANTES PARA PASS SQL (1861 linhas total):

*-- Linhas 552 a 570:
552:         *
553:         *    Alimenta "a.rcontas = COALESCE(NULLIF(?lcResp,''),a.rcontas)" na
554:         *    query do BO (this_cResponsavel). O Valid do legado faz
555:         *    "Select Distinct resp From crSigCdVca Into Cursor Selecao" -
556:         *    SigCdVca.Resp char(20) eh o responsavel pelo titulo.
557:         *----------------------------------------------------------------------
558:         THIS.AddObject("lbl_4c_Label8", "Label")
559:         WITH THIS.lbl_4c_Label8
560:             .AutoSize   = .F.
561:             .Top        = 145
562:             .Left       = 178
563:             .Width      = 73
564:             .Height     = 15
565:             .FontName   = "Tahoma"
566:             .FontSize   = 8
567:             .FontItalic = .F.
568:             .Alignment  = 0
569:             .BackStyle  = 0
570:             .ForeColor  = RGB(90, 90, 90)

*-- Linhas 592 a 610:
592:         *
593:         *    Alimenta "a.bcontas = COALESCE(NULLIF(?lcDptResp,''),a.bcontas)"
594:         *    na query do BO (this_cDepartamento). O Valid do legado faz
595:         *    "Select Distinct Deptos From crSigCdUsu Into Cursor Selecao" -
596:         *    SigCdUsu.Deptos char(10).
597:         *----------------------------------------------------------------------
598:         THIS.AddObject("lbl_4c_Label10", "Label")
599:         WITH THIS.lbl_4c_Label10
600:             .AutoSize   = .F.
601:             .Top        = 169
602:             .Left       = 170
603:             .Width      = 81
604:             .Height     = 15
605:             .FontName   = "Tahoma"
606:             .FontSize   = 8
607:             .FontItalic = .F.
608:             .Alignment  = 0
609:             .BackStyle  = 0
610:             .ForeColor  = RGB(90, 90, 90)

*-- Linhas 638 a 656:
638:         *    SigCnTitBO.MontarSqlTitulos (scontas/sGrupos/contems/grupems sao
639:         *    colunas de SigMvCpv/SigMvCcr, nao de SigCdGcr/SigCdCli).
640:         *
641:         *    getConta e getDConta sao um PAR com ControlSource compartilhado
642:         *    (o legado resolve um a partir do outro via fAcessoContas) -
643:         *    resolvidos aqui nos handlers de LostFocus de cada campo.
644:         *
645:         *    Get_class3 (1o digito da classe, usado so para agilizar a
646:         *    pesquisa) tem When = Return .F. no legado - o campo NUNCA recebe
647:         *    foco, e por isso nasce com Enabled = .F. e so exibe o valor
648:         *    default de THIS.this_oBusinessObject.this_nDigitoClasse.
649:         *----------------------------------------------------------------------
650:         THIS.AddObject("lbl_4c_Label3", "Label")
651:         WITH THIS.lbl_4c_Label3
652:             .AutoSize   = .F.
653:             .Top        = 194
654:             .Left       = 160
655:             .Width      = 91
656:             .Height     = 15

*-- Linhas 790 a 847:
790:             USE IN (loc_cTemp)
791:         ENDIF
792: 
793:         IF SQLEXEC(gnConnHandle, "SELECT TOP 1 " + par_cCampo + " FROM " + par_cTabela + ;
794:                 " WHERE " + par_cCampo + " = " + EscaparSQL(par_cValor), loc_cTemp) > 0
795:             loc_lExiste = USED(loc_cTemp) AND RECCOUNT(loc_cTemp) > 0
796:         ENDIF
797: 
798:         IF USED(loc_cTemp)
799:             USE IN (loc_cTemp)
800:         ENDIF
801: 
802:         RETURN loc_lExiste
803:     ENDFUNC
804: 
805:     *==========================================================================
806:     * AbrirListaDistinta - equivalente ao fwbuscasel do legado: monta
807:     * "Select Distinct <campo> From <tabela>" num cursor temporario e exibe o
808:     * FormBuscaAuxiliar no modo "cursor ja populado" (API manual, sem segunda
809:     * consulta - CLAUDE.md regra #37/#166). Devolve o valor escolhido, ou ""
810:     * se o usuario cancelou.
811:     *==========================================================================
812:     PROTECTED FUNCTION AbrirListaDistinta(par_cTabela, par_cCampo, par_cWhereExtra, par_cTitulo)
813:         LOCAL loc_cTemp, loc_cSQL, loc_oBusca, loc_cResultado
814: 
815:         loc_cResultado = ""
816:         loc_cTemp      = "cursor_4c_TitListaTemp"
817: 
818:         IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
819:             RETURN loc_cResultado
820:         ENDIF
821: 
822:         IF USED(loc_cTemp)
823:             USE IN (loc_cTemp)
824:         ENDIF
825: 
826:         loc_cSQL = "SELECT DISTINCT " + par_cCampo + " FROM " + par_cTabela + ;
827:             " WHERE " + par_cCampo + " <> " + EscaparSQL("") + ;
828:             IIF(VARTYPE(par_cWhereExtra) = "C" AND !EMPTY(par_cWhereExtra), ;
829:                 " AND " + par_cWhereExtra, "") + ;
830:             " ORDER BY " + par_cCampo
831: 
832:         IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) > 0 AND USED(loc_cTemp) AND RECCOUNT(loc_cTemp) > 0
833:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
834:             loc_oBusca.this_cCursorDestino  = loc_cTemp
835:             loc_oBusca.this_cCampoCodigo    = par_cCampo
836:             loc_oBusca.this_cCampoDescricao = par_cCampo
837:             loc_oBusca.this_cTitulo         = par_cTitulo
838:             loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = par_cTitulo
839:             loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = par_cTitulo
840:             loc_oBusca.mAddColuna(par_cCampo, "", par_cCampo)
841: 
842:             IF loc_oBusca.Mostrar()
843:                 loc_cResultado = loc_oBusca.cCodigoSelecionado
844:             ENDIF
845:             loc_oBusca.Release()
846:         ENDIF
847: 

*-- Linhas 1005 a 1029:
1005:             USE IN (loc_cTemp)
1006:         ENDIF
1007: 
1008:         loc_cSQL = "SELECT TOP 1 " + par_cCampoRetorno + " FROM SigCdCli WHERE " + ;
1009:             par_cCampoFiltro + " = " + EscaparSQL(par_cValor)
1010:         IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(par_cGrupo)
1011:             loc_cSQL = loc_cSQL + " AND Grupos = " + EscaparSQL(par_cGrupo)
1012:         ENDIF
1013: 
1014:         IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) > 0 AND USED(loc_cTemp) AND RECCOUNT(loc_cTemp) > 0
1015:             loc_cResultado = ALLTRIM(TratarNulo(EVALUATE(loc_cTemp + "." + par_cCampoRetorno), ""))
1016:         ENDIF
1017: 
1018:         IF USED(loc_cTemp)
1019:             USE IN (loc_cTemp)
1020:         ENDIF
1021: 
1022:         RETURN loc_cResultado
1023:     ENDFUNC
1024: 
1025:     *==========================================================================
1026:     * AbrirBuscaConta - abre o picker de Conta (SigCdCli) buscando por
1027:     * par_cCampoBusca = par_cValorBusca, restrito ao Grupo corrente quando
1028:     * preenchido. Preenche getConta E getDConta com a linha escolhida -
1029:     * reproduz o 5o/6o parametro por-referencia do fAcessoContas legado.

*-- Linhas 1040 a 1058:
1040: 
1041:         loc_cFiltro = ""
1042:         IF !EMPTY(ALLTRIM(THIS.txt_4c_Grupo.Value))
1043:             loc_cFiltro = "Grupos = " + EscaparSQL(ALLTRIM(THIS.txt_4c_Grupo.Value))
1044:         ENDIF
1045: 
1046:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdCli", ;
1047:             "cursor_4c_BuscaConta", loc_cCampo, loc_cValor, "Selecao de Conta", ;
1048:             .F., .F., loc_cFiltro)
1049: 
1050:         IF VARTYPE(loc_oBusca) = "O"
1051:             IF !loc_oBusca.this_lAchouRegistro
1052:                 loc_oBusca.mAddColuna("Iclis", "", "Conta")
1053:                 loc_oBusca.mAddColuna("Rclis", "", "Descricao")
1054:                 loc_oBusca.Show()
1055:             ENDIF
1056: 
1057:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaConta")
1058:                 THIS.txt_4c_Conta.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaConta.Iclis, ""))

*-- Linhas 1308 a 1351:
1308:     * DIRETA do form, com a geometria do dump (Top 227 / Left 26 / 1146x428).
1309:     *
1310:     * Aqui entram SO as propriedades que nao dependem de dado: RecordSource,
1311:     * ControlSource, Width das colunas e Caption dos headers ficam em
1312:     * VincularGrade(), chamada depois que o cursor existe. Amarrar
1313:     * ControlSource a um cursor inexistente derruba o Init e a tela nao abre
1314:     * (CLAUDE.md regra #41).
1315:     *==========================================================================
1316:     PROTECTED PROCEDURE ConfigurarPaginaLista()
1317:         LOCAL loc_oGrid, loc_nCol, loc_oColuna
1318: 
1319:         THIS.AddObject("grd_4c_Dados", "Grid")
1320:         loc_oGrid = THIS.grd_4c_Dados
1321: 
1322:         WITH loc_oGrid
1323:             .Top                = 227
1324:             .Left               = 26
1325:             .Width              = 1146
1326:             .Height             = 428
1327:             .ColumnCount        = 15
1328:             .RowHeight          = 17
1329:             .ScrollBars         = 3
1330:             .FontName           = "Tahoma"
1331:             .FontSize           = 8
1332:             .GridLineColor      = RGB(238, 238, 238)
1333:             .AllowAutoColumnFit = 2
1334:             *-- Grade de consulta: sem as barras laterais de marcacao
1335:             .RecordMark         = .F.
1336:             .DeleteMark         = .F.
1337:         ENDWITH
1338: 
1339:         *-- Propriedades comuns a TODAS as 15 colunas, conforme o dump:
1340:         *-- colunas travadas (Movable/Resizable = .F.), somente leitura, e o
1341:         *-- Text1 sem borda e sem margem sobre fundo branco.
1342:         FOR loc_nCol = 1 TO 15
1343:             loc_oColuna = EVALUATE("loc_oGrid.Column" + TRANSFORM(loc_nCol))
1344:             WITH loc_oColuna
1345:                 .FontName  = "Tahoma"
1346:                 .FontSize  = 8
1347:                 .Movable   = .F.
1348:                 .Resizable = .F.
1349:                 .ReadOnly  = .T.
1350:                 .Visible   = .T.
1351:                 WITH .Header1

*-- Linhas 1392 a 1448:
1392:     * reaplica tudo o que o rebind reseta. Transcreve o bloco
1393:     * "With Thisform.grdTitulos" do metodo atualizagrade do legado.
1394:     *
1395:     * ORDEM (CLAUDE.md regras #35c e #41): RecordSource -> ControlSource ->
1396:     * formatacao de fonte -> Width -> Header1.Caption -> cores dinamicas.
1397:     * A coluna Juros nao tem coluna no cursor: o ControlSource dela eh a
1398:     * EXPRESSAO de calculo do legado, transcrita literalmente.
1399:     *==========================================================================
1400:     PROTECTED PROCEDURE VincularGrade()
1401:         LOCAL loc_oGrid, loc_cDinForeColor, loc_cDinBackColor
1402: 
1403:         IF !USED("cursor_4c_Titulos")
1404:             RETURN .F.
1405:         ENDIF
1406: 
1407:         loc_oGrid = THIS.grd_4c_Dados
1408: 
1409:         loc_oGrid.RecordSource = ""
1410:         loc_oGrid.ColumnCount  = 15
1411:         loc_oGrid.RecordSource = "cursor_4c_Titulos"
1412: 
1413:         WITH loc_oGrid
1414:             .Column1.ControlSource  = "cursor_4c_Titulos.Emps"
1415:             .Column2.ControlSource  = "cursor_4c_Titulos.Titulos"
1416:             .Column3.ControlSource  = "cursor_4c_Titulos.Emissor"
1417:             .Column4.ControlSource  = "cursor_4c_Titulos.Vencs"
1418:             .Column5.ControlSource  = "cursor_4c_Titulos.Valors"
1419:             .Column6.ControlSource  = "cursor_4c_Titulos.VlPagar"
1420:             .Column7.ControlSource  = "cursor_4c_Titulos.Moedas"
1421:             .Column8.ControlSource  = "cursor_4c_Titulos.TitBans"
1422:             .Column9.ControlSource  = "cursor_4c_Titulos.Dias"
1423:             *-- Legado: Iif(Valors - ValPags = 0, 0, Round((Valors * (1 + (Juros/100))
1424:             *-- ^ (date() - Ttod(Vencs))) - Valors, 2)) - juros compostos por dia de
1425:             *-- atraso. TTOD aqui eh valido: Vencs eh coluna datetime vinda do SQLEXEC.
1426:             .Column10.ControlSource = "IIF(cursor_4c_Titulos.Valors - cursor_4c_Titulos.ValPags = 0, 0, " + ;
1427:                 "ROUND((cursor_4c_Titulos.Valors * (1 + (cursor_4c_Titulos.Juros / 100)) ^ " + ;
1428:                 "(DATE() - TTOD(cursor_4c_Titulos.Vencs))) - cursor_4c_Titulos.Valors, 2))"
1429:             .Column11.ControlSource = "cursor_4c_Titulos.UsuConfs"
1430:             .Column12.ControlSource = "cursor_4c_Titulos.Dopcs"
1431:             .Column13.ControlSource = "cursor_4c_Titulos.UsuAlts"
1432:             .Column14.ControlSource = "cursor_4c_Titulos.bContas"
1433:             .Column15.ControlSource = "cursor_4c_Titulos.rContas"
1434:         ENDWITH
1435: 
1436:         *-- Fonte ANTES das larguras (o SetAll reseta Column.Width)
1437:         THIS.FormatarGridLista(loc_oGrid)
1438: 
1439:         WITH loc_oGrid
1440:             .Column1.Width  = 31
1441:             .Column2.Width  = 76
1442:             .Column3.Width  = 190
1443:             .Column4.Width  = 67
1444:             .Column5.Width  = 80
1445:             .Column6.Width  = 80
1446:             .Column7.Width  = 30
1447:             .Column8.Width  = 68
1448:             .Column9.Width  = 31


### BO (C:\4c\projeto\app\classes\SigCnTitBO.prg):
*============================================================================
* SigCnTitBO.prg - Business Object para Pesquisa Global de Titulos
*
* Form OPERACIONAL (consulta) - NAO eh CRUD de uma tabela unica.
* O resultado (cursor_4c_Titulos / legado crTitulos) vem de uma UNION de
* duas tabelas de movimento, filtradas por vencimento/usuario/grupo/conta:
*   - SigMvCpv (titulos a pagar)   - PK composta, alias 'a' no legado
*   - SigMvCcr (titulos a receber) - PK composta, alias 'a' no legado
*   - Join SigCdCli (emitente/contas), SigCdUsu (usuario alteracao),
*     SigOpOpe (operacao/juros)
*
* Como nao ha gravacao (Insert/Update/Delete) nesta tela, o comportamento
* padrao herdado de BusinessBase (recusar a operacao) ja eh o correto -
* nenhuma subclasse de Inserir()/Atualizar()/ExecutarExclusao() eh criada.
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
* Fase 2  : Metodos de negocio (busca de titulos, acesso a empresas, defaults
*           de usuario, disponibilidade do botao Movimento, exportacao Excel)
*           + CarregarDoCursor() / LimparDadosTitulo() / ObterChavePrimaria()
*           para o titulo da linha corrente da grade
*============================================================================

DEFINE CLASS SigCnTitBO AS BusinessBase

    *==========================================================================
    * Propriedades de filtro - espelham os campos de SIGCNTIT.Pagina.Filtros
    *==========================================================================
    this_dDataInicial    = {}    && Dt_inicial - inicio do periodo de vencimento
    this_dDataFinal      = {}    && Dt_final   - fim do periodo de vencimento
    this_cUsuario        = ""    && txtUsuario  - usuario que alterou/originou o titulo
    this_cResponsavel    = ""    && txtUsuResp  - responsavel pelo titulo
    this_cDepartamento   = ""    && txtDptResp  - departamento responsavel
    this_cGrupo          = ""    && getGrupo    - grupo da conta (sub-filtro de contas)
    this_cConta          = ""    && getConta    - conta (sub-filtro de contas)
    this_cDescConta      = ""    && getDConta   - descricao da conta (exibicao, somente leitura)
    this_nDigitoClasse   = 5     && Get_class3  - 1o digito da classe (agiliza a pesquisa)
    this_cEmpresasFiltro = ""    && multemps    - lista "('001','002',...)" das empresas que o usuario tem acesso

    *==========================================================================
    * Propriedades do TITULO CORRENTE - espelham, uma a uma, as colunas de
    * cursor_4c_Titulos (legado crTitulos) e sao preenchidas por
    * CarregarDoCursor() a partir da linha selecionada na grade.
    *
    * Os nomes repetem a grafia das colunas (inclusive o sufixo "s"), e o
    * prefixo segue o TIPO REAL conferido em docs/schema.sql:
    *   char -> this_c | numeric -> this_n | datetime -> this_d
    * As 4 colunas calculadas na propria query (Flags, Dias, Emissor, VlPagar)
    * e o literal Tipo (P/R) tambem entram, porque a grade e os botoes
    * Movimento/Impressao do legado leem direto dessas colunas.
    *==========================================================================
    this_cEmps         = ""    && a.Emps        char(3)       - empresa do titulo
    this_cTitulos      = ""    && a.Titulos     char(10)      - numero do titulo
    this_dVencs        = {}    && a.Vencs       datetime      - vencimento
    this_nValors       = 0     && a.Valors      numeric(11,2) - valor original
    this_nValPags      = 0     && a.ValPags     numeric(11,2) - valor pago
    this_cMoedas       = ""    && a.Moedas      char(3)       - moeda
    this_cCidChaves    = ""    && a.CidChaves   char(20)      - PK (this_cCampoChave)
    this_cEmpDopNcs    = ""    && a.EmpDopNcs   char(29)      - chave posicional Emps+Dopcs+Numcs
    this_cBGrupos      = ""    && a.bGrupos     char(10)      - grupo do departamento
    this_cBContas      = ""    && a.bContas     char(10)      - departamento responsavel
    this_cTipos        = ""    && a.Tipos       char(1)       - tipo do registro (filtrado = espaco)
    this_cPagos        = ""    && a.Pagos       char(1)       - marca de pago
    this_nFlags        = 0     && 0 AS Flags                  - coluna fixa da query legado
    this_cRclis        = ""    && b.Rclis       char(50)      - razao do emitente (Contems)
    this_dDatas        = {}    && a.Datas       datetime      - data de emissao
    this_cHist2s       = ""    && a.Hist2s      char(80)      - historico complementar
    this_nTitCancs     = 0     && a.TitCancs    numeric(1,0)  - 1 = titulo cancelado
    this_cUsuConfs     = ""    && a.UsuConfs    char(10)      - usuario conferente
    this_dDtConfs      = {}    && a.DtConfs     datetime      - data da conferencia
    this_nValocurs     = 0     && a.Valocurs    numeric(11,2) - valor na moeda corrente
    this_nNoperCancs   = 0     && a.NoperCancs  numeric(7,0)  - operacao do cancelamento
    this_cUsuAlts      = ""    && a.UsuAlts     char(10)      - usuario originador
    this_cTitBans      = ""    && a.TitBans     char(12)      - titulo no banco
    this_cNComps       = ""    && c.NComps      char(30)      - nome completo do usuario
    this_nNopers       = 0     && a.Nopers      numeric(7,0)  - numero da operacao
    this_nDias         = 0     && 9999 AS Dias                - recalculado: DATE() - vencimento
    this_cRcli2s       = ""    && d.Rclis       char(50)      - razao da conta (Contas)
    this_cJobs         = ""    && a.Jobs        char(10)      - job/centro
    this_nJuros        = 0     && o.Juros       numeric(4,2)  - percentual de juros da operacao
    this_nLancCCEs     = 0     && o.LancCCEs    numeric(1,0)  - 1 = emissor vem de d.Rclis
    this_cDopcs        = ""    && a.Dopcs       char(20)      - operacao de cobranca
    this_nNumcs        = 0     && a.Numcs       numeric(6,0)  - numero da cobranca
    this_cEmissor      = ""    && CASE ... AS Emissor         - emissor ja resolvido pela query
    this_nVlPagar      = 0     && Valors-ValPags AS VlPagar   - saldo a pagar
    this_cRContas      = ""    && a.rContas     char(10)      - responsavel
    this_cTipo         = ""    && P / R AS Tipo               - lado da UNION (Pagar/Receber)
    this_cDopes        = ""    && a.Dopes       char(20)      - operacao de emissao
    this_nNumes        = 0     && a.Numes       numeric(6,0)  - numero da emissao
    this_cVOpers       = ""    && a.VOpers      char(10)      - Emps(3) + numero da operacao(7)

    *-- Cache do ultimo "Select NDopes, RealPrevs From SigOpOpe" consultado por
    *-- ObterCasoMovimento() - evita reconsultar no Form quando ele precisar
    *-- do NDopes para outro fim.
    this_nNDopesOperacao    = 0
    this_nRealPrevsOperacao = 0

    *==========================================================================
    * Init - Inicializa o Business Object configurando tabela e chave primaria
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMvCpv"
            THIS.this_cCampoChave = "CidChaves"
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CapturarEmpresasAcesso - Monta THIS.this_cEmpresasFiltro com a lista
    * "('001','002',...)" das empresas ATIVAS que o usuario logado tem acesso.
    * Equivalente ao metodo "listaempresas" do legado (fAcessoEmpresa em modo
    * 'C' = check). Chamado pelo Form no Init e por BuscarTitulos() quando a
    * lista ainda nao foi montada.
    *==========================================================================
    PROCEDURE CapturarEmpresasAcesso()
        LOCAL loc_cSQL, loc_cLista, loc_cUsuario, loc_cTemp, loc_lResultado

        loc_lResultado = .F.
        loc_cLista     = ""
        loc_cTemp      = "cursor_4c_TitEmpTemp"
        loc_cUsuario   = IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cEmpresasFiltro = "('')"
            RETURN .F.
        ENDIF

        TRY
            loc_cSQL = "SELECT Cemps FROM SigCdEmp WHERE Ativas = 1"

            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) > 0
                SELECT (loc_cTemp)
                SCAN
                    IF VerificarAcessoEmpresa(loc_cUsuario, ALLTRIM(EVALUATE(loc_cTemp + ".Cemps")))
                        loc_cLista = loc_cLista + IIF(!EMPTY(loc_cLista), ",", "") + ;
                            EscaparSQL(ALLTRIM(EVALUATE(loc_cTemp + ".Cemps")))
                    ENDIF
                ENDSCAN
                USE IN (loc_cTemp)
            ENDIF

            THIS.this_cEmpresasFiltro = IIF(!EMPTY(loc_cLista), "(" + loc_cLista + ")", "('')")
            loc_lResultado = .T.
        CATCH TO loc_oErro
            THIS.this_cEmpresasFiltro = "('')"
            MsgErro(loc_oErro.Message, "Erro")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ObterResponsavelPadrao - Se o usuario informado tiver registro em
    * SigCdVca.Resp, devolve o proprio usuario (default de txtUsuResp no
    * legado); senao devolve "".
    *==========================================================================
    PROCEDURE ObterResponsavelPadrao(par_cUsuario)
        LOCAL loc_cResultado, loc_cUsuario, loc_cTemp

        loc_cResultado = ""
        loc_cUsuario   = ALLTRIM(IIF(VARTYPE(par_cUsuario) = "C", par_cUsuario, ""))
        loc_cTemp      = "cursor_4c_TitVcaTemp"

        IF EMPTY(loc_cUsuario) OR TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN loc_cResultado
        ENDIF

        TRY
            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT Resp FROM SigCdVca WHERE Resp = " + ;
                    EscaparSQL(loc_cUsuario), loc_cTemp) > 0
                IF RECCOUNT(loc_cTemp) > 0
                    loc_cResultado = loc_cUsuario
                ENDIF
                USE IN (loc_cTemp)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            loc_cResultado = ""
        ENDTRY

        RETURN loc_cResultado
    ENDPROC

    *==========================================================================
    * ObterDepartamentoPadrao - Devolve o departamento (Deptos) do usuario
    * informado em SigCdUsu (ignorando usuarios inativos), ou "" se nao achar.
    *==========================================================================
    PROCEDURE ObterDepartamentoPadrao(par_cUsuario)
        LOCAL loc_cResultado, loc_cUsuario, loc_cTemp

        loc_cResultado = ""
        loc_cUsuario   = ALLTRIM(IIF(VARTYPE(par_cUsuario) = "C", par_cUsuario, ""))
        loc_cTemp      = "cursor_4c_TitUsuTemp"

        IF EMPTY(loc_cUsuario) OR TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN loc_cResultado
        ENDIF

        TRY
            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT Deptos FROM SigCdUsu WHERE Usuarios = " + ;
                    EscaparSQL(loc_cUsuario) + " AND NOT cAtivos = " + EscaparSQL("N"), loc_cTemp) > 0
                IF RECCOUNT(loc_cTemp) > 0
                    loc_cResultado = TratarNulo(EVALUATE(loc_cTemp + ".Deptos"), "C")
                ENDIF
                USE IN (loc_cTemp)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            loc_cResultado = ""
        ENDTRY

        RETURN loc_cResultado
    ENDPROC

    *==========================================================================
    * MontarSqlTitulos (PROTECTED) - Monta UM lado da UNION ALL (SigMvCpv ou
    * SigMvCcr) da pesquisa de titulos, com os mesmos joins, filtros e colunas
    * calculadas do metodo "atualizagrade" do legado. Chamado so por
    * BuscarTitulos() - nunca pelo Form.
    *==========================================================================
    PROTECTED PROCEDURE MontarSqlTitulos(par_cTabela, par_cTipo, par_cDataIni, par_cDataFim, par_cFiltroComuns)
        LOCAL loc_cSQL, loc_cFiltroChave

        loc_cFiltroChave = ""
        IF !EMPTY(THIS.this_cConta) OR !EMPTY(THIS.this_cGrupo)
            loc_cFiltroChave = " AND a.cidchaves IN (" + ;
                "SELECT cidchaves FROM " + par_cTabela + " WHERE 0 = 0"
            IF !EMPTY(THIS.this_cConta)
                loc_cFiltroChave = loc_cFiltroChave + " AND scontas = " + EscaparSQL(ALLTRIM(THIS.this_cConta))
            ENDIF
            IF !EMPTY(THIS.this_cGrupo)
                loc_cFiltroChave = loc_cFiltroChave + " AND sGrupos = " + EscaparSQL(ALLTRIM(THIS.this_cGrupo))
            ENDIF
            loc_cFiltroChave = loc_cFiltroChave + ;
                " UNION ALL SELECT cidchaves FROM " + par_cTabela + " WHERE 0 = 0"
            IF !EMPTY(THIS.this_cConta)
                loc_cFiltroChave = loc_cFiltroChave + " AND contems = " + EscaparSQL(ALLTRIM(THIS.this_cConta))
            ENDIF
            IF !EMPTY(THIS.this_cGrupo)
                loc_cFiltroChave = loc_cFiltroChave + " AND grupems = " + EscaparSQL(ALLTRIM(THIS.this_cGrupo))
            ENDIF
            loc_cFiltroChave = loc_cFiltroChave + ")"
        ENDIF

        loc_cSQL = ;
            "SELECT a.Emps, a.Titulos, a.Vencs, a.Valors, a.ValPags, a.Moedas, a.CidChaves, a.EmpDopNcs, " + ;
            "a.bGrupos, a.bContas, a.Tipos, a.Pagos, 0 AS Flags, b.Rclis, a.Datas, a.Hist2s, a.TitCancs, " + ;
            "a.UsuConfs, a.DtConfs, a.Valocurs, a.NoperCancs, a.UsuAlts, a.TitBans, c.NComps, " + ;
            "a.Nopers, 9999 AS Dias, d.Rclis AS Rcli2s, a.Jobs, o.Juros, o.LancCCEs, a.Dopcs, a.Numcs, " + ;
            "CASE o.LancCCEs WHEN 1 THEN d.Rclis ELSE b.Rclis END AS Emissor, " + ;
            "a.Valors - a.ValPags AS VlPagar, a.rContas, " + EscaparSQL(par_cTipo) + " AS Tipo, " + ;
            "a.Dopes, a.Numes, a.VOpers " + ;
            "FROM " + par_cTabela + " a " + ;
            "LEFT JOIN SigCdCli b ON a.Contems = b.Iclis " + ;
            "LEFT JOIN SigCdCli d ON a.Contas = d.Iclis " + ;
            "LEFT JOIN SigCdUsu c ON a.UsuAlts = c.Usuarios " + ;
            "LEFT JOIN SigOpOpe o ON a.Dopcs = o.Dopes " + ;
            "WHERE a.Vencs BETWEEN " + par_cDataIni + " AND " + par_cDataFim + " " + ;
            "AND a.Opers = " + EscaparSQL("C") + " " + ;
            "AND a.Tipos = " + EscaparSQL(SPACE(1)) + ;
            par_cFiltroComuns + ;
            loc_cFiltroChave + ;
            " AND a.Emps IN " + THIS.this_cEmpresasFiltro

        RETURN loc_cSQL
    ENDPROC

    *==========================================================================
    * BuscarTitulos - Monta e executa a UNION ALL (SigMvCpv + SigMvCcr) com os
    * filtros atuais (this_dDataInicial/Final, this_cUsuario, this_cResponsavel,
    * this_cDepartamento, this_cGrupo, this_cConta, this_cEmpresasFiltro) e
    * popula cursor_4c_Titulos (alias do legado crTitulos), com os mesmos
    * indices por coluna usados pelos cliques de cabecalho da grade.
    *
    * Equivalente ao metodo "atualizagrade" do legado - chamado pelo Form no
    * Init e no clique de Processar.
    *==========================================================================
    PROCEDURE BuscarTitulos()
        LOCAL loc_cSQL, loc_cFiltroComuns, loc_cDataIni, loc_cDataFim
        LOCAL loc_cTemp, loc_lResultado, loc_lProsseguir

        loc_lResultado  = .F.
        loc_lProsseguir = .T.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + ;
                "o dispon" + CHR(237) + "vel"
            RETURN .F.
        ENDIF

        IF EMPTY(THIS.this_cEmpresasFiltro)
            THIS.CapturarEmpresasAcesso()
        ENDIF

        loc_cDataIni = FormatarDataSQL(THIS.this_dDataInicial)
        loc_cDataFim = FormatarDataSQL(DATETIME(YEAR(THIS.this_dDataFinal), MONTH(THIS.this_dDataFinal), ;
            DAY(THIS.this_dDataFinal), 23, 59, 59))

        * -- Filtros comuns aos dois lados da UNION, so aplicados quando
        * -- preenchidos (equivalente ao Coalesce(Nullif(?param,''),coluna)
        * -- do legado - parametro vazio = filtro ignorado)
        loc_cFiltroComuns = ""
        IF !EMPTY(THIS.this_cUsuario)
            loc_cFiltroComuns = loc_cFiltroComuns + " AND a.usualts = " + EscaparSQL(ALLTRIM(THIS.this_cUsuario))
        ENDIF
        IF !EMPTY(THIS.this_cDepartamento)
            loc_cFiltroComuns = loc_cFiltroComuns + " AND a.bcontas = " + EscaparSQL(ALLTRIM(THIS.this_cDepartamento))
        ENDIF
        IF !EMPTY(THIS.this_cResponsavel)
            loc_cFiltroComuns = loc_cFiltroComuns + " AND a.rcontas = " + EscaparSQL(ALLTRIM(THIS.this_cResponsavel))
        ENDIF

        loc_cSQL = THIS.MontarSqlTitulos("SigMvCpv", "P", loc_cDataIni, loc_cDataFim, loc_cFiltroComuns) + ;
            " UNION ALL " + ;
            THIS.MontarSqlTitulos("SigMvCcr", "R", loc_cDataIni, loc_cDataFim, loc_cFiltroComuns)

        loc_cTemp = "cursor_4c_TitulosTemp"

        TRY
            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) < 0
                THIS.this_cMensagemErro = "Erro ao buscar t" + CHR(237) + "tulos: " + CapturarErroSQL()
                MsgErro(THIS.this_cMensagemErro, "Erro SQL")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                IF USED("cursor_4c_Titulos")
                    SELECT cursor_4c_Titulos
                    ZAP
                    APPEND FROM DBF(loc_cTemp)
                ELSE
                    SELECT * FROM (loc_cTemp) INTO CURSOR cursor_4c_Titulos READWRITE
                ENDIF

                USE IN (loc_cTemp)

                SELECT cursor_4c_Titulos
                REPLACE ALL dias WITH DATE() - TTOD(vencs)

                INDEX ON emps     TAG emps
                INDEX ON titulos  TAG titulos
                INDEX ON emissor  TAG emissor
                INDEX ON vencs    TAG vencimento
                INDEX ON valors   TAG vlorig
                INDEX ON vlpagar  TAG vlpagar
                INDEX ON moedas   TAG moeda
                INDEX ON titbans  TAG titbanco
                INDEX ON dias     TAG dias
                INDEX ON usuconfs TAG conferente
                INDEX ON dopcs    TAG operacao

                GO TOP IN cursor_4c_Titulos

                loc_lResultado = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em BuscarTitulos")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ExisteChaveEmTabela (PROTECTED) - Checa (via SELECT CidChaves) se existe
    * algum registro em par_cTabela cuja coluna par_cColunaChave bate com
    * par_cValor. Usado por VerificarMovimentoDisponivel() para os 4 criterios
    * de "ja anexado" do legado (SigCdPgr/SigMvCab/SigPrCtb/SigCdNec).
    *==========================================================================
    PROTECTED PROCEDURE ExisteChaveEmTabela(par_cTabela, par_cColunaChave, par_cValor)
        LOCAL loc_cTemp, loc_lExiste

        loc_cTemp   = "cursor_4c_TitAchouTemp"
        loc_lExiste = .F.

        IF USED(loc_cTemp)
            USE IN (loc_cTemp)
        ENDIF

        IF SQLEXEC(gnConnHandle, "SELECT CidChaves FROM " + par_cTabela + " WHERE " + ;
                par_cColunaChave + " = " + EscaparSQL(par_cValor), loc_cTemp) > 0
            loc_lExiste = (RECCOUNT(loc_cTemp) > 0)
            USE IN (loc_cTemp)
        ENDIF

        RETURN loc_lExiste
    ENDPROC

    *==========================================================================
    * VerificarMovimentoDisponivel - Repete os criterios do AfterRowColChange
    * do legado que habilitam o botao Movimento para o titulo corrente da
    * grade: ja gerado em SigCdPgr/SigMvCab, acesso liberado por operacao,
    * cheque emitido (SigCqChm) ou lancamento de contabilidade/necessidade de
    * caixa (SigPrCtb/SigCdNec). Parametros vem direto das colunas da linha
    * selecionada em cursor_4c_Titulos (Emps, Dopes, Numes, Dopcs, Numcs,
    * VOpers, Nopers).
    *==========================================================================
    PROCEDURE VerificarMovimentoDisponivel(par_cEmps, par_cDopes, par_nNumes, par_cDopcs, par_nNumcs, ;
            par_cVopers, par_nNopers)
        LOCAL loc_lAnexado, loc_cChaveNum, loc_cEmpOperacao, loc_nNumOperacao
        LOCAL loc_cTemp, loc_nNDopes

        loc_lAnexado = .F.

        IF !fChecaAcesso("SIGCNTIT", "MOVIMENTO")
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN .F.
        ENDIF

        loc_cChaveNum    = PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 6)
        loc_cEmpOperacao = LEFT(par_cVopers, 3)
        loc_nNumOperacao = VAL(PADL(ALLTRIM(SUBSTR(par_cVopers, 4)), 7))
        loc_cTemp        = "cursor_4c_TitAchouTemp"
        loc_nNDopes      = 0

        TRY
            IF USED("cursor_4c_TitOpeTemp")
                USE IN cursor_4c_TitOpeTemp
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT NDopes, RealPrevs FROM SigOpOpe WHERE Dopes = " + ;
                    EscaparSQL(ALLTRIM(par_cDopcs)), "cursor_4c_TitOpeTemp") > 0
                IF RECCOUNT("cursor_4c_TitOpeTemp") > 0
                    loc_nNDopes = NVL(cursor_4c_TitOpeTemp.NDopes, 0)
                ENDIF
                USE IN cursor_4c_TitOpeTemp
            ENDIF

            * -- 1) Ja gerou pagamento/recebimento (SigCdPgr)
            loc_lAnexado = THIS.ExisteChaveEmTabela("SigCdPgr", "EmpDopNums", loc_cChaveNum)

            * -- 2) Ja gerou lancamento contabil (SigMvCab)
            IF !loc_lAnexado
                loc_lAnexado = THIS.ExisteChaveEmTabela("SigMvCab", "EmpDopNums", loc_cChaveNum)
            ENDIF

            * -- 3) Acesso liberado para a operacao especifica
            IF !loc_lAnexado
                IF fChecaAcesso("C" + PADL(TRANSFORM(loc_nNDopes), 8, "0")) AND ;
                        !EMPTY(ALLTRIM(par_cEmps)) AND !EMPTY(ALLTRIM(par_cDopcs)) AND par_nNumcs != 0
                    loc_lAnexado = .T.
                ENDIF
            ENDIF

            * -- 4) Cheque emitido para a operacao (SigCqChm)
            IF !loc_lAnexado
                IF USED(loc_cTemp)
                    USE IN (loc_cTemp)
                ENDIF
                IF SQLEXEC(gnConnHandle, "SELECT CidChaves FROM SigCqChm WHERE Emps = " + ;
                        EscaparSQL(loc_cEmpOperacao) + " AND Numos = " + TRANSFORM(loc_nNumOperacao), loc_cTemp) > 0
                    loc_lAnexado = (RECCOUNT(loc_cTemp) > 0)
                    USE IN (loc_cTemp)
                ENDIF
            ENDIF

            * -- 5) Lancamento de contabilidade (SigPrCtb)
            IF !loc_lAnexado
                loc_lAnexado = THIS.ExisteChaveEmTabela("SigPrCtb", "EmpDopNums", loc_cChaveNum)
            ENDIF

            * -- 6) Necessidade de caixa (SigCdNec) - chave com largura diferente (EmpDnPs)
            IF !loc_lAnexado
                loc_lAnexado = THIS.ExisteChaveEmTabela("SigCdNec", "EmpDnPs", ;
                    PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 10))
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em VerificarMovimentoDisponivel")
            loc_lAnexado = .F.
        ENDTRY

        RETURN loc_lAnexado
    ENDPROC

    *==========================================================================
    * ObterCasoMovimento - MESMOS 6 criterios de VerificarMovimentoDisponivel/
    * AfterRowColChange, mas devolve QUAL deles bateu (na mesma ordem de
    * prioridade do Case do CmdMovimento.Click legado), para o Form decidir
    * qual tela de destino abrir:
    *
    *   0 = nenhum (botao Movimento fica desabilitado)
    *   1 = SigCdPgr    - ja gerou pagamento/recebimento
    *   2 = SigMvCab    - ja gerou lancamento de estoque
    *   3 = acesso liberado por operacao (Dopcs/Numcs preenchidos)
    *   4 = SigCqChm    - cheque emitido para a operacao
    *   5 = SigPrCtb    - lancamento de contabilidade
    *   6 = SigCdNec    - necessidade de caixa
    *
    * this_nNDopesOperacao/this_nRealPrevsOperacao ficam cacheados para quem
    * precisar deles sem reconsultar SigOpOpe (ex.: tela de destino do caso 3).
    *==========================================================================
    PROCEDURE ObterCasoMovimento(par_cEmps, par_cDopes, par_nNumes, par_cDopcs, par_nNumcs, ;
            par_cVopers, par_nNopers)
        LOCAL loc_nCaso, loc_cChaveNum, loc_cEmpOperacao, loc_nNumOperacao
        LOCAL loc_cTemp, loc_nNDopes, loc_oErro

        loc_nCaso = 0
        THIS.this_nNDopesOperacao    = 0
        THIS.this_nRealPrevsOperacao = 0

        IF !fChecaAcesso("SIGCNTIT", "MOVIMENTO")
            RETURN 0
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN 0
        ENDIF

        loc_cChaveNum    = PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 6)
        loc_cEmpOperacao = LEFT(par_cVopers, 3)
        loc_nNumOperacao = VAL(PADL(ALLTRIM(SUBSTR(par_cVopers, 4)), 7))
        loc_cTemp        = "cursor_4c_TitAchouTemp"
        loc_nNDopes      = 0

        TRY
            IF USED("cursor_4c_TitOpeTemp")
                USE IN cursor_4c_TitOpeTemp
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT NDopes, RealPrevs FROM SigOpOpe WHERE Dopes = " + ;
                    EscaparSQL(ALLTRIM(par_cDopcs)), "cursor_4c_TitOpeTemp") > 0
                IF RECCOUNT("cursor_4c_TitOpeTemp") > 0
                    loc_nNDopes = NVL(cursor_4c_TitOpeTemp.NDopes, 0)
                    THIS.this_nRealPrevsOperacao = NVL(cursor_4c_TitOpeTemp.RealPrevs, 0)
                ENDIF
                USE IN cursor_4c_TitOpeTemp
            ENDIF
            THIS.this_nNDopesOperacao = loc_nNDopes

            * -- 1) Ja gerou pagamento/recebimento (SigCdPgr)
            IF THIS.ExisteChaveEmTabela("SigCdPgr", "EmpDopNums", loc_cChaveNum)
                loc_nCaso = 1
            ENDIF

            * -- 2) Ja gerou lancamento contabil (SigMvCab)
            IF loc_nCaso = 0 AND THIS.ExisteChaveEmTabela("SigMvCab", "EmpDopNums", loc_cChaveNum)
                loc_nCaso = 2
            ENDIF

            * -- 3) Acesso liberado para a operacao especifica
            IF loc_nCaso = 0
                IF fChecaAcesso("C" + PADL(TRANSFORM(loc_nNDopes), 8, "0")) AND ;
                        !EMPTY(ALLTRIM(par_cEmps)) AND !EMPTY(ALLTRIM(par_cDopcs)) AND par_nNumcs != 0
                    loc_nCaso = 3
                ENDIF
            ENDIF

            * -- 4) Cheque emitido para a operacao (SigCqChm)
            IF loc_nCaso = 0
                IF USED(loc_cTemp)
                    USE IN (loc_cTemp)
                ENDIF
                IF SQLEXEC(gnConnHandle, "SELECT CidChaves FROM SigCqChm WHERE Emps = " + ;
                        EscaparSQL(loc_cEmpOperacao) + " AND Numos = " + TRANSFORM(loc_nNumOperacao), loc_cTemp) > 0
                    IF RECCOUNT(loc_cTemp) > 0
                        loc_nCaso = 4
                    ENDIF
                    USE IN (loc_cTemp)
                ENDIF
            ENDIF

            * -- 5) Lancamento de contabilidade (SigPrCtb)
            IF loc_nCaso = 0 AND THIS.ExisteChaveEmTabela("SigPrCtb", "EmpDopNums", loc_cChaveNum)
                loc_nCaso = 5
            ENDIF

            * -- 6) Necessidade de caixa (SigCdNec) - chave com largura diferente (EmpDnPs)
            IF loc_nCaso = 0 AND THIS.ExisteChaveEmTabela("SigCdNec", "EmpDnPs", ;
                    PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 10))
                loc_nCaso = 6
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em ObterCasoMovimento")
            loc_nCaso = 0
        ENDTRY

        RETURN loc_nCaso
    ENDPROC

    *==========================================================================
    * ExportarParaExcel - Exporta o cursor_4c_Titulos corrente para o arquivo
    * informado (XLS binario quando a extensao eh .xls, senao delimitado por
    * ';'), equivalente ao btnExcel.Click do legado. O nome/caminho do arquivo
    * (PutFile) e a validacao de pasta (fVerificaPasta) sao responsabilidade
    * do Form - esta camada so recebe o caminho ja resolvido.
    *==========================================================================
    PROCEDURE ExportarParaExcel(par_cCaminhoArquivo)
        LOCAL loc_lResultado, loc_cExtensao

        loc_lResultado = .F.

        IF VARTYPE(par_cCaminhoArquivo) != "C" OR EMPTY(par_cCaminhoArquivo)
            RETURN .F.
        ENDIF

        IF !USED("cursor_4c_Titulos")
            THIS.this_cMensagemErro = "N" + CHR(227) + "o h" + CHR(225) + " dados para exportar"
            RETURN .F.
        ENDIF

        TRY
            SELECT cursor_4c_Titulos
            loc_cExtensao = LOWER(ALLTRIM(JUSTEXT(par_cCaminhoArquivo)))

            IF loc_cExtensao == "xls"
                COPY TO (par_cCaminhoArquivo) TYPE XL5
            ELSE
                COPY TO (par_cCaminhoArquivo) DELIMITED WITH "" WITH CHARACTER ";"
            ENDIF

            loc_lResultado = FILE(par_cCaminhoArquivo)
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "Erro ao Exportar")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Carrega nas propriedades this_* o TITULO da linha
    * corrente do cursor informado (default: cursor_4c_Titulos, o alias que
    * BuscarTitulos() popula e que a grade usa como RecordSource).
    *
    * Sobrescreve o metodo homonimo de BusinessBase, que eh PUBLIC - por isso
    * NAO leva PROTECTED: o Form chama este metodo de fora, no
    * AfterRowColChange da grade (CLAUDE.md regra #51).
    *
    * Equivale ao bloco "lcEmpr = crTitulos.Emps / lcDope = crTitulos.Dopes /
    * lnNume = crTitulos.Numes / ..." repetido no AfterRowColChange, no
    * CmdMovimento.Click e no iDoc.Click do legado: em vez de reler o cursor em
    * cada handler, a linha corrente eh materializada aqui uma unica vez.
    *
    * Parametros: par_cAliasCursor - alias de origem (opcional)
    * Retorno   : .T. se carregou uma linha; .F. se o alias nao existe, esta
    *             vazio ou o ponteiro esta fora de registro (BOF/EOF).
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_cAlias, loc_nAreaAnterior, loc_lResultado

        loc_lResultado = .F.

        loc_cAlias = IIF(VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(par_cAliasCursor), ;
            ALLTRIM(par_cAliasCursor), "cursor_4c_Titulos")

        *-- Guardas ANTES do TRY: sem alias aberto, sem linha, ou com o ponteiro
        *-- fora de registro, nao ha o que carregar. Os RETURN ficam FORA do
        *-- TRY/CATCH (CLAUDE.md regra #1) e a limpeza evita que o Form siga
        *-- exibindo os dados do titulo ANTERIOR.
        IF !USED(loc_cAlias)
            THIS.LimparDadosTitulo()
            RETURN .F.
        ENDIF

        IF RECCOUNT(loc_cAlias) = 0 OR EOF(loc_cAlias) OR BOF(loc_cAlias)
            THIS.LimparDadosTitulo()
            RETURN .F.
        ENDIF

        loc_nAreaAnterior = SELECT()

        TRY
            *-- SELECT (alias) e campos SEM prefixo: a sintaxe "campo"
            *-- NAO existe em VFP9 e gera "Function name is missing )".
            SELECT (loc_cAlias)

            THIS.this_cEmps       = ALLTRIM(TratarNulo(Emps, ""))
            THIS.this_cTitulos    = ALLTRIM(TratarNulo(Titulos, ""))
            THIS.this_dVencs      = ConverterParaData(Vencs)
            THIS.this_nValors     = TratarNulo(Valors, 0)
            THIS.this_nValPags    = TratarNulo(ValPags, 0)
            THIS.this_cMoedas     = ALLTRIM(TratarNulo(Moedas, ""))
            THIS.this_cCidChaves  = ALLTRIM(TratarNulo(CidChaves, ""))
            THIS.this_cEmpDopNcs  = TratarNulo(EmpDopNcs, "")
            THIS.this_cBGrupos    = ALLTRIM(TratarNulo(bGrupos, ""))
            THIS.this_cBContas    = ALLTRIM(TratarNulo(bContas, ""))
            THIS.this_cTipos      = TratarNulo(Tipos, "")
            THIS.this_cPagos      = TratarNulo(Pagos, "")
            THIS.this_nFlags      = TratarNulo(Flags, 0)
            THIS.this_cRclis      = ALLTRIM(TratarNulo(Rclis, ""))
            THIS.this_dDatas      = ConverterParaData(Datas)
            THIS.this_cHist2s     = ALLTRIM(TratarNulo(Hist2s, ""))
            THIS.this_nTitCancs   = TratarNulo(TitCancs, 0)
            THIS.this_cUsuConfs   = ALLTRIM(TratarNulo(UsuConfs, ""))
            THIS.this_dDtConfs    = ConverterParaData(DtConfs)
            THIS.this_nValocurs   = TratarNulo(Valocurs, 0)
            THIS.this_nNoperCancs = TratarNulo(NoperCancs, 0)
            THIS.this_cUsuAlts    = ALLTRIM(TratarNulo(UsuAlts, ""))
            THIS.this_cTitBans    = ALLTRIM(TratarNulo(TitBans, ""))
            THIS.this_cNComps     = ALLTRIM(TratarNulo(NComps, ""))
            THIS.this_nNopers     = TratarNulo(Nopers, 0)
            THIS.this_nDias       = TratarNulo(Dias, 0)
            THIS.this_cRcli2s     = ALLTRIM(TratarNulo(Rcli2s, ""))
            THIS.this_cJobs       = ALLTRIM(TratarNulo(Jobs, ""))
            THIS.this_nJuros      = TratarNulo(Juros, 0)
            THIS.this_nLancCCEs   = TratarNulo(LancCCEs, 0)
            THIS.this_cDopcs      = ALLTRIM(TratarNulo(Dopcs, ""))
            THIS.this_nNumcs      = TratarNulo(Numcs, 0)
            THIS.this_cEmissor    = ALLTRIM(TratarNulo(Emissor, ""))
            THIS.this_nVlPagar    = TratarNulo(VlPagar, 0)
            THIS.this_cRContas    = ALLTRIM(TratarNulo(rContas, ""))
            THIS.this_cTipo       = ALLTRIM(TratarNulo(Tipo, ""))
            THIS.this_cDopes      = ALLTRIM(TratarNulo(Dopes, ""))
            THIS.this_nNumes      = TratarNulo(Numes, 0)

            *-- VOpers eh POSICIONAL: o legado le Left(VOpers,3) como empresa e
            *-- Substr(VOpers,4) como numero da operacao. ALLTRIM aqui quebraria
            *-- esse fatiamento (CLAUDE.md regra #42), por isso fica sem.
            THIS.this_cVOpers     = TratarNulo(VOpers, "")

            loc_lResultado = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em CarregarDoCursor")
            loc_lResultado = .F.
        ENDTRY

        IF loc_nAreaAnterior > 0
            SELECT (loc_nAreaAnterior)
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * LimparDadosTitulo - Zera as propriedades do titulo corrente, para que o
    * Form nunca exiba nem reaproveite os dados da linha ANTERIOR quando a
    * grade fica sem registro selecionado (grade vazia ou ponteiro em EOF).
    *
    * Metodo PROPRIO desta classe - NAO sobrescreve o LimparDados() de
    * BusinessBase, que zera os campos de um registro em edicao; aqui nao ha
    * edicao, apenas a linha de consulta corrente.
    *==========================================================================
    PROCEDURE LimparDadosTitulo()
        THIS.this_cEmps       = ""
        THIS.this_cTitulos    = ""
        THIS.this_dVencs      = {}
        THIS.this_nValors     = 0
        THIS.this_nValPags    = 0
        THIS.this_cMoedas     = ""
        THIS.this_cCidChaves  = ""
        THIS.this_cEmpDopNcs  = ""
        THIS.this_cBGrupos    = ""
        THIS.this_cBContas    = ""
        THIS.this_cTipos      = ""
        THIS.this_cPagos      = ""
        THIS.this_nFlags      = 0
        THIS.this_cRclis      = ""
        THIS.this_dDatas      = {}
        THIS.this_cHist2s     = ""
        THIS.this_nTitCancs   = 0
        THIS.this_cUsuConfs   = ""
        THIS.this_dDtConfs    = {}
        THIS.this_nValocurs   = 0
        THIS.this_nNoperCancs = 0
        THIS.this_cUsuAlts    = ""
        THIS.this_cTitBans    = ""
        THIS.this_cNComps     = ""
        THIS.this_nNopers     = 0
        THIS.this_nDias       = 0
        THIS.this_cRcli2s     = ""
        THIS.this_cJobs       = ""
        THIS.this_nJuros      = 0
        THIS.this_nLancCCEs   = 0
        THIS.this_cDopcs      = ""
        THIS.this_nNumcs      = 0
        THIS.this_cEmissor    = ""
        THIS.this_nVlPagar    = 0
        THIS.this_cRContas    = ""
        THIS.this_cTipo       = ""
        THIS.this_cDopes      = ""
        THIS.this_nNumes      = 0
        THIS.this_cVOpers     = ""

        RETURN .T.
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria (PROTECTED) - Devolve a chave do titulo corrente para
    * o RegistrarAuditoria() de BusinessBase.
    *
    * Fica PROTECTED porque eh assim que a classe base a declara: metodo
    * protegido em QUALQUER nivel da heranca nao pode ser chamado de fora
    * (CLAUDE.md regra #51), e so a propria base o chama.
    *
    * A PK configurada no Init eh CidChaves (char(20)). Quando ela nao esta
    * carregada, cai na chave POSICIONAL EmpDopNcs char(29), montada com PADR
    * nas larguras do schema - Emps(3) + Dopcs(20) + Numcs(6) = 29. NUNCA usar
    * ALLTRIM nas PARTES: o padding FAZ PARTE da chave (CLAUDE.md regra #42);
    * o ALLTRIM final, na chave inteira, eh inofensivo.
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave

        loc_cChave = ALLTRIM(THIS.this_cCidChaves)

        IF EMPTY(loc_cChave)
            IF !EMPTY(THIS.this_cEmpDopNcs)
                loc_cChave = ALLTRIM(THIS.this_cEmpDopNcs)
            ELSE
                loc_cChave = ALLTRIM(PADR(THIS.this_cEmps, 3) + ;
                    PADR(THIS.this_cDopcs, 20) + ;
                    STR(THIS.this_nNumcs, 6))
            ENDIF
        ENDIF

        RETURN loc_cChave
    ENDPROC

ENDDEFINE

