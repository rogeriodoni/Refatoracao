*==============================================================================
* SIGRELPFBO.PRG
* Business Object do formulario Formsigrelpf
* (Demonstrativo de Lucratividade por Fornecedor - legado SIGRELPF.SCX)
*
* Herda de BusinessBase (form classificado como OPERACIONAL).
*
* O QUE A TELA FAZ
* ----------------
* Recebe os filtros (periodo, empresa, moeda, grande grupo, grupo, sub-grupo e
* ordenacao), cruza os movimentos de SigMvCab/SigMvItn com SigCdPro/SigCdCli/
* SigCdOpe/SigCdTom, converte os valores para a moeda escolhida pela cotacao do
* dia do movimento e apura, POR FORNECEDOR (SigCdPro.ifors -> SigCdCli.iclis),
* o faturamento, o custo, as devolucoes e o lucro. O resultado alimenta a
* listagem (no legado: Do Form SigLstPf With Thisform).
*
* Tabelas LIDAS (nenhuma eh gravada - ver secao "BO SOMENTE-LEITURA"):
*   SigMvCab  (a) - cabecalho do movimento: emps, dopes, numes, datas, empdopnums
*   SigMvItn  (b) - itens: moedas, totas, valrats, qtds, opers, pesos, cunis,
*                   units, unit2s
*   SigCdPro  (c) - produto: ifors, custofs, moecusfs, mercs, cgrus, sgrus
*   SigCdUni  (d) - unidade (so no INNER JOIN, sem coluna selecionada)
*   SigCdCli  (f) - fornecedor: iclis, rclis
*   SigCdOpe  (g) - operacao: dopes, tipoops, opers
*   SigCdTom  (t) - tipo de operacao: codigos, gergdmis (filtro GerGdmis = 1)
*   SigCdEmp      - empresa do cabecalho: cemps, razas, tiponfs
*   SigCdCot      - cotacoes (crSigCdCot): cmoes, datas, valos
*   SigCdMoe      - moedas (crSigCdMoe): cmoes, dmoes, cotas
*   SigCdGpr      - grande grupo (lookup): codigos char(3), descs char(40)
*   SigCdGrp      - grupo de produto (lookup): cgrus char(3), dgrus char(20)
*   SigCdPsg      - sub-grupo (lookup): codigos char(6), descricaos char(20)
*
* BO SOMENTE-LEITURA - POR QUE NAO HA Inserir() / Atualizar() PROPRIOS
* --------------------------------------------------------------------
* Varredura do dump legado (tasks\task870\sigrelpf_form_codigo_fonte.txt):
* o form NAO grava em tabela nenhuma do SQL Server. Nao existe TABLEUPDATE,
* nao existe .AddCursor( e o UNICO "Insert Into" do dump (linha 890) tem por
* destino o cursor LOCAL crCabecalho, declarado no proprio dump com
* "Create Cursor crCabecalho(...)" na linha 884. O acesso remoto eh integralmente de
* LEITURA (SqlExecute com Select e CursorQuery).
*
* Portanto Inserir(), Atualizar() e ExecutarExclusao() NAO sao sobrescritos
* aqui: o comportamento padrao herdado de BusinessBase (recusar a operacao e
* reportar pelo ExibirFalha do Salvar) ja eh o correto para esta tela, e
* escrever INSERT/UPDATE inventado violaria o PILAR 2 e a regra #22 do
* CLAUDE.md (a lista de colunas vem do schema, nunca de adivinhacao).
*
* NOTAS DE MIGRACAO QUE VALEM PARA AS PROPRIEDADES DECLARADAS AQUI
* ----------------------------------------------------------------
* 1) this_dDataInicial / this_dDataFinal nascem DATE (o legado faz
*    .getDatai.Value = Date()). Quem for formatar essas datas para SQL deve
*    usar FormatarDataSQL / ConverterParaData - NUNCA TTOD(), que so aceita
*    DATETIME e dispara erro 11 em runtime com um DATE (CLAUDE.md regra #16).
* 2) this_nOrdem eh o Value do OptionGroup Opt_Ordem (ButtonCount = 4), ou
*    seja indice 1-based: 1=Fornecedor 2=Venda 3=Lucro 4=Percentual S/ Total.
*    NAO eh booleano e nao leva +1/-1 (CLAUDE.md regra #45).
* 3) Os tamanhos de cada this_c* abaixo vieram de docs\schema.sql e batem com
*    o MaxLength do TextBox correspondente no SCX legado (CLAUDE.md regra #19).
* 4) crSigCdCot e crSigCdMoe mantem o NOME LEGADO de proposito: eh o nome que
*    a rotina de conversao de moeda do projeto procura (padrao SigReAtmBO).
*    fCarregarCambio() do Framework legado NAO foi portada - a conversao vai
*    ser feita por metodo proprio deste BO sobre esses dois cursores.
*==============================================================================

DEFINE CLASS sigrelpfBO AS BusinessBase

    *==========================================================================
    * FILTROS DA TELA (um por controle do SCX legado)
    *==========================================================================

    *-- Periodo do movimento (getDatai / getDataf - SigMvCab.datas)
    *-- O legado abre os dois com Date() e o Valid de getDatai empurra getDataf
    *-- para frente quando a inicial passa da final.
    this_dDataInicial       = {}    && getDatai
    this_dDataFinal         = {}    && getDataf

    *-- Empresa (getCdEmpresa / getDsEmpresa - SigCdEmp.cemps char(3) / razas char(40))
    *-- Vazio = todas as empresas; o legado so acrescenta o filtro de empresa
    *-- na consulta quando o codigo vem preenchido.
    this_cCdEmpresa         = ""    && getCdEmpresa  - cemps char(3)
    this_cDsEmpresa         = ""    && getDsEmpresa  - razas char(40)

    *-- Moeda de apresentacao (getCmoeda / getDmoeda - SigCdMoe.cmoes char(3) /
    *-- dmoes char(15)). OBRIGATORIA: o Click de Processa recusa o
    *-- processamento com "Moeda Invalida!!!" quando o codigo esta vazio.
    this_cCMoeda            = ""    && getCmoeda - cmoes char(3)
    this_cDMoeda            = ""    && getDmoeda - dmoes char(15)

    *-- Grande Grupo (get_cd_ggrupo / get_ds_ggrupo - SigCdGpr.codigos char(3) /
    *-- descs char(40)). Vazio = todos; filtra SigCdPro.mercs.
    this_cCdGGrupo          = ""    && get_cd_ggrupo - codigos char(3)
    this_cDsGGrupo          = ""    && get_ds_ggrupo - descs char(40)

    *-- Grupo de Produto (get_grupo / get_grupo_desc - SigCdGrp.cgrus char(3) /
    *-- dgrus char(20)). Vazio = todos; filtra SigCdPro.cgrus.
    this_cCdGrupo           = ""    && get_grupo      - cgrus char(3)
    this_cDsGrupo           = ""    && get_grupo_desc - dgrus char(20)

    *-- Sub-Grupo (get_cd_sgrupo / get_ds_sgrupo - SigCdPsg.codigos char(6) /
    *-- descricaos char(20)). Vazio = todos; filtra SigCdPro.sgrus.
    this_cCdSGrupo          = ""    && get_cd_sgrupo - codigos char(6)
    this_cDsSGrupo          = ""    && get_ds_sgrupo - descricaos char(20)

    *-- Ordenacao do resultado (Opt_Ordem.Value, 1-based - ver nota 2 do cabecalho)
    *--   1 = Fornecedor          (Index On Ifors)
    *--   2 = Venda               (Index On Totas)
    *--   3 = Lucro               (Index On Lucro)
    *--   4 = Percentual S/ Total (Index On STotal)
    this_nOrdem             = 1     && Opt_Ordem

    *==========================================================================
    * ESTADO DERIVADO DO PROCESSAMENTO
    *==========================================================================

    *-- SigCdEmp.tiponfs numeric(1,0) da empresa do filtro (ou da empresa
    *-- logada quando o filtro esta vazio) - no legado: m.lnTiponf
    this_nTipoNf            = 0

    *-- m.llGrupaAno do legado: .T. quando o periodo passa de 12 meses
    *-- (Gomonth(DataInicial, 12) menor que DataFinal). Nesse caso a quebra
    *-- mensal eh agrupada por ANO e a coluna Mes sai vazia.
    this_lGrupaAno          = .F.

    *-- Nome da empresa exibido no titulo. No legado vem de _Screen.Caption;
    *-- no sistema novo o equivalente eh go_4c_Sistema.cEmpresa.
    this_cEmpresaTitulo     = ""

    *-- Linhas do cursor de cabecalho (crCabecalho do legado)
    this_cTitulo1           = ""    && cTitulo1s - "Demonstrativo de Lucratividade por Fornecedor"
    this_cTitulo2           = ""    && cTitulo2s - periodo + filtros escolhidos
    this_cEmpresaCabecalho  = ""    && cEmpresas c(50)

    *==========================================================================
    * TOTAIS GERAIS APURADOS (Sum ... To do legado, sobre cFornec)
    *==========================================================================
    this_nTotalTotas        = 0     && m.lnTotas    - faturamento
    this_nTotalUnits        = 0     && m.lnUnits    - custo
    this_nTotalFatDevs      = 0     && m.lnFatDevs  - faturamento devolvido
    this_nTotalCustDevs     = 0     && m.lnCustDevs - custo devolvido
    this_nTotalLucro        = 0     && m.lnTotalL = (Totas - Units) - (FatDevs - CustDevs)

    *==========================================================================
    * LINHA CORRENTE DO RESULTADO POR FORNECEDOR (csImpr do legado)
    *==========================================================================
    this_cIfors             = ""    && SigCdPro.ifors / SigCdCli.iclis char(10)
    this_cRclis             = ""    && SigCdCli.rclis char(50) - razao social do fornecedor
    this_nTotas             = 0     && faturamento convertido para a moeda escolhida
    this_nUnits             = 0     && custo convertido para a moeda escolhida
    this_nFatDevs           = 0     && faturamento das devolucoes (Opers = entrada)
    this_nCustDevs          = 0     && custo das devolucoes (Opers = entrada)
    this_nQtds              = 0     && SigMvItn.qtds acumulada
    this_nLucro             = 0     && (Totas - Units) - (FatDevs - CustDevs)
    this_nTickMed           = 0     && Round(Totas / Qtds, 2)
    this_nSTotal            = 0     && percentual do lucro da linha sobre o lucro total
    this_nSVenda            = 0     && percentual do lucro da linha sobre a venda liquida da linha

    *==========================================================================
    * LINHA CORRENTE DA QUEBRA MENSAL / ANUAL (csMovFor do legado)
    *==========================================================================
    this_cMes               = ""    && Padl(Alltrim(Str(Mes)),2,"0") - vazio quando this_lGrupaAno
    this_cAno               = ""    && Padl(Alltrim(Str(Ano)),4,"0")
    this_nLucroPeriodo      = 0     && lucro do mes/ano daquele fornecedor

    *-- Nome do controle legado que deve receber o foco quando ValidarDados()
    *-- recusa o processamento. O Click de Processa do legado faz SetFocus antes
    *-- do Return 0; o BO nao enxerga controle, entao publica aqui QUAL campo
    *-- errou e o form resolve o SetFocus.
    *--   "getDataf"  -> Data Final Menor Que a Inicial
    *--   "getCmoeda" -> Moeda Invalida
    this_cCampoFoco         = ""

    *-- .T. quando a apuracao terminou sem nenhuma linha. Separa "nao achou
    *-- nada" (que no legado eh Messagebox com icone de INFORMACAO, 0+64) de
    *-- falha tecnica (icone 16): sem essa distincao a tela mostraria erro
    *-- vermelho para um periodo que apenas nao tem movimento.
    this_lSemRegistros      = .F.

    *==========================================================================
    * ALIASES DOS CURSORES DE TRABALHO
    * (o nome legado de cada um fica anotado ao lado - o PILAR 3 renomeia, mas
    *  a correspondencia precisa ficar rastreavel)
    *==========================================================================
    this_cCursorDados       = "cursor_4c_Dados"         && csImpr      - resultado por fornecedor (consumido pela listagem)
    this_cCursorPeriodo     = "cursor_4c_Periodo"       && csMovFor    - quebra por mes/ano
    this_cCursorCabecalho   = "cursor_4c_Cabecalho"     && crCabecalho - titulos
    this_cCursorMovimento   = "cursor_4c_Movimento"     && TmpComp     - retorno cru do SQL Server
    this_cCursorItem        = "cursor_4c_Item"          && cItem       - itens ja convertidos de moeda
    this_cCursorFornecedor  = "cursor_4c_Fornecedor"    && cFornec     - totais por fornecedor antes dos percentuais
    this_cCursorEmpresa     = "cursor_4c_Empresa"       && crSigCdEmp  - empresa do filtro (cemps/razas/tiponfs)

    *-- Cotacao e moedas: NOME LEGADO PRESERVADO de proposito (ver nota 4 do
    *-- cabecalho) - eh o alias que a conversao de moeda procura.
    this_cCursorCotacao     = "crSigCdCot"              && SigCdCot: cmoes, datas, valos
    this_cCursorMoeda       = "crSigCdMoe"              && SigCdMoe: cmoes, cotas

    *--------------------------------------------------------------------------
    * INIT - Construtor
    *
    * SIGRELPF nao edita um registro unico: eh uma tela de consulta/apuracao
    * sobre o movimento. this_cTabela/this_cCampoChave apontam para a tabela
    * mestre da consulta (SigMvCab) e para a chave posicional que amarra
    * cabecalho e itens (empdopnums char(29) = emps char(3) + dopes char(20) +
    * Str(numes, 6)) - serve de referencia, nao de alvo de gravacao.
    *
    * ATENCAO (CLAUDE.md regra #42): essa chave eh POSICIONAL. Quem for
    * monta-la NAO pode aplicar ALLTRIM nas PARTES, so na chave inteira ja
    * montada, senao a comparacao passa a devolver ZERO linhas em silencio.
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        THIS.this_cTabela       = "SigMvCab"
        THIS.this_cCampoChave   = "empdopnums"

        *-- Filtros com os mesmos valores iniciais do Init legado
        THIS.this_dDataInicial  = DATE()
        THIS.this_dDataFinal    = DATE()
        THIS.this_cCdEmpresa    = ""
        THIS.this_cDsEmpresa    = ""
        THIS.this_cCMoeda       = ""
        THIS.this_cDMoeda       = ""
        THIS.this_cCdGGrupo     = ""
        THIS.this_cDsGGrupo     = ""
        THIS.this_cCdGrupo      = ""
        THIS.this_cDsGrupo      = ""
        THIS.this_cCdSGrupo     = ""
        THIS.this_cDsSGrupo     = ""
        THIS.this_nOrdem        = 1

        *-- Estado derivado do processamento
        THIS.this_nTipoNf           = 0
        THIS.this_lGrupaAno         = .F.
        THIS.this_cTitulo1          = ""
        THIS.this_cTitulo2          = ""
        THIS.this_cEmpresaCabecalho = ""

        *-- Nome da empresa para o titulo (equivale a _Screen.Caption do legado)
        THIS.this_cEmpresaTitulo = ""
        IF TYPE("go_4c_Sistema") = "O" AND !ISNULL(go_4c_Sistema)
            IF PEMSTATUS(go_4c_Sistema, "cEmpresa", 5)
                THIS.this_cEmpresaTitulo = ALLTRIM(NVL(go_4c_Sistema.cEmpresa, ""))
            ENDIF
        ENDIF

        *-- Totais gerais
        THIS.this_nTotalTotas    = 0
        THIS.this_nTotalUnits    = 0
        THIS.this_nTotalFatDevs  = 0
        THIS.this_nTotalCustDevs = 0
        THIS.this_nTotalLucro    = 0

        *-- Linha corrente do resultado por fornecedor
        THIS.this_cIfors     = ""
        THIS.this_cRclis     = ""
        THIS.this_nTotas     = 0
        THIS.this_nUnits     = 0
        THIS.this_nFatDevs   = 0
        THIS.this_nCustDevs  = 0
        THIS.this_nQtds      = 0
        THIS.this_nLucro     = 0
        THIS.this_nTickMed   = 0
        THIS.this_nSTotal    = 0
        THIS.this_nSVenda    = 0

        *-- Linha corrente da quebra mensal/anual
        THIS.this_cMes          = ""
        THIS.this_cAno          = ""
        THIS.this_nLucroPeriodo = 0

        DODEFAULT()

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - SIGRELPF nao tem registro unico em edicao (ver
    * cabecalho do arquivo). Devolve o codigo do fornecedor da linha corrente,
    * que eh a identidade mais proxima que esta tela tem.
    *
    * RegistrarAuditoria() da base ja aborta sozinha quando a chave vem vazia,
    * entao nao ha auditoria indevida por causa disso - e como o BO eh somente
    * leitura, nenhum dos caminhos que auditam (Inserir / Atualizar /
    * ExecutarExclusao) chega a ser executado nesta tela.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cIfors)
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDados - Reproduz as duas recusas do Click de Processa legado
    *
    * Legado (SIGRELPF.Processa.Click):
    *   If (getDatai.Value > getDataf.Value) -> 'Data Final Menor Que a Inicial!!!'
    *                                          + getDataf.SetFocus + Return 0
    *   If Empty(getCmoeda.Value)            -> 'Moeda Invalida!!!'
    *                                          + getCmoeda.SetFocus + Return 0
    *
    * O BO nao enxerga controle, entao publica em this_cCampoFoco QUAL campo
    * errou e o form resolve o SetFocus (ver nota da property).
    *
    * PUBLIC de proposito: o form chama este metodo de fora, e metodo chamado de
    * fora nunca pode ser PROTECTED em nivel nenhum da heranca (regra #51).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_dDataI, loc_dDataF

        loc_lValido = .T.
        THIS.this_cMensagemErro = ""
        THIS.this_cCampoFoco    = ""

        *-- ConverterParaData e nao TTOD: o TextBox nasce DATE (.Value = {}) e a
        *-- coluna datetime do SQL Server chega DATETIME - TTOD com DATE dispara
        *-- o erro 11 em runtime (regra #16).
        loc_dDataI = ConverterParaData(THIS.this_dDataInicial)
        loc_dDataF = ConverterParaData(THIS.this_dDataFinal)

        DO CASE
            CASE loc_dDataI > loc_dDataF
                THIS.this_cMensagemErro = "Data Final Menor Que a Inicial!!!"
                THIS.this_cCampoFoco    = "getDataf"
                loc_lValido = .F.

            CASE EMPTY(THIS.this_cCMoeda)
                THIS.this_cMensagemErro = "Moeda Inv" + CHR(225) + "lida!!!"
                THIS.this_cCampoFoco    = "getCmoeda"
                loc_lValido = .F.
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarCursoresCambio - Monta crSigCdCot e crSigCdMoe
    *
    * Legado (SIGRELPF.Init):
    *   poDataMgr.CursorQuery('SigCdCot', 'crSigCdCot', .f., .f., 'CMoes, Datas, Valos')
    *   Select crSigCdCot / Index On CMoes + Dtos(Datas) Tag CMoeData
    *   Set Order To CMoeData Descending
    *   poDataMgr.CursorQuery('SigCdMoe', 'crSigCdMoe', .f., .f., 'CMoes, Cotas')
    *   Select crSigCdMoe / Index On CMoes Tag CMoes
    *
    * Os dois aliases mantem o NOME LEGADO de proposito (ver nota 4 do cabecalho
    * do arquivo): eh o par que CarregarCambio() procura, igual ao SigReAtmBO.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarCursoresCambio()
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_oErro

        loc_lSucesso = .F.

        TRY
            *-- Guard de BUFFERING antes do USE IN (regra #52): TABLEREVERT em
            *-- cursor sem buffering dispara o erro 1586; USE IN fecha o alias
            *-- mesmo com buffer sujo, entao o revert so entra quando precisa.
            IF USED(THIS.this_cCursorCotacao)
                IF CURSORGETPROP("Buffering", THIS.this_cCursorCotacao) > 1
                    TABLEREVERT(.T., THIS.this_cCursorCotacao)
                ENDIF
                USE IN (THIS.this_cCursorCotacao)
            ENDIF

            loc_cSQL = "SELECT CMoes, Datas, Valos FROM SigCdCot"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorCotacao)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "Erro ao carregar cota" + CHR(231) + CHR(245) + ;
                    "es (SigCdCot)." + CHR(13) + CapturarErroSQL()
            ELSE
                SELECT (THIS.this_cCursorCotacao)
                INDEX ON CMoes + DTOS(Datas) TAG CMoeData
                SET ORDER TO CMoeData DESCENDING

                IF USED(THIS.this_cCursorMoeda)
                    IF CURSORGETPROP("Buffering", THIS.this_cCursorMoeda) > 1
                        TABLEREVERT(.T., THIS.this_cCursorMoeda)
                    ENDIF
                    USE IN (THIS.this_cCursorMoeda)
                ENDIF

                loc_cSQL = "SELECT CMoes, Cotas FROM SigCdMoe"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorMoeda)

                IF loc_nResultado < 0
                    THIS.this_cMensagemErro = "Erro ao carregar moedas (SigCdMoe)." + ;
                        CHR(13) + CapturarErroSQL()
                ELSE
                    SELECT (THIS.this_cCursorMoeda)
                    INDEX ON CMoes TAG CMoes
                    loc_lSucesso = .T.
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure
            MsgErro(THIS.this_cMensagemErro, "Erro em CarregarCursoresCambio")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarCambio - Cotacao da moeda na data informada
    *
    * Porte local de fCarregarCambio() do Framework legado, que NAO foi portada
    * para projeto\app\utils. Trabalha sobre crSigCdCot + crSigCdMoe montados em
    * CarregarCursoresCambio(). Mesmo contrato do legado: moeda sem cotacao (ou
    * nao cadastrada, ou vazia) devolve 1, que eh o neutro da divisao - por isso
    * o divisor de ConverterItens() nunca eh zero.
    *
    * PROTECTED: so o proprio BO usa (ConverterItens). Nenhum form chama.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarCambio(par_cMoeda, par_xData)
        LOCAL loc_nCotacao, loc_cMoeda, loc_dData, loc_oErro

        loc_nCotacao = 0
        loc_cMoeda   = ALLTRIM(NVL(par_cMoeda, ""))
        loc_dData    = ConverterParaData(par_xData)

        IF EMPTY(loc_dData)
            loc_dData = DATE()
        ENDIF

        IF !EMPTY(loc_cMoeda)
            TRY
                IF USED(THIS.this_cCursorMoeda)
                    SELECT (THIS.this_cCursorMoeda)
                    SET ORDER TO CMoes
                    *-- SigCdMoe.Cotas eh `bit`: chega ora LOGICO ora NUMERICO
                    *-- conforme o driver, entao a leitura passa por
                    *-- ConverterParaLogico (regra #13). Comparar bit com 0
                    *-- direto estoura "Operator/operand type mismatch".
                    IF SEEK(loc_cMoeda) AND ConverterParaLogico(crSigCdMoe.Cotas)
                        IF USED(THIS.this_cCursorCotacao)
                            SELECT (THIS.this_cCursorCotacao)
                            SET ORDER TO CMoeData DESCENDING
                            SET NEAR ON
                            SEEK loc_cMoeda + DTOS(loc_dData)
                            SET NEAR OFF
                            IF !EOF() AND ALLTRIM(NVL(crSigCdCot.CMoes, "")) == loc_cMoeda
                                loc_nCotacao = NVL(crSigCdCot.Valos, 0)
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                SET NEAR OFF
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Moeda: " + loc_cMoeda + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro em CarregarCambio")
            ENDTRY
        ENDIF

        RETURN IIF(loc_nCotacao = 0, 1, loc_nCotacao)
    ENDFUNC

    *--------------------------------------------------------------------------
    * CarregarEmpresa - Le a empresa do filtro e guarda o TipoNfs dela
    *
    * Legado:
    *   lcCpo = 'Cemps, Razas, TipoNfs'
    *   poDataMgr.CursorQuery('SigCdEmp','crSigCdEmp','Cemps',
    *                         Iif(Empty(lcCdemp), _Empr, lcCdemp), lcCpo)
    *   m.lnTiponf = crSigCdEmp.TipoNfs
    *
    * _Empr do legado = go_4c_Sistema.cCodEmpresa no sistema novo (NUNCA _EMPR).
    * Colunas canonicas de SigCdEmp: Cemps char(3) / Razas char(40) / TipoNfs
    * numeric(1,0) - NUNCA Emps/NComps, que nao existem nessa tabela.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarEmpresa(par_cCodEmpresa)
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_cCodigo, loc_oErro

        loc_lSucesso      = .F.
        THIS.this_nTipoNf = 0

        loc_cCodigo = ALLTRIM(NVL(par_cCodEmpresa, ""))
        IF EMPTY(loc_cCodigo)
            IF TYPE("go_4c_Sistema") = "O" AND !ISNULL(go_4c_Sistema)
                IF PEMSTATUS(go_4c_Sistema, "cCodEmpresa", 5)
                    loc_cCodigo = ALLTRIM(NVL(go_4c_Sistema.cCodEmpresa, ""))
                ENDIF
            ENDIF
        ENDIF

        TRY
            IF USED(THIS.this_cCursorEmpresa)
                IF CURSORGETPROP("Buffering", THIS.this_cCursorEmpresa) > 1
                    TABLEREVERT(.T., THIS.this_cCursorEmpresa)
                ENDIF
                USE IN (THIS.this_cCursorEmpresa)
            ENDIF

            loc_cSQL = "SELECT Cemps, Razas, TipoNfs" + ;
                       "  FROM SigCdEmp" + ;
                       " WHERE Cemps = " + EscaparSQL(loc_cCodigo)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorEmpresa)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "Erro ao ler a empresa " + loc_cCodigo + ;
                    " (SigCdEmp)." + CHR(13) + CapturarErroSQL()
            ELSE
                *-- Guarda de RECCOUNT que o legado nao tem: la o
                *-- crSigCdEmp.TipoNfs era lido mesmo com o cursor vazio.
                IF RECCOUNT(THIS.this_cCursorEmpresa) > 0
                    SELECT (THIS.this_cCursorEmpresa)
                    GO TOP
                    THIS.this_nTipoNf = NVL(TipoNfs, 0)
                ENDIF
                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure
            MsgErro(THIS.this_cMensagemErro, "Erro em CarregarEmpresa")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * MontarCabecalho - Reproduz o cursor crCabecalho do legado
    *
    * Legado:
    *   Create Cursor crCabecalho(cTitulo1s m, cTitulo2s m, cEmpresas c(50))
    *   lcEmpresas = m.lcEmpresa            && _Screen.Caption
    *   lcTitulo1s = 'Demonstrativo de Lucratividade por Fornecedor'
    *   lcTitulo2s = 'De ' + Dtoc(ldDatai) + ' a ' + Dtoc(ldDataf) + ...
    *   Insert Into crCabecalho(...) Values (...)
    *
    * Este eh o UNICO "Insert Into" do dump legado, e tem por destino o cursor
    * LOCAL declarado na linha de cima - eh por isso que este BO eh somente
    * leitura (ver secao "BO SOMENTE-LEITURA" no cabecalho do arquivo).
    *
    * O texto do titulo eh transcrito literalmente, inclusive a ordem dos
    * trechos e os separadores " - ".
    *--------------------------------------------------------------------------
    PROCEDURE MontarCabecalho()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_dDataI, loc_dDataF, loc_cTitulo1, loc_cTitulo2, loc_cEmpresa

        loc_lSucesso = .F.

        TRY
            loc_dDataI = ConverterParaData(THIS.this_dDataInicial)
            loc_dDataF = ConverterParaData(THIS.this_dDataFinal)

            loc_cEmpresa = THIS.this_cEmpresaTitulo
            loc_cTitulo1 = "Demonstrativo de Lucratividade por Fornecedor"

            loc_cTitulo2 = "De " + DTOC(loc_dDataI) + " a " + DTOC(loc_dDataF) + ;
                IIF(EMPTY(THIS.this_cCdEmpresa), "", ;
                    " - Empresa " + ALLTRIM(THIS.this_cCdEmpresa) + " - " + ;
                    ALLTRIM(THIS.this_cDsEmpresa)) + ;
                " - Moeda " + ALLTRIM(THIS.this_cCMoeda) + " - " + ;
                ALLTRIM(THIS.this_cDMoeda) + ;
                IIF(!EMPTY(THIS.this_cCdGGrupo), ;
                    " - Grande Grupo " + ALLTRIM(THIS.this_cCdGGrupo) + " - " + ;
                    ALLTRIM(THIS.this_cDsGGrupo), "") + ;
                IIF(!EMPTY(THIS.this_cCdGrupo), ;
                    " - Grupo " + ALLTRIM(THIS.this_cCdGrupo) + " - " + ;
                    ALLTRIM(THIS.this_cDsGrupo), "") + ;
                IIF(!EMPTY(THIS.this_cCdSGrupo), ;
                    " - Sub-Grupo " + ALLTRIM(THIS.this_cCdSGrupo) + " - " + ;
                    ALLTRIM(THIS.this_cDsSGrupo), "")

            THIS.this_cTitulo1          = loc_cTitulo1
            THIS.this_cTitulo2          = loc_cTitulo2
            THIS.this_cEmpresaCabecalho = loc_cEmpresa

            IF USED(THIS.this_cCursorCabecalho)
                IF CURSORGETPROP("Buffering", THIS.this_cCursorCabecalho) > 1
                    TABLEREVERT(.T., THIS.this_cCursorCabecalho)
                ENDIF
                USE IN (THIS.this_cCursorCabecalho)
            ENDIF

            CREATE CURSOR (THIS.this_cCursorCabecalho) ( ;
                cTitulo1s M, ;
                cTitulo2s M, ;
                cEmpresas C(50))

            INSERT INTO (THIS.this_cCursorCabecalho) ;
                (cTitulo1s, cTitulo2s, cEmpresas) ;
                VALUES (loc_cTitulo1, loc_cTitulo2, LEFT(loc_cEmpresa, 50))

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure
            MsgErro(THIS.this_cMensagemErro, "Erro em MontarCabecalho")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * MontarSQLMovimento - Devolve a consulta do movimento ja com os filtros
    *
    * TRANSCRICAO LITERAL da lcQuery do Processamento legado (a versao em vigor,
    * de 22/06/2016, que tirou o vinculo de SigCdLin e fixou TpCustos = '1'):
    *
    *   Select c.Ifors, a.Emps, a.Dopes, a.Numes, g.TipoOps, b.Moedas,
    *     Case When g.Opers = 3 Then (Units+Unit2s)*Qtds Else (b.Totas + b.ValRats) end as Totas,
    *     a.Datas, c.MoeCusfs, '1' as TpCustos, b.Qtds, b.Opers,
    *     c.Custofs, b.Pesos, isnull(f.rClis,'') as rClis, c.Mercs, c.Cgrus, c.Sgrus
    *   From SigMvCab a
    *   Inner Join SigMvItn b on a.EmpDopNums = b.EmpDopNums
    *   Inner Join SigCdPro c on b.Cpros = c.Cpros
    *   Inner Join SigCdUni d on b.Cunis = d.Cunis
    *   Left  Join SigCdCli f on c.Ifors = f.Iclis
    *   Inner join SigCdOpe g on a.Dopes = g.Dopes
    *   Inner join SigCdTom t on g.TipoOps = t.Codigos
    *   Where t.GerGdmis = 1 And a.Datas BetWeen ?pDtI And ?pDtF
    *     [+ Mercs / Cgrus / Sgrus / Emps conforme preenchidos]
    *   Order By c.Ifors, a.Emps, a.Dopes, a.Numes
    *
    * Notas de transcricao:
    *  - Units / Unit2s / Qtds ficam SEM qualificador igual ao legado; conferido
    *    no schema que as tres so existem em SigMvItn (b), entao nao ha
    *    ambiguidade para o SQL Server resolver.
    *  - SigMvCab usa `emps` SEM o C: a coluna de empresa nao segue o prefixo da
    *    tabela (regra #48) e so SigCdEmp eh que tem `Cemps`.
    *  - os parametros ?pDtI / ?pDtF do legado (fDtoSQL, funcao global que nao
    *    foi portada) viram literais via FormatarDataSQL; o limite final carrega
    *    o 23:59:59 do legado, senao o ultimo dia do periodo entraria so ate a
    *    meia-noite e o movimento do dia ficaria de fora.
    *  - os filtros usam EscaparSQL (que JA devolve COM aspas) no lugar da
    *    concatenacao crua de aspas do legado.
    *--------------------------------------------------------------------------
    PROCEDURE MontarSQLMovimento()
        LOCAL loc_cSQL, loc_dDataI, loc_dDataF, loc_tDataF
        LOCAL loc_cGGrupo, loc_cGrupo, loc_cSGrupo, loc_cCdEmp

        loc_dDataI = ConverterParaData(THIS.this_dDataInicial)
        loc_dDataF = ConverterParaData(THIS.this_dDataFinal)
        loc_tDataF = DATETIME(YEAR(loc_dDataF), MONTH(loc_dDataF), DAY(loc_dDataF), 23, 59, 59)

        loc_cGGrupo = ALLTRIM(THIS.this_cCdGGrupo)
        loc_cGrupo  = ALLTRIM(THIS.this_cCdGrupo)
        loc_cSGrupo = ALLTRIM(THIS.this_cCdSGrupo)
        loc_cCdEmp  = ALLTRIM(THIS.this_cCdEmpresa)

        loc_cSQL = "SELECT c.Ifors, a.Emps, a.Dopes, a.Numes, g.TipoOps, b.Moedas," + ;
                   "       CASE WHEN g.Opers = 3 THEN (Units+Unit2s)*Qtds" + ;
                   "            ELSE (b.Totas + b.ValRats) END AS Totas," + ;
                   "       a.Datas, c.MoeCusfs, '1' AS TpCustos, b.Qtds, b.Opers," + ;
                   "       c.Custofs, b.Pesos, ISNULL(f.rClis,'') AS rClis," + ;
                   "       c.Mercs, c.Cgrus, c.Sgrus" + ;
                   "  FROM SigMvCab a" + ;
                   " INNER JOIN SigMvItn b ON a.EmpDopNums = b.EmpDopNums" + ;
                   " INNER JOIN SigCdPro c ON b.Cpros = c.Cpros" + ;
                   " INNER JOIN SigCdUni d ON b.Cunis = d.Cunis" + ;
                   "  LEFT JOIN SigCdCli f ON c.Ifors = f.Iclis" + ;
                   " INNER JOIN SigCdOpe g ON a.Dopes = g.Dopes" + ;
                   " INNER JOIN SigCdTom t ON g.TipoOps = t.Codigos" + ;
                   " WHERE t.GerGdmis = 1" + ;
                   "   AND a.Datas BETWEEN " + FormatarDataSQL(loc_dDataI) + ;
                   "                   AND " + FormatarDataSQL(loc_tDataF)

        IF !EMPTY(loc_cGGrupo)
            loc_cSQL = loc_cSQL + "   AND c.Mercs = " + EscaparSQL(loc_cGGrupo)
        ENDIF

        IF !EMPTY(loc_cGrupo)
            loc_cSQL = loc_cSQL + "   AND c.Cgrus = " + EscaparSQL(loc_cGrupo)
        ENDIF

        IF !EMPTY(loc_cSGrupo)
            loc_cSQL = loc_cSQL + "   AND c.Sgrus = " + EscaparSQL(loc_cSGrupo)
        ENDIF

        IF !EMPTY(loc_cCdEmp)
            loc_cSQL = loc_cSQL + "   AND a.Emps = " + EscaparSQL(loc_cCdEmp)
        ENDIF

        loc_cSQL = loc_cSQL + " ORDER BY c.Ifors, a.Emps, a.Dopes, a.Numes"

        RETURN loc_cSQL
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarMovimento - Executa a consulta do movimento (TmpComp do legado)
    *
    * Legado:
    *   If (poDataMgr.SqlExecute(lcQuery, 'TmpComp') < 1)
    *       =Messagebox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conexao (TmpComp)')
    *       cntAguarde.Visible = .F.
    *       Return 0
    *   Endif
    *
    * A exibicao fica a cargo do chamador (Processar publica a mensagem em
    * this_cMensagemErro e o form decide o dialogo).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarMovimento()
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF USED(THIS.this_cCursorMovimento)
                IF CURSORGETPROP("Buffering", THIS.this_cCursorMovimento) > 1
                    TABLEREVERT(.T., THIS.this_cCursorMovimento)
                ENDIF
                USE IN (THIS.this_cCursorMovimento)
            ENDIF

            loc_cSQL = THIS.MontarSQLMovimento()
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorMovimento)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!" + CHR(13) + ;
                    CapturarErroSQL()
            ELSE
                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure
            MsgErro(THIS.this_cMensagemErro, "Erro em CarregarMovimento")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConverterItens - Converte cada item para a moeda escolhida (cItem legado)
    *
    * Legado:
    *   pMoe = m.lcCmoeda
    *   Select Ifors, Emps, Dopes, Numes, Nvl(rclis,Space(40)) As rclis, DataS, Qtds,
    *     Val(Str(Iif(Opers = [S],(Totas * fCarregarCambio(Moedas, DataS) / fCarregarCambio(pMoe, DataS)),0), 16, 2)) As Totas,
    *     Val(Str(Iif(Opers = [S],Iif(TpCustos = '1', (Qtds * CustoFs), (Pesos * CustoFs)) * fCarregarCambio(MoeCusfs, DataS) / fCarregarCambio(pMoe,DataS),0),16,2)) As Units,
    *     Val(Str(Iif(Opers = [E],(Totas * fCarregarCambio(Moedas, DataS) / fCarregarCambio(pMoe, DataS)),0), 16, 2)) As FatDevs,
    *     Val(Str(Iif(Opers = [E],Iif(TpCustos = '1', (Qtds * CustoFs), (Pesos * CustoFs)) * fCarregarCambio(MoeCusfs, DataS) / fCarregarCambio(pMoe,DataS),0),16,2)) As CustDevs
    *     From TmpComp Order By 1, 2, 3, 4 Into Cursor cItem
    *
    * AS CONTAS SAO TRANSCRITAS LINHA A LINHA - sinal, ordem dos operadores,
    * divisores e o VAL(STR(x,16,2)) de arredondamento (regra #17).
    *
    * O QUE MUDA e POR QUE: o legado chamava fCarregarCambio() DENTRO do SELECT;
    * como essa funcao global nao foi portada e virou METODO deste BO, a
    * conversao passa a rodar num SCAN, que eh o padrao do projeto para
    * THIS.CarregarCambio (ver SigReAtmBO). O "Order By 1,2,3,4" do legado
    * continua valendo sem ordenacao extra: cursor_4c_Movimento ja vem
    * "ORDER BY c.Ifors, a.Emps, a.Dopes, a.Numes" do SQL Server e o SCAN
    * insere na mesma ordem.
    *
    * O re-SELECT no fim do laco eh deliberado: MEDIDO no VFP9 que
    * "INSERT INTO <outro alias>" TROCA a work area corrente (ALIAS() passa a
    * ser o destino), entao a area de leitura eh reposta a cada volta.
    *--------------------------------------------------------------------------
    PROCEDURE ConverterItens(par_cMoedaDestino)
        LOCAL loc_lSucesso, loc_oErro, loc_cMoeDest
        LOCAL loc_nCambioDest, loc_nCambioMoe, loc_nCambioCus, loc_nCusto
        LOCAL loc_cIfors, loc_cEmps, loc_cDopes, loc_nNumes, loc_cRclis, loc_tDatas
        LOCAL loc_nQtds, loc_cOpers, loc_cMoedas, loc_cMoeCusfs
        LOCAL loc_cTpCustos, loc_nCustofs, loc_nPesos, loc_nTotasOrig
        LOCAL loc_nTotas, loc_nUnits, loc_nFatDevs, loc_nCustDevs

        loc_lSucesso = .F.
        loc_cMoeDest = PADR(NVL(par_cMoedaDestino, ""), 3)

        TRY
            IF USED(THIS.this_cCursorItem)
                IF CURSORGETPROP("Buffering", THIS.this_cCursorItem) > 1
                    TABLEREVERT(.T., THIS.this_cCursorItem)
                ENDIF
                USE IN (THIS.this_cCursorItem)
            ENDIF

            *-- Larguras vindas do schema: Ifors char(10), Emps char(3),
            *-- Dopes char(20), Numes numeric(6,0), rClis char(50),
            *-- Datas datetime, Qtds numeric(9,3). Os quatro valores
            *-- convertidos ficam com 2 casas, igual ao Str(...,16,2) legado.
            CREATE CURSOR (THIS.this_cCursorItem) ( ;
                Ifors    C(10),   ;
                Emps     C(3),    ;
                Dopes    C(20),   ;
                Numes    N(6,0),  ;
                rclis    C(50),   ;
                Datas    T,       ;
                Qtds     N(16,3), ;
                Totas    N(16,2), ;
                Units    N(16,2), ;
                FatDevs  N(16,2), ;
                CustDevs N(16,2))

            IF USED(THIS.this_cCursorMovimento)
                SELECT (THIS.this_cCursorMovimento)
                GO TOP

                SCAN
                    *-- CADA campo da linha eh lido PRIMEIRO, para variavel.
                    *-- MEDIDO: CarregarCambio faz SELECT nos cursores de
                    *-- cambio e TROCA a work area corrente, entao campo lido
                    *-- DEPOIS dela resolveria contra crSigCdMoe/crSigCdCot e
                    *-- estouraria "Variable 'MOEDAS' is not found" - compila
                    *-- limpo e so quebra em runtime, dentro do CATCH.
                    loc_cIfors    = NVL(Ifors, "")
                    loc_cEmps     = NVL(Emps, "")
                    loc_cDopes    = NVL(Dopes, "")
                    loc_nNumes    = NVL(Numes, 0)
                    loc_cRclis    = NVL(rClis, "")
                    loc_tDatas    = NVL(Datas, {})
                    loc_nQtds     = NVL(Qtds, 0)
                    loc_cOpers    = NVL(Opers, "")
                    loc_cMoedas   = NVL(Moedas, "")
                    loc_cMoeCusfs = NVL(MoeCusfs, "")
                    loc_cTpCustos = NVL(TpCustos, "")
                    loc_nCustofs  = NVL(Custofs, 0)
                    loc_nPesos    = NVL(Pesos, 0)
                    loc_nTotasOrig = NVL(Totas, 0)

                    *-- Cotacoes do dia do movimento. CarregarCambio nunca
                    *-- devolve 0 (moeda sem cotacao devolve 1), entao o
                    *-- divisor loc_nCambioDest nao zera.
                    loc_nCambioDest = THIS.CarregarCambio(loc_cMoeDest, loc_tDatas)
                    loc_nCambioMoe  = THIS.CarregarCambio(loc_cMoedas, loc_tDatas)
                    loc_nCambioCus  = THIS.CarregarCambio(loc_cMoeCusfs, loc_tDatas)

                    *-- Iif(TpCustos = '1', (Qtds * CustoFs), (Pesos * CustoFs))
                    *-- TpCustos vem fixo em '1' desde 22/06/2016 (o legado
                    *-- tirou o join com SigCdLin), mas o ramo do Pesos fica
                    *-- transcrito: eh o que volta a valer se o vinculo voltar.
                    loc_nCusto = IIF(ALLTRIM(loc_cTpCustos) == "1", ;
                                     loc_nQtds * loc_nCustofs, ;
                                     loc_nPesos * loc_nCustofs)

                    loc_nTotas = VAL(STR(IIF(loc_cOpers = "S", ;
                        (loc_nTotasOrig * loc_nCambioMoe / loc_nCambioDest), 0), 16, 2))

                    loc_nUnits = VAL(STR(IIF(loc_cOpers = "S", ;
                        loc_nCusto * loc_nCambioCus / loc_nCambioDest, 0), 16, 2))

                    loc_nFatDevs = VAL(STR(IIF(loc_cOpers = "E", ;
                        (loc_nTotasOrig * loc_nCambioMoe / loc_nCambioDest), 0), 16, 2))

                    loc_nCustDevs = VAL(STR(IIF(loc_cOpers = "E", ;
                        loc_nCusto * loc_nCambioCus / loc_nCambioDest, 0), 16, 2))

                    INSERT INTO (THIS.this_cCursorItem) ;
                        (Ifors, Emps, Dopes, Numes, rclis, Datas, Qtds, ;
                         Totas, Units, FatDevs, CustDevs) ;
                        VALUES (loc_cIfors, loc_cEmps, loc_cDopes, loc_nNumes, ;
                                loc_cRclis, loc_tDatas, loc_nQtds, ;
                                loc_nTotas, loc_nUnits, loc_nFatDevs, loc_nCustDevs)

                    *-- repoe a area de leitura (o INSERT acima trocou a corrente)
                    SELECT (THIS.this_cCursorMovimento)
                ENDSCAN

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Cursor do movimento n" + CHR(227) + ;
                    "o est" + CHR(225) + " dispon" + CHR(237) + "vel."
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure
            MsgErro(THIS.this_cMensagemErro, "Erro em ConverterItens")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ApurarPeriodo - Quebra mensal/anual do lucro (csMovTmpFor + csMovFor)
    *
    * Legado:
    *   Select Ifors, Nvl(rclis,Space(40)) As rclis, DataS, Month(DataS) As Mes,
    *          Year(DataS) As Ano, Sum(Totas), Sum(Units), Sum(FatDevs), Sum(CustDevs)
    *     From cItem Group By 1,2,3,4,5 into Cursor csMovTmpFor Readwrite
    *   If llGrupaAno
    *     Select Ifors, rclis, [] As Mes, Padl(Alltrim(Str(Ano)),4,[0]) As Ano,
    *            ((Sum(Totas)-Sum(Units))-(Sum(FatDevs)-Sum(CustDevs))) As Lucro ...
    *   Else
    *     ... Padl(Alltrim(Str(Mes)),2,[0]) As Mes ...
    *   Endif
    *
    * UNICO desvio: no ramo llGrupaAno o legado escreve "[] As Mes", que gera
    * coluna de UMA posicao, enquanto o outro ramo gera C(2) - estrutura
    * diferente conforme o periodo quebraria qualquer consumidor unico da
    * coluna. Aqui o ramo do ano usa SPACE(2), que da a MESMA estrutura e o
    * MESMO valor efetivo (ALLTRIM dos dois eh vazio, e com SET EXACT ON a
    * comparacao com "" continua verdadeira).
    *--------------------------------------------------------------------------
    PROCEDURE ApurarPeriodo()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_PeriodoTmp")
                USE IN cursor_4c_PeriodoTmp
            ENDIF

            IF USED(THIS.this_cCursorPeriodo)
                IF CURSORGETPROP("Buffering", THIS.this_cCursorPeriodo) > 1
                    TABLEREVERT(.T., THIS.this_cCursorPeriodo)
                ENDIF
                USE IN (THIS.this_cCursorPeriodo)
            ENDIF

            SELECT (THIS.this_cCursorItem)
            GO TOP

            SELECT Ifors, NVL(rclis, SPACE(50)) AS rclis, Datas, ;
                   MONTH(Datas) AS Mes, YEAR(Datas) AS Ano, ;
                   SUM(Totas) AS Totas, SUM(Units) AS Units, ;
                   SUM(FatDevs) AS FatDevs, SUM(CustDevs) AS CustDevs ;
                FROM (THIS.this_cCursorItem) ;
                GROUP BY 1, 2, 3, 4, 5 ;
                INTO CURSOR cursor_4c_PeriodoTmp READWRITE

            SELECT cursor_4c_PeriodoTmp
            GO TOP

            IF THIS.this_lGrupaAno
                SELECT Ifors, rclis, SPACE(2) AS Mes, ;
                       PADL(ALLTRIM(STR(Ano)), 4, "0") AS Ano, ;
                       ((SUM(Totas) - SUM(Units)) - (SUM(FatDevs) - SUM(CustDevs))) AS Lucro ;
                    FROM cursor_4c_PeriodoTmp ;
                    GROUP BY 1, 2, 3, 4 ;
                    INTO CURSOR (THIS.this_cCursorPeriodo) READWRITE
            ELSE
                SELECT Ifors, rclis, PADL(ALLTRIM(STR(Mes)), 2, "0") AS Mes, ;
                       PADL(ALLTRIM(STR(Ano)), 4, "0") AS Ano, ;
                       ((SUM(Totas) - SUM(Units)) - (SUM(FatDevs) - SUM(CustDevs))) AS Lucro ;
                    FROM cursor_4c_PeriodoTmp ;
                    GROUP BY 1, 2, 3, 4 ;
                    INTO CURSOR (THIS.this_cCursorPeriodo) READWRITE
            ENDIF

            IF USED("cursor_4c_PeriodoTmp")
                USE IN cursor_4c_PeriodoTmp
            ENDIF

            SELECT (THIS.this_cCursorPeriodo)
            GO TOP

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure
            MsgErro(THIS.this_cMensagemErro, "Erro em ApurarPeriodo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ApurarFornecedor - Totais por fornecedor + percentuais (cFornec + csImpr)
    *
    * Legado:
    *   Select Ifors, rclis, Val(Str(Sum(Totas),16,2)) As Totas, ...
    *          Val(Str(Sum(Qtds),16,2)) As Qtds
    *     From cItem Having (Not Sum(Totas)=0 Or Not Sum(Units)=0 Or
    *                        Not Sum(FatDevs)=0 Or Not Sum(CustDevs)=0)
    *     Group By 1, 2 Into Cursor cFornec
    *   Sum cFornec.Totas, cFornec.Units, cFornec.FatDevs, cFornec.CustDevs
    *       To lnTotas, lnUnits, lnFatDevs, lnCustDevs All
    *   lnTotalL = ((lnTotas - lnUnits) - (lnFatDevs - lnCustDevs))
    *   Select a.Ifors, ..., ((a.Totas-a.Units)-(a.FatDevs-a.CustDevs)) As Lucro,
    *          Round((a.Totas/a.Qtds),2) As TickMed, ... As STotal, ... As SVenda
    *     From cFornec a Into Cursor csImpr Readwrite
    *
    * As expressoes de Lucro, TickMed, STotal e SVenda sao TRANSCRITAS - os
    * denominadores com Iif(Abs(...) < Abs(...)) sao a regra de negocio do
    * percentual e nao se simplificam (regra #17).
    *
    * Sobre divisao por zero (Qtds = 0, ou lucro total 0): MEDIDO no VFP9 que
    * x/0 NAO levanta erro, nem em expressao solta nem dentro de SELECT -
    * devolve estouro numerico e o SELECT conclui. Ou seja, nao ha travamento a
    * prevenir aqui, e por isso NENHUM guard que o legado nao tem foi inventado.
    *
    * O HAVING sai escrito DEPOIS do GROUP BY (ordem canonica do VFP); no dump
    * legado ele aparece antes, o que o VFP tolera. Mesmo conjunto de linhas.
    *--------------------------------------------------------------------------
    PROCEDURE ApurarFornecedor()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_nTotas, loc_nUnits, loc_nFatDevs, loc_nCustDevs, loc_nTotalL

        loc_lSucesso = .F.

        TRY
            IF USED(THIS.this_cCursorFornecedor)
                IF CURSORGETPROP("Buffering", THIS.this_cCursorFornecedor) > 1
                    TABLEREVERT(.T., THIS.this_cCursorFornecedor)
                ENDIF
                USE IN (THIS.this_cCursorFornecedor)
            ENDIF

            SELECT (THIS.this_cCursorItem)
            GO TOP

            SELECT Ifors, rclis, ;
                   VAL(STR(SUM(Totas), 16, 2))    AS Totas, ;
                   VAL(STR(SUM(Units), 16, 2))    AS Units, ;
                   VAL(STR(SUM(FatDevs), 16, 2))  AS FatDevs, ;
                   VAL(STR(SUM(CustDevs), 16, 2)) AS CustDevs, ;
                   VAL(STR(SUM(Qtds), 16, 2))     AS Qtds ;
                FROM (THIS.this_cCursorItem) ;
                GROUP BY 1, 2 ;
                HAVING (NOT SUM(Totas) = 0 OR NOT SUM(Units) = 0 OR ;
                        NOT SUM(FatDevs) = 0 OR NOT SUM(CustDevs) = 0) ;
                INTO CURSOR (THIS.this_cCursorFornecedor) READWRITE

            IF USED(THIS.this_cCursorFornecedor) AND RECCOUNT(THIS.this_cCursorFornecedor) > 0
                SELECT (THIS.this_cCursorFornecedor)
                GO TOP

                *-- Sum ... To ... All do legado (totais gerais da apuracao)
                SUM Totas, Units, FatDevs, CustDevs ;
                    TO loc_nTotas, loc_nUnits, loc_nFatDevs, loc_nCustDevs ;
                    ALL

                *-- SUM leva o ponteiro ate o fim: repor antes de seguir
                GO TOP

                loc_nTotalL = ((loc_nTotas - loc_nUnits) - (loc_nFatDevs - loc_nCustDevs))

                THIS.this_nTotalTotas    = loc_nTotas
                THIS.this_nTotalUnits    = loc_nUnits
                THIS.this_nTotalFatDevs  = loc_nFatDevs
                THIS.this_nTotalCustDevs = loc_nCustDevs
                THIS.this_nTotalLucro    = loc_nTotalL

                IF USED(THIS.this_cCursorDados)
                    IF CURSORGETPROP("Buffering", THIS.this_cCursorDados) > 1
                        TABLEREVERT(.T., THIS.this_cCursorDados)
                    ENDIF
                    USE IN (THIS.this_cCursorDados)
                ENDIF

                *-- m. nas variaveis LOCAIS dentro do SELECT VFP local: sem o
                *-- prefixo o VFP resolveria o identificador como COLUNA e
                *-- estouraria "SQL: Column LOC_NTOTALL is not found".
                SELECT a.Ifors, a.rclis, a.Totas, a.Units, a.FatDevs, a.CustDevs, a.Qtds, ;
                       ((a.Totas - a.Units) - (a.FatDevs - a.CustDevs)) AS Lucro, ;
                       ROUND((a.Totas / a.Qtds), 2) AS TickMed, ;
                       ROUND(ABS((a.Totas - a.Units) - (a.FatDevs - a.CustDevs)) * 100 / ;
                             IIF(ABS(m.loc_nTotalL) < ABS((a.Totas - a.Units) - (a.FatDevs - a.CustDevs)), ;
                                 ABS((a.Totas - a.Units) - (a.FatDevs - a.CustDevs)), ;
                                 ABS(m.loc_nTotalL)), 2) AS STotal, ;
                       ROUND(ABS((a.Totas - a.Units) - (a.FatDevs - a.CustDevs)) * 100 / ;
                             IIF(ABS(a.Totas - a.FatDevs) < ABS((a.Totas - a.Units) - (a.FatDevs - a.CustDevs)), ;
                                 ABS((a.Totas - a.Units) - (a.FatDevs - a.CustDevs)), ;
                                 ABS(a.Totas - a.FatDevs)), 2) AS SVenda ;
                    FROM (THIS.this_cCursorFornecedor) a ;
                    INTO CURSOR (THIS.this_cCursorDados) READWRITE

                THIS.OrdenarResultado(THIS.this_nOrdem)

                loc_lSucesso = .T.
            ELSE
                *-- cFornec vazio: o legado seguia para o Reccount()=0 do fim,
                *-- que eh o "Nenhum Registro foi Selecionado!". Aqui tambem.
                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure
            MsgErro(THIS.this_cMensagemErro, "Erro em ApurarFornecedor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * OrdenarResultado - Do Case do legado sobre csImpr
    *
    *   Case lnOrdem = 1 -> Index On Ifors  Tag Ifors
    *   Case lnOrdem = 2 -> Index On Totas  Tag Totas
    *   Case lnOrdem = 3 -> Index On Lucro  Tag Lucro
    *   Case lnOrdem = 4 -> Index On STotal Tag STotal
    *   Go Top
    *
    * UM TAG POR COLUNA, com o nome da propria coluna - nunca um tag unico
    * "ordem", que destruiria os anteriores e impediria o SET ORDER TO TAG
    * <coluna> que a tela usa ao trocar a ordenacao.
    *
    * par_nOrdem eh o Value do OptionGroup (1-based, 4 botoes): entra DIRETO,
    * sem +1/-1 (regra #45).
    *--------------------------------------------------------------------------
    PROCEDURE OrdenarResultado(par_nOrdem)
        LOCAL loc_lSucesso, loc_nOrdem, loc_oErro

        loc_lSucesso = .F.
        loc_nOrdem   = IIF(VARTYPE(par_nOrdem) = "N", par_nOrdem, THIS.this_nOrdem)

        IF !BETWEEN(loc_nOrdem, 1, 4)
            loc_nOrdem = 1
        ENDIF

        TRY
            IF USED(THIS.this_cCursorDados)
                SELECT (THIS.this_cCursorDados)

                DO CASE
                    CASE loc_nOrdem = 1
                        INDEX ON Ifors TAG Ifors
                    CASE loc_nOrdem = 2
                        INDEX ON Totas TAG Totas
                    CASE loc_nOrdem = 3
                        INDEX ON Lucro TAG Lucro
                    CASE loc_nOrdem = 4
                        INDEX ON STotal TAG STotal
                ENDCASE

                GO TOP
                THIS.this_nOrdem = loc_nOrdem
                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure
            MsgErro(THIS.this_cMensagemErro, "Erro em OrdenarResultado")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Processar - Equivalente ao PROCEDURE processamento do legado
    *
    * Encadeia, na MESMA ordem do legado: snapshot dos filtros -> llGrupaAno ->
    * empresa/TipoNfs -> fecha cursores de trabalho -> cabecalho -> consulta do
    * movimento -> conversao de moeda -> quebra por periodo -> totais por
    * fornecedor + percentuais + ordenacao -> teste do "nenhum registro".
    *
    * Fica de FORA, por ser responsabilidade da tela (Fases 3 a 8):
    *   Thisform.cntAguarde.Visible = .T./.F.   (painel "Aguarde...")
    *   Do Form SigLstPf With Thisform          (abertura da listagem)
    *
    * Os SET de ambiente (Escape/Decimals/Fixed/Talk) sao salvos e repostos em
    * TODOS os caminhos de saida. O legado so repunha no caminho feliz: as duas
    * saidas por Return 0 dele deixavam DECIMALS em 2 e FIXED em ON para o resto
    * da sessao. Repor sempre nao muda nenhum valor apurado.
    *
    * Sem RETURN dentro de TRY/CATCH (regra #1): o resultado viaja em
    * loc_lSucesso e o unico RETURN fica depois do ENDTRY.
    *--------------------------------------------------------------------------
    PROCEDURE Processar()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_dDataI, loc_dDataF, loc_cCMoeda
        LOCAL loc_cEscape, loc_cFixed, loc_cTalk, loc_nDecimals
        LOCAL loc_lAmbienteTrocado

        loc_lSucesso            = .F.
        loc_lAmbienteTrocado    = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_cCampoFoco    = ""
        THIS.this_lSemRegistros = .F.

        *-- Zera o apurado anterior para a tela nunca exibir o total de uma
        *-- consulta antiga quando a nova volta vazia.
        THIS.this_nTotalTotas    = 0
        THIS.this_nTotalUnits    = 0
        THIS.this_nTotalFatDevs  = 0
        THIS.this_nTotalCustDevs = 0
        THIS.this_nTotalLucro    = 0

        TRY
            loc_dDataI = ConverterParaData(THIS.this_dDataInicial)
            loc_dDataF = ConverterParaData(THIS.this_dDataFinal)

            *-- Padr(...,3) / Padr(...,15) do legado
            THIS.this_cCMoeda = PADR(THIS.this_cCMoeda, 3)
            THIS.this_cDMoeda = PADR(THIS.this_cDMoeda, 15)
            loc_cCMoeda       = THIS.this_cCMoeda

            *-- llGrupaAno = (Gomonth(ldDatai,12) < ldDataf): periodo maior que
            *-- 12 meses quebra por ANO e a coluna Mes sai vazia.
            THIS.this_lGrupaAno = (GOMONTH(loc_dDataI, 12) < loc_dDataF)

            *-- Nome da empresa do cabecalho (_Screen.Caption no legado)
            IF EMPTY(THIS.this_cEmpresaTitulo)
                IF TYPE("go_4c_Sistema") = "O" AND !ISNULL(go_4c_Sistema)
                    IF PEMSTATUS(go_4c_Sistema, "cEmpresa", 5)
                        THIS.this_cEmpresaTitulo = ALLTRIM(NVL(go_4c_Sistema.cEmpresa, ""))
                    ENDIF
                ENDIF
            ENDIF

            *-- Ambiente do legado: Set Escape Off / Decimals To 2 / Fixed On / Talk Off
            *-- MEDIDO: SET("Decimals") devolve NUMERICO e SET("Fixed") devolve
            *-- CHARACTER - envolver o primeiro em VAL() dispara o erro 11.
            loc_cEscape   = SET("Escape")
            loc_cTalk     = SET("Talk")
            loc_nDecimals = SET("Decimals")
            loc_cFixed    = SET("Fixed")

            SET ESCAPE OFF
            SET DECIMALS TO 2
            SET FIXED ON
            SET TALK OFF
            loc_lAmbienteTrocado = .T.

            *-- 1) Empresa do filtro (ou a logada) -> TipoNfs
            THIS.CarregarEmpresa(THIS.this_cCdEmpresa)

            *-- 2) Fecha os cursores de trabalho da rodada anterior
            THIS.LimparCursores()

            *-- 3) Cabecalho (crCabecalho)
            IF THIS.MontarCabecalho()
                *-- 4) Consulta do movimento (TmpComp)
                IF THIS.CarregarMovimento()
                    *-- 5) Conversao para a moeda escolhida (cItem)
                    IF THIS.ConverterItens(loc_cCMoeda)
                        *-- O legado so segue quando cItem tem linha:
                        *-- If (Used('cItem') And Reccount('cItem')>0)
                        IF USED(THIS.this_cCursorItem) AND RECCOUNT(THIS.this_cCursorItem) > 0
                            *-- 6) Quebra mensal/anual (csMovTmpFor -> csMovFor)
                            IF THIS.ApurarPeriodo()
                                *-- 7) Totais por fornecedor + percentuais (cFornec -> csImpr)
                                loc_lSucesso = THIS.ApurarFornecedor()
                            ENDIF
                        ELSE
                            *-- cItem vazio cai no Reccount()=0 do fim do legado
                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF

            *-- 8) If Reccount()=0 -> 'Nenhum Registro foi Selecionado!'
            IF loc_lSucesso
                IF !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
                    THIS.this_lSemRegistros = .T.
                    THIS.this_cMensagemErro = "Nenhum Registro foi Selecionado!"
                    loc_lSucesso = .F.
                ELSE
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    THIS.CarregarDoCursor(THIS.this_cCursorDados)
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure
            MsgErro(THIS.this_cMensagemErro, "Erro em Processar")
        ENDTRY

        *-- Reposicao do ambiente - vale tambem para os caminhos de falha
        IF loc_lAmbienteTrocado
            IF loc_cEscape = "ON"
                SET ESCAPE ON
            ELSE
                SET ESCAPE OFF
            ENDIF

            SET DECIMALS TO loc_nDecimals

            IF loc_cFixed = "ON"
                SET FIXED ON
            ELSE
                SET FIXED OFF
            ENDIF

            IF loc_cTalk = "ON"
                SET TALK ON
            ELSE
                SET TALK OFF
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Le a linha corrente do resultado por fornecedor
    *
    * Fonte: cursor_4c_Dados (csImpr do legado). TODAS as 11 colunas do cursor
    * sao mapeadas, uma a uma, para as properties da linha corrente.
    *
    * SELECT (par_cAliasCursor) ANTES de ler os campos, e campos acessados sem
    * prefixo de alias: "(variavel).campo" nao eh sintaxe valida em VFP9 e
    * dispara "Function name is missing )".
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso, loc_cAlias, loc_oErro

        loc_lSucesso = .F.
        loc_cAlias   = IIF(VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(par_cAliasCursor), ;
                           ALLTRIM(par_cAliasCursor), THIS.this_cCursorDados)

        IF USED(loc_cAlias)
            TRY
                SELECT (loc_cAlias)

                IF !EOF()
                    THIS.this_cIfors    = ALLTRIM(NVL(Ifors, ""))
                    THIS.this_cRclis    = ALLTRIM(NVL(rclis, ""))
                    THIS.this_nTotas    = NVL(Totas, 0)
                    THIS.this_nUnits    = NVL(Units, 0)
                    THIS.this_nFatDevs  = NVL(FatDevs, 0)
                    THIS.this_nCustDevs = NVL(CustDevs, 0)
                    THIS.this_nQtds     = NVL(Qtds, 0)
                    THIS.this_nLucro    = NVL(Lucro, 0)
                    THIS.this_nTickMed  = NVL(TickMed, 0)
                    THIS.this_nSTotal   = NVL(STotal, 0)
                    THIS.this_nSVenda   = NVL(SVenda, 0)

                    loc_lSucesso = .T.
                ENDIF

            CATCH TO loc_oErro
                THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                    "Cursor: " + loc_cAlias + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo)
                MsgErro(THIS.this_cMensagemErro, "Erro em CarregarDoCursor")
            ENDTRY
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarPeriodoDoCursor - Le a linha corrente da quebra mensal/anual
    *
    * Fonte: cursor_4c_Periodo (csMovFor do legado). Mapeia as 5 colunas; Ifors
    * e rclis vao para as MESMAS properties da linha de fornecedor, porque sao a
    * mesma identidade - a quebra so acrescenta Mes / Ano / Lucro do periodo.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarPeriodoDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso, loc_cAlias, loc_oErro

        loc_lSucesso = .F.
        loc_cAlias   = IIF(VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(par_cAliasCursor), ;
                           ALLTRIM(par_cAliasCursor), THIS.this_cCursorPeriodo)

        IF USED(loc_cAlias)
            TRY
                SELECT (loc_cAlias)

                IF !EOF()
                    THIS.this_cIfors        = ALLTRIM(NVL(Ifors, ""))
                    THIS.this_cRclis        = ALLTRIM(NVL(rclis, ""))
                    THIS.this_cMes          = ALLTRIM(NVL(Mes, ""))
                    THIS.this_cAno          = ALLTRIM(NVL(Ano, ""))
                    THIS.this_nLucroPeriodo = NVL(Lucro, 0)

                    loc_lSucesso = .T.
                ENDIF

            CATCH TO loc_oErro
                THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                    "Cursor: " + loc_cAlias + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo)
                MsgErro(THIS.this_cMensagemErro, "Erro em CarregarPeriodoDoCursor")
            ENDTRY
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCursores - Fecha os cursores de trabalho
    *
    * Legado, no inicio do Processamento:
    *   If Used([crCabecalho])  / Use In crCabecalho  / Endif
    *   If Used([csMovTmpFor])  / Use In csMovTmpFor  / Endif
    *   If Used([csMovFor])     / Use In csMovFor     / Endif
    *   If Used([csImpr])       / Use In csImpr       / Endif
    *
    * Os de cambio (crSigCdCot / crSigCdMoe) NAO entram: no legado eles sao
    * montados uma vez no Init e vivem a tela inteira.
    *
    * O guard de BUFFERING antes do TABLEREVERT eh obrigatorio (regra #52):
    * cursor nasce com Buffering = 1 e TABLEREVERT ali dispara o erro 1586.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCursores()
        LOCAL loc_aCursores[7], loc_nI, loc_cAlias

        loc_aCursores[1] = THIS.this_cCursorCabecalho
        loc_aCursores[2] = THIS.this_cCursorMovimento
        loc_aCursores[3] = THIS.this_cCursorItem
        loc_aCursores[4] = "cursor_4c_PeriodoTmp"
        loc_aCursores[5] = THIS.this_cCursorPeriodo
        loc_aCursores[6] = THIS.this_cCursorFornecedor
        loc_aCursores[7] = THIS.this_cCursorDados

        FOR loc_nI = 1 TO ALEN(loc_aCursores)
            loc_cAlias = loc_aCursores[loc_nI]

            IF !EMPTY(loc_cAlias) AND USED(loc_cAlias)
                IF CURSORGETPROP("Buffering", loc_cAlias) > 1
                    TABLEREVERT(.T., loc_cAlias)
                ENDIF
                USE IN (loc_cAlias)
            ENDIF
        ENDFOR

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDados - Repoe as properties no estado inicial
    *
    * Chamado por BusinessBase.NovoRegistro(). Zera o apurado e a linha
    * corrente, mas NAO mexe nos filtros da tela: quem decide limpar filtro eh o
    * form, e apagar aqui faria o usuario perder o periodo recem-digitado.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDados()
        THIS.this_nTipoNf           = 0
        THIS.this_lGrupaAno         = .F.
        THIS.this_cTitulo1          = ""
        THIS.this_cTitulo2          = ""
        THIS.this_cEmpresaCabecalho = ""

        THIS.this_nTotalTotas    = 0
        THIS.this_nTotalUnits    = 0
        THIS.this_nTotalFatDevs  = 0
        THIS.this_nTotalCustDevs = 0
        THIS.this_nTotalLucro    = 0

        THIS.this_cIfors     = ""
        THIS.this_cRclis     = ""
        THIS.this_nTotas     = 0
        THIS.this_nUnits     = 0
        THIS.this_nFatDevs   = 0
        THIS.this_nCustDevs  = 0
        THIS.this_nQtds      = 0
        THIS.this_nLucro     = 0
        THIS.this_nTickMed   = 0
        THIS.this_nSTotal    = 0
        THIS.this_nSVenda    = 0

        THIS.this_cMes          = ""
        THIS.this_cAno          = ""
        THIS.this_nLucroPeriodo = 0

        THIS.this_cMensagemErro = ""
        THIS.this_cCampoFoco    = ""
        THIS.this_lSemRegistros = .F.

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera os cursores da tela
    *
    * Fecha tambem crSigCdCot / crSigCdMoe, que LimparCursores() preserva de
    * proposito por viverem a tela inteira. Equivale ao
    * "ThisForm.poDataMgr.Release" do Release legado.
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        THIS.LimparCursores()

        IF USED(THIS.this_cCursorEmpresa)
            USE IN (THIS.this_cCursorEmpresa)
        ENDIF

        IF USED(THIS.this_cCursorCotacao)
            USE IN (THIS.this_cCursorCotacao)
        ENDIF

        IF USED(THIS.this_cCursorMoeda)
            USE IN (THIS.this_cCursorMoeda)
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
