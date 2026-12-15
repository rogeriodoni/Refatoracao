# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (5)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'USUARIOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, ICLIS, JOBS, USUARS, GRUPOS, INATIVAS, EMPS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'PROGRAMAS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, ICLIS, JOBS, USUARS, GRUPOS, INATIVAS, EMPS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CEMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, ICLIS, JOBS, USUARS, GRUPOS, INATIVAS, EMPS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DOPES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, ICLIS, JOBS, USUARS, GRUPOS, INATIVAS, EMPS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DEPO' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, ICLIS, JOBS, USUARS, GRUPOS, INATIVAS, EMPS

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
lcUpdate = [Update SigMvCab Set Vends = ']+lcVndNew+[' Where EmpDopNums = ']+lcEdn+[' ]
If llOk And Thisform.poDataMgr.SqlExecute(lcUpdate) < 1
	Messagebox('Favor reinicializar o processo !!!',16,'Falha na Conexão (Update)')
	Messagebox('Favor reinicializar o processo.',16,'Falha na Conexão (Update)')
	lcSql = [Select a.iclis,a.rclis,a.grupos,a.situas,a.Cpfs,a.inativas,a.ContaMats,a.Emps ] + ;
			[From SigCdCli a ] + ;  
			[Inner Join SigCdGcr b On a.Grupos = b.Codigos  ] + ;
			[And a.IClis Not In (Select Distinct c.Jobs From SigCdAcJ c ] + ;
									[Where c.Jobs Not In (Select Distinct d.Jobs From SigCdAcJ d Where d.Usuars = ']+This.Value+[')))) ] + ;
	=ThisForm.Podatamgr.Sqlexecute(lcsql,'CrSigVends')
	Select CrSigVends
	If Seek(This.Value,'CrSigVends','Iclis')

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGMDVND.prg) - TRECHOS RELEVANTES PARA PASS SQL (2566 linhas total):

*-- Linhas 100 a 124:
100: *   - SIGMDVND.getVndNew.Valid (consulta propria, sem funcao global):
101: *     ValidarVndNewLostFocus() + VndNewKeyPress() +
102: *     AbrirLookupVendedorNovo() + MontarSQLVendedores() - TRANSCRICAO
103: *     LITERAL (regra #17) do SELECT + INNER JOIN SigCdGcr + subconsulta de
104: *     acesso por Job em SigCdAcJ que o dump declara, incluindo o filtro
105: *     THIS.this_cGrupoPadraoVendedores (SigCdPam.grpadvens, carregado na
106: *     Fase 3 por CarregarParametrosSistema). O legado usa This.Value (o
107: *     PROPRIO codigo em validacao) no "d.Usuars = ..." - nao o usuario
108: *     logado - e isso e TRANSCRITO como esta, sem "corrigir" para Usuar.
109: *     Sem picker generico (par_cTabela): a consulta tem JOIN, entao o
110: *     lookup usa a API manual do FormBuscaAuxiliar (CREATEOBJECT sem
111: *     parametros + DefinirCursor + Mostrar - regra #37 fallback manual),
112: *     reproduzindo as 5 colunas do fwbuscaint legado (Iclis/Rclis/grupos/
113: *     Cpfs/Situas).
114: *
115: *   Universo vazio (0 vendedores no grupo padrao, ou nenhuma empresa/
116: *   operacao liberada) NAO eh erro: o campo digitado NUNCA eh apagado nem
117: *   avisado - so o picker abre (regra #50), igual ao legado (Seek +
118: *   fwBuscaSel/fwbuscaint, sem MessageBox).
119: *
120: * ENTREGUE NESTA FASE (7/8) - os eventos principais dos BOTOES, isto eh o
121: * Click dos TRES botoes que o legado tem (nao existem Incluir / Alterar /
122: * Visualizar / Excluir: o SCX herda de "form" generico, nao de frmcadastro,
123: * e nao ha barra CRUD nenhuma a portar - inventa-la violaria o PILAR 1):
124: *

*-- Linhas 141 a 166:
141: *   - BtnCarregarClick()         -> botao "...": localiza a movimentacao pela
142: *     chave POSICIONAL (BO.BuscarMovimento) e joga SigMvCab.vends em
143: *     txt_4c_VndAnt.
144: *   - BtnProcessarClick()        -> validacoes + confirmacao + log + UPDATE
145: *     de SigMvCab.vends + auditoria + commit/rollback (BO.Atualizar) +
146: *     mensagens e reset do legado.
147: *   - BtnCancelarClick()         -> THIS.Release() (ThisForm.Release legado);
148: *     Cancel = .T. no Buttons(2) faz o ESC cair aqui.
149: *
150: *   DIVERGENCIA DELIBERADA (documentada em BtnProcessarClick): o legado
151: *   dispara o UPDATE sem conferir se a chave existe, e um UPDATE que afeta
152: *   ZERO linha devolve sucesso - quem clicasse em Processar sem usar o "..."
153: *   veria "Gravacao Realizada." sem nada gravado. Aqui a movimentacao eh
154: *   localizada antes, com a MESMA consulta e a MESMA mensagem do proprio
155: *   botao "..." do legado.
156: *
157: * ENTREGUE NESTA FASE (8/8) - os eventos AUXILIARES que faltavam e a
158: * consolidacao final do arquivo:
159: *
160: *   - ConfigurarEventos()        -> + os TRES BINDEVENT de
161: *     "InteractiveChange" (txt_4c_Emps / txt_4c_Dopes / txt_4c_Numes).
162: *   - EmpsInteractiveChange()    -> SIGMDVND.getEmps.InteractiveChange:
163: *     limpa Operacao + Numero + Antigo + Novo.
164: *   - DopesInteractiveChange()   -> SIGMDVND.getDopes.InteractiveChange:
165: *     limpa Numero + Antigo + Novo.
166: *   - NumesInteractiveChange()   -> SIGMDVND.getNumes.InteractiveChange:

*-- Linhas 442 a 460:
442:     *       Return .f.
443:     *   EndIf
444:     *
445:     * O SELECT propriamente dito mora no BO (SIGMDVNDBO.CarregarParametros);
446:     * aqui ficam a decisao de abrir ou nao a tela e as duas mensagens, com os
447:     * textos do legado. Metodo PUBLIC porque o harness chama de fora.
448:     *==========================================================================
449:         LOCAL loc_lSucesso
450:         loc_lSucesso = .F.
451: 
452:         *-- Sem conexao real (teste automatizado / validacao de UI) nao ha
453:         *-- parametro a ler: a tela pode ser montada e inspecionada.
454:         IF (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
455:            (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)
456:             RETURN .T.
457:         ENDIF
458: 
459:         IF THIS.this_oBusinessObject.CarregarParametros()
460:             THIS.this_cGrupoPadraoVendedores = ;

*-- Linhas 1066 a 1084:
1066:             *-- MaxLength nos dois campos plain textbox, mas a coluna destino
1067:             *-- eh char(10) e o legado so escreve aqui valores lidos de
1068:             *-- SigCdCli.iclis char(10) - o limite nao muda comportamento
1069:             *-- nenhum alcancavel pelo usuario e evita truncamento no UPDATE
1070:             *-- (regra #19).
1071:             THIS.AddObject("txt_4c_VndAnt", "TextBox")
1072:             WITH THIS.txt_4c_VndAnt
1073:                 .FontName      = "Verdana"
1074:                 .FontSize      = 8
1075:                 .Value         = ""
1076:                 .MaxLength     = 10
1077:                 .Top           = 151
1078:                 .Left          = 104
1079:                 .Height        = 21
1080:                 .Width         = 95
1081:                 .SpecialEffect = 1
1082:                 .ReadOnly      = .T.
1083:                 .TabStop       = .F.
1084:                 .Visible       = .T.

*-- Linhas 1223 a 1257:
1223:         *-- limpam, em cascata, tudo o que depende do campo alterado.
1224:         *--
1225:         *-- O evento eh "InteractiveChange" e nao "KeyPress": ele dispara a
1226:         *-- cada alteracao INTERATIVA do conteudo (digitacao, colagem, Delete),
1227:         *-- que eh exatamente o gatilho do legado, e NAO dispara quando o
1228:         *-- proprio codigo atribui .Value - por isso um handler pode limpar o
1229:         *-- campo do outro sem disparar a cascata do vizinho em recursao.
1230:         *--
1231:         *-- Handler de InteractiveChange NAO recebe parametro (ao contrario de
1232:         *-- KeyPress, que exige par_nKeyCode + par_nShiftAltCtrl - regra #3) e
1233:         *-- precisa ser PUBLIC para o BINDEVENT alcancar.
1234:         BINDEVENT(THIS.txt_4c_Emps, "InteractiveChange", THIS, "EmpsInteractiveChange")
1235:         BINDEVENT(THIS.txt_4c_Dopes, "InteractiveChange", THIS, "DopesInteractiveChange")
1236:         BINDEVENT(THIS.txt_4c_Numes, "InteractiveChange", THIS, "NumesInteractiveChange")
1237:     ENDPROC
1238: 
1239:     *==========================================================================
1240:     PROTECTED FUNCTION ConexaoAtiva()
1241:     *==========================================================================
1242:     * A conexao global existe e esta valida? SQLEXEC com handle invalido NAO
1243:     * devolve -1: dispara EXCECAO, e em modo de teste / validacao de UI
1244:     * gnConnHandle vale -1 ou 0. Todo caminho que consulta o banco para os
1245:     * lookups passa por aqui primeiro.
1246:     *==========================================================================
1247:         RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
1248:     ENDFUNC
1249: 
1250:     *==========================================================================
1251:     PROTECTED FUNCTION ObterUsuarioLogado()
1252:     *==========================================================================
1253:     * Equivalente ao PUBLIC "Usuar" do legado Fortyus (gc_4c_UsuarioLogado no
1254:     * sistema novo). PADR em 10 como o proprio fAcessoEmpresa/fAcessoMovmto
1255:     * fazem com pUsu (SigCdAcE.usuarios, SigCdAcU.usuarios e
1256:     * SigCdAcG.usuarios sao char(10)).
1257:     *==========================================================================

*-- Linhas 1268 a 1286:
1268:     * restricoes do legado:
1269:     *   1) SigCdPam.BlqmEmps ligado -> so a empresa corrente
1270:     *      (go_4c_Sistema.cCodEmpresa, equivalente ao _Empr do legado);
1271:     *   2) universo = SigCdEmp INNER JOIN SigCdAcE por Usuarios; se o
1272:     *      usuario NAO tem linha nenhuma em SigCdAcE (Reccount < 1) ou eh
1273:     *      4CONTROL, o legado reconsulta SigCdEmp INTEIRA - acesso
1274:     *      irrestrito.
1275:     *
1276:     * BlqmEmps eh coluna "bit": chega ora Logico ora Numerico conforme o
1277:     * driver, por isso ConverterParaLogico (regra #13) em vez de comparar
1278:     * com 1.
1279:     *
1280:     * Devolve FRAGMENTO de WHERE (sem a palavra WHERE): o 9o argumento do
1281:     * FormBuscaAuxiliar o envolve em " AND (...)" (contrato do
1282:     * par_cFiltro). String vazia = nenhuma restricao.
1283:     *==========================================================================
1284:         LOCAL loc_cUsu, loc_cFiltro, loc_cEmpLogada, loc_nTotal
1285: 
1286:         loc_cFiltro = ""

*-- Linhas 1293 a 1396:
1293:                 USE IN cursor_4c_AcsPam
1294:             ENDIF
1295: 
1296:             IF SQLEXEC(gnConnHandle, "SELECT blqmemps FROM SigCdPam", "cursor_4c_AcsPam") > 0 ;
1297:                     AND USED("cursor_4c_AcsPam") AND RECCOUNT("cursor_4c_AcsPam") > 0
1298:                 SELECT cursor_4c_AcsPam
1299:                 GO TOP
1300:                 IF ConverterParaLogico(cursor_4c_AcsPam.blqmemps)
1301:                     loc_cEmpLogada = ""
1302:                     IF TYPE("go_4c_Sistema.cCodEmpresa") = "C"
1303:                         loc_cEmpLogada = ALLTRIM(go_4c_Sistema.cCodEmpresa)
1304:                     ENDIF
1305:                     IF !EMPTY(loc_cEmpLogada)
1306:                         loc_cFiltro = "cemps = " + EscaparSQL(loc_cEmpLogada)
1307:                     ENDIF
1308:                 ENDIF
1309:             ENDIF
1310: 
1311:             IF USED("cursor_4c_AcsPam")
1312:                 USE IN cursor_4c_AcsPam
1313:             ENDIF
1314: 
1315:             *-- 2) acesso por usuario em SigCdAcE (4CONTROL = acesso total)
1316:             IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
1317:                 IF USED("cursor_4c_AcsEmp")
1318:                     USE IN cursor_4c_AcsEmp
1319:                 ENDIF
1320: 
1321:                 IF SQLEXEC(gnConnHandle, ;
1322:                         "SELECT COUNT(*) AS nreg FROM SigCdAcE WHERE usuarios = " + EscaparSQL(loc_cUsu), ;
1323:                         "cursor_4c_AcsEmp") > 0 AND USED("cursor_4c_AcsEmp") ;
1324:                         AND RECCOUNT("cursor_4c_AcsEmp") > 0
1325:                     SELECT cursor_4c_AcsEmp
1326:                     GO TOP
1327:                     loc_nTotal = NVL(cursor_4c_AcsEmp.nreg, 0)
1328: 
1329:                     *-- Reccount < 1 no legado = usuario sem restricao cadastrada
1330:                     IF loc_nTotal > 0
1331:                         loc_cFiltro = loc_cFiltro + IIF(EMPTY(loc_cFiltro), "", " AND ") + ;
1332:                             "cemps IN (SELECT b.emps FROM SigCdAcE b WHERE b.usuarios = " + ;
1333:                             EscaparSQL(loc_cUsu) + ")"
1334:                     ENDIF
1335:                 ENDIF
1336: 
1337:                 IF USED("cursor_4c_AcsEmp")
1338:                     USE IN cursor_4c_AcsEmp
1339:                 ENDIF
1340:             ENDIF
1341:         ENDIF
1342: 
1343:         RETURN loc_cFiltro
1344:     ENDFUNC
1345: 
1346:     *==========================================================================
1347:     PROTECTED FUNCTION ObterFiltroAcessoMovimento()
1348:     *==========================================================================
1349:     * UNIVERSO de operacoes que o usuario pode escolher, transcrito de
1350:     * fAcessoMovmto (Framework\sigacess.PRG:508):
1351:     *   - 4CONTROL -> Select Dopes From SigCdOpe (todas);
1352:     *   - demais   -> as operacoes cujo NDopes esta entre os "Programas"
1353:     *     que o usuario tem em SigCdAcU, UNIDAS as que vem do GRUPO do
1354:     *     usuario (SigCdAcU com Usuarios = Space(10) ligado por
1355:     *     SigCdAcG.Grupos).
1356:     * O legado monta isso em dois cursores + Union All; aqui as duas
1357:     * listas viram duas subconsultas IN ligadas por OR - mesmo conjunto de
1358:     * operacoes, sem as linhas duplicadas que o Union All podia produzir.
1359:     *
1360:     * Devolve FRAGMENTO de WHERE (sem WHERE); o OR fica seguro porque tanto
1361:     * o FormBuscaAuxiliar quanto a consulta de validacao envolvem o
1362:     * fragmento em parenteses proprios.
1363:     *==========================================================================
1364:         LOCAL loc_cUsu, loc_cFiltro
1365: 
1366:         loc_cFiltro = ""
1367: 
1368:         IF THIS.ConexaoAtiva()
1369:             loc_cUsu = THIS.ObterUsuarioLogado()
1370: 
1371:             IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
1372:                 loc_cFiltro = "STR(ndopes, 16, 0) IN (" + ;
1373:                     "SELECT DISTINCT STR(CAST(b.programas AS numeric(16, 0)), 16, 0) " + ;
1374:                     "FROM SigCdAcU b " + ;
1375:                     "WHERE b.programas LIKE '0%' AND ISNUMERIC(b.programas) = 1 " + ;
1376:                     "AND b.usuarios = " + EscaparSQL(loc_cUsu) + ")" + ;
1377:                     " OR STR(ndopes, 16, 0) IN (" + ;
1378:                     "SELECT DISTINCT STR(CAST(c.programas AS numeric(16, 0)), 16, 0) " + ;
1379:                     "FROM SigCdAcU c " + ;
1380:                     "INNER JOIN SigCdAcG d ON d.grupos = c.grupos AND d.usuarios = " + ;
1381:                     EscaparSQL(loc_cUsu) + " " + ;
1382:                     "WHERE c.programas LIKE '0%' AND ISNUMERIC(c.programas) = 1 " + ;
1383:                     "AND c.usuarios = SPACE(10))"
1384:             ENDIF
1385:         ENDIF
1386: 
1387:         RETURN loc_cFiltro
1388:     ENDFUNC
1389: 
1390:     *==========================================================================
1391:     PROCEDURE ValidarEmpsLostFocus()
1392:     *==========================================================================
1393:     * SIGMDVND.getEmps.Valid = fAcessoEmpresa(Usuar, 'C', This.Value, This).
1394:     * fAcessoEmpresa NAO foi portada: no modo LOOKUP a substituicao canonica
1395:     * eh consulta exata em SigCdEmp (chave Cemps) + FormBuscaAuxiliar quando
1396:     * o codigo nao casa - exatamente o que o legado faz com Seek +

*-- Linhas 1436 a 1461:
1436:         ENDIF
1437: 
1438:         loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
1439:         loc_cSQL    = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
1440:                       EscaparSQL(loc_cCodigo) + ;
1441:                       IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")
1442: 
1443:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpsVal")
1444: 
1445:         IF loc_nResultado > 0 AND USED("cursor_4c_EmpsVal") AND RECCOUNT("cursor_4c_EmpsVal") > 0
1446:             SELECT cursor_4c_EmpsVal
1447:             GO TOP
1448:             THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_EmpsVal.cemps)
1449:         ELSE
1450:             THIS.AbrirLookupEmps()
1451:         ENDIF
1452: 
1453:         IF USED("cursor_4c_EmpsVal")
1454:             USE IN cursor_4c_EmpsVal
1455:         ENDIF
1456: 
1457:         THIS.this_cUltimoEmpsValidado = ALLTRIM(THIS.txt_4c_Emps.Value)
1458:     ENDPROC
1459: 
1460:     *==========================================================================
1461:     PROCEDURE EmpsKeyPress(par_nKeyCode, par_nShiftAltCtrl)

*-- Linhas 1514 a 1532:
1514:                 ENDIF
1515: 
1516:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmps")
1517:                     SELECT cursor_4c_BuscaEmps
1518:                     THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_BuscaEmps.Cemps)
1519:                 ENDIF
1520: 
1521:                 loc_oBusca.Release()
1522:             ENDIF
1523: 
1524:             IF USED("cursor_4c_BuscaEmps")
1525:                 USE IN cursor_4c_BuscaEmps
1526:             ENDIF
1527:         CATCH TO loc_oErro
1528:             MsgErro(loc_oErro.Message + CHR(13) + ;
1529:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1530:                     "Procedure: " + loc_oErro.Procedure, "Erro na busca de Empresa")
1531:         ENDTRY
1532: 

*-- Linhas 1578 a 1603:
1578:         ENDIF
1579: 
1580:         loc_cFiltro = THIS.ObterFiltroAcessoMovimento()
1581:         loc_cSQL    = "SELECT dopes FROM SigCdOpe WHERE dopes = " + ;
1582:                       EscaparSQL(loc_cCodigo) + ;
1583:                       IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")
1584: 
1585:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DopesVal")
1586: 
1587:         IF loc_nResultado > 0 AND USED("cursor_4c_DopesVal") AND RECCOUNT("cursor_4c_DopesVal") > 0
1588:             SELECT cursor_4c_DopesVal
1589:             GO TOP
1590:             THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_DopesVal.dopes)
1591:         ELSE
1592:             THIS.AbrirLookupDopes()
1593:         ENDIF
1594: 
1595:         IF USED("cursor_4c_DopesVal")
1596:             USE IN cursor_4c_DopesVal
1597:         ENDIF
1598: 
1599:         THIS.this_cUltimoDopesValidado = ALLTRIM(THIS.txt_4c_Dopes.Value)
1600:     ENDPROC
1601: 
1602:     *==========================================================================
1603:     PROCEDURE DopesKeyPress(par_nKeyCode, par_nShiftAltCtrl)

*-- Linhas 1645 a 1663:
1645:                 ENDIF
1646: 
1647:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDopes")
1648:                     SELECT cursor_4c_BuscaDopes
1649:                     THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaDopes.Dopes)
1650:                 ENDIF
1651: 
1652:                 loc_oBusca.Release()
1653:             ENDIF
1654: 
1655:             IF USED("cursor_4c_BuscaDopes")
1656:                 USE IN cursor_4c_BuscaDopes
1657:             ENDIF
1658:         CATCH TO loc_oErro
1659:             MsgErro(loc_oErro.Message + CHR(13) + ;
1660:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1661:                     "Procedure: " + loc_oErro.Procedure, ;
1662:                     "Erro na busca de Movimenta" + CHR(231) + CHR(227) + "o")
1663:         ENDTRY

*-- Linhas 1669 a 1725:
1669:     PROTECTED FUNCTION MontarSQLVendedores(par_cCodigoFiltro, par_cIclisExato)
1670:     *==========================================================================
1671:     * Transcricao LITERAL (regra #17) de SIGMDVND.getVndNew.Valid - so os
1672:     * nomes de variavel mudam, a formula (SELECT, JOIN e a subconsulta de
1673:     * acesso por Job) eh exatamente a do dump:
1674:     *
1675:     *   Select a.iclis,a.rclis,a.grupos,a.situas,a.Cpfs,a.inativas,
1676:     *          a.ContaMats,a.Emps
1677:     *   From SigCdCli a
1678:     *   Inner Join SigCdGcr b On a.Grupos = b.Codigos
1679:     *   And (Not b.Coletors = 10 Or (b.Coletors = 10
1680:     *        And a.IClis Not In (Select Distinct c.Jobs From SigCdAcJ c
1681:     *            Where c.Jobs Not In (Select Distinct d.Jobs From SigCdAcJ d
1682:     *                Where d.Usuars = <par_cCodigoFiltro>))))
1683:     *   And a.grupos = <THIS.this_cGrupoPadraoVendedores>
1684:     *   And a.Inativas <> 2
1685:     *
1686:     * par_cCodigoFiltro eh o valor que o legado usa em
1687:     * "d.Usuars = ']+This.Value+['" - o PROPRIO codigo em validacao, NAO o
1688:     * usuario logado. Isso e preservado como esta no legado (nao "corrigido"
1689:     * para Usuar): a regra de negocio e do legado, nao desta migracao.
1690:     *
1691:     * par_cIclisExato (opcional): restringe a.iclis ao codigo exato, para o
1692:     * teste de "ja existe" em ValidarVndNewLostFocus(). Omitido, devolve o
1693:     * UNIVERSO completo (usado por AbrirLookupVendedorNovo(), equivalente ao
1694:     * browse do legado sobre o MESMO conjunto filtrado).
1695:     *==========================================================================
1696:         LOCAL loc_cSQL
1697: 
1698:         loc_cSQL = "SELECT a.iclis, a.rclis, a.grupos, a.situas, a.Cpfs, a.inativas, " + ;
1699:                    "a.ContaMats, a.Emps " + ;
1700:                    "FROM SigCdCli a " + ;
1701:                    "INNER JOIN SigCdGcr b ON a.Grupos = b.Codigos " + ;
1702:                    "AND (NOT b.Coletors = 10 OR (b.Coletors = 10 " + ;
1703:                    "AND a.IClis NOT IN (SELECT DISTINCT c.Jobs FROM SigCdAcJ c " + ;
1704:                    "WHERE c.Jobs NOT IN (SELECT DISTINCT d.Jobs FROM SigCdAcJ d " + ;
1705:                    "WHERE d.Usuars = " + EscaparSQL(par_cCodigoFiltro) + ")))) " + ;
1706:                    "AND a.grupos = " + EscaparSQL(THIS.this_cGrupoPadraoVendedores) + " " + ;
1707:                    "AND a.Inativas <> 2"
1708: 
1709:         IF VARTYPE(par_cIclisExato) = "C" AND !EMPTY(par_cIclisExato)
1710:             loc_cSQL = loc_cSQL + " AND a.iclis = " + EscaparSQL(par_cIclisExato)
1711:         ENDIF
1712: 
1713:         RETURN loc_cSQL
1714:     ENDFUNC
1715: 
1716:     *==========================================================================
1717:     PROCEDURE ValidarVndNewLostFocus()
1718:     *==========================================================================
1719:     * SIGMDVND.getVndNew.Valid: monta o universo (MontarSQLVendedores),
1720:     * tenta o match EXATO pelo codigo digitado e, achando, normaliza o
1721:     * .Value (igual ao legado: "If Seek(...) / This.Value = CrSigVends.
1722:     * Iclis"); nao achando, abre o picker sobre o MESMO universo
1723:     * (AbrirLookupVendedorNovo).
1724:     *
1725:     * Campo vazio: o legado faz "This.Value = []" e nao procura nada - sem

*-- Linhas 1756 a 1777:
1756: 
1757:         loc_cSQL = THIS.MontarSQLVendedores(loc_cCodigo, loc_cCodigo)
1758: 
1759:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
1760: 
1761:         IF loc_nResultado > 0 AND USED(loc_cCursor) AND RECCOUNT(loc_cCursor) > 0
1762:             SELECT (loc_cCursor)
1763:             GO TOP
1764:             THIS.txt_4c_VndNew.Value = ALLTRIM(EVALUATE(loc_cCursor + ".iclis"))
1765: 
1766:             IF USED(loc_cCursor)
1767:                 USE IN (loc_cCursor)
1768:             ENDIF
1769:         ELSE
1770:             IF USED(loc_cCursor)
1771:                 USE IN (loc_cCursor)
1772:             ENDIF
1773:             THIS.AbrirLookupVendedorNovo()
1774:         ENDIF
1775: 
1776:         THIS.this_cUltimoVndNewValidado = ALLTRIM(THIS.txt_4c_VndNew.Value)
1777:     ENDPROC

*-- Linhas 1793 a 1812:
1793:     * restricao de iclis - equivalente ao fwbuscaint('CrSigVends', ...) que
1794:     * o legado abre sobre a MESMA consulta, quando o Seek exato falha.
1795:     *
1796:     * A consulta tem JOIN (SigCdCli + SigCdGcr), entao nao cabe no modo
1797:     * "par_cTabela" do FormBuscaAuxiliar.Init (que gera um SELECT * FROM
1798:     * <tabela> simples) - usa-se a API manual (CREATEOBJECT sem parametros +
1799:     * DefinirCursor + Mostrar, regra #37 fallback), reproduzindo as 5
1800:     * colunas que o legado declara em mAddColuna (Iclis/Rclis/grupos/Cpfs/
1801:     * Situas). DefinirCursor ja cria as 2 primeiras colunas (Iclis/Rclis)
1802:     * com o titulo = nome do campo; sobrescritas aqui pelos titulos do
1803:     * dump ("Codigo"/"Descricao") via this_aColunas (propriedade publica).
1804:     *==========================================================================
1805:         LOCAL loc_cCodigo, loc_cSQL, loc_nResultado, loc_cCursor, loc_oBusca, loc_oErro
1806: 
1807:         IF THIS.this_lEmLookupVndNew
1808:             RETURN
1809:         ENDIF
1810: 
1811:         IF !THIS.ConexaoAtiva()
1812:             RETURN

*-- Linhas 1824 a 1842:
1824: 
1825:             loc_cSQL = THIS.MontarSQLVendedores(loc_cCodigo)
1826: 
1827:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
1828: 
1829:             IF loc_nResultado > 0 AND USED(loc_cCursor)
1830:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1831: 
1832:                 IF VARTYPE(loc_oBusca) = "O"
1833:                     loc_oBusca.DefinirCursor(loc_cCursor, "Iclis", "Rclis", "Vendedores")
1834:                     loc_oBusca.this_aColunas[1, 3] = "C" + CHR(243) + "digo"
1835:                     loc_oBusca.this_aColunas[2, 3] = "Descri" + CHR(231) + CHR(227) + "o"
1836:                     loc_oBusca.mAddColuna("grupos", "", "Grupo")
1837:                     loc_oBusca.mAddColuna("Cpfs", "", "CPF/CNPJ")
1838:                     loc_oBusca.mAddColuna("Situas", "", "Situa" + CHR(231) + CHR(227) + "o")
1839: 
1840:                     IF loc_oBusca.Mostrar()
1841:                         THIS.txt_4c_VndNew.Value = loc_oBusca.cCodigoSelecionado
1842:                     ENDIF

*-- Linhas 1933 a 1951:
1933:     * O legado CONFLUI "nao achei o registro" e "a consulta falhou" nesta
1934:     * mesma mensagem - o teste dele eh so Used/Reccount. Aqui a headline eh
1935:     * a mesma, mas quando a falha do BO NAO foi "nao localizada" (excecao,
1936:     * SQLEXEC < 0) o detalhe tecnico de this_cMensagemErro vai junto, em
1937:     * MsgErro: CATCH/falha nunca pode ficar silencioso (regra #9), e sem
1938:     * isso um erro de banco apareceria disfarcado de "operacao inexistente".
1939:     *==========================================================================
1940:         LOCAL loc_cCabecalho, loc_cDetalhe
1941: 
1942:         loc_cCabecalho = "A Opera" + CHR(231) + CHR(227) + "o Informada N" + ;
1943:                          CHR(227) + "o foi localizada!!!"
1944: 
1945:         loc_cDetalhe = ""
1946:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1947:             loc_cDetalhe = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cMensagemErro, ""))
1948:         ENDIF
1949: 
1950:         IF EMPTY(loc_cDetalhe) OR ("LOCALIZADA" $ UPPER(loc_cDetalhe))
1951:             MsgAviso(loc_cCabecalho, "Dados Incorretos")

*-- Linhas 2295 a 2313:
2295:         ENDIF
2296: 
2297:         *-- Sem conexao real (teste automatizado / validacao de UI) nao ha o
2298:         *-- que consultar: SQLEXEC com handle invalido dispara EXCECAO.
2299:         IF !THIS.ConexaoAtiva()
2300:             RETURN .F.
2301:         ENDIF
2302: 
2303:         IF !THIS.FormParaBO()
2304:             RETURN .F.
2305:         ENDIF
2306: 
2307:         TRY
2308:             loc_lAchou = THIS.this_oBusinessObject.BuscarMovimento()
2309: 
2310:             IF loc_lAchou
2311:                 THIS.BOParaForm()
2312:             ENDIF
2313:         CATCH TO loc_oErro

*-- Linhas 2372 a 2403:
2372:     *       Return .F.
2373:     *   Endif
2374:     *   =fGravarLog('T', [SIGMDVND], [ALTERAR], lcMsg, Usuar)
2375:     *   lcUpdate = [Update SigMvCab Set Vends = ']+lcVndNew+[' Where EmpDopNums = ']+lcEdn+[' ]
2376:     *   ... SqlExecute / Commit / Rollback ...
2377:     *   Messagebox([Gravacao Realizada.],0+64,[Aviso],5000)   ou
2378:     *   Messagebox('Favor reinicializar o processo.',16,'Falha na Conexao (Update)')
2379:     *   <limpa os cinco campos e volta o foco para getEmps>
2380:     *
2381:     * O log, o UPDATE, a auditoria e o commit/rollback estao em
2382:     * SIGMDVNDBO.Atualizar() (PUBLIC - regra #51); aqui ficam as validacoes,
2383:     * a confirmacao e as mensagens, com os textos do legado.
2384:     *
2385:     * MsgConfirma devolve LOGICAL (regra #7) - nunca comparar com 6.
2386:     *
2387:     * UMA divergencia DELIBERADA, documentada: o legado dispara o UPDATE sem
2388:     * conferir se a chave EXISTE, e SqlExecute devolve sucesso para um UPDATE
2389:     * que afetou ZERO linha - quem clicasse em Processar sem ter usado o "..."
2390:     * (ou com um numero inexistente) veria "Gravacao Realizada." sem nada ter
2391:     * sido gravado. Aqui a movimentacao eh LOCALIZADA antes (mesma consulta e
2392:     * MESMA mensagem do proprio botao "..." do legado), para nao reportar
2393:     * sucesso sem gravacao. Isso tambem garante que o "Anterior(...)" do log
2394:     * seja o vendedor REALMENTE gravado, e nao o campo de tela - que estaria
2395:     * vazio se o "..." nao tivesse sido acionado.
2396:     *
2397:     * O que NAO foi inventado: o legado nao exige vendedor NOVO preenchido
2398:     * (getVndNew.Valid aceita vazio e o devolve como []), e gravar vazio
2399:     * LIMPA o vendedor da movimentacao - SigMvCab.vends eh char(10) NOT NULL,
2400:     * entao string vazia eh valor valido. Acrescentar uma quarta validacao
2401:     * mudaria comportamento alcancavel pelo usuario (PILAR 1), por isso as
2402:     * guardas sao as TRES do legado e nada mais.
2403:     *

*-- Linhas 2465 a 2483:
2465:                 *-- quando a base NAO falou nada (regra #20).
2466:                 IF !loc_oBO.this_lErroExibido
2467:                     MsgErro("Favor reinicializar o processo.", ;
2468:                             "Falha na Conex" + CHR(227) + "o (Update)")
2469:                 ENDIF
2470:                 THIS.LimparCampos()
2471:                 THIS.txt_4c_Emps.SetFocus()
2472:         ENDCASE
2473:     ENDPROC
2474: 
2475:     *==========================================================================
2476:     PROCEDURE BtnCancelarClick()
2477:     *==========================================================================
2478:     * SIGMDVND.cntBotoes.btnSair.Click: ThisForm.Release - e nada mais (o
2479:     * legado nao pergunta nada nem desfaz nada: a gravacao do Processar ja
2480:     * commitou e nao ha edicao em curso em cursor algum).
2481:     *
2482:     * Buttons(2) tem Cancel = .T. (ver ConfigurarBotoes), entao o ESC dispara
2483:     * este mesmo Click - igual ao ToolTipText "[Esc] Encerrar" do legado.


### BO (C:\4c\projeto\app\classes\SIGMDVNDBO.prg):
*==============================================================================
* SIGMDVNDBO.prg
*
* Business Object para o form OPERACIONAL FormSIGMDVND ("Muda Vendedor").
*
* Funcao da tela (legado SIGMDVND.SCX): o usuario informa Empresa + Operacao
* (Movimentacao) + Numero, clica no botao "..." para CARREGAR o vendedor que
* esta gravado no movimento, informa o vendedor NOVO e clica em Processar para
* que o vendedor do movimento seja trocado.
*
* Tabela alterada: SigMvCab (coluna Vends char(10)), localizada pela chave
* POSICIONAL EmpDopNums char(29).
*
* Tabelas envolvidas:
*   SigMvCab  - cabecalho do movimento; coluna alterada (Vends)
*   SigCdPam  - parametros do sistema; GrPadVens = grupo padrao de vendedores
*   SigCdCli  - cadastro de contas; universo do lookup do vendedor novo
*   SigCdGcr  - grupos de conta; usado no INNER JOIN do lookup (Coletors)
*   SigCdAcJ  - acesso por job/usuario; subconsulta do lookup (Coletors = 10)
*   SigMvHst  - historico de movimento; cursor registrado pelo AddCursor do
*               Init legado (SigMvHst / CidChaves / CqSigMvHst)
*
* CHAVE POSICIONAL (CLAUDE.md regra #42): o legado monta
*   lcEdn = Padr(getEmps.Value, 3) + Padr(getDopes.Value, 20) + Str(getNumes.Value, 6)
* O padding FAZ PARTE da chave: 3 + 20 + 6 = 29 = SigMvCab.EmpDopNums char(29).
* PROIBIDO aplicar ALLTRIM nas PARTES - a chave encurta, o WHERE nunca casa e
* o UPDATE/SELECT devolve ZERO linha sem erro nenhum.
*==============================================================================

DEFINE CLASS SIGMDVNDBO AS BusinessBase

    *--------------------------------------------------------------------------
    * Campos da tela (SigMvCab)
    *--------------------------------------------------------------------------
    this_cEmps = ""                  && Empresa         - getEmps   / SigMvCab.emps  char(3)
    this_cDopes = ""                 && Movimentacao    - getDopes  / SigMvCab.dopes char(20)
    this_nNumes = 0                  && Numero          - getNumes  / SigMvCab.numes numeric(6,0)
    this_cVendedorAnterior = ""      && Vendedor Antigo - getVndAnt / SigMvCab.vends char(10) (somente leitura: When = .F. no legado)
    this_cVendedorNovo = ""          && Vendedor Novo   - getVndNew / valor gravado em SigMvCab.vends char(10)

    *--------------------------------------------------------------------------
    * Valores derivados
    *--------------------------------------------------------------------------
    this_cEmpDopNums = ""            && Chave posicional char(29) = PADR(Emps,3) + PADR(Dopes,20) + STR(Numes,6)
    this_cGrupoPadraoVendedores = "" && SigCdPam.GrPadVens char(10) - filtro obrigatorio do lookup de vendedor
    this_cRazaoVendedorNovo = ""     && SigCdCli.rclis char(50) do vendedor escolhido - exibicao do lookup, fora do UPDATE
    this_cMensagemLog = ""           && Texto do log de alteracao, no padrao do fGravarLog legado

    *--------------------------------------------------------------------------
    * Larguras das colunas no schema (origem da chave posicional).
    * Mantidas como propriedade para que a montagem da chave use o PADR com a
    * largura REAL da coluna, e para que a soma possa ser conferida contra os
    * 29 caracteres de SigMvCab.EmpDopNums.
    *--------------------------------------------------------------------------
    this_nTamEmps = 3                && SigMvCab.emps  char(3)
    this_nTamDopes = 20              && SigMvCab.dopes char(20)
    this_nTamNumes = 6               && STR(numes, 6) - SigMvCab.numes numeric(6,0)
    this_nTamChave = 29              && SigMvCab.empdopnums char(29) = 3 + 20 + 6

    *--------------------------------------------------------------------------
    * Estado
    *--------------------------------------------------------------------------
    this_lVendedorAnteriorCarregado = .F.  && .T. apos localizar o movimento e ler o vendedor atual
    this_lParametrosCarregados = .F.       && .T. apos ler SigCdPam.GrPadVens com sucesso

    *--------------------------------------------------------------------------
    * Cursores que este BO popula/consome (sem repetir literais no Form)
    *--------------------------------------------------------------------------
    this_cCursorParametros = "cursor_4c_Pam"          && LocalPam   - SigCdPam (GrPadVens)
    this_cCursorMovimento = "cursor_4c_MvCab"         && LocalMvCab - SigMvCab (Vends do movimento informado)
    this_cCursorVendedores = "cursor_4c_Vendedores"   && CrSigVends - universo do lookup de vendedor
    this_cCursorHistorico = "cursor_4c_Historico"     && CqSigMvHst - SigMvHst (AddCursor do Init legado)

    *--------------------------------------------------------------------------
    * Tabelas secundarias
    *--------------------------------------------------------------------------
    this_cTabelaHistorico = "SigMvHst"   && Tabela do AddCursor do Init legado
    this_cTabelaParametros = "SigCdPam"  && Parametros do sistema (GrPadVens)
    this_cTabelaContas = "SigCdCli"      && Cadastro de contas (universo do vendedor)

    *==========================================================================
    * Init - Construtor
    *
    * Nunca devolve .F.: no sistema novo o Form eh criado com CREATEOBJECT e um
    * Init de BO retornando .F. derruba a instanciacao do proprio Form. As
    * recusas do Init legado (sem conexao, GrPadVens vazio) sao condicoes de
    * AMBIENTE/dado, verificadas pelo Form no momento de usar, com a mensagem
    * em this_cMensagemErro.
    *==========================================================================
    PROCEDURE Init()
        DODEFAULT()

        *-- Nomes CORRETOS das propriedades herdadas de BusinessBase
        THIS.this_cTabela = "SigMvCab"
        THIS.this_cCampoChave = "EmpDopNums"

        RETURN .T.
    ENDPROC

    *==========================================================================
    * MontarChaveEmpDopNums - Monta a chave POSICIONAL de SigMvCab
    *
    *   par_cEmps  - codigo da empresa   (SigMvCab.emps  char(3))
    *   par_cDopes - codigo da operacao  (SigMvCab.dopes char(20))
    *   par_nNumes - numero do movimento (SigMvCab.numes numeric(6,0))
    *
    * Equivalente literal ao legado:
    *   Padr(getEmps.Value, 3) + Padr(getDopes.Value, 20) + Str(getNumes.Value, 6)
    *
    * O PADDING faz parte da chave (CLAUDE.md regra #42): aplicar ALLTRIM nas
    * partes produz chave curta que nunca casa com o valor gravado, e o
    * SELECT/UPDATE devolve ZERO linha em silencio. Argumento omitido cai na
    * propriedade correspondente do proprio BO.
    *==========================================================================
    FUNCTION MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_cChave

        loc_cEmps = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, THIS.this_cEmps)
        loc_cDopes = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, THIS.this_cDopes)
        loc_nNumes = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, THIS.this_nNumes)

        *-- PADR nas partes com a largura da COLUNA; STR fixo em 6 posicoes
        loc_cChave = PADR(loc_cEmps, THIS.this_nTamEmps) + ;
                     PADR(loc_cDopes, THIS.this_nTamDopes) + ;
                     STR(loc_nNumes, THIS.this_nTamNumes)

        RETURN loc_cChave
    ENDFUNC

    *==========================================================================
    * ObterChavePrimaria - Chave usada pela auditoria de BusinessBase
    *==========================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN THIS.MontarChaveEmpDopNums()
    ENDFUNC

    *==========================================================================
    * CarregarDoCursor - Mapeia as colunas do cursor_4c_MvCab (populado por
    * BuscarMovimento) para as propriedades de exibicao. O cursor so traz as
    * duas colunas que o legado le em CursorQuery('SigMvCab', 'LocalMvCab',
    * 'EmpDopNums', lcEdn, 'Vends') - a chave e o vendedor atual do movimento.
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cEmpDopNums = ALLTRIM(TratarNulo(empdopnums, ""))
            THIS.this_cVendedorAnterior = ALLTRIM(TratarNulo(vends, ""))

            THIS.this_lVendedorAnteriorCarregado = .T.
            THIS.this_lNovoRegistro = .F.
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BuscarMovimento - Localiza o movimento pela chave POSICIONAL e carrega
    * o vendedor atual (getVndAnt do legado). Equivalente a btnCarregar.Click:
    *
    *   lcEdn = Padr(getEmps.Value,3) + Padr(getDopes.Value,20) + Str(getNumes.Value,6)
    *   ThisForm.poDataMgr.CursorQuery('SigMvCab','LocalMvCab','EmpDopNums',lcEdn,'Vends')
    *   If Not Used('LocalMvCab') Or Reccount('LocalMvCab') < 1
    *       MessageBox('A Operacao Informada Nao foi localizada!!!', ...)
    *   Else
    *       getVndAnt.Value = LocalMvCab.Vends
    *
    * Metodo PUBLIC (regra #51): o Form chama direto, de fora do BO.
    *
    * Parametros omitidos reaproveitam o que ja estiver em this_cEmps/
    * this_cDopes/this_nNumes (chamada sem argumento, so para re-executar a
    * mesma busca).
    *==========================================================================
    FUNCTION BuscarMovimento(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cChave, loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        THIS.this_cMensagemErro = ""
        THIS.this_lVendedorAnteriorCarregado = .F.

        THIS.this_cEmps = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, THIS.this_cEmps)
        THIS.this_cDopes = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, THIS.this_cDopes)
        THIS.this_nNumes = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, THIS.this_nNumes)

        TRY
            loc_cChave = THIS.MontarChaveEmpDopNums()
            THIS.this_cEmpDopNums = loc_cChave

            IF USED(THIS.this_cCursorMovimento)
                USE IN (THIS.this_cCursorMovimento)
            ENDIF

            loc_cSQL = "SELECT empdopnums, vends FROM SigMvCab WHERE empdopnums = " + ;
                EscaparSQL(loc_cChave)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorMovimento)

            IF loc_nResultado > 0 AND USED(THIS.this_cCursorMovimento) AND ;
                    RECCOUNT(THIS.this_cCursorMovimento) > 0
                THIS.CarregarDoCursor(THIS.this_cCursorMovimento)
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + "o informada n" + ;
                    CHR(227) + "o foi localizada!!!"
            ENDIF

            IF USED(THIS.this_cCursorMovimento)
                USE IN (THIS.this_cCursorMovimento)
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * Atualizar - Grava a troca do vendedor (btnConfirmar.Click, linha a
    * linha):
    *   1) Log no padrao do fGravarLog legado (wrapper no-op - a auditoria de
    *      fato eh RegistrarAuditoria/LogAuditoria, abaixo)
    *   2) UPDATE SigMvCab SET Vends = <novo> WHERE EmpDopNums = <chave>
    *   3) RegistrarAuditoria("UPDATE") + commit, ou rollback em caso de falha
    *
    * Exige que BuscarMovimento() ja tenha localizado o movimento (o legado
    * so chega ao Update depois do botao "..." ter preenchido getVndAnt).
    * NUNCA RETURN dentro do TRY/CATCH (regra #1) - loc_lContinuar decide o
    * fluxo, e o commit/rollback eh definido uma unica vez no fim.
    *==========================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_lContinuar, loc_oErro, loc_cMsgLog

        loc_lSucesso = .F.

        IF !THIS.this_lVendedorAnteriorCarregado OR EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNums, "")))
            THIS.this_cMensagemErro = "A movimenta" + CHR(231) + CHR(227) + "o ainda n" + ;
                CHR(227) + "o foi localizada."
            RETURN .F.
        ENDIF

        loc_lContinuar = .T.

        TRY
            *-- 1) Log no padrao do legado: fGravarLog('T', 'SIGMDVND',
            *--    'ALTERAR', lcMsg, Usuar) (btnConfirmar.Click:618-620)
            loc_cMsgLog = "Vendedor : " + ALLTRIM(THIS.this_cEmpDopNums) + " *** Anterior(" + ;
                ALLTRIM(THIS.this_cVendedorAnterior) + "," + ALLTRIM(THIS.this_cVendedorNovo) + ") *** "
            THIS.this_cMensagemLog = loc_cMsgLog
            fGravarLog("T", "SIGMDVND", "ALTERAR", loc_cMsgLog, gc_4c_UsuarioLogado)

            *-- 2) UPDATE SigMvCab (btnConfirmar.Click:622)
            loc_cSQL = "UPDATE SigMvCab SET vends = " + EscaparSQL(THIS.this_cVendedorNovo) + ;
                " WHERE empdopnums = " + EscaparSQL(THIS.this_cEmpDopNums)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                    "vel gravar o vendedor:" + CHR(13) + CapturarErroSQL()
                MsgErro(THIS.this_cMensagemErro, "Erro SQL")
                THIS.this_lErroExibido = .T.
                loc_lContinuar = .F.
            ENDIF

            *-- 3) Auditoria + commit/rollback (btnConfirmar.Click:623-638)
            IF loc_lContinuar
                THIS.RegistrarAuditoria("UPDATE")
                SQLCOMMIT(gnConnHandle)
                THIS.this_cVendedorAnterior = THIS.this_cVendedorNovo
                loc_lSucesso = .T.
            ELSE
                SQLROLLBACK(gnConnHandle)
            ENDIF
        CATCH TO loc_oErro
            SQLROLLBACK(gnConnHandle)
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "Erro")
            THIS.this_lErroExibido = .T.
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarParametros - Le SigCdPam.grpadvens (grupo padrao de vendedores)
    *
    * Equivalente ao trecho final do Init legado:
    *   ThisForm.poDataMgr.CursorQuery([SigCdPam],[LocalPam],.f.,.f.,[GrPadVens])
    *   Go Top In LocalPam
    *   If Empty(LocalPam.GrPadVens) -> recusa a tela
    *
    * SigCdPam eh tabela de parametros de LINHA UNICA: nao leva WHERE Emps
    * (a coluna nao existe la). Devolve .T. quando a leitura TEVE SUCESSO -
    * grupo vazio eh dado valido lido com sucesso, e quem decide recusar a
    * tela eh o Form, com a mensagem do legado.
    *
    * Metodo PUBLIC (regra #51): o Form chama direto, de fora do BO.
    *==========================================================================
    FUNCTION CarregarParametros()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        THIS.this_cMensagemErro = ""
        THIS.this_lParametrosCarregados = .F.

        TRY
            IF USED(THIS.this_cCursorParametros)
                IF CURSORGETPROP("Buffering", THIS.this_cCursorParametros) > 1
                    TABLEREVERT(.T., THIS.this_cCursorParametros)
                ENDIF
                USE IN (THIS.this_cCursorParametros)
            ENDIF

            loc_cSQL = "SELECT grpadvens FROM SigCdPam"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorParametros)

            IF loc_nResultado > 0 AND USED(THIS.this_cCursorParametros) AND ;
                    RECCOUNT(THIS.this_cCursorParametros) > 0
                SELECT (THIS.this_cCursorParametros)
                GO TOP
                THIS.this_cGrupoPadraoVendedores = ALLTRIM(TratarNulo(grpadvens, ""))
                THIS.this_lParametrosCarregados = .T.
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!"
            ENDIF

            IF USED(THIS.this_cCursorParametros)
                USE IN (THIS.this_cCursorParametros)
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "Erro ao ler os par" + CHR(226) + ;
                    "metros do sistema (SigCdPam)")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *-- Inserir() NAO e sobrescrito: o legado (btnConfirmar.Click) so altera
    *-- o Vends de um SigMvCab que JA existe (localizado por BuscarMovimento) -
    *-- nunca cria um cabecalho de movimento novo. O comportamento herdado da
    *-- BusinessBase para Inserir() permanece o correto.

ENDDEFINE

*-- Fim de SIGMDVNDBO.prg

