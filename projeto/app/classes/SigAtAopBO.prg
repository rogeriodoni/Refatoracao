*====================================================================
* SigAtAopBO.prg
*
* Business Object para Cadastro de Operacoes do Departamento
* Tabela: SigCdSOp
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigAtAopBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigCdSOp)
    this_cIdChaves    = ""    && cidchaves char(20) - PK (gerada via fUniqueIds())
    this_cCodigo      = ""    && codigos   char(10) - codigo do departamento (SigCdDpt)
    this_cDopes       = ""    && dopes     char(20) - codigo da operacao (SigCdOpe)
    this_nOptBxas     = 0     && noptbxas  numeric(1,0) - 1=Baixado 2=Nao Baixado 3=Todos
    this_nOptPagos    = 0     && noptpagos numeric(1,0) - 1=Pago 2=Nao Pago 3=Todos
    this_nGerOpers    = 0     && geropers  numeric(1,0) - gera operacao (0/1)
    this_cCodServs    = ""    && ccodservs char(10) - codigo do servico (SigCdPro)
    this_cFPags       = ""    && fpags     char(12) - condicao de pagamento (SigOpFp)
    this_nGerOpServs  = 0     && geropservs numeric(1,0) - gera ordem de servico (0/1)
    this_nAliIss      = 0     && naliiss   numeric(4,2) - aliquota de ISS (%)
    this_nVlServs     = 0     && nvlservs  numeric(11,2) - valor do servico

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSOp"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigAtAopBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cIdChaves)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cIdChaves   = TratarNulo(cidchaves,  "C")
                THIS.this_cCodigo     = TratarNulo(codigos,    "C")
                THIS.this_cDopes      = TratarNulo(dopes,      "C")
                THIS.this_nOptBxas    = TratarNulo(noptbxas,   "N")
                THIS.this_nOptPagos   = TratarNulo(noptpagos,  "N")
                THIS.this_nGerOpers   = TratarNulo(geropers,   "N")
                THIS.this_cCodServs   = TratarNulo(ccodservs,  "C")
                THIS.this_cFPags      = TratarNulo(fpags,      "C")
                THIS.this_nGerOpServs = TratarNulo(geropservs, "N")
                THIS.this_nAliIss     = TratarNulo(naliiss,    "N")
                THIS.this_nVlServs    = TratarNulo(nvlservs,   "N")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigAtAopBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * InicializarValoresPadrao - Gera a PK (cidchaves) de um novo registro
    * REGRA #22: cidchaves eh PK Fortyus, gerada via fUniqueIds() - nunca
    * string vazia, senao o 2o registro colide no indice unico.
    *====================================================================
    PROTECTED PROCEDURE InicializarValoresPadrao()
        THIS.this_cIdChaves = fUniqueIds()
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigCdSOp
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(NVL(THIS.this_cIdChaves, "")))
                THIS.this_cIdChaves = fUniqueIds()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigCdSOp (cidchaves, codigos, dopes, noptbxas, noptpagos,
                    geropers, ccodservs, fpags, geropservs, naliiss, nvlservs)
                VALUES (
                    <<EscaparSQL(THIS.this_cIdChaves)>>,
                    <<EscaparSQL(THIS.this_cCodigo)>>,
                    <<EscaparSQL(THIS.this_cDopes)>>,
                    <<FormatarNumeroSQL(THIS.this_nOptBxas, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOptPagos, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nGerOpers, 0)>>,
                    <<EscaparSQL(THIS.this_cCodServs)>>,
                    <<EscaparSQL(THIS.this_cFPags)>>,
                    <<FormatarNumeroSQL(THIS.this_nGerOpServs, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nAliIss, 2)>>,
                    <<FormatarNumeroSQL(THIS.this_nVlServs, 2)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigAtAopBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigCdSOp
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigCdSOp
                SET codigos    = <<EscaparSQL(THIS.this_cCodigo)>>,
                    dopes      = <<EscaparSQL(THIS.this_cDopes)>>,
                    noptbxas   = <<FormatarNumeroSQL(THIS.this_nOptBxas, 0)>>,
                    noptpagos  = <<FormatarNumeroSQL(THIS.this_nOptPagos, 0)>>,
                    geropers   = <<FormatarNumeroSQL(THIS.this_nGerOpers, 0)>>,
                    ccodservs  = <<EscaparSQL(THIS.this_cCodServs)>>,
                    fpags      = <<EscaparSQL(THIS.this_cFPags)>>,
                    geropservs = <<FormatarNumeroSQL(THIS.this_nGerOpServs, 0)>>,
                    naliiss    = <<FormatarNumeroSQL(THIS.this_nAliIss, 2)>>,
                    nvlservs   = <<FormatarNumeroSQL(THIS.this_nVlServs, 2)>>
                WHERE cidchaves = <<EscaparSQL(THIS.this_cIdChaves)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigAtAopBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui registro da tabela SigCdSOp
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSOp WHERE cidchaves = " + EscaparSQL(THIS.this_cIdChaves)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao excluir opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "SigAtAopBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Busca operacoes de SigCdSOp, com filtro opcional
    * (ex: "codigos = " + EscaparSQL(loc_cCodigoDepartamento))
    * Replica o Init do legado: junta com SigCdPro para obter a descricao
    * do servico (cDescServ) quando ccodservs estiver preenchido.
    * Retorna cursor_4c_Dados
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados (cidchaves C(20), codigos C(10), dopes C(20), ;
                        noptbxas N(1,0), noptpagos N(1,0), geropers N(1,0), ccodservs C(10), ;
                        fpags C(12), geropservs N(1,0), naliiss N(4,2), nvlservs N(11,2), cDescServ C(65))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    SELECT a.cidchaves, a.codigos, a.dopes, a.noptbxas, a.noptpagos,
                        a.geropers, a.ccodservs, a.fpags, a.geropservs, a.naliiss,
                        a.nvlservs, ISNULL(b.dpros, '') AS cDescServ
                    FROM SigCdSOp a LEFT JOIN SigCdPro b ON b.cpros = a.ccodservs
                ENDTEXT

                IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
                    loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
                ENDIF

                loc_cSQL = loc_cSQL + " ORDER BY a.dopes"

                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao buscar opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, "SigAtAopBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega registro pela chave primaria (cidchaves)
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cIdChaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT a.cidchaves, a.codigos, a.dopes, a.noptbxas, a.noptpagos,
                    a.geropers, a.ccodservs, a.fpags, a.geropservs, a.naliiss,
                    a.nvlservs, ISNULL(b.dpros, '') AS cDescServ
                FROM SigCdSOp a LEFT JOIN SigCdPro b ON b.cpros = a.ccodservs
            ENDTEXT

            loc_cSQL = loc_cSQL + " WHERE a.cidchaves = " + EscaparSQL(par_cIdChaves)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Carrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                    THIS.this_lNovoRegistro = .F.
                ELSE
                    MsgAviso("Opera" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o encontrada!")
                ENDIF

                IF USED("cursor_4c_Carrega")
                    USE IN cursor_4c_Carrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar:" + CHR(13) + loException.Message, "SigAtAopBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
