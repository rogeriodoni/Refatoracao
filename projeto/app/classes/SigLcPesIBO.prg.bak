*====================================================================
* SigLcPesIBO.prg
*
* Business Object para "Lanca Peso Simples" (chave de acesso SigLcPesI)
*
* ORIGEM NO LEGADO (sigmen.prg, popup de Movimentos):
*     If fChecaAcesso('SigLcPesI')
*         Define Bar ... Prompt 'Lanca Peso Simples' Skip For WExist('SigLcPesI')
*         On Selection Bar ... Do Form SigLcPes With .t.
*     Endif
*
* Ou seja: SigLcPesI NAO tem tela propria. O arquivo SigLcPesI.SCX do
* acervo eh um form em branco (so Dataenvironment + Form1 375x250, zero
* controles, zero metodos - identico nas copias de 2020, 2022 e 2024) que
* o sistema legado nunca abre. O nome SigLcPesI serve apenas como (a)
* chave de permissao em fChecaAcesso() e (b) nome de janela em WExist().
* A tela de fato eh SIGLCPES (SigLcPes.SCX), chamada com o parametro .T.
*
* Esse parametro cai em "PROCEDURE Init / Lparameters pCheckOS" e vira
* ThisForm.PulaCheckos. Com ele ligado, o Valid de GetOP e o de getPesoFab
* pulam a resolucao da O.S. contra SigCdNec (o laco de 10 tentativas
* guardado por "If Not Empty(crSigCdPam.DopEnvels) And Not
* ThisForm.PulaCheckOS"). Dai o rotulo "Simples": mesma pesagem, sem a
* amarracao com a O.S./subnota.
*
* Entidade (identica a de SigLcPes, por ser a mesma tela):
*   SigCdPsc - cabecalho da sessao de pesagem (PK tecnica cidchaves,
*              chave de negocio emps + codigos) - grade da pagina Lista
*   SigCdPsi - itens pesados (PK tecnica cidchaves, ligados ao cabecalho
*              por emps + codigos) - grade da pagina Dados
*
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcPesIBO AS BusinessBase

    *-- Tabela de detalhe (o cabecalho vai em this_cTabela, no Init)
    this_cTabelaItens = "SigCdPsi"

    *-- Nomes dos cursores usados pelas grades do formulario
    this_cCursorLista = "cursor_4c_Dados"    && grade da pagina Lista (SigCdPsc)
    this_cCursorItens = "cursor_4c_Itens"    && grade da pagina Dados (SigCdPsi)

    *====================================================================
    * MODO DE OPERACAO
    * Transcrito de "ThisForm.PulaCheckos = pCheckOs" (Init do SIGLCPES).
    * Em SigLcPesI o menu legado chama "Do Form SigLcPes With .t.",
    * portanto o padrao desta classe eh .T. (pula a checagem da O.S.).
    *====================================================================
    this_lPulaCheckOS = .T.

    *====================================================================
    * Cabecalho da pesagem - SigCdPsc
    *====================================================================
    this_cCidchaves = ""   && cidchaves char(20) NOT NULL - PK tecnica (fUniqueIds)
    this_nCodigos   = 0    && codigos numeric(6,0) NOT NULL - numero da pesagem
    this_cEmps      = ""   && emps char(3) NOT NULL - empresa
    this_dDatas     = {}   && datas datetime NULL - data da pesagem
    this_cGrupos    = ""   && grupos char(10) NOT NULL - grupo da conta
    this_cContas    = ""   && contas char(10) NOT NULL - conta
    this_nNumbals   = 0    && numbals numeric(6,0) NOT NULL - numero do balanco
    this_lProcbals  = .F.  && procbals bit NOT NULL - ja processado no balanco

    *-- Descricoes dos lookups do cabecalho (getDsGrupo / getDsConta no
    *-- legado). Nao sao colunas de SigCdPsc - vem de SigCdGcr / SigCdCli.
    this_cDsGrupo = ""
    this_cDsConta = ""

    *====================================================================
    * Item pesado - SigCdPsi (linha corrente da grade de itens)
    *====================================================================
    this_cItemCidchaves = ""   && cidchaves char(20) NOT NULL - PK tecnica (fUniqueIds)
    this_nItemCodigos   = 0    && codigos numeric(6,0) NOT NULL - pesagem (SigCdPsc.codigos)
    this_cItemEmps      = ""   && emps char(3) NOT NULL - empresa
    this_cItemCpros     = ""   && cpros char(14) NOT NULL - codigo do produto
    this_nItemQtds      = 0    && qtds numeric(11,3) NOT NULL - quantidade
    this_cItemObs       = ""   && obs char(50) NOT NULL - observacao
    this_cItemTpops     = ""   && tpops char(15) NOT NULL - tipo de operacao
    this_nItemNoss      = 0    && noss numeric(10,0) NOT NULL - numero da O.S.
    this_cItemUsuars    = ""   && usuars char(10) NOT NULL - usuario
    this_nItemPesos     = 0    && pesos numeric(11,3) NOT NULL - peso lido na balanca
    this_cItemCunips    = ""   && cunips char(3) NOT NULL - unidade de peso
    this_nItemPeso2s    = 0    && peso2s numeric(11,3) NOT NULL - segundo peso (tara)

    *-- Coluna que existe apenas no cursor de trabalho do legado
    *-- ("Select *,'   ' as Mercs From CrSigCdPsi ... Into Cursor xPesaI"):
    *-- grande grupo do produto, usado na validacao contra SigCdGpr.PesEnvs.
    *-- Nao existe em SigCdPsi e nao entra em INSERT/UPDATE.
    this_cItemMercs = ""

    *====================================================================
    * Filtro da pagina Lista
    * Init do legado: Dt_inicial = Date(), Dt_Final = Date(),
    * Get_cd_empresa = _Empr; a consulta da grade eh
    * "Select * From SigCdPsc Where Emps = ?pEmp And Datas Between ?pDtI And ?pDtF"
    *====================================================================
    this_cFiltroEmpresa     = ""
    this_dFiltroDataInicial = {}
    this_dFiltroDataFinal   = {}

    *====================================================================
    * Parametros gerais lidos no Init do legado
    * SigCdPam (CursorQuery 'Ouros, BalPortas, BalVelocs, BalTppars,
    * BalBits, BalParids, DopEnvels') e SigCdPac (CursorQuery 'ndFechas')
    *====================================================================
    this_cParOuros     = ""   && ouros char(14) - produto padrao da balanca
    this_nParBalPortas = 0    && balportas numeric(1,0) - porta serial (0 = leitura manual)
    this_nParBalVelocs = 0    && balvelocs numeric(5,0) - velocidade
    this_cParBalTppars = ""   && baltppars char(1) - tipo de paridade
    this_nParBalBits   = 0    && balbits numeric(2,0) - bits
    this_nParBalParids = 0    && balparids numeric(2,0) - paridade
    this_cParDopEnvels = ""   && dopenvels char(20) - operacao de envelope (checagem da O.S.)
    this_nParNdFechas  = 0    && ndfechas numeric(1,0) - dias de fechamento (SigCdPac)

    *-- "ThisForm.CProAnt = crSigCdPam.Ouros" - produto anterior/corrente
    this_cCproAnt = ""

    *====================================================================
    * Init - Inicializa Business Object
    * Tabela principal = cabecalho da pesagem (SigCdPsc), que eh o que a
    * grade da pagina Lista exibe e o que Alterar/Excluir localizam.
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cTabela     = "SigCdPsc"
        THIS.this_cCampoChave = "cidchaves"

        THIS.this_cEmps              = IIF(TYPE("go_4c_Sistema") = "O", go_4c_Sistema.cCodEmpresa, "")
        THIS.this_cFiltroEmpresa     = THIS.this_cEmps
        THIS.this_dFiltroDataInicial = DATE()
        THIS.this_dFiltroDataFinal   = DATE()
        THIS.this_cItemUsuars        = IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")

        RETURN .T.
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna a chave primaria do cabecalho para a
    * auditoria (cidchaves de SigCdPsc)
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidchaves)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Mapeia as colunas do cabecalho (SigCdPsc) do
    * cursor (cursor_4c_Dados ou equivalente) para as propriedades do BO.
    * PUBLIC (regra #51 - forms chamam este metodo de fora).
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidchaves = ALLTRIM(TratarNulo(cidchaves, ""))
            THIS.this_nCodigos   = TratarNulo(codigos, 0)
            THIS.this_cEmps      = ALLTRIM(TratarNulo(emps, ""))
            THIS.this_dDatas     = ConverterParaData(TratarNulo(datas, {}))
            THIS.this_cGrupos    = ALLTRIM(TratarNulo(grupos, ""))
            THIS.this_cContas    = ALLTRIM(TratarNulo(contas, ""))
            THIS.this_nNumbals   = TratarNulo(numbals, 0)
            THIS.this_lProcbals  = ConverterParaLogico(TratarNulo(procbals, .F.))
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * Inserir - INSERT em SigCdPsc (cabecalho da sessao de pesagem).
    * Gera cidchaves via fUniqueIds() (PK tecnica Fortyus), igual ao
    * padrao do item (SigLcPesBO.Inserir).
    * PUBLIC (regra #51 - nao leva PROTECTED no BO).
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(THIS.this_cCidchaves))
                THIS.this_cCidchaves = fUniqueIds()
            ENDIF

            loc_cSQL = "INSERT INTO SigCdPsc" + ;
                " (cidchaves, codigos, emps, datas, grupos, contas, numbals, procbals)" + ;
                " VALUES (" + ;
                EscaparSQL(ALLTRIM(THIS.this_cCidchaves)) + ", " + ;
                FormatarNumeroSQL(THIS.this_nCodigos, 0)  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cEmps))      + ", " + ;
                FormatarDataSQL(THIS.this_dDatas)         + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupos))    + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cContas))    + ", " + ;
                FormatarNumeroSQL(THIS.this_nNumbals, 0)  + ", " + ;
                IIF(THIS.this_lProcbals, "1", "0") + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir sess" + CHR(227) + "o de pesagem:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir sess" + CHR(227) + "o de pesagem:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE em SigCdPsc pela chave primaria (cidchaves)
    * PUBLIC (regra #51 - nao leva PROTECTED no BO).
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigCdPsc SET" + ;
                " codigos = "  + FormatarNumeroSQL(THIS.this_nCodigos, 0) + "," + ;
                " emps = "     + EscaparSQL(ALLTRIM(THIS.this_cEmps))     + "," + ;
                " datas = "    + FormatarDataSQL(THIS.this_dDatas)        + "," + ;
                " grupos = "   + EscaparSQL(ALLTRIM(THIS.this_cGrupos))   + "," + ;
                " contas = "   + EscaparSQL(ALLTRIM(THIS.this_cContas))   + "," + ;
                " numbals = "  + FormatarNumeroSQL(THIS.this_nNumbals, 0) + "," + ;
                " procbals = " + IIF(THIS.this_lProcbals, "1", "0") + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar sess" + CHR(227) + "o de pesagem:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar sess" + CHR(227) + "o de pesagem:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
