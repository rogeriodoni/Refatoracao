*==============================================================================
* SIGREPHIBO.PRG
* Business Object do Relatorio de Historico da O.P. (Analise de OP)
* Form original: SIGREPHI.SCX (frmrelatorio)
*
* Herda de RelatorioBase (formulario de RELATORIO, sem CRUD)
*==============================================================================

DEFINE CLASS SigRePhiBO AS RelatorioBase

    *-- Filtros do relatorio (espelham os controles do form SIGREPHI)
    this_nOp        = 0     && Numero da O.P. - SIGREPHI.Get_Op.Value
    this_cTpGOp     = ""    && Codigo do Tipo de Geracao de O.P. - SIGREPHI.Get_TpGOp.Value (FK SigInTgo.Codigos)

    *-- Informacoes derivadas, usadas para montar o cabecalho do relatorio
    this_nOpMae     = 0     && SigOpPic.NopMaes da O.P. informada (preenchido em PrepararDados)
    this_cTitulo    = ""    && Titulo do relatorio ("Historico da O.P. no <nop>" [+ " - Op Mae:<nopmae>"])
    this_cEmpresa   = ""    && Nome/razao social exibido no cabecalho (_Screen.Caption no legado)

    *-- Cursores consumidos pelo SigRePhi.frx (nomes EXATOS do legado - nao renomear)
    this_cCursorDados       = "Temp_HisOp"   && Detalhe: movimentos/apontamentos da O.P.
    this_cCursorCabecalho   = "csCabecalho"  && Cabecalho: empresa + titulo
    this_cArquivoRelatorio  = "SigRePhi"     && Nome-base do FRX (sem path, sem extensao)

    *--------------------------------------------------------------------------
    * Init - Construtor do BO de Relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera os cursores intermediarios abertos por PrepararDados
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_aCursores, loc_nI
        loc_aCursores = THIS.this_cCursorDados + "," + THIS.this_cCursorCabecalho + ",Temp_Opi,tmpJrn,tmpFer"
        FOR loc_nI = 1 TO GETWORDCOUNT(loc_aCursores, ",")
            IF !EMPTY(GETWORDNUM(loc_aCursores, loc_nI, ",")) AND USED(GETWORDNUM(loc_aCursores, loc_nI, ","))
                USE IN (GETWORDNUM(loc_aCursores, loc_nI, ","))
            ENDIF
        ENDFOR
        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConverterSegundosEmHoras - Transcricao de fStoH() do legado: converte
    * segundos (resultado de subtracao entre DATETIME, usado para acumular
    * totHora no calculo de jornada) para o formato "HH:MM" exibido no FRX
    * (campo Duracaos, char(20)). fStoH nao veio no acervo (regra #13 -
    * helper global ausente): e' formatacao pura, sem ambiguidade de regra
    * de negocio, por isso foi reimplementada aqui (nao e' calculo de
    * imposto/valor - regra #27 nao se aplica).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ConverterSegundosEmHoras(par_nSegundos)
        LOCAL loc_nSeg, loc_cSinal, loc_nHoras, loc_nMinutos

        loc_nSeg   = NVL(par_nSegundos, 0)
        loc_cSinal = IIF(loc_nSeg < 0, "-", "")
        loc_nSeg   = ABS(loc_nSeg)

        loc_nHoras   = INT(loc_nSeg / 3600)
        loc_nMinutos = INT((loc_nSeg - (loc_nHoras * 3600)) / 60)

        RETURN loc_cSinal + PADL(TRANSFORM(loc_nHoras), 2, "0") + ":" + PADL(TRANSFORM(loc_nMinutos), 2, "0")
    ENDFUNC

    *--------------------------------------------------------------------------
    * PrepararDados - Transcricao de "processamento" (dump, linha 203-494),
    * sem o bloco final de REPORT FORM (que fica em ExecutarSaida/Visualizar/
    * Imprimir/ImprimirSemDialogo). Monta:
    *   - csCabecalho: empresa + titulo dinamico (regra #53/Erro64 - o FRX
    *     referencia CsCabecalho.cb_titulo e precisa deste cursor existir)
    *   - Temp_HisOp: detalhe (movimentos/apontamentos da O.P., SigPdMvf +
    *     joins com SigCdPro/SigCdCli/SigCdNec)
    *   - Temp_Opi: O.P. mae + tipo de geracao, usado so' para o filtro de
    *     acesso por tipo e para o titulo do cabecalho
    *   - tmpJrn/tmpFer: jornada de trabalho e feriados, usados no SCAN que
    *     calcula a duracao (Duracaos) de cada apontamento
    * A formula de calculo de totHora (jornada x feriado x hora de inicio/
    * fim) e' TRANSCRITA literalmente do legado - regra #17: formula de
    * calculo do legado nunca se reescreve.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_lErro, loc_cSQL, loc_nResultado, loc_cEmpresa, loc_cTitulo
        LOCAL loc_nOp, loc_cTpGOp, loc_oErro
        LOCAL loc_dMes, loc_cAno, loc_cRefers, loc_nTotHora, loc_nDifDia
        LOCAL loc_dHoje, loc_cCargos, loc_cIclis, loc_nI, loc_dFeriado
        LOCAL loc_dHora01, loc_dHora02, loc_dHora03, loc_dHora04, loc_lCalc
        LOCAL loc_dDatai, loc_nOpMae

        loc_lSucesso = .F.
        loc_lErro    = .F.

        TRY
            loc_nOp    = THIS.this_nOp
            loc_cTpGOp = ALLTRIM(THIS.this_cTpGOp)

            *-- Cabecalho (csCabecalho) - empresa + titulo dinamico (o FRX exige este cursor)
            loc_cEmpresa = ALLTRIM(go_4c_Sistema.cEmpresa)
            loc_cTitulo  = "Hist" + CHR(243) + "rico da O.P. n" + CHR(186) + " " + ALLTRIM(STR(loc_nOp))

            IF USED(THIS.this_cCursorCabecalho)
                USE IN (THIS.this_cCursorCabecalho)
            ENDIF
            CREATE CURSOR (THIS.this_cCursorCabecalho) (cb_empresa C(80), cb_titulo C(80))
            INSERT INTO (THIS.this_cCursorCabecalho) (cb_empresa, cb_titulo) VALUES (loc_cEmpresa, loc_cTitulo)

            *-- Detalhe: movimentos/apontamentos da O.P.
            loc_cSQL = "SELECT a.Datas, a.Nops, a.Dopps, a.Numps, a.Grupods, a.Contads, a.CodPds," + ;
                       " a.Pesos, a.Qtds, b.DPros as DesPds, c.Rclis, c.cCargs, a.cIdChaves, d.Obss," + ;
                       " d.datars, SPACE(20) as Duracaos" + ;
                       " FROM SigPdMvf a LEFT JOIN SigCdPro b ON a.codpds = b.Cpros" + ;
                       " LEFT JOIN SigCdCli c ON a.ContaDs = c.Iclis" + ;
                       " LEFT JOIN SigCdNec d ON a.empDnPs = d.EmpDnPs" + ;
                       " WHERE a.Nops = " + FormatarNumeroSQL(loc_nOp, 0) + ;
                       " ORDER BY a.cIdChaves"

            IF USED(THIS.this_cCursorDados)
                USE IN (THIS.this_cCursorDados)
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorDados)
            IF loc_nResultado < 1
                THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (Temp_HisOp)" + CHR(13) + CapturarErroSQL()
                loc_lErro = .T.
            ENDIF

            *-- O.P. mae + tipo de geracao (filtro de acesso + titulo do cabecalho)
            IF !loc_lErro
                loc_cSQL = "SELECT NopMaes, CodTgOps FROM SigOpPic WHERE Nops = " + FormatarNumeroSQL(loc_nOp, 0)
                IF USED("Temp_Opi")
                    USE IN Temp_Opi
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "Temp_Opi")
                IF loc_nResultado < 1
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (Temp_Opi)" + CHR(13) + CapturarErroSQL()
                    loc_lErro = .T.
                ENDIF
            ENDIF

            *** Checa acesso do usuario ao Tipo de Geracao de O.P. informado no filtro
            IF !loc_lErro
                IF !EMPTY(loc_cTpGOp) AND USED("Temp_Opi") AND !EOF("Temp_Opi") ;
                        AND ALLTRIM(NVL(Temp_Opi.CodTgOps, "")) <> loc_cTpGOp
                    SELECT (THIS.this_cCursorDados)
                    ZAP
                ENDIF
            ENDIF

            *-- 1.1 - Cursor com os horarios de jornada cadastrados (dias da semana em colunas)
            IF !loc_lErro
                loc_cSQL = "SELECT *," + ;
                           " CASE WHEN SUBSTRING(dias,1,1)='X' THEN 1 ELSE 0 END AS dom," + ;
                           " CASE WHEN SUBSTRING(dias,2,1)='X' THEN 1 ELSE 0 END AS seg," + ;
                           " CASE WHEN SUBSTRING(dias,3,1)='X' THEN 1 ELSE 0 END AS ter," + ;
                           " CASE WHEN SUBSTRING(dias,4,1)='X' THEN 1 ELSE 0 END AS qua," + ;
                           " CASE WHEN SUBSTRING(dias,5,1)='X' THEN 1 ELSE 0 END AS qui," + ;
                           " CASE WHEN SUBSTRING(dias,6,1)='X' THEN 1 ELSE 0 END AS sex," + ;
                           " CASE WHEN SUBSTRING(dias,7,1)='X' THEN 1 ELSE 0 END AS sab," + ;
                           " CASE WHEN cargos='' THEN '1' ELSE cargos END AS cargs" + ;
                           " FROM SigCdJrn"
                IF USED("tmpJrn")
                    USE IN tmpJrn
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "tmpJrn")
                IF loc_nResultado < 1
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (tmpJrn)" + CHR(13) + CapturarErroSQL()
                    loc_lErro = .T.
                ELSE
                    SELECT tmpJrn
                    INDEX ON iclis + refers + cargos TAG iclis
                    INDEX ON cargs + refers + iclis TAG cargos
                ENDIF
            ENDIF

            *-- 1.2 - Cursor com os feriados cadastrados
            IF !loc_lErro
                loc_cSQL = "SELECT * FROM SigCdFer"
                IF USED("tmpFer")
                    USE IN tmpFer
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "tmpFer")
                IF loc_nResultado < 1
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (tmpFer)" + CHR(13) + CapturarErroSQL()
                    loc_lErro = .T.
                ELSE
                    SELECT tmpFer
                    INDEX ON datas TAG dtferia
                ENDIF
            ENDIF

            *-- Calcula a duracao (Hs:Mm) de cada apontamento, com base na jornada/feriados
            IF !loc_lErro
            SELECT (THIS.this_cCursorDados)
            GO TOP
            loc_dDatai = NVL(datars, DATE())
            loc_nOpMae = Temp_Opi.NopMaes

            SCAN
                loc_dMes    = STRTRAN(STR(MONTH(loc_dDatai), 2), " ", "0")
                loc_cAno    = STR(YEAR(loc_dDatai), 4)
                loc_cRefers = loc_cAno + loc_dMes

                loc_nTotHora = 0
                loc_nDifDia  = IIF((TTOD(datars) - ConverterParaData(loc_dDatai)) = 0, 1, TTOD(datars) - ConverterParaData(loc_dDatai))
                loc_dHoje    = ConverterParaData(loc_dDatai)

                *-- 2 - Verifica se o funcionario possui Jornada de Trabalho cadastrada
                loc_cCargos = " "
                IF SEEK(contads + loc_cRefers + loc_cCargos, "tmpJrn", "iclis")
                    FOR loc_nI = 1 TO loc_nDifDia
                        loc_dFeriado = DTOT(loc_dHoje)
                        IF !SEEK(loc_dFeriado, "tmpFer", "dtFeria")
                            DO CASE
                                CASE UPPER(CDOW(loc_dHoje)) = "SATURDAY"
                                    loc_lCalc = IIF(tmpJrn.sab = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "SUNDAY"
                                    loc_lCalc = IIF(tmpJrn.dom = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "MONDAY"
                                    loc_lCalc = IIF(tmpJrn.seg = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "TUESDAY"
                                    loc_lCalc = IIF(tmpJrn.ter = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "WEDNESDAY"
                                    loc_lCalc = IIF(tmpJrn.qua = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "THURSDAY"
                                    loc_lCalc = IIF(tmpJrn.qui = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "FRIDAY"
                                    loc_lCalc = IIF(tmpJrn.sex = 1, .T., .F.)
                            ENDCASE
                            IF loc_lCalc
                                *-- 2.1 - Converte os horarios cadastrados para uso nos calculos
                                loc_dHora01 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora01)
                                loc_dHora02 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora02)
                                loc_dHora03 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora03)
                                loc_dHora04 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora04)

                                *-- 2.2 - Verifica se a OP foi iniciada e terminada ou nao no mesmo dia
                                IF loc_nDifDia = 1
                                    DO CASE
                                        CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars <= loc_dHora02
                                            loc_nTotHora = loc_nTotHora + (datars - loc_dDatai)
                                        CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars >= loc_dHora03
                                            loc_nTotHora = loc_nTotHora + (loc_dHora02 - loc_dDatai) + (datars - loc_dHora03)
                                        CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars >= loc_dHora04
                                            loc_nTotHora = loc_nTotHora + (loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03)
                                        CASE (loc_dDatai >= loc_dHora03 AND loc_dDatai <= loc_dHora04) AND datars <= loc_dHora04
                                            loc_nTotHora = loc_nTotHora + (datars - loc_dDatai)
                                        OTHERWISE
                                            loc_nTotHora = 0
                                    ENDCASE
                                ELSE
                                    *-- 2.3 - Verifica o horario de inicio da OP
                                    IF loc_nI = 1
                                        DO CASE
                                            CASE loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02
                                                loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dDatai) + (loc_dHora04 - loc_dHora03))
                                            CASE loc_dDatai >= loc_dHora03 AND loc_dDatai < loc_dHora04
                                                loc_nTotHora = loc_nTotHora + (loc_dHora04 - loc_dDatai)
                                        ENDCASE
                                    ENDIF
                                    *-- 2.4 - Verifica o horario do fim da OP
                                    IF loc_nI = loc_nDifDia
                                        DO CASE
                                            CASE datars <= loc_dHora02 AND datars >= loc_dHora01
                                                loc_nTotHora = loc_nTotHora + (datars - loc_dHora01)
                                            CASE datars <= loc_dHora04 AND datars >= loc_dHora03
                                                loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (datars - loc_dHora03))
                                            CASE datars > loc_dHora04
                                                loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03))
                                        ENDCASE
                                    ELSE
                                        loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03))
                                    ENDIF
                                ENDIF
                            ENDIF
                            loc_dHoje = loc_dHoje + 1
                        ENDIF
                    ENDFOR
                ELSE
                    *-- 3 - Caso nao tenha cadastro por Funcionario, procurar por Cargo
                    loc_cIclis = " "
                    IF SEEK(loc_cCargos + loc_cRefers + loc_cIclis, "tmpJrn", "cargos")
                        FOR loc_nI = 1 TO loc_nDifDia
                            loc_dFeriado = DTOT(loc_dHoje)
                            IF !SEEK(loc_dFeriado, "tmpFer", "dtFeria")
                                DO CASE
                                    CASE UPPER(CDOW(loc_dHoje)) = "SATURDAY"
                                        loc_lCalc = IIF(tmpJrn.sab = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "SUNDAY"
                                        loc_lCalc = IIF(tmpJrn.dom = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "MONDAY"
                                        loc_lCalc = IIF(tmpJrn.seg = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "TUESDAY"
                                        loc_lCalc = IIF(tmpJrn.ter = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "WEDNESDAY"
                                        loc_lCalc = IIF(tmpJrn.qua = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "THURSDAY"
                                        loc_lCalc = IIF(tmpJrn.qui = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "FRIDAY"
                                        loc_lCalc = IIF(tmpJrn.sex = 1, .T., .F.)
                                ENDCASE
                                IF loc_lCalc
                                    *-- 3.1 - Converte os horarios cadastrados para uso nos calculos
                                    loc_dHora01 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora01)
                                    loc_dHora02 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora02)
                                    loc_dHora03 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora03)
                                    loc_dHora04 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora04)

                                    *-- 3.2 - Verifica se a OP foi iniciada e terminada ou nao no mesmo dia
                                    IF loc_nDifDia = 1
                                        DO CASE
                                            CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars <= loc_dHora02
                                                loc_nTotHora = loc_nTotHora + (datars - loc_dDatai)
                                            CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars >= loc_dHora03
                                                loc_nTotHora = loc_nTotHora + (loc_dHora02 - loc_dDatai) + (datars - loc_dHora03)
                                            CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars >= loc_dHora04
                                                loc_nTotHora = loc_nTotHora + (loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03)
                                            CASE (loc_dDatai >= loc_dHora03 AND loc_dDatai <= loc_dHora04) AND datars <= loc_dHora04
                                                loc_nTotHora = loc_nTotHora + (datars - loc_dDatai)
                                            OTHERWISE
                                                loc_nTotHora = 0
                                        ENDCASE
                                    ELSE
                                        *-- 3.3 - Verifica o horario de inicio da OP
                                        IF loc_nI = 1
                                            DO CASE
                                                CASE loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02
                                                    loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dDatai) + (loc_dHora04 - loc_dHora03))
                                                CASE loc_dDatai >= loc_dHora03 AND loc_dDatai < loc_dHora04
                                                    loc_nTotHora = loc_nTotHora + (loc_dHora04 - loc_dDatai)
                                            ENDCASE
                                        ENDIF
                                        *-- 3.4 - Verifica o horario do fim da OP
                                        IF loc_nI = loc_nDifDia
                                            DO CASE
                                                CASE datars <= loc_dHora02 AND datars >= loc_dHora01
                                                    loc_nTotHora = loc_nTotHora + (datars - loc_dHora01)
                                                CASE datars <= loc_dHora04 AND datars >= loc_dHora03
                                                    loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (datars - loc_dHora03))
                                                CASE datars > loc_dHora04
                                                    loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03))
                                            ENDCASE
                                        ELSE
                                            loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03))
                                        ENDIF
                                    ENDIF
                                ENDIF
                                loc_dHoje = loc_dHoje + 1
                            ENDIF
                        ENDFOR
                    ENDIF
                ENDIF

                REPLACE Duracaos WITH THIS.ConverterSegundosEmHoras(loc_nTotHora)
                REPLACE Obss     WITH NVL(obss, "")
                loc_dDatai = datars
            ENDSCAN

            IF loc_nOpMae > 0
                loc_cTitulo = "Hist" + CHR(243) + "rico da O.P. n" + CHR(186) + " " + ALLTRIM(STR(loc_nOp)) + ;
                              " - Op M" + CHR(227) + "e:" + ALLTRIM(STR(loc_nOpMae))
                REPLACE cb_titulo WITH loc_cTitulo IN (THIS.this_cCursorCabecalho)
            ENDIF

            THIS.this_nOpMae   = loc_nOpMae
            THIS.this_cTitulo  = loc_cTitulo
            THIS.this_cEmpresa = loc_cEmpresa

            SELECT (THIS.this_cCursorDados)
            GO TOP
            ENDIF

            loc_lSucesso = !loc_lErro
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em PrepararDados")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarSaida - Funil unico das tres saidas (PREVIEW / PRINTER_PROMPT /
    * PRINTER). Reproduz a guarda do legado "If Eof('Temp_HisOp') / MsgBox
    * 'A Op Nao Foi Encontrada' / Else / Report Form Preview" (dump, linha
    * 486-492) - sem ela o preview abriria em branco e a impressora cuspiria
    * pagina vazia, sem aviso nenhum.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ExecutarSaida(par_cModo)
        LOCAL loc_lSucesso, loc_cFRX

        loc_lSucesso = .F.

        IF THIS.PrepararDados()
            IF !USED(THIS.this_cCursorDados) OR EOF(THIS.this_cCursorDados)
                MsgAviso("A Op N" + CHR(227) + "o Foi Encontrada!!!", "Aviso")
            ELSE
                loc_cFRX = FULLPATH(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio + ".frx")

                IF !FILE(loc_cFRX)
                    THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + ;
                        "o encontrado: " + loc_cFRX
                ELSE
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_lSucesso = THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Transcricao de "visualizacao" (dump, linha 183-189)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        RETURN THIS.ExecutarSaida("PREVIEW")
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Transcricao de "impressao" (dump, linha 550-555): imprime
    * com a caixa de dialogo de selecao de impressora.
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        RETURN THIS.ExecutarSaida("PRINTER_PROMPT")
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirSemDialogo - Transcricao de "documento" (dump, linha 558-562):
    * imprime direto na impressora padrao, sem dialogo.
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirSemDialogo()
        RETURN THIS.ExecutarSaida("PRINTER")
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio para arquivo ASCII (Excel)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND !EOF(THIS.this_cCursorDados)
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "sigrephi_" + ;
                                   STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO FILE (loc_cArquivo) NOCONSOLE ASCII
                    IF FILE(loc_cArquivo)
                        MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                    ENDIF
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "A Op N" + CHR(227) + "o Foi Encontrada!!!"
                    MsgAviso(THIS.this_cMensagemErro, "Aviso")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
