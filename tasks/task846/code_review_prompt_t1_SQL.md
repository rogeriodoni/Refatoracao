# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (4)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: GRUPOS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CODIGOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: GRUPOS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ICLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: GRUPOS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CMOES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: GRUPOS, CONTAS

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
  ControlSource = "crSigCdSpl.grufins"
  ControlSource = "crSigCdSpl.Grupos"
  ControlSource = "crSigCdSpl.Contas"
  ControlSource = "crSigCdSpl.Cmoeds"
  ControlSource = "crSigCdSpl.Coefs"
  ControlSource = "crSigCdSpl.Coefretrs"
lcQrySer = [Select * From SigCdSpl ]
		Select crSigCdSpl
Select crSigCdSpl
Select crSigCdSpl
		lcQuery = [Select grupos,contas ] + ;
			    [From SigCdSpl ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'TmpPesqSer') < 1)
		Select TmpPesqSer
Select crSigCdSpl
select crSigCdSpl
select crSigCdSpl
select crSigCdSpl
		select crSigCdSpl
	select crSigCdSpl
select crSigCdSpl
		select crSigCdSpl
	select crSigCdSpl

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigIdIsp.prg) - TRECHOS RELEVANTES PARA PASS SQL (1794 linhas total):

*-- Linhas 365 a 425:
365:             .HighlightBackColor = RGB(255, 255, 255)
366:             .HighlightForeColor = RGB(15, 41, 104)
367:             .HighlightStyle     = 2
368:             .DeleteMark         = .F.
369:             .RecordMark         = .F.
370:             .RowHeight          = 16
371:             .ScrollBars         = 2
372:             .GridLines          = 3
373:             .Visible            = .T.
374:         ENDWITH
375:         BINDEVENT(loc_oPg1.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
376: 
377:         THIS.TornarControlesVisiveis(loc_oPg1)
378:     ENDPROC
379: 
380:     *--------------------------------------------------------------------------
381:     * CarregarLista - Carrega dados no grid da Page1
382:     * Legado: pColuna('grupos','','','Grupo',80,.t.) / ('contas',...,'Conta',80,.t.) /
383:     *   ('GruFins',...,'Grupo Fin',80) / ('cmoeDs',...,'Moe',30) /
384:     *   ('Coefs',...,'Coef.',70) / ('CoefretRs',...,'Coef.Retrab.',70)
385:     * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
386:     *--------------------------------------------------------------------------
387:     PROCEDURE CarregarLista()
388:         LOCAL loc_lResultado, loc_oGrid
389:         loc_lResultado = .F.
390: 
391:         TRY
392:             IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
393:                 loc_lResultado = .T.
394:             ELSE
395:                 IF !THIS.this_oBusinessObject.Buscar("")
396:                     loc_lResultado = .F.
397:                 ELSE
398:                     loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
399: 
400:                     *-- RecordSource ANTES de ControlSource (FORA do WITH, Problema 36)
401:                     loc_oGrid.ColumnCount  = 6
402:                     loc_oGrid.RecordSource = "cursor_4c_Dados"
403: 
404:                     *-- ControlSource APOS RecordSource (auto-bind seria sobrescrito, Problema 48)
405:                     loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.grupos"
406:                     loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.contas"
407:                     loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.grufins"
408:                     loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.cmoeds"
409:                     loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.coefs"
410:                     loc_oGrid.Column6.ControlSource = "cursor_4c_Dados.coefretrs"
411: 
412:                     loc_oGrid.Column1.Width = 80
413:                     loc_oGrid.Column2.Width = 80
414:                     loc_oGrid.Column3.Width = 80
415:                     loc_oGrid.Column4.Width = 30
416:                     loc_oGrid.Column5.Width = 70
417:                     loc_oGrid.Column6.Width = 70
418: 
419:                     *-- Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
420:                     loc_oGrid.Column1.Header1.Caption = "Grupo"
421:                     loc_oGrid.Column2.Header1.Caption = "Conta"
422:                     loc_oGrid.Column3.Header1.Caption = "Grupo Fin"
423:                     loc_oGrid.Column4.Header1.Caption = "Moe"
424:                     loc_oGrid.Column5.Header1.Caption = "Coef."
425:                     loc_oGrid.Column6.Header1.Caption = "Coef.Retrab."

*-- Linhas 508 a 526:
508:         loc_cChave = ""
509: 
510:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
511:             SELECT cursor_4c_Dados
512:             loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
513:         ENDIF
514: 
515:         IF EMPTY(loc_cChave)
516:             MsgAviso("Selecione um registro para visualizar.")
517:         ELSE
518:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
519:                 THIS.this_cModoAtual = "VISUALIZAR"
520:                 THIS.BOParaForm()
521:                 THIS.HabilitarCampos(.F.)
522:                 THIS.AtualizarEstadoDescricoes()
523:                 THIS.AjustarBotoesPorModo()
524:                 THIS.AlternarPagina(2)
525:             ENDIF
526:         ENDIF

*-- Linhas 535 a 553:
535:         loc_cChave = ""
536: 
537:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
538:             SELECT cursor_4c_Dados
539:             loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
540:         ENDIF
541: 
542:         IF EMPTY(loc_cChave)
543:             MsgAviso("Selecione um registro para alterar.")
544:         ELSE
545:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
546:                 THIS.this_oBusinessObject.EditarRegistro()
547:                 THIS.this_cModoAtual = "ALTERAR"
548:                 THIS.BOParaForm()
549:                 THIS.HabilitarCampos(.T.)
550:                 THIS.AtualizarEstadoDescricoes()
551:                 THIS.AjustarBotoesPorModo()
552:                 THIS.AlternarPagina(2)
553:             ENDIF

*-- Linhas 565 a 583:
565:         loc_cConta = ""
566: 
567:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
568:             SELECT cursor_4c_Dados
569:             loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
570:             loc_cGrupo = ALLTRIM(cursor_4c_Dados.grupos)
571:             loc_cConta = ALLTRIM(cursor_4c_Dados.contas)
572:         ENDIF
573: 
574:         IF EMPTY(loc_cChave)
575:             MsgAviso("Selecione um registro para excluir.")
576:         ELSE
577:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
578:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do " + CHR(237) + ;
579:                         "ndice Grupo [" + loc_cGrupo + "] / Conta [" + loc_cConta + "]?", ;
580:                         "Confirmar Exclus" + CHR(227) + "o")
581:                     IF THIS.this_oBusinessObject.Excluir()
582:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
583:                         THIS.CarregarLista()

*-- Linhas 1392 a 1410:
1392:                 ENDIF
1393: 
1394:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaMoe")
1395:                     SELECT cursor_4c_BuscaMoe
1396:                     loc_oPg2.txt_4c_Cmoeds.Value   = ALLTRIM(cursor_4c_BuscaMoe.cmoes)
1397:                     loc_oPg2.txt_4c_Desc_Moe.Value = ALLTRIM(cursor_4c_BuscaMoe.dmoes)
1398:                 ELSE
1399:                     *-- Legado (Lastkey()=27): desistindo da selecao, limpa o par
1400:                     loc_oPg2.txt_4c_Cmoeds.Value   = ""
1401:                     loc_oPg2.txt_4c_Desc_Moe.Value = ""
1402:                 ENDIF
1403: 
1404:                 IF USED("cursor_4c_BuscaMoe")
1405:                     USE IN cursor_4c_BuscaMoe
1406:                 ENDIF
1407: 
1408:                 loc_oBusca.Release()
1409:             ENDIF
1410: 

*-- Linhas 1550 a 1621:
1550:             IF EMPTY(ALLTRIM(loc_oPg2.txt_4c_Grupo.Value))
1551:                 loc_oPg2.txt_4c_Desc_Gru.Value = ""
1552:             ELSE
1553:                 loc_cSQL = "SELECT descrs FROM SigCdGcr WHERE codigos = " + ;
1554:                     EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Grupo.Value))
1555:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Desc")
1556:                 IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Desc") > 0
1557:                     loc_oPg2.txt_4c_Desc_Gru.Value = ALLTRIM(cursor_4c_Desc.descrs)
1558:                 ELSE
1559:                     loc_oPg2.txt_4c_Desc_Gru.Value = ""
1560:                 ENDIF
1561:                 IF USED("cursor_4c_Desc")
1562:                     USE IN cursor_4c_Desc
1563:                 ENDIF
1564:             ENDIF
1565: 
1566:             *-- Grupo Financeiro (SigCdGcr.Codigos/Descrs)
1567:             IF EMPTY(ALLTRIM(loc_oPg2.txt_4c_Grufins.Value))
1568:                 loc_oPg2.txt_4c_Desc_GruFin.Value = ""
1569:             ELSE
1570:                 loc_cSQL = "SELECT descrs FROM SigCdGcr WHERE codigos = " + ;
1571:                     EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Grufins.Value))
1572:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Desc")
1573:                 IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Desc") > 0
1574:                     loc_oPg2.txt_4c_Desc_GruFin.Value = ALLTRIM(cursor_4c_Desc.descrs)
1575:                 ELSE
1576:                     loc_oPg2.txt_4c_Desc_GruFin.Value = ""
1577:                 ENDIF
1578:                 IF USED("cursor_4c_Desc")
1579:                     USE IN cursor_4c_Desc
1580:                 ENDIF
1581:             ENDIF
1582: 
1583:             *-- Conta (SigCdCli.Iclis/Rclis)
1584:             IF EMPTY(ALLTRIM(loc_oPg2.txt_4c_Contas.Value))
1585:                 loc_oPg2.txt_4c_Desc_Con.Value = ""
1586:             ELSE
1587:                 loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + ;
1588:                     EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Contas.Value))
1589:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Desc")
1590:                 IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Desc") > 0
1591:                     loc_oPg2.txt_4c_Desc_Con.Value = ALLTRIM(cursor_4c_Desc.rclis)
1592:                 ELSE
1593:                     loc_oPg2.txt_4c_Desc_Con.Value = ""
1594:                 ENDIF
1595:                 IF USED("cursor_4c_Desc")
1596:                     USE IN cursor_4c_Desc
1597:                 ENDIF
1598:             ENDIF
1599: 
1600:             *-- Moeda (SigCdMoe.CMoes/DMoes)
1601:             IF EMPTY(ALLTRIM(loc_oPg2.txt_4c_Cmoeds.Value))
1602:                 loc_oPg2.txt_4c_Desc_Moe.Value = ""
1603:             ELSE
1604:                 loc_cSQL = "SELECT dmoes FROM SigCdMoe WHERE cmoes = " + ;
1605:                     EscaparSQL(ALLTRIM(loc_oPg2.txt_4c_Cmoeds.Value))
1606:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Desc")
1607:                 IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Desc") > 0
1608:                     loc_oPg2.txt_4c_Desc_Moe.Value = ALLTRIM(cursor_4c_Desc.dmoes)
1609:                 ELSE
1610:                     loc_oPg2.txt_4c_Desc_Moe.Value = ""
1611:                 ENDIF
1612:                 IF USED("cursor_4c_Desc")
1613:                     USE IN cursor_4c_Desc
1614:                 ENDIF
1615:             ENDIF
1616:         CATCH TO loc_oErro
1617:             MsgErro(loc_oErro.Message, "FormSigIdIsp.CarregarDescricoes")
1618: 
1619:             IF USED("cursor_4c_Desc")
1620:                 USE IN cursor_4c_Desc
1621:             ENDIF

*-- Linhas 1725 a 1743:
1725:     ENDPROC
1726: 
1727:     *---------------------------------------------------------------------------
1728:     * ConfirmarGravacao - Grava o registro (INSERT ou UPDATE, decidido pelo
1729:     * BusinessBase). Validacoes (Grupo Financeiro obrigatorio, duplicidade de
1730:     * Grupo+Conta no INCLUIR) estao em SigIdIspBO.ValidarDados() - falha de
1731:     * gravacao nunca eh muda (regra #20), por isso nao ha ELSE aqui.
1732:     *---------------------------------------------------------------------------
1733:     PROCEDURE ConfirmarGravacao()
1734:         THIS.FormParaBO()
1735: 
1736:         IF THIS.this_oBusinessObject.Salvar()
1737:             MsgInfo("Registro salvo com sucesso!", "Confirmar")
1738:             THIS.AlternarPagina(1)
1739:         ENDIF
1740:     ENDPROC
1741: 
1742:     *---------------------------------------------------------------------------
1743:     * ExecutarBusca - Equivalente ao "msv_procurar" do legado: monta a chave

*-- Linhas 1755 a 1773:
1755: 
1756:         TRY
1757:             IF !EMPTY(loc_cChave) AND USED("cursor_4c_Dados")
1758:                 SELECT cursor_4c_Dados
1759:                 LOCATE FOR ALLTRIM(grupos) + ALLTRIM(contas) >= loc_cChave
1760:                 IF !FOUND()
1761:                     GO TOP IN cursor_4c_Dados
1762:                 ENDIF
1763:                 THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh
1764:             ENDIF
1765:         CATCH TO loc_oErro
1766:             MsgErro(loc_oErro.Message, "FormSigIdIsp.ExecutarBusca")
1767:         ENDTRY
1768:     ENDPROC
1769: 
1770:     *===========================================================================
1771:     * BtnCancelarClick - Cancela a edicao/busca e volta para a Lista
1772:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1773:     *===========================================================================


### BO (C:\4c\projeto\app\classes\SigIdIspBO.prg):
*============================================================================
* SigIdIspBO.prg - Business Object para Indice de Diluicao - Servicos Polidor
*
* Tabela: SigCdSpl
* PK: cidchaves (char 20, gerada por fUniqueIds)
* Indice de busca (legado): grupos + contas (tag CcGruCon)
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*============================================================================

DEFINE CLASS SigIdIspBO AS BusinessBase

    *==========================================================================
    * Propriedades da entidade SigCdSpl (campos do banco)
    *==========================================================================
    this_cChaveUnica               = ""    && cidchaves char(20) - PK gerada por fUniqueIds
    this_cGrupo                    = ""    && grupos    char(10) - Grupo (FK SigCdGcr.Codigos)
    this_cConta                    = ""    && contas    char(10) - Conta (FK SigCdCli.Iclis)
    this_cGrupoFinanceiro          = ""    && grufins   char(10) - Grupo Financeiro (FK SigCdGcr.Codigos)
    this_cMoeda                    = ""    && cmoeds    char(3)  - Moeda (FK SigCdMoe.CMoes)
    this_nCoeficiente              = 0     && coefs     numeric(7,4) - Coeficiente
    this_nCoeficienteRetrabalho    = 0     && coefretrs numeric(7,4) - Coeficiente de Retrabalho

    *==========================================================================
    * Init - Configura tabela e campo chave do BusinessBase
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSpl"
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
    * CarregarDoCursor - Mapeia campos do cursor crSigCdSpl para as propriedades
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cChaveUnica            = NVL(cidchaves, "")
            THIS.this_cGrupo                 = NVL(grupos, "")
            THIS.this_cConta                 = NVL(contas, "")
            THIS.this_cGrupoFinanceiro       = NVL(grufins, "")
            THIS.this_cMoeda                 = NVL(cmoeds, "")
            THIS.this_nCoeficiente           = NVL(coefs, 0)
            THIS.this_nCoeficienteRetrabalho = NVL(coefretrs, 0)
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * Inserir - INSERT em SigCdSpl. Gera cidchaves via fUniqueIds()
    *==========================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cChaveUnica = fUniqueIds()

            loc_cSQL = "INSERT INTO SigCdSpl" + ;
                " (cidchaves, grupos, contas, grufins, cmoeds, coefs, coefretrs)" + ;
                " VALUES (" + ;
                EscaparSQL(THIS.this_cChaveUnica)                      + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupo))                  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cConta))                  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupoFinanceiro))        + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cMoeda))                  + ", " + ;
                FormatarNumeroSQL(THIS.this_nCoeficiente, 4)           + ", " + ;
                FormatarNumeroSQL(THIS.this_nCoeficienteRetrabalho, 4) + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                    "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Atualizar - UPDATE em SigCdSpl pela chave primaria (cidchaves)
    *==========================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigCdSpl SET" + ;
                " grupos = "    + EscaparSQL(ALLTRIM(THIS.this_cGrupo))              + "," + ;
                " contas = "    + EscaparSQL(ALLTRIM(THIS.this_cConta))              + "," + ;
                " grufins = "   + EscaparSQL(ALLTRIM(THIS.this_cGrupoFinanceiro))    + "," + ;
                " cmoeds = "    + EscaparSQL(ALLTRIM(THIS.this_cMoeda))              + "," + ;
                " coefs = "     + FormatarNumeroSQL(THIS.this_nCoeficiente, 4)       + "," + ;
                " coefretrs = " + FormatarNumeroSQL(THIS.this_nCoeficienteRetrabalho, 4) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cChaveUnica))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                    "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Buscar - Lista registros no cursor_4c_Dados (grid da Lista)
    * Fiel ao legado (lcQrySer = [Select * From SigCdSpl]); ordenado pelo
    * indice de busca do legado (tag CcGruCon = grupos+contas)
    *==========================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, grupos, contas, grufins, cmoeds," + ;
                " coefs, coefretrs FROM SigCdSpl"

            IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY grupos, contas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar " + CHR(237) + "ndices de dilui" + CHR(231) + CHR(227) + ;
                    "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar " + CHR(237) + "ndices de dilui" + CHR(231) + CHR(227) + ;
                "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + loc_oErro.Message, "Erro")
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
            loc_cSQL = "SELECT cidchaves, grupos, contas, grufins, cmoeds," + ;
                " coefs, coefretrs" + ;
                " FROM SigCdSpl" + ;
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
            MsgErro("Erro ao carregar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ValidarDados - Validacoes transcritas de
    * Pagina.Dados.Grupo_Salva.Salva.Click (SIGIDISP.SCX):
    *   1) Grupo Financeiro obrigatorio (Grufins)
    *   2) Em INSERIR, nao pode existir outro registro com o mesmo
    *      Grupo+Conta (lcQuery "Select grupos,contas From SigCdSpl Where
    *      grupos=... and contas=...")
    *==========================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cSQL, loc_nResultado
        loc_lValido = .T.

        IF EMPTY(ALLTRIM(THIS.this_cGrupoFinanceiro))
            THIS.this_cMensagemErro = "Obrigat" + CHR(243) + "rio informar o Grupo Financeiro."
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND THIS.this_lNovoRegistro
            TRY
                loc_cSQL = "SELECT grupos, contas FROM SigCdSpl" + ;
                    " WHERE grupos = " + EscaparSQL(ALLTRIM(THIS.this_cGrupo)) + ;
                    " AND contas = "   + EscaparSQL(ALLTRIM(THIS.this_cConta))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Duplicata")

                IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Duplicata") > 0
                    THIS.this_cMensagemErro = "J" + CHR(225) + " existe um registro com este grupo e conta."
                    loc_lValido = .F.
                ENDIF
            CATCH TO loc_oErro
                THIS.this_cMensagemErro = loc_oErro.Message
                loc_lValido = .F.
            ENDTRY

            IF USED("cursor_4c_Duplicata")
                USE IN cursor_4c_Duplicata
            ENDIF
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *==========================================================================
    * ExecutarExclusao - DELETE em SigCdSpl pela chave primaria (cidchaves)
    *==========================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSpl WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cChaveUnica))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao excluir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                    "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

