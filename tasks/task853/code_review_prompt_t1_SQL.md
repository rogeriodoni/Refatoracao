# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (3)
- [GRID-SQL] Campo 'cods' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'descs' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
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
  ControlSource = "crSigLcNv4.Descs"
  DeleteMark = .F.
  Column2.ControlSource = ""
  ControlSource = "crSigLcNv4.Cods"
lnOldSel = Select()
Select CrSigLcNv3
Select Marcas, Cods, Descs From CrSigLcNv3 Where 1=0 Into Cursor CrAux ReadWrite
Select CrSigLcNv4				
	Select CrAux
		Update CrSigLcNv3 set Marcas =  CrAux.Marcas Where Cods = CrAux.Cods
		Select CrAux	
Select CrSigLcNv3
Select(lnOldSel)
lcQuery = [Select 0 as Marcas, Cods, Descs, cidchaves, Space(20) as PkChaves from SigLcNv3 ]
Thisform.poDatamgr.SqlExecute(lcQuery,[crSigLcNv3])
	.column1.ControlSource = [crSigLcNv3.Descs]
	.column2.ControlSource = [crSigLcNv3.Cods]
	.column3.ControlSource = [crSigLcNv3.Marcas]
		lcQuery = [Select Cods ] + ;
				    [From SigLcNv4 ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalBus]) < 1)
	Select CrSigLcNv3
	Select CrSigLcNv4

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcNv4.prg) - TRECHOS RELEVANTES PARA PASS SQL (1240 linhas total):

*-- Linhas 350 a 368:
350:             .HighlightBackColor = RGB(255, 255, 255)
351:             .HighlightForeColor = RGB(15, 41, 104)
352:             .HighlightStyle     = 2
353:             .DeleteMark         = .F.
354:             .RecordMark         = .F.
355:             .RowHeight          = 16
356:             .ScrollBars         = 2
357:             .GridLines          = 3
358:             .Visible            = .T.
359:         ENDWITH
360:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
361: 
362:         THIS.TornarControlesVisiveis(loc_oPagina)
363:     ENDPROC
364: 
365:     *===========================================================================
366:     * ConfigurarPaginaDados - Estrutura base da Page2 (Dados)
367:     * Cabecalho + container de botoes de acao (vazio - botoes/campos em fases futuras)
368:     *===========================================================================

*-- Linhas 566 a 605:
566:         ENDWITH
567: 
568:         *-- Grid de niveis de localizacao (grdNivel do legado) - marcacao via
569:         *-- checkbox das linhas de SigLcNv3. Posicao transcrita do SCX
570:         *-- (Top=190/Left=357 +29 compensacao). RecordSource/ControlSource
571:         *-- NAO sao ligados aqui (regra #41: o cursor_4c_Niveis so existe
572:         *-- apos BO.CarregarGradeNiveis, chamado por THIS.VincularGradeNiveis()
573:         *-- ao entrar em Incluir/Alterar/Visualizar) - aqui so a estrutura
574:         *-- estatica das colunas.
575:         loc_oPagina.AddObject("grd_4c_Nivel", "Grid")
576:         loc_oPagina.grd_4c_Nivel.ColumnCount = 3
577:         WITH loc_oPagina.grd_4c_Nivel
578:             .Top                = 219
579:             .Left               = 357
580:             .Width              = 320
581:             .Height             = 387
582:             .FontName           = "Verdana"
583:             .FontSize           = 8
584:             .ForeColor          = RGB(90, 90, 90)
585:             .BackColor          = RGB(255, 255, 255)
586:             .GridLineColor      = RGB(238, 238, 238)
587:             .HighlightBackColor = RGB(255, 255, 255)
588:             .HighlightForeColor = RGB(15, 41, 104)
589:             .HighlightStyle     = 2
590:             .DeleteMark         = .F.
591:             .RecordMark         = .F.
592:             .RowHeight          = 16
593:             .ScrollBars         = 2
594:             .GridLines          = 3
595:             .Visible            = .T.
596:         ENDWITH
597: 
598:         *-- Column1 (Localizacao/descs) e Column2 (Codigo/cods) somente leitura
599:         *-- (legado: Column1.Text1.When / Column2.Text1.When = Return .F.)
600:         loc_oPagina.grd_4c_Nivel.Column1.ReadOnly = .T.
601:         loc_oPagina.grd_4c_Nivel.Column2.ReadOnly = .T.
602: 
603:         *-- Column3 (Marcas) - checkbox de marcacao (regra #18: AddObject +
604:         *-- CurrentControl + Sparse=.F. + ReadOnly=.F. DEPOIS do Grid.ReadOnly).
605:         *-- A criacao, as propriedades e os 4 BINDEVENT ficam no instalador

*-- Linhas 637 a 676:
637:             ENDIF
638:         ENDFOR
639:     ENDPROC
640: 
641:     *===========================================================================
642:     * CarregarLista - Popula cursor_4c_Dados (SigLcNv4BO.Buscar) e liga o
643:     * Grid da Page1. ControlSource/Header APOS RecordSource (regras #41/#48:
644:     * ligar antes do cursor existir estoura "Alias is not found" no Init; o
645:     * RecordSource reseta Header/ControlSource atribuidos antes dele).
646:     *===========================================================================
647:     PROCEDURE CarregarLista()
648:         LOCAL loc_lResultado, loc_oGrid
649:         loc_lResultado = .F.
650: 
651:         TRY
652:             IF !THIS.this_oBusinessObject.Buscar("")
653:                 loc_lResultado = .F.
654:             ELSE
655:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
656: 
657:                 loc_oGrid.ColumnCount  = 2
658:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
659: 
660:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.cods"
661:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"
662: 
663:                 loc_oGrid.Column1.Width = 80
664:                 loc_oGrid.Column2.Width = 795
665: 
666:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
667:                 loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
668: 
669:                 THIS.FormatarGridLista(loc_oGrid)
670:                 loc_lResultado = .T.
671:             ENDIF
672: 
673:         CATCH TO loException
674:             MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
675:                 "Linha: " + TRANSFORM(loException.LineNo), ;
676:                 "FormSigLcNv4.CarregarLista")

*-- Linhas 694 a 716:
694:                 "FormSigLcNv4.FormatarGridLista")
695:         ENDTRY
696:     ENDPROC
697: 
698:     *===========================================================================
699:     * VincularGradeNiveis - Popula cursor_4c_Niveis (BO.CarregarGradeNiveis,
700:     * que ja mescla this_cNivel/XML nas marcas) e liga o Grid de niveis de
701:     * localizacao (SigLcNv3) da Page2. RecordSource/ControlSource/Header SO
702:     * depois de o cursor existir (regra #41) - por isso nao entra em
703:     * ConfigurarPaginaDados. Chamado por BtnIncluirClick/BtnAlterarClick/
704:     * BtnVisualizarClick/BtnBuscarClick, sempre com a Page2 ja ativa.
705:     *===========================================================================
706:     PROCEDURE VincularGradeNiveis()
707:         LOCAL loc_lResultado, loc_oGrid
708:         loc_lResultado = .F.
709: 
710:         TRY
711:             loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel
712: 
713:             *-- Desvincula a grade ANTES de o BO derrubar/recriar o cursor
714:             *-- (legado: "This.parent.parent.Dados.grdNivel.RecordSource = []").
715:             *-- Fechar (USE IN) o alias que eh RecordSource de um Grid ARRASA a
716:             *-- celula da coluna: medido no VFP9 em 2026-12-09, ColumnCount e o

*-- Linhas 725 a 749:
725: 
726:             IF !THIS.this_oBusinessObject.CarregarGradeNiveis()
727:                 loc_lResultado = .F.
728:             ELSE
729:                 loc_oGrid.ColumnCount  = 3
730:                 loc_oGrid.RecordSource = "cursor_4c_Niveis"
731: 
732:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Niveis.descs"
733:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Niveis.cods"
734:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Niveis.marcas"
735: 
736:                 loc_oGrid.Column1.Width = 190
737:                 loc_oGrid.Column2.Width = 60
738:                 loc_oGrid.Column3.Width = 50
739: 
740:                 loc_oGrid.Column1.Header1.Caption = "Localiza" + CHR(231) + CHR(227) + "o"
741:                 loc_oGrid.Column2.Header1.Caption = "C" + CHR(243) + "digo"
742:                 loc_oGrid.Column3.Header1.Caption = ""
743: 
744:                 *-- Repoe a celula da Column3 (CurrentControl/Sparse) e, se o
745:                 *-- USE IN do BO tiver levado o objeto, recria o checkbox com
746:                 *-- os 4 BINDEVENT do legado.
747:                 THIS.GarantirCheckBoxNivel()
748: 
749:                 *-- Column3.ReadOnly: so marca em INCLUIR/ALTERAR (legado:

*-- Linhas 767 a 791:
767: 
768:     *===========================================================================
769:     * GarantirCheckBoxNivel - Instalador IDEMPOTENTE do CheckBox de marcacao
770:     * da Column3 da grade de niveis (legado: grdNivel.Column3.Check1).
771:     * Chamado em DOIS pontos: na criacao (ConfigurarPaginaDados) e a cada
772:     * revinculo (VincularGradeNiveis) - o BO derruba e recria cursor_4c_Niveis,
773:     * e isso zera o CurrentControl da coluna (podendo levar tambem o objeto do
774:     * Column.AddObject), por isso a instalacao nao pode viver so na
775:     * configuracao. O PEMSTATUS eh o gate: AddObject repetido estouraria.
776:     * NAO atribuir .Value aqui: na 2a passada o ControlSource da coluna ja
777:     * esta ligado e a atribuicao gravaria na linha corrente do cursor.
778:     *===========================================================================
779:     PROTECTED PROCEDURE GarantirCheckBoxNivel()
780:         LOCAL loc_oColuna, loc_lNova
781: 
782:         loc_oColuna = THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel.Columns(3)
783:         loc_lNova   = !PEMSTATUS(loc_oColuna, "chk_4c_Check1", 5)
784: 
785:         IF loc_lNova
786:             loc_oColuna.AddObject("chk_4c_Check1", "CheckBox")
787: 
788:             WITH loc_oColuna.chk_4c_Check1
789:                 .Caption = ""
790:                 .Visible = .T.
791:             ENDWITH

*-- Linhas 868 a 888:
868:     ENDPROC
869: 
870:     *===========================================================================
871:     * FormParaBO - Override de FormBase (hook PROTECTED vazio). Transfere
872:     * os campos digitados da Page2 para o BO antes de Salvar(). A marcacao
873:     * dos niveis (cursor_4c_Niveis) ja esta no BO.MontarXMLNiveis(), chamada
874:     * internamente por Inserir()/Atualizar() - nao precisa repetir aqui.
875:     *===========================================================================
876:     PROTECTED PROCEDURE FormParaBO()
877:         LOCAL loc_oPagina
878:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
879: 
880:         THIS.this_oBusinessObject.this_cCodigo    = ALLTRIM(loc_oPagina.txt_4c_Codigo.Value)
881:         THIS.this_oBusinessObject.this_cDescricao = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)
882:     ENDPROC
883: 
884:     *===========================================================================
885:     * HabilitarCampos - Habilita/desabilita os campos editaveis da Page2.
886:     * Transcrito do When de cada campo (SIGLCNV4.SCX):
887:     *   getCods.When  = InList(pcEscolha,'INSERIR','PROCURAR')   (plprocurar=.T.)
888:     *   getDescs.When = generico fwget (plProcurar nao setado)  = InList(pcEscolha,'INSERIR','ALTERAR')

*-- Linhas 983 a 1005:
983:     *===========================================================================
984:     PROCEDURE BtnVisualizarClick()
985:         LOCAL loc_cChave
986:         loc_cChave = ""
987: 
988:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
989:             SELECT cursor_4c_Dados
990:             loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
991:         ENDIF
992: 
993:         IF EMPTY(loc_cChave)
994:             MsgAviso("Selecione um registro para visualizar.")
995:         ELSE
996:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
997:                 THIS.this_cModoAtual = "VISUALIZAR"
998:                 THIS.BOParaForm()
999:                 THIS.HabilitarCampos(.F.)
1000:                 THIS.AjustarBotoesPorModo()
1001:                 THIS.AlternarPagina(2)
1002:                 THIS.VincularGradeNiveis()
1003:                 THIS.FocarCampoInicial()
1004:             ENDIF
1005:         ENDIF

*-- Linhas 1012 a 1034:
1012:     *===========================================================================
1013:     PROCEDURE BtnAlterarClick()
1014:         LOCAL loc_cChave
1015:         loc_cChave = ""
1016: 
1017:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1018:             SELECT cursor_4c_Dados
1019:             loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
1020:         ENDIF
1021: 
1022:         IF EMPTY(loc_cChave)
1023:             MsgAviso("Selecione um registro para alterar.")
1024:         ELSE
1025:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1026:                 THIS.this_oBusinessObject.EditarRegistro()
1027:                 THIS.this_cModoAtual = "ALTERAR"
1028:                 THIS.BOParaForm()
1029:                 THIS.HabilitarCampos(.T.)
1030:                 THIS.AjustarBotoesPorModo()
1031:                 THIS.AlternarPagina(2)
1032:                 THIS.VincularGradeNiveis()
1033:                 THIS.FocarCampoInicial()
1034:             ENDIF

*-- Linhas 1042 a 1065:
1042:     PROCEDURE BtnExcluirClick()
1043:         LOCAL loc_cChave, loc_cCodigo
1044:         loc_cChave  = ""
1045:         loc_cCodigo = ""
1046: 
1047:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1048:             SELECT cursor_4c_Dados
1049:             loc_cChave  = ALLTRIM(cursor_4c_Dados.cidchaves)
1050:             loc_cCodigo = ALLTRIM(cursor_4c_Dados.cods)
1051:         ENDIF
1052: 
1053:         IF EMPTY(loc_cChave)
1054:             MsgAviso("Selecione um registro para excluir.")
1055:         ELSE
1056:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
1057:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do n" + CHR(237) + "vel [" + loc_cCodigo + "]?", ;
1058:                     "Confirmar Exclus" + CHR(227) + "o")
1059:                     IF THIS.this_oBusinessObject.Excluir()
1060:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
1061:                         THIS.CarregarLista()
1062:                     ENDIF
1063:                 ENDIF
1064:             ENDIF
1065:         ENDIF

*-- Linhas 1094 a 1140:
1094:     ENDPROC
1095: 
1096:     *===========================================================================
1097:     * BtnSalvarClick - Confirma a acao atual (Pagina.Dados). Transcrito de
1098:     * Grupo_Salva.Salva.Click (SIGLCNV4.SCX): em modo PROCURAR nao grava -
1099:     * localiza o Codigo digitado em cursor_4c_Dados (msv_procurar faz
1100:     * LocateCursor por Cods) e volta para a Lista. Em INCLUIR/ALTERAR,
1101:     * valida e salva via BO.
1102:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1103:     *===========================================================================
1104:     PROCEDURE BtnSalvarClick()
1105:         LOCAL loc_cCodigo
1106: 
1107:         IF THIS.this_cModoAtual == "PROCURAR"
1108:             loc_cCodigo = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c_Codigo.Value)
1109: 
1110:             *-- Busca por exemplo NAO grava: desfaz o NovoRegistro() que
1111:             *-- BtnBuscarClick usou so para limpar a ficha, senao o BO fica
1112:             *-- com this_lEmEdicao = .T. depois de uma simples consulta.
1113:             THIS.this_oBusinessObject.CancelarEdicao()
1114:             THIS.AlternarPagina(1)
1115: 
1116:             IF !EMPTY(loc_cCodigo) AND USED("cursor_4c_Dados")
1117:                 SELECT cursor_4c_Dados
1118:                 LOCATE FOR ALLTRIM(cods) == loc_cCodigo
1119: 
1120:                 *-- LOCATE que nao acha deixa o ponteiro em EOF() e a grade
1121:                 *-- aparece VAZIA - o usuario leria isso como "a lista sumiu".
1122:                 *-- Nao achar nao eh erro (regra #50): volta para o topo e a
1123:                 *-- lista inteira continua a vista.
1124:                 IF !FOUND()
1125:                     GO TOP IN cursor_4c_Dados
1126:                 ENDIF
1127: 
1128:                 THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
1129:             ENDIF
1130: 
1131:             RETURN
1132:         ENDIF
1133: 
1134:         IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
1135:             RETURN
1136:         ENDIF
1137: 
1138:         THIS.FormParaBO()
1139: 
1140:         IF THIS.this_oBusinessObject.Salvar()

*-- Linhas 1151 a 1169:
1151:     * BO.CancelarEdicao(). Sem ele o BO fica com this_lEmEdicao = .T. e
1152:     * this_lNovoRegistro preso do fluxo anterior.
1153:     * O modo e o recarregamento da lista moram em AlternarPagina(1) (regra
1154:     * #40, o FUNIL de volta) - repetir aqui dispararia um 2o SQLEXEC.
1155:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1156:     *===========================================================================
1157:     PROCEDURE BtnCancelarClick()
1158:         THIS.this_oBusinessObject.CancelarEdicao()
1159:         THIS.AlternarPagina(1)
1160:     ENDPROC
1161: 
1162:     *===========================================================================
1163:     * ChkNivelClick - Suprime o toggle nativo (legado: Column3.Check1.Click =
1164:     * NoDefault). Sem este handler o valor pode alternar duas vezes e nada
1165:     * muda na tela.
1166:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1167:     *===========================================================================
1168:     PROCEDURE ChkNivelClick()
1169:         NODEFAULT

*-- Linhas 1202 a 1240:
1202:     PROCEDURE ChkNivelKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1203:         LOCAL loc_nMarca
1204: 
1205:         IF INLIST(par_nKeyCode, 13, 32) ;
1206:                 AND INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR") ;
1207:                 AND USED("cursor_4c_Niveis") AND !EOF("cursor_4c_Niveis")
1208: 
1209:             loc_nMarca = IIF(cursor_4c_Niveis.Marcas = 0, 1, 0)
1210:             REPLACE cursor_4c_Niveis.Marcas WITH loc_nMarca IN cursor_4c_Niveis
1211: 
1212:             THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel.Refresh()
1213:             NODEFAULT
1214:         ENDIF
1215:     ENDPROC
1216: 
1217:     *===========================================================================
1218:     * Destroy - Libera recursos ao fechar o formulario
1219:     *===========================================================================
1220:     PROCEDURE Destroy()
1221:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1222:             THIS.this_oBusinessObject = .NULL.
1223:         ENDIF
1224: 
1225:         IF USED("cursor_4c_Dados")
1226:             USE IN cursor_4c_Dados
1227:         ENDIF
1228: 
1229:         IF USED("cursor_4c_Carrega")
1230:             USE IN cursor_4c_Carrega
1231:         ENDIF
1232: 
1233:         IF USED("cursor_4c_Niveis")
1234:             USE IN cursor_4c_Niveis
1235:         ENDIF
1236: 
1237:         DODEFAULT()
1238:     ENDPROC
1239: 
1240: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigLcNv4BO.prg):
*====================================================================
* SigLcNv4BO.prg
*
* Business Object para Nivel de Localizacao (Cadastro de Nivel de
* Localizacao - legado SIGLCNV4)
* Tabela principal: SigLcNv4 (cidchaves PK)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcNv4BO AS BusinessBase

	*-- Propriedades da entidade (tabela: SigLcNv4)
	this_cCidChaves   = ""   && cidchaves char(20) - PK (ID unico gerado por fUniqueIds)
	this_cCodigo      = ""   && cods char(4)       - Codigo do Nivel de Localizacao
	this_cDescricao   = ""   && descs char(20)     - Descricao do Nivel de Localizacao
	this_cNivel       = ""   && nivel text (memo)  - XML com os registros de SigLcNv3 marcados (Marcas) para este Nivel

	*====================================================================
	* Init - Inicializa Business Object
	*====================================================================
	PROCEDURE Init()
		DODEFAULT()
		THIS.this_cTabela     = "SigLcNv4"
		THIS.this_cCampoChave = "cidchaves"
		RETURN .T.
	ENDPROC

	*====================================================================
	* ObterChavePrimaria - Retorna chave primaria para auditoria
	*====================================================================
	PROTECTED PROCEDURE ObterChavePrimaria()
		RETURN ALLTRIM(THIS.this_cCidChaves)
	ENDPROC

	*====================================================================
	* LimparDados - Limpa propriedades da entidade (chamado por
	* NovoRegistro/CancelarEdicao da BusinessBase). Sem este override,
	* this_cCidChaves/this_cNivel de um registro anterior (Alterar/
	* Visualizar) vazam para o proximo Incluir.
	*====================================================================
	PROCEDURE LimparDados()
		DODEFAULT()
		THIS.this_cCidChaves = ""
		THIS.this_cCodigo    = ""
		THIS.this_cDescricao = ""
		THIS.this_cNivel     = ""
	ENDPROC

	*====================================================================
	* ValidarDados - Transcrito de Pagina.Dados.Grupo_Salva.Salva.Click
	* (SIGLCNV4.SCX):
	*   1) Codigo obrigatorio ("Codigo Invalido!!!")
	*   2) Descricao obrigatoria ("Descricao Invalida!!!")
	*   3) Em INSERIR, nao pode existir outro registro com o mesmo Codigo
	*      (lcQuery "Select Cods From SigLcNv4 Where Cods = ...")
	*====================================================================
	PROCEDURE ValidarDados()
		LOCAL loc_lValido, loc_cSQL, loc_nResultado
		loc_lValido = .T.

		IF EMPTY(ALLTRIM(THIS.this_cCodigo))
			THIS.this_cMensagemErro = "C" + CHR(243) + "digo Inv" + CHR(225) + "lido!!!"
			loc_lValido = .F.
		ENDIF

		IF loc_lValido AND EMPTY(ALLTRIM(THIS.this_cDescricao))
			THIS.this_cMensagemErro = "Descri" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
			loc_lValido = .F.
		ENDIF

		IF loc_lValido AND THIS.this_lNovoRegistro
			TRY
				loc_cSQL = "SELECT cidchaves FROM SigLcNv4 WHERE RTRIM(cods) = " + ;
				           EscaparSQL(ALLTRIM(THIS.this_cCodigo))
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
	* MarcaNivelComoNumero / CodigoNivelComoTexto - leitura TIPO-SEGURA das
	* colunas que voltam do fXmlToCursor.
	*
	* O XMLTOCURSOR nativo INFERE o tipo quando o XML nao traz schema XSD.
	* MEDIDO no VFP9 em 2026-11-08 (automation\medir_xml_schema.prg), com
	* origem Cods C(2) = "01" / Marcas N(1) = 1:
	*
	*   XML COM schema -> Marcas = N , Cods = C "01"   (fiel)
	*   XML SEM schema -> Marcas = L , Cods = N  1     (estragado)
	*
	* Quem grava sempre passa cSchemaName (MontarXMLNiveis), entao o caso
	* normal eh o da 1a linha e a semantica destes helpers eh identica a de
	* ler a coluna direto. Eles existem para que UM registro antigo sem
	* schema nao derrube a tela toda: sem eles, PADR() sobre Cods numerico
	* estoura erro 11 e "Marcas <> 0" sobre Logico estoura
	* "Operator/operand type mismatch". Mesmo par de helpers do
	* SigOpLclBO (MarcaComoNumero/ComoTexto), aqui com a reposicao do zero
	* a esquerda, que la nao cabia.
	*====================================================================
	PROTECTED PROCEDURE MarcaNivelComoNumero(par_uValor)
		LOCAL loc_nMarca, loc_cTipo

		loc_nMarca = 0
		loc_cTipo  = VARTYPE(par_uValor)

		DO CASE
			CASE ISNULL(par_uValor)
				loc_nMarca = 0
			CASE loc_cTipo = "N"
				loc_nMarca = IIF(par_uValor <> 0, 1, 0)
			CASE loc_cTipo = "L"
				loc_nMarca = IIF(par_uValor, 1, 0)
			CASE loc_cTipo = "C"
				*-- "1"/"S"/"T"/".T." contam como marcado
				loc_nMarca = IIF(INLIST(UPPER(LEFT(ALLTRIM(par_uValor) + " ", 1)), "1", "S", "T"), 1, 0)
			OTHERWISE
				loc_nMarca = 0
		ENDCASE

		RETURN loc_nMarca
	ENDPROC

	*-- Devolve o codigo do nivel no formato da coluna SigLcNv3.cods:
	*-- char(2) com zero a esquerda, pronto para comparar no WHERE.
	PROTECTED PROCEDURE CodigoNivelComoTexto(par_uValor)
		LOCAL loc_cTexto, loc_cTipo

		loc_cTexto = ""
		loc_cTipo  = VARTYPE(par_uValor)

		DO CASE
			CASE ISNULL(par_uValor)
				loc_cTexto = ""
			CASE loc_cTipo = "C"
				loc_cTexto = ALLTRIM(par_uValor)
			CASE loc_cTipo = "N"
				*-- XML sem schema leu "01" como 1: repoe o zero usando a
				*-- largura REAL da coluna (char(2)), nao um palpite
				loc_cTexto = PADL(ALLTRIM(TRANSFORM(par_uValor)), 2, "0")
			CASE loc_cTipo = "L"
				loc_cTexto = IIF(par_uValor, "1", "0")
			OTHERWISE
				loc_cTexto = ""
		ENDCASE

		RETURN PADR(loc_cTexto, 2)
	ENDPROC

	*====================================================================
	* MontarXMLNiveis - Serializa cursor_4c_Niveis (grade de marcacao da
	* Page2, montada por CarregarGradeNiveis) para this_cNivel. Transcrito
	* de Pagina.Dados.Grupo_Salva.Salva.Click (SIGLCNV4.SCX):
	*   Replace all PkChaves With lcChaves in CrSigLcNv3
	*   = fCursorToXml('CrSigLcNv3', @lcXML, .f., .f., 0)
	* CURSORTOXML(alias, cVar, nOutputFormat, nFlags, nRecords, cSchemaName):
	* o 6o argumento eh o que garante o schema - sem ele o XMLTOCURSOR
	* (fxmltocursor.prg, regra #27) infere tipo pelo conteudo e estraga
	* zero a esquerda / vira Logico. Quem grava tem de gravar com schema.
	*
	* nFlags = 0 e nRecords = 0 sao OBRIGATORIOS. MEDIDO no VFP9 em
	* 2026-12-09 (automation\medir_cursortoxml_flags.prg), cursor de 3 linhas:
	*
	*   nFlags  nRecords  resultado
	*   ------  --------  -----------------------------------------
	*   512     0 ou 1    len = 0  -> XML **VAZIO**, nada eh gravado
	*     0        1      344 chars, **1 linha** so
	*     0        0      658 chars, 3 linhas, schema OK, round-trip
	*                     pelo proprio fXmlToCursor devolve N/C fieis
	*
	* Ou seja: nFlags = 512 faz a funcao devolver string vazia em
	* silencio - compila limpo, nao estoura, e a marcacao de niveis do
	* usuario NUNCA chega ao banco (a coluna <nivel> fica em branco).
	*====================================================================
	PROTECTED PROCEDURE MontarXMLNiveis()
		LOCAL loc_cXML
		loc_cXML = ""

		IF USED("cursor_4c_Niveis")
			SELECT cursor_4c_Niveis
			REPLACE ALL pkchaves WITH PADR(THIS.this_cCidChaves, 20)
			GO TOP
			CURSORTOXML("cursor_4c_Niveis", "loc_cXML", 1, 0, 0, "SchNiveis")

			*-- A atribuicao fica DENTRO do IF: com o cursor fechado,
			*-- escrever "" aqui faria o UPDATE de Atualizar() APAGAR o
			*-- XML ja gravado do registro (perda silenciosa).
			THIS.this_cNivel = loc_cXML
		ENDIF
	ENDPROC

	*====================================================================
	* CarregarGradeNiveis - Monta cursor_4c_Niveis com TODOS os niveis
	* de SigLcNv3 (Marcas=0) e sobrepoe as marcas gravadas em
	* this_cNivel (XML). Transcrito de montagradenivel +
	* Pagina.Lista.Grupo_op.Click (SIGLCNV4.SCX):
	*   Select 0 as Marcas, Cods, Descs, cidchaves, Space(20) as PkChaves
	*       from SigLcNv3
	*   (If Not Empty(Nivel)) fXmlToCursor + Update ... Set Marcas Where Cods
	* Chamado pelo Form ao entrar na Page2 (Incluir/Alterar/Visualizar).
	*====================================================================
	PROCEDURE CarregarGradeNiveis()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cCods, loc_lMarcado
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT CAST(0 AS INT) AS Marcas, cods, descs, cidchaves," + ;
				" CAST(SPACE(20) AS CHAR(20)) AS pkchaves FROM SigLcNv3 ORDER BY cods"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_NiveisSQL")

			IF loc_nResultado >= 0
				*-- Cursor de SQL pass-through nasce SOMENTE-LEITURA: converter
				*-- para cursor LOCAL READWRITE (a grade eh desvinculada pelo
				*-- Form ANTES desta chamada, senao fechar o alias destruiria
				*-- o chk_4c_Check1 da Column3).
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
						*-- Cods/Marcas chegam com o tipo que o XML ditou. Um
						*-- registro cujo <nivel> foi gravado SEM schema volta
						*-- com Cods NUMERICO (medido em
						*-- automation\medir_xml_schema.prg, 2026-11-08) - e
						*-- PADR() com argumento numerico estoura erro 11
						*-- ("Function argument value, type, or count is
						*-- invalid") e ABORTA Alterar/Visualizar inteiro.
						*-- Aqui a largura do destino eh conhecida pelo schema
						*-- (SigLcNv3.cods = char(2)), entao repor o zero a
						*-- esquerda eh determinado, nao chute - ao contrario
						*-- do wrapper fxmltocursor.prg, que nao a conhece.
						loc_cCods = THIS.CodigoNivelComoTexto(cursor_4c_NiveisAux.Cods)
						loc_lMarcado = (THIS.MarcaNivelComoNumero(cursor_4c_NiveisAux.Marcas) <> 0)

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

	*====================================================================
	* Buscar - Carrega lista de niveis de localizacao no cursor_4c_Dados
	* (cursor so com cidchaves/cods/descs - nivel eh XML grande, nao entra
	* na grade de lista)
	*====================================================================
	PROCEDURE Buscar(par_cFiltro)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF EMPTY(par_cFiltro)
				loc_cSQL = "SELECT cidchaves, cods, descs" + ;
				           " FROM SigLcNv4" + ;
				           " ORDER BY cods"
			ELSE
				loc_cSQL = "SELECT cidchaves, cods, descs" + ;
				           " FROM SigLcNv4" + ;
				           " WHERE RTRIM(cods) = " + EscaparSQL(ALLTRIM(par_cFiltro)) + ;
				           " ORDER BY cods"
			ENDIF

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
			IF loc_nResultado >= 0
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao buscar n" + CHR(237) + "veis de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao buscar n" + CHR(237) + "veis de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarPorCodigo - Carrega um registro pelo cidchaves (PK)
	*====================================================================
	PROCEDURE CarregarPorCodigo(par_cCidChaves)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, cods, descs, nivel" + ;
			           " FROM SigLcNv4" + ;
			           " WHERE RTRIM(cidchaves) = " + EscaparSQL(ALLTRIM(par_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
			IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
				loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
				THIS.this_lNovoRegistro = .F.
			ENDIF

			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao carregar n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarDoCursor - Mapeia campos do cursor para propriedades do BO
	*====================================================================
	PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
		LOCAL loc_lSucesso
		loc_lSucesso = .F.

		IF USED(par_cAliasCursor)
			SELECT (par_cAliasCursor)
			THIS.this_cCidChaves = TratarNulo(cidchaves, "")
			THIS.this_cCodigo    = TratarNulo(cods, "")
			THIS.this_cDescricao = TratarNulo(descs, "")
			THIS.this_cNivel     = TratarNulo(nivel, "")
			loc_lSucesso = .T.
		ENDIF

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Inserir - INSERT na tabela SigLcNv4
	*
	* Regra do legado (Pagina.Dados.Grupo_Salva.Salva.Click): no INSERIR, o
	* codigo digitado nao pode repetir um ja cadastrado (cods nao eh PK -
	* a PK tecnica eh cidchaves - entao sem esta checagem o SQL Server
	* aceitaria duas linhas com o mesmo codigo).
	*====================================================================
	PROTECTED PROCEDURE Inserir()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.this_cCidChaves = LEFT(fUniqueIds(), 20)
			THIS.MontarXMLNiveis()

			loc_cSQL = "INSERT INTO SigLcNv4 (cidchaves, cods, descs, nivel)" + ;
			           " VALUES (" + ;
			           EscaparSQL(THIS.this_cCidChaves) + "," + ;
			           EscaparSQL(LEFT(ALLTRIM(THIS.this_cCodigo), 4)) + "," + ;
			           EscaparSQL(LEFT(ALLTRIM(THIS.this_cDescricao), 20)) + "," + ;
			           EscaparSQL(THIS.this_cNivel) + ;
			           ")"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("INSERT")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao inserir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao inserir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Atualizar - UPDATE na tabela SigLcNv4
	*====================================================================
	PROTECTED PROCEDURE Atualizar()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.MontarXMLNiveis()

			loc_cSQL = "UPDATE SigLcNv4 SET" + ;
			           " cods = " + EscaparSQL(LEFT(ALLTRIM(THIS.this_cCodigo), 4)) + "," + ;
			           " descs = " + EscaparSQL(LEFT(ALLTRIM(THIS.this_cDescricao), 20)) + "," + ;
			           " nivel = " + EscaparSQL(THIS.this_cNivel) + ;
			           " WHERE RTRIM(cidchaves) = " + EscaparSQL(ALLTRIM(THIS.this_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("UPDATE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao atualizar n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao atualizar n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* ExecutarExclusao - DELETE da tabela SigLcNv4
	*====================================================================
	PROTECTED PROCEDURE ExecutarExclusao()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "DELETE FROM SigLcNv4 WHERE RTRIM(cidchaves) = " + ;
			           EscaparSQL(ALLTRIM(THIS.this_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("DELETE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao excluir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao excluir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

ENDDEFINE

