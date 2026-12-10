# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (11)
- [GRID-SQL] Campo 'csubclas' usado em ControlSource de cursor_4c_SubClasses mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'nchkdess' usado em ControlSource de cursor_4c_SubClasses mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'autos1' usado em ControlSource de cursor_4c_SubClasses mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'texto' usado em ControlSource de cursor_4c_SubClasses mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'nchkfols' usado em ControlSource de cursor_4c_SubClasses mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'nchkabes' usado em ControlSource de cursor_4c_SubClasses mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'nchkpars' usado em ControlSource de cursor_4c_SubClasses mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'nchkprios' usado em ControlSource de cursor_4c_SubClasses mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'nchkages' usado em ControlSource de cursor_4c_SubClasses mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'descricaos' usado em ControlSource de cursor_4c_Deptos mas NAO aparece no SELECT SQL
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'VALUE' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODIGOS, AUTOS, CSUBCLAS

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
Objeto: Delete
  Pagina.Lista.Grade.Column2.ControlSource = ""
  ControlSource = "crClas.codigos"
  ControlSource = "crClas.Descs"
  ControlSource = "crClas.Utilizas"
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  Column3.ControlSource = ""
  ControlSource = "crSigCdScl.csubclas"
  ControlSource = "crSigCdSCl.Texto"
  ControlSource = "crClas.prazos"
  ControlSource = "crSigCdSCl.nChkFols"
  ControlSource = "crSigCdSCl.nChkAbes"
  ControlSource = "crSigCdSCl.nChkPars"
  DeleteMark = .F.
  ControlSource = "crClas.nChkBlos"
  ControlSource = "crSigCdSCl.nChkPrios"
  ControlSource = "crSigCdSCl.nChkAges"
  Picture = ..\vbmp\wzdelete.bmp
  Name = "Delete"
  Picture = ..\vbmp\wzdelete.bmp
  ControlSource = "crSigCdScl.autos"
	lcQryDep = [Select a.*, b.Descricaos From SigCdSDp a ] + ;
					[Inner Join SigCdDpt b on a.CodDep = b.Codigos ] + ;
		.AddCursor('SigCdPam','GrPadClis','crSigCdPam','GrPadClis',.f.,[Select GrPadClis From SigCdPam])
SELECT crSigCdSCl
Select Distinct a.codigos,a.descs, a.prazos,a.nChkBlos from crSigCdSCl a ;
Select crClas 
	.Column1.controlsource = 'crClas.codigos'
	.Column2.controlsource = 'crClas.descs'
	.Column1.controlsource = 'crSigCdSCl.cSubClas'
	.Column2.controlsource = 'crSigCdSCl.nChkDess'
	.Column3.controlsource = 'crSigCdSCl.autos1'
Select crSigCdSCl
	.Column1.controlsource = 'crSigCdSDp.Descricaos'
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSDp'),1,-1)
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSCl'),1,-1)
	SELECT crSigCdSCl
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSDp'),1,-1)
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSCl'),1,-1)
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSDp'),1,-1)
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSCl'),1,-1)
SELECT crClas
Select crClas
	Select crClas
Select crSigCdSCl
Select crClas
Select crSigCdSDp
	.Column1.controlsource = 'crSigCdSDp.Descricaos'
		ThisForm.Pagina.Dados.optAuto.ControlSource="" 
Select crSigCdSDp
	Select crClas
	lcQuery = [Select * from SigCdSCl Where autos = 1 And codigos <> '] + crClas.codigos + [']
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalSel]) < 1)
	Select crSigCdSCl
			delete
					Select crSigCdSCl
					Select crSigCdSCl
	Select crSigCdSCl
	Select crSigCdSCl
Select crSigCdSCl
	SELECT crClas
	DELETE
	SELECT crSigCdSCl
	DELETE For Codigos = ThisForm.Pagina.dados.get_codigo.Value
	SELECT crSigCdSDp
	Delete All	
	SELECT crClas
	DELETE
Select crClas
		.Column1.controlsource = ''
		.Column2.controlsource = ''
		.Column3.controlsource = ''
	SELECT crSigCdSCl
		.Column1.controlsource = 'crSigCdSCl.cSubClas'
		.Column2.controlsource = 'crSigCdSCl.nChkDess'
		.Column3.controlsource = 'crSigCdSCl.autos1'
		.Column1.controlsource = ''
		.Column2.controlsource = ''
	Select Distinct a.codigos,a.descs,a.prazos,a.nChkBlos from crSigCdSCl a ;
		.Column1.controlsource = 'crClas.codigos'
		.Column2.controlsource = 'crClas.descs'
	.Column1.controlsource = 'crSigCdSCl.cSubClas'
	.Column2.controlsource = 'crSigCdSCl.nChkDess'
	.Column3.controlsource = 'crSigCdSCl.autos1'
	Select crClas
Select crSigCdSDp
	.Column1.controlsource = 'crSigCdSDp.Descricaos'
	Select crSigCdSDp
select crSigCdScl
Seek ( crClas.codigos + space(50) )
	Insert into crSigCdScl (codigos,descs,utilizas,prazos,nChkBlos,nChkPrios,CidChaves,autos,autos1) ;
Select crSigCdSCl
select crSigCdSdp
Delete For cSubClas = crSigCdScl.cSubClas
select crSigCdScl
DELETE
select crSigCdSdp
	Insert into crSigCdSdp (codigos, cSubClas, CidChaves) ;
select crSigCdSdp
Delete

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigAtCla.prg) - TRECHOS RELEVANTES PARA PASS SQL (2118 linhas total):

*-- Linhas 2 a 30:
2: * FormSigAtCla.prg - Formulario de Cadastro de Classificacao de Atendimento
3: * Migrado de: SIGATCLA.SCX (frmcadastro)
4: *
5: * FASE 6/8 - Page2 (Dados) completa: campos de cabecalho restantes (prazo,
6: * Inibir Bloqueio, Automatico), os dois grids filhos do legado (Gradei =
7: * sub-classificacoes/cursor_4c_SubClasses; Grid1 = departamentos da
8: * sub-classificacao corrente/cursor_4c_Deptos, com lookup fwBuscaExt contra
9: * SigCdDpt - TextBoxDepartamentoAtCla_4c em textboxgridlookup.PRG), os
10: * campos por LINHA do Gradei (MemoTexto/Check1-3/OptionGroup2-3, vinculados
11: * via ControlSource direto ao cursor_4c_SubClasses - regra #41), o container
12: * cnt_4c_BotoesAcao (Confirmar/Cancelar) e os metodos de orquestracao
13: * FormParaBO/BOParaForm/HabilitarCampos/LimparCampos/BtnSalvarClick/
14: * BtnCancelarClick. Persistencia dos grids filhos via SigAtClaBO.
15: * SalvarSubClasses()/SalvarDeptos() (delete-and-reinsert, sem buffering -
16: * padrao do projeto, ver PrmBO.SalvarItens).
17: * Page1 (Lista) completa desde a Fase 4: grid + 5 botoes CRUD + saida.
18: *
19: * FASE 7/8 - Eventos principais: AUDITADO e CONFIRMADO ja entregue pela
20: * Fase 6 (a conclusao de Page2 exigia BtnAlterarClick/BtnVisualizarClick
21: * chamando HabilitarCampos/BOParaForm/AlternarPagina(2), entao os 4
22: * handlers nasceram junto, nao depois). Os 4 metodos pedidos pela Fase 7
23: * ja existem com logica real e completa:
24: *   - BtnIncluirClick: NovoRegistro() + modo INCLUIR + LimparCampos +
25: *     HabilitarCampos(.T.) + AlternarPagina(2)
26: *   - BtnAlterarClick: ObterCodigoSelecionado + CarregarPorCodigo +
27: *     EditarRegistro() + modo ALTERAR + HabilitarCampos(.T.) + BOParaForm +
28: *     AlternarPagina(2)
29: *   - BtnVisualizarClick: idem Alterar, modo VISUALIZAR + HabilitarCampos(.F.)
30: *     (somente leitura); tambem vinculado ao DblClick do grd_4c_Lista

*-- Linhas 53 a 73:
53: *          classificacao pode ter autos = 1
54: *       c) "Ja existe registro de sub-classe com codigo automatico!" -
55: *          so UMA linha da classificacao pode ter autos1 = 1
56: *     (a) e (b) consultam o banco pelos metodos somente-leitura novos
57: *     SigAtClaBO.ContarPorCodigo()/ContarOutrosAutomaticos(); (c) conta no
58: *     proprio cursor_4c_SubClasses, repondo o RECNO depois do SCAN
59: *     (ReporPonteiroSubClasses - o ponteiro do cursor EH a linha
60: *     selecionada da grade e a fonte dos campos de detalhe).
61: *  3) get_codigo.Valid do legado (codigo duplicado ao SAIR do campo) ->
62: *     ValidarCodigoLostFocus, ligado a "LostFocus" e NAO a "KeyPress"
63: *     (regra #47), com guarda de valor-nao-mudou.
64: *  4) O Do Case de foco inicial do Pagina.Lista.Grupo_op.Click ->
65: *     PosicionarFocoInicial (INCLUIR=codigo, ALTERAR=descricao,
66: *     VISUALIZAR=Cancelar, porque nesse modo o Confirmar do legado fica
67: *     desabilitado aqui).
68: *==============================================================================
69: 
70: DEFINE CLASS FormSigAtCla AS FormBase
71: 
72:     *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
73:     Height      = 600

*-- Linhas 402 a 440:
402:         ENDWITH
403:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
404: 
405:         *-- Grid de listagem (cursor_4c_Dados: SigAtClaBO.Buscar() - Select
406:         *-- Distinct codigos, descs, prazos, nChkBlos From SigCdScl, equivalente
407:         *-- ao crClas do legado). Legado declara FontName="Tahoma" explicito
408:         *-- no Grade/Column (nao o canonico Verdana do framework) - transcrito.
409:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
410:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
411:         loc_oPagina.grd_4c_Lista.ColumnCount = 2
412:         WITH loc_oPagina.grd_4c_Lista
413:             .Top                = 117
414:             .Left               = 12
415:             .Width              = 950
416:             .Height             = 476
417:             .FontName           = "Tahoma"
418:             .FontSize           = 8
419:             .ForeColor          = RGB(90, 90, 90)
420:             .BackColor          = RGB(255, 255, 255)
421:             .GridLineColor      = RGB(238, 238, 238)
422:             .HighlightBackColor = RGB(255, 255, 255)
423:             .HighlightForeColor = RGB(15, 41, 104)
424:             .HighlightStyle     = 2
425:             .DeleteMark         = .F.
426:             .RecordMark         = .F.
427:             .ReadOnly           = .T.
428:             .RowHeight          = 16
429:             .ScrollBars         = 2
430:             .GridLines          = 3
431:             .Visible            = .T.
432:         ENDWITH
433:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
434: 
435:         THIS.TornarControlesVisiveis(loc_oPagina)
436:     ENDPROC
437: 
438:     *===========================================================================
439:     * ConfigurarPaginaDados - Configura Page2 (Dados) completa: cabecalho,
440:     * campos (codigo/descricao/utilizacao/prazo/Inibir Bloqueio/Automatico),

*-- Linhas 785 a 805:
785:         ENDWITH
786: 
787:         *-- Checkboxes por sub-classificacao (Check1/2/3 no legado) -
788:         *-- SigCdSCl.nChkFols/nChkAbes/nChkPars, por LINHA do Gradei.
789:         *-- ControlSource vinculado depois, em VincularGradeSubClasses()
790:         *-- (regra #41 - cursor_4c_SubClasses ainda nao existe aqui).
791:         loc_oPagina.AddObject("chk_4c_FollowUp", "CheckBox")
792:         WITH loc_oPagina.chk_4c_FollowUp
793:             .Caption   = "FollowUp"
794:             .Top       = 439
795:             .Left      = 221
796:             .Width     = 61
797:             .Height    = 15
798:             .FontName  = "Tahoma"
799:             .FontSize  = 8
800:             .ForeColor = RGB(90, 90, 90)
801:             .BackStyle = 0
802:             .Alignment = 0
803:             .AutoSize  = .T.
804:             .Visible   = .T.
805:         ENDWITH

*-- Linhas 1004 a 1038:
1004: 
1005:         *-- Grid de Sub-Classificacoes (Gradei no legado) - SigCdSCl, uma
1006:         *-- linha por sub-classificacao do cabecalho atual (cursor_4c_
1007:         *-- SubClasses). RecordSource/ControlSource adiados para
1008:         *-- VincularGradeSubClasses() (regra #41 - cursor ainda nao existe).
1009:         *-- Column1 = csubclas (texto livre); Column2 = nchkdess ("P", 0..3,
1010:         *-- validado - TextBoxPrioridadeSubClasseAtCla_4c); Column3 = autos1
1011:         *-- ("A", checkbox - regra #18: AddObject + CurrentControl + Sparse).
1012:         loc_oPagina.AddObject("grd_4c_SubClasses", "Grid")
1013:         loc_oPagina.grd_4c_SubClasses.ColumnCount = 3
1014:         WITH loc_oPagina.grd_4c_SubClasses
1015:             .Top                = 283
1016:             .Left               = 98
1017:             .Width              = 318
1018:             .Height             = 148
1019:             .FontName           = "Tahoma"
1020:             .FontSize           = 8
1021:             .GridLineColor      = RGB(238, 238, 238)
1022:             .RowHeight          = 16
1023:             .DeleteMark         = .F.
1024:             .ReadOnly           = .F.
1025:             .Visible            = .T.
1026:             .RecordMark   = .F.
1027:         ENDWITH
1028: 
1029:         *-- MaxLength eh do TEXTBOX, nao da Column: medido na tabela de
1030:         *-- propriedades reais das base classes (automation\propriedades_
1031:         *-- baseclasses.txt), COLUMN nao tem MAXLENGTH. "Column1.MaxLength"
1032:         *-- compilava limpo e estourava "Property MAXLENGTH is not found" no
1033:         *-- Init, dentro do TRY do InicializarForm -> CREATEOBJECT devolvia
1034:         *-- .F. e a tela NAO ABRIA (regra #33). Column1 nao recebe AddObject,
1035:         *-- entao o controle dela eh o Text1 default.
1036:         *-- 50 = largura de SigCdSCl.csubclas char(50) no docs\schema.sql,
1037:         *-- nunca o Width em pixels (regra #19).
1038:         loc_oPagina.grd_4c_SubClasses.Column1.Text1.MaxLength = 50

*-- Linhas 1064 a 1087:
1064:         ENDWITH
1065:         BINDEVENT(loc_oPagina.cmd_4c_IncluirSub, "Click", THIS, "BtnIncluirSubClasseClick")
1066: 
1067:         *-- Botao Excluir Sub-Classificacao (Delete no legado) - Top=414,
1068:         *-- Left=378. Compensacao +29: Top=443.
1069:         loc_oPagina.AddObject("cmd_4c_ExcluirSub", "CommandButton")
1070:         WITH loc_oPagina.cmd_4c_ExcluirSub
1071:             .Caption       = ""
1072:             .Picture       = gc_4c_CaminhoIcones + "WZDELETE.BMP"
1073:             .ToolTipText   = "Excluir"
1074:             .Top           = 443
1075:             .Left          = 378
1076:             .Width         = 24
1077:             .Height        = 24
1078:             .Themes        = .F.
1079:             .SpecialEffect = 0
1080:             .Visible       = .T.
1081:         ENDWITH
1082:         BINDEVENT(loc_oPagina.cmd_4c_ExcluirSub, "Click", THIS, "BtnExcluirSubClasseClick")
1083: 
1084:         *-- Shape4 (decorativa) - moldura em torno de cmd_4c_IncluirDepto/
1085:         *-- ExcluirDepto. Dump: Top=409,Left=622,W=90,H=50. Compensacao +29:
1086:         *-- Top=438.
1087:         loc_oPagina.AddObject("shp_4c_Shape4", "Shape")

*-- Linhas 1111 a 1129:
1111:             .FontSize      = 8
1112:             .GridLineColor = RGB(238, 238, 238)
1113:             .RowHeight     = 16
1114:             .DeleteMark    = .F.
1115:             .ScrollBars    = 2
1116:             .ReadOnly      = .F.
1117:             .Visible       = .T.
1118:             .RecordMark   = .F.
1119:         ENDWITH
1120: 
1121:         loc_oPagina.grd_4c_Deptos.Column1.AddObject("txt_4c_Departamento", "TextBoxDepartamentoAtCla_4c")
1122:         loc_oPagina.grd_4c_Deptos.Column1.CurrentControl = "txt_4c_Departamento"
1123:         loc_oPagina.grd_4c_Deptos.Column1.Sparse         = .F.
1124: 
1125:         *-- Botao Incluir Departamento (Command1 no legado) - Top=414,
1126:         *-- Left=627. Compensacao +29: Top=443.
1127:         loc_oPagina.AddObject("cmd_4c_IncluirDepto", "CommandButton")
1128:         WITH loc_oPagina.cmd_4c_IncluirDepto
1129:             .Caption       = ""

*-- Linhas 1144 a 1162:
1144:         loc_oPagina.AddObject("cmd_4c_ExcluirDepto", "CommandButton")
1145:         WITH loc_oPagina.cmd_4c_ExcluirDepto
1146:             .Caption       = ""
1147:             .Picture       = gc_4c_CaminhoIcones + "WZDELETE.BMP"
1148:             .ToolTipText   = "Excluir"
1149:             .Top           = 443
1150:             .Left          = 667
1151:             .Width         = 24
1152:             .Height        = 24
1153:             .Themes        = .F.
1154:             .SpecialEffect = 0
1155:             .Visible       = .T.
1156:         ENDWITH
1157:         BINDEVENT(loc_oPagina.cmd_4c_ExcluirDepto, "Click", THIS, "BtnExcluirDeptoClick")
1158: 
1159:         *-- Container de Acoes (Grupo_Salva no legado) - canonico
1160:         *-- framework_frmcadastro_layout.md.
1161:         loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
1162:         WITH loc_oPagina.cnt_4c_BotoesAcao

*-- Linhas 1224 a 1259:
1224:     *===========================================================================
1225:     * CarregarLista - Carrega dados no grid da Page1
1226:     * (cursor_4c_Dados via SigAtClaBO.Buscar())
1227:     * OBRIGATORIO: ControlSource e Headers APOS RecordSource (RecordSource
1228:     * reseta captions - Problema 2/48); RecordSource FORA do WITH (Problema 36)
1229:     *===========================================================================
1230:     PROCEDURE CarregarLista()
1231:         LOCAL loc_lResultado, loc_oGrid
1232:         loc_lResultado = .F.
1233: 
1234:         TRY
1235:             IF !THIS.this_oBusinessObject.Buscar("")
1236:                 loc_lResultado = .F.
1237:             ELSE
1238:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1239: 
1240:                 loc_oGrid.ColumnCount  = 2
1241:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1242: 
1243:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.codigos"
1244:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"
1245: 
1246:                 loc_oGrid.Column1.Width = 150
1247:                 loc_oGrid.Column2.Width = 290
1248: 
1249:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
1250:                 loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
1251: 
1252:                 THIS.FormatarGridLista(loc_oGrid)
1253: 
1254:                 *-- Regra #40: quem desabilita botao por ausencia de selecao
1255:                 *-- tem de REABILITAR sempre que a lista eh repovoada; a lista
1256:                 *-- recem-carregada eh justamente o momento em que "ha ou nao
1257:                 *-- registro selecionado" muda.
1258:                 THIS.AjustarBotoesPorModo()
1259:                 loc_lResultado = .T.

*-- Linhas 1362 a 1380:
1362:         loc_cCodigo = ""
1363: 
1364:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
1365:             SELECT cursor_4c_Dados
1366:             loc_cCodigo = ALLTRIM(codigos)
1367:         ENDIF
1368: 
1369:         RETURN loc_cCodigo
1370:     ENDPROC
1371: 
1372:     *===========================================================================
1373:     * BtnIncluirClick - Inicia inclusao de uma nova classificacao
1374:     *===========================================================================
1375:     PROCEDURE BtnIncluirClick()
1376:         TRY
1377:             THIS.this_oBusinessObject.NovoRegistro()
1378:             THIS.this_cModoAtual = "INCLUIR"
1379:             THIS.LimparCampos()
1380:             THIS.HabilitarCampos(.T.)

*-- Linhas 1482 a 1504:
1482:                 loc_oBusca.Show()
1483: 
1484:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCla")
1485:                     SELECT cursor_4c_BuscaCla
1486:                     loc_cFiltro = ALLTRIM(cursor_4c_BuscaCla.codigos)
1487:                     loc_oGrid   = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1488:                     IF USED("cursor_4c_Dados")
1489:                         SELECT cursor_4c_Dados
1490:                         LOCATE FOR ALLTRIM(codigos) = loc_cFiltro
1491:                         loc_oGrid.Refresh()
1492:                     ENDIF
1493:                 ENDIF
1494: 
1495:                 loc_oBusca.Release()
1496:             ENDIF
1497: 
1498:             IF USED("cursor_4c_BuscaCla")
1499:                 USE IN cursor_4c_BuscaCla
1500:             ENDIF
1501:         CATCH TO loc_oErro
1502:             IF VARTYPE(loc_oBusca) = "O"
1503:                 loc_oBusca.Release()
1504:             ENDIF

*-- Linhas 1645 a 1713:
1645:         loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = par_lHabilitar
1646:     ENDPROC
1647: 
1648:     *===========================================================================
1649:     * VincularGradeSubClasses - Vincula grd_4c_SubClasses e os controles de
1650:     * linha (MemoTexto/Check1-3/OptionGroup2-3) ao cursor_4c_SubClasses.
1651:     * Chamado DEPOIS do cursor existir (regra #41 - ControlSource de cursor
1652:     * inexistente derruba o Init).
1653:     *===========================================================================
1654:     PROTECTED PROCEDURE VincularGradeSubClasses()
1655:         LOCAL loc_oPagina, loc_oGrid
1656:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1657:         loc_oGrid   = loc_oPagina.grd_4c_SubClasses
1658: 
1659:         loc_oGrid.ColumnCount = 3
1660:         loc_oGrid.RecordSource = "cursor_4c_SubClasses"
1661: 
1662:         loc_oGrid.Column1.ControlSource = "cursor_4c_SubClasses.csubclas"
1663:         loc_oGrid.Column2.ControlSource = "cursor_4c_SubClasses.nchkdess"
1664:         loc_oGrid.Column3.ControlSource = "cursor_4c_SubClasses.autos1"
1665: 
1666:         loc_oGrid.Column1.Width = 250
1667:         loc_oGrid.Column2.Width = 20
1668:         loc_oGrid.Column3.Width = 15
1669: 
1670:         loc_oGrid.Column1.Header1.Caption = "Sub-Classifica" + CHR(231) + CHR(227) + "o"
1671:         loc_oGrid.Column2.Header1.Caption = "P"
1672:         loc_oGrid.Column3.Header1.Caption = "A"
1673: 
1674:         loc_oPagina.obj_4c_MemoTexto.ControlSource          = "cursor_4c_SubClasses.texto"
1675:         loc_oPagina.chk_4c_FollowUp.ControlSource            = "cursor_4c_SubClasses.nchkfols"
1676:         loc_oPagina.chk_4c_Abertura.ControlSource            = "cursor_4c_SubClasses.nchkabes"
1677:         loc_oPagina.chk_4c_Parecer.ControlSource             = "cursor_4c_SubClasses.nchkpars"
1678:         loc_oPagina.opt_4c_Prioridade.ControlSource          = "cursor_4c_SubClasses.nchkprios"
1679:         loc_oPagina.opt_4c_PrevisaoAgendamento.ControlSource = "cursor_4c_SubClasses.nchkages"
1680: 
1681:         IF USED("cursor_4c_SubClasses")
1682:             GO TOP IN cursor_4c_SubClasses
1683:         ENDIF
1684:         loc_oGrid.Refresh()
1685:         THIS.AtualizarCamposSubClasseCorrente()
1686:     ENDPROC
1687: 
1688:     *===========================================================================
1689:     * VincularGradeDeptos - Vincula grd_4c_Deptos ao cursor_4c_Deptos.
1690:     * Chamado DEPOIS do cursor existir (regra #41).
1691:     *===========================================================================
1692:     PROTECTED PROCEDURE VincularGradeDeptos()
1693:         LOCAL loc_oGrid
1694:         loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Deptos
1695: 
1696:         loc_oGrid.ColumnCount = 1
1697:         loc_oGrid.RecordSource          = "cursor_4c_Deptos"
1698:         loc_oGrid.Column1.ControlSource = "cursor_4c_Deptos.descricaos"
1699:         loc_oGrid.Column1.Width         = 250
1700:         loc_oGrid.Column1.Header1.Caption = "Departamentos"
1701: 
1702:         loc_oGrid.Refresh()
1703:     ENDPROC
1704: 
1705:     *===========================================================================
1706:     * SubClasseAfterRowColChange - ao navegar entre linhas do grd_4c_
1707:     * SubClasses, repinta os controles de linha e refiltra o grd_4c_Deptos
1708:     * pela sub-classificacao corrente (equivalente ao Gradei.AfterRowColChange
1709:     * do legado)
1710:     *===========================================================================
1711:     PROCEDURE SubClasseAfterRowColChange(par_nColIndex)
1712:         THIS.AtualizarCamposSubClasseCorrente()
1713:     ENDPROC

*-- Linhas 1722 a 1820:
1722:         loc_oPagina.chk_4c_Parecer.Refresh()
1723:         loc_oPagina.opt_4c_Prioridade.Refresh()
1724:         loc_oPagina.opt_4c_PrevisaoAgendamento.Refresh()
1725: 
1726:         loc_cSubClas = ""
1727:         IF USED("cursor_4c_SubClasses") AND !EOF("cursor_4c_SubClasses") AND RECCOUNT("cursor_4c_SubClasses") > 0
1728:             loc_cSubClas = ALLTRIM(cursor_4c_SubClasses.csubclas)
1729:         ENDIF
1730: 
1731:         IF USED("cursor_4c_Deptos")
1732:             SELECT cursor_4c_Deptos
1733:             SET FILTER TO ALLTRIM(csubclas) == loc_cSubClas
1734:             GO TOP
1735:         ENDIF
1736:         loc_oPagina.grd_4c_Deptos.Refresh()
1737:     ENDPROC
1738: 
1739:     *===========================================================================
1740:     * BtnIncluirSubClasseClick / BtnExcluirSubClasseClick - botoes Inserir/
1741:     * Delete do Gradei (sub-classificacoes)
1742:     *===========================================================================
1743:     PROCEDURE BtnIncluirSubClasseClick()
1744:         LOCAL loc_cCodigo
1745: 
1746:         TRY
1747:             loc_cCodigo = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c__codigo.Value)
1748: 
1749:             IF EMPTY(loc_cCodigo)
1750:                 MsgAviso("Informe o c" + CHR(243) + "digo da classifica" + CHR(231) + CHR(227) + "o antes de incluir sub-classifica" + CHR(231) + CHR(245) + "es!")
1751:             ELSE
1752:                 THIS.this_oBusinessObject.IncluirLinhaSubClasse(loc_cCodigo)
1753:                 THIS.pgf_4c_Paginas.Page2.grd_4c_SubClasses.Refresh()
1754:                 THIS.AtualizarCamposSubClasseCorrente()
1755:             ENDIF
1756:         CATCH TO loc_oErro
1757:             MsgErro(loc_oErro.Message, "FormSigAtCla.BtnIncluirSubClasseClick")
1758:         ENDTRY
1759:     ENDPROC
1760: 
1761:     PROCEDURE BtnExcluirSubClasseClick()
1762:         TRY
1763:             IF !USED("cursor_4c_SubClasses") OR RECCOUNT("cursor_4c_SubClasses") = 0
1764:                 MsgAviso("N" + CHR(227) + "o h" + CHR(225) + " sub-classifica" + CHR(231) + CHR(227) + "o selecionada!")
1765:             ELSE
1766:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o desta sub-classifica" + CHR(231) + CHR(227) + "o?", "Confirmar Exclus" + CHR(227) + "o")
1767:                     THIS.this_oBusinessObject.ExcluirLinhaSubClasse()
1768:                     THIS.pgf_4c_Paginas.Page2.grd_4c_SubClasses.Refresh()
1769:                     THIS.AtualizarCamposSubClasseCorrente()
1770:                 ENDIF
1771:             ENDIF
1772:         CATCH TO loc_oErro
1773:             MsgErro(loc_oErro.Message, "FormSigAtCla.BtnExcluirSubClasseClick")
1774:         ENDTRY
1775:     ENDPROC
1776: 
1777:     *===========================================================================
1778:     * BtnIncluirDeptoClick / BtnExcluirDeptoClick - botoes Command1/Command2
1779:     * do Grid1 (departamentos da sub-classificacao corrente)
1780:     *===========================================================================
1781:     PROCEDURE BtnIncluirDeptoClick()
1782:         LOCAL loc_cCodigo, loc_cSubClas
1783: 
1784:         TRY
1785:             loc_cCodigo  = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c__codigo.Value)
1786:             loc_cSubClas = ""
1787: 
1788:             IF USED("cursor_4c_SubClasses") AND !EOF("cursor_4c_SubClasses") AND RECCOUNT("cursor_4c_SubClasses") > 0
1789:                 loc_cSubClas = ALLTRIM(cursor_4c_SubClasses.csubclas)
1790:             ENDIF
1791: 
1792:             IF EMPTY(loc_cCodigo) OR EMPTY(loc_cSubClas)
1793:                 MsgAviso("Selecione uma sub-classifica" + CHR(231) + CHR(227) + "o antes de incluir departamentos!")
1794:             ELSE
1795:                 THIS.this_oBusinessObject.IncluirLinhaDepto(loc_cCodigo, loc_cSubClas)
1796:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Deptos.Refresh()
1797:             ENDIF
1798:         CATCH TO loc_oErro
1799:             MsgErro(loc_oErro.Message, "FormSigAtCla.BtnIncluirDeptoClick")
1800:         ENDTRY
1801:     ENDPROC
1802: 
1803:     PROCEDURE BtnExcluirDeptoClick()
1804:         TRY
1805:             IF !USED("cursor_4c_Deptos") OR EOF("cursor_4c_Deptos")
1806:                 MsgAviso("N" + CHR(227) + "o h" + CHR(225) + " departamento selecionado!")
1807:             ELSE
1808:                 THIS.this_oBusinessObject.ExcluirLinhaDepto()
1809:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Deptos.Refresh()
1810:             ENDIF
1811:         CATCH TO loc_oErro
1812:             MsgErro(loc_oErro.Message, "FormSigAtCla.BtnExcluirDeptoClick")
1813:         ENDTRY
1814:     ENDPROC
1815: 
1816:     *===========================================================================
1817:     * ValidarDepartamentoGradeExec - Valid da celula "Departamentos" do
1818:     * grd_4c_Deptos (TextBoxDepartamentoAtCla_4c -> textboxgridlookup.PRG).
1819:     * Legado: fwBuscaExt contra SigCdDpt (campo Descricaos); grava a
1820:     * descricao na celula e o Codigos escolhido em CodDep.

*-- Linhas 1836 a 1864:
1836:                         loc_oBusca.Show()
1837:                     ENDIF
1838: 
1839:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDepto")
1840:                         par_oTxt.Value = ALLTRIM(cursor_4c_BuscaDepto.Descricaos)
1841:                         IF USED("cursor_4c_Deptos")
1842:                             SELECT cursor_4c_Deptos
1843:                             REPLACE coddep WITH cursor_4c_BuscaDepto.Codigos, ;
1844:                                     descricaos WITH ALLTRIM(cursor_4c_BuscaDepto.Descricaos)
1845:                         ENDIF
1846:                     ELSE
1847:                         par_oTxt.Value = ""
1848:                         IF USED("cursor_4c_Deptos")
1849:                             SELECT cursor_4c_Deptos
1850:                             REPLACE coddep WITH "", descricaos WITH ""
1851:                         ENDIF
1852:                     ENDIF
1853: 
1854:                     loc_oBusca.Release()
1855:                 ENDIF
1856: 
1857:                 IF USED("cursor_4c_BuscaDepto")
1858:                     USE IN cursor_4c_BuscaDepto
1859:                 ENDIF
1860:             ENDIF
1861:         CATCH TO loc_oErro
1862:             MsgErro(loc_oErro.Message, "FormSigAtCla.ValidarDepartamentoGradeExec")
1863:         ENDTRY
1864: 

*-- Linhas 1895 a 1935:
1895:             *    Legado: Count To lnNreg1 For crClas.codigos == upper(
1896:             *    get_codigo.Value) / if lnNreg1 > 1 -> "ja cadastrado".
1897:             *    crClas eh o DISTINCT de SigCdScl por codigos e no INSERIR
1898:             *    recebe um Append Blank que o ControlSource preenche com o
1899:             *    codigo digitado; por isso ">1" = o codigo JA EXISTE na
1900:             *    tabela. No ALTERAR a linha corrente eh a propria (count=1)
1901:             *    e a checagem nunca dispara - logo vale so no INCLUIR.
1902:             *--------------------------------------------------------------
1903:             IF loc_lProsseguir AND THIS.this_cModoAtual = "INCLUIR"
1904:                 loc_nQtde = THIS.this_oBusinessObject.ContarPorCodigo(loc_cCodigo)
1905: 
1906:                 IF loc_nQtde < 0
1907:                     *-- Consulta falhou (o BO ja exibiu o erro): nao gravar
1908:                     loc_lProsseguir = .F.
1909:                 ELSE
1910:                     IF loc_nQtde > 0
1911:                         MsgAviso("C" + CHR(243) + "digo de Classifica" + CHR(231) + CHR(227) + "o j" + CHR(225) + " cadastrado!!")
1912:                         loc_lProsseguir = .F.
1913:                     ENDIF
1914:                 ENDIF
1915:             ENDIF
1916: 
1917:             *--------------------------------------------------------------
1918:             * 3) AUTOMATICO de cabecalho: so UMA classificacao pode ser a
1919:             *    automatica (usada pela tela de atendimento).
1920:             *    Legado: Select * from SigCdSCl Where autos = 1 And
1921:             *    codigos <> '<codigo>' / If Reccount(..)>0 And
1922:             *    optAuto.Value = 1 -> msg + setfocus optAuto.option2
1923:             *--------------------------------------------------------------
1924:             IF loc_lProsseguir AND loc_oPagina.opt_4c_Automatico.Value = 1
1925:                 loc_nQtde = THIS.this_oBusinessObject.ContarOutrosAutomaticos(loc_cCodigo)
1926: 
1927:                 IF loc_nQtde < 0
1928:                     loc_lProsseguir = .F.
1929:                 ELSE
1930:                     IF loc_nQtde > 0
1931:                         MsgAviso("J" + CHR(225) + " existe registro com c" + CHR(243) + "digo autom" + CHR(225) + "tico!")
1932:                         IF loc_oPagina.opt_4c_Automatico.Enabled
1933:                             loc_oPagina.opt_4c_Automatico.SetFocus()
1934:                         ENDIF
1935:                         loc_lProsseguir = .F.

*-- Linhas 1941 a 1997:
1941:             * 4) Pelo menos UMA sub-classificacao
1942:             *    Legado: count to lnclass / If lnclass = 0 -> msg + setfocus
1943:             *    Inserir. As linhas com csubclas vazio sao descartadas pelo
1944:             *    legado antes da contagem ("If IsEmpty(csubclas) delete"),
1945:             *    o mesmo criterio do SCAN de SigAtClaBO.SalvarSubClasses().
1946:             *--------------------------------------------------------------
1947:             IF loc_lProsseguir
1948:                 loc_lTemSubClasse = .F.
1949: 
1950:                 IF USED("cursor_4c_SubClasses")
1951:                     loc_nRecNo = RECNO("cursor_4c_SubClasses")
1952:                     SELECT cursor_4c_SubClasses
1953:                     SCAN FOR !DELETED() AND !EMPTY(ALLTRIM(csubclas))
1954:                         loc_lTemSubClasse = .T.
1955:                         EXIT
1956:                     ENDSCAN
1957:                     THIS.ReporPonteiroSubClasses(loc_nRecNo)
1958:                 ENDIF
1959: 
1960:                 IF !loc_lTemSubClasse
1961:                     MsgAviso("Sub-Classifica" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida !!, Necess" + CHR(225) + "rio pelo menos uma Sub-Classifica" + CHR(231) + CHR(227) + "o")
1962:                     IF loc_oPagina.cmd_4c_IncluirSub.Enabled
1963:                         loc_oPagina.cmd_4c_IncluirSub.SetFocus()
1964:                     ENDIF
1965:                     loc_lProsseguir = .F.
1966:                 ENDIF
1967:             ENDIF
1968: 
1969:             *--------------------------------------------------------------
1970:             * 5) AUTOMATICO de sub-classificacao (autos1): so UMA linha da
1971:             *    classificacao pode estar marcada.
1972:             *    Legado: SCAN IF codigos = get_codigo.Value / IF AUTOS1=1 ->
1973:             *    lnchecked+1 / IF lnchecked > 1 -> msg + RETURN 0.
1974:             *    O cursor_4c_SubClasses ja contem SO as linhas deste
1975:             *    codigo, entao o IF de codigos eh implicito.
1976:             *--------------------------------------------------------------
1977:             IF loc_lProsseguir AND USED("cursor_4c_SubClasses")
1978:                 loc_nAutos1 = 0
1979:                 loc_nRecNo  = RECNO("cursor_4c_SubClasses")
1980: 
1981:                 SELECT cursor_4c_SubClasses
1982:                 SCAN FOR !DELETED() AND !EMPTY(ALLTRIM(csubclas))
1983:                     IF autos1 = 1
1984:                         loc_nAutos1 = loc_nAutos1 + 1
1985:                     ENDIF
1986:                 ENDSCAN
1987:                 THIS.ReporPonteiroSubClasses(loc_nRecNo)
1988: 
1989:                 IF loc_nAutos1 > 1
1990:                     MsgAviso("J" + CHR(225) + " existe registro de sub-classe com c" + CHR(243) + "digo autom" + CHR(225) + "tico!")
1991:                     loc_lProsseguir = .F.
1992:                 ENDIF
1993:             ENDIF
1994: 
1995:             *--------------------------------------------------------------
1996:             * 6) Gravacao: cabecalho + linhas de sub-classificacao +
1997:             *    linhas de departamento

*-- Linhas 2016 a 2040:
2016:             MsgErro(loc_oErro.Message, "FormSigAtCla.BtnSalvarClick")
2017:         ENDTRY
2018:     ENDPROC
2019: 
2020:     *===========================================================================
2021:     * ReporPonteiroSubClasses - Devolve o ponteiro do cursor_4c_SubClasses ao
2022:     * registro recebido. SCAN/COUNT movem o ponteiro, e a LINHA CORRENTE do
2023:     * cursor eh o que o grd_4c_SubClasses exibe como selecionada e o que os
2024:     * controles de linha (MemoTexto/Check1-3/OptionGroup2-3) leem pelo
2025:     * ControlSource: contar sem repor pula a selecao do usuario para a ultima
2026:     * linha e troca o conteudo dos campos de detalhe.
2027:     *===========================================================================
2028:     *===========================================================================
2029:     * PosicionarFocoInicial - Da o foco ao campo que o legado escolhe ao
2030:     * entrar na pagina de Dados (Pagina.Lista.Grupo_op.Click, Do Case):
2031:     *   INSERIR               -> get_codigo
2032:     *   ALTERAR               -> get_desc
2033:     *   CONSULTAR / EXCLUIR   -> Grupo_Salva.Salva (aqui cmd_4c_Confirmar)
2034:     * Chamado DEPOIS de AlternarPagina(2): SetFocus em controle de pagina
2035:     * inativa nao pega. Controle desabilitado nao aceita foco - por isso
2036:     * cada ramo confere .Enabled antes (em VISUALIZAR o Confirmar esta
2037:     * desabilitado, e ai o foco fica onde o VFP puser).
2038:     *===========================================================================
2039:     PROTECTED PROCEDURE PosicionarFocoInicial()
2040:         LOCAL loc_oPagina

*-- Linhas 2063 a 2085:
2063:             MsgAviso("N" + CHR(227) + "o foi poss" + CHR(237) + "vel posicionar o foco: " + loc_oErro.Message)
2064:         ENDTRY
2065:     ENDPROC
2066: 
2067:     PROTECTED PROCEDURE ReporPonteiroSubClasses(par_nRecNo)
2068:         IF USED("cursor_4c_SubClasses") AND VARTYPE(par_nRecNo) = "N"
2069:             IF BETWEEN(par_nRecNo, 1, RECCOUNT("cursor_4c_SubClasses"))
2070:                 GO par_nRecNo IN cursor_4c_SubClasses
2071:             ENDIF
2072:         ENDIF
2073:     ENDPROC
2074: 
2075:     *===========================================================================
2076:     * BtnCancelarClick - Cancela a edicao e volta para a Lista (Grupo_Salva.
2077:     * Cancelar no legado)
2078:     *===========================================================================
2079:     PROCEDURE BtnCancelarClick()
2080:         THIS.AlternarPagina(1)
2081:     ENDPROC
2082: 
2083:     *===========================================================================
2084:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
2085:     * Percorre Pages de PageFrames e Controls de Containers


### BO (C:\4c\projeto\app\classes\SigAtClaBO.prg):
*====================================================================
* SigAtClaBO.prg
*
* Business Object para SigAtCla (Cadastro de Classificacao de Atendimento)
* Tabela: SigCdSCl (Sub-Classificacao) - campos de cabecalho replicados
*         para todas as linhas de sub-classificacao de um mesmo "codigos"
*         (o legado agrupa SigCdSCl por codigos para formar a lista/crClas)
* Chave de negocio usada pela Page Lista/Dados: codigos
*====================================================================

DEFINE CLASS SigAtClaBO AS BusinessBase

	*-- Propriedades da entidade (campos de cabecalho - Page Dados)
	this_cCodigos  = ""   && SigCdSCl.codigos  char(20) - codigo da classificacao
	this_cDescs    = ""   && SigCdSCl.descs    char(40) - descricao
	this_cUtilizas = ""   && SigCdSCl.utilizas text/memo - utilizacao
	this_nPrazos   = 0    && SigCdSCl.prazos   numeric(3,0) - prazo de atendimento (dias)
	this_nChkBlos  = 0    && SigCdSCl.nchkblos numeric(1,0) - inibir bloqueio (1=Sim/2=Nao)
	this_nAutos    = 0    && SigCdSCl.autos    numeric(1,0) - automatico (1=Sim/2=Nao)

	*====================================================================
	* Init - Inicializa Business Object
	*====================================================================
	PROCEDURE Init()
		DODEFAULT()

		*-- CRITICO: Usar nomes CORRETOS das propriedades herdadas
		THIS.this_cTabela = "SigCdSCl"
		THIS.this_cCampoChave = "codigos"

		RETURN .T.
	ENDPROC

	*====================================================================
	* ObterChavePrimaria - Retorna chave primaria para auditoria
	* (PROTECTED na BusinessBase - a protecao vale para toda a cadeia,
	* por isso aqui NAO se repete o modificador)
	*====================================================================
	FUNCTION ObterChavePrimaria()
		RETURN ALLTRIM(THIS.this_cCodigos)
	ENDFUNC

	*====================================================================
	* CarregarDoCursor - Carrega propriedades do BO a partir do cursor
	* REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
	* PUBLIC (sem PROTECTED) - o form pode chamar diretamente
	*====================================================================
	PROCEDURE CarregarDoCursor(par_cAliasCursor)
		LOCAL loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF USED(par_cAliasCursor)
				SELECT (par_cAliasCursor)
				*-- TratarNulo(valor, PADRAO) - 2o argumento eh o valor
				*-- default, NAO um codigo de tipo (regra do CLAUDE.md/
				*-- memoria: "C"/"N" fazem a property receber a STRING
				*-- literal "C"/"N" quando a coluna vem NULL do banco -
				*-- utilizas eh text NULL, risco real).
				THIS.this_cCodigos  = TratarNulo(codigos,  "")
				THIS.this_cDescs    = TratarNulo(descs,    "")
				THIS.this_cUtilizas = ALLTRIM(TratarNulo(utilizas, ""))
				THIS.this_nPrazos   = TratarNulo(prazos,   0)
				THIS.this_nChkBlos  = TratarNulo(nchkblos, 0)
				THIS.this_nAutos    = TratarNulo(autos,    0)
				loc_lSucesso = .T.
			ENDIF
		CATCH TO loException
			MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigAtClaBO.CarregarDoCursor")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Inserir - Insere novo registro de cabecalho na tabela SigCdSCl
	*
	* SigCdSCl nao tem PK propria por "codigos" (a PK real eh cidchaves,
	* ver cabecalho do arquivo): o cabecalho de uma classificacao nova
	* nasce como a 1a linha de sub-classificacao. As colunas nchkabes,
	* nchkfols, nchkpars, nchkdess e nchkages sao NOT NULL sem property
	* no BO (nao aparecem na tela) -> default 0 (regra #22 do CLAUDE.md).
	* nchkprios/autos1 seguem o mesmo default usado pelo legado ao criar
	* uma sub-classificacao nova (Insert into crSigCdScl, comportamento.json).
	* PUBLIC (sem PROTECTED) - chamado pela BusinessBase.Salvar()
	*====================================================================
	PROCEDURE Inserir()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			TEXT TO loc_cSQL TEXTMERGE NOSHOW
				INSERT INTO SigCdSCl (codigos, descs, utilizas, csubclas, prazos,
					dtins, usuains, usuaalts, cidchaves, nchkabes, nchkfols,
					nchkpars, nchkdess, nchkblos, nchkages, nchkprios, autos, autos1)
				VALUES (
					<<EscaparSQL(THIS.this_cCodigos)>>,
					<<EscaparSQL(THIS.this_cDescs)>>,
					<<EscaparSQL(THIS.this_cUtilizas)>>,
					<<EscaparSQL(SPACE(50))>>,
					<<FormatarNumeroSQL(THIS.this_nPrazos, 0)>>,
					GETDATE(),
					<<EscaparSQL(gc_4c_UsuarioLogado)>>,
					<<EscaparSQL(gc_4c_UsuarioLogado)>>,
					<<EscaparSQL(fUniqueIds())>>,
					0, 0, 0, 0,
					<<FormatarNumeroSQL(THIS.this_nChkBlos, 0)>>,
					0,
					2,
					<<FormatarNumeroSQL(THIS.this_nAutos, 0)>>,
					0
				)
			ENDTEXT

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("INSERT")
				loc_lSucesso = .T.
			ELSE
				MostrarErro("Erro ao inserir classifica" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF

		CATCH TO loException
			MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigAtClaBO.Inserir")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Buscar - Popula cursor_4c_Dados com a lista de classificacoes
	* (equivalente ao crClas do legado: Select Distinct codigos, descs,
	* prazos, nChkBlos From SigCdSCl). PUBLIC (sem PROTECTED) - chamado
	* pelo Form em CarregarLista().
	*====================================================================
	PROCEDURE Buscar(par_cFiltro)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
				IF !USED("cursor_4c_Dados")
					SET NULL ON
					CREATE CURSOR cursor_4c_Dados (codigos C(20), descs C(40), prazos N(3,0), nchkblos N(1,0))
					SET NULL OFF
				ENDIF
				loc_lSucesso = .T.
			ELSE
				loc_cSQL = "SELECT DISTINCT codigos, descs, prazos, nchkblos FROM SigCdScl"

				IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
					loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
				ENDIF

				loc_cSQL = loc_cSQL + " ORDER BY codigos"

				IF USED("cursor_4c_Dados")
					USE IN cursor_4c_Dados
				ENDIF

				loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")

				IF loc_nResultado >= 0
					loc_lSucesso = .T.
				ELSE
					MostrarErro("Erro ao buscar classifica" + CHR(231) + CHR(227) + CHR(245) + "es:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
				ENDIF
			ENDIF

		CATCH TO loException
			MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, "SigAtClaBO.Buscar")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarPorCodigo - Carrega o cabecalho de uma classificacao pelo
	* codigo (chave de negocio usada pela Page Lista/Dados - ver
	* cabecalho do arquivo). PUBLIC (sem PROTECTED) - chamado pelo Form.
	*====================================================================
	PROCEDURE CarregarPorCodigo(par_cCodigo)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF

			TEXT TO loc_cSQL TEXTMERGE NOSHOW
				SELECT TOP 1 codigos, descs, utilizas, prazos, nchkblos, autos
				FROM SigCdScl
				WHERE codigos = <<EscaparSQL(par_cCodigo)>>
			ENDTEXT

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

			IF loc_nResultado >= 0 AND USED("cursor_4c_Carrega") AND RECCOUNT("cursor_4c_Carrega") > 0
				loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
				THIS.this_lNovoRegistro = .F.
			ELSE
				MostrarErro("Classifica" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o encontrada:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF

			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		CATCH TO loException
			MostrarErro("Erro ao carregar:" + CHR(13) + loException.Message, "SigAtClaBO.CarregarPorCodigo")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* ExecutarExclusao - Exclui todas as linhas de sub-classificacao do
	* cabecalho atual (DELETE por codigos, mesma logica de agrupamento
	* do Atualizar() - ver cabecalho do arquivo). PROTECTED (herdado da
	* BusinessBase - regra #51): o form chama Excluir() (PUBLIC).
	*====================================================================
	PROTECTED PROCEDURE ExecutarExclusao()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			TEXT TO loc_cSQL TEXTMERGE NOSHOW
				DELETE FROM SigCdSDp WHERE codigos = <<EscaparSQL(THIS.this_cCodigos)>>
			ENDTEXT
			SQLEXEC(gnConnHandle, loc_cSQL)

			TEXT TO loc_cSQL TEXTMERGE NOSHOW
				DELETE FROM SigCdScl WHERE codigos = <<EscaparSQL(THIS.this_cCodigos)>>
			ENDTEXT

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("DELETE")
				loc_lSucesso = .T.
			ELSE
				MostrarErro("Erro ao excluir classifica" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF

		CATCH TO loException
			MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "SigAtClaBO.ExecutarExclusao")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* BuscarSubClasses - Popula cursor_4c_SubClasses com as linhas de
	* sub-classificacao (SigCdSCl) do cabecalho "codigos" (equivalente ao
	* crSigCdSCl filtrado por Codigos no legado - Gradei.RecordSource).
	* PUBLIC - chamado pelo Form ao entrar em Alterar/Visualizar.
	*====================================================================
	PROCEDURE BuscarSubClasses(par_cCodigos)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF USED("cursor_4c_SubClasses")
				USE IN cursor_4c_SubClasses
			ENDIF

			TEXT TO loc_cSQL TEXTMERGE NOSHOW
				SELECT cidchaves, codigos, csubclas,
					ISNULL(nchkdess, 0) AS nchkdess, ISNULL(autos1, 0) AS autos1,
					ISNULL(nchkfols, 0) AS nchkfols, ISNULL(nchkabes, 0) AS nchkabes,
					ISNULL(nchkpars, 0) AS nchkpars, ISNULL(nchkprios, 2) AS nchkprios,
					ISNULL(nchkages, 0) AS nchkages, ISNULL(texto, '') AS texto
				FROM SigCdScl
				WHERE codigos = <<EscaparSQL(par_cCodigos)>>
				ORDER BY csubclas
			ENDTEXT

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SubClasses")

			IF loc_nResultado >= 0
				loc_lSucesso = .T.
			ELSE
				MostrarErro("Erro ao buscar sub-classifica" + CHR(231) + CHR(245) + "es:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loException
			MostrarErro("Erro ao buscar sub-classifica" + CHR(231) + CHR(245) + "es:" + CHR(13) + loException.Message, "SigAtClaBO.BuscarSubClasses")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* IncluirLinhaSubClasse - Acrescenta uma linha vazia em
	* cursor_4c_SubClasses (equivalente ao botao "Inserir" do Gradei no
	* legado - Insert into crSigCdScl sem csubclas, nChkPrios=2 default).
	* PUBLIC - chamado pelo Form (cmd_4c_IncluirSub).
	*====================================================================
	PROCEDURE IncluirLinhaSubClasse(par_cCodigos)
		LOCAL loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF USED("cursor_4c_SubClasses")
				SELECT cursor_4c_SubClasses
				APPEND BLANK
				REPLACE codigos   WITH par_cCodigos, ;
						cidchaves WITH fUniqueIds(), ;
						csubclas  WITH "", ;
						nchkprios WITH 2, ;
						nchkages  WITH 0, ;
						nchkdess  WITH 0, ;
						nchkfols  WITH 0, ;
						nchkabes  WITH 0, ;
						nchkpars  WITH 0, ;
						autos1    WITH 0, ;
						texto     WITH ""
				loc_lSucesso = .T.
			ENDIF
		CATCH TO loException
			MostrarErro("Erro ao incluir sub-classifica" + CHR(231) + CHR(227) + "o:" + CHR(13) + loException.Message, "SigAtClaBO.IncluirLinhaSubClasse")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* ExcluirLinhaSubClasse - Remove a linha corrente de
	* cursor_4c_SubClasses (equivalente ao botao "Delete" do Gradei).
	* PUBLIC - chamado pelo Form (cmd_4c_ExcluirSub).
	*====================================================================
	PROCEDURE ExcluirLinhaSubClasse()
		LOCAL loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF USED("cursor_4c_SubClasses") AND RECCOUNT("cursor_4c_SubClasses") > 0 AND !EOF("cursor_4c_SubClasses")
				SELECT cursor_4c_SubClasses
				DELETE
				loc_lSucesso = .T.
			ENDIF
		CATCH TO loException
			MostrarErro("Erro ao excluir sub-classifica" + CHR(231) + CHR(227) + "o:" + CHR(13) + loException.Message, "SigAtClaBO.ExcluirLinhaSubClasse")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* SalvarSubClasses - Grava cursor_4c_SubClasses em SigCdScl.
	* PILAR 3 (arquitetura sem buffering/TABLEUPDATE - padrao do projeto,
	* ver PrmBO.SalvarItens): apaga TODAS as linhas do cabecalho e
	* reinsere as linhas validas (csubclas nao vazio) do cursor local -
	* mesma logica do legado (SCAN...IF IsEmpty(csubclas) DELETE). Os
	* campos replicados do cabecalho (descs/utilizas/prazos/nchkblos/
	* autos) usam as properties atuais do BO (FormParaBO ja rodou antes).
	* PUBLIC - chamado pelo Form em BtnSalvarClick, APOS o Salvar() do
	* cabecalho.
	*====================================================================
	PROCEDURE SalvarSubClasses(par_cCodigos)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		IF !USED("cursor_4c_SubClasses")
			RETURN .F.
		ENDIF

		TRY
			TEXT TO loc_cSQL TEXTMERGE NOSHOW
				DELETE FROM SigCdScl WHERE codigos = <<EscaparSQL(par_cCodigos)>>
			ENDTEXT
			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado < 0
				MostrarErro("Erro ao salvar sub-classifica" + CHR(231) + CHR(245) + "es:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ELSE
				loc_lSucesso = .T.

				SELECT cursor_4c_SubClasses
				SCAN FOR !DELETED() AND !EMPTY(ALLTRIM(csubclas))
					TEXT TO loc_cSQL TEXTMERGE NOSHOW
						INSERT INTO SigCdScl (codigos, descs, utilizas, csubclas, prazos,
							dtins, usuains, dtalts, usuaalts, cidchaves, texto,
							nchkabes, nchkfols, nchkpars, nchkdess, nchkblos, nchkages,
							nchkprios, autos, autos1)
						VALUES (
							<<EscaparSQL(par_cCodigos)>>,
							<<EscaparSQL(THIS.this_cDescs)>>,
							<<EscaparSQL(THIS.this_cUtilizas)>>,
							<<EscaparSQL(cursor_4c_SubClasses.csubclas)>>,
							<<FormatarNumeroSQL(THIS.this_nPrazos, 0)>>,
							GETDATE(),
							<<EscaparSQL(gc_4c_UsuarioLogado)>>,
							GETDATE(),
							<<EscaparSQL(gc_4c_UsuarioLogado)>>,
							<<EscaparSQL(fUniqueIds())>>,
							<<EscaparSQL(cursor_4c_SubClasses.texto)>>,
							<<FormatarNumeroSQL(cursor_4c_SubClasses.nchkabes, 0)>>,
							<<FormatarNumeroSQL(cursor_4c_SubClasses.nchkfols, 0)>>,
							<<FormatarNumeroSQL(cursor_4c_SubClasses.nchkpars, 0)>>,
							<<FormatarNumeroSQL(cursor_4c_SubClasses.nchkdess, 0)>>,
							<<FormatarNumeroSQL(THIS.this_nChkBlos, 0)>>,
							<<FormatarNumeroSQL(cursor_4c_SubClasses.nchkages, 0)>>,
							<<FormatarNumeroSQL(cursor_4c_SubClasses.nchkprios, 0)>>,
							<<FormatarNumeroSQL(THIS.this_nAutos, 0)>>,
							<<FormatarNumeroSQL(cursor_4c_SubClasses.autos1, 0)>>
						)
					ENDTEXT

					loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

					IF loc_nResultado < 0
						loc_lSucesso = .F.
						MostrarErro("Erro ao salvar sub-classifica" + CHR(231) + CHR(227) + "o " + ALLTRIM(cursor_4c_SubClasses.csubclas) + ":" + CHR(13) + CapturarErroSQL(), "Erro SQL")
						EXIT
					ENDIF
				ENDSCAN
			ENDIF
		CATCH TO loException
			loc_lSucesso = .F.
			MostrarErro("Erro ao salvar sub-classifica" + CHR(231) + CHR(245) + "es:" + CHR(13) + loException.Message, "SigAtClaBO.SalvarSubClasses")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* BuscarDeptos - Popula cursor_4c_Deptos com TODAS as linhas de
	* departamento (SigCdSDp + descricao de SigCdDpt) do cabecalho
	* "codigos" (equivalente ao crSigCdSDp do legado, que carrega tudo e
	* filtra localmente por sub-classificacao - AfterRowColChange). PUBLIC
	* - chamado pelo Form ao entrar em Alterar/Visualizar.
	*====================================================================
	PROCEDURE BuscarDeptos(par_cCodigos)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF USED("cursor_4c_Deptos")
				USE IN cursor_4c_Deptos
			ENDIF

			TEXT TO loc_cSQL TEXTMERGE NOSHOW
				SELECT a.cidchaves, a.codigos, a.csubclas, a.coddep,
					ISNULL(b.descricaos, '') AS descricaos
				FROM SigCdSDp a
				LEFT JOIN SigCdDpt b ON b.codigos = a.coddep
				WHERE a.codigos = <<EscaparSQL(par_cCodigos)>>
				ORDER BY a.csubclas, descricaos
			ENDTEXT

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Deptos")

			IF loc_nResultado >= 0
				loc_lSucesso = .T.
			ELSE
				MostrarErro("Erro ao buscar departamentos:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loException
			MostrarErro("Erro ao buscar departamentos:" + CHR(13) + loException.Message, "SigAtClaBO.BuscarDeptos")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* IncluirLinhaDepto - Acrescenta uma linha vazia em cursor_4c_Deptos
	* vinculada a sub-classificacao corrente (equivalente ao botao
	* "Command1" do Grid1 no legado - Insert into crSigCdSdp com CodDep
	* vazio, preenchido depois pelo lookup da celula). PUBLIC - chamado
	* pelo Form (cmd_4c_IncluirDepto).
	*====================================================================
	PROCEDURE IncluirLinhaDepto(par_cCodigos, par_cSubClas)
		LOCAL loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF USED("cursor_4c_Deptos")
				SELECT cursor_4c_Deptos
				APPEND BLANK
				REPLACE codigos    WITH par_cCodigos, ;
						csubclas   WITH par_cSubClas, ;
						cidchaves  WITH fUniqueIds(), ;
						coddep     WITH "", ;
						descricaos WITH ""
				loc_lSucesso = .T.
			ENDIF
		CATCH TO loException
			MostrarErro("Erro ao incluir departamento:" + CHR(13) + loException.Message, "SigAtClaBO.IncluirLinhaDepto")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* ExcluirLinhaDepto - Remove a linha corrente de cursor_4c_Deptos
	* (equivalente ao botao "Command2" do Grid1 no legado). PUBLIC -
	* chamado pelo Form (cmd_4c_ExcluirDepto).
	*====================================================================
	PROCEDURE ExcluirLinhaDepto()
		LOCAL loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF USED("cursor_4c_Deptos") AND RECCOUNT("cursor_4c_Deptos") > 0 AND !EOF("cursor_4c_Deptos")
				SELECT cursor_4c_Deptos
				DELETE
				loc_lSucesso = .T.
			ENDIF
		CATCH TO loException
			MostrarErro("Erro ao excluir departamento:" + CHR(13) + loException.Message, "SigAtClaBO.ExcluirLinhaDepto")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* SalvarDeptos - Grava cursor_4c_Deptos em SigCdSDp (mesma estrategia
	* de SalvarSubClasses: apaga todas as linhas do cabecalho e reinsere
	* as linhas validas - coddep nao vazio - do cursor local). PUBLIC -
	* chamado pelo Form em BtnSalvarClick, APOS SalvarSubClasses().
	*====================================================================
	PROCEDURE SalvarDeptos(par_cCodigos)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .T.

		IF !USED("cursor_4c_Deptos")
			RETURN .T.
		ENDIF

		TRY
			TEXT TO loc_cSQL TEXTMERGE NOSHOW
				DELETE FROM SigCdSDp WHERE codigos = <<EscaparSQL(par_cCodigos)>>
			ENDTEXT
			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado < 0
				loc_lSucesso = .F.
				MostrarErro("Erro ao salvar departamentos:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ELSE
				SELECT cursor_4c_Deptos
				SCAN FOR !DELETED() AND !EMPTY(ALLTRIM(coddep))
					TEXT TO loc_cSQL TEXTMERGE NOSHOW
						INSERT INTO SigCdSDp (cidchaves, coddep, codigos, csubclas)
						VALUES (
							<<EscaparSQL(fUniqueIds())>>,
							<<EscaparSQL(cursor_4c_Deptos.coddep)>>,
							<<EscaparSQL(par_cCodigos)>>,
							<<EscaparSQL(cursor_4c_Deptos.csubclas)>>
						)
					ENDTEXT

					loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

					IF loc_nResultado < 0
						loc_lSucesso = .F.
						MostrarErro("Erro ao salvar departamento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
						EXIT
					ENDIF
				ENDSCAN
			ENDIF
		CATCH TO loException
			loc_lSucesso = .F.
			MostrarErro("Erro ao salvar departamentos:" + CHR(13) + loException.Message, "SigAtClaBO.SalvarDeptos")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Atualizar - Atualiza o cabecalho na tabela SigCdSCl
	*
	* O cabecalho (descs, utilizas, prazos, nchkblos, autos) eh replicado
	* em TODAS as linhas de sub-classificacao do mesmo "codigos" (ver
	* cabecalho do arquivo) - por isso o UPDATE atualiza por codigos,
	* nao por cidchaves, propagando a alteracao para todas as linhas.
	* PUBLIC (sem PROTECTED) - chamado pela BusinessBase.Salvar()
	*====================================================================
	PROCEDURE Atualizar()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			TEXT TO loc_cSQL TEXTMERGE NOSHOW
				UPDATE SigCdSCl
				SET descs    = <<EscaparSQL(THIS.this_cDescs)>>,
					utilizas = <<EscaparSQL(THIS.this_cUtilizas)>>,
					prazos   = <<FormatarNumeroSQL(THIS.this_nPrazos, 0)>>,
					nchkblos = <<FormatarNumeroSQL(THIS.this_nChkBlos, 0)>>,
					autos    = <<FormatarNumeroSQL(THIS.this_nAutos, 0)>>,
					dtalts   = GETDATE(),
					usuaalts = <<EscaparSQL(gc_4c_UsuarioLogado)>>
				WHERE codigos = <<EscaparSQL(THIS.this_cCodigos)>>
			ENDTEXT

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("UPDATE")
				loc_lSucesso = .T.
			ELSE
				MostrarErro("Erro ao atualizar classifica" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF

		CATCH TO loException
			MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigAtClaBO.Atualizar")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CriarCursoresVaziosDetalhe - Cria cursor_4c_SubClasses e
	* cursor_4c_Deptos VAZIOS, com a mesma estrutura de BuscarSubClasses/
	* BuscarDeptos (equivalente ao Gradei/Grid1 sem RecordSource ate o
	* usuario clicar "Inserir" - ver cabecalho do arquivo: num cabecalho
	* NOVO a 1a sub-classificacao so nasce quando o usuario clica
	* cmd_4c_IncluirSub). PUBLIC - chamado pelo Form em LimparCampos().
	*====================================================================
	PROCEDURE CriarCursoresVaziosDetalhe()
		TRY
			IF USED("cursor_4c_SubClasses")
				USE IN cursor_4c_SubClasses
			ENDIF
			SET NULL ON
			CREATE CURSOR cursor_4c_SubClasses (cidchaves C(20), codigos C(20), ;
				csubclas C(50), nchkdess N(1,0), autos1 N(1,0), nchkfols N(1,0), ;
				nchkabes N(1,0), nchkpars N(1,0), nchkprios N(1,0), nchkages N(1,0), ;
				texto M)
			SET NULL OFF

			IF USED("cursor_4c_Deptos")
				USE IN cursor_4c_Deptos
			ENDIF
			SET NULL ON
			CREATE CURSOR cursor_4c_Deptos (cidchaves C(20), codigos C(20), ;
				csubclas C(50), coddep C(10), descricaos C(40))
			SET NULL OFF
		CATCH TO loException
			MostrarErro("Erro ao criar cursores de detalhe:" + CHR(13) + loException.Message, "SigAtClaBO.CriarCursoresVaziosDetalhe")
		ENDTRY
	ENDPROC


	*====================================================================
	* ContarPorCodigo - Quantas linhas de SigCdScl existem com este
	* "codigos". Serve a validacao de codigo DUPLICADO do legado
	* (get_codigo.Valid e Grupo_Salva.Salva.Click fazem
	* "Count To lnNreg1 For crClas.codigos == upper(get_codigo.Value)"
	* sobre o crClas, que eh o DISTINCT de SigCdScl por codigos - logo
	* "ja existe" equivale a ter QUALQUER linha com este codigo).
	* Somente LEITURA. Devolve -1 quando a consulta falha, para o
	* chamador distinguir "nao achei" de "nao consegui olhar".
	* PUBLIC - chamado pelo Form.
	*====================================================================
	PROCEDURE ContarPorCodigo(par_cCodigo)
		LOCAL loc_cSQL, loc_nResultado, loc_nQtde
		loc_nQtde = -1

		TRY
			IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
				*-- Sem conexao (harness/validacao de UI): nada a conferir
				loc_nQtde = 0
			ELSE
				IF USED("cursor_4c_ContaCla")
					USE IN cursor_4c_ContaCla
				ENDIF

				TEXT TO loc_cSQL TEXTMERGE NOSHOW
					SELECT COUNT(*) AS qtde FROM SigCdScl
					WHERE codigos = <<EscaparSQL(par_cCodigo)>>
				ENDTEXT

				loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ContaCla")

				IF loc_nResultado >= 0 AND USED("cursor_4c_ContaCla") AND RECCOUNT("cursor_4c_ContaCla") > 0
					SELECT cursor_4c_ContaCla
					loc_nQtde = TratarNulo(cursor_4c_ContaCla.qtde, 0)
				ELSE
					MostrarErro("Erro ao conferir c" + CHR(243) + "digo j" + CHR(225) + " cadastrado:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
				ENDIF

				IF USED("cursor_4c_ContaCla")
					USE IN cursor_4c_ContaCla
				ENDIF
			ENDIF
		CATCH TO loException
			MostrarErro("Erro ao conferir c" + CHR(243) + "digo:" + CHR(13) + loException.Message, "SigAtClaBO.ContarPorCodigo")
			loc_nQtde = -1
		ENDTRY

		RETURN loc_nQtde
	ENDPROC

	*====================================================================
	* ContarOutrosAutomaticos - Quantas OUTRAS classificacoes ja estao
	* marcadas como automaticas. Transcrito do legado (Grupo_Salva.Salva.
	* Click): [Select * from SigCdSCl Where autos = 1 And codigos <> '..']
	* seguido de "If Reccount(..)>0 And optAuto.Value = 1" -> recusa.
	* Somente LEITURA. Devolve -1 quando a consulta falha.
	* PUBLIC - chamado pelo Form.
	*====================================================================
	PROCEDURE ContarOutrosAutomaticos(par_cCodigo)
		LOCAL loc_cSQL, loc_nResultado, loc_nQtde
		loc_nQtde = -1

		TRY
			IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
				loc_nQtde = 0
			ELSE
				IF USED("cursor_4c_ContaAuto")
					USE IN cursor_4c_ContaAuto
				ENDIF

				TEXT TO loc_cSQL TEXTMERGE NOSHOW
					SELECT COUNT(*) AS qtde FROM SigCdScl
					WHERE autos = 1 AND codigos <> <<EscaparSQL(par_cCodigo)>>
				ENDTEXT

				loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ContaAuto")

				IF loc_nResultado >= 0 AND USED("cursor_4c_ContaAuto") AND RECCOUNT("cursor_4c_ContaAuto") > 0
					SELECT cursor_4c_ContaAuto
					loc_nQtde = TratarNulo(cursor_4c_ContaAuto.qtde, 0)
				ELSE
					MostrarErro("Favor Reinicializar o Processo!!!" + CHR(13) + CapturarErroSQL(), "Falha na Conex" + CHR(227) + "o")
				ENDIF

				IF USED("cursor_4c_ContaAuto")
					USE IN cursor_4c_ContaAuto
				ENDIF
			ENDIF
		CATCH TO loException
			MostrarErro("Erro ao conferir c" + CHR(243) + "digo autom" + CHR(225) + "tico:" + CHR(13) + loException.Message, "SigAtClaBO.ContarOutrosAutomaticos")
			loc_nQtde = -1
		ENDTRY

		RETURN loc_nQtde
	ENDPROC

ENDDEFINE

