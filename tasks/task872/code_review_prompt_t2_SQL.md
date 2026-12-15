# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (4)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CEMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: TPCADS, 0, DATAS, EMPS, CONTAS, OPERS, NFS, GRUPOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ICLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: TPCADS, 0, DATAS, EMPS, CONTAS, OPERS, NFS, GRUPOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'READONLY' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: TPCADS, 0, DATAS, EMPS, CONTAS, OPERS, NFS, GRUPOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'USUARIOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: TPCADS, 0, DATAS, EMPS, CONTAS, OPERS, NFS, GRUPOS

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
  DeleteMark = .F.
		lcQuery = [Select 1 as Marca, Codigos, Descrs ] + ;
				    [From SigCdGcr ] + ;
		If .PodataMgr.SqlExecute(lcQuery, [crGrdGccr]) < 1
		Select crGrdGccr
		.grdGrupos.column1.ControlSource = [crGrdGccr.marca]
		.grdGrupos.column2.ControlSource = [crGrdGccr.Codigos]
		.grdGrupos.column3.ControlSource = [crGrdGccr.Descrs]
		lcSql = [Select TitOpcS, TitOpcN, TitOpcA From SigCdPac]
		If ThisForm.Podatamgr.Sqlexecute(lcSql,'LocalParac') < 1
		Select LocalParac
lcQuery = [Select Datas, cIdChaves, Contas, Opers, Valors, Cotacaos ] + ;
		    [From SigMvCcr ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'csSelecao') < 1)
Select crGrdGccr
		lcQuery = [Select Datas, cIdChaves, Contas, Opers, Valors, Cotacaos ] + ;
				    [From SigMvCcr ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'csSelecao1') < 1)
		Select csSelecao1
			Insert Into csSelecao From Memvar
Update csSelecao Set Datas = Nvl(csSelecao.Datas, Ctod(''))
Select Dtos(Nvl(Datas, Ctod(''))) as Datas, ;
  From csSelecao a ;
Select Distinct Contas ;
  From csSelecao ;
Select csContas
	oProg.Update(.t.)
		Insert Into crSigCdCli (IClis, RClis) Values (TmpCli.IClis, Iif(Empty(TmpCli.Razaos), TmpCli.RClis, TmpCli.Razaos))
Select csMovimento
Select crGrdGccr
Select crGrdGccr

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGREMCD.prg) - TRECHOS RELEVANTES PARA PASS SQL (2264 linhas total):

*-- Linhas 598 a 616:
598:             .Visible   = .T.
599:         ENDWITH
600: 
601:         *-- optSelecao (Creditos/Debitos/Ambos) - ControlSource NUMERICO,
602:         *   Value = indice 1-based (regra CLAUDE.md #188): Option1=Creditos,
603:         *   Option2=Debitos, Option3=Ambos(default, Value=1 no SCX legado)
604:         loc_oPagina.AddObject("obj_4c_OptSelecao", "OptionGroup")
605:         WITH loc_oPagina.obj_4c_OptSelecao
606:             .Top         = 94
607:             .Left        = 233
608:             .Width       = 249
609:             .Height      = 27
610:             .ButtonCount = 3
611:             .BackStyle   = 0
612:             .BorderStyle = 0
613:             .Value       = 3
614:             .Visible     = .T.
615: 
616:             WITH .Buttons(1)

*-- Linhas 796 a 818:
796:         ENDIF
797: 
798:         TRY
799:             loc_nResult = SQLEXEC(gnConnHandle, ;
800:                 "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cVal), ;
801:                 "cursor_4c_EmpresaVal")
802:             IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
803:                 SELECT cursor_4c_EmpresaVal
804:                 loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
805:                 loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
806:             ELSE
807:                 THIS.AbrirBuscaEmpresa()
808:             ENDIF
809:             IF USED("cursor_4c_EmpresaVal")
810:                 USE IN cursor_4c_EmpresaVal
811:             ENDIF
812:         CATCH TO loc_oErro
813:             MsgErro(loc_oErro.Message, "Erro")
814:         ENDTRY
815:         loc_oPagina.txt_4c_CdEmpresa.Refresh
816:         loc_oPagina.txt_4c_DsEmpresa.Refresh
817:     ENDPROC
818: 

*-- Linhas 834 a 885:
834:         loc_lProsseguir = .T.
835:         TRY
836:             IF EMPTY(loc_cValor)
837:                 loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps"
838:             ELSE
839:                 loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp " + ;
840:                            "WHERE Cemps LIKE " + EscaparSQL(loc_cValor + "%") + ;
841:                            " OR RTRIM(Razas) LIKE " + EscaparSQL(loc_cValor + "%") + ;
842:                            " ORDER BY Cemps"
843:             ENDIF
844:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEmpresa")
845: 
846:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0) ;
847:                     AND !EMPTY(loc_cValor)
848:                 IF USED("cursor_4c_BuscaEmpresa")
849:                     USE IN cursor_4c_BuscaEmpresa
850:                 ENDIF
851:                 loc_nResult = SQLEXEC(gnConnHandle, ;
852:                     "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps", "cursor_4c_BuscaEmpresa")
853:             ENDIF
854: 
855:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0
856:                 loc_lProsseguir = .F.
857:             ENDIF
858: 
859:             IF loc_lProsseguir
860:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
861:                 IF VARTYPE(loc_oBusca) = "O"
862:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEmpresa"
863:                     loc_oBusca.this_cTitulo        = loc_cTitulo
864:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
865:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
866:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
867:                     loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
868:                     loc_oBusca.Show()
869:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpresa")
870:                         SELECT cursor_4c_BuscaEmpresa
871:                         loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Cemps)
872:                         loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Razas)
873:                     ENDIF
874:                     loc_oBusca.Release()
875:                 ENDIF
876:             ENDIF
877:         CATCH TO loc_oErro
878:             MsgErro(loc_oErro.Message, "Erro")
879:         ENDTRY
880: 
881:         IF USED("cursor_4c_BuscaEmpresa")
882:             USE IN cursor_4c_BuscaEmpresa
883:         ENDIF
884:         loc_oPagina.txt_4c_CdEmpresa.Refresh
885:         loc_oPagina.txt_4c_DsEmpresa.Refresh

*-- Linhas 917 a 939:
917:         ENDIF
918: 
919:         TRY
920:             loc_nResult = SQLEXEC(gnConnHandle, ;
921:                 "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE RTRIM(Razas) = " + EscaparSQL(loc_cVal), ;
922:                 "cursor_4c_EmpresaVal")
923:             IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
924:                 SELECT cursor_4c_EmpresaVal
925:                 loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
926:                 loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
927:             ELSE
928:                 THIS.AbrirBuscaEmpresa()
929:             ENDIF
930:             IF USED("cursor_4c_EmpresaVal")
931:                 USE IN cursor_4c_EmpresaVal
932:             ENDIF
933:         CATCH TO loc_oErro
934:             MsgErro(loc_oErro.Message, "Erro")
935:         ENDTRY
936:         loc_oPagina.txt_4c_CdEmpresa.Refresh
937:         loc_oPagina.txt_4c_DsEmpresa.Refresh
938:     ENDPROC
939: 

*-- Linhas 968 a 990:
968:         ENDIF
969: 
970:         TRY
971:             loc_nResult = SQLEXEC(gnConnHandle, ;
972:                 "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE IClis = " + EscaparSQL(loc_cVal), ;
973:                 "cursor_4c_EstoqueVal")
974:             IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
975:                 SELECT cursor_4c_EstoqueVal
976:                 loc_oPagina.txt_4c_CdEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
977:                 loc_oPagina.txt_4c_DsEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
978:             ELSE
979:                 THIS.AbrirBuscaEstoque()
980:             ENDIF
981:             IF USED("cursor_4c_EstoqueVal")
982:                 USE IN cursor_4c_EstoqueVal
983:             ENDIF
984:         CATCH TO loc_oErro
985:             MsgErro(loc_oErro.Message, "Erro")
986:         ENDTRY
987:         loc_oPagina.txt_4c_CdEstoque.Refresh
988:         loc_oPagina.txt_4c_DsEstoque.Refresh
989:     ENDPROC
990: 

*-- Linhas 1008 a 1059:
1008:         loc_lProsseguir = .T.
1009:         TRY
1010:             IF EMPTY(loc_cValor)
1011:                 loc_cSQL = "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis"
1012:             ELSE
1013:                 loc_cSQL = "SELECT IClis, RClis FROM SigCdCli " + ;
1014:                            "WHERE IClis LIKE " + EscaparSQL(loc_cValor + "%") + ;
1015:                            " OR RTRIM(RClis) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1016:                            " ORDER BY IClis"
1017:             ENDIF
1018:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEstoque")
1019: 
1020:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0) ;
1021:                     AND !EMPTY(loc_cValor)
1022:                 IF USED("cursor_4c_BuscaEstoque")
1023:                     USE IN cursor_4c_BuscaEstoque
1024:                 ENDIF
1025:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1026:                     "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis", "cursor_4c_BuscaEstoque")
1027:             ENDIF
1028: 
1029:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0
1030:                 loc_lProsseguir = .F.
1031:             ENDIF
1032: 
1033:             IF loc_lProsseguir
1034:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1035:                 IF VARTYPE(loc_oBusca) = "O"
1036:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstoque"
1037:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1038:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1039:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1040:                     loc_oBusca.mAddColuna("IClis", "", "C" + CHR(243) + "digo")
1041:                     loc_oBusca.mAddColuna("RClis", "", "Nome")
1042:                     loc_oBusca.Show()
1043:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstoque")
1044:                         SELECT cursor_4c_BuscaEstoque
1045:                         loc_oPagina.txt_4c_CdEstoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.IClis)
1046:                         loc_oPagina.txt_4c_DsEstoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.RClis)
1047:                     ENDIF
1048:                     loc_oBusca.Release()
1049:                 ENDIF
1050:             ENDIF
1051:         CATCH TO loc_oErro
1052:             MsgErro(loc_oErro.Message, "Erro")
1053:         ENDTRY
1054: 
1055:         IF USED("cursor_4c_BuscaEstoque")
1056:             USE IN cursor_4c_BuscaEstoque
1057:         ENDIF
1058:         loc_oPagina.txt_4c_CdEstoque.Refresh
1059:         loc_oPagina.txt_4c_DsEstoque.Refresh

*-- Linhas 1090 a 1112:
1090:         ENDIF
1091: 
1092:         TRY
1093:             loc_nResult = SQLEXEC(gnConnHandle, ;
1094:                 "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE RTRIM(RClis) = " + EscaparSQL(loc_cVal), ;
1095:                 "cursor_4c_EstoqueVal")
1096:             IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
1097:                 SELECT cursor_4c_EstoqueVal
1098:                 loc_oPagina.txt_4c_CdEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
1099:                 loc_oPagina.txt_4c_DsEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
1100:             ELSE
1101:                 THIS.AbrirBuscaEstoque()
1102:             ENDIF
1103:             IF USED("cursor_4c_EstoqueVal")
1104:                 USE IN cursor_4c_EstoqueVal
1105:             ENDIF
1106:         CATCH TO loc_oErro
1107:             MsgErro(loc_oErro.Message, "Erro")
1108:         ENDTRY
1109:         loc_oPagina.txt_4c_CdEstoque.Refresh
1110:         loc_oPagina.txt_4c_DsEstoque.Refresh
1111:     ENDPROC
1112: 

*-- Linhas 1128 a 1149:
1128:     * Text1 das duas tem "PROCEDURE When / Return .f." (nunca entra em
1129:     * edicao); aqui o mesmo efeito vem de Column.ReadOnly = .T. A Column1
1130:     * (Marca) fica editavel via CheckBox (CurrentControl), sem overrides no
1131:     * legado - o toggle nativo do VFP9 ja funciona com ControlSource numerico
1132:     * + Sparse=.F. + ReadOnly=.F.
1133:     *
1134:     * O ControlSource/RecordSource sao vinculados depois, em CarregarGrupos,
1135:     * porque o cursor ainda nao existe aqui (regra CLAUDE.md #41).
1136:     *--------------------------------------------------------------------------
1137:     PROTECTED PROCEDURE ConfigurarPaginaLista()
1138:         LOCAL loc_oPagina
1139:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1140: 
1141:         *-- Label "Grupos :" - o SCX declara AutoSize = .T. COM Width/Height
1142:         *   (43 x 15, ja calculados pelo Form Designer). AutoSize eh NO-OP em
1143:         *   Label criado por AddObject (regra CLAUDE.md #23): sem Width/Height
1144:         *   explicitos a caixa ficaria nos 100 do default e invadiria a area da
1145:         *   grade (191 + 100 = 291 > grd.Left = 237). Por isso AutoSize = .F. +
1146:         *   os valores do dump - eh reproducao fiel, nao desvio do PILAR 1.
1147:         loc_oPagina.AddObject("lbl_4c_Label4", "Label")
1148:         WITH loc_oPagina.lbl_4c_Label4
1149:             .Top       = 146

*-- Linhas 1180 a 1198:
1180:             .AllowRowSizing     = .F.
1181:             .HeaderHeight       = 0
1182:             .RowHeight          = 18
1183:             .DeleteMark         = .F.
1184:             .RecordMark         = .F.
1185:             .ScrollBars         = 2
1186:             .Themes             = .F.
1187: 
1188:             *-- Column1: CheckBox de selecao (Marca)
1189:             WITH .Column1
1190:                 .Width  = 15
1191:                 .Sparse = .F.
1192:                 .Header1.Caption = ""
1193:                 .Header1.ForeColor = RGB(90, 90, 90)
1194:                 .AddObject("Check1", "CheckBox")
1195:                 WITH .Check1
1196:                     *-- AutoSize eh NO-OP em CheckBox criado por AddObject;
1197:                     *   o dump declara .T. JUNTO com 19x16, entao fixar a
1198:                     *   geometria do dump reproduz o resultado do Designer.

*-- Linhas 1290 a 1356:
1290:     * CarregarGrupos - Popula o cursor de grupos (SigCdGcr.TpCads=2) via BO e
1291:     * vincula o grid grd_4c_Dados.
1292:     *
1293:     * SQLEXEC produz cursor SOMENTE LEITURA (regra CLAUDE.md #184); como a
1294:     * Column1 precisa de REPLACE (toggle do CheckBox) e os botoes Marcar/
1295:     * Desmarcar Todos fazem REPLACE ALL, o cursor do BO (cursor_4c_SigRemcd
1296:     * Grupos) eh convertido aqui para cursor_4c_Grupos READWRITE antes do
1297:     * bind - sem alterar o BO, que permanece somente-leitura por padrao.
1298:     *
1299:     * Em modo de validacao de UI (gb_4c_ValidandoUI), evita o SQLEXEC e cria
1300:     * um cursor vazio com a mesma estrutura (regra "Connection handle is
1301:     * invalid" - Problema 4 do FORMCOR_LICOES).
1302:     *--------------------------------------------------------------------------
1303:     PROTECTED PROCEDURE CarregarGrupos()
1304:         LOCAL loc_oGrid, loc_lSucesso
1305:         loc_lSucesso = .F.
1306: 
1307:         IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
1308:             IF !USED("cursor_4c_Grupos")
1309:                 SET NULL ON
1310:                 CREATE CURSOR cursor_4c_Grupos (marca N(1), codigos C(10), descrs C(40))
1311:                 SET NULL OFF
1312:             ENDIF
1313:             loc_lSucesso = .T.
1314:         ELSE
1315:             IF VARTYPE(THIS.this_oRelatorio) = "O" AND THIS.this_oRelatorio.CarregarGruposEstoque()
1316:                 IF USED("cursor_4c_Grupos")
1317:                     USE IN cursor_4c_Grupos
1318:                 ENDIF
1319:                 SELECT * FROM cursor_4c_SigRemcdGrupos INTO CURSOR cursor_4c_Grupos READWRITE
1320:                 IF USED("cursor_4c_SigRemcdGrupos")
1321:                     USE IN cursor_4c_SigRemcdGrupos
1322:                 ENDIF
1323:                 loc_lSucesso = .T.
1324:             ELSE
1325:                 IF VARTYPE(THIS.this_oRelatorio) = "O"
1326:                     IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
1327:                     MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Grupos")
1328:                     ENDIF
1329:                 ENDIF
1330:             ENDIF
1331:         ENDIF
1332: 
1333:         IF loc_lSucesso AND USED("cursor_4c_Grupos")
1334:             loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Dados
1335: 
1336:             loc_oGrid.RecordSource = ""
1337:             loc_oGrid.ColumnCount = 3
1338:             loc_oGrid.RecordSource = "cursor_4c_Grupos"
1339:             loc_oGrid.Column1.ControlSource = "cursor_4c_Grupos.marca"
1340:             loc_oGrid.Column2.ControlSource = "cursor_4c_Grupos.codigos"
1341:             loc_oGrid.Column3.ControlSource = "cursor_4c_Grupos.descrs"
1342: 
1343:             *-- RecordSource reseta Width/CurrentControl/Sparse/ReadOnly - repor
1344:             loc_oGrid.Column1.Width          = 15
1345:             loc_oGrid.Column1.Sparse         = .F.
1346:             loc_oGrid.Column1.ReadOnly        = .F.
1347: 
1348:             *-- Fechar o alias ligado a grade DESTROI o que foi posto na Column
1349:             *   por AddObject; sem este guard o CurrentControl abaixo estouraria
1350:             *   "Unknown member CHECK1" numa recarga.
1351:             IF !PEMSTATUS(loc_oGrid.Column1, "Check1", 5)
1352:                 loc_oGrid.Column1.AddObject("Check1", "CheckBox")
1353:                 WITH loc_oGrid.Column1.Check1
1354:                     .Top       = 9
1355:                     .Left      = 2
1356:                     .Height    = 16

*-- Linhas 1369 a 1387:
1369:             loc_oGrid.Column3.Width          = 160
1370:             loc_oGrid.Column3.ReadOnly        = .T.
1371: 
1372:             SELECT cursor_4c_Grupos
1373:             GO TOP
1374:             loc_oGrid.Refresh()
1375:         ENDIF
1376:         RETURN loc_lSucesso
1377:     ENDPROC
1378: 
1379:     *--------------------------------------------------------------------------
1380:     * AlternarPagina - Funil UNICO de navegacao do pgf_4c_Paginas.
1381:     *
1382:     * Este form de RELATORIO tem uma unica Page ("Filtros"), entao o funil
1383:     * existe para NORMALIZAR o destino: todo chamador (handlers de botao,
1384:     * retorno de lookup, caminho de erro de validacao) passa por aqui e o
1385:     * metodo garante que a pagina ativa fique sempre dentro do range real do
1386:     * PageFrame - evitando que um ActivePage fora de faixa estoure em runtime
1387:     * quando as Fases 5-8 acrescentarem os campos de filtro e seus handlers.

*-- Linhas 1421 a 1451:
1421: 
1422:     *--------------------------------------------------------------------------
1423:     * MarcarDispClick - Marca (seleciona) todos os grupos da grade.
1424:     * Equivalente ao legado: Select crGrdGccr / Replace All Marca With 1 /
1425:     * Go Top / ThisForm.Refresh. Metodo PUBLIC - BINDEVENT exige (regra #3).
1426:     *--------------------------------------------------------------------------
1427:     PROCEDURE MarcarDispClick()
1428:         *-- Corpo unico em MarcarTodosGrupos (Fase 8): o mesmo "Replace All
1429:         *   Marca With <n> / Go Top / Refresh" serve aos dois botoes e ao
1430:         *   LimparCampos - duas copias divergiriam em silencio.
1431:         THIS.MarcarTodosGrupos(.T.)
1432:     ENDPROC
1433: 
1434:     *--------------------------------------------------------------------------
1435:     * DesmarcarDispClick - Desmarca todos os grupos da grade.
1436:     * Equivalente ao legado: Select crGrdGccr / Replace All Marca With 0 /
1437:     * Go Top / ThisForm.Refresh. Metodo PUBLIC - BINDEVENT exige (regra #3).
1438:     *--------------------------------------------------------------------------
1439:     PROCEDURE DesmarcarDispClick()
1440:         *-- Corpo unico em MarcarTodosGrupos (Fase 8) - ver MarcarDispClick.
1441:         THIS.MarcarTodosGrupos(.F.)
1442:     ENDPROC
1443: 
1444:     *==========================================================================
1445:     *  FASE 7/8 - EVENTOS PRINCIPAIS DOS BOTOES DO RELATORIO
1446:     *
1447:     *  Os "eventos principais" deste form sao os 4 botoes do cmg_4c_Botoes
1448:     *  (Visualizar / Imprimir / Arquivos Email / Encerrar), que no legado sao
1449:     *  o CommandGroup "btnReport" herdado do frmrelatorio - com o override
1450:     *  SIGREMCD.btnReport.Click que valida os filtros ANTES de delegar para
1451:     *  frmrelatorio::btnReport.Click.

*-- Linhas 1464 a 1517:
1464:     * de grupo marcados na grade, no formato que o BO espera em
1465:     * this_cGruposSelecionados.
1466:     *
1467:     * Equivalente ao "Select crGrdGccr / Scan / If (crGrdGccr.Marca = 1)" do
1468:     * PROCEDURE processamento legado: a selecao da grade eh o filtro de Grupos.
1469:     *
1470:     * Repoe a area de trabalho e o registro corrente ao terminar - varrer o
1471:     * cursor da grade sem repor o RECNO deixaria a grade posicionada no fim
1472:     * depois de cada clique.
1473:     *--------------------------------------------------------------------------
1474:     PROTECTED FUNCTION ObterGruposSelecionados()
1475:         LOCAL loc_cLista, loc_nAreaAnt, loc_nRecAnt, loc_cCodigo
1476: 
1477:         loc_cLista = ""
1478:         IF !USED("cursor_4c_Grupos")
1479:             RETURN loc_cLista
1480:         ENDIF
1481: 
1482:         loc_nAreaAnt = SELECT()
1483:         SELECT cursor_4c_Grupos
1484:         loc_nRecAnt = RECNO("cursor_4c_Grupos")
1485: 
1486:         SCAN
1487:             IF cursor_4c_Grupos.marca = 1
1488:                 loc_cCodigo = ALLTRIM(cursor_4c_Grupos.codigos)
1489:                 IF !EMPTY(loc_cCodigo)
1490:                     loc_cLista = loc_cLista + IIF(EMPTY(loc_cLista), "", ",") + loc_cCodigo
1491:                 ENDIF
1492:             ENDIF
1493:         ENDSCAN
1494: 
1495:         *-- Repor o registro corrente da grade (apos o SCAN o ponteiro fica em
1496:         *   RECCOUNT+1 / EOF)
1497:         IF BETWEEN(loc_nRecAnt, 1, RECCOUNT("cursor_4c_Grupos"))
1498:             GO loc_nRecAnt IN cursor_4c_Grupos
1499:         ELSE
1500:             GO TOP IN cursor_4c_Grupos
1501:         ENDIF
1502:         SELECT (loc_nAreaAnt)
1503: 
1504:         RETURN loc_cLista
1505:     ENDFUNC
1506: 
1507:     *--------------------------------------------------------------------------
1508:     * AcessoEmpresaValido - Reproduz o modo CHECK de fAcessoEmpresa(Usuar,'C',
1509:     * <codigo>) do legado (funcao global nao portada - ver skill #110).
1510:     *
1511:     * Semantica do legado (Framework\sigacess.PRG:732):
1512:     *   llRet = Empty(pChv)
1513:     *   If llRet  -> (sem objetos de retorno) llRet = llRst
1514:     *   Else      -> llRet = achou o codigo entre as empresas acessiveis
1515:     * onde llRst = (usuario sem registros em SigCdAcE) Or (usuario = 4CONTROL).
1516:     *
1517:     * Ou seja: codigo VAZIO eh aceito APENAS para usuario irrestrito - por isso

*-- Linhas 1540 a 1562:
1540:             IF USED("cursor_4c_AcessoEmpTot")
1541:                 USE IN cursor_4c_AcessoEmpTot
1542:             ENDIF
1543:             loc_nResult = SQLEXEC(gnConnHandle, ;
1544:                 "SELECT COUNT(*) AS nReg FROM SigCdAcE WHERE Usuarios = " + EscaparSQL(loc_cUsuario), ;
1545:                 "cursor_4c_AcessoEmpTot")
1546:             IF loc_nResult >= 1 AND USED("cursor_4c_AcessoEmpTot")
1547:                 SELECT cursor_4c_AcessoEmpTot
1548:                 GO TOP
1549:                 *-- Sem nenhum vinculo em SigCdAcE = acesso irrestrito
1550:                 IF VARTYPE(cursor_4c_AcessoEmpTot.nReg) = "L"
1551:                     loc_lAcesso = !cursor_4c_AcessoEmpTot.nReg
1552:                 ELSE
1553:                     loc_lAcesso = (NVL(cursor_4c_AcessoEmpTot.nReg, 0) = 0)
1554:                 ENDIF
1555:             ENDIF
1556:             IF USED("cursor_4c_AcessoEmpTot")
1557:                 USE IN cursor_4c_AcessoEmpTot
1558:             ENDIF
1559:         CATCH TO loc_oErro
1560:             MsgErro(loc_oErro.Message + CHR(13) + ;
1561:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1562:                 "Procedure: " + loc_oErro.Procedure, "Acesso de Empresa")

*-- Linhas 1890 a 1931:
1890:     * MarcarTodosGrupos - Liga (.T.) ou desliga (.F.) a coluna Marca de TODAS as
1891:     * linhas da grade de grupos.
1892:     *
1893:     * Corpo unico do "Select crGrdGccr / Replace All Marca With <0|1> / Go Top /
1894:     * ThisForm.Refresh" que o legado repete em MarcarDisp.Click e
1895:     * DesmarcarDisp.Click, e tambem do trecho de LimparCampos que repoe o
1896:     * default do Init legado - cuja query ja nasce com TUDO marcado:
1897:     *   Select 1 as Marca, Codigos, Descrs From SigCdGcr Where TpCads = 2
1898:     *
1899:     * Repoe a area de trabalho corrente ao sair (o SELECT aqui nao pode vazar
1900:     * para o chamador) e repinta pelo funil unico.
1901:     *--------------------------------------------------------------------------
1902:     PROTECTED PROCEDURE MarcarTodosGrupos(par_lMarcar)
1903:         LOCAL loc_nMarca, loc_nAreaAnt
1904: 
1905:         IF !USED("cursor_4c_Grupos")
1906:             RETURN
1907:         ENDIF
1908: 
1909:         loc_nMarca   = IIF(ConverterParaLogico(par_lMarcar), 1, 0)
1910:         loc_nAreaAnt = SELECT()
1911: 
1912:         SELECT cursor_4c_Grupos
1913:         REPLACE ALL marca WITH loc_nMarca
1914:         GO TOP
1915: 
1916:         SELECT (loc_nAreaAnt)
1917:         THIS.RepintarGradeGrupos()
1918:     ENDPROC
1919: 
1920:     *--------------------------------------------------------------------------
1921:     * AplicarGruposSelecionados - Caminho INVERSO de ObterGruposSelecionados:
1922:     * recebe a lista de codigos separada por virgula (o formato que o BO consome
1923:     * em this_cGruposSelecionados) e repoe a coluna Marca da grade.
1924:     *
1925:     * Lista VAZIA nao limpa a grade: ela significa "o BO ainda nao recebeu
1926:     * selecao nenhuma", nao "nenhum grupo marcado" - apagar a marcacao nesse
1927:     * caso destruiria o default do legado (todos marcados) sem o usuario pedir.
1928:     *
1929:     * A busca compara o codigo CERCADO por virgulas: sem as virgulas das pontas,
1930:     * o codigo "1" casaria dentro de "11" e marcaria grupo que nao foi escolhido.
1931:     *

*-- Linhas 1942 a 1978:
1942:         ENDIF
1943:         loc_cLista = "," + STRTRAN(loc_cLista, " ", "") + ","
1944: 
1945:         loc_nAreaAnt = SELECT()
1946:         SELECT cursor_4c_Grupos
1947:         loc_nRecAnt = RECNO("cursor_4c_Grupos")
1948: 
1949:         SCAN
1950:             loc_cCodigo = ALLTRIM(cursor_4c_Grupos.codigos)
1951:             IF !EMPTY(loc_cCodigo) AND ("," + loc_cCodigo + ",") $ loc_cLista
1952:                 REPLACE marca WITH 1
1953:             ELSE
1954:                 REPLACE marca WITH 0
1955:             ENDIF
1956:         ENDSCAN
1957: 
1958:         IF BETWEEN(loc_nRecAnt, 1, RECCOUNT("cursor_4c_Grupos"))
1959:             GO loc_nRecAnt IN cursor_4c_Grupos
1960:         ELSE
1961:             GO TOP IN cursor_4c_Grupos
1962:         ENDIF
1963:         SELECT (loc_nAreaAnt)
1964: 
1965:         THIS.RepintarGradeGrupos()
1966:     ENDPROC
1967: 
1968:     *--------------------------------------------------------------------------
1969:     * LimparCampos - Repoe TODOS os filtros nos defaults do Init legado:
1970:     *   .getCdEmpresa.Value = Space(03)   .getDsEmpresa.Value = Space(40)
1971:     *   .getCdEstoque.Value = Space(10)   .getDsEstoque.Value = Space(40)
1972:     *   .getDataI.Value     = Date()      .getDataF.Value     = Date()
1973:     * mais os defaults que o SCX declara nos controles de opcao
1974:     * (optSelecao.Value = 3 "Ambos", Op_SNT.Value = 3 "Ambos",
1975:     * chkUnificar.Value = 1 "Unificar DB/CR" marcado) e a marcacao de TODOS os
1976:     * grupos na grade (o legado monta a coluna com "1 as Marca").
1977:     *
1978:     * PROTECTED igual a FormBase.LimparCampos: declarar sem modificador NAO


### BO (C:\4c\projeto\app\classes\SIGREMCDBO.prg):
*==============================================================================
* SIGREMCDBO.PRG
* Business Object para Relatorio de Movimentacao de Conta Diario
*
* Herda de: RelatorioBase
* Form: FormSIGREMCD.prg
* Relatorio original: SIGREMCD.SCX (frmrelatorio) - impressao via
*   "Do SigReMcd With ThisForm.Campo, ThisForm.Titulo, ThisForm.SubTit,
*    <saida>, 0, ThisForm.Empresa, .t."
*
* O relatorio original NAO usa um .FRX estatico: "SigReMcd" eh uma rotina
* generica de impressao Cross-Table (Doug Hennig / Stonefield Systems, 1996)
* que MONTA um FRX em tempo de execucao a partir do cursor corrente (3
* campos: linha/coluna/celula), compila, imprime e apaga o FRX. Essa rotina
* foi portada para utils\sigremcd.prg (chamada aqui via DO sigremcd WITH).
*
* Este BO eh SOMENTE LEITURA (sem Inserir/Atualizar/ExecutarExclusao/Buscar/
* CarregarPorCodigo - o relatorio original so consulta SigMvCcr e grava nada).
*==============================================================================

DEFINE CLASS SIGREMCDBO AS RelatorioBase

    *-- Identificacao do relatorio
    this_cArquivoRelatorio = "SigReMcd"
    this_cTituloRelatorio  = ""
    this_cSubTituloRelatorio = ""
    this_cCampoCabecalho    = ""
    this_cNomeEmpresaTopo   = ""

    *-- Filtros de parametro do formulario (getCdEmpresa/getDsEmpresa)
    this_cCdEmpresa        = ""
    this_cDsEmpresa        = ""

    *-- Filtros de parametro do formulario (getCdEstoque/getDsEstoque - Conta)
    this_cCdEstoque        = ""
    this_cDsEstoque        = ""

    *-- Filtros de periodo (getDatai/getDataf)
    this_dDataI            = {}
    this_dDataF            = {}

    *-- Selecao (optSelecao: 1=Creditos, 2=Debitos, 3=Ambos)
    this_nOptSelecao       = 3

    *-- Opcao Sim/Nao/Ambos (Op_SNT: 1=Sim, 2=Nao, 3=Ambos) - visivel apenas com acesso CONTABIL
    this_nOpSnt            = 3
    this_lOpSntVisivel     = .T.
    this_cTituloOpcaoSim   = "Sim"
    this_cTituloOpcaoNao   = ""
    this_cTituloOpcaoAmbos = "Ambos"

    *-- Unificar Debito/Credito (chkUnificar)
    this_lUnificar         = .T.

    *-- Grupos selecionados na grade (grdGrupos.Marca) - lista de codigos
    *   separados por virgula, preenchida pelo Form antes de PrepararDados()
    this_cGruposSelecionados = ""

    *-- Cursor principal gerado por PrepararDados (campos: Datas, Contas, Valors)
    this_cCursorDados      = "csMovimento"

    *--------------------------------------------------------------------------
    * Init - Define identificacao do relatorio e valores padrao dos filtros
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = DODEFAULT()

        THIS.this_cTabela           = ""
        THIS.this_cCampoChave       = ""
        THIS.this_cArquivoRelatorio = "SigReMcd"
        THIS.this_cTituloRelatorio  = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + ;
            CHR(227) + "o Di" + CHR(225) + "ria Por Grupo"
        THIS.this_cCampoCabecalho   = "   DATA"
        THIS.this_cCursorDados      = "csMovimento"
        THIS.this_cTituloOpcaoNao   = "N" + CHR(227) + "o"
        THIS.this_dDataI            = DATE()
        THIS.this_dDataF            = DATE()

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("cursor_4c_SigRemcdGrupos")
            USE IN cursor_4c_SigRemcdGrupos
        ENDIF
        IF USED("cursor_4c_SigRemcdPac")
            USE IN cursor_4c_SigRemcdPac
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdEmp")
            USE IN cursor_4c_SigRemcdSigCdEmp
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdEmp2")
            USE IN cursor_4c_SigRemcdSigCdEmp2
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdCli")
            USE IN cursor_4c_SigRemcdSigCdCli
        ENDIF
        IF USED("cursor_4c_SigRemcdTmpCli")
            USE IN cursor_4c_SigRemcdTmpCli
        ENDIF
        IF USED("csSelecao")
            USE IN csSelecao
        ENDIF
        IF USED("csSelecao1")
            USE IN csSelecao1
        ENDIF
        IF USED("csContas")
            USE IN csContas
        ENDIF
        IF USED(THIS.this_cCursorDados)
            USE IN (THIS.this_cCursorDados)
        ENDIF
        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna mensagem de erro do ultimo processamento
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarAcessoContabil - Define se a opcao Sim/Nao/Ambos (NFs em branco)
    * fica visivel no form. Equivalente ao Init legado:
    *   llChecar = fChecaAcesso(ThisForm.Name, 'CONTABIL')
    *   .Op_SNT.Visible = llChecar
    * A chave de permissao usada eh o nome do form LEGADO ("SIGREMCD"), pois
    * eh esse o valor gravado em SigCdPrg - o PILAR 3 renomeia a classe, mas
    * nao a chave de permissao.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarAcessoContabil()
        THIS.this_lOpSntVisivel = fChecaAcesso("SIGREMCD", "CONTABIL")
        RETURN THIS.this_lOpSntVisivel
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarTitulosOpcaoSNT - Carrega as legendas da opcao Sim/Nao/Ambos a
    * partir dos parametros do sistema (SigCdPac.TitOpcS/TitOpcN/TitOpcA).
    * Mantem os defaults "Sim"/"Nao"/"Ambos" quando o parametro esta vazio ou
    * a tabela nao pode ser lida - equivalente ao:
    *   .option1.Caption = Iif(Not Empty(LocalParac.TitOpcs), LocalParac.TitOpcS, [Sim])
    *--------------------------------------------------------------------------
    PROCEDURE CarregarTitulosOpcaoSNT()
        LOCAL loc_nResult

        IF USED("cursor_4c_SigRemcdPac")
            USE IN cursor_4c_SigRemcdPac
        ENDIF

        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT TOP 1 titopcs, titopcn, titopca FROM SigCdPac", ;
            "cursor_4c_SigRemcdPac")

        IF loc_nResult >= 1
            SELECT cursor_4c_SigRemcdPac
            GO TOP
            IF !EOF()
                IF !EMPTY(titopcs)
                    THIS.this_cTituloOpcaoSim = ALLTRIM(titopcs)
                ENDIF
                IF !EMPTY(titopcn)
                    THIS.this_cTituloOpcaoNao = ALLTRIM(titopcn)
                ENDIF
                IF !EMPTY(titopca)
                    THIS.this_cTituloOpcaoAmbos = ALLTRIM(titopca)
                ENDIF
            ENDIF
            USE IN cursor_4c_SigRemcdPac
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarGruposEstoque - Carrega os grupos contabeis (SigCdGcr.TpCads = 2)
    * para a grade de selecao do form, com a coluna de marcacao pre-ligada
    * (marca = 1, todos selecionados por padrao - igual ao legado).
    * Equivalente ao:
    *   Select 1 as Marca, Codigos, Descrs From SigCdGcr Where TpCads = 2
    *--------------------------------------------------------------------------
    PROCEDURE CarregarGruposEstoque()
        LOCAL loc_lSucesso, loc_nResult
        loc_lSucesso = .F.

        IF USED("cursor_4c_SigRemcdGrupos")
            USE IN cursor_4c_SigRemcdGrupos
        ENDIF

        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT 1 AS marca, codigos, descrs FROM SigCdGcr " + ;
            "WHERE tpcads = 2 ORDER BY codigos", ;
            "cursor_4c_SigRemcdGrupos")

        IF loc_nResult >= 1
            SELECT cursor_4c_SigRemcdGrupos
            GO TOP
            loc_lSucesso = .T.
        ELSE
            THIS.this_cMensagemErro = "Falha ao carregar os grupos cont" + CHR(225) + "beis."
        ENDIF
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Coordena o processamento completo dos dados do relatorio.
    * Equivalente ao procedimento "processamento" do formulario original:
    *   - monta o filtro (empresa/conta/periodo/debito-credito/NFs em branco)
    *   - para CADA grupo marcado na grade (this_cGruposSelecionados), busca
    *     SigMvCcr no periodo e acumula em csSelecao
    *   - agrega csSelecao por Datas x (Contas+Operacao) em csMovimento
    *     (cursor consumido pelo Cross-Table em GerarRelatorioMatriz)
    *   - carrega a descricao das contas referenciadas (cursor_4c_SigRemcdSigCdCli)
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cEmp, loc_cCon, loc_nSNA, loc_dDtIni, loc_dDtFin, loc_cDbCr, loc_lUni
        LOCAL loc_tDtI, loc_tDtF, loc_cBrc, loc_cGru, loc_cQuery, loc_nResult
        LOCAL loc_cEmpAtual, loc_cNomeEmp, loc_cDsConta, loc_cDsEmpFiltro
        LOCAL loc_nTotalGrupos, loc_nI, loc_oBarra

        loc_lSucesso        = .F.
        THIS.this_cMensagemErro = ""

        loc_cEmp   = PADR(ALLTRIM(THIS.this_cCdEmpresa), 3)
        loc_cCon   = PADR(ALLTRIM(THIS.this_cCdEstoque), 10)
        loc_nSNA   = IIF(THIS.this_lOpSntVisivel, THIS.this_nOpSnt, 3)
        loc_dDtIni = THIS.this_dDataI
        loc_dDtFin = THIS.this_dDataF
        loc_cDbCr  = IIF(THIS.this_nOptSelecao = 1, "C", IIF(THIS.this_nOptSelecao = 2, "D", ""))
        loc_lUni   = THIS.this_lUnificar

        TRY
            *-- Limpar cursores de execucao anterior
            IF USED("csSelecao")
                USE IN csSelecao
            ENDIF
            IF USED("csSelecao1")
                USE IN csSelecao1
            ENDIF
            IF USED("csContas")
                USE IN csContas
            ENDIF
            IF USED(THIS.this_cCursorDados)
                USE IN (THIS.this_cCursorDados)
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdCli")
                USE IN cursor_4c_SigRemcdSigCdCli
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdEmp")
                USE IN cursor_4c_SigRemcdSigCdEmp
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdEmp2")
                USE IN cursor_4c_SigRemcdSigCdEmp2
            ENDIF

            *-- Nome da empresa logada (vai para o cabecalho do Cross-Table)
            loc_cEmpAtual = ALLTRIM(go_4c_Sistema.cCodEmpresa)
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(loc_cEmpAtual), ;
                "cursor_4c_SigRemcdSigCdEmp")
            loc_cNomeEmp = loc_cEmpAtual
            IF loc_nResult >= 1
                SELECT cursor_4c_SigRemcdSigCdEmp
                GO TOP
                IF !EOF()
                    loc_cNomeEmp = loc_cEmpAtual + " - " + ALLTRIM(razas)
                ENDIF
            ENDIF
            THIS.this_cNomeEmpresaTopo = loc_cNomeEmp

            THIS.this_cTituloRelatorio = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + ;
                CHR(227) + "o Di" + CHR(225) + "ria Por Grupo" + ;
                IIF(loc_cDbCr = "C", " - (Cr" + CHR(233) + "ditos)", ;
                    IIF(loc_cDbCr = "D", " - (D" + CHR(233) + "bitos)", ""))

            *-- Descricao da conta filtrada (para o subtitulo)
            loc_cDsConta = ""
            IF !EMPTY(ALLTRIM(loc_cCon))
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT iclis, rclis FROM SigCdCli WHERE iclis = " + EscaparSQL(ALLTRIM(loc_cCon)), ;
                    "cursor_4c_SigRemcdSigCdCli0")
                IF loc_nResult >= 1
                    SELECT cursor_4c_SigRemcdSigCdCli0
                    GO TOP
                    IF !EOF()
                        loc_cDsConta = ALLTRIM(rclis)
                    ENDIF
                    USE IN cursor_4c_SigRemcdSigCdCli0
                ENDIF
            ENDIF

            *-- Descricao da empresa filtrada (para o subtitulo) - pode ser
            *   diferente da empresa logada
            loc_cDsEmpFiltro = ""
            IF !EMPTY(ALLTRIM(loc_cEmp))
                IF ALLTRIM(loc_cEmp) == loc_cEmpAtual AND USED("cursor_4c_SigRemcdSigCdEmp")
                    SELECT cursor_4c_SigRemcdSigCdEmp
                    GO TOP
                    IF !EOF()
                        loc_cDsEmpFiltro = ALLTRIM(razas)
                    ENDIF
                ELSE
                    loc_nResult = SQLEXEC(gnConnHandle, ;
                        "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(ALLTRIM(loc_cEmp)), ;
                        "cursor_4c_SigRemcdSigCdEmp2")
                    IF loc_nResult >= 1
                        SELECT cursor_4c_SigRemcdSigCdEmp2
                        GO TOP
                        IF !EOF()
                            loc_cDsEmpFiltro = ALLTRIM(razas)
                        ENDIF
                        USE IN cursor_4c_SigRemcdSigCdEmp2
                    ENDIF
                ENDIF
            ENDIF

            THIS.this_cSubTituloRelatorio = "Per" + CHR(237) + "odo: " + DTOC(loc_dDtIni) + " a " + DTOC(loc_dDtFin) + ;
                IIF(!EMPTY(ALLTRIM(loc_cCon)), " - Conta: " + ALLTRIM(loc_cCon) + " - " + loc_cDsConta, "") + ;
                IIF(!EMPTY(ALLTRIM(loc_cEmp)), " - Empresa: " + ALLTRIM(loc_cEmp) + " - " + loc_cDsEmpFiltro, "")

            *-- Cursor de referencia de contas (usado pelo Cross-Table para
            *   mostrar o nome da conta no lugar do codigo, quando encontrado).
            *   SET NULL ON antes do CREATE CURSOR: RClis/Razaos podem vir NULL
            *   do SQL Server (EMPTY(.NULL.) devolve .F. - regra CLAUDE.md #27 -
            *   entao o IIF abaixo pode escolher o valor NULL), e sem suporte a
            *   NULL no campo o INSERT INTO estoura 'Field RCLIS does not accept
            *   null values'.
            SET NULL ON
            CREATE CURSOR cursor_4c_SigRemcdSigCdCli (IClis c(10), RClis c(50))
            SET NULL OFF
            INDEX ON IClis TAG IClis

            loc_tDtI = fDtoSQL(loc_dDtIni)
            loc_tDtF = fDtoSQL(loc_dDtFin, "23:59:59")
            loc_cBrc = SPACE(10)

            *-- Cursor acumulador de selecao, com a mesma estrutura de SigMvCcr
            loc_cQuery = "SELECT Datas, cIdChaves, Contas, Opers, Valors, Cotacaos " + ;
                         "FROM SigMvCcr WHERE 0 = 1"
            loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "csSelecao")
            IF loc_nResult < 1
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csSelecao)."
            ELSE
                *-- Grupos marcados na grade (lista separada por virgula, vinda do Form)
                loc_nTotalGrupos = 0
                IF !EMPTY(ALLTRIM(THIS.this_cGruposSelecionados))
                    loc_nTotalGrupos = OCCURS(",", ALLTRIM(THIS.this_cGruposSelecionados) + ",")
                ENDIF

                IF loc_nTotalGrupos = 0
                    THIS.this_cMensagemErro = "Nenhum grupo selecionado."
                ELSE
                    loc_oBarra = CREATEOBJECT("fwprogressbar", ;
                        "Selecionando movimenta" + CHR(231) + CHR(245) + "es...", loc_nTotalGrupos)
                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Show()
                    ENDIF

                    FOR loc_nI = 1 TO loc_nTotalGrupos
                        loc_cGru = ALLTRIM(GETWORDNUM(THIS.this_cGruposSelecionados, loc_nI, ","))
                        IF EMPTY(loc_cGru)
                            LOOP
                        ENDIF
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Update(.T.)
                        ENDIF

                        loc_cQuery = "SELECT Datas, cIdChaves, Contas, Opers, Valors, Cotacaos " + ;
                                     "FROM SigMvCcr " + ;
                                     "WHERE Datas BETWEEN ?loc_tDtI AND ?loc_tDtF " + ;
                                     "AND Grupos = " + EscaparSQL(loc_cGru) + ;
                                     IIF(EMPTY(ALLTRIM(loc_cEmp)), "", " AND Emps = " + EscaparSQL(ALLTRIM(loc_cEmp))) + ;
                                     IIF(EMPTY(ALLTRIM(loc_cCon)), "", " AND Contas = " + EscaparSQL(ALLTRIM(loc_cCon))) + ;
                                     IIF(EMPTY(loc_cDbCr), "", " AND Opers = " + EscaparSQL(loc_cDbCr)) + ;
                                     IIF(loc_nSNA = 1, " AND NOT NFs = ?loc_cBrc", ;
                                         IIF(loc_nSNA = 2, " AND NFs = ?loc_cBrc", "")) + ;
                                     " ORDER BY Datas, cIdChaves, Contas, Opers, Valors, Cotacaos"

                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "csSelecao1")
                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csSelecao1)."
                            EXIT
                        ENDIF

                        SELECT csSelecao1
                        SCAN
                            SCATTER MEMVAR MEMO
                            INSERT INTO csSelecao FROM MEMVAR
                        ENDSCAN
                        IF USED("csSelecao1")
                            USE IN csSelecao1
                        ENDIF
                    ENDFOR

                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Complete()
                    ENDIF

                    IF !EMPTY(THIS.this_cMensagemErro)
                        loc_lSucesso = .F.
                    ELSE
                        UPDATE csSelecao SET Datas = NVL(csSelecao.Datas, CTOD(""))

                        SELECT DTOS(NVL(Datas, CTOD(""))) AS Datas, ;
                               PADR(Contas, 10, "_") + IIF(loc_lUni, "D", Opers) AS Contas, ;
                               SUM((Valors * Cotacaos) * IIF(Opers = "D", 1, -1)) AS Valors ;
                          FROM csSelecao a ;
                         GROUP BY 2, 1 ;
                          INTO CURSOR (THIS.this_cCursorDados) READWRITE

                        SELECT DISTINCT Contas ;
                          FROM csSelecao ;
                          INTO CURSOR csContas READWRITE

                        SELECT csContas
                        GO TOP
                        loc_oBarra = CREATEOBJECT("fwprogressbar", ;
                            "Processando contas...", RECCOUNT("csContas") + 1)
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Show()
                        ENDIF
                        SCAN
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Update(.T.)
                            ENDIF
                            IF USED("cursor_4c_SigRemcdTmpCli")
                                USE IN cursor_4c_SigRemcdTmpCli
                            ENDIF
                            loc_nResult = SQLEXEC(gnConnHandle, ;
                                "SELECT iclis, rclis, razaos FROM SigCdCli WHERE iclis = " + ;
                                EscaparSQL(ALLTRIM(LEFT(csContas.Contas, 10))), ;
                                "cursor_4c_SigRemcdTmpCli")
                            IF loc_nResult >= 1
                                SELECT cursor_4c_SigRemcdTmpCli
                                GO TOP
                                IF !EOF()
                                    INSERT INTO cursor_4c_SigRemcdSigCdCli (IClis, RClis) ;
                                        VALUES (iclis, IIF(EMPTY(razaos), rclis, razaos))
                                ENDIF
                                USE IN cursor_4c_SigRemcdTmpCli
                            ENDIF
                            SELECT csContas
                        ENDSCAN
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Complete()
                        ENDIF

                        SELECT (THIS.this_cCursorDados)
                        GO TOP

                        *-- Cursor-empty guard: sem isto, loc_lSucesso=.T. com o
                        *   cursor vazio abriria preview em branco sem avisar o
                        *   usuario (padrao #167 dos demais BOs REPORT)
                        IF RECCOUNT(THIS.this_cCursorDados) = 0
                            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                            loc_lSucesso = .F.
                        ELSE
                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio Cross-Table em preview na tela
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.GerarRelatorioMatriz("PREVIEW")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio Cross-Table com dialogo de impressora
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.GerarRelatorioMatriz("PRINT")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio Cross-Table para um arquivo texto
    * (equivalente ao "Otherwise" do legado SigReMcd: tcOutput vira um caminho
    * de arquivo e a saida do REPORT FORM vai "TO FILE ... ASCII NOCONSOLE")
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = SYS(5) + CURDIR() + "SigReMcd_" + ;
                               STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                loc_lSucesso = THIS.GerarRelatorioMatriz(loc_cArquivo)
                IF loc_lSucesso AND FILE(loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarRelatorioMatriz - Chama o motor de impressao Cross-Table (utils\
    * sigremcd.prg), que monta um FRX dinamico a partir de this_cCursorDados
    * (campos Datas/Contas/Valors) e imprime/visualiza/exporta.
    * par_cSaida: "PREVIEW" | "PRINT" | caminho de arquivo (export)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE GerarRelatorioMatriz(par_cSaida)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF !USED(THIS.this_cCursorDados)
                THIS.this_cMensagemErro = "Dados do relat" + CHR(243) + "rio n" + CHR(227) + "o preparados."
            ELSE
                SELECT (THIS.this_cCursorDados)
                GO TOP
                DO sigremcd WITH THIS.this_cCampoCabecalho, THIS.this_cTituloRelatorio, ;
                    THIS.this_cSubTituloRelatorio, par_cSaida, 0, THIS.this_cNomeEmpresaTopo, .T.
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarRelatorioMatriz")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Retorna identificador do relatorio (composto pelos
    * filtros) para fins de auditoria.
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave
        loc_cChave = "RELMCD|" + ;
                     IIF(EMPTY(THIS.this_dDataI), "        ", DTOS(THIS.this_dDataI)) + "|" + ;
                     IIF(EMPTY(THIS.this_dDataF), "        ", DTOS(THIS.this_dDataF)) + "|" + ;
                     ALLTRIM(THIS.this_cCdEmpresa) + "|" + ;
                     ALLTRIM(THIS.this_cCdEstoque) + "|" + ;
                     TRANSFORM(THIS.this_nOptSelecao) + "|" + ;
                     TRANSFORM(THIS.this_nOpSnt) + "|" + ;
                     ALLTRIM(THIS.this_cGruposSelecionados)
        RETURN loc_cChave
    ENDPROC

ENDDEFINE

