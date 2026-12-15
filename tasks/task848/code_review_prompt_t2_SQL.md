# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (7)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'USUARIOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: SERVICOS, PESOS, ACESSO, GCTPINSTALAS, NUMPS, CODTGOPS, NOPS, GRVENDS, VENDS, EMPDOPNUMS, OPERS, CPROS, NCODIGOS, QTBAIXAS, PESMEDMTPR, CITENS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'GRUPOOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: SERVICOS, PESOS, ACESSO, GCTPINSTALAS, NUMPS, CODTGOPS, NOPS, GRVENDS, VENDS, EMPDOPNUMS, OPERS, CPROS, NCODIGOS, QTBAIXAS, PESMEDMTPR, CITENS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'GRUPODS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: SERVICOS, PESOS, ACESSO, GCTPINSTALAS, NUMPS, CODTGOPS, NOPS, GRVENDS, VENDS, EMPDOPNUMS, OPERS, CPROS, NCODIGOS, QTBAIXAS, PESMEDMTPR, CITENS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CONTAOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: SERVICOS, PESOS, ACESSO, GCTPINSTALAS, NUMPS, CODTGOPS, NOPS, GRVENDS, VENDS, EMPDOPNUMS, OPERS, CPROS, NCODIGOS, QTBAIXAS, PESMEDMTPR, CITENS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CONTADS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: SERVICOS, PESOS, ACESSO, GCTPINSTALAS, NUMPS, CODTGOPS, NOPS, GRVENDS, VENDS, EMPDOPNUMS, OPERS, CPROS, NCODIGOS, QTBAIXAS, PESMEDMTPR, CITENS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ICLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: SERVICOS, PESOS, ACESSO, GCTPINSTALAS, NUMPS, CODTGOPS, NOPS, GRVENDS, VENDS, EMPDOPNUMS, OPERS, CPROS, NCODIGOS, QTBAIXAS, PESMEDMTPR, CITENS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DO' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: SERVICOS, PESOS, ACESSO, GCTPINSTALAS, NUMPS, CODTGOPS, NOPS, GRVENDS, VENDS, EMPDOPNUMS, OPERS, CPROS, NCODIGOS, QTBAIXAS, PESMEDMTPR, CITENS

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
		lcQuery = [Select b.OpeGops, a.Dopes, a.NDopes, a.Servicos, a.CarcBars, a.DigEnves, a.Pesos, a.Opers, 0 as acesso, b.CodTgOps  ] + ;
				    [From SigCdOpe a Left Join SigOpCdd b On b.Dopes = a.Dopes ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'TmpOper2') < 1)
		Select TmpOper2
		Select * From TmpOper2 Into Cursor TmpOper ReadWrite
		Select TmpOper
		lcSql = [Select 0 as Acesso, * From SigInTgo ]
		If (ThisForm.poDataMgr.SqlExecute(lcSql, 'TmpTpGop') < 1)
		Select TmpTpGop
		Select * From TmpTpGop Where Acesso = 1 Into Cursor CrTmpTpGop ReadWrite
		Select CrTmpTpGop
If !IsEmpty( This.Value ) And !Seek( This.Value, 'TmpOper', 'Dopes' )
	lcSql = [Select Numps From SigOpPic Where Numps = ]+Str(This.Value)
	If (ThisForm.poDataMgr.SqlExecute(lcSql, 'TmpOpi') < 1)
Select TmpOper
	lcQuery = [Select a.Emps, a.Dopes, a.Numes, a.Datas, a.PrazoEnts, a.GrupoOs, ] + ;
		[From SigMvCab a ] + ;
	If (Thisform.poDataMgr.SqlExecute(lcQuery, 'TempEest') < 1)
	Select TempEest
		oProg.Update(.T.)
		Select TempEest
		lcQuery = [select a.empsubns + b.dopes + str(convert(Int,right(a.codigos,6)),6) EmpDopSubn, a.codigos ] + ;
			[From sigmvpec a ] + ;
			[Join sigcdope b on left(a.codigos,(len(a.codigos)-6)) = b.ndopes ] + ;
		If (Thisform.poDataMgr.SqlExecute(lcQuery, 'TempMvPec') < 1)
		Select TempMvPec
			lcQuery = [Select CPros, CItens, Qtds, QtBaixas, QtProds, Pesos, Emps, Dopes, Numes, Obs, Notas, Dpros, codbarras, Opers ]+;
				[From SigMvItn Where EmpDopNums = ']+lcEDNSubn+[' Order by Cpros]
			If (Thisform.poDataMgr.SqlExecute(lcQuery, 'TempEestI') < 1)
			Select TempEestI
				lcQuery = [Select CPros, CItens, Qtds, QtBaixas, QtProds, Pesos, Emps, Dopes, Numes, Obs, Notas, Dpros, codbarras, Opers ]+;
				[From SigMvItn ] + ;
				If (Thisform.poDataMgr.SqlExecute(lcQuery, 'localEesti') < 1)
				lcQuery = [Select Pesoms, Linhas, QtdCpnts, Dpros, MatPrincs From SigCdPro Where Cpros = ']+TempEestI.Cpros+[']
				If (Thisform.poDataMgr.SqlExecute(lcQuery, 'CrSigCdPro') < 1)
				lcQuery = [Select * ] + ;
					[From SigMvIts ] + ;
				If (Thisform.poDataMgr.SqlExecute(lcQuery, 'TempEsti2') < 1)
				Select TempEsti2
					Select TempEestI
						lcQuery = [Select Pesoms, Linhas, QtdCpnts, Dpros, MatPrincs From SigCdPro Where Cpros = ']+CrSigCdPro.MatPrincs+[' ]
						If (Thisform.poDataMgr.SqlExecute(lcQuery, 'CrMatPrin') < 1)
						Select CrMatPrin
						Insert Into TmpItens (Emps, Dopes, Numes, Cpros, Qtds, Saldo, Obs, Peso, Linhas, Citens, Notas, Dpros,Cbars,EmpDopSubn) ;
					Select TempEsti2
							Insert Into TmpItens (Emps, Dopes, Numes, Cpros, Qtds, Saldo, Obs, Peso, Linhas, ;
				Select TempEestI
			Select TempMvPec
			Insert Into TmpCabec (Flag, Emps, Dopes, Numes, Grupo, Conta, Grupov, Contav, ;
Select TmpCabec
Select TmpItens
Select TmpOper
If Not Empty(This.Value) And Not Seek(This.Value, 'crTmpTpGop', 'Codigos')

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigIdIsv.prg) - TRECHOS RELEVANTES PARA PASS SQL (2167 linhas total):

*-- Linhas 1078 a 1096:
1078:     * (linhas 1336-1351 do dump). O processamento pesado (filtragem das
1079:     * movimentacoes em aberto e montagem de TmpCabec/TmpItens) fica isolado
1080:     * em ExecutarProcessamento - metodo separado para nao misturar validacao
1081:     * de tela com a cascata de SQLEXEC.
1082:     *--------------------------------------------------------------------------
1083:     PROCEDURE BtnProcessarClick()
1084:         LOCAL loc_oBO
1085:         loc_oBO = THIS.this_oBusinessObject
1086: 
1087:         IF EMPTY(THIS.txt_4c_Previsao.Value)
1088:             MsgAviso("Data de Previs" + CHR(227) + "o deve ser preenchida!", "Aviso")
1089:             THIS.txt_4c_Previsao.SetFocus()
1090:             RETURN
1091:         ENDIF
1092: 
1093:         IF loc_oBO.this_nGeracaoAutomaticaOS = 2 AND THIS.cnt_4c_Op.txt_4c_NumeroOS.Value = 0
1094:             MsgAviso("O N" + CHR(250) + "mero da OS " + CHR(233) + " Manual e Deve Ser Preenchido!", "Aviso")
1095:             THIS.cnt_4c_Op.txt_4c_NumeroOS.SetFocus()
1096:             RETURN

*-- Linhas 1134 a 1163:
1134:     *
1135:     * ESCOPO (ver tambem o comentario no final de SigIdIsvBO.prg): o legado
1136:     * termina chamando "Do Form SigIdIse With ThisForm, ..." para EXIBIR e
1137:     * GRAVAR (TableUpdate) as OS geradas a partir de TmpCabec/TmpItens - esse
1138:     * form filho esta FORA do escopo desta task. Aqui a selecao/filtragem e
1139:     * TRANSCRITA por completo; o passo final (que no legado abre SigIdIse)
1140:     * fica como um resumo do resultado (contagem de cabecalhos/itens).
1141:     *--------------------------------------------------------------------------
1142:     PROCEDURE ExecutarProcessamento()
1143:         LOCAL loc_oBO, loc_oErro
1144:         LOCAL loc_dDataEmissaoIni, loc_dDataEmissaoFim, loc_dPrazoEntregaIni, loc_dPrazoEntregaFim
1145:         LOCAL loc_cOperacao, loc_nOperacaoIni, loc_nOperacaoFim
1146:         LOCAL loc_cGrupo, loc_cConta, loc_cGrupoVendedor, loc_cVendedor, loc_cUsuario, loc_cTipoGeracaoOS
1147:         LOCAL loc_dPDei, loc_dPDef, loc_dPDpi, loc_dPDpf, loc_cCondDatas, loc_cCondPrazo
1148:         LOCAL loc_cQuery, loc_nResultado, loc_cGrupoG, loc_cContaG, loc_nTPeso, loc_lProcessa
1149:         LOCAL loc_cEmpDopNum, loc_cEDNSubn, loc_nCodigos, loc_nPesos, loc_nCItens, loc_nItem
1150:         LOCAL loc_nBaixa, loc_nSaldo, loc_nPeso, loc_oProg
1151: 
1152:         loc_oBO = THIS.this_oBusinessObject
1153: 
1154:         *-- FONTE UNICA: o criterio vem das properties do BO, que
1155:         *-- BtnProcessarClick acabou de preencher com FormParaBO(). Reler os
1156:         *-- controles aqui criaria um segundo lugar por onde o criterio pode
1157:         *-- divergir (equivalente ao bloco _Dataei = Thisform.GetDataei.Value
1158:         *-- ... do Processar.Click legado, dump linhas 1355-1368).
1159:         loc_dDataEmissaoIni  = loc_oBO.this_dDataEmissaoIni
1160:         loc_dDataEmissaoFim  = loc_oBO.this_dDataEmissaoFim
1161:         loc_dPrazoEntregaIni = loc_oBO.this_dPrazoEntregaIni
1162:         loc_dPrazoEntregaFim = loc_oBO.this_dPrazoEntregaFim
1163:         loc_cOperacao        = loc_oBO.this_cOperacao

*-- Linhas 1183 a 1496:
1183:                 THIS.txt_4c_DataEmissaoIni.SetFocus()
1184:                 RETURN
1185:             ENDIF
1186:             loc_cCondDatas = "a.Datas BETWEEN " + FormatarDataSQL(loc_dPDei) + " AND " + FormatarDataSQL(loc_dPDef) + " AND "
1187:         ENDIF
1188: 
1189:         IF EMPTY(loc_dPrazoEntregaIni)
1190:             IF EMPTY(loc_dPrazoEntregaFim)
1191:                 loc_cCondPrazo = ""
1192:             ELSE
1193:                 loc_cCondPrazo = "a.PrazoEnts <= " + FormatarDataSQL(loc_dPDef) + " AND "
1194:             ENDIF
1195:         ELSE
1196:             IF EMPTY(loc_dPrazoEntregaFim)
1197:                 loc_cCondPrazo = "a.PrazoEnts >= " + FormatarDataSQL(loc_dPDpi) + " AND "
1198:             ELSE
1199:                 IF (loc_dPrazoEntregaFim < loc_dPrazoEntregaIni)
1200:                     MsgAviso("A Data Final Deve Ser Maior Que a Inicial!!!", "")
1201:                     THIS.txt_4c_PrazoEntregaIni.SetFocus()
1202:                     RETURN
1203:                 ENDIF
1204:                 loc_cCondPrazo = "a.PrazoEnts BETWEEN " + FormatarDataSQL(loc_dPDpi) + " AND " + FormatarDataSQL(loc_dPDpf) + " AND "
1205:             ENDIF
1206:         ENDIF
1207: 
1208:         IF USED("cursor_4c_SelPedra")
1209:             USE IN cursor_4c_SelPedra
1210:         ENDIF
1211:         SET NULL ON
1212:         CREATE CURSOR cursor_4c_SelPedra (Cpros C(14), Dpros C(40), Cunis C(3), Qtds N(12,3), Cpro2s C(14))
1213:         SET NULL OFF
1214: 
1215:         IF USED("cursor_4c_TmpCabec")
1216:             USE IN cursor_4c_TmpCabec
1217:         ENDIF
1218:         SET NULL ON
1219:         CREATE CURSOR cursor_4c_TmpCabec (Flag L, Emps C(3), Dopes C(20), Numes N(6), Grupo C(10), Conta C(10),;
1220:             Datas D NULL, Entregas D NULL, Grupov C(10), Contav C(10), Obs M NULL,;
1221:             Peso N(12,2), nEnvs N(10), GrupoDs C(10), ContaDs C(10), CarPesos N(1), Dconta C(50))
1222:         SET NULL OFF
1223:         INDEX ON Emps + Dopes + STR(Numes, 6) TAG Empdopnum
1224:         SET ORDER TO Empdopnum
1225: 
1226:         IF USED("cursor_4c_TmpItens")
1227:             USE IN cursor_4c_TmpItens
1228:         ENDIF
1229:         SET NULL ON
1230:         CREATE CURSOR cursor_4c_TmpItens (Emps C(3), Dopes C(20), Numes N(6), Cpros C(14), Qtds N(12,3), Saldo N(12,3), Cbars N(14),;
1231:             Peso N(9,3), Obs M NULL, Linhas C(10), CodCors C(4), CodTams C(4), Citens N(4), Notas C(6), Dpros C(40), EmpDopSubn C(29))
1232:         SET NULL OFF
1233:         INDEX ON Linhas + Cpros TAG LinPro
1234:         INDEX ON Cpros TAG Cpros
1235:         INDEX ON Emps + Dopes + STR(Numes, 6) TAG Empdopnum
1236:         SET ORDER TO Empdopnum
1237: 
1238:         SELECT cursor_4c_Operacoes
1239:         GO TOP
1240:         IF !EMPTY(loc_cOperacao)
1241:             SEEK loc_cOperacao
1242:         ENDIF
1243: 
1244:         SCAN WHILE !EOF()
1245:             *-- Tiago - 17/04/2012 - Vianna - Checa acesso do usuario dos tipos de producao
1246:             IF THIS.this_lGerarPorTipo AND cursor_4c_Operacoes.CodTgOps <> loc_cTipoGeracaoOS
1247:                 LOOP
1248:             ENDIF
1249: 
1250:             loc_cQuery = "SELECT a.Emps, a.Dopes, a.Numes, a.Datas, a.PrazoEnts, a.GrupoOs," + ;
1251:                 " a.ContaOs, a.GrupoDs, a.ContaDs, a.GrVends, a.Vends, a.Obses, a.Usuars" + ;
1252:                 " FROM SigMvCab a" + ;
1253:                 " WHERE " + loc_cCondDatas + loc_cCondPrazo + ;
1254:                 " a.Dopes = " + EscaparSQL(cursor_4c_Operacoes.Dopes) + " AND a.Nops = 0" + ;
1255:                 IIF(EMPTY(loc_cGrupoVendedor), "", " AND a.GrVends = " + EscaparSQL(loc_cGrupoVendedor)) + ;
1256:                 IIF(EMPTY(loc_cVendedor), "", " AND a.Vends = " + EscaparSQL(loc_cVendedor))
1257: 
1258:             IF USED("cursor_4c_TempEest")
1259:                 USE IN cursor_4c_TempEest
1260:             ENDIF
1261:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TempEest")
1262:             IF loc_nResultado < 1
1263:                 MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempEest)")
1264:                 RETURN
1265:             ENDIF
1266: 
1267:             SELECT cursor_4c_TempEest
1268:             loc_oProg = CREATEOBJECT("fwprogressbar", "Processando Opera" + CHR(231) + CHR(227) + "o " + ALLTRIM(cursor_4c_Operacoes.Dopes) + "...", RECCOUNT())
1269:             loc_oProg.Show()
1270: 
1271:             SCAN
1272:                 loc_oProg.Update(.T.)
1273: 
1274:                 IF !EMPTY(loc_cOperacao)
1275:                     IF !EMPTY(loc_nOperacaoIni) AND !EMPTY(loc_nOperacaoFim) AND !BETWEEN(cursor_4c_TempEest.Numes, loc_nOperacaoIni, loc_nOperacaoFim)
1276:                         LOOP
1277:                     ENDIF
1278:                 ENDIF
1279: 
1280:                 IF !EMPTY(loc_cUsuario) AND loc_cUsuario <> cursor_4c_TempEest.Usuars
1281:                     LOOP
1282:                 ENDIF
1283: 
1284:                 SELECT cursor_4c_TempEest
1285: 
1286:                 IF !EMPTY(loc_cGrupo) AND ((cursor_4c_Operacoes.Servicos = 1 AND cursor_4c_TempEest.GrupoOs <> loc_cGrupo) OR ;
1287:                         (cursor_4c_Operacoes.Servicos = 2 AND cursor_4c_TempEest.GrupoDs <> loc_cGrupo))
1288:                     LOOP
1289:                 ENDIF
1290:                 IF !EMPTY(loc_cConta) AND ((cursor_4c_Operacoes.Servicos = 1 AND cursor_4c_TempEest.ContaOs <> loc_cConta) OR ;
1291:                         (cursor_4c_Operacoes.Servicos = 2 AND cursor_4c_TempEest.ContaDs <> loc_cConta))
1292:                     LOOP
1293:                 ENDIF
1294: 
1295:                 IF cursor_4c_Operacoes.Servicos = 1
1296:                     loc_cGrupoG = cursor_4c_TempEest.GrupoOs
1297:                     loc_cContaG = cursor_4c_TempEest.ContaOs
1298:                 ELSE
1299:                     loc_cGrupoG = cursor_4c_TempEest.GrupoDs
1300:                     loc_cContaG = cursor_4c_TempEest.ContaDs
1301:                 ENDIF
1302:                 loc_nTPeso    = 0
1303:                 loc_lProcessa = .F.
1304: 
1305:                 loc_cEmpDopNum = cursor_4c_TempEest.Emps + cursor_4c_TempEest.Dopes + STR(cursor_4c_TempEest.Numes, 6)
1306: 
1307:                 loc_cQuery = "SELECT a.empsubns + b.dopes + STR(CONVERT(INT,RIGHT(a.codigos,6)),6) AS EmpDopSubn, a.codigos" + ;
1308:                     " FROM sigmvpec a" + ;
1309:                     " JOIN sigcdope b ON LEFT(a.codigos,(LEN(a.codigos)-6)) = b.ndopes" + ;
1310:                     " WHERE a.EmpDopNums = " + EscaparSQL(loc_cEmpDopNum)
1311: 
1312:                 IF USED("cursor_4c_TempMvPec")
1313:                     USE IN cursor_4c_TempMvPec
1314:                 ENDIF
1315:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TempMvPec")
1316:                 IF loc_nResultado < 1
1317:                     MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempMvPec)")
1318:                     RETURN
1319:                 ENDIF
1320: 
1321:                 SELECT cursor_4c_TempMvPec
1322:                 GO TOP
1323:                 SCAN
1324:                     loc_cEDNSubn = cursor_4c_TempMvPec.EmpDopSubn
1325:                     loc_nCodigos = cursor_4c_TempMvPec.Codigos
1326: 
1327:                     loc_cQuery = "SELECT CPros, CItens, Qtds, QtBaixas, QtProds, Pesos, Emps, Dopes, Numes, Obs, Notas, Dpros, codbarras, Opers" + ;
1328:                         " FROM SigMvItn WHERE EmpDopNums = " + EscaparSQL(loc_cEDNSubn) + " ORDER BY Cpros"
1329: 
1330:                     IF USED("cursor_4c_TempEestI")
1331:                         USE IN cursor_4c_TempEestI
1332:                     ENDIF
1333:                     loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TempEestI")
1334:                     IF loc_nResultado < 1
1335:                         MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempEestI)")
1336:                         RETURN
1337:                     ENDIF
1338: 
1339:                     SELECT cursor_4c_TempEestI
1340:                     SCAN
1341:                         IF cursor_4c_Operacoes.Opers = 3 AND !EMPTY(cursor_4c_Operacoes.OpeGops) AND cursor_4c_TempEestI.Opers <> cursor_4c_Operacoes.OpeGops
1342:                             LOOP
1343:                         ENDIF
1344: 
1345:                         loc_cQuery = "SELECT CPros, CItens, Qtds, QtBaixas, QtProds, Pesos, Emps, Dopes, Numes, Obs, Notas, Dpros, codbarras, Opers" + ;
1346:                             " FROM SigMvItn" + ;
1347:                             " WHERE EmpDopNums = " + EscaparSQL(loc_cEmpDopNum) + ;
1348:                             " AND Cpros = " + EscaparSQL(cursor_4c_TempEestI.Cpros) + ;
1349:                             " AND ncodigos = " + FormatarNumeroSQL(loc_nCodigos, 0)
1350: 
1351:                         IF USED("cursor_4c_LocalEesti")
1352:                             USE IN cursor_4c_LocalEesti
1353:                         ENDIF
1354:                         loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_LocalEesti")
1355:                         IF loc_nResultado < 1
1356:                             MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (localEesti)")
1357:                             RETURN
1358:                         ENDIF
1359:                         loc_nPesos  = cursor_4c_LocalEesti.Pesos
1360:                         loc_nCItens = cursor_4c_LocalEesti.CItens
1361: 
1362:                         loc_cQuery = "SELECT Pesoms, Linhas, QtdCpnts, Dpros, MatPrincs FROM SigCdPro WHERE Cpros = " + EscaparSQL(cursor_4c_TempEestI.Cpros)
1363: 
1364:                         IF USED("cursor_4c_SigCdProItem")
1365:                             USE IN cursor_4c_SigCdProItem
1366:                         ENDIF
1367:                         loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_SigCdProItem")
1368:                         IF loc_nResultado < 1
1369:                             MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (CrSigCdPro)")
1370:                             RETURN
1371:                         ENDIF
1372: 
1373:                         loc_nItem = cursor_4c_TempEestI.Citens
1374: 
1375:                         loc_cQuery = "SELECT * FROM SigMvIts WHERE EmpDopNums = " + EscaparSQL(loc_cEDNSubn) + ;
1376:                             " AND CItens = " + FormatarNumeroSQL(loc_nItem, 0)
1377: 
1378:                         IF USED("cursor_4c_Esti2")
1379:                             USE IN cursor_4c_Esti2
1380:                         ENDIF
1381:                         loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_Esti2")
1382:                         IF loc_nResultado < 1
1383:                             MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempEsti2)")
1384:                             RETURN
1385:                         ENDIF
1386: 
1387:                         SELECT cursor_4c_Esti2
1388:                         GO TOP
1389: 
1390:                         IF EOF("cursor_4c_Esti2")
1391:                             SELECT cursor_4c_TempEestI
1392:                             loc_nBaixa = IIF(QtBaixas > 0 AND QtBaixas >= QtProds, QtBaixas - QtProds, 0) + QtProds
1393:                             loc_nSaldo = cursor_4c_TempEestI.Qtds - loc_nBaixa
1394:                             loc_nPeso  = IIF(EMPTY(loc_nPesos), cursor_4c_SigCdProItem.Pesoms, loc_nPesos)
1395: 
1396:                             *-- Rafael - 02/02/2018 - Se o Peso do Produto esta zerado utiliza o peso medio do material principal
1397:                             IF EMPTY(loc_nPeso) AND loc_oBO.this_nPesoMedioMaterialPrincipal = 1
1398:                                 loc_cQuery = "SELECT Pesoms, Linhas, QtdCpnts, Dpros, MatPrincs FROM SigCdPro WHERE Cpros = " + ;
1399:                                     EscaparSQL(cursor_4c_SigCdProItem.MatPrincs)
1400:                                 IF USED("cursor_4c_MatPrincipal")
1401:                                     USE IN cursor_4c_MatPrincipal
1402:                                 ENDIF
1403:                                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_MatPrincipal")
1404:                                 IF loc_nResultado < 1
1405:                                     MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (CrMatPrin)")
1406:                                     RETURN
1407:                                 ENDIF
1408:                                 IF RECCOUNT("cursor_4c_MatPrincipal") > 0
1409:                                     loc_nPeso = cursor_4c_MatPrincipal.Pesoms
1410:                                 ENDIF
1411:                             ENDIF
1412: 
1413:                             IF loc_nSaldo <> 0
1414:                                 SELECT cursor_4c_TmpItens
1415:                                 APPEND BLANK
1416:                                 REPLACE Emps WITH cursor_4c_TempEest.Emps, ;
1417:                                     Dopes      WITH cursor_4c_TempEest.Dopes, ;
1418:                                     Numes      WITH cursor_4c_TempEest.Numes, ;
1419:                                     Cpros      WITH cursor_4c_TempEestI.Cpros, ;
1420:                                     Qtds       WITH cursor_4c_TempEestI.Qtds, ;
1421:                                     Saldo      WITH loc_nSaldo, ;
1422:                                     Obs        WITH cursor_4c_TempEestI.Obs, ;
1423:                                     Peso       WITH loc_nPeso, ;
1424:                                     Linhas     WITH cursor_4c_SigCdProItem.Linhas, ;
1425:                                     Citens     WITH cursor_4c_TempEestI.Citens, ;
1426:                                     Notas      WITH cursor_4c_TempEestI.Notas, ;
1427:                                     Dpros      WITH cursor_4c_TempEestI.Dpros, ;
1428:                                     Cbars      WITH IIF(cursor_4c_Operacoes.CarcBars = 1, cursor_4c_TempEestI.codbarras, 0), ;
1429:                                     EmpDopSubn WITH loc_cEDNSubn
1430: 
1431:                                 loc_nTPeso    = loc_nTPeso + loc_nPeso
1432:                                 loc_lProcessa = .T.
1433:                             ENDIF
1434:                         ELSE
1435:                             SELECT cursor_4c_Esti2
1436:                             SCAN
1437:                                 loc_nBaixa = IIF(QtBaixas > 0 AND QtBaixas >= QtProds, QtBaixas - QtProds, 0) + QtProds
1438:                                 loc_nSaldo = cursor_4c_Esti2.Qtds - loc_nBaixa
1439:                                 loc_nPeso  = IIF(EMPTY(loc_nPesos), cursor_4c_SigCdProItem.Pesoms, loc_nPesos)
1440:                                 IF loc_nSaldo <> 0
1441:                                     SELECT cursor_4c_TmpItens
1442:                                     APPEND BLANK
1443:                                     REPLACE Emps WITH cursor_4c_TempEest.Emps, ;
1444:                                         Dopes      WITH cursor_4c_TempEest.Dopes, ;
1445:                                         Numes      WITH cursor_4c_TempEest.Numes, ;
1446:                                         Cpros      WITH cursor_4c_Esti2.Cpros, ;
1447:                                         Qtds       WITH cursor_4c_Esti2.Qtds, ;
1448:                                         Saldo      WITH loc_nSaldo, ;
1449:                                         Obs        WITH cursor_4c_TempEestI.Obs, ;
1450:                                         Peso       WITH loc_nPeso, ;
1451:                                         Linhas     WITH cursor_4c_SigCdProItem.Linhas, ;
1452:                                         CodCors    WITH cursor_4c_Esti2.CodCors, ;
1453:                                         CodTams    WITH cursor_4c_Esti2.CodTams, ;
1454:                                         Citens     WITH cursor_4c_Esti2.Citens, ;
1455:                                         Notas      WITH cursor_4c_TempEestI.Notas, ;
1456:                                         Dpros      WITH cursor_4c_TempEestI.Dpros, ;
1457:                                         EmpDopSubn WITH loc_cEDNSubn
1458: 
1459:                                     loc_nTPeso    = loc_nTPeso + (loc_nPeso * loc_nSaldo)
1460:                                     loc_lProcessa = .T.
1461:                                 ENDIF
1462:                                 SELECT cursor_4c_Esti2
1463:                             ENDSCAN
1464:                         ENDIF
1465:                         SELECT cursor_4c_TempEestI
1466:                     ENDSCAN
1467:                     SELECT cursor_4c_TempMvPec
1468:                 ENDSCAN
1469: 
1470:                 IF loc_lProcessa
1471:                     loc_cQuery = "SELECT RClis FROM SigCdCli WHERE IClis = " + EscaparSQL(loc_cContaG)
1472:                     IF USED("cursor_4c_LocalCli")
1473:                         USE IN cursor_4c_LocalCli
1474:                     ENDIF
1475:                     loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_LocalCli")
1476:                     IF loc_nResultado < 1 OR !USED("cursor_4c_LocalCli")
1477:                         MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (CursorQuery - LocalCli)")
1478:                         RETURN
1479:                     ENDIF
1480: 
1481:                     SELECT cursor_4c_TmpCabec
1482:                     APPEND BLANK
1483:                     REPLACE Flag WITH .T., ;
1484:                         Emps     WITH cursor_4c_TempEest.Emps, ;
1485:                         Dopes    WITH cursor_4c_TempEest.Dopes, ;
1486:                         Numes    WITH cursor_4c_TempEest.Numes, ;
1487:                         Grupo    WITH loc_cGrupoG, ;
1488:                         Conta    WITH loc_cContaG, ;
1489:                         Grupov   WITH cursor_4c_TempEest.GrVends, ;
1490:                         Contav   WITH cursor_4c_TempEest.Vends, ;
1491:                         Datas    WITH cursor_4c_TempEest.Datas, ;
1492:                         Entregas WITH cursor_4c_TempEest.PrazoEnts, ;
1493:                         Peso     WITH loc_nTPeso, ;
1494:                         Obs      WITH cursor_4c_TempEest.Obses, ;
1495:                         nEnvs    WITH VAL(STR(cursor_4c_Operacoes.DigEnves, 1) + TRANSFORM(cursor_4c_TempEest.Numes, "@L 999999")), ;
1496:                         GrupoDs  WITH cursor_4c_TempEest.GrupoDs, ;

*-- Linhas 1508 a 1535:
1508:             ENDIF
1509:         ENDSCAN
1510: 
1511:         SELECT cursor_4c_TmpCabec
1512:         GO TOP
1513: 
1514:         SELECT cursor_4c_TmpItens
1515:         GO TOP
1516: 
1517:         SELECT cursor_4c_Operacoes
1518:         SET KEY TO
1519: 
1520:         *-- Do Form SigIdIse (exibicao + TableUpdate das OS geradas) fica fora
1521:         *-- do escopo desta task - ver cabecalho de SigIdIsvBO.prg. TmpCabec/
1522:         *-- TmpItens ja estao montados e corretos; aqui so se reporta o
1523:         *-- resultado da selecao.
1524:         IF !EOF("cursor_4c_TmpItens") AND !EOF("cursor_4c_TmpCabec")
1525:             MsgInfo(ALLTRIM(TRANSFORM(RECCOUNT("cursor_4c_TmpCabec"))) + " ordem(ns) de servi" + CHR(231) + CHR(227) + "o selecionada(s) para processar, " + ;
1526:                 ALLTRIM(TRANSFORM(RECCOUNT("cursor_4c_TmpItens"))) + " item(ns) no total.", "Processar")
1527:         ELSE
1528:             MsgAviso("Nenhum item selecionado para processar...", "")
1529:             THIS.txt_4c_DataEmissaoIni.SetFocus()
1530:         ENDIF
1531:     ENDPROC
1532: 
1533:     *==========================================================================
1534:     * Conta - Grupo/Conta/Descricao (filtro de movimentacao "compradora").
1535:     * Legado: Conta.Get_grupo.Valid chama fAcessoContab (validacao de acesso

*-- Linhas 1785 a 1823:
1785:                 ENDIF
1786: 
1787:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaUsuario")
1788:                     SELECT cursor_4c_BuscaUsuario
1789:                     IF !EOF()
1790:                         loc_oCnt.txt_4c_Usuario.Value = ALLTRIM(cursor_4c_BuscaUsuario.usuarios)
1791:                     ENDIF
1792:                 ENDIF
1793: 
1794:                 loc_oBusca.Release()
1795:             ENDIF
1796: 
1797:             IF USED("cursor_4c_BuscaUsuario")
1798:                 USE IN cursor_4c_BuscaUsuario
1799:             ENDIF
1800:         CATCH TO loc_oErro
1801:             MsgErro(loc_oErro.Message, "FormSigIdIsv.AbrirBuscaUsuario")
1802:         ENDTRY
1803:     ENDPROC
1804: 
1805:     *==========================================================================
1806:     * Op (numero manual da OS) - Cnt_Op.GetNop.Valid do legado:
1807:     *   If This.Value > 0
1808:     *       Select Numps From SigOpPic Where Numps = <valor>
1809:     *       (falha de conexao -> "Favor Reinicializar o Processo!!!")
1810:     *       (ja existe -> "Numero de Op ja existe. Favor Corrigir!!!")
1811:     *   Endif
1812:     * BO.ExisteNumeroOS ja implementa a consulta (Fase 2).
1813:     *==========================================================================
1814:     PROCEDURE TxtNumeroOSKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1815:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
1816:             RETURN
1817:         ENDIF
1818: 
1819:         LOCAL loc_oCnt, loc_nNumeroOS
1820: 
1821:         loc_oCnt     = THIS.cnt_4c_Op
1822:         loc_nNumeroOS = loc_oCnt.txt_4c_NumeroOS.Value
1823: 

*-- Linhas 2085 a 2103:
2085:     *--------------------------------------------------------------------------
2086:     * HabilitarCampos - liga/desliga os 17 campos de filtro em bloco. Usado
2087:     * por BtnProcessarClick para travar a tela enquanto a geracao em lote roda
2088:     * (a cascata de SQLEXEC leva minutos e exibe fwprogressbar) e destrava-la
2089:     * no retorno, inclusive quando ExecutarProcessamento aborta por falha de
2090:     * conexao - por isso o par trava/destrava mora no CHAMADOR, nunca dentro do
2091:     * metodo que tem RETURN antecipado (CLAUDE.md regra #40: quem desabilita
2092:     * tem de reabilitar no funil de volta).
2093:     *
2094:     * Ao REABILITAR respeita as duas regras estruturais do legado, em vez de
2095:     * ligar tudo as cegas:
2096:     *   - Container1 (Tipo de O.S.) so quando this_lGerarPorTipo (Init legado:
2097:     *     "If pGerTipo / ThisForm.Container1.Enabled = .t. / Endif");
2098:     *   - as dependencias Grupo -> Conta -> Descricao, via
2099:     *     AplicarRegrasDependencia.
2100:     * A visibilidade de Cnt_Op (SigCdPam.GlobAutos = 2) nao e' tocada aqui:
2101:     * e' Visible, nao Enabled, e quem a define e' CarregarDadosIniciais.
2102:     *--------------------------------------------------------------------------
2103:     PROCEDURE HabilitarCampos(par_lHabilitar)

*-- Linhas 2141 a 2159:
2141:     * AjustarBotoesPorModo - estado dos dois unicos botoes do SCX conforme
2142:     * THIS.this_cModoAtual:
2143:     *   "PROCESSANDO"  -> Processar desabilitado (evita reentrancia por duplo
2144:     *                     clique na cascata de SQLEXEC, que leva minutos)
2145:     *   qualquer outro -> Processar habilitado
2146:     * Encerrar fica SEMPRE habilitado: com ControlBox = .F. e Closable = .F.
2147:     * ele e' a UNICA saida da tela - desabilita-lo prenderia o usuario.
2148:     *
2149:     * cmd_4c_Processar tem Caption ("\<Processar") e DisabledPicture definida,
2150:     * entao continua desenhando o icone enquanto desabilitado - o problema de
2151:     * botao icone-only sem icone em Enabled = .F. nao se aplica aqui.
2152:     *
2153:     * PUBLIC de proposito: o harness de teste chama este metodo de FORA da
2154:     * classe depois de atribuir this_cModoAtual (CLAUDE.md regra #3), por isso
2155:     * qualquer valor de modo tem de ser tolerado - e' o que o teste "diferente
2156:     * de PROCESSANDO" garante.
2157:     *--------------------------------------------------------------------------
2158:     PROCEDURE AjustarBotoesPorModo()
2159:         LOCAL loc_lProcessando


### BO (C:\4c\projeto\app\classes\SigIdIsvBO.prg):
*==============================================================================
* SIGIDISVBO.PRG
* Business Object para Gerar Industrializacao de Servico (SigIdIsv)
* Herda de: BusinessBase
* Tabela base das Ordens de Servico geradas: SigMvItn
*==============================================================================

DEFINE CLASS SigIdIsvBO AS BusinessBase

    *-- Parametros recebidos do form chamador (LParameters _PedEnCom, lcNomeFrm1, pGerTipo)
    this_lEncomenda       = .F.      && _PedEnCom - .T. = Encomenda, .F. = Pronta Entrega
    this_lGerarPorTipo    = .F.      && pGerTipo - .T. = Gerar Industrializacao por Tipo

    *-- Filtro periodo de emissao (SigMvCab.Datas)
    this_dDataEmissaoIni  = {}       && GetDataei
    this_dDataEmissaoFim  = {}       && GetDataef

    *-- Filtro periodo de previsao de entrega (SigMvCab.PrazoEnts)
    this_dPrazoEntregaIni = {}       && GetDatapi
    this_dPrazoEntregaFim = {}       && GetDatapf

    *-- Movimentacao / Operacao (SigCdOpe.Dopes + faixa de SigMvCab.Numes)
    this_cOperacao        = ""       && Get_Operacao (Dopes)
    this_nOperacaoIni     = 0        && Get_Operacaoi (Numes de)
    this_nOperacaoFim     = 0        && Get_Operacaof (Numes ate)

    *-- Conta (Grupo/Conta "Conta :" - GrupoOs/ContaOs ou GrupoDs/ContaDs conforme Servicos)
    this_cGrupoConta      = ""       && Conta.Get_Grupo
    this_cConta           = ""       && Conta.Get_Conta
    this_cDescricaoConta  = ""       && Conta.Get_dConta (somente exibicao)

    *-- Responsavel/Vendedor (Grupo/Conta "Vendedor :" - SigMvCab.GrVends/Vends)
    this_cGrupoVendedor   = ""       && Responsavel.Get_Grupo
    this_cVendedor        = ""       && Responsavel.Get_Conta
    this_cDescricaoVend   = ""       && Responsavel.Get_dConta (somente exibicao)

    *-- Usuario que gerou a OS original (SigMvCab.Usuars)
    this_cUsuario         = ""       && Usuario.Get_Usuario

    *-- Tipo de geracao da OS (SigInTgo.Codigos) - so habilitado quando this_lGerarPorTipo = .T.
    this_cTipoGeracaoOS   = ""       && Container1.Get_TpGOp

    *-- Numero manual da OS (SigOpPic.Numps) - so exigido quando SigCdPam.GlobAutos = 2
    this_nNumeroOS        = 0        && Cnt_Op.GetNop

    *-- Previsao de entrega da nova OS (default = Date() + SigCdPam.PrevProds)
    this_dPrevisaoEntrega = {}       && GetPrevisao

    *-- Parametros do Sistema (SigCdPam - crSigCdPam no legado, Init:1051)
    this_cGrupoPadraoCliente         = ""   && GrPadClis  char(10)
    this_cGrupoPadraoVendedor        = ""   && GrPadVens  char(10)
    this_nDiasPrevisaoProducao       = 0    && PrevProds  numeric(4,0)
    this_cOperacaoEnvelope           = ""   && DopEnvels  char(20)
    this_cOperacaoEntradaAusente     = ""   && DopEntAus  char(20)
    this_cTipoOpEntradaAusente       = ""   && TpOpEntAus char(15)
    this_nMascaraNumeroOS            = 0    && MascNums   numeric(1,0)
    this_cOperacaoPadraoPads         = ""   && DoppPads   char(20)
    this_cOperacaoPadraoServicos     = ""   && DoppServs  char(20)
    this_cOuroPadrao                 = ""   && Ouros      char(14)
    this_nGeracaoAutomaticaOS        = 0    && GlobAutos  numeric(1,0) - 2 = numero manual (Cnt_Op)
    this_cOperacaoEmpacotamentoHs    = ""   && DopEmpHs   char(20)
    this_cOperacaoRequisicaoCs       = ""   && DopReqCs   char(20)
    this_cOperacaoPedidoCs           = ""   && DopPedcs   char(20)
    this_cOperacaoCompraCs           = ""   && DopComps   char(20)
    this_cOperacaoTransferenciaCps   = ""   && DopTrfCps  char(20)

    *-- Parametros Complementares (SigCdPac - crSigCdPac no legado, Init:1053)
    this_nPesoMedioMaterialPrincipal = 0    && PesMedMtPr numeric(1,0)

    *--------------------------------------------------------------------------
    * Init - Inicializa Business Object
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cTabela     = "SigMvItn"
        THIS.this_cCampoChave = "cidchaves"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Mapeia as propriedades de parametros do sistema a
    * partir de um cursor ja populado (crSigCdPam OU crSigCdPac no legado).
    * SigCdPam e SigCdPac tem colunas DISJUNTAS: cada bloco TYPE() so entra
    * quando a coluna existe no cursor recebido, entao o MESMO metodo serve
    * para os dois SELECTs feitos por CarregarParametrosSistema().
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF VARTYPE(par_cAliasCursor) = "C" AND USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)

            *-- SigCdPam
            IF TYPE(par_cAliasCursor + ".GrPadClis") = "C"
                THIS.this_cGrupoPadraoCliente = NVL(GrPadClis, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".GrPadVens") = "C"
                THIS.this_cGrupoPadraoVendedor = NVL(GrPadVens, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".PrevProds") = "N"
                THIS.this_nDiasPrevisaoProducao = NVL(PrevProds, 0)
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopEnvels") = "C"
                THIS.this_cOperacaoEnvelope = NVL(DopEnvels, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopEntAus") = "C"
                THIS.this_cOperacaoEntradaAusente = NVL(DopEntAus, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".TpOpEntAus") = "C"
                THIS.this_cTipoOpEntradaAusente = NVL(TpOpEntAus, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".MascNums") = "N"
                THIS.this_nMascaraNumeroOS = NVL(MascNums, 0)
            ENDIF
            IF TYPE(par_cAliasCursor + ".DoppPads") = "C"
                THIS.this_cOperacaoPadraoPads = NVL(DoppPads, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DoppServs") = "C"
                THIS.this_cOperacaoPadraoServicos = NVL(DoppServs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".Ouros") = "C"
                THIS.this_cOuroPadrao = NVL(Ouros, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".GlobAutos") = "N"
                THIS.this_nGeracaoAutomaticaOS = NVL(GlobAutos, 0)
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopEmpHs") = "C"
                THIS.this_cOperacaoEmpacotamentoHs = NVL(DopEmpHs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopReqCs") = "C"
                THIS.this_cOperacaoRequisicaoCs = NVL(DopReqCs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopPedcs") = "C"
                THIS.this_cOperacaoPedidoCs = NVL(DopPedcs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopComps") = "C"
                THIS.this_cOperacaoCompraCs = NVL(DopComps, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopTrfCps") = "C"
                THIS.this_cOperacaoTransferenciaCps = NVL(DopTrfCps, "")
            ENDIF

            *-- SigCdPac
            IF TYPE(par_cAliasCursor + ".PesMedMtPr") = "N"
                THIS.this_nPesoMedioMaterialPrincipal = NVL(PesMedMtPr, 0)
            ENDIF

            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarParametrosSistema - Replica Init:1051/1053 do legado
    * (CursorQuery('SigCdPam', 'crSigCdPam', ...) + CursorQuery('SigCdPac',
    * 'crSigCdPac')). Popula this_cGrupoPadraoCliente/this_nDiasPrevisaoProducao/
    * etc, usados pelo form para os defaults de Conta.Get_Grupo, GetPrevisao e
    * visibilidade de Cnt_Op (GlobAutos = 2).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarParametrosSistema()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF

            loc_cSQL = "SELECT GrPadClis, GrPadVens, PrevProds, DopEnvels, DopEntAus," + ;
                " TpOpEntAus, MascNums, DoppPads, DoppServs, Ouros, GlobAutos," + ;
                " DopEmpHs, DopReqCs, DopPedcs, DopComps, DopTrfCps FROM SigCdPam"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Pam")

            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Pam") > 0
                THIS.CarregarDoCursor("cursor_4c_Pam")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao carregar par" + CHR(226) + "metros do sistema (SigCdPam):" + CHR(13) + CapturarErroSQL()
            ENDIF

            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF

            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigCdPac", "cursor_4c_Pac")

            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Pac") > 0
                THIS.CarregarDoCursor("cursor_4c_Pac")
            ENDIF

            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarOperacoes - Replica Init:1001-1020 (TmpOper) do legado: universo
    * de operacoes de Servicos (SigCdOpe.Servicos In (1,2)), com os dados de
    * SigOpCdd usados pelo Processar (OpeGops/CodTgOps).
    *
    * O legado tambem calcula uma coluna Acesso via fAcessoMovmto() - funcao
    * global do Fortyus NAO portada (mesma familia de FormSigIdIsr/FormCLC/
    * SigPrEtqBO/SigOpPckBO) - mas essa coluna nunca filtra o cursor final
    * (TmpOper recebe TODAS as linhas de TmpOper2, independente de Acesso);
    * por isso a omissao aqui nao muda o universo de operacoes exibido.
    *
    * par_lEncomenda: THIS.this_lEncomenda (filtro por Pesos ja documentado
    * no legado, tambem dependente de fAcessoMovmto - nao reproduzido aqui
    * pelo mesmo motivo acima).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarOperacoes()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_Operacoes")
                USE IN cursor_4c_Operacoes
            ENDIF

            loc_cSQL = "SELECT b.OpeGops, a.Dopes, a.NDopes, a.Servicos, a.CarcBars," + ;
                " a.DigEnves, a.Pesos, a.Opers, b.CodTgOps" + ;
                " FROM SigCdOpe a LEFT JOIN SigOpCdd b ON b.Dopes = a.Dopes" + ;
                " WHERE a.Servicos IN (1, 2)"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Operacoes")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Operacoes") > 0
                    SELECT cursor_4c_Operacoes
                    INDEX ON Dopes TAG Dopes
                    GO TOP
                ENDIF
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao buscar opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + CapturarErroSQL()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarTiposGeracao - Replica Init:1027-1042 (CrTmpTpGop) do legado:
    * universo de Tipos de Geracao de OS (SigInTgo), usado pelo Container1
    * quando this_lGerarPorTipo = .T.
    *
    * O legado filtra Where Acesso = 1, com Acesso calculado por
    * fChecaAcesso('SIGPRGLOT', Codigos) - essa funcao ja existe no projeto
    * como stub de compatibilidade (utils\functions.prg) e SEMPRE retorna
    * .T., entao o filtro equivale a trazer TODAS as linhas de SigInTgo.
    *--------------------------------------------------------------------------
    PROCEDURE BuscarTiposGeracao()
        LOCAL loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_TiposGeracao")
                USE IN cursor_4c_TiposGeracao
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT Codigos, Descs, Entpes, Opzers, Dopps FROM SigInTgo", ;
                "cursor_4c_TiposGeracao")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_TiposGeracao") > 0
                    SELECT cursor_4c_TiposGeracao
                    INDEX ON Codigos TAG Codigos
                    GO TOP
                ENDIF
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao buscar tipos de gera" + CHR(231) + CHR(227) + "o de OS:" + CHR(13) + CapturarErroSQL()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ExisteNumeroOS - Replica Cnt_Op.GetNop.Valid do legado: confere se o
    * numero manual de OS (SigOpPic.Numps) ja existe, quando GlobAutos = 2.
    *--------------------------------------------------------------------------
    PROCEDURE ExisteNumeroOS(par_nNumeroOS)
        LOCAL loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        IF VARTYPE(par_nNumeroOS) != "N" OR par_nNumeroOS <= 0
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_NumeroOS")
                USE IN cursor_4c_NumeroOS
            ENDIF

            loc_cSQL = "SELECT Numps FROM SigOpPic WHERE Numps = " + FormatarNumeroSQL(par_nNumeroOS, 0)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_NumeroOS")

            loc_lExiste = (loc_nResultado >= 0 AND RECCOUNT("cursor_4c_NumeroOS") > 0)

            IF USED("cursor_4c_NumeroOS")
                USE IN cursor_4c_NumeroOS
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lExiste = .F.
        ENDTRY

        RETURN loc_lExiste
    ENDPROC

    *--------------------------------------------------------------------------
    * ExisteUsuarioAtivo - Confere se o usuario (SigCdUsu.usuarios) existe e
    * esta ativo. Espelha o filtro do fwbuscaext do legado (Usuario.Get_Usuario
    * .Valid: CreateObject('fwbuscaext', ..., [Not cAtivos='N'])).
    *--------------------------------------------------------------------------
    PROCEDURE ExisteUsuarioAtivo(par_cUsuario)
        LOCAL loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        IF VARTYPE(par_cUsuario) != "C" OR EMPTY(par_cUsuario)
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_ExisteUsu")
                USE IN cursor_4c_ExisteUsu
            ENDIF

            loc_cSQL = "SELECT usuarios FROM SigCdUsu WHERE usuarios = " + EscaparSQL(par_cUsuario) + ;
                " AND NOT cAtivos = 'N'"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ExisteUsu")

            loc_lExiste = (loc_nResultado >= 0 AND RECCOUNT("cursor_4c_ExisteUsu") > 0)

            IF USED("cursor_4c_ExisteUsu")
                USE IN cursor_4c_ExisteUsu
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lExiste = .F.
        ENDTRY

        RETURN loc_lExiste
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Este BO nao sobrescreve Inserir()/Atualizar() (ver
    * decisao abaixo), entao RegistrarAuditoria() nunca chega a chamar este
    * metodo em runtime. Mantido por simetria com o padrao BusinessBase.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ""
    ENDPROC

    *==========================================================================
    * DECISAO DE PROJETO - Inserir() e Atualizar() permanecem com o
    * comportamento herdado de BusinessBase (nao sobrescritos nesta classe)
    *
    * SigIdIsv ("Gerar Industrializacao de Servico") e um form OPERACIONAL de
    * geracao em lote de Ordens de Servico, nao um cadastro de registro unico
    * - nao ha "this_cCodigo" de uma linha para Inserir()/Atualizar() gravar.
    *
    * Conferido no dump (tasks\task848\SigIdIsv_form_codigo_fonte.txt),
    * Processar.Click:
    *   - Create Cursor TmpCabec / TmpItens (linhas 1408/1414) sao CURSORES
    *     LOCAIS - os tres Insert Into do metodo (linhas 1574, 1592, 1615)
    *     gravam nesses cursores locais, nunca em tabela do SQL Server.
    *   - O Init (linhas 992-998) faz .AddCursor('SigMvCab'/'SigMvItn'/...)
    *     no poDataMgr, mas esse objeto e passado ADIANTE: "Do Form SigIdIse
    *     With ThisForm, ThisForm.DataSessionId, ThisForm.poDataMgr, ..."
    *     (linha 1642) - e o form FILHO SigIdIse quem efetivamente grava
    *     SigMvCab/SigMvItn (TableUpdate), fora do escopo desta classe/task.
    *
    * CarregarDoCursor() foi implementado acima (parametros de SigCdPam/
    * SigCdPac). ObterChavePrimaria() tambem foi implementado acima, por
    * simetria, mas nunca e chamado em runtime porque Inserir()/Atualizar()
    * nao gravam aqui.
    *==========================================================================

ENDDEFINE

