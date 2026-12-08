*====================================================================
* SigOpSitBO.prg
*
* Business Object para discriminacao de item (Tamanho/Cor/Embalagem)
* movimentado em operacoes (SigOpSit - Descricao do Item)
* Tabela: SigMvIts
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigOpSitBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigMvIts)
    this_cCidChaves     = ""    && cidchaves char(20) - PK
    this_nCitens        = 0     && citens numeric(4,0)
    this_cEmps          = ""    && emps char(3)
    this_cDopes         = ""    && dopes char(20)
    this_nNumes         = 0     && numes numeric(6,0)
    this_cCpros         = ""    && cpros char(14)
    this_cCodEmbs       = ""    && codembs char(3)
    this_cCodTams       = ""    && codtams char(4)
    this_cCodCors       = ""    && codcors char(4)
    this_nQtds          = 0     && qtds numeric(9,3)
    this_nAQtds         = 0     && aqtds numeric(9,3)
    this_nQtdEmbs       = 0     && qtdembs numeric(5,1)
    this_nAQtdEmbs      = 0     && aqtdembs numeric(5,1)
    this_nQtBaixas      = 0     && qtbaixas numeric(9,3)
    this_nPrEmbs        = 0     && prembs numeric(9,3)
    this_cCodEmbEnts    = ""    && codembents char(3)
    this_nQtdEnts       = 0     && qtdents numeric(9,3)
    this_nCodBarras     = 0     && codbarras numeric(14,0)
    this_nPesos         = 0     && pesos numeric(9,3)
    this_nQtBxProds     = 0     && qtbxprods numeric(9,3)
    this_nQtProds       = 0     && qtprods numeric(9,3)
    this_dDataTrans     = {}    && datatrans datetime NULL
    this_cLocals        = ""    && locals char(10)
    this_nNTrans        = 0     && ntrans numeric(6,0)
    this_nQtReservas    = 0     && qtreservas numeric(9,3)
    this_cEmpDopNums    = ""    && empdopnums char(29)
    this_lChkSubN       = .F.   && chksubn bit
    this_nCompris       = 0     && compris numeric(6,2)
    this_dDtAlts        = {}    && dtalts datetime NULL
    this_cChaveExterna  = ""    && chaveexterna char(33)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMvIts"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigOpSitBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Chave real da tabela (cidchaves, PK fisica)
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Carrega do cursor SQL para as propriedades do BO.
    * SEMPRE usa SELECT (par_cAliasCursor) antes de acessar os campos -
    * "campo" fora disso eh sintaxe invalida em VFP9 (regra #9 CLAUDE.md).
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                THIS.this_cCidChaves    = TratarNulo(cidchaves, "")
                THIS.this_nCitens       = TratarNulo(citens, 0)
                THIS.this_cEmps         = TratarNulo(emps, "")
                THIS.this_cDopes        = TratarNulo(dopes, "")
                THIS.this_nNumes        = TratarNulo(numes, 0)
                THIS.this_cCpros        = TratarNulo(cpros, "")
                THIS.this_cCodEmbs      = TratarNulo(codembs, "")
                THIS.this_cCodTams      = TratarNulo(codtams, "")
                THIS.this_cCodCors      = TratarNulo(codcors, "")
                THIS.this_nQtds         = TratarNulo(qtds, 0)
                THIS.this_nAQtds        = TratarNulo(aqtds, 0)
                THIS.this_nQtdEmbs      = TratarNulo(qtdembs, 0)
                THIS.this_nAQtdEmbs     = TratarNulo(aqtdembs, 0)
                THIS.this_nQtBaixas     = TratarNulo(qtbaixas, 0)
                THIS.this_nPrEmbs       = TratarNulo(prembs, 0)
                THIS.this_cCodEmbEnts   = TratarNulo(codembents, "")
                THIS.this_nQtdEnts      = TratarNulo(qtdents, 0)
                THIS.this_nCodBarras    = TratarNulo(codbarras, 0)
                THIS.this_nPesos        = TratarNulo(pesos, 0)
                THIS.this_nQtBxProds    = TratarNulo(qtbxprods, 0)
                THIS.this_nQtProds      = TratarNulo(qtprods, 0)
                THIS.this_dDataTrans    = TratarNulo(datatrans, {})
                THIS.this_cLocals       = TratarNulo(locals, "")
                THIS.this_nNTrans       = TratarNulo(ntrans, 0)
                THIS.this_nQtReservas   = TratarNulo(qtreservas, 0)
                THIS.this_cEmpDopNums   = TratarNulo(empdopnums, "")
                THIS.this_nCompris      = TratarNulo(compris, 0)
                THIS.this_dDtAlts       = TratarNulo(dtalts, {})
                THIS.this_cChaveExterna = TratarNulo(chaveexterna, "")

                IF VARTYPE(chksubn) = "L"
                    THIS.this_lChkSubN = chksubn
                ELSE
                    THIS.this_lChkSubN = (NVL(chksubn, 0) = 1)
                ENDIF

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * BuscarItensMovimento - Carrega as linhas de SigMvIts do item de
    * movimento informado (emps/dopes/numes/citens), equivalente ao Init
    * legado ("Select * From crTpmMvIts Where CItens = crTpmMvItn.CItens",
    * Fase 7). SQLEXEC SEMPRE em cursor temporario (cursor_4c_ItensMovTemp)
    * - o form faz ZAP + APPEND FROM DBF() no cursor_4c_Dados ja ligado ao
    * grid (regra "SQLEXEC sobre alias de grid zera ColumnCount",
    * CLAUDE.md), nunca SQLEXEC direto nele. A lista de colunas do SELECT
    * fica na MESMA ORDEM do CREATE CURSOR de
    * FormSigOpSit.ConfigurarGrid (regra "ordem identica em todos os
    * locais").
    *====================================================================
    PROCEDURE BuscarItensMovimento(par_cEmps, par_cDopes, par_nNumes, par_nCitens)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cEmps, loc_cDopes, loc_nNumes, loc_nCitens
        loc_lSucesso = .F.

        *-- Conexao conferida por TYPE() antes do SQLEXEC: com a conexao
        *-- indisponivel a variavel global pode nem existir, e "SQLEXEC(
        *-- gnConnHandle, ...)" estoura "Variable 'GNCONNHANDLE' is not found"
        *-- - erro que acusa uma variavel em vez da conexao e manda o
        *-- diagnostico para o lugar errado (mesmo guard de sigopproBO).
        IF TYPE("gnConnHandle") <> "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco n" + ;
                                      CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            loc_cEmps   = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, "")
            loc_cDopes  = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, "")
            loc_nNumes  = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, 0)
            loc_nCitens = IIF(VARTYPE(par_nCitens) = "N", par_nCitens, 0)

            loc_cSQL = "SELECT cidchaves, citens, codtams, codcors, codembs, qtdembs, qtds,"
            loc_cSQL = loc_cSQL + " codembents, qtdents, pesos, codbarras FROM SigMvIts WHERE"
            loc_cSQL = loc_cSQL + " emps = "     + EscaparSQL(LEFT(loc_cEmps, 3))
            loc_cSQL = loc_cSQL + " AND dopes = "  + EscaparSQL(LEFT(loc_cDopes, 20))
            loc_cSQL = loc_cSQL + " AND numes = "  + FormatarNumeroSQL(loc_nNumes, 0)
            loc_cSQL = loc_cSQL + " AND citens = " + FormatarNumeroSQL(loc_nCitens, 0)
            loc_cSQL = loc_cSQL + " ORDER BY cidchaves"

            IF USED("cursor_4c_ItensMovTemp")
                USE IN cursor_4c_ItensMovTemp
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ItensMovTemp")

            IF loc_nResultado < 0
                MsgErro("Erro ao buscar itens do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.BuscarItensMovimento")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro em SigMvIts (PROTECTED, chamado por
    * BusinessBase.Salvar() quando this_lNovoRegistro = .T.). cidchaves eh
    * a PK real da tabela - NUNCA string vazia, senao o 2o registro colide
    * no indice unico (regra #22 CLAUDE.md). empdopnums eh chave POSICIONAL
    * (Emps char(3) + Dopes char(20) + Str(Numes,6) = 29) - NUNCA ALLTRIM
    * nas partes internas, o padding faz parte da chave (regra #42).
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_cCidchaves, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cCidchaves = LEFT(fUniqueIds(), 20)
            THIS.this_cCidChaves  = loc_cCidchaves
            THIS.this_cEmpDopNums = PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cDopes, 20) + STR(THIS.this_nNumes, 6)

            loc_cSQL = "INSERT INTO SigMvIts ("
            loc_cSQL = loc_cSQL + "cidchaves, citens, emps, dopes, numes, cpros, codembs, codtams,"
            loc_cSQL = loc_cSQL + "codcors, qtds, aqtds, qtdembs, aqtdembs, qtbaixas, prembs, codembents,"
            loc_cSQL = loc_cSQL + "qtdents, codbarras, pesos, qtbxprods, qtprods, datatrans, locals, ntrans,"
            loc_cSQL = loc_cSQL + "qtreservas, empdopnums, chksubn, compris, dtalts, chaveexterna"
            loc_cSQL = loc_cSQL + ") VALUES ("
            loc_cSQL = loc_cSQL + EscaparSQL(loc_cCidchaves) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCitens, 0) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cEmps, 3)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cDopes, 20)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nNumes, 0) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCpros, 14)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodEmbs, 3)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodTams, 4)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodCors, 4)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nAQtds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nAQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtBaixas, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nPrEmbs, 3) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodEmbEnts, 3)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtdEnts, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCodBarras, 0) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nPesos, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtBxProds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtProds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarDataSQL(THIS.this_dDataTrans) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nNTrans, 0) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtReservas, 3) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cEmpDopNums, 29)) + ","
            *-- IIF devolvendo NUMERO dentro da concatenacao estoura
            *-- "Operator/operand type mismatch" ao GRAVAR (compila limpo):
            *-- o literal do bit vai como STRING.
            loc_cSQL = loc_cSQL + IIF(THIS.this_lChkSubN, "1", "0") + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCompris, 2) + ","
            loc_cSQL = loc_cSQL + FormatarDataSQL(THIS.this_dDtAlts) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cChaveExterna, 33)) + ")"

            IF USED("cursor_4c_Insert")
                USE IN cursor_4c_Insert
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Insert")

            IF loc_nResultado < 0
                MsgErro("Erro ao inserir item do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                THIS.RegistrarAuditoria("INSERT")
                IF USED("cursor_4c_Insert")
                    USE IN cursor_4c_Insert
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente em SigMvIts (WHERE cidchaves,
    * PK fisica real da tabela - regra #22 CLAUDE.md).
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cEmpDopNums = PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cDopes, 20) + STR(THIS.this_nNumes, 6)

            loc_cSQL = "UPDATE SigMvIts SET"
            loc_cSQL = loc_cSQL + " citens = "     + FormatarNumeroSQL(THIS.this_nCitens, 0) + ","
            loc_cSQL = loc_cSQL + " emps = "       + EscaparSQL(LEFT(THIS.this_cEmps, 3)) + ","
            loc_cSQL = loc_cSQL + " dopes = "      + EscaparSQL(LEFT(THIS.this_cDopes, 20)) + ","
            loc_cSQL = loc_cSQL + " numes = "      + FormatarNumeroSQL(THIS.this_nNumes, 0) + ","
            loc_cSQL = loc_cSQL + " cpros = "      + EscaparSQL(LEFT(THIS.this_cCpros, 14)) + ","
            loc_cSQL = loc_cSQL + " codembs = "    + EscaparSQL(LEFT(THIS.this_cCodEmbs, 3)) + ","
            loc_cSQL = loc_cSQL + " codtams = "    + EscaparSQL(LEFT(THIS.this_cCodTams, 4)) + ","
            loc_cSQL = loc_cSQL + " codcors = "    + EscaparSQL(LEFT(THIS.this_cCodCors, 4)) + ","
            loc_cSQL = loc_cSQL + " qtds = "       + FormatarNumeroSQL(THIS.this_nQtds, 3) + ","
            loc_cSQL = loc_cSQL + " aqtds = "      + FormatarNumeroSQL(THIS.this_nAQtds, 3) + ","
            loc_cSQL = loc_cSQL + " qtdembs = "    + FormatarNumeroSQL(THIS.this_nQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + " aqtdembs = "   + FormatarNumeroSQL(THIS.this_nAQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + " qtbaixas = "   + FormatarNumeroSQL(THIS.this_nQtBaixas, 3) + ","
            loc_cSQL = loc_cSQL + " prembs = "     + FormatarNumeroSQL(THIS.this_nPrEmbs, 3) + ","
            loc_cSQL = loc_cSQL + " codembents = " + EscaparSQL(LEFT(THIS.this_cCodEmbEnts, 3)) + ","
            loc_cSQL = loc_cSQL + " qtdents = "    + FormatarNumeroSQL(THIS.this_nQtdEnts, 3) + ","
            loc_cSQL = loc_cSQL + " codbarras = "  + FormatarNumeroSQL(THIS.this_nCodBarras, 0) + ","
            loc_cSQL = loc_cSQL + " pesos = "      + FormatarNumeroSQL(THIS.this_nPesos, 3) + ","
            loc_cSQL = loc_cSQL + " qtbxprods = "  + FormatarNumeroSQL(THIS.this_nQtBxProds, 3) + ","
            loc_cSQL = loc_cSQL + " qtprods = "    + FormatarNumeroSQL(THIS.this_nQtProds, 3) + ","
            loc_cSQL = loc_cSQL + " datatrans = "  + FormatarDataSQL(THIS.this_dDataTrans) + ","
            loc_cSQL = loc_cSQL + " locals = "     + EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ","
            loc_cSQL = loc_cSQL + " ntrans = "     + FormatarNumeroSQL(THIS.this_nNTrans, 0) + ","
            loc_cSQL = loc_cSQL + " qtreservas = " + FormatarNumeroSQL(THIS.this_nQtReservas, 3) + ","
            loc_cSQL = loc_cSQL + " empdopnums = " + EscaparSQL(LEFT(THIS.this_cEmpDopNums, 29)) + ","
            loc_cSQL = loc_cSQL + " chksubn = "    + IIF(THIS.this_lChkSubN, "1", "0") + ","
            loc_cSQL = loc_cSQL + " compris = "    + FormatarNumeroSQL(THIS.this_nCompris, 2) + ","
            loc_cSQL = loc_cSQL + " dtalts = "     + FormatarDataSQL(THIS.this_dDtAlts) + ","
            loc_cSQL = loc_cSQL + " chaveexterna = " + EscaparSQL(LEFT(THIS.this_cChaveExterna, 33))
            loc_cSQL = loc_cSQL + " WHERE cidchaves = " + EscaparSQL(THIS.this_cCidChaves)

            IF USED("cursor_4c_Update")
                USE IN cursor_4c_Update
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Update")

            IF loc_nResultado < 0
                MsgErro("Erro ao atualizar item do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                THIS.RegistrarAuditoria("UPDATE")
                IF USED("cursor_4c_Update")
                    USE IN cursor_4c_Update
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
