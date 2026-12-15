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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigIdIsr.prg) - TRECHOS RELEVANTES PARA PASS SQL (1772 linhas total):

*-- Linhas 355 a 373:
355:             .HighlightBackColor = RGB(255, 255, 255)
356:             .HighlightForeColor = RGB(15, 41, 104)
357:             .HighlightStyle     = 2
358:             .DeleteMark         = .F.
359:             .RecordMark         = .F.
360:             .RowHeight          = 16
361:             .ScrollBars         = 2
362:             .GridLines          = 3
363:             .Visible            = .T.
364:         ENDWITH
365:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
366: 
367:         THIS.TornarControlesVisiveis(loc_oPagina)
368:     ENDPROC
369: 
370:     *===========================================================================
371:     * ConfigurarPaginaDados - Estrutura base de Page2 (Dados)
372:     * Fase 3: apenas cabecalho + container de botoes de acao (vazio)
373:     * Fase 5-6: TextBoxes/Labels dos campos (Emps, Tipos, Series, Descs,

*-- Linhas 674 a 692:
674: 
675:         *----------------------------------------------------------------------
676:         * CAMPO 7: Descricao da Empresa (getDEmps) - Top=174, Left=347, Width=290
677:         *   ControlSource="" no legado - nao persiste em SigCdSrp, eh auxiliar de
678:         *   UI (Razas de SigCdEmp). When legado: Empty(getEmps.Value) - so
679:         *   editavel quando o codigo esta vazio (entrada alternativa pela
680:         *   descricao) - replicado via AtualizarEstadoDEmps/ReadOnly.
681:         *----------------------------------------------------------------------
682:         loc_oPagina.AddObject("txt_4c_DEmps", "TextBox")
683:         WITH loc_oPagina.txt_4c_DEmps
684:             .Value         = ""
685:             .Top           = 174
686:             .Left          = 347
687:             .Width         = 290
688:             .Height        = 23
689:             .FontName      = "Tahoma"
690:             .FontSize      = 8
691:             .BackColor     = RGB(255, 255, 255)
692:             .ForeColor     = RGB(0, 0, 0)

*-- Linhas 844 a 863:
844:     ENDPROC
845: 
846:     *===========================================================================
847:     * ConexaoAtiva - .T. quando gnConnHandle serve para SQLEXEC.
848:     * SQLEXEC com handle INVALIDO nao devolve -1: dispara EXCECAO. Como os
849:     * Validar* abaixo sao handlers de LostFocus (BINDEVENT), a excecao escapa
850:     * do handler e o usuario ve um Program Error cru so por mudar de campo -
851:     * ou a tela fecha, se o Show() estiver dentro de um TRY (regra #29).
852:     * Sem conexao nao se valida nada: o digitado FICA como esta (regra #50).
853:     *===========================================================================
854:     PROTECTED PROCEDURE ConexaoAtiva()
855:         RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
856:     ENDPROC
857: 
858:     *===========================================================================
859:     * LOOKUP - EMPRESA pelo codigo (SigCdEmp.Cemps)
860:     * Equivalente a getEmps.Valid: fAcessoEmpresa(Usuar,'C',...) do legado
861:     * fAcessoEmpresa NAO foi portada (feedback_facessoempresa_nao_portada) -
862:     * substituido por SQL exato + FormBuscaAuxiliar sobre SigCdEmp.
863:     *===========================================================================

*-- Linhas 903 a 924:
903:             loc_oPg.txt_4c_DEmps.Value = ""
904:             THIS.AtualizarEstadoDEmps()
905:         ELSE
906:             loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cValor)
907:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpVal")
908:             IF loc_nResultado > 0 AND USED("cursor_4c_EmpVal")
909:                 SELECT cursor_4c_EmpVal
910:                 IF !EOF()
911:                     loc_oPg.txt_4c_DEmps.Value = ALLTRIM(Razas)
912:                 ELSE
913:                     loc_oPg.txt_4c_DEmps.Value = ""
914:                     THIS.AbrirBuscaEmpresa()
915:                 ENDIF
916:             ELSE
917:                 loc_oPg.txt_4c_DEmps.Value = ""
918:                 THIS.AbrirBuscaEmpresa()
919:             ENDIF
920:             IF USED("cursor_4c_EmpVal")
921:                 USE IN cursor_4c_EmpVal
922:             ENDIF
923:             THIS.AtualizarEstadoDEmps()
924:         ENDIF

*-- Linhas 970 a 991:
970:             loc_oPg.txt_4c_Emps.Value = ""
971:             THIS.AtualizarEstadoDEmps()
972:         ELSE
973:             loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp WHERE Razas LIKE " + EscaparSQL(loc_cValor + "%")
974:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpDescVal")
975:             IF loc_nResultado > 0 AND USED("cursor_4c_EmpDescVal")
976:                 SELECT cursor_4c_EmpDescVal
977:                 IF !EOF()
978:                     loc_oPg.txt_4c_Emps.Value  = ALLTRIM(Cemps)
979:                     loc_oPg.txt_4c_DEmps.Value = ALLTRIM(Razas)
980:                 ELSE
981:                     THIS.AbrirBuscaDesEmpresa()
982:                 ENDIF
983:             ELSE
984:                 THIS.AbrirBuscaDesEmpresa()
985:             ENDIF
986:             IF USED("cursor_4c_EmpDescVal")
987:                 USE IN cursor_4c_EmpDescVal
988:             ENDIF
989:             THIS.AtualizarEstadoDEmps()
990:         ENDIF
991:     ENDPROC

*-- Linhas 1029 a 1050:
1029:         IF EMPTY(loc_cValor) OR !THIS.ConexaoAtiva()
1030:             RETURN
1031:         ENDIF
1032:         loc_cSQL = "SELECT Dopes FROM SigCdOpe WHERE Dopes = " + EscaparSQL(loc_cValor)
1033:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpeRVal")
1034:         IF loc_nResultado > 0 AND USED("cursor_4c_OpeRVal")
1035:             SELECT cursor_4c_OpeRVal
1036:             IF EOF()
1037:                 loc_oPg.txt_4c_OperRets.Value = ""
1038:                 THIS.AbrirBuscaOperRets()
1039:             ENDIF
1040:         ELSE
1041:             loc_oPg.txt_4c_OperRets.Value = ""
1042:             THIS.AbrirBuscaOperRets()
1043:         ENDIF
1044:         IF USED("cursor_4c_OpeRVal")
1045:             USE IN cursor_4c_OpeRVal
1046:         ENDIF
1047:     ENDPROC
1048: 
1049:     *===========================================================================
1050:     * LOOKUP - OPERACAO DE ENTRADA (SigCdOpe.Dopes - single-column)

*-- Linhas 1084 a 1105:
1084:         IF EMPTY(loc_cValor) OR !THIS.ConexaoAtiva()
1085:             RETURN
1086:         ENDIF
1087:         loc_cSQL = "SELECT Dopes FROM SigCdOpe WHERE Dopes = " + EscaparSQL(loc_cValor)
1088:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpeEVal")
1089:         IF loc_nResultado > 0 AND USED("cursor_4c_OpeEVal")
1090:             SELECT cursor_4c_OpeEVal
1091:             IF EOF()
1092:                 loc_oPg.txt_4c_OperEnts.Value = ""
1093:                 THIS.AbrirBuscaOperEnts()
1094:             ENDIF
1095:         ELSE
1096:             loc_oPg.txt_4c_OperEnts.Value = ""
1097:             THIS.AbrirBuscaOperEnts()
1098:         ENDIF
1099:         IF USED("cursor_4c_OpeEVal")
1100:             USE IN cursor_4c_OpeEVal
1101:         ENDIF
1102:     ENDPROC
1103: 
1104:     *===========================================================================
1105:     * BtnIncluirClick - Prepara novo registro e vai para Page2 em modo INCLUIR

*-- Linhas 1130 a 1148:
1130:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
1131:                 MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
1132:             ELSE
1133:                 SELECT cursor_4c_Dados
1134:                 loc_cChave = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
1135:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1136:                     THIS.this_cModoAtual = "VISUALIZAR"
1137:                     THIS.BOParaForm()
1138:                     THIS.HabilitarCampos(.F.)
1139:                     THIS.AlternarPagina(2)
1140:                 ENDIF
1141:             ENDIF
1142:         CATCH TO loException
1143:             MsgErro(loException.Message, "FormSigIdIsr.BtnVisualizarClick")
1144:         ENDTRY
1145:     ENDPROC
1146: 
1147:     *===========================================================================
1148:     * BtnAlterarClick - Carrega serie selecionada para edicao

*-- Linhas 1154 a 1202:
1154:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
1155:                 MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
1156:             ELSE
1157:                 SELECT cursor_4c_Dados
1158:                 loc_cChave = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
1159:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1160:                     THIS.this_oBusinessObject.EditarRegistro()
1161:                     THIS.this_cModoAtual = "ALTERAR"
1162:                     THIS.BOParaForm()
1163:                     THIS.HabilitarCampos(.T.)
1164:                     THIS.AlternarPagina(2)
1165:                     *-- Legado: Case pcEscolha=="ALTERAR" -> getDescs.SetFocus
1166:                     THIS.pgf_4c_Paginas.Page2.txt_4c_Descricao.SetFocus
1167:                 ENDIF
1168:             ENDIF
1169:         CATCH TO loException
1170:             MsgErro(loException.Message, "FormSigIdIsr.BtnAlterarClick")
1171:         ENDTRY
1172:     ENDPROC
1173: 
1174:     *===========================================================================
1175:     * BtnExcluirClick - Confirma e exclui a serie de RPS selecionada
1176:     * Legado: pcEscolha = 'EXCLUIR' (DELETE efetivo no grupo_salva.salva.Click
1177:     * via DoDefault() - aqui o exclusao eh direta, com confirmacao modal)
1178:     * Regra #20 CLAUDE.md: Excluir() ja reporta falha via ExibirFalha;
1179:     * o ELSE aqui so cobre o caso de falha AINDA NAO exibida.
1180:     *===========================================================================
1181:     PROCEDURE BtnExcluirClick()
1182:         LOCAL loc_cChave, loc_cDescricao
1183:         TRY
1184:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
1185:                 MsgAviso("Selecione uma s" + CHR(233) + "rie na lista.", "Aten" + CHR(231) + CHR(227) + "o")
1186:             ELSE
1187:                 SELECT cursor_4c_Dados
1188:                 loc_cChave     = ALLTRIM(cursor_4c_Dados.EmpTipoSer)
1189:                 loc_cDescricao = ALLTRIM(cursor_4c_Dados.Descs)
1190: 
1191:                 IF MsgConfirma("Confirma exclus" + CHR(227) + "o da s" + CHR(233) + "rie de RPS" + CHR(13) + ;
1192:                         loc_cDescricao + "?", "Confirmar Exclus" + CHR(227) + "o")
1193:                     IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1194:                         IF THIS.this_oBusinessObject.Excluir()
1195:                             MsgInfo("S" + CHR(233) + "rie de RPS exclu" + CHR(237) + "da com sucesso!", "Sucesso")
1196:                             THIS.CarregarLista()
1197:                         ELSE
1198:                             IF !THIS.this_oBusinessObject.this_lErroExibido
1199:                                 MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel excluir o registro.", "Confirmar")
1200:                             ENDIF
1201:                         ENDIF
1202:                     ENDIF

*-- Linhas 1337 a 1355:
1337:             loc_nRegistro = 0
1338: 
1339:             IF USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
1340:                 SELECT cursor_4c_Dados
1341:                 GO TOP
1342: 
1343:                 SCAN
1344:                     loc_lCasa = .T.
1345: 
1346:                     IF !EMPTY(loc_cEmps) AND ;
1347:                             UPPER(ALLTRIM(cursor_4c_Dados.emps)) != loc_cEmps
1348:                         loc_lCasa = .F.
1349:                     ENDIF
1350: 
1351:                     IF loc_lCasa AND !EMPTY(loc_cTipos) AND ;
1352:                             UPPER(ALLTRIM(cursor_4c_Dados.tipos)) != loc_cTipos
1353:                         loc_lCasa = .F.
1354:                     ENDIF
1355: 

*-- Linhas 1460 a 1482:
1460: 
1461:     *===========================================================================
1462:     * FormParaBO - Transfere os campos da Page2 para as propriedades do BO
1463:     * getDEmps (descricao da empresa) NAO entra: ControlSource vazio no
1464:     * legado, eh auxiliar de UI (Razas de SigCdEmp), nao coluna de SigCdSrp.
1465:     * this_cEmpTipoSer tambem NAO eh tocado aqui - em INCLUIR quem monta eh
1466:     * Inserir() (chave posicional) e em ALTERAR ele vem do registro carregado
1467:     * e eh o WHERE do UPDATE.
1468:     *===========================================================================
1469:     PROTECTED PROCEDURE FormParaBO()
1470:         LOCAL loc_oPg2, loc_oBO
1471: 
1472:         TRY
1473:             loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1474:             loc_oBO  = THIS.this_oBusinessObject
1475: 
1476:             loc_oBO.this_cEmps     = ALLTRIM(loc_oPg2.txt_4c_Emps.Value)
1477:             loc_oBO.this_cTipos    = ALLTRIM(loc_oPg2.txt_4c_Tipos.Value)
1478:             loc_oBO.this_cSeries   = ALLTRIM(loc_oPg2.txt_4c_Series.Value)
1479:             loc_oBO.this_cDescs    = ALLTRIM(loc_oPg2.txt_4c_Descricao.Value)
1480:             loc_oBO.this_cOperRets = ALLTRIM(loc_oPg2.txt_4c_OperRets.Value)
1481:             loc_oBO.this_cOperEnts = ALLTRIM(loc_oPg2.txt_4c_OperEnts.Value)
1482: 

*-- Linhas 1543 a 1565:
1543: 
1544:             loc_oPg2.txt_4c_DEmps.Value = ""
1545:             IF !EMPTY(ALLTRIM(THIS.this_oBusinessObject.this_cEmps))
1546:                 loc_cSQL = "SELECT Razas FROM SigCdEmp WHERE Cemps = " + ;
1547:                     EscaparSQL(ALLTRIM(THIS.this_oBusinessObject.this_cEmps))
1548:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpBOF")
1549:                 IF loc_nResultado > 0 AND USED("cursor_4c_EmpBOF")
1550:                     SELECT cursor_4c_EmpBOF
1551:                     IF !EOF()
1552:                         loc_oPg2.txt_4c_DEmps.Value = ALLTRIM(Razas)
1553:                     ENDIF
1554:                 ENDIF
1555:                 IF USED("cursor_4c_EmpBOF")
1556:                     USE IN cursor_4c_EmpBOF
1557:                 ENDIF
1558:             ENDIF
1559: 
1560:             THIS.AtualizarEstadoDEmps()
1561:         CATCH TO loException
1562:             MsgErro(loException.Message, "FormSigIdIsr.BOParaForm")
1563:         ENDTRY
1564:     ENDPROC
1565: 

*-- Linhas 1622 a 1663:
1622: 
1623:     *===========================================================================
1624:     * CarregarLista - Carrega dados no grid da Page1
1625:     * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
1626:     * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
1627:     *===========================================================================
1628:     PROCEDURE CarregarLista()
1629:         LOCAL loc_lResultado, loc_oGrid
1630:         loc_lResultado = .F.
1631: 
1632:         TRY
1633:             IF !THIS.this_oBusinessObject.Buscar("")
1634:                 loc_lResultado = .F.
1635:             ELSE
1636:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1637: 
1638:                 *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH per Problema 36)
1639:                 loc_oGrid.ColumnCount = 6
1640:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1641: 
1642:                 *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
1643:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.Emps"
1644:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.Tipos"
1645:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.Series"
1646:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.Descs"
1647:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.OperRets"
1648:                 loc_oGrid.Column6.ControlSource = "cursor_4c_Dados.OperEnts"
1649: 
1650:                 *-- Fonte do Grid ANTES das larguras: medido no VFP9 (2026-12-09)
1651:                 *-- que Grid.FontSize = N RESETA toda Column.Width para 45 - com o
1652:                 *-- FormatarGridLista no FIM, as 6 larguras do pColuna legado eram
1653:                 *-- descartadas em silencio e a grade saia toda com 45px.
1654:                 *-- Column.Width vai por ULTIMO (CLAUDE.md regra #35c).
1655:                 THIS.FormatarGridLista(loc_oGrid)
1656: 
1657:                 loc_oGrid.Column1.Width = 31
1658:                 loc_oGrid.Column2.Width = 45
1659:                 loc_oGrid.Column3.Width = 45
1660:                 loc_oGrid.Column4.Width = 220
1661:                 loc_oGrid.Column5.Width = 150
1662:                 loc_oGrid.Column6.Width = 150
1663: 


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

