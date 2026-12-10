*====================================================================
* SigLcNv1BO.prg
*
* Business Object para Cadastro de Base de Localizacao
* Tabela principal: SigLcNv1 (cidchaves PK Fortyus, cods chave de negocio)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcNv1BO AS BusinessBase

    *-- Propriedades da entidade (SigLcNv1)
    this_cCidchaves = ""   && cidchaves char(20) - PK tecnica (UUID fUniqueIds)
    this_cCods      = ""   && cods char(2)       - codigo
    this_cDescs     = ""   && descs char(20)     - descricao

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigLcNv1"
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
    * CarregarDoCursor - Mapeia campos do cursor crSigLcNv1 para as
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
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * ValidarDados - Transcrito de Pagina.Dados.Grupo_Salva.Salva.Click
    * (SIGLCNV1.SCX):
    *   1) Codigo obrigatorio ("Codigo Invalido!!!")
    *   2) Descricao obrigatoria ("Descricao Invalida!!!")
    *   3) Em INSERIR, nao pode existir outro registro com o mesmo Codigo
    *      (lcQuery "Select Cods From SigLcNv1 Where Cods = ...")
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
                loc_cSQL = "SELECT Cods FROM SigLcNv1 WHERE Cods = " + EscaparSQL(ALLTRIM(THIS.this_cCods))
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
    * Inserir - INSERT em SigLcNv1. Gera cidchaves via fUniqueIds()
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cCidchaves = fUniqueIds()

            loc_cSQL = "INSERT INTO SigLcNv1 (cidchaves, cods, descs) VALUES (" + ;
                EscaparSQL(THIS.this_cCidchaves)      + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCods))  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cDescs)) + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE em SigLcNv1 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigLcNv1 SET" + ;
                " cods = "  + EscaparSQL(ALLTRIM(THIS.this_cCods))  + "," + ;
                " descs = " + EscaparSQL(ALLTRIM(THIS.this_cDescs)) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - DELETE em SigLcNv1 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigLcNv1 WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao excluir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Lista registros no cursor_4c_Dados (grid da Lista).
    * Fiel ao legado (AddCursor sem filtro), ordenado por Cods (campo de
    * busca/procura - getCods.plprocurar = .T., msv_procurar faz
    * LocateCursor por Cods)
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs FROM SigLcNv1"

            IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY cods"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega um registro pela chave primaria
    * (cidchaves)
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCidchaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs FROM SigLcNv1" + ;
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
            MsgErro("Erro ao carregar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
