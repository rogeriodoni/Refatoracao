*====================================================================
* sigmvcomBO.prg
*
* Business Object do Centro de Custo (C.C.) / Comissoes do movimento
* Tabela: SigCdCmm (comissao do movimento) - leitura da regra em SigCcCpe
* Chave: cidchaves (PK Fortyus)
* Herda de: BusinessBase
*
* FASE 1/8: propriedades e Init
* FASE 2/8: rotinas CRUD (CarregarDoCursor, Inserir, Atualizar,
*           ExecutarExclusao, ObterChavePrimaria) e regras de calculo
*====================================================================

DEFINE CLASS sigmvcomBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para a tabela SigCdCmm)
    this_cCidchaves    = ""    && cidchaves   char(20)   - PK
    this_nBaixas       = 0     && baixas      numeric(11,2)
    this_nBases        = 0     && bases       numeric(11,2)
    this_nComissaos    = 0     && comissaos   numeric(11,2)
    this_cContas       = ""    && contas      char(10)
    this_dDatas        = {}    && datas       datetime
    this_cDopes        = ""    && dopes       char(20)
    this_cEmps         = ""    && emps        char(3)
    this_cGrupos       = ""    && grupos      char(10)
    this_cMoedas       = ""    && moedas      char(3)
    this_nNumes        = 0     && numes       numeric(6,0)
    this_cLinhas       = ""    && linhas      char(10)
    this_cEmpdopnums   = ""    && empdopnums  char(29) - Emps(3)+Dopes(20)+Str(Numes,6)
    this_nPercs        = 0     && percs       numeric(5,2)
    this_dDatatrans    = {}    && datatrans   datetime
    this_cLocals       = ""    && locals      char(10)
    this_nNtrans       = 0     && ntrans      numeric(6,0)
    this_nImpostos     = 0     && impostos    numeric(5,2)
    this_nJuros        = 0     && juros       numeric(5,2)
    this_nIntconts     = 0     && intconts    numeric(6,0)
    this_nComiorgs     = 0     && comiorgs    numeric(11,2)

    *-- Colunas de apoio da grade (nao persistidas em SigCdCmm)
    this_cGrucads      = ""    && grucads     char(10)      - SigCcCpe.grucads
    this_nCtfils       = 0     && ctfils      numeric(1,0)  - SigCcCpe.ctfils
    this_cRclis        = ""    && rclis       descricao da conta (SigCdCli)
    this_lFlags        = .F.   && Flags       linha editavel da grade

    *-- Estado do formulario modal (legado: Edicao/Retorno/OldValue/AreaDados)
    this_lEdicao       = .F.   && Edicao      .T. = incluindo/alterando, .F. = consulta
    this_lRetorno      = .F.   && Retorno     .T. = confirmou, .F. = cancelou
    this_cValorAntigo  = ""    && OldValue    valor do campo ao entrar (When)
    this_cAreaDados    = ""    && AreaDados   alias do cursor ligado a grade
    this_nTipoEdicao   = 0     && TipoEdicao  tipo de edicao informado pelo chamador

    *-- Totais do painel de conferencia (Container1)
    this_nTotalTitulo  = 0     && Text1       total do titulo
    this_nTotalCC      = 0     && Text2       total do C.C.

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdCmm"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em sigmvcomBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * LerCampo - Le uma coluna do cursor tolerando coluna ausente e NULL
    * O cursor da grade nao tem todas as colunas de SigCdCmm (ex.: baixas,
    * datatrans), e o SQL Server devolve NULL em coluna anulavel.
    *====================================================================
    PROTECTED FUNCTION LerCampo(par_cAlias, par_cCampo, par_uPadrao)
        LOCAL loc_uValor
        loc_uValor = par_uPadrao
        IF TYPE(par_cAlias + "." + par_cCampo) != "U"
            loc_uValor = EVALUATE(par_cAlias + "." + par_cCampo)
            IF ISNULL(loc_uValor)
                loc_uValor = par_uPadrao
            ENDIF
        ENDIF
        RETURN loc_uValor
    ENDFUNC

    *====================================================================
    * MontarChaveEmpDopNums - Chave POSICIONAL do movimento (29 posicoes)
    * Emps char(3) + Dopes char(20) + Str(Numes,6). O padding faz parte da
    * chave: ALLTRIM nas partes devolve ZERO linhas sem erro.
    *====================================================================
    FUNCTION MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        RETURN PADR(par_cEmps, 3) + PADR(par_cDopes, 20) + STR(par_nNumes, 6)
    ENDFUNC

    *====================================================================
    * ObterChavePrimaria - Retorna valor da chave primaria para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN THIS.this_cCidchaves
    ENDPROC

    *====================================================================
    * LimparDados - Zera as propriedades da entidade e de apoio
    *====================================================================
    PROCEDURE LimparDados()
        DODEFAULT()
        THIS.this_cCidchaves   = ""
        THIS.this_nBaixas      = 0
        THIS.this_nBases       = 0
        THIS.this_nComissaos   = 0
        THIS.this_cContas      = ""
        THIS.this_dDatas       = {}
        THIS.this_cDopes       = ""
        THIS.this_cEmps        = ""
        THIS.this_cGrupos      = ""
        THIS.this_cMoedas      = ""
        THIS.this_nNumes       = 0
        THIS.this_cLinhas      = ""
        THIS.this_cEmpdopnums  = ""
        THIS.this_nPercs       = 0
        THIS.this_dDatatrans   = {}
        THIS.this_cLocals      = ""
        THIS.this_nNtrans      = 0
        THIS.this_nImpostos    = 0
        THIS.this_nJuros       = 0
        THIS.this_nIntconts    = 0
        THIS.this_nComiorgs    = 0
        THIS.this_cGrucads     = ""
        THIS.this_nCtfils      = 0
        THIS.this_cRclis       = ""
        THIS.this_lFlags       = .F.
        RETURN .T.
    ENDPROC

    *====================================================================
    * Buscar - Comissoes gravadas de um movimento (cursor_4c_Dados)
    * par_cFiltro: chave EmpDopNums de 29 posicoes JA com o padding. Vazio
    * usa a property this_cEmpdopnums; sem nenhuma das duas traz tudo.
    *====================================================================
    PROCEDURE Buscar(par_cFiltro, par_cOrdenacao, par_cCampos)
        LOCAL loc_lResultado, loc_cSQL, loc_nResultado, loc_cChave
        loc_lResultado = .F.

        TRY
            loc_cChave = IIF(EMPTY(par_cFiltro), THIS.this_cEmpdopnums, par_cFiltro)

            loc_cSQL = "SELECT cidchaves, baixas, bases, comissaos, contas, datas, dopes, " + ;
                "emps, grupos, moedas, numes, linhas, empdopnums, percs, datatrans, " + ;
                "locals, ntrans, impostos, juros, intconts, comiorgs " + ;
                "FROM SigCdCmm"
            IF !EMPTY(loc_cChave)
                loc_cSQL = loc_cSQL + " WHERE empdopnums = " + EscaparSQL(loc_cChave)
            ENDIF
            loc_cSQL = loc_cSQL + " ORDER BY grupos, contas"

            IF USED("cursor_4c_Dados")
                USE IN cursor_4c_Dados
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")

            IF loc_nResultado >= 0
                loc_lResultado = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao buscar comiss" + CHR(245) + "es do movimento" + ;
                    CHR(13) + CapturarErroSQL()
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro: " + loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em sigmvcomBO.Buscar")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * CarregarRegraGrupos - Regra de C.C. da operacao (SigCcCpe)
    * Legado: Select * From SigCcCpe Where Dopes = <operacao>, indexado por
    * Grupos no cursor xCcOpe. Aqui: cursor_4c_RegraCC ordenado por grupos.
    *====================================================================
    PROCEDURE CarregarRegraGrupos(par_cDopes)
        LOCAL loc_lResultado, loc_cSQL, loc_nResultado
        loc_lResultado = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, dopes, grupos, grucads, ctfils " + ;
                "FROM SigCcCpe WHERE dopes = " + EscaparSQL(par_cDopes) + ;
                " ORDER BY grupos"

            IF USED("cursor_4c_RegraCC")
                USE IN cursor_4c_RegraCC
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_RegraCC")

            IF loc_nResultado >= 0
                loc_lResultado = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao carregar regra de C.C. da opera" + CHR(231) + ;
                    CHR(227) + "o" + CHR(13) + CapturarErroSQL()
                MsgErro(THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro: " + loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em sigmvcomBO.CarregarRegraGrupos")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * CarregarDescricaoConta - Descricao da conta (SigCdCli.rclis)
    * Preenche this_cRclis. Devolve .F. quando a consulta falha (o legado
    * avisa "Favor Reinicializar o Processo" e aborta a abertura da tela).
    *====================================================================
    PROCEDURE CarregarDescricaoConta(par_cConta)
        LOCAL loc_lResultado, loc_cSQL, loc_nResultado
        loc_lResultado = .F.
        THIS.this_cRclis = ""

        TRY
            loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + EscaparSQL(par_cConta)

            IF USED("cursor_4c_ContaDesc")
                USE IN cursor_4c_ContaDesc
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ContaDesc")

            IF loc_nResultado >= 1
                IF RECCOUNT("cursor_4c_ContaDesc") > 0
                    SELECT cursor_4c_ContaDesc
                    GO TOP
                    THIS.this_cRclis = NVL(cursor_4c_ContaDesc.rclis, "")
                ENDIF
                loc_lResultado = .T.
            ELSE
                THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!" + CHR(13) + ;
                    "Falha na Conex" + CHR(227) + "o (CursorQuery - xConta)"
            ENDIF

            IF USED("cursor_4c_ContaDesc")
                USE IN cursor_4c_ContaDesc
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro: " + loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em sigmvcomBO.CarregarDescricaoConta")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Carrega a linha corrente do cursor nas properties
    * Aceita tanto o cursor de SigCdCmm (SELECT *) quanto o cursor da grade
    * (TmpComiss), que traz so parte das colunas.
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidchaves   = THIS.LerCampo(par_cAliasCursor, "cidchaves", "")
            THIS.this_nBaixas      = THIS.LerCampo(par_cAliasCursor, "baixas", 0)
            THIS.this_nBases       = THIS.LerCampo(par_cAliasCursor, "bases", 0)
            THIS.this_nComissaos   = THIS.LerCampo(par_cAliasCursor, "comissaos", 0)
            THIS.this_cContas      = THIS.LerCampo(par_cAliasCursor, "contas", "")
            THIS.this_dDatas       = THIS.LerCampo(par_cAliasCursor, "datas", {})
            THIS.this_cDopes       = THIS.LerCampo(par_cAliasCursor, "dopes", "")
            THIS.this_cEmps        = THIS.LerCampo(par_cAliasCursor, "emps", "")
            THIS.this_cGrupos      = THIS.LerCampo(par_cAliasCursor, "grupos", "")
            THIS.this_cMoedas      = THIS.LerCampo(par_cAliasCursor, "moedas", "")
            THIS.this_nNumes       = THIS.LerCampo(par_cAliasCursor, "numes", 0)
            THIS.this_cLinhas      = THIS.LerCampo(par_cAliasCursor, "linhas", "")
            THIS.this_cEmpdopnums  = THIS.LerCampo(par_cAliasCursor, "empdopnums", "")
            THIS.this_nPercs       = THIS.LerCampo(par_cAliasCursor, "percs", 0)
            THIS.this_dDatatrans   = THIS.LerCampo(par_cAliasCursor, "datatrans", {})
            THIS.this_cLocals      = THIS.LerCampo(par_cAliasCursor, "locals", "")
            THIS.this_nNtrans      = THIS.LerCampo(par_cAliasCursor, "ntrans", 0)
            THIS.this_nImpostos    = THIS.LerCampo(par_cAliasCursor, "impostos", 0)
            THIS.this_nJuros       = THIS.LerCampo(par_cAliasCursor, "juros", 0)
            THIS.this_nIntconts    = THIS.LerCampo(par_cAliasCursor, "intconts", 0)
            THIS.this_nComiorgs    = THIS.LerCampo(par_cAliasCursor, "comiorgs", 0)
            THIS.this_cGrucads     = THIS.LerCampo(par_cAliasCursor, "grucads", "")
            THIS.this_nCtfils      = THIS.LerCampo(par_cAliasCursor, "ctfils", 0)
            THIS.this_cRclis       = THIS.LerCampo(par_cAliasCursor, "rclis", "")
            THIS.this_lFlags       = ConverterParaLogico(THIS.LerCampo(par_cAliasCursor, "flags", .F.))
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * CalcularComissao - Valor da comissao da linha
    * Transcricao da rotina Calculos do legado, na mesma ordem:
    * 1) reduz impostos sobre a base, 2) reduz juros sobre o resultado,
    * 3) aplica o percentual. Cada etapa arredonda em 2 casas.
    *====================================================================
    FUNCTION CalcularComissao(par_nBase, par_nImpostos, par_nJuros, par_nPerc)
        LOCAL loc_nBase, loc_nReducao, loc_nComissao
        loc_nBase     = par_nBase
        loc_nReducao  = 0
        loc_nComissao = 0

        IF !EMPTY(par_nImpostos)
            loc_nReducao = ROUND(loc_nBase * par_nImpostos / 100, 2)
            loc_nBase    = loc_nBase - loc_nReducao
        ENDIF

        IF !EMPTY(par_nJuros)
            loc_nReducao = ROUND(loc_nBase * par_nJuros / 100, 2)
            loc_nBase    = loc_nBase - loc_nReducao
        ENDIF

        loc_nComissao = ROUND(loc_nBase * par_nPerc / 100, 2)

        RETURN loc_nComissao
    ENDFUNC

    *====================================================================
    * CalcularComissaoAtual - Comissao calculada com as properties do BO
    *====================================================================
    FUNCTION CalcularComissaoAtual()
        RETURN THIS.CalcularComissao(THIS.this_nBases, THIS.this_nImpostos, ;
            THIS.this_nJuros, THIS.this_nPercs)
    ENDFUNC

    *====================================================================
    * LinhaDescartavel - Linha da grade que o Confirmar do legado apaga
    * Regras (legado, OK.Click, so sobre linhas com Flags = .T.):
    *   cComis = 1  OU  (EdComis = 3 E Dopcs preenchido):
    *       apaga se Grupos, Contas, Moedas ou Comissaos vazio
    *   senao, EdComis = 3 E Dopcs vazio:
    *       apaga se Grupos ou Contas vazio
    *   senao: nada eh apagado
    *====================================================================
    FUNCTION LinhaDescartavel(par_cGrupos, par_cContas, par_cMoedas, par_nComissaos, ;
            par_lFlags, par_nCComis, par_nEdComis, par_cDopcs)
        LOCAL loc_lApagar
        loc_lApagar = .F.

        IF par_lFlags
            IF par_nCComis = 1 OR (par_nEdComis = 3 AND !EMPTY(par_cDopcs))
                loc_lApagar = (EMPTY(par_cGrupos) OR EMPTY(par_cContas) OR ;
                    EMPTY(par_cMoedas) OR EMPTY(par_nComissaos))
            ELSE
                IF par_nEdComis = 3 AND EMPTY(par_cDopcs)
                    loc_lApagar = (EMPTY(par_cGrupos) OR EMPTY(par_cContas))
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lApagar
    ENDFUNC

    *====================================================================
    * TotalizarComissoes - Soma Comissaos das linhas validas da grade
    * Legado (Grade.AfterRowColChange): Sum Comissaos For Grupos, Contas e
    * Moedas preenchidos E Flags. Preserva o ponteiro do cursor (o legado
    * volta com Locate For Recno() = lnReg).
    *====================================================================
    FUNCTION TotalizarComissoes(par_cAlias)
        LOCAL loc_nTotal, loc_nReg, loc_nAreaAnt
        loc_nTotal   = 0
        loc_nAreaAnt = SELECT()

        IF USED(par_cAlias)
            SELECT (par_cAlias)
            loc_nReg = IIF(EOF() OR BOF(), 0, RECNO())
            SCAN
                IF !EMPTY(grupos) AND !EMPTY(contas) AND !EMPTY(moedas) AND flags
                    loc_nTotal = loc_nTotal + NVL(comissaos, 0)
                ENDIF
            ENDSCAN
            IF loc_nReg > 0
                GO loc_nReg
            ELSE
                GO TOP
            ENDIF
        ENDIF

        SELECT (loc_nAreaAnt)
        THIS.this_nTotalCC = loc_nTotal
        RETURN loc_nTotal
    ENDFUNC

    *====================================================================
    * TotalizarTitulo - Total do titulo para conferencia com o total do C.C.
    * Legado (Init): soma Valos * CotFpgs das parcelas (xPar) mais os
    * impostos retidos da nota (crSigmvnfi: vcofins, vcsll, vinss, virf,
    * vpis, vtotiss).
    *====================================================================
    FUNCTION TotalizarTitulo(par_cAliasParcelas, par_cAliasNota)
        LOCAL loc_nTotal, loc_nAreaAnt
        loc_nTotal   = 0
        loc_nAreaAnt = SELECT()

        IF USED(par_cAliasParcelas)
            SELECT (par_cAliasParcelas)
            SCAN
                loc_nTotal = loc_nTotal + (NVL(valos, 0) * NVL(cotfpgs, 0))
            ENDSCAN
        ENDIF

        IF USED(par_cAliasNota)
            loc_nTotal = loc_nTotal + ;
                THIS.LerCampo(par_cAliasNota, "vcofins", 0) + ;
                THIS.LerCampo(par_cAliasNota, "vcsll", 0) + ;
                THIS.LerCampo(par_cAliasNota, "vinss", 0) + ;
                THIS.LerCampo(par_cAliasNota, "virf", 0) + ;
                THIS.LerCampo(par_cAliasNota, "vpis", 0) + ;
                THIS.LerCampo(par_cAliasNota, "vtotiss", 0)
        ENDIF

        SELECT (loc_nAreaAnt)
        THIS.this_nTotalTitulo = loc_nTotal
        RETURN loc_nTotal
    ENDFUNC

    *====================================================================
    * ValidarTotais - Confere total do C.C. contra total do titulo
    * Legado (OK.Click): se Text1 <> Text2 avisa e NAO fecha a tela.
    *====================================================================
    FUNCTION ValidarTotais()
        LOCAL loc_lOk
        loc_lOk = (THIS.this_nTotalTitulo = THIS.this_nTotalCC)
        IF !loc_lOk
            THIS.this_cMensagemErro = "Valor Total do C.C. Diferente do Valor Total de T" + ;
                CHR(237) + "tulos!!!"
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *====================================================================
    * ValidarDados - Validacao da linha antes de gravar em SigCdCmm
    * Todas as colunas abaixo sao NOT NULL em SigCdCmm; grupo e conta sao
    * obrigatorios em qualquer configuracao do legado.
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido
        loc_lValido = .T.
        THIS.this_cMensagemErro = ""

        DO CASE
            CASE EMPTY(THIS.this_cGrupos)
                THIS.this_cMensagemErro = "Informe o grupo do C.C."
                loc_lValido = .F.
            CASE EMPTY(THIS.this_cContas)
                THIS.this_cMensagemErro = "Informe a conta do C.C."
                loc_lValido = .F.
            CASE LEN(ALLTRIM(THIS.this_cGrupos)) > 10
                THIS.this_cMensagemErro = "Grupo excede 10 posi" + CHR(231) + CHR(245) + "es"
                loc_lValido = .F.
            CASE LEN(ALLTRIM(THIS.this_cContas)) > 10
                THIS.this_cMensagemErro = "Conta excede 10 posi" + CHR(231) + CHR(245) + "es"
                loc_lValido = .F.
            CASE LEN(ALLTRIM(THIS.this_cMoedas)) > 3
                THIS.this_cMensagemErro = "Moeda excede 3 posi" + CHR(231) + CHR(245) + "es"
                loc_lValido = .F.
            CASE LEN(ALLTRIM(THIS.this_cLinhas)) > 10
                THIS.this_cMensagemErro = "Linha excede 10 posi" + CHR(231) + CHR(245) + "es"
                loc_lValido = .F.
            CASE THIS.this_nPercs < 0 OR THIS.this_nPercs > 999.99
                THIS.this_cMensagemErro = "Percentual de comiss" + CHR(227) + "o inv" + CHR(225) + "lido"
                loc_lValido = .F.
            CASE THIS.this_nImpostos < 0 OR THIS.this_nImpostos > 999.99
                THIS.this_cMensagemErro = "Percentual de impostos inv" + CHR(225) + "lido"
                loc_lValido = .F.
            CASE THIS.this_nJuros < 0 OR THIS.this_nJuros > 999.99
                THIS.this_cMensagemErro = "Percentual de juros inv" + CHR(225) + "lido"
                loc_lValido = .F.
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *====================================================================
    * InicializarValoresPadrao - Defaults de linha nova
    * Legado: Append Blank + Replace Flags With .T., Bases With Valos do
    * titulo. A base (this_nBases) eh informada pelo form.
    *====================================================================
    PROTECTED PROCEDURE InicializarValoresPadrao()
        THIS.this_lFlags = .T.
        IF EMPTY(THIS.this_cEmps) AND TYPE("go_4c_Sistema.cCodEmpresa") = "C"
            THIS.this_cEmps = go_4c_Sistema.cCodEmpresa
        ENDIF
        RETURN .T.
    ENDPROC

    *====================================================================
    * PrepararChaves - Garante cidchaves, emps e empdopnums antes do INSERT
    * cidchaves nunca vai vazio: o indice unico do Fortyus colidiria no
    * segundo registro.
    *====================================================================
    PROTECTED PROCEDURE PrepararChaves()
        IF EMPTY(THIS.this_cCidchaves)
            THIS.this_cCidchaves = LEFT(fUniqueIds(), 20)
        ENDIF
        IF EMPTY(THIS.this_cEmps) AND TYPE("go_4c_Sistema.cCodEmpresa") = "C"
            THIS.this_cEmps = go_4c_Sistema.cCodEmpresa
        ENDIF
        IF EMPTY(THIS.this_cEmpdopnums)
            THIS.this_cEmpdopnums = THIS.MontarChaveEmpDopNums(THIS.this_cEmps, ;
                THIS.this_cDopes, THIS.this_nNumes)
        ENDIF
        RETURN .T.
    ENDPROC

    *====================================================================
    * Inserir - Insere a comissao em SigCdCmm (21 colunas, todas NOT NULL
    * exceto datas e datatrans)
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_lResultado, loc_cSQL, loc_nResultado
        loc_lResultado = .F.

        TRY
            THIS.PrepararChaves()

            loc_cSQL = "INSERT INTO SigCdCmm (cidchaves, baixas, bases, comissaos, contas, " + ;
                "datas, dopes, emps, grupos, moedas, numes, linhas, empdopnums, " + ;
                "percs, datatrans, locals, ntrans, impostos, juros, intconts, comiorgs) "
            loc_cSQL = loc_cSQL + "VALUES (" + ;
                EscaparSQL(LEFT(THIS.this_cCidchaves, 20)) + ", " + ;
                FormatarNumeroSQL(THIS.this_nBaixas, 2) + ", " + ;
                FormatarNumeroSQL(THIS.this_nBases, 2) + ", " + ;
                FormatarNumeroSQL(THIS.this_nComissaos, 2) + ", "
            loc_cSQL = loc_cSQL + ;
                EscaparSQL(LEFT(THIS.this_cContas, 10)) + ", " + ;
                FormatarDataSQL(THIS.this_dDatas) + ", " + ;
                EscaparSQL(LEFT(THIS.this_cDopes, 20)) + ", " + ;
                EscaparSQL(LEFT(THIS.this_cEmps, 3)) + ", " + ;
                EscaparSQL(LEFT(THIS.this_cGrupos, 10)) + ", " + ;
                EscaparSQL(LEFT(THIS.this_cMoedas, 3)) + ", " + ;
                FormatarNumeroSQL(THIS.this_nNumes, 0) + ", "
            loc_cSQL = loc_cSQL + ;
                EscaparSQL(LEFT(THIS.this_cLinhas, 10)) + ", " + ;
                EscaparSQL(LEFT(THIS.this_cEmpdopnums, 29)) + ", " + ;
                FormatarNumeroSQL(THIS.this_nPercs, 2) + ", " + ;
                FormatarDataSQL(THIS.this_dDatatrans) + ", " + ;
                EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ", " + ;
                FormatarNumeroSQL(THIS.this_nNtrans, 0) + ", "
            loc_cSQL = loc_cSQL + ;
                FormatarNumeroSQL(THIS.this_nImpostos, 2) + ", " + ;
                FormatarNumeroSQL(THIS.this_nJuros, 2) + ", " + ;
                FormatarNumeroSQL(THIS.this_nIntconts, 0) + ", " + ;
                FormatarNumeroSQL(THIS.this_nComiorgs, 2) + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lResultado = .T.
            ELSE
                MsgErro("Erro ao inserir comiss" + CHR(227) + "o do movimento" + CHR(13) + ;
                    CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em sigmvcomBO.Inserir")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza a comissao em SigCdCmm pela PK cidchaves
    * cidchaves e a chave do movimento (emps/dopes/numes/empdopnums) nao
    * mudam depois de gravados.
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_lResultado, loc_cSQL, loc_nResultado
        loc_lResultado = .F.

        TRY
            IF EMPTY(THIS.this_cCidchaves)
                MsgErro("Comiss" + CHR(227) + "o sem chave (cidchaves) para atualizar.", ;
                    "Erro em sigmvcomBO.Atualizar")
            ELSE
                loc_cSQL = "UPDATE SigCdCmm SET " + ;
                    "baixas = " + FormatarNumeroSQL(THIS.this_nBaixas, 2) + ", " + ;
                    "bases = " + FormatarNumeroSQL(THIS.this_nBases, 2) + ", " + ;
                    "comissaos = " + FormatarNumeroSQL(THIS.this_nComissaos, 2) + ", " + ;
                    "contas = " + EscaparSQL(LEFT(THIS.this_cContas, 10)) + ", "
                loc_cSQL = loc_cSQL + ;
                    "datas = " + FormatarDataSQL(THIS.this_dDatas) + ", " + ;
                    "grupos = " + EscaparSQL(LEFT(THIS.this_cGrupos, 10)) + ", " + ;
                    "moedas = " + EscaparSQL(LEFT(THIS.this_cMoedas, 3)) + ", " + ;
                    "linhas = " + EscaparSQL(LEFT(THIS.this_cLinhas, 10)) + ", " + ;
                    "percs = " + FormatarNumeroSQL(THIS.this_nPercs, 2) + ", "
                loc_cSQL = loc_cSQL + ;
                    "datatrans = " + FormatarDataSQL(THIS.this_dDatatrans) + ", " + ;
                    "locals = " + EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ", " + ;
                    "ntrans = " + FormatarNumeroSQL(THIS.this_nNtrans, 0) + ", " + ;
                    "impostos = " + FormatarNumeroSQL(THIS.this_nImpostos, 2) + ", " + ;
                    "juros = " + FormatarNumeroSQL(THIS.this_nJuros, 2) + ", " + ;
                    "intconts = " + FormatarNumeroSQL(THIS.this_nIntconts, 0) + ", " + ;
                    "comiorgs = " + FormatarNumeroSQL(THIS.this_nComiorgs, 2)
                loc_cSQL = loc_cSQL + ;
                    " WHERE cidchaves = " + EscaparSQL(LEFT(THIS.this_cCidchaves, 20))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("UPDATE")
                    loc_lResultado = .T.
                ELSE
                    MsgErro("Erro ao atualizar comiss" + CHR(227) + "o do movimento" + CHR(13) + ;
                        CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em sigmvcomBO.Atualizar")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui a comissao pela PK (chamada via Excluir())
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_lResultado, loc_cSQL, loc_nResultado
        loc_lResultado = .F.

        TRY
            IF EMPTY(THIS.this_cCidchaves)
                MsgErro("Comiss" + CHR(227) + "o sem chave (cidchaves) para excluir.", ;
                    "Erro em sigmvcomBO.ExecutarExclusao")
            ELSE
                loc_cSQL = "DELETE FROM SigCdCmm WHERE cidchaves = " + ;
                    EscaparSQL(LEFT(THIS.this_cCidchaves, 20))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("DELETE")
                    loc_lResultado = .T.
                ELSE
                    MsgErro("Erro ao excluir comiss" + CHR(227) + "o do movimento" + CHR(13) + ;
                        CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em sigmvcomBO.ExecutarExclusao")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * ExcluirPorMovimento - Remove todas as comissoes de um movimento
    * par_cEmpDopNums: chave de 29 posicoes JA com padding (MontarChave...)
    * Usado antes de regravar o conjunto confirmado na grade.
    *====================================================================
    PROCEDURE ExcluirPorMovimento(par_cEmpDopNums)
        LOCAL loc_lResultado, loc_cSQL, loc_nResultado
        loc_lResultado = .F.

        TRY
            IF EMPTY(par_cEmpDopNums)
                MsgErro("Chave do movimento n" + CHR(227) + "o informada.", ;
                    "Erro em sigmvcomBO.ExcluirPorMovimento")
            ELSE
                loc_cSQL = "DELETE FROM SigCdCmm WHERE empdopnums = " + EscaparSQL(par_cEmpDopNums)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    loc_lResultado = .T.
                ELSE
                    MsgErro("Erro ao excluir comiss" + CHR(245) + "es do movimento" + CHR(13) + ;
                        CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em sigmvcomBO.ExcluirPorMovimento")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

ENDDEFINE
