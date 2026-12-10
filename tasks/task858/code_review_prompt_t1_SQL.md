# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (4)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'USUARIOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, CIDCHAVES
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'PROGRAMAS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, CIDCHAVES
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CEMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, CIDCHAVES
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DOPES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, CIDCHAVES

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
lcSql = [select top 1 cIdChaves from SigMvItp Where EmpDopNums = ']+lcEdn+[' order by cIdChaves ]
If llOk And Thisform.poDataMgr.SqlExecute(lcSql,[crTmpChave]) < 1
lcUpdate = [Update SigMvCab Set Valos = ]+Str(lnVlrNew,12,2)+[ Where EmpDopNums = ']+lcEdn+[' ]
If llOk And Thisform.poDataMgr.SqlExecute(lcUpdate) < 1
	Messagebox('Favor reinicializar o processo !!!',16,'Falha na Conexão (Update)')
lcUpdate = [Update SigMvItp Set totas = 0 Where EmpDopNums = ']+lcEdn+[' ]
If llOk And Thisform.poDataMgr.SqlExecute(lcUpdate) < 1
	Messagebox('Favor reinicializar o processo !!!',16,'Falha na Conexão (Update)')
lcUpdate = [Update SigMvItp Set totas = ]+Str(lnVlrNew,12,2)+[ Where EmpDopNums = ']+lcEdn+[' And cIdChaves = ']+lcChave+[' ]
If llOk And Thisform.poDataMgr.SqlExecute(lcUpdate) < 1
	Messagebox('Favor reinicializar o processo !!!',16,'Falha na Conexão (Update)')
lcUpdate = [Update SigMvPar Set Valos = ]+Str(lnVlrNew,12,2)+[ Where EmpDopNums = ']+lcEdn+[' ]
If llOk And Thisform.poDataMgr.SqlExecute(lcUpdate) < 1
	Messagebox('Favor reinicializar o processo !!!',16,'Falha na Conexão (Update)')
Select crSigMdVlr
	llOk = Thisform.poDataMgr.Update('crSigMdVlr')
	Messagebox('Favor reinicializar o processo.',16,'Falha na Conexão (Update)')

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGMDVLR.prg) - TRECHOS RELEVANTES PARA PASS SQL (1674 linhas total):

*-- Linhas 859 a 882:
859:                 USE IN cursor_4c_Pam
860:             ENDIF
861: 
862:             loc_cSQL = "SELECT opconsljs FROM SigCdPam"
863: 
864:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Pam")
865: 
866:             IF loc_nResultado > 0 AND USED("cursor_4c_Pam") AND RECCOUNT("cursor_4c_Pam") > 0
867:                 SELECT cursor_4c_Pam
868:                 GO TOP
869:                 THIS.this_oBusinessObject.this_cOpConsLJs = TratarNulo(cursor_4c_Pam.opconsljs, "")
870:                 THIS.txt_4c_Dopes.Value = ALLTRIM(THIS.this_oBusinessObject.this_cOpConsLJs)
871:                 THIS.txt_4c_Dopes.Refresh()
872:             ENDIF
873: 
874:             IF USED("cursor_4c_Pam")
875:                 USE IN cursor_4c_Pam
876:             ENDIF
877:         ENDIF
878:     ENDPROC
879: 
880:     *====================================================================
881:     * Activate - ".getEmps.SetFocus" do fim do Init legado. No Init do
882:     * form migrado a janela ainda nao esta visivel e SetFocus em controle

*-- Linhas 913 a 931:
913: 
914:     *====================================================================
915:     * ConexaoAtiva - a conexao global existe e esta valida?
916:     * SQLEXEC com handle invalido NAO devolve -1: dispara EXCECAO, e em
917:     * modo de teste / validacao de UI gnConnHandle vale -1. Todo caminho
918:     * que consulta o banco passa por aqui primeiro.
919:     *====================================================================
920:     PROTECTED FUNCTION ConexaoAtiva()
921:         RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
922:     ENDFUNC
923: 
924:     *====================================================================
925:     * ObterUsuarioLogado - equivalente ao PUBLIC "Usuar" do legado
926:     * Fortyus (gc_4c_UsuarioLogado no sistema novo). PADR em 10 como o
927:     * proprio fAcessoEmpresa/fAcessoMovmto fazem com pUsu
928:     * (SigCdAcE.usuarios, SigCdAcU.usuarios e SigCdAcG.usuarios sao
929:     * char(10)).
930:     *====================================================================
931:     PROTECTED FUNCTION ObterUsuarioLogado()

*-- Linhas 944 a 962:
944:     * Transcricao das duas restricoes do legado:
945:     *   1) SigCdPam.BlqmEmps ligado -> so a empresa corrente (_Empr do
946:     *      legado, que no sistema novo eh go_4c_Sistema.cCodEmpresa);
947:     *   2) universo = SigCdEmp INNER JOIN SigCdAcE por Usuarios; se o
948:     *      usuario NAO tem linha nenhuma em SigCdAcE (Reccount < 1) ou eh
949:     *      4CONTROL, o legado reconsulta SigCdEmp INTEIRA - ou seja,
950:     *      acesso irrestrito.
951:     * A clausula Ativas = 1 do legado NAO entra: ela so vale quando pAtv
952:     * eh passado, e este call site chama com 4 argumentos (pAtv ausente).
953:     *
954:     * BlqmEmps eh coluna "bit": chega ora Logico ora Numerico conforme o
955:     * driver, por isso ConverterParaLogico (regra #13) em vez de comparar
956:     * com 1.
957:     *
958:     * Devolve FRAGMENTO de WHERE (sem a palavra WHERE): o 9o argumento do
959:     * FormBuscaAuxiliar o envolve em " AND (...)" (contrato do
960:     * par_cFiltro). String vazia = nenhuma restricao.
961:     *====================================================================
962:     PROTECTED FUNCTION ObterFiltroAcessoEmpresa()

*-- Linhas 972 a 1044:
972:                 USE IN cursor_4c_AcsPam
973:             ENDIF
974: 
975:             IF SQLEXEC(gnConnHandle, "SELECT blqmemps FROM SigCdPam", "cursor_4c_AcsPam") > 0 ;
976:                     AND USED("cursor_4c_AcsPam") AND RECCOUNT("cursor_4c_AcsPam") > 0
977:                 SELECT cursor_4c_AcsPam
978:                 GO TOP
979:                 IF ConverterParaLogico(cursor_4c_AcsPam.blqmemps)
980:                     loc_cEmpLogada = ""
981:                     IF TYPE("go_4c_Sistema.cCodEmpresa") = "C"
982:                         loc_cEmpLogada = ALLTRIM(go_4c_Sistema.cCodEmpresa)
983:                     ENDIF
984:                     IF !EMPTY(loc_cEmpLogada)
985:                         loc_cFiltro = "cemps = " + EscaparSQL(loc_cEmpLogada)
986:                     ENDIF
987:                 ENDIF
988:             ENDIF
989: 
990:             IF USED("cursor_4c_AcsPam")
991:                 USE IN cursor_4c_AcsPam
992:             ENDIF
993: 
994:             *-- 2) acesso por usuario em SigCdAcE (4CONTROL = acesso total)
995:             IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
996:                 IF USED("cursor_4c_AcsEmp")
997:                     USE IN cursor_4c_AcsEmp
998:                 ENDIF
999: 
1000:                 IF SQLEXEC(gnConnHandle, ;
1001:                         "SELECT COUNT(*) AS nreg FROM SigCdAcE WHERE usuarios = " + EscaparSQL(loc_cUsu), ;
1002:                         "cursor_4c_AcsEmp") > 0 AND USED("cursor_4c_AcsEmp") ;
1003:                         AND RECCOUNT("cursor_4c_AcsEmp") > 0
1004:                     SELECT cursor_4c_AcsEmp
1005:                     GO TOP
1006:                     loc_nTotal = NVL(cursor_4c_AcsEmp.nreg, 0)
1007: 
1008:                     *-- Reccount < 1 no legado = usuario sem restricao cadastrada
1009:                     IF loc_nTotal > 0
1010:                         loc_cFiltro = loc_cFiltro + IIF(EMPTY(loc_cFiltro), "", " AND ") + ;
1011:                             "cemps IN (SELECT b.emps FROM SigCdAcE b WHERE b.usuarios = " + ;
1012:                             EscaparSQL(loc_cUsu) + ")"
1013:                     ENDIF
1014:                 ENDIF
1015: 
1016:                 IF USED("cursor_4c_AcsEmp")
1017:                     USE IN cursor_4c_AcsEmp
1018:                 ENDIF
1019:             ENDIF
1020:         ENDIF
1021: 
1022:         RETURN loc_cFiltro
1023:     ENDFUNC
1024: 
1025:     *====================================================================
1026:     * ObterFiltroAcessoMovimento - UNIVERSO de operacoes que o usuario
1027:     * pode escolher, transcrito de fAcessoMovmto
1028:     * (Framework\sigacess.PRG:508):
1029:     *   - 4CONTROL -> Select Dopes From SigCdOpe (todas);
1030:     *   - demais   -> as operacoes cujo NDopes esta entre os "Programas"
1031:     *     que o usuario tem em SigCdAcU, UNIDAS as que vem do GRUPO do
1032:     *     usuario (SigCdAcU com Usuarios = Space(10) ligado por
1033:     *     SigCdAcG.Grupos).
1034:     * O legado monta isso em dois cursores + Union All; aqui as duas
1035:     * listas viram duas subconsultas IN ligadas por OR - mesmo conjunto
1036:     * de operacoes, sem as linhas duplicadas que o Union All podia
1037:     * produzir.
1038:     *
1039:     * Devolve FRAGMENTO de WHERE (sem WHERE); o OR fica seguro porque
1040:     * tanto o FormBuscaAuxiliar quanto a consulta de validacao envolvem o
1041:     * fragmento em parenteses proprios.
1042:     *====================================================================
1043:     PROTECTED FUNCTION ObterFiltroAcessoMovimento()
1044:         LOCAL loc_cUsu, loc_cFiltro

*-- Linhas 1050 a 1076:
1050: 
1051:             IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
1052:                 loc_cFiltro = "STR(ndopes, 16, 0) IN (" + ;
1053:                     "SELECT DISTINCT STR(CAST(b.programas AS numeric(16, 0)), 16, 0) " + ;
1054:                     "FROM SigCdAcU b " + ;
1055:                     "WHERE b.programas LIKE '0%' AND ISNUMERIC(b.programas) = 1 " + ;
1056:                     "AND b.usuarios = " + EscaparSQL(loc_cUsu) + ")" + ;
1057:                     " OR STR(ndopes, 16, 0) IN (" + ;
1058:                     "SELECT DISTINCT STR(CAST(c.programas AS numeric(16, 0)), 16, 0) " + ;
1059:                     "FROM SigCdAcU c " + ;
1060:                     "INNER JOIN SigCdAcG d ON d.grupos = c.grupos AND d.usuarios = " + ;
1061:                     EscaparSQL(loc_cUsu) + " " + ;
1062:                     "WHERE c.programas LIKE '0%' AND ISNUMERIC(c.programas) = 1 " + ;
1063:                     "AND c.usuarios = SPACE(10))"
1064:             ENDIF
1065:         ENDIF
1066: 
1067:         RETURN loc_cFiltro
1068:     ENDFUNC
1069: 
1070:     *====================================================================
1071:     * ValidarEmpsLostFocus - SIGMDSTS.getEmps.Valid:
1072:     *     =fAcessoEmpresa(Usuar, 'C', This.Value, This)
1073:     * fAcessoEmpresa NAO foi portada para a nova arquitetura: no modo
1074:     * LOOKUP a substituicao canonica eh consulta exata em SigCdEmp (chave
1075:     * Cemps) + FormBuscaAuxiliar quando o codigo nao casa - exatamente o
1076:     * que o legado faz com Seek + fwBuscaSel sobre o universo filtrado

*-- Linhas 1117 a 1142:
1117:         ENDIF
1118: 
1119:         loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
1120:         loc_cSQL    = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
1121:                       EscaparSQL(loc_cCodigo) + ;
1122:                       IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")
1123: 
1124:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpsVal")
1125: 
1126:         IF loc_nResultado > 0 AND USED("cursor_4c_EmpsVal") AND RECCOUNT("cursor_4c_EmpsVal") > 0
1127:             SELECT cursor_4c_EmpsVal
1128:             GO TOP
1129:             THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_EmpsVal.cemps)
1130:         ELSE
1131:             THIS.AbrirLookupEmps()
1132:         ENDIF
1133: 
1134:         IF USED("cursor_4c_EmpsVal")
1135:             USE IN cursor_4c_EmpsVal
1136:         ENDIF
1137: 
1138:         THIS.this_cUltimoEmpsValidado = ALLTRIM(THIS.txt_4c_Emps.Value)
1139:     ENDPROC
1140: 
1141:     *====================================================================
1142:     * EmpsKeyPress - F4 abre o picker de Empresa direto. O teste da tecla

*-- Linhas 1197 a 1215:
1197:                 ENDIF
1198: 
1199:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmps")
1200:                     SELECT cursor_4c_BuscaEmps
1201:                     THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_BuscaEmps.Cemps)
1202:                 ENDIF
1203: 
1204:                 loc_oBusca.Release()
1205:             ENDIF
1206: 
1207:             IF USED("cursor_4c_BuscaEmps")
1208:                 USE IN cursor_4c_BuscaEmps
1209:             ENDIF
1210:         CATCH TO loc_oErro
1211:             MsgErro(loc_oErro.Message + CHR(13) + ;
1212:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1213:                     "Procedure: " + loc_oErro.Procedure, "Erro na busca de Empresa")
1214:         ENDTRY
1215: 

*-- Linhas 1263 a 1288:
1263:         ENDIF
1264: 
1265:         loc_cFiltro = THIS.ObterFiltroAcessoMovimento()
1266:         loc_cSQL    = "SELECT dopes FROM SigCdOpe WHERE dopes = " + ;
1267:                       EscaparSQL(loc_cCodigo) + ;
1268:                       IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")
1269: 
1270:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DopesVal")
1271: 
1272:         IF loc_nResultado > 0 AND USED("cursor_4c_DopesVal") AND RECCOUNT("cursor_4c_DopesVal") > 0
1273:             SELECT cursor_4c_DopesVal
1274:             GO TOP
1275:             THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_DopesVal.dopes)
1276:         ELSE
1277:             THIS.AbrirLookupDopes()
1278:         ENDIF
1279: 
1280:         IF USED("cursor_4c_DopesVal")
1281:             USE IN cursor_4c_DopesVal
1282:         ENDIF
1283: 
1284:         THIS.this_cUltimoDopesValidado = ALLTRIM(THIS.txt_4c_Dopes.Value)
1285:     ENDPROC
1286: 
1287:     *====================================================================
1288:     * DopesKeyPress - F4 (= -3, medido) abre o picker de Movimentacao.

*-- Linhas 1328 a 1346:
1328:                 ENDIF
1329: 
1330:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDopes")
1331:                     SELECT cursor_4c_BuscaDopes
1332:                     THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaDopes.Dopes)
1333:                 ENDIF
1334: 
1335:                 loc_oBusca.Release()
1336:             ENDIF
1337: 
1338:             IF USED("cursor_4c_BuscaDopes")
1339:                 USE IN cursor_4c_BuscaDopes
1340:             ENDIF
1341:         CATCH TO loc_oErro
1342:             MsgErro(loc_oErro.Message + CHR(13) + ;
1343:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1344:                     "Procedure: " + loc_oErro.Procedure, ;
1345:                     "Erro na busca de Movimenta" + CHR(231) + CHR(227) + "o")
1346:         ENDTRY

*-- Linhas 1424 a 1473:
1424:             USE IN cursor_4c_MvCab
1425:         ENDIF
1426: 
1427:         loc_cSQL = "SELECT TOP 1 valos FROM SigMvCab WHERE EmpDopNums = " + EscaparSQL(loc_cChave)
1428: 
1429:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_MvCab")
1430: 
1431:         IF loc_nResultado > 0 AND USED("cursor_4c_MvCab") AND RECCOUNT("cursor_4c_MvCab") > 0
1432:             SELECT cursor_4c_MvCab
1433:             GO TOP
1434:             THIS.txt_4c_VlrAnt.Value = NVL(cursor_4c_MvCab.valos, 0)
1435:             THIS.txt_4c_VlrAnt.Refresh()
1436:             THIS.txt_4c_VlrNew.SetFocus()
1437:         ELSE
1438:             MsgAviso("A Opera" + CHR(231) + CHR(227) + "o Informada N" + CHR(227) + "o foi localizada!!!", "Dados Incorretos")
1439:             THIS.txt_4c_Emps.SetFocus()
1440:         ENDIF
1441: 
1442:         IF USED("cursor_4c_MvCab")
1443:             USE IN cursor_4c_MvCab
1444:         ENDIF
1445:     ENDPROC
1446: 
1447:     *====================================================================
1448:     * BtnProcessarClick - SIGMDSTS.cntBotoes.btnConfirmar.Click:
1449:     * transcricao literal (regra #17) das mesmas tres validacoes do
1450:     * btnCarregar, da confirmacao e dos quatro UPDATE + um INSERT do
1451:     * legado, todos sob a MESMA chave posicional (EmpDopNums):
1452:     *   1) SigMvCab.Valos      <- Valor Novo
1453:     *   2) SigMvItp.totas = 0  (zera TODAS as parcelas da movimentacao)
1454:     *   3) SigMvItp.totas      <- Valor Novo, so na parcela cujo
1455:     *      cidchaves foi localizado pelo "select top 1 ... order by
1456:     *      cidchaves" (igual ao legado)
1457:     *   4) SigMvPar.Valos      <- Valor Novo
1458:     *   5) INSERT em SigMdVlr (log do ajuste) via SIGMDVLRBO.Inserir()
1459:     *
1460:     * SET STEP ON do legado (linha de debug do desenvolvedor, nao regra
1461:     * de negocio) e fGravarLog('T', 'SIGMDVLR', 'ALTERAR', ...) (retorno
1462:     * sempre descartado - utils\fgravarlog.prg documenta o wrapper como
1463:     * no-op; a auditoria do sistema novo e THIS.this_oBusinessObject.
1464:     * Inserir() -> RegistrarAuditoria, que ja cobre o log) NAO sao
1465:     * transcritos.
1466:     *
1467:     * A conexao nasce com Transactions = 2 (MANUAL - mesmo padrao de
1468:     * fGerUniqueKey em utils\functions.prg): os cinco comandos sao um
1469:     * commit/rollback so, equivalente ao Commit()/Rollback() do legado.
1470:     *====================================================================
1471:     PROCEDURE BtnProcessarClick()
1472:         LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_nVlrAnt, loc_nVlrNew, loc_cMotivo, ;
1473:               loc_cChave, loc_cChaveItem, loc_dData, loc_cSQL, loc_lOk, loc_lManual, loc_oErro

*-- Linhas 1514 a 1592:
1514: 
1515:         TRY
1516:             *-- Parcela (SigMvItp) cujo Totas sera atualizado - legado:
1517:             *-- select top 1 cIdChaves from SigMvItp Where EmpDopNums = lcEdn order by cIdChaves
1518:             IF USED("cursor_4c_MvItpChave")
1519:                 USE IN cursor_4c_MvItpChave
1520:             ENDIF
1521: 
1522:             loc_cSQL = "SELECT TOP 1 cidchaves FROM SigMvItp WHERE EmpDopNums = " + ;
1523:                 EscaparSQL(loc_cChave) + " ORDER BY cidchaves"
1524: 
1525:             IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_MvItpChave") < 1 ;
1526:                     OR !USED("cursor_4c_MvItpChave") OR RECCOUNT("cursor_4c_MvItpChave") < 1
1527:                 MsgErro("Favor reinicializar o processo !!!", "Falha na Conex" + CHR(227) + "o (crTmpChave)")
1528:                 loc_lOk = .F.
1529:             ELSE
1530:                 SELECT cursor_4c_MvItpChave
1531:                 GO TOP
1532:                 loc_cChaveItem = ALLTRIM(cursor_4c_MvItpChave.cidchaves)
1533:             ENDIF
1534: 
1535:             IF USED("cursor_4c_MvItpChave")
1536:                 USE IN cursor_4c_MvItpChave
1537:             ENDIF
1538: 
1539:             *-- Atualiza Valores
1540:             IF loc_lOk
1541:                 loc_cSQL = "UPDATE SigMvCab SET Valos = " + FormatarNumeroSQL(loc_nVlrNew, 2) + ;
1542:                     " WHERE EmpDopNums = " + EscaparSQL(loc_cChave)
1543:                 IF SQLEXEC(gnConnHandle, loc_cSQL) < 1
1544:                     MsgErro("Favor reinicializar o processo !!!", "Falha na Conex" + CHR(227) + "o (Update)")
1545:                     loc_lOk = .F.
1546:                 ENDIF
1547:             ENDIF
1548: 
1549:             IF loc_lOk
1550:                 loc_cSQL = "UPDATE SigMvItp SET totas = 0 WHERE EmpDopNums = " + EscaparSQL(loc_cChave)
1551:                 IF SQLEXEC(gnConnHandle, loc_cSQL) < 1
1552:                     MsgErro("Favor reinicializar o processo !!!", "Falha na Conex" + CHR(227) + "o (Update)")
1553:                     loc_lOk = .F.
1554:                 ENDIF
1555:             ENDIF
1556: 
1557:             IF loc_lOk
1558:                 loc_cSQL = "UPDATE SigMvItp SET totas = " + FormatarNumeroSQL(loc_nVlrNew, 2) + ;
1559:                     " WHERE EmpDopNums = " + EscaparSQL(loc_cChave) + ;
1560:                     " AND cidchaves = " + EscaparSQL(loc_cChaveItem)
1561:                 IF SQLEXEC(gnConnHandle, loc_cSQL) < 1
1562:                     MsgErro("Favor reinicializar o processo !!!", "Falha na Conex" + CHR(227) + "o (Update)")
1563:                     loc_lOk = .F.
1564:                 ENDIF
1565:             ENDIF
1566: 
1567:             IF loc_lOk
1568:                 loc_cSQL = "UPDATE SigMvPar SET Valos = " + FormatarNumeroSQL(loc_nVlrNew, 2) + ;
1569:                     " WHERE EmpDopNums = " + EscaparSQL(loc_cChave)
1570:                 IF SQLEXEC(gnConnHandle, loc_cSQL) < 1
1571:                     MsgErro("Favor reinicializar o processo !!!", "Falha na Conex" + CHR(227) + "o (Update)")
1572:                     loc_lOk = .F.
1573:                 ENDIF
1574:             ENDIF
1575: 
1576:             *-- Log da alteracao em SigMdVlr - equivalente ao Append Blank +
1577:             *-- Replace + Update('crSigMdVlr') do legado
1578:             IF loc_lOk
1579:                 THIS.this_oBusinessObject.this_cCidChaves  = fUniqueIds()
1580:                 THIS.this_oBusinessObject.this_cEmpDopNums = loc_cChave
1581:                 THIS.this_oBusinessObject.this_cMotivo     = loc_cMotivo
1582:                 THIS.this_oBusinessObject.this_cUsuars     = THIS.ObterUsuarioLogado()
1583:                 THIS.this_oBusinessObject.this_nValorAnt   = loc_nVlrAnt
1584:                 THIS.this_oBusinessObject.this_nValorNew   = loc_nVlrNew
1585:                 THIS.this_oBusinessObject.this_dData       = loc_dData
1586: 
1587:                 IF !THIS.this_oBusinessObject.Inserir()
1588:                     loc_lOk = .F.
1589:                 ENDIF
1590:             ENDIF
1591: 
1592:             IF loc_lManual

*-- Linhas 1609 a 1627:
1609:         IF loc_lOk
1610:             MsgInfo("Grava" + CHR(231) + CHR(227) + "o Realizada.", "Aviso")
1611:         ELSE
1612:             MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o (Update)")
1613:         ENDIF
1614: 
1615:         *-- Reset dos campos (legado: getEmps/getNumes/getVlrAnt/getVlrNew -
1616:         *-- NAO getDopes, que permanece com o valor-padrao de SigCdPam)
1617:         THIS.txt_4c_Emps.Value   = ""
1618:         THIS.txt_4c_Numes.Value  = 0
1619:         THIS.txt_4c_VlrAnt.Value = 0
1620:         THIS.txt_4c_VlrNew.Value = 0
1621: 
1622:         THIS.txt_4c_Emps.SetFocus()
1623:     ENDPROC
1624: 
1625:     *====================================================================
1626:     * BtnCancelarClick - SIGMDSTS.cntBotoes.btnSair.Click: ThisForm.Release.
1627:     * Cancel = .T. no Buttons(2) (ver ConfigurarBotoes) ja faz o ESC


### BO (C:\4c\projeto\app\classes\SIGMDVLRBO.prg):
*====================================================================
* SIGMDVLRBO.prg
*
* Business Object: Muda Valor
* Form legado de origem: SIGMDSTS (SIGMDVLR.SCX)
* Herda de: BusinessBase
*
* Tabela principal (log da alteracao): SigMdVlr
*   cidchaves  char(20)      NOT NULL  (PK)
*   data       datetime      NULL
*   empdopnums char(29)      NOT NULL
*   motivo     char(20)      NOT NULL
*   usuars     char(10)      NOT NULL
*   valorant   numeric(11,2) NOT NULL
*   valornew   numeric(11,2) NOT NULL
*
* Tabelas alteradas pelo processamento (btnConfirmar.Click do legado):
*   SigMvCab.valos  / SigMvItp.totas / SigMvPar.valos
*
* Tabela de parametros lida no Init: SigCdPam.opconsljs char(20)
*   (operacao padrao que o legado carrega em getDopes)
*
* BO completo: propriedades, Init(), MontarChaveEmpDopNums(),
* ObterChavePrimaria(), CarregarDoCursor(), Inserir() e Atualizar().
*====================================================================

DEFINE CLASS SIGMDVLRBO AS BusinessBase

    *----------------------------------------------------------------
    * Colunas da tabela SigMdVlr
    * Os nomes das propriedades espelham os nomes REAIS das colunas
    * (inclusive o sufixo "s"), para evitar divergencia Form x BO.
    *----------------------------------------------------------------

    *-- cidchaves char(20) NOT NULL - PK gerada por fUniqueIds()
    this_cCidChaves  = ""

    *-- empdopnums char(29) NOT NULL - chave POSICIONAL da movimentacao
    *-- Montada por THIS.MontarChaveEmpDopNums(): emps(3) + dopes(20) + numes(6)
    this_cEmpDopNums = ""

    *-- motivo char(20) NOT NULL - item escolhido no ComboBox cmbMotivos
    *-- Legado: RowSource "ORCAMENTO,DESC. FUNCIONARIO,RETORNO,GARANTIA,DESISTENCIA"
    *-- (o 1o item leva cedilha: ORCAMENTO -> "OR" + CHR(199) + "AMENTO")
    this_cMotivo     = ""

    *-- usuars char(10) NOT NULL - usuario logado (gc_4c_UsuarioLogado)
    this_cUsuars     = ""

    *-- valorant numeric(11,2) NOT NULL - valor ATUAL lido de SigMvCab.valos
    this_nValorAnt   = 0

    *-- valornew numeric(11,2) NOT NULL - valor NOVO digitado pelo usuario
    this_nValorNew   = 0

    *-- data datetime NULL - momento da alteracao (legado: _pData = Datetime())
    *-- O tipo DATETIME eh fixado no Init(); ver comentario naquele metodo.
    this_dData       = {}

    *----------------------------------------------------------------
    * Componentes da chave posicional (colunas de SigMvCab)
    * Nao sao colunas de SigMdVlr: existem para montar empdopnums e
    * para os UPDATE em SigMvCab / SigMvItp / SigMvPar.
    *----------------------------------------------------------------

    *-- SigMvCab.emps char(3) - codigo da empresa (getEmps)
    this_cEmps       = ""

    *-- SigMvCab.dopes char(20) - descricao/codigo da operacao (getDopes)
    this_cDopes      = ""

    *-- SigMvCab.numes numeric(6,0) - numero da movimentacao (getNumes)
    this_nNumes      = 0

    *----------------------------------------------------------------
    * Parametros do sistema
    *----------------------------------------------------------------

    *-- SigCdPam.opconsljs char(20) - operacao padrao exibida em getDopes
    *-- Legado: .poDataMgr.CursorQuery([SigCdPam],[crSigCdPam])
    *--         .getDopes.Value = crSigCdPam.opConsLJs
    this_cOpConsLJs  = ""

    *====================================================================
    * Init - Configura tabela, campo chave e estado inicial
    *
    * DODEFAULT() vem PRIMEIRO (BusinessBase.Init zera os flags de edicao);
    * o RETURN fica FORA do TRY/CATCH (regra #1 do CLAUDE.md).
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            DODEFAULT()

            THIS.this_cTabela     = "SigMdVlr"
            THIS.this_cCampoChave = "cidchaves"

            *-- Fixa o TIPO de this_dData como DATETIME desde a criacao do BO.
            *-- A coluna data eh datetime e o legado grava Datetime(); declarar
            *-- a propriedade com {} a deixaria DATE, e DATE x DATETIME no mesmo
            *-- campo eh a origem do erro 11 descrito na regra #16 do CLAUDE.md.
            *-- O valor definitivo eh reatribuido no momento do processamento.
            THIS.this_dData = DATETIME()

            *-- Usuario logado: o legado usa a PUBLIC Usuar do framework Fortyus
            IF TYPE("gc_4c_UsuarioLogado") = "C"
                THIS.this_cUsuars = ALLTRIM(gc_4c_UsuarioLogado)
            ENDIF

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            MostrarErro(loc_oErro, "SIGMDVLRBO.Init")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * MontarChaveEmpDopNums - Monta a chave POSICIONAL empdopnums
    *
    * Legado (btnConfirmar.Click e btnCarregar.Click):
    *   lcEdn = Padr(getEmps.Value, 3) + Padr(getDopes.Value, 20) + ;
    *           Str(getNumes.Value, 6)
    *
    * A chave eh POSICIONAL: 3 + 20 + 6 = 29 = a largura de empdopnums
    * char(29). O padding FAZ PARTE da chave - usar ALLTRIM nas partes
    * encurta a chave, o WHERE nao casa e o SELECT devolve ZERO linhas
    * SEM erro nenhum (regra #42 do CLAUDE.md). Por isso o PADR eh
    * explicito aqui e nao se confia no padding que o cursor trouxer.
    *
    * Os parametros sao opcionais: omitidos, valem as propriedades do BO.
    * REUSAR este metodo em todo WHERE/UPDATE por empdopnums - nao
    * remontar a chave no corpo de outro metodo.
    *====================================================================
    FUNCTION MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cEmps, loc_cDopes, loc_nNumes

        loc_cEmps  = IIF(VARTYPE(par_cEmps)  = "C", par_cEmps,  THIS.this_cEmps)
        loc_cDopes = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, THIS.this_cDopes)
        loc_nNumes = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, THIS.this_nNumes)

        RETURN PADR(loc_cEmps, 3) + PADR(loc_cDopes, 20) + STR(loc_nNumes, 6)
    ENDFUNC

    *====================================================================
    * ObterChavePrimaria - Chave primaria do registro, para a auditoria
    * PROTECTED porque a base tambem declara assim (regra #51): quem
    * chama eh RegistrarAuditoria, nunca o formulario.
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega as propriedades a partir do registro
    * corrente de crSigMdVlr (ou de outro alias que tenha as mesmas
    * colunas). REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar
    * os campos - campo NAO eh sintaxe valida em VFP9.
    *
    * Todas as colunas de SigMdVlr sao NOT NULL exceto "data" - por isso
    * so "data" usa um default proprio (DATETIME() ao inves de "C"/"N"
    * literal, que so vale como default de verdade quando o valor vem
    * nulo - regra: 2o argumento de TratarNulo() eh VALOR, nao tipo).
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(par_cAliasCursor) AND USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                THIS.this_cCidChaves  = TratarNulo(cidchaves,  "")
                THIS.this_cEmpDopNums = TratarNulo(empdopnums, "")
                THIS.this_cMotivo     = TratarNulo(motivo,     "")
                THIS.this_cUsuars     = TratarNulo(usuars,     "")
                THIS.this_nValorAnt   = TratarNulo(valorant,   0)
                THIS.this_nValorNew   = TratarNulo(valornew,   0)
                THIS.this_dData       = IIF(ISNULL(data), DATETIME(), data)

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MostrarErro(loc_oErro, "SIGMDVLRBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Grava o registro de log da alteracao em SigMdVlr
    * (equivalente ao "Select crSigMdVlr / Append Blank / Replace ... /
    * Update('crSigMdVlr')" do btnConfirmar.Click legado).
    *
    * CidChaves eh gerado aqui por fUniqueIds() quando ainda nao foi
    * atribuido - igual ao legado (regra #22: PK Fortyus NUNCA fica
    * vazia, senao o proximo INSERT colide no indice unico). EmpDopNums
    * eh remontado por MontarChaveEmpDopNums() quando ausente, para
    * reusar sempre o mesmo PADR (regra #42).
    *
    * Metodo PUBLIC de proposito (regra #51): este eh um form OPERACIONAL
    * e o botao Processar chama Inserir() direto, sem passar por
    * Salvar()/NovoRegistro().
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso

        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cCidChaves = fUniqueIds()
            ENDIF

            IF EMPTY(THIS.this_cEmpDopNums)
                THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums()
            ENDIF

            IF EMPTY(ALLTRIM(NVL(THIS.this_cUsuars, ""))) AND TYPE("gc_4c_UsuarioLogado") = "C"
                THIS.this_cUsuars = ALLTRIM(gc_4c_UsuarioLogado)
            ENDIF

            IF EMPTY(THIS.this_dData)
                THIS.this_dData = DATETIME()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigMdVlr (cidchaves, empdopnums, motivo, usuars, valorant, valornew, data)
                VALUES (
                    <<EscaparSQL(THIS.this_cCidChaves)>>,
                    <<EscaparSQL(THIS.this_cEmpDopNums)>>,
                    <<EscaparSQL(THIS.this_cMotivo)>>,
                    <<EscaparSQL(THIS.this_cUsuars)>>,
                    <<FormatarNumeroSQL(THIS.this_nValorAnt, 2)>>,
                    <<FormatarNumeroSQL(THIS.this_nValorNew, 2)>>,
                    <<FormatarDataSQL(THIS.this_dData)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao gravar o log de altera" + CHR(231) + CHR(227) + "o de valor:" + CHR(13) + CapturarErroSQL()
                MostrarErro(THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro ao inserir: " + loc_oErro.Message
            MostrarErro(loc_oErro, "SIGMDVLRBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza o registro de log ja gravado em SigMdVlr.
    *
    * O legado NUNCA atualiza SigMdVlr (cada alteracao gera um Append
    * Blank novo - a tabela eh so log), mas o metodo precisa existir com
    * logica real: BusinessBase.Salvar() chama Atualizar() sempre que
    * this_lNovoRegistro = .F., e o contrato da camada BO nao pode ficar
    * com o stub da base (que so devolve .F.).
    *
    * NUNCA RETURN dentro de TRY/CATCH (regra #1): a falta de chave usa
    * flag + IF para pular o bloco, com RETURN unico no fim do metodo.
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_lProsseguir

        loc_lSucesso    = .F.
        loc_lProsseguir = !EMPTY(THIS.this_cCidChaves)

        IF !loc_lProsseguir
            THIS.this_cMensagemErro = "Registro sem chave (cidchaves) para atualizar."
        ENDIF

        IF loc_lProsseguir
            TRY
                IF EMPTY(THIS.this_cEmpDopNums)
                    THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums()
                ENDIF

                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    UPDATE SigMdVlr
                    SET empdopnums = <<EscaparSQL(THIS.this_cEmpDopNums)>>,
                        motivo     = <<EscaparSQL(THIS.this_cMotivo)>>,
                        usuars     = <<EscaparSQL(THIS.this_cUsuars)>>,
                        valorant   = <<FormatarNumeroSQL(THIS.this_nValorAnt, 2)>>,
                        valornew   = <<FormatarNumeroSQL(THIS.this_nValorNew, 2)>>,
                        data       = <<FormatarDataSQL(THIS.this_dData)>>
                    WHERE cidchaves = <<EscaparSQL(THIS.this_cCidChaves)>>
                ENDTEXT

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("UPDATE")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Erro ao atualizar o log de altera" + CHR(231) + CHR(227) + "o de valor:" + CHR(13) + CapturarErroSQL()
                    MostrarErro(THIS.this_cMensagemErro, "Erro SQL")
                ENDIF

            CATCH TO loc_oErro
                THIS.this_cMensagemErro = "Erro ao atualizar: " + loc_oErro.Message
                MostrarErro(loc_oErro, "SIGMDVLRBO.Atualizar")
            ENDTRY
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

