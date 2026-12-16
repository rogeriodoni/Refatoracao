*====================================================================
* sigopsitBO.prg
*
* Business Object para "Descricao do Item" (sub-nivel de item: Tamanho /
* Cor / Embalagem / Quantidade / Peso / Codigo de Barras)
* Tabela: SigMvIts (PK cidchaves)
* Herda de: BusinessBase
*
* FASE 1/8: propriedades e Init.
* Colunas conferidas em docs/schema.sql (UTF-16).
*====================================================================

DEFINE CLASS sigopsitBO AS BusinessBase

    *-- Colunas de SigMvIts (nomes preservam o sufixo "s" do banco)
    this_cCidchaves   = ""    && cidchaves char(20) - PK
    this_nCitens      = 0     && citens numeric(4,0)
    this_cEmps        = ""    && emps char(3)
    this_cDopes       = ""    && dopes char(20)
    this_nNumes       = 0     && numes numeric(6,0)
    this_cCpros       = ""    && cpros char(14)
    this_cCodembs     = ""    && codembs char(3)
    this_cCodtams     = ""    && codtams char(4)
    this_cCodcors     = ""    && codcors char(4)
    this_nQtds        = 0     && qtds numeric(9,3)
    this_nAqtds       = 0     && aqtds numeric(9,3)
    this_nQtdembs     = 0     && qtdembs numeric(5,1)
    this_nAqtdembs    = 0     && aqtdembs numeric(5,1)
    this_nQtbaixas    = 0     && qtbaixas numeric(9,3)
    this_nPrembs      = 0     && prembs numeric(9,3)
    this_cCodembents  = ""    && codembents char(3)
    this_nQtdents     = 0     && qtdents numeric(9,3)
    this_nCodbarras   = 0     && codbarras numeric(14,0)
    this_nPesos       = 0     && pesos numeric(8,3)
    this_nQtbxprods   = 0     && qtbxprods numeric(9,3)
    this_nQtprods     = 0     && qtprods numeric(9,3)
    this_dDatatrans   = {}    && datatrans datetime NULL
    this_cLocals      = ""    && locals char(10)
    this_nNtrans      = 0     && ntrans numeric(6,0)
    this_nQtreservas  = 0     && qtreservas numeric(9,3)
    this_cEmpdopnums  = ""    && empdopnums char(29)
    this_lChksubn     = .F.   && chksubn bit
    this_nCompris     = 0     && compris numeric(6,2)
    this_dDtalts      = {}    && dtalts datetime NULL
    this_cChaveexterna = ""   && chaveexterna char(33)

    *-- Contexto recebido do form pai (legado: poForm / pnDatSes)
    this_cOpEscolha    = ""   && INSERIR / ALTERAR / CONSULTAR (legado Op_Escolha)
    this_nDataSession  = 0    && DataSession do form pai (legado pnDatSes)
    this_cFiltroLinha  = ""   && expressao de linha vazia (legado cWhere)
    this_lSubNivel     = .F.  && existe sub-nivel obrigatorio (legado lSubNivel)
    this_nProximoItem  = 1    && contador de linhas da grade (legado nCItem2)

    *-- Nomes dos cursores usados pela tela
    this_cCursorItens  = "crTpmMvIts"     && itens do sub-nivel (RecordSource da grade)
    this_cCursorItem   = "crTpmMvItn"     && item pai
    this_cCursorGrupo  = "CrTmpGru"       && grupo do produto
    this_cCursorOper   = "CrSigCdOpe"     && configuracao da operacao
    this_cCursorDesc   = "csTmpDesc"      && descricoes auxiliares da grade

    *-- Estado calculado pelos metodos de negocio (Fase 2)
    this_lDescTams     = .F.  && coluna "Descricao do Tamanho" visivel
    this_lDescCors     = .F.  && coluna "Descricao da Cor" visivel
    this_lDescEmbs     = .F.  && coluna "Descricao" da embalagem visivel
    this_nQtdCorrigida = 0    && valor que o form devolve ao controle de Qtde apos recusa
    this_nPrecoEmb     = 0    && preco da embalagem (legado PrecoEmb)
    this_nTotalItens   = 0    && soma de Qtds * QtdEmbs
    this_nTotalPeso    = 0    && soma de Pesos * Qtds * QtdEmbs
    this_nTotalQtde    = 0    && quantidade total (legado _Qtds)
    this_nPesoMedio    = 0    && peso medio (legado _PesoMedio)
    this_nLinhaErro    = 0    && RECNO da linha que recusou a totalizacao

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMvIts"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigopsitBO.Init")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * InicializarValoresPadrao - defaults do registro novo (legado: Insert Into crTpmMvIts)
    *====================================================================
    PROTECTED PROCEDURE InicializarValoresPadrao()
        DODEFAULT()
        THIS.this_cCidchaves = fUniqueIds()
        THIS.this_nQtdembs   = 1
        THIS.this_cCodtams   = " "
        THIS.this_cCodembs   = " "
        THIS.this_cCodembents = " "
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - chave para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidchaves)
    ENDPROC

    *====================================================================
    * MontarChaveEmpDopNums - chave POSICIONAL: 3 + 20 + 6 = 29 (char(29))
    *====================================================================
    PROCEDURE MontarChaveEmpDopNums()
        RETURN PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cDopes, 20) + STR(THIS.this_nNumes, 6)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - le TODAS as colunas de SigMvIts do cursor
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cCidchaves    = TratarNulo(cidchaves,    "")
                THIS.this_nCitens       = TratarNulo(citens,       0)
                THIS.this_cEmps         = TratarNulo(emps,         "")
                THIS.this_cDopes        = TratarNulo(dopes,        "")
                THIS.this_nNumes        = TratarNulo(numes,        0)
                THIS.this_cCpros        = TratarNulo(cpros,        "")
                THIS.this_cCodembs      = TratarNulo(codembs,      "")
                THIS.this_cCodtams      = TratarNulo(codtams,      "")
                THIS.this_cCodcors      = TratarNulo(codcors,      "")
                THIS.this_nQtds         = TratarNulo(qtds,         0)
                THIS.this_nAqtds        = TratarNulo(aqtds,        0)
                THIS.this_nQtdembs      = TratarNulo(qtdembs,      0)
                THIS.this_nAqtdembs     = TratarNulo(aqtdembs,     0)
                THIS.this_nQtbaixas     = TratarNulo(qtbaixas,     0)
                THIS.this_nPrembs       = TratarNulo(prembs,       0)
                THIS.this_cCodembents   = TratarNulo(codembents,   "")
                THIS.this_nQtdents      = TratarNulo(qtdents,      0)
                THIS.this_nCodbarras    = TratarNulo(codbarras,    0)
                THIS.this_nPesos        = TratarNulo(pesos,        0)
                THIS.this_nQtbxprods    = TratarNulo(qtbxprods,    0)
                THIS.this_nQtprods      = TratarNulo(qtprods,      0)
                THIS.this_dDatatrans    = TratarNulo(datatrans,    {})
                THIS.this_cLocals       = TratarNulo(locals,       "")
                THIS.this_nNtrans       = TratarNulo(ntrans,       0)
                THIS.this_nQtreservas   = TratarNulo(qtreservas,   0)
                THIS.this_cEmpdopnums   = TratarNulo(empdopnums,   "")
                THIS.this_lChksubn      = ConverterParaLogico(chksubn)
                THIS.this_nCompris      = TratarNulo(compris,      0)
                THIS.this_dDtalts       = TratarNulo(dtalts,       {})
                THIS.this_cChaveexterna = TratarNulo(chaveexterna, "")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar do cursor:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigopsitBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - carrega um item pela PK (cidchaves)
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCidchaves)
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT * FROM SigMvIts WHERE cidchaves = " + EscaparSQL(par_cCidchaves)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ItsTmp")
            IF loc_nResultado > 0 AND USED("cursor_4c_ItsTmp") AND RECCOUNT("cursor_4c_ItsTmp") > 0
                loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_ItsTmp")
            ELSE
                IF loc_nResultado < 0
                    MsgErro("Erro ao buscar item:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF
            IF USED("cursor_4c_ItsTmp")
                USE IN cursor_4c_ItsTmp
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar item:" + CHR(13) + loc_oErro.Message, "sigopsitBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ValidarDados - regras minimas de gravacao do item
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido
        loc_lValido = .T.
        THIS.this_cMensagemErro = ""

        DO CASE
            CASE EMPTY(THIS.this_cCpros)
                THIS.this_cMensagemErro = "Produto n" + CHR(227) + "o informado."
                loc_lValido = .F.
            CASE THIS.this_nCitens <= 0
                THIS.this_cMensagemErro = "Item pai n" + CHR(227) + "o informado."
                loc_lValido = .F.
            CASE THIS.this_nQtds < 0
                THIS.this_cMensagemErro = "Quantidade Inv" + CHR(225) + "lida..."
                loc_lValido = .F.
            CASE THIS.this_nQtds >= 1000000
                THIS.this_cMensagemErro = "Quantidade excede o limite do campo (numeric 9,3)."
                loc_lValido = .F.
            CASE THIS.this_nCodbarras < 0
                THIS.this_cMensagemErro = "C" + CHR(243) + "digo de barras inv" + CHR(225) + "lido."
                loc_lValido = .F.
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *====================================================================
    * Inserir - cobre TODAS as colunas NOT NULL de SigMvIts (schema)
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro, loc_cDataTrans
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidchaves)
                THIS.this_cCidchaves = fUniqueIds()
            ENDIF
            THIS.this_cEmpdopnums = THIS.MontarChaveEmpDopNums()
            loc_cDataTrans = IIF(EMPTY(ConverterParaData(THIS.this_dDatatrans)), "NULL", ;
                FormatarDataSQL(ConverterParaData(THIS.this_dDatatrans)))

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigMvIts (cidchaves, citens, emps, dopes, numes, cpros,
                    codembs, codtams, codcors, qtds, aqtds, qtdembs, aqtdembs,
                    qtbaixas, prembs, codembents, qtdents, codbarras, pesos,
                    qtbxprods, qtprods, datatrans, locals, ntrans, qtreservas,
                    empdopnums, chksubn, compris, dtalts, chaveexterna)
                VALUES (
                    <<EscaparSQL(THIS.this_cCidchaves)>>,
                    <<FormatarNumeroSQL(THIS.this_nCitens, 0)>>,
                    <<EscaparSQL(LEFT(THIS.this_cEmps, 3))>>,
                    <<EscaparSQL(LEFT(THIS.this_cDopes, 20))>>,
                    <<FormatarNumeroSQL(THIS.this_nNumes, 0)>>,
                    <<EscaparSQL(LEFT(THIS.this_cCpros, 14))>>,
                    <<EscaparSQL(LEFT(THIS.this_cCodembs, 3))>>,
                    <<EscaparSQL(LEFT(THIS.this_cCodtams, 4))>>,
                    <<EscaparSQL(LEFT(THIS.this_cCodcors, 4))>>,
                    <<FormatarNumeroSQL(THIS.this_nQtds, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nAqtds, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nQtdembs, 1)>>,
                    <<FormatarNumeroSQL(THIS.this_nAqtdembs, 1)>>,
                    <<FormatarNumeroSQL(THIS.this_nQtbaixas, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nPrembs, 3)>>,
                    <<EscaparSQL(LEFT(THIS.this_cCodembents, 3))>>,
                    <<FormatarNumeroSQL(THIS.this_nQtdents, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nCodbarras, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nPesos, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nQtbxprods, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nQtprods, 3)>>,
                    <<loc_cDataTrans>>,
                    <<EscaparSQL(LEFT(THIS.this_cLocals, 10))>>,
                    <<FormatarNumeroSQL(THIS.this_nNtrans, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nQtreservas, 3)>>,
                    <<EscaparSQL(THIS.this_cEmpdopnums)>>,
                    <<IIF(THIS.this_lChksubn, "1", "0")>>,
                    <<FormatarNumeroSQL(THIS.this_nCompris, 2)>>,
                    GETDATE(),
                    <<EscaparSQL(LEFT(THIS.this_cChaveexterna, 33))>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao inserir item:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigopsitBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE pela PK; dtalts sempre GETDATE() (server-side)
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro, loc_cDataTrans
        loc_lSucesso = .F.

        TRY
            THIS.this_cEmpdopnums = THIS.MontarChaveEmpDopNums()
            loc_cDataTrans = IIF(EMPTY(ConverterParaData(THIS.this_dDatatrans)), "NULL", ;
                FormatarDataSQL(ConverterParaData(THIS.this_dDatatrans)))

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigMvIts SET
                    citens = <<FormatarNumeroSQL(THIS.this_nCitens, 0)>>,
                    emps = <<EscaparSQL(LEFT(THIS.this_cEmps, 3))>>,
                    dopes = <<EscaparSQL(LEFT(THIS.this_cDopes, 20))>>,
                    numes = <<FormatarNumeroSQL(THIS.this_nNumes, 0)>>,
                    cpros = <<EscaparSQL(LEFT(THIS.this_cCpros, 14))>>,
                    codembs = <<EscaparSQL(LEFT(THIS.this_cCodembs, 3))>>,
                    codtams = <<EscaparSQL(LEFT(THIS.this_cCodtams, 4))>>,
                    codcors = <<EscaparSQL(LEFT(THIS.this_cCodcors, 4))>>,
                    qtds = <<FormatarNumeroSQL(THIS.this_nQtds, 3)>>,
                    aqtds = <<FormatarNumeroSQL(THIS.this_nAqtds, 3)>>,
                    qtdembs = <<FormatarNumeroSQL(THIS.this_nQtdembs, 1)>>,
                    aqtdembs = <<FormatarNumeroSQL(THIS.this_nAqtdembs, 1)>>,
                    qtbaixas = <<FormatarNumeroSQL(THIS.this_nQtbaixas, 3)>>,
                    prembs = <<FormatarNumeroSQL(THIS.this_nPrembs, 3)>>,
                    codembents = <<EscaparSQL(LEFT(THIS.this_cCodembents, 3))>>,
                    qtdents = <<FormatarNumeroSQL(THIS.this_nQtdents, 3)>>,
                    codbarras = <<FormatarNumeroSQL(THIS.this_nCodbarras, 0)>>,
                    pesos = <<FormatarNumeroSQL(THIS.this_nPesos, 3)>>,
                    qtbxprods = <<FormatarNumeroSQL(THIS.this_nQtbxprods, 3)>>,
                    qtprods = <<FormatarNumeroSQL(THIS.this_nQtprods, 3)>>,
                    datatrans = <<loc_cDataTrans>>,
                    locals = <<EscaparSQL(LEFT(THIS.this_cLocals, 10))>>,
                    ntrans = <<FormatarNumeroSQL(THIS.this_nNtrans, 0)>>,
                    qtreservas = <<FormatarNumeroSQL(THIS.this_nQtreservas, 3)>>,
                    empdopnums = <<EscaparSQL(THIS.this_cEmpdopnums)>>,
                    chksubn = <<IIF(THIS.this_lChksubn, "1", "0")>>,
                    compris = <<FormatarNumeroSQL(THIS.this_nCompris, 2)>>,
                    dtalts = GETDATE(),
                    chaveexterna = <<EscaparSQL(LEFT(THIS.this_cChaveexterna, 33))>>
                WHERE cidchaves = <<EscaparSQL(THIS.this_cCidchaves)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao atualizar item:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar:" + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigopsitBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - DELETE pela PK (form chama Excluir() da base)
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigMvIts WHERE cidchaves = " + EscaparSQL(THIS.this_cCidchaves)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao excluir item:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir:" + CHR(13) + loc_oErro.Message, "sigopsitBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ConfigurarFiltroLinha - expressao de "linha vazia" (legado Init: cWhere)
    * Parametros vem do grupo do produto (CrTmpGru: TipoEstos/Cores/Tams/Embs)
    *====================================================================
    PROCEDURE ConfigurarFiltroLinha(par_nTipoEstos, par_nCores, par_nTams, par_nEmbs)
        LOCAL loc_cAlias
        loc_cAlias = THIS.this_cCursorItens
        THIS.this_cFiltroLinha = ".f."

        DO CASE
            CASE par_nTipoEstos = 2 OR (par_nCores = 1 AND par_nTams # 1)
                THIS.this_cFiltroLinha = "EMPTY(" + loc_cAlias + ".CodCors)"
            CASE par_nTipoEstos = 3 OR (par_nCores # 1 AND par_nTams = 1)
                THIS.this_cFiltroLinha = "EMPTY(" + loc_cAlias + ".CodTams)"
            CASE par_nTipoEstos = 4 OR (par_nCores = 1 AND par_nTams = 1)
                THIS.this_cFiltroLinha = "EMPTY(" + loc_cAlias + ".CodCors) AND EMPTY(" + loc_cAlias + ".CodTams)"
            CASE par_nEmbs = 1
                THIS.this_cFiltroLinha = "EMPTY(" + loc_cAlias + ".CodEmbs)"
        ENDCASE

        RETURN THIS.this_cFiltroLinha
    ENDPROC

    *====================================================================
    * LinhaEstaVazia - avalia o filtro sobre a linha corrente do cursor de itens
    *====================================================================
    PROCEDURE LinhaEstaVazia()
        LOCAL loc_lVazia, loc_oErro
        loc_lVazia = .F.

        TRY
            IF USED(THIS.this_cCursorItens) AND !EOF(THIS.this_cCursorItens)
                loc_lVazia = EVALUATE(THIS.this_cFiltroLinha)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigopsitBO.LinhaEstaVazia")
        ENDTRY

        RETURN loc_lVazia
    ENDPROC

    *====================================================================
    * ContarColunasGrade - transcricao do calculo lnNoCols do Init legado
    * Define tambem quais colunas de descricao aparecem (this_lDescTams/Cors/Embs)
    *====================================================================
    PROCEDURE ContarColunasGrade(par_nTipoEstos, par_nCores, par_nTams, par_nEmbs, par_nEntregas, par_nPesos)
        LOCAL loc_nCols
        loc_nCols = 3
        THIS.this_lDescTams = .F.
        THIS.this_lDescCors = .F.
        THIS.this_lDescEmbs = .F.

        IF INLIST(par_nTipoEstos, 3, 4) OR par_nTams = 1
            loc_nCols = loc_nCols + 2
            THIS.this_lDescTams = .T.
        ENDIF

        IF INLIST(par_nTipoEstos, 2, 4) OR par_nCores = 1
            loc_nCols = loc_nCols + 1
            IF !THIS.this_lDescTams
                loc_nCols = loc_nCols + 1
                THIS.this_lDescCors = .T.
            ENDIF
        ENDIF

        IF par_nEmbs = 1
            loc_nCols = loc_nCols + 2
            IF !THIS.this_lDescCors AND !THIS.this_lDescTams
                loc_nCols = loc_nCols + 1
                THIS.this_lDescEmbs = .T.
            ENDIF
        ENDIF

        loc_nCols = loc_nCols + IIF(par_nEntregas = 1, 2, 0) + IIF(par_nPesos = 1, 1, 0)

        RETURN loc_nCols
    ENDPROC

    *====================================================================
    * ColunaSomenteLeitura - regra SLeitura<N> do legado para colunas editaveis
    * par_cTipo: "EMB" (CodEmbs/QtdEmbs/Qtde/Entrega), "PESO"
    *====================================================================
    PROCEDURE ColunaSomenteLeitura(par_cTipo, par_nEPesos, par_nAltEtiqs)
        LOCAL loc_lLeitura, loc_lEdita
        loc_lEdita = (THIS.this_cOpEscolha == "INSERIR") OR ;
            (THIS.this_cOpEscolha == "ALTERAR" AND par_nAltEtiqs # 1)

        IF UPPER(par_cTipo) == "PESO"
            loc_lLeitura = !((INLIST(par_nEPesos, 1, 3) AND INLIST(THIS.this_cOpEscolha, "INSERIR", "ALTERAR")) OR ;
                (THIS.this_cOpEscolha == "ALTERAR" AND par_nAltEtiqs = 1))
        ELSE
            loc_lLeitura = !loc_lEdita
        ENDIF

        RETURN loc_lLeitura
    ENDPROC

    *====================================================================
    * ObterMascaraQuantidade - InputMask da coluna Qtde (legado: lcMask)
    *====================================================================
    PROCEDURE ObterMascaraQuantidade(par_nCasQtds)
        LOCAL loc_nCas
        loc_nCas = IIF(par_nCasQtds = 0, 3, par_nCasQtds)
        RETURN "99999" + IIF(loc_nCas > 0, "." + REPLICATE("9", loc_nCas), "")
    ENDPROC

    *====================================================================
    * ValidarQuantidade - transcricao do Case 'crTpmMvIts.Qtds' do mvalidacolunas
    * Retorna .T. quando a quantidade eh aceita; par_nValorCorrigido leva o valor
    * que o form deve devolver ao controle quando recusada (via this_nQtdCorrigida).
    *====================================================================
    PROCEDURE ValidarQuantidade(par_nQtds, par_nOldValue, par_nQtBaixas, par_nSubNObrigs, par_nChkQtdss, par_nItAutos, par_nUltimaTecla)
        LOCAL loc_lOk
        loc_lOk = .T.
        THIS.this_nQtdCorrigida = par_nQtds
        THIS.this_cMensagemErro = ""

        DO CASE
            CASE par_nUltimaTecla = 27
                THIS.this_nQtdCorrigida = 0

            CASE par_nQtds < 0
                THIS.this_cMensagemErro = "Quantidade Inv" + CHR(225) + "lida..."
                loc_lOk = .F.

            CASE par_nSubNObrigs = 1 AND par_nQtds > par_nQtBaixas
                THIS.this_cMensagemErro = "Quantidade n" + CHR(227) + "o pode ser maior que quantidade a ser baixada..."
                THIS.this_nQtdCorrigida = par_nOldValue
                loc_lOk = .F.

            CASE par_nSubNObrigs # 1 AND THIS.this_lSubNivel AND par_nChkQtdss = 1 ;
                    AND INLIST(par_nItAutos, 1, 3, 4, 5) AND par_nQtds > par_nQtBaixas
                THIS.this_cMensagemErro = "Imposs" + CHR(237) + "vel Baixar Uma Quantidade (" + ;
                    ALLTRIM(STR(par_nQtds, 9, 2)) + ")" + CHR(13) + ;
                    "Maior Que a Pendente no Sub-N" + CHR(237) + "vel (" + ALLTRIM(STR(par_nQtBaixas, 9, 2)) + ")."
                THIS.this_nQtdCorrigida = IIF(!EMPTY(par_nQtBaixas), par_nOldValue, 0)
                loc_lOk = .F.
        ENDCASE

        RETURN loc_lOk
    ENDPROC

    *====================================================================
    * QuantidadeFracionadaBloqueada - legado: SigCdPro x SigCdUni.blqqtdfrac
    * Retorna a unidade bloqueada ("" quando a fracao eh permitida)
    *====================================================================
    PROCEDURE UnidadeBloqueiaFracao(par_cCpros)
        LOCAL loc_cUnidade, loc_cSQL, loc_nResultado, loc_oErro
        loc_cUnidade = ""

        TRY
            loc_cSQL = "SELECT b.blqqtdfrac, a.cunis FROM SigCdPro a JOIN SigCdUni b ON a.cunis = b.cunis " + ;
                "WHERE a.cpros = " + EscaparSQL(par_cCpros)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_QtdFrac")
            IF loc_nResultado > 0 AND USED("cursor_4c_QtdFrac") AND RECCOUNT("cursor_4c_QtdFrac") > 0
                SELECT cursor_4c_QtdFrac
                IF UPPER(ALLTRIM(TratarNulo(blqqtdfrac, "C"))) == "S"
                    loc_cUnidade = ALLTRIM(TratarNulo(cunis, "C"))
                ENDIF
            ENDIF
            IF USED("cursor_4c_QtdFrac")
                USE IN cursor_4c_QtdFrac
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigopsitBO.UnidadeBloqueiaFracao")
        ENDTRY

        RETURN loc_cUnidade
    ENDPROC

    *====================================================================
    * ObterDadosPrecoTamanho - legado: Select PesoMs, Percs, Valor From SigPrTam
    * Preenche cursor_4c_PrTam; devolve .T. quando a consulta executou
    *====================================================================
    PROCEDURE ObterDadosPrecoTamanho(par_cCpros, par_cCodTams)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_PrTam")
                USE IN cursor_4c_PrTam
            ENDIF
            loc_cSQL = "SELECT PesoMs, Percs, Valor FROM SigPrTam WHERE Cpros = " + EscaparSQL(par_cCpros) + ;
                " AND CodTams = " + EscaparSQL(par_cCodTams)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_PrTam")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao consultar tamanho do produto:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigopsitBO.ObterDadosPrecoTamanho")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterMultiplicadorEmbalagem - legado: Select Multis From SigCdEmb Where Cods
    * Retorna Multis (0 quando nao achou); this_nPrecoEmb recebe Precos
    *====================================================================
    PROCEDURE ObterMultiplicadorEmbalagem(par_cCodEmb)
        LOCAL loc_nMultis, loc_cSQL, loc_nResultado, loc_oErro
        loc_nMultis = 0
        THIS.this_nPrecoEmb = 0

        TRY
            loc_cSQL = "SELECT Multis, Precos FROM SigCdEmb WHERE Cods = " + EscaparSQL(par_cCodEmb)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmbTmp")
            IF loc_nResultado > 0 AND USED("cursor_4c_EmbTmp") AND RECCOUNT("cursor_4c_EmbTmp") > 0
                SELECT cursor_4c_EmbTmp
                loc_nMultis = TratarNulo(Multis, "N")
                THIS.this_nPrecoEmb = TratarNulo(Precos, 0)
            ENDIF
            IF USED("cursor_4c_EmbTmp")
                USE IN cursor_4c_EmbTmp
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigopsitBO.ObterMultiplicadorEmbalagem")
        ENDTRY

        RETURN loc_nMultis
    ENDPROC

    *====================================================================
    * CalcularQtdEntrega - legado: QtdEnts = QtdEmbs * Qtds / Multis da emb. de entrega
    *====================================================================
    PROCEDURE CalcularQtdEntrega(par_nQtdEmbs, par_nQtds, par_cCodEmbEnt)
        LOCAL loc_nMultis, loc_nQtdEnts
        loc_nQtdEnts = 0
        IF !EMPTY(par_cCodEmbEnt)
            loc_nMultis = THIS.ObterMultiplicadorEmbalagem(par_cCodEmbEnt)
            IF !EMPTY(loc_nMultis)
                loc_nQtdEnts = par_nQtdEmbs * par_nQtds / loc_nMultis
            ENDIF
        ENDIF
        RETURN loc_nQtdEnts
    ENDPROC

    *====================================================================
    * ValidarRestricaoCor - legado SigCdRpo (restricao de operacao por cor)
    * Retorna "" quando liberada, ou a mensagem de bloqueio
    *====================================================================
    PROCEDURE ValidarRestricaoCor(par_cDopes, par_cContaDs, par_cContaOs, par_cCodCor, par_cCgrus, par_cMercs)
        LOCAL loc_cMsg, loc_cSQL, loc_nResultado, loc_oErro, loc_nGeral, loc_lAchou
        loc_cMsg = ""

        TRY
            loc_cSQL = "SELECT Cgrus, Opers, Mercs, Contas, CodCors, ContaOrig FROM SigCdRpo " + ;
                "WHERE Dopps = " + EscaparSQL(par_cDopes)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Rpo")

            IF loc_nResultado < 0
                loc_cMsg = "Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o LocalRopt)"
            ELSE
                IF RECCOUNT("cursor_4c_Rpo") > 0
                    * Restricao geral: linhas sem conta destino e sem conta origem
                    SELECT COUNT(*) AS nGeral FROM cursor_4c_Rpo ;
                        WHERE EMPTY(Contas) AND EMPTY(ContaOrig) INTO CURSOR cursor_4c_RpoGeral
                    loc_nGeral = cursor_4c_RpoGeral.nGeral
                    USE IN cursor_4c_RpoGeral

                    IF loc_nGeral > 0
                        SELECT cursor_4c_Rpo
                        LOCATE FOR EMPTY(Contas) AND EMPTY(ContaOrig) AND CodCors == par_cCodCor
                        IF EOF()
                            loc_cMsg = "Produto Bloqueado para esta Movimenta" + CHR(231) + CHR(227) + "o!"
                        ENDIF
                    ELSE
                        SELECT cursor_4c_Rpo
                        LOCATE FOR Contas == par_cContaDs AND CodCors == par_cCodCor
                        IF !EOF()
                            loc_cMsg = "Produto Bloqueado para Conta Destino desta Movimenta" + CHR(231) + CHR(227) + "o!"
                        ELSE
                            LOCATE FOR ContaOrig == par_cContaOs AND CodCors == par_cCodCor
                            IF !EOF()
                                loc_cMsg = "Produto Bloqueado para Conta Origem desta Movimenta" + CHR(231) + CHR(227) + "o!"
                            ENDIF
                        ENDIF
                    ENDIF
                ELSE
                    loc_cSQL = "SELECT DISTINCT dopps FROM SigCdRpo WHERE Exclus = 1 AND (Cgrus = " + ;
                        EscaparSQL(par_cCgrus) + " OR Mercs = " + EscaparSQL(par_cMercs) + ;
                        " OR CodCors = " + EscaparSQL(par_cCodCor) + ")"
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_RpoExcl")
                    IF loc_nResultado < 0
                        loc_cMsg = "Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o LocalRoptG)"
                    ELSE
                        IF RECCOUNT("cursor_4c_RpoExcl") > 0
                            loc_cMsg = "Produto Bloqueado para esta Movimenta" + CHR(231) + CHR(227) + "o!!! (Restri" + ;
                                CHR(231) + CHR(227) + "o de Exclusivo)"
                        ENDIF
                    ENDIF
                    IF USED("cursor_4c_RpoExcl")
                        USE IN cursor_4c_RpoExcl
                    ENDIF
                ENDIF
            ENDIF

            IF USED("cursor_4c_Rpo")
                USE IN cursor_4c_Rpo
            ENDIF
        CATCH TO loc_oErro
            loc_cMsg = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigopsitBO.ValidarRestricaoCor")
        ENDTRY

        RETURN loc_cMsg
    ENDPROC

    *====================================================================
    * TotalizarItens - legado Ok.Click / AfterRowColChange: soma Qtds e Pesos
    * Preenche this_nTotalQtde / this_nTotalPeso / this_nTotalItens / this_nPesoMedio
    * Retorna "" quando ok, ou a mensagem de obrigatoriedade (peso)
    *====================================================================
    PROCEDURE TotalizarItens(par_nPesosGrupo, par_nEPesos, par_nCasasPeso, par_nPesoItemPai)
        LOCAL loc_cMsg, loc_cAlias, loc_oErro
        loc_cMsg = ""
        loc_cAlias = THIS.this_cCursorItens
        THIS.this_nTotalItens = 0
        THIS.this_nTotalPeso  = 0
        THIS.this_nTotalQtde  = 0
        THIS.this_nPesoMedio  = 0
        THIS.this_nLinhaErro  = 0

        TRY
            IF USED(loc_cAlias)
                SELECT (loc_cAlias)
                GO TOP
                DO WHILE !EOF(loc_cAlias) AND EMPTY(loc_cMsg)
                    DO CASE
                        CASE Qtds = 0
                            DELETE

                        CASE par_nPesosGrupo = 1 AND par_nEPesos = 3 AND !EMPTY(Qtds) AND EMPTY(Pesos)
                            THIS.this_nLinhaErro = RECNO(loc_cAlias)
                            loc_cMsg = "Obrigat" + CHR(243) + "rio Informar Peso do Item."

                        OTHERWISE
                            THIS.this_nTotalItens = THIS.this_nTotalItens + (Qtds * QtdEmbs)
                            THIS.this_nTotalPeso  = THIS.this_nTotalPeso + (Pesos * (Qtds * QtdEmbs))
                            THIS.this_nTotalQtde  = THIS.this_nTotalQtde + (Qtds * QtdEmbs)
                    ENDCASE

                    IF EMPTY(loc_cMsg)
                        SELECT (loc_cAlias)
                        SKIP
                    ENDIF
                ENDDO

                THIS.this_nPesoMedio = IIF(THIS.this_nTotalItens = 0, par_nPesoItemPai, ;
                    ROUND(THIS.this_nTotalPeso / THIS.this_nTotalItens, par_nCasasPeso))
            ENDIF
        CATCH TO loc_oErro
            loc_cMsg = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigopsitBO.TotalizarItens")
        ENDTRY

        RETURN loc_cMsg
    ENDPROC

    *====================================================================
    * ValidarEncerramento - regras finais do Ok.Click legado (apos TotalizarItens)
    * Retorna "" quando pode encerrar, ou a mensagem que o form deve exibir
    *====================================================================
    PROCEDURE ValidarEncerramento(par_nZerQtds, par_nChkQtMinv, par_nLtMinSv)
        LOCAL loc_cMsg
        loc_cMsg = ""

        DO CASE
            CASE par_nZerQtds = 2 AND THIS.this_nTotalQtde > 1
                loc_cMsg = "Quantidade do Produto n" + CHR(227) + "o pode ser Diferente de 1"
            CASE par_nChkQtMinv = 1 AND par_nLtMinSv > 0 AND MOD(THIS.this_nTotalQtde, par_nLtMinSv) # 0
                loc_cMsg = "Quantidade n" + CHR(227) + "o " + CHR(233) + " multiplo do limite de venda : " + ;
                    ALLTRIM(STR(par_nLtMinSv))
        ENDCASE

        RETURN loc_cMsg
    ENDPROC

    *====================================================================
    * NovaLinhaPadrao - valores da linha em branco que o legado insere em crTpmMvIts
    * Cria a linha no cursor de itens e devolve o RECNO (0 em falha)
    *====================================================================
    PROCEDURE InserirLinhaPadrao(par_nEmbsGrupo, par_nPesosGrupo, par_nCoresGrupo, par_nTamsGrupo, ;
            par_cCodCorPro, par_cCodTamPro, par_cCuniFors, par_nPesoItemPai)
        LOCAL loc_nRec, loc_oErro, loc_nQtdEmb, loc_nPeso, loc_cCor, loc_cTam, loc_cEmb
        loc_nRec = 0

        TRY
            loc_nQtdEmb = IIF(par_nEmbsGrupo = 1, 0, 1)
            loc_nPeso   = IIF(par_nPesosGrupo = 1, par_nPesoItemPai, 0)
            loc_cCor    = IIF(par_nCoresGrupo = 1, par_cCodCorPro, "")
            loc_cTam    = IIF(par_nTamsGrupo = 1, par_cCodTamPro, " ")
            loc_cEmb    = IIF(par_nEmbsGrupo = 1, par_cCuniFors, " ")

            SELECT (THIS.this_cCursorItens)
            APPEND BLANK
            REPLACE emps WITH THIS.this_cEmps, ;
                    dopes WITH THIS.this_cDopes, ;
                    numes WITH THIS.this_nNumes, ;
                    cpros WITH THIS.this_cCpros, ;
                    citens WITH THIS.this_nCitens, ;
                    qtdembs WITH loc_nQtdEmb, ;
                    pesos WITH loc_nPeso, ;
                    codcors WITH loc_cCor, ;
                    codtams WITH loc_cTam, ;
                    codembs WITH loc_cEmb IN (THIS.this_cCursorItens)
            loc_nRec = RECNO(THIS.this_cCursorItens)
            THIS.this_nProximoItem = THIS.this_nProximoItem + 1
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigopsitBO.InserirLinhaPadrao")
        ENDTRY

        RETURN loc_nRec
    ENDPROC

    *====================================================================
    * AplicarPrecoEmbalagem - legado Case CodEmbs: garante preco unico de embalagem
    * Retorna .T. quando todas as linhas tem o mesmo preco; .F. quando conflita
    *====================================================================
    PROCEDURE AplicarPrecoEmbalagem(par_nMultis, par_nPrecos, par_cCodEmb)
        LOCAL loc_lOk, loc_nRecEmb, loc_nPrecoEmb, loc_oErro, loc_cAlias
        loc_lOk = .T.
        loc_cAlias = THIS.this_cCursorItens

        TRY
            SELECT (loc_cAlias)
            IF !EOF() AND !BOF()
                REPLACE QtdEmbs WITH par_nMultis, PrEmbs WITH par_nPrecos IN (loc_cAlias)
                loc_nRecEmb   = RECNO()
                loc_nPrecoEmb = par_nPrecos
                SCAN
                    IF PrEmbs # loc_nPrecoEmb AND !EMPTY(CodEmbs)
                        loc_lOk = .F.
                        SELECT (loc_cAlias)
                        GO loc_nRecEmb
                        REPLACE QtdEmbs WITH 0, PrEmbs WITH 0 IN (loc_cAlias)
                        loc_nPrecoEmb = 0
                        EXIT
                    ENDIF
                ENDSCAN
                SELECT (loc_cAlias)
                GO loc_nRecEmb
                THIS.this_nPrecoEmb = loc_nPrecoEmb
                IF EMPTY(CodEmbEnts) AND loc_lOk AND !EMPTY(par_cCodEmb)
                    REPLACE CodEmbEnts WITH par_cCodEmb IN (loc_cAlias)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_lOk = .F.
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigopsitBO.AplicarPrecoEmbalagem")
        ENDTRY

        RETURN loc_lOk
    ENDPROC

ENDDEFINE
