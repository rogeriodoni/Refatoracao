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
