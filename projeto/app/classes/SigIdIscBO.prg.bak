*============================================================================
* SigIdIscBO.prg - Business Object para Indice de Diluicao - Servicos
*
* Tabela: SigCdSvc
* PK: cidchaves (char 20, gerada por fUniqueIds)
* Indice de busca (legado): ccats + grupos + contas (tag CcGruCon)
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*============================================================================

DEFINE CLASS SigIdIscBO AS BusinessBase

    *==========================================================================
    * Propriedades da entidade SigCdSvc (campos do banco)
    *==========================================================================
    this_cChaveUnica               = ""    && cidchaves char(20) - PK gerada por fUniqueIds
    this_cCategoria                = ""    && ccats     char(6)  - Categoria (FK SigCdCat.Cods)
    this_cGrupo                    = ""    && grupos    char(10) - Grupo (FK SigCdGcr.Codigos)
    this_cConta                    = ""    && contas    char(10) - Conta (FK SigCdCli.Iclis)
    this_nCoeficiente              = 0     && coefs     numeric(7,4) - Coeficiente
    this_cMoeda                    = ""    && cmoeds    char(3)  - Moeda (FK SigCdMoe.CMoes)
    this_cBase                     = ""    && bases     char(1)  - Base de calculo (P,Q,V)
    this_cGrupoFinanceiro          = ""    && grufins   char(10) - Grupo Financeiro (FK SigCdGcr.Codigos)
    this_nCoeficienteRetrabalho    = 0     && coefretrs numeric(7,4) - Coeficiente de Retrabalho
    this_cProduto                  = ""    && cpros     char(14) - Produto (FK SigCdPro.CPros)
    this_cMaterial                 = ""    && mats      char(14) - Material Principal (FK SigCdPro.CPros)

    *==========================================================================
    * Init - Configura tabela e campo chave do BusinessBase
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSvc"
            THIS.this_cCampoChave = "cidchaves"
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cChaveUnica)
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Mapeia campos do cursor crSigCdSvc para as propriedades
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cChaveUnica            = NVL(cidchaves, "")
            THIS.this_cCategoria             = NVL(ccats, "")
            THIS.this_cGrupo                 = NVL(grupos, "")
            THIS.this_cConta                 = NVL(contas, "")
            THIS.this_nCoeficiente           = NVL(coefs, 0)
            THIS.this_cMoeda                 = NVL(cmoeds, "")
            THIS.this_cBase                  = NVL(bases, "")
            THIS.this_cGrupoFinanceiro       = NVL(grufins, "")
            THIS.this_nCoeficienteRetrabalho = NVL(coefretrs, 0)
            THIS.this_cProduto               = NVL(cpros, "")
            THIS.this_cMaterial              = NVL(mats, "")
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * Inserir - INSERT em SigCdSvc. Gera cidchaves via fUniqueIds()
    *==========================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cChaveUnica = fUniqueIds()

            loc_cSQL = "INSERT INTO SigCdSvc" + ;
                " (cidchaves, ccats, grupos, contas, coefs, cmoeds," + ;
                " bases, grufins, coefretrs, cpros, mats)" + ;
                " VALUES (" + ;
                EscaparSQL(THIS.this_cChaveUnica)                   + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCategoria))           + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupo))               + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cConta))               + ", " + ;
                FormatarNumeroSQL(THIS.this_nCoeficiente, 4)        + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cMoeda))               + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cBase))                + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupoFinanceiro))     + ", " + ;
                FormatarNumeroSQL(THIS.this_nCoeficienteRetrabalho, 4) + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cProduto))             + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cMaterial))            + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Atualizar - UPDATE em SigCdSvc pela chave primaria (cidchaves)
    *==========================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigCdSvc SET" + ;
                " ccats = "     + EscaparSQL(ALLTRIM(THIS.this_cCategoria))       + "," + ;
                " grupos = "    + EscaparSQL(ALLTRIM(THIS.this_cGrupo))           + "," + ;
                " contas = "    + EscaparSQL(ALLTRIM(THIS.this_cConta))          + "," + ;
                " coefs = "     + FormatarNumeroSQL(THIS.this_nCoeficiente, 4)    + "," + ;
                " cmoeds = "    + EscaparSQL(ALLTRIM(THIS.this_cMoeda))           + "," + ;
                " bases = "     + EscaparSQL(ALLTRIM(THIS.this_cBase))           + "," + ;
                " grufins = "   + EscaparSQL(ALLTRIM(THIS.this_cGrupoFinanceiro)) + "," + ;
                " coefretrs = " + FormatarNumeroSQL(THIS.this_nCoeficienteRetrabalho, 4) + "," + ;
                " cpros = "     + EscaparSQL(ALLTRIM(THIS.this_cProduto))         + "," + ;
                " mats = "      + EscaparSQL(ALLTRIM(THIS.this_cMaterial)) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cChaveUnica))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Buscar - Lista registros no cursor_4c_Dados (grid da Lista)
    * SELECT * (fiel ao legado: lcQrySer = [Select * From SigCdSvc])
    *==========================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, ccats, grupos, contas, coefs, cmoeds," + ;
                " bases, grufins, coefretrs, cpros, mats FROM SigCdSvc"

            IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY ccats, grupos, contas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar " + CHR(237) + "ndices de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar " + CHR(237) + "ndices de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarPorCodigo - Carrega um registro pela chave primaria (cidchaves)
    *==========================================================================
    PROCEDURE CarregarPorCodigo(par_cCidchaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, ccats, grupos, contas, coefs, cmoeds," + ;
                " bases, grufins, coefretrs, cpros, mats" + ;
                " FROM SigCdSvc" + ;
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
            MsgErro("Erro ao carregar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ExecutarExclusao - DELETE em SigCdSvc pela chave primaria (cidchaves)
    *==========================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSvc WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cChaveUnica))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao excluir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
