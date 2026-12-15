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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigIdIsv.prg) - TRECHOS RELEVANTES PARA PASS SQL (2161 linhas total):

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

*-- Linhas 1183 a 1490:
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
1211:         CREATE CURSOR cursor_4c_SelPedra (Cpros C(14), Dpros C(40), Cunis C(3), Qtds N(12,3), Cpro2s C(14))
1212: 
1213:         IF USED("cursor_4c_TmpCabec")
1214:             USE IN cursor_4c_TmpCabec
1215:         ENDIF
1216:         CREATE CURSOR cursor_4c_TmpCabec (Flag L, Emps C(3), Dopes C(20), Numes N(6), Grupo C(10), Conta C(10),;
1217:             Datas D NULL, Entregas D NULL, Grupov C(10), Contav C(10), Obs M NULL,;
1218:             Peso N(12,2), nEnvs N(10), GrupoDs C(10), ContaDs C(10), CarPesos N(1), Dconta C(50))
1219:         INDEX ON Emps + Dopes + STR(Numes, 6) TAG Empdopnum
1220:         SET ORDER TO Empdopnum
1221: 
1222:         IF USED("cursor_4c_TmpItens")
1223:             USE IN cursor_4c_TmpItens
1224:         ENDIF
1225:         CREATE CURSOR cursor_4c_TmpItens (Emps C(3), Dopes C(20), Numes N(6), Cpros C(14), Qtds N(12,3), Saldo N(12,3), Cbars N(14),;
1226:             Peso N(9,3), Obs M NULL, Linhas C(10), CodCors C(4), CodTams C(4), Citens N(4), Notas C(6), Dpros C(40), EmpDopSubn C(29))
1227:         INDEX ON Linhas + Cpros TAG LinPro
1228:         INDEX ON Cpros TAG Cpros
1229:         INDEX ON Emps + Dopes + STR(Numes, 6) TAG Empdopnum
1230:         SET ORDER TO Empdopnum
1231: 
1232:         SELECT cursor_4c_Operacoes
1233:         GO TOP
1234:         IF !EMPTY(loc_cOperacao)
1235:             SEEK loc_cOperacao
1236:         ENDIF
1237: 
1238:         SCAN WHILE !EOF()
1239:             *-- Tiago - 17/04/2012 - Vianna - Checa acesso do usuario dos tipos de producao
1240:             IF THIS.this_lGerarPorTipo AND cursor_4c_Operacoes.CodTgOps <> loc_cTipoGeracaoOS
1241:                 LOOP
1242:             ENDIF
1243: 
1244:             loc_cQuery = "SELECT a.Emps, a.Dopes, a.Numes, a.Datas, a.PrazoEnts, a.GrupoOs," + ;
1245:                 " a.ContaOs, a.GrupoDs, a.ContaDs, a.GrVends, a.Vends, a.Obses, a.Usuars" + ;
1246:                 " FROM SigMvCab a" + ;
1247:                 " WHERE " + loc_cCondDatas + loc_cCondPrazo + ;
1248:                 " a.Dopes = " + EscaparSQL(cursor_4c_Operacoes.Dopes) + " AND a.Nops = 0" + ;
1249:                 IIF(EMPTY(loc_cGrupoVendedor), "", " AND a.GrVends = " + EscaparSQL(loc_cGrupoVendedor)) + ;
1250:                 IIF(EMPTY(loc_cVendedor), "", " AND a.Vends = " + EscaparSQL(loc_cVendedor))
1251: 
1252:             IF USED("cursor_4c_TempEest")
1253:                 USE IN cursor_4c_TempEest
1254:             ENDIF
1255:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TempEest")
1256:             IF loc_nResultado < 1
1257:                 MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempEest)")
1258:                 RETURN
1259:             ENDIF
1260: 
1261:             SELECT cursor_4c_TempEest
1262:             loc_oProg = CREATEOBJECT("fwprogressbar", "Processando Opera" + CHR(231) + CHR(227) + "o " + ALLTRIM(cursor_4c_Operacoes.Dopes) + "...", RECCOUNT())
1263:             loc_oProg.Show()
1264: 
1265:             SCAN
1266:                 loc_oProg.Update(.T.)
1267: 
1268:                 IF !EMPTY(loc_cOperacao)
1269:                     IF !EMPTY(loc_nOperacaoIni) AND !EMPTY(loc_nOperacaoFim) AND !BETWEEN(cursor_4c_TempEest.Numes, loc_nOperacaoIni, loc_nOperacaoFim)
1270:                         LOOP
1271:                     ENDIF
1272:                 ENDIF
1273: 
1274:                 IF !EMPTY(loc_cUsuario) AND loc_cUsuario <> cursor_4c_TempEest.Usuars
1275:                     LOOP
1276:                 ENDIF
1277: 
1278:                 SELECT cursor_4c_TempEest
1279: 
1280:                 IF !EMPTY(loc_cGrupo) AND ((cursor_4c_Operacoes.Servicos = 1 AND cursor_4c_TempEest.GrupoOs <> loc_cGrupo) OR ;
1281:                         (cursor_4c_Operacoes.Servicos = 2 AND cursor_4c_TempEest.GrupoDs <> loc_cGrupo))
1282:                     LOOP
1283:                 ENDIF
1284:                 IF !EMPTY(loc_cConta) AND ((cursor_4c_Operacoes.Servicos = 1 AND cursor_4c_TempEest.ContaOs <> loc_cConta) OR ;
1285:                         (cursor_4c_Operacoes.Servicos = 2 AND cursor_4c_TempEest.ContaDs <> loc_cConta))
1286:                     LOOP
1287:                 ENDIF
1288: 
1289:                 IF cursor_4c_Operacoes.Servicos = 1
1290:                     loc_cGrupoG = cursor_4c_TempEest.GrupoOs
1291:                     loc_cContaG = cursor_4c_TempEest.ContaOs
1292:                 ELSE
1293:                     loc_cGrupoG = cursor_4c_TempEest.GrupoDs
1294:                     loc_cContaG = cursor_4c_TempEest.ContaDs
1295:                 ENDIF
1296:                 loc_nTPeso    = 0
1297:                 loc_lProcessa = .F.
1298: 
1299:                 loc_cEmpDopNum = cursor_4c_TempEest.Emps + cursor_4c_TempEest.Dopes + STR(cursor_4c_TempEest.Numes, 6)
1300: 
1301:                 loc_cQuery = "SELECT a.empsubns + b.dopes + STR(CONVERT(INT,RIGHT(a.codigos,6)),6) AS EmpDopSubn, a.codigos" + ;
1302:                     " FROM sigmvpec a" + ;
1303:                     " JOIN sigcdope b ON LEFT(a.codigos,(LEN(a.codigos)-6)) = b.ndopes" + ;
1304:                     " WHERE a.EmpDopNums = " + EscaparSQL(loc_cEmpDopNum)
1305: 
1306:                 IF USED("cursor_4c_TempMvPec")
1307:                     USE IN cursor_4c_TempMvPec
1308:                 ENDIF
1309:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TempMvPec")
1310:                 IF loc_nResultado < 1
1311:                     MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempMvPec)")
1312:                     RETURN
1313:                 ENDIF
1314: 
1315:                 SELECT cursor_4c_TempMvPec
1316:                 GO TOP
1317:                 SCAN
1318:                     loc_cEDNSubn = cursor_4c_TempMvPec.EmpDopSubn
1319:                     loc_nCodigos = cursor_4c_TempMvPec.Codigos
1320: 
1321:                     loc_cQuery = "SELECT CPros, CItens, Qtds, QtBaixas, QtProds, Pesos, Emps, Dopes, Numes, Obs, Notas, Dpros, codbarras, Opers" + ;
1322:                         " FROM SigMvItn WHERE EmpDopNums = " + EscaparSQL(loc_cEDNSubn) + " ORDER BY Cpros"
1323: 
1324:                     IF USED("cursor_4c_TempEestI")
1325:                         USE IN cursor_4c_TempEestI
1326:                     ENDIF
1327:                     loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TempEestI")
1328:                     IF loc_nResultado < 1
1329:                         MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempEestI)")
1330:                         RETURN
1331:                     ENDIF
1332: 
1333:                     SELECT cursor_4c_TempEestI
1334:                     SCAN
1335:                         IF cursor_4c_Operacoes.Opers = 3 AND !EMPTY(cursor_4c_Operacoes.OpeGops) AND cursor_4c_TempEestI.Opers <> cursor_4c_Operacoes.OpeGops
1336:                             LOOP
1337:                         ENDIF
1338: 
1339:                         loc_cQuery = "SELECT CPros, CItens, Qtds, QtBaixas, QtProds, Pesos, Emps, Dopes, Numes, Obs, Notas, Dpros, codbarras, Opers" + ;
1340:                             " FROM SigMvItn" + ;
1341:                             " WHERE EmpDopNums = " + EscaparSQL(loc_cEmpDopNum) + ;
1342:                             " AND Cpros = " + EscaparSQL(cursor_4c_TempEestI.Cpros) + ;
1343:                             " AND ncodigos = " + FormatarNumeroSQL(loc_nCodigos, 0)
1344: 
1345:                         IF USED("cursor_4c_LocalEesti")
1346:                             USE IN cursor_4c_LocalEesti
1347:                         ENDIF
1348:                         loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_LocalEesti")
1349:                         IF loc_nResultado < 1
1350:                             MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (localEesti)")
1351:                             RETURN
1352:                         ENDIF
1353:                         loc_nPesos  = cursor_4c_LocalEesti.Pesos
1354:                         loc_nCItens = cursor_4c_LocalEesti.CItens
1355: 
1356:                         loc_cQuery = "SELECT Pesoms, Linhas, QtdCpnts, Dpros, MatPrincs FROM SigCdPro WHERE Cpros = " + EscaparSQL(cursor_4c_TempEestI.Cpros)
1357: 
1358:                         IF USED("cursor_4c_SigCdProItem")
1359:                             USE IN cursor_4c_SigCdProItem
1360:                         ENDIF
1361:                         loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_SigCdProItem")
1362:                         IF loc_nResultado < 1
1363:                             MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (CrSigCdPro)")
1364:                             RETURN
1365:                         ENDIF
1366: 
1367:                         loc_nItem = cursor_4c_TempEestI.Citens
1368: 
1369:                         loc_cQuery = "SELECT * FROM SigMvIts WHERE EmpDopNums = " + EscaparSQL(loc_cEDNSubn) + ;
1370:                             " AND CItens = " + FormatarNumeroSQL(loc_nItem, 0)
1371: 
1372:                         IF USED("cursor_4c_Esti2")
1373:                             USE IN cursor_4c_Esti2
1374:                         ENDIF
1375:                         loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_Esti2")
1376:                         IF loc_nResultado < 1
1377:                             MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempEsti2)")
1378:                             RETURN
1379:                         ENDIF
1380: 
1381:                         SELECT cursor_4c_Esti2
1382:                         GO TOP
1383: 
1384:                         IF EOF("cursor_4c_Esti2")
1385:                             SELECT cursor_4c_TempEestI
1386:                             loc_nBaixa = IIF(QtBaixas > 0 AND QtBaixas >= QtProds, QtBaixas - QtProds, 0) + QtProds
1387:                             loc_nSaldo = cursor_4c_TempEestI.Qtds - loc_nBaixa
1388:                             loc_nPeso  = IIF(EMPTY(loc_nPesos), cursor_4c_SigCdProItem.Pesoms, loc_nPesos)
1389: 
1390:                             *-- Rafael - 02/02/2018 - Se o Peso do Produto esta zerado utiliza o peso medio do material principal
1391:                             IF EMPTY(loc_nPeso) AND loc_oBO.this_nPesoMedioMaterialPrincipal = 1
1392:                                 loc_cQuery = "SELECT Pesoms, Linhas, QtdCpnts, Dpros, MatPrincs FROM SigCdPro WHERE Cpros = " + ;
1393:                                     EscaparSQL(cursor_4c_SigCdProItem.MatPrincs)
1394:                                 IF USED("cursor_4c_MatPrincipal")
1395:                                     USE IN cursor_4c_MatPrincipal
1396:                                 ENDIF
1397:                                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_MatPrincipal")
1398:                                 IF loc_nResultado < 1
1399:                                     MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (CrMatPrin)")
1400:                                     RETURN
1401:                                 ENDIF
1402:                                 IF RECCOUNT("cursor_4c_MatPrincipal") > 0
1403:                                     loc_nPeso = cursor_4c_MatPrincipal.Pesoms
1404:                                 ENDIF
1405:                             ENDIF
1406: 
1407:                             IF loc_nSaldo <> 0
1408:                                 SELECT cursor_4c_TmpItens
1409:                                 APPEND BLANK
1410:                                 REPLACE Emps WITH cursor_4c_TempEest.Emps, ;
1411:                                     Dopes      WITH cursor_4c_TempEest.Dopes, ;
1412:                                     Numes      WITH cursor_4c_TempEest.Numes, ;
1413:                                     Cpros      WITH cursor_4c_TempEestI.Cpros, ;
1414:                                     Qtds       WITH cursor_4c_TempEestI.Qtds, ;
1415:                                     Saldo      WITH loc_nSaldo, ;
1416:                                     Obs        WITH cursor_4c_TempEestI.Obs, ;
1417:                                     Peso       WITH loc_nPeso, ;
1418:                                     Linhas     WITH cursor_4c_SigCdProItem.Linhas, ;
1419:                                     Citens     WITH cursor_4c_TempEestI.Citens, ;
1420:                                     Notas      WITH cursor_4c_TempEestI.Notas, ;
1421:                                     Dpros      WITH cursor_4c_TempEestI.Dpros, ;
1422:                                     Cbars      WITH IIF(cursor_4c_Operacoes.CarcBars = 1, cursor_4c_TempEestI.codbarras, 0), ;
1423:                                     EmpDopSubn WITH loc_cEDNSubn
1424: 
1425:                                 loc_nTPeso    = loc_nTPeso + loc_nPeso
1426:                                 loc_lProcessa = .T.
1427:                             ENDIF
1428:                         ELSE
1429:                             SELECT cursor_4c_Esti2
1430:                             SCAN
1431:                                 loc_nBaixa = IIF(QtBaixas > 0 AND QtBaixas >= QtProds, QtBaixas - QtProds, 0) + QtProds
1432:                                 loc_nSaldo = cursor_4c_Esti2.Qtds - loc_nBaixa
1433:                                 loc_nPeso  = IIF(EMPTY(loc_nPesos), cursor_4c_SigCdProItem.Pesoms, loc_nPesos)
1434:                                 IF loc_nSaldo <> 0
1435:                                     SELECT cursor_4c_TmpItens
1436:                                     APPEND BLANK
1437:                                     REPLACE Emps WITH cursor_4c_TempEest.Emps, ;
1438:                                         Dopes      WITH cursor_4c_TempEest.Dopes, ;
1439:                                         Numes      WITH cursor_4c_TempEest.Numes, ;
1440:                                         Cpros      WITH cursor_4c_Esti2.Cpros, ;
1441:                                         Qtds       WITH cursor_4c_Esti2.Qtds, ;
1442:                                         Saldo      WITH loc_nSaldo, ;
1443:                                         Obs        WITH cursor_4c_TempEestI.Obs, ;
1444:                                         Peso       WITH loc_nPeso, ;
1445:                                         Linhas     WITH cursor_4c_SigCdProItem.Linhas, ;
1446:                                         CodCors    WITH cursor_4c_Esti2.CodCors, ;
1447:                                         CodTams    WITH cursor_4c_Esti2.CodTams, ;
1448:                                         Citens     WITH cursor_4c_Esti2.Citens, ;
1449:                                         Notas      WITH cursor_4c_TempEestI.Notas, ;
1450:                                         Dpros      WITH cursor_4c_TempEestI.Dpros, ;
1451:                                         EmpDopSubn WITH loc_cEDNSubn
1452: 
1453:                                     loc_nTPeso    = loc_nTPeso + (loc_nPeso * loc_nSaldo)
1454:                                     loc_lProcessa = .T.
1455:                                 ENDIF
1456:                                 SELECT cursor_4c_Esti2
1457:                             ENDSCAN
1458:                         ENDIF
1459:                         SELECT cursor_4c_TempEestI
1460:                     ENDSCAN
1461:                     SELECT cursor_4c_TempMvPec
1462:                 ENDSCAN
1463: 
1464:                 IF loc_lProcessa
1465:                     loc_cQuery = "SELECT RClis FROM SigCdCli WHERE IClis = " + EscaparSQL(loc_cContaG)
1466:                     IF USED("cursor_4c_LocalCli")
1467:                         USE IN cursor_4c_LocalCli
1468:                     ENDIF
1469:                     loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_LocalCli")
1470:                     IF loc_nResultado < 1 OR !USED("cursor_4c_LocalCli")
1471:                         MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (CursorQuery - LocalCli)")
1472:                         RETURN
1473:                     ENDIF
1474: 
1475:                     SELECT cursor_4c_TmpCabec
1476:                     APPEND BLANK
1477:                     REPLACE Flag WITH .T., ;
1478:                         Emps     WITH cursor_4c_TempEest.Emps, ;
1479:                         Dopes    WITH cursor_4c_TempEest.Dopes, ;
1480:                         Numes    WITH cursor_4c_TempEest.Numes, ;
1481:                         Grupo    WITH loc_cGrupoG, ;
1482:                         Conta    WITH loc_cContaG, ;
1483:                         Grupov   WITH cursor_4c_TempEest.GrVends, ;
1484:                         Contav   WITH cursor_4c_TempEest.Vends, ;
1485:                         Datas    WITH cursor_4c_TempEest.Datas, ;
1486:                         Entregas WITH cursor_4c_TempEest.PrazoEnts, ;
1487:                         Peso     WITH loc_nTPeso, ;
1488:                         Obs      WITH cursor_4c_TempEest.Obses, ;
1489:                         nEnvs    WITH VAL(STR(cursor_4c_Operacoes.DigEnves, 1) + TRANSFORM(cursor_4c_TempEest.Numes, "@L 999999")), ;
1490:                         GrupoDs  WITH cursor_4c_TempEest.GrupoDs, ;

*-- Linhas 1502 a 1529:
1502:             ENDIF
1503:         ENDSCAN
1504: 
1505:         SELECT cursor_4c_TmpCabec
1506:         GO TOP
1507: 
1508:         SELECT cursor_4c_TmpItens
1509:         GO TOP
1510: 
1511:         SELECT cursor_4c_Operacoes
1512:         SET KEY TO
1513: 
1514:         *-- Do Form SigIdIse (exibicao + TableUpdate das OS geradas) fica fora
1515:         *-- do escopo desta task - ver cabecalho de SigIdIsvBO.prg. TmpCabec/
1516:         *-- TmpItens ja estao montados e corretos; aqui so se reporta o
1517:         *-- resultado da selecao.
1518:         IF !EOF("cursor_4c_TmpItens") AND !EOF("cursor_4c_TmpCabec")
1519:             MsgInfo(ALLTRIM(TRANSFORM(RECCOUNT("cursor_4c_TmpCabec"))) + " ordem(ns) de servi" + CHR(231) + CHR(227) + "o selecionada(s) para processar, " + ;
1520:                 ALLTRIM(TRANSFORM(RECCOUNT("cursor_4c_TmpItens"))) + " item(ns) no total.", "Processar")
1521:         ELSE
1522:             MsgAviso("Nenhum item selecionado para processar...", "")
1523:             THIS.txt_4c_DataEmissaoIni.SetFocus()
1524:         ENDIF
1525:     ENDPROC
1526: 
1527:     *==========================================================================
1528:     * Conta - Grupo/Conta/Descricao (filtro de movimentacao "compradora").
1529:     * Legado: Conta.Get_grupo.Valid chama fAcessoContab (validacao de acesso

*-- Linhas 1779 a 1817:
1779:                 ENDIF
1780: 
1781:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaUsuario")
1782:                     SELECT cursor_4c_BuscaUsuario
1783:                     IF !EOF()
1784:                         loc_oCnt.txt_4c_Usuario.Value = ALLTRIM(cursor_4c_BuscaUsuario.usuarios)
1785:                     ENDIF
1786:                 ENDIF
1787: 
1788:                 loc_oBusca.Release()
1789:             ENDIF
1790: 
1791:             IF USED("cursor_4c_BuscaUsuario")
1792:                 USE IN cursor_4c_BuscaUsuario
1793:             ENDIF
1794:         CATCH TO loc_oErro
1795:             MsgErro(loc_oErro.Message, "FormSigIdIsv.AbrirBuscaUsuario")
1796:         ENDTRY
1797:     ENDPROC
1798: 
1799:     *==========================================================================
1800:     * Op (numero manual da OS) - Cnt_Op.GetNop.Valid do legado:
1801:     *   If This.Value > 0
1802:     *       Select Numps From SigOpPic Where Numps = <valor>
1803:     *       (falha de conexao -> "Favor Reinicializar o Processo!!!")
1804:     *       (ja existe -> "Numero de Op ja existe. Favor Corrigir!!!")
1805:     *   Endif
1806:     * BO.ExisteNumeroOS ja implementa a consulta (Fase 2).
1807:     *==========================================================================
1808:     PROCEDURE TxtNumeroOSKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1809:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
1810:             RETURN
1811:         ENDIF
1812: 
1813:         LOCAL loc_oCnt, loc_nNumeroOS
1814: 
1815:         loc_oCnt     = THIS.cnt_4c_Op
1816:         loc_nNumeroOS = loc_oCnt.txt_4c_NumeroOS.Value
1817: 

*-- Linhas 2079 a 2097:
2079:     *--------------------------------------------------------------------------
2080:     * HabilitarCampos - liga/desliga os 17 campos de filtro em bloco. Usado
2081:     * por BtnProcessarClick para travar a tela enquanto a geracao em lote roda
2082:     * (a cascata de SQLEXEC leva minutos e exibe fwprogressbar) e destrava-la
2083:     * no retorno, inclusive quando ExecutarProcessamento aborta por falha de
2084:     * conexao - por isso o par trava/destrava mora no CHAMADOR, nunca dentro do
2085:     * metodo que tem RETURN antecipado (CLAUDE.md regra #40: quem desabilita
2086:     * tem de reabilitar no funil de volta).
2087:     *
2088:     * Ao REABILITAR respeita as duas regras estruturais do legado, em vez de
2089:     * ligar tudo as cegas:
2090:     *   - Container1 (Tipo de O.S.) so quando this_lGerarPorTipo (Init legado:
2091:     *     "If pGerTipo / ThisForm.Container1.Enabled = .t. / Endif");
2092:     *   - as dependencias Grupo -> Conta -> Descricao, via
2093:     *     AplicarRegrasDependencia.
2094:     * A visibilidade de Cnt_Op (SigCdPam.GlobAutos = 2) nao e' tocada aqui:
2095:     * e' Visible, nao Enabled, e quem a define e' CarregarDadosIniciais.
2096:     *--------------------------------------------------------------------------
2097:     PROCEDURE HabilitarCampos(par_lHabilitar)

*-- Linhas 2135 a 2153:
2135:     * AjustarBotoesPorModo - estado dos dois unicos botoes do SCX conforme
2136:     * THIS.this_cModoAtual:
2137:     *   "PROCESSANDO"  -> Processar desabilitado (evita reentrancia por duplo
2138:     *                     clique na cascata de SQLEXEC, que leva minutos)
2139:     *   qualquer outro -> Processar habilitado
2140:     * Encerrar fica SEMPRE habilitado: com ControlBox = .F. e Closable = .F.
2141:     * ele e' a UNICA saida da tela - desabilita-lo prenderia o usuario.
2142:     *
2143:     * cmd_4c_Processar tem Caption ("\<Processar") e DisabledPicture definida,
2144:     * entao continua desenhando o icone enquanto desabilitado - o problema de
2145:     * botao icone-only sem icone em Enabled = .F. nao se aplica aqui.
2146:     *
2147:     * PUBLIC de proposito: o harness de teste chama este metodo de FORA da
2148:     * classe depois de atribuir this_cModoAtual (CLAUDE.md regra #3), por isso
2149:     * qualquer valor de modo tem de ser tolerado - e' o que o teste "diferente
2150:     * de PROCESSANDO" garante.
2151:     *--------------------------------------------------------------------------
2152:     PROCEDURE AjustarBotoesPorModo()
2153:         LOCAL loc_lProcessando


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

