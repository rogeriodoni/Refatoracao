# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (5)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CCATS, GRUPOS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CODS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CCATS, GRUPOS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CODIGOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CCATS, GRUPOS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ICLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CCATS, GRUPOS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CMOES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CCATS, GRUPOS, CONTAS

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
  ControlSource = "crSigCdSvc.grufins"
  ControlSource = "crSigCdSvc.Mats"
  ControlSource = "crSigCdSvc.Ccats"
  ControlSource = "crSigCdSvc.Cpros"
  ControlSource = "crSigCdSvc.Grupos"
  ControlSource = "crSigCdSvc.Contas"
  ControlSource = "crSigCdSvc.Cmoeds"
  ControlSource = "crSigCdSvc.Coefs"
  ControlSource = "crSigCdSvc.bases"
  ControlSource = "crSigCdSvc.Coefretrs"
Select crSigCdSvc
lcQrySer = [Select * From SigCdSvc ]
		Select crSigCdSvc
Select crSigCdSvc
		lcQuery = [Select ccats,grupos,contas ] + ;
			    [From SigCdSvc] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'TmpPesqSer') < 1)
		Select TmpPesqSer
Select crSigCdSvc
		select crSigCdSvc
	select crSigCdSvc
	lcQuery = [Select * From SigCdSvc Where Grupos = ']+lcGrpOrg+[' And Contas = ']+lcCntOrg+[']
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crTmpSer') < 1)
	Select CrTmpSer
		Select CrSigCdSvc
		Select CrTmpSer
			Select CrSigCdSvc
		If Not ThisForm.Podatamgr.Update('CrSigCdSvc')
select crSigCdSvc
select crSigCdSvc
		select crSigCdSvc
	select crSigCdSvc
select crSigCdSvc
select crSigCdSvc
		select crSigCdSvc
	select crSigCdSvc

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigIdIsc.prg) - TRECHOS RELEVANTES PARA PASS SQL (2259 linhas total):

*-- Linhas 370 a 388:
370:             .HighlightBackColor = RGB(255, 255, 255)
371:             .HighlightForeColor = RGB(15, 41, 104)
372:             .HighlightStyle     = 2
373:             .DeleteMark         = .F.
374:             .RecordMark         = .F.
375:             .RowHeight          = 16
376:             .ScrollBars         = 2
377:             .GridLines          = 3
378:             .Visible            = .T.
379:         ENDWITH
380:         BINDEVENT(loc_oPg1.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
381: 
382:         THIS.TornarControlesVisiveis(loc_oPg1)
383:     ENDPROC
384: 
385:     *===========================================================================
386:     * ConfigurarPaginaDados - Page2: cabecalho + container de botoes de acao (vazio)
387:     * Campos e botoes Confirmar/Cancelar sao adicionados em fases posteriores
388:     *===========================================================================

*-- Linhas 1114 a 1137:
1114:                 loc_oGrid.ColumnCount  = 6
1115:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1116: 
1117:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.ccats"
1118:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.grupos"
1119:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.contas"
1120:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.coefs"
1121:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.cmoeds"
1122:                 loc_oGrid.Column6.ControlSource = "cursor_4c_Dados.bases"
1123: 
1124:                 loc_oGrid.Column1.Width = 52
1125:                 loc_oGrid.Column2.Width = 80
1126:                 loc_oGrid.Column3.Width = 80
1127:                 loc_oGrid.Column4.Width = 80
1128:                 loc_oGrid.Column5.Width = 30
1129:                 loc_oGrid.Column6.Width = 30
1130: 
1131:                 *-- Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
1132:                 loc_oGrid.Column1.Header1.Caption = "Categoria"
1133:                 loc_oGrid.Column2.Header1.Caption = "Grupo"
1134:                 loc_oGrid.Column3.Header1.Caption = "Conta"
1135:                 loc_oGrid.Column4.Header1.Caption = "Valor"
1136:                 loc_oGrid.Column5.Header1.Caption = "Moeda"
1137:                 loc_oGrid.Column6.Header1.Caption = "Base"

*-- Linhas 1228 a 1246:
1228:         loc_cCidchaves = ""
1229: 
1230:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1231:             SELECT cursor_4c_Dados
1232:             loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
1233:         ENDIF
1234: 
1235:         IF EMPTY(loc_cCidchaves)
1236:             MsgAviso("Selecione um registro para visualizar.")
1237:         ELSE
1238:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
1239:                 THIS.this_cModoAtual = "VISUALIZAR"
1240:                 THIS.BOParaForm()
1241:                 THIS.HabilitarCampos(.F.)
1242:                 THIS.AjustarBotoesPorModo()
1243:                 THIS.AlternarPagina(2)
1244:                 THIS.AtivarFichaDados()
1245:             ENDIF
1246:         ENDIF

*-- Linhas 1255 a 1273:
1255:         loc_cCidchaves = ""
1256: 
1257:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1258:             SELECT cursor_4c_Dados
1259:             loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
1260:         ENDIF
1261: 
1262:         IF EMPTY(loc_cCidchaves)
1263:             MsgAviso("Selecione um registro para alterar.")
1264:         ELSE
1265:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
1266:                 THIS.this_oBusinessObject.EditarRegistro()
1267:                 THIS.this_cModoAtual = "ALTERAR"
1268:                 THIS.BOParaForm()
1269:                 THIS.HabilitarCampos(.T.)
1270:                 THIS.AjustarBotoesPorModo()
1271:                 THIS.AlternarPagina(2)
1272:                 THIS.AtivarFichaDados()
1273:             ENDIF

*-- Linhas 1283 a 1301:
1283:         loc_cCidchaves = ""
1284: 
1285:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1286:             SELECT cursor_4c_Dados
1287:             loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
1288:         ENDIF
1289: 
1290:         IF EMPTY(loc_cCidchaves)
1291:             MsgAviso("Selecione um registro para excluir.")
1292:         ELSE
1293:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
1294:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do " + CHR(237) + ;
1295:                     "ndice selecionado?", "Confirmar Exclus" + CHR(227) + "o")
1296:                     IF THIS.this_oBusinessObject.Excluir()
1297:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
1298:                         THIS.CarregarLista()
1299:                     ENDIF
1300:                 ENDIF
1301:             ENDIF

*-- Linhas 1389 a 1426:
1389:     * ExecutarBuscaExemplo - Transcricao literal de msv_procurar (legado)
1390:     * Legado:
1391:     *   Chave = Get_Ccats.Value + Get_Grupos.Value + Get_Contas.Value
1392:     *   Select crSigCdSvc
1393:     *   Index On ccats+grupos+contas tag CcGruCon
1394:     *   Set Order To CcGruCon
1395:     *   Seek Chave
1396:     * Chamado pelo Confirmar de Page2 quando this_cModoAtual = "BUSCAR".
1397:     *===========================================================================
1398:     PROTECTED PROCEDURE ExecutarBuscaExemplo()
1399:         LOCAL loc_cChave, loc_oPagina
1400: 
1401:         TRY
1402:             *-- Chave POSICIONAL (regra #42): ccats char(6) + grupos char(10) +
1403:             *-- contas char(10) - PADR, nunca ALLTRIM nas partes, para casar com
1404:             *-- a concatenacao de colunas fixas do cursor no LOCATE abaixo
1405:             loc_oPagina = THIS.pgf_4c_Paginas.Page2
1406:             loc_cChave  = PADR(loc_oPagina.txt_4c_Categoria.Value, 6) + ;
1407:                           PADR(loc_oPagina.txt_4c_Grupo.Value, 10) + ;
1408:                           PADR(loc_oPagina.txt_4c_Conta.Value, 10)
1409: 
1410:             IF !EMPTY(loc_cChave) AND USED("cursor_4c_Dados")
1411:                 SELECT cursor_4c_Dados
1412:                 LOCATE FOR ccats + grupos + contas = loc_cChave
1413:                 IF FOUND()
1414:                     THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
1415:                 ENDIF
1416:             ENDIF
1417: 
1418:         CATCH TO loException
1419:             MostrarErro("Erro ao executar busca:" + CHR(13) + loException.Message, ;
1420:                 "FormSigIdIsc.ExecutarBuscaExemplo")
1421:         ENDTRY
1422:     ENDPROC
1423: 
1424:     *===========================================================================
1425:     * BtnEncerrarClick - Fecha o formulario
1426:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)

*-- Linhas 1492 a 1580:
1492:         TRY
1493:             *-- Categoria (SigCdCat.cods/descs)
1494:             IF !EMPTY(ALLTRIM(loc_oPg2.txt_4c_Categoria.Value))
1495:                 loc_cSQL = "SELECT descs FROM SigCdCat WHERE cods = " + ;
1496:                     EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Categoria.Value))
1497:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescCat")
1498:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescCat") AND RECCOUNT("cursor_4c_DescCat") > 0
1499:                     loc_oPg2.txt_4c_DescCategoria.Value = ALLTRIM(cursor_4c_DescCat.descs)
1500:                 ELSE
1501:                     loc_oPg2.txt_4c_DescCategoria.Value = ""
1502:                 ENDIF
1503:                 IF USED("cursor_4c_DescCat")
1504:                     USE IN cursor_4c_DescCat
1505:                 ENDIF
1506:             ELSE
1507:                 loc_oPg2.txt_4c_DescCategoria.Value = ""
1508:             ENDIF
1509: 
1510:             *-- Grupo (SigCdGcr.Codigos/Descrs)
1511:             IF !EMPTY(ALLTRIM(loc_oPg2.txt_4c_Grupo.Value))
1512:                 loc_cSQL = "SELECT Descrs FROM SigCdGcr WHERE Codigos = " + ;
1513:                     EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Grupo.Value))
1514:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescGru")
1515:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescGru") AND RECCOUNT("cursor_4c_DescGru") > 0
1516:                     loc_oPg2.txt_4c_DescGrupo.Value = ALLTRIM(cursor_4c_DescGru.Descrs)
1517:                 ELSE
1518:                     loc_oPg2.txt_4c_DescGrupo.Value = ""
1519:                 ENDIF
1520:                 IF USED("cursor_4c_DescGru")
1521:                     USE IN cursor_4c_DescGru
1522:                 ENDIF
1523:             ELSE
1524:                 loc_oPg2.txt_4c_DescGrupo.Value = ""
1525:             ENDIF
1526: 
1527:             *-- Grupo Financeiro (SigCdGcr.Codigos/Descrs)
1528:             IF !EMPTY(ALLTRIM(loc_oPg2.txt_4c_GrupoFinanceiro.Value))
1529:                 loc_cSQL = "SELECT Descrs FROM SigCdGcr WHERE Codigos = " + ;
1530:                     EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_GrupoFinanceiro.Value))
1531:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescGruFin")
1532:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescGruFin") AND RECCOUNT("cursor_4c_DescGruFin") > 0
1533:                     loc_oPg2.txt_4c_DescGrupoFinanceiro.Value = ALLTRIM(cursor_4c_DescGruFin.Descrs)
1534:                 ELSE
1535:                     loc_oPg2.txt_4c_DescGrupoFinanceiro.Value = ""
1536:                 ENDIF
1537:                 IF USED("cursor_4c_DescGruFin")
1538:                     USE IN cursor_4c_DescGruFin
1539:                 ENDIF
1540:             ELSE
1541:                 loc_oPg2.txt_4c_DescGrupoFinanceiro.Value = ""
1542:             ENDIF
1543: 
1544:             *-- Conta (SigCdCli.iclis/rclis)
1545:             IF !EMPTY(ALLTRIM(loc_oPg2.txt_4c_Conta.Value))
1546:                 loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + ;
1547:                     EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Conta.Value))
1548:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescCon")
1549:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescCon") AND RECCOUNT("cursor_4c_DescCon") > 0
1550:                     loc_oPg2.txt_4c_DescConta.Value = ALLTRIM(cursor_4c_DescCon.rclis)
1551:                 ELSE
1552:                     loc_oPg2.txt_4c_DescConta.Value = ""
1553:                 ENDIF
1554:                 IF USED("cursor_4c_DescCon")
1555:                     USE IN cursor_4c_DescCon
1556:                 ENDIF
1557:             ELSE
1558:                 loc_oPg2.txt_4c_DescConta.Value = ""
1559:             ENDIF
1560: 
1561:             *-- Moeda (SigCdMoe.cmoes/dmoes)
1562:             IF !EMPTY(ALLTRIM(loc_oPg2.txt_4c_Moeda.Value))
1563:                 loc_cSQL = "SELECT dmoes FROM SigCdMoe WHERE cmoes = " + ;
1564:                     EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Moeda.Value))
1565:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescMoe")
1566:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescMoe") AND RECCOUNT("cursor_4c_DescMoe") > 0
1567:                     loc_oPg2.txt_4c_DescMoeda.Value = ALLTRIM(cursor_4c_DescMoe.dmoes)
1568:                 ELSE
1569:                     loc_oPg2.txt_4c_DescMoeda.Value = ""
1570:                 ENDIF
1571:                 IF USED("cursor_4c_DescMoe")
1572:                     USE IN cursor_4c_DescMoe
1573:                 ENDIF
1574:             ELSE
1575:                 loc_oPg2.txt_4c_DescMoeda.Value = ""
1576:             ENDIF
1577: 
1578:         CATCH TO loc_oErro
1579:             MsgErro(loc_oErro.Message, "FormSigIdIsc.AtualizarDescricoes")
1580:         ENDTRY

*-- Linhas 1717 a 1740:
1717:         loc_oPg2    = THIS.pgf_4c_Paginas.Page2
1718: 
1719:         TRY
1720:             loc_cSQL = "SELECT ccats FROM SigCdSvc WHERE ccats = " + ;
1721:                 EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Categoria.Value)) + ;
1722:                 " AND grupos = " + EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Grupo.Value)) + ;
1723:                 " AND contas = " + EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Conta.Value))
1724: 
1725:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Duplicado")
1726:             IF loc_nResultado >= 0 AND USED("cursor_4c_Duplicado")
1727:                 loc_lExiste = (RECCOUNT("cursor_4c_Duplicado") > 0)
1728:             ENDIF
1729:             IF USED("cursor_4c_Duplicado")
1730:                 USE IN cursor_4c_Duplicado
1731:             ENDIF
1732:         CATCH TO loc_oErro
1733:             MsgErro(loc_oErro.Message, "FormSigIdIsc.ExisteCategoriaGrupoConta")
1734:         ENDTRY
1735: 
1736:         RETURN loc_lExiste
1737:     ENDPROC
1738: 
1739:     *===========================================================================
1740:     * BtnSalvarClick - Confirmar: salva o registro OU executa a busca por


### BO (C:\4c\projeto\app\classes\SigIdIscBO.prg):
*============================================================================
* SigIdIscBO.prg - Business Object para Indice de Diluicao - Servicos
*
* Tabela: SigCdSvc
* PK: cidchaves (char 20, gerada por fUniqueIds)
* Indice de busca (legado): ccats + grupos + contas (tag CcGruCon)
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*============================================================================

DEFINE CLASS SigIdIscBO AS BusinessBase

    *==========================================================================
    * Propriedades da entidade SigCdSvc (campos do banco)
    *==========================================================================
    this_cChaveUnica               = ""    && cidchaves char(20) - PK gerada por fUniqueIds
    this_cCategoria                = ""    && ccats     char(6)  - Categoria (FK SigCdCat.Cods)
    this_cGrupo                    = ""    && grupos    char(10) - Grupo (FK SigCdGcr.Codigos)
    this_cConta                    = ""    && contas    char(10) - Conta (FK SigCdCli.Iclis)
    this_nCoeficiente              = 0     && coefs     numeric(7,4) - Coeficiente
    this_cMoeda                    = ""    && cmoeds    char(3)  - Moeda (FK SigCdMoe.CMoes)
    this_cBase                     = ""    && bases     char(1)  - Base de calculo (P,Q,V)
    this_cGrupoFinanceiro          = ""    && grufins   char(10) - Grupo Financeiro (FK SigCdGcr.Codigos)
    this_nCoeficienteRetrabalho    = 0     && coefretrs numeric(7,4) - Coeficiente de Retrabalho
    this_cProduto                  = ""    && cpros     char(14) - Produto (FK SigCdPro.CPros)
    this_cMaterial                 = ""    && mats      char(14) - Material Principal (FK SigCdPro.CPros)

    *==========================================================================
    * Init - Configura tabela e campo chave do BusinessBase
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSvc"
            THIS.this_cCampoChave = "cidchaves"
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cChaveUnica)
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Mapeia campos do cursor crSigCdSvc para as propriedades
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cChaveUnica            = NVL(cidchaves, "")
            THIS.this_cCategoria             = NVL(ccats, "")
            THIS.this_cGrupo                 = NVL(grupos, "")
            THIS.this_cConta                 = NVL(contas, "")
            THIS.this_nCoeficiente           = NVL(coefs, 0)
            THIS.this_cMoeda                 = NVL(cmoeds, "")
            THIS.this_cBase                  = NVL(bases, "")
            THIS.this_cGrupoFinanceiro       = NVL(grufins, "")
            THIS.this_nCoeficienteRetrabalho = NVL(coefretrs, 0)
            THIS.this_cProduto               = NVL(cpros, "")
            THIS.this_cMaterial              = NVL(mats, "")
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * Inserir - INSERT em SigCdSvc. Gera cidchaves via fUniqueIds()
    *==========================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cChaveUnica = fUniqueIds()

            loc_cSQL = "INSERT INTO SigCdSvc" + ;
                " (cidchaves, ccats, grupos, contas, coefs, cmoeds," + ;
                " bases, grufins, coefretrs, cpros, mats)" + ;
                " VALUES (" + ;
                EscaparSQL(THIS.this_cChaveUnica)                   + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCategoria))           + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupo))               + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cConta))               + ", " + ;
                FormatarNumeroSQL(THIS.this_nCoeficiente, 4)        + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cMoeda))               + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cBase))                + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupoFinanceiro))     + ", " + ;
                FormatarNumeroSQL(THIS.this_nCoeficienteRetrabalho, 4) + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cProduto))             + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cMaterial))            + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Atualizar - UPDATE em SigCdSvc pela chave primaria (cidchaves)
    *==========================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigCdSvc SET" + ;
                " ccats = "     + EscaparSQL(ALLTRIM(THIS.this_cCategoria))       + "," + ;
                " grupos = "    + EscaparSQL(ALLTRIM(THIS.this_cGrupo))           + "," + ;
                " contas = "    + EscaparSQL(ALLTRIM(THIS.this_cConta))          + "," + ;
                " coefs = "     + FormatarNumeroSQL(THIS.this_nCoeficiente, 4)    + "," + ;
                " cmoeds = "    + EscaparSQL(ALLTRIM(THIS.this_cMoeda))           + "," + ;
                " bases = "     + EscaparSQL(ALLTRIM(THIS.this_cBase))           + "," + ;
                " grufins = "   + EscaparSQL(ALLTRIM(THIS.this_cGrupoFinanceiro)) + "," + ;
                " coefretrs = " + FormatarNumeroSQL(THIS.this_nCoeficienteRetrabalho, 4) + "," + ;
                " cpros = "     + EscaparSQL(ALLTRIM(THIS.this_cProduto))         + "," + ;
                " mats = "      + EscaparSQL(ALLTRIM(THIS.this_cMaterial)) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cChaveUnica))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Buscar - Lista registros no cursor_4c_Dados (grid da Lista)
    * SELECT * (fiel ao legado: lcQrySer = [Select * From SigCdSvc])
    *==========================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, ccats, grupos, contas, coefs, cmoeds," + ;
                " bases, grufins, coefretrs, cpros, mats FROM SigCdSvc"

            IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY ccats, grupos, contas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar " + CHR(237) + "ndices de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar " + CHR(237) + "ndices de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarPorCodigo - Carrega um registro pela chave primaria (cidchaves)
    *==========================================================================
    PROCEDURE CarregarPorCodigo(par_cCidchaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, ccats, grupos, contas, coefs, cmoeds," + ;
                " bases, grufins, coefretrs, cpros, mats" + ;
                " FROM SigCdSvc" + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(par_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
                loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                THIS.this_lNovoRegistro = .F.
            ENDIF

            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ExecutarExclusao - DELETE em SigCdSvc pela chave primaria (cidchaves)
    *==========================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSvc WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cChaveUnica))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao excluir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

