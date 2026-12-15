# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (3)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ICLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CONTAVENS, CIDAS, ESTAS, TABDS, EMPS, GRUPOS, CODSEGS, SITUAS, PAISES, INATIVAS, LNORDEM2, CONTAS, LCRELACAO, UMOVS, TIPOS, NUMS, FPAGS, CEMPS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CODIGOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CONTAVENS, CIDAS, ESTAS, TABDS, EMPS, GRUPOS, CODSEGS, SITUAS, PAISES, INATIVAS, LNORDEM2, CONTAS, LCRELACAO, UMOVS, TIPOS, NUMS, FPAGS, CEMPS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ESTADOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CONTAVENS, CIDAS, ESTAS, TABDS, EMPS, GRUPOS, CODSEGS, SITUAS, PAISES, INATIVAS, LNORDEM2, CONTAS, LCRELACAO, UMOVS, TIPOS, NUMS, FPAGS, CEMPS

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
  ControlSource = ""
  ControlSource = ""
Insert Into CsCabecalho (pTitulo,pPeriodo) Values (lcTitulo,lcPeriodo)
lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select iclis,razaos,rclis,ceps,estas,contavens,cidas,grupos,endes,nums,faxs,cpfs,bairs,rgs,]+;
		   [From SigCdCli ]+;
Select TmpCli
lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select grupos,contas,limcres,moedas From SigClLcr ],'CrSigClLcr')
	 Select a.* ;
	   From CrSigClLcr a, TmpCli b ;
Select TmpLimite
	If Seek(grupos+contas,'TmpCli','Unica')
		Select TmpCli
		Select TmpCli
	lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select a.grclis as Grupos,a.iclis as Contas,Sum(a.valors) as Valors,a.fpags ]+;
			   [From SigChe a, SigCqChm b, SigCdOpt c ]+;
	Select TmpChq
	Select TmpCli
		lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select moedas,saldos From SigMvSlc ]+;
		Select CrSigMvSlc
		Select TmpChq
				lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select valpends From SigOpFp Where fpags = ']+TmpChq.fpags+[' ],'CrSigOpFp')
				Select CrSigOpFp
			Select TmpChq
		Select TmpCli
Select TmpCli
lnQueryOk = ThisForm.poDataMgr.SqLExecute([Select cemps,razas From SigCdEmp Where cemps = ']+_Empr+[' ],'CrSigCdEmp')
lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select moecents,chqlcreds,grpadvens From SigCdPam ],'CrSigCdPam')
Select CrSigCdPam
lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select codigos,descrs From SigCdCst Order By codigos ],'CrSigCdCst')
Select CrSigCdCst

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGRELCL.prg) - TRECHOS RELEVANTES PARA PASS SQL (2901 linhas total):

*-- Linhas 121 a 139:
121: *      legado (btnReport.Click do frmrelatorio) so chama Visualizacao()/
122: *      Impressao() dentro de "If (Used() And Not Eof())". Reproduzido no novo
123: *      funil PROTECTED EmitirRelatorio() do BO, que centraliza FRX + cursor +
124: *      SELECT/GO TOP para as tres saidas.
125: *
126: *   Observacao deixada de proposito para a Fase 8 (comportamento, nao evento):
127: *   o Buttons(3) do framework nao chama 'documento' diretamente - ele abre o
128: *   form SigPrPdf para pedir o nome do arquivo e so entao decide entre
129: *   DocumentoExcel() (xls/txt) e fGerPDFCreator()+mEmail(). O 'documento' do
130: *   SCX ("Report Form SigReLcl to Printer NoConsole") eh o que este form
131: *   sobrescreve, e eh o que BtnExcelClick reproduz hoje.
132: *
133: * FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
134: *   O Buttons(4) passou a chamar BtnEncerrarClick (nome canonico de 103 dos
135: *   112 forms REPORT do projeto) para liberar o nome BtnCancelarClick ao seu
136: *   papel canonico em relatorio: LIMPAR os filtros sem fechar a tela.
137: *   Contrato de metodos do pipeline (nomes nascidos do frmcadastro) mapeado
138: *   para o equivalente REAL de um frmrelatorio, igual a FormSigReAac /
139: *   FormSigCoPcp - nenhum cria controle novo e nenhum eh ligado por BINDEVENT:

*-- Linhas 1295 a 1313:
1295:     * CarregarSituacoes - Popula cbo_4c_Cmb_Situa a partir de SigCdCst
1296:     *   Reproduz o Init legado:
1297:     *     ThisForm.Cmb_Situa.AddItem('      Todas Situacoes')
1298:     *     Select codigos,descrs From SigCdCst Order By codigos
1299:     *     Scan / AddItem(codigos + ' - ' + descrs) / EndScan
1300:     *   O PADDING de codigos (char(3)) FAZ PARTE do item: o processamento
1301:     *   legado le a situacao com Subs(ListItem(Value),1,3), entao os 3
1302:     *   primeiros caracteres tem de ser exatamente o codigo - NUNCA ALLTRIM.
1303:     *   PUBLIC: chamado por ConfigurarPaginaLista e reutilizavel em recarga.
1304:     *--------------------------------------------------------------------------
1305:     PROCEDURE CarregarSituacoes()
1306:         LOCAL loc_nResultado, loc_lConsultar, loc_oCbo, loc_oErro
1307:         loc_lConsultar = .T.
1308:         TRY
1309:             loc_oCbo = THIS.pgf_4c_Paginas.Page1.cbo_4c_Cmb_Situa
1310:             loc_oCbo.Clear()
1311: 
1312:             *-- 1o item do legado: 6 espacos a esquerda (codigo vazio = todas)
1313:             loc_oCbo.AddItem(SPACE(6) + "Todas Situa" + CHR(231) + CHR(245) + "es")

*-- Linhas 1332 a 1358:
1332:                     USE IN cursor_4c_Situacoes
1333:                 ENDIF
1334: 
1335:                 loc_nResultado = SQLEXEC(gnConnHandle, ;
1336:                     "SELECT codigos, descrs FROM SigCdCst ORDER BY codigos", ;
1337:                     "cursor_4c_Situacoes")
1338: 
1339:                 IF loc_nResultado < 0
1340:                     MsgErro("Erro ao carregar as situa" + CHR(231) + CHR(245) + ;
1341:                         "es do cliente." + CHR(13) + CapturarErroSQL(), "Erro SQL")
1342:                 ELSE
1343:                     SELECT cursor_4c_Situacoes
1344:                     GO TOP
1345:                     SCAN
1346:                         loc_oCbo.AddItem(cursor_4c_Situacoes.codigos + " - " + ;
1347:                             cursor_4c_Situacoes.descrs)
1348:                     ENDSCAN
1349:                     USE IN cursor_4c_Situacoes
1350:                 ENDIF
1351:             ENDIF
1352: 
1353:             *-- Default do SCX (Value = 1 = "Todas Situacoes"), reafirmado
1354:             *-- depois da carga porque os itens so existem agora
1355:             IF loc_oCbo.ListCount > 0
1356:                 loc_oCbo.Value = 1
1357:             ENDIF
1358: 

*-- Linhas 1449 a 1471:
1449:         ENDIF
1450: 
1451:         TRY
1452:             loc_nResult = SQLEXEC(gnConnHandle, ;
1453:                 "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE IClis = " + EscaparSQL(loc_cVal), ;
1454:                 "cursor_4c_EstoqueVal")
1455:             IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
1456:                 SELECT cursor_4c_EstoqueVal
1457:                 loc_oPg.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
1458:                 loc_oPg.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
1459:             ELSE
1460:                 THIS.AbrirBuscaEstoque()
1461:             ENDIF
1462:             IF USED("cursor_4c_EstoqueVal")
1463:                 USE IN cursor_4c_EstoqueVal
1464:             ENDIF
1465:         CATCH TO loc_oErro
1466:             MsgErro(loc_oErro.Message, "Erro")
1467:         ENDTRY
1468:         loc_oPg.txt_4c__cd_estoque.Refresh
1469:         loc_oPg.txt_4c__ds_estoque.Refresh
1470:     ENDPROC
1471: 

*-- Linhas 1490 a 1542:
1490:         loc_lProsseguir = .T.
1491:         TRY
1492:             IF EMPTY(loc_cValor)
1493:                 loc_cSQL = "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis"
1494:             ELSE
1495:                 loc_cSQL = "SELECT IClis, RClis FROM SigCdCli " + ;
1496:                            "WHERE IClis LIKE " + EscaparSQL(loc_cValor + "%") + ;
1497:                            " OR RTRIM(RClis) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1498:                            " ORDER BY IClis"
1499:             ENDIF
1500:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEstoque")
1501: 
1502:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0) ;
1503:                     AND !EMPTY(loc_cValor)
1504:                 IF USED("cursor_4c_BuscaEstoque")
1505:                     USE IN cursor_4c_BuscaEstoque
1506:                 ENDIF
1507:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1508:                     "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis", ;
1509:                     "cursor_4c_BuscaEstoque")
1510:             ENDIF
1511: 
1512:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0
1513:                 loc_lProsseguir = .F.
1514:             ENDIF
1515: 
1516:             IF loc_lProsseguir
1517:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1518:                 IF VARTYPE(loc_oBusca) = "O"
1519:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstoque"
1520:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1521:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1522:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1523:                     loc_oBusca.mAddColuna("IClis", "", "C" + CHR(243) + "digo")
1524:                     loc_oBusca.mAddColuna("RClis", "", "Nome")
1525:                     loc_oBusca.Show()
1526:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstoque")
1527:                         SELECT cursor_4c_BuscaEstoque
1528:                         loc_oPg.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.IClis)
1529:                         loc_oPg.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.RClis)
1530:                     ENDIF
1531:                     loc_oBusca.Release()
1532:                 ENDIF
1533:             ENDIF
1534:         CATCH TO loc_oErro
1535:             MsgErro(loc_oErro.Message, "Erro")
1536:         ENDTRY
1537: 
1538:         IF USED("cursor_4c_BuscaEstoque")
1539:             USE IN cursor_4c_BuscaEstoque
1540:         ENDIF
1541:         loc_oPg.txt_4c__cd_estoque.Refresh
1542:         loc_oPg.txt_4c__ds_estoque.Refresh

*-- Linhas 1572 a 1594:
1572:         ENDIF
1573: 
1574:         TRY
1575:             loc_nResult = SQLEXEC(gnConnHandle, ;
1576:                 "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE RTRIM(RClis) = " + EscaparSQL(loc_cVal), ;
1577:                 "cursor_4c_EstoqueVal")
1578:             IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
1579:                 SELECT cursor_4c_EstoqueVal
1580:                 loc_oPg.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
1581:                 loc_oPg.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
1582:             ELSE
1583:                 THIS.AbrirBuscaEstoque()
1584:             ENDIF
1585:             IF USED("cursor_4c_EstoqueVal")
1586:                 USE IN cursor_4c_EstoqueVal
1587:             ENDIF
1588:         CATCH TO loc_oErro
1589:             MsgErro(loc_oErro.Message, "Erro")
1590:         ENDTRY
1591:         loc_oPg.txt_4c__cd_estoque.Refresh
1592:         loc_oPg.txt_4c__ds_estoque.Refresh
1593:     ENDPROC
1594: 

*-- Linhas 1618 a 1640:
1618:         ENDIF
1619: 
1620:         TRY
1621:             loc_nResult = SQLEXEC(gnConnHandle, ;
1622:                 "SELECT TOP 1 codigos, descrs FROM SigOpTdz WHERE codigos = " + EscaparSQL(loc_cVal), ;
1623:                 "cursor_4c_TabelaVal")
1624:             IF loc_nResult > 0 AND USED("cursor_4c_TabelaVal") AND !EOF("cursor_4c_TabelaVal")
1625:                 SELECT cursor_4c_TabelaVal
1626:                 loc_oPg.txt_4c_Tabela.Value  = ALLTRIM(cursor_4c_TabelaVal.codigos)
1627:                 loc_oPg.txt_4c_DTabela.Value = ALLTRIM(cursor_4c_TabelaVal.descrs)
1628:             ELSE
1629:                 THIS.AbrirBuscaTabela()
1630:             ENDIF
1631:             IF USED("cursor_4c_TabelaVal")
1632:                 USE IN cursor_4c_TabelaVal
1633:             ENDIF
1634:         CATCH TO loc_oErro
1635:             MsgErro(loc_oErro.Message, "Erro")
1636:         ENDTRY
1637:         loc_oPg.txt_4c_Tabela.Refresh
1638:         loc_oPg.txt_4c_DTabela.Refresh
1639:     ENDPROC
1640: 

*-- Linhas 1656 a 1708:
1656:         loc_lProsseguir = .T.
1657:         TRY
1658:             IF EMPTY(loc_cValor)
1659:                 loc_cSQL = "SELECT codigos, descrs FROM SigOpTdz ORDER BY codigos"
1660:             ELSE
1661:                 loc_cSQL = "SELECT codigos, descrs FROM SigOpTdz " + ;
1662:                            "WHERE codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
1663:                            " OR RTRIM(descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1664:                            " ORDER BY codigos"
1665:             ENDIF
1666:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaTabela")
1667: 
1668:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaTabela") OR RECCOUNT("cursor_4c_BuscaTabela") = 0) ;
1669:                     AND !EMPTY(loc_cValor)
1670:                 IF USED("cursor_4c_BuscaTabela")
1671:                     USE IN cursor_4c_BuscaTabela
1672:                 ENDIF
1673:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1674:                     "SELECT codigos, descrs FROM SigOpTdz ORDER BY codigos", ;
1675:                     "cursor_4c_BuscaTabela")
1676:             ENDIF
1677: 
1678:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaTabela") OR RECCOUNT("cursor_4c_BuscaTabela") = 0
1679:                 loc_lProsseguir = .F.
1680:             ENDIF
1681: 
1682:             IF loc_lProsseguir
1683:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1684:                 IF VARTYPE(loc_oBusca) = "O"
1685:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaTabela"
1686:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1687:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1688:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1689:                     loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
1690:                     loc_oBusca.mAddColuna("descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
1691:                     loc_oBusca.Show()
1692:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaTabela")
1693:                         SELECT cursor_4c_BuscaTabela
1694:                         loc_oPg.txt_4c_Tabela.Value  = ALLTRIM(cursor_4c_BuscaTabela.codigos)
1695:                         loc_oPg.txt_4c_DTabela.Value = ALLTRIM(cursor_4c_BuscaTabela.descrs)
1696:                     ENDIF
1697:                     loc_oBusca.Release()
1698:                 ENDIF
1699:             ENDIF
1700:         CATCH TO loc_oErro
1701:             MsgErro(loc_oErro.Message, "Erro")
1702:         ENDTRY
1703: 
1704:         IF USED("cursor_4c_BuscaTabela")
1705:             USE IN cursor_4c_BuscaTabela
1706:         ENDIF
1707:         loc_oPg.txt_4c_Tabela.Refresh
1708:         loc_oPg.txt_4c_DTabela.Refresh

*-- Linhas 1746 a 1797:
1746:         loc_lProsseguir = .T.
1747:         TRY
1748:             IF EMPTY(loc_cValor)
1749:                 loc_cSQL = "SELECT codigos, descs FROM SigCdMun ORDER BY descs"
1750:             ELSE
1751:                 loc_cSQL = "SELECT codigos, descs FROM SigCdMun " + ;
1752:                            "WHERE RTRIM(descs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1753:                            " ORDER BY descs"
1754:             ENDIF
1755:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCidade")
1756: 
1757:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaCidade") OR RECCOUNT("cursor_4c_BuscaCidade") = 0) ;
1758:                     AND !EMPTY(loc_cValor)
1759:                 IF USED("cursor_4c_BuscaCidade")
1760:                     USE IN cursor_4c_BuscaCidade
1761:                 ENDIF
1762:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1763:                     "SELECT codigos, descs FROM SigCdMun ORDER BY descs", ;
1764:                     "cursor_4c_BuscaCidade")
1765:             ENDIF
1766: 
1767:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaCidade") OR RECCOUNT("cursor_4c_BuscaCidade") = 0
1768:                 loc_lProsseguir = .F.
1769:             ENDIF
1770: 
1771:             IF loc_lProsseguir
1772:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1773:                 IF VARTYPE(loc_oBusca) = "O"
1774:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaCidade"
1775:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1776:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1777:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1778:                     loc_oBusca.mAddColuna("descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
1779:                     loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
1780:                     loc_oBusca.Show()
1781:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCidade")
1782:                         SELECT cursor_4c_BuscaCidade
1783:                         loc_oPg.txt_4c_Cidade.Value = ALLTRIM(cursor_4c_BuscaCidade.descs)
1784:                     ENDIF
1785:                     loc_oBusca.Release()
1786:                 ENDIF
1787:             ENDIF
1788:         CATCH TO loc_oErro
1789:             MsgErro(loc_oErro.Message, "Erro")
1790:         ENDTRY
1791: 
1792:         IF USED("cursor_4c_BuscaCidade")
1793:             USE IN cursor_4c_BuscaCidade
1794:         ENDIF
1795:         loc_oPg.txt_4c_Cidade.Refresh
1796:     ENDPROC
1797: 

*-- Linhas 1821 a 1843:
1821:         ENDIF
1822: 
1823:         TRY
1824:             loc_nResult = SQLEXEC(gnConnHandle, ;
1825:                 "SELECT TOP 1 estados, descrs FROM SigCdUfs WHERE estados = " + EscaparSQL(loc_cVal), ;
1826:                 "cursor_4c_EstadoVal")
1827:             IF loc_nResult > 0 AND USED("cursor_4c_EstadoVal") AND !EOF("cursor_4c_EstadoVal")
1828:                 SELECT cursor_4c_EstadoVal
1829:                 loc_oPg.txt_4c_Estado.Value  = ALLTRIM(cursor_4c_EstadoVal.estados)
1830:                 loc_oPg.txt_4c_DEstado.Value = ALLTRIM(cursor_4c_EstadoVal.descrs)
1831:             ELSE
1832:                 THIS.AbrirBuscaEstado()
1833:             ENDIF
1834:             IF USED("cursor_4c_EstadoVal")
1835:                 USE IN cursor_4c_EstadoVal
1836:             ENDIF
1837:         CATCH TO loc_oErro
1838:             MsgErro(loc_oErro.Message, "Erro")
1839:         ENDTRY
1840:         loc_oPg.txt_4c_Estado.Refresh
1841:         loc_oPg.txt_4c_DEstado.Refresh
1842:     ENDPROC
1843: 

*-- Linhas 1859 a 1911:
1859:         loc_lProsseguir = .T.
1860:         TRY
1861:             IF EMPTY(loc_cValor)
1862:                 loc_cSQL = "SELECT estados, descrs FROM SigCdUfs ORDER BY estados"
1863:             ELSE
1864:                 loc_cSQL = "SELECT estados, descrs FROM SigCdUfs " + ;
1865:                            "WHERE estados LIKE " + EscaparSQL(loc_cValor + "%") + ;
1866:                            " OR RTRIM(descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1867:                            " ORDER BY estados"
1868:             ENDIF
1869:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEstado")
1870: 
1871:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEstado") OR RECCOUNT("cursor_4c_BuscaEstado") = 0) ;
1872:                     AND !EMPTY(loc_cValor)
1873:                 IF USED("cursor_4c_BuscaEstado")
1874:                     USE IN cursor_4c_BuscaEstado
1875:                 ENDIF
1876:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1877:                     "SELECT estados, descrs FROM SigCdUfs ORDER BY estados", ;
1878:                     "cursor_4c_BuscaEstado")
1879:             ENDIF
1880: 
1881:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEstado") OR RECCOUNT("cursor_4c_BuscaEstado") = 0
1882:                 loc_lProsseguir = .F.
1883:             ENDIF
1884: 
1885:             IF loc_lProsseguir
1886:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1887:                 IF VARTYPE(loc_oBusca) = "O"
1888:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstado"
1889:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1890:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1891:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1892:                     loc_oBusca.mAddColuna("estados", "", "UF")
1893:                     loc_oBusca.mAddColuna("descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
1894:                     loc_oBusca.Show()
1895:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstado")
1896:                         SELECT cursor_4c_BuscaEstado
1897:                         loc_oPg.txt_4c_Estado.Value  = ALLTRIM(cursor_4c_BuscaEstado.estados)
1898:                         loc_oPg.txt_4c_DEstado.Value = ALLTRIM(cursor_4c_BuscaEstado.descrs)
1899:                     ENDIF
1900:                     loc_oBusca.Release()
1901:                 ENDIF
1902:             ENDIF
1903:         CATCH TO loc_oErro
1904:             MsgErro(loc_oErro.Message, "Erro")
1905:         ENDTRY
1906: 
1907:         IF USED("cursor_4c_BuscaEstado")
1908:             USE IN cursor_4c_BuscaEstado
1909:         ENDIF
1910:         loc_oPg.txt_4c_Estado.Refresh
1911:         loc_oPg.txt_4c_DEstado.Refresh

*-- Linhas 1937 a 1959:
1937:         ENDIF
1938: 
1939:         TRY
1940:             loc_nResult = SQLEXEC(gnConnHandle, ;
1941:                 "SELECT TOP 1 Codigos, Descrs FROM SigCdGcr WHERE Codigos = " + EscaparSQL(loc_cVal), ;
1942:                 "cursor_4c_GrupoVal")
1943:             IF loc_nResult > 0 AND USED("cursor_4c_GrupoVal") AND !EOF("cursor_4c_GrupoVal")
1944:                 SELECT cursor_4c_GrupoVal
1945:                 loc_oPg.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Codigos)
1946:                 loc_oPg.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Descrs)
1947:             ELSE
1948:                 THIS.AbrirBuscaGrupo()
1949:             ENDIF
1950:             IF USED("cursor_4c_GrupoVal")
1951:                 USE IN cursor_4c_GrupoVal
1952:             ENDIF
1953:         CATCH TO loc_oErro
1954:             MsgErro(loc_oErro.Message, "Erro")
1955:         ENDTRY
1956:         loc_oPg.txt_4c__Cd_GrEstoque.Refresh
1957:         loc_oPg.txt_4c__Ds_GrEstoque.Refresh
1958:     ENDPROC
1959: 

*-- Linhas 1978 a 2030:
1978:         loc_lProsseguir = .T.
1979:         TRY
1980:             IF EMPTY(loc_cValor)
1981:                 loc_cSQL = "SELECT Codigos, Descrs FROM SigCdGcr ORDER BY Codigos"
1982:             ELSE
1983:                 loc_cSQL = "SELECT Codigos, Descrs FROM SigCdGcr " + ;
1984:                            "WHERE Codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
1985:                            " OR RTRIM(Descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1986:                            " ORDER BY Codigos"
1987:             ENDIF
1988:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGrupo")
1989: 
1990:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaGrupo") OR RECCOUNT("cursor_4c_BuscaGrupo") = 0) ;
1991:                     AND !EMPTY(loc_cValor)
1992:                 IF USED("cursor_4c_BuscaGrupo")
1993:                     USE IN cursor_4c_BuscaGrupo
1994:                 ENDIF
1995:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1996:                     "SELECT Codigos, Descrs FROM SigCdGcr ORDER BY Codigos", ;
1997:                     "cursor_4c_BuscaGrupo")
1998:             ENDIF
1999: 
2000:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaGrupo") OR RECCOUNT("cursor_4c_BuscaGrupo") = 0
2001:                 loc_lProsseguir = .F.
2002:             ENDIF
2003: 
2004:             IF loc_lProsseguir
2005:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2006:                 IF VARTYPE(loc_oBusca) = "O"
2007:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaGrupo"
2008:                     loc_oBusca.this_cTitulo        = loc_cTitulo
2009:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
2010:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
2011:                     loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
2012:                     loc_oBusca.mAddColuna("Descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
2013:                     loc_oBusca.Show()
2014:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrupo")
2015:                         SELECT cursor_4c_BuscaGrupo
2016:                         loc_oPg.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrupo.Codigos)
2017:                         loc_oPg.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrupo.Descrs)
2018:                     ENDIF
2019:                     loc_oBusca.Release()
2020:                 ENDIF
2021:             ENDIF
2022:         CATCH TO loc_oErro
2023:             MsgErro(loc_oErro.Message, "Erro")
2024:         ENDTRY
2025: 
2026:         IF USED("cursor_4c_BuscaGrupo")
2027:             USE IN cursor_4c_BuscaGrupo
2028:         ENDIF
2029:         loc_oPg.txt_4c__Cd_GrEstoque.Refresh
2030:         loc_oPg.txt_4c__Ds_GrEstoque.Refresh

*-- Linhas 2060 a 2082:
2060:         ENDIF
2061: 
2062:         TRY
2063:             loc_nResult = SQLEXEC(gnConnHandle, ;
2064:                 "SELECT TOP 1 Codigos, Descrs FROM SigCdGcr WHERE RTRIM(Descrs) = " + EscaparSQL(loc_cVal), ;
2065:                 "cursor_4c_GrupoVal")
2066:             IF loc_nResult > 0 AND USED("cursor_4c_GrupoVal") AND !EOF("cursor_4c_GrupoVal")
2067:                 SELECT cursor_4c_GrupoVal
2068:                 loc_oPg.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Codigos)
2069:                 loc_oPg.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Descrs)
2070:             ELSE
2071:                 THIS.AbrirBuscaGrupo()
2072:             ENDIF
2073:             IF USED("cursor_4c_GrupoVal")
2074:                 USE IN cursor_4c_GrupoVal
2075:             ENDIF
2076:         CATCH TO loc_oErro
2077:             MsgErro(loc_oErro.Message, "Erro")
2078:         ENDTRY
2079:         loc_oPg.txt_4c__Cd_GrEstoque.Refresh
2080:         loc_oPg.txt_4c__Ds_GrEstoque.Refresh
2081:     ENDPROC
2082: 

*-- Linhas 2107 a 2129:
2107:         ENDIF
2108: 
2109:         TRY
2110:             loc_nResult = SQLEXEC(gnConnHandle, ;
2111:                 "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cVal), ;
2112:                 "cursor_4c_EmpresaVal")
2113:             IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
2114:                 SELECT cursor_4c_EmpresaVal
2115:                 loc_oPg.txt_4c__empresa.Value      = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
2116:                 loc_oPg.txt_4c__empresa_desc.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
2117:             ELSE
2118:                 THIS.AbrirBuscaEmpresa()
2119:             ENDIF
2120:             IF USED("cursor_4c_EmpresaVal")
2121:                 USE IN cursor_4c_EmpresaVal
2122:             ENDIF
2123:         CATCH TO loc_oErro
2124:             MsgErro(loc_oErro.Message, "Erro")
2125:         ENDTRY
2126:         loc_oPg.txt_4c__empresa.Refresh
2127:         loc_oPg.txt_4c__empresa_desc.Refresh
2128:     ENDPROC
2129: 

*-- Linhas 2148 a 2200:
2148:         loc_lProsseguir = .T.
2149:         TRY
2150:             IF EMPTY(loc_cValor)
2151:                 loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps"
2152:             ELSE
2153:                 loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp " + ;
2154:                            "WHERE Cemps LIKE " + EscaparSQL(loc_cValor + "%") + ;
2155:                            " OR RTRIM(Razas) LIKE " + EscaparSQL(loc_cValor + "%") + ;
2156:                            " ORDER BY Cemps"
2157:             ENDIF
2158:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEmpresa")
2159: 
2160:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0) ;
2161:                     AND !EMPTY(loc_cValor)
2162:                 IF USED("cursor_4c_BuscaEmpresa")
2163:                     USE IN cursor_4c_BuscaEmpresa
2164:                 ENDIF
2165:                 loc_nResult = SQLEXEC(gnConnHandle, ;
2166:                     "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps", ;
2167:                     "cursor_4c_BuscaEmpresa")
2168:             ENDIF
2169: 
2170:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0
2171:                 loc_lProsseguir = .F.
2172:             ENDIF
2173: 
2174:             IF loc_lProsseguir
2175:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2176:                 IF VARTYPE(loc_oBusca) = "O"
2177:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEmpresa"
2178:                     loc_oBusca.this_cTitulo        = loc_cTitulo
2179:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
2180:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
2181:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
2182:                     loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
2183:                     loc_oBusca.Show()
2184:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpresa")
2185:                         SELECT cursor_4c_BuscaEmpresa
2186:                         loc_oPg.txt_4c__empresa.Value      = ALLTRIM(cursor_4c_BuscaEmpresa.Cemps)
2187:                         loc_oPg.txt_4c__empresa_desc.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Razas)
2188:                     ENDIF
2189:                     loc_oBusca.Release()
2190:                 ENDIF
2191:             ENDIF
2192:         CATCH TO loc_oErro
2193:             MsgErro(loc_oErro.Message, "Erro")
2194:         ENDTRY
2195: 
2196:         IF USED("cursor_4c_BuscaEmpresa")
2197:             USE IN cursor_4c_BuscaEmpresa
2198:         ENDIF
2199:         loc_oPg.txt_4c__empresa.Refresh
2200:         loc_oPg.txt_4c__empresa_desc.Refresh

*-- Linhas 2230 a 2252:
2230:         ENDIF
2231: 
2232:         TRY
2233:             loc_nResult = SQLEXEC(gnConnHandle, ;
2234:                 "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE RTRIM(Razas) = " + EscaparSQL(loc_cVal), ;
2235:                 "cursor_4c_EmpresaVal")
2236:             IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
2237:                 SELECT cursor_4c_EmpresaVal
2238:                 loc_oPg.txt_4c__empresa.Value      = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
2239:                 loc_oPg.txt_4c__empresa_desc.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
2240:             ELSE
2241:                 THIS.AbrirBuscaEmpresa()
2242:             ENDIF
2243:             IF USED("cursor_4c_EmpresaVal")
2244:                 USE IN cursor_4c_EmpresaVal
2245:             ENDIF
2246:         CATCH TO loc_oErro
2247:             MsgErro(loc_oErro.Message, "Erro")
2248:         ENDTRY
2249:         loc_oPg.txt_4c__empresa.Refresh
2250:         loc_oPg.txt_4c__empresa_desc.Refresh
2251:     ENDPROC
2252: 

*-- Linhas 2276 a 2298:
2276:         ENDIF
2277: 
2278:         TRY
2279:             loc_nResult = SQLEXEC(gnConnHandle, ;
2280:                 "SELECT TOP 1 codigos FROM SigCdSct WHERE codigos = " + EscaparSQL(loc_cVal), ;
2281:                 "cursor_4c_SegVal")
2282:             IF loc_nResult > 0 AND USED("cursor_4c_SegVal") AND !EOF("cursor_4c_SegVal")
2283:                 SELECT cursor_4c_SegVal
2284:                 loc_oPg.txt_4c_Seg.Value = ALLTRIM(cursor_4c_SegVal.codigos)
2285:             ELSE
2286:                 THIS.AbrirBuscaSeg()
2287:             ENDIF
2288:             IF USED("cursor_4c_SegVal")
2289:                 USE IN cursor_4c_SegVal
2290:             ENDIF
2291:         CATCH TO loc_oErro
2292:             MsgErro(loc_oErro.Message, "Erro")
2293:         ENDTRY
2294:         loc_oPg.txt_4c_Seg.Refresh
2295:     ENDPROC
2296: 
2297:     *--------------------------------------------------------------------------
2298:     * ABRIRBUSCASEG - picker por codigos/descs em SigCdSct (campo guarda so o

*-- Linhas 2313 a 2365:
2313:         loc_lProsseguir = .T.
2314:         TRY
2315:             IF EMPTY(loc_cValor)
2316:                 loc_cSQL = "SELECT codigos, descs FROM SigCdSct ORDER BY codigos"
2317:             ELSE
2318:                 loc_cSQL = "SELECT codigos, descs FROM SigCdSct " + ;
2319:                            "WHERE codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
2320:                            " OR RTRIM(descs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
2321:                            " ORDER BY codigos"
2322:             ENDIF
2323:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSeg")
2324: 
2325:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaSeg") OR RECCOUNT("cursor_4c_BuscaSeg") = 0) ;
2326:                     AND !EMPTY(loc_cValor)
2327:                 IF USED("cursor_4c_BuscaSeg")
2328:                     USE IN cursor_4c_BuscaSeg
2329:                 ENDIF
2330:                 loc_nResult = SQLEXEC(gnConnHandle, ;
2331:                     "SELECT codigos, descs FROM SigCdSct ORDER BY codigos", ;
2332:                     "cursor_4c_BuscaSeg")
2333:             ENDIF
2334: 
2335:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaSeg") OR RECCOUNT("cursor_4c_BuscaSeg") = 0
2336:                 loc_lProsseguir = .F.
2337:             ENDIF
2338: 
2339:             IF loc_lProsseguir
2340:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2341:                 IF VARTYPE(loc_oBusca) = "O"
2342:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSeg"
2343:                     loc_oBusca.this_cTitulo        = loc_cTitulo
2344:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
2345:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
2346:                     loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
2347:                     loc_oBusca.mAddColuna("descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
2348:                     loc_oBusca.Show()
2349:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSeg")
2350:                         SELECT cursor_4c_BuscaSeg
2351:                         loc_oPg.txt_4c_Seg.Value = ALLTRIM(cursor_4c_BuscaSeg.codigos)
2352:                     ENDIF
2353:                     loc_oBusca.Release()
2354:                 ENDIF
2355:             ENDIF
2356:         CATCH TO loc_oErro
2357:             MsgErro(loc_oErro.Message, "Erro")
2358:         ENDTRY
2359: 
2360:         IF USED("cursor_4c_BuscaSeg")
2361:             USE IN cursor_4c_BuscaSeg
2362:         ENDIF
2363:         loc_oPg.txt_4c_Seg.Refresh
2364:     ENDPROC
2365: 


### BO (C:\4c\projeto\app\classes\SIGRELCLBO.prg):
*==============================================================================
* SIGRELCLBO.PRG
* Business Object - Relatorio de Relacao de Clientes
*
* Herda de RelatorioBase
* Tabelas: SigCdCli (clientes), SigClLcr (limites de credito), SigCdPam
*          (parametros/moeda corrente), SigCdCst (situacoes), SigCdMun
*          (municipios), SigCdUfs (estados), SigOpTdz (tabelas de preco),
*          SigCdSct (segmentos), SigCdEmp (empresas), SigMvSlc (saldos),
*          SigChe/SigCqChm/SigCdOpt (cheques, quando Relacao=Completa)
* Relatorio: SigReLcl.frx
*==============================================================================

DEFINE CLASS SIGRELCLBO AS RelatorioBase

    *-- Filtro de representante (SigCdCli.contavens)
    this_cRepresentante         = ""
    this_cDRepresentante        = ""

    *-- Ordenacao (Cmb_Ordem1/Cmb_Ordem2 - indice 1-based da RowSource estatica)
    *   1=Codigo 2=Razao Social 3=Identificacao 4=CEP 5=Estado 6=Representante
    *   7=Cidade (so Ordem2 tem 8=Nenhuma)
    this_nOrdem1                = 1
    this_nOrdem2                = 5

    *-- Filtro de cidade (Get_Cidade - apos lookup, guarda a DESCRICAO)
    this_cCidade                = ""

    *-- Filtro de estado/UF (SigCdUfs.estados/descrs)
    this_cEstado                = ""
    this_cDEstado               = ""

    *-- Filtro de pais (get_Dpais)
    this_cPais                  = ""

    *-- Filtro de tabela de preco (SigOpTdz.codigos/descrs)
    this_cTabelaPreco           = ""
    this_cDTabelaPreco          = ""

    *-- Tipo de relacao: 1=Completa 2=Simplificada (optRelacao)
    this_nRelacao               = 1

    *-- Situacao (Cmb_Situa - indice na lista dinamica carregada de SigCdCst,
    *   1 = "Todas Situacoes") e tipo de filtro (optSitua: 1=Igual 2=Diferente)
    this_nSituacao               = 1
    this_nSituacaoTipo           = 1

    *-- Imprime saldo: 1=Sim 2=Nao (Op_Saldo - so visivel quando Relacao=Completa)
    this_nSaldo                 = 2

    *-- Filtro de empresa (SigCdEmp.cemps/razas)
    this_cEmpresa                = ""
    this_cDEmpresa               = ""

    *-- Filtro de grupo de contas (SigCdCeg - via fAcessoContab)
    this_cGrupo                  = ""
    this_cDGrupo                 = ""

    *-- Filtro de segmento (SigCdSct.codigos/descs)
    this_cSegmento                = ""

    *-- Status do cliente: 1=Geral 2=Ativos 3=Inativos (optStatus)
    this_nStatus                 = 1

    *-- Cursor principal consumido pelo relatorio (equivalente ao TmpCli legado)
    this_cCursorDados            = "TmpCli"

    *-- Cursor de cabecalho (titulo/periodo) consumido pelo FRX
    this_cCursorCabecalho        = "CsCabecalho"

    *-- Nome-base do FRX legado (sem path, sem extensao)
    this_cArquivoRelatorio       = "SigReLcl"

    *--------------------------------------------------------------------------
    * Init - Inicializa o BO com valores padrao identicos ao legado
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        THIS.this_cTabela             = "SigCdCli"
        THIS.this_cCampoChave         = "iclis"

        THIS.this_cRepresentante      = ""
        THIS.this_cDRepresentante     = ""
        THIS.this_nOrdem1             = 1
        THIS.this_nOrdem2             = 5
        THIS.this_cCidade             = ""
        THIS.this_cEstado             = ""
        THIS.this_cDEstado            = ""
        THIS.this_cPais               = ""
        THIS.this_cTabelaPreco        = ""
        THIS.this_cDTabelaPreco       = ""
        THIS.this_nRelacao            = 1
        THIS.this_nSituacao           = 1
        THIS.this_nSituacaoTipo       = 1
        THIS.this_nSaldo              = 2
        THIS.this_cEmpresa            = ""
        THIS.this_cDEmpresa           = ""
        THIS.this_cGrupo              = ""
        THIS.this_cDGrupo             = ""
        THIS.this_cSegmento           = ""
        THIS.this_nStatus             = 1

        THIS.this_cCursorDados        = "TmpCli"
        THIS.this_cCursorCabecalho    = "CsCabecalho"
        THIS.this_cArquivoRelatorio   = "SigReLcl"

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta CsCabecalho/TmpCli a partir dos filtros do form,
    * reproduzindo literalmente o PROCEDURE processamento do SIGRELCL.SCX.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_lErroFatal, loc_cSQL, loc_nResult, loc_oErro
        LOCAL loc_cTitulo, loc_cPeriodo, loc_cWhereSit, loc_cOrdem1, loc_cOrdem2
        LOCAL loc_cSituaCodigo, loc_cSituaTexto
        LOCAL loc_cGrupo, loc_cConta, loc_nSaldoCc, loc_nChequeC, loc_nChequeP

        loc_lSucesso  = .F.
        loc_lErroFatal = .F.

        TRY
            DO WHILE .T.

                *-- Limpa cursores de execucao anterior
                IF USED("CsCabecalho")
                    USE IN CsCabecalho
                ENDIF
                IF USED("TmpCli")
                    USE IN TmpCli
                ENDIF
                IF USED("cursor_4c_SigRelClPam")
                    USE IN cursor_4c_SigRelClPam
                ENDIF
                IF USED("cursor_4c_SigRelClCst")
                    USE IN cursor_4c_SigRelClCst
                ENDIF
                IF USED("cursor_4c_SigRelClLim")
                    USE IN cursor_4c_SigRelClLim
                ENDIF
                IF USED("cursor_4c_SigRelClLimJn")
                    USE IN cursor_4c_SigRelClLimJn
                ENDIF
                IF USED("cursor_4c_SigRelClChq")
                    USE IN cursor_4c_SigRelClChq
                ENDIF
                IF USED("cursor_4c_SigRelClMvs")
                    USE IN cursor_4c_SigRelClMvs
                ENDIF
                IF USED("cursor_4c_SigRelClFp")
                    USE IN cursor_4c_SigRelClFp
                ENDIF

                *-- Parametros gerais (SigCdPam) - moecents/chqlcreds usados no
                *-- calculo de saldo/limite mais abaixo
                loc_cSQL = "SELECT moecents, chqlcreds, grpadvens FROM SigCdPam"
                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClPam")
                IF loc_nResult < 1 OR RECCOUNT("cursor_4c_SigRelClPam") = 0
                    THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                        "vel obter os par" + CHR(226) + "metros gerais (SigCdPam)."
                    EXIT
                ENDIF
                SELECT cursor_4c_SigRelClPam
                GO TOP

                *-- Situacao selecionada (Cmb_Situa): indice 1 = "Todas Situacoes"
                *-- (sem filtro); indices seguintes = SigCdCst ORDER BY codigos
                loc_cSituaCodigo = ""
                loc_cSituaTexto  = ""
                IF THIS.this_nSituacao > 1
                    loc_cSQL = "SELECT codigos, descrs FROM SigCdCst ORDER BY codigos"
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClCst")
                    IF loc_nResult < 1
                        THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                            "vel obter as situa" + CHR(231) + CHR(245) + "es (SigCdCst)."
                        EXIT
                    ENDIF
                    IF USED("cursor_4c_SigRelClCst") AND ;
                       BETWEEN(THIS.this_nSituacao - 1, 1, RECCOUNT("cursor_4c_SigRelClCst"))
                        GO (THIS.this_nSituacao - 1) IN cursor_4c_SigRelClCst
                        loc_cSituaCodigo = ALLTRIM(cursor_4c_SigRelClCst.codigos)
                        loc_cSituaTexto  = ALLTRIM(cursor_4c_SigRelClCst.codigos) + " - " + ;
                            ALLTRIM(cursor_4c_SigRelClCst.descrs)
                    ENDIF
                    IF USED("cursor_4c_SigRelClCst")
                        USE IN cursor_4c_SigRelClCst
                    ENDIF
                ENDIF

                *-- lcRelacao: PUBLIC do legado ("Public lcRelacao" + "lcRelacao =
                *-- Str(ThisForm.optRelacao.Value,1)" no PROCEDURE processamento).
                *-- NAO eh variavel de conveniencia: o SigReLcl.frx usa
                *-- "lcRelacao='1'" como Print When em 35 campos/rotulos (as
                *-- colunas que so saem na Relacao Completa - Endereco, Bairro,
                *-- CGC/CPF, Insc.Est., Fax, CEP, Moe, Saldo Disp., Sit., ...).
                *-- Sem ela o REPORT FORM estoura "Variable 'LCRELACAO' is not
                *-- found" e Visualizar/Imprimir/Documento falham SEMPRE.
                PUBLIC lcRelacao
                lcRelacao = STR(THIS.this_nRelacao, 1)

                *-- Cabecalho (titulo + periodo) - CsCabecalho/pTitulo/pPeriodo
                *-- sao os nomes que o SigReLcl.frx consome diretamente
                loc_cTitulo = "Rela" + CHR(231) + CHR(227) + "o de Clientes " + ;
                    IIF(lcRelacao = "1", "(Completa)", "(Simplificada)")

                loc_cPeriodo = ;
                    IIF(!EMPTY(THIS.this_cRepresentante), "Representante : " + THIS.this_cRepresentante, "") + ;
                    IIF(!EMPTY(THIS.this_cCidade), " Cidade : " + THIS.this_cCidade, "") + ;
                    IIF(!EMPTY(THIS.this_cEstado), " Estado : " + THIS.this_cEstado, "") + ;
                    IIF(!EMPTY(THIS.this_cTabelaPreco), " Tabela : " + THIS.this_cTabelaPreco, "") + ;
                    IIF(!EMPTY(THIS.this_cEmpresa), "Empresa : " + THIS.this_cEmpresa, "") + ;
                    IIF(!EMPTY(THIS.this_cGrupo), "Grupos  : " + THIS.this_cGrupo, "") + ;
                    IIF(!EMPTY(THIS.this_cSegmento), "Segmento: " + THIS.this_cSegmento, "") + ;
                    IIF(!EMPTY(loc_cSituaTexto), " Situa" + CHR(231) + CHR(227) + "o : " + loc_cSituaTexto, "")

                CREATE CURSOR CsCabecalho (pTitulo C(200), pPeriodo C(200))
                INSERT INTO CsCabecalho (pTitulo, pPeriodo) VALUES (loc_cTitulo, loc_cPeriodo)

                *-- Where da consulta principal (SigCdCli) - transcrito literalmente
                loc_cWhereSit = "0 = 0" + ;
                    IIF(!EMPTY(THIS.this_cRepresentante), " AND contavens = " + EscaparSQL(THIS.this_cRepresentante), "") + ;
                    IIF(!EMPTY(THIS.this_cCidade), " AND cidas = " + EscaparSQL(THIS.this_cCidade), "") + ;
                    IIF(!EMPTY(THIS.this_cEstado), " AND estas = " + EscaparSQL(THIS.this_cEstado), "") + ;
                    IIF(!EMPTY(THIS.this_cTabelaPreco), " AND tabds = " + EscaparSQL(THIS.this_cTabelaPreco), "") + ;
                    IIF(!EMPTY(THIS.this_cEmpresa), " AND emps = " + EscaparSQL(THIS.this_cEmpresa), "") + ;
                    IIF(!EMPTY(THIS.this_cGrupo), " AND grupos = " + EscaparSQL(THIS.this_cGrupo), "") + ;
                    IIF(!EMPTY(THIS.this_cSegmento), " AND codsegs = " + EscaparSQL(THIS.this_cSegmento), "") + ;
                    IIF(!EMPTY(loc_cSituaCodigo), ;
                        IIF(THIS.this_nSituacaoTipo = 1, ;
                            " AND situas = " + EscaparSQL(loc_cSituaCodigo), ;
                            " AND situas <> " + EscaparSQL(loc_cSituaCodigo)), "") + ;
                    IIF(!EMPTY(THIS.this_cPais), " AND paises = " + EscaparSQL(THIS.this_cPais), "") + ;
                    IIF(THIS.this_nStatus = 1, "", ;
                        IIF(THIS.this_nStatus = 2, " AND inativas <> 1", " AND inativas = 1")) + ;
                    " AND contavens IS NOT NULL"

                *-- Ordenacao: lnOrdem1/lnOrdem2 sao POSICOES na lista de colunas
                *-- do SELECT abaixo (ORDER BY 1, ORDER BY 6 etc, igual ao legado)
                *-- Transcricao literal do legado: indice 7 (Cidade) no 2o combo
                *-- zera a 2a ordenacao - nao "corrigir", e o comportamento original
                loc_cOrdem1 = STR(THIS.this_nOrdem1, 1)
                IF THIS.this_nOrdem2 = 7
                    loc_cOrdem2 = ""
                ELSE
                    loc_cOrdem2 = STR(THIS.this_nOrdem2, 1)
                ENDIF

                *-- Consulta principal (equivalente a TmpCli2 -> TmpCli do legado)
                loc_cSQL = "SELECT iclis, razaos, rclis, ceps, estas, contavens, cidas, " + ;
                    "grupos, endes, nums, faxs, cpfs, bairs, rgs, tel1s, tel2s, tabds, " + ;
                    "ddds, contato, situas, " + ;
                    "CAST(SPACE(3) AS CHAR(3)) AS moeda, " + ;
                    "CAST(0 AS NUMERIC(14,2)) AS limite, compls, " + ;
                    "CAST(0 AS NUMERIC(14,2)) AS saldisps, ultcomps, emails, emps " + ;
                    "FROM SigCdCli " + ;
                    "WHERE " + loc_cWhereSit + ;
                    " ORDER BY " + loc_cOrdem1 + ;
                    IIF(!EMPTY(loc_cOrdem2) AND loc_cOrdem2 <> loc_cOrdem1, ", " + loc_cOrdem2, "")

                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClTmp")
                IF loc_nResult < 1
                    THIS.this_cMensagemErro = "Erro ao buscar os clientes (SigCdCli)."
                    EXIT
                ENDIF

                *-- Cursor READWRITE - o legado tambem reabre a consulta como
                *-- alias editavel (Use Dbf('TmpCli2') Alias TmpCli) porque o
                *-- passo seguinte faz REPLACE (regra do cursor de SQLEXEC)
                SELECT * FROM cursor_4c_SigRelClTmp INTO CURSOR TmpCli READWRITE
                IF USED("cursor_4c_SigRelClTmp")
                    USE IN cursor_4c_SigRelClTmp
                ENDIF

                SELECT TmpCli
                REPLACE ALL limite WITH 0, saldisps WITH 0
                INDEX ON grupos + iclis TAG Unica

                *-- Limites de credito (SigClLcr) - acumula no limite de TmpCli,
                *-- convertendo moeda quando diferente da moeda corrente (SigCdPam)
                loc_cSQL = "SELECT grupos, contas, limcres, moedas FROM SigClLcr"
                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClLim")
                IF loc_nResult < 1
                    THIS.this_cMensagemErro = "Erro ao buscar os limites de cr" + CHR(233) + ;
                        "dito (SigClLcr)."
                    EXIT
                ENDIF

                SELECT a.* FROM cursor_4c_SigRelClLim a, TmpCli b ;
                    WHERE a.grupos = b.grupos AND a.contas = b.iclis ;
                    INTO CURSOR cursor_4c_SigRelClLimJn

                IF USED("cursor_4c_SigRelClLimJn")
                    SELECT cursor_4c_SigRelClLimJn
                    GO TOP
                    SCAN
                        IF SEEK(cursor_4c_SigRelClLimJn.grupos + cursor_4c_SigRelClLimJn.contas, "TmpCli", "Unica")
                            SELECT TmpCli
                            REPLACE moeda WITH cursor_4c_SigRelClPam.moecents
                            IF cursor_4c_SigRelClLimJn.moedas <> cursor_4c_SigRelClPam.moecents
                                REPLACE TmpCli.limite WITH TmpCli.limite + ;
                                    ((cursor_4c_SigRelClLimJn.limcres * ;
                                      fBuscarCotacao(cursor_4c_SigRelClLimJn.moedas, DATE(), gnConnHandle)) / ;
                                     fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle))
                            ELSE
                                REPLACE TmpCli.limite WITH TmpCli.limite + cursor_4c_SigRelClLimJn.limcres
                            ENDIF
                            REPLACE TmpCli.moeda WITH cursor_4c_SigRelClPam.moecents
                        ENDIF
                        SELECT cursor_4c_SigRelClLimJn
                    ENDSCAN
                    USE IN cursor_4c_SigRelClLimJn
                ENDIF

                *-- Saldo disponivel (cheques em aberto) - so Relacao=Completa e
                *-- Imprime Saldo=Sim, igual ao legado
                IF THIS.this_nSaldo = 1 AND THIS.this_nRelacao = 1

                    loc_cSQL = "SELECT a.grclis AS grupos, a.iclis AS contas, " + ;
                        "SUM(a.valors) AS valors, a.fpags " + ;
                        "FROM SigChe a " + ;
                        "INNER JOIN SigCqChm b ON b.nums = a.nums " + ;
                        "INNER JOIN SigCdOpt c ON a.umovs = c.operacaos AND c.tipos = 'DB' " + ;
                        "GROUP BY a.grclis, a.iclis, a.fpags"
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClChqTmp")
                    IF loc_nResult < 1
                        THIS.this_cMensagemErro = "Erro ao buscar os cheques em aberto (SigChe)."
                        EXIT
                    ENDIF

                    SELECT * FROM cursor_4c_SigRelClChqTmp INTO CURSOR cursor_4c_SigRelClChq READWRITE
                    IF USED("cursor_4c_SigRelClChqTmp")
                        USE IN cursor_4c_SigRelClChqTmp
                    ENDIF
                    SELECT cursor_4c_SigRelClChq
                    INDEX ON grupos + contas TAG Unica

                    SELECT TmpCli
                    GO TOP
                    SCAN
                        loc_cGrupo   = TmpCli.grupos
                        loc_cConta   = TmpCli.iclis
                        loc_nSaldoCc = 0
                        loc_nChequeC = 0
                        loc_nChequeP = 0

                        loc_cSQL = "SELECT moedas, saldos FROM SigMvSlc WHERE grupos = " + ;
                            EscaparSQL(loc_cGrupo) + " AND contas = " + EscaparSQL(loc_cConta)
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClMvs")
                        IF loc_nResult < 0
                            THIS.this_cMensagemErro = "Erro ao buscar saldos (SigMvSlc)."
                            loc_lErroFatal = .T.
                            EXIT
                        ENDIF
                        IF USED("cursor_4c_SigRelClMvs")
                            SELECT cursor_4c_SigRelClMvs
                            GO TOP
                            SCAN
                                loc_nSaldoCc = loc_nSaldoCc + ;
                                    ROUND((cursor_4c_SigRelClMvs.saldos * ;
                                           fBuscarCotacao(cursor_4c_SigRelClMvs.moedas, DATE(), gnConnHandle)) / ;
                                          fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)
                            ENDSCAN
                            USE IN cursor_4c_SigRelClMvs
                        ENDIF

                        IF USED("cursor_4c_SigRelClChq")
                            SELECT cursor_4c_SigRelClChq
                            SET ORDER TO Unica
                            IF SEEK(loc_cGrupo + loc_cConta)
                                SCAN WHILE cursor_4c_SigRelClChq.grupos = loc_cGrupo ;
                                     AND cursor_4c_SigRelClChq.contas = loc_cConta
                                    IF EMPTY(cursor_4c_SigRelClChq.fpags)
                                        *-- transcrito literalmente do legado
                                        *-- (usa loc_nChequeC, nao acumula em loc_nChequeP)
                                        loc_nChequeP = loc_nChequeC + cursor_4c_SigRelClChq.valors
                                    ELSE
                                        loc_cSQL = "SELECT valpends FROM SigOpFp WHERE fpags = " + ;
                                            EscaparSQL(cursor_4c_SigRelClChq.fpags)
                                        loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClFp")
                                        IF loc_nResult < 0
                                            THIS.this_cMensagemErro = "Erro ao buscar forma de pagamento (SigOpFp)."
                                            loc_lErroFatal = .T.
                                            EXIT
                                        ENDIF
                                        IF USED("cursor_4c_SigRelClFp")
                                            SELECT cursor_4c_SigRelClFp
                                            GO TOP
                                            IF cursor_4c_SigRelClFp.valpends <> 1
                                                loc_nChequeC = loc_nChequeC + cursor_4c_SigRelClChq.valors
                                            ELSE
                                                loc_nChequeP = loc_nChequeP + cursor_4c_SigRelClChq.valors
                                            ENDIF
                                            USE IN cursor_4c_SigRelClFp
                                        ENDIF
                                    ENDIF
                                    SELECT cursor_4c_SigRelClChq
                                ENDSCAN
                            ENDIF
                        ENDIF

                        IF loc_lErroFatal
                            EXIT
                        ENDIF

                        loc_nChequeC = ROUND(loc_nChequeC / fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)
                        loc_nChequeP = ROUND(loc_nChequeP / fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)

                        SELECT TmpCli
                        REPLACE saldisps WITH TmpCli.limite - loc_nSaldoCc - ;
                            IIF(cursor_4c_SigRelClPam.chqlcreds, loc_nChequeC, 0)
                    ENDSCAN

                    IF loc_lErroFatal
                        EXIT
                    ENDIF
                ENDIF

                SELECT TmpCli
                SET ORDER TO
                GO TOP

                *-- Cursor-empty guard (Pattern #167 auto): sem esse guard, loc_lSucesso=.T.
                *   com TmpCli vazio faria REPORT FORM renderizar preview branco
                *   sem mensagem para o usuario (BtnVisualizarClick espera .F.+MsgErro).
                IF RECCOUNT("TmpCli") = 0
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                    loc_lSucesso = .F.
                ELSE
                    loc_lSucesso = .T.
                ENDIF
                EXIT
            ENDDO

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * EmitirRelatorio - Funil unico de Visualizar / Imprimir / Documento
    *   Reproduz o guard do dispatcher legado: o btnReport.Click do frmrelatorio
    *   so chama Visualizacao()/Impressao() dentro de "If (Used() And Not Eof())"
    *   - sem registro, o legado simplesmente NAO emite o relatorio.
    *   A checagem do .frx eh acrescimo do novo ambiente: no legado o arquivo
    *   vivia na pasta corrente da aplicacao e o "Report Form SigReLcl" resolvia
    *   sozinho; aqui o FRX mora em projeto\app\reports e a ausencia dele daria
    *   o "File does not exist" cru, sem dizer qual arquivo falta.
    *
    *   par_cModo: "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"
    *
    *   PROTECTED: so Visualizar/Imprimir/Documento (logo abaixo) o chamam -
    *   o form nunca toca neste metodo (regra #51).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE EmitirRelatorio(par_cModo)
        LOCAL loc_lSucesso, loc_cFRX
        loc_lSucesso = .F.
        loc_cFRX = FULLPATH(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio + ".frx")

        DO CASE
            CASE !FILE(loc_cFRX)
                THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + ;
                    CHR(227) + "o encontrado:" + CHR(13) + loc_cFRX

            CASE !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
                *-- Cursor vazio NAO eh erro (o legado so nao imprime). O aviso
                *-- aqui ja eh o feedback, entao this_cMensagemErro fica VAZIA
                *-- para o form nao abrir um segundo dialogo por cima deste
                *-- (guard "!EMPTY(ObterMensagemErro())" dos Btn*Click).
                MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                    "Rela" + CHR(231) + CHR(227) + "o de Clientes")

            OTHERWISE
                SELECT (THIS.this_cCursorDados)
                GO TOP
                THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                loc_lSucesso = .T.
        ENDCASE

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview (legado: PROCEDURE visualizacao)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        *-- Zera a mensagem da execucao anterior: sem isso, uma falha antiga
        *-- reaparece no dialogo quando a execucao nova para por cursor vazio
        *-- (que de proposito nao preenche this_cMensagemErro).
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PREVIEW")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime com dialogo de impressora (legado: PROCEDURE impressao)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PRINTER_PROMPT")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Documento - Imprime direto na impressora padrao, sem dialogo (legado:
    * PROCEDURE documento, acionada pelo 3o botao do btnReport - "DocExcel" no
    * framework generico; aqui o legado faz impressao silenciosa, transcrito
    * literalmente).
    *--------------------------------------------------------------------------
    PROCEDURE Documento()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PRINTER")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Documento")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta relatorio para arquivo ASCII (Excel)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "SigReLcl_" + ;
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

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna ultima mensagem de erro
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Sem chave primaria (relatorio filtrado, sem registro
    * unico associado)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ""
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir / Atualizar - Relatorio somente leitura (consulta SigCdCli e
    * gera preview/impressao); sobrescritos so para devolver mensagem clara
    * caso alguem chame por engano.
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de inser" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Rela" + CHR(231) + CHR(227) + "o de Clientes (somente leitura)."
        RETURN .F.
    ENDPROC

    PROCEDURE Atualizar()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de atualiza" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Rela" + CHR(231) + CHR(227) + "o de Clientes (somente leitura)."
        RETURN .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("CsCabecalho")
            USE IN CsCabecalho
        ENDIF
        IF USED("TmpCli")
            USE IN TmpCli
        ENDIF
        IF USED("cursor_4c_SigRelClPam")
            USE IN cursor_4c_SigRelClPam
        ENDIF
        IF USED("cursor_4c_SigRelClCst")
            USE IN cursor_4c_SigRelClCst
        ENDIF
        IF USED("cursor_4c_SigRelClLim")
            USE IN cursor_4c_SigRelClLim
        ENDIF
        IF USED("cursor_4c_SigRelClLimJn")
            USE IN cursor_4c_SigRelClLimJn
        ENDIF
        IF USED("cursor_4c_SigRelClChq")
            USE IN cursor_4c_SigRelClChq
        ENDIF
        IF USED("cursor_4c_SigRelClMvs")
            USE IN cursor_4c_SigRelClMvs
        ENDIF
        IF USED("cursor_4c_SigRelClFp")
            USE IN cursor_4c_SigRelClFp
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE

