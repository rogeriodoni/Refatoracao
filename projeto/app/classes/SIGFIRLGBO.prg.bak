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
