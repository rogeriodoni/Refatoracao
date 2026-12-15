*==============================================================================
* SIGCOPCPBO.PRG
* Business Object do relatorio "Controle de Producao" (SIGCOPCP)
*
* Herda de RelatorioBase
*==============================================================================

DEFINE CLASS SigCoPcpBO AS RelatorioBase

    *-- Propriedades de filtro (periodo)
    this_dDataInicial   = {}
    this_dDataFinal     = {}

    *-- Propriedades de filtro (material - Get_Mat / Get_DMat no legado)
    this_cMaterial       = ""
    this_cDescMaterial  = ""

    *-- Propriedades de filtro (moeda - getCmoeda / getDmoeda no legado)
    this_cMoeda          = ""
    this_cDescMoeda      = ""

    *-- Nome do cursor PRINCIPAL consumido pelo FRX (legado: Select TmpImp / Go Top
    *   antes do Report Form). csCabecalho tambem alimenta o FRX, mas sempre tem
    *   exatamente 1 linha (Append Blank incondicional) - quem representa "sem
    *   dados para os filtros informados" eh o TmpImp.
    this_cCursorDados    = "TmpImp"

    *-- Nome-base do arquivo de relatorio (SEM path, SEM extensao)
    this_cArquivoRelatorio = "SigCoPcp"

    *--------------------------------------------------------------------------
    * Init - Construtor
    * Legado (SIGCOPCP.Init): cria a conexao, carrega o material padrao
    * (SigCdPam.Ouros) e a moeda padrao ('AU '). Sem conexao, o legado
    * recusava a abertura do form (Return .f.); aqui a carga do default
    * eh tolerante a falha (TRY/CATCH) para nao travar a instanciacao do
    * BO em modo de teste/validacao de UI.
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_nResultado, loc_oErro

        DODEFAULT()

        THIS.this_cTabela            = "SigCdCot"
        THIS.this_cCampoChave        = ""
        THIS.this_cCursorDados       = "TmpImp"
        THIS.this_cArquivoRelatorio  = "SigCoPcp"

        THIS.this_dDataInicial  = DATE()
        THIS.this_dDataFinal    = DATE()
        THIS.this_cMaterial      = ""
        THIS.this_cDescMaterial = ""
        THIS.this_cMoeda         = "AU "
        THIS.this_cDescMoeda     = ""

        TRY
            loc_nResultado = SQLEXEC(gnConnHandle, "SELECT Ouros FROM SigCdPam", "cursor_4c_SigCdPam")
            IF loc_nResultado > 0
                SELECT cursor_4c_SigCdPam
                IF !EOF()
                    THIS.this_cMaterial = TratarNulo(Ouros, "C")
                ENDIF
                USE IN cursor_4c_SigCdPam
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Transcricao literal do metodo "processamento" do legado.
    * Monta o cabecalho (csCabecalho) e o cursor de detalhe (TmpImp) que o
    * SigCoPcp.frx consome. Pipeline:
    *   1) cursor_4c_CotMedia  - cotacao media da moeda no periodo (SigCdCot)
    *   2) cursor_4c_TmpDados  - movimento de producao do periodo (6 tabelas)
    *   3) cursor_4c_TmpFeres  - resultado financeiro do periodo (agregado)
    *   4) cursor_4c_Plani01/02/03 - pipeline de agregacao 100% local (VFP)
    *   5) TmpImp              - cursor final, na mesma ordem do legado
    *   6) csCabecalho         - 1 linha com os filtros usados (sempre criada)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro, loc_cSQL, loc_nResultado
        LOCAL loc_cDataIni, loc_cDataFim, loc_cEmpresa, loc_nMedia

        loc_lSucesso = .F.

        TRY
            loc_cDataIni = FormatarDataSQL(THIS.this_dDataInicial)
            loc_cDataFim = "'" + STRTRAN(FormatarDataSQL(THIS.this_dDataFinal), "'", "") + " 23:59:59'"
            loc_cEmpresa = go_4c_Sistema.cCodEmpresa

            *-- Fecha cursores de uma execucao anterior
            IF USED("csCabecalho")
                USE IN csCabecalho
            ENDIF
            IF USED("cursor_4c_CotMedia")
                USE IN cursor_4c_CotMedia
            ENDIF
            IF USED("cursor_4c_TmpDados")
                USE IN cursor_4c_TmpDados
            ENDIF
            IF USED("cursor_4c_TmpFeres")
                USE IN cursor_4c_TmpFeres
            ENDIF
            IF USED("cursor_4c_Plani01")
                USE IN cursor_4c_Plani01
            ENDIF
            IF USED("cursor_4c_Plani02")
                USE IN cursor_4c_Plani02
            ENDIF
            IF USED("cursor_4c_Plani03")
                USE IN cursor_4c_Plani03
            ENDIF
            IF USED("TmpImp")
                USE IN TmpImp
            ENDIF

            CREATE CURSOR csCabecalho (Cs_datai D, Cs_dataf D, Cs_media N(7,2), Cs_Mat C(10), Cs_Moeda C(3))

            *-- 1) Cotacao media da moeda no periodo (legado: CotMedia)
            loc_cSQL = "SELECT Cmoes, SUM(Valos) AS Total, SUM(1) AS Dias " + ;
                       "FROM SigCdCot " + ;
                       "WHERE Cmoes = " + EscaparSQL(THIS.this_cMoeda) + ;
                       " AND Datas BETWEEN " + loc_cDataIni + " AND " + loc_cDataFim + " " + ;
                       "GROUP BY Cmoes"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CotMedia")
            IF loc_nResultado < 1
                THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (CotMedia)"
            ELSE
                SELECT cursor_4c_CotMedia
                GO TOP
                loc_nMedia = IIF(RECCOUNT("cursor_4c_CotMedia") = 0, 0, ;
                                 cursor_4c_CotMedia.Total / cursor_4c_CotMedia.Dias * 0.75)

                *-- 2) Movimento de producao do periodo (legado: TmpDados)
                loc_cSQL = "SELECT p.Grupos, p.Contas, c.RClis, c.Grupos, f.Descs, b.Saldos, " + ;
                           "b.Entradas, b.Saidas, b.Freals, a.PesoSais, e.Valors, f.Limites, " + ;
                           "e.Pfalhas, f.Fmaxs, f.Moedas, f.Ganhos, f.Valors AS Valorsf " + ;
                           "FROM SigCdFcx p, SigCdFes a, SigOpCfe b, SigCdCli c, SigOpOpt e, SigIdPcp f " + ;
                           "WHERE p.Emps = " + EscaparSQL(loc_cEmpresa) + ;
                           " AND p.Datas BETWEEN " + loc_cDataIni + " AND " + loc_cDataFim + ;
                           " AND p.Codigos = a.Codigos" + ;
                           " AND a.Codigos = b.Codigos" + ;
                           " AND a.Cpros = b.Cpros" + ;
                           " AND a.TpOps = e.Cods" + ;
                           " AND e.CtrlPds = 'S'" + ;
                           " AND a.Cpros = " + EscaparSQL(THIS.this_cMaterial) + ;
                           " AND (c.TpCps = f.Tipos AND p.Grupos = f.Grupos)" + ;
                           " AND p.Contas = c.IClis" + ;
                           " ORDER BY p.Grupos, p.Contas, c.RClis, c.Grupos, f.Descs, b.Saldos, " + ;
                           "b.Entradas, b.Saidas, b.Freals, a.PesoSais, e.Valors, f.Limites, " + ;
                           "e.Pfalhas, f.Fmaxs, f.Moedas, f.Ganhos, f.Valors"

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TmpDados")
                IF loc_nResultado < 1
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (TmpDados)"
                ELSE
                    *-- 3) Resultado financeiro do periodo (legado: TmpFeres)
                    loc_cSQL = "SELECT p.Grupos, p.Contas, SUM(b.Saldos) AS Saldos, " + ;
                               "SUM(b.Entradas) AS Entradas, SUM(b.Saidas) AS Saidas, " + ;
                               "SUM(b.Freals) AS Freals " + ;
                               "FROM SigCdFcx p, SigOpCfe b " + ;
                               "WHERE p.Emps = " + EscaparSQL(loc_cEmpresa) + ;
                               " AND p.Datas BETWEEN " + loc_cDataIni + " AND " + loc_cDataFim + ;
                               " AND p.Codigos = b.Codigos" + ;
                               " AND b.Cpros = " + EscaparSQL(THIS.this_cMaterial) + ;
                               " GROUP BY p.Grupos, p.Contas"

                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TmpFeres")
                    IF loc_nResultado < 1
                        THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (TmpFeres)"
                    ELSE
                        *-- 4) Pipeline de agregacao 100% local (legado: Plani01/02/03)
                        SELECT Grupos, Contas AS Cods, RClis AS Nomes, Grupos AS Fases, Descs AS Tipos, ;
                               Limites, Fmaxs, Moedas, Ganhos, Valorsf AS Valors, ;
                               SUM(PesoSais * IIF(Valors = 0 OR Limites > 0, 1, 0)) AS TpRzs, ;
                               SUM(PesoSais * IIF(Valors > 0 AND Limites = 0, 1, 0)) AS TpRz2s, ;
                               SUM(PesoSais * IIF(Valors > 0 AND Limites = 0, 1, 0) * Valors) AS VTpRz2s, ;
                               SUM(PesoSais * IIF(Valors > 0 AND Limites = 0, 1, 0) * ;
                                   IIF(Pfalhas > 0, Pfalhas, Fmaxs) / 100) AS FTpRz2s ;
                            FROM cursor_4c_TmpDados ;
                           GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 ;
                            INTO CURSOR cursor_4c_Plani01

                        SELECT a.Grupos, a.Cods, a.Nomes, a.Fases, a.Tipos, ;
                               (b.Saldos + b.Entradas) AS Tents, b.Saidas AS TSais, ;
                               a.TpRzs, a.TpRz2s, a.VTpRz2s, b.FReals, a.Limites, a.FMaxs, ;
                               IIF(a.TpRzs + a.TpRz2s > 0, (b.FReals / (a.TpRzs + a.TpRz2s) * 100), 0000.00) AS PFalha, ;
                               a.Moedas, a.Ganhos, ;
                               (b.FReals - (a.FTpRz2s + (a.TpRzs) * a.FMaxs / 100)) * -1 AS CRedeB, a.Valors ;
                            FROM cursor_4c_Plani01 a, cursor_4c_TmpFeres b ;
                           WHERE a.Grupos + a.Cods = b.Grupos + b.Contas ;
                            INTO CURSOR cursor_4c_Plani02

                        SELECT Grupos, Cods, Nomes, Fases, Tipos, Tents, TSais, TpRz2s, ;
                               (TpRzs + TpRz2s) AS SaldoPs, PFalha, FReals, Moedas AS Moeda, ;
                               (((TpRzs - Limites) * Valors) + (VTpRz2s)) AS Valors, ;
                               ROUND(CRedeB * m.loc_nMedia * IIF(CRedeB > 0, IIF(Ganhos, 1, 0), 1), 2) AS Credito, ;
                               ROUND(CRedeB * IIF(CRedeB > 0, IIF(Ganhos, 1, 0), 1), 2) AS CredDeb ;
                            FROM cursor_4c_Plani02 ;
                            INTO CURSOR cursor_4c_Plani03

                        SELECT RIGHT(ALLTRIM(Cods), 6) AS Cods, Nomes, Fases, Tipos, Tents, TSais, ;
                               TpRz2s, SaldoPs, CredDeb AS CreDeb, PFalha, FReals, Moeda, ;
                               (Valors * IIF(Valors < 0, 0, 1) + Credito) AS Valors ;
                            FROM cursor_4c_Plani03 ;
                           ORDER BY 4, 2 ;
                            INTO CURSOR TmpImp

                        SELECT csCabecalho
                        APPEND BLANK
                        REPLACE Cs_datai WITH THIS.this_dDataInicial, ;
                                Cs_Dataf WITH THIS.this_dDataFinal, ;
                                Cs_media WITH loc_nMedia, ;
                                Cs_Mat   WITH THIS.this_cMaterial, ;
                                Cs_Moeda WITH THIS.this_cMoeda

                        SELECT TmpImp
                        GO TOP

                        IF USED("cursor_4c_Plani01")
                            USE IN cursor_4c_Plani01
                        ENDIF
                        IF USED("cursor_4c_Plani02")
                            USE IN cursor_4c_Plani02
                        ENDIF
                        IF USED("cursor_4c_Plani03")
                            USE IN cursor_4c_Plani03
                        ENDIF
                        IF USED("cursor_4c_TmpDados")
                            USE IN cursor_4c_TmpDados
                        ENDIF
                        IF USED("cursor_4c_TmpFeres")
                            USE IN cursor_4c_TmpFeres
                        ENDIF
                        IF USED("cursor_4c_CotMedia")
                            USE IN cursor_4c_CotMedia
                        ENDIF

                        IF RECCOUNT("TmpImp") = 0
                            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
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
    * ImprimirDireto - Imprime sem dialogo, direto na impressora padrao
    *   Transcricao do "PROCEDURE documento" do SIGCOPCP.SCX
    *   ("Report Form SigCoPcp To PRINTER NoConsole").
    *
    *   DIVERGENCIA REGISTRADA (nao chamar de "fiel ao legado"): esse
    *   PROCEDURE documento eh CODIGO ORFAO no legado. Medido em
    *   docs/FRAMEWORK_class_codigo_fonte.txt (frmrelatorio.btnReport.Click,
    *   linhas 16200-16255): o Click despacha Value=1 -> Visualizacao(),
    *   Value=2 -> Impressao(), Value=3 -> DocumentoExcel()/fGerPDFCreator e
    *   Value=4 -> Release. As UNICAS ocorrencias de ThisForm.Documento() no
    *   framework estao COMENTADAS (*!*), no bloco desativado do PDFCreator -
    *   ou seja, botao nenhum alcanca este metodo no sistema legado.
    *   Mantido aqui apenas como transcricao do que o SCX declara; NAO esta
    *   ligado ao botao 3 (ver GerarExcel abaixo), porque o botao 3 eh o
    *   "Arquivos Email"/envelope e liga-lo a impressao faria a impressora
    *   imprimir em silencio ao clicar no envelope.
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirDireto()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "ImprimirDireto")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Gera o arquivo do botao 3 ("Arquivos Email") sobre o
    *   cursor do relatorio, que eh o que o frmrelatorio legado faz nesse
    *   botao (DocumentoExcel -> arquivo .xls/.txt). SigPrPdf (o dialogo que
    *   pede o nome do arquivo) e fGerPDFCreator nao foram portados, entao o
    *   nome eh derivado do relatorio + data e informado ao usuario.
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = gc_4c_CaminhoReports + "SigCoPcp_" + ;
                               STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, ;
                                       "ASCII", loc_cArquivo)
                IF FILE(loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Arquivos Email")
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
    * ObterMensagemErro - Retorna a ultima mensagem de erro registrada
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Identificador do relatorio para fins de auditoria
    * (composto por periodo, material e moeda filtrados)
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave
        loc_cChave = "COPCP|" + ;
                     IIF(EMPTY(THIS.this_dDataInicial), "        ", DTOS(THIS.this_dDataInicial)) + "|" + ;
                     IIF(EMPTY(THIS.this_dDataFinal), "        ", DTOS(THIS.this_dDataFinal)) + "|" + ;
                     ALLTRIM(THIS.this_cMaterial) + "|" + ;
                     ALLTRIM(THIS.this_cMoeda)
        RETURN loc_cChave
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera os cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("TmpImp")
            USE IN TmpImp
        ENDIF
        IF USED("csCabecalho")
            USE IN csCabecalho
        ENDIF
        IF USED("cursor_4c_CotMedia")
            USE IN cursor_4c_CotMedia
        ENDIF
        IF USED("cursor_4c_TmpDados")
            USE IN cursor_4c_TmpDados
        ENDIF
        IF USED("cursor_4c_TmpFeres")
            USE IN cursor_4c_TmpFeres
        ENDIF
        IF USED("cursor_4c_Plani01")
            USE IN cursor_4c_Plani01
        ENDIF
        IF USED("cursor_4c_Plani02")
            USE IN cursor_4c_Plani02
        ENDIF
        IF USED("cursor_4c_Plani03")
            USE IN cursor_4c_Plani03
        ENDIF
        IF USED("cursor_4c_SigCdPam")
            USE IN cursor_4c_SigCdPam
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE
