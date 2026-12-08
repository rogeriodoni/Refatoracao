*==============================================================================
* sigremreBO.prg
*
* Business Object de Relatorio - Memoria de Calculo de Operacoes (Lista de
* Operacoes Vinculadas)
* Form legado: SIGREMRE (frmrelatorio) - dialogo SEM campos proprios,
*   chamado por outro form (via LPARAMETERS _Acesso no Init) que ja tem os
*   filtros preenchidos em ThisForm.FormParent.Container1 (GetcEmp, GetDopes,
*   GetDtI, GetDtF, GetNumes) e, quando GetNumes.Value <> 0, uma arvore
*   (.TreeView) ja expandida com as linhas a imprimir.
*
* Herda de RelatorioBase (NAO BusinessBase - este form nao tem CRUD).
*
* NOTA DE ARQUITETURA (fase 1): o legado depende de estado visual do form
* chamador (Container1 + TreeView) compartilhado pela mesma DataSession.
* Essa dependencia implicita NAO existe na nova arquitetura (PILAR 3): o BO
* recebe os valores dos filtros (this_cEmpresa/this_cOperacao/
* this_dDataInicial/this_dDataFinal/this_nNumero) e, quando a impressao for
* da arvore ja montada pelo chamador (this_nNumero <> 0), recebe as linhas
* dessa arvore em this_aArvore[n, 2] (Texto, Nivel) - o Form (fases
* seguintes) e quem le o controle de arvore do chamador e preenche esse
* array antes de mandar imprimir.
*
* Cursor de saida: crImp (Ps omitido - o legado cria "Create Cursor crImp
* (cLinhas c(150), nivel n(10))" direto, sem SELECT em tabela) - o nome
* precisa continuar EXATAMENTE "crImp" porque e o alias que o FRX legado
* (SigReMre.frx/.frt) consome no Dataenvironment.
*
* Mapeamento de colunas (contra docs/schema.sql):
*   - SigMvCab (PK EmpDopNums = Emps+Dopes+Str(Numes,6)): Emps char(3),
*     Dopes char(20), Numes numeric, Notas char, Datas datetime,
*     ChkPagos (bit/char conforme driver), EmpSubns char
*   - SigMvItn (FK EmpDopNums): Qtds numeric - somado via LEFT JOIN
*   - SigMvPec (FK EmpDopNums): Codigos numeric - fonte do proximo nivel
*   - SigCdOpe (PK Dopes char(20)): usado para resolver o Dopes do proximo
*     nivel a partir de Int(Codigos/1000000) (nDopes)
*==============================================================================

DEFINE CLASS sigremreBO AS RelatorioBase

    *-- Filtros do formulario chamador (SIGREMRE.FormParent.Container1) ------
    this_cEmpresa       = ""   && GetcEmp.Value  -> SigMvCab.Emps   char(3)
    this_cOperacao      = ""   && GetDopes.Value -> SigMvCab.Dopes  char(20)
    this_dDataInicial   = {}   && GetDtI.Value   -> filtro Datas >= (00:00:00)
    this_dDataFinal     = {}   && GetDtF.Value   -> filtro Datas <= (23:59:59)
    this_nNumero        = 0    && GetNumes.Value -> 0 = consulta por filtros;
                                &&                  <>0 = imprime a arvore ja
                                &&                  montada pelo chamador

    *-- Arvore ja montada pelo chamador (legado: .TreeView, quando
    *-- this_nNumero <> 0). Cada linha: Texto (NodeText) e Nivel (NodeLevel).
    DIMENSION this_aArvore[1, 2]
    this_nQtdArvore     = 0

    *-- Configuracao do relatorio (FRX legado + cursor consumido pelo REPORT FORM)
    this_cArquivoRelatorio = "SigReMre"
    this_cCursorDados      = "crImp"
    this_cTituloRelatorio  = ""

    *--------------------------------------------------------------------------
    * Init - Inicializa Business Object de Relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            DODEFAULT()

            THIS.this_cTabela     = ""
            THIS.this_cCampoChave = ""

            THIS.this_cArquivoRelatorio = "SigReMre"
            THIS.this_cCursorDados      = "crImp"
            THIS.this_cTituloRelatorio  = "Mem" + CHR(243) + "ria de C" + CHR(225) + ;
                "lculo de Opera" + CHR(231) + CHR(245) + "es"

            THIS.this_cEmpresa     = ""
            THIS.this_cOperacao    = ""
            THIS.this_dDataInicial = {}
            THIS.this_dDataFinal   = {}
            THIS.this_nNumero      = 0

            DIMENSION THIS.this_aArvore[1, 2]
            THIS.this_aArvore[1, 1] = ""
            THIS.this_aArvore[1, 2] = 0
            THIS.this_nQtdArvore    = 0

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            MostrarErro(loc_oErro, "sigremreBO.Init")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta o cursor crImp reproduzindo o PROCEDURE
    * processamento do legado (SIGREMRE.SCX):
    *   - this_nNumero = 0  -> consulta SigMvCab/SigMvItn pelos filtros
    *     (Empresa/Operacao/Periodo) e, para cada linha achada, resolve o
    *     "proximo nivel" via SigMvPec/SigCdOpe (EmpDopNums->Codigos->nDopes)
    *   - this_nNumero <> 0 -> reaproveita a arvore que o chamador ja montou
    *     em this_aArvore[n,1]=Texto / this_aArvore[n,2]=Nivel (NodeLevel)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cSQL, loc_cDtIni, loc_dDataFinal, loc_cDtFim, loc_nResult
        LOCAL loc_nNivel, loc_cDados, loc_cEDN, loc_nI, loc_cTexto, loc_nNivelArvore

        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        TRY
            DO WHILE .T.

                IF USED("crImp")
                    USE IN crImp
                ENDIF
                CREATE CURSOR crImp (cLinhas C(150), nivel N(10))

                IF USED("cursor_4c_SigMvCab")
                    USE IN cursor_4c_SigMvCab
                ENDIF
                IF USED("cursor_4c_SigMvPec")
                    USE IN cursor_4c_SigMvPec
                ENDIF
                IF USED("cursor_4c_SigCdOpe")
                    USE IN cursor_4c_SigCdOpe
                ENDIF
                IF USED("cursor_4c_SigMvCab1")
                    USE IN cursor_4c_SigMvCab1
                ENDIF

                IF THIS.this_nNumero = 0

                    *-- Periodo: fim do dia (23:59:59), igual ao legado
                    *-- fDtoSQL(.GetDtF.Value, '23:59:59')
                    loc_cDtIni     = FormatarDataSQL(THIS.this_dDataInicial)
                    loc_dDataFinal = DATETIME(YEAR(THIS.this_dDataFinal), ;
                        MONTH(THIS.this_dDataFinal), DAY(THIS.this_dDataFinal), 23, 59, 59)
                    loc_cDtFim     = FormatarDataSQL(loc_dDataFinal)

                    loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Notas, a.Datas, a.ChkPagos, " + ;
                        "SUM(b.qtds) AS qtds FROM SigMvCab a " + ;
                        "LEFT JOIN SigMvItn b ON a.EmpDopNums = b.EmpDopNums " + ;
                        "WHERE a.Emps = " + EscaparSQL(THIS.this_cEmpresa) + " " + ;
                        "AND a.Dopes = " + EscaparSQL(THIS.this_cOperacao) + " " + ;
                        "AND a.Datas BETWEEN " + loc_cDtIni + " AND " + loc_cDtFim + " " + ;
                        "GROUP BY a.Datas, a.Emps, a.Dopes, a.Numes, a.Notas, a.ChkPagos " + ;
                        "ORDER BY a.Datas, a.Emps, a.Dopes, a.Numes, a.Notas, a.ChkPagos"

                    loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigMvCab")

                    IF loc_nResult < 0
                        THIS.this_cMensagemErro = "Erro ao consultar a opera" + CHR(231) + CHR(227) + ;
                            "o: " + CapturarErroSQL()
                        EXIT
                    ENDIF

                    SELECT cursor_4c_SigMvCab
                    IF EOF()
                        THIS.this_cMensagemErro = "N" + CHR(227) + "o foi localizada nenhuma opera" + ;
                            CHR(231) + CHR(227) + "o"
                        EXIT
                    ENDIF

                    loc_nNivel = 0

                    SELECT cursor_4c_SigMvCab
                    SCAN
                        loc_nNivel = loc_nNivel + 1

                        loc_cDados = ALLTRIM(cursor_4c_SigMvCab.Emps) + " - " + ;
                            ALLTRIM(cursor_4c_SigMvCab.Dopes) + " - " + ;
                            ALLTRIM(TRANSFORM(cursor_4c_SigMvCab.Numes, "999999")) + " - " + ;
                            ALLTRIM(cursor_4c_SigMvCab.Notas) + " - " + ;
                            DTOC(TTOD(cursor_4c_SigMvCab.Datas)) + ;
                            IIF(!ISNULL(cursor_4c_SigMvCab.qtds), " - Qtde : " + ;
                                ALLTRIM(TRANSFORM(cursor_4c_SigMvCab.qtds, "999,999.99")), "")

                        INSERT INTO crImp (cLinhas, nivel) VALUES (loc_cDados, loc_nNivel)

                        *-- Proximo nivel: EmpDopNums eh POSICIONAL (Emps+Dopes+Str(Numes,6),
                        *-- regra #42) - os campos ja vem com o padding do char() da coluna,
                        *-- NUNCA aplicar ALLTRIM nas partes
                        loc_cEDN = cursor_4c_SigMvCab.Emps + cursor_4c_SigMvCab.Dopes + ;
                            STR(cursor_4c_SigMvCab.Numes, 6)

                        IF USED("cursor_4c_SigMvPec")
                            USE IN cursor_4c_SigMvPec
                        ENDIF
                        SQLEXEC(gnConnHandle, "SELECT * FROM SigMvPec WHERE EmpDopNums = " + ;
                            EscaparSQL(loc_cEDN), "cursor_4c_SigMvPec")

                        IF USED("cursor_4c_SigMvPec") AND RECCOUNT("cursor_4c_SigMvPec") > 0
                            SELECT cursor_4c_SigMvPec

                            IF USED("cursor_4c_SigCdOpe")
                                USE IN cursor_4c_SigCdOpe
                            ENDIF
                            SQLEXEC(gnConnHandle, "SELECT Dopes FROM SigCdOpe WHERE ndopes = " + ;
                                FormatarNumeroSQL(INT(cursor_4c_SigMvPec.Codigos / 1000000), 0), ;
                                "cursor_4c_SigCdOpe")

                            IF USED("cursor_4c_SigCdOpe") AND RECCOUNT("cursor_4c_SigCdOpe") > 0
                                SELECT cursor_4c_SigMvPec
                                loc_cEDN = cursor_4c_SigMvPec.EmpSubns + cursor_4c_SigCdOpe.Dopes + ;
                                    STR(VAL(RIGHT(STR(cursor_4c_SigMvPec.Codigos), 6)), 6)

                                loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Notas, a.Datas, a.ChkPagos, " + ;
                                    "SUM(b.qtds) AS qtds FROM SigMvCab a " + ;
                                    "LEFT JOIN SigMvItn b ON a.EmpDopNums = b.EmpDopNums " + ;
                                    "WHERE a.EmpDopNums = " + EscaparSQL(loc_cEDN) + " " + ;
                                    "GROUP BY a.Datas, a.Emps, a.Dopes, a.Numes, a.Notas, a.ChkPagos " + ;
                                    "ORDER BY a.Datas, a.Emps, a.Dopes, a.Numes, a.Notas, a.ChkPagos"

                                IF USED("cursor_4c_SigMvCab1")
                                    USE IN cursor_4c_SigMvCab1
                                ENDIF
                                SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigMvCab1")

                                IF USED("cursor_4c_SigMvCab1")
                                    SELECT cursor_4c_SigMvCab1
                                    SCAN
                                        loc_cDados = "   -" + ALLTRIM(cursor_4c_SigMvCab1.Emps) + " - " + ;
                                            ALLTRIM(cursor_4c_SigMvCab1.Dopes) + " - " + ;
                                            ALLTRIM(TRANSFORM(cursor_4c_SigMvCab1.Numes, "999999")) + " - " + ;
                                            ALLTRIM(cursor_4c_SigMvCab1.Notas) + " - " + ;
                                            DTOC(TTOD(cursor_4c_SigMvCab1.Datas)) + ;
                                            IIF(!ISNULL(cursor_4c_SigMvCab1.qtds), " - Qtde : " + ;
                                                ALLTRIM(TRANSFORM(cursor_4c_SigMvCab1.qtds, "999,999.99")), "")

                                        INSERT INTO crImp (cLinhas, nivel) VALUES (loc_cDados, loc_nNivel)

                                        SELECT cursor_4c_SigMvCab1
                                    ENDSCAN
                                    USE IN cursor_4c_SigMvCab1
                                ENDIF
                            ENDIF

                            USE IN cursor_4c_SigMvPec
                        ENDIF

                        IF USED("cursor_4c_SigCdOpe")
                            USE IN cursor_4c_SigCdOpe
                        ENDIF

                        SELECT cursor_4c_SigMvCab
                    ENDSCAN

                    USE IN cursor_4c_SigMvCab

                ELSE
                    *-- Arvore ja montada pelo chamador (legado: .TreeView)
                    FOR loc_nI = 1 TO THIS.this_nQtdArvore
                        loc_cTexto       = THIS.this_aArvore[loc_nI, 1]
                        loc_nNivelArvore = THIS.this_aArvore[loc_nI, 2]

                        INSERT INTO crImp (cLinhas, nivel) VALUES ;
                            (SPACE(3 * (loc_nNivelArvore - 1)) + loc_cTexto, 1)
                    ENDFOR
                ENDIF

                SELECT crImp
                GO TOP

                *-- Cursor-empty guard (Pattern #167 auto): sem esse guard, loc_lSucesso=.T.
                *   com crImp vazio faria REPORT FORM renderizar preview branco
                *   sem mensagem para o usuario (BtnVisualizarClick espera .F.+MsgErro).
                IF RECCOUNT("crImp") = 0
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                    loc_lSucesso = .F.
                ELSE
                    loc_lSucesso = .T.
                ENDIF
                EXIT
            ENDDO

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela (legado: visualizacao)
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
    * Imprimir - Imprime o relatorio com dialogo de impressora (legado: impressao)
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
    * Documento - Imprime direto na impressora padrao, sem dialogo (legado:
    * PROCEDURE documento do SIGREMRE.SCX - "Report Form SigReMre to PRINTER
    * noconsole" SEM "Prompt": transcrito literalmente, regra #17)
    *--------------------------------------------------------------------------
    PROCEDURE Documento()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Documento")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a ultima mensagem de erro registrada
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir / Atualizar - Este relatorio eh somente leitura (monta crImp a
    * partir de consulta/arvore do chamador e gera preview/impressao);
    * sobrescritos so para devolver mensagem clara caso alguem chame por
    * engano - o comportamento padrao herdado de RelatorioBase ja eh o
    * correto para este caso.
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de inser" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Mem" + CHR(243) + "ria de C" + CHR(225) + "lculo de Opera" + CHR(231) + CHR(245) + ;
            "es (somente leitura)."
        RETURN .F.
    ENDPROC

    PROCEDURE Atualizar()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de atualiza" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Mem" + CHR(243) + "ria de C" + CHR(225) + "lculo de Opera" + CHR(231) + CHR(245) + ;
            "es (somente leitura)."
        RETURN .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Identificador do relatorio/consulta para auditoria
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        IF THIS.this_nNumero = 0
            RETURN "SIGREMRE|" + ALLTRIM(THIS.this_cEmpresa) + "|" + ;
                ALLTRIM(THIS.this_cOperacao)
        ENDIF
        RETURN "SIGREMRE|ARVORE|" + TRANSFORM(THIS.this_nNumero)
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("crImp")
            USE IN crImp
        ENDIF
        IF USED("cursor_4c_SigMvCab")
            USE IN cursor_4c_SigMvCab
        ENDIF
        IF USED("cursor_4c_SigMvPec")
            USE IN cursor_4c_SigMvPec
        ENDIF
        IF USED("cursor_4c_SigCdOpe")
            USE IN cursor_4c_SigCdOpe
        ENDIF
        IF USED("cursor_4c_SigMvCab1")
            USE IN cursor_4c_SigMvCab1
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
                    loc_cArquivo = SYS(5) + CURDIR() + "sigremre_" + ;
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
