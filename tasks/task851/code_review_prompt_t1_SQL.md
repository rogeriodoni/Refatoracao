# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (3)
- [GRID-SQL] Campo 'descs' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: 1, CODS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CURSOR_4C_NIVE' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: 1, CODS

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
  ControlSource = "crSigLcNv2.Descs"
  DeleteMark = .F.
  Column2.ControlSource = ""
  ControlSource = "crSigLcNv2.Cods"
lnOldSel = Select()
Select CrSigLcNv1
Select Marcas, Cods, Descs From CrSigLcNv1 Where 1=0 Into Cursor CrAux ReadWrite
Select CrSigLcNv2				
	Select CrAux
		Update CrSigLcNv1 set Marcas =  CrAux.Marcas Where Cods = CrAux.Cods
		Select CrAux	
Select CrSigLcNv1
Select(lnOldSel)
lcQuery = [Select 0 as Marcas, Cods, Descs, cidchaves, Space(20) as PkChaves from SigLcNv1 ]
Thisform.poDatamgr.SqlExecute(lcQuery,[crSigLcNv1])
	.column1.ControlSource = [crSigLcNv1.Descs]
	.column2.ControlSource = [crSigLcNv1.Cods]
	.column3.ControlSource = [crSigLcNv1.Marcas]
		lcQuery = [Select Cods ] + ;
				    [From SigLcNv2 ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalBus]) < 1)
	Select CrSigLcNv1
	Select CrSigLcNv2

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcNv2.prg) - TRECHOS RELEVANTES PARA PASS SQL (1380 linhas total):

*-- Linhas 348 a 366:
348:             .HighlightBackColor = RGB(255, 255, 255)
349:             .HighlightForeColor = RGB(15, 41, 104)
350:             .HighlightStyle     = 2
351:             .DeleteMark         = .F.
352:             .RecordMark         = .F.
353:             .RowHeight          = 16
354:             .ScrollBars         = 2
355:             .GridLines          = 3
356:             .ReadOnly           = .T.
357:             .Visible            = .T.
358:             .Column1.Width           = 80
359:             .Column1.Header1.Caption = "C" + CHR(243) + "digo"
360:             .Column2.Width           = 150
361:             .Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
362:         ENDWITH
363:         BINDEVENT(loc_oGrid, "DblClick", THIS, "BtnVisualizarClick")
364: 
365:         THIS.TornarControlesVisiveis(loc_oPagina)
366:     ENDPROC

*-- Linhas 557 a 597:
557:         ENDWITH
558: 
559:         *-- Grade de Niveis (grdNivel no legado, Top=190+29=219, Left=357,
560:         *-- Width=320, Height=387). Mostra TODOS os niveis de SigLcNv1,
561:         *-- marcados (checkbox) conforme o XML gravado em Nivel. NAO vincula
562:         *-- RecordSource/ControlSource aqui: cursor_4c_Niveis so existe apos
563:         *-- SigLcNv2BO.CarregarGradeNiveis() rodar (CarregarGradeNiveis do
564:         *-- Form, chamado por Incluir/Alterar/Visualizar) - bind fica la.
565:         loc_oPagina.AddObject("grd_4c_Dados", "Grid")
566:         loc_oGrid = loc_oPagina.grd_4c_Dados
567: 
568:         *-- DESFAZER auto-bind ANTES do ColumnCount (regra #18 - grid nasce
569:         *-- ligado ao alias da work area corrente; com coluna ja vinculada a
570:         *-- campo incompativel, o AddObject do CheckBox na Column3 estoura
571:         *-- "Data type mismatch" e InicializarForm devolve .F.)
572:         loc_oGrid.RecordSourceType = 1
573:         loc_oGrid.RecordSource     = ""
574: 
575:         WITH loc_oGrid
576:             .Top           = 219
577:             .Left          = 357
578:             .Width         = 320
579:             .Height        = 387
580:             .FontName      = "Tahoma"
581:             .FontSize      = 8
582:             .DeleteMark    = .F.
583:             .RecordMark    = .F.
584:             .RowHeight     = 16
585:             .ScrollBars    = 2
586:             .GridLineColor = RGB(238, 238, 238)
587:             .ColumnCount   = 3
588:             .ReadOnly      = .F.
589:             .Visible       = .T.
590:         ENDWITH
591: 
592:         *-- Column1 - Localizacao (Descs). ColumnOrder=2 (2a posicao visual)
593:         WITH loc_oGrid.Column1
594:             .FontName          = "Tahoma"
595:             .FontSize          = 8
596:             .ColumnOrder       = 2
597:             .Width             = 228

*-- Linhas 633 a 676:
633:         ENDWITH
634: 
635:         *-- Column3 - Marcas (checkbox). ColumnOrder=1 (1a posicao visual -
636:         *-- igual ao legado, onde Column3.ControlSource=Marcas eh a 1a col)
637:         WITH loc_oGrid.Column3
638:             .FontName         = "Tahoma"
639:             .FontSize         = 8
640:             .ColumnOrder      = 1
641:             .Width            = 17
642:             .Header1.FontName = "Tahoma"
643:             .Header1.FontSize = 8
644:             .Header1.Caption  = ""
645:         ENDWITH
646: 
647:         *-- CheckBox via AddObject + CurrentControl (regra #18) - sem isto a
648:         *-- coluna continua desenhando Text1 e o checkbox nunca aparece.
649:         loc_oGrid.Column3.AddObject("chk_4c_Check1", "CheckBox")
650:         WITH loc_oGrid.Column3.chk_4c_Check1
651:             .Top       = 1
652:             .Left      = 1
653:             .Height    = 14
654:             .Width     = 14
655:             .FontName  = "Tahoma"
656:             .FontSize  = 8
657:             .Alignment = 0
658:             .Caption   = ""
659:             *-- .Value NUMERICO: a coluna liga em cursor_4c_Niveis.Marcas
660:             *-- N(1,0) - CheckBox nasce com .Value LOGICO (.F.) e, sem isto,
661:             *-- o bind do ControlSource estoura "Data type mismatch".
662:             .Value     = 0
663:             .Visible   = .T.
664:         ENDWITH
665:         loc_oGrid.Column3.CurrentControl = "chk_4c_Check1"
666:         loc_oGrid.Column3.Sparse         = .F.
667:         loc_oGrid.Column3.ReadOnly       = .F.
668: 
669:         *-- Toggle do checkbox (Check1.Click/MouseDown/MouseUp/KeyPress do
670:         *-- legado): o Click nativo eh suprimido (NODEFAULT) e o valor
671:         *-- alterna por codigo no KeyPress (Enter/Espaco) - MouseUp simula
672:         *-- Enter para o clique do mouse tambem alternar.
673:         BINDEVENT(loc_oGrid.Column3.chk_4c_Check1, "Click",     THIS, "ChkNivelClick")
674:         BINDEVENT(loc_oGrid.Column3.chk_4c_Check1, "MouseDown", THIS, "ChkNivelMouseDown")
675:         BINDEVENT(loc_oGrid.Column3.chk_4c_Check1, "MouseUp",   THIS, "ChkNivelMouseUp")
676:         BINDEVENT(loc_oGrid.Column3.chk_4c_Check1, "KeyPress",  THIS, "ChkNivelKeyPress")

*-- Linhas 694 a 739:
694: 
695:     *===========================================================================
696:     * CarregarLista - Carrega dados no grid da Page1
697:     * OBRIGATORIO: ControlSource/Width/Header1.Caption reconfigurados APOS
698:     * RecordSource (Problema 2/48: RecordSource reseta auto-bind e cabecalhos)
699:     *===========================================================================
700:     PROCEDURE CarregarLista()
701:         LOCAL loc_lResultado, loc_oGrid
702:         loc_lResultado = .F.
703: 
704:         *-- Sem conexao SQL (ValidarUIFidelity define gnConnHandle = -1) o
705:         *-- Buscar estoura e o CATCH do BO abre MsgErro MODAL, que pendura o
706:         *-- processo headless. O guard fica AQUI, e nao so no InicializarForm,
707:         *-- porque AlternarPagina(1) tambem chama CarregarLista.
708:         IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
709:             RETURN .T.
710:         ENDIF
711: 
712:         TRY
713:             IF !THIS.this_oBusinessObject.Buscar("")
714:                 loc_lResultado = .F.
715:             ELSE
716:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
717: 
718:                 *-- ColumnCount/RecordSource FORA do WITH (Problema 36)
719:                 loc_oGrid.ColumnCount  = 2
720:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
721: 
722:                 *-- ControlSource APOS RecordSource (auto-bind seria sobrescrito)
723:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.cods"
724:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"
725: 
726:                 *-- Fonte ANTES das larguras (regra #53.5): medido no VFP9 em
727:                 *-- automation\probe_gridfont_width.prg que reatribuir
728:                 *-- Grid.FontName/FontSize RECALCULA Column.Width (80 -> 43 e
729:                 *-- 150 -> 144). Com o FormatarGridLista no fim, as larguras do
730:                 *-- pColuna do legado (080/150) eram apagadas em silencio.
731:                 THIS.FormatarGridLista(loc_oGrid)
732: 
733:                 *-- Width por ULTIMO entre o que o RecordSource/fonte resetam
734:                 loc_oGrid.Column1.Width = 80
735:                 loc_oGrid.Column2.Width = 150
736: 
737:                 *-- Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
738:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
739:                 loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"

*-- Linhas 786 a 848:
786:     ENDPROC
787: 
788:     *===========================================================================
789:     * CarregarGradeNiveis - Monta e vincula a grade de niveis (SigLcNv1) na
790:     * Page2. Chamado ao entrar em INCLUIR/ALTERAR/VISUALIZAR. O BO monta
791:     * cursor_4c_Niveis (todos os niveis + marcas vindas do XML gravado); o
792:     * Form so faz o bind (RecordSource reseta Width/Header/CurrentControl -
793:     * regra #18/#48, reaplicados na ordem canonica).
794:     *===========================================================================
795:     PROCEDURE CarregarGradeNiveis()
796:         LOCAL loc_oGrid, loc_lResultado
797:         loc_lResultado = .F.
798: 
799:         loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Dados
800: 
801:         *-- DESVINCULAR a grade ANTES de o BO rodar o SQLEXEC - exatamente a
802:         *-- ordem do legado, que faz "grdNivel.RecordSource = []" ANTES do
803:         *-- SqlExecute em Pagina.Lista.Grupo_op.Click. Da 2a entrada na
804:         *-- Page2 em diante o alias cursor_4c_Niveis ainda esta ligado a
805:         *-- grade; o SQLEXEC substitui o alias e, com a grade vinculada, o
806:         *-- VFP zera o ColumnCount e DESTROI o chk_4c_Check1 criado por
807:         *-- AddObject na Column3 (o CurrentControl seguinte estouraria
808:         *-- "Unknown member CHK_4C_CHECK1" e a marcacao sumiria da tela).
809:         *-- Column3 volta para Text1 porque RecordSource auto-liga por
810:         *-- POSICAO: com o CheckBox como CurrentControl, a 3a posicao do
811:         *-- cursor (descs, char) colide com o Value numerico - "Data type
812:         *-- mismatch".
813:         loc_oGrid.Column3.CurrentControl = "Text1"
814:         loc_oGrid.RecordSource = ""
815: 
816:         IF THIS.this_oBusinessObject.CarregarGradeNiveis()
817:             loc_oGrid.RecordSource = "cursor_4c_Niveis"
818:             loc_oGrid.Column1.ControlSource = "cursor_4c_Niveis.descs"
819:             loc_oGrid.Column2.ControlSource = "cursor_4c_Niveis.cods"
820:             loc_oGrid.Column3.ControlSource = "cursor_4c_Niveis.Marcas"
821: 
822:             loc_oGrid.Column1.Width           = 228
823:             loc_oGrid.Column1.Header1.Caption = "Localiza" + CHR(231) + CHR(227) + "o"
824: 
825:             loc_oGrid.Column2.Width           = 50
826:             loc_oGrid.Column2.Header1.Caption = "C" + CHR(243) + "digo"
827: 
828:             loc_oGrid.Column3.Width           = 17
829:             loc_oGrid.Column3.Header1.Caption = ""
830:             loc_oGrid.Column3.CurrentControl  = "chk_4c_Check1"
831:             loc_oGrid.Column3.Sparse          = .F.
832: 
833:             SELECT cursor_4c_Niveis
834:             GO TOP
835:             loc_oGrid.Refresh()
836: 
837:             loc_lResultado = .T.
838:         ENDIF
839: 
840:         RETURN loc_lResultado
841:     ENDPROC
842: 
843:     *===========================================================================
844:     * ChkNivelClick/MouseDown/MouseUp/KeyPress - toggle do checkbox Marcas
845:     * (Column3.Check1 do legado). O Click/MouseDown nativos sao suprimidos
846:     * (NODEFAULT) e o valor alterna por codigo no KeyPress (Enter/Espaco);
847:     * MouseUp simula Enter para o clique do mouse tambem alternar.
848:     *===========================================================================

*-- Linhas 871 a 892:
871: 
872:         IF !INLIST(par_nKeyCode, 13, 32)
873:             RETURN
874:         ENDIF
875: 
876:         IF USED("cursor_4c_Niveis") AND !EOF("cursor_4c_Niveis")
877:             REPLACE cursor_4c_Niveis.Marcas WITH IIF(cursor_4c_Niveis.Marcas = 0, 1, 0)
878:             THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
879:         ENDIF
880: 
881:         NODEFAULT
882:     ENDPROC
883: 
884:     *===========================================================================
885:     * FormParaBO - Transfere Codigo/Descricao da Page2 para o BO
886:     *===========================================================================
887:     PROCEDURE FormParaBO()
888:         LOCAL loc_oPagina
889:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
890: 
891:         THIS.this_oBusinessObject.this_cCods  = ALLTRIM(loc_oPagina.txt_4c_Codigo.Value)
892:         THIS.this_oBusinessObject.this_cDescs = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)

*-- Linhas 1039 a 1060:
1039:         TRY
1040:             loc_oPg1   = THIS.pgf_4c_Paginas.Page1
1041:             loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1042:             loc_lLista = (THIS.this_cModoAtual = "LISTA")
1043: 
1044:             loc_lTemRegistro = loc_lLista AND USED("cursor_4c_Dados") AND ;
1045:                 RECCOUNT("cursor_4c_Dados") > 0 AND !EOF("cursor_4c_Dados")
1046: 
1047:             WITH loc_oPg1.cnt_4c_Botoes
1048:                 .cmd_4c_Incluir.Enabled    = loc_lLista
1049:                 .cmd_4c_Visualizar.Enabled = loc_lTemRegistro
1050:                 .cmd_4c_Alterar.Enabled    = loc_lTemRegistro
1051:                 .cmd_4c_Excluir.Enabled    = loc_lTemRegistro
1052:                 .cmd_4c_Buscar.Enabled     = loc_lLista
1053:                 .Visible                   = .T.
1054:             ENDWITH
1055: 
1056:             *-- Encerrar NUNCA desabilita: eh a unica saida da tela
1057:             loc_oPg1.cnt_4c_Saida.cmd_4c_Encerrar.Enabled = .T.
1058:             loc_oPg1.cnt_4c_Saida.Visible                 = .T.
1059: 
1060:             WITH loc_oPg2.cnt_4c_BotoesAcao

*-- Linhas 1106 a 1128:
1106:         LOCAL loc_cCidchaves
1107:         loc_cCidchaves = ""
1108: 
1109:         TRY
1110: 
1111:             IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1112:                 SELECT cursor_4c_Dados
1113:                 loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
1114:             ENDIF
1115: 
1116:             IF EMPTY(loc_cCidchaves)
1117:                 MsgAviso("Selecione um registro para visualizar.")
1118:             ELSE
1119:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
1120:                     THIS.this_cModoAtual = "VISUALIZAR"
1121:                     THIS.AlternarPagina(2)
1122:                     THIS.BOParaForm()
1123:                     THIS.CarregarGradeNiveis()
1124:                     THIS.HabilitarCamposDados(.F.)
1125:                     THIS.AjustarBotoesPorModo()
1126:                     THIS.PosicionarFocoDados()
1127:                 ELSE
1128:                     MsgAviso("Registro n" + CHR(227) + "o encontrado. A lista ser" + ;

*-- Linhas 1146 a 1168:
1146:         LOCAL loc_cCidchaves
1147:         loc_cCidchaves = ""
1148: 
1149:         TRY
1150: 
1151:             IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1152:                 SELECT cursor_4c_Dados
1153:                 loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
1154:             ENDIF
1155: 
1156:             IF EMPTY(loc_cCidchaves)
1157:                 MsgAviso("Selecione um registro para alterar.")
1158:             ELSE
1159:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
1160:                     THIS.this_oBusinessObject.EditarRegistro()
1161:                     THIS.this_cModoAtual = "ALTERAR"
1162:                     THIS.AlternarPagina(2)
1163:                     THIS.BOParaForm()
1164:                     THIS.CarregarGradeNiveis()
1165:                     THIS.HabilitarCamposDados(.T.)
1166:                     THIS.AjustarBotoesPorModo()
1167:                     THIS.PosicionarFocoDados()
1168:                 ELSE

*-- Linhas 1188 a 1211:
1188:         loc_cCidchaves = ""
1189:         loc_cCodigo    = ""
1190: 
1191:         TRY
1192: 
1193:             IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1194:                 SELECT cursor_4c_Dados
1195:                 loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
1196:                 loc_cCodigo    = ALLTRIM(cursor_4c_Dados.cods)
1197:             ENDIF
1198: 
1199:             IF EMPTY(loc_cCidchaves)
1200:                 MsgAviso("Selecione um registro para excluir.")
1201:             ELSE
1202:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
1203:                     IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do n" + CHR(237) + ;
1204:                         "vel de localiza" + CHR(231) + CHR(227) + "o [" + loc_cCodigo + "]?", ;
1205:                         "Confirmar Exclus" + CHR(227) + "o")
1206:                         IF THIS.this_oBusinessObject.Excluir()
1207:                             MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
1208:                             THIS.CarregarLista()
1209:                             THIS.AjustarBotoesPorModo()
1210:                         ENDIF
1211:                     ENDIF

*-- Linhas 1260 a 1303:
1260:         LOCAL loc_cCodigo, loc_nRegAnterior, loc_lAchou
1261: 
1262:         loc_cCodigo = IIF(VARTYPE(par_cCodigo) = "C", ALLTRIM(par_cCodigo), "")
1263:         loc_lAchou  = .F.
1264: 
1265:         IF !EMPTY(loc_cCodigo) AND USED("cursor_4c_Dados")
1266:             SELECT cursor_4c_Dados
1267:             loc_nRegAnterior = RECNO("cursor_4c_Dados")
1268: 
1269:             LOCATE FOR UPPER(ALLTRIM(NVL(cursor_4c_Dados.cods, ""))) == UPPER(loc_cCodigo)
1270:             loc_lAchou = FOUND()
1271: 
1272:             IF !loc_lAchou
1273:                 *-- Nao achou: devolve o ponteiro para onde estava (o legado
1274:                 *-- nao esvazia nem reordena a lista quando a busca falha).
1275:                 IF BETWEEN(loc_nRegAnterior, 1, RECCOUNT("cursor_4c_Dados"))
1276:                     GO loc_nRegAnterior IN cursor_4c_Dados
1277:                 ENDIF
1278:             ENDIF
1279: 
1280:             THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
1281:         ENDIF
1282: 
1283:         RETURN loc_lAchou
1284:     ENDPROC
1285: 
1286:     *===========================================================================
1287:     * BtnSalvarClick - Confirmar (Grupo_Salva.Salva no legado): grava
1288:     * Codigo/Descricao + a marcacao de niveis (cursor_4c_Niveis -> XML em
1289:     * this_cNivel, montado dentro de Inserir()/Atualizar() do BO). Sem
1290:     * ELSE (regra #20 - BusinessBase.Salvar() ja chama ExibirFalha em toda
1291:     * falha de validacao/gravacao).
1292:     * PUBLIC: BINDEVENT requer metodo publico.
1293:     *===========================================================================
1294:     PROCEDURE BtnSalvarClick()
1295:         LOCAL loc_cCodBusca, loc_lResultado
1296:         loc_lResultado = .F.
1297: 
1298:         TRY
1299:             *-- Modo BUSCAR (PROCURAR do legado): o Salva.Click do SCX so valida
1300:             *-- e grava em INSERIR/ALTERAR; nos outros modos cai direto no
1301:             *-- DoDefault (que dispara msv_procurar) + mAtivaPagina1. Aqui:
1302:             *-- volta para a Lista e reposiciona no codigo digitado.
1303:             *-- IF/ELSE (sem RETURN antecipado): RETURN dentro de TRY dispara

*-- Linhas 1364 a 1380:
1364:     PROCEDURE Destroy()
1365:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1366:             THIS.this_oBusinessObject = .NULL.
1367:         ENDIF
1368: 
1369:         IF USED("cursor_4c_Dados")
1370:             USE IN cursor_4c_Dados
1371:         ENDIF
1372: 
1373:         IF USED("cursor_4c_Niveis")
1374:             USE IN cursor_4c_Niveis
1375:         ENDIF
1376: 
1377:         DODEFAULT()
1378:     ENDPROC
1379: 
1380: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigLcNv2BO.prg):
*====================================================================
* SigLcNv2BO.prg
*
* Business Object para Cadastro de Nivel de Localizacao
* Tabela principal: SigLcNv2 (cidchaves PK Fortyus, cods chave de negocio)
* Nivel (text) guarda em XML os registros marcados de SigLcNv1
* (fCursorToXml/fXmlToCursor - ver MontaGradeNivel no form)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcNv2BO AS BusinessBase

    *-- Propriedades da entidade (SigLcNv2)
    this_cCidchaves = ""   && cidchaves char(20) - PK tecnica (UUID fUniqueIds)
    this_cCods      = ""   && cods char(2)       - codigo
    this_cDescs     = ""   && descs char(20)     - descricao
    this_cNivel     = ""   && nivel text         - XML dos niveis marcados (CrSigLcNv1)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigLcNv2"
        THIS.this_cCampoChave = "cidchaves"
        RETURN .T.
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidchaves)
    ENDPROC

    *====================================================================
    * LimparDados - Limpa propriedades da entidade (chamado por
    * NovoRegistro/CancelarEdicao da BusinessBase). Sem este override,
    * this_cCidchaves/this_cNivel de um registro anterior (Alterar/
    * Visualizar) vazam para o proximo Incluir.
    *====================================================================
    PROCEDURE LimparDados()
        DODEFAULT()
        THIS.this_cCidchaves = ""
        THIS.this_cCods      = ""
        THIS.this_cDescs     = ""
        THIS.this_cNivel     = ""
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Mapeia campos do cursor crSigLcNv2 para as
    * propriedades do BO
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidchaves = NVL(cidchaves, "")
            THIS.this_cCods      = NVL(cods, "")
            THIS.this_cDescs     = NVL(descs, "")
            THIS.this_cNivel     = NVL(nivel, "")
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * ValidarDados - Transcrito de Pagina.Dados.Grupo_Salva.Salva.Click
    * (SIGLCNV2.SCX):
    *   1) Codigo obrigatorio ("Codigo Invalido!!!")
    *   2) Descricao obrigatoria ("Descricao Invalida!!!")
    *   3) Em INSERIR, nao pode existir outro registro com o mesmo Codigo
    *      (lcQuery "Select Cods From SigLcNv2 Where Cods = ...")
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cSQL, loc_nResultado
        loc_lValido = .T.

        IF EMPTY(ALLTRIM(THIS.this_cCods))
            THIS.this_cMensagemErro = "C" + CHR(243) + "digo Inv" + CHR(225) + "lido!!!"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND EMPTY(ALLTRIM(THIS.this_cDescs))
            THIS.this_cMensagemErro = "Descri" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND THIS.this_lNovoRegistro
            TRY
                loc_cSQL = "SELECT Cods FROM SigLcNv2 WHERE Cods = " + EscaparSQL(ALLTRIM(THIS.this_cCods))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Duplicata")

                IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Duplicata") > 0
                    THIS.this_cMensagemErro = "C" + CHR(243) + "digo J" + CHR(225) + " Cadastrado!!!"
                    loc_lValido = .F.
                ENDIF
            CATCH TO loc_oErro
                THIS.this_cMensagemErro = loc_oErro.Message
                loc_lValido = .F.
            ENDTRY

            IF USED("cursor_4c_Duplicata")
                USE IN cursor_4c_Duplicata
            ENDIF
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *====================================================================
    * MontarXMLNiveis - Serializa cursor_4c_Niveis (grade de marcacao da
    * Page2, montada por CarregarGradeNiveis) para this_cNivel. Transcrito
    * de Pagina.Dados.Grupo_Salva.Salva.Click (SIGLCNV2.SCX):
    *   Replace all PkChaves With lcChaves in CrSigLcNv1
    *   = fCursorToXml('CrSigLcNv1', @lcXML, .f., .f., 0)
    * CURSORTOXML com SCHEMA (nSchemaFlag=1): sem schema, XMLTOCURSOR
    * (fxmltocursor.prg, regra #27) infere tipo pelo conteudo e estraga
    * zero a esquerda / vira Logico - quem grava tem de gravar com schema.
    *====================================================================
    PROTECTED PROCEDURE MontarXMLNiveis()
        LOCAL loc_cXML
        loc_cXML = ""

        IF USED("cursor_4c_Niveis")
            SELECT cursor_4c_Niveis
            REPLACE ALL pkchaves WITH PADR(THIS.this_cCidchaves, 20)
            GO TOP
            CURSORTOXML("cursor_4c_Niveis", "loc_cXML", 1, 512, 1, "SchNiveis")
        ENDIF

        THIS.this_cNivel = loc_cXML
    ENDPROC

    *====================================================================
    * Inserir - INSERT em SigLcNv2. Gera cidchaves via fUniqueIds()
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cCidchaves = fUniqueIds()
            THIS.MontarXMLNiveis()

            loc_cSQL = "INSERT INTO SigLcNv2 (cidchaves, cods, descs, nivel) VALUES (" + ;
                EscaparSQL(THIS.this_cCidchaves)      + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCods))  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cDescs)) + ", " + ;
                EscaparSQL(THIS.this_cNivel)          + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE em SigLcNv2 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.MontarXMLNiveis()

            loc_cSQL = "UPDATE SigLcNv2 SET" + ;
                " cods = "  + EscaparSQL(ALLTRIM(THIS.this_cCods))  + "," + ;
                " descs = " + EscaparSQL(ALLTRIM(THIS.this_cDescs)) + "," + ;
                " nivel = " + EscaparSQL(THIS.this_cNivel) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - DELETE em SigLcNv2 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigLcNv2 WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao excluir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Lista registros no cursor_4c_Dados (grid da Lista).
    * Fiel ao legado (AddCursor), ordenado por Cods (campo de
    * busca/procura - getCods.plprocurar = .T., msv_procurar faz
    * LocateCursor por Cods). Nivel (memo XML) nao entra na lista.
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs FROM SigLcNv2"

            IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY cods"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega um registro pela chave primaria
    * (cidchaves). Inclui Nivel (XML das marcas de SigLcNv1) para
    * reconstruir a grade de marcacao no form.
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCidchaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs, nivel FROM SigLcNv2" + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(par_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
                loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                THIS.this_lNovoRegistro = .F.
            ENDIF

            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarGradeNiveis - Monta cursor_4c_Niveis com TODOS os niveis
    * de SigLcNv1 (Marcas=0) e sobrepoe as marcas gravadas em
    * this_cNivel (XML). Transcrito de montagradenivel +
    * Pagina.Lista.Grupo_op.Click (SIGLCNV2.SCX):
    *   Select 0 as Marcas, Cods, Descs, cidchaves, Space(20) as PkChaves
    *       from SigLcNv1
    *   (If Not Empty(Nivel)) fXmlToCursor + Update ... Set Marcas Where Cods
    * Chamado pelo Form ao entrar na Page2 (Incluir/Alterar/Visualizar).
    *====================================================================
    PROCEDURE CarregarGradeNiveis()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cCods, loc_lMarcado
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT CAST(0 AS INT) AS Marcas, cods, descs, cidchaves," + ;
                " CAST(SPACE(20) AS CHAR(20)) AS pkchaves FROM SigLcNv1 ORDER BY cods"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_NiveisSQL")

            IF loc_nResultado >= 0
                *-- Cursor de SQL pass-through nasce SOMENTE-LEITURA: o
                *-- CheckBox da Column3 (Marcas) renderiza mas a celula nunca
                *-- entra em edicao, e o UPDATE das marcas abaixo, o REPLACE
                *-- do toggle (ChkNivelKeyPress) e o REPLACE ALL de pkchaves
                *-- em MontarXMLNiveis estourariam "cursor is read-only".
                *-- Converter para cursor LOCAL READWRITE (a grade eh
                *-- desvinculada pelo Form ANTES desta chamada, senao fechar
                *-- o alias destruiria o chk_4c_Check1 da Column3).
                IF USED("cursor_4c_Niveis")
                    USE IN cursor_4c_Niveis
                ENDIF

                SELECT * FROM cursor_4c_NiveisSQL ;
                    INTO CURSOR cursor_4c_Niveis READWRITE

                IF USED("cursor_4c_NiveisSQL")
                    USE IN cursor_4c_NiveisSQL
                ENDIF

                IF !EMPTY(ALLTRIM(NVL(THIS.this_cNivel, ""))) ;
                    AND fXmlToCursor(THIS.this_cNivel, "cursor_4c_NiveisAux", .F.) >= 0 ;
                    AND USED("cursor_4c_NiveisAux")

                    SELECT cursor_4c_NiveisAux
                    SCAN
                        loc_cCods = PADR(NVL(cursor_4c_NiveisAux.Cods, ""), 2)

                        IF VARTYPE(cursor_4c_NiveisAux.Marcas) = "L"
                            loc_lMarcado = cursor_4c_NiveisAux.Marcas
                        ELSE
                            loc_lMarcado = (NVL(cursor_4c_NiveisAux.Marcas, 0) <> 0)
                        ENDIF

                        IF loc_lMarcado
                            UPDATE cursor_4c_Niveis SET Marcas = 1 WHERE cods = m.loc_cCods
                        ENDIF

                        SELECT cursor_4c_NiveisAux
                    ENDSCAN
                ENDIF

                IF USED("cursor_4c_NiveisAux")
                    USE IN cursor_4c_NiveisAux
                ENDIF

                SELECT cursor_4c_Niveis
                GO TOP
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao carregar n" + CHR(237) + "veis:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar n" + CHR(237) + "veis:" + CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_NiveisAux")
                USE IN cursor_4c_NiveisAux
            ENDIF
            IF USED("cursor_4c_NiveisSQL")
                USE IN cursor_4c_NiveisSQL
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

