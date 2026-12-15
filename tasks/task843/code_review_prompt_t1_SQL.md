# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (5)
- [GRID-SQL] Campo 'imps' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'ordems' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'descrs' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'fixos' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: NRELGERS, IMPS, ORDEMS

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
  ControlSource = "crSigFiRlg.ordems"
  ControlSource = "crSigFiRlg.nRecebes"
  ControlSource = "crSigFiRlg.nfixos"
  ControlSource = "crSigFiRlg.descrs"
  ControlSource = "crSigFiRlg.imps"
  ControlSource = "crSigFiRlg.Texto"
  ControlSource = "crSigFiRlg.Textor"
	lcQuery = [Select * From SigFiNal Where nRelGers = ] + Alltrim(Str(CrSigFiRlg.Ordems))
	ThisForm.Podatamgr.SqlExecute(lcQuery, [crTmpFinal]) 
select CrSigFiRlg
Select CrSigFiRlg
		Select CrSigFiRlg
	lcSql = [Select * From SigFiRlg Where Imps=']+lcImp+[' And Ordems = ]+Str(lnOrd,2)+[] +;
	If ThisForm.PodataMgr.SqlExecute(lcSql,'CrRelg') > 0 And (Reccount('CrRelg') > 0)

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSIGFIRLG.prg) - TRECHOS RELEVANTES PARA PASS SQL (1220 linhas total):

*-- Linhas 99 a 119:
99:         THIS.ConfigurarPaginaDados()
100:     ENDPROC
101: 
102:     *===========================================================================
103:     * ConfigurarPaginaLista - Configura Page1 com Grid e botoes CRUD completos
104:     * Colunas do grid: imps, ordems, descrs, fixos (cursor_4c_Dados do SIGFIRLGBO.Buscar)
105:     * Legado: pfSqlTabela(1).pColuna('Imps',...,'Impressora',160,.t.) / ('ordems',...,'Ordem',80,.t.)
106:     *         / ('descrs',...,'Descricao',337,.t.) / (Iif(nfixos=1,'SIM','NAO'),...,'Fixo',50,.t.)
107:     *===========================================================================
108:     PROTECTED PROCEDURE ConfigurarPaginaLista()
109:         LOCAL loc_oPagina
110:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
111: 
112:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
113: 
114:         *-- Container Cabecalho (cntSombra no legado)
115:         *-- Original: Top=1. Com compensacao +29: Top=31
116:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
117:         WITH loc_oPagina.cnt_4c_Cabecalho
118:             .Top         = 31
119:             .Left        = 0

*-- Linhas 349 a 402:
349:             .HighlightBackColor = RGB(255, 255, 255)
350:             .HighlightForeColor = RGB(15, 41, 104)
351:             .HighlightStyle     = 2
352:             .DeleteMark         = .F.
353:             .RecordMark         = .F.
354:             .RowHeight          = 16
355:             .ScrollBars         = 2
356:             .GridLines          = 3
357:             .Visible            = .T.
358:         ENDWITH
359:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
360: 
361:         THIS.TornarControlesVisiveis(loc_oPagina)
362:     ENDPROC
363: 
364:     *===========================================================================
365:     * CarregarLista - Carrega dados no grid da Page1
366:     * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
367:     * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
368:     *===========================================================================
369:     PROCEDURE CarregarLista()
370:         LOCAL loc_lResultado, loc_oGrid
371:         loc_lResultado = .F.
372: 
373:         TRY
374:             IF !THIS.this_oBusinessObject.Buscar("")
375:                 loc_lResultado = .F.
376:             ELSE
377:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
378: 
379:                 *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH per Problema 36)
380:                 loc_oGrid.ColumnCount = 4
381:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
382: 
383:                 *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
384:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.imps"
385:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.ordems"
386:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.descrs"
387:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.fixos"
388: 
389:                 loc_oGrid.Column1.Width = 160
390:                 loc_oGrid.Column2.Width = 80
391:                 loc_oGrid.Column3.Width = 337
392:                 loc_oGrid.Column4.Width = 50
393: 
394:                 *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
395:                 loc_oGrid.Column1.Header1.Caption = "Impressora"
396:                 loc_oGrid.Column2.Header1.Caption = "Ordem"
397:                 loc_oGrid.Column3.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
398:                 loc_oGrid.Column4.Header1.Caption = "Fixo"
399: 
400:                 THIS.FormatarGridLista(loc_oGrid)
401:                 loc_lResultado = .T.
402:             ENDIF

*-- Linhas 470 a 488:
470:     *===========================================================================
471:     * FormParaBO - Transfere os campos da Page2 para as propriedades do BO
472:     * Mapeamento DIRETO de OptionGroup.Value para nfixos/nrecebes (sem +1/-1,
473:     * conforme ControlSource do legado - ver comentarios em ConfigurarPaginaDados)
474:     *===========================================================================
475:     PROCEDURE FormParaBO()
476:         LOCAL loc_oPagina
477: 
478:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
479: 
480:         THIS.this_oBusinessObject.this_cImps     = ALLTRIM(loc_oPagina.cbo_4c_Impressora.Value)
481:         THIS.this_oBusinessObject.this_nOrdems   = loc_oPagina.txt_4c_Ordem.Value
482:         THIS.this_oBusinessObject.this_cDescrs   = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)
483:         THIS.this_oBusinessObject.this_nNfixos   = loc_oPagina.opt_4c_Fixo.Value
484:         THIS.this_oBusinessObject.this_nNrecebes = loc_oPagina.opt_4c_Recebimento.Value
485:         THIS.this_oBusinessObject.this_cTexto    = loc_oPagina.edt_4c_TextoFinanciamento.Value
486:         THIS.this_oBusinessObject.this_cTextor   = loc_oPagina.edt_4c_TextoRecebimento.Value
487:     ENDPROC
488: 

*-- Linhas 561 a 585:
561:     *===========================================================================
562:     PROCEDURE BtnAlterarClick()
563:         LOCAL loc_cCidChaves
564: 
565:         TRY
566:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados")
567:                 MsgAviso("Selecione um registro para alterar!")
568:             ELSE
569:                 SELECT cursor_4c_Dados
570:                 loc_cCidChaves = ALLTRIM(cursor_4c_Dados.cidchaves)
571: 
572:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidChaves)
573:                     THIS.this_oBusinessObject.EditarRegistro()
574:                     THIS.BOParaForm()
575:                     THIS.this_cModoAtual = "ALTERAR"
576:                     THIS.HabilitarCampos(.T.)
577:                     THIS.AlternarPagina(2)
578:                 ELSE
579:                     MsgErro("Registro n" + CHR(227) + "o encontrado!", "Erro")
580:                 ENDIF
581:             ENDIF
582:         CATCH TO loException
583:             MostrarErro("Erro ao alterar registro:" + CHR(13) + loException.Message, ;
584:                 "FormSIGFIRLG.BtnAlterarClick")
585:         ENDTRY

*-- Linhas 591 a 615:
591:     *===========================================================================
592:     PROCEDURE BtnVisualizarClick()
593:         LOCAL loc_cCidChaves
594: 
595:         TRY
596:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados")
597:                 MsgAviso("Selecione um registro para visualizar!")
598:             ELSE
599:                 SELECT cursor_4c_Dados
600:                 loc_cCidChaves = ALLTRIM(cursor_4c_Dados.cidchaves)
601: 
602:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidChaves)
603:                     THIS.BOParaForm()
604:                     THIS.this_cModoAtual = "VISUALIZAR"
605:                     THIS.HabilitarCampos(.F.)
606:                     THIS.AlternarPagina(2)
607:                 ELSE
608:                     MsgErro("Registro n" + CHR(227) + "o encontrado!", "Erro")
609:                 ENDIF
610:             ENDIF
611:         CATCH TO loException
612:             MostrarErro("Erro ao visualizar registro:" + CHR(13) + loException.Message, ;
613:                 "FormSIGFIRLG.BtnVisualizarClick")
614:         ENDTRY
615:     ENDPROC

*-- Linhas 622 a 647:
622:     *===========================================================================
623:     PROCEDURE BtnExcluirClick()
624:         LOCAL loc_cCidChaves
625: 
626:         TRY
627:             IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados")
628:                 MsgAviso("Selecione um registro para excluir!")
629:             ELSE
630:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do registro selecionado?", "Confirmar")
631:                     SELECT cursor_4c_Dados
632:                     loc_cCidChaves = ALLTRIM(cursor_4c_Dados.cidchaves)
633: 
634:                     IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidChaves)
635:                         IF THIS.this_oBusinessObject.Excluir()
636:                             MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!", "Confirmar")
637:                             THIS.CarregarLista()
638:                         ELSE
639:                             IF !THIS.this_oBusinessObject.this_lErroExibido
640:                                 MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel excluir o registro.", "Confirmar")
641:                             ENDIF
642:                         ENDIF
643:                     ELSE
644:                         MsgErro("Registro n" + CHR(227) + "o encontrado!", "Erro")
645:                     ENDIF
646:                 ENDIF
647:             ENDIF

*-- Linhas 695 a 727:
695: 
696:             IF THIS.this_cModoAtual == "BUSCAR"
697:                 loc_nOrdem  = loc_oPg2.txt_4c_Ordem.Value
698:                 loc_cFiltro = IIF(EMPTY(loc_nOrdem), "", "ordems = " + FormatarNumeroSQL(loc_nOrdem, 0))
699: 
700:                 IF THIS.this_oBusinessObject.Buscar(loc_cFiltro)
701:                     loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
702: 
703:                     *-- Re-bind completo (Problema 41/48): RecordSource reseta
704:                     *-- ControlSource/Headers, por isso o bloco e repetido aqui
705:                     *-- igual ao de CarregarLista().
706:                     loc_oGrid.ColumnCount  = 4
707:                     loc_oGrid.RecordSource = "cursor_4c_Dados"
708: 
709:                     loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.imps"
710:                     loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.ordems"
711:                     loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.descrs"
712:                     loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.fixos"
713: 
714:                     loc_oGrid.Column1.Width = 160
715:                     loc_oGrid.Column2.Width = 80
716:                     loc_oGrid.Column3.Width = 337
717:                     loc_oGrid.Column4.Width = 50
718: 
719:                     loc_oGrid.Column1.Header1.Caption = "Impressora"
720:                     loc_oGrid.Column2.Header1.Caption = "Ordem"
721:                     loc_oGrid.Column3.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
722:                     loc_oGrid.Column4.Header1.Caption = "Fixo"
723: 
724:                     THIS.FormatarGridLista(loc_oGrid)
725:                 ENDIF
726: 
727:                 THIS.pgf_4c_Paginas.ActivePage = 1

*-- Linhas 999 a 1017:
999:         ENDWITH
1000: 
1001:         *-- Label Fixo (Say3) + OptionGroup Fixo (Opc_fixo)
1002:         *-- Legado ControlSource: crSigFiRlg.nfixos - mapeamento DIRETO na coluna (sem +1/-1)
1003:         *-- Option1="Sim" (Value=1=nfixos SIM) / Option2="Nao" (Value=2=nfixos NAO), conforme
1004:         *-- Init legado: Iif(CrSigFiRlg.nfixos=1,'SIM','NAO')
1005:         loc_oPagina.AddObject("lbl_4c_Fixo", "Label")
1006:         WITH loc_oPagina.lbl_4c_Fixo
1007:             .Caption   = "Fixo :"
1008:             .Top       = 209
1009:             .Left      = 214
1010:             .Width     = 32
1011:             .Height    = 17
1012:             .FontName  = "Verdana"
1013:             .FontSize  = 8
1014:             .ForeColor = RGB(36, 84, 155)
1015:             .BackStyle = 0
1016:             .Alignment = 0
1017:             .AutoSize  = .F.

*-- Linhas 1054 a 1072:
1054: 
1055:         *-- Label Texto Financiamento (Say4) + EditBox (EdtTxtFinanc)
1056:         *-- Legado: Say4.Top=203,Left=119 / EdtTxtFinanc.Top=200,Left=251,Width=363,Height=107
1057:         *-- ControlSource legado: crSigFiRlg.Texto (memo) - When: INSERIR/ALTERAR (regra em HabilitarCampos)
1058:         loc_oPagina.AddObject("lbl_4c_TextoFinanciamento", "Label")
1059:         WITH loc_oPagina.lbl_4c_TextoFinanciamento
1060:             .Caption   = "Texto Financiamento :"
1061:             .Top       = 232
1062:             .Left      = 119
1063:             .Width     = 127
1064:             .Height    = 17
1065:             .FontName  = "Verdana"
1066:             .FontSize  = 8
1067:             .ForeColor = RGB(36, 84, 155)
1068:             .BackStyle = 0
1069:             .Alignment = 0
1070:             .AutoSize  = .F.
1071:             .Visible   = .T.
1072:         ENDWITH

*-- Linhas 1085 a 1103:
1085: 
1086:         *-- Label Texto Recebimento (Say5) + EditBox (EdtTxtRec)
1087:         *-- Legado: Say5.Top=313,Left=127 / EdtTxtRec.Top=310,Left=251,Width=363,Height=107
1088:         *-- ControlSource legado: crSigFiRlg.Textor (memo) - When: INSERIR/ALTERAR (regra em HabilitarCampos)
1089:         loc_oPagina.AddObject("lbl_4c_TextoRecebimento", "Label")
1090:         WITH loc_oPagina.lbl_4c_TextoRecebimento
1091:             .Caption   = "Texto Recebimento :"
1092:             .Top       = 342
1093:             .Left      = 127
1094:             .Width     = 119
1095:             .Height    = 17
1096:             .FontName  = "Verdana"
1097:             .FontSize  = 8
1098:             .ForeColor = RGB(36, 84, 155)
1099:             .BackStyle = 0
1100:             .Alignment = 0
1101:             .AutoSize  = .F.
1102:             .Visible   = .T.
1103:         ENDWITH

*-- Linhas 1115 a 1133:
1115:         ENDWITH
1116: 
1117:         *-- Label Recebimento (Say7) + OptionGroup Recebimento (fwoption1)
1118:         *-- Legado ControlSource: crSigFiRlg.nRecebes - mapeamento DIRETO na coluna (sem +1/-1)
1119:         *-- Option1="Sim" (Value=0=nao marcado) / Option2="Nao" (Value=1=marcado), Group.Value=2 (default "Nao")
1120:         loc_oPagina.AddObject("lbl_4c_Recebimento", "Label")
1121:         WITH loc_oPagina.lbl_4c_Recebimento
1122:             .Caption   = "Recebimento :"
1123:             .Top       = 452
1124:             .Left      = 163
1125:             .Width     = 83
1126:             .Height    = 17
1127:             .FontName  = "Verdana"
1128:             .FontSize  = 8
1129:             .ForeColor = RGB(36, 84, 155)
1130:             .BackStyle = 0
1131:             .Alignment = 0
1132:             .AutoSize  = .F.
1133:             .Visible   = .T.

*-- Linhas 1208 a 1220:
1208:     PROCEDURE Destroy()
1209:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1210:             THIS.this_oBusinessObject = .NULL.
1211:         ENDIF
1212: 
1213:         IF USED("cursor_4c_Dados")
1214:             USE IN cursor_4c_Dados
1215:         ENDIF
1216: 
1217:         DODEFAULT()
1218:     ENDPROC
1219: 
1220: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SIGFIRLGBO.prg):
*====================================================================
* SIGFIRLGBO.prg
*
* Business Object para Relatorio Gerencial (SIGFIRLG)
* Tabela principal: SigFiRlg (cidchaves PK)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SIGFIRLGBO AS BusinessBase

	*-- Propriedades da entidade (tabela: SigFiRlg)
	this_cCidChaves = ""   && cidchaves char(20)  - PK (ID unico gerado por fUniqueIds)
	this_cImps      = ""   && imps      char(20)  - Impressora
	this_nOrdems    = 0    && ordems    numeric(2,0) - Ordem
	this_cDescrs    = ""   && descrs    char(50)  - Descricao
	this_nNfixos    = 0    && nfixos    numeric(1,0) - Fixo (OptionGroup 1-based: Sim=1/Nao=2)
	this_nNfixo     = 0    && nfixo     numeric(1,0) - coluna gemea de nfixos (NOT NULL, sem uso na tela legada)
	this_nNrecebes  = 0    && nrecebes  numeric(1,0) - Recebimento (OptionGroup 1-based: Sim=1/Nao=2)
	this_cTexto     = ""   && texto     text NULL  - Texto Financiamento
	this_cTextor    = ""   && textor    text NULL  - Texto Recebimento

	*====================================================================
	* Init - Inicializa Business Object
	*====================================================================
	PROCEDURE Init()
		DODEFAULT()
		THIS.this_cTabela     = "SigFiRlg"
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
	* LimparDados - Reseta propriedades para estado vazio
	*====================================================================
	PROCEDURE LimparDados()
		THIS.this_cCidChaves = ""
		THIS.this_cImps      = ""
		THIS.this_nOrdems    = 0
		THIS.this_cDescrs    = ""
		THIS.this_nNfixos    = 0
		THIS.this_nNfixo     = 0
		THIS.this_nNrecebes  = 0
		THIS.this_cTexto     = ""
		THIS.this_cTextor    = ""
	ENDPROC

	*====================================================================
	* CarregarDoCursor - Mapeia campos do cursor crSigFiRlg para as propriedades
	*====================================================================
	PROCEDURE CarregarDoCursor(par_cAliasCursor)
		LOCAL loc_lResultado
		loc_lResultado = .F.

		IF USED(par_cAliasCursor)
			SELECT (par_cAliasCursor)
			THIS.this_cCidChaves = NVL(cidchaves, "")
			THIS.this_cImps      = NVL(imps, "")
			THIS.this_nOrdems    = NVL(ordems, 0)
			THIS.this_cDescrs    = NVL(descrs, "")
			THIS.this_nNfixos    = NVL(nfixos, 0)
			THIS.this_nNfixo     = NVL(nfixo, 0)
			THIS.this_nNrecebes  = NVL(nrecebes, 0)
			THIS.this_cTexto     = NVL(texto, "")
			THIS.this_cTextor    = NVL(textor, "")
			loc_lResultado = .T.
		ENDIF

		RETURN loc_lResultado
	ENDPROC

	*====================================================================
	* ValidarDados - Impressora/Ordem nao pode se repetir em outro registro
	* Transcrito do legado (Pagina.Dados.Grupo_Salva.Salva.Click):
	*   lcSql = [Select * From SigFiRlg Where Imps=']+lcImp+[' And Ordems = ]+Str(lnOrd,2)+[] +;
	*           [And Not Cidchaves = ']+CrSigFiRlg.CidChaves+[']
	* Para INSERIR, this_cCidChaves ainda esta vazio neste ponto (so e gerado em
	* Inserir()) - a exclusao "<> ''" nao casa com nenhum registro real, entao
	* equivale a nao excluir nada, igual ao legado.
	*====================================================================
	PROCEDURE ValidarDados()
		LOCAL loc_cSQL, loc_nResultado, loc_lValido

		loc_lValido = .T.

		TRY
			loc_cSQL = "SELECT cidchaves FROM SigFiRlg" + ;
				" WHERE imps = " + EscaparSQL(ALLTRIM(THIS.this_cImps)) + ;
				" AND ordems = " + FormatarNumeroSQL(THIS.this_nOrdems, 0) + ;
				" AND cidchaves <> " + EscaparSQL(ALLTRIM(THIS.this_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ValDup")

			IF loc_nResultado >= 0 AND USED("cursor_4c_ValDup") AND RECCOUNT("cursor_4c_ValDup") > 0
				THIS.this_cMensagemErro = "Impressora / Ordem j" + CHR(225) + " cadastrada !"
				loc_lValido = .F.
			ENDIF

			IF USED("cursor_4c_ValDup")
				USE IN cursor_4c_ValDup
			ENDIF
		CATCH TO loc_oErro
			THIS.this_cMensagemErro = loc_oErro.Message
			loc_lValido = .F.
			IF USED("cursor_4c_ValDup")
				USE IN cursor_4c_ValDup
			ENDIF
		ENDTRY

		RETURN loc_lValido
	ENDPROC

	*====================================================================
	* Buscar - Lista registros no cursor_4c_Dados (grid da Lista)
	* par_cFiltro: fragmento SQL apos o WHERE (ex: "ordems = 5"), ou "" para
	* trazer todos os registros. Usado por FormSIGFIRLG.BtnSalvarClick em
	* modo BUSCAR (legado: msv_procurar filtra apenas por Ordem).
	*====================================================================
	PROCEDURE Buscar(par_cFiltro)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, imps, ordems, descrs, nfixos," + ;
				" CASE WHEN nfixos = 1 THEN 'SIM' ELSE 'NAO' END AS fixos" + ;
				" FROM SigFiRlg"

			IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
				loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
			ENDIF

			loc_cSQL = loc_cSQL + " ORDER BY imps, ordems"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
			IF loc_nResultado >= 0
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao buscar relat" + CHR(243) + "rios gerenciais:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao buscar relat" + CHR(243) + "rios gerenciais:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarPorCodigo - Carrega um registro pela chave primaria (cidchaves)
	*====================================================================
	PROCEDURE CarregarPorCodigo(par_cCidChaves)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, imps, ordems, descrs, nfixo, nfixos, nrecebes, texto, textor" + ;
				" FROM SigFiRlg" + ;
				" WHERE cidchaves = " + EscaparSQL(ALLTRIM(par_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
			IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
				loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
				THIS.this_lNovoRegistro = .F.
			ENDIF

			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao carregar relat" + CHR(243) + "rio gerencial:" + CHR(13) + loc_oErro.Message, "Erro")
			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Inserir - INSERT em SigFiRlg. Gera cidchaves via fUniqueIds()
	* (transcrito do legado: Replace cidchaves with fUniqueIds() no INSERIR)
	*====================================================================
	PROTECTED PROCEDURE Inserir()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.this_cCidChaves = fUniqueIds()

			loc_cSQL = "INSERT INTO SigFiRlg" + ;
				" (cidchaves, imps, ordems, descrs, nfixo, nfixos, nrecebes, texto, textor)" + ;
				" VALUES (" + ;
				EscaparSQL(THIS.this_cCidChaves)         + ", " + ;
				EscaparSQL(ALLTRIM(THIS.this_cImps))     + ", " + ;
				FormatarNumeroSQL(THIS.this_nOrdems, 0)  + ", " + ;
				EscaparSQL(ALLTRIM(THIS.this_cDescrs))   + ", " + ;
				FormatarNumeroSQL(THIS.this_nNfixo, 0)   + ", " + ;
				FormatarNumeroSQL(THIS.this_nNfixos, 0)  + ", " + ;
				FormatarNumeroSQL(THIS.this_nNrecebes, 0) + ", " + ;
				EscaparSQL(THIS.this_cTexto)             + ", " + ;
				EscaparSQL(THIS.this_cTextor)            + ")"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("INSERT")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao inserir relat" + CHR(243) + "rio gerencial:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao inserir relat" + CHR(243) + "rio gerencial:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Atualizar - UPDATE em SigFiRlg pela chave primaria (cidchaves)
	*====================================================================
	PROTECTED PROCEDURE Atualizar()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "UPDATE SigFiRlg SET" + ;
				" imps = "     + EscaparSQL(ALLTRIM(THIS.this_cImps))    + "," + ;
				" ordems = "   + FormatarNumeroSQL(THIS.this_nOrdems, 0) + "," + ;
				" descrs = "   + EscaparSQL(ALLTRIM(THIS.this_cDescrs))  + "," + ;
				" nfixo = "    + FormatarNumeroSQL(THIS.this_nNfixo, 0)  + "," + ;
				" nfixos = "   + FormatarNumeroSQL(THIS.this_nNfixos, 0) + "," + ;
				" nrecebes = " + FormatarNumeroSQL(THIS.this_nNrecebes, 0) + "," + ;
				" texto = "    + EscaparSQL(THIS.this_cTexto)  + "," + ;
				" textor = "   + EscaparSQL(THIS.this_cTextor) + ;
				" WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("UPDATE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao atualizar relat" + CHR(243) + "rio gerencial:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao atualizar relat" + CHR(243) + "rio gerencial:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* ExecutarExclusao - DELETE em SigFiRlg
	* Transcrito do legado (Grupo_op.Click, opcao=4=EXCLUIR): bloqueia a
	* exclusao se a Ordem estiver referenciada em SigFiNal.nrelgers
	*====================================================================
	PROTECTED PROCEDURE ExecutarExclusao()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves FROM SigFiNal WHERE nrelgers = " + FormatarNumeroSQL(THIS.this_nOrdems, 0)
			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ValExc")

			IF loc_nResultado >= 0 AND USED("cursor_4c_ValExc") AND RECCOUNT("cursor_4c_ValExc") > 0
				THIS.this_cMensagemErro = "C" + CHR(243) + "digo do Relat" + CHR(243) + "rio Gerencial sendo utilizada," + ;
					" Imposs" + CHR(237) + "vel Exclus" + CHR(227) + "o !!"
			ELSE
				loc_cSQL = "DELETE FROM SigFiRlg WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidChaves))
				loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

				IF loc_nResultado >= 0
					THIS.RegistrarAuditoria("DELETE")
					loc_lSucesso = .T.
				ELSE
					MsgErro("Erro ao excluir relat" + CHR(243) + "rio gerencial:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
				ENDIF
			ENDIF

			IF USED("cursor_4c_ValExc")
				USE IN cursor_4c_ValExc
			ENDIF
		CATCH TO loc_oErro
			THIS.this_cMensagemErro = loc_oErro.Message
			MsgErro("Erro ao excluir relat" + CHR(243) + "rio gerencial:" + CHR(13) + loc_oErro.Message, "Erro")
			IF USED("cursor_4c_ValExc")
				USE IN cursor_4c_ValExc
			ENDIF
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

ENDDEFINE

