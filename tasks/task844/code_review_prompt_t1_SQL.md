# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (5)
- [GRID-SQL] Campo 'imps' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'ordems' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'tipos' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'aliqs' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: IMPS, ORDEMS, TIPOS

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
  ControlSource = "crSigFiTri.ordems"
  ControlSource = "crSigFiTri.tipos"
  ControlSource = "crSigFiTri.aliqs"
  ControlSource = "crSigFiTri.imps"
select CrSigFiTri
Select CrSigFiTri
Select crSigFiTri
		lcSql = [Select * From SigFiTri Where Imps=']+lcImp+[' And Ordems = ]+Alltrim(Str(lnOrd))+[ And Tipos = ']+lnTip+[']
		If ThisForm.PodataMgr.SqlExecute(lcSql,'CrTrib') > 0 And Reccount('CrTrib') > 0
		lcSql = [Select * From SigFiTri Where Imps=']+lcImp+[' And Ordems = ]+Alltrim(Str(lnOrd))
		If ThisForm.PodataMgr.SqlExecute(lcSql,'CrTrib') > 0 And Reccount('CrTrib') > 0
	Select CrSigFiTri

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSIGFITBB.prg) - TRECHOS RELEVANTES PARA PASS SQL (1097 linhas total):

*-- Linhas 363 a 381:
363:             .HighlightBackColor = RGB(255, 255, 255)
364:             .HighlightForeColor = RGB(15, 41, 104)
365:             .HighlightStyle     = 2
366:             .DeleteMark         = .F.
367:             .RecordMark         = .F.
368:             .RowHeight          = 16
369:             .ScrollBars         = 2
370:             .GridLines          = 3
371:             .Visible            = .T.
372:         ENDWITH
373:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
374: 
375:         THIS.TornarControlesVisiveis(loc_oPagina)
376:     ENDPROC
377: 
378:     *===========================================================================
379:     * ConfigurarPaginaDados - Page2 (Dados): cabecalho + botoes Confirmar/
380:     * Cancelar (cnt_4c_BotoesAcao) + TODOS os campos
381:     * Cabecalho completo (regra #11, identico ao da pagina Lista). Campos:

*-- Linhas 497 a 515:
497:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
498: 
499:         *-- Campo Impressora (legado: Say6 Top=149/Left=197 + Cmb_Imp fwcombo
500:         *-- Top=145/Left=275/Width=105/Height=24, ControlSource=crSigFiTri.imps)
501:         *-- Compensacao PageFrame +29: Say6 Top=178, Cmb_Imp Top=174
502:         loc_oPagina.AddObject("lbl_4c_Label6", "Label")
503:         WITH loc_oPagina.lbl_4c_Label6
504:             .Caption   = "Impressora : "
505:             .Top       = 178
506:             .Left      = 197
507:             .Width     = 74
508:             .Height    = 17
509:             .FontName  = "Verdana"
510:             .FontSize  = 8
511:             .ForeColor = RGB(36, 84, 155)
512:             .BackStyle = 0
513:             .AutoSize  = .F.
514:             .Alignment = 0
515:             .Visible   = .T.

*-- Linhas 541 a 559:
541:         ENDWITH
542: 
543:         *-- Campo Ordem (legado: Say1 Top=174/Left=224 + Get_ordem fwget
544:         *-- Top=171/Left=275/Width=24, InputMask="99", ControlSource=crSigFiTri.ordems)
545:         *-- plprocurar=.T. no legado: campo usado na Busca por Exemplo (ver
546:         *-- BtnBuscarClick/ExecutarBuscaExemplo). Compensacao PageFrame +29.
547:         loc_oPagina.AddObject("lbl_4c_Label1", "Label")
548:         WITH loc_oPagina.lbl_4c_Label1
549:             .Caption   = "Ordem : "
550:             .Top       = 203
551:             .Left      = 224
552:             .Width     = 47
553:             .Height    = 17
554:             .FontName  = "Verdana"
555:             .FontSize  = 8
556:             .ForeColor = RGB(36, 84, 155)
557:             .BackStyle = 0
558:             .AutoSize  = .F.
559:             .Alignment = 0

*-- Linhas 580 a 598:
580:         *-- Campo Tipo (legado: Say2 Top=200/Left=239 + Get_tipo fwget
581:         *-- Top=197/Left=275/Width=17, Format="M" (regra #24 - M = multiple
582:         *-- choice, InputMask vira LISTA de valores validos, nao mascara de
583:         *-- digitacao), InputMask=",T,S,I,F,N", ControlSource=crSigFiTri.tipos.
584:         *-- Say4 "(T / S / I / N / F)" eh a dica visual ao lado do campo.
585:         *-- Compensacao PageFrame +29.
586:         loc_oPagina.AddObject("lbl_4c_Label2", "Label")
587:         WITH loc_oPagina.lbl_4c_Label2
588:             .Caption   = "Tipo : "
589:             .Top       = 229
590:             .Left      = 239
591:             .Width     = 32
592:             .Height    = 17
593:             .FontName  = "Verdana"
594:             .FontSize  = 8
595:             .ForeColor = RGB(36, 84, 155)
596:             .BackStyle = 0
597:             .AutoSize  = .F.
598:             .Alignment = 0

*-- Linhas 635 a 653:
635: 
636:         *-- Campo Aliquota (legado: Say3 Top=226/Left=217 + Get_aliquota fwget
637:         *-- Top=222/Left=275/Width=52, InputMask="999.99",
638:         *-- ControlSource=crSigFiTri.aliqs; Say5 "%" ao lado. Compensacao +29.
639:         loc_oPagina.AddObject("lbl_4c_Label3", "Label")
640:         WITH loc_oPagina.lbl_4c_Label3
641:             .Caption   = "Al" + CHR(237) + "quota : "
642:             .Top       = 255
643:             .Left      = 217
644:             .Width     = 54
645:             .Height    = 17
646:             .FontName  = "Verdana"
647:             .FontSize  = 8
648:             .ForeColor = RGB(36, 84, 155)
649:             .BackStyle = 0
650:             .AutoSize  = .F.
651:             .Alignment = 0
652:             .Visible   = .T.
653:         ENDWITH

*-- Linhas 689 a 726:
689: 
690:     *===========================================================================
691:     * CarregarLista - Carrega dados no grid da Page1
692:     * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource
693:     * OBRIGATORIO: RecordSource/ColumnCount FORA do WITH (Problema 36)
694:     *===========================================================================
695:     PROCEDURE CarregarLista()
696:         LOCAL loc_lResultado, loc_oGrid
697:         loc_lResultado = .F.
698: 
699:         TRY
700:             IF !THIS.this_oBusinessObject.Buscar("")
701:                 loc_lResultado = .F.
702:             ELSE
703:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
704: 
705:                 loc_oGrid.ColumnCount = 4
706:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
707: 
708:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.imps"
709:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.ordems"
710:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.tipos"
711:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.aliqs"
712: 
713:                 loc_oGrid.Column1.Width = 160
714:                 loc_oGrid.Column2.Width = 80
715:                 loc_oGrid.Column3.Width = 80
716:                 loc_oGrid.Column4.Width = 80
717: 
718:                 *-- Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
719:                 loc_oGrid.Column1.Header1.Caption = "Impressora"
720:                 loc_oGrid.Column2.Header1.Caption = "Ordem"
721:                 loc_oGrid.Column3.Header1.Caption = "Tipo"
722:                 loc_oGrid.Column4.Header1.Caption = "Al" + CHR(237) + "quota"
723: 
724:                 THIS.FormatarGridLista(loc_oGrid)
725:                 loc_lResultado = .T.
726:             ENDIF

*-- Linhas 799 a 874:
799:     *===========================================================================
800:     PROCEDURE BtnVisualizarClick()
801:         LOCAL loc_cCidchaves
802:         loc_cCidchaves = ""
803: 
804:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
805:             SELECT cursor_4c_Dados
806:             loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
807:         ENDIF
808: 
809:         IF EMPTY(loc_cCidchaves)
810:             MsgAviso("Selecione um registro para visualizar.")
811:         ELSE
812:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
813:                 THIS.this_cModoAtual = "VISUALIZAR"
814:                 THIS.BOParaForm()
815:                 THIS.HabilitarCampos(.F.)
816:                 THIS.AjustarBotoesPorModo()
817:                 THIS.AlternarPagina(2)
818:             ENDIF
819:         ENDIF
820:     ENDPROC
821: 
822:     *===========================================================================
823:     * BtnAlterarClick - Abre Page2 para alterar registro selecionado
824:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
825:     *===========================================================================
826:     PROCEDURE BtnAlterarClick()
827:         LOCAL loc_cCidchaves
828:         loc_cCidchaves = ""
829: 
830:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
831:             SELECT cursor_4c_Dados
832:             loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
833:         ENDIF
834: 
835:         IF EMPTY(loc_cCidchaves)
836:             MsgAviso("Selecione um registro para alterar.")
837:         ELSE
838:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
839:                 THIS.this_oBusinessObject.EditarRegistro()
840:                 THIS.this_cModoAtual = "ALTERAR"
841:                 THIS.BOParaForm()
842:                 THIS.HabilitarCampos(.T.)
843:                 THIS.AjustarBotoesPorModo()
844:                 THIS.AlternarPagina(2)
845:             ENDIF
846:         ENDIF
847:     ENDPROC
848: 
849:     *===========================================================================
850:     * BtnExcluirClick - Exclui registro selecionado com confirmacao
851:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
852:     *===========================================================================
853:     PROCEDURE BtnExcluirClick()
854:         LOCAL loc_cCidchaves
855:         loc_cCidchaves = ""
856: 
857:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
858:             SELECT cursor_4c_Dados
859:             loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
860:         ENDIF
861: 
862:         IF EMPTY(loc_cCidchaves)
863:             MsgAviso("Selecione um registro para excluir.")
864:         ELSE
865:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
866:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do tributo selecionado?", ;
867:                     "Confirmar Exclus" + CHR(227) + "o")
868:                     IF THIS.this_oBusinessObject.Excluir()
869:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
870:                         THIS.CarregarLista()
871:                     ENDIF
872:                 ENDIF
873:             ENDIF
874:         ENDIF

*-- Linhas 903 a 924:
903:         LOCAL loc_nOrdem
904: 
905:         TRY
906:             loc_nOrdem = THIS.pgf_4c_Paginas.Page2.txt_4c_Ordem.Value
907: 
908:             IF !EMPTY(loc_nOrdem) AND USED("cursor_4c_Dados")
909:                 SELECT cursor_4c_Dados
910:                 LOCATE FOR ordems = loc_nOrdem
911:                 IF FOUND()
912:                     THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
913:                 ENDIF
914:             ENDIF
915: 
916:         CATCH TO loException
917:             MostrarErro("Erro ao executar busca:" + CHR(13) + loException.Message, ;
918:                 "FormSIGFITBB.ExecutarBuscaExemplo")
919:         ENDTRY
920:     ENDPROC
921: 
922:     *===========================================================================
923:     * BtnSalvarClick - Confirma a acao atual de Page2
924:     * Modo BUSCAR: executa a busca por exemplo (msv_procurar) e volta a Lista

*-- Linhas 1085 a 1097:
1085:     PROCEDURE Destroy()
1086:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1087:             THIS.this_oBusinessObject = .NULL.
1088:         ENDIF
1089: 
1090:         IF USED("cursor_4c_Dados")
1091:             USE IN cursor_4c_Dados
1092:         ENDIF
1093: 
1094:         DODEFAULT()
1095:     ENDPROC
1096: 
1097: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SIGFITBBBO.prg):
*====================================================================
* SIGFITBBBO.prg
*
* Business Object para Tabela de Tributos
* Tabela principal: SigFiTri (cidchaves PK tecnica - fUniqueIds)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SIGFITBBBO AS BusinessBase

	*-- Propriedades da entidade (SigFiTri)
	this_cCidchaves = ""   && cidchaves char(20)  - PK tecnica (UUID fUniqueIds)
	this_cImps      = ""   && imps char(20)       - impressora fiscal
	this_nOrdems    = 0    && ordems numeric(2,0) - ordem
	this_cTipos     = ""   && tipos char(1)       - tipo (T/S/I/N/F)
	this_nAliqs     = 0    && aliqs numeric(5,2)  - aliquota (%)

	*====================================================================
	* Init - Inicializa Business Object
	*====================================================================
	PROCEDURE Init()
		DODEFAULT()
		THIS.this_cTabela     = "SigFiTri"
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
	* LimparDados - Reseta propriedades para estado vazio
	*====================================================================
	PROCEDURE LimparDados()
		THIS.this_cCidchaves = ""
		THIS.this_cImps      = ""
		THIS.this_nOrdems    = 0
		THIS.this_cTipos     = ""
		THIS.this_nAliqs     = 0
	ENDPROC

	*====================================================================
	* CarregarDoCursor - Mapeia campos do cursor crSigFiTri para as propriedades
	*====================================================================
	PROCEDURE CarregarDoCursor(par_cAliasCursor)
		LOCAL loc_lResultado
		loc_lResultado = .F.

		IF USED(par_cAliasCursor)
			SELECT (par_cAliasCursor)
			THIS.this_cCidchaves = NVL(cidchaves, "")
			THIS.this_cImps      = NVL(imps, "")
			THIS.this_nOrdems    = NVL(ordems, 0)
			THIS.this_cTipos     = NVL(tipos, "")
			THIS.this_nAliqs     = NVL(aliqs, 0)
			loc_lResultado = .T.
		ENDIF

		RETURN loc_lResultado
	ENDPROC

	*====================================================================
	* ValidarDados - Impressora/Ordem(/Tipo) nao pode se repetir
	* Transcrito do legado (Pagina.Dados.Grupo_Salva.Salva.Click), que so
	* valida no INSERIR (pcEscolha = 'INSERIR'):
	*   Se Imps em ('SWEDA','NSWEDA'): duplicidade por Imps+Ordems+Tipos
	*   Senao: duplicidade so por Imps+Ordems (Tipos fora da checagem)
	* No ALTERAR o legado nao reexecuta esta checagem - reproduzido aqui
	* com o guard THIS.this_lNovoRegistro.
	*====================================================================
	PROCEDURE ValidarDados()
		LOCAL loc_cSQL, loc_nResultado, loc_lValido
		loc_lValido = .T.

		IF THIS.this_lNovoRegistro
			TRY
				IF INLIST(ALLTRIM(THIS.this_cImps), "SWEDA", "NSWEDA")
					loc_cSQL = "SELECT cidchaves FROM SigFiTri" + ;
						" WHERE imps = " + EscaparSQL(ALLTRIM(THIS.this_cImps)) + ;
						" AND ordems = " + FormatarNumeroSQL(THIS.this_nOrdems, 0) + ;
						" AND tipos = " + EscaparSQL(THIS.this_cTipos)
				ELSE
					loc_cSQL = "SELECT cidchaves FROM SigFiTri" + ;
						" WHERE imps = " + EscaparSQL(ALLTRIM(THIS.this_cImps)) + ;
						" AND ordems = " + FormatarNumeroSQL(THIS.this_nOrdems, 0)
				ENDIF

				loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ValDup")

				IF loc_nResultado >= 0 AND USED("cursor_4c_ValDup") AND RECCOUNT("cursor_4c_ValDup") > 0
					IF INLIST(ALLTRIM(THIS.this_cImps), "SWEDA", "NSWEDA")
						THIS.this_cMensagemErro = "Impressora/Ordem/Tipo j" + CHR(225) + " cadastrada !"
					ELSE
						THIS.this_cMensagemErro = "Impressora / Ordem j" + CHR(225) + " cadastrada !"
					ENDIF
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
		ENDIF

		RETURN loc_lValido
	ENDPROC

	*====================================================================
	* Buscar - Lista registros no cursor_4c_Dados (grid da Lista)
	*====================================================================
	PROCEDURE Buscar(par_cFiltro)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, imps, ordems, tipos, aliqs FROM SigFiTri"

			IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
				loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
			ENDIF

			loc_cSQL = loc_cSQL + " ORDER BY imps, ordems"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
			IF loc_nResultado >= 0
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao buscar tributos:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao buscar tributos:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarPorCodigo - Carrega um registro pela chave primaria (cidchaves)
	*====================================================================
	PROCEDURE CarregarPorCodigo(par_cCidchaves)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, imps, ordems, tipos, aliqs" + ;
				" FROM SigFiTri" + ;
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
			MsgErro("Erro ao carregar tributo:" + CHR(13) + loc_oErro.Message, "Erro")
			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Inserir - INSERT em SigFiTri. Gera cidchaves via fUniqueIds()
	* (transcrito do legado: Replace cidchaves with fUniqueIds() no INSERIR)
	*====================================================================
	PROTECTED PROCEDURE Inserir()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.this_cCidchaves = fUniqueIds()

			loc_cSQL = "INSERT INTO SigFiTri (cidchaves, imps, ordems, tipos, aliqs)" + ;
				" VALUES (" + ;
				EscaparSQL(THIS.this_cCidchaves)        + ", " + ;
				EscaparSQL(ALLTRIM(THIS.this_cImps))    + ", " + ;
				FormatarNumeroSQL(THIS.this_nOrdems, 0) + ", " + ;
				EscaparSQL(THIS.this_cTipos)            + ", " + ;
				FormatarNumeroSQL(THIS.this_nAliqs, 2)  + ")"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("INSERT")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao inserir tributo:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao inserir tributo:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Atualizar - UPDATE em SigFiTri pela chave primaria (cidchaves)
	*====================================================================
	PROTECTED PROCEDURE Atualizar()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "UPDATE SigFiTri SET" + ;
				" imps = "   + EscaparSQL(ALLTRIM(THIS.this_cImps))    + "," + ;
				" ordems = " + FormatarNumeroSQL(THIS.this_nOrdems, 0) + "," + ;
				" tipos = "  + EscaparSQL(THIS.this_cTipos)            + "," + ;
				" aliqs = "  + FormatarNumeroSQL(THIS.this_nAliqs, 2)  + ;
				" WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("UPDATE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao atualizar tributo:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao atualizar tributo:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* ExecutarExclusao - DELETE em SigFiTri
	* Sem checagem de dependencia no legado (Grupo_op.Click so redireciona
	* foco apos o DoDefault - a logica de exclusao em si fica no VCX base)
	*====================================================================
	PROTECTED PROCEDURE ExecutarExclusao()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "DELETE FROM SigFiTri WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))
			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("DELETE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao excluir tributo:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao excluir tributo:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

ENDDEFINE

