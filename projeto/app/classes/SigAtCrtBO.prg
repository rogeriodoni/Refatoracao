*==============================================================================
* SIGATCRTBO.PRG
* Business Object do Relatorio de Atendimentos (SigAtCrt / SIGCDSOS)
*
* Herda de RelatorioBase
*==============================================================================

DEFINE CLASS SigAtCrtBO AS RelatorioBase

    *-- Filtros do relatorio (espelham os controles de FormSigAtCrt)
    this_cCliente       = ""
    this_cNomCli        = ""
    this_cTecnico       = ""
    this_cClass         = ""
    this_dDtInicial     = {}
    this_dDtFinal       = {}
    this_nSintetico     = 1
    this_nOrdem         = 1

    *-- Cursor principal consumido pelo FRX apos PrepararDados (dbRelatorio.Detalhe)
    this_cCursorDados   = "dbRelatorio"

    *--------------------------------------------------------------------------
    * Init - Inicializa propriedades padrao do RelatorioBase
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cTabela      = "SigCdSOs"
        THIS.this_cCampoChave  = "Numos"

        THIS.this_cCliente     = ""
        THIS.this_cNomCli      = ""
        THIS.this_cTecnico     = ""
        THIS.this_cClass       = ""
        THIS.this_dDtInicial   = {}
        THIS.this_dDtFinal     = {}
        THIS.this_nSintetico   = 1
        THIS.this_nOrdem       = 1
        THIS.this_cCursorDados = "dbRelatorio"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta os cursores dbCabecalho/dbCabeca/dbRelatorio
    * consumidos pelo FRX, replicando literalmente a logica original de
    * SigAtCrt.processamento (6 ordens de agrupamento x Sintetico/Analitico)
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cCliente, loc_cTecnico, loc_cClassifica, loc_lSintetico, loc_nTipo
        LOCAL loc_dDtFinalT, loc_cEmpresa, loc_cTitulo, loc_cSubTit, loc_cFiltros
        LOCAL loc_cCond, loc_cQuery, loc_nResult, loc_nTotal
        LOCAL loc_cVGira, loc_nVSoma, loc_lJaPassou, loc_cSClasse
        LOCAL loc_cVDetalhe, loc_cVCabeca, loc_cVTipo, loc_cTotal

        loc_lSucesso = .F.
        TRY
            *-- Validacao obrigatoria (fiel ao processamento original)
            IF EMPTY(THIS.this_dDtInicial) OR EMPTY(THIS.this_dDtFinal)
                THIS.this_cMensagemErro = "Data inicial e final devem ser informadas"
                loc_lSucesso = .F.
            ELSE
                IF THIS.this_dDtFinal < THIS.this_dDtInicial
                    THIS.this_cMensagemErro = "Data final n" + CHR(227) + "o pode ser menor que a inicial"
                    loc_lSucesso = .F.
                ELSE
                    *-- Inicializacao das variaveis (fiel ao processamento original)
                    loc_cCliente    = ALLTRIM(THIS.this_cCliente)
                    loc_cTecnico    = ALLTRIM(THIS.this_cTecnico)
                    loc_cClassifica = ALLTRIM(THIS.this_cClass)
                    loc_lSintetico  = (THIS.this_nSintetico = 1)
                    loc_nTipo       = THIS.this_nOrdem

                    *-- Dtaberts eh datetime - fim do periodo cobre o dia inteiro
                    loc_dDtFinalT = DATETIME(YEAR(THIS.this_dDtFinal), MONTH(THIS.this_dDtFinal), ;
                                              DAY(THIS.this_dDtFinal), 23, 59, 59)

                    *-- Cabecalho: nome da empresa (go_4c_Sistema.cCodEmpresa, NUNCA _EMPR)
                    IF USED("crSigCdEmp")
                        USE IN crSigCdEmp
                    ENDIF
                    loc_cQuery = "SELECT Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa)
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crSigCdEmp")
                    IF loc_nResult > 0 AND USED("crSigCdEmp") AND !EOF("crSigCdEmp")
                        loc_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa) + " - " + ALLTRIM(NVL(crSigCdEmp.Razas, ""))
                    ELSE
                        loc_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa)
                    ENDIF

                    loc_cTitulo = "SAC - Relat" + CHR(243) + "rio de Atendimento - " + ;
                                  IIF(loc_lSintetico, "Sint" + CHR(233) + "tico", "Anal" + CHR(237) + "tico")
                    loc_cTitulo = ALLTRIM(loc_cTitulo)

                    DO CASE
                        CASE loc_nTipo = 1
                            loc_cSubTit = "Por Cliente"
                        CASE loc_nTipo = 2
                            loc_cSubTit = "Por Cliente / Classifica" + CHR(231) + CHR(227) + "o"
                        CASE loc_nTipo = 3
                            loc_cSubTit = "Por Atendente"
                        CASE loc_nTipo = 4
                            loc_cSubTit = "Por Classifica" + CHR(231) + CHR(227) + "o"
                        CASE loc_nTipo = 5
                            loc_cSubTit = "Por Atendente"
                        CASE loc_nTipo = 6
                            loc_cSubTit = "Por Classifica" + CHR(231) + CHR(227) + "o / Sub-Classifica" + CHR(231) + CHR(227) + "o"
                    ENDCASE
                    loc_cSubTit = loc_cSubTit + " - Per" + CHR(237) + "odo : " + DTOC(THIS.this_dDtInicial) + " a " + DTOC(THIS.this_dDtFinal)

                    loc_cFiltros = "" + ;
                        IIF(!EMPTY(loc_cCliente), " Cliente : " + loc_cCliente, "") + ;
                        IIF(!EMPTY(loc_cTecnico), " Atendente : " + loc_cTecnico, "") + ;
                        IIF(!EMPTY(loc_cClassifica), " Classifica" + CHR(231) + CHR(227) + "o : " + loc_cClassifica, "")

                    *-- Cria os cursores de cabecalho e detalhe do relatorio
                    IF USED("dbCabecalho")
                        USE IN dbCabecalho
                    ENDIF
                    CREATE CURSOR dbCabecalho (Empresa C(80), Titulo C(80), SubTit C(80), Filtros C(80))
                    INSERT INTO dbCabecalho (Empresa, Titulo, SubTit, Filtros) ;
                        VALUES (loc_cEmpresa, loc_cTitulo, loc_cSubTit, loc_cFiltros)

                    IF USED("dbCabeca")
                        USE IN dbCabeca
                    ENDIF
                    CREATE CURSOR dbCabeca (Cabeca C(100))

                    IF USED("dbRelatorio")
                        USE IN dbRelatorio
                    ENDIF
                    CREATE CURSOR dbRelatorio (Detalhe C(200), Cabeca C(100), Tipo C(1))

                    *-- Monta a condicao do periodo + filtros (fiel ao processamento original)
                    loc_cCond = "a.Dtaberts BETWEEN " + FormatarDataSQL(THIS.this_dDtInicial) + ;
                                " AND " + FormatarDataSQL(loc_dDtFinalT)
                    IF !EMPTY(loc_cCliente)
                        loc_cCond = loc_cCond + " AND a.Codclis = " + EscaparSQL(loc_cCliente)
                    ENDIF
                    IF !EMPTY(loc_cTecnico)
                        loc_cCond = loc_cCond + " AND a.Atends = " + EscaparSQL(loc_cTecnico)
                    ENDIF
                    IF !EMPTY(loc_cClassifica)
                        loc_cCond = loc_cCond + " AND a.Class = " + EscaparSQL(loc_cClassifica)
                    ENDIF

                    *-- Monta a ordem para os grupos (cursor Tempo - estrutura padrao 1..5)
                    IF USED("Tempo")
                        USE IN Tempo
                    ENDIF
                    CREATE CURSOR Tempo (Numos N(10), Ocors C(40), Codclis C(10), Class C(20), ;
                                         Atends C(10), NomCli C(50), Total N(10), Tipo C(1), PorCem C(5))

                    IF USED("crTmpSac")
                        USE IN crTmpSac
                    ENDIF

                    IF loc_nTipo >= 1 AND loc_nTipo <= 5
                        loc_cQuery = "SELECT a.Numos, a.Obss AS Ocors, a.Codclis, a.Class, a.Atends, b.Rclis AS NomCli" + ;
                                     " FROM SigCdSOs a, SigCdCli b" + ;
                                     " WHERE " + loc_cCond + " AND a.Codclis = b.Iclis"
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crTmpSac")

                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (crTmpSac)"
                            loc_lSucesso = .F.
                        ELSE
                            loc_lSucesso = .T.

                            DO CASE
                                CASE loc_nTipo = 1
                                    IF USED("cTempo1")
                                        USE IN cTempo1
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Codclis, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "1" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Tipo ;
                                          INTO CURSOR cTempo1 READWRITE
                                    ELSE
                                        SELECT Codclis, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "1" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Numos, Tipo ;
                                          INTO CURSOR cTempo1 READWRITE
                                    ENDIF

                                    SELECT cTempo1
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 2
                                    IF USED("cTempo2")
                                        USE IN cTempo2
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Codclis, Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "2" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Class, Tipo ;
                                          INTO CURSOR cTempo2 READWRITE
                                    ELSE
                                        SELECT Codclis, Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "2" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Class, Numos, Tipo ;
                                          INTO CURSOR cTempo2 READWRITE
                                    ENDIF

                                    SELECT cTempo2
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 3
                                    IF USED("cTempo3")
                                        USE IN cTempo3
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Atends, Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(NomCli) AS NomCli, "3" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Class, Tipo ;
                                          INTO CURSOR cTempo3 READWRITE
                                    ELSE
                                        SELECT Atends, Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(NomCli) AS NomCli, "3" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Class, Numos, Tipo ;
                                          INTO CURSOR cTempo3 READWRITE
                                    ENDIF

                                    SELECT cTempo3
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 4
                                    IF USED("cTempo4")
                                        USE IN cTempo4
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "4" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Class, Tipo ;
                                          INTO CURSOR cTempo4 READWRITE
                                    ELSE
                                        SELECT Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "4" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Class, Numos, Tipo ;
                                          INTO CURSOR cTempo4 READWRITE
                                    ENDIF

                                    SELECT cTempo4
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 5
                                    IF USED("cTempo5")
                                        USE IN cTempo5
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Atends, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Class) AS Class, MAX(NomCli) AS NomCli, ;
                                               "5" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Tipo ;
                                          INTO CURSOR cTempo5 READWRITE
                                    ELSE
                                        SELECT Atends, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, MAX(Codclis) AS Codclis, ;
                                               MAX(Class) AS Class, MAX(NomCli) AS NomCli, "5" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Numos, Tipo ;
                                          INTO CURSOR cTempo5 READWRITE
                                    ENDIF

                                    SELECT cTempo5
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN
                            ENDCASE
                        ENDIF
                    ELSE
                        *-- loc_nTipo = 6: Por Classificacao + Sub-Classificacao (SigCdSOI)
                        loc_cQuery = "SELECT a.Numos, a.Obss AS Ocors, a.Codclis, a.Class, a.Atends, b.Csubclas" + ;
                                     " FROM SigCdSOs a, SigCdSOI b" + ;
                                     " WHERE " + loc_cCond + " AND a.Numos = b.Numos"
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crTmpSac")

                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (crTmpSac)"
                            loc_lSucesso = .F.
                        ELSE
                            IF USED("cTempo6")
                                USE IN cTempo6
                            ENDIF
                            SELECT Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, Codclis, Class, Atends, Csubclas, ;
                                   SUM(1) AS Total, "6" AS Tipo ;
                              FROM crTmpSac ;
                             GROUP BY Numos, Codclis, Class, Atends, Csubclas, Tipo ;
                             ORDER BY Class, Csubclas ;
                              INTO CURSOR cTempo6

                            IF USED("Tempo")
                                USE IN Tempo
                            ENDIF
                            SELECT Class, Csubclas, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                   MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(Numos) AS Numos_SubClass, ;
                                   MAX(Total) AS Total, MAX(Tipo) AS Tipo, COUNT(Csubclas) AS TotcSubClas ;
                              FROM cTempo6 ;
                             GROUP BY Class, Csubclas ;
                             ORDER BY Class, Csubclas ;
                              INTO CURSOR Tempo

                            IF USED("crTotcSubClas")
                                USE IN crTotcSubClas
                            ENDIF
                            SELECT Class, SUM(TotcSubClas) AS TotalClass ;
                              FROM Tempo ;
                             GROUP BY Class ;
                              INTO CURSOR crTotcSubClas
                            INDEX ON Class TAG Class

                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF

                    *-- Monta o detalhe do relatorio (SCAN sobre Tempo) - fiel ao original
                    IF loc_lSucesso
                        loc_cVGira    = ""
                        loc_nVSoma    = 0
                        loc_lJaPassou = .F.

                        SELECT Tempo
                        GO TOP

                        IF !EOF()
                            loc_cSClasse = ""
                            DO WHILE !EOF("Tempo")
                                loc_cVTipo = Tempo.Tipo
                                DO CASE
                                    CASE loc_cVTipo = "1"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            " Cliente                Nome                 Total    %", ;
                                            " Cliente                Nome                 O.S.                   Descri" + CHR(231) + CHR(227) + "o                  Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "2"
                                        IF loc_cVGira <> Tempo.Codclis
                                            loc_cVGira = Tempo.Codclis
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ELSE
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                SPACE(42) + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                SPACE(42) + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ENDIF
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            " Cliente              Nome                     Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            " Cliente              Nome                     Classifica" + CHR(231) + CHR(227) + "o        O.S.      Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "3"
                                        IF loc_cVGira <> Tempo.Atends
                                            loc_cVGira = Tempo.Atends
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                "   " + Tempo.Atends + "   " + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                "   " + Tempo.Atends + "   " + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ELSE
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                SPACE(16) + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                SPACE(16) + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ENDIF
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "  Atendente          Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            "  Atendente          Classifica" + CHR(231) + CHR(227) + "o        O.S.      Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "4"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "     Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            "     Classifica" + CHR(231) + CHR(227) + "o        O.S.                      Descri" + CHR(231) + CHR(227) + "o                Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "5"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            "   " + Tempo.Atends + "   " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            "   " + Tempo.Atends + "      " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "  Atendente          Total    %", ;
                                            "  Atendente          O.S.                      Descri" + CHR(231) + CHR(227) + "o                Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "6"
                                        loc_cTotal = PADL(ALLTRIM(STR(Tempo.TotcSubClas, 8)), 8)
                                        IF loc_cSClasse <> Tempo.Class
                                            loc_cSClasse = Tempo.Class
                                            loc_cVCabeca = IIF(loc_lSintetico, ;
                                                "  Classifica" + CHR(231) + CHR(227) + "o" + CHR(9) + CHR(9) + "    Sub-Classifica" + CHR(231) + CHR(227) + "o " + CHR(9) + CHR(9) + CHR(9) + CHR(9) + "                  Total", ;
                                                "  Classifica" + CHR(231) + CHR(227) + "o         Sub-Classifica" + CHR(231) + CHR(227) + "o                                 Total")
                                            IF !loc_lJaPassou
                                                INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                                loc_lJaPassou = .T.
                                            ENDIF
                                            IF SEEK(Tempo.Class, "crTotcSubClas", "Class")
                                                loc_cTotal = PADL(ALLTRIM(STR(crTotcSubClas.TotalClass, 8)), 8)
                                            ENDIF

                                            loc_cVDetalhe = ALLTRIM(Tempo.Class) + SPACE(66 - LEN(ALLTRIM(Tempo.Class))) + loc_cTotal
                                            SELECT dbRelatorio
                                            APPEND BLANK
                                            REPLACE Tipo WITH "C"
                                            SELECT Tempo
                                            INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, "C")
                                            loc_cVCabeca = ""
                                            loc_cTotal = PADL(ALLTRIM(STR(Tempo.TotcSubClas, 8)), 8)
                                        ENDIF
                                        loc_cVDetalhe = "  " + IIF(EMPTY(loc_cVCabeca), SPACE(10), ALLTRIM(Tempo.Class)) + SPACE(12) + SUBSTR(Tempo.Csubclas, 1, 40) + SPACE(2) + loc_cTotal
                                        INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                        loc_cVCabeca = ""
                                        SELECT Tempo
                                        SKIP
                                        LOOP
                                ENDCASE

                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                loc_nVSoma = loc_nVSoma + Tempo.Total
                                SELECT Tempo
                                SKIP
                                IF loc_cVTipo <> Tempo.Tipo
                                    DO CASE
                                        CASE loc_cVTipo = "1"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(35), SPACE(84)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "2"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(15), SPACE(70)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "3"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(20), SPACE(30)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "4"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(4), SPACE(55)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "5"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(9), SPACE(60)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                    ENDCASE
                                    loc_cVCabeca = ""
                                    INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                    loc_nVSoma = 0
                                ENDIF
                            ENDDO

                            SELECT dbCabeca
                            GO TOP

                            SELECT dbRelatorio
                            IF loc_cVTipo = "6"
                                GO BOTTOM
                                IF USED("crTotalGeral")
                                    USE IN crTotalGeral
                                ENDIF
                                SELECT SPACE(1) AS Agrupar, SUM(TotcSubClas) AS TotalGeral FROM Tempo INTO CURSOR crTotalGeral GROUP BY 1
                                loc_cTotal = PADL(ALLTRIM(STR(crTotalGeral.TotalGeral, 8)), 8)
                                loc_cVDetalhe = "Total Geral" + SPACE(66 - LEN(ALLTRIM("Total Geral"))) + loc_cTotal
                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES ("", "", "C")
                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, "", "C")
                                SELECT dbRelatorio
                            ENDIF

                            GO TOP IN dbRelatorio
                        ENDIF

                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * EmitirRelatorio - Funil UNICO dos tres modos de saida do relatorio.
    *   Reproduz a ORDEM do btnReport.Click do frmrelatorio legado:
    *       llRet = ThisForm.Processamento()
    *       If llRet And (Used() And Not Eof()) -> Visualizacao / Impressao
    *   Os tres guards abaixo sao o "Used() And Not Eof()" do legado mais o que
    *   o REPORT FORM exige para nao falhar em silencio:
    *     1. o FRX existe em reports\ (senao o VFP estoura "File does not
    *        exist" sem dizer qual arquivo);
    *     2. o cursor do relatorio esta populado (senao o preview abre EM
    *        BRANCO, sem nenhuma mensagem);
    *     3. o alias CORRENTE eh o this_cCursorDados, posicionado no topo - o
    *        FRX SigAtCrt le Detalhe e Tipo SEM qualificar o alias (contrato de
    *        alias do FRX legado; dbCabecalho/dbCabeca sao qualificados).
    *   par_cModo: "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION EmitirRelatorio(par_cModo)
        LOCAL loc_lSucesso, loc_lProsseguir, loc_cFRX, loc_oErro

        loc_lSucesso    = .F.
        loc_lProsseguir = .T.
        loc_cFRX        = FULLPATH(gc_4c_CaminhoReports + "SigAtCrt.frx")

        *-- Mensagem de erro de execucao anterior nao pode vazar para esta
        THIS.this_cMensagemErro = ""

        TRY
            IF !FILE(loc_cFRX)
                THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + ;
                    CHR(227) + "o encontrado: " + loc_cFRX
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                *-- Processamento() do legado: monta dbCabecalho/dbCabeca/dbRelatorio
                IF !THIS.PrepararDados()
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                IF !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
                    *-- Aviso exibido aqui; this_cMensagemErro fica VAZIA de
                    *   proposito para o form nao repetir a mensagem
                    MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                        "Relat" + CHR(243) + "rio de Atendimentos")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                SELECT (THIS.this_cCursorDados)
                GO TOP
                THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe relatorio em preview na tela (SigAtCrt.visualizacao -
    * "Report Form SigAtCrt Preview")
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        RETURN THIS.EmitirRelatorio("PREVIEW")
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime relatorio com dialogo de selecao de impressora
    * (SigAtCrt.impressao - "Report Form SigAtCrt To Printer Prompt Noconsole")
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        RETURN THIS.EmitirRelatorio("PRINTER_PROMPT")
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirSilencioso - Imprime relatorio sem dialogo de impressora
    * (SigAtCrt.documento - "Report Form SigAtCrt To Printer NoConsole")
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirSilencioso()
        RETURN THIS.EmitirRelatorio("PRINTER")
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna mensagem do ultimo erro ocorrido
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Nao aplicavel para relatorio (sem CRUD)
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        RETURN ""
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio ao destruir o objeto
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("crSigCdEmp")
            USE IN crSigCdEmp
        ENDIF
        IF USED("dbCabecalho")
            USE IN dbCabecalho
        ENDIF
        IF USED("dbCabeca")
            USE IN dbCabeca
        ENDIF
        IF USED("dbRelatorio")
            USE IN dbRelatorio
        ENDIF
        IF USED("crTmpSac")
            USE IN crTmpSac
        ENDIF
        IF USED("Tempo")
            USE IN Tempo
        ENDIF
        IF USED("cTempo1")
            USE IN cTempo1
        ENDIF
        IF USED("cTempo2")
            USE IN cTempo2
        ENDIF
        IF USED("cTempo3")
            USE IN cTempo3
        ENDIF
        IF USED("cTempo4")
            USE IN cTempo4
        ENDIF
        IF USED("cTempo5")
            USE IN cTempo5
        ENDIF
        IF USED("cTempo6")
            USE IN cTempo6
        ENDIF
        IF USED("crTotcSubClas")
            USE IN crTotcSubClas
        ENDIF
        IF USED("crTotalGeral")
            USE IN crTotalGeral
        ENDIF
        DODEFAULT()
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
                    loc_cArquivo = SYS(5) + CURDIR() + "SigAtCrt_" + ;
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
