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
