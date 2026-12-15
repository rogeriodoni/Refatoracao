*==============================================================================
* SIGRELCLBO.PRG
* Business Object - Relatorio de Relacao de Clientes
*
* Herda de RelatorioBase
* Tabelas: SigCdCli (clientes), SigClLcr (limites de credito), SigCdPam
*          (parametros/moeda corrente), SigCdCst (situacoes), SigCdMun
*          (municipios), SigCdUfs (estados), SigOpTdz (tabelas de preco),
*          SigCdSct (segmentos), SigCdEmp (empresas), SigMvSlc (saldos),
*          SigChe/SigCqChm/SigCdOpt (cheques, quando Relacao=Completa)
* Relatorio: SigReLcl.frx
*==============================================================================

DEFINE CLASS SIGRELCLBO AS RelatorioBase

    *-- Filtro de representante (SigCdCli.contavens)
    this_cRepresentante         = ""
    this_cDRepresentante        = ""

    *-- Ordenacao (Cmb_Ordem1/Cmb_Ordem2 - indice 1-based da RowSource estatica)
    *   1=Codigo 2=Razao Social 3=Identificacao 4=CEP 5=Estado 6=Representante
    *   7=Cidade (so Ordem2 tem 8=Nenhuma)
    this_nOrdem1                = 1
    this_nOrdem2                = 5

    *-- Filtro de cidade (Get_Cidade - apos lookup, guarda a DESCRICAO)
    this_cCidade                = ""

    *-- Filtro de estado/UF (SigCdUfs.estados/descrs)
    this_cEstado                = ""
    this_cDEstado               = ""

    *-- Filtro de pais (get_Dpais)
    this_cPais                  = ""

    *-- Filtro de tabela de preco (SigOpTdz.codigos/descrs)
    this_cTabelaPreco           = ""
    this_cDTabelaPreco          = ""

    *-- Tipo de relacao: 1=Completa 2=Simplificada (optRelacao)
    this_nRelacao               = 1

    *-- Situacao (Cmb_Situa - indice na lista dinamica carregada de SigCdCst,
    *   1 = "Todas Situacoes") e tipo de filtro (optSitua: 1=Igual 2=Diferente)
    this_nSituacao               = 1
    this_nSituacaoTipo           = 1

    *-- Imprime saldo: 1=Sim 2=Nao (Op_Saldo - so visivel quando Relacao=Completa)
    this_nSaldo                 = 2

    *-- Filtro de empresa (SigCdEmp.cemps/razas)
    this_cEmpresa                = ""
    this_cDEmpresa               = ""

    *-- Filtro de grupo de contas (SigCdCeg - via fAcessoContab)
    this_cGrupo                  = ""
    this_cDGrupo                 = ""

    *-- Filtro de segmento (SigCdSct.codigos/descs)
    this_cSegmento                = ""

    *-- Status do cliente: 1=Geral 2=Ativos 3=Inativos (optStatus)
    this_nStatus                 = 1

    *-- Cursor principal consumido pelo relatorio (equivalente ao TmpCli legado)
    this_cCursorDados            = "TmpCli"

    *-- Cursor de cabecalho (titulo/periodo) consumido pelo FRX
    this_cCursorCabecalho        = "CsCabecalho"

    *-- Nome-base do FRX legado (sem path, sem extensao)
    this_cArquivoRelatorio       = "SigReLcl"

    *--------------------------------------------------------------------------
    * Init - Inicializa o BO com valores padrao identicos ao legado
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        THIS.this_cTabela             = "SigCdCli"
        THIS.this_cCampoChave         = "iclis"

        THIS.this_cRepresentante      = ""
        THIS.this_cDRepresentante     = ""
        THIS.this_nOrdem1             = 1
        THIS.this_nOrdem2             = 5
        THIS.this_cCidade             = ""
        THIS.this_cEstado             = ""
        THIS.this_cDEstado            = ""
        THIS.this_cPais               = ""
        THIS.this_cTabelaPreco        = ""
        THIS.this_cDTabelaPreco       = ""
        THIS.this_nRelacao            = 1
        THIS.this_nSituacao           = 1
        THIS.this_nSituacaoTipo       = 1
        THIS.this_nSaldo              = 2
        THIS.this_cEmpresa            = ""
        THIS.this_cDEmpresa           = ""
        THIS.this_cGrupo              = ""
        THIS.this_cDGrupo             = ""
        THIS.this_cSegmento           = ""
        THIS.this_nStatus             = 1

        THIS.this_cCursorDados        = "TmpCli"
        THIS.this_cCursorCabecalho    = "CsCabecalho"
        THIS.this_cArquivoRelatorio   = "SigReLcl"

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta CsCabecalho/TmpCli a partir dos filtros do form,
    * reproduzindo literalmente o PROCEDURE processamento do SIGRELCL.SCX.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_lErroFatal, loc_cSQL, loc_nResult, loc_oErro
        LOCAL loc_cTitulo, loc_cPeriodo, loc_cWhereSit, loc_cOrdem1, loc_cOrdem2
        LOCAL loc_cSituaCodigo, loc_cSituaTexto
        LOCAL loc_cGrupo, loc_cConta, loc_nSaldoCc, loc_nChequeC, loc_nChequeP

        loc_lSucesso  = .F.
        loc_lErroFatal = .F.

        TRY
            DO WHILE .T.

                *-- Limpa cursores de execucao anterior
                IF USED("CsCabecalho")
                    USE IN CsCabecalho
                ENDIF
                IF USED("TmpCli")
                    USE IN TmpCli
                ENDIF
                IF USED("cursor_4c_SigRelClPam")
                    USE IN cursor_4c_SigRelClPam
                ENDIF
                IF USED("cursor_4c_SigRelClCst")
                    USE IN cursor_4c_SigRelClCst
                ENDIF
                IF USED("cursor_4c_SigRelClLim")
                    USE IN cursor_4c_SigRelClLim
                ENDIF
                IF USED("cursor_4c_SigRelClLimJn")
                    USE IN cursor_4c_SigRelClLimJn
                ENDIF
                IF USED("cursor_4c_SigRelClChq")
                    USE IN cursor_4c_SigRelClChq
                ENDIF
                IF USED("cursor_4c_SigRelClMvs")
                    USE IN cursor_4c_SigRelClMvs
                ENDIF
                IF USED("cursor_4c_SigRelClFp")
                    USE IN cursor_4c_SigRelClFp
                ENDIF

                *-- Parametros gerais (SigCdPam) - moecents/chqlcreds usados no
                *-- calculo de saldo/limite mais abaixo
                loc_cSQL = "SELECT moecents, chqlcreds, grpadvens FROM SigCdPam"
                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClPam")
                IF loc_nResult < 1 OR RECCOUNT("cursor_4c_SigRelClPam") = 0
                    THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                        "vel obter os par" + CHR(226) + "metros gerais (SigCdPam)."
                    EXIT
                ENDIF
                SELECT cursor_4c_SigRelClPam
                GO TOP

                *-- Situacao selecionada (Cmb_Situa): indice 1 = "Todas Situacoes"
                *-- (sem filtro); indices seguintes = SigCdCst ORDER BY codigos
                loc_cSituaCodigo = ""
                loc_cSituaTexto  = ""
                IF THIS.this_nSituacao > 1
                    loc_cSQL = "SELECT codigos, descrs FROM SigCdCst ORDER BY codigos"
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClCst")
                    IF loc_nResult < 1
                        THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                            "vel obter as situa" + CHR(231) + CHR(245) + "es (SigCdCst)."
                        EXIT
                    ENDIF
                    IF USED("cursor_4c_SigRelClCst") AND ;
                       BETWEEN(THIS.this_nSituacao - 1, 1, RECCOUNT("cursor_4c_SigRelClCst"))
                        GO (THIS.this_nSituacao - 1) IN cursor_4c_SigRelClCst
                        loc_cSituaCodigo = ALLTRIM(cursor_4c_SigRelClCst.codigos)
                        loc_cSituaTexto  = ALLTRIM(cursor_4c_SigRelClCst.codigos) + " - " + ;
                            ALLTRIM(cursor_4c_SigRelClCst.descrs)
                    ENDIF
                    IF USED("cursor_4c_SigRelClCst")
                        USE IN cursor_4c_SigRelClCst
                    ENDIF
                ENDIF

                *-- lcRelacao: PUBLIC do legado ("Public lcRelacao" + "lcRelacao =
                *-- Str(ThisForm.optRelacao.Value,1)" no PROCEDURE processamento).
                *-- NAO eh variavel de conveniencia: o SigReLcl.frx usa
                *-- "lcRelacao='1'" como Print When em 35 campos/rotulos (as
                *-- colunas que so saem na Relacao Completa - Endereco, Bairro,
                *-- CGC/CPF, Insc.Est., Fax, CEP, Moe, Saldo Disp., Sit., ...).
                *-- Sem ela o REPORT FORM estoura "Variable 'LCRELACAO' is not
                *-- found" e Visualizar/Imprimir/Documento falham SEMPRE.
                PUBLIC lcRelacao
                lcRelacao = STR(THIS.this_nRelacao, 1)

                *-- Cabecalho (titulo + periodo) - CsCabecalho/pTitulo/pPeriodo
                *-- sao os nomes que o SigReLcl.frx consome diretamente
                loc_cTitulo = "Rela" + CHR(231) + CHR(227) + "o de Clientes " + ;
                    IIF(lcRelacao = "1", "(Completa)", "(Simplificada)")

                loc_cPeriodo = ;
                    IIF(!EMPTY(THIS.this_cRepresentante), "Representante : " + THIS.this_cRepresentante, "") + ;
                    IIF(!EMPTY(THIS.this_cCidade), " Cidade : " + THIS.this_cCidade, "") + ;
                    IIF(!EMPTY(THIS.this_cEstado), " Estado : " + THIS.this_cEstado, "") + ;
                    IIF(!EMPTY(THIS.this_cTabelaPreco), " Tabela : " + THIS.this_cTabelaPreco, "") + ;
                    IIF(!EMPTY(THIS.this_cEmpresa), "Empresa : " + THIS.this_cEmpresa, "") + ;
                    IIF(!EMPTY(THIS.this_cGrupo), "Grupos  : " + THIS.this_cGrupo, "") + ;
                    IIF(!EMPTY(THIS.this_cSegmento), "Segmento: " + THIS.this_cSegmento, "") + ;
                    IIF(!EMPTY(loc_cSituaTexto), " Situa" + CHR(231) + CHR(227) + "o : " + loc_cSituaTexto, "")

                CREATE CURSOR CsCabecalho (pTitulo C(200), pPeriodo C(200))
                INSERT INTO CsCabecalho (pTitulo, pPeriodo) VALUES (loc_cTitulo, loc_cPeriodo)

                *-- Where da consulta principal (SigCdCli) - transcrito literalmente
                loc_cWhereSit = "0 = 0" + ;
                    IIF(!EMPTY(THIS.this_cRepresentante), " AND contavens = " + EscaparSQL(THIS.this_cRepresentante), "") + ;
                    IIF(!EMPTY(THIS.this_cCidade), " AND cidas = " + EscaparSQL(THIS.this_cCidade), "") + ;
                    IIF(!EMPTY(THIS.this_cEstado), " AND estas = " + EscaparSQL(THIS.this_cEstado), "") + ;
                    IIF(!EMPTY(THIS.this_cTabelaPreco), " AND tabds = " + EscaparSQL(THIS.this_cTabelaPreco), "") + ;
                    IIF(!EMPTY(THIS.this_cEmpresa), " AND emps = " + EscaparSQL(THIS.this_cEmpresa), "") + ;
                    IIF(!EMPTY(THIS.this_cGrupo), " AND grupos = " + EscaparSQL(THIS.this_cGrupo), "") + ;
                    IIF(!EMPTY(THIS.this_cSegmento), " AND codsegs = " + EscaparSQL(THIS.this_cSegmento), "") + ;
                    IIF(!EMPTY(loc_cSituaCodigo), ;
                        IIF(THIS.this_nSituacaoTipo = 1, ;
                            " AND situas = " + EscaparSQL(loc_cSituaCodigo), ;
                            " AND situas <> " + EscaparSQL(loc_cSituaCodigo)), "") + ;
                    IIF(!EMPTY(THIS.this_cPais), " AND paises = " + EscaparSQL(THIS.this_cPais), "") + ;
                    IIF(THIS.this_nStatus = 1, "", ;
                        IIF(THIS.this_nStatus = 2, " AND inativas <> 1", " AND inativas = 1")) + ;
                    " AND contavens IS NOT NULL"

                *-- Ordenacao: lnOrdem1/lnOrdem2 sao POSICOES na lista de colunas
                *-- do SELECT abaixo (ORDER BY 1, ORDER BY 6 etc, igual ao legado)
                *-- Transcricao literal do legado: indice 7 (Cidade) no 2o combo
                *-- zera a 2a ordenacao - nao "corrigir", e o comportamento original
                loc_cOrdem1 = STR(THIS.this_nOrdem1, 1)
                IF THIS.this_nOrdem2 = 7
                    loc_cOrdem2 = ""
                ELSE
                    loc_cOrdem2 = STR(THIS.this_nOrdem2, 1)
                ENDIF

                *-- Consulta principal (equivalente a TmpCli2 -> TmpCli do legado)
                loc_cSQL = "SELECT iclis, razaos, rclis, ceps, estas, contavens, cidas, " + ;
                    "grupos, endes, nums, faxs, cpfs, bairs, rgs, tel1s, tel2s, tabds, " + ;
                    "ddds, contato, situas, " + ;
                    "CAST(SPACE(3) AS CHAR(3)) AS moeda, " + ;
                    "CAST(0 AS NUMERIC(14,2)) AS limite, compls, " + ;
                    "CAST(0 AS NUMERIC(14,2)) AS saldisps, ultcomps, emails, emps " + ;
                    "FROM SigCdCli " + ;
                    "WHERE " + loc_cWhereSit + ;
                    " ORDER BY " + loc_cOrdem1 + ;
                    IIF(!EMPTY(loc_cOrdem2) AND loc_cOrdem2 <> loc_cOrdem1, ", " + loc_cOrdem2, "")

                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClTmp")
                IF loc_nResult < 1
                    THIS.this_cMensagemErro = "Erro ao buscar os clientes (SigCdCli)."
                    EXIT
                ENDIF

                *-- Cursor READWRITE - o legado tambem reabre a consulta como
                *-- alias editavel (Use Dbf('TmpCli2') Alias TmpCli) porque o
                *-- passo seguinte faz REPLACE (regra do cursor de SQLEXEC)
                SELECT * FROM cursor_4c_SigRelClTmp INTO CURSOR TmpCli READWRITE
                IF USED("cursor_4c_SigRelClTmp")
                    USE IN cursor_4c_SigRelClTmp
                ENDIF

                SELECT TmpCli
                REPLACE ALL limite WITH 0, saldisps WITH 0
                INDEX ON grupos + iclis TAG Unica

                *-- Limites de credito (SigClLcr) - acumula no limite de TmpCli,
                *-- convertendo moeda quando diferente da moeda corrente (SigCdPam)
                loc_cSQL = "SELECT grupos, contas, limcres, moedas FROM SigClLcr"
                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClLim")
                IF loc_nResult < 1
                    THIS.this_cMensagemErro = "Erro ao buscar os limites de cr" + CHR(233) + ;
                        "dito (SigClLcr)."
                    EXIT
                ENDIF

                SELECT a.* FROM cursor_4c_SigRelClLim a, TmpCli b ;
                    WHERE a.grupos = b.grupos AND a.contas = b.iclis ;
                    INTO CURSOR cursor_4c_SigRelClLimJn

                IF USED("cursor_4c_SigRelClLimJn")
                    SELECT cursor_4c_SigRelClLimJn
                    GO TOP
                    SCAN
                        IF SEEK(cursor_4c_SigRelClLimJn.grupos + cursor_4c_SigRelClLimJn.contas, "TmpCli", "Unica")
                            SELECT TmpCli
                            REPLACE moeda WITH cursor_4c_SigRelClPam.moecents
                            IF cursor_4c_SigRelClLimJn.moedas <> cursor_4c_SigRelClPam.moecents
                                REPLACE TmpCli.limite WITH TmpCli.limite + ;
                                    ((cursor_4c_SigRelClLimJn.limcres * ;
                                      fBuscarCotacao(cursor_4c_SigRelClLimJn.moedas, DATE(), gnConnHandle)) / ;
                                     fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle))
                            ELSE
                                REPLACE TmpCli.limite WITH TmpCli.limite + cursor_4c_SigRelClLimJn.limcres
                            ENDIF
                            REPLACE TmpCli.moeda WITH cursor_4c_SigRelClPam.moecents
                        ENDIF
                        SELECT cursor_4c_SigRelClLimJn
                    ENDSCAN
                    USE IN cursor_4c_SigRelClLimJn
                ENDIF

                *-- Saldo disponivel (cheques em aberto) - so Relacao=Completa e
                *-- Imprime Saldo=Sim, igual ao legado
                IF THIS.this_nSaldo = 1 AND THIS.this_nRelacao = 1

                    loc_cSQL = "SELECT a.grclis AS grupos, a.iclis AS contas, " + ;
                        "SUM(a.valors) AS valors, a.fpags " + ;
                        "FROM SigChe a " + ;
                        "INNER JOIN SigCqChm b ON b.nums = a.nums " + ;
                        "INNER JOIN SigCdOpt c ON a.umovs = c.operacaos AND c.tipos = 'DB' " + ;
                        "GROUP BY a.grclis, a.iclis, a.fpags"
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClChqTmp")
                    IF loc_nResult < 1
                        THIS.this_cMensagemErro = "Erro ao buscar os cheques em aberto (SigChe)."
                        EXIT
                    ENDIF

                    SELECT * FROM cursor_4c_SigRelClChqTmp INTO CURSOR cursor_4c_SigRelClChq READWRITE
                    IF USED("cursor_4c_SigRelClChqTmp")
                        USE IN cursor_4c_SigRelClChqTmp
                    ENDIF
                    SELECT cursor_4c_SigRelClChq
                    INDEX ON grupos + contas TAG Unica

                    SELECT TmpCli
                    GO TOP
                    SCAN
                        loc_cGrupo   = TmpCli.grupos
                        loc_cConta   = TmpCli.iclis
                        loc_nSaldoCc = 0
                        loc_nChequeC = 0
                        loc_nChequeP = 0

                        loc_cSQL = "SELECT moedas, saldos FROM SigMvSlc WHERE grupos = " + ;
                            EscaparSQL(loc_cGrupo) + " AND contas = " + EscaparSQL(loc_cConta)
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClMvs")
                        IF loc_nResult < 0
                            THIS.this_cMensagemErro = "Erro ao buscar saldos (SigMvSlc)."
                            loc_lErroFatal = .T.
                            EXIT
                        ENDIF
                        IF USED("cursor_4c_SigRelClMvs")
                            SELECT cursor_4c_SigRelClMvs
                            GO TOP
                            SCAN
                                loc_nSaldoCc = loc_nSaldoCc + ;
                                    ROUND((cursor_4c_SigRelClMvs.saldos * ;
                                           fBuscarCotacao(cursor_4c_SigRelClMvs.moedas, DATE(), gnConnHandle)) / ;
                                          fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)
                            ENDSCAN
                            USE IN cursor_4c_SigRelClMvs
                        ENDIF

                        IF USED("cursor_4c_SigRelClChq")
                            SELECT cursor_4c_SigRelClChq
                            SET ORDER TO Unica
                            IF SEEK(loc_cGrupo + loc_cConta)
                                SCAN WHILE cursor_4c_SigRelClChq.grupos = loc_cGrupo ;
                                     AND cursor_4c_SigRelClChq.contas = loc_cConta
                                    IF EMPTY(cursor_4c_SigRelClChq.fpags)
                                        *-- transcrito literalmente do legado
                                        *-- (usa loc_nChequeC, nao acumula em loc_nChequeP)
                                        loc_nChequeP = loc_nChequeC + cursor_4c_SigRelClChq.valors
                                    ELSE
                                        loc_cSQL = "SELECT valpends FROM SigOpFp WHERE fpags = " + ;
                                            EscaparSQL(cursor_4c_SigRelClChq.fpags)
                                        loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClFp")
                                        IF loc_nResult < 0
                                            THIS.this_cMensagemErro = "Erro ao buscar forma de pagamento (SigOpFp)."
                                            loc_lErroFatal = .T.
                                            EXIT
                                        ENDIF
                                        IF USED("cursor_4c_SigRelClFp")
                                            SELECT cursor_4c_SigRelClFp
                                            GO TOP
                                            IF cursor_4c_SigRelClFp.valpends <> 1
                                                loc_nChequeC = loc_nChequeC + cursor_4c_SigRelClChq.valors
                                            ELSE
                                                loc_nChequeP = loc_nChequeP + cursor_4c_SigRelClChq.valors
                                            ENDIF
                                            USE IN cursor_4c_SigRelClFp
                                        ENDIF
                                    ENDIF
                                    SELECT cursor_4c_SigRelClChq
                                ENDSCAN
                            ENDIF
                        ENDIF

                        IF loc_lErroFatal
                            EXIT
                        ENDIF

                        loc_nChequeC = ROUND(loc_nChequeC / fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)
                        loc_nChequeP = ROUND(loc_nChequeP / fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)

                        SELECT TmpCli
                        REPLACE saldisps WITH TmpCli.limite - loc_nSaldoCc - ;
                            IIF(cursor_4c_SigRelClPam.chqlcreds, loc_nChequeC, 0)
                    ENDSCAN

                    IF loc_lErroFatal
                        EXIT
                    ENDIF
                ENDIF

                SELECT TmpCli
                SET ORDER TO
                GO TOP

                *-- Cursor-empty guard (Pattern #167 auto): sem esse guard, loc_lSucesso=.T.
                *   com TmpCli vazio faria REPORT FORM renderizar preview branco
                *   sem mensagem para o usuario (BtnVisualizarClick espera .F.+MsgErro).
                IF RECCOUNT("TmpCli") = 0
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
    * EmitirRelatorio - Funil unico de Visualizar / Imprimir / Documento
    *   Reproduz o guard do dispatcher legado: o btnReport.Click do frmrelatorio
    *   so chama Visualizacao()/Impressao() dentro de "If (Used() And Not Eof())"
    *   - sem registro, o legado simplesmente NAO emite o relatorio.
    *   A checagem do .frx eh acrescimo do novo ambiente: no legado o arquivo
    *   vivia na pasta corrente da aplicacao e o "Report Form SigReLcl" resolvia
    *   sozinho; aqui o FRX mora em projeto\app\reports e a ausencia dele daria
    *   o "File does not exist" cru, sem dizer qual arquivo falta.
    *
    *   par_cModo: "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"
    *
    *   PROTECTED: so Visualizar/Imprimir/Documento (logo abaixo) o chamam -
    *   o form nunca toca neste metodo (regra #51).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE EmitirRelatorio(par_cModo)
        LOCAL loc_lSucesso, loc_cFRX
        loc_lSucesso = .F.
        loc_cFRX = FULLPATH(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio + ".frx")

        DO CASE
            CASE !FILE(loc_cFRX)
                THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + ;
                    CHR(227) + "o encontrado:" + CHR(13) + loc_cFRX

            CASE !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
                *-- Cursor vazio NAO eh erro (o legado so nao imprime). O aviso
                *-- aqui ja eh o feedback, entao this_cMensagemErro fica VAZIA
                *-- para o form nao abrir um segundo dialogo por cima deste
                *-- (guard "!EMPTY(ObterMensagemErro())" dos Btn*Click).
                MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                    "Rela" + CHR(231) + CHR(227) + "o de Clientes")

            OTHERWISE
                SELECT (THIS.this_cCursorDados)
                GO TOP
                THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                loc_lSucesso = .T.
        ENDCASE

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview (legado: PROCEDURE visualizacao)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        *-- Zera a mensagem da execucao anterior: sem isso, uma falha antiga
        *-- reaparece no dialogo quando a execucao nova para por cursor vazio
        *-- (que de proposito nao preenche this_cMensagemErro).
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PREVIEW")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime com dialogo de impressora (legado: PROCEDURE impressao)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PRINTER_PROMPT")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Documento - Imprime direto na impressora padrao, sem dialogo (legado:
    * PROCEDURE documento, acionada pelo 3o botao do btnReport - "DocExcel" no
    * framework generico; aqui o legado faz impressao silenciosa, transcrito
    * literalmente).
    *--------------------------------------------------------------------------
    PROCEDURE Documento()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PRINTER")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Documento")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta relatorio para arquivo ASCII (Excel)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "SigReLcl_" + ;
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

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna ultima mensagem de erro
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Sem chave primaria (relatorio filtrado, sem registro
    * unico associado)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ""
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir / Atualizar - Relatorio somente leitura (consulta SigCdCli e
    * gera preview/impressao); sobrescritos so para devolver mensagem clara
    * caso alguem chame por engano.
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de inser" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Rela" + CHR(231) + CHR(227) + "o de Clientes (somente leitura)."
        RETURN .F.
    ENDPROC

    PROCEDURE Atualizar()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de atualiza" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Rela" + CHR(231) + CHR(227) + "o de Clientes (somente leitura)."
        RETURN .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("CsCabecalho")
            USE IN CsCabecalho
        ENDIF
        IF USED("TmpCli")
            USE IN TmpCli
        ENDIF
        IF USED("cursor_4c_SigRelClPam")
            USE IN cursor_4c_SigRelClPam
        ENDIF
        IF USED("cursor_4c_SigRelClCst")
            USE IN cursor_4c_SigRelClCst
        ENDIF
        IF USED("cursor_4c_SigRelClLim")
            USE IN cursor_4c_SigRelClLim
        ENDIF
        IF USED("cursor_4c_SigRelClLimJn")
            USE IN cursor_4c_SigRelClLimJn
        ENDIF
        IF USED("cursor_4c_SigRelClChq")
            USE IN cursor_4c_SigRelClChq
        ENDIF
        IF USED("cursor_4c_SigRelClMvs")
            USE IN cursor_4c_SigRelClMvs
        ENDIF
        IF USED("cursor_4c_SigRelClFp")
            USE IN cursor_4c_SigRelClFp
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE
