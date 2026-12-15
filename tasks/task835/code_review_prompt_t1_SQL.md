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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigAtAop.prg) - TRECHOS RELEVANTES PARA PASS SQL (1999 linhas total):

*-- Linhas 107 a 127:
107: 
108:     *===========================================================================
109:     * ConfigurarPaginaLista - Estrutura completa da Page1 (Lista)
110:     * Cria faixa do cabecalho (PRIMEIRO AddObject, regra #11), botoes CRUD,
111:     * container de saida (regra #10 - canonico, prevalece sobre o legado) e
112:     * o grid que lista os registros de cursor_4c_Dados (operacoes do
113:     * departamento - SigCdSOp, populado por SigAtAopBO.Buscar()).
114:     *===========================================================================
115:     PROTECTED PROCEDURE ConfigurarPaginaLista()
116:         LOCAL loc_oPagina
117:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
118: 
119:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
120: 
121:         *-- Container Cabecalho (cntSombra no legado) - PRIMEIRO AddObject da pagina
122:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
123:         WITH loc_oPagina.cnt_4c_Cabecalho
124:             .Top         = 31
125:             .Left        = 0
126:             .Width       = THIS.Width
127:             .Height      = 80

*-- Linhas 334 a 372:
334:             .AutoSize        = .F.
335:             .Visible         = .T.
336:         ENDWITH
337:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
338: 
339:         *-- Grid de listagem (cursor_4c_Dados: operacoes do departamento - SigCdSOp)
340:         *-- Canonico framework: Top=117 (88+29 compensacao), Left=12, Width=950, Height=476
341:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
342:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
343:         loc_oPagina.grd_4c_Lista.ColumnCount = 5
344:         WITH loc_oPagina.grd_4c_Lista
345:             .Top                = 117
346:             .Left               = 12
347:             .Width              = 950
348:             .Height             = 476
349:             .FontName           = "Verdana"
350:             .FontSize           = 8
351:             .ForeColor          = RGB(90, 90, 90)
352:             .BackColor          = RGB(255, 255, 255)
353:             .GridLineColor      = RGB(238, 238, 238)
354:             .HighlightBackColor = RGB(255, 255, 255)
355:             .HighlightForeColor = RGB(15, 41, 104)
356:             .HighlightStyle     = 2
357:             .DeleteMark         = .F.
358:             .RecordMark         = .F.
359:             .RowHeight          = 16
360:             .ScrollBars         = 2
361:             .GridLines          = 3
362:             .Visible            = .T.
363:         ENDWITH
364:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
365: 
366:         THIS.TornarControlesVisiveis(loc_oPagina)
367:     ENDPROC
368: 
369:     *===========================================================================
370:     * ConfigurarPaginaDados - Estrutura base da Page2 (Dados)
371:     * Cria faixa do cabecalho (regra #11, nas duas paginas) e container
372:     * vazio para os botoes de acao. Campos sao preenchidos nas Fases 5-6.

*-- Linhas 733 a 776:
733:     PROTECTED PROCEDURE ConfigurarGradeOperacoes(par_oPagina)
734:         IF !USED("cursor_4c_GradeOperacoes")
735:             SET NULL ON
736:             CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
737:             SET NULL OFF
738:         ENDIF
739: 
740:         par_oPagina.AddObject("grd_4c_Dados", "Grid")
741:         *-- ColumnCount e RecordSource FORA do WITH (Problema 36)
742:         par_oPagina.grd_4c_Dados.ColumnCount  = 3
743:         par_oPagina.grd_4c_Dados.RecordSource = "cursor_4c_GradeOperacoes"
744:         WITH par_oPagina.grd_4c_Dados
745:             .Top        = 234
746:             .Left       = 208
747:             .Width      = 245
748:             .Height     = 214
749:             .FontName   = "Tahoma"
750:             .FontSize   = 8
751:             .ForeColor  = RGB(90, 90, 90)
752:             .BackColor  = RGB(255, 255, 255)
753:             .DeleteMark = .F.
754:             .RecordMark = .F.
755:             .ScrollBars = 2
756:             .GridLines  = 3
757: 
758:             *-- ControlSource APOS RecordSource (Problema 48 - senao eh sobrescrito)
759:             .Column1.ControlSource = "cursor_4c_GradeOperacoes.dopes"
760:             .Column2.ControlSource = "cursor_4c_GradeOperacoes.geropers"
761:             .Column3.ControlSource = "cursor_4c_GradeOperacoes.geropservs"
762: 
763:             .Column1.Width = 150
764:             .Column2.Width = 40
765:             .Column3.Width = 40
766: 
767:             *-- Headers APOS RecordSource (Problema 2/32 - RecordSource reseta captions)
768:             .Column1.Header1.Caption = "Opera" + CHR(231) + CHR(245) + "es"
769:             .Column2.Header1.Caption = "G"
770:             .Column3.Header1.Caption = "OS"
771: 
772:             *-- Lookup da Operacao (SigCdOpe/Dopes): classe TextBox com Valid
773:             *-- embutido (regra #46/#18) - BINDEVENT em Valid de Column.Text1
774:             *-- nao eh confiavel.
775:             .Column1.AddObject("txt_4c_Operacao", "TextBoxOperacaoSOp_4c")
776:             .Column1.CurrentControl = "txt_4c_Operacao"

*-- Linhas 819 a 900:
819: 
820:             IF !USED("cursor_4c_GradeOperacoes")
821:                 SET NULL ON
822:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
823:                 SET NULL OFF
824:             ENDIF
825: 
826:             IF loc_nOpcao = 1
827:                 SELECT cursor_4c_GradeOperacoes
828:                 LOCATE FOR EMPTY(dopes)
829:                 IF EOF()
830:                     APPEND BLANK
831:                     REPLACE geropers WITH 0, geropservs WITH 0
832:                     GO BOTTOM
833:                 ENDIF
834:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.SetFocus()
835:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Column1.SetFocus()
836:             ELSE
837:                 IF RECCOUNT("cursor_4c_GradeOperacoes") > 0
838:                     SELECT cursor_4c_GradeOperacoes
839:                     DELETE
840:                     GO TOP
841:                     THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
842:                 ENDIF
843:             ENDIF
844: 
845:         CATCH TO loException
846:             MostrarErro("Erro na grade de opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
847:                 loException.Message, "FormSigAtAop.GradeOperacoesClick")
848:         ENDTRY
849:     ENDPROC
850: 
851:     *===========================================================================
852:     * CarregarCursorServicos - Carrega cursor_4c_Servicos (local)
853:     * Legado (Init): lcQuery = Select a.Cpros, a.Dpros From SigCdPro a,
854:     * SigCdGrp b Where a.Cgrus = b.Cgrus And b.Servicos = 1 -> crSigCdPro,
855:     * indexado em Cpros e Dpros para Seek. Usado pelo lookup bidirecional de
856:     * get_CodServ/get_DescServ (ConfigurarCamposServico).
857:     *===========================================================================
858:     PROTECTED PROCEDURE CarregarCursorServicos()
859:         LOCAL loc_cSQL, loc_nResultado
860: 
861:         TRY
862:             IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
863:                 IF !USED("cursor_4c_Servicos")
864:                     SET NULL ON
865:                     CREATE CURSOR cursor_4c_Servicos (Cpros C(14), Dpros C(65))
866:                     SET NULL OFF
867:                     SELECT cursor_4c_Servicos
868:                     INDEX ON Cpros TAG Cpros
869:                     INDEX ON Dpros TAG Dpros
870:                 ENDIF
871:             ELSE
872:                 IF USED("cursor_4c_Servicos")
873:                     USE IN cursor_4c_Servicos
874:                 ENDIF
875: 
876:                 TEXT TO loc_cSQL TEXTMERGE NOSHOW
877:                     SELECT a.cpros AS Cpros, a.dpros AS Dpros
878:                     FROM SigCdPro a INNER JOIN SigCdGrp b ON a.cgrus = b.cgrus
879:                     WHERE b.servicos = 1
880:                 ENDTEXT
881: 
882:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Servicos")
883: 
884:                 IF loc_nResultado >= 0 AND USED("cursor_4c_Servicos")
885:                     SELECT cursor_4c_Servicos
886:                     INDEX ON Cpros TAG Cpros
887:                     INDEX ON Dpros TAG Dpros
888:                 ELSE
889:                     MostrarErro("Erro ao carregar servi" + CHR(231) + "os:" + CHR(13) + ;
890:                         CapturarErroSQL(), "FormSigAtAop.CarregarCursorServicos")
891:                 ENDIF
892:             ENDIF
893:         CATCH TO loException
894:             MostrarErro("Erro ao carregar servi" + CHR(231) + "os:" + CHR(13) + ;
895:                 loException.Message, "FormSigAtAop.CarregarCursorServicos")
896:         ENDTRY
897:     ENDPROC
898: 
899:     *===========================================================================
900:     * ValidarDepartamentoCod / ValidarDepartamentoDesc - LostFocus (regra #47)

*-- Linhas 1301 a 1344:
1301:         ENDWITH
1302:     ENDPROC
1303: 
1304:     *===========================================================================
1305:     * CarregarLista - Carrega dados no grid da Page1
1306:     * Operacoes do departamento (SigCdSOp, via SigAtAopBO.Buscar() -> cursor_4c_Dados)
1307:     * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
1308:     * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
1309:     *===========================================================================
1310:     PROCEDURE CarregarLista()
1311:         LOCAL loc_lResultado, loc_oGrid
1312:         loc_lResultado = .F.
1313: 
1314:         TRY
1315:             IF !THIS.this_oBusinessObject.Buscar("")
1316:                 loc_lResultado = .F.
1317:             ELSE
1318:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1319: 
1320:                 *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH - Problema 36)
1321:                 loc_oGrid.ColumnCount = 5
1322:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1323: 
1324:                 *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
1325:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.codigos"
1326:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.dopes"
1327:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.cDescServ"
1328:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.fpags"
1329:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.nvlservs"
1330: 
1331:                 loc_oGrid.Column1.Width = 80
1332:                 loc_oGrid.Column2.Width = 150
1333:                 loc_oGrid.Column3.Width = 350
1334:                 loc_oGrid.Column4.Width = 150
1335:                 loc_oGrid.Column5.Width = 150
1336: 
1337:                 *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
1338:                 loc_oGrid.Column1.Header1.Caption = "Departamento"
1339:                 loc_oGrid.Column2.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
1340:                 loc_oGrid.Column3.Header1.Caption = "Servi" + CHR(231) + "o"
1341:                 loc_oGrid.Column4.Header1.Caption = "Cond Pagto"
1342:                 loc_oGrid.Column5.Header1.Caption = "Valor Servi" + CHR(231) + "o"
1343: 
1344:                 THIS.FormatarGridLista(loc_oGrid)

*-- Linhas 1476 a 1496:
1476:             loc_cIdChaves = THIS.ObterCidChavesSelecionado()
1477: 
1478:             IF EMPTY(loc_cIdChaves)
1479:                 MsgAviso("Selecione um registro para excluir!")
1480:             ELSE
1481:                 SELECT cursor_4c_Dados
1482:                 loc_cCodigo = ALLTRIM(codigos)
1483:                 loc_cDopes  = ALLTRIM(dopes)
1484: 
1485:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o da opera" + CHR(231) + CHR(227) + "o " + ;
1486:                         loc_cDopes + " do departamento " + loc_cCodigo + "?", ;
1487:                         "Confirmar Exclus" + CHR(227) + "o")
1488:                     IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cIdChaves)
1489:                         IF THIS.this_oBusinessObject.Excluir()
1490:                             MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!", "Confirmar")
1491:                             THIS.CarregarLista()
1492:                         ENDIF
1493:                     ENDIF
1494:                 ENDIF
1495:             ENDIF
1496:         CATCH TO loc_oErro

*-- Linhas 1502 a 1520:
1502:     * BtnSalvarClick - Grava 1 linha de SigCdSOp por operacao da grade
1503:     * (cursor_4c_GradeOperacoes), compartilhando codigo do departamento e os
1504:     * campos de servico/pagamento/opcoes da Page2. Linha ja existente
1505:     * (mesmo codigos+dopes) grava como UPDATE, senao INSERT.
1506:     *===========================================================================
1507:     PROCEDURE BtnSalvarClick()
1508:         LOCAL loc_lResultado, loc_oPg2, loc_oBO, loc_cCodigo, loc_nRegistrosGravados, loc_cIdChavesLinha
1509:         loc_lResultado = .F.
1510:         loc_nRegistrosGravados = 0
1511: 
1512:         loc_oPg2    = THIS.pgf_4c_Paginas.Page2
1513:         loc_cCodigo = ALLTRIM(loc_oPg2.txt_4c_CodDp.Value)
1514: 
1515:         IF EMPTY(loc_cCodigo)
1516:             MsgAviso("Informe o departamento.", "Aten" + CHR(231) + CHR(227) + "o")
1517:             RETURN .F.
1518:         ENDIF
1519: 
1520:         IF !USED("cursor_4c_GradeOperacoes") OR RECCOUNT("cursor_4c_GradeOperacoes") = 0

*-- Linhas 1526 a 1544:
1526:         TRY
1527:             loc_oBO = THIS.this_oBusinessObject
1528: 
1529:             SELECT cursor_4c_GradeOperacoes
1530:             SCAN FOR !EMPTY(dopes)
1531:                 loc_cIdChavesLinha = THIS.ObterIdChavesExistente(loc_cCodigo, ALLTRIM(dopes))
1532: 
1533:                 IF EMPTY(loc_cIdChavesLinha)
1534:                     loc_oBO.NovoRegistro()
1535:                 ELSE
1536:                     loc_oBO.EditarRegistro()
1537:                     loc_oBO.this_cIdChaves = loc_cIdChavesLinha
1538:                 ENDIF
1539: 
1540:                 *-- Campos COMPARTILHADOS por todas as linhas (Departamento,
1541:                 *-- Servico/ISS/Cond.Pagto/Valor, opcoes de Baixa/Pagamento)
1542:                 THIS.FormParaBO()
1543: 
1544:                 *-- Campos POR LINHA da grade (variam a cada operacao)

*-- Linhas 1550 a 1568:
1550:                     loc_nRegistrosGravados = loc_nRegistrosGravados + 1
1551:                 ENDIF
1552: 
1553:                 SELECT cursor_4c_GradeOperacoes
1554:             ENDSCAN
1555: 
1556:             IF loc_nRegistrosGravados > 0
1557:                 MsgInfo("Registro salvo com sucesso!", "Confirmar")
1558:                 THIS.this_cModoAtual = "LISTA"
1559:                 THIS.AlternarPagina(1)
1560:                 loc_lResultado = .T.
1561:             ENDIF
1562:         CATCH TO loc_oErro
1563:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnSalvarClick")
1564:         ENDTRY
1565: 
1566:         RETURN loc_lResultado
1567:     ENDPROC
1568: 

*-- Linhas 1594 a 1616:
1594:                 loc_oBusca.Show()
1595: 
1596:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDpt")
1597:                     SELECT cursor_4c_BuscaDpt
1598:                     loc_cFiltro = ALLTRIM(cursor_4c_BuscaDpt.Codigos)
1599:                     loc_oGrid   = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1600:                     IF USED("cursor_4c_Dados")
1601:                         SELECT cursor_4c_Dados
1602:                         LOCATE FOR ALLTRIM(codigos) = loc_cFiltro
1603:                         loc_oGrid.Refresh()
1604:                     ENDIF
1605:                 ENDIF
1606: 
1607:                 loc_oBusca.Release()
1608:             ENDIF
1609: 
1610:             IF USED("cursor_4c_BuscaDpt")
1611:                 USE IN cursor_4c_BuscaDpt
1612:             ENDIF
1613:         CATCH TO loc_oErro
1614:             IF VARTYPE(loc_oBusca) = "O"
1615:                 loc_oBusca.Release()
1616:             ENDIF

*-- Linhas 1634 a 1654:
1634:     * chama este metodo direto de fora da classe (regra #3).
1635:     *===========================================================================
1636:     PROCEDURE AjustarBotoesPorModo()
1637:         LOCAL loc_oBotoes, loc_lTemSelecao
1638:         loc_oBotoes     = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
1639:         loc_lTemSelecao = USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
1640: 
1641:         TRY
1642:             WITH loc_oBotoes
1643:                 .cmd_4c_Incluir.Enabled    = .T.
1644:                 .cmd_4c_Visualizar.Enabled = loc_lTemSelecao
1645:                 .cmd_4c_Alterar.Enabled    = loc_lTemSelecao
1646:                 .cmd_4c_Excluir.Enabled    = loc_lTemSelecao
1647:                 .cmd_4c_Buscar.Enabled     = .T.
1648:             ENDWITH
1649:         CATCH TO loc_oErro
1650:             MsgErro(loc_oErro.Message, "FormSigAtAop.AjustarBotoesPorModo")
1651:         ENDTRY
1652:     ENDPROC
1653: 
1654:     *===========================================================================

*-- Linhas 1705 a 1726:
1705: 
1706:             IF !USED("cursor_4c_GradeOperacoes")
1707:                 SET NULL ON
1708:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
1709:                 SET NULL OFF
1710:             ELSE
1711:                 SELECT cursor_4c_GradeOperacoes
1712:                 ZAP
1713:             ENDIF
1714: 
1715:             loc_oPg2.grd_4c_Dados.Refresh()
1716:         CATCH TO loc_oErro
1717:             MsgErro(loc_oErro.Message, "FormSigAtAop.LimparCampos")
1718:         ENDTRY
1719:     ENDPROC
1720: 
1721:     *===========================================================================
1722:     * FormParaBO - Transfere Form -> BO os campos COMPARTILHADOS por todas as
1723:     * linhas da grade (Departamento + Servico/ISS/Cond.Pagto/Valor + opcoes de
1724:     * Baixa/Pagamento). Chamado 1x por BtnSalvarClick ANTES do SCAN da grade;
1725:     * os campos POR LINHA (this_cDopes/this_nGerOpers/this_nGerOpServs) sao
1726:     * atribuidos dentro do loop, pois variam a cada operacao da grade.

*-- Linhas 1787 a 1806:
1787:                     USE IN cursor_4c_DescDpt
1788:                 ENDIF
1789: 
1790:                 loc_cSQL = "SELECT descricaos FROM SigCdDpt WHERE codigos = " + EscaparSQL(par_cCodigo)
1791:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescDpt")
1792: 
1793:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescDpt") AND RECCOUNT("cursor_4c_DescDpt") > 0
1794:                     loc_cDescricao = ALLTRIM(cursor_4c_DescDpt.descricaos)
1795:                 ENDIF
1796: 
1797:                 IF USED("cursor_4c_DescDpt")
1798:                     USE IN cursor_4c_DescDpt
1799:                 ENDIF
1800:             ENDIF
1801:         CATCH TO loException
1802:             MsgErro("Erro em FormSigAtAop.ObterDescricaoDepartamento: " + loException.Message, "Erro")
1803:         ENDTRY
1804: 
1805:         RETURN loc_cDescricao
1806:     ENDPROC

*-- Linhas 1844 a 1931:
1844:         TRY
1845:             IF !USED("cursor_4c_GradeOperacoes")
1846:                 SET NULL ON
1847:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
1848:                 SET NULL OFF
1849:             ENDIF
1850: 
1851:             SELECT cursor_4c_GradeOperacoes
1852:             ZAP
1853: 
1854:             IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0 AND !EMPTY(par_cCodigo)
1855:                 IF USED("cursor_4c_GradeOperacoesTemp")
1856:                     USE IN cursor_4c_GradeOperacoesTemp
1857:                 ENDIF
1858: 
1859:                 loc_cSQL = "SELECT dopes, geropers, geropservs FROM SigCdSOp" + ;
1860:                     " WHERE codigos = " + EscaparSQL(par_cCodigo) + " ORDER BY dopes"
1861: 
1862:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_GradeOperacoesTemp")
1863: 
1864:                 IF loc_nResultado >= 0 AND USED("cursor_4c_GradeOperacoesTemp")
1865:                     SELECT cursor_4c_GradeOperacoes
1866:                     APPEND FROM DBF("cursor_4c_GradeOperacoesTemp")
1867:                     USE IN cursor_4c_GradeOperacoesTemp
1868:                 ENDIF
1869:             ENDIF
1870: 
1871:             GO TOP IN cursor_4c_GradeOperacoes
1872: 
1873:             IF PEMSTATUS(THIS.pgf_4c_Paginas.Page2, "grd_4c_Dados", 5)
1874:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
1875:             ENDIF
1876:         CATCH TO loException
1877:             MostrarErro("Erro ao carregar grade de opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
1878:                 loException.Message, "FormSigAtAop.CarregarGradeOperacoesPorDepartamento")
1879:         ENDTRY
1880:     ENDPROC
1881: 
1882:     *===========================================================================
1883:     * ObterCidChavesSelecionado - Le cidchaves do registro corrente da Lista
1884:     *===========================================================================
1885:     PROTECTED PROCEDURE ObterCidChavesSelecionado()
1886:         LOCAL loc_cIdChaves
1887:         loc_cIdChaves = ""
1888: 
1889:         IF USED("cursor_4c_Dados")
1890:             SELECT cursor_4c_Dados
1891:             IF RECCOUNT() > 0 AND !EOF()
1892:                 loc_cIdChaves = ALLTRIM(cidchaves)
1893:             ENDIF
1894:         ENDIF
1895: 
1896:         RETURN loc_cIdChaves
1897:     ENDPROC
1898: 
1899:     *===========================================================================
1900:     * ObterIdChavesExistente - Verifica se ja existe SigCdSOp para o par
1901:     * codigos+dopes informado (usado por BtnSalvarClick p/ decidir INSERT x UPDATE)
1902:     *===========================================================================
1903:     PROTECTED PROCEDURE ObterIdChavesExistente(par_cCodigo, par_cDopes)
1904:         LOCAL loc_cSQL, loc_nResultado, loc_cIdChaves
1905:         loc_cIdChaves = ""
1906: 
1907:         TRY
1908:             IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
1909:                 IF USED("cursor_4c_VerificaExistente")
1910:                     USE IN cursor_4c_VerificaExistente
1911:                 ENDIF
1912: 
1913:                 loc_cSQL = "SELECT cidchaves FROM SigCdSOp WHERE codigos = " + EscaparSQL(par_cCodigo) + ;
1914:                     " AND dopes = " + EscaparSQL(par_cDopes)
1915: 
1916:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_VerificaExistente")
1917: 
1918:                 IF loc_nResultado >= 0 AND USED("cursor_4c_VerificaExistente") AND RECCOUNT("cursor_4c_VerificaExistente") > 0
1919:                     loc_cIdChaves = ALLTRIM(cursor_4c_VerificaExistente.cidchaves)
1920:                 ENDIF
1921: 
1922:                 IF USED("cursor_4c_VerificaExistente")
1923:                     USE IN cursor_4c_VerificaExistente
1924:                 ENDIF
1925:             ENDIF
1926:         CATCH TO loException
1927:             MsgErro("Erro em FormSigAtAop.ObterIdChavesExistente: " + loException.Message, "Erro")
1928:         ENDTRY
1929: 
1930:         RETURN loc_cIdChaves
1931:     ENDPROC

*-- Linhas 1979 a 1999:
1979:     PROCEDURE Destroy()
1980:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1981:             THIS.this_oBusinessObject = .NULL.
1982:         ENDIF
1983: 
1984:         IF USED("cursor_4c_Dados")
1985:             USE IN cursor_4c_Dados
1986:         ENDIF
1987: 
1988:         IF USED("cursor_4c_GradeOperacoes")
1989:             USE IN cursor_4c_GradeOperacoes
1990:         ENDIF
1991: 
1992:         IF USED("cursor_4c_Servicos")
1993:             USE IN cursor_4c_Servicos
1994:         ENDIF
1995: 
1996:         DODEFAULT()
1997:     ENDPROC
1998: 
1999: ENDDEFINE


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

