*============================================================================
* SigIdIspBO.prg - Business Object para Indice de Diluicao - Servicos Polidor
*
* Tabela: SigCdSpl
* PK: cidchaves (char 20, gerada por fUniqueIds)
* Indice de busca (legado): grupos + contas (tag CcGruCon)
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*============================================================================

DEFINE CLASS SigIdIspBO AS BusinessBase

    *==========================================================================
    * Propriedades da entidade SigCdSpl (campos do banco)
    *==========================================================================
    this_cChaveUnica               = ""    && cidchaves char(20) - PK gerada por fUniqueIds
    this_cGrupo                    = ""    && grupos    char(10) - Grupo (FK SigCdGcr.Codigos)
    this_cConta                    = ""    && contas    char(10) - Conta (FK SigCdCli.Iclis)
    this_cGrupoFinanceiro          = ""    && grufins   char(10) - Grupo Financeiro (FK SigCdGcr.Codigos)
    this_cMoeda                    = ""    && cmoeds    char(3)  - Moeda (FK SigCdMoe.CMoes)
    this_nCoeficiente              = 0     && coefs     numeric(7,4) - Coeficiente
    this_nCoeficienteRetrabalho    = 0     && coefretrs numeric(7,4) - Coeficiente de Retrabalho

    *==========================================================================
    * Init - Configura tabela e campo chave do BusinessBase
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSpl"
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
    * CarregarDoCursor - Mapeia campos do cursor crSigCdSpl para as propriedades
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cChaveUnica            = NVL(cidchaves, "")
            THIS.this_cGrupo                 = NVL(grupos, "")
            THIS.this_cConta                 = NVL(contas, "")
            THIS.this_cGrupoFinanceiro       = NVL(grufins, "")
            THIS.this_cMoeda                 = NVL(cmoeds, "")
            THIS.this_nCoeficiente           = NVL(coefs, 0)
            THIS.this_nCoeficienteRetrabalho = NVL(coefretrs, 0)
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * Inserir - INSERT em SigCdSpl. Gera cidchaves via fUniqueIds()
    *==========================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cChaveUnica = fUniqueIds()

            loc_cSQL = "INSERT INTO SigCdSpl" + ;
                " (cidchaves, grupos, contas, grufins, cmoeds, coefs, coefretrs)" + ;
                " VALUES (" + ;
                EscaparSQL(THIS.this_cChaveUnica)                      + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupo))                  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cConta))                  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupoFinanceiro))        + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cMoeda))                  + ", " + ;
                FormatarNumeroSQL(THIS.this_nCoeficiente, 4)           + ", " + ;
                FormatarNumeroSQL(THIS.this_nCoeficienteRetrabalho, 4) + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                    "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Atualizar - UPDATE em SigCdSpl pela chave primaria (cidchaves)
    *==========================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigCdSpl SET" + ;
                " grupos = "    + EscaparSQL(ALLTRIM(THIS.this_cGrupo))              + "," + ;
                " contas = "    + EscaparSQL(ALLTRIM(THIS.this_cConta))              + "," + ;
                " grufins = "   + EscaparSQL(ALLTRIM(THIS.this_cGrupoFinanceiro))    + "," + ;
                " cmoeds = "    + EscaparSQL(ALLTRIM(THIS.this_cMoeda))              + "," + ;
                " coefs = "     + FormatarNumeroSQL(THIS.this_nCoeficiente, 4)       + "," + ;
                " coefretrs = " + FormatarNumeroSQL(THIS.this_nCoeficienteRetrabalho, 4) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cChaveUnica))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                    "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Buscar - Lista registros no cursor_4c_Dados (grid da Lista)
    * Fiel ao legado (lcQrySer = [Select * From SigCdSpl]); ordenado pelo
    * indice de busca do legado (tag CcGruCon = grupos+contas)
    *==========================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, grupos, contas, grufins, cmoeds," + ;
                " coefs, coefretrs FROM SigCdSpl"

            IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY grupos, contas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar " + CHR(237) + "ndices de dilui" + CHR(231) + CHR(227) + ;
                    "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar " + CHR(237) + "ndices de dilui" + CHR(231) + CHR(227) + ;
                "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + loc_oErro.Message, "Erro")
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
            loc_cSQL = "SELECT cidchaves, grupos, contas, grufins, cmoeds," + ;
                " coefs, coefretrs" + ;
                " FROM SigCdSpl" + ;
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
            MsgErro("Erro ao carregar " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ValidarDados - Validacoes transcritas de
    * Pagina.Dados.Grupo_Salva.Salva.Click (SIGIDISP.SCX):
    *   1) Grupo Financeiro obrigatorio (Grufins)
    *   2) Em INSERIR, nao pode existir outro registro com o mesmo
    *      Grupo+Conta (lcQuery "Select grupos,contas From SigCdSpl Where
    *      grupos=... and contas=...")
    *==========================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cSQL, loc_nResultado
        loc_lValido = .T.

        IF EMPTY(ALLTRIM(THIS.this_cGrupoFinanceiro))
            THIS.this_cMensagemErro = "Obrigat" + CHR(243) + "rio informar o Grupo Financeiro."
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND THIS.this_lNovoRegistro
            TRY
                loc_cSQL = "SELECT grupos, contas FROM SigCdSpl" + ;
                    " WHERE grupos = " + EscaparSQL(ALLTRIM(THIS.this_cGrupo)) + ;
                    " AND contas = "   + EscaparSQL(ALLTRIM(THIS.this_cConta))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Duplicata")

                IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Duplicata") > 0
                    THIS.this_cMensagemErro = "J" + CHR(225) + " existe um registro com este grupo e conta."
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

    *==========================================================================
    * ExecutarExclusao - DELETE em SigCdSpl pela chave primaria (cidchaves)
    *==========================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSpl WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cChaveUnica))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao excluir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                    "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir " + CHR(237) + "ndice de dilui" + CHR(231) + CHR(227) + ;
                "o de Servi" + CHR(231) + "os Polidor:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
