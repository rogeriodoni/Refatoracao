*==============================================================================
* SIGREBCTBO.PRG
* Business Object para Relatorio de Balancete
*
* Herda de: RelatorioBase
* Form: Formsigrebct.prg
* Relatorio original: SIGREBCT.SCX (frmrelatorio) / SigReBct.FRX
*
* Este BO eh somente de relatorio: o comportamento padrao herdado de
* RelatorioBase ja eh o correto para as demais operacoes.
*
* Fluxo (equivale ao PROCEDURE processamento do legado):
*   1. CarregarReferencias: SigCdPam, SigCdCot, SigCdMoe, SigCdGcr, SigCdCss,
*      SigCdCli (CursorQuery do Init legado) com os mesmos indices
*   2. Le SigMvCcr ate a data final (+ filtro de opcao sobre nfs)
*   3. Converte cada lancamento para a moeda do relatorio e acumula
*      saldo anterior / debitos / creditos por nivel de classe
*   4. Contas/grupos sem movimento entram quando "Conta Zerada" = Sim
*   Resultado: cursor cPlconta, consumido por SigReBct.FRX
*==============================================================================

DEFINE CLASS sigrebctBO AS RelatorioBase

    *-- Identificacao do relatorio
    this_cArquivoRelatorio  = "SigReBct"
    this_cTituloRelatorio   = ""

    *-- Cursor final consumido pelo FRX (cPlconta no legado)
    this_cCursorDados       = "cPlconta"

    *-- Filtro: periodo (get_dt_inicial / get_dt_final)
    this_dDtInicial         = {}
    this_dDtFinal           = {}

    *-- Filtro: empresa (get_cd_empresa / get_ds_empresa)
    this_cCdEmpresa         = ""
    this_cDsEmpresa         = ""

    *-- Filtro: moeda (get_cd_moeda / get_ds_moeda)
    this_cCdMoeda           = ""
    this_cDsMoeda           = ""

    *-- Opcoes (OptionGroups do formulario)
    this_nContaZerada       = 1     && optGcontaz: 1 = Sim, 2 = Nao
    this_nTipoRelatorio     = 1     && optGtprel : tipo de conta
    this_nOpcaoCliente      = 1     && opt_cli   : Cliente
    this_nOpcaoCotacao      = 1     && OptCotacao: 1 = data final, 2 = data do lancamento
    this_nOpcaoConciliado   = 2     && optconcilias: 1 = saldo conciliado, 2 = nao
    this_nOpcaoRelatorio    = 3     && opt_nr_opcao: 1 = Sim, 2 = Nao, 3 = Ambos

    *-- Dados auxiliares montados em PrepararDados
    this_cEmpresaTitulo     = ""
    this_cTitulo1           = ""
    this_cTitulo2           = ""

    *-- Grupo padrao de clientes (SigCdPam.GrPadClis)
    this_cGrPadCli          = ""

    *-- Controle de mensagem ja exibida ao usuario
    this_lErroExibido       = .F.

    *--------------------------------------------------------------------------
    * Init - Configura identificacao e titulo do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lResultado

        THIS.this_cTabela           = ""
        THIS.this_cCampoChave       = ""
        THIS.this_cArquivoRelatorio = "SigReBct"
        THIS.this_cTituloRelatorio  = "Balancete"
        THIS.this_cCursorDados      = "cPlconta"

        THIS.this_dDtInicial        = {}
        THIS.this_dDtFinal          = DATE()
        THIS.this_cCdEmpresa        = ""
        THIS.this_cDsEmpresa        = ""
        THIS.this_cCdMoeda          = ""
        THIS.this_cDsMoeda          = ""
        THIS.this_nContaZerada      = 1
        THIS.this_nTipoRelatorio    = 1
        THIS.this_nOpcaoCliente     = 1
        THIS.this_nOpcaoCotacao     = 1
        THIS.this_nOpcaoConciliado  = 2     && SCX: optconcilias.Value = 2 (Nao)
        THIS.this_nOpcaoRelatorio   = 3     && SCX: opt_nr_opcao.Value = 3 (Ambos)

        loc_lResultado = DODEFAULT()

        RETURN loc_lResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna ultima mensagem de erro
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Fecha os cursores usados pelo relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        THIS.FecharAuxiliares()
        IF USED(THIS.this_cCursorDados)
            USE IN (THIS.this_cCursorDados)
        ENDIF
        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * FecharAuxiliares - Fecha os cursores de referencia e de movimento
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FecharAuxiliares()
        IF USED("cursor_4c_BctPam")
            USE IN cursor_4c_BctPam
        ENDIF
        IF USED("cursor_4c_BctCot")
            USE IN cursor_4c_BctCot
        ENDIF
        IF USED("cursor_4c_BctMoe")
            USE IN cursor_4c_BctMoe
        ENDIF
        IF USED("cursor_4c_BctGcr")
            USE IN cursor_4c_BctGcr
        ENDIF
        IF USED("cursor_4c_BctCss")
            USE IN cursor_4c_BctCss
        ENDIF
        IF USED("cursor_4c_BctCli")
            USE IN cursor_4c_BctCli
        ENDIF
        IF USED("cursor_4c_BctMov")
            USE IN cursor_4c_BctMov
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarReferencias - Equivale aos CursorQuery do Init legado
    * Retorna .T. quando os seis cursores foram criados
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarReferencias()
        LOCAL loc_lOk, loc_nResult

        THIS.FecharAuxiliares()
        loc_lOk = .T.

        *-- SigCdPam: grupo padrao de clientes
        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT GrPadClis FROM SigCdPam", "cursor_4c_BctPam")
        IF loc_nResult < 1 OR !USED("cursor_4c_BctPam")
            loc_lOk = .F.
        ELSE
            SELECT cursor_4c_BctPam
            GO TOP
            THIS.this_cGrPadCli = NVL(cursor_4c_BctPam.GrPadClis, "")
        ENDIF

        *-- SigCdCot: cotacoes (indice por moeda + data, decrescente)
        IF loc_lOk
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT CMoes, Datas, Valos FROM SigCdCot", "cursor_4c_BctCot")
            IF loc_nResult < 1 OR !USED("cursor_4c_BctCot")
                loc_lOk = .F.
            ELSE
                SELECT cursor_4c_BctCot
                INDEX ON CMoes + DTOS(Datas) TAG CMoeData DESCENDING
                SET ORDER TO TAG CMoeData
            ENDIF
        ENDIF

        *-- SigCdMoe: moedas
        IF loc_lOk
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT CMoes, Cotas FROM SigCdMoe", "cursor_4c_BctMoe")
            IF loc_nResult < 1 OR !USED("cursor_4c_BctMoe")
                loc_lOk = .F.
            ELSE
                SELECT cursor_4c_BctMoe
                INDEX ON CMoes TAG CMoes
            ENDIF
        ENDIF

        *-- SigCdGcr: grupos de contas
        IF loc_lOk
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT Codigos, Descrs, Classes FROM SigCdGcr", "cursor_4c_BctGcr")
            IF loc_nResult < 1 OR !USED("cursor_4c_BctGcr")
                loc_lOk = .F.
            ELSE
                SELECT cursor_4c_BctGcr
                INDEX ON Codigos TAG Codigos
            ENDIF
        ENDIF

        *-- SigCdCss: classes
        IF loc_lOk
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT Classes, Descrs, Nivels, OpBalancos FROM SigCdCss", "cursor_4c_BctCss")
            IF loc_nResult < 1 OR !USED("cursor_4c_BctCss")
                loc_lOk = .F.
            ELSE
                SELECT cursor_4c_BctCss
                INDEX ON Classes TAG Classes
            ENDIF
        ENDIF

        *-- SigCdCli: contas
        IF loc_lOk
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT IClis, Grupos, RClis, Concilias FROM SigCdCli", "cursor_4c_BctCli")
            IF loc_nResult < 1 OR !USED("cursor_4c_BctCli")
                loc_lOk = .F.
            ELSE
                SELECT cursor_4c_BctCli
                INDEX ON IClis TAG IClis
                SET ORDER TO TAG IClis
            ENDIF
        ENDIF

        IF !loc_lOk
            THIS.this_cMensagemErro = "N" + CHR(227) + "o Foi Poss" + CHR(237) + ;
                "vel a Cria" + CHR(231) + CHR(227) + "o dos Cursores Necess" + ;
                CHR(225) + "rios..."
        ENDIF

        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * CarregarCambio - Cotacao da moeda na data (fCarregarCambio do legado,
    * que nao foi portada). Moeda que nao cota (Cotas = 0) ou sem cotacao
    * anterior a data devolve 1. Preserva a work area corrente: o SCAN do
    * chamador depende dela.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarCambio(par_cMoeda, par_dData)
        LOCAL loc_nCotacao, loc_cMoeda, loc_dData, loc_nAreaAnt, loc_cNearAnt
        LOCAL loc_uCota, loc_lCota, loc_oErro

        loc_nCotacao = 0
        loc_cMoeda   = PADR(ALLTRIM(NVL(par_cMoeda, "")), 3)
        loc_dData    = IIF(EMPTY(par_dData), DATE(), par_dData)
        loc_nAreaAnt = SELECT()
        loc_cNearAnt = SET("NEAR")

        TRY
            IF !EMPTY(loc_cMoeda) AND USED("cursor_4c_BctMoe") AND USED("cursor_4c_BctCot")
                loc_lCota = .F.
                IF SEEK(loc_cMoeda, "cursor_4c_BctMoe", "CMoes")
                    loc_uCota = cursor_4c_BctMoe.Cotas
                    IF VARTYPE(loc_uCota) = "L"
                        loc_lCota = loc_uCota
                    ELSE
                        loc_lCota = (NVL(loc_uCota, 0) <> 0)
                    ENDIF
                ENDIF

                IF loc_lCota
                    SELECT cursor_4c_BctCot
                    SET NEAR ON
                    SEEK loc_cMoeda + DTOS(loc_dData)
                    IF !EOF() AND cursor_4c_BctCot.CMoes == loc_cMoeda
                        loc_nCotacao = NVL(cursor_4c_BctCot.Valos, 0)
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigrebctBO.CarregarCambio")
        ENDTRY

        IF loc_cNearAnt = "ON"
            SET NEAR ON
        ELSE
            SET NEAR OFF
        ENDIF
        SELECT (loc_nAreaAnt)

        RETURN IIF(loc_nCotacao = 0, 1, loc_nCotacao)
    ENDFUNC

    *--------------------------------------------------------------------------
    * PosicionarClasse - Com o grupo (cursor_4c_BctGcr) ja posicionado, valida
    * a classe e posiciona cursor_4c_BctCss no registro completo da classe.
    * par_lExigeBalanco: exige SigCdCss.OpBalancos = 1 (passes sem movimento)
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION PosicionarClasse(par_lExigeBalanco)
        LOCAL loc_lOk, loc_cClasse

        loc_lOk = .F.
        loc_cClasse = NVL(cursor_4c_BctGcr.Classes, "")

        IF !EMPTY(loc_cClasse)
            IF SEEK(PADR(ALLTRIM(loc_cClasse), 1), "cursor_4c_BctCss", "Classes")
                IF !par_lExigeBalanco OR NVL(cursor_4c_BctCss.OpBalancos, 0) = 1
                    loc_lOk = SEEK(loc_cClasse, "cursor_4c_BctCss", "Classes")
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * ProcessarCadeia - Insere/acumula em cPlconta a cadeia hierarquica
    * (niveis da classe + grupo + conta) do registro posicionado.
    *
    * par_nModo:
    *   1 = lancamento (acumula saldos; apaga conta zerada se Conta Zerada = Nao)
    *   2 = conta sem lancamento (so insere a linha)
    *   3 = grupo sem lancamento (so insere; nao inclui o nivel da conta)
    * par_cGrupoCli: SigCdCli.Grupos usado na comparacao com o grupo padrao
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ProcessarCadeia(par_nModo, par_cGrupoCli, par_nSaldoa, ;
                                       par_nCreditos, par_nDebitos, par_nSaldoAtual)
        LOCAL loc_aOrd(11), loc_nNivels, loc_nUltimo, loc_nI, loc_cClasse2
        LOCAL loc_cOrds, loc_cContas, loc_cDContas, loc_cPs, loc_cIps
        LOCAL loc_lGrPad, loc_lIncluir, loc_nAreaAnt, loc_cAlias

        loc_nAreaAnt = SELECT()
        loc_cAlias   = THIS.this_cCursorDados

        loc_cClasse2 = PADR(ALLTRIM(cursor_4c_BctGcr.Classes), 10)
        loc_nNivels  = cursor_4c_BctCss.Nivels
        loc_lGrPad   = (PADR(par_cGrupoCli, 10) = PADR(THIS.this_cGrPadCli, 10))

        FOR loc_nI = 1 TO loc_nNivels
            loc_aOrd(loc_nI) = PADR(SUBSTR(loc_cClasse2, 1, VAL(SUBSTR("124", loc_nI, 1))), 10)
        ENDFOR
        loc_aOrd(loc_nNivels + 1) = PADR(ALLTRIM(cursor_4c_BctGcr.Codigos), 10)
        IF par_nModo = 3
            loc_nUltimo = loc_nNivels + 1
        ELSE
            loc_aOrd(loc_nNivels + 2) = PADR(ALLTRIM(cursor_4c_BctCli.IClis), 10)
            loc_nUltimo = loc_nNivels + 2
        ENDIF

        loc_cOrds = ""
        FOR loc_nI = 1 TO loc_nUltimo
            loc_cContas = loc_aOrd(loc_nI)
            IF loc_nI <= loc_nNivels
                =SEEK(loc_cContas, "cursor_4c_BctCss", "Classes")
            ENDIF

            loc_cOrds = loc_cOrds + loc_aOrd(loc_nI)

            DO CASE
                CASE loc_nI <= loc_nNivels
                    loc_cDContas = cursor_4c_BctCss.Descrs
                CASE loc_nI = loc_nNivels + 1
                    loc_cDContas = cursor_4c_BctGcr.Descrs
                OTHERWISE
                    loc_cDContas = cursor_4c_BctCli.RClis
            ENDCASE

            loc_cPs  = STR(IIF(loc_nI <= loc_nNivels, loc_nI, IIF(loc_nI = loc_nNivels + 1, 4, 5)), 1)
            loc_cIps = STR(loc_nI, 1)

            *-- Condicao do legado: T1 OR (T2 AND T3). O teste de saldo (T3)
            *-- so vale para contas fora do grupo padrao, e so no modo 1.
            loc_lIncluir = (loc_lGrPad AND (THIS.this_nOpcaoCliente = 1 OR loc_cPs <> "5"))
            IF !loc_lIncluir
                IF (THIS.this_nTipoRelatorio = 1 OR loc_cPs <> "5") AND !loc_lGrPad
                    IF par_nModo = 1
                        loc_lIncluir = (THIS.this_nContaZerada = 1 OR ;
                            !EMPTY(par_nSaldoa + par_nCreditos + par_nDebitos))
                    ELSE
                        loc_lIncluir = .T.
                    ENDIF
                ENDIF
            ENDIF

            IF loc_lIncluir
                SELECT (loc_cAlias)
                IF !SEEK(PADR(loc_cOrds, 50), loc_cAlias, "cOrds")
                    INSERT INTO (loc_cAlias) ;
                        (cEmpresas, cTitulo1s, cTitulo2s, cContas, cDContas, cOrds, cPs, cIps) ;
                        VALUES (THIS.this_cEmpresaTitulo, THIS.this_cTitulo1, THIS.this_cTitulo2, ;
                                loc_cContas, loc_cDContas, loc_cOrds, loc_cPs, loc_cIps)
                ENDIF

                IF par_nModo = 1
                    REPLACE Saldoas  WITH Saldoas  + par_nSaldoa, ;
                            Creditos WITH Creditos + par_nCreditos, ;
                            Debitos  WITH Debitos  + par_nDebitos
                    REPLACE nSaldos  WITH Saldoas + Debitos - Creditos
                    REPLACE SAtual   WITH SAtual + par_nSaldoAtual

                    IF loc_nI = loc_nNivels + 2 AND THIS.this_nContaZerada = 2 AND ;
                       EMPTY(Saldoas + Creditos + Debitos)
                        DELETE IN (loc_cAlias)
                    ENDIF
                ENDIF
            ENDIF
        ENDFOR

        SELECT (loc_nAreaAnt)

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * ProcessarBalancete - Corpo do PROCEDURE processamento do legado.
    * Chamado de dentro do TRY de PrepararDados.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ProcessarBalancete()
        LOCAL loc_lOk, loc_dIni, loc_dFim, loc_tSaldo, loc_cSQL, loc_cVerOpcao, loc_nResult
        LOCAL loc_nOptCot, loc_nOptConc, loc_nContaz, loc_nReg
        LOCAL loc_nCot1, loc_nCot2, loc_nValor, loc_nSaldoa, loc_nCreditos, loc_nDebitos
        LOCAL loc_nSaldoAtual, loc_cMoedas, loc_cSMoedas, loc_cOpers, loc_cEmps, loc_cEmpCcs
        LOCAL loc_cContas, loc_cGrupos, loc_nConcil, loc_uConcs, loc_lConc, loc_dDia
        LOCAL loc_cGrpCliFim, loc_cTitulo2Aux

        loc_lOk       = .F.
        loc_dIni      = ConverterParaData(THIS.this_dDtInicial)
        loc_dFim      = ConverterParaData(THIS.this_dDtFinal)
        loc_nOptCot   = THIS.this_nOpcaoCotacao
        loc_nOptConc  = THIS.this_nOpcaoConciliado
        loc_nContaz   = THIS.this_nContaZerada
        loc_cSMoedas  = ""

        *-- Titulos do cabecalho do relatorio
        IF EMPTY(THIS.this_cEmpresaTitulo)
            IF TYPE("go_4c_Sistema") = "O" AND VARTYPE(go_4c_Sistema.cEmpresa) = "C"
                THIS.this_cEmpresaTitulo = go_4c_Sistema.cEmpresa
            ELSE
                THIS.this_cEmpresaTitulo = _SCREEN.Caption
            ENDIF
        ENDIF
        THIS.this_cTitulo1 = "Balancete de " + DTOC(loc_dIni) + " a " + DTOC(loc_dFim) + ;
            " - " + ALLTRIM(THIS.this_cDsMoeda)
        IF !EMPTY(THIS.this_cCdEmpresa)
            loc_cTitulo2Aux = ALLTRIM(THIS.this_cCdEmpresa) + " - " + ALLTRIM(THIS.this_cDsEmpresa)
        ELSE
            loc_cTitulo2Aux = "TODAS AS EMPRESAS"
        ENDIF
        THIS.this_cTitulo2 = loc_cTitulo2Aux

        *-- Cursor de saida (mesma estrutura do legado, consumido pelo FRX)
        IF USED(THIS.this_cCursorDados)
            USE IN (THIS.this_cCursorDados)
        ENDIF
        CREATE CURSOR (THIS.this_cCursorDados) ;
            (cEmpresas C(40), cTitulo1s C(80), cTitulo2s C(80), cContas C(10), ;
             cDContas C(50), nSaldos N(16,2), cOrds C(50), cPs C(1), cIps C(1), ;
             Saldoas N(16,2), Creditos N(16,2), Debitos N(16,2), SAtual N(16,2))
        INDEX ON cOrds TAG cOrds

        WAIT WINDOW "Aguarde!!! Selecionando Lan" + CHR(231) + "amentos de Conta Corrente..." NOWAIT

        *-- Filtro de opcao sobre a nota fiscal (legado: 09/09/2015)
        loc_cVerOpcao = ""
        DO CASE
            CASE THIS.this_nOpcaoRelatorio = 1
                loc_cVerOpcao = " AND nfs <> " + EscaparSQL(SPACE(10))
            CASE THIS.this_nOpcaoRelatorio = 2
                loc_cVerOpcao = " AND nfs = " + EscaparSQL(SPACE(10))
        ENDCASE

        loc_tSaldo = fDtoSQL(loc_dFim, "23:59:59")

        loc_cSQL = "SELECT nfs, Emps, Datas, Grupos, Contas, Opers, Moedas, Cotacaos, " + ;
                   "Valors, cIdChaves, Concs, EmpCcs"
        IF loc_nOptCot <> 1
            loc_cSQL = loc_cSQL + ", SValors, SMoedas"
        ENDIF
        loc_cSQL = loc_cSQL + " FROM SigMvCcr " + ;
                   "WHERE (Datas <= " + FormatarDataSQL(loc_tSaldo) + " OR Datas IS NULL)" + ;
                   loc_cVerOpcao + ;
                   " ORDER BY Datas, Grupos, Contas, Opers, Moedas, Cotacaos, Valors, " + ;
                   "cIdChaves, Concs"
        IF loc_nOptCot <> 1
            loc_cSQL = loc_cSQL + ", SValors, SMoedas"
        ENDIF

        loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BctMov")
        IF loc_nResult < 1 OR !USED("cursor_4c_BctMov")
            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!"
        ELSE
            SELECT cursor_4c_BctMov
            INDEX ON Datas TAG Datas

            loc_nCot2 = THIS.CarregarCambio(THIS.this_cCdMoeda, loc_dFim)
            loc_nCot1 = 1
            loc_nReg  = 0

            *-- Passo 1: lancamentos de conta corrente
            SELECT cursor_4c_BctMov
            SCAN WHILE ISNULL(cursor_4c_BctMov.Datas) OR cursor_4c_BctMov.Datas <= loc_tSaldo
                loc_nReg = loc_nReg + 1
                IF MOD(loc_nReg, 100) = 1
                    WAIT WINDOW "Processando Dados de Conta Corrente... " + ;
                        TRANSFORM(loc_nReg) + " / " + ;
                        TRANSFORM(RECCOUNT("cursor_4c_BctMov")) NOWAIT
                ENDIF

                loc_cEmps   = NVL(cursor_4c_BctMov.Emps, "")
                loc_cEmpCcs = NVL(cursor_4c_BctMov.EmpCcs, "")

                *-- Empresa: EmpCcs quando preenchida, senao Emps (Tiago 23/02/2016)
                IF !EMPTY(THIS.this_cCdEmpresa)
                    IF !EMPTY(loc_cEmpCcs)
                        IF loc_cEmpCcs <> THIS.this_cCdEmpresa
                            LOOP
                        ENDIF
                    ELSE
                        IF loc_cEmps <> THIS.this_cCdEmpresa
                            LOOP
                        ENDIF
                    ENDIF
                ENDIF

                loc_cMoedas  = NVL(cursor_4c_BctMov.Moedas, "")
                loc_cOpers   = NVL(cursor_4c_BctMov.Opers, "")
                loc_cContas  = NVL(cursor_4c_BctMov.Contas, "")
                loc_cGrupos  = NVL(cursor_4c_BctMov.Grupos, "")
                loc_nValor   = NVL(cursor_4c_BctMov.Valors, 0)

                IF loc_nOptCot = 1
                    loc_nCot1 = THIS.CarregarCambio(loc_cMoedas, loc_dFim)
                ELSE
                    loc_cSMoedas = NVL(cursor_4c_BctMov.SMoedas, "")
                    IF loc_cMoedas <> loc_cSMoedas
                        loc_nCot1 = NVL(cursor_4c_BctMov.Cotacaos, 0)
                    ELSE
                        loc_nCot1 = THIS.CarregarCambio(loc_cMoedas, cursor_4c_BctMov.Datas)
                    ENDIF
                    loc_nCot2 = THIS.CarregarCambio(THIS.this_cCdMoeda, cursor_4c_BctMov.Datas)
                ENDIF

                *-- Conta conciliavel: so entra o lancamento conciliado
                loc_nConcil = 0
                IF SEEK(loc_cContas, "cursor_4c_BctCli", "IClis")
                    loc_nConcil = NVL(cursor_4c_BctCli.Concilias, 0)
                ENDIF

                IF loc_nOptConc <> 2 AND loc_nConcil = 1
                    loc_uConcs = cursor_4c_BctMov.Concs
                    IF VARTYPE(loc_uConcs) = "L"
                        loc_lConc = loc_uConcs
                    ELSE
                        loc_lConc = (NVL(loc_uConcs, 0) <> 0)
                    ENDIF
                    IF !loc_lConc
                        LOOP
                    ENDIF
                ENDIF

                *-- Conversao para a moeda do relatorio
                IF loc_nOptCot = 2 AND loc_cSMoedas = THIS.this_cCdMoeda
                    loc_nValor = NVL(cursor_4c_BctMov.SValors, 0)
                ELSE
                    loc_nValor = loc_nValor * loc_nCot1 / loc_nCot2
                ENDIF

                *-- Saldo anterior x movimento do periodo
                loc_dDia = ConverterParaData(cursor_4c_BctMov.Datas)
                IF !ISNULL(cursor_4c_BctMov.Datas) AND loc_dDia < loc_dIni
                    loc_nSaldoa    = loc_nValor * IIF(loc_cOpers = "D", 1, -1)
                    loc_nDebitos   = 0
                    loc_nCreditos  = 0
                ELSE
                    loc_nSaldoa    = 0
                    loc_nDebitos   = loc_nValor * IIF(loc_cOpers = "D", 1, 0)
                    loc_nCreditos  = loc_nValor * IIF(loc_cOpers = "C", 1, 0)
                ENDIF
                loc_nSaldoAtual = loc_nValor * IIF(loc_cOpers = "D", 1, -1)

                *-- Conta e grupo precisam existir e ter classe valida
                IF (loc_nContaz = 1 OR !EMPTY(loc_nSaldoa + loc_nCreditos + loc_nDebitos)) AND ;
                   !EMPTY(loc_cContas)
                    IF SEEK(loc_cContas, "cursor_4c_BctCli", "IClis") AND !EMPTY(loc_cGrupos)
                        IF SEEK(loc_cGrupos, "cursor_4c_BctGcr", "Codigos")
                            IF THIS.PosicionarClasse(.F.)
                                THIS.ProcessarCadeia(1, cursor_4c_BctCli.Grupos, loc_nSaldoa, ;
                                    loc_nCreditos, loc_nDebitos, loc_nSaldoAtual)
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF
            ENDSCAN

            *-- Passos 2 e 3: com "Conta Zerada = Sim", contas e grupos sem lancamento
            IF loc_nContaz = 1
                WAIT WINDOW "Aguarde!!! Incluindo contas e grupos sem lan" + CHR(231) + ;
                    "amento..." NOWAIT

                SELECT cursor_4c_BctCli
                SCAN
                    IF !EMPTY(cursor_4c_BctCli.IClis) AND !EMPTY(cursor_4c_BctCli.Grupos)
                        IF SEEK(cursor_4c_BctCli.Grupos, "cursor_4c_BctGcr", "Codigos")
                            IF THIS.PosicionarClasse(.T.)
                                THIS.ProcessarCadeia(2, cursor_4c_BctCli.Grupos, 0, 0, 0, 0)
                            ENDIF
                        ENDIF
                    ENDIF
                ENDSCAN

                *-- Apos o SCAN o cursor de contas esta em EOF: o grupo lido pelo
                *-- legado no passo dos grupos eh o do registro vazio
                loc_cGrpCliFim = IIF(EOF("cursor_4c_BctCli"), "", cursor_4c_BctCli.Grupos)

                SELECT cursor_4c_BctGcr
                SCAN
                    IF !EMPTY(cursor_4c_BctGcr.Codigos)
                        IF THIS.PosicionarClasse(.T.)
                            THIS.ProcessarCadeia(3, loc_cGrpCliFim, 0, 0, 0, 0)
                        ENDIF
                    ENDIF
                ENDSCAN
            ENDIF

            loc_lOk = .T.
        ENDIF

        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta o cursor cPlconta com os filtros do formulario
    * Equivale ao PROCEDURE processamento do legado
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro, loc_cExactAnt

        loc_lSucesso = .F.
        loc_cExactAnt = SET("EXACT")
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        TRY
            IF EMPTY(THIS.this_dDtFinal)
                THIS.this_cMensagemErro = "Data Final Inv" + CHR(225) + "lida!!!"
            ELSE
                IF EMPTY(THIS.this_cCdMoeda)
                    THIS.this_cMensagemErro = "Moeda Inv" + CHR(225) + "lida!!!"
                ELSE
                    SET EXACT OFF
                    IF THIS.CarregarReferencias()
                        loc_lSucesso = THIS.ProcessarBalancete()
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_lErroExibido  = .T.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigrebctBO.PrepararDados")
        ENDTRY

        IF loc_cExactAnt = "ON"
            SET EXACT ON
        ELSE
            SET EXACT OFF
        ENDIF
        WAIT CLEAR
        THIS.FecharAuxiliares()

        IF loc_lSucesso AND USED(THIS.this_cCursorDados)
            SELECT (THIS.this_cCursorDados)
            SET ORDER TO TAG cOrds ASCENDING
            GO TOP
        ELSE
            loc_lSucesso = .F.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * EmitirRelatorio - Prepara os dados e emite o FRX
    * par_cDestino: "PREVIEW" (visualizacao), "IMPRESSORA" (documento),
    *               "PROMPT" (impressao com selecao de impressora)
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION EmitirRelatorio(par_cDestino)
        LOCAL loc_lSucesso, loc_oErro, loc_cFrx

        loc_lSucesso = .F.

        TRY
            IF !THIS.PrepararDados()
                IF !THIS.this_lErroExibido
                    IF EMPTY(THIS.this_cMensagemErro)
                        THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                            "vel preparar os dados do relat" + CHR(243) + "rio."
                    ENDIF
                    MsgAviso(THIS.this_cMensagemErro, "Balancete")
                ENDIF
            ELSE
                loc_cFrx = ADDBS(gc_4c_CaminhoReports) + THIS.this_cArquivoRelatorio
                DO CASE
                    CASE par_cDestino == "PREVIEW"
                        REPORT FORM (loc_cFrx) PREVIEW NOCONSOLE
                    CASE par_cDestino == "PROMPT"
                        REPORT FORM (loc_cFrx) TO PRINTER PROMPT NOCONSOLE
                    OTHERWISE
                        REPORT FORM (loc_cFrx) TO PRINTER NOCONSOLE
                ENDCASE
                THIS.RegistrarAuditoria("RELATORIO")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigrebctBO.EmitirRelatorio")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Preview na tela (PROCEDURE visualizacao do legado)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        RETURN THIS.EmitirRelatorio("PREVIEW")
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Impressora padrao (PROCEDURE documento do legado)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        RETURN THIS.EmitirRelatorio("IMPRESSORA")
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirComPrompt - Com selecao de impressora (PROCEDURE impressao)
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirComPrompt()
        RETURN THIS.EmitirRelatorio("PROMPT")
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Relatorio nao tem registro corrente: devolve os
    * filtros (periodo|moeda|empresa) para a trilha de auditoria
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave
        loc_cChave = DTOS(ConverterParaData(THIS.this_dDtInicial)) + "-" + ;
                     DTOS(ConverterParaData(THIS.this_dDtFinal)) + "|" + ;
                     ALLTRIM(THIS.this_cCdMoeda) + "|" + ;
                     ALLTRIM(THIS.this_cCdEmpresa)
        RETURN loc_cChave
    ENDPROC

    *--------------------------------------------------------------------------
    * RegistrarAuditoria - Registra a emissao em LogAuditoria
    * Falha de auditoria nao impede a emissao do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE RegistrarAuditoria(par_cOperacao)
        LOCAL loc_lSucesso, loc_cSQL, loc_nResult, loc_cUsuario, loc_oErro

        loc_lSucesso = .F.

        TRY
            loc_cUsuario = IIF(TYPE("gc_4c_UsuarioLogado") = "C", ALLTRIM(gc_4c_UsuarioLogado), "")
            loc_cSQL = "INSERT INTO LogAuditoria (Tabela, Operacao, ChaveRegistro, Usuario, DataHora) " + ;
                       "VALUES (" + ;
                       EscaparSQL("SigMvCcr") + ", " + ;
                       EscaparSQL(par_cOperacao) + ", " + ;
                       EscaparSQL(THIS.ObterChavePrimaria()) + ", " + ;
                       EscaparSQL(loc_cUsuario) + ", GETDATE())"
            loc_nResult  = SQLEXEC(gnConnHandle, loc_cSQL)
            loc_lSucesso = (loc_nResult >= 0)
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "sigrebctBO.RegistrarAuditoria")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC


    *--------------------------------------------------------------------------
    * GerarExcel - Exporta relatorio para arquivo ASCII (Excel) (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "sigrebct_" + ;
                                   STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO FILE (loc_cArquivo) NOCONSOLE ASCII
                    IF FILE(loc_cArquivo)
                        MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                    ENDIF
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
