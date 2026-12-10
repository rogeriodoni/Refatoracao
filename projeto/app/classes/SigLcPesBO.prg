*====================================================================
* SigLcPesBO.prg
*
* Business Object para Pesagem - item de pesagem (linha do produto pesado)
* Tabela principal: SigCdPsi (cidchaves PK Fortyus, Codigos+Emps ligam ao
* cabecalho da sessao de pesagem - SigCdPsc)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcPesBO AS BusinessBase

    *-- Propriedades da entidade (SigCdPsi)
    this_cCidchaves = ""   && cidchaves char(20) - PK tecnica (UUID fUniqueIds)
    this_cEmps      = ""   && emps char(3)       - empresa
    this_nCodigos   = 0    && codigos numeric(6,0) - codigo da sessao de pesagem (SigCdPsc)
    this_cCpros     = ""   && cpros char(14)     - codigo do produto
    this_nQtds      = 0    && qtds numeric(11,3) - quantidade
    this_cObs       = ""   && obs char(50)       - observacao
    this_cTpops     = ""   && tpops char(15)     - tipo de material/operacao
    this_nNoss      = 0    && noss numeric(10,0) - numero da O.S.
    this_cUsuars    = ""   && usuars char(10)    - usuario
    this_nPesos     = 0    && pesos numeric(11,3) - peso
    this_cCunips    = ""   && cunips char(3)     - unidade de peso
    this_nPeso2s    = 0    && peso2s numeric(11,3) - segundo peso (tara)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigCdPsi"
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
    * LimparDados - A BusinessBase so limpa this_cMensagemErro, entao sem
    * este override o BO levava o estado de uma linha da grade para a
    * seguinte (erro414: a 2a linha da pesagem ia ao banco com a cidchaves
    * da 1a). NovoRegistro() chama este metodo, por isso GravarItens() faz
    * NovoRegistro() ANTES de FormParaBO().
    *====================================================================
    PROCEDURE LimparDados()
        DODEFAULT()
        THIS.this_cCidchaves = ""
        THIS.this_cEmps      = ""
        THIS.this_nCodigos   = 0
        THIS.this_cCpros     = ""
        THIS.this_nQtds      = 0
        THIS.this_cObs       = ""
        THIS.this_cTpops     = ""
        THIS.this_nNoss      = 0
        THIS.this_cUsuars    = ""
        THIS.this_nPesos     = 0
        THIS.this_cCunips    = ""
        THIS.this_nPeso2s    = 0
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Mapeia campos do cursor crSigCdPsi (ou
    * cursor_4c_* equivalente) para as propriedades do BO
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidchaves = TratarNulo(cidchaves, "C")
            THIS.this_cEmps      = TratarNulo(emps, "C")
            THIS.this_nCodigos   = TratarNulo(codigos, "N")
            THIS.this_cCpros     = TratarNulo(cpros, "C")
            THIS.this_nQtds      = TratarNulo(qtds, "N")
            THIS.this_cObs       = TratarNulo(obs, "C")
            THIS.this_cTpops     = TratarNulo(tpops, "C")
            THIS.this_nNoss      = TratarNulo(noss, "N")
            THIS.this_cUsuars    = TratarNulo(usuars, "C")
            THIS.this_nPesos     = TratarNulo(pesos, "N")
            THIS.this_cCunips    = TratarNulo(cunips, "C")
            THIS.this_nPeso2s    = TratarNulo(peso2s, "N")
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * Inserir - INSERT em SigCdPsi. Gera cidchaves via fUniqueIds()
    * (PK tecnica Fortyus - transcrito de Grupo_Salva.Salva.Click:
    * "Replace ... cIdChaves With fUniqueIds()")
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            *-- SEMPRE uma chave nova, nunca "so se estiver vazia": Inserir()
            *-- cria um registro NOVO, e no legado o fUniqueIds() fica DENTRO
            *-- do laco que grava os itens, uma chave por linha:
            *--   Select xPesaI / Scan
            *--      Select crSigCdPsi / Append Blank / Gather Memvar Memo
            *--      Replace Codigos With ..., Emps With ...,
            *--              cIdChaves With fUniqueIds()
            *-- Com o guard IF EMPTY(), a 2a linha da pesagem reaproveitava a
            *-- chave da 1a (this_cCidchaves continua preenchida de uma linha
            *-- para a outra, porque LimparDados nao eh sobrescrito neste BO) e
            *-- o SQL Server recusava com "Violacao da restricao PRIMARY KEY
            *-- 'sigcdpsi_cidchaves'" (erro414).
            THIS.this_cCidchaves = fUniqueIds()

            loc_cSQL = "INSERT INTO SigCdPsi" + ;
                " (cidchaves, emps, codigos, cpros, qtds, obs," + ;
                "  tpops, noss, usuars, pesos, cunips, peso2s)" + ;
                " VALUES (" + ;
                EscaparSQL(ALLTRIM(THIS.this_cCidchaves)) + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cEmps))      + ", " + ;
                FormatarNumeroSQL(THIS.this_nCodigos, 0)  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCpros))     + ", " + ;
                FormatarNumeroSQL(THIS.this_nQtds, 3)     + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cObs))       + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cTpops))     + ", " + ;
                FormatarNumeroSQL(THIS.this_nNoss, 0)     + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cUsuars))    + ", " + ;
                FormatarNumeroSQL(THIS.this_nPesos, 3)    + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCunips))    + ", " + ;
                FormatarNumeroSQL(THIS.this_nPeso2s, 3)   + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir item de Pesagem:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir item de Pesagem:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE em SigCdPsi pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigCdPsi SET" + ;
                " emps = "    + EscaparSQL(ALLTRIM(THIS.this_cEmps))   + "," + ;
                " codigos = " + FormatarNumeroSQL(THIS.this_nCodigos, 0) + "," + ;
                " cpros = "   + EscaparSQL(ALLTRIM(THIS.this_cCpros))  + "," + ;
                " qtds = "    + FormatarNumeroSQL(THIS.this_nQtds, 3)  + "," + ;
                " obs = "     + EscaparSQL(ALLTRIM(THIS.this_cObs))    + "," + ;
                " tpops = "   + EscaparSQL(ALLTRIM(THIS.this_cTpops))  + "," + ;
                " noss = "    + FormatarNumeroSQL(THIS.this_nNoss, 0)  + "," + ;
                " usuars = "  + EscaparSQL(ALLTRIM(THIS.this_cUsuars)) + "," + ;
                " pesos = "   + FormatarNumeroSQL(THIS.this_nPesos, 3) + "," + ;
                " cunips = "  + EscaparSQL(ALLTRIM(THIS.this_cCunips)) + "," + ;
                " peso2s = "  + FormatarNumeroSQL(THIS.this_nPeso2s, 3) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar item de Pesagem:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar item de Pesagem:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
