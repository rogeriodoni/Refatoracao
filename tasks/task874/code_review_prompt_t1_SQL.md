# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (5)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'COTAS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CEMPS, EMPGRUESTS, DATAS, CPROS, CGRUS, IFORS, TEMPH
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'GRUPOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CEMPS, EMPGRUESTS, DATAS, CPROS, CGRUS, IFORS, TEMPH
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CMOES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CEMPS, EMPGRUESTS, DATAS, CPROS, CGRUS, IFORS, TEMPH
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CODIGOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CEMPS, EMPGRUESTS, DATAS, CPROS, CGRUS, IFORS, TEMPH
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ICLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CEMPS, EMPGRUESTS, DATAS, CPROS, CGRUS, IFORS, TEMPH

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
  ControlSource = ""
  ControlSource = ""
lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select cemps,razas From SigCdEmp Where cemps = ']+_Empr+[' ],'CrSigCdEmp')
lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select grpadfors From SigCdPam ],'CrSigCdPam')
Select CrSigCdEmp
Select CrSigCdPam
lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select emps,grupos,estos,cpros,opers,qtds,moedmeds,moedas,]+;
	   [From SigMvHst ]+;
Select TmpHis
lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select cpros,dpros,cgrus,pcuss,pvens ]+;
	   [From SigCdPro ]+;
Select TmpPro
 Select a.emps, a.grupos, a.estos, b.cgrus, a.cpros, ;
   From TmpHis a, TmpPro b ;
 Select cpros, Max(emps) as emps, Max(grupos) as grupos, Max(estos) as estos, Max(cgrus) as cgrus, ;
   From TempHis ;
Select Tempo
Select Tempo
	loProgresso.Update(.T.)
		Select SigMvHst
		Select SigMvHst
		lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select Top 1 EmpGruEsts, Cpros, CidChaves, Sqtds From SigMvHst ]+;
		Select TmpHis
		lnQueryOk = ThisForm.poDataMgr.SqlExecute([Select Top 1 EmpGruEsts, Cpros, CidChaves, Sqtds From SigMvHst ]+;
		Select TmpHis
	Select Tempo
	Select Tempo
Select Tempo

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGREMGR.prg) - TRECHOS RELEVANTES PARA PASS SQL (2666 linhas total):

*-- Linhas 66 a 84:
66: *   Moeda e Grupo de Produto; fAcessoEmpresa, usada em Empresa; fAcessoContab/
67: *   fAcessoContas, usadas em Grupo do Estoque e, dentro dele, Conta do
68: *   Estoque, e em Fornecedor dentro do grupo padrao SigCdPam.grpadfors) foi
69: *   portada (regra CLAUDE.md #27) - cada par virou SQL exato (SELECT TOP 1)
70: *   no LostFocus do codigo e da descricao, com picker FormBuscaAuxiliar no
71: *   miss (LIKE prefix do valor digitado, nunca MsgAviso + apagar o digitado -
72: *   regra #50), no mesmo molde ja usado em Formsigremef.prg/FormSIGREMCD.prg
73: *   (mesma familia de telas REM):
74: *     ValidarCdMoeda/ValidarDsMoeda/AbrirBuscaMoeda           -> SigCdMoe
75: *     ValidarCdEmpresa/ValidarDsEmpresa/AbrirBuscaEmpresa     -> SigCdEmp
76: *     ValidarCdGrEstoque/ValidarDsGrEstoque/AbrirBuscaGrEstoque -> SigCdGcr
77: *     ValidarCdEstoque/ValidarDsEstoque/AbrirBuscaEstoque     -> SigCdCli
78: *       (filtrado por Grupos = Grupo do Estoque)
79: *     ValidarCdGrupo/ValidarDsGrupo/AbrirBuscaGrupo           -> SigCdGrp
80: *     ValidarCdFornecedor/ValidarDsFornecedor/AbrirBuscaFornecedor -> SigCdCli
81: *       (filtrado por Grupos = this_oRelatorio.this_cGrupoFornecedorPadrao,
82: *       carregado por CarregarAuxiliares no InicializarForm)
83: *   ConfigurarEventosLookup() concentra os 12 BINDEVENT (chamado no
84: *   InicializarForm, logo depois de ConfigurarPaginaDados). AtualizarEstadoDe

*-- Linhas 144 a 162:
144: *                            NAO existe botao novo na tela, os 4 Buttons(N) do
145: *                            cmg_4c_Botoes continuam sendo os unicos (PILAR 1)
146: *   Item final desta fase: integracao no menu (migration_guide.md
147: *   "Integracao") - DEFINE BAR 189 + ON SELECTION BAR 189 OF popRelatorios +
148: *   PROCEDURE AbrirFormSIGREMGR() (GarantirClasse + CREATEOBJECT + Show fora
149: *   do TRY, regra #29), no mesmo padrao de AbrirFormSIGREMCD em
150: *   projeto\app\menu\menu.prg.
151: *==============================================================================
152: 
153: DEFINE CLASS FormSIGREMGR AS FormBase
154: 
155:     *-- Dimensoes e aparencia (Width=800/Height=300 exatos do SCX legado)
156:     Height       = 300
157:     Width        = 800
158:     DataSession  = 2
159:     ShowWindow   = 1
160:     WindowType   = 1
161:     AutoCenter   = .T.
162:     BorderStyle  = 2

*-- Linhas 224 a 242:
224: 
225:             *-- Carga auxiliar do Init legado. Pulada quando so a UI esta sendo
226:             *-- validada ou em modo de teste: nesses cenarios gnConnHandle nao
227:             *-- aponta para uma conexao real e o SQLEXEC falharia a toa.
228:             IF loc_lContinuar
229:                 loc_lPularSQL = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
230:                                 (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)
231: 
232:                 *-- Handle de conexao conferido em IF aninhado, nunca no mesmo
233:                 *-- AND da expressao acima: VFP9 avalia os dois lados do AND, e
234:                 *-- ler gnConnHandle quando ele nem existe estouraria
235:                 *-- "Variable GNCONNHANDLE is not found."
236:                 IF !loc_lPularSQL
237:                     IF TYPE("gnConnHandle") != "N"
238:                         loc_lPularSQL = .T.
239:                     ELSE
240:                         IF gnConnHandle < 1
241:                             loc_lPularSQL = .T.
242:                         ENDIF

*-- Linhas 1088 a 1106:
1088:     * fAcessoEmpresa (Empresa) e fAcessoContab/fAcessoContas (Grupo do Estoque
1089:     * e, dentro dele, Conta do Estoque; e Fornecedor, dentro do grupo padrao
1090:     * SigCdPam.grpadfors). Nenhuma delas foi portada (regra CLAUDE.md #27) -
1091:     * cada par vira SQL exato em SELECT TOP 1 + picker no miss, no mesmo molde
1092:     * ja usado em Formsigremef.prg/FormSIGREMCD.prg (mesma familia de telas):
1093:     *   - fAcessoContab(Usuar, pTip, pTxt, pCod, pDsc) opera sobre SigCdGcr
1094:     *     (codigos/descrs) - ver Framework\sigacess.PRG:1029
1095:     *   - fAcessoContas(Usuar, pGrp, pTip, pTxt, pCod, pDsc) opera sobre
1096:     *     SigCdCli (IClis/RClis) filtrado por Grupos = pGrp, mesmo quando pGrp
1097:     *     eh um grupo de estoque (nao so de clientes/fornecedores) - ver
1098:     *     Framework\sigacess.PRG:270-277
1099:     *
1100:     * Cada par tem:
1101:     *   ValidarCdX/ValidarCdXExec   - LostFocus do campo CODIGO (Valid modo 'C')
1102:     *   ValidarDsX/ValidarDsXExec   - LostFocus do campo DESCRICAO (Valid modo
1103:     *                                 'D'); descricao vazia LIMPA o codigo
1104:     *   AbrirBuscaX(par_cValor)     - picker FormBuscaAuxiliar no miss, com
1105:     *                                 LIKE prefix do valor digitado (regra #50
1106:     *                                 - nunca MsgAviso + apagar o digitado)

*-- Linhas 1213 a 1235:
1213:         ENDIF
1214: 
1215:         TRY
1216:             loc_nResult = SQLEXEC(gnConnHandle, ;
1217:                 "SELECT TOP 1 cmoes, dmoes FROM SigCdMoe WHERE cmoes = " + EscaparSQL(loc_cVal), ;
1218:                 "cursor_4c_MoedaVal")
1219:             IF loc_nResult > 0 AND USED("cursor_4c_MoedaVal") AND !EOF("cursor_4c_MoedaVal")
1220:                 SELECT cursor_4c_MoedaVal
1221:                 loc_oPagina.txt_4c__cd_moeda.Value = ALLTRIM(cursor_4c_MoedaVal.cmoes)
1222:                 loc_oPagina.txt_4c__ds_moeda.Value = ALLTRIM(cursor_4c_MoedaVal.dmoes)
1223:             ELSE
1224:                 THIS.AbrirBuscaMoeda()
1225:             ENDIF
1226:             IF USED("cursor_4c_MoedaVal")
1227:                 USE IN cursor_4c_MoedaVal
1228:             ENDIF
1229:         CATCH TO loc_oErro
1230:             MsgErro(loc_oErro.Message, "Erro")
1231:         ENDTRY
1232: 
1233:         loc_oPagina.txt_4c__cd_moeda.Refresh
1234:         loc_oPagina.txt_4c__ds_moeda.Refresh
1235:     ENDPROC

*-- Linhas 1263 a 1285:
1263:         ENDIF
1264: 
1265:         TRY
1266:             loc_nResult = SQLEXEC(gnConnHandle, ;
1267:                 "SELECT TOP 1 cmoes, dmoes FROM SigCdMoe WHERE RTRIM(dmoes) = " + EscaparSQL(loc_cVal), ;
1268:                 "cursor_4c_DsMoedaVal")
1269:             IF loc_nResult > 0 AND USED("cursor_4c_DsMoedaVal") AND !EOF("cursor_4c_DsMoedaVal")
1270:                 SELECT cursor_4c_DsMoedaVal
1271:                 loc_oPagina.txt_4c__cd_moeda.Value = ALLTRIM(cursor_4c_DsMoedaVal.cmoes)
1272:                 loc_oPagina.txt_4c__ds_moeda.Value = ALLTRIM(cursor_4c_DsMoedaVal.dmoes)
1273:             ELSE
1274:                 THIS.AbrirBuscaMoeda(loc_cVal)
1275:             ENDIF
1276:             IF USED("cursor_4c_DsMoedaVal")
1277:                 USE IN cursor_4c_DsMoedaVal
1278:             ENDIF
1279:         CATCH TO loc_oErro
1280:             MsgErro(loc_oErro.Message, "Erro")
1281:         ENDTRY
1282: 
1283:         loc_oPagina.txt_4c__cd_moeda.Refresh
1284:         loc_oPagina.txt_4c__ds_moeda.Refresh
1285:     ENDPROC

*-- Linhas 1301 a 1352:
1301:         loc_lProsseguir = .T.
1302:         TRY
1303:             IF EMPTY(loc_cValor)
1304:                 loc_cSQL = "SELECT cmoes, dmoes FROM SigCdMoe ORDER BY cmoes"
1305:             ELSE
1306:                 loc_cSQL = "SELECT cmoes, dmoes FROM SigCdMoe " + ;
1307:                            "WHERE cmoes LIKE " + EscaparSQL(loc_cValor + "%") + ;
1308:                            " OR RTRIM(dmoes) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1309:                            " ORDER BY cmoes"
1310:             ENDIF
1311:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaMoeda")
1312: 
1313:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaMoeda") OR RECCOUNT("cursor_4c_BuscaMoeda") = 0) ;
1314:                     AND !EMPTY(loc_cValor)
1315:                 IF USED("cursor_4c_BuscaMoeda")
1316:                     USE IN cursor_4c_BuscaMoeda
1317:                 ENDIF
1318:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1319:                     "SELECT cmoes, dmoes FROM SigCdMoe ORDER BY cmoes", "cursor_4c_BuscaMoeda")
1320:             ENDIF
1321: 
1322:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaMoeda") OR RECCOUNT("cursor_4c_BuscaMoeda") = 0
1323:                 loc_lProsseguir = .F.
1324:             ENDIF
1325: 
1326:             IF loc_lProsseguir
1327:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1328:                 IF VARTYPE(loc_oBusca) = "O"
1329:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaMoeda"
1330:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1331:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1332:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1333:                     loc_oBusca.mAddColuna("cmoes", "", "C" + CHR(243) + "digo")
1334:                     loc_oBusca.mAddColuna("dmoes", "", "Descri" + CHR(231) + CHR(227) + "o")
1335:                     loc_oBusca.Show()
1336:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaMoeda")
1337:                         SELECT cursor_4c_BuscaMoeda
1338:                         loc_oPagina.txt_4c__cd_moeda.Value = ALLTRIM(cursor_4c_BuscaMoeda.cmoes)
1339:                         loc_oPagina.txt_4c__ds_moeda.Value = ALLTRIM(cursor_4c_BuscaMoeda.dmoes)
1340:                     ENDIF
1341:                     loc_oBusca.Release()
1342:                 ENDIF
1343:             ENDIF
1344:         CATCH TO loc_oErro
1345:             MsgErro(loc_oErro.Message, "Erro")
1346:         ENDTRY
1347: 
1348:         IF USED("cursor_4c_BuscaMoeda")
1349:             USE IN cursor_4c_BuscaMoeda
1350:         ENDIF
1351:         loc_oPagina.txt_4c__cd_moeda.Refresh
1352:         loc_oPagina.txt_4c__ds_moeda.Refresh

*-- Linhas 1382 a 1404:
1382:         ENDIF
1383: 
1384:         TRY
1385:             loc_nResult = SQLEXEC(gnConnHandle, ;
1386:                 "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cVal), ;
1387:                 "cursor_4c_EmpresaVal")
1388:             IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
1389:                 SELECT cursor_4c_EmpresaVal
1390:                 loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
1391:                 loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
1392:             ELSE
1393:                 THIS.AbrirBuscaEmpresa()
1394:             ENDIF
1395:             IF USED("cursor_4c_EmpresaVal")
1396:                 USE IN cursor_4c_EmpresaVal
1397:             ENDIF
1398:         CATCH TO loc_oErro
1399:             MsgErro(loc_oErro.Message, "Erro")
1400:         ENDTRY
1401: 
1402:         loc_oPagina.txt_4c_CdEmpresa.Refresh
1403:         loc_oPagina.txt_4c_DsEmpresa.Refresh
1404:     ENDPROC

*-- Linhas 1431 a 1453:
1431:         ENDIF
1432: 
1433:         TRY
1434:             loc_nResult = SQLEXEC(gnConnHandle, ;
1435:                 "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE RTRIM(Razas) = " + EscaparSQL(loc_cVal), ;
1436:                 "cursor_4c_DsEmpresaVal")
1437:             IF loc_nResult > 0 AND USED("cursor_4c_DsEmpresaVal") AND !EOF("cursor_4c_DsEmpresaVal")
1438:                 SELECT cursor_4c_DsEmpresaVal
1439:                 loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_DsEmpresaVal.Cemps)
1440:                 loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_DsEmpresaVal.Razas)
1441:             ELSE
1442:                 THIS.AbrirBuscaEmpresa(loc_cVal)
1443:             ENDIF
1444:             IF USED("cursor_4c_DsEmpresaVal")
1445:                 USE IN cursor_4c_DsEmpresaVal
1446:             ENDIF
1447:         CATCH TO loc_oErro
1448:             MsgErro(loc_oErro.Message, "Erro")
1449:         ENDTRY
1450: 
1451:         loc_oPagina.txt_4c_CdEmpresa.Refresh
1452:         loc_oPagina.txt_4c_DsEmpresa.Refresh
1453:     ENDPROC

*-- Linhas 1469 a 1520:
1469:         loc_lProsseguir = .T.
1470:         TRY
1471:             IF EMPTY(loc_cValor)
1472:                 loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps"
1473:             ELSE
1474:                 loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp " + ;
1475:                            "WHERE Cemps LIKE " + EscaparSQL(loc_cValor + "%") + ;
1476:                            " OR RTRIM(Razas) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1477:                            " ORDER BY Cemps"
1478:             ENDIF
1479:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEmpresa")
1480: 
1481:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0) ;
1482:                     AND !EMPTY(loc_cValor)
1483:                 IF USED("cursor_4c_BuscaEmpresa")
1484:                     USE IN cursor_4c_BuscaEmpresa
1485:                 ENDIF
1486:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1487:                     "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps", "cursor_4c_BuscaEmpresa")
1488:             ENDIF
1489: 
1490:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0
1491:                 loc_lProsseguir = .F.
1492:             ENDIF
1493: 
1494:             IF loc_lProsseguir
1495:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1496:                 IF VARTYPE(loc_oBusca) = "O"
1497:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEmpresa"
1498:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1499:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1500:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1501:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
1502:                     loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
1503:                     loc_oBusca.Show()
1504:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpresa")
1505:                         SELECT cursor_4c_BuscaEmpresa
1506:                         loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Cemps)
1507:                         loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Razas)
1508:                     ENDIF
1509:                     loc_oBusca.Release()
1510:                 ENDIF
1511:             ENDIF
1512:         CATCH TO loc_oErro
1513:             MsgErro(loc_oErro.Message, "Erro")
1514:         ENDTRY
1515: 
1516:         IF USED("cursor_4c_BuscaEmpresa")
1517:             USE IN cursor_4c_BuscaEmpresa
1518:         ENDIF
1519:         loc_oPagina.txt_4c_CdEmpresa.Refresh
1520:         loc_oPagina.txt_4c_DsEmpresa.Refresh

*-- Linhas 1549 a 1571:
1549:         ENDIF
1550: 
1551:         TRY
1552:             loc_nResult = SQLEXEC(gnConnHandle, ;
1553:                 "SELECT TOP 1 codigos, descrs FROM SigCdGcr WHERE codigos = " + EscaparSQL(loc_cVal), ;
1554:                 "cursor_4c_GrEstoqueVal")
1555:             IF loc_nResult > 0 AND USED("cursor_4c_GrEstoqueVal") AND !EOF("cursor_4c_GrEstoqueVal")
1556:                 SELECT cursor_4c_GrEstoqueVal
1557:                 loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_GrEstoqueVal.codigos)
1558:                 loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_GrEstoqueVal.descrs)
1559:             ELSE
1560:                 THIS.AbrirBuscaGrEstoque()
1561:             ENDIF
1562:             IF USED("cursor_4c_GrEstoqueVal")
1563:                 USE IN cursor_4c_GrEstoqueVal
1564:             ENDIF
1565:         CATCH TO loc_oErro
1566:             MsgErro(loc_oErro.Message, "Erro")
1567:         ENDTRY
1568: 
1569:         loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
1570:         loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
1571:     ENDPROC

*-- Linhas 1599 a 1621:
1599:         ENDIF
1600: 
1601:         TRY
1602:             loc_nResult = SQLEXEC(gnConnHandle, ;
1603:                 "SELECT TOP 1 codigos, descrs FROM SigCdGcr WHERE RTRIM(descrs) = " + EscaparSQL(loc_cVal), ;
1604:                 "cursor_4c_DsGrEstoqueVal")
1605:             IF loc_nResult > 0 AND USED("cursor_4c_DsGrEstoqueVal") AND !EOF("cursor_4c_DsGrEstoqueVal")
1606:                 SELECT cursor_4c_DsGrEstoqueVal
1607:                 loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_DsGrEstoqueVal.codigos)
1608:                 loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_DsGrEstoqueVal.descrs)
1609:             ELSE
1610:                 THIS.AbrirBuscaGrEstoque(loc_cVal)
1611:             ENDIF
1612:             IF USED("cursor_4c_DsGrEstoqueVal")
1613:                 USE IN cursor_4c_DsGrEstoqueVal
1614:             ENDIF
1615:         CATCH TO loc_oErro
1616:             MsgErro(loc_oErro.Message, "Erro")
1617:         ENDTRY
1618: 
1619:         loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
1620:         loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
1621:     ENDPROC

*-- Linhas 1637 a 1689:
1637:         loc_lProsseguir = .T.
1638:         TRY
1639:             IF EMPTY(loc_cValor)
1640:                 loc_cSQL = "SELECT codigos, descrs FROM SigCdGcr ORDER BY codigos"
1641:             ELSE
1642:                 loc_cSQL = "SELECT codigos, descrs FROM SigCdGcr " + ;
1643:                            "WHERE codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
1644:                            " OR RTRIM(descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1645:                            " ORDER BY codigos"
1646:             ENDIF
1647:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGrEstoque")
1648: 
1649:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaGrEstoque") OR RECCOUNT("cursor_4c_BuscaGrEstoque") = 0) ;
1650:                     AND !EMPTY(loc_cValor)
1651:                 IF USED("cursor_4c_BuscaGrEstoque")
1652:                     USE IN cursor_4c_BuscaGrEstoque
1653:                 ENDIF
1654:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1655:                     "SELECT codigos, descrs FROM SigCdGcr ORDER BY codigos", ;
1656:                     "cursor_4c_BuscaGrEstoque")
1657:             ENDIF
1658: 
1659:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaGrEstoque") OR RECCOUNT("cursor_4c_BuscaGrEstoque") = 0
1660:                 loc_lProsseguir = .F.
1661:             ENDIF
1662: 
1663:             IF loc_lProsseguir
1664:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1665:                 IF VARTYPE(loc_oBusca) = "O"
1666:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaGrEstoque"
1667:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1668:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1669:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1670:                     loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
1671:                     loc_oBusca.mAddColuna("descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
1672:                     loc_oBusca.Show()
1673:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrEstoque")
1674:                         SELECT cursor_4c_BuscaGrEstoque
1675:                         loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrEstoque.codigos)
1676:                         loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrEstoque.descrs)
1677:                     ENDIF
1678:                     loc_oBusca.Release()
1679:                 ENDIF
1680:             ENDIF
1681:         CATCH TO loc_oErro
1682:             MsgErro(loc_oErro.Message, "Erro")
1683:         ENDTRY
1684: 
1685:         IF USED("cursor_4c_BuscaGrEstoque")
1686:             USE IN cursor_4c_BuscaGrEstoque
1687:         ENDIF
1688:         loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
1689:         loc_oPagina.txt_4c__Ds_GrEstoque.Refresh

*-- Linhas 1720 a 1743:
1720:         ENDIF
1721: 
1722:         TRY
1723:             loc_nResult = SQLEXEC(gnConnHandle, ;
1724:                 "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
1725:                 " AND Iclis = " + EscaparSQL(loc_cVal), ;
1726:                 "cursor_4c_CdEstoqueVal")
1727:             IF loc_nResult > 0 AND USED("cursor_4c_CdEstoqueVal") AND !EOF("cursor_4c_CdEstoqueVal")
1728:                 SELECT cursor_4c_CdEstoqueVal
1729:                 loc_oPagina.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_CdEstoqueVal.Iclis)
1730:                 loc_oPagina.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_CdEstoqueVal.Rclis)
1731:             ELSE
1732:                 THIS.AbrirBuscaEstoque()
1733:             ENDIF
1734:             IF USED("cursor_4c_CdEstoqueVal")
1735:                 USE IN cursor_4c_CdEstoqueVal
1736:             ENDIF
1737:         CATCH TO loc_oErro
1738:             MsgErro(loc_oErro.Message, "Erro")
1739:         ENDTRY
1740: 
1741:         loc_oPagina.txt_4c__cd_estoque.Refresh
1742:         loc_oPagina.txt_4c__ds_estoque.Refresh
1743:     ENDPROC

*-- Linhas 1774 a 1797:
1774:         ENDIF
1775: 
1776:         TRY
1777:             loc_nResult = SQLEXEC(gnConnHandle, ;
1778:                 "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
1779:                 " AND RTRIM(Rclis) = " + EscaparSQL(loc_cVal), ;
1780:                 "cursor_4c_DsEstoqueVal")
1781:             IF loc_nResult > 0 AND USED("cursor_4c_DsEstoqueVal") AND !EOF("cursor_4c_DsEstoqueVal")
1782:                 SELECT cursor_4c_DsEstoqueVal
1783:                 loc_oPagina.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_DsEstoqueVal.Iclis)
1784:                 loc_oPagina.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_DsEstoqueVal.Rclis)
1785:             ELSE
1786:                 THIS.AbrirBuscaEstoque(loc_cVal)
1787:             ENDIF
1788:             IF USED("cursor_4c_DsEstoqueVal")
1789:                 USE IN cursor_4c_DsEstoqueVal
1790:             ENDIF
1791:         CATCH TO loc_oErro
1792:             MsgErro(loc_oErro.Message, "Erro")
1793:         ENDTRY
1794: 
1795:         loc_oPagina.txt_4c__cd_estoque.Refresh
1796:         loc_oPagina.txt_4c__ds_estoque.Refresh
1797:     ENDPROC

*-- Linhas 1809 a 1874:
1809:         loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value))
1810:         loc_cGrupo  = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
1811:         loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Conta do Estoque"
1812:         loc_cFiltroGrupo = "Grupos = " + EscaparSQL(loc_cGrupo)
1813: 
1814:         IF USED("cursor_4c_BuscaEstoque")
1815:             USE IN cursor_4c_BuscaEstoque
1816:         ENDIF
1817: 
1818:         loc_lProsseguir = .T.
1819:         TRY
1820:             IF EMPTY(loc_cValor)
1821:                 loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis"
1822:             ELSE
1823:                 loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli " + ;
1824:                            "WHERE " + loc_cFiltroGrupo + ;
1825:                            " AND (Iclis LIKE " + EscaparSQL(loc_cValor + "%") + ;
1826:                            " OR RTRIM(Rclis) LIKE " + EscaparSQL(loc_cValor + "%") + ") " + ;
1827:                            "ORDER BY Iclis"
1828:             ENDIF
1829:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEstoque")
1830: 
1831:             *-- Fallback mantem SEMPRE o filtro de Grupos - nao eh busca
1832:             *-- textual, eh regra de negocio (contas pertencem a um grupo)
1833:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0) ;
1834:                     AND !EMPTY(loc_cValor)
1835:                 IF USED("cursor_4c_BuscaEstoque")
1836:                     USE IN cursor_4c_BuscaEstoque
1837:                 ENDIF
1838:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1839:                     "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis", ;
1840:                     "cursor_4c_BuscaEstoque")
1841:             ENDIF
1842: 
1843:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0
1844:                 MsgAviso("Nenhuma conta do estoque encontrada para o grupo informado.", "Conta do Estoque")
1845:                 loc_lProsseguir = .F.
1846:             ENDIF
1847: 
1848:             IF loc_lProsseguir
1849:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1850:                 IF VARTYPE(loc_oBusca) = "O"
1851:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstoque"
1852:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1853:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1854:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1855:                     loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
1856:                     loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
1857:                     loc_oBusca.Show()
1858:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstoque")
1859:                         SELECT cursor_4c_BuscaEstoque
1860:                         loc_oPagina.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.Iclis)
1861:                         loc_oPagina.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.Rclis)
1862:                     ENDIF
1863:                     loc_oBusca.Release()
1864:                 ENDIF
1865:             ENDIF
1866:         CATCH TO loc_oErro
1867:             MsgErro(loc_oErro.Message, "Erro")
1868:         ENDTRY
1869: 
1870:         IF USED("cursor_4c_BuscaEstoque")
1871:             USE IN cursor_4c_BuscaEstoque
1872:         ENDIF
1873:         loc_oPagina.txt_4c__cd_estoque.Refresh
1874:         loc_oPagina.txt_4c__ds_estoque.Refresh

*-- Linhas 1902 a 1924:
1902:         ENDIF
1903: 
1904:         TRY
1905:             loc_nResult = SQLEXEC(gnConnHandle, ;
1906:                 "SELECT TOP 1 cgrus, dgrus FROM SigCdGrp WHERE cgrus = " + EscaparSQL(loc_cVal), ;
1907:                 "cursor_4c_GrupoVal")
1908:             IF loc_nResult > 0 AND USED("cursor_4c_GrupoVal") AND !EOF("cursor_4c_GrupoVal")
1909:                 SELECT cursor_4c_GrupoVal
1910:                 loc_oPagina.txt_4c__grupo.Value      = ALLTRIM(cursor_4c_GrupoVal.cgrus)
1911:                 loc_oPagina.txt_4c__grupo_desc.Value = ALLTRIM(cursor_4c_GrupoVal.dgrus)
1912:             ELSE
1913:                 THIS.AbrirBuscaGrupo()
1914:             ENDIF
1915:             IF USED("cursor_4c_GrupoVal")
1916:                 USE IN cursor_4c_GrupoVal
1917:             ENDIF
1918:         CATCH TO loc_oErro
1919:             MsgErro(loc_oErro.Message, "Erro")
1920:         ENDTRY
1921: 
1922:         loc_oPagina.txt_4c__grupo.Refresh
1923:         loc_oPagina.txt_4c__grupo_desc.Refresh
1924:     ENDPROC

*-- Linhas 1952 a 1974:
1952:         ENDIF
1953: 
1954:         TRY
1955:             loc_nResult = SQLEXEC(gnConnHandle, ;
1956:                 "SELECT TOP 1 cgrus, dgrus FROM SigCdGrp WHERE RTRIM(dgrus) = " + EscaparSQL(loc_cVal), ;
1957:                 "cursor_4c_DsGrupoVal")
1958:             IF loc_nResult > 0 AND USED("cursor_4c_DsGrupoVal") AND !EOF("cursor_4c_DsGrupoVal")
1959:                 SELECT cursor_4c_DsGrupoVal
1960:                 loc_oPagina.txt_4c__grupo.Value      = ALLTRIM(cursor_4c_DsGrupoVal.cgrus)
1961:                 loc_oPagina.txt_4c__grupo_desc.Value = ALLTRIM(cursor_4c_DsGrupoVal.dgrus)
1962:             ELSE
1963:                 THIS.AbrirBuscaGrupo(loc_cVal)
1964:             ENDIF
1965:             IF USED("cursor_4c_DsGrupoVal")
1966:                 USE IN cursor_4c_DsGrupoVal
1967:             ENDIF
1968:         CATCH TO loc_oErro
1969:             MsgErro(loc_oErro.Message, "Erro")
1970:         ENDTRY
1971: 
1972:         loc_oPagina.txt_4c__grupo.Refresh
1973:         loc_oPagina.txt_4c__grupo_desc.Refresh
1974:     ENDPROC

*-- Linhas 1990 a 2041:
1990:         loc_lProsseguir = .T.
1991:         TRY
1992:             IF EMPTY(loc_cValor)
1993:                 loc_cSQL = "SELECT cgrus, dgrus FROM SigCdGrp ORDER BY cgrus"
1994:             ELSE
1995:                 loc_cSQL = "SELECT cgrus, dgrus FROM SigCdGrp " + ;
1996:                            "WHERE cgrus LIKE " + EscaparSQL(loc_cValor + "%") + ;
1997:                            " OR RTRIM(dgrus) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1998:                            " ORDER BY cgrus"
1999:             ENDIF
2000:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGrupo")
2001: 
2002:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaGrupo") OR RECCOUNT("cursor_4c_BuscaGrupo") = 0) ;
2003:                     AND !EMPTY(loc_cValor)
2004:                 IF USED("cursor_4c_BuscaGrupo")
2005:                     USE IN cursor_4c_BuscaGrupo
2006:                 ENDIF
2007:                 loc_nResult = SQLEXEC(gnConnHandle, ;
2008:                     "SELECT cgrus, dgrus FROM SigCdGrp ORDER BY cgrus", "cursor_4c_BuscaGrupo")
2009:             ENDIF
2010: 
2011:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaGrupo") OR RECCOUNT("cursor_4c_BuscaGrupo") = 0
2012:                 loc_lProsseguir = .F.
2013:             ENDIF
2014: 
2015:             IF loc_lProsseguir
2016:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2017:                 IF VARTYPE(loc_oBusca) = "O"
2018:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaGrupo"
2019:                     loc_oBusca.this_cTitulo        = loc_cTitulo
2020:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
2021:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
2022:                     loc_oBusca.mAddColuna("cgrus", "", "C" + CHR(243) + "digo")
2023:                     loc_oBusca.mAddColuna("dgrus", "", "Descri" + CHR(231) + CHR(227) + "o")
2024:                     loc_oBusca.Show()
2025:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrupo")
2026:                         SELECT cursor_4c_BuscaGrupo
2027:                         loc_oPagina.txt_4c__grupo.Value      = ALLTRIM(cursor_4c_BuscaGrupo.cgrus)
2028:                         loc_oPagina.txt_4c__grupo_desc.Value = ALLTRIM(cursor_4c_BuscaGrupo.dgrus)
2029:                     ENDIF
2030:                     loc_oBusca.Release()
2031:                 ENDIF
2032:             ENDIF
2033:         CATCH TO loc_oErro
2034:             MsgErro(loc_oErro.Message, "Erro")
2035:         ENDTRY
2036: 
2037:         IF USED("cursor_4c_BuscaGrupo")
2038:             USE IN cursor_4c_BuscaGrupo
2039:         ENDIF
2040:         loc_oPagina.txt_4c__grupo.Refresh
2041:         loc_oPagina.txt_4c__grupo_desc.Refresh

*-- Linhas 2077 a 2100:
2077:         ENDIF
2078: 
2079:         TRY
2080:             loc_nResult = SQLEXEC(gnConnHandle, ;
2081:                 "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
2082:                 " AND Iclis = " + EscaparSQL(loc_cVal), ;
2083:                 "cursor_4c_CdFornVal")
2084:             IF loc_nResult > 0 AND USED("cursor_4c_CdFornVal") AND !EOF("cursor_4c_CdFornVal")
2085:                 SELECT cursor_4c_CdFornVal
2086:                 loc_oPagina.txt_4c_Fornecedor.Value    = ALLTRIM(cursor_4c_CdFornVal.Iclis)
2087:                 loc_oPagina.txt_4c_DesFornecedor.Value = ALLTRIM(cursor_4c_CdFornVal.Rclis)
2088:             ELSE
2089:                 THIS.AbrirBuscaFornecedor()
2090:             ENDIF
2091:             IF USED("cursor_4c_CdFornVal")
2092:                 USE IN cursor_4c_CdFornVal
2093:             ENDIF
2094:         CATCH TO loc_oErro
2095:             MsgErro(loc_oErro.Message, "Erro")
2096:         ENDTRY
2097: 
2098:         loc_oPagina.txt_4c_Fornecedor.Refresh
2099:         loc_oPagina.txt_4c_DesFornecedor.Refresh
2100:     ENDPROC

*-- Linhas 2133 a 2156:
2133:         ENDIF
2134: 
2135:         TRY
2136:             loc_nResult = SQLEXEC(gnConnHandle, ;
2137:                 "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
2138:                 " AND RTRIM(Rclis) = " + EscaparSQL(loc_cVal), ;
2139:                 "cursor_4c_DsFornVal")
2140:             IF loc_nResult > 0 AND USED("cursor_4c_DsFornVal") AND !EOF("cursor_4c_DsFornVal")
2141:                 SELECT cursor_4c_DsFornVal
2142:                 loc_oPagina.txt_4c_Fornecedor.Value    = ALLTRIM(cursor_4c_DsFornVal.Iclis)
2143:                 loc_oPagina.txt_4c_DesFornecedor.Value = ALLTRIM(cursor_4c_DsFornVal.Rclis)
2144:             ELSE
2145:                 THIS.AbrirBuscaFornecedor(loc_cVal)
2146:             ENDIF
2147:             IF USED("cursor_4c_DsFornVal")
2148:                 USE IN cursor_4c_DsFornVal
2149:             ENDIF
2150:         CATCH TO loc_oErro
2151:             MsgErro(loc_oErro.Message, "Erro")
2152:         ENDTRY
2153: 
2154:         loc_oPagina.txt_4c_Fornecedor.Refresh
2155:         loc_oPagina.txt_4c_DesFornecedor.Refresh
2156:     ENDPROC

*-- Linhas 2171 a 2236:
2171:             loc_cGrupo = ALLTRIM(THIS.this_oRelatorio.this_cGrupoFornecedorPadrao)
2172:         ENDIF
2173:         loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Fornecedor"
2174:         loc_cFiltroGrupo = "Grupos = " + EscaparSQL(loc_cGrupo)
2175: 
2176:         IF USED("cursor_4c_BuscaForn")
2177:             USE IN cursor_4c_BuscaForn
2178:         ENDIF
2179: 
2180:         loc_lProsseguir = .T.
2181:         TRY
2182:             IF EMPTY(loc_cValor)
2183:                 loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis"
2184:             ELSE
2185:                 loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli " + ;
2186:                            "WHERE " + loc_cFiltroGrupo + ;
2187:                            " AND (Iclis LIKE " + EscaparSQL(loc_cValor + "%") + ;
2188:                            " OR RTRIM(Rclis) LIKE " + EscaparSQL(loc_cValor + "%") + ") " + ;
2189:                            "ORDER BY Iclis"
2190:             ENDIF
2191:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaForn")
2192: 
2193:             *-- Fallback mantem SEMPRE o filtro de Grupos - eh o grupo padrao
2194:             *-- de fornecedores (SigCdPam.grpadfors), nao busca textual
2195:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaForn") OR RECCOUNT("cursor_4c_BuscaForn") = 0) ;
2196:                     AND !EMPTY(loc_cValor)
2197:                 IF USED("cursor_4c_BuscaForn")
2198:                     USE IN cursor_4c_BuscaForn
2199:                 ENDIF
2200:                 loc_nResult = SQLEXEC(gnConnHandle, ;
2201:                     "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis", ;
2202:                     "cursor_4c_BuscaForn")
2203:             ENDIF
2204: 
2205:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaForn") OR RECCOUNT("cursor_4c_BuscaForn") = 0
2206:                 MsgAviso("Nenhum fornecedor encontrado para o grupo padr" + CHR(227) + "o.", "Fornecedor")
2207:                 loc_lProsseguir = .F.
2208:             ENDIF
2209: 
2210:             IF loc_lProsseguir
2211:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2212:                 IF VARTYPE(loc_oBusca) = "O"
2213:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaForn"
2214:                     loc_oBusca.this_cTitulo        = loc_cTitulo
2215:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
2216:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
2217:                     loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
2218:                     loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
2219:                     loc_oBusca.Show()
2220:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaForn")
2221:                         SELECT cursor_4c_BuscaForn
2222:                         loc_oPagina.txt_4c_Fornecedor.Value    = ALLTRIM(cursor_4c_BuscaForn.Iclis)
2223:                         loc_oPagina.txt_4c_DesFornecedor.Value = ALLTRIM(cursor_4c_BuscaForn.Rclis)
2224:                     ENDIF
2225:                     loc_oBusca.Release()
2226:                 ENDIF
2227:             ENDIF
2228:         CATCH TO loc_oErro
2229:             MsgErro(loc_oErro.Message, "Erro")
2230:         ENDTRY
2231: 
2232:         IF USED("cursor_4c_BuscaForn")
2233:             USE IN cursor_4c_BuscaForn
2234:         ENDIF
2235:         loc_oPagina.txt_4c_Fornecedor.Refresh
2236:         loc_oPagina.txt_4c_DesFornecedor.Refresh


### BO (C:\4c\projeto\app\classes\SIGREMGRBO.prg):
*==============================================================================
* SIGREMGRBO.PRG
* Business Object para o Relatorio de Movimentacao por Grupo
* Herda de RelatorioBase
*
* Tabelas consultadas (fases seguintes): SigMvHst (movimentacao), SigCdPro
*   (produtos), SigCdEmp (empresa logada), SigCdPam (parametro geral - grupo
*   padrao de acesso a fornecedor), SigCdMoe (moedas), SigCdGrp (grupos)
* Cursor final consumido pelo FRX legado (SigReMgr.frx): "Tempo"
*==============================================================================

DEFINE CLASS SIGREMGRBO AS RelatorioBase

    *-- Filtro: Grupo de Estoque (rotulo da tela) - mapeia para SigMvHst.Estos
    this_cGrupoEstoque         = ""
    this_cGrupoEstoqueDesc     = ""

    *-- Filtro: Conta de Estoque (rotulo da tela) - mapeia para SigMvHst.Grupos
    this_cContaEstoque         = ""
    this_cContaEstoqueDesc     = ""

    *-- Filtro: Empresa (SigCdEmp.Cemps / Razas)
    this_cCdEmpresa            = ""
    this_cDsEmpresa            = ""

    *-- Filtro: Moeda (SigCdMoe.Cmoes / Dmoes)
    this_cCdMoeda              = ""
    this_cDsMoeda              = ""

    *-- Filtro: Periodo de movimentacao (SigMvHst.Datas)
    this_dDtInicial            = {}
    this_dDtFinal              = {}

    *-- Filtro: Grupo de Produto (SigCdPro.Cgrus / SigCdGrp.Dgrus)
    this_cGrupoProduto         = ""
    this_cGrupoProdutoDesc     = ""

    *-- Filtro: Tipo de Valor (OptionGroup fwoption1 - 1=Custo, 2=Venda, 3=Valor Medio)
    this_nTipoValor            = 1

    *-- Filtro: Fornecedor (SigCdCli.Iclis / Rclis, validado contra o grupo de
    *   acesso padrao em SigCdPam.Grpadfors)
    this_cFornecedor           = ""
    this_cDesFornecedor        = ""

    *-- Auxiliares equivalentes ao CrSigCdEmp/CrSigCdPam do Init legado
    *   (carregados em PrepararDados, nao aqui no Init, para o BO poder ser
    *   instanciado sem conexao ativa - ver ValidarUIFidelity/gb_4c_ModoTeste)
    this_cNomeEmpresaLogada    = ""
    this_cGrupoFornecedorPadrao = ""
    this_lAuxiliaresCarregados = .F.

    *-- Textos de cabecalho do relatorio (equivalentes a lcTit1/lcTit2/lcPeri
    *   do legado - a propria Tempo carrega esses textos em cada linha)
    this_cTitulo1              = ""
    this_cTitulo2              = ""
    this_cPeriodoTexto         = ""

    *-- Cursor de dados consumido pelo FRX (equivalente ao cursor Tempo legado)
    this_cCursorDados          = "Tempo"

    *-- Configuracao do relatorio
    this_cFRXPath              = ""
    this_cTituloRel             = ""

    *--------------------------------------------------------------------------
    * Init - Define caminho do FRX e titulo do relatorio.
    *   Nao executa SQL aqui (equivalente ao Init legado que carregava
    *   CrSigCdEmp/CrSigCdPam) para permitir instanciar o BO sem conexao ativa
    *   (ValidarUIFidelity/gb_4c_ModoTeste); essas cargas ficam em
    *   PrepararDados (fase seguinte).
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            IF DODEFAULT()
                IF TYPE("gc_4c_CaminhoReports") = "U"
                    gc_4c_CaminhoReports = ""
                ENDIF
                THIS.this_cFRXPath   = gc_4c_CaminhoReports + "SigReMgr.frx"
                THIS.this_cTituloRel = "Relat" + CHR(243) + "rio de Movimenta" + ;
                                       CHR(231) + CHR(227) + "o por Grupo"
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarAuxiliares - Equivalente ao CrSigCdEmp/CrSigCdPam do Init legado
    *   (nome da empresa logada - SigCdEmp.razas onde cemps = empresa logada -
    *   e grupo padrao de acesso a fornecedor - SigCdPam.grpadfors). PUBLICO
    *   (nao PROTECTED) porque o Form precisa do grupo padrao ANTES de
    *   PrepararDados rodar: a validacao do campo Fornecedor dispara ao
    *   digitar/sair do campo, nao so ao clicar Visualizar/Imprimir.
    *   Idempotente - so consulta o banco na primeira chamada.
    *--------------------------------------------------------------------------
    FUNCTION CarregarAuxiliares()
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_oErro

        IF THIS.this_lAuxiliaresCarregados
            RETURN .T.
        ENDIF

        loc_lSucesso = .F.
        TRY
            IF USED("cursor_4c_SigremgrEmp")
                USE IN cursor_4c_SigremgrEmp
            ENDIF
            loc_cSQL = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
                EscaparSQL(PADR(ALLTRIM(go_4c_Sistema.cCodEmpresa), 3))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrEmp")

            IF loc_nResultado < 1
                MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o")
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (SigCdEmp)"
            ELSE
                SELECT cursor_4c_SigremgrEmp
                GO TOP
                THIS.this_cNomeEmpresaLogada = IIF(!EOF() AND !EMPTY(razas), ALLTRIM(razas), "")
                USE IN cursor_4c_SigremgrEmp

                IF USED("cursor_4c_SigremgrPam")
                    USE IN cursor_4c_SigremgrPam
                ENDIF
                loc_cSQL = "SELECT grpadfors FROM SigCdPam"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrPam")

                IF loc_nResultado < 1
                    MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o")
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (SigCdPam)"
                ELSE
                    SELECT cursor_4c_SigremgrPam
                    GO TOP
                    THIS.this_cGrupoFornecedorPadrao = IIF(!EOF(), ALLTRIM(grpadfors), "")
                    USE IN cursor_4c_SigremgrPam

                    THIS.this_lAuxiliaresCarregados = .T.
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "CarregarAuxiliares")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * PrepararDados - Equivalente ao PROCEDURE processamento do legado.
    *   Monta o cursor "Tempo" (mesmo nome do legado - este.this_cCursorDados -
    *   consumido diretamente pelo SigReMgr.frx) com entradas/saidas de
    *   SigMvHst por produto, no periodo informado, e recalcula saldo anterior
    *   e saldo atual por produto. Sem TRY/CATCH (regra #1 - erros de SQL sao
    *   verificados pelo retorno do SQLEXEC, nao por excecao).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION PrepararDados()
        LOCAL loc_lSucesso, loc_dDatIni, loc_dDatFin, loc_tDatIniIni, loc_tDatFinFim, loc_tDatAtuFim
        LOCAL loc_cGrEsto, loc_cGrCont, loc_cGrProd, loc_cMoed, loc_cEmpr, loc_cForn, loc_nTipVal
        LOCAL loc_cNEmp, loc_cTit1, loc_cTit2, loc_cPeri
        LOCAL loc_cEmpIni, loc_cEmpFim, loc_cGruIni, loc_cGruFim, loc_cEstIni, loc_cEstFim
        LOCAL loc_cChaveIni, loc_cChaveFim, loc_cSQL, loc_nResultado, loc_oBarra
        LOCAL loc_cEmps, loc_cGrupos, loc_cEstos, loc_cCpros, loc_cMoedaLnh
        LOCAL loc_nUnitario, loc_nSalAnt, loc_nSalAtu, loc_nCotE, loc_nCotC

        THIS.this_cMensagemErro = ""

        IF !THIS.CarregarAuxiliares()
            RETURN .F.
        ENDIF
        loc_cNEmp = THIS.this_cNomeEmpresaLogada

        *-- Filtros informados na tela
        loc_dDatIni = THIS.this_dDtInicial
        loc_dDatFin = THIS.this_dDtFinal
        loc_cGrEsto = ALLTRIM(THIS.this_cGrupoEstoque)        && SigMvHst.Estos
        loc_cGrCont = ALLTRIM(THIS.this_cContaEstoque)        && SigMvHst.Grupos
        loc_cGrProd = ALLTRIM(THIS.this_cGrupoProduto)        && SigCdPro.Cgrus
        loc_cMoed   = ALLTRIM(THIS.this_cCdMoeda)
        loc_cEmpr   = ALLTRIM(THIS.this_cCdEmpresa)
        loc_cForn   = ALLTRIM(THIS.this_cFornecedor)
        loc_nTipVal = THIS.this_nTipoValor

        *-- Periodo - equivalente aos literais {^...} do legado (Max com
        *-- 01/01/1900 quando a data nao foi informada): inicio do dia
        *-- inicial, fim do dia final e fim do dia SEGUINTE ao final (usado
        *-- so na 2a consulta de saldo, a "atual")
        loc_dDatIni = MAX(loc_dDatIni, CTOD("01/01/1900"))
        loc_dDatFin = MAX(loc_dDatFin, CTOD("01/01/1900"))
        loc_tDatIniIni = DATETIME(YEAR(loc_dDatIni), MONTH(loc_dDatIni), DAY(loc_dDatIni), 0, 0, 0)
        loc_tDatFinFim = DATETIME(YEAR(loc_dDatFin), MONTH(loc_dDatFin), DAY(loc_dDatFin), 23, 59, 59)
        loc_tDatAtuFim = DATETIME(YEAR(loc_dDatFin + 1), MONTH(loc_dDatFin + 1), DAY(loc_dDatFin + 1), 23, 59, 59)

        *-- Textos de cabecalho do relatorio (Tempo.titulo1/titulo2/periodo)
        loc_cTit1 = "Movimenta" + CHR(231) + CHR(227) + "o por Grupo"
        loc_cTit2 = IIF(EMPTY(loc_cEmpr), "", ALLTRIM(loc_cEmpr) + " - " + ALLTRIM(loc_cNEmp))
        IF EMPTY(loc_cTit2)
            loc_cTit2 = loc_cTit2 + IIF(EMPTY(loc_cMoed), "", ALLTRIM(loc_cMoed) + " - " + ALLTRIM(THIS.this_cDsMoeda))
        ELSE
            loc_cTit2 = loc_cTit2 + IIF(EMPTY(loc_cMoed), "", " - " + ALLTRIM(loc_cMoed) + " - " + ALLTRIM(THIS.this_cDsMoeda))
        ENDIF
        loc_cTit2 = loc_cTit2 + ;
            IIF(EMPTY(loc_cGrEsto), "", CHR(13) + ALLTRIM(loc_cGrEsto) + " - " + ALLTRIM(THIS.this_cGrupoEstoqueDesc)) + ;
            IIF(EMPTY(loc_cGrCont), "", CHR(13) + ALLTRIM(loc_cGrCont) + " - " + ALLTRIM(THIS.this_cContaEstoqueDesc)) + ;
            IIF(EMPTY(loc_cGrProd), "", CHR(13) + ALLTRIM(loc_cGrProd) + " - " + ALLTRIM(THIS.this_cGrupoProdutoDesc)) + ;
            CHR(13) + IIF(loc_nTipVal = 1, "Pre" + CHR(231) + "o de Custo", ;
                IIF(loc_nTipVal = 2, "Pre" + CHR(231) + "o de Venda", "Pre" + CHR(231) + "o M" + CHR(233) + "dio")) + ;
            CHR(13) + IIF(EMPTY(loc_cForn), "", ALLTRIM(loc_cForn) + " - " + ALLTRIM(THIS.this_cDesFornecedor))
        loc_cPeri = "Per" + CHR(237) + "odo : " + DTOC(loc_dDatIni) + " " + CHR(224) + " " + DTOC(loc_dDatFin)

        THIS.this_cTitulo1      = loc_cTit1
        THIS.this_cTitulo2      = loc_cTit2
        THIS.this_cPeriodoTexto = loc_cPeri

        *-- Faixa de Empresa+Conta(Grupos)+Estoque (SigMvHst.EmpGruEsts char(23)
        *-- = Emps(3)+Grupos(10)+Estos(10)) - filtro vazio abre a faixa inteira.
        *-- PADR explicito (regra #42 - chave posicional): o TextBox do filtro
        *-- nao chega com padding fixo como no legado
        loc_cEmpIni = IIF(!EMPTY(loc_cEmpr), PADR(loc_cEmpr, 3), SPACE(3))
        loc_cEmpFim = IIF(!EMPTY(loc_cEmpr), PADR(loc_cEmpr, 3), REPLICATE(CHR(254), 3))
        loc_cGruIni = IIF(!EMPTY(loc_cGrCont), PADR(loc_cGrCont, 10), SPACE(10))
        loc_cGruFim = IIF(!EMPTY(loc_cGrCont), PADR(loc_cGrCont, 10), REPLICATE(CHR(254), 10))
        loc_cEstIni = IIF(!EMPTY(loc_cGrEsto), PADR(loc_cGrEsto, 10), SPACE(10))
        loc_cEstFim = IIF(!EMPTY(loc_cGrEsto), PADR(loc_cGrEsto, 10), REPLICATE(CHR(254), 10))
        loc_cChaveIni = loc_cEmpIni + loc_cGruIni + loc_cEstIni
        loc_cChaveFim = loc_cEmpFim + loc_cGruFim + loc_cEstFim

        WAIT WINDOW "Aguarde! Selecionando as movimenta" + CHR(231) + CHR(245) + "es..." NOWAIT

        *-- Movimentacoes do periodo (SigMvHst) - equivalente ao TmpHis legado
        IF USED("cursor_4c_SigremgrHis")
            USE IN cursor_4c_SigremgrHis
        ENDIF
        loc_cSQL = "SELECT emps, grupos, estos, cpros, opers, qtds, moedmeds, moedas," + ;
            " unitmeds, datas, sqtds FROM SigMvHst" + ;
            " WHERE cpros BETWEEN " + EscaparSQL(SPACE(14)) + " AND " + EscaparSQL(REPLICATE(CHR(254), 14)) + ;
            " AND empgruests BETWEEN " + EscaparSQL(loc_cChaveIni) + " AND " + EscaparSQL(loc_cChaveFim) + ;
            " AND datas BETWEEN " + FormatarDataSQL(loc_tDatIniIni) + " AND " + FormatarDataSQL(loc_tDatFinFim)
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrHis")
        WAIT CLEAR
        IF loc_nResultado < 1
            THIS.this_cMensagemErro = "Erro ao selecionar as movimenta" + CHR(231) + CHR(245) + "es."
            RETURN .F.
        ENDIF
        SELECT cursor_4c_SigremgrHis
        INDEX ON cpros TAG cpros

        WAIT WINDOW "Aguarde! Selecionando os produtos..." NOWAIT

        *-- Produtos da faixa/grupo/fornecedor informados - equivalente ao
        *-- TmpPro legado
        IF USED("cursor_4c_SigremgrPro")
            USE IN cursor_4c_SigremgrPro
        ENDIF
        loc_cSQL = "SELECT cpros, dpros, cgrus, pcuss, pvens FROM SigCdPro" + ;
            " WHERE cpros BETWEEN " + EscaparSQL(SPACE(14)) + " AND " + EscaparSQL(REPLICATE(CHR(254), 14))
        IF !EMPTY(loc_cGrProd)
            loc_cSQL = loc_cSQL + " AND cgrus = " + EscaparSQL(loc_cGrProd)
        ENDIF
        IF !EMPTY(loc_cForn)
            loc_cSQL = loc_cSQL + " AND ifors = " + EscaparSQL(loc_cForn)
        ENDIF
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrPro")
        WAIT CLEAR
        IF loc_nResultado < 1
            THIS.this_cMensagemErro = "Erro ao selecionar os produtos."
            RETURN .F.
        ENDIF
        SELECT cursor_4c_SigremgrPro
        INDEX ON cpros TAG cpros

        WAIT WINDOW "Aguarde! Processando registros..." NOWAIT

        *-- Totaliza entrada/saida por Empresa+Conta+Estoque+GrupoProduto+
        *-- Produto (equivalente ao TempHis legado)
        IF USED("cursor_4c_SigremgrAgr")
            USE IN cursor_4c_SigremgrAgr
        ENDIF
        SELECT a.emps, a.grupos, a.estos, b.cgrus, a.cpros, ;
                MAX(b.dpros) AS dpros, SUM(IIF(a.opers = "E", a.qtds, 0)) AS entrada, ;
                SUM(IIF(a.opers = "E", 0, a.qtds)) AS saida, ;
                MAX(IIF(m.loc_nTipVal = 3, a.moedmeds, a.moedas)) AS moedas, ;
                MAX(IIF(m.loc_nTipVal = 1, b.pcuss, IIF(m.loc_nTipVal = 2, b.pvens, a.unitmeds))) AS unitario, ;
                000000000.000 AS salantes, 000000000.000 AS salatus, SPACE(40) AS nomeemp, ;
                SPACE(40) AS periodo, SPACE(132) AS titulo1, SPACE(132) AS titulo2 ;
            FROM cursor_4c_SigremgrHis a, cursor_4c_SigremgrPro b ;
            WHERE a.cpros = b.cpros ;
            GROUP BY 1, 2, 3, 4, 5 ;
            ORDER BY 1, 2, 3, 4, 5 ;
            INTO CURSOR cursor_4c_SigremgrAgr

        *-- Cursor final por Produto (um registro por cpros) - mesmo nome do
        *-- legado ("Tempo" = THIS.this_cCursorDados), consumido pelo FRX
        IF USED("Tempo")
            USE IN Tempo
        ENDIF
        SELECT cpros, MAX(emps) AS emps, MAX(grupos) AS grupos, MAX(estos) AS estos, MAX(cgrus) AS cgrus, ;
                MAX(dpros) AS dpros, SPACE(40) AS rclis, SUM(entrada) AS entrada, SUM(saida) AS saida, ;
                MAX(moedas) AS moedas, MAX(unitario) AS unitario, MAX(salantes) AS salantes, MAX(salatus) AS salatus, ;
                MAX(nomeemp) AS nomeemp, MAX(periodo) AS periodo, MAX(titulo1) AS titulo1, MAX(titulo2) AS titulo2 ;
            FROM cursor_4c_SigremgrAgr ;
            GROUP BY cpros ;
            ORDER BY 1, 2, 3, 4, 5 ;
            INTO CURSOR Tempo READWRITE

        SELECT Tempo
        INDEX ON emps + grupos + estos + cgrus + cpros TAG cods
        GO TOP

        *-- Recalcula saldo anterior/atual por produto - o sistema novo eh
        *-- SEMPRE SQL Server (gnConnHandle); o ramo "foxpro" (tabela DBF
        *-- local) do legado nao se aplica e foi omitido
        loc_oBarra = CREATEOBJECT("fwprogressbar", "Aguarde! Recalculando Saldos...", RECCOUNT("Tempo"))
        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Show()
        ENDIF

        SELECT Tempo
        SCAN
            loc_cEmps     = Tempo.emps
            loc_cGrupos   = Tempo.grupos
            loc_cEstos    = Tempo.estos
            loc_cCpros    = Tempo.cpros
            loc_cMoedaLnh = Tempo.moedas
            loc_nUnitario = Tempo.unitario
            loc_nSalAnt   = 0
            loc_nSalAtu   = 0

            IF VARTYPE(loc_oBarra) = "O"
                loc_oBarra.SubTitulo.Caption = ALLTRIM(loc_cCpros) + " : " + ALLTRIM(Tempo.dpros)
                loc_oBarra.Update(.T.)
            ENDIF

            *-- Saldo ANTERIOR - ultimo registro com Datas < inicio do periodo
            IF USED("cursor_4c_SigremgrHisAnt")
                USE IN cursor_4c_SigremgrHisAnt
            ENDIF
            loc_cSQL = "SELECT TOP 1 empgruests, cpros, cidchaves, sqtds FROM SigMvHst" + ;
                " WHERE empgruests = " + EscaparSQL(PADR(loc_cEmps, 3) + PADR(loc_cGrupos, 10) + PADR(loc_cEstos, 10)) + ;
                " AND cpros = " + EscaparSQL(loc_cCpros) + ;
                " AND datas < " + FormatarDataSQL(loc_tDatIniIni) + ;
                " ORDER BY empgruests ASC, cpros ASC, cidchaves DESC"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrHisAnt")
            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "Erro ao calcular o saldo anterior."
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                SELECT Tempo
                RETURN .F.
            ENDIF
            SELECT cursor_4c_SigremgrHisAnt
            GO TOP
            IF !EOF()
                loc_nSalAnt = sqtds
            ENDIF

            *-- Saldo ATUAL - ultimo registro com Datas < fim do dia SEGUINTE
            *-- ao final do periodo
            IF USED("cursor_4c_SigremgrHisAtu")
                USE IN cursor_4c_SigremgrHisAtu
            ENDIF
            loc_cSQL = "SELECT TOP 1 empgruests, cpros, cidchaves, sqtds FROM SigMvHst" + ;
                " WHERE empgruests = " + EscaparSQL(PADR(loc_cEmps, 3) + PADR(loc_cGrupos, 10) + PADR(loc_cEstos, 10)) + ;
                " AND cpros = " + EscaparSQL(loc_cCpros) + ;
                " AND datas < " + FormatarDataSQL(loc_tDatAtuFim) + ;
                " ORDER BY empgruests ASC, cpros ASC, cidchaves DESC"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrHisAtu")
            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "Erro ao calcular o saldo atual."
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                SELECT Tempo
                RETURN .F.
            ENDIF
            SELECT cursor_4c_SigremgrHisAtu
            GO TOP
            IF !EOF()
                loc_nSalAtu = sqtds
            ENDIF

            *-- Conversao de moeda: cotacao de hoje da moeda da linha sobre a
            *-- cotacao, na data final do periodo, da moeda escolhida no filtro
            loc_nCotE = THIS.CarregarCambio(loc_cMoedaLnh, DATE())
            loc_nCotC = THIS.CarregarCambio(loc_cMoed, loc_dDatFin)
            loc_nUnitario = ROUND(loc_nUnitario * loc_nCotE / loc_nCotC, 2)

            SELECT Tempo
            REPLACE salantes WITH loc_nSalAnt, ;
                    salatus  WITH loc_nSalAtu, ;
                    unitario WITH loc_nUnitario, ;
                    nomeemp  WITH loc_cNEmp, ;
                    periodo  WITH loc_cPeri, ;
                    titulo1  WITH loc_cTit1, ;
                    titulo2  WITH loc_cTit2
        ENDSCAN

        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Complete(.T.)
            loc_oBarra.Release()
        ENDIF

        SELECT Tempo
        GO TOP

        *-- Cursor-empty guard (Pattern #167) - sem isto, loc_lSucesso=.T. com
        *-- Tempo vazio faria o REPORT FORM renderizar preview em branco, sem
        *-- mensagem nenhuma para o usuario
        IF RECCOUNT("Tempo") = 0
            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
            loc_lSucesso = .F.
        ELSE
            loc_lSucesso = .T.
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * CarregarCambio - Retorna a cotacao da moeda na data informada.
    *   Equivalente a fBuscarCotacao(moeda, data, poDataMgr) do legado (nao
    *   portado). Usa cursores SigCdCot/SigCdMoe carregados sob demanda, no
    *   mesmo padrao do sigrem3sBO.CarregarCambio.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarCambio(par_cMoeda, par_dData)
        LOCAL loc_nCotacao, loc_cMoeda, loc_dData, loc_cSQL, loc_nResultado, loc_oErro
        loc_nCotacao = 0
        loc_cMoeda   = ALLTRIM(par_cMoeda)
        loc_dData    = IIF(EMPTY(par_dData), DATE(), par_dData)

        IF EMPTY(loc_cMoeda)
            RETURN 1
        ENDIF

        TRY
            IF !USED("cursor_4c_SigremgrMoe")
                loc_cSQL = "SELECT cmoes, cotas FROM SigCdMoe"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrMoe")
                IF loc_nResultado > 0
                    SELECT cursor_4c_SigremgrMoe
                    INDEX ON cmoes TAG cmoes
                ENDIF
            ENDIF

            IF !USED("cursor_4c_SigremgrCot")
                loc_cSQL = "SELECT cmoes, datas, valos FROM SigCdCot"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrCot")
                IF loc_nResultado > 0
                    SELECT cursor_4c_SigremgrCot
                    INDEX ON cmoes + DTOS(datas) TAG cmoedata
                ENDIF
            ENDIF

            IF USED("cursor_4c_SigremgrMoe")
                SELECT cursor_4c_SigremgrMoe
                SET ORDER TO cmoes
                IF SEEK(loc_cMoeda) AND cotas <> 0
                    IF USED("cursor_4c_SigremgrCot")
                        SELECT cursor_4c_SigremgrCot
                        SET ORDER TO cmoedata DESCENDING
                        SET NEAR ON
                        SEEK loc_cMoeda + DTOS(loc_dData)
                        SET NEAR OFF
                        IF !EOF() AND ALLTRIM(cmoes) = loc_cMoeda
                            loc_nCotacao = valos
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            SET NEAR OFF
        ENDTRY

        RETURN IIF(loc_nCotacao = 0, 1, loc_nCotacao)
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela
    *--------------------------------------------------------------------------
    FUNCTION Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    IF FILE(THIS.this_cFRXPath)
                        SELECT (THIS.this_cCursorDados)
                        GO TOP
                        THIS.ReportFormIsolado(THIS.this_cFRXPath, "PREVIEW")
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado: " + THIS.this_cFRXPath
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio com dialogo de selecao de impressora
    *--------------------------------------------------------------------------
    FUNCTION Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    IF FILE(THIS.this_cFRXPath)
                        SELECT (THIS.this_cCursorDados)
                        GO TOP
                        THIS.ReportFormIsolado(THIS.this_cFRXPath, "PRINTER_PROMPT")
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado: " + THIS.this_cFRXPath
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio para arquivo ASCII (.xls)
    *--------------------------------------------------------------------------
    FUNCTION GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    IF FILE(THIS.this_cFRXPath)
                        SELECT (THIS.this_cCursorDados)
                        GO TOP
                        loc_cArquivo = SYS(5) + CURDIR() + "SigReMgr_" + ;
                            STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                        THIS.ReportFormIsolado(THIS.this_cFRXPath, "ASCII", loc_cArquivo)
                        IF FILE(loc_cArquivo)
                            MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                        ENDIF
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado: " + THIS.this_cFRXPath
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a mensagem do ultimo erro ocorrido
    *--------------------------------------------------------------------------
    FUNCTION ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDFUNC

    *--------------------------------------------------------------------------
    * Destroy - Fecha todos os cursores abertos pelo relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_aCursores, loc_nI
        loc_aCursores = "cursor_4c_SigremgrEmp,cursor_4c_SigremgrPam,cursor_4c_SigremgrHis," + ;
            "cursor_4c_SigremgrPro,cursor_4c_SigremgrAgr,Tempo,cursor_4c_SigremgrHisAnt," + ;
            "cursor_4c_SigremgrHisAtu,cursor_4c_SigremgrMoe,cursor_4c_SigremgrCot"
        FOR loc_nI = 1 TO GETWORDCOUNT(loc_aCursores, ",")
            IF USED(GETWORDNUM(loc_aCursores, loc_nI, ","))
                USE IN (GETWORDNUM(loc_aCursores, loc_nI, ","))
            ENDIF
        ENDFOR
        DODEFAULT()
    ENDPROC


    *--------------------------------------------------------------------------
    * Visualizar - Exibe relatorio em preview na tela (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        PREVIEW NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime relatorio com dialogo de impressora (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO PRINTER PROMPT NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta relatorio para arquivo ASCII (Excel) (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "SIGREMGR_" + ;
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

ENDDEFINE

