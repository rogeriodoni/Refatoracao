*====================================================================
* SIGCFMQFBO.prg
*
* Business Object para Cadastro de Maquina de Fundicao
* Tabela: SigCfMqf
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SIGCFMQFBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigCfMqf)
    this_cCodigo = ""    && codigos char(10) - PK
    this_nTubos  = 0     && tubos numeric(2,0)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCfMqf"
            THIS.this_cCampoChave = "codigos"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SIGCFMQFBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    * (PROTECTED na BusinessBase - a protecao vale para toda a cadeia,
    * por isso aqui NAO se repete o modificador - regra #51)
    *====================================================================
    FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCodigo)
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
                THIS.this_cCodigo = TratarNulo(codigos, "")
                THIS.this_nTubos  = TratarNulo(tubos, 0)
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SIGCFMQFBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Popula cursor_4c_Dados com a lista de maquinas de fundicao
    * (equivalente ao lcQryMaqF do legado: Select * From SigCfMqf).
    * PUBLIC (sem PROTECTED) - chamado pelo Form em CarregarLista().
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados (codigos C(10), tubos N(2,0))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                loc_cSQL = "SELECT codigos, tubos FROM SigCfMqf"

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
                    MostrarErro("Erro ao buscar m" + CHR(225) + "quinas de fundi" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, "SIGCFMQFBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega o registro pelo codigo da maquina de
    * fundicao. PUBLIC (sem PROTECTED) - chamado pelo Form.
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT TOP 1 codigos, tubos
                FROM SigCfMqf
                WHERE codigos = <<EscaparSQL(par_cCodigo)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

            IF loc_nResultado >= 0 AND USED("cursor_4c_Carrega") AND RECCOUNT("cursor_4c_Carrega") > 0
                loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                THIS.this_lNovoRegistro = .F.
            ELSE
                MostrarErro("M" + CHR(225) + "quina de Fundi" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o encontrada:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar:" + CHR(13) + loException.Message, "SIGCFMQFBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ContarPorCodigo - Quantas linhas de SigCfMqf existem com este
    * "codigos". Serve a validacao de codigo DUPLICADO do legado
    * (ChkRegister('SigCfMqf','codigos',Get_Cod.Value) no Click de
    * Incluir - comportamento.json). Somente LEITURA. Devolve -1 quando
    * a consulta falha, para o chamador distinguir "nao achei" de "nao
    * consegui olhar". PUBLIC - chamado pelo Form.
    *====================================================================
    PROCEDURE ContarPorCodigo(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_nQtde
        loc_nQtde = -1

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                *-- Sem conexao (harness/validacao de UI): nada a conferir
                loc_nQtde = 0
            ELSE
                IF USED("cursor_4c_ContaMqf")
                    USE IN cursor_4c_ContaMqf
                ENDIF

                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    SELECT COUNT(*) AS qtde FROM SigCfMqf
                    WHERE codigos = <<EscaparSQL(par_cCodigo)>>
                ENDTEXT

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ContaMqf")

                IF loc_nResultado >= 0 AND USED("cursor_4c_ContaMqf") AND RECCOUNT("cursor_4c_ContaMqf") > 0
                    SELECT cursor_4c_ContaMqf
                    loc_nQtde = TratarNulo(cursor_4c_ContaMqf.qtde, 0)
                ELSE
                    MostrarErro("Erro ao conferir c" + CHR(243) + "digo j" + CHR(225) + " cadastrado:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF

                IF USED("cursor_4c_ContaMqf")
                    USE IN cursor_4c_ContaMqf
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao conferir c" + CHR(243) + "digo:" + CHR(13) + loException.Message, "SIGCFMQFBO.ContarPorCodigo")
            loc_nQtde = -1
        ENDTRY

        RETURN loc_nQtde
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigCfMqf
    * PUBLIC (sem PROTECTED) - chamado pela BusinessBase.Salvar()
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigCfMqf (codigos, tubos)
                VALUES (
                    <<EscaparSQL(THIS.this_cCodigo)>>,
                    <<FormatarNumeroSQL(THIS.this_nTubos, 0)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir m" + CHR(225) + "quina de fundi" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SIGCFMQFBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigCfMqf
    * (codigos eh a chave primaria - nao eh alterado; no legado o campo
    * Get_Cod fica desabilitado fora do modo INSERIR - When do get_Cod,
    * SIGCFMQF_form_codigo_fonte.txt). PUBLIC (sem PROTECTED) - chamado
    * pela BusinessBase.Salvar()
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigCfMqf
                SET tubos = <<FormatarNumeroSQL(THIS.this_nTubos, 0)>>
                WHERE codigos = <<EscaparSQL(THIS.this_cCodigo)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar m" + CHR(225) + "quina de fundi" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SIGCFMQFBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui o registro corrente da tabela SigCfMqf
    * PROTECTED (herdado da BusinessBase - regra #51): o form chama
    * Excluir() (PUBLIC).
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                DELETE FROM SigCfMqf WHERE codigos = <<EscaparSQL(THIS.this_cCodigo)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao excluir m" + CHR(225) + "quina de fundi" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "SIGCFMQFBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
