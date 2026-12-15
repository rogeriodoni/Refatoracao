*==============================================================================
* SIGREMGRBO.PRG
* Business Object para o Relatorio de Movimentacao por Grupo
* Herda de RelatorioBase
*
* Tabelas consultadas (fases seguintes): SigMvHst (movimentacao), SigCdPro
*   (produtos), SigCdEmp (empresa logada), SigCdPam (parametro geral - grupo
*   padrao de acesso a fornecedor), SigCdMoe (moedas), SigCdGrp (grupos)
* Cursor final consumido pelo FRX legado (SigReMgr.frx): "Tempo"
*==============================================================================

DEFINE CLASS SIGREMGRBO AS RelatorioBase

    *-- Filtro: Grupo de Estoque (rotulo da tela) - mapeia para SigMvHst.Estos
    this_cGrupoEstoque         = ""
    this_cGrupoEstoqueDesc     = ""

    *-- Filtro: Conta de Estoque (rotulo da tela) - mapeia para SigMvHst.Grupos
    this_cContaEstoque         = ""
    this_cContaEstoqueDesc     = ""

    *-- Filtro: Empresa (SigCdEmp.Cemps / Razas)
    this_cCdEmpresa            = ""
    this_cDsEmpresa            = ""

    *-- Filtro: Moeda (SigCdMoe.Cmoes / Dmoes)
    this_cCdMoeda              = ""
    this_cDsMoeda              = ""

    *-- Filtro: Periodo de movimentacao (SigMvHst.Datas)
    this_dDtInicial            = {}
    this_dDtFinal              = {}

    *-- Filtro: Grupo de Produto (SigCdPro.Cgrus / SigCdGrp.Dgrus)
    this_cGrupoProduto         = ""
    this_cGrupoProdutoDesc     = ""

    *-- Filtro: Tipo de Valor (OptionGroup fwoption1 - 1=Custo, 2=Venda, 3=Valor Medio)
    this_nTipoValor            = 1

    *-- Filtro: Fornecedor (SigCdCli.Iclis / Rclis, validado contra o grupo de
    *   acesso padrao em SigCdPam.Grpadfors)
    this_cFornecedor           = ""
    this_cDesFornecedor        = ""

    *-- Auxiliares equivalentes ao CrSigCdEmp/CrSigCdPam do Init legado
    *   (carregados em PrepararDados, nao aqui no Init, para o BO poder ser
    *   instanciado sem conexao ativa - ver ValidarUIFidelity/gb_4c_ModoTeste)
    this_cNomeEmpresaLogada    = ""
    this_cGrupoFornecedorPadrao = ""
    this_lAuxiliaresCarregados = .F.

    *-- Textos de cabecalho do relatorio (equivalentes a lcTit1/lcTit2/lcPeri
    *   do legado - a propria Tempo carrega esses textos em cada linha)
    this_cTitulo1              = ""
    this_cTitulo2              = ""
    this_cPeriodoTexto         = ""

    *-- Cursor de dados consumido pelo FRX (equivalente ao cursor Tempo legado)
    this_cCursorDados          = "Tempo"

    *-- Configuracao do relatorio
    this_cFRXPath              = ""
    this_cTituloRel             = ""

    *--------------------------------------------------------------------------
    * Init - Define caminho do FRX e titulo do relatorio.
    *   Nao executa SQL aqui (equivalente ao Init legado que carregava
    *   CrSigCdEmp/CrSigCdPam) para permitir instanciar o BO sem conexao ativa
    *   (ValidarUIFidelity/gb_4c_ModoTeste); essas cargas ficam em
    *   PrepararDados (fase seguinte).
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            IF DODEFAULT()
                IF TYPE("gc_4c_CaminhoReports") = "U"
                    gc_4c_CaminhoReports = ""
                ENDIF
                THIS.this_cFRXPath   = gc_4c_CaminhoReports + "SigReMgr.frx"
                THIS.this_cTituloRel = "Relat" + CHR(243) + "rio de Movimenta" + ;
                                       CHR(231) + CHR(227) + "o por Grupo"
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarAuxiliares - Equivalente ao CrSigCdEmp/CrSigCdPam do Init legado
    *   (nome da empresa logada - SigCdEmp.razas onde cemps = empresa logada -
    *   e grupo padrao de acesso a fornecedor - SigCdPam.grpadfors). PUBLICO
    *   (nao PROTECTED) porque o Form precisa do grupo padrao ANTES de
    *   PrepararDados rodar: a validacao do campo Fornecedor dispara ao
    *   digitar/sair do campo, nao so ao clicar Visualizar/Imprimir.
    *   Idempotente - so consulta o banco na primeira chamada.
    *--------------------------------------------------------------------------
    FUNCTION CarregarAuxiliares()
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_oErro

        IF THIS.this_lAuxiliaresCarregados
            RETURN .T.
        ENDIF

        loc_lSucesso = .F.
        TRY
            IF USED("cursor_4c_SigremgrEmp")
                USE IN cursor_4c_SigremgrEmp
            ENDIF
            loc_cSQL = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
                EscaparSQL(PADR(ALLTRIM(go_4c_Sistema.cCodEmpresa), 3))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrEmp")

            IF loc_nResultado < 1
                MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o")
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (SigCdEmp)"
            ELSE
                SELECT cursor_4c_SigremgrEmp
                GO TOP
                THIS.this_cNomeEmpresaLogada = IIF(!EOF() AND !EMPTY(razas), ALLTRIM(razas), "")
                USE IN cursor_4c_SigremgrEmp

                IF USED("cursor_4c_SigremgrPam")
                    USE IN cursor_4c_SigremgrPam
                ENDIF
                loc_cSQL = "SELECT grpadfors FROM SigCdPam"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrPam")

                IF loc_nResultado < 1
                    MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o")
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (SigCdPam)"
                ELSE
                    SELECT cursor_4c_SigremgrPam
                    GO TOP
                    THIS.this_cGrupoFornecedorPadrao = IIF(!EOF(), ALLTRIM(grpadfors), "")
                    USE IN cursor_4c_SigremgrPam

                    THIS.this_lAuxiliaresCarregados = .T.
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "CarregarAuxiliares")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * PrepararDados - Equivalente ao PROCEDURE processamento do legado.
    *   Monta o cursor "Tempo" (mesmo nome do legado - este.this_cCursorDados -
    *   consumido diretamente pelo SigReMgr.frx) com entradas/saidas de
    *   SigMvHst por produto, no periodo informado, e recalcula saldo anterior
    *   e saldo atual por produto. Sem TRY/CATCH (regra #1 - erros de SQL sao
    *   verificados pelo retorno do SQLEXEC, nao por excecao).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION PrepararDados()
        LOCAL loc_lSucesso, loc_dDatIni, loc_dDatFin, loc_tDatIniIni, loc_tDatFinFim, loc_tDatAtuFim
        LOCAL loc_cGrEsto, loc_cGrCont, loc_cGrProd, loc_cMoed, loc_cEmpr, loc_cForn, loc_nTipVal
        LOCAL loc_cNEmp, loc_cTit1, loc_cTit2, loc_cPeri
        LOCAL loc_cEmpIni, loc_cEmpFim, loc_cGruIni, loc_cGruFim, loc_cEstIni, loc_cEstFim
        LOCAL loc_cChaveIni, loc_cChaveFim, loc_cSQL, loc_nResultado, loc_oBarra
        LOCAL loc_cEmps, loc_cGrupos, loc_cEstos, loc_cCpros, loc_cMoedaLnh
        LOCAL loc_nUnitario, loc_nSalAnt, loc_nSalAtu, loc_nCotE, loc_nCotC

        THIS.this_cMensagemErro = ""

        IF !THIS.CarregarAuxiliares()
            RETURN .F.
        ENDIF
        loc_cNEmp = THIS.this_cNomeEmpresaLogada

        *-- Filtros informados na tela
        loc_dDatIni = THIS.this_dDtInicial
        loc_dDatFin = THIS.this_dDtFinal
        loc_cGrEsto = ALLTRIM(THIS.this_cGrupoEstoque)        && SigMvHst.Estos
        loc_cGrCont = ALLTRIM(THIS.this_cContaEstoque)        && SigMvHst.Grupos
        loc_cGrProd = ALLTRIM(THIS.this_cGrupoProduto)        && SigCdPro.Cgrus
        loc_cMoed   = ALLTRIM(THIS.this_cCdMoeda)
        loc_cEmpr   = ALLTRIM(THIS.this_cCdEmpresa)
        loc_cForn   = ALLTRIM(THIS.this_cFornecedor)
        loc_nTipVal = THIS.this_nTipoValor

        *-- Periodo - equivalente aos literais {^...} do legado (Max com
        *-- 01/01/1900 quando a data nao foi informada): inicio do dia
        *-- inicial, fim do dia final e fim do dia SEGUINTE ao final (usado
        *-- so na 2a consulta de saldo, a "atual")
        loc_dDatIni = MAX(loc_dDatIni, CTOD("01/01/1900"))
        loc_dDatFin = MAX(loc_dDatFin, CTOD("01/01/1900"))
        loc_tDatIniIni = DATETIME(YEAR(loc_dDatIni), MONTH(loc_dDatIni), DAY(loc_dDatIni), 0, 0, 0)
        loc_tDatFinFim = DATETIME(YEAR(loc_dDatFin), MONTH(loc_dDatFin), DAY(loc_dDatFin), 23, 59, 59)
        loc_tDatAtuFim = DATETIME(YEAR(loc_dDatFin + 1), MONTH(loc_dDatFin + 1), DAY(loc_dDatFin + 1), 23, 59, 59)

        *-- Textos de cabecalho do relatorio (Tempo.titulo1/titulo2/periodo)
        loc_cTit1 = "Movimenta" + CHR(231) + CHR(227) + "o por Grupo"
        loc_cTit2 = IIF(EMPTY(loc_cEmpr), "", ALLTRIM(loc_cEmpr) + " - " + ALLTRIM(loc_cNEmp))
        IF EMPTY(loc_cTit2)
            loc_cTit2 = loc_cTit2 + IIF(EMPTY(loc_cMoed), "", ALLTRIM(loc_cMoed) + " - " + ALLTRIM(THIS.this_cDsMoeda))
        ELSE
            loc_cTit2 = loc_cTit2 + IIF(EMPTY(loc_cMoed), "", " - " + ALLTRIM(loc_cMoed) + " - " + ALLTRIM(THIS.this_cDsMoeda))
        ENDIF
        loc_cTit2 = loc_cTit2 + ;
            IIF(EMPTY(loc_cGrEsto), "", CHR(13) + ALLTRIM(loc_cGrEsto) + " - " + ALLTRIM(THIS.this_cGrupoEstoqueDesc)) + ;
            IIF(EMPTY(loc_cGrCont), "", CHR(13) + ALLTRIM(loc_cGrCont) + " - " + ALLTRIM(THIS.this_cContaEstoqueDesc)) + ;
            IIF(EMPTY(loc_cGrProd), "", CHR(13) + ALLTRIM(loc_cGrProd) + " - " + ALLTRIM(THIS.this_cGrupoProdutoDesc)) + ;
            CHR(13) + IIF(loc_nTipVal = 1, "Pre" + CHR(231) + "o de Custo", ;
                IIF(loc_nTipVal = 2, "Pre" + CHR(231) + "o de Venda", "Pre" + CHR(231) + "o M" + CHR(233) + "dio")) + ;
            CHR(13) + IIF(EMPTY(loc_cForn), "", ALLTRIM(loc_cForn) + " - " + ALLTRIM(THIS.this_cDesFornecedor))
        loc_cPeri = "Per" + CHR(237) + "odo : " + DTOC(loc_dDatIni) + " " + CHR(224) + " " + DTOC(loc_dDatFin)

        THIS.this_cTitulo1      = loc_cTit1
        THIS.this_cTitulo2      = loc_cTit2
        THIS.this_cPeriodoTexto = loc_cPeri

        *-- Faixa de Empresa+Conta(Grupos)+Estoque (SigMvHst.EmpGruEsts char(23)
        *-- = Emps(3)+Grupos(10)+Estos(10)) - filtro vazio abre a faixa inteira.
        *-- PADR explicito (regra #42 - chave posicional): o TextBox do filtro
        *-- nao chega com padding fixo como no legado
        loc_cEmpIni = IIF(!EMPTY(loc_cEmpr), PADR(loc_cEmpr, 3), SPACE(3))
        loc_cEmpFim = IIF(!EMPTY(loc_cEmpr), PADR(loc_cEmpr, 3), REPLICATE(CHR(254), 3))
        loc_cGruIni = IIF(!EMPTY(loc_cGrCont), PADR(loc_cGrCont, 10), SPACE(10))
        loc_cGruFim = IIF(!EMPTY(loc_cGrCont), PADR(loc_cGrCont, 10), REPLICATE(CHR(254), 10))
        loc_cEstIni = IIF(!EMPTY(loc_cGrEsto), PADR(loc_cGrEsto, 10), SPACE(10))
        loc_cEstFim = IIF(!EMPTY(loc_cGrEsto), PADR(loc_cGrEsto, 10), REPLICATE(CHR(254), 10))
        loc_cChaveIni = loc_cEmpIni + loc_cGruIni + loc_cEstIni
        loc_cChaveFim = loc_cEmpFim + loc_cGruFim + loc_cEstFim

        WAIT WINDOW "Aguarde! Selecionando as movimenta" + CHR(231) + CHR(245) + "es..." NOWAIT

        *-- Movimentacoes do periodo (SigMvHst) - equivalente ao TmpHis legado
        IF USED("cursor_4c_SigremgrHis")
            USE IN cursor_4c_SigremgrHis
        ENDIF
        loc_cSQL = "SELECT emps, grupos, estos, cpros, opers, qtds, moedmeds, moedas," + ;
            " unitmeds, datas, sqtds FROM SigMvHst" + ;
            " WHERE cpros BETWEEN " + EscaparSQL(SPACE(14)) + " AND " + EscaparSQL(REPLICATE(CHR(254), 14)) + ;
            " AND empgruests BETWEEN " + EscaparSQL(loc_cChaveIni) + " AND " + EscaparSQL(loc_cChaveFim) + ;
            " AND datas BETWEEN " + FormatarDataSQL(loc_tDatIniIni) + " AND " + FormatarDataSQL(loc_tDatFinFim)
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrHis")
        WAIT CLEAR
        IF loc_nResultado < 1
            THIS.this_cMensagemErro = "Erro ao selecionar as movimenta" + CHR(231) + CHR(245) + "es."
            RETURN .F.
        ENDIF
        SELECT cursor_4c_SigremgrHis
        INDEX ON cpros TAG cpros

        WAIT WINDOW "Aguarde! Selecionando os produtos..." NOWAIT

        *-- Produtos da faixa/grupo/fornecedor informados - equivalente ao
        *-- TmpPro legado
        IF USED("cursor_4c_SigremgrPro")
            USE IN cursor_4c_SigremgrPro
        ENDIF
        loc_cSQL = "SELECT cpros, dpros, cgrus, pcuss, pvens FROM SigCdPro" + ;
            " WHERE cpros BETWEEN " + EscaparSQL(SPACE(14)) + " AND " + EscaparSQL(REPLICATE(CHR(254), 14))
        IF !EMPTY(loc_cGrProd)
            loc_cSQL = loc_cSQL + " AND cgrus = " + EscaparSQL(loc_cGrProd)
        ENDIF
        IF !EMPTY(loc_cForn)
            loc_cSQL = loc_cSQL + " AND ifors = " + EscaparSQL(loc_cForn)
        ENDIF
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrPro")
        WAIT CLEAR
        IF loc_nResultado < 1
            THIS.this_cMensagemErro = "Erro ao selecionar os produtos."
            RETURN .F.
        ENDIF
        SELECT cursor_4c_SigremgrPro
        INDEX ON cpros TAG cpros

        WAIT WINDOW "Aguarde! Processando registros..." NOWAIT

        *-- Totaliza entrada/saida por Empresa+Conta+Estoque+GrupoProduto+
        *-- Produto (equivalente ao TempHis legado)
        IF USED("cursor_4c_SigremgrAgr")
            USE IN cursor_4c_SigremgrAgr
        ENDIF
        SELECT a.emps, a.grupos, a.estos, b.cgrus, a.cpros, ;
                MAX(b.dpros) AS dpros, SUM(IIF(a.opers = "E", a.qtds, 0)) AS entrada, ;
                SUM(IIF(a.opers = "E", 0, a.qtds)) AS saida, ;
                MAX(IIF(m.loc_nTipVal = 3, a.moedmeds, a.moedas)) AS moedas, ;
                MAX(IIF(m.loc_nTipVal = 1, b.pcuss, IIF(m.loc_nTipVal = 2, b.pvens, a.unitmeds))) AS unitario, ;
                000000000.000 AS salantes, 000000000.000 AS salatus, SPACE(40) AS nomeemp, ;
                SPACE(40) AS periodo, SPACE(132) AS titulo1, SPACE(132) AS titulo2 ;
            FROM cursor_4c_SigremgrHis a, cursor_4c_SigremgrPro b ;
            WHERE a.cpros = b.cpros ;
            GROUP BY 1, 2, 3, 4, 5 ;
            ORDER BY 1, 2, 3, 4, 5 ;
            INTO CURSOR cursor_4c_SigremgrAgr

        *-- Cursor final por Produto (um registro por cpros) - mesmo nome do
        *-- legado ("Tempo" = THIS.this_cCursorDados), consumido pelo FRX
        IF USED("Tempo")
            USE IN Tempo
        ENDIF
        SELECT cpros, MAX(emps) AS emps, MAX(grupos) AS grupos, MAX(estos) AS estos, MAX(cgrus) AS cgrus, ;
                MAX(dpros) AS dpros, SPACE(40) AS rclis, SUM(entrada) AS entrada, SUM(saida) AS saida, ;
                MAX(moedas) AS moedas, MAX(unitario) AS unitario, MAX(salantes) AS salantes, MAX(salatus) AS salatus, ;
                MAX(nomeemp) AS nomeemp, MAX(periodo) AS periodo, MAX(titulo1) AS titulo1, MAX(titulo2) AS titulo2 ;
            FROM cursor_4c_SigremgrAgr ;
            GROUP BY cpros ;
            ORDER BY 1, 2, 3, 4, 5 ;
            INTO CURSOR Tempo READWRITE

        SELECT Tempo
        INDEX ON emps + grupos + estos + cgrus + cpros TAG cods
        GO TOP

        *-- Recalcula saldo anterior/atual por produto - o sistema novo eh
        *-- SEMPRE SQL Server (gnConnHandle); o ramo "foxpro" (tabela DBF
        *-- local) do legado nao se aplica e foi omitido
        loc_oBarra = CREATEOBJECT("fwprogressbar", "Aguarde! Recalculando Saldos...", RECCOUNT("Tempo"))
        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Show()
        ENDIF

        SELECT Tempo
        SCAN
            loc_cEmps     = Tempo.emps
            loc_cGrupos   = Tempo.grupos
            loc_cEstos    = Tempo.estos
            loc_cCpros    = Tempo.cpros
            loc_cMoedaLnh = Tempo.moedas
            loc_nUnitario = Tempo.unitario
            loc_nSalAnt   = 0
            loc_nSalAtu   = 0

            IF VARTYPE(loc_oBarra) = "O"
                loc_oBarra.SubTitulo.Caption = ALLTRIM(loc_cCpros) + " : " + ALLTRIM(Tempo.dpros)
                loc_oBarra.Update(.T.)
            ENDIF

            *-- Saldo ANTERIOR - ultimo registro com Datas < inicio do periodo
            IF USED("cursor_4c_SigremgrHisAnt")
                USE IN cursor_4c_SigremgrHisAnt
            ENDIF
            loc_cSQL = "SELECT TOP 1 empgruests, cpros, cidchaves, sqtds FROM SigMvHst" + ;
                " WHERE empgruests = " + EscaparSQL(PADR(loc_cEmps, 3) + PADR(loc_cGrupos, 10) + PADR(loc_cEstos, 10)) + ;
                " AND cpros = " + EscaparSQL(loc_cCpros) + ;
                " AND datas < " + FormatarDataSQL(loc_tDatIniIni) + ;
                " ORDER BY empgruests ASC, cpros ASC, cidchaves DESC"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrHisAnt")
            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "Erro ao calcular o saldo anterior."
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                SELECT Tempo
                RETURN .F.
            ENDIF
            SELECT cursor_4c_SigremgrHisAnt
            GO TOP
            IF !EOF()
                loc_nSalAnt = sqtds
            ENDIF

            *-- Saldo ATUAL - ultimo registro com Datas < fim do dia SEGUINTE
            *-- ao final do periodo
            IF USED("cursor_4c_SigremgrHisAtu")
                USE IN cursor_4c_SigremgrHisAtu
            ENDIF
            loc_cSQL = "SELECT TOP 1 empgruests, cpros, cidchaves, sqtds FROM SigMvHst" + ;
                " WHERE empgruests = " + EscaparSQL(PADR(loc_cEmps, 3) + PADR(loc_cGrupos, 10) + PADR(loc_cEstos, 10)) + ;
                " AND cpros = " + EscaparSQL(loc_cCpros) + ;
                " AND datas < " + FormatarDataSQL(loc_tDatAtuFim) + ;
                " ORDER BY empgruests ASC, cpros ASC, cidchaves DESC"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrHisAtu")
            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "Erro ao calcular o saldo atual."
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                SELECT Tempo
                RETURN .F.
            ENDIF
            SELECT cursor_4c_SigremgrHisAtu
            GO TOP
            IF !EOF()
                loc_nSalAtu = sqtds
            ENDIF

            *-- Conversao de moeda: cotacao de hoje da moeda da linha sobre a
            *-- cotacao, na data final do periodo, da moeda escolhida no filtro
            loc_nCotE = THIS.CarregarCambio(loc_cMoedaLnh, DATE())
            loc_nCotC = THIS.CarregarCambio(loc_cMoed, loc_dDatFin)
            loc_nUnitario = ROUND(loc_nUnitario * loc_nCotE / loc_nCotC, 2)

            SELECT Tempo
            REPLACE salantes WITH loc_nSalAnt, ;
                    salatus  WITH loc_nSalAtu, ;
                    unitario WITH loc_nUnitario, ;
                    nomeemp  WITH loc_cNEmp, ;
                    periodo  WITH loc_cPeri, ;
                    titulo1  WITH loc_cTit1, ;
                    titulo2  WITH loc_cTit2
        ENDSCAN

        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Complete(.T.)
            loc_oBarra.Release()
        ENDIF

        SELECT Tempo
        GO TOP

        *-- Cursor-empty guard (Pattern #167) - sem isto, loc_lSucesso=.T. com
        *-- Tempo vazio faria o REPORT FORM renderizar preview em branco, sem
        *-- mensagem nenhuma para o usuario
        IF RECCOUNT("Tempo") = 0
            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
            loc_lSucesso = .F.
        ELSE
            loc_lSucesso = .T.
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * CarregarCambio - Retorna a cotacao da moeda na data informada.
    *   Equivalente a fBuscarCotacao(moeda, data, poDataMgr) do legado (nao
    *   portado). Usa cursores SigCdCot/SigCdMoe carregados sob demanda, no
    *   mesmo padrao do sigrem3sBO.CarregarCambio.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarCambio(par_cMoeda, par_dData)
        LOCAL loc_nCotacao, loc_cMoeda, loc_dData, loc_cSQL, loc_nResultado, loc_oErro
        loc_nCotacao = 0
        loc_cMoeda   = ALLTRIM(par_cMoeda)
        loc_dData    = IIF(EMPTY(par_dData), DATE(), par_dData)

        IF EMPTY(loc_cMoeda)
            RETURN 1
        ENDIF

        TRY
            IF !USED("cursor_4c_SigremgrMoe")
                loc_cSQL = "SELECT cmoes, cotas FROM SigCdMoe"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrMoe")
                IF loc_nResultado > 0
                    SELECT cursor_4c_SigremgrMoe
                    INDEX ON cmoes TAG cmoes
                ENDIF
            ENDIF

            IF !USED("cursor_4c_SigremgrCot")
                loc_cSQL = "SELECT cmoes, datas, valos FROM SigCdCot"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigremgrCot")
                IF loc_nResultado > 0
                    SELECT cursor_4c_SigremgrCot
                    INDEX ON cmoes + DTOS(datas) TAG cmoedata
                ENDIF
            ENDIF

            IF USED("cursor_4c_SigremgrMoe")
                SELECT cursor_4c_SigremgrMoe
                SET ORDER TO cmoes
                IF SEEK(loc_cMoeda) AND cotas <> 0
                    IF USED("cursor_4c_SigremgrCot")
                        SELECT cursor_4c_SigremgrCot
                        SET ORDER TO cmoedata DESCENDING
                        SET NEAR ON
                        SEEK loc_cMoeda + DTOS(loc_dData)
                        SET NEAR OFF
                        IF !EOF() AND ALLTRIM(cmoes) = loc_cMoeda
                            loc_nCotacao = valos
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            SET NEAR OFF
        ENDTRY

        RETURN IIF(loc_nCotacao = 0, 1, loc_nCotacao)
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela
    *--------------------------------------------------------------------------
    FUNCTION Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    IF FILE(THIS.this_cFRXPath)
                        SELECT (THIS.this_cCursorDados)
                        GO TOP
                        THIS.ReportFormIsolado(THIS.this_cFRXPath, "PREVIEW")
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado: " + THIS.this_cFRXPath
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio com dialogo de selecao de impressora
    *--------------------------------------------------------------------------
    FUNCTION Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    IF FILE(THIS.this_cFRXPath)
                        SELECT (THIS.this_cCursorDados)
                        GO TOP
                        THIS.ReportFormIsolado(THIS.this_cFRXPath, "PRINTER_PROMPT")
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado: " + THIS.this_cFRXPath
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio para arquivo ASCII (.xls)
    *--------------------------------------------------------------------------
    FUNCTION GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    IF FILE(THIS.this_cFRXPath)
                        SELECT (THIS.this_cCursorDados)
                        GO TOP
                        loc_cArquivo = SYS(5) + CURDIR() + "SigReMgr_" + ;
                            STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                        THIS.ReportFormIsolado(THIS.this_cFRXPath, "ASCII", loc_cArquivo)
                        IF FILE(loc_cArquivo)
                            MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                        ENDIF
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado: " + THIS.this_cFRXPath
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a mensagem do ultimo erro ocorrido
    *--------------------------------------------------------------------------
    FUNCTION ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDFUNC

    *--------------------------------------------------------------------------
    * Destroy - Fecha todos os cursores abertos pelo relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_aCursores, loc_nI
        loc_aCursores = "cursor_4c_SigremgrEmp,cursor_4c_SigremgrPam,cursor_4c_SigremgrHis," + ;
            "cursor_4c_SigremgrPro,cursor_4c_SigremgrAgr,Tempo,cursor_4c_SigremgrHisAnt," + ;
            "cursor_4c_SigremgrHisAtu,cursor_4c_SigremgrMoe,cursor_4c_SigremgrCot"
        FOR loc_nI = 1 TO GETWORDCOUNT(loc_aCursores, ",")
            IF USED(GETWORDNUM(loc_aCursores, loc_nI, ","))
                USE IN (GETWORDNUM(loc_aCursores, loc_nI, ","))
            ENDIF
        ENDFOR
        DODEFAULT()
    ENDPROC


    *--------------------------------------------------------------------------
    * Visualizar - Exibe relatorio em preview na tela (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        PREVIEW NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime relatorio com dialogo de impressora (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO PRINTER PROMPT NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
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
                    loc_cArquivo = SYS(5) + CURDIR() + "SIGREMGR_" + ;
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
