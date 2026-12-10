# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (3)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CEMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VALOR, EMPTIPOSER
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'RAZAS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VALOR, EMPTIPOSER
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DOPES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VALOR, EMPTIPOSER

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
  ControlSource = "crSigCdSrp.Tipos"
  ControlSource = "crSigCdSrp.Series"
  ControlSource = ""
  ControlSource = "crSigCdSrp.Descs"
  ControlSource = "crSigCdSrp.Emps"
  ControlSource = ""
  ControlSource = "crSigCdSrp.OperRets"
  ControlSource = "crSigCdSrp.OperEnts"
			lcQuery = [Select * from SigCdSrp]
		lcQuery = [Update SigSySeq Set Conteudo=]+Str(ThisForm.Pagina.Dados.getProXRPS.Value - 1)+;
		lcQuery = [INSERT INTO SigSySeq (Valor, Conteudo, DIGCHECKS) VALUES ('] + lcChave +[', ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, '') < 1)

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigIdIsr.prg) - TRECHOS RELEVANTES PARA PASS SQL (1821 linhas total):

*-- Linhas 364 a 382:
364:             .HighlightBackColor = RGB(255, 255, 255)
365:             .HighlightForeColor = RGB(15, 41, 104)
366:             .HighlightStyle     = 2
367:             .DeleteMark         = .F.
368:             .RecordMark         = .F.
369:             .RowHeight          = 16
370:             .ScrollBars         = 2
371:             .GridLines          = 3
372:             .Visible            = .T.
373:         ENDWITH
374:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
375: 
376:         THIS.TornarControlesVisiveis(loc_oPagina)
377:     ENDPROC
378: 
379:     *===========================================================================
380:     * ConfigurarPaginaDados - Estrutura base de Page2 (Dados)
381:     * Fase 3: apenas cabecalho + container de botoes de acao (vazio)
382:     * Fase 5-6: TextBoxes/Labels dos campos (Emps, Tipos, Series, Descs,

*-- Linhas 683 a 701:
683: 
684:         *----------------------------------------------------------------------
685:         * CAMPO 7: Descricao da Empresa (getDEmps) - Top=174, Left=347, Width=290
686:         *   ControlSource="" no legado - nao persiste em SigCdSrp, eh auxiliar de
687:         *   UI (Razas de SigCdEmp). When legado: Empty(getEmps.Value) - so
688:         *   editavel quando o codigo esta vazio (entrada alternativa pela
689:         *   descricao) - replicado via AtualizarEstadoDEmps/ReadOnly.
690:         *----------------------------------------------------------------------
691:         loc_oPagina.AddObject("txt_4c_DEmps", "TextBox")
692:         WITH loc_oPagina.txt_4c_DEmps
693:             .Value         = ""
694:             .Top           = 174
695:             .Left          = 347
696:             .Width         = 290
697:             .Height        = 23
698:             .FontName      = "Tahoma"
699:             .FontSize      = 8
700:             .BackColor     = RGB(255, 255, 255)
701:             .ForeColor     = RGB(0, 0, 0)

*-- Linhas 853 a 872:
853:     ENDPROC
854: 
855:     *===========================================================================
856:     * ConexaoAtiva - .T. quando gnConnHandle serve para SQLEXEC.
857:     * SQLEXEC com handle INVALIDO nao devolve -1: dispara EXCECAO. Como os
858:     * Validar* abaixo sao handlers de LostFocus (BINDEVENT), a excecao escapa
859:     * do handler e o usuario ve um Program Error cru so por mudar de campo -
860:     * ou a tela fecha, se o Show() estiver dentro de um TRY (regra #29).
861:     * Sem conexao nao se valida nada: o digitado FICA como esta (regra #50).
862:     *===========================================================================
863:     PROTECTED PROCEDURE ConexaoAtiva()
864:         RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
865:     ENDPROC
866: 
867:     *===========================================================================
868:     * LOOKUP - EMPRESA pelo codigo (SigCdEmp.Cemps)
869:     * Equivalente a getEmps.Valid: fAcessoEmpresa(Usuar,'C',...) do legado
870:     * fAcessoEmpresa NAO foi portada (feedback_facessoempresa_nao_portada) -
871:     * substituido por SQL exato + FormBuscaAuxiliar sobre SigCdEmp.
872:     *===========================================================================

*-- Linhas 920 a 941:
920:             loc_oPg.txt_4c_DEmps.Value = ""
921:             THIS.AtualizarEstadoDEmps()
922:         ELSE
923:             loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cValor)
924:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpVal")
925:             IF loc_nResultado > 0 AND USED("cursor_4c_EmpVal")
926:                 SELECT cursor_4c_EmpVal
927:                 IF !EOF()
928:                     loc_oPg.txt_4c_DEmps.Value = ALLTRIM(Razas)
929:                 ELSE
930:                     loc_oPg.txt_4c_DEmps.Value = ""
931:                     THIS.AbrirBuscaEmpresa()
932:                 ENDIF
933:             ELSE
934:                 loc_oPg.txt_4c_DEmps.Value = ""
935:                 THIS.AbrirBuscaEmpresa()
936:             ENDIF
937:             IF USED("cursor_4c_EmpVal")
938:                 USE IN cursor_4c_EmpVal
939:             ENDIF
940:             THIS.AtualizarEstadoDEmps()
941:         ENDIF

*-- Linhas 997 a 1018:
997:             loc_oPg.txt_4c_Emps.Value = ""
998:             THIS.AtualizarEstadoDEmps()
999:         ELSE
1000:             loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp WHERE Razas LIKE " + EscaparSQL(loc_cValor + "%")
1001:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpDescVal")
1002:             IF loc_nResultado > 0 AND USED("cursor_4c_EmpDescVal")
1003:                 SELECT cursor_4c_EmpDescVal
1004:                 IF !EOF()
1005:                     loc_oPg.txt_4c_Emps.Value  = ALLTRIM(Cemps)
1006:                     loc_oPg.txt_4c_DEmps.Value = ALLTRIM(Razas)
1007:                 ELSE
1008:                     THIS.AbrirBuscaDesEmpresa()
1009:                 ENDIF
1010:             ELSE
1011:                 THIS.AbrirBuscaDesEmpresa()
1012:             ENDIF
1013:             IF USED("cursor_4c_EmpDescVal")
1014:                 USE IN cursor_4c_EmpDescVal
1015:             ENDIF
1016:             THIS.AtualizarEstadoDEmps()
1017:         ENDIF
1018: 

*-- Linhas 1066 a 1087:
1066:         IF EMPTY(loc_cValor) OR !THIS.ConexaoAtiva()
1067:             RETURN
1068:         ENDIF
1069:         loc_cSQL = "SELECT Dopes FROM SigCdOpe WHERE Dopes = " + EscaparSQL(loc_cValor)
1070:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpeRVal")
1071:         IF loc_nResultado > 0 AND USED("cursor_4c_OpeRVal")
1072:             SELECT cursor_4c_OpeRVal
1073:             IF EOF()
1074:                 loc_oPg.txt_4c_OperRets.Value = ""
1075:                 THIS.AbrirBuscaOperRets()
1076:             ENDIF
1077:         ELSE
1078:             loc_oPg.txt_4c_OperRets.Value = ""
1079:             THIS.AbrirBuscaOperRets()
1080:         ENDIF
1081:         IF USED("cursor_4c_OpeRVal")
1082:             USE IN cursor_4c_OpeRVal
1083:         ENDIF
1084: 
1085:         THIS.this_cUltimoValidarOperRetsValidado = loc_cValor
1086:     ENDPROC
1087: 

*-- Linhas 1131 a 1152:
1131:         IF EMPTY(loc_cValor) OR !THIS.ConexaoAtiva()
1132:             RETURN
1133:         ENDIF
1134:         loc_cSQL = "SELECT Dopes FROM SigCdOpe WHERE Dopes = " + EscaparSQL(loc_cValor)
1135:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpeEVal")
1136:         IF loc_nResultado > 0 AND USED("cursor_4c_OpeEVal")
1137:             SELECT cursor_4c_OpeEVal
1138:             IF EOF()
1139:                 loc_oPg.txt_4c_OperEnts.Value = ""
1140:                 THIS.AbrirBuscaOperEnts()
1141:             ENDIF
1142:         ELSE
1143:             loc_oPg.txt_4c_OperEnts.Value = ""
1144:             THIS.AbrirBuscaOperEnts()
1145:         ENDIF
1146:         IF USED("cursor_4c_OpeEVal")
1147:             USE IN cursor_4c_OpeEVal
1148:         ENDIF
1149: 
1150:         THIS.this_cUltimoValidarOperEntsValidado = loc_cValor
1151:     ENDPROC
1152: 

*-- Linhas 1179 a 1197:
1179:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
1180:                 MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
1181:             ELSE
1182:                 SELECT cursor_4c_Dados
1183:                 loc_cChave = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
1184:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1185:                     THIS.this_cModoAtual = "VISUALIZAR"
1186:                     THIS.BOParaForm()
1187:                     THIS.HabilitarCampos(.F.)
1188:                     THIS.AlternarPagina(2)
1189:                 ENDIF
1190:             ENDIF
1191:         CATCH TO loException
1192:             MsgErro(loException.Message, "FormSigIdIsr.BtnVisualizarClick")
1193:         ENDTRY
1194:     ENDPROC
1195: 
1196:     *===========================================================================
1197:     * BtnAlterarClick - Carrega serie selecionada para edicao

*-- Linhas 1203 a 1251:
1203:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
1204:                 MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
1205:             ELSE
1206:                 SELECT cursor_4c_Dados
1207:                 loc_cChave = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
1208:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1209:                     THIS.this_oBusinessObject.EditarRegistro()
1210:                     THIS.this_cModoAtual = "ALTERAR"
1211:                     THIS.BOParaForm()
1212:                     THIS.HabilitarCampos(.T.)
1213:                     THIS.AlternarPagina(2)
1214:                     *-- Legado: Case pcEscolha=="ALTERAR" -> getDescs.SetFocus
1215:                     THIS.pgf_4c_Paginas.Page2.txt_4c_Descricao.SetFocus
1216:                 ENDIF
1217:             ENDIF
1218:         CATCH TO loException
1219:             MsgErro(loException.Message, "FormSigIdIsr.BtnAlterarClick")
1220:         ENDTRY
1221:     ENDPROC
1222: 
1223:     *===========================================================================
1224:     * BtnExcluirClick - Confirma e exclui a serie de RPS selecionada
1225:     * Legado: pcEscolha = 'EXCLUIR' (DELETE efetivo no grupo_salva.salva.Click
1226:     * via DoDefault() - aqui o exclusao eh direta, com confirmacao modal)
1227:     * Regra #20 CLAUDE.md: Excluir() ja reporta falha via ExibirFalha;
1228:     * o ELSE aqui so cobre o caso de falha AINDA NAO exibida.
1229:     *===========================================================================
1230:     PROCEDURE BtnExcluirClick()
1231:         LOCAL loc_cChave, loc_cDescricao
1232:         TRY
1233:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
1234:                 MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
1235:             ELSE
1236:                 SELECT cursor_4c_Dados
1237:                 loc_cChave     = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
1238:                 loc_cDescricao = ALLTRIM(cursor_4c_Dados.Descs)
1239: 
1240:                 IF MsgConfirma("Confirma exclus" + CHR(227) + "o da s" + CHR(233) + "rie de RPS" + CHR(13) + ;
1241:                         loc_cDescricao + "?", "Confirmar Exclus" + CHR(227) + "o")
1242:                     IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1243:                         IF THIS.this_oBusinessObject.Excluir()
1244:                             MsgInfo("S" + CHR(233) + "rie de RPS exclu" + CHR(237) + "da com sucesso!", "Sucesso")
1245:                             THIS.CarregarLista()
1246:                         ELSE
1247:                             IF !THIS.this_oBusinessObject.this_lErroExibido
1248:                                 MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel excluir o registro.", "Confirmar")
1249:                             ENDIF
1250:                         ENDIF
1251:                     ENDIF

*-- Linhas 1386 a 1404:
1386:             loc_nRegistro = 0
1387: 
1388:             IF USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
1389:                 SELECT cursor_4c_Dados
1390:                 GO TOP
1391: 
1392:                 SCAN
1393:                     loc_lCasa = .T.
1394: 
1395:                     IF !EMPTY(loc_cEmps) AND ;
1396:                             UPPER(ALLTRIM(cursor_4c_Dados.emps)) != loc_cEmps
1397:                         loc_lCasa = .F.
1398:                     ENDIF
1399: 
1400:                     IF loc_lCasa AND !EMPTY(loc_cTipos) AND ;
1401:                             UPPER(ALLTRIM(cursor_4c_Dados.tipos)) != loc_cTipos
1402:                         loc_lCasa = .F.
1403:                     ENDIF
1404: 

*-- Linhas 1509 a 1531:
1509: 
1510:     *===========================================================================
1511:     * FormParaBO - Transfere os campos da Page2 para as propriedades do BO
1512:     * getDEmps (descricao da empresa) NAO entra: ControlSource vazio no
1513:     * legado, eh auxiliar de UI (Razas de SigCdEmp), nao coluna de SigCdSrp.
1514:     * this_cEmpTipoSer tambem NAO eh tocado aqui - em INCLUIR quem monta eh
1515:     * Inserir() (chave posicional) e em ALTERAR ele vem do registro carregado
1516:     * e eh o WHERE do UPDATE.
1517:     *===========================================================================
1518:     PROTECTED PROCEDURE FormParaBO()
1519:         LOCAL loc_oPg2, loc_oBO
1520: 
1521:         TRY
1522:             loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1523:             loc_oBO  = THIS.this_oBusinessObject
1524: 
1525:             loc_oBO.this_cEmps     = ALLTRIM(loc_oPg2.txt_4c_Emps.Value)
1526:             loc_oBO.this_cTipos    = ALLTRIM(loc_oPg2.txt_4c_Tipos.Value)
1527:             loc_oBO.this_cSeries   = ALLTRIM(loc_oPg2.txt_4c_Series.Value)
1528:             loc_oBO.this_cDescs    = ALLTRIM(loc_oPg2.txt_4c_Descricao.Value)
1529:             loc_oBO.this_cOperRets = ALLTRIM(loc_oPg2.txt_4c_OperRets.Value)
1530:             loc_oBO.this_cOperEnts = ALLTRIM(loc_oPg2.txt_4c_OperEnts.Value)
1531: 

*-- Linhas 1592 a 1614:
1592: 
1593:             loc_oPg2.txt_4c_DEmps.Value = ""
1594:             IF !EMPTY(ALLTRIM(THIS.this_oBusinessObject.this_cEmps))
1595:                 loc_cSQL = "SELECT Razas FROM SigCdEmp WHERE Cemps = " + ;
1596:                     EscaparSQL(ALLTRIM(THIS.this_oBusinessObject.this_cEmps))
1597:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpBOF")
1598:                 IF loc_nResultado > 0 AND USED("cursor_4c_EmpBOF")
1599:                     SELECT cursor_4c_EmpBOF
1600:                     IF !EOF()
1601:                         loc_oPg2.txt_4c_DEmps.Value = ALLTRIM(Razas)
1602:                     ENDIF
1603:                 ENDIF
1604:                 IF USED("cursor_4c_EmpBOF")
1605:                     USE IN cursor_4c_EmpBOF
1606:                 ENDIF
1607:             ENDIF
1608: 
1609:             THIS.AtualizarEstadoDEmps()
1610:         CATCH TO loException
1611:             MsgErro(loException.Message, "FormSigIdIsr.BOParaForm")
1612:         ENDTRY
1613:     ENDPROC
1614: 

*-- Linhas 1671 a 1712:
1671: 
1672:     *===========================================================================
1673:     * CarregarLista - Carrega dados no grid da Page1
1674:     * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
1675:     * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
1676:     *===========================================================================
1677:     PROCEDURE CarregarLista()
1678:         LOCAL loc_lResultado, loc_oGrid
1679:         loc_lResultado = .F.
1680: 
1681:         TRY
1682:             IF !THIS.this_oBusinessObject.Buscar("")
1683:                 loc_lResultado = .F.
1684:             ELSE
1685:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1686: 
1687:                 *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH per Problema 36)
1688:                 loc_oGrid.ColumnCount = 6
1689:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1690: 
1691:                 *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
1692:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.Emps"
1693:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.Tipos"
1694:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.Series"
1695:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.Descs"
1696:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.OperRets"
1697:                 loc_oGrid.Column6.ControlSource = "cursor_4c_Dados.OperEnts"
1698: 
1699:                 *-- Fonte do Grid ANTES das larguras: medido no VFP9 (2026-12-09)
1700:                 *-- que Grid.FontSize = N RESETA toda Column.Width para 45 - com o
1701:                 *-- FormatarGridLista no FIM, as 6 larguras do pColuna legado eram
1702:                 *-- descartadas em silencio e a grade saia toda com 45px.
1703:                 *-- Column.Width vai por ULTIMO (CLAUDE.md regra #35c).
1704:                 THIS.FormatarGridLista(loc_oGrid)
1705: 
1706:                 loc_oGrid.Column1.Width = 31
1707:                 loc_oGrid.Column2.Width = 45
1708:                 loc_oGrid.Column3.Width = 45
1709:                 loc_oGrid.Column4.Width = 220
1710:                 loc_oGrid.Column5.Width = 150
1711:                 loc_oGrid.Column6.Width = 150
1712: 


### BO (C:\4c\projeto\app\classes\SigIdIsrBO.prg):
*====================================================================
* SigIdIsrBO.prg
*
* Business Object para Cadastro de Series de RPS
* Tabela: SigCdSrp
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigIdIsrBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigCdSrp)
    this_cEmps       = ""    && emps char(3) - parte da PK (empresa)
    this_cTipos      = ""    && tipos char(5) - parte da PK
    this_cSeries     = ""    && series char(5) - parte da PK
    this_cEmpTipoSer = ""    && emptiposer char(13) - PK (Emps+Tipos+Series, posicional)
    this_cDescs      = ""    && descs char(40)
    this_cOperRets   = ""    && operrets char(20)
    this_cOperEnts   = ""    && operents char(20)
    this_nProxRps    = 0     && Nao persistido em SigCdSrp - sequencial lido/gravado em SigSySeq (Valor = Emps + "RPS" + Series)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSrp"
            THIS.this_cCampoChave = "emptiposer"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigIdIsrBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cEmpTipoSer)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cEmps       = TratarNulo(emps,       "C")
                THIS.this_cTipos      = TratarNulo(tipos,      "C")
                THIS.this_cSeries     = TratarNulo(series,     "C")
                THIS.this_cEmpTipoSer = TratarNulo(emptiposer, "C")
                THIS.this_cDescs      = TratarNulo(descs,      "C")
                THIS.this_cOperRets   = TratarNulo(operrets,   "C")
                THIS.this_cOperEnts   = TratarNulo(operents,   "C")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigIdIsrBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega serie de RPS pela chave posicional
    * EmpTipoSer (Emps+Tipos+Series). Reseta this_lNovoRegistro = .F.
    * apos carregar (regra Problema 22 - evita violacao de PK no Alterar)
    * e recarrega this_nProxRps via CarregarProximoRps().
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cChave)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT emps, tipos, series, emptiposer, descs," + ;
                       " operrets, operents" + ;
                       " FROM SigCdSrp" + ;
                       " WHERE emptiposer = " + EscaparSQL(PADR(ALLTRIM(par_cChave), 13))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
                loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                THIS.this_lNovoRegistro = .F.
                THIS.CarregarProximoRps()
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar s" + CHR(233) + "rie de RPS:" + CHR(13) + loException.Message, "SigIdIsrBO.CarregarPorCodigo")
        ENDTRY

        IF USED("cursor_4c_Carrega")
            USE IN cursor_4c_Carrega
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarProximoRps - Le o proximo numero de RPS de SigSySeq
    * (Valor = Emps + 'RPS' + Series, Conteudo). Espelho de leitura de
    * GravarProximoRps. Transcrito de pagina.lista.grupo_op.Click do
    * legado (SIGIDISR.SCX): getProxRps.Value = csAutoriza.Conteudo + 1,
    * ou 1 se a chave nao existir em SigSySeq.
    *====================================================================
    PROCEDURE CarregarProximoRps()
        LOCAL loc_cChave, loc_cSQL, loc_nResultado

        TRY
            loc_cChave = PADR(THIS.this_cEmps, 3) + "RPS" + PADR(THIS.this_cSeries, 5)

            loc_cSQL = "SELECT conteudo FROM SIGSYSEQ WHERE valor = " + EscaparSQL(loc_cChave)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Seq")

            IF loc_nResultado >= 0 AND USED("cursor_4c_Seq") AND RECCOUNT("cursor_4c_Seq") > 0
                SELECT cursor_4c_Seq
                THIS.this_nProxRps = conteudo + 1
            ELSE
                THIS.this_nProxRps = 1
            ENDIF

            IF USED("cursor_4c_Seq")
                USE IN cursor_4c_Seq
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar sequ" + CHR(234) + "ncia de RPS:" + CHR(13) + loException.Message, "SigIdIsrBO.CarregarProximoRps")
        ENDTRY
    ENDPROC

    *====================================================================
    * GravarProximoRps - Grava/atualiza o proximo numero de RPS em
    * SigSySeq (Valor = Emps + 'RPS' + Series, Conteudo = ProxRps - 1).
    * Transcrito de pagina.lista.grupo_op.Click + grupo_salva.salva.Click
    * do legado (SIGIDISR.SCX) - a tabela SigCdSrp NAO guarda o numero
    * do proximo RPS, quem guarda eh SigSySeq.
    *====================================================================
    PROTECTED PROCEDURE GravarProximoRps()
        LOCAL loc_cChave, loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        TRY
            IF (THIS.this_nProxRps - 1) < 0
                THIS.this_nProxRps = 1
            ENDIF

            loc_cChave = PADR(THIS.this_cEmps, 3) + "RPS" + PADR(THIS.this_cSeries, 5)

            loc_cSQL = "SELECT valor FROM SIGSYSEQ WHERE valor = " + EscaparSQL(loc_cChave)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ChkSeq")
            IF loc_nResultado >= 0 AND USED("cursor_4c_ChkSeq")
                loc_lExiste = (RECCOUNT("cursor_4c_ChkSeq") > 0)
                USE IN cursor_4c_ChkSeq
            ENDIF

            IF loc_lExiste
                loc_cSQL = "UPDATE SIGSYSEQ SET conteudo = " + ;
                    FormatarNumeroSQL(THIS.this_nProxRps - 1, 0) + ;
                    " WHERE valor = " + EscaparSQL(loc_cChave)
            ELSE
                loc_cSQL = "INSERT INTO SIGSYSEQ (valor, conteudo, digchecks)" + ;
                    " VALUES (" + EscaparSQL(loc_cChave) + ", " + ;
                    FormatarNumeroSQL(THIS.this_nProxRps - 1, 0) + ", 0)"
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nResultado < 0
                MostrarErro("Erro ao gravar sequ" + CHR(234) + "ncia de RPS:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao gravar sequ" + CHR(234) + "ncia de RPS:" + CHR(13) + loException.Message, "SigIdIsrBO.GravarProximoRps")
        ENDTRY
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigCdSrp
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            *-- Chave posicional: Emps(3) + Tipos(5) + Series(5) = EmpTipoSer(13)
            *-- PADR obrigatorio - ALLTRIM nas partes quebraria o posicionamento
            THIS.this_cEmpTipoSer = THIS.MontarChaveEmpTipoSer()

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigCdSrp (emps, tipos, series, emptiposer, descs, operrets, operents)
                VALUES (
                    <<EscaparSQL(THIS.this_cEmps)>>,
                    <<EscaparSQL(THIS.this_cTipos)>>,
                    <<EscaparSQL(THIS.this_cSeries)>>,
                    <<EscaparSQL(THIS.this_cEmpTipoSer)>>,
                    <<EscaparSQL(THIS.this_cDescs)>>,
                    <<EscaparSQL(THIS.this_cOperRets)>>,
                    <<EscaparSQL(THIS.this_cOperEnts)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.GravarProximoRps()
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir s" + CHR(233) + "rie de RPS:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigIdIsrBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigCdSrp
    * Emps/Tipos/Series/EmpTipoSer formam a PK e nao sao editaveis em
    * modo ALTERAR no legado (getEmps/getTipos/getSeries.When = .F. fora
    * de INSERIR/PROCURAR) - por isso o UPDATE nao os toca.
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigCdSrp
                SET descs    = <<EscaparSQL(THIS.this_cDescs)>>,
                    operrets = <<EscaparSQL(THIS.this_cOperRets)>>,
                    operents = <<EscaparSQL(THIS.this_cOperEnts)>>
                WHERE emptiposer = <<EscaparSQL(THIS.this_cEmpTipoSer)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.GravarProximoRps()
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar s" + CHR(233) + "rie de RPS:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigIdIsrBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC


    *====================================================================
    * MontarChaveEmpTipoSer - Chave POSICIONAL (CLAUDE.md regra #42)
    * Emps char(3) + Tipos char(5) + Series char(5) = EmpTipoSer char(13)
    * Legado: lcChave = crSigCdSrp.Emps+crSigCdSrp.Tipos+crSigCdSrp.Series
    * (os campos do cursor JA chegam com o padding das colunas char) - por
    * isso o PADR eh obrigatorio aqui: ALLTRIM nas partes encurtaria a
    * chave, ela nunca casaria e o SELECT devolveria ZERO linhas em
    * silencio. A soma 3+5+5 = 13 = largura de emptiposer char(13).
    *====================================================================
    PROCEDURE MontarChaveEmpTipoSer()
        RETURN PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cTipos, 5) + ;
            PADR(THIS.this_cSeries, 5)
    ENDPROC

    *====================================================================
    * ExisteChave - Equivalente a poDataMgr.ChkRegister('SigCdSrp',
    * 'EmpTipoSer', lcChave) do legado (grupo_salva.salva.Click):
    * devolve .T. quando a chave JA esta cadastrada.
    * PUBLIC de proposito - o Form chama antes de gravar para reproduzir
    * a mensagem 'Serie ja cadastrada!' com o foco em getSeries (regra #51).
    *====================================================================
    PROCEDURE ExisteChave(par_cChave)
        LOCAL loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        TRY
            IF VARTYPE(par_cChave) = "C" AND !EMPTY(ALLTRIM(par_cChave))
                loc_cSQL = "SELECT emptiposer FROM SigCdSrp WHERE emptiposer = " + ;
                    EscaparSQL(PADR(ALLTRIM(par_cChave), 13))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ChkSrp")
                IF loc_nResultado >= 0 AND USED("cursor_4c_ChkSrp")
                    loc_lExiste = (RECCOUNT("cursor_4c_ChkSrp") > 0)
                ENDIF

                IF USED("cursor_4c_ChkSrp")
                    USE IN cursor_4c_ChkSrp
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao verificar s" + CHR(233) + "rie de RPS:" + CHR(13) + ;
                loException.Message, "SigIdIsrBO.ExisteChave")
        ENDTRY

        RETURN loc_lExiste
    ENDPROC

    *====================================================================
    * Buscar - Carrega a lista de series de RPS em cursor_4c_Dados
    * Legado (Init do SCX): AddCursor sobre [Select * from SigCdSrp],
    * SEM WHERE - a lista abre completa. A ordem das colunas do SELECT
    * segue o pColuna do legado (regra #35b): Emps, Tipos, Series, Descs,
    * OperRets, OperEnts (+ emptiposer, que o Form usa como chave).
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                *-- Sem conexao (harness/ValidandoUI): cursor vazio so para o Grid
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados (emps C(3), tipos C(5), series C(5), ;
                        descs C(40), operrets C(20), operents C(20), emptiposer C(13))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                loc_cSQL = "SELECT emps, tipos, series, descs, operrets, operents," + ;
                    " emptiposer" + ;
                    " FROM SigCdSrp"

                IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
                    loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
                ENDIF

                loc_cSQL = loc_cSQL + " ORDER BY emps, tipos, series"

                *-- Fecha o alias antes do SQLEXEC. O Grid reconfigura
                *-- ColumnCount/RecordSource/ControlSource/Width/Headers logo
                *-- depois, em CarregarLista (Problema 34/48). Sem TABLEREVERT:
                *-- o cursor nasce com Buffering = 1 e TABLEREVERT ali estoura
                *-- erro 1586 (CLAUDE.md regra #52).
                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Erro ao buscar s" + CHR(233) + "ries de RPS:" + ;
                        CHR(13) + CapturarErroSQL()
                    MostrarErro(THIS.this_cMensagemErro, "Erro SQL")
                    THIS.this_lErroExibido = .T.
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar s" + CHR(233) + "ries de RPS:" + CHR(13) + ;
                loException.Message, "SigIdIsrBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ValidarDados - Transcricao das validacoes de
    * pagina.dados.grupo_salva.salva.Click do legado (SIGIDISR.SCX), que
    * so valem em INSERIR/ALTERAR. Preenche this_cMensagemErro; quem
    * EXIBE eh o ExibirFalha do BusinessBase (CLAUDE.md regra #20).
    * O Form repete estas mesmas checagens em ValidarPreAcao() porque o
    * legado tambem posiciona o FOCO no campo recusado - o que so a UI
    * sabe fazer. As duas listas tem de andar juntas.
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cChave
        loc_lValido = .F.

        DO CASE
        CASE EMPTY(ALLTRIM(THIS.this_cEmps))
            THIS.this_cMensagemErro = "A empresa precisa ser informada..."

        CASE EMPTY(ALLTRIM(THIS.this_cTipos))
            THIS.this_cMensagemErro = "O tipo da RPS precisa ser informado..."

        CASE EMPTY(ALLTRIM(THIS.this_cSeries))
            *-- Texto transcrito do legado, inclusive o "percisa" (PILAR 1)
            THIS.this_cMensagemErro = "A s" + CHR(233) + "rie da RPS percisa ser informada..."

        CASE EMPTY(ALLTRIM(THIS.this_cOperRets))
            THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + ;
                "o de retorno deve ser informada..."

        CASE EMPTY(ALLTRIM(THIS.this_cOperEnts))
            THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + "o de entrada (servi" + ;
                CHR(231) + "o tomado) deve ser informada..."

        CASE ALLTRIM(THIS.this_cOperRets) == ALLTRIM(THIS.this_cOperEnts)
            THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + "o de entrada (servi" + ;
                CHR(231) + "o tomado) n" + CHR(227) + "o pode ser igual a opera" + CHR(231) + ;
                CHR(227) + "o de retorno (servi" + CHR(231) + "o prestado)..."

        OTHERWISE
            loc_cChave = THIS.MontarChaveEmpTipoSer()
            IF THIS.this_lNovoRegistro AND THIS.ExisteChave(loc_cChave)
                THIS.this_cMensagemErro = "S" + CHR(233) + "rie j" + CHR(225) + " cadastrada!"
            ELSE
                loc_lValido = .T.
            ENDIF
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *====================================================================
    * LimparDados - Reseta as propriedades da entidade. Chamado por
    * BusinessBase.NovoRegistro(), por CancelarEdicao() (quando eh novo
    * registro) e por Excluir() apos a exclusao efetiva.
    *====================================================================
    PROCEDURE LimparDados()
        DODEFAULT()

        THIS.this_cEmps       = ""
        THIS.this_cTipos      = ""
        THIS.this_cSeries     = ""
        THIS.this_cEmpTipoSer = ""
        THIS.this_cDescs      = ""
        THIS.this_cOperRets   = ""
        THIS.this_cOperEnts   = ""
        THIS.this_nProxRps    = 0

        RETURN .T.
    ENDPROC

    *====================================================================
    * ExecutarExclusao - DELETE do registro em SigCdSrp
    * PROTECTED: de fora o Form chama sempre Excluir() (regra #51).
    * A sequencia em SigSySeq NAO eh removida - o legado tambem nao a
    * remove (so o grupo_salva.salva.Click a grava, em INSERIR/ALTERAR).
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSrp WHERE emptiposer = " + ;
                EscaparSQL(THIS.this_cEmpTipoSer)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao excluir s" + CHR(233) + "rie de RPS:" + CHR(13) + ;
                    CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, ;
                "SigIdIsrBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

