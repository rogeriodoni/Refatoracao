# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (6)
- [GRID-SQL] Campo 'codigos' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'dopes' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'cDescServ' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'fpags' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'nvlservs' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODIGOS, CGRUS, SERVICOS, DOPES, GEROPSERVS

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
  Command2.Picture = ..\vbmp\wzdelete.bmp
  ControlSource = "crSigCdSOp.nOptBxas"
  ControlSource = "crSigCdSOp.nOptPagos"
  ControlSource = "crSigCdSOp.cCodServs"
  ControlSource = "crSigCdSOp.cDescServ"
  ControlSource = "crSigCdSOp.nAliIss"
  ControlSource = "crSigCdSOp.fPags"
  ControlSource = "crSigCdSOp.nVlServs"
lcQuery = [Select a.*, IsNull(b.dPros,'') as cDescServ From SigCdSOp a ] + ;
		  [left join SigCdPro b on b.cPros = a.cCodServs ] + ;
		lcQuery = [Select a.Cpros, a.Dpros From SigCdPro a, SigCdGrp b ]+;
		If( ThisForm.poDataMgr.SQLExecute(lcQuery,[crSigCdPro]) < 1 )
		Select crSigCdPro
Select crSigCdDpt
ThisForm.Pagina.Dados.Grid1.Column1.ControlSource = 'crSigCdSOp.Dopes'
ThisForm.Pagina.Dados.Grid1.Column2.ControlSource = 'crSigCdSOp.GerOpers'
ThisForm.Pagina.Dados.Grid1.Column3.ControlSource = 'crSigCdSOp.GerOpServs'
		ThisForm.poDatamgr.UpDate('crSigCdSOp')
		Select crSigCdSOp
		Delete All
		ThisForm.poDatamgr.UpDate('crSigCdSOp')
	Select crSigCdSOp
Select crSigCdSOp
	Select crSigCdSOp
Select crSigCdSOp
Select crSigCdSOp
	Insert into crSigCdSOp (Codigos, cIdChaves) Values(ThisForm.PaGINA.DaDOS.GetCodDp.Value,fUniqueIds())
Select crSigCdSOp
Delete
	If Not Seek(This.Value,'crSigCdPro','cPros')
	If Not Seek(This.Value,'crSigCdPro','dPros')

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigAtAop.prg) - TRECHOS RELEVANTES PARA PASS SQL (2088 linhas total):

*-- Linhas 116 a 136:
116: 
117:     *===========================================================================
118:     * ConfigurarPaginaLista - Estrutura completa da Page1 (Lista)
119:     * Cria faixa do cabecalho (PRIMEIRO AddObject, regra #11), botoes CRUD,
120:     * container de saida (regra #10 - canonico, prevalece sobre o legado) e
121:     * o grid que lista os registros de cursor_4c_Dados (operacoes do
122:     * departamento - SigCdSOp, populado por SigAtAopBO.Buscar()).
123:     *===========================================================================
124:     PROTECTED PROCEDURE ConfigurarPaginaLista()
125:         LOCAL loc_oPagina
126:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
127: 
128:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
129: 
130:         *-- Container Cabecalho (cntSombra no legado) - PRIMEIRO AddObject da pagina
131:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
132:         WITH loc_oPagina.cnt_4c_Cabecalho
133:             .Top         = 31
134:             .Left        = 0
135:             .Width       = THIS.Width
136:             .Height      = 80

*-- Linhas 343 a 381:
343:             .AutoSize        = .F.
344:             .Visible         = .T.
345:         ENDWITH
346:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
347: 
348:         *-- Grid de listagem (cursor_4c_Dados: operacoes do departamento - SigCdSOp)
349:         *-- Canonico framework: Top=117 (88+29 compensacao), Left=12, Width=950, Height=476
350:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
351:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
352:         loc_oPagina.grd_4c_Lista.ColumnCount = 5
353:         WITH loc_oPagina.grd_4c_Lista
354:             .Top                = 117
355:             .Left               = 12
356:             .Width              = 950
357:             .Height             = 476
358:             .FontName           = "Verdana"
359:             .FontSize           = 8
360:             .ForeColor          = RGB(90, 90, 90)
361:             .BackColor          = RGB(255, 255, 255)
362:             .GridLineColor      = RGB(238, 238, 238)
363:             .HighlightBackColor = RGB(255, 255, 255)
364:             .HighlightForeColor = RGB(15, 41, 104)
365:             .HighlightStyle     = 2
366:             .DeleteMark         = .F.
367:             .RecordMark         = .F.
368:             .RowHeight          = 16
369:             .ScrollBars         = 2
370:             .GridLines          = 3
371:             .Visible            = .T.
372:         ENDWITH
373:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
374: 
375:         THIS.TornarControlesVisiveis(loc_oPagina)
376:     ENDPROC
377: 
378:     *===========================================================================
379:     * ConfigurarPaginaDados - Estrutura base da Page2 (Dados)
380:     * Cria faixa do cabecalho (regra #11, nas duas paginas) e container
381:     * vazio para os botoes de acao. Campos sao preenchidos nas Fases 5-6.

*-- Linhas 742 a 785:
742:     PROTECTED PROCEDURE ConfigurarGradeOperacoes(par_oPagina)
743:         IF !USED("cursor_4c_GradeOperacoes")
744:             SET NULL ON
745:             CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
746:             SET NULL OFF
747:         ENDIF
748: 
749:         par_oPagina.AddObject("grd_4c_Dados", "Grid")
750:         *-- ColumnCount e RecordSource FORA do WITH (Problema 36)
751:         par_oPagina.grd_4c_Dados.ColumnCount  = 3
752:         par_oPagina.grd_4c_Dados.RecordSource = "cursor_4c_GradeOperacoes"
753:         WITH par_oPagina.grd_4c_Dados
754:             .Top        = 234
755:             .Left       = 208
756:             .Width      = 245
757:             .Height     = 214
758:             .FontName   = "Tahoma"
759:             .FontSize   = 8
760:             .ForeColor  = RGB(90, 90, 90)
761:             .BackColor  = RGB(255, 255, 255)
762:             .DeleteMark = .F.
763:             .RecordMark = .F.
764:             .ScrollBars = 2
765:             .GridLines  = 3
766: 
767:             *-- ControlSource APOS RecordSource (Problema 48 - senao eh sobrescrito)
768:             .Column1.ControlSource = "cursor_4c_GradeOperacoes.dopes"
769:             .Column2.ControlSource = "cursor_4c_GradeOperacoes.geropers"
770:             .Column3.ControlSource = "cursor_4c_GradeOperacoes.geropservs"
771: 
772:             .Column1.Width = 150
773:             .Column2.Width = 40
774:             .Column3.Width = 40
775: 
776:             *-- Headers APOS RecordSource (Problema 2/32 - RecordSource reseta captions)
777:             .Column1.Header1.Caption = "Opera" + CHR(231) + CHR(245) + "es"
778:             .Column2.Header1.Caption = "G"
779:             .Column3.Header1.Caption = "OS"
780: 
781:             *-- Lookup da Operacao (SigCdOpe/Dopes): classe TextBox com Valid
782:             *-- embutido (regra #46/#18) - BINDEVENT em Valid de Column.Text1
783:             *-- nao eh confiavel.
784:             .Column1.AddObject("txt_4c_Operacao", "TextBoxOperacaoSOp_4c")
785:             .Column1.CurrentControl = "txt_4c_Operacao"

*-- Linhas 842 a 923:
842: 
843:             IF !USED("cursor_4c_GradeOperacoes")
844:                 SET NULL ON
845:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
846:                 SET NULL OFF
847:             ENDIF
848: 
849:             IF loc_nOpcao = 1
850:                 SELECT cursor_4c_GradeOperacoes
851:                 LOCATE FOR EMPTY(dopes)
852:                 IF EOF()
853:                     APPEND BLANK
854:                     REPLACE geropers WITH 0, geropservs WITH 0
855:                     GO BOTTOM
856:                 ENDIF
857:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.SetFocus()
858:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Column1.SetFocus()
859:             ELSE
860:                 IF RECCOUNT("cursor_4c_GradeOperacoes") > 0
861:                     SELECT cursor_4c_GradeOperacoes
862:                     DELETE
863:                     GO TOP
864:                     THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
865:                 ENDIF
866:             ENDIF
867: 
868:         CATCH TO loException
869:             MostrarErro("Erro na grade de opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
870:                 loException.Message, "FormSigAtAop.GradeOperacoesClick")
871:         ENDTRY
872:     ENDPROC
873: 
874:     *===========================================================================
875:     * CarregarCursorServicos - Carrega cursor_4c_Servicos (local)
876:     * Legado (Init): lcQuery = Select a.Cpros, a.Dpros From SigCdPro a,
877:     * SigCdGrp b Where a.Cgrus = b.Cgrus And b.Servicos = 1 -> crSigCdPro,
878:     * indexado em Cpros e Dpros para Seek. Usado pelo lookup bidirecional de
879:     * get_CodServ/get_DescServ (ConfigurarCamposServico).
880:     *===========================================================================
881:     PROTECTED PROCEDURE CarregarCursorServicos()
882:         LOCAL loc_cSQL, loc_nResultado
883: 
884:         TRY
885:             IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
886:                 IF !USED("cursor_4c_Servicos")
887:                     SET NULL ON
888:                     CREATE CURSOR cursor_4c_Servicos (Cpros C(14), Dpros C(65))
889:                     SET NULL OFF
890:                     SELECT cursor_4c_Servicos
891:                     INDEX ON Cpros TAG Cpros
892:                     INDEX ON Dpros TAG Dpros
893:                 ENDIF
894:             ELSE
895:                 IF USED("cursor_4c_Servicos")
896:                     USE IN cursor_4c_Servicos
897:                 ENDIF
898: 
899:                 TEXT TO loc_cSQL TEXTMERGE NOSHOW
900:                     SELECT a.cpros AS Cpros, a.dpros AS Dpros
901:                     FROM SigCdPro a INNER JOIN SigCdGrp b ON a.cgrus = b.cgrus
902:                     WHERE b.servicos = 1
903:                 ENDTEXT
904: 
905:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Servicos")
906: 
907:                 IF loc_nResultado >= 0 AND USED("cursor_4c_Servicos")
908:                     SELECT cursor_4c_Servicos
909:                     INDEX ON Cpros TAG Cpros
910:                     INDEX ON Dpros TAG Dpros
911:                 ELSE
912:                     MostrarErro("Erro ao carregar servi" + CHR(231) + "os:" + CHR(13) + ;
913:                         CapturarErroSQL(), "FormSigAtAop.CarregarCursorServicos")
914:                 ENDIF
915:             ENDIF
916:         CATCH TO loException
917:             MostrarErro("Erro ao carregar servi" + CHR(231) + "os:" + CHR(13) + ;
918:                 loException.Message, "FormSigAtAop.CarregarCursorServicos")
919:         ENDTRY
920:     ENDPROC
921: 
922:     *===========================================================================
923:     * ValidarDepartamentoCod / ValidarDepartamentoDesc - LostFocus (regra #47)

*-- Linhas 1390 a 1433:
1390:         ENDWITH
1391:     ENDPROC
1392: 
1393:     *===========================================================================
1394:     * CarregarLista - Carrega dados no grid da Page1
1395:     * Operacoes do departamento (SigCdSOp, via SigAtAopBO.Buscar() -> cursor_4c_Dados)
1396:     * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
1397:     * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
1398:     *===========================================================================
1399:     PROCEDURE CarregarLista()
1400:         LOCAL loc_lResultado, loc_oGrid
1401:         loc_lResultado = .F.
1402: 
1403:         TRY
1404:             IF !THIS.this_oBusinessObject.Buscar("")
1405:                 loc_lResultado = .F.
1406:             ELSE
1407:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1408: 
1409:                 *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH - Problema 36)
1410:                 loc_oGrid.ColumnCount = 5
1411:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1412: 
1413:                 *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
1414:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.codigos"
1415:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.dopes"
1416:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.cDescServ"
1417:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.fpags"
1418:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.nvlservs"
1419: 
1420:                 loc_oGrid.Column1.Width = 80
1421:                 loc_oGrid.Column2.Width = 150
1422:                 loc_oGrid.Column3.Width = 350
1423:                 loc_oGrid.Column4.Width = 150
1424:                 loc_oGrid.Column5.Width = 150
1425: 
1426:                 *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
1427:                 loc_oGrid.Column1.Header1.Caption = "Departamento"
1428:                 loc_oGrid.Column2.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
1429:                 loc_oGrid.Column3.Header1.Caption = "Servi" + CHR(231) + "o"
1430:                 loc_oGrid.Column4.Header1.Caption = "Cond Pagto"
1431:                 loc_oGrid.Column5.Header1.Caption = "Valor Servi" + CHR(231) + "o"
1432: 
1433:                 THIS.FormatarGridLista(loc_oGrid)

*-- Linhas 1565 a 1585:
1565:             loc_cIdChaves = THIS.ObterCidChavesSelecionado()
1566: 
1567:             IF EMPTY(loc_cIdChaves)
1568:                 MsgAviso("Selecione um registro para excluir!")
1569:             ELSE
1570:                 SELECT cursor_4c_Dados
1571:                 loc_cCodigo = ALLTRIM(codigos)
1572:                 loc_cDopes  = ALLTRIM(dopes)
1573: 
1574:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o da opera" + CHR(231) + CHR(227) + "o " + ;
1575:                         loc_cDopes + " do departamento " + loc_cCodigo + "?", ;
1576:                         "Confirmar Exclus" + CHR(227) + "o")
1577:                     IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cIdChaves)
1578:                         IF THIS.this_oBusinessObject.Excluir()
1579:                             MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!", "Confirmar")
1580:                             THIS.CarregarLista()
1581:                         ENDIF
1582:                     ENDIF
1583:                 ENDIF
1584:             ENDIF
1585:         CATCH TO loc_oErro

*-- Linhas 1591 a 1609:
1591:     * BtnSalvarClick - Grava 1 linha de SigCdSOp por operacao da grade
1592:     * (cursor_4c_GradeOperacoes), compartilhando codigo do departamento e os
1593:     * campos de servico/pagamento/opcoes da Page2. Linha ja existente
1594:     * (mesmo codigos+dopes) grava como UPDATE, senao INSERT.
1595:     *===========================================================================
1596:     PROCEDURE BtnSalvarClick()
1597:         LOCAL loc_lResultado, loc_oPg2, loc_oBO, loc_cCodigo, loc_nRegistrosGravados, loc_cIdChavesLinha
1598:         loc_lResultado = .F.
1599:         loc_nRegistrosGravados = 0
1600: 
1601:         loc_oPg2    = THIS.pgf_4c_Paginas.Page2
1602:         loc_cCodigo = ALLTRIM(loc_oPg2.txt_4c_CodDp.Value)
1603: 
1604:         IF EMPTY(loc_cCodigo)
1605:             MsgAviso("Informe o departamento.", "Aten" + CHR(231) + CHR(227) + "o")
1606:             RETURN .F.
1607:         ENDIF
1608: 
1609:         IF !USED("cursor_4c_GradeOperacoes") OR RECCOUNT("cursor_4c_GradeOperacoes") = 0

*-- Linhas 1615 a 1633:
1615:         TRY
1616:             loc_oBO = THIS.this_oBusinessObject
1617: 
1618:             SELECT cursor_4c_GradeOperacoes
1619:             SCAN FOR !EMPTY(dopes)
1620:                 loc_cIdChavesLinha = THIS.ObterIdChavesExistente(loc_cCodigo, ALLTRIM(dopes))
1621: 
1622:                 IF EMPTY(loc_cIdChavesLinha)
1623:                     loc_oBO.NovoRegistro()
1624:                 ELSE
1625:                     loc_oBO.EditarRegistro()
1626:                     loc_oBO.this_cIdChaves = loc_cIdChavesLinha
1627:                 ENDIF
1628: 
1629:                 *-- Campos COMPARTILHADOS por todas as linhas (Departamento,
1630:                 *-- Servico/ISS/Cond.Pagto/Valor, opcoes de Baixa/Pagamento)
1631:                 THIS.FormParaBO()
1632: 
1633:                 *-- Campos POR LINHA da grade (variam a cada operacao)

*-- Linhas 1639 a 1657:
1639:                     loc_nRegistrosGravados = loc_nRegistrosGravados + 1
1640:                 ENDIF
1641: 
1642:                 SELECT cursor_4c_GradeOperacoes
1643:             ENDSCAN
1644: 
1645:             IF loc_nRegistrosGravados > 0
1646:                 MsgInfo("Registro salvo com sucesso!", "Confirmar")
1647:                 THIS.this_cModoAtual = "LISTA"
1648:                 THIS.AlternarPagina(1)
1649:                 loc_lResultado = .T.
1650:             ENDIF
1651:         CATCH TO loc_oErro
1652:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnSalvarClick")
1653:         ENDTRY
1654: 
1655:         RETURN loc_lResultado
1656:     ENDPROC
1657: 

*-- Linhas 1683 a 1705:
1683:                 loc_oBusca.Show()
1684: 
1685:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDpt")
1686:                     SELECT cursor_4c_BuscaDpt
1687:                     loc_cFiltro = ALLTRIM(cursor_4c_BuscaDpt.Codigos)
1688:                     loc_oGrid   = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1689:                     IF USED("cursor_4c_Dados")
1690:                         SELECT cursor_4c_Dados
1691:                         LOCATE FOR ALLTRIM(codigos) = loc_cFiltro
1692:                         loc_oGrid.Refresh()
1693:                     ENDIF
1694:                 ENDIF
1695: 
1696:                 loc_oBusca.Release()
1697:             ENDIF
1698: 
1699:             IF USED("cursor_4c_BuscaDpt")
1700:                 USE IN cursor_4c_BuscaDpt
1701:             ENDIF
1702:         CATCH TO loc_oErro
1703:             IF VARTYPE(loc_oBusca) = "O"
1704:                 loc_oBusca.Release()
1705:             ENDIF

*-- Linhas 1723 a 1743:
1723:     * chama este metodo direto de fora da classe (regra #3).
1724:     *===========================================================================
1725:     PROCEDURE AjustarBotoesPorModo()
1726:         LOCAL loc_oBotoes, loc_lTemSelecao
1727:         loc_oBotoes     = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
1728:         loc_lTemSelecao = USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
1729: 
1730:         TRY
1731:             WITH loc_oBotoes
1732:                 .cmd_4c_Incluir.Enabled    = .T.
1733:                 .cmd_4c_Visualizar.Enabled = loc_lTemSelecao
1734:                 .cmd_4c_Alterar.Enabled    = loc_lTemSelecao
1735:                 .cmd_4c_Excluir.Enabled    = loc_lTemSelecao
1736:                 .cmd_4c_Buscar.Enabled     = .T.
1737:             ENDWITH
1738:         CATCH TO loc_oErro
1739:             MsgErro(loc_oErro.Message, "FormSigAtAop.AjustarBotoesPorModo")
1740:         ENDTRY
1741:     ENDPROC
1742: 
1743:     *===========================================================================

*-- Linhas 1794 a 1815:
1794: 
1795:             IF !USED("cursor_4c_GradeOperacoes")
1796:                 SET NULL ON
1797:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
1798:                 SET NULL OFF
1799:             ELSE
1800:                 SELECT cursor_4c_GradeOperacoes
1801:                 ZAP
1802:             ENDIF
1803: 
1804:             loc_oPg2.grd_4c_Dados.Refresh()
1805:         CATCH TO loc_oErro
1806:             MsgErro(loc_oErro.Message, "FormSigAtAop.LimparCampos")
1807:         ENDTRY
1808:     ENDPROC
1809: 
1810:     *===========================================================================
1811:     * FormParaBO - Transfere Form -> BO os campos COMPARTILHADOS por todas as
1812:     * linhas da grade (Departamento + Servico/ISS/Cond.Pagto/Valor + opcoes de
1813:     * Baixa/Pagamento). Chamado 1x por BtnSalvarClick ANTES do SCAN da grade;
1814:     * os campos POR LINHA (this_cDopes/this_nGerOpers/this_nGerOpServs) sao
1815:     * atribuidos dentro do loop, pois variam a cada operacao da grade.

*-- Linhas 1876 a 1895:
1876:                     USE IN cursor_4c_DescDpt
1877:                 ENDIF
1878: 
1879:                 loc_cSQL = "SELECT descricaos FROM SigCdDpt WHERE codigos = " + EscaparSQL(par_cCodigo)
1880:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescDpt")
1881: 
1882:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescDpt") AND RECCOUNT("cursor_4c_DescDpt") > 0
1883:                     loc_cDescricao = ALLTRIM(cursor_4c_DescDpt.descricaos)
1884:                 ENDIF
1885: 
1886:                 IF USED("cursor_4c_DescDpt")
1887:                     USE IN cursor_4c_DescDpt
1888:                 ENDIF
1889:             ENDIF
1890:         CATCH TO loException
1891:             MsgErro("Erro em FormSigAtAop.ObterDescricaoDepartamento: " + loException.Message, "Erro")
1892:         ENDTRY
1893: 
1894:         RETURN loc_cDescricao
1895:     ENDPROC

*-- Linhas 1933 a 2020:
1933:         TRY
1934:             IF !USED("cursor_4c_GradeOperacoes")
1935:                 SET NULL ON
1936:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
1937:                 SET NULL OFF
1938:             ENDIF
1939: 
1940:             SELECT cursor_4c_GradeOperacoes
1941:             ZAP
1942: 
1943:             IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0 AND !EMPTY(par_cCodigo)
1944:                 IF USED("cursor_4c_GradeOperacoesTemp")
1945:                     USE IN cursor_4c_GradeOperacoesTemp
1946:                 ENDIF
1947: 
1948:                 loc_cSQL = "SELECT dopes, geropers, geropservs FROM SigCdSOp" + ;
1949:                     " WHERE codigos = " + EscaparSQL(par_cCodigo) + " ORDER BY dopes"
1950: 
1951:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_GradeOperacoesTemp")
1952: 
1953:                 IF loc_nResultado >= 0 AND USED("cursor_4c_GradeOperacoesTemp")
1954:                     SELECT cursor_4c_GradeOperacoes
1955:                     APPEND FROM DBF("cursor_4c_GradeOperacoesTemp")
1956:                     USE IN cursor_4c_GradeOperacoesTemp
1957:                 ENDIF
1958:             ENDIF
1959: 
1960:             GO TOP IN cursor_4c_GradeOperacoes
1961: 
1962:             IF PEMSTATUS(THIS.pgf_4c_Paginas.Page2, "grd_4c_Dados", 5)
1963:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
1964:             ENDIF
1965:         CATCH TO loException
1966:             MostrarErro("Erro ao carregar grade de opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
1967:                 loException.Message, "FormSigAtAop.CarregarGradeOperacoesPorDepartamento")
1968:         ENDTRY
1969:     ENDPROC
1970: 
1971:     *===========================================================================
1972:     * ObterCidChavesSelecionado - Le cidchaves do registro corrente da Lista
1973:     *===========================================================================
1974:     PROTECTED PROCEDURE ObterCidChavesSelecionado()
1975:         LOCAL loc_cIdChaves
1976:         loc_cIdChaves = ""
1977: 
1978:         IF USED("cursor_4c_Dados")
1979:             SELECT cursor_4c_Dados
1980:             IF RECCOUNT() > 0 AND !EOF()
1981:                 loc_cIdChaves = ALLTRIM(cidchaves)
1982:             ENDIF
1983:         ENDIF
1984: 
1985:         RETURN loc_cIdChaves
1986:     ENDPROC
1987: 
1988:     *===========================================================================
1989:     * ObterIdChavesExistente - Verifica se ja existe SigCdSOp para o par
1990:     * codigos+dopes informado (usado por BtnSalvarClick p/ decidir INSERT x UPDATE)
1991:     *===========================================================================
1992:     PROTECTED PROCEDURE ObterIdChavesExistente(par_cCodigo, par_cDopes)
1993:         LOCAL loc_cSQL, loc_nResultado, loc_cIdChaves
1994:         loc_cIdChaves = ""
1995: 
1996:         TRY
1997:             IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
1998:                 IF USED("cursor_4c_VerificaExistente")
1999:                     USE IN cursor_4c_VerificaExistente
2000:                 ENDIF
2001: 
2002:                 loc_cSQL = "SELECT cidchaves FROM SigCdSOp WHERE codigos = " + EscaparSQL(par_cCodigo) + ;
2003:                     " AND dopes = " + EscaparSQL(par_cDopes)
2004: 
2005:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_VerificaExistente")
2006: 
2007:                 IF loc_nResultado >= 0 AND USED("cursor_4c_VerificaExistente") AND RECCOUNT("cursor_4c_VerificaExistente") > 0
2008:                     loc_cIdChaves = ALLTRIM(cursor_4c_VerificaExistente.cidchaves)
2009:                 ENDIF
2010: 
2011:                 IF USED("cursor_4c_VerificaExistente")
2012:                     USE IN cursor_4c_VerificaExistente
2013:                 ENDIF
2014:             ENDIF
2015:         CATCH TO loException
2016:             MsgErro("Erro em FormSigAtAop.ObterIdChavesExistente: " + loException.Message, "Erro")
2017:         ENDTRY
2018: 
2019:         RETURN loc_cIdChaves
2020:     ENDPROC

*-- Linhas 2068 a 2088:
2068:     PROCEDURE Destroy()
2069:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
2070:             THIS.this_oBusinessObject = .NULL.
2071:         ENDIF
2072: 
2073:         IF USED("cursor_4c_Dados")
2074:             USE IN cursor_4c_Dados
2075:         ENDIF
2076: 
2077:         IF USED("cursor_4c_GradeOperacoes")
2078:             USE IN cursor_4c_GradeOperacoes
2079:         ENDIF
2080: 
2081:         IF USED("cursor_4c_Servicos")
2082:             USE IN cursor_4c_Servicos
2083:         ENDIF
2084: 
2085:         DODEFAULT()
2086:     ENDPROC
2087: 
2088: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigAtAopBO.prg):
*====================================================================
* SigAtAopBO.prg
*
* Business Object para Cadastro de Operacoes do Departamento
* Tabela: SigCdSOp
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigAtAopBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigCdSOp)
    this_cIdChaves    = ""    && cidchaves char(20) - PK (gerada via fUniqueIds())
    this_cCodigo      = ""    && codigos   char(10) - codigo do departamento (SigCdDpt)
    this_cDopes       = ""    && dopes     char(20) - codigo da operacao (SigCdOpe)
    this_nOptBxas     = 0     && noptbxas  numeric(1,0) - 1=Baixado 2=Nao Baixado 3=Todos
    this_nOptPagos    = 0     && noptpagos numeric(1,0) - 1=Pago 2=Nao Pago 3=Todos
    this_nGerOpers    = 0     && geropers  numeric(1,0) - gera operacao (0/1)
    this_cCodServs    = ""    && ccodservs char(10) - codigo do servico (SigCdPro)
    this_cFPags       = ""    && fpags     char(12) - condicao de pagamento (SigOpFp)
    this_nGerOpServs  = 0     && geropservs numeric(1,0) - gera ordem de servico (0/1)
    this_nAliIss      = 0     && naliiss   numeric(4,2) - aliquota de ISS (%)
    this_nVlServs     = 0     && nvlservs  numeric(11,2) - valor do servico

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSOp"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigAtAopBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cIdChaves)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cIdChaves   = TratarNulo(cidchaves,  "C")
                THIS.this_cCodigo     = TratarNulo(codigos,    "C")
                THIS.this_cDopes      = TratarNulo(dopes,      "C")
                THIS.this_nOptBxas    = TratarNulo(noptbxas,   "N")
                THIS.this_nOptPagos   = TratarNulo(noptpagos,  "N")
                THIS.this_nGerOpers   = TratarNulo(geropers,   "N")
                THIS.this_cCodServs   = TratarNulo(ccodservs,  "C")
                THIS.this_cFPags      = TratarNulo(fpags,      "C")
                THIS.this_nGerOpServs = TratarNulo(geropservs, "N")
                THIS.this_nAliIss     = TratarNulo(naliiss,    "N")
                THIS.this_nVlServs    = TratarNulo(nvlservs,   "N")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigAtAopBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * InicializarValoresPadrao - Gera a PK (cidchaves) de um novo registro
    * REGRA #22: cidchaves eh PK Fortyus, gerada via fUniqueIds() - nunca
    * string vazia, senao o 2o registro colide no indice unico.
    *====================================================================
    PROTECTED PROCEDURE InicializarValoresPadrao()
        THIS.this_cIdChaves = fUniqueIds()
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigCdSOp
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(NVL(THIS.this_cIdChaves, "")))
                THIS.this_cIdChaves = fUniqueIds()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigCdSOp (cidchaves, codigos, dopes, noptbxas, noptpagos,
                    geropers, ccodservs, fpags, geropservs, naliiss, nvlservs)
                VALUES (
                    <<EscaparSQL(THIS.this_cIdChaves)>>,
                    <<EscaparSQL(THIS.this_cCodigo)>>,
                    <<EscaparSQL(THIS.this_cDopes)>>,
                    <<FormatarNumeroSQL(THIS.this_nOptBxas, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOptPagos, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nGerOpers, 0)>>,
                    <<EscaparSQL(THIS.this_cCodServs)>>,
                    <<EscaparSQL(THIS.this_cFPags)>>,
                    <<FormatarNumeroSQL(THIS.this_nGerOpServs, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nAliIss, 2)>>,
                    <<FormatarNumeroSQL(THIS.this_nVlServs, 2)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigAtAopBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigCdSOp
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigCdSOp
                SET codigos    = <<EscaparSQL(THIS.this_cCodigo)>>,
                    dopes      = <<EscaparSQL(THIS.this_cDopes)>>,
                    noptbxas   = <<FormatarNumeroSQL(THIS.this_nOptBxas, 0)>>,
                    noptpagos  = <<FormatarNumeroSQL(THIS.this_nOptPagos, 0)>>,
                    geropers   = <<FormatarNumeroSQL(THIS.this_nGerOpers, 0)>>,
                    ccodservs  = <<EscaparSQL(THIS.this_cCodServs)>>,
                    fpags      = <<EscaparSQL(THIS.this_cFPags)>>,
                    geropservs = <<FormatarNumeroSQL(THIS.this_nGerOpServs, 0)>>,
                    naliiss    = <<FormatarNumeroSQL(THIS.this_nAliIss, 2)>>,
                    nvlservs   = <<FormatarNumeroSQL(THIS.this_nVlServs, 2)>>
                WHERE cidchaves = <<EscaparSQL(THIS.this_cIdChaves)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigAtAopBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui registro da tabela SigCdSOp
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSOp WHERE cidchaves = " + EscaparSQL(THIS.this_cIdChaves)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao excluir opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "SigAtAopBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Busca operacoes de SigCdSOp, com filtro opcional
    * (ex: "codigos = " + EscaparSQL(loc_cCodigoDepartamento))
    * Replica o Init do legado: junta com SigCdPro para obter a descricao
    * do servico (cDescServ) quando ccodservs estiver preenchido.
    * Retorna cursor_4c_Dados
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados (cidchaves C(20), codigos C(10), dopes C(20), ;
                        noptbxas N(1,0), noptpagos N(1,0), geropers N(1,0), ccodservs C(10), ;
                        fpags C(12), geropservs N(1,0), naliiss N(4,2), nvlservs N(11,2), cDescServ C(65))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    SELECT a.cidchaves, a.codigos, a.dopes, a.noptbxas, a.noptpagos,
                        a.geropers, a.ccodservs, a.fpags, a.geropservs, a.naliiss,
                        a.nvlservs, ISNULL(b.dpros, '') AS cDescServ
                    FROM SigCdSOp a LEFT JOIN SigCdPro b ON b.cpros = a.ccodservs
                ENDTEXT

                IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
                    loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
                ENDIF

                loc_cSQL = loc_cSQL + " ORDER BY a.dopes"

                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao buscar opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, "SigAtAopBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega registro pela chave primaria (cidchaves)
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cIdChaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT a.cidchaves, a.codigos, a.dopes, a.noptbxas, a.noptpagos,
                    a.geropers, a.ccodservs, a.fpags, a.geropservs, a.naliiss,
                    a.nvlservs, ISNULL(b.dpros, '') AS cDescServ
                FROM SigCdSOp a LEFT JOIN SigCdPro b ON b.cpros = a.ccodservs
            ENDTEXT

            loc_cSQL = loc_cSQL + " WHERE a.cidchaves = " + EscaparSQL(par_cIdChaves)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Carrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                    THIS.this_lNovoRegistro = .F.
                ELSE
                    MsgAviso("Opera" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o encontrada!")
                ENDIF

                IF USED("cursor_4c_Carrega")
                    USE IN cursor_4c_Carrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar:" + CHR(13) + loException.Message, "SigAtAopBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

