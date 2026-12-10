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
