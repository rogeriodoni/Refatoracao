*==============================================================================
* SIGREMCDBO.PRG
* Business Object para Relatorio de Movimentacao de Conta Diario
*
* Herda de: RelatorioBase
* Form: FormSIGREMCD.prg
* Relatorio original: SIGREMCD.SCX (frmrelatorio) - impressao via
*   "Do SigReMcd With ThisForm.Campo, ThisForm.Titulo, ThisForm.SubTit,
*    <saida>, 0, ThisForm.Empresa, .t."
*
* O relatorio original NAO usa um .FRX estatico: "SigReMcd" eh uma rotina
* generica de impressao Cross-Table (Doug Hennig / Stonefield Systems, 1996)
* que MONTA um FRX em tempo de execucao a partir do cursor corrente (3
* campos: linha/coluna/celula), compila, imprime e apaga o FRX. Essa rotina
* foi portada para utils\sigremcd.prg (chamada aqui via DO sigremcd WITH).
*
* Este BO eh SOMENTE LEITURA (sem Inserir/Atualizar/ExecutarExclusao/Buscar/
* CarregarPorCodigo - o relatorio original so consulta SigMvCcr e grava nada).
*==============================================================================

DEFINE CLASS SIGREMCDBO AS RelatorioBase

    *-- Identificacao do relatorio
    this_cArquivoRelatorio = "SigReMcd"
    this_cTituloRelatorio  = ""
    this_cSubTituloRelatorio = ""
    this_cCampoCabecalho    = ""
    this_cNomeEmpresaTopo   = ""

    *-- Filtros de parametro do formulario (getCdEmpresa/getDsEmpresa)
    this_cCdEmpresa        = ""
    this_cDsEmpresa        = ""

    *-- Filtros de parametro do formulario (getCdEstoque/getDsEstoque - Conta)
    this_cCdEstoque        = ""
    this_cDsEstoque        = ""

    *-- Filtros de periodo (getDatai/getDataf)
    this_dDataI            = {}
    this_dDataF            = {}

    *-- Selecao (optSelecao: 1=Creditos, 2=Debitos, 3=Ambos)
    this_nOptSelecao       = 3

    *-- Opcao Sim/Nao/Ambos (Op_SNT: 1=Sim, 2=Nao, 3=Ambos) - visivel apenas com acesso CONTABIL
    this_nOpSnt            = 3
    this_lOpSntVisivel     = .T.
    this_cTituloOpcaoSim   = "Sim"
    this_cTituloOpcaoNao   = ""
    this_cTituloOpcaoAmbos = "Ambos"

    *-- Unificar Debito/Credito (chkUnificar)
    this_lUnificar         = .T.

    *-- Grupos selecionados na grade (grdGrupos.Marca) - lista de codigos
    *   separados por virgula, preenchida pelo Form antes de PrepararDados()
    this_cGruposSelecionados = ""

    *-- Cursor principal gerado por PrepararDados (campos: Datas, Contas, Valors)
    this_cCursorDados      = "csMovimento"

    *--------------------------------------------------------------------------
    * Init - Define identificacao do relatorio e valores padrao dos filtros
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = DODEFAULT()

        THIS.this_cTabela           = ""
        THIS.this_cCampoChave       = ""
        THIS.this_cArquivoRelatorio = "SigReMcd"
        THIS.this_cTituloRelatorio  = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + ;
            CHR(227) + "o Di" + CHR(225) + "ria Por Grupo"
        THIS.this_cCampoCabecalho   = "   DATA"
        THIS.this_cCursorDados      = "csMovimento"
        THIS.this_cTituloOpcaoNao   = "N" + CHR(227) + "o"
        THIS.this_dDataI            = DATE()
        THIS.this_dDataF            = DATE()

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("cursor_4c_SigRemcdGrupos")
            USE IN cursor_4c_SigRemcdGrupos
        ENDIF
        IF USED("cursor_4c_SigRemcdPac")
            USE IN cursor_4c_SigRemcdPac
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdEmp")
            USE IN cursor_4c_SigRemcdSigCdEmp
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdEmp2")
            USE IN cursor_4c_SigRemcdSigCdEmp2
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdCli")
            USE IN cursor_4c_SigRemcdSigCdCli
        ENDIF
        IF USED("cursor_4c_SigRemcdTmpCli")
            USE IN cursor_4c_SigRemcdTmpCli
        ENDIF
        IF USED("csSelecao")
            USE IN csSelecao
        ENDIF
        IF USED("csSelecao1")
            USE IN csSelecao1
        ENDIF
        IF USED("csContas")
            USE IN csContas
        ENDIF
        IF USED(THIS.this_cCursorDados)
            USE IN (THIS.this_cCursorDados)
        ENDIF
        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna mensagem de erro do ultimo processamento
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarAcessoContabil - Define se a opcao Sim/Nao/Ambos (NFs em branco)
    * fica visivel no form. Equivalente ao Init legado:
    *   llChecar = fChecaAcesso(ThisForm.Name, 'CONTABIL')
    *   .Op_SNT.Visible = llChecar
    * A chave de permissao usada eh o nome do form LEGADO ("SIGREMCD"), pois
    * eh esse o valor gravado em SigCdPrg - o PILAR 3 renomeia a classe, mas
    * nao a chave de permissao.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarAcessoContabil()
        THIS.this_lOpSntVisivel = fChecaAcesso("SIGREMCD", "CONTABIL")
        RETURN THIS.this_lOpSntVisivel
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarTitulosOpcaoSNT - Carrega as legendas da opcao Sim/Nao/Ambos a
    * partir dos parametros do sistema (SigCdPac.TitOpcS/TitOpcN/TitOpcA).
    * Mantem os defaults "Sim"/"Nao"/"Ambos" quando o parametro esta vazio ou
    * a tabela nao pode ser lida - equivalente ao:
    *   .option1.Caption = Iif(Not Empty(LocalParac.TitOpcs), LocalParac.TitOpcS, [Sim])
    *--------------------------------------------------------------------------
    PROCEDURE CarregarTitulosOpcaoSNT()
        LOCAL loc_nResult

        IF USED("cursor_4c_SigRemcdPac")
            USE IN cursor_4c_SigRemcdPac
        ENDIF

        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT TOP 1 titopcs, titopcn, titopca FROM SigCdPac", ;
            "cursor_4c_SigRemcdPac")

        IF loc_nResult >= 1
            SELECT cursor_4c_SigRemcdPac
            GO TOP
            IF !EOF()
                IF !EMPTY(titopcs)
                    THIS.this_cTituloOpcaoSim = ALLTRIM(titopcs)
                ENDIF
                IF !EMPTY(titopcn)
                    THIS.this_cTituloOpcaoNao = ALLTRIM(titopcn)
                ENDIF
                IF !EMPTY(titopca)
                    THIS.this_cTituloOpcaoAmbos = ALLTRIM(titopca)
                ENDIF
            ENDIF
            USE IN cursor_4c_SigRemcdPac
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarGruposEstoque - Carrega os grupos contabeis (SigCdGcr.TpCads = 2)
    * para a grade de selecao do form, com a coluna de marcacao pre-ligada
    * (marca = 1, todos selecionados por padrao - igual ao legado).
    * Equivalente ao:
    *   Select 1 as Marca, Codigos, Descrs From SigCdGcr Where TpCads = 2
    *--------------------------------------------------------------------------
    PROCEDURE CarregarGruposEstoque()
        LOCAL loc_lSucesso, loc_nResult
        loc_lSucesso = .F.

        IF USED("cursor_4c_SigRemcdGrupos")
            USE IN cursor_4c_SigRemcdGrupos
        ENDIF

        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT 1 AS marca, codigos, descrs FROM SigCdGcr " + ;
            "WHERE tpcads = 2 ORDER BY codigos", ;
            "cursor_4c_SigRemcdGrupos")

        IF loc_nResult >= 1
            SELECT cursor_4c_SigRemcdGrupos
            GO TOP
            loc_lSucesso = .T.
        ELSE
            THIS.this_cMensagemErro = "Falha ao carregar os grupos cont" + CHR(225) + "beis."
        ENDIF
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Coordena o processamento completo dos dados do relatorio.
    * Equivalente ao procedimento "processamento" do formulario original:
    *   - monta o filtro (empresa/conta/periodo/debito-credito/NFs em branco)
    *   - para CADA grupo marcado na grade (this_cGruposSelecionados), busca
    *     SigMvCcr no periodo e acumula em csSelecao
    *   - agrega csSelecao por Datas x (Contas+Operacao) em csMovimento
    *     (cursor consumido pelo Cross-Table em GerarRelatorioMatriz)
    *   - carrega a descricao das contas referenciadas (cursor_4c_SigRemcdSigCdCli)
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cEmp, loc_cCon, loc_nSNA, loc_dDtIni, loc_dDtFin, loc_cDbCr, loc_lUni
        LOCAL loc_tDtI, loc_tDtF, loc_cBrc, loc_cGru, loc_cQuery, loc_nResult
        LOCAL loc_cEmpAtual, loc_cNomeEmp, loc_cDsConta, loc_cDsEmpFiltro
        LOCAL loc_nTotalGrupos, loc_nI, loc_oBarra

        loc_lSucesso        = .F.
        THIS.this_cMensagemErro = ""

        loc_cEmp   = PADR(ALLTRIM(THIS.this_cCdEmpresa), 3)
        loc_cCon   = PADR(ALLTRIM(THIS.this_cCdEstoque), 10)
        loc_nSNA   = IIF(THIS.this_lOpSntVisivel, THIS.this_nOpSnt, 3)
        loc_dDtIni = THIS.this_dDataI
        loc_dDtFin = THIS.this_dDataF
        loc_cDbCr  = IIF(THIS.this_nOptSelecao = 1, "C", IIF(THIS.this_nOptSelecao = 2, "D", ""))
        loc_lUni   = THIS.this_lUnificar

        TRY
            *-- Limpar cursores de execucao anterior
            IF USED("csSelecao")
                USE IN csSelecao
            ENDIF
            IF USED("csSelecao1")
                USE IN csSelecao1
            ENDIF
            IF USED("csContas")
                USE IN csContas
            ENDIF
            IF USED(THIS.this_cCursorDados)
                USE IN (THIS.this_cCursorDados)
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdCli")
                USE IN cursor_4c_SigRemcdSigCdCli
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdEmp")
                USE IN cursor_4c_SigRemcdSigCdEmp
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdEmp2")
                USE IN cursor_4c_SigRemcdSigCdEmp2
            ENDIF

            *-- Nome da empresa logada (vai para o cabecalho do Cross-Table)
            loc_cEmpAtual = ALLTRIM(go_4c_Sistema.cCodEmpresa)
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(loc_cEmpAtual), ;
                "cursor_4c_SigRemcdSigCdEmp")
            loc_cNomeEmp = loc_cEmpAtual
            IF loc_nResult >= 1
                SELECT cursor_4c_SigRemcdSigCdEmp
                GO TOP
                IF !EOF()
                    loc_cNomeEmp = loc_cEmpAtual + " - " + ALLTRIM(razas)
                ENDIF
            ENDIF
            THIS.this_cNomeEmpresaTopo = loc_cNomeEmp

            THIS.this_cTituloRelatorio = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + ;
                CHR(227) + "o Di" + CHR(225) + "ria Por Grupo" + ;
                IIF(loc_cDbCr = "C", " - (Cr" + CHR(233) + "ditos)", ;
                    IIF(loc_cDbCr = "D", " - (D" + CHR(233) + "bitos)", ""))

            *-- Descricao da conta filtrada (para o subtitulo)
            loc_cDsConta = ""
            IF !EMPTY(ALLTRIM(loc_cCon))
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT iclis, rclis FROM SigCdCli WHERE iclis = " + EscaparSQL(ALLTRIM(loc_cCon)), ;
                    "cursor_4c_SigRemcdSigCdCli0")
                IF loc_nResult >= 1
                    SELECT cursor_4c_SigRemcdSigCdCli0
                    GO TOP
                    IF !EOF()
                        loc_cDsConta = ALLTRIM(rclis)
                    ENDIF
                    USE IN cursor_4c_SigRemcdSigCdCli0
                ENDIF
            ENDIF

            *-- Descricao da empresa filtrada (para o subtitulo) - pode ser
            *   diferente da empresa logada
            loc_cDsEmpFiltro = ""
            IF !EMPTY(ALLTRIM(loc_cEmp))
                IF ALLTRIM(loc_cEmp) == loc_cEmpAtual AND USED("cursor_4c_SigRemcdSigCdEmp")
                    SELECT cursor_4c_SigRemcdSigCdEmp
                    GO TOP
                    IF !EOF()
                        loc_cDsEmpFiltro = ALLTRIM(razas)
                    ENDIF
                ELSE
                    loc_nResult = SQLEXEC(gnConnHandle, ;
                        "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(ALLTRIM(loc_cEmp)), ;
                        "cursor_4c_SigRemcdSigCdEmp2")
                    IF loc_nResult >= 1
                        SELECT cursor_4c_SigRemcdSigCdEmp2
                        GO TOP
                        IF !EOF()
                            loc_cDsEmpFiltro = ALLTRIM(razas)
                        ENDIF
                        USE IN cursor_4c_SigRemcdSigCdEmp2
                    ENDIF
                ENDIF
            ENDIF

            THIS.this_cSubTituloRelatorio = "Per" + CHR(237) + "odo: " + DTOC(loc_dDtIni) + " a " + DTOC(loc_dDtFin) + ;
                IIF(!EMPTY(ALLTRIM(loc_cCon)), " - Conta: " + ALLTRIM(loc_cCon) + " - " + loc_cDsConta, "") + ;
                IIF(!EMPTY(ALLTRIM(loc_cEmp)), " - Empresa: " + ALLTRIM(loc_cEmp) + " - " + loc_cDsEmpFiltro, "")

            *-- Cursor de referencia de contas (usado pelo Cross-Table para
            *   mostrar o nome da conta no lugar do codigo, quando encontrado).
            *   SET NULL ON antes do CREATE CURSOR: RClis/Razaos podem vir NULL
            *   do SQL Server (EMPTY(.NULL.) devolve .F. - regra CLAUDE.md #27 -
            *   entao o IIF abaixo pode escolher o valor NULL), e sem suporte a
            *   NULL no campo o INSERT INTO estoura 'Field RCLIS does not accept
            *   null values'.
            SET NULL ON
            CREATE CURSOR cursor_4c_SigRemcdSigCdCli (IClis c(10), RClis c(50))
            SET NULL OFF
            INDEX ON IClis TAG IClis

            loc_tDtI = fDtoSQL(loc_dDtIni)
            loc_tDtF = fDtoSQL(loc_dDtFin, "23:59:59")
            loc_cBrc = SPACE(10)

            *-- Cursor acumulador de selecao, com a mesma estrutura de SigMvCcr
            loc_cQuery = "SELECT Datas, cIdChaves, Contas, Opers, Valors, Cotacaos " + ;
                         "FROM SigMvCcr WHERE 0 = 1"
            loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "csSelecao")
            IF loc_nResult < 1
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csSelecao)."
            ELSE
                *-- Grupos marcados na grade (lista separada por virgula, vinda do Form)
                loc_nTotalGrupos = 0
                IF !EMPTY(ALLTRIM(THIS.this_cGruposSelecionados))
                    loc_nTotalGrupos = OCCURS(",", ALLTRIM(THIS.this_cGruposSelecionados) + ",")
                ENDIF

                IF loc_nTotalGrupos = 0
                    THIS.this_cMensagemErro = "Nenhum grupo selecionado."
                ELSE
                    loc_oBarra = CREATEOBJECT("fwprogressbar", ;
                        "Selecionando movimenta" + CHR(231) + CHR(245) + "es...", loc_nTotalGrupos)
                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Show()
                    ENDIF

                    FOR loc_nI = 1 TO loc_nTotalGrupos
                        loc_cGru = ALLTRIM(GETWORDNUM(THIS.this_cGruposSelecionados, loc_nI, ","))
                        IF EMPTY(loc_cGru)
                            LOOP
                        ENDIF
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Update(.T.)
                        ENDIF

                        loc_cQuery = "SELECT Datas, cIdChaves, Contas, Opers, Valors, Cotacaos " + ;
                                     "FROM SigMvCcr " + ;
                                     "WHERE Datas BETWEEN ?loc_tDtI AND ?loc_tDtF " + ;
                                     "AND Grupos = " + EscaparSQL(loc_cGru) + ;
                                     IIF(EMPTY(ALLTRIM(loc_cEmp)), "", " AND Emps = " + EscaparSQL(ALLTRIM(loc_cEmp))) + ;
                                     IIF(EMPTY(ALLTRIM(loc_cCon)), "", " AND Contas = " + EscaparSQL(ALLTRIM(loc_cCon))) + ;
                                     IIF(EMPTY(loc_cDbCr), "", " AND Opers = " + EscaparSQL(loc_cDbCr)) + ;
                                     IIF(loc_nSNA = 1, " AND NOT NFs = ?loc_cBrc", ;
                                         IIF(loc_nSNA = 2, " AND NFs = ?loc_cBrc", "")) + ;
                                     " ORDER BY Datas, cIdChaves, Contas, Opers, Valors, Cotacaos"

                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "csSelecao1")
                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csSelecao1)."
                            EXIT
                        ENDIF

                        SELECT csSelecao1
                        SCAN
                            SCATTER MEMVAR MEMO
                            INSERT INTO csSelecao FROM MEMVAR
                        ENDSCAN
                        IF USED("csSelecao1")
                            USE IN csSelecao1
                        ENDIF
                    ENDFOR

                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Complete()
                    ENDIF

                    IF !EMPTY(THIS.this_cMensagemErro)
                        loc_lSucesso = .F.
                    ELSE
                        UPDATE csSelecao SET Datas = NVL(csSelecao.Datas, CTOD(""))

                        SELECT DTOS(NVL(Datas, CTOD(""))) AS Datas, ;
                               PADR(Contas, 10, "_") + IIF(loc_lUni, "D", Opers) AS Contas, ;
                               SUM((Valors * Cotacaos) * IIF(Opers = "D", 1, -1)) AS Valors ;
                          FROM csSelecao a ;
                         GROUP BY 2, 1 ;
                          INTO CURSOR (THIS.this_cCursorDados) READWRITE

                        SELECT DISTINCT Contas ;
                          FROM csSelecao ;
                          INTO CURSOR csContas READWRITE

                        SELECT csContas
                        GO TOP
                        loc_oBarra = CREATEOBJECT("fwprogressbar", ;
                            "Processando contas...", RECCOUNT("csContas") + 1)
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Show()
                        ENDIF
                        SCAN
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Update(.T.)
                            ENDIF
                            IF USED("cursor_4c_SigRemcdTmpCli")
                                USE IN cursor_4c_SigRemcdTmpCli
                            ENDIF
                            loc_nResult = SQLEXEC(gnConnHandle, ;
                                "SELECT iclis, rclis, razaos FROM SigCdCli WHERE iclis = " + ;
                                EscaparSQL(ALLTRIM(LEFT(csContas.Contas, 10))), ;
                                "cursor_4c_SigRemcdTmpCli")
                            IF loc_nResult >= 1
                                SELECT cursor_4c_SigRemcdTmpCli
                                GO TOP
                                IF !EOF()
                                    INSERT INTO cursor_4c_SigRemcdSigCdCli (IClis, RClis) ;
                                        VALUES (iclis, IIF(EMPTY(razaos), rclis, razaos))
                                ENDIF
                                USE IN cursor_4c_SigRemcdTmpCli
                            ENDIF
                            SELECT csContas
                        ENDSCAN
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Complete()
                        ENDIF

                        SELECT (THIS.this_cCursorDados)
                        GO TOP

                        *-- Cursor-empty guard: sem isto, loc_lSucesso=.T. com o
                        *   cursor vazio abriria preview em branco sem avisar o
                        *   usuario (padrao #167 dos demais BOs REPORT)
                        IF RECCOUNT(THIS.this_cCursorDados) = 0
                            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                            loc_lSucesso = .F.
                        ELSE
                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio Cross-Table em preview na tela
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.GerarRelatorioMatriz("PREVIEW")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio Cross-Table com dialogo de impressora
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.GerarRelatorioMatriz("PRINT")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio Cross-Table para um arquivo texto
    * (equivalente ao "Otherwise" do legado SigReMcd: tcOutput vira um caminho
    * de arquivo e a saida do REPORT FORM vai "TO FILE ... ASCII NOCONSOLE")
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = SYS(5) + CURDIR() + "SigReMcd_" + ;
                               STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                loc_lSucesso = THIS.GerarRelatorioMatriz(loc_cArquivo)
                IF loc_lSucesso AND FILE(loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarRelatorioMatriz - Chama o motor de impressao Cross-Table (utils\
    * sigremcd.prg), que monta um FRX dinamico a partir de this_cCursorDados
    * (campos Datas/Contas/Valors) e imprime/visualiza/exporta.
    * par_cSaida: "PREVIEW" | "PRINT" | caminho de arquivo (export)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE GerarRelatorioMatriz(par_cSaida)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF !USED(THIS.this_cCursorDados)
                THIS.this_cMensagemErro = "Dados do relat" + CHR(243) + "rio n" + CHR(227) + "o preparados."
            ELSE
                SELECT (THIS.this_cCursorDados)
                GO TOP
                DO sigremcd WITH THIS.this_cCampoCabecalho, THIS.this_cTituloRelatorio, ;
                    THIS.this_cSubTituloRelatorio, par_cSaida, 0, THIS.this_cNomeEmpresaTopo, .T.
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarRelatorioMatriz")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Retorna identificador do relatorio (composto pelos
    * filtros) para fins de auditoria.
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave
        loc_cChave = "RELMCD|" + ;
                     IIF(EMPTY(THIS.this_dDataI), "        ", DTOS(THIS.this_dDataI)) + "|" + ;
                     IIF(EMPTY(THIS.this_dDataF), "        ", DTOS(THIS.this_dDataF)) + "|" + ;
                     ALLTRIM(THIS.this_cCdEmpresa) + "|" + ;
                     ALLTRIM(THIS.this_cCdEstoque) + "|" + ;
                     TRANSFORM(THIS.this_nOptSelecao) + "|" + ;
                     TRANSFORM(THIS.this_nOpSnt) + "|" + ;
                     ALLTRIM(THIS.this_cGruposSelecionados)
        RETURN loc_cChave
    ENDPROC

ENDDEFINE
