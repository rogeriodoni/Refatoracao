# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (8)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CEMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODCLIS, NUMOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ATENDS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODCLIS, NUMOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CLASS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODCLIS, NUMOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'USUARIOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODCLIS, NUMOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ICLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODCLIS, NUMOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'GRUPOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODCLIS, NUMOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'RCLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODCLIS, NUMOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CODIGOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODCLIS, NUMOS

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
Insert Into   dbCabecalho ( Empresa,  Titulo,  SubTit,  Filtros) ;
lcQuery = [Select a.Numos, a.Obss as Ocors, a.Codclis, a.Class, a.Atends, b.RClis as NomCli ] + ;
			[From SigCdSOs a, SigCdCli b ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crTmpSac') < 1)
		Select Codclis, Max(Numos) as Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, Max(Class) as Class, ;
		  From crTmpSac ;
		Select Codclis, Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, Max(Class) as Class, ;
		  From crTmpSac ;
	Select cTempo1
		Insert Into Tempo From Memvar
		Select Codclis, Class, Max(Numos) as Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, ;
		  From crTmpSac ;
		Select Codclis, Class, Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, ;
		  From crTmpSac ;
	Select cTempo2
		Insert Into Tempo From Memvar
		Select Atends, Class, Max(Numos) as Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, Max(Codclis) as Codclis, ;
		  From crTmpSac ;
		Select Atends, Class, Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, Max(Codclis) as Codclis, ;
		  From crTmpSac ;
	Select cTempo3
		Insert Into Tempo From Memvar
		Select Class, Max(Numos) as Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, Max(Codclis) as Codclis, ;
		  From crTmpSac ;
		Select Class, Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, Max(Codclis) as Codclis, ;
		  From crTmpSac ;
	Select cTempo4
		Insert Into Tempo From Memvar
		Select Atends, Max(Numos) as Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, Max(Codclis) as Codclis, ;
		  From crTmpSac ;
		Select Atends, Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, Max(Codclis) as Codclis, Max(Class) as Class, ;
		  From crTmpSac ;
	Select cTempo5
		Insert Into Tempo From Memvar
	lcQuery = [Select a.Numos, a.Obss as Ocors, a.Codclis, a.Class, a.Atends, b.CSubClas ] + ;
				[From SigCdSOs a, SigCdSOI b ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crTmpSac') < 1)
	Select Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, Codclis, Class, Atends, cSubClas, Sum(1) as Total, '6' as Tipo ;
	  From crTmpSac ;
	Select Class, cSubClas, Max(Numos) as Numos, Max(Padr(Nvl(Ocors, ''), 40)) as Ocors, ;
	  From cTempo6 ;
	Select Class, Sum(TotcSubClas) as TotalClass ;
	  From Tempo ;
	Select crTotcSubClas
Select Tempo
					Insert Into dbCabeca (Cabeca) Values (vCabeca)
					Insert Into dbCabeca (Cabeca) Values (vCabeca)
					Insert Into dbCabeca (Cabeca) Values (vCabeca)
					Insert Into dbCabeca (Cabeca) Values (vCabeca)
					Insert Into dbCabeca (Cabeca) Values (vCabeca)
						Insert Into dbCabeca (Cabeca) Values (vCabeca)
					=Seek(Tempo.Class,'crTotcSubClas','Class')
					Select dbRelatorio
					Select Tempo
					Insert Into dbRelatorio (Detalhe, Cabeca, Tipo) Values (vDetalhe, vCabeca, 'C')
				Insert Into dbRelatorio (Detalhe, Cabeca, Tipo) Values (vDetalhe, vCabeca, vTipo)
		Insert Into dbRelatorio (Detalhe, Cabeca, Tipo) Values (vDetalhe, vCabeca, vTipo)
			Insert Into dbRelatorio (Detalhe, Cabeca, Tipo) Values (vDetalhe, vCabeca, vTipo)
	Select dbCabeca
	Select dbRelatorio
		Select [ ] as Agrupar,Sum(totcsubclas) as TotalGeral From Tempo Into Cursor crTotalGeral group by 1
		Insert Into dbRelatorio (Detalhe, Cabeca, Tipo) Values ('', '', 'C')
		Insert Into dbRelatorio (Detalhe, Cabeca, Tipo) Values (vDetalhe, '', 'C')
		Select dbRelatorio
		.AddCursor('SigCdPam','Pk_IdChave','crSigCdPam','cIdChave',.f.,[Select GrPadClis From SigCdPam])
		SELECT crSigCdPam
Select crSigCdPam
Select crSigCdPam
	SELECT crSigCdSCl
		ThisForm.podatamgr.SqlExecute([Select Codigos, Descs From SigCdSCl Group By Descs,Codigos],"crSigCdSCl")

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\relatorios\FormSigAtCrt.prg) - TRECHOS RELEVANTES PARA PASS SQL (1808 linhas total):

*-- Linhas 582 a 600:
582:         ENDWITH
583: 
584:         *----------------------------------------------------------------
585:         *-- Linha 5: Ordem (OptOrdem, ButtonCount=6, ControlSource numerico
586:         *   1-based) + Sintetico/Analitico (optSintetico)
587:         *   Original: Say6.top=209 OptOrdem.top=211 optSintetico.top=210
588:         *----------------------------------------------------------------
589:         loc_oPagina.AddObject("lbl_4c_Label6", "Label")
590:         WITH loc_oPagina.lbl_4c_Label6
591:             .Top       = 124
592:             .Left      = 51
593:             .Width     = 45
594:             .Height    = 15
595:             .Caption   = "Ordem :"
596:             .Alignment = 0
597:             .AutoSize  = .F.
598:             .FontName  = "Tahoma"
599:             .FontSize  = 8
600:             .BackStyle = 0

*-- Linhas 753 a 771:
753:     * CarregarGrupoPadraoCliente - Grupo padrao de clientes dos lookups
754:     *   Reproduz o Init legado:
755:     *       .AddCursor('SigCdPam','Pk_IdChave','crSigCdPam','cIdChave',.f.,
756:     *                  [Select GrPadClis From SigCdPam])
757:     *   lido depois em getCliente.Valid / getNomCli.Valid como
758:     *       lcGrupo = crSigCdPam.grpadclis
759:     *   SigCdPam eh tabela de parametros de LINHA UNICA - sem WHERE (o legado
760:     *   tambem faz GO TOP e le o primeiro registro).
761:     *--------------------------------------------------------------------------
762:     PROCEDURE CarregarGrupoPadraoCliente()
763:         LOCAL loc_lSucesso, loc_lProsseguir, loc_nResultado, loc_oErro
764:         loc_lSucesso    = .F.
765:         loc_lProsseguir = .T.
766: 
767:         *-- Validacao de UI e teste automatizado rodam sem conexao SQL
768:         IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
769:             loc_lProsseguir = .F.
770:         ENDIF
771:         IF TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste

*-- Linhas 792 a 815:
792:                     USE IN cursor_4c_GrupoPadrao
793:                 ENDIF
794: 
795:                 loc_nResultado = SQLEXEC(gnConnHandle, ;
796:                     "SELECT grpadclis FROM SigCdPam", ;
797:                     "cursor_4c_GrupoPadrao")
798: 
799:                 IF loc_nResultado > 0
800:                     SELECT cursor_4c_GrupoPadrao
801:                     GO TOP
802:                     IF !EOF()
803:                         THIS.this_cGrupoPadraoCli = ;
804:                             ALLTRIM(TratarNulo(cursor_4c_GrupoPadrao.grpadclis, ""))
805:                         loc_lSucesso = .T.
806:                     ENDIF
807:                 ELSE
808:                     MsgErro("Erro ao carregar o grupo padr" + CHR(227) + "o de clientes:" + ;
809:                         CHR(13) + CapturarErroSQL(), "Erro SQL")
810:                 ENDIF
811: 
812:                 IF USED("cursor_4c_GrupoPadrao")
813:                     USE IN cursor_4c_GrupoPadrao
814:                 ENDIF
815:             CATCH TO loc_oErro

*-- Linhas 967 a 986:
967:             USE IN cursor_4c_ValTecnico
968:         ENDIF
969: 
970:         loc_nResultado = SQLEXEC(gnConnHandle, ;
971:             "SELECT Usuarios FROM SigCdUsu WHERE Usuarios = " + EscaparSQL(loc_cValor), ;
972:             "cursor_4c_ValTecnico")
973: 
974:         IF loc_nResultado > 0 AND USED("cursor_4c_ValTecnico") AND !EOF("cursor_4c_ValTecnico")
975:             loc_oPg.txt_4c_Tecnico.Value = ALLTRIM(cursor_4c_ValTecnico.Usuarios)
976:         ELSE
977:             THIS.AbrirBuscaTecnico()
978:         ENDIF
979: 
980:         IF USED("cursor_4c_ValTecnico")
981:             USE IN cursor_4c_ValTecnico
982:         ENDIF
983:     ENDPROC
984: 
985:     *--------------------------------------------------------------------------
986:     * AbrirBuscaTecnico - Picker de Atendente (SigCdUsu.Usuarios)

*-- Linhas 999 a 1017:
999:                 loc_oBusca.Show()
1000:             ENDIF
1001:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaTecnico")
1002:                 SELECT cursor_4c_BuscaTecnico
1003:                 loc_oPg.txt_4c_Tecnico.Value = ALLTRIM(cursor_4c_BuscaTecnico.Usuarios)
1004:             ENDIF
1005:             IF USED("cursor_4c_BuscaTecnico")
1006:                 USE IN cursor_4c_BuscaTecnico
1007:             ENDIF
1008:             loc_oBusca.Release()
1009:         ENDIF
1010:     ENDPROC
1011: 
1012:     *--------------------------------------------------------------------------
1013:     * ValidarCliente - Codigo do Cliente (SigCdCli.Iclis/Rclis), filtrado
1014:     *   pelo grupo padrao do Init legado (this_cGrupoPadraoCli / SigCdCli.Grupos).
1015:     *   Substitui fAcessoContas (PROIBIDO - auto-carrega 1o match parcial sem
1016:     *   selecao explicita) pelo padrao canonico Enter/Tab exato + picker.
1017:     *--------------------------------------------------------------------------

*-- Linhas 1045 a 1067:
1045:             USE IN cursor_4c_ValCliente
1046:         ENDIF
1047: 
1048:         loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE Iclis = " + EscaparSQL(loc_cValor)
1049:         IF !EMPTY(THIS.this_cGrupoPadraoCli)
1050:             loc_cSQL = loc_cSQL + " AND Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli)
1051:         ENDIF
1052:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ValCliente")
1053: 
1054:         IF loc_nResultado > 0 AND USED("cursor_4c_ValCliente") AND !EOF("cursor_4c_ValCliente")
1055:             loc_oPg.txt_4c_NomCli.Value = ALLTRIM(cursor_4c_ValCliente.Rclis)
1056:         ELSE
1057:             THIS.AbrirBuscaCliente()
1058:         ENDIF
1059: 
1060:         IF USED("cursor_4c_ValCliente")
1061:             USE IN cursor_4c_ValCliente
1062:         ENDIF
1063: 
1064:         *-- getNomCli.When legado: reabilita a busca por nome SO se Cliente ficou vazio
1065:         loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
1066:     ENDPROC
1067: 

*-- Linhas 1073 a 1105:
1073:         loc_oPg = THIS.pgf_4c_Paginas.Page1
1074: 
1075:         loc_cFiltro = IIF(!EMPTY(THIS.this_cGrupoPadraoCli), ;
1076:             "Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli), "")
1077: 
1078:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1079:             "SigCdCli", "cursor_4c_BuscaCliente", "Iclis", ;
1080:             ALLTRIM(loc_oPg.txt_4c_Cliente.Value), "Selecionar Cliente", ;
1081:             .F., .T., loc_cFiltro)
1082: 
1083:         IF VARTYPE(loc_oBusca) = "O"
1084:             IF !loc_oBusca.this_lAchouRegistro
1085:                 loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
1086:                 loc_oBusca.mAddColuna("Rclis", "", "Nome")
1087:                 loc_oBusca.Show()
1088:             ENDIF
1089:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCliente")
1090:                 SELECT cursor_4c_BuscaCliente
1091:                 loc_oPg.txt_4c_Cliente.Value = ALLTRIM(cursor_4c_BuscaCliente.Iclis)
1092:                 loc_oPg.txt_4c_NomCli.Value  = ALLTRIM(cursor_4c_BuscaCliente.Rclis)
1093:             ENDIF
1094:             IF USED("cursor_4c_BuscaCliente")
1095:                 USE IN cursor_4c_BuscaCliente
1096:             ENDIF
1097:             loc_oBusca.Release()
1098:         ENDIF
1099: 
1100:         loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
1101:     ENDPROC
1102: 
1103:     *--------------------------------------------------------------------------
1104:     * ValidarNomCli - Nome do Cliente (SigCdCli.Rclis), busca reversa so
1105:     *   habilitada quando o Cliente (codigo) esta vazio (getNomCli.When legado).

*-- Linhas 1137 a 1159:
1137:             USE IN cursor_4c_ValNomCli
1138:         ENDIF
1139: 
1140:         loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE Rclis = " + EscaparSQL(loc_cValor)
1141:         IF !EMPTY(THIS.this_cGrupoPadraoCli)
1142:             loc_cSQL = loc_cSQL + " AND Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli)
1143:         ENDIF
1144:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ValNomCli")
1145: 
1146:         IF loc_nResultado > 0 AND USED("cursor_4c_ValNomCli") AND !EOF("cursor_4c_ValNomCli")
1147:             loc_oPg.txt_4c_Cliente.Value = ALLTRIM(cursor_4c_ValNomCli.Iclis)
1148:             loc_oPg.txt_4c_NomCli.Value  = ALLTRIM(cursor_4c_ValNomCli.Rclis)
1149:         ELSE
1150:             THIS.AbrirBuscaNomCli()
1151:         ENDIF
1152: 
1153:         IF USED("cursor_4c_ValNomCli")
1154:             USE IN cursor_4c_ValNomCli
1155:         ENDIF
1156: 
1157:         loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
1158:     ENDPROC
1159: 

*-- Linhas 1165 a 1197:
1165:         loc_oPg = THIS.pgf_4c_Paginas.Page1
1166: 
1167:         loc_cFiltro = IIF(!EMPTY(THIS.this_cGrupoPadraoCli), ;
1168:             "Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli), "")
1169: 
1170:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1171:             "SigCdCli", "cursor_4c_BuscaCliente", "Rclis", ;
1172:             ALLTRIM(loc_oPg.txt_4c_NomCli.Value), "Selecionar Cliente", ;
1173:             .F., .T., loc_cFiltro)
1174: 
1175:         IF VARTYPE(loc_oBusca) = "O"
1176:             IF !loc_oBusca.this_lAchouRegistro
1177:                 loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
1178:                 loc_oBusca.mAddColuna("Rclis", "", "Nome")
1179:                 loc_oBusca.Show()
1180:             ENDIF
1181:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCliente")
1182:                 SELECT cursor_4c_BuscaCliente
1183:                 loc_oPg.txt_4c_Cliente.Value = ALLTRIM(cursor_4c_BuscaCliente.Iclis)
1184:                 loc_oPg.txt_4c_NomCli.Value  = ALLTRIM(cursor_4c_BuscaCliente.Rclis)
1185:             ENDIF
1186:             IF USED("cursor_4c_BuscaCliente")
1187:                 USE IN cursor_4c_BuscaCliente
1188:             ENDIF
1189:             loc_oBusca.Release()
1190:         ENDIF
1191: 
1192:         loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
1193:     ENDPROC
1194: 
1195:     *--------------------------------------------------------------------------
1196:     * ValidarClass - Classificacao (SigCdSCl.Codigos/Descs). O legado so
1197:     *   exibe o CODIGO no campo (sem textbox de descricao separado na tela).

*-- Linhas 1224 a 1243:
1224:             USE IN cursor_4c_ValClass
1225:         ENDIF
1226: 
1227:         loc_nResultado = SQLEXEC(gnConnHandle, ;
1228:             "SELECT Codigos FROM SigCdSCl WHERE Codigos = " + EscaparSQL(loc_cValor), ;
1229:             "cursor_4c_ValClass")
1230: 
1231:         IF loc_nResultado > 0 AND USED("cursor_4c_ValClass") AND !EOF("cursor_4c_ValClass")
1232:             loc_oPg.txt_4c_Class.Value = ALLTRIM(cursor_4c_ValClass.Codigos)
1233:         ELSE
1234:             THIS.AbrirBuscaClass()
1235:         ENDIF
1236: 
1237:         IF USED("cursor_4c_ValClass")
1238:             USE IN cursor_4c_ValClass
1239:         ENDIF
1240:     ENDPROC
1241: 
1242:     *--------------------------------------------------------------------------
1243:     * AbrirBuscaClass - Picker de Classificacao (SigCdSCl.Codigos/Descs)

*-- Linhas 1257 a 1275:
1257:                 loc_oBusca.Show()
1258:             ENDIF
1259:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaClass")
1260:                 SELECT cursor_4c_BuscaClass
1261:                 loc_oPg.txt_4c_Class.Value = ALLTRIM(cursor_4c_BuscaClass.Codigos)
1262:             ENDIF
1263:             IF USED("cursor_4c_BuscaClass")
1264:                 USE IN cursor_4c_BuscaClass
1265:             ENDIF
1266:             loc_oBusca.Release()
1267:         ENDIF
1268:     ENDPROC
1269: 
1270:     *==========================================================================
1271:     * EVENTOS PRINCIPAIS DOS BOTOES - cmg_4c_Botoes (btnReport do frmrelatorio)
1272:     *
1273:     * Form REPORT: o legado NAO tem barra CRUD (nem frmcadastro nem Grupo_Op no
1274:     * SCX). Os botoes vem do framework (frmrelatorio.btnReport) e o Click dele
1275:     * (docs/FRAMEWORK_class_codigo_fonte.txt) faz:

*-- Linhas 1420 a 1438:
1420:             ENDIF
1421: 
1422:             IF loc_lProsseguir
1423:                 SELECT (loc_cCursor)
1424:                 GO TOP
1425:                 IF LOWER(ALLTRIM(JUSTEXT(loc_cArquivo))) == "xls"
1426:                     COPY TO (loc_cArquivo) TYPE XL5
1427:                 ELSE
1428:                     COPY TO (loc_cArquivo) DELIMITED WITH "" WITH CHARACTER ";"
1429:                 ENDIF
1430:                 MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Arquivos Email")
1431:             ENDIF
1432:         CATCH TO loc_oErro
1433:             MsgErro(loc_oErro.Message + CHR(13) + ;
1434:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1435:                 "Procedure: " + loc_oErro.Procedure, "Arquivos Email")
1436:         ENDTRY
1437:     ENDPROC
1438: 

*-- Linhas 1456 a 1474:
1456:     *       iTipo         = ThisForm.OptOrdem.Value
1457:     *   As datas passam por ConverterParaData (regra #16: TTOD() estoura
1458:     *   erro 11 com DATE, e o TextBox nasce com .Value = {}).
1459:     *   OptOrdem/optSintetico tem ControlSource numerico 1-based: o Value do
1460:     *   OptionGroup EH o valor esperado pelo BO - sem +1/-1.
1461:     *--------------------------------------------------------------------------
1462:     PROTECTED PROCEDURE FormParaRelatorio()
1463:         LOCAL loc_oPg, loc_lSucesso, loc_oErro
1464:         loc_lSucesso = .F.
1465:         TRY
1466:             loc_oPg = THIS.pgf_4c_Paginas.Page1
1467: 
1468:             WITH THIS.this_oRelatorio
1469:                 .this_dDtInicial = ConverterParaData(loc_oPg.txt_4c_DtInicial.Value)
1470:                 .this_dDtFinal   = ConverterParaData(loc_oPg.txt_4c_DtFinal.Value)
1471:                 .this_cCliente   = ALLTRIM(loc_oPg.txt_4c_Cliente.Value)
1472:                 .this_cNomCli    = ALLTRIM(loc_oPg.txt_4c_NomCli.Value)
1473:                 .this_cTecnico   = ALLTRIM(loc_oPg.txt_4c_Tecnico.Value)
1474:                 .this_cClass     = ALLTRIM(loc_oPg.txt_4c_Class.Value)

*-- Linhas 1671 a 1689:
1671:     *   Guard de BO VIRGEM: se nenhum filtro e nenhuma data estao preenchidos
1672:     *   no BO, o metodo NAO toca na tela - espelhar o vazio APAGARIA o que o
1673:     *   usuario acabou de digitar.
1674:     *   OptOrdem / optSintetico tem ControlSource numerico 1-based: o valor do
1675:     *   BO EH o Value do OptionGroup, sem +1/-1; valor fora da faixa cai no
1676:     *   default 1 (nunca 0, que deixaria o grupo sem nenhum botao marcado).
1677:     *   PROTECTED EXPLICITO - FormBase ja declara este hook como PROTECTED.
1678:     *--------------------------------------------------------------------------
1679:     PROTECTED FUNCTION BOParaForm()
1680:         LOCAL loc_oPg, loc_oBO, loc_lSucesso, loc_lProsseguir, loc_oErro
1681: 
1682:         loc_lSucesso    = .F.
1683:         loc_lProsseguir = .T.
1684: 
1685:         IF VARTYPE(THIS.this_oRelatorio) != "O"
1686:             loc_lProsseguir = .F.
1687:         ENDIF
1688:         IF loc_lProsseguir
1689:             IF VARTYPE(THIS.pgf_4c_Paginas) != "O"


### BO (C:\4c\projeto\app\classes\SigAtCrtBO.prg):
*==============================================================================
* SIGATCRTBO.PRG
* Business Object do Relatorio de Atendimentos (SigAtCrt / SIGCDSOS)
*
* Herda de RelatorioBase
*==============================================================================

DEFINE CLASS SigAtCrtBO AS RelatorioBase

    *-- Filtros do relatorio (espelham os controles de FormSigAtCrt)
    this_cCliente       = ""
    this_cNomCli        = ""
    this_cTecnico       = ""
    this_cClass         = ""
    this_dDtInicial     = {}
    this_dDtFinal       = {}
    this_nSintetico     = 1
    this_nOrdem         = 1

    *-- Cursor principal consumido pelo FRX apos PrepararDados (dbRelatorio.Detalhe)
    this_cCursorDados   = "dbRelatorio"

    *--------------------------------------------------------------------------
    * Init - Inicializa propriedades padrao do RelatorioBase
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cTabela      = "SigCdSOs"
        THIS.this_cCampoChave  = "Numos"

        THIS.this_cCliente     = ""
        THIS.this_cNomCli      = ""
        THIS.this_cTecnico     = ""
        THIS.this_cClass       = ""
        THIS.this_dDtInicial   = {}
        THIS.this_dDtFinal     = {}
        THIS.this_nSintetico   = 1
        THIS.this_nOrdem       = 1
        THIS.this_cCursorDados = "dbRelatorio"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta os cursores dbCabecalho/dbCabeca/dbRelatorio
    * consumidos pelo FRX, replicando literalmente a logica original de
    * SigAtCrt.processamento (6 ordens de agrupamento x Sintetico/Analitico)
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cCliente, loc_cTecnico, loc_cClassifica, loc_lSintetico, loc_nTipo
        LOCAL loc_dDtFinalT, loc_cEmpresa, loc_cTitulo, loc_cSubTit, loc_cFiltros
        LOCAL loc_cCond, loc_cQuery, loc_nResult, loc_nTotal
        LOCAL loc_cVGira, loc_nVSoma, loc_lJaPassou, loc_cSClasse
        LOCAL loc_cVDetalhe, loc_cVCabeca, loc_cVTipo, loc_cTotal

        loc_lSucesso = .F.
        TRY
            *-- Validacao obrigatoria (fiel ao processamento original)
            IF EMPTY(THIS.this_dDtInicial) OR EMPTY(THIS.this_dDtFinal)
                THIS.this_cMensagemErro = "Data inicial e final devem ser informadas"
                loc_lSucesso = .F.
            ELSE
                IF THIS.this_dDtFinal < THIS.this_dDtInicial
                    THIS.this_cMensagemErro = "Data final n" + CHR(227) + "o pode ser menor que a inicial"
                    loc_lSucesso = .F.
                ELSE
                    *-- Inicializacao das variaveis (fiel ao processamento original)
                    loc_cCliente    = ALLTRIM(THIS.this_cCliente)
                    loc_cTecnico    = ALLTRIM(THIS.this_cTecnico)
                    loc_cClassifica = ALLTRIM(THIS.this_cClass)
                    loc_lSintetico  = (THIS.this_nSintetico = 1)
                    loc_nTipo       = THIS.this_nOrdem

                    *-- Dtaberts eh datetime - fim do periodo cobre o dia inteiro
                    loc_dDtFinalT = DATETIME(YEAR(THIS.this_dDtFinal), MONTH(THIS.this_dDtFinal), ;
                                              DAY(THIS.this_dDtFinal), 23, 59, 59)

                    *-- Cabecalho: nome da empresa (go_4c_Sistema.cCodEmpresa, NUNCA _EMPR)
                    IF USED("crSigCdEmp")
                        USE IN crSigCdEmp
                    ENDIF
                    loc_cQuery = "SELECT Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa)
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crSigCdEmp")
                    IF loc_nResult > 0 AND USED("crSigCdEmp") AND !EOF("crSigCdEmp")
                        loc_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa) + " - " + ALLTRIM(NVL(crSigCdEmp.Razas, ""))
                    ELSE
                        loc_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa)
                    ENDIF

                    loc_cTitulo = "SAC - Relat" + CHR(243) + "rio de Atendimento - " + ;
                                  IIF(loc_lSintetico, "Sint" + CHR(233) + "tico", "Anal" + CHR(237) + "tico")
                    loc_cTitulo = ALLTRIM(loc_cTitulo)

                    DO CASE
                        CASE loc_nTipo = 1
                            loc_cSubTit = "Por Cliente"
                        CASE loc_nTipo = 2
                            loc_cSubTit = "Por Cliente / Classifica" + CHR(231) + CHR(227) + "o"
                        CASE loc_nTipo = 3
                            loc_cSubTit = "Por Atendente"
                        CASE loc_nTipo = 4
                            loc_cSubTit = "Por Classifica" + CHR(231) + CHR(227) + "o"
                        CASE loc_nTipo = 5
                            loc_cSubTit = "Por Atendente"
                        CASE loc_nTipo = 6
                            loc_cSubTit = "Por Classifica" + CHR(231) + CHR(227) + "o / Sub-Classifica" + CHR(231) + CHR(227) + "o"
                    ENDCASE
                    loc_cSubTit = loc_cSubTit + " - Per" + CHR(237) + "odo : " + DTOC(THIS.this_dDtInicial) + " a " + DTOC(THIS.this_dDtFinal)

                    loc_cFiltros = "" + ;
                        IIF(!EMPTY(loc_cCliente), " Cliente : " + loc_cCliente, "") + ;
                        IIF(!EMPTY(loc_cTecnico), " Atendente : " + loc_cTecnico, "") + ;
                        IIF(!EMPTY(loc_cClassifica), " Classifica" + CHR(231) + CHR(227) + "o : " + loc_cClassifica, "")

                    *-- Cria os cursores de cabecalho e detalhe do relatorio
                    IF USED("dbCabecalho")
                        USE IN dbCabecalho
                    ENDIF
                    CREATE CURSOR dbCabecalho (Empresa C(80), Titulo C(80), SubTit C(80), Filtros C(80))
                    INSERT INTO dbCabecalho (Empresa, Titulo, SubTit, Filtros) ;
                        VALUES (loc_cEmpresa, loc_cTitulo, loc_cSubTit, loc_cFiltros)

                    IF USED("dbCabeca")
                        USE IN dbCabeca
                    ENDIF
                    CREATE CURSOR dbCabeca (Cabeca C(100))

                    IF USED("dbRelatorio")
                        USE IN dbRelatorio
                    ENDIF
                    CREATE CURSOR dbRelatorio (Detalhe C(200), Cabeca C(100), Tipo C(1))

                    *-- Monta a condicao do periodo + filtros (fiel ao processamento original)
                    loc_cCond = "a.Dtaberts BETWEEN " + FormatarDataSQL(THIS.this_dDtInicial) + ;
                                " AND " + FormatarDataSQL(loc_dDtFinalT)
                    IF !EMPTY(loc_cCliente)
                        loc_cCond = loc_cCond + " AND a.Codclis = " + EscaparSQL(loc_cCliente)
                    ENDIF
                    IF !EMPTY(loc_cTecnico)
                        loc_cCond = loc_cCond + " AND a.Atends = " + EscaparSQL(loc_cTecnico)
                    ENDIF
                    IF !EMPTY(loc_cClassifica)
                        loc_cCond = loc_cCond + " AND a.Class = " + EscaparSQL(loc_cClassifica)
                    ENDIF

                    *-- Monta a ordem para os grupos (cursor Tempo - estrutura padrao 1..5)
                    IF USED("Tempo")
                        USE IN Tempo
                    ENDIF
                    CREATE CURSOR Tempo (Numos N(10), Ocors C(40), Codclis C(10), Class C(20), ;
                                         Atends C(10), NomCli C(50), Total N(10), Tipo C(1), PorCem C(5))

                    IF USED("crTmpSac")
                        USE IN crTmpSac
                    ENDIF

                    IF loc_nTipo >= 1 AND loc_nTipo <= 5
                        loc_cQuery = "SELECT a.Numos, a.Obss AS Ocors, a.Codclis, a.Class, a.Atends, b.Rclis AS NomCli" + ;
                                     " FROM SigCdSOs a, SigCdCli b" + ;
                                     " WHERE " + loc_cCond + " AND a.Codclis = b.Iclis"
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crTmpSac")

                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (crTmpSac)"
                            loc_lSucesso = .F.
                        ELSE
                            loc_lSucesso = .T.

                            DO CASE
                                CASE loc_nTipo = 1
                                    IF USED("cTempo1")
                                        USE IN cTempo1
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Codclis, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "1" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Tipo ;
                                          INTO CURSOR cTempo1 READWRITE
                                    ELSE
                                        SELECT Codclis, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "1" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Numos, Tipo ;
                                          INTO CURSOR cTempo1 READWRITE
                                    ENDIF

                                    SELECT cTempo1
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 2
                                    IF USED("cTempo2")
                                        USE IN cTempo2
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Codclis, Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "2" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Class, Tipo ;
                                          INTO CURSOR cTempo2 READWRITE
                                    ELSE
                                        SELECT Codclis, Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "2" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Class, Numos, Tipo ;
                                          INTO CURSOR cTempo2 READWRITE
                                    ENDIF

                                    SELECT cTempo2
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 3
                                    IF USED("cTempo3")
                                        USE IN cTempo3
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Atends, Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(NomCli) AS NomCli, "3" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Class, Tipo ;
                                          INTO CURSOR cTempo3 READWRITE
                                    ELSE
                                        SELECT Atends, Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(NomCli) AS NomCli, "3" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Class, Numos, Tipo ;
                                          INTO CURSOR cTempo3 READWRITE
                                    ENDIF

                                    SELECT cTempo3
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 4
                                    IF USED("cTempo4")
                                        USE IN cTempo4
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "4" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Class, Tipo ;
                                          INTO CURSOR cTempo4 READWRITE
                                    ELSE
                                        SELECT Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "4" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Class, Numos, Tipo ;
                                          INTO CURSOR cTempo4 READWRITE
                                    ENDIF

                                    SELECT cTempo4
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 5
                                    IF USED("cTempo5")
                                        USE IN cTempo5
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Atends, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Class) AS Class, MAX(NomCli) AS NomCli, ;
                                               "5" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Tipo ;
                                          INTO CURSOR cTempo5 READWRITE
                                    ELSE
                                        SELECT Atends, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, MAX(Codclis) AS Codclis, ;
                                               MAX(Class) AS Class, MAX(NomCli) AS NomCli, "5" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Numos, Tipo ;
                                          INTO CURSOR cTempo5 READWRITE
                                    ENDIF

                                    SELECT cTempo5
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN
                            ENDCASE
                        ENDIF
                    ELSE
                        *-- loc_nTipo = 6: Por Classificacao + Sub-Classificacao (SigCdSOI)
                        loc_cQuery = "SELECT a.Numos, a.Obss AS Ocors, a.Codclis, a.Class, a.Atends, b.Csubclas" + ;
                                     " FROM SigCdSOs a, SigCdSOI b" + ;
                                     " WHERE " + loc_cCond + " AND a.Numos = b.Numos"
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crTmpSac")

                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (crTmpSac)"
                            loc_lSucesso = .F.
                        ELSE
                            IF USED("cTempo6")
                                USE IN cTempo6
                            ENDIF
                            SELECT Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, Codclis, Class, Atends, Csubclas, ;
                                   SUM(1) AS Total, "6" AS Tipo ;
                              FROM crTmpSac ;
                             GROUP BY Numos, Codclis, Class, Atends, Csubclas, Tipo ;
                             ORDER BY Class, Csubclas ;
                              INTO CURSOR cTempo6

                            IF USED("Tempo")
                                USE IN Tempo
                            ENDIF
                            SELECT Class, Csubclas, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                   MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(Numos) AS Numos_SubClass, ;
                                   MAX(Total) AS Total, MAX(Tipo) AS Tipo, COUNT(Csubclas) AS TotcSubClas ;
                              FROM cTempo6 ;
                             GROUP BY Class, Csubclas ;
                             ORDER BY Class, Csubclas ;
                              INTO CURSOR Tempo

                            IF USED("crTotcSubClas")
                                USE IN crTotcSubClas
                            ENDIF
                            SELECT Class, SUM(TotcSubClas) AS TotalClass ;
                              FROM Tempo ;
                             GROUP BY Class ;
                              INTO CURSOR crTotcSubClas
                            INDEX ON Class TAG Class

                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF

                    *-- Monta o detalhe do relatorio (SCAN sobre Tempo) - fiel ao original
                    IF loc_lSucesso
                        loc_cVGira    = ""
                        loc_nVSoma    = 0
                        loc_lJaPassou = .F.

                        SELECT Tempo
                        GO TOP

                        IF !EOF()
                            loc_cSClasse = ""
                            DO WHILE !EOF("Tempo")
                                loc_cVTipo = Tempo.Tipo
                                DO CASE
                                    CASE loc_cVTipo = "1"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            " Cliente                Nome                 Total    %", ;
                                            " Cliente                Nome                 O.S.                   Descri" + CHR(231) + CHR(227) + "o                  Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "2"
                                        IF loc_cVGira <> Tempo.Codclis
                                            loc_cVGira = Tempo.Codclis
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ELSE
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                SPACE(42) + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                SPACE(42) + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ENDIF
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            " Cliente              Nome                     Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            " Cliente              Nome                     Classifica" + CHR(231) + CHR(227) + "o        O.S.      Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "3"
                                        IF loc_cVGira <> Tempo.Atends
                                            loc_cVGira = Tempo.Atends
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                "   " + Tempo.Atends + "   " + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                "   " + Tempo.Atends + "   " + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ELSE
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                SPACE(16) + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                SPACE(16) + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ENDIF
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "  Atendente          Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            "  Atendente          Classifica" + CHR(231) + CHR(227) + "o        O.S.      Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "4"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "     Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            "     Classifica" + CHR(231) + CHR(227) + "o        O.S.                      Descri" + CHR(231) + CHR(227) + "o                Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "5"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            "   " + Tempo.Atends + "   " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            "   " + Tempo.Atends + "      " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "  Atendente          Total    %", ;
                                            "  Atendente          O.S.                      Descri" + CHR(231) + CHR(227) + "o                Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "6"
                                        loc_cTotal = PADL(ALLTRIM(STR(Tempo.TotcSubClas, 8)), 8)
                                        IF loc_cSClasse <> Tempo.Class
                                            loc_cSClasse = Tempo.Class
                                            loc_cVCabeca = IIF(loc_lSintetico, ;
                                                "  Classifica" + CHR(231) + CHR(227) + "o" + CHR(9) + CHR(9) + "    Sub-Classifica" + CHR(231) + CHR(227) + "o " + CHR(9) + CHR(9) + CHR(9) + CHR(9) + "                  Total", ;
                                                "  Classifica" + CHR(231) + CHR(227) + "o         Sub-Classifica" + CHR(231) + CHR(227) + "o                                 Total")
                                            IF !loc_lJaPassou
                                                INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                                loc_lJaPassou = .T.
                                            ENDIF
                                            IF SEEK(Tempo.Class, "crTotcSubClas", "Class")
                                                loc_cTotal = PADL(ALLTRIM(STR(crTotcSubClas.TotalClass, 8)), 8)
                                            ENDIF

                                            loc_cVDetalhe = ALLTRIM(Tempo.Class) + SPACE(66 - LEN(ALLTRIM(Tempo.Class))) + loc_cTotal
                                            SELECT dbRelatorio
                                            APPEND BLANK
                                            REPLACE Tipo WITH "C"
                                            SELECT Tempo
                                            INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, "C")
                                            loc_cVCabeca = ""
                                            loc_cTotal = PADL(ALLTRIM(STR(Tempo.TotcSubClas, 8)), 8)
                                        ENDIF
                                        loc_cVDetalhe = "  " + IIF(EMPTY(loc_cVCabeca), SPACE(10), ALLTRIM(Tempo.Class)) + SPACE(12) + SUBSTR(Tempo.Csubclas, 1, 40) + SPACE(2) + loc_cTotal
                                        INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                        loc_cVCabeca = ""
                                        SELECT Tempo
                                        SKIP
                                        LOOP
                                ENDCASE

                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                loc_nVSoma = loc_nVSoma + Tempo.Total
                                SELECT Tempo
                                SKIP
                                IF loc_cVTipo <> Tempo.Tipo
                                    DO CASE
                                        CASE loc_cVTipo = "1"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(35), SPACE(84)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "2"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(15), SPACE(70)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "3"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(20), SPACE(30)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "4"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(4), SPACE(55)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "5"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(9), SPACE(60)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                    ENDCASE
                                    loc_cVCabeca = ""
                                    INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                    loc_nVSoma = 0
                                ENDIF
                            ENDDO

                            SELECT dbCabeca
                            GO TOP

                            SELECT dbRelatorio
                            IF loc_cVTipo = "6"
                                GO BOTTOM
                                IF USED("crTotalGeral")
                                    USE IN crTotalGeral
                                ENDIF
                                SELECT SPACE(1) AS Agrupar, SUM(TotcSubClas) AS TotalGeral FROM Tempo INTO CURSOR crTotalGeral GROUP BY 1
                                loc_cTotal = PADL(ALLTRIM(STR(crTotalGeral.TotalGeral, 8)), 8)
                                loc_cVDetalhe = "Total Geral" + SPACE(66 - LEN(ALLTRIM("Total Geral"))) + loc_cTotal
                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES ("", "", "C")
                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, "", "C")
                                SELECT dbRelatorio
                            ENDIF

                            GO TOP IN dbRelatorio
                        ENDIF

                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * EmitirRelatorio - Funil UNICO dos tres modos de saida do relatorio.
    *   Reproduz a ORDEM do btnReport.Click do frmrelatorio legado:
    *       llRet = ThisForm.Processamento()
    *       If llRet And (Used() And Not Eof()) -> Visualizacao / Impressao
    *   Os tres guards abaixo sao o "Used() And Not Eof()" do legado mais o que
    *   o REPORT FORM exige para nao falhar em silencio:
    *     1. o FRX existe em reports\ (senao o VFP estoura "File does not
    *        exist" sem dizer qual arquivo);
    *     2. o cursor do relatorio esta populado (senao o preview abre EM
    *        BRANCO, sem nenhuma mensagem);
    *     3. o alias CORRENTE eh o this_cCursorDados, posicionado no topo - o
    *        FRX SigAtCrt le Detalhe e Tipo SEM qualificar o alias (contrato de
    *        alias do FRX legado; dbCabecalho/dbCabeca sao qualificados).
    *   par_cModo: "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION EmitirRelatorio(par_cModo)
        LOCAL loc_lSucesso, loc_lProsseguir, loc_cFRX, loc_oErro

        loc_lSucesso    = .F.
        loc_lProsseguir = .T.
        loc_cFRX        = FULLPATH(gc_4c_CaminhoReports + "SigAtCrt.frx")

        *-- Mensagem de erro de execucao anterior nao pode vazar para esta
        THIS.this_cMensagemErro = ""

        TRY
            IF !FILE(loc_cFRX)
                THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + ;
                    CHR(227) + "o encontrado: " + loc_cFRX
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                *-- Processamento() do legado: monta dbCabecalho/dbCabeca/dbRelatorio
                IF !THIS.PrepararDados()
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                IF !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
                    *-- Aviso exibido aqui; this_cMensagemErro fica VAZIA de
                    *   proposito para o form nao repetir a mensagem
                    MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                        "Relat" + CHR(243) + "rio de Atendimentos")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                SELECT (THIS.this_cCursorDados)
                GO TOP
                THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe relatorio em preview na tela (SigAtCrt.visualizacao -
    * "Report Form SigAtCrt Preview")
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        RETURN THIS.EmitirRelatorio("PREVIEW")
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime relatorio com dialogo de selecao de impressora
    * (SigAtCrt.impressao - "Report Form SigAtCrt To Printer Prompt Noconsole")
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        RETURN THIS.EmitirRelatorio("PRINTER_PROMPT")
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirSilencioso - Imprime relatorio sem dialogo de impressora
    * (SigAtCrt.documento - "Report Form SigAtCrt To Printer NoConsole")
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirSilencioso()
        RETURN THIS.EmitirRelatorio("PRINTER")
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna mensagem do ultimo erro ocorrido
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Nao aplicavel para relatorio (sem CRUD)
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        RETURN ""
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio ao destruir o objeto
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("crSigCdEmp")
            USE IN crSigCdEmp
        ENDIF
        IF USED("dbCabecalho")
            USE IN dbCabecalho
        ENDIF
        IF USED("dbCabeca")
            USE IN dbCabeca
        ENDIF
        IF USED("dbRelatorio")
            USE IN dbRelatorio
        ENDIF
        IF USED("crTmpSac")
            USE IN crTmpSac
        ENDIF
        IF USED("Tempo")
            USE IN Tempo
        ENDIF
        IF USED("cTempo1")
            USE IN cTempo1
        ENDIF
        IF USED("cTempo2")
            USE IN cTempo2
        ENDIF
        IF USED("cTempo3")
            USE IN cTempo3
        ENDIF
        IF USED("cTempo4")
            USE IN cTempo4
        ENDIF
        IF USED("cTempo5")
            USE IN cTempo5
        ENDIF
        IF USED("cTempo6")
            USE IN cTempo6
        ENDIF
        IF USED("crTotcSubClas")
            USE IN crTotcSubClas
        ENDIF
        IF USED("crTotalGeral")
            USE IN crTotalGeral
        ENDIF
        DODEFAULT()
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
                    loc_cArquivo = SYS(5) + CURDIR() + "SigAtCrt_" + ;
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

