*==============================================================================
* SigReMLVBO.prg
*
* Business Object para o relatorio "Metas por Loja e Vendedor" (SigReMLV)
* Legado: tasks\task875\SigReMLV_form_codigo_fonte.txt
*
* Herda de RelatorioBase (frmrelatorio - NAO tem CRUD, apenas filtros + preview)
*==============================================================================

DEFINE CLASS SigReMLVBO AS RelatorioBase

    *-- Cursor final consumido pelos FRX legados (SigReMlv/SigReMl1/SigReMl2/SigReMl3)
    *   Nome EXATO do legado - REPORT FORM referencia csRelatorio.<campo> no FRX
    this_cCursorDados      = "csRelatorio"

    *-- Filtros do formulario (espelham os controles de Page/Dados)

    *-- Empresa (getEmpresa / getDesEmpresa)
    this_cEmpresa          = ""
    this_cDesEmpresa       = ""

    *-- Periodo (get_dt_inicial / get_dt_final)
    this_dDataInicial      = {}
    this_dDataFinal        = {}

    *-- Grupo (getCGru / getDGru)
    this_cGrupo            = ""
    this_cDesGrupo         = ""

    *-- Vendedor (get_vend / getDVend)
    this_cVendedor         = ""
    this_cDesVendedor      = ""

    *-- Tipo de relatorio (Option: 1=Meta Por Vendedor, 2=Estatisticas, 3=Comissao)
    this_nOpcao            = 1

    *-- Inclui Ecommerce (chkOrdem) - CheckBox.Value eh sempre NUMERICO (0/1)
    this_nIncluiEcommerce  = 0

    *-- Geracao de arquivos AlterData (CntGeraArq - visivel apenas na opcao Comissao)
    this_cPastaDestino     = ""

    *-- Usuario logado (usado nos filtros de acesso por vendedor/empresa do legado)
    this_cUsuarioLogado    = ""

    *--------------------------------------------------------------------------
    * Init - Inicializa Business Object
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cTabela       = "SIGOPMET"
        THIS.this_cCampoChave   = ""
        THIS.this_cCursorDados  = "csRelatorio"
        THIS.this_cUsuarioLogado = gc_4c_UsuarioLogado

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarCampoEmpresa - Le colunas de SigCdEmp pela chave Cemps
    *   Legado: ThisForm.poDataMgr.CursorQuery('SigCdEmp', <cursor>, 'Cemps', <valor>, <campos>)
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarCampoEmpresa(par_cCemps, par_cCampos, par_cCursorDestino)
        LOCAL loc_cSQL
        loc_cSQL = "SELECT " + par_cCampos + " FROM SigCdEmp WHERE Cemps = " + EscaparSQL(par_cCemps)
        RETURN SQLEXEC(gnConnHandle, loc_cSQL, par_cCursorDestino)
    ENDFUNC

    *--------------------------------------------------------------------------
    * FatorDsr - Fator de rateio do DSR (Descanso Semanal Remunerado) do mes
    *   Legado: fatordsr(pemp, pdata) - conta domingos + feriados do mes de
    *   pdata e devolve a razao entre dias nao uteis e dias uteis.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION FatorDsr(par_cEmpresa, par_dData)
        LOCAL loc_dIni, loc_dFim, loc_nDia, loc_nQtdDF, loc_nI, loc_nQF, loc_nQtdDU
        LOCAL loc_cSQL

        loc_dIni = CTOD("01/" + PADL(ALLTRIM(STR(MONTH(par_dData))), 2, "0") + "/" + ALLTRIM(STR(YEAR(par_dData))))
        loc_dFim = CTOD("01" + SUBSTR(DTOC(GOMONTH(par_dData, 1)), 3)) - 1

        loc_nDia = (loc_dFim - loc_dIni) + 1

        *** conta domingos do intervalo (DOW=1 com SET FIRSTDAY TO 1 = domingo)
        loc_nQtdDF = 0
        FOR loc_nI = 0 TO loc_nDia - 1
            IF DOW(loc_dIni + loc_nI) = 1
                loc_nQtdDF = loc_nQtdDF + 1
            ENDIF
        ENDFOR

        *** pega qtd de feriados do mes (feriado geral "   " ou da empresa)
        loc_cSQL = "SELECT COUNT(datas) AS qtd FROM SigCdFer WHERE datas BETWEEN " + ;
            FormatarDataSQL(loc_dIni) + " AND " + FormatarDataSQL(loc_dFim) + ;
            " AND (emps = '   ' OR emps = " + EscaparSQL(par_cEmpresa) + ")"
        IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_FatorDsrFer") < 1
            RETURN 0
        ENDIF

        loc_nQF    = loc_nQtdDF + NVL(cursor_4c_FatorDsrFer.qtd, 0)
        loc_nQtdDU = loc_nDia - loc_nQF

        IF USED("cursor_4c_FatorDsrFer")
            USE IN cursor_4c_FatorDsrFer
        ENDIF

        RETURN loc_nQF / loc_nQtdDU
    ENDFUNC

    *--------------------------------------------------------------------------
    * ExecutarRelatorio - Guard de FRX + cursor vazio, e delega para o
    * isolamento de locale/motor de relatorio herdado de RelatorioBase.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ExecutarRelatorio(par_cRelatorioBase, par_cModo)
        LOCAL loc_cCaminhoFRX, loc_lSucesso

        loc_lSucesso   = .F.
        loc_cCaminhoFRX = FULLPATH(gc_4c_CaminhoReports + par_cRelatorioBase + ".frx")

        IF !FILE(loc_cCaminhoFRX)
            THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado: " + loc_cCaminhoFRX
            RETURN .F.
        ENDIF

        IF !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
            MsgAviso("Nenhum registro encontrado com os filtros informados.", "Relat" + CHR(243) + "rio")
            RETURN .F.
        ENDIF

        SELECT (THIS.this_cCursorDados)
        GO TOP

        loc_lSucesso = THIS.ReportFormIsolado(loc_cCaminhoFRX, par_cModo)
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterNomeFRXAtivo - Escolhe entre os 4 FRX legados conforme this_nOpcao
    *   e, na opcao 1, conforme Inclui Ecommerce (chkOrdem).
    *   par_lRespeitaEcommerce = .F. replica "documento" (Imprime direto):
    *   la a opcao 1 vai sempre para SigReMlv, sem olhar o checkbox.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterNomeFRXAtivo(par_lRespeitaEcommerce)
        LOCAL loc_cFRX

        DO CASE
            CASE THIS.this_nOpcao = 1
                IF par_lRespeitaEcommerce AND THIS.this_nIncluiEcommerce <> 0
                    loc_cFRX = "SigReMl3"
                ELSE
                    loc_cFRX = "SigReMlv"
                ENDIF
            CASE THIS.this_nOpcao = 2
                loc_cFRX = "SigReMl1"
            CASE THIS.this_nOpcao = 3
                loc_cFRX = "SigReMl2"
            OTHERWISE
                loc_cFRX = ""
        ENDCASE

        RETURN loc_cFRX
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Preview do relatorio (legado: PROCEDURE visualizacao)
    *--------------------------------------------------------------------------
    FUNCTION Visualizar()
        LOCAL loc_lSucesso, loc_cFRX

        loc_lSucesso = .F.
        IF THIS.PrepararDados()
            loc_cFRX = THIS.ObterNomeFRXAtivo(.T.)
            IF !EMPTY(loc_cFRX)
                loc_lSucesso = THIS.ExecutarRelatorio(loc_cFRX, "PREVIEW")
                IF loc_lSucesso
                    THIS.RegistrarAuditoria("VISUALIZAR")
                ENDIF
            ENDIF
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Imprimir - Impressao com dialogo de impressora (legado: PROCEDURE impressao)
    *--------------------------------------------------------------------------
    FUNCTION Imprimir()
        LOCAL loc_lSucesso, loc_cFRX

        loc_lSucesso = .F.
        IF THIS.PrepararDados()
            loc_cFRX = THIS.ObterNomeFRXAtivo(.T.)
            IF !EMPTY(loc_cFRX)
                loc_lSucesso = THIS.ExecutarRelatorio(loc_cFRX, "PRINTER_PROMPT")
                IF loc_lSucesso
                    THIS.RegistrarAuditoria("IMPRIMIR")
                ENDIF
            ENDIF
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Documento - Impressao direta, sem dialogo (legado: PROCEDURE documento)
    *   Na opcao 1, o legado SEMPRE usa SigReMlv aqui (nao olha chkOrdem).
    *--------------------------------------------------------------------------
    FUNCTION Documento()
        LOCAL loc_lSucesso, loc_cFRX

        loc_lSucesso = .F.
        IF THIS.PrepararDados()
            loc_cFRX = THIS.ObterNomeFRXAtivo(.F.)
            IF !EMPTY(loc_cFRX)
                loc_lSucesso = THIS.ExecutarRelatorio(loc_cFRX, "PRINTER")
                IF loc_lSucesso
                    THIS.RegistrarAuditoria("DOCUMENTO")
                ENDIF
            ENDIF
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * PrepararDados - Transcricao de PROCEDURE processamento do legado.
    *
    * Monta o cursor csRelatorio (nome EXATO consumido pelos 4 FRX) a partir
    * dos filtros (Empresa/Periodo/Grupo/Vendedor/Opcao/Ecommerce). As 3
    * opcoes do OptionGroup geram layouts de dados DIFERENTES:
    *   1 = Meta Por Vendedor  2 = Estatisticas  3 = Mapa de Comissao
    *
    * par_lIncluiEco (opcional, default .F.): no legado vem do fluxo de
    * geracao de arquivos AlterData (CntGeraArq.btnGera), que nunca passa
    * .T. em producao (a chamada com esse parametro esta comentada no
    * legado) - mantido so para nao quebrar o contrato caso uma fase futura
    * (geracao de arquivos) precise reusar este metodo.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados(par_lIncluiEco)
        LOCAL loc_lProsseguir, loc_cSQL
        LOCAL loc_cGrupo, loc_cVendedor, loc_dDataInicial, loc_dDataFinal, loc_cEmpresa
        LOCAL loc_nOpt, loc_cOperacao, loc_nOrdem
        LOCAL loc_cCheVen, loc_cCheEmp, loc_cCheEmp2
        LOCAL loc_cCbEmp, loc_cCbTitulo, loc_cCbPeriodo, loc_cAnt
        LOCAL loc_nOldSel, loc_oErro

        IF PCOUNT() = 0 OR VARTYPE(par_lIncluiEco) <> "L"
            par_lIncluiEco = .F.
        ENDIF

        loc_lProsseguir = .T.

        TRY
            loc_cGrupo       = THIS.this_cGrupo
            loc_cVendedor    = ALLTRIM(THIS.this_cVendedor)
            loc_dDataInicial = THIS.this_dDataInicial
            loc_dDataFinal   = THIS.this_dDataFinal
            loc_cEmpresa     = THIS.this_cEmpresa
            loc_nOpt         = THIS.this_nOpcao
            loc_nOrdem       = THIS.this_nIncluiEcommerce

            *-- fecha o cursor de saida anterior (regra do buffering/TABLEREVERT)
            IF USED("csRelatorio")
                USE IN csRelatorio
            ENDIF

            *-- SigCdPam: parametros gerais (legado: crSigCdPam, carregado no Init do form)
            loc_cSQL = "SELECT dopes, grpadvens FROM SigCdPam"
            IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigCdPam") < 1
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (SigCdPam)"
                loc_lProsseguir = .F.
            ELSE
                loc_cOperacao = ALLTRIM(cursor_4c_SigCdPam.dopes)
            ENDIF

            *-- SigCdAce: empresas que o usuario logado tem acesso
            IF loc_lProsseguir
                loc_cSQL = "SELECT emps FROM SigCdAce WHERE usuarios = " + EscaparSQL(gc_4c_UsuarioLogado)
                IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TmpAce") < 1
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (TmpAce)"
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            *-- filtro de vendedor (a.vends) usado nas queries de realizado
            IF loc_lProsseguir
                IF EMPTY(loc_cVendedor)
                    loc_cCheVen = " "
                ELSE
                    loc_cCheVen = " and a.vends = " + EscaparSQL(loc_cVendedor) + " "
                ENDIF
            ENDIF

            *-- filtro de empresas (acesso do usuario OU empresa escolhida no filtro)
            IF loc_lProsseguir
                loc_cCheEmp  = ""
                loc_cCheEmp2 = ""

                IF EMPTY(loc_cEmpresa) AND USED("cursor_4c_TmpAce") AND RECCOUNT("cursor_4c_TmpAce") > 0
                    SELECT cursor_4c_TmpAce
                    GO TOP
                    SCAN
                        loc_cCheEmp  = loc_cCheEmp  + IIF(EMPTY(loc_cCheEmp),  "'" + ALLTRIM(emps) + "'", ",'" + ALLTRIM(emps) + "'")
                        loc_cCheEmp2 = loc_cCheEmp2 + IIF(EMPTY(loc_cCheEmp2), "'" + ALLTRIM(emps) + "'", ",'" + ALLTRIM(emps) + "'")
                    ENDSCAN
                    IF !EMPTY(loc_cCheEmp) AND loc_nOrdem = 1
                        loc_cCheEmp  = loc_cCheEmp  + ",'ECO'"
                        loc_cCheEmp2 = loc_cCheEmp2 + ",'ECO'"
                    ENDIF
                ELSE
                    loc_cCheEmp  = "'" + ALLTRIM(loc_cEmpresa) + "'"
                    loc_cCheEmp2 = "'" + ALLTRIM(loc_cEmpresa) + "'"
                    IF loc_nOrdem = 1
                        loc_cCheEmp  = loc_cCheEmp  + ",'ECO'"
                        loc_cCheEmp2 = loc_cCheEmp2 + ",'ECO'"
                    ENDIF
                ENDIF

                loc_cCheEmp  = IIF(EMPTY(loc_cCheEmp), " a.emps='zzz' ", " a.emps in (" + loc_cCheEmp + ") ")
                loc_cCheEmp2 = IIF(EMPTY(loc_cCheEmp2), " a.emps='zzz' ", ;
                    " case when ltrim(rtrim(substring(o.ConfigGers,239,3))) = '' then a.emps " + ;
                    " else ltrim(rtrim(substring(o.ConfigGers,239,3))) end in (" + loc_cCheEmp2 + ") ")
            ENDIF

            *-- SigCdEmp da empresa do usuario - so para compor o titulo "GERAL"/"(Grupo)"
            IF loc_lProsseguir
                loc_cSQL = "SELECT * FROM SigCdEmp WHERE Cemps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa)
                IF SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdEmp") < 1
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdEmp)"
                    loc_lProsseguir = .F.
                ELSE
                    loc_cCbEmp = ""
                    IF EOF("crSigCdEmp")
                        loc_cCbEmp = loc_cCbEmp + " GERAL"
                    ENDIF
                    IF !EMPTY(loc_cGrupo)
                        loc_cCbEmp = loc_cCbEmp + " (" + ALLTRIM(loc_cGrupo) + ")"
                    ENDIF
                ENDIF
            ENDIF

            *** Mena 14/02/2017 - seleciona meta por vendedor (com ecommerce, "Eco")
            IF loc_lProsseguir
                loc_cSQL = "SELECT a.ufs, b.codvens, c.rclis as nomeven, a.emps, a.nomeloja, a.datas, " + ;
                    "case when b.cargo = 'GERENTE' then 0 else a.valmeta end as valmeta, " + ;
                    "case when b.cargo = 'GERENTE' then 0 else a.valmetad end as valmetad, " + ;
                    "b.comis, b.subsidio, " + ;
                    "case when b.pmeta = 0 and b.cargo = 'GERENTE' then 0 else case when b.pmeta = 0 then 100 else b.pmeta end end as pmeta, " + ;
                    "(select MAX(d.comis) from sigcdven d where d.situas = 'ATIVO' and a.datas >= d.dtini and a.datas <= case when d.dtfin is null then a.datas else d.dtfin end " + ;
                    "and d.cargo = 'GERENTE' and d.emps = a.emps group by d.emps) as comisloja, " + ;
                    "(select MAX(d.codvens) from sigcdven d where d.situas = 'ATIVO' and a.datas >= d.dtini and a.datas <= case when d.dtfin is null then a.datas else d.dtfin end " + ;
                    "and d.cargo = 'GERENTE' and d.emps = a.emps group by d.emps) as codger, c.emps as emps_reg, b.dtini, b.dtfin, b.cargo " + ;
                    "FROM SIGOPMET a, sigcdven b, sigcdcli c " + ;
                    "WHERE a.emps = b.emps " + ;
                    "and a.datas >= b.dtini and a.datas <= case when b.dtfin is null then a.datas else b.dtfin end " + ;
                    "and b.cargo IN('GERENTE','VENDEDOR') " + ;
                    "and b.codvens = c.iclis " + ;
                    "and a.datas BetWeen " + FormatarDataSQL(loc_dDataInicial) + " And " + FormatarDataSQL(loc_dDataFinal) + " " + ;
                    " and " + loc_cCheEmp

                IF SQLEXEC(gnConnHandle, loc_cSQL, "csMetaEco") < 1
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csMeta)"
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            *** Mena 14/02/2017 - seleciona meta por vendedor (ativo na data, sem Eco)
            IF loc_lProsseguir
                loc_cSQL = "SELECT a.ufs, b.codvens, c.rclis as nomeven, a.emps, a.nomeloja, a.datas, " + ;
                    "case when b.cargo = 'GERENTE' then 0 else a.valmeta end as valmeta, " + ;
                    "case when b.cargo = 'GERENTE' then 0 else a.valmetad end as valmetad, " + ;
                    "b.comis, b.subsidio, " + ;
                    "case when b.pmeta = 0 and b.cargo = 'GERENTE' then 0 else case when b.pmeta = 0 then 100 else b.pmeta end end as pmeta, " + ;
                    "(select MAX(d.comis) from sigcdven d where d.situas = 'ATIVO' and a.datas >= d.dtini and a.datas <= case when d.dtfin is null then a.datas else d.dtfin end " + ;
                    "and d.cargo = 'GERENTE' and d.emps = a.emps group by d.emps) as comisloja, " + ;
                    "(select MAX(d.codvens) from sigcdven d where d.situas = 'ATIVO' and a.datas >= d.dtini and a.datas <= case when d.dtfin is null then a.datas else d.dtfin end " + ;
                    "and d.cargo = 'GERENTE' and d.emps = a.emps group by d.emps) as codger, c.emps as emps_reg, b.dtini, b.dtfin, b.cargo " + ;
                    "FROM SIGOPMET a, sigcdven b, sigcdcli c " + ;
                    "WHERE a.emps = b.emps " + ;
                    "and b.situas = 'ATIVO' and a.datas >= b.dtini and a.datas <= case when b.dtfin is null then a.datas else b.dtfin end " + ;
                    "and b.cargo IN('GERENTE','VENDEDOR') " + ;
                    "and b.codvens = c.iclis " + ;
                    "and b.codvens not in " + ;
                    "(select d.codvens from sigcdven d where d.situas<>'ATIVO' and a.datas >= d.dtini and a.datas <= case when d.dtfin is null then a.datas else d.dtfin end) " + ;
                    "and a.datas BetWeen " + FormatarDataSQL(loc_dDataInicial) + " And " + FormatarDataSQL(loc_dDataFinal) + " " + ;
                    " and " + loc_cCheEmp

                IF SQLEXEC(gnConnHandle, loc_cSQL, "csMeta") < 1
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csMeta)"
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            *-- sobrescreve a comissao do vendedor pela comissao parametrizada da empresa
            IF loc_lProsseguir
                loc_nOldSel = SELECT()
                SELECT csMeta
                GO TOP
                SCAN
                    IF csMeta.Cargo = "GERENTE"
                        LOOP
                    ENDIF

                    IF THIS.CarregarCampoEmpresa(csMeta.emps, "Cemps, PerComis", "csTmpEmp") < 1
                        THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csTmpEmp)"
                        loc_lProsseguir = .F.
                        EXIT
                    ENDIF
                    IF RECCOUNT("csTmpEmp") > 0
                        IF !EMPTY(csTmpEmp.PerComis)
                            REPLACE csMeta.Comis WITH csTmpEmp.PerComis IN csMeta
                        ENDIF
                    ENDIF
                    SELECT csMeta
                ENDSCAN
                SELECT (loc_nOldSel)
            ENDIF

            *** Mena - 30/08/2020 seleciona vendedor/empresa ativos na data - tratamento Eco
            IF loc_lProsseguir
                SELECT DISTINCT codvens, emps, dtini, IIF(ISNULL(dtfin), m.loc_dDataFinal, dtfin) AS dtfin, datas ;
                    FROM csMeta INTO CURSOR csVend READWRITE

                SELECT DISTINCT codvens, emps, dtini, IIF(ISNULL(dtfin), m.loc_dDataFinal, dtfin) AS dtfin, datas ;
                    FROM csMetaEco INTO CURSOR csVendEco READWRITE

                SELECT emps, DataS, COUNT(codvens) AS qtdVen, SUM(pMeta) AS SomaMeta ;
                    FROM csMeta WHERE cargo = "VENDEDOR" GROUP BY emps, DataS INTO CURSOR crQtdVen READWRITE

                *** Mena - 22/03/2019 - calcula diferenca de meta para vendedores experientes
                SELECT emps, DataS, valmeta, valmeta - ROUND(valmeta * pmeta / 100, 2) AS difmeta, valmetad, ;
                    valmetad - ROUND(valmetad * pmeta / 100, 2) AS difmetad, IIF(pmeta = 100, 1, 0) AS tipoven ;
                    FROM csMeta INTO CURSOR crMetar READWRITE

                SELECT emps, DataS, SUM(tipoven) AS qtdvenE, SUM(difmeta) / SUM(tipoven) AS difmeta, ;
                    SUM(difmetad) / SUM(tipoven) AS difmetad ;
                    FROM crMetar GROUP BY emps, DataS INTO CURSOR crMetar1 READWRITE

                IF EMPTY(loc_cVendedor)
                    SELECT a.*, (a.valmeta / (b.SomaMeta / 100) * a.pmeta / 100) AS valmetaV, ;
                        (a.valmetad / (b.SomaMeta / 100) * a.pmeta / 100) AS valmetadV ;
                        FROM csMeta a, crQtdVen b, crMetar1 c ;
                        WHERE a.emps = b.emps AND a.DataS = b.DataS AND a.emps = c.emps AND a.DataS = c.DataS ;
                        INTO CURSOR crMetaV READWRITE
                ELSE
                    SELECT a.*, (a.valmeta / (b.SomaMeta / 100) * a.pmeta / 100) AS valmetaV, ;
                        (a.valmetad / (b.SomaMeta / 100) * a.pmeta / 100) AS valmetadV ;
                        FROM csMeta a, crQtdVen b, crMetar1 c ;
                        WHERE a.emps = b.emps AND a.DataS = b.DataS AND a.emps = c.emps AND a.DataS = c.DataS ;
                        AND a.codvens = m.loc_cVendedor ;
                        INTO CURSOR crMetaV READWRITE
                ENDIF

                SELECT crMetaV
                DELETE FROM crMetaV WHERE valmeta = 0 AND valmetad = 0 AND valmetav = 0 AND valmetadv = 0
                GO TOP
            ENDIF

            *** Mena 14/02/2017 - seleciona realizado por vendedor (vendas + trocas)
            IF loc_lProsseguir
                loc_cSQL = "Select a.datas, case when ltrim(rtrim(substring(o.ConfigGers,239,3))) = '' then a.emps else ltrim(rtrim(substring(o.ConfigGers,239,3))) end as Emps, a.Dopes, a.Numes, " + ;
                    "(select SUM(p.valos*p.cotfpgs) from sigmvpar p where p.empdopnums = a.empdopnums " + ;
                    "and p.fpags not in('GARANTIA','CORTESIA','PAG EFETUADO','ABERTO R','CREDITO LOJA','DEV LOJA', 'CRED PREMUTA')) as totas, " + ;
                    "(select sum(b.qtds) from sigmvitn b where b.empdopnums = a.empdopnums ) as qtds, " + ;
                    "a.vends, c.rclis as NomeVen, a.empdopnums, e.razas as nomeloja, c.emps as emps_reg " + ;
                    "From SigMvCab a, " + ;
                    "SigCdCli c, SigCdOpe g, sigcdemp e, sigcdtom h, sigopcdd o " + ;
                    "Where a.datas BetWeen " + FormatarDataSQL(loc_dDataInicial) + " And " + FormatarDataSQL(loc_dDataFinal) + " And " + ;
                    IIF(EMPTY(loc_cGrupo), "", "c.Grupos = " + EscaparSQL(loc_cGrupo) + " And ") + ;
                    loc_cCheEmp2 + " and " + ;
                    "a.Vends = c.IClis And " + ;
                    "a.dopes = g.dopes and " + ;
                    "a.emps = e.cemps and " + ;
                    "g.tipoops = h.codigos and " + ;
                    "h.gergdmis = 1 and " + ;
                    "a.dopes = o.dopes And " + ;
                    "g.tipoops not in(5) " + ;
                    loc_cCheVen + ;
                    " union All " + ;
                    "(Select a.datas, case when ltrim(rtrim(substring(o.ConfigGers,239,3))) = '' then a.emps else ltrim(rtrim(substring(o.ConfigGers,239,3))) end as Emps, a.Dopes, a.Numes, " + ;
                    "(select sum(-p.valos*p.cotfpgs) from sigmvpar p where p.empdopnums = a.empdopnums " + ;
                    "and p.fpags not in('GARANTIA','CORTESIA','PAG EFETUADO','ABERTO R','CREDITO LOJA','DEV LOJA', 'CRED PREMUTA') ) as totas, " + ;
                    "(select sum(b.qtds) from sigmvitn b where b.empdopnums = a.empdopnums ) as qtds, " + ;
                    "a.vends, c.rclis as NomeVen, a.empdopnums, e.razas as nomeloja, c.emps as emps_reg " + ;
                    "From SigMvCab a, SigCdCli c, SigCdOpe g, sigcdemp e, sigopcdd o " + ;
                    "Where a.datas BetWeen " + FormatarDataSQL(loc_dDataInicial) + " And " + FormatarDataSQL(loc_dDataFinal) + " And " + ;
                    IIF(EMPTY(loc_cGrupo), "", "c.Grupos = " + EscaparSQL(loc_cGrupo) + " And ") + ;
                    loc_cCheEmp2 + " and " + ;
                    "a.Vends = c.IClis And " + ;
                    "a.dopes = g.dopes and " + ;
                    "a.emps = e.cemps and " + ;
                    "a.dopes = o.dopes And " + ;
                    "g.tipoops in(5) " + ;
                    loc_cCheVen + ") " + ;
                    "order by a.empdopnums, a.datas"

                IF SQLEXEC(gnConnHandle, loc_cSQL, "csDados1") < 1
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csDados)"
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            *** Mena - 30/08/2020 seleciona realizado pegando empresa ativa na data - trata Eco
            IF loc_lProsseguir
                IF loc_nOrdem = 1
                    SELECT DISTINCT a.*, c.emps AS empsite ;
                        FROM csDados1 a, csVendEco c ;
                        WHERE a.DataS = c.datas AND a.vends = c.codvens ;
                        INTO CURSOR csDados1 READWRITE

                    SELECT csDados1
                    GO TOP
                    SCAN
                        IF INLIST(dopes, "VENDA PICKUP STORE", "VENDA SHIP FROM STOR")
                            REPLACE emps WITH "ECO", empsite WITH "ECO" IN csDados1
                            IF SEEK(csDados1.emps, "crSigCdEmp", "Cemps")
                                REPLACE nomeloja WITH crSigCdEmp.razas IN csDados1
                            ELSE
                                REPLACE nomeloja WITH "E-COMMERCE" IN csDados1
                            ENDIF
                        ENDIF
                        SELECT csDados1
                    ENDSCAN
                ELSE
                    SELECT a.*, a.emps AS empsite FROM csDados1 a INTO CURSOR csDados1 READWRITE
                ENDIF

                *-- incluir fator do DSR por linha
                SELECT *, THIS.FatorDsr(IIF(emps <> "ECO", emps, emps_reg), DataS) * totas AS fdsr ;
                    FROM csDados1 INTO CURSOR csDados
            ENDIF

            *** Mapa de comissao (opcao 3) - precisa dos gerentes agrupados por loja
            IF loc_lProsseguir AND INLIST(loc_nOpt, 3)
                SELECT DISTINCT a.*, b.codger, b.ufs, b.comisloja ;
                    FROM csDados a, csMeta b WHERE a.DataS = b.DataS AND a.emps = b.emps AND b.codger <> "   " ;
                    INTO CURSOR crGer

                SELECT ufs, emps, nomeloja, codger AS vends, DataS, SPACE(40) AS nomeven, 000 AS qtdVen, totas, ;
                    000 AS qtds, comisloja, emps_reg, fdsr, empsite FROM crGer INTO CURSOR crGer

                SELECT MAX(ufs) AS ufs, emps, MAX(nomeloja) AS nomeloja, vends, MAX(DataS) AS DataS, ;
                    MAX(nomeven) AS nomeven, COUNT(*) AS qtdVen, SUM(totas) AS vtot, SUM(qtds) AS qtds, ;
                    MAX(comisloja) AS comisloja, MAX(emps_reg) AS emps_reg, SUM(fdsr) AS fdsr, MAX(empsite) AS empsite ;
                    FROM crGer WHERE totas <> 0 GROUP BY emps, vends INTO CURSOR crGer READWRITE

                SELECT crGer
                GO TOP
                SCAN
                    loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + EscaparSQL(crGer.vends)
                    IF SQLEXEC(gnConnHandle, loc_cSQL, "crAux") < 1
                        THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crAux)"
                        loc_lProsseguir = .F.
                        EXIT
                    ENDIF
                    REPLACE nomeven WITH crAux.rclis IN crGer
                ENDSCAN
            ENDIF

            *** Meta Por Vendedor (opcao 1) e base de csDet1 para o Mapa de Comissao (opcao 3)
            IF loc_lProsseguir AND INLIST(loc_nOpt, 1, 3)
                SELECT emps, MAX(nomeloja) AS nomeloja, vends, DataS, MAX(nomeven) AS nomeven, COUNT(*) AS qtdVen, ;
                    SUM(totas) AS vtot, SUM(qtds) AS qtds, MAX(emps_reg) AS emps_reg, SUM(fdsr) AS fdsr, MAX(empsite) AS empsite ;
                    FROM csDados WHERE totas <> 0 GROUP BY emps, vends, DataS INTO CURSOR crQtdVen

                *-- "asvalmetad" (sem espaco antes do nome) eh o alias LITERAL do legado
                *   para Nvl(a.valmetad,0.00) - typo que virou o nome real da coluna em
                *   csDet1/csRelatorio; os FRX legados consomem exatamente esse nome.
                IF loc_nOrdem = 0
                    SELECT a.ufs, NVL(a.codvens, b.vends) AS codvens, NVL(a.nomeven, b.nomeven) AS nomeven, ;
                        NVL(a.emps, b.emps) AS emps, NVL(a.nomeloja, b.nomeloja) AS nomeloja, NVL(a.DataS, b.DataS) AS DataS, ;
                        NVL(a.valmeta, 0.00) AS valmeta, NVL(a.valmetad, 0.00) AS asvalmetad, NVL(a.comis, 0.00) AS comis, ;
                        NVL(a.subsidio, 0.00) AS subsidio, NVL(a.comisloja, 0.00) AS comisloja, NVL(a.codger, SPACE(10)) AS codger, ;
                        NVL(a.valmetaV, 0.00) AS valmetaV, NVL(a.valmetadV, 0.00) AS valmetadV, NVL(b.vtot, 0.00) AS vtot, ;
                        0 AS pk, NVL(a.emps_reg, a.emps) AS emps_reg, NVL(b.fdsr, 0.00) AS fdsr, NVL(a.pmeta, 0.00) AS pmeta, empsite ;
                        FROM crMetaV a FULL JOIN crQtdVen b ON a.emps = b.emps AND a.codvens = b.vends AND b.DataS = a.DataS ;
                        INTO CURSOR csDet1
                ELSE
                    SELECT IIF(b.emps = "ECO", "RJ", a.ufs) AS ufs, NVL(a.codvens, b.vends) AS codvens, ;
                        NVL(a.nomeven, b.nomeven) AS nomeven, NVL(a.emps, b.emps) AS emps, NVL(a.nomeloja, b.nomeloja) AS nomeloja, ;
                        NVL(a.DataS, b.DataS) AS DataS, NVL(a.valmeta, 0.00) AS valmeta, NVL(a.valmetad, 0.00) AS asvalmetad, ;
                        NVL(a.comis, 0.00) AS comis, NVL(a.subsidio, 0.00) AS subsidio, NVL(a.comisloja, 0.00) AS comisloja, ;
                        NVL(a.codger, SPACE(10)) AS codger, NVL(a.valmetaV, 0.00) AS valmetaV, NVL(a.valmetadV, 0.00) AS valmetadV, ;
                        NVL(b.vtot, 0.00) AS vtot, 0 AS pk, NVL(a.emps_reg, a.emps) AS emps_reg, NVL(b.fdsr, 0.00) AS fdsr, ;
                        NVL(a.pmeta, 0.00) AS pmeta, empsite ;
                        FROM crMetaV a FULL JOIN crQtdVen b ON a.emps = b.emps AND a.codvens = b.vends AND b.DataS = a.DataS ;
                        INTO CURSOR csDet1
                ENDIF

                IF loc_nOpt = 1
                    SELECT SPACE(2) AS ufs, SPACE(10) AS codvens, nomeven, emps, SPACE(40) AS nomeloja, CTOT("") AS DataS, ;
                        00000000.00 AS valmeta, 00000000.00 AS valmetad, 000.0000 AS comis, 000.0000 AS subsidio, ;
                        000.0000 AS comisloja, SPACE(10) AS codger, SUM(valmetaV) AS valmetaV, SUM(valmetadV) AS valmetadV, ;
                        SUM(vtot) AS vtot, 1 AS pk, MAX(emps_reg) AS emps_reg, SUM(fdsr) AS fdsr, MAX(pmeta) AS pmeta, ;
                        MAX(empsite) AS empsite ;
                        FROM csDet1 GROUP BY emps, nomeven INTO CURSOR csDet2

                    SELECT SPACE(2) AS ufs, SPACE(10) AS codvens, SPACE(40) AS nomeven, emps, SPACE(40) AS nomeloja, ;
                        CTOT("") AS DataS, 00000000.00 AS valmeta, 00000000.00 AS valmetad, 000.0000 AS comis, ;
                        000.0000 AS subsidio, 000.0000 AS comisloja, SPACE(10) AS codger, SUM(valmetaV) AS valmetaV, ;
                        SUM(valmetadV) AS valmetadV, SUM(vtot) AS vtot, 3 AS pk, MAX(emps_reg) AS emps_reg, SUM(fdsr) AS fdsr, ;
                        MAX(pmeta) AS pmeta, MAX(empsite) AS empsite ;
                        FROM csDet1 GROUP BY emps INTO CURSOR csDet3

                    SELECT * FROM csDet2 ORDER BY pk, emps, nomeven INTO CURSOR csDet2

                    ** Mena 30/06/2020 prepara totais loja/vendedor
                    SELECT * FROM csDet1 ORDER BY pk, nomeven, emps INTO CURSOR csRelatorio READWRITE
                    loc_cAnt = ""
                    SELECT csDet2
                    SCAN
                        SCATTER MEMVAR
                        SELECT csRelatorio
                        IF m.emps <> loc_cAnt
                            APPEND BLANK
                        ENDIF
                        loc_cAnt = m.emps
                        APPEND BLANK
                        GATHER MEMVAR MEMO
                        SELECT csDet2
                    ENDSCAN
                    SELECT csRelatorio
                    APPEND BLANK

                    SELECT csDet3
                    SCAN
                        SCATTER MEMVAR
                        SELECT csRelatorio
                        APPEND BLANK
                        GATHER MEMVAR MEMO
                        SELECT csDet3
                    ENDSCAN
                ENDIF
            ENDIF

            *** Estatisticas (opcao 2) - atendimentos por vendedor
            IF loc_lProsseguir AND INLIST(loc_nOpt, 2)
                *** Mena - 25/09/2017 - seleciona atendimentos por vendedor no periodo
                loc_cSQL = "Select a.emps, a.datas, a.dopes, b.codvends, b.nAtends as nAtend " + ;
                    "From SigMvCab a, SigMvate b " + ;
                    "Where a.empdopnums = b.empdopnums and a.datas BetWeen " + FormatarDataSQL(loc_dDataInicial) + " And " + FormatarDataSQL(loc_dDataFinal) + " And " + ;
                    IIF(EMPTY(loc_cEmpresa), "", "a.Emps = " + EscaparSQL(loc_cEmpresa) + " And ") + ;
                    "a.Dopes = " + EscaparSQL(loc_cOperacao) + " "

                IF SQLEXEC(gnConnHandle, loc_cSQL, "csDadosA") < 1
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csDadosA)"
                    loc_lProsseguir = .F.
                ELSE
                    *** Mena - 01/12/2017 - mantem a meta mesmo sem venda
                    SELECT b.DataS, b.emps, b.nomeven, a.empdopnums, SUM(a.totas) AS vtot, SUM(a.qtds) AS qtds, ;
                        MAX(b.valmetaV) AS valmetaV, MAX(b.valmetadV) AS valmetadV, 0 AS pk, MAX(e.nAtend) AS nAtend ;
                        FROM crMetaV b LEFT JOIN csDados a ON a.emps = b.emps AND a.vends = b.codvens AND b.DataS = a.DataS ;
                        LEFT JOIN csDadosA e ON e.codvends = a.vends AND e.DataS = a.DataS ;
                        GROUP BY b.emps, b.nomeven, b.DataS, a.empdopnums INTO CURSOR csDet0

                    SELECT DataS, emps, nomeven, COUNT(empdopnums) AS qtdVen, SUM(vtot) AS vtot, SUM(qtds) AS qtds, ;
                        MAX(valmetaV) AS valmetaV, MAX(valmetadV) AS valmetadV, MAX(nAtend) AS nAtend, 0 AS pk ;
                        FROM csDet0 GROUP BY emps, nomeven, DataS INTO CURSOR csDet1

                    *** Mena - 01/12/2017 - soma atendimentos que nao estava somando
                    SELECT CTOT("") AS DataS, emps, nomeven, SUM(qtdVen) AS qtdVen, SUM(vtot) AS vtot, SUM(qtds) AS qtds, ;
                        SUM(valmetaV) AS valmetaV, SUM(valmetadV) AS valmetadV, SUM(nAtend) AS nAtend, 1 AS pk ;
                        FROM csDet1 GROUP BY emps, nomeven INTO CURSOR csDet2

                    SELECT *, ROUND(qtds / qtdVen, 2) AS qtdMedia, vtot / qtdVen AS valMedio FROM csDet1 ;
                        UNION (SELECT *, ROUND(qtds / qtdVen, 2) AS qtdMedia, vtot / qtdVen AS valMedio FROM csDet2) ;
                        ORDER BY pk, emps, nomeven INTO CURSOR crVendas READWRITE

                    SELECT * FROM crVendas INTO CURSOR csRelatorio ORDER BY pk, emps, nomeven READWRITE
                ENDIF
            ENDIF

            **** Mapa de comissao (opcao 3) ****
            IF loc_lProsseguir AND INLIST(loc_nOpt, 3)
                IF par_lIncluiEco
                    *-- vem da geracao de arquivos - ECO deve ser = empresa ativa da vendedora
                    SELECT ufs, codvens, nomeven, IIF(ISNULL(empsite), emps, empsite) AS emps, nomeloja, valmetaV, ;
                        vtot, comisloja, codger, comis, subsidio, emps_reg, fdsr, empsite ;
                        FROM csDet1 INTO CURSOR csDet1 READWRITE
                    SELECT ufs, vends, nomeven, IIF(ISNULL(empsite), emps, empsite) AS emps, nomeloja, vtot, comisloja, ;
                        emps_reg, fdsr, empsite FROM crGer INTO CURSOR crGer READWRITE
                ENDIF

                SELECT MAX(ufs) AS ufs, MAX(codvens) AS codvens, nomeven, emps, MAX(nomeloja) AS nomeloja, ;
                    SUM(valmetaV) AS valmetaV, SUM(vtot) AS vtot, MAX(comisloja) AS comisloja, MAX(codger) AS codger, ;
                    MAX(comis) AS comis, MAX(subsidio) AS subsidio, 0 AS pk, MAX(emps_reg) AS emps_reg, SUM(fdsr) AS fdsr, ;
                    MAX(empsite) AS empsite ;
                    FROM csDet1 GROUP BY emps, nomeven ;
                    UNION ;
                    (SELECT ufs, vends AS codvens, nomeven, emps, nomeloja, 000000000.00 AS valmetaV, vtot, comisloja, ;
                    vends AS codger, 0.00 AS comis, 0.00 AS subsidio, 1 AS pk, emps_reg, fdsr, empsite FROM crGer) ;
                    INTO CURSOR csDet2 READWRITE

                SELECT csDet2
                GO TOP
                SCAN
                    *** Mena - 05/02/2018 - monta codigo interno da empresa
                    IF EMPTY(csDet2.emps_reg)
                        loc_cSQL = "SELECT emps FROM SigCdCli WHERE rclis = " + EscaparSQL(ALLTRIM(csDet2.nomeven)) + ;
                            " AND grupos IN(SELECT grpadvens FROM SigCdPam) AND Inativas <> 1 "
                        IF SQLEXEC(gnConnHandle, loc_cSQL, "csVends") < 1
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csVends)"
                            loc_lProsseguir = .F.
                            EXIT
                        ENDIF
                        IF THIS.CarregarCampoEmpresa(csVends.emps, "Cemps, PerComis", "csTmpEmp") < 1
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csTmpEmp)"
                            loc_lProsseguir = .F.
                            EXIT
                        ENDIF
                        IF RECCOUNT("csTmpEmp") > 0
                            IF !EMPTY(csTmpEmp.PerComis)
                                REPLACE csDet2.Comis WITH csTmpEmp.PerComis IN csDet2
                            ENDIF
                        ENDIF
                    ENDIF
                    SELECT csDet2
                ENDSCAN

                *-- COMISSAO DO GERENTE
                IF loc_lProsseguir
                    SELECT csDet2
                    GO TOP
                    SCAN
                        IF THIS.CarregarCampoEmpresa(csDet2.emps, "Cemps, PerComGer", "csTmpEmp") < 1
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csTmpEmp)"
                            loc_lProsseguir = .F.
                            EXIT
                        ENDIF
                        IF RECCOUNT("csTmpEmp") > 0
                            IF !EMPTY(csTmpEmp.PerComGer)
                                REPLACE csDet2.comisloja WITH csTmpEmp.PerComGer IN csDet2
                            ENDIF
                        ENDIF
                        SELECT csDet2
                    ENDSCAN
                ENDIF

                *--- Comissao por faixa por vendedor
                *   SigCmEmp/TpComiss/PerComGer: colunas/tabela ausentes do schema canonico
                *   (docs\schema.sql) na data desta migracao - ver regra #14 do CLAUDE.md.
                *   Transcrito LITERALMENTE do legado; se a tabela nao existir no banco em
                *   uso, o SQLEXEC abaixo falha e o ramo "TpComiss = 2" simplesmente nao
                *   altera a comissao (fica com o valor ja carregado por SigCdEmp.PerComis).
                IF loc_lProsseguir
                    SELECT csDet2
                    GO TOP
                    SCAN
                        IF !EMPTY(csDet2.valmetaV) AND !EMPTY(csDet2.vtot)
                            IF THIS.CarregarCampoEmpresa(csDet2.emps, "Cemps, PerComis, PerComGer, TpComiss", "csTmpEmp") >= 1 ;
                                    AND RECCOUNT("csTmpEmp") > 0
                                IF NVL(csTmpEmp.TpComiss, 0) = 2
                                    loc_cSQL = "SELECT a.CodFaixas, a.FxaInis, a.FxaFims, a.PctFaixas FROM SigCmEmp a WHERE a.Emps = " + EscaparSQL(csTmpEmp.Cemps)
                                    IF SQLEXEC(gnConnHandle, loc_cSQL, "csFaixas") >= 1
                                        SELECT csFaixas
                                        GO TOP
                                        LOCATE FOR BETWEEN(ROUND((csDet2.vTot / csDet2.valmetaV) * 100, 2), csFaixas.FxaInis, csFaixas.FxaFims)
                                        IF !EOF("csFaixas")
                                            REPLACE comis WITH IIF(EMPTY(csFaixas.PctFaixas), csDet2.Comis, csFaixas.PctFaixas) IN csDet2
                                        ENDIF
                                    ENDIF
                                ENDIF
                            ENDIF
                        ENDIF
                        SELECT csDet2
                    ENDSCAN
                ENDIF

                IF loc_lProsseguir
                    *** Mena - 29/12/2017 - se aliquota de comissao = 0 usa 3% fixo, senao usa a da presenca
                    SELECT ufs, PADL(ALLTRIM(STR(VAL(SUBSTR(codvens, 2)))), 5, "0") AS codvens, nomeven, emps, nomeloja, ;
                        valmetaV, vtot, fdsr, empsite, ROUND(vtot * IIF(comis = 0, 3, comis) / 100, 2) AS vComis, ;
                        0000000000.00 AS vdsr, comisloja, codger, ROUND(vtot * subsidio / 100, 2) AS vSubsidio, "V" AS tipo, emps_reg ;
                        FROM csDet2 WHERE pk = 0 INTO CURSOR csDet3 ORDER BY emps, nomeven READWRITE

                    *** mena - 18/10/2017 - calcula dsr
                    SELECT csDet3
                    GO TOP
                    SCAN
                        REPLACE vdsr WITH IIF(vtot = 0, 0, ROUND(vComis * fdsr / vtot, 2)) IN csDet3
                    ENDSCAN

                    SELECT ufs, PADL(ALLTRIM(STR(VAL(SUBSTR(codvens, 2)))), 5, "0") AS codvens, nomeven, emps, nomeloja, ;
                        valmetaV, vtot, fdsr, empsite, ROUND(vtot * comisloja / 100, 2) AS vComis, 0000000000.00 AS vdsr, ;
                        comisloja, codger, 0000000000.00 AS vSubsidio, "G" AS tipo, emps_reg ;
                        FROM csDet2 WHERE pk = 1 INTO CURSOR csDet5 ORDER BY emps, nomeven READWRITE

                    SELECT csDet5
                    GO TOP
                    SCAN
                        REPLACE vdsr WITH IIF(vtot = 0, 0, ROUND(vComis * fdsr / vtot, 2)) IN csDet5
                    ENDSCAN

                    SELECT "  " AS ufs, MAX(codger) AS codvens, MAX(nomeloja) AS nomeven, emps, MAX(nomeloja) AS nomeloja, ;
                        SUM(valmetaV) AS valmetaV, SUM(vtot) AS vtot, SUM(fdsr) AS fdsr, MAX(empsite) AS empsite, ;
                        ROUND(SUM(vtot) * MAX(comisloja) / 100, 2) AS vComis, 0000000000.00 AS vdsr, MAX(comisloja) AS comisloja, ;
                        MAX(codger) AS codger, ROUND(SUM(vtot) * MAX(0) / 100, 2) AS vSubsidio, "L" AS tipo, MAX(emps_reg) AS emps_reg ;
                        FROM csDet3 GROUP BY emps INTO CURSOR csDet4 READWRITE

                    *** mena - 18/10/2017 - calcula dsr
                    SELECT csDet4
                    GO TOP
                    SCAN
                        *** pega qtd de feriados do mes
                        loc_cSQL = "SELECT COUNT(datas) AS qtd FROM SigCdFer WHERE datas BETWEEN " + ;
                            FormatarDataSQL(loc_dDataInicial) + " AND " + FormatarDataSQL(loc_dDataFinal) + ;
                            " AND (emps = '   ' OR emps = " + EscaparSQL(csDet4.emps) + ")"
                        IF SQLEXEC(gnConnHandle, loc_cSQL, "csAux") < 1
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csAux)"
                            loc_lProsseguir = .F.
                            EXIT
                        ENDIF
                        REPLACE vdsr WITH IIF(vtot = 0, 0, ROUND(vComis * fdsr / vtot, 2)) IN csDet4
                    ENDSCAN
                ENDIF

                IF loc_lProsseguir
                    SELECT * FROM csDet3 UNION (SELECT * FROM csDet4) UNION (SELECT * FROM csDet5) ;
                        ORDER BY emps, tipo, nomeven INTO CURSOR csRelatorio READWRITE
                ENDIF
            ENDIF

            *-- totais finais da opcao 1 quando inclui ecommerce
            IF loc_lProsseguir AND loc_nOrdem = 1 AND loc_nOpt = 1
                SELECT csRelatorio
                APPEND BLANK

                *-- csRelatorio so tem "asvalmetad" (regra acima) - sem "valmetad"
                SELECT ufs, codvens, nomeven, "ZZZ" AS emps, nomeloja, DataS, SUM(valmeta) AS valmeta, asvalmetad, ;
                    comis, subsidio, comisloja, codger, SUM(valmetaV) AS valmetaV, SUM(valmetadV) AS valmetadV, SUM(vtot) AS vtot, pk, ;
                    "ZZZ" AS emps_reg, SUM(fdsr) AS fdsr, MAX(pmeta) AS pmeta, "ZZZ" AS empsite ;
                    FROM csRelatorio WHERE EMPTY(codvens) AND !EMPTY(emps) AND pk = 1 ;
                    GROUP BY ufs, codvens, nomeven, nomeloja, DataS, asvalmetad, comis, subsidio, comisloja, codger, pk ;
                    INTO CURSOR csRelSoma READWRITE

                SELECT csRelSoma
                GO TOP
                SCAN
                    SCATTER MEMVAR
                    m.pk = 2
                    SELECT csRelatorio
                    APPEND BLANK
                    GATHER MEMVAR MEMO
                    SELECT csRelSoma
                ENDSCAN
            ENDIF

            *-- titulo/periodo do cabecalho (consumido pelos FRX)
            IF loc_lProsseguir
                DO CASE
                    CASE loc_nOpt = 1
                        loc_cCbTitulo = "Meta prevista por Vendedor"
                    CASE loc_nOpt = 2
                        loc_cCbTitulo = "Estat" + CHR(237) + "sticas"
                    CASE loc_nOpt = 3
                        loc_cCbTitulo = "Mapa de Comiss" + CHR(227) + "o"
                    OTHERWISE
                        loc_cCbTitulo = ""
                ENDCASE

                loc_cCbPeriodo = "Per" + CHR(237) + "odo : " + DTOC(loc_dDataInicial) + " " + CHR(224) + " " + DTOC(loc_dDataFinal) + " "

                IF USED("csCabecalho")
                    USE IN csCabecalho
                ENDIF
                CREATE CURSOR csCabecalho (empresa c(240), titulo c(240), periodo c(80))
                INSERT INTO csCabecalho (empresa, titulo, periodo) VALUES (loc_cCbEmp, loc_cCbTitulo, loc_cCbPeriodo)

                IF USED("csRelatorio")
                    SELECT csRelatorio
                    GO TOP
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao preparar dados")
            loc_lProsseguir = .F.
        FINALLY
            IF USED("cursor_4c_SigCdPam")
                USE IN cursor_4c_SigCdPam
            ENDIF
            IF USED("cursor_4c_TmpAce")
                USE IN cursor_4c_TmpAce
            ENDIF
        ENDTRY

        RETURN loc_lProsseguir
    ENDPROC

ENDDEFINE
