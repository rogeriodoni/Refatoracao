*==============================================================================
* SIGREMEFBO.PRG
* Business Object para Relatorio de Movimentacao de Estoque p/ Fornecedor (SIGREMEF)
* Herda de RelatorioBase
*
* Tabelas principais: SigMvHst (historico de movimentacao de estoque)
*                      SigCdPro (produtos, para localizar a unidade/fornecedor)
*
* Filtros:
*   - Empresa        (codigo + descricao - Cemps/Razas de SigCdEmp)
*   - Periodo         (data inicial / data final)
*   - Grupo do Estoque (codigo + descricao - Codigos/Descrs de SigCdGcr)
*   - Conta do Estoque (codigo + descricao - Iclis/Rclis de SigCdCli, filtrado por Grupos)
*   - Fornecedor       (codigo + descricao - Iclis/Rclis de SigCdCli, filtrado por grpadfors)
*   - Operacao         (OptionGroup: 1=Entrada, 2=Saida, 3=Ambas)
*   - Saldo Anterior   (OptionGroup: 1=Sim, 2=Nao - habilitado so quando Operacao=Ambas)
*==============================================================================

DEFINE CLASS sigremefBO AS RelatorioBase

    *-- Filtro: empresa (Get_Empresa/Get_Dempresa do legado)
    this_cEmpresa       = ""
    this_cDescEmpresa   = ""

    *-- Filtro: periodo (get_ldDtIni/get_ldDtFim do legado)
    this_dDtIni         = {}
    this_dDtFim         = {}

    *-- Filtro: grupo do estoque (get_Cd_GrEstoque/get_Ds_GrEstoque do legado)
    this_cCdGrEstoque   = ""
    this_cDsGrEstoque   = ""

    *-- Filtro: conta do estoque (Get_Cd_Estoque/Get_Ds_Estoque do legado)
    this_cCdEstoque     = ""
    this_cDsEstoque     = ""

    *-- Filtro: fornecedor (get_cd_Forn/get_ds_Forn do legado)
    this_cCdForn        = ""
    this_cDsForn        = ""

    *-- Filtro: operacao (Opcao_Operacao do legado - 1=Entrada, 2=Saida, 3=Ambas)
    this_nOperacao      = 1

    *-- Filtro: saldo anterior (Opcao_Saldo do legado - 1=Sim, 2=Nao)
    this_nSaldo         = 2

    *-- Nome do cursor de saida populado por PrepararDados()
    *-- Deve bater com o cursor que o FRX legado (SigReMef.frx) espera -
    *-- no legado, o Select Tempo / Go Top imediatamente antes do Report Form.
    this_cCursorDados   = "Tempo"

    *-- Nome-base do FRX legado (gc_4c_CaminhoReports + this_cArquivoRelatorio)
    this_cArquivoRelatorio = "SigReMef"
    this_cTituloRelatorio  = ""

    *-- Grupo padrao de fornecedores (SigCdPam.grpadfors) - usado pelo Form no
    *-- lookup/validacao do campo Fornecedor (Get_cd_Forn/get_ds_Forn do legado
    *-- usam "Grupo = CrSigCdPam.grpadfors").
    this_cGrupoPadraoFornecedor = ""

    *--------------------------------------------------------------------------
    * Init - Configura BO do relatorio de movimentacao de estoque por fornecedor
    * Carrega os padroes de Grupo/Conta do Estoque e o Grupo padrao de
    * Fornecedores a partir de SigCdPam (equivalente ao PROCEDURE Init do SCX
    * legado, que fazia o mesmo SqlExecute e preenchia os TextBox direto).
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_nResult, loc_oErro

        loc_lSucesso = .F.

        THIS.this_cTabela          = "SigMvHst"
        THIS.this_cCampoChave      = ""
        THIS.this_cTituloRelatorio = "Movimenta" + CHR(231) + CHR(227) + "o de Estoque"

        TRY
            IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                loc_lSucesso = .T.
            ELSE
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT grupoests, contaests, grpadfors FROM SigCdPam", ;
                    "cursor_4c_SigremefPam")

                IF loc_nResult < 1
                    THIS.this_cMensagemErro = "Favor reinicializar o processo."
                ELSE
                    SELECT cursor_4c_SigremefPam
                    GO TOP
                    IF !EOF()
                        THIS.this_cCdGrEstoque           = ALLTRIM(NVL(grupoests, ""))
                        THIS.this_cCdEstoque             = ALLTRIM(NVL(contaests, ""))
                        THIS.this_cGrupoPadraoFornecedor = ALLTRIM(NVL(grpadfors, ""))
                    ENDIF
                    USE IN cursor_4c_SigremefPam

                    *-- Descricao do grupo de estoque padrao (SigCdGcr.descrs)
                    IF !EMPTY(THIS.this_cCdGrEstoque)
                        loc_nResult = SQLEXEC(gnConnHandle, ;
                            "SELECT descrs FROM SigCdGcr WHERE codigos = " + EscaparSQL(THIS.this_cCdGrEstoque), ;
                            "cursor_4c_SigremefGcr")
                        IF loc_nResult > 0
                            SELECT cursor_4c_SigremefGcr
                            GO TOP
                            IF !EOF()
                                THIS.this_cDsGrEstoque = ALLTRIM(NVL(descrs, ""))
                            ENDIF
                            USE IN cursor_4c_SigremefGcr
                        ENDIF
                    ENDIF

                    *-- Descricao da conta do estoque padrao (SigCdCli.rclis),
                    *-- filtrada pelo grupo padrao - equivalente ao TmpCli do legado
                    IF !EMPTY(THIS.this_cCdGrEstoque) AND !EMPTY(THIS.this_cCdEstoque)
                        loc_nResult = SQLEXEC(gnConnHandle, ;
                            "SELECT rclis FROM SigCdCli WHERE grupos = " + EscaparSQL(THIS.this_cCdGrEstoque) + ;
                            " AND iclis = " + EscaparSQL(THIS.this_cCdEstoque), ;
                            "cursor_4c_SigremefCli")
                        IF loc_nResult > 0
                            SELECT cursor_4c_SigremefCli
                            GO TOP
                            IF !EOF()
                                THIS.this_cDsEstoque = ALLTRIM(NVL(rclis, ""))
                            ENDIF
                            USE IN cursor_4c_SigremefCli
                        ENDIF
                    ENDIF

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigremefBO.Init")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        *-- Cursores de trabalho usados por PrepararDados() - criados uma unica
        *-- vez (equivalente aos Create Cursor do Init legado). PrepararDados os
        *-- ZAPa a cada execucao, porque Visualizar/Imprimir/GerarExcel podem
        *-- rodar mais de uma vez no mesmo BO (regra #52 - TABLEREVERT/USE IN
        *-- so em cursor com buffering; aqui so ZAP, sem TABLEREVERT).
        IF !USED("CsTotUnis")
            CREATE CURSOR CsTotUnis (cunis C(3), TEQtds N(12,3), TSQtds N(12,3), SaldAnt N(12,3), SaldFin N(12,3))
            INDEX ON cunis TAG cunis
        ENDIF
        IF !USED("csResumo")
            CREATE CURSOR csResumo (Titulo1 M(4), Titulo2 M(4), Titulo3 M(4), Titulo4 M(4), Titulo5 M(4), ;
                                     Campo1 M(4), Campo2 M(4), Campo3 M(4), Campo4 M(4), Campo5 M(4))
        ENDIF
        IF !USED("Tempo")
            CREATE CURSOR Tempo (datas D, dopes C(20), qtds N(10,3), saldos N(10,3), opers C(1), ;
                                  emps C(3), numes N(6), ifors C(10), cunis C(3))
            INDEX ON cunis TAG grunids
            INDEX ON ifors + cunis TAG congrunids
            INDEX ON datas TAG datas
        ENDIF

        IF !loc_lSucesso
            RETURN .F.
        ENDIF

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta os cursores Tempo/csResumo/csCabecalho consultados
    * pelo FRX legado (SigReMef.frx), a partir dos filtros do form.
    * Equivalente ao PROCEDURE processamento do SCX legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cEmpresa, loc_dDtIni, loc_dDtFim, loc_nSaldo, loc_nOperacao
        LOCAL loc_cForn, loc_cDForn, loc_cGrupo, loc_cConta
        LOCAL loc_dDtIniEf, loc_dDtFimEf, loc_dDtAntEf, loc_dDtIniT, loc_dDtFimT, loc_dDtAntT
        LOCAL loc_cSQL, loc_cWhere, loc_nResult
        LOCAL loc_cNomeEmpresa, loc_cTitulo, loc_cPeriodo, loc_cFornecedor
        LOCAL loc_cGruIni, loc_cCntIni, loc_cWherePro, loc_cCodPro, loc_cChaveGruConta
        LOCAL loc_nArray, loc_lCabec, loc_nVez, loc_nSaldoAnt

        loc_lSucesso = .F.

        TRY
            loc_cEmpresa  = ALLTRIM(THIS.this_cEmpresa)
            loc_dDtIni    = THIS.this_dDtIni
            loc_dDtFim    = THIS.this_dDtFim
            loc_nSaldo    = THIS.this_nSaldo
            loc_nOperacao = THIS.this_nOperacao
            loc_cForn     = ALLTRIM(THIS.this_cCdForn)
            loc_cDForn    = ALLTRIM(THIS.this_cDsForn)
            loc_cGrupo    = ALLTRIM(THIS.this_cCdGrEstoque)
            loc_cConta    = ALLTRIM(THIS.this_cCdEstoque)

            *-- Limpa cursores de execucoes anteriores (equivalente aos Zap In do legado)
            SELECT CsTotUnis
            ZAP
            SELECT csResumo
            ZAP
            SELECT Tempo
            ZAP
            IF USED("csCabecalho")
                USE IN csCabecalho
            ENDIF
            IF USED("cursor_4c_SigremefEmp")
                USE IN cursor_4c_SigremefEmp
            ENDIF
            IF USED("CrSigCdPro")
                USE IN CrSigCdPro
            ENDIF
            IF USED("CrSigMvHst")
                USE IN CrSigMvHst
            ENDIF
            IF USED("TmpHisP")
                USE IN TmpHisP
            ENDIF
            IF USED("TmpHisM")
                USE IN TmpHisM
            ENDIF

            *-- Limites do periodo em datetime 00:00:00/23:59:59 - equivalente
            *-- aos {^...000000}/{^...235959} do legado (com o mesmo guard de
            *-- data minima 01/01/1900)
            loc_dDtIniEf = MAX(loc_dDtIni, CTOD("01/01/1900"))
            loc_dDtFimEf = MAX(loc_dDtFim, CTOD("01/01/1900"))
            loc_dDtAntEf = MAX(loc_dDtIni - 1, CTOD("01/01/1900"))

            loc_dDtIniT = DATETIME(YEAR(loc_dDtIniEf), MONTH(loc_dDtIniEf), DAY(loc_dDtIniEf), 0, 0, 0)
            loc_dDtFimT = DATETIME(YEAR(loc_dDtFimEf), MONTH(loc_dDtFimEf), DAY(loc_dDtFimEf), 23, 59, 59)
            loc_dDtAntT = DATETIME(YEAR(loc_dDtAntEf), MONTH(loc_dDtAntEf), DAY(loc_dDtAntEf), 23, 59, 59)

            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(loc_cEmpresa), ;
                "cursor_4c_SigremefEmp")

            IF loc_nResult < 1
                THIS.this_cMensagemErro = "Falha ao buscar dados da empresa."
            ELSE
                SELECT cursor_4c_SigremefEmp
                GO TOP

                loc_cNomeEmpresa = IIF(!EMPTY(NVL(razas, "")), ALLTRIM(razas), "")
                loc_cTitulo      = THIS.this_cTituloRelatorio
                loc_cPeriodo     = "Per" + CHR(237) + "odo: " + DTOC(loc_dDtIniEf) + " " + CHR(224) + " " + DTOC(loc_dDtFimEf)
                loc_cFornecedor  = "Fornecedor : " + IIF(!EMPTY(loc_cForn), loc_cForn + " - " + loc_cDForn, "Todos")

                USE IN cursor_4c_SigremefEmp

                loc_lSucesso = .T.

                *-- Saldo Anterior - equivalente ao bloco "If lnSaldo = 1" do legado
                IF loc_nSaldo = 1

                    loc_cGruIni = IIF(!EMPTY(loc_cGrupo), loc_cGrupo, "")
                    loc_cCntIni = IIF(!EMPTY(loc_cConta), loc_cConta, "")

                    *-- empgruests = emps(3) + grupoests(10) + contaests(10) -
                    *-- chave POSICIONAL (regra #42): PADR explicito em cada
                    *-- parte, nunca ALLTRIM, senao a consulta nunca casa e
                    *-- devolve zero linhas em silencio.
                    loc_cChaveGruConta = PADR(loc_cEmpresa, 3) + PADR(loc_cGruIni, 10) + PADR(loc_cCntIni, 10)

                    loc_cWherePro = "cpros Between " + EscaparSQL(SPACE(14)) + " And " + EscaparSQL(REPLICATE(CHR(254), 14))
                    IF !EMPTY(loc_cForn)
                        loc_cWherePro = loc_cWherePro + " And ifors = " + EscaparSQL(loc_cForn)
                    ENDIF

                    loc_nResult = SQLEXEC(gnConnHandle, ;
                        "SELECT cpros, dpros, ifors, cunis FROM SigCdPro WHERE " + loc_cWherePro + " ORDER BY cpros", ;
                        "CrSigCdPro")

                    IF loc_nResult < 1
                        THIS.this_cMensagemErro = "Falha ao buscar produtos para o c" + CHR(225) + "lculo do saldo anterior."
                        loc_lSucesso = .F.
                    ELSE
                        SELECT CrSigCdPro
                        GO TOP
                        SCAN
                            loc_cCodPro = CrSigCdPro.cpros

                            IF USED("CrSigMvHst")
                                USE IN CrSigMvHst
                            ENDIF

                            loc_nResult = SQLEXEC(gnConnHandle, ;
                                "SELECT TOP 1 sqtds FROM SigMvHst WHERE empgruests = " + EscaparSQL(loc_cChaveGruConta) + ;
                                " AND cpros = " + EscaparSQL(loc_cCodPro) + " AND sqtds <> 0 AND datas <= " + FormatarDataSQL(loc_dDtAntT) + ;
                                " ORDER BY cidchaves DESC", ;
                                "CrSigMvHst")

                            IF loc_nResult < 0
                                THIS.this_cMensagemErro = "Falha ao buscar saldo anterior do produto " + ALLTRIM(loc_cCodPro) + "."
                                loc_lSucesso = .F.
                                EXIT
                            ENDIF

                            SELECT CrSigMvHst
                            GO TOP

                            IF !EOF()
                                SELECT Tempo
                                IF EMPTY(loc_cForn)
                                    SET ORDER TO grunids
                                    =SEEK(CrSigCdPro.cunis, "Tempo", "grunids")
                                ELSE
                                    SET ORDER TO congrunids
                                    =SEEK(loc_cForn + CrSigCdPro.cunis, "Tempo", "congrunids")
                                ENDIF
                                IF EOF()
                                    INSERT INTO Tempo (datas, dopes, emps, cunis, ifors) VALUES ;
                                        (loc_dDtIniEf - 1, "Saldo Anterior", loc_cEmpresa, CrSigCdPro.cunis, loc_cForn)
                                ENDIF
                                REPLACE Tempo.qtds WITH Tempo.qtds + CrSigMvHst.sqtds
                            ENDIF

                            SELECT CrSigCdPro
                        ENDSCAN

                        IF USED("CrSigMvHst")
                            USE IN CrSigMvHst
                        ENDIF
                        IF USED("CrSigCdPro")
                            USE IN CrSigCdPro
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF

            IF loc_lSucesso

                *-- Movimentacao do periodo (SigMvHst JOIN SigCdPro)
                loc_cWhere = "a.emps = " + EscaparSQL(loc_cEmpresa) + ;
                    " And a.datas Between " + FormatarDataSQL(loc_dDtIniT) + " And " + FormatarDataSQL(loc_dDtFimT)
                IF !EMPTY(loc_cForn)
                    loc_cWhere = loc_cWhere + " And b.ifors = " + EscaparSQL(loc_cForn)
                ENDIF
                DO CASE
                    CASE loc_nOperacao = 1
                        loc_cWhere = loc_cWhere + " And a.opers = 'E'"
                    CASE loc_nOperacao = 2
                        loc_cWhere = loc_cWhere + " And a.opers = 'S'"
                ENDCASE

                loc_cSQL = "SELECT a.emps, a.dopes, a.numes, a.datas, a.qtds, a.opers, b.cunis, b.ifors " + ;
                    "FROM SigMvHst a INNER JOIN SigCdPro b ON a.cpros = b.cpros " + ;
                    "WHERE " + loc_cWhere

                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "TmpHisP")

                IF loc_nResult < 0
                    THIS.this_cMensagemErro = "Falha ao buscar movimenta" + CHR(231) + CHR(227) + "o de estoque."
                    loc_lSucesso = .F.
                ELSE

                    *-- Agregacao local (equivalente ao Select...Group By...Having do legado)
                    SELECT emps, dopes, numes, MAX(datas) AS datas, ;
                        SUM(qtds * IIF(opers = "S", -1, 1)) AS qtds, cunis, ifors ;
                        FROM TmpHisP ;
                        GROUP BY 1, 2, 3, 6, 7 ;
                        HAVING SUM(qtds * IIF(opers = "S", -1, 1)) <> 0 ;
                        INTO CURSOR TmpHisM READWRITE ;
                        ORDER BY 4

                    USE IN TmpHisP

                    SELECT TmpHisM
                    GO TOP
                    SCAN
                        SCATTER MEMVAR
                        SELECT Tempo
                        APPEND BLANK
                        GATHER MEMVAR
                        REPLACE Tempo.opers WITH IIF(TmpHisM.qtds < 0, "S", "E")
                        REPLACE Tempo.qtds  WITH ABS(TmpHisM.qtds)
                        IF !SEEK(TmpHisM.cunis, "CsTotUnis", "cunis")
                            INSERT INTO CsTotUnis (cunis, TEQtds, TSQtds, SaldAnt) VALUES (TmpHisM.cunis, 0, 0, 0)
                        ENDIF
                        SELECT CsTotUnis
                        REPLACE CsTotUnis.TEQtds WITH CsTotUnis.TEQtds + IIF(TmpHisM.qtds > 0, TmpHisM.qtds, 0)
                        REPLACE CsTotUnis.TSQtds WITH CsTotUnis.TSQtds + IIF(TmpHisM.qtds < 0, ABS(TmpHisM.qtds), 0)

                        SELECT TmpHisM
                    ENDSCAN

                    USE IN TmpHisM

                    IF loc_nSaldo = 1
                        SELECT Tempo
                        SCAN
                            IF !SEEK(Tempo.cunis, "CsTotUnis", "cunis")
                                IF Tempo.dopes = PADR("Saldo Anterior", 20)
                                    INSERT INTO CsTotUnis (cunis, TEQtds, TSQtds, SaldAnt, SaldFin) ;
                                        VALUES (Tempo.cunis, 0, 0, Tempo.qtds, Tempo.qtds)
                                ENDIF
                            ELSE
                                IF Tempo.dopes = PADR("Saldo Anterior", 20)
                                    REPLACE CsTotUnis.SaldAnt WITH CsTotUnis.SaldAnt + Tempo.qtds
                                    REPLACE CsTotUnis.SaldFin WITH (CsTotUnis.SaldFin + (CsTotUnis.SaldAnt + CsTotUnis.TEQtds)) - CsTotUnis.TSQtds
                                ENDIF
                            ENDIF
                            SELECT Tempo
                        ENDSCAN
                    ENDIF

                    SELECT Tempo
                    GO TOP

                    IF !EOF("Tempo")
                        loc_nVez      = 0
                        loc_nSaldoAnt = 0
                        SELECT Tempo
                        SET ORDER TO datas
                        SCAN
                            IF loc_nVez = 0
                                REPLACE Tempo.saldos WITH loc_nSaldoAnt + IIF(Tempo.opers = "S", -1, 1) * Tempo.qtds
                                loc_nVez = 1
                            ELSE
                                IF Tempo.opers = "E"
                                    REPLACE Tempo.saldos WITH loc_nSaldoAnt + Tempo.qtds
                                ELSE
                                    REPLACE Tempo.saldos WITH loc_nSaldoAnt - Tempo.qtds
                                ENDIF
                            ENDIF
                            loc_nSaldoAnt = Tempo.saldos
                        ENDSCAN

                        IF USED("csCabecalho")
                            USE IN csCabecalho
                        ENDIF
                        CREATE CURSOR csCabecalho (NomeEmpresa C(80), Titulo C(80), Periodo C(80), Fornecedor C(80))
                        INSERT INTO csCabecalho (NomeEmpresa, Titulo, Periodo, Fornecedor) VALUES ;
                            (loc_cNomeEmpresa, loc_cTitulo, loc_cPeriodo, loc_cFornecedor)

                        loc_nArray = IIF(loc_nOperacao = 3 AND loc_nSaldo = 1, 4, ;
                                         IIF(loc_nOperacao = 3, 2, 1))

                        loc_lCabec = .T.
                        SELECT CsTotUnis
                        SCAN
                            SELECT csResumo
                            DO CASE
                                CASE loc_nArray = 4
                                    IF loc_lCabec
                                        loc_lCabec = .F.
                                        INSERT INTO csResumo (Titulo1) VALUES ("Unidade")
                                        REPLACE csResumo.Titulo2 WITH "Saldo Anterior"
                                        REPLACE csResumo.Titulo3 WITH "Total Entradas"
                                        REPLACE csResumo.Titulo4 WITH " Total Sa" + CHR(237) + "das "
                                        REPLACE csResumo.Titulo5 WITH "    Saldo     "
                                    ENDIF
                                    REPLACE csResumo.Campo1 WITH csResumo.Campo1 + CsTotUnis.cunis + CHR(13) + CHR(10), ;
                                            csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.SaldAnt, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo3 WITH csResumo.Campo3 + ALLTRIM(TRANSFORM(CsTotUnis.TEQtds, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo4 WITH csResumo.Campo4 + ALLTRIM(TRANSFORM(CsTotUnis.TSQtds, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo5 WITH csResumo.Campo5 + ALLTRIM(TRANSFORM(CsTotUnis.SaldFin, "9999,999.999")) + CHR(13) + CHR(10)
                                CASE loc_nArray = 2
                                    IF loc_lCabec
                                        loc_lCabec = .F.
                                        INSERT INTO csResumo (Titulo1) VALUES ("Unidade")
                                        REPLACE csResumo.Titulo2 WITH "Total Entradas"
                                        REPLACE csResumo.Titulo3 WITH " Total Sa" + CHR(237) + "das "
                                    ENDIF
                                    REPLACE csResumo.Campo1 WITH csResumo.Campo1 + CsTotUnis.cunis + CHR(13) + CHR(10), ;
                                            csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.TEQtds, "9999,999.999")) + CHR(13) + CHR(10), ;
                                            csResumo.Campo3 WITH csResumo.Campo3 + ALLTRIM(TRANSFORM(CsTotUnis.TSQtds, "9999,999.999")) + CHR(13) + CHR(10)
                                OTHERWISE
                                    IF loc_lCabec
                                        loc_lCabec = .F.
                                        INSERT INTO csResumo (Titulo1) VALUES ("Unidade")
                                        IF loc_nOperacao = 1
                                            REPLACE csResumo.Titulo2 WITH "Total Entradas"
                                        ELSE
                                            REPLACE csResumo.Titulo2 WITH " Total Sa" + CHR(237) + "das "
                                        ENDIF
                                    ENDIF
                                    REPLACE csResumo.Campo1 WITH csResumo.Campo1 + CsTotUnis.cunis + CHR(13) + CHR(10)
                                    IF loc_nOperacao = 1
                                        REPLACE csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.TEQtds, "9999,999.999")) + CHR(13) + CHR(10)
                                    ELSE
                                        REPLACE csResumo.Campo2 WITH csResumo.Campo2 + ALLTRIM(TRANSFORM(CsTotUnis.TSQtds, "9999,999.999")) + CHR(13) + CHR(10)
                                    ENDIF
                            ENDCASE

                            SELECT CsTotUnis
                        ENDSCAN
                    ENDIF

                    SELECT Tempo
                    GO TOP

                    *-- Cursor-empty guard: sem isto, loc_lSucesso = .T. com
                    *-- Tempo vazio abriria preview em branco sem avisar o
                    *-- usuario (regra do Pattern #167).
                    IF RECCOUNT("Tempo") = 0
                        THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                        loc_lSucesso = .F.
                    ELSE
                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela
    * Equivalente ao PROCEDURE visualizacao do legado
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PREVIEW")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio com dialogo de selecao de impressora
    * Equivalente ao PROCEDURE impressao do legado
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER_PROMPT")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio para planilha (REPORT FORM ... ASCII)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = SYS(5) + CURDIR() + "SigReMef_" + ;
                               STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "ASCII", loc_cArquivo)
                IF FILE(loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a ultima mensagem de erro
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Identificador do relatorio (filtros atuais), usado
    * para fins de auditoria/depuracao.
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave
        loc_cChave = "RELMEF|" + ;
                     ALLTRIM(THIS.this_cEmpresa) + "|" + ;
                     IIF(EMPTY(THIS.this_dDtIni), "        ", DTOS(THIS.this_dDtIni)) + "|" + ;
                     IIF(EMPTY(THIS.this_dDtFim), "        ", DTOS(THIS.this_dDtFim)) + "|" + ;
                     ALLTRIM(THIS.this_cCdGrEstoque) + "|" + ;
                     ALLTRIM(THIS.this_cCdEstoque) + "|" + ;
                     ALLTRIM(THIS.this_cCdForn) + "|" + ;
                     TRANSFORM(THIS.this_nOperacao) + "|" + ;
                     TRANSFORM(THIS.this_nSaldo)
        RETURN loc_cChave
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera os cursores de trabalho do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("Tempo")
            USE IN Tempo
        ENDIF
        IF USED("csResumo")
            USE IN csResumo
        ENDIF
        IF USED("CsTotUnis")
            USE IN CsTotUnis
        ENDIF
        IF USED("csCabecalho")
            USE IN csCabecalho
        ENDIF
        IF USED("cursor_4c_SigremefPam")
            USE IN cursor_4c_SigremefPam
        ENDIF
        IF USED("cursor_4c_SigremefGcr")
            USE IN cursor_4c_SigremefGcr
        ENDIF
        IF USED("cursor_4c_SigremefCli")
            USE IN cursor_4c_SigremefCli
        ENDIF
        IF USED("cursor_4c_SigremefEmp")
            USE IN cursor_4c_SigremefEmp
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE
