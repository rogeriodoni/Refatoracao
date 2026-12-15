# CODE REVIEW - PASS GRID: Grid/Cursor Configuration

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Grid/Cursor Configuration**.

## PROBLEMAS DETECTADOS (3)
- [MADDCOLUNA] Chamada mAddColuna com parametro numerico '300'. Assinatura correta: mAddColuna(campo, mascara, titulo) - TODOS strings. Largura NAO eh parametro.
- [MADDCOLUNA] Chamada mAddColuna com parametro numerico '100'. Assinatura correta: mAddColuna(campo, mascara, titulo) - TODOS strings. Largura NAO eh parametro.
- [MADDCOLUNA] Chamada mAddColuna com parametro numerico '250'. Assinatura correta: mAddColuna(campo, mascara, titulo) - TODOS strings. Largura NAO eh parametro.

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES GRID/CURSOR
- [MADDCOLUNA] mAddColuna com parametro numerico. Assinatura: (campo, mascara, titulo) - TODOS strings
- [GRID-HEADERS] Apos RecordSource, Header1.Caption resetado para nome do campo. REDEFINIR todos os captions
- [SQLEXEC-GRID] SQLEXEC direto no cursor do Grid destroi colunas. Usar cursor temp + ZAP + APPEND
- [CREATE-CURSOR-NULL] SET NULL ON antes de CREATE CURSOR (APPEND de dados com NULL falha)
- [RECORDSOURCE-WITH] RecordSource/ColumnCount FORA do WITH block (dentro causa "Unknown member COLUMN1")
- [CURSOR-DUPLICADO] CREATE CURSOR duplicado com ordem diferente de campos
- [GRID-RECORDSOURCE-AUTOBIND] Apos .RecordSource =, REDEFINIR .ControlSource de TODAS as colunas

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos


## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigCnTit.prg) - TRECHOS RELEVANTES PARA PASS GRID (1840 linhas total):

*-- Linhas 829 a 847:
829:             loc_oBusca.this_cTitulo         = par_cTitulo
830:             loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = par_cTitulo
831:             loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = par_cTitulo
832:             loc_oBusca.mAddColuna(par_cCampo, "", par_cCampo, 300)
833: 
834:             IF loc_oBusca.Mostrar()
835:                 loc_cResultado = loc_oBusca.cCodigoSelecionado
836:             ENDIF
837:             loc_oBusca.Release()
838:         ENDIF
839: 
840:         IF USED(loc_cTemp)
841:             USE IN (loc_cTemp)
842:         ENDIF
843: 
844:         RETURN loc_cResultado
845:     ENDFUNC
846: 
847:     *==========================================================================

*-- Linhas 936 a 955:
936: 
937:         IF VARTYPE(loc_oBusca) = "O"
938:             IF !loc_oBusca.this_lAchouRegistro
939:                 loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo", 80)
940:                 loc_oBusca.mAddColuna("Descrs", "", "Descri" + CHR(231) + CHR(227) + "o", 220)
941:                 loc_oBusca.Show()
942:             ENDIF
943: 
944:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrupo")
945:                 THIS.txt_4c_Grupo.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaGrupo.Codigos, ""))
946:             ENDIF
947: 
948:             IF USED("cursor_4c_BuscaGrupo")
949:                 USE IN cursor_4c_BuscaGrupo
950:             ENDIF
951:             loc_oBusca.Release()
952:         ENDIF
953:     ENDPROC
954: 
955:     *==========================================================================

*-- Linhas 1036 a 1055:
1036: 
1037:         IF VARTYPE(loc_oBusca) = "O"
1038:             IF !loc_oBusca.this_lAchouRegistro
1039:                 loc_oBusca.mAddColuna("Iclis", "", "Conta", 100)
1040:                 loc_oBusca.mAddColuna("Rclis", "", "Descricao", 250)
1041:                 loc_oBusca.Show()
1042:             ENDIF
1043: 
1044:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaConta")
1045:                 THIS.txt_4c_Conta.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaConta.Iclis, ""))
1046:                 THIS.txt_4c_DConta.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaConta.Rclis, ""))
1047:             ENDIF
1048: 
1049:             IF USED("cursor_4c_BuscaConta")
1050:                 USE IN cursor_4c_BuscaConta
1051:             ENDIF
1052:             loc_oBusca.Release()
1053:         ENDIF
1054:     ENDPROC
1055: 

*-- Linhas 1286 a 1321:
1286:     * eh a LISTA desta tela. Como o legado nao tem PageFrame, a grade eh filha
1287:     * DIRETA do form, com a geometria do dump (Top 227 / Left 26 / 1146x428).
1288:     *
1289:     * Aqui entram SO as propriedades que nao dependem de dado: RecordSource,
1290:     * ControlSource, Width das colunas e Caption dos headers ficam em
1291:     * VincularGrade(), chamada depois que o cursor existe. Amarrar
1292:     * ControlSource a um cursor inexistente derruba o Init e a tela nao abre
1293:     * (CLAUDE.md regra #41).
1294:     *==========================================================================
1295:     PROTECTED PROCEDURE ConfigurarPaginaLista()
1296:         LOCAL loc_oGrid, loc_nCol, loc_oColuna
1297: 
1298:         THIS.AddObject("grd_4c_Dados", "Grid")
1299:         loc_oGrid = THIS.grd_4c_Dados
1300: 
1301:         WITH loc_oGrid
1302:             .Top                = 227
1303:             .Left               = 26
1304:             .Width              = 1146
1305:             .Height             = 428
1306:             .ColumnCount        = 15
1307:             .RowHeight          = 17
1308:             .ScrollBars         = 3
1309:             .FontName           = "Tahoma"
1310:             .FontSize           = 8
1311:             .GridLineColor      = RGB(238, 238, 238)
1312:             .AllowAutoColumnFit = 2
1313:             *-- Grade de consulta: sem as barras laterais de marcacao
1314:             .RecordMark         = .F.
1315:             .DeleteMark         = .F.
1316:         ENDWITH
1317: 
1318:         *-- Propriedades comuns a TODAS as 15 colunas, conforme o dump:
1319:         *-- colunas travadas (Movable/Resizable = .F.), somente leitura, e o
1320:         *-- Text1 sem borda e sem margem sobre fundo branco.
1321:         FOR loc_nCol = 1 TO 15

*-- Linhas 1327 a 1345:
1327:                 .Resizable = .F.
1328:                 .ReadOnly  = .T.
1329:                 .Visible   = .T.
1330:                 WITH .Header1
1331:                     .FontName  = "Tahoma"
1332:                     .FontSize  = 8
1333:                     .Alignment = 2
1334:                     .ForeColor = RGB(90, 90, 90)
1335:                 ENDWITH
1336:                 WITH .Text1
1337:                     .FontName    = "Tahoma"
1338:                     .FontSize    = 8
1339:                     .BorderStyle = 0
1340:                     .Margin      = 0
1341:                     .ReadOnly    = .T.
1342:                     .ForeColor   = RGB(0, 0, 0)
1343:                     .BackColor   = RGB(255, 255, 255)
1344:                 ENDWITH
1345:             ENDWITH

*-- Linhas 1371 a 1406:
1371:     * reaplica tudo o que o rebind reseta. Transcreve o bloco
1372:     * "With Thisform.grdTitulos" do metodo atualizagrade do legado.
1373:     *
1374:     * ORDEM (CLAUDE.md regras #35c e #41): RecordSource -> ControlSource ->
1375:     * formatacao de fonte -> Width -> Header1.Caption -> cores dinamicas.
1376:     * A coluna Juros nao tem coluna no cursor: o ControlSource dela eh a
1377:     * EXPRESSAO de calculo do legado, transcrita literalmente.
1378:     *==========================================================================
1379:     PROTECTED PROCEDURE VincularGrade()
1380:         LOCAL loc_oGrid, loc_cDinForeColor, loc_cDinBackColor
1381: 
1382:         IF !USED("cursor_4c_Titulos")
1383:             RETURN .F.
1384:         ENDIF
1385: 
1386:         loc_oGrid = THIS.grd_4c_Dados
1387: 
1388:         WITH loc_oGrid
1389:             .RecordSource = ""
1390:             .ColumnCount  = 15
1391:             .RecordSource = "cursor_4c_Titulos"
1392: 
1393:             .Column1.ControlSource  = "cursor_4c_Titulos.Emps"
1394:             .Column2.ControlSource  = "cursor_4c_Titulos.Titulos"
1395:             .Column3.ControlSource  = "cursor_4c_Titulos.Emissor"
1396:             .Column4.ControlSource  = "cursor_4c_Titulos.Vencs"
1397:             .Column5.ControlSource  = "cursor_4c_Titulos.Valors"
1398:             .Column6.ControlSource  = "cursor_4c_Titulos.VlPagar"
1399:             .Column7.ControlSource  = "cursor_4c_Titulos.Moedas"
1400:             .Column8.ControlSource  = "cursor_4c_Titulos.TitBans"
1401:             .Column9.ControlSource  = "cursor_4c_Titulos.Dias"
1402:             *-- Legado: Iif(Valors - ValPags = 0, 0, Round((Valors * (1 + (Juros/100))
1403:             *-- ^ (date() - Ttod(Vencs))) - Valors, 2)) - juros compostos por dia de
1404:             *-- atraso. TTOD aqui eh valido: Vencs eh coluna datetime vinda do SQLEXEC.
1405:             .Column10.ControlSource = "IIF(cursor_4c_Titulos.Valors - cursor_4c_Titulos.ValPags = 0, 0, " + ;
1406:                 "ROUND((cursor_4c_Titulos.Valors * (1 + (cursor_4c_Titulos.Juros / 100)) ^ " + ;

*-- Linhas 1432 a 1464:
1432:             .Column14.Width = 80
1433:             .Column15.Width = 80
1434: 
1435:             .Column1.Header1.Caption  = "Emp"
1436:             .Column2.Header1.Caption  = "T" + CHR(237) + "tulo"
1437:             .Column3.Header1.Caption  = "Emissor"
1438:             .Column4.Header1.Caption  = "Vencimento"
1439:             .Column5.Header1.Caption  = "Valor Original"
1440:             .Column6.Header1.Caption  = "Valor a Pagar"
1441:             .Column7.Header1.Caption  = "Moe"
1442:             .Column8.Header1.Caption  = "Tit. Banco"
1443:             .Column9.Header1.Caption  = "Dias"
1444:             .Column10.Header1.Caption = "Juros"
1445:             .Column11.Header1.Caption = "Conferente"
1446:             .Column12.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
1447:             .Column13.Header1.Caption = "Originador"
1448:             .Column14.Header1.Caption = "Departamento"
1449:             .Column15.Header1.Caption = "Respons" + CHR(225) + "vel"
1450:         ENDWITH
1451: 
1452:         *-- Legenda de cores do legado (cntLegenda): cancelado = vermelho,
1453:         *-- pago = verde, conferido = fundo bege, em atraso = fundo azul claro.
1454:         loc_cDinForeColor = "IIF(cursor_4c_Titulos.TitCancs = 1, RGB(255,0,0), " + ;
1455:             "IIF(cursor_4c_Titulos.Valors - cursor_4c_Titulos.ValPags = 0, RGB(0,128,0), RGB(0,0,0)))"
1456: 
1457:         loc_cDinBackColor = "IIF(NOT cursor_4c_Titulos.UsuConfs = [ ], RGB(189,173,140), " + ;
1458:             "IIF(cursor_4c_Titulos.TitCancs <> 1 AND " + ;
1459:             "cursor_4c_Titulos.Valors - cursor_4c_Titulos.ValPags <> 0 AND " + ;
1460:             "cursor_4c_Titulos.Vencs < DATE(), RGB(207,241,241), RGB(255,255,255)))"
1461: 
1462:         WITH loc_oGrid
1463:             .SetAll("DynamicForeColor", loc_cDinForeColor, "Column")
1464:             .SetAll("DynamicBackColor", loc_cDinBackColor, "Column")

*-- Linhas 1783 a 1801:
1783:         THIS.cmd_4c_BtnExcel.TabIndex      = 20
1784:         THIS.cmd_4c_IDoc.TabIndex          = 21
1785:         THIS.cmg_4c_Saida.TabIndex         = 22
1786:         THIS.grd_4c_Dados.TabIndex         = 23
1787:         *-- CmdMovimento compartilha o TabIndex 19 com CmdProcessar no dump;
1788:         *-- aplicado por ultimo para ficar imediatamente apos ele.
1789:         THIS.cmd_4c_CmdMovimento.TabIndex  = 19
1790:     ENDPROC
1791: 
1792:     *==========================================================================
1793:     * TornarControlesVisiveis - torna todos os controles visiveis
1794:     * recursivamente (Pages de PageFrame + Controls de Container).
1795:     *
1796:     * EXCECAO: os controles que o SCX legado declara Visible = .F. NAO podem
1797:     * ser ligados aqui - o Visible = .T. generico RESSUSCITARIA um filtro que
1798:     * o legado esconde. Hoje sao o rotulo e a caixa do filtro EMISSOR, cujo
1799:     * Valid esta inteiro comentado (*!*) no dump e que o atualizagrade nem le.
1800:     * A recursao continua normalmente (sao controles folha, mas a estrutura
1801:     * fica correta se um dia houver container oculto com filhos).

