*------------------------------------------------------------------------------
* LprBO.prg - Business Object para Listas de Precificacao
* Tabela principal: SigCdLpc (cabecalho da lista)
* Tabela detalhe  : SigCdLpi (itens da lista)
* Herda de        : BusinessBase
*------------------------------------------------------------------------------

DEFINE CLASS LprBO AS BusinessBase

    *--------------------------------------------------------------------------
    * Propriedades SigCdLpc - campo a campo conforme schema.sql
    *--------------------------------------------------------------------------
    this_cLprecos    = ""    && c(30) PK  - codigo da lista de precos
    this_cFpags      = ""    && c(12)     - condicao de pagamento (FK SigOpFp)
    this_nFormulas   = 0     && n(1,0)    - tipo formula de calculo
    this_nComiss     = 0     && n(1,0)    - tipo calculo comissao
    this_nNvencs     = 0     && n(1,0)    - tipo vencimento
    this_cContas     = ""    && c(10)     - conta (modo compra: fornecedor)
    this_lFlags      = .F.   && bit       - ja atualizada no sistema
    this_cTipos      = ""    && c(1)      - tipo: "C"=compra, " "=venda
    this_dVencis     = {}    && datetime  - data vencimento inicial
    this_nAplictabds = 0     && n(1,0)    - aplica tabela de desconto
    this_cCidchaves  = ""    && c(20)     - chave unica
    this_nDescos     = 0     && n(5,2)    - percentual de desconto
    this_cTabds      = ""    && c(10)     - codigo tabela desconto (FK SigOpTdz)
    this_nCodigos    = 0     && n(6,0)    - codigo sequencial (gerado por fGerUniqueKey)
    this_cEmps       = ""    && c(3)      - empresa (FK SigCdEmp)
    this_nNqtdes     = 0     && n(5,0)    - quantidade minima

    *--------------------------------------------------------------------------
    * Propriedades auxiliares - descricoes (nao persistidas no banco)
    *--------------------------------------------------------------------------
    this_cDfpags     = ""    && descricao da condicao de pagamento
    this_cDtabds     = ""    && descricao da tabela de desconto
    this_cDemps      = ""    && razao social da empresa
    this_cDcontas    = ""    && descricao da conta (modo compra)
    this_cCompVenda  = " "   && ThisForm.CompVenda do legado ("C"=compra)
    this_cLprecosOrig = ""   && chave lida do banco: o legado deixa alterar lprecos (Get_lpreco.When)
    this_cTpInstalas = ""    && SigCdPam.tpinstalas (Grade.Column8 so aparece em 'T')
    this_cGrPadFors  = ""    && SigCdPam.GrPadFors
    this_nCasas      = 0     && SigCdPam.ncasas (SET DECIMALS)
    this_lTransacao  = .F.   && transacao manual aberta por este BO

    *--------------------------------------------------------------------------
    * Init - Configura tabela e campo chave
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigCdLpc"
        THIS.this_cCampoChave = "lprecos"
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Retorna PK para auditoria
    *--------------------------------------------------------------------------
    FUNCTION ObterChavePrimaria()
        RETURN THIS.this_cLprecos
    ENDFUNC

    *--------------------------------------------------------------------------
    * Buscar - Lista cabecalhos SigCdLpc filtrados por empresa e tipo
    * par_cFiltro: "C"=compra, " "=venda (vazio = venda)
    *--------------------------------------------------------------------------
    PROCEDURE Buscar(par_cFiltro, par_nVencimento)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cTipos, loc_cHoje, loc_cFiltro, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cTipos = IIF(VARTYPE(par_cFiltro) = "C" AND ALLTRIM(par_cFiltro) = "C", "C", " ")
            loc_cHoje  = FormatarDataSQL(DATE())

            *-- Legado (Init + mAtivaPagina1): 1=A Vencer, 2=Vencidas, 3=Geral.
            *-- O vencimento eh o dos ITENS (Vencfs), nao o do cabecalho.
            DO CASE
                CASE VARTYPE(par_nVencimento) = "N" AND par_nVencimento = 1
                    loc_cFiltro = " AND b.Vencfs >= " + loc_cHoje
                CASE VARTYPE(par_nVencimento) = "N" AND par_nVencimento = 2
                    loc_cFiltro = " AND NOT a.lprecos IN (SELECT DISTINCT c.lprecos FROM SigCdLpc c" + ;
                                  " INNER JOIN SigCdLpi d ON c.lprecos = d.lprecos" + ;
                                  " WHERE c.Tipos = " + EscaparSQL(loc_cTipos) + ;
                                  " AND d.Vencfs >= " + loc_cHoje + ")"
                OTHERWISE
                    loc_cFiltro = ""
            ENDCASE

            loc_cSQL = "SELECT DISTINCT a.lprecos, a.fpags, a.formulas, a.ncomiss," + ;
                       " a.nvencs, a.contas, a.flags, a.tipos, a.vencis," + ;
                       " a.aplictabds, a.cidchaves, a.descos, a.tabds," + ;
                       " a.codigos, a.emps, a.nqtdes" + ;
                       " FROM SigCdLpc a" + ;
                       " INNER JOIN SigCdLpi b ON a.lprecos = b.lprecos" + ;
                       " WHERE a.Tipos = " + EscaparSQL(loc_cTipos) + ;
                       loc_cFiltro + ;
                       " ORDER BY a.lprecos"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar listas de precifica" + CHR(231) + CHR(227) + "o:" + ;
                        CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar listas:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarPorCodigo - Carrega um SigCdLpc pela PK lprecos
    *--------------------------------------------------------------------------
    PROCEDURE CarregarPorCodigo(par_cLprecos)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT a.lprecos, a.fpags, a.formulas, a.ncomiss," + ;
                       " a.nvencs, a.contas, a.flags, a.tipos, a.vencis," + ;
                       " a.aplictabds, a.cidchaves, a.descos, a.tabds," + ;
                       " a.codigos, a.emps, a.nqtdes" + ;
                       " FROM SigCdLpc a" + ;
                       " WHERE a.lprecos = " + EscaparSQL(par_cLprecos)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
                loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                THIS.this_lNovoRegistro = .F.
            ENDIF

            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar lista:" + CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Mapeia campos do cursor para propriedades do BO
    *--------------------------------------------------------------------------
    *==========================================================================
    * InicializarValoresPadrao - Defaults do registro NOVO (hook de NovoRegistro)
    *
    * Transcrito do ramo INSERIR do Click do CommandGroup CRUD legado
    * (SIGCDLPR, Grupo_op.Click):
    *
    *   If ThisForm.pcEscolha = 'INSERIR'
    *       Replace CrSigCdLpc.formulas With 2, ;
    *               CrSigCdLpc.ncomiss  With 2, ;
    *               CrSigCdLpc.nvencs   With 2, ...
    *
    * Os tres sao colunas numeric(1,0) de DUAS opcoes, ligadas no SCX a
    * OptionGroup "Sim"/"Nao" com ButtonCount = 2 e Value = 2 - ControlSource
    * numerico grava o INDICE 1-based, entao valem 1 ou 2, NUNCA 0. O migrador
    * descartou o Replace e as properties ficaram em 0: toda lista de preco nova
    * nascia com formula/comissao/vencimento em 0, valor que nao existe no
    * dominio. Sem erro e sem aviso.
    *==========================================================================
    PROCEDURE LimparDados()
        DODEFAULT()
        STORE "" TO THIS.this_cLprecos, THIS.this_cFpags, THIS.this_cContas, ;
            THIS.this_cTipos, THIS.this_cCidchaves, THIS.this_cTabds, THIS.this_cEmps
        STORE 0 TO THIS.this_nFormulas, THIS.this_nComiss, THIS.this_nNvencs, ;
            THIS.this_nAplictabds, THIS.this_nDescos, THIS.this_nCodigos, THIS.this_nNqtdes
        THIS.this_lFlags  = .F.
        THIS.this_dVencis = {}
        THIS.this_cLprecosOrig = ""
    ENDPROC
    PROTECTED PROCEDURE InicializarValoresPadrao()
        THIS.this_nFormulas = 2   && formulas = 2 (Nao)
        THIS.this_nComiss   = 2   && ncomiss  = 2 (Nao)
        THIS.this_nNvencs   = 2   && nvencs   = 2 (Nao)
        THIS.this_nAplictabds = 2 && Opt_ApliTabD: Value = 2 no SCX
    ENDPROC

    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cLprecos     = TratarNulo(lprecos, "")
            THIS.this_cFpags       = TratarNulo(fpags, "")
            THIS.this_nFormulas    = TratarNulo(formulas, 0)
            THIS.this_nComiss      = TratarNulo(ncomiss, 0)
            THIS.this_nNvencs      = TratarNulo(nvencs, 0)
            THIS.this_cContas      = TratarNulo(contas, "")
            THIS.this_lFlags       = ConverterParaLogico(flags)
            THIS.this_cTipos       = TratarNulo(tipos, "")
            THIS.this_dVencis      = TratarNulo(vencis, {})
            THIS.this_nAplictabds  = TratarNulo(aplictabds, 0)
            THIS.this_cCidchaves   = TratarNulo(cidchaves, "")
            THIS.this_nDescos      = TratarNulo(descos, 0)
            THIS.this_cTabds       = TratarNulo(tabds, "")
            THIS.this_nCodigos     = TratarNulo(codigos, 0)
            THIS.this_cEmps        = TratarNulo(emps, "")
            THIS.this_nNqtdes      = TratarNulo(nqtdes, 0)
            THIS.this_cLprecosOrig = THIS.this_cLprecos
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir - INSERT na tabela SigCdLpc
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidchaves)
                THIS.this_cCidchaves = fUniqueIds()      && legado: cidchaves do registro novo
            ENDIF
            THIS.this_cTipos = THIS.this_cCompVenda
            loc_cSQL = "INSERT INTO SigCdLpc" + ;
                       " (lprecos, fpags, formulas, ncomiss, nvencs, contas," + ;
                       " flags, tipos, vencis, aplictabds, cidchaves, descos," + ;
                       " tabds, codigos, emps, nqtdes)" + ;
                       " VALUES (" + ;
                       EscaparSQL(THIS.this_cLprecos) + "," + ;
                       EscaparSQL(THIS.this_cFpags) + "," + ;
                       FormatarNumeroSQL(THIS.this_nFormulas, 0) + "," + ;
                       FormatarNumeroSQL(THIS.this_nComiss, 0) + "," + ;
                       FormatarNumeroSQL(THIS.this_nNvencs, 0) + "," + ;
                       EscaparSQL(THIS.this_cContas) + "," + ;
                       IIF(THIS.this_lFlags, "1", "0") + "," + ;
                       EscaparSQL(THIS.this_cTipos) + "," + ;
                       FormatarDataSQL(THIS.this_dVencis) + "," + ;
                       FormatarNumeroSQL(THIS.this_nAplictabds, 0) + "," + ;
                       EscaparSQL(THIS.this_cCidchaves) + "," + ;
                       FormatarNumeroSQL(THIS.this_nDescos) + "," + ;
                       EscaparSQL(THIS.this_cTabds) + "," + ;
                       FormatarNumeroSQL(THIS.this_nCodigos, 0) + "," + ;
                       EscaparSQL(THIS.this_cEmps) + "," + ;
                       FormatarNumeroSQL(THIS.this_nNqtdes, 0) + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir lista:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir lista:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Atualizar - UPDATE na tabela SigCdLpc (lprecos eh PK, nao alterar)
    *--------------------------------------------------------------------------
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigCdLpc SET" + ;
                       " lprecos = " + EscaparSQL(THIS.this_cLprecos) + "," + ;
                       " fpags = " + EscaparSQL(THIS.this_cFpags) + "," + ;
                       " formulas = " + FormatarNumeroSQL(THIS.this_nFormulas, 0) + "," + ;
                       " ncomiss = " + FormatarNumeroSQL(THIS.this_nComiss, 0) + "," + ;
                       " nvencs = " + FormatarNumeroSQL(THIS.this_nNvencs, 0) + "," + ;
                       " contas = " + EscaparSQL(THIS.this_cContas) + "," + ;
                       " flags = " + IIF(THIS.this_lFlags, "1", "0") + "," + ;
                       " tipos = " + EscaparSQL(THIS.this_cTipos) + "," + ;
                       " vencis = " + FormatarDataSQL(THIS.this_dVencis) + "," + ;
                       " aplictabds = " + FormatarNumeroSQL(THIS.this_nAplictabds, 0) + "," + ;
                       " descos = " + FormatarNumeroSQL(THIS.this_nDescos) + "," + ;
                       " tabds = " + EscaparSQL(THIS.this_cTabds) + "," + ;
                       " codigos = " + FormatarNumeroSQL(THIS.this_nCodigos, 0) + "," + ;
                       " emps = " + EscaparSQL(THIS.this_cEmps) + "," + ;
                       " nqtdes = " + FormatarNumeroSQL(THIS.this_nNqtdes, 0) + ;
                       " WHERE lprecos = " + EscaparSQL(THIS.this_cLprecosOrig)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar lista:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar lista:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarExclusao - DELETE de SigCdLpi (itens) e SigCdLpc (cabecalho)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        THIS.IniciarTransacao()
        TRY
            *-- Excluir itens primeiro (FK)
            loc_cSQL = "DELETE FROM SigCdLpi WHERE lprecos = " + EscaparSQL(THIS.this_cLprecos)
            IF SQLEXEC(gnConnHandle, loc_cSQL) < 0
                MsgErro("Erro ao excluir itens:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                loc_cSQL = "DELETE FROM SigCdLpc WHERE lprecos = " + EscaparSQL(THIS.this_cLprecos)
                IF SQLEXEC(gnConnHandle, loc_cSQL) >= 0
                    THIS.RegistrarAuditoria("DELETE")
                    loc_lSucesso = .T.
                ELSE
                    MsgErro("Erro ao excluir lista:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro("Erro ao excluir lista:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        IF loc_lSucesso
            loc_lSucesso = THIS.ConfirmarTransacao()
        ELSE
            THIS.DesfazerTransacao()
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarItens - Carrega SigCdLpi de uma lista no cursor_4c_LprItens
    * par_cLprecos: codigo da lista de precos
    * par_cTipos  : "C"=compra, " "=venda (determina colunas do grid)
    *--------------------------------------------------------------------------
    PROCEDURE CriarCursorItens()
        LOCAL loc_nArea
        loc_nArea = SELECT()
        IF USED("cursor_4c_LprItens")
            USE IN cursor_4c_LprItens
        ENDIF
        *-- NOT NULL explicito: com SET NULL ON a coluna nao citada no INSERT vira NULL
        CREATE CURSOR cursor_4c_LprItens (cidchaves c(20) NOT NULL, lprecos c(30) NOT NULL, ;
            cpros c(14) NOT NULL, dpros c(65) NOT NULL, reffs c(40) NOT NULL, ean13 n(13,0) NOT NULL, ;
            pcuss n(16,6) NOT NULL, moevs c(3) NOT NULL, pvens n(16,6) NOT NULL, vencis d NOT NULL, ;
            vencfs d NOT NULL, comiss n(6,2) NOT NULL, cgrus c(3) NOT NULL, flagutabs l NOT NULL, ;
            ordems c(1) NOT NULL, ccontroles c(1) NOT NULL, precode n(12,5) NOT NULL)
        INDEX ON reffs TAG reffs
        INDEX ON dpros TAG dpros
        INDEX ON cpros TAG cpros
        SET ORDER TO 0
        SELECT (loc_nArea)
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarItens - cursor_4c_LprItens sempre existe (o legado faz Requery com
    * chave vazia em INSERIR); datas viram DATE (legado: Nvl(vencis,{}))
    *--------------------------------------------------------------------------
    PROCEDURE CarregarItens(par_cLprecos, par_cTipos)
        LOCAL loc_cSQL, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.CriarCursorItens()
            IF EMPTY(ALLTRIM(par_cLprecos))
                loc_lSucesso = .T.
            ELSE
                loc_cSQL = "SELECT cidchaves, lprecos, cpros, dpros, reffs, ean13, pcuss, moevs," + ;
                           " pvens, vencis, vencfs, comiss, cgrus, flagutabs, ordems, ccontroles, precode" + ;
                           " FROM SigCdLpi WHERE lprecos = " + EscaparSQL(par_cLprecos) + ;
                           " ORDER BY cpros"
                IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LprTmp") >= 0
                    SELECT cursor_4c_LprTmp
                    SCAN
                        INSERT INTO cursor_4c_LprItens (cidchaves, lprecos, cpros, dpros, reffs, ean13, ;
                            pcuss, moevs, pvens, vencis, vencfs, comiss, cgrus, flagutabs, ordems, ccontroles, precode) ;
                            VALUES (cursor_4c_LprTmp.cidchaves, cursor_4c_LprTmp.lprecos, cursor_4c_LprTmp.cpros, ;
                            cursor_4c_LprTmp.dpros, cursor_4c_LprTmp.reffs, NVL(cursor_4c_LprTmp.ean13, 0), ;
                            NVL(cursor_4c_LprTmp.pcuss, 0), cursor_4c_LprTmp.moevs, NVL(cursor_4c_LprTmp.pvens, 0), ;
                            ConverterParaData(cursor_4c_LprTmp.vencis), ConverterParaData(cursor_4c_LprTmp.vencfs), ;
                            NVL(cursor_4c_LprTmp.comiss, 0), cursor_4c_LprTmp.cgrus, ;
                            ConverterParaLogico(cursor_4c_LprTmp.flagutabs), cursor_4c_LprTmp.ordems, ;
                            cursor_4c_LprTmp.ccontroles, NVL(cursor_4c_LprTmp.precode, 0))
                        SELECT cursor_4c_LprTmp
                    ENDSCAN
                    USE IN cursor_4c_LprTmp
                    GO TOP IN cursor_4c_LprItens
                    loc_lSucesso = .T.
                ELSE
                    MsgErro("Erro ao carregar itens:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar itens:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Transacao manual (legado: poDataMgr RollBack/Commit). Na mesma conexao, entao
    * cabecalho + itens + auditoria entram juntos. Volta a Transactions = 1 sempre.
    *--------------------------------------------------------------------------
    PROCEDURE IniciarTransacao()
        =SQLSETPROP(gnConnHandle, "Transactions", 2)
        THIS.this_lTransacao = .T.
    ENDPROC

    PROCEDURE ConfirmarTransacao()
        LOCAL loc_lOk
        loc_lOk = (SQLCOMMIT(gnConnHandle) > 0)
        IF !loc_lOk
            MsgErro("Erro ao confirmar a transa" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            =SQLROLLBACK(gnConnHandle)
        ENDIF
        =SQLSETPROP(gnConnHandle, "Transactions", 1)
        THIS.this_lTransacao = .F.
        RETURN loc_lOk
    ENDPROC

    PROCEDURE DesfazerTransacao()
        =SQLROLLBACK(gnConnHandle)
        =SQLSETPROP(gnConnHandle, "Transactions", 1)
        THIS.this_lTransacao = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * SalvarComItens - Cabecalho + itens em UMA transacao (legado: msv_inserir/
    * msv_alterar gravam os itens e o DoDefault fecha com Commit). Falhou: desfaz
    * e devolve o BO ao estado de edicao, para o usuario poder tentar de novo.
    *--------------------------------------------------------------------------
    PROCEDURE SalvarComItens()
        LOCAL loc_lOk, loc_lNovo, loc_cOrig, loc_oErro
        loc_lOk   = .F.
        loc_lNovo = THIS.this_lNovoRegistro
        loc_cOrig = THIS.this_cLprecosOrig

        THIS.IniciarTransacao()
        TRY
            loc_lOk = THIS.Salvar()
            IF loc_lOk
                loc_lOk = THIS.SalvarItens(THIS.this_cLprecos)
            ENDIF
        CATCH TO loc_oErro
            loc_lOk = .F.
            MsgErro("Erro ao salvar lista:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        IF loc_lOk
            loc_lOk = THIS.ConfirmarTransacao()
        ELSE
            THIS.DesfazerTransacao()
        ENDIF

        IF loc_lOk
            THIS.this_cLprecosOrig = THIS.this_cLprecos
        ELSE
            THIS.this_lEmEdicao     = .T.
            THIS.this_lNovoRegistro = loc_lNovo
            THIS.this_cLprecosOrig  = loc_cOrig
            IF !THIS.this_lErroExibido
                MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel gravar a lista. Nada foi alterado.", "Erro")
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * SalvarItens - Persiste cursor_4c_LprItens no SQL Server via DELETE+INSERT
    * par_cLprecos: codigo da lista de precos
    * Estrategia: DELETE todos do lprecos + INSERT dos nao-deletados do cursor
    *--------------------------------------------------------------------------
    PROCEDURE SalvarItens(par_cLprecos)
        LOCAL loc_cSQL, loc_lOk, loc_oErro, loc_cChave, loc_lTransacaoPropria
        loc_lOk = .F.
        IF !USED("cursor_4c_LprItens")
            RETURN .F.
        ENDIF

        *-- Chamado fora de SalvarComItens: abre a propria transacao
        loc_lTransacaoPropria = !THIS.this_lTransacao
        IF loc_lTransacaoPropria
            THIS.IniciarTransacao()
        ENDIF

        TRY
            loc_cSQL = "DELETE FROM SigCdLpi WHERE lprecos = " + ;
                       EscaparSQL(IIF(EMPTY(THIS.this_cLprecosOrig), par_cLprecos, THIS.this_cLprecosOrig))
            loc_lOk = (SQLEXEC(gnConnHandle, loc_cSQL) >= 0)
            IF !loc_lOk
                MsgErro("Erro ao limpar itens:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

            SELECT cursor_4c_LprItens
            SCAN FOR loc_lOk AND !EMPTY(cursor_4c_LprItens.cpros)
                loc_cChave = cursor_4c_LprItens.cidchaves
                IF EMPTY(loc_cChave)
                    loc_cChave = fUniqueIds()     && nunca chave montada: colide na PK
                ENDIF
                loc_cSQL = "INSERT INTO SigCdLpi" + ;
                    " (cidchaves, lprecos, cpros, dpros, moevs, pvens, comiss, vencis, vencfs, cgrus," + ;
                    " reffs, ean13, pcuss, precode, ordems, flagutabs, ccontroles) VALUES (" + ;
                    EscaparSQL(loc_cChave) + "," + ;
                    EscaparSQL(par_cLprecos) + "," + ;
                    EscaparSQL(cursor_4c_LprItens.cpros) + "," + ;
                    EscaparSQL(cursor_4c_LprItens.dpros) + "," + ;
                    EscaparSQL(cursor_4c_LprItens.moevs) + "," + ;
                    FormatarNumeroSQL(cursor_4c_LprItens.pvens, 6) + "," + ;
                    FormatarNumeroSQL(cursor_4c_LprItens.comiss, 2) + "," + ;
                    FormatarDataSQL(cursor_4c_LprItens.vencis) + "," + ;
                    FormatarDataSQL(cursor_4c_LprItens.vencfs) + "," + ;
                    EscaparSQL(cursor_4c_LprItens.cgrus) + "," + ;
                    EscaparSQL(cursor_4c_LprItens.reffs) + "," + ;
                    FormatarNumeroSQL(cursor_4c_LprItens.ean13, 0) + "," + ;
                    FormatarNumeroSQL(cursor_4c_LprItens.pcuss, 6) + "," + ;
                    FormatarNumeroSQL(cursor_4c_LprItens.precode, 5) + "," + ;
                    EscaparSQL(LEFT(cursor_4c_LprItens.ordems, 1)) + "," + ;
                    IIF(cursor_4c_LprItens.flagutabs, "1", "0") + "," + ;
                    EscaparSQL(cursor_4c_LprItens.ccontroles) + ")"
                IF SQLEXEC(gnConnHandle, loc_cSQL) < 0
                    MsgErro("Erro ao inserir item [" + ALLTRIM(cursor_4c_LprItens.cpros) + "]:" + ;
                            CHR(13) + CapturarErroSQL(), "Erro SQL")
                    loc_lOk = .F.
                ENDIF
                SELECT cursor_4c_LprItens
            ENDSCAN
        CATCH TO loc_oErro
            loc_lOk = .F.
            MsgErro("Erro ao salvar itens:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        IF loc_lTransacaoPropria
            IF loc_lOk
                loc_lOk = THIS.ConfirmarTransacao()
            ELSE
                THIS.DesfazerTransacao()
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarCidchave - Gera chave unica para SigCdLpi.cidchaves (char 20)
    * Formato: emps(3) + lprecos(8) + cpros(5) + seq(4)
    *--------------------------------------------------------------------------
    *-- CarregarParametros - SigCdPam lido no Init do legado
    PROCEDURE CarregarParametros()
        LOCAL loc_lOk
        loc_lOk = .F.
        IF SQLEXEC(gnConnHandle, "SELECT tpinstalas, ncasas, GrPadFors FROM SigCdPam", "cursor_4c_LprPam") >= 0
            IF !EOF("cursor_4c_LprPam")
                THIS.this_cTpInstalas = NVL(cursor_4c_LprPam.tpinstalas, "")
                THIS.this_nCasas      = NVL(cursor_4c_LprPam.ncasas, 0)
                THIS.this_cGrPadFors  = NVL(cursor_4c_LprPam.GrPadFors, "")
            ENDIF
            USE IN cursor_4c_LprPam
            loc_lOk = .T.
        ELSE
            MsgErro("Favor reinicializar o processo." + CHR(13) + CapturarErroSQL(), "Falha na Conex" + CHR(227) + "o")
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *-- ExisteLista - legado: CursorQuery('SigCdLpc',,'lprecos',valor)
    PROCEDURE ExisteLista(par_cLprecos)
        LOCAL loc_lExiste
        loc_lExiste = .F.
        IF SQLEXEC(gnConnHandle, "SELECT TOP 1 lprecos FROM SigCdLpc WHERE lprecos = " + EscaparSQL(par_cLprecos), "cursor_4c_LprBus") >= 0
            loc_lExiste = !EOF("cursor_4c_LprBus")
            USE IN cursor_4c_LprBus
        ENDIF
        RETURN loc_lExiste
    ENDPROC

    *-- ExisteListaEmpresa - Salva.Click: uma lista por empresa
    PROCEDURE ExisteListaEmpresa(par_cEmps)
        LOCAL loc_lExiste
        loc_lExiste = .F.
        IF SQLEXEC(gnConnHandle, "SELECT TOP 1 lprecos FROM SigCdLpc WHERE Emps = " + EscaparSQL(par_cEmps), "cursor_4c_LprBus") >= 0
            loc_lExiste = !EOF("cursor_4c_LprBus")
            USE IN cursor_4c_LprBus
        ENDIF
        RETURN loc_lExiste
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarProdutosFornecedor - transcricao de carregaitens (Selecionar, compra)
    *--------------------------------------------------------------------------
    PROCEDURE CarregarProdutosFornecedor(par_cConta, par_nIndice, par_dVenc, par_cLprecos)
        LOCAL loc_cSQL, loc_lOk, loc_nCusto, loc_oErro
        loc_lOk = .F.
        TRY
            loc_cSQL = "SELECT flagctabs, cpros, dpros, pvens, precode, moevs, situas, cgrus, colecoes," + ;
                       " linhas, Pcuss, Moecs, Reffs, Ean13 FROM SigCdPro" + ;
                       " WHERE Ifors = " + EscaparSQL(par_cConta) + " ORDER BY cpros"
            IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LprFor") < 1
                MsgErro("Favor reinicializar o processo." + CHR(13) + CapturarErroSQL(), "Falha na Conex" + CHR(227) + "o")
            ELSE
                SELECT cursor_4c_LprItens
                ZAP
                SELECT cursor_4c_LprFor
                SCAN
                    loc_nCusto = NVL(cursor_4c_LprFor.Pcuss, 0)
                    *-- m.pvens = m.pcuss (ANTES do indice); m.pcuss = m.pcuss * indice
                    INSERT INTO cursor_4c_LprItens (cidchaves, lprecos, cpros, dpros, reffs, ean13, pcuss, ;
                        moevs, pvens, vencis, vencfs, cgrus, flagutabs, precode) ;
                        VALUES (fUniqueIds(), par_cLprecos, cursor_4c_LprFor.cpros, cursor_4c_LprFor.dpros, ;
                        cursor_4c_LprFor.Reffs, NVL(cursor_4c_LprFor.Ean13, 0), ;
                        IIF(par_nIndice <> 0, loc_nCusto * par_nIndice, loc_nCusto), ;
                        cursor_4c_LprFor.Moecs, loc_nCusto, par_dVenc, DATE(9999, 12, 31), ;
                        cursor_4c_LprFor.cgrus, .T., NVL(cursor_4c_LprFor.precode, 0))
                    SELECT cursor_4c_LprFor
                ENDSCAN
                USE IN cursor_4c_LprFor
                GO TOP IN cursor_4c_LprItens
                loc_lOk = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar produtos:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY
        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizaMarkup - transcricao de atualizamarkup (legado, linha a linha)
    *--------------------------------------------------------------------------
    PROCEDURE AtualizaMarkup(par_cPro)
        LOCAL lnMkp, lnQeq, lcMoe, lnMof, lnMov, loc_cSQL
        lnMkp = 0
        loc_cSQL = "SELECT CustoFs, MoeCusFs, PVens, MoeVs FROM SigCdPro WHERE CPros = " + EscaparSQL(par_cPro)
        IF SQLEXEC(gnConnHandle, loc_cSQL, "LocalPro4c") < 1
            MsgErro("Favor reinicializar o processo." + CHR(13) + CapturarErroSQL(), "Falha na Conex" + CHR(227) + "o")
            RETURN .F.
        ENDIF
        IF EOF("LocalPro4c")
            *-- legado: atualiza zero linhas sem erro quando o produto nao existe
            USE IN LocalPro4c
            RETURN .T.
        ENDIF
        loc_cSQL = "SELECT CMoes, MoeQs, QtdEqs FROM SigCdMoe WHERE CMoes IN (" + ;
                   EscaparSQL(LocalPro4c.MoeCusFs) + ", " + EscaparSQL(LocalPro4c.MoeVs) + ")"
        IF SQLEXEC(gnConnHandle, loc_cSQL, "LocalMoe4c") < 1
            MsgErro("Favor reinicializar o processo." + CHR(13) + CapturarErroSQL(), "Falha na Conex" + CHR(227) + "o")
            RETURN .F.
        ENDIF
        SELECT LocalMoe4c
        INDEX ON CMoes TAG CMoes
        lcMoe = LocalPro4c.MoeCusFs
        lnQeq = 1
        IF SEEK(LocalPro4c.MoeCusFs, "LocalMoe4c", "CMoes") AND !EMPTY(LocalMoe4c.MoeQs)
            lcMoe = LocalMoe4c.MoeQs
            lnQeq = IIF(LocalMoe4c.QtdEqs = 0, 1, LocalMoe4c.QtdEqs)
        ENDIF
        lnMof = fBuscarCotacao(lcMoe, DATETIME(), gnConnHandle) * lnQeq
        lcMoe = LocalPro4c.MoeVs
        lnQeq = 1
        IF SEEK(LocalPro4c.MoeVs, "LocalMoe4c", "CMoes") AND !EMPTY(LocalMoe4c.MoeQs)
            lcMoe = LocalMoe4c.MoeQs
            lnQeq = IIF(LocalMoe4c.QtdEqs = 0, 1, LocalMoe4c.QtdEqs)
        ENDIF
        lnMov = fBuscarCotacao(lcMoe, DATETIME(), gnConnHandle) * lnQeq
        lnMkp = IIF(LocalPro4c.CustoFs = 0, 0, ROUND((LocalPro4c.PVens * lnMov) / (LocalPro4c.CustoFs * lnMof), 3))
        USE IN LocalPro4c
        USE IN LocalMoe4c
        IF SQLEXEC(gnConnHandle, "UPDATE SigCdPro SET MarkupA = " + FormatarNumeroSQL(lnMkp, 3) + ;
                   " WHERE Cpros = " + EscaparSQL(par_cPro)) < 1
            MsgErro("Favor reinicializar o processo." + CHR(13) + CapturarErroSQL(), "Falha na Conex" + CHR(227) + "o")
            RETURN .F.
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ColunasDeCopia - equivale ao Scatter + Insert From MemVar do legado: colunas
    * que existem nas DUAS tabelas vem da origem; NOT NULL so do destino recebe o
    * branco que o registro em branco do cursor gravaria (regra #22). Lista vem do
    * INFORMATION_SCHEMA para valer a estrutura real do banco, nao um snapshot.
    * Devolve os dois lados do INSERT...SELECT em par_cDestino/par_cOrigem (por @).
    * par_cFixos: "coluna=expressaoSQL|coluna=expressaoSQL"
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ColunasDeCopia(par_cTabDestino, par_cTabOrigem, par_cFixos, par_cDestino, par_cOrigem)
        LOCAL loc_cSQL, loc_cCol, loc_cFixo, loc_nI, loc_nFix
        LOCAL ARRAY laFixos[1]
        par_cDestino = ""
        par_cOrigem  = ""
        loc_cSQL = "SELECT d.COLUMN_NAME AS col, d.DATA_TYPE AS tipo, d.IS_NULLABLE AS nulo," + ;
                   " CASE WHEN o.COLUMN_NAME IS NULL THEN 0 ELSE 1 END AS naorigem" + ;
                   " FROM INFORMATION_SCHEMA.COLUMNS d LEFT JOIN INFORMATION_SCHEMA.COLUMNS o" + ;
                   " ON o.TABLE_NAME = " + EscaparSQL(par_cTabOrigem) + " AND o.COLUMN_NAME = d.COLUMN_NAME" + ;
                   " WHERE d.TABLE_NAME = " + EscaparSQL(par_cTabDestino) + " ORDER BY d.ORDINAL_POSITION"
        IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LprCol") < 1
            MsgErro("Erro ao ler estrutura:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            RETURN .F.
        ENDIF
        loc_nFix = ALINES(laFixos, par_cFixos, 1, "|")
        SELECT cursor_4c_LprCol
        SCAN
            loc_cCol  = LOWER(ALLTRIM(cursor_4c_LprCol.col))
            loc_cFixo = ""
            FOR loc_nI = 1 TO loc_nFix
                IF LOWER(GETWORDNUM(laFixos[loc_nI], 1, "=")) == loc_cCol
                    loc_cFixo = SUBSTR(laFixos[loc_nI], AT("=", laFixos[loc_nI]) + 1)
                ENDIF
            ENDFOR
            DO CASE
                CASE !EMPTY(loc_cFixo)
                    *-- valor fixo
                CASE cursor_4c_LprCol.naorigem = 1
                    loc_cFixo = "[" + loc_cCol + "]"
                CASE ALLTRIM(cursor_4c_LprCol.nulo) == "YES"
                    *-- anulavel so no destino: fica de fora
                CASE INLIST(LOWER(ALLTRIM(cursor_4c_LprCol.tipo)), "char", "varchar", "nchar", "nvarchar", "text")
                    loc_cFixo = "''"
                OTHERWISE
                    loc_cFixo = "0"
            ENDCASE
            IF !EMPTY(loc_cFixo)
                par_cDestino = par_cDestino + IIF(EMPTY(par_cDestino), "", ",") + "[" + loc_cCol + "]"
                par_cOrigem  = par_cOrigem  + IIF(EMPTY(par_cOrigem),  "", ",") + loc_cFixo
            ENDIF
        ENDSCAN
        USE IN cursor_4c_LprCol
        RETURN !EMPTY(par_cDestino)
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarPrecos - bnt_Atualiza.Click: publica a lista no cadastro de produtos
    * em UMA transacao. Por produto: backup SigCdPrc + SigPrCp2 (imagem ANTERIOR),
    * novo preco, limpa SigPrPrt, recalcula markup. No fim flags = 1.
    * STR(x,15,3) do legado = 3 decimais; mantido (regra #17).
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarPrecos(par_cLprecos)
        LOCAL loc_lOk, loc_cHora, loc_cAgora, loc_cUsu, loc_cFixosP, loc_cFixosC, loc_oErro
        LOCAL loc_cD, loc_cO, loc_cD2, loc_cO2, loc_cCpros, loc_cSQL, loc_cOrigemTxt
        loc_lOk   = .F.
        loc_cHora = TIME()
        loc_cAgora = "'" + DTOS(DATE()) + " " + loc_cHora + "'"
        loc_cUsu  = EscaparSQL(LEFT(ALLTRIM(gc_4c_UsuarioLogado), 10))
        loc_cOrigemTxt = EscaparSQL(DTOC(DATE()) + " " + loc_cHora + " SigCdLpc")   && 28 de char(30); TTOC com AM/PM cortaria o sufixo

        STORE "" TO loc_cD, loc_cO, loc_cD2, loc_cO2
        loc_cFixosP = "dataalts=" + loc_cAgora + "|horaalts='" + loc_cHora + "'|usuaalts=" + loc_cUsu + ;
                      "|origem=" + loc_cOrigemTxt + "|cidchaves=@CHAVE@"
        loc_cFixosC = "dataalts=" + loc_cAgora + "|horaalts='" + loc_cHora + "'|usuaalts=" + loc_cUsu + ;
                      "|cidchaves=@CHAVE@"

        IF !THIS.ColunasDeCopia("SigCdPrc", "SigCdPro", loc_cFixosP, @loc_cD, @loc_cO) OR ;
           !THIS.ColunasDeCopia("SigPrCp2", "SigPrCpo", loc_cFixosC, @loc_cD2, @loc_cO2)
            RETURN .F.
        ENDIF
        IF SQLEXEC(gnConnHandle, "SELECT * FROM SigCdLpi WHERE Lprecos = " + EscaparSQL(par_cLprecos), "cursor_4c_LprAtu") < 1
            MsgErro("Favor reinicializar o processo." + CHR(13) + CapturarErroSQL(), "Falha na Conex" + CHR(227) + "o")
            RETURN .F.
        ENDIF

        THIS.IniciarTransacao()
        TRY
            loc_lOk = .T.
            SELECT cursor_4c_LprAtu
            SCAN FOR loc_lOk
                loc_cCpros = cursor_4c_LprAtu.cpros
                *-- Backup do produto
                loc_cSQL = "INSERT INTO SigCdPrc (" + loc_cD + ") SELECT " + ;
                           STRTRAN(loc_cO, "@CHAVE@", EscaparSQL(fUniqueIds())) + ;
                           " FROM SigCdPro WHERE CPros = " + EscaparSQL(loc_cCpros)
                loc_lOk = THIS.ExecutarPasso(loc_cSQL, "SigCdPrc")

                *-- Backup da composicao, linha a linha. Desvio consciente: o legado
                *-- copia o cidchaves da SigPrCpo e a segunda publicacao do mesmo
                *-- produto violaria a PK sigprcp2_cidchaves; aqui a chave eh nova.
                IF loc_lOk
                    loc_lOk = (SQLEXEC(gnConnHandle, "SELECT cidchaves FROM SigPrCpo WHERE CPros = " + EscaparSQL(loc_cCpros), "cursor_4c_LprCpo") >= 0)
                    IF loc_lOk
                        SELECT cursor_4c_LprCpo
                        SCAN FOR loc_lOk
                            loc_cSQL = "INSERT INTO SigPrCp2 (" + loc_cD2 + ") SELECT " + ;
                                       STRTRAN(loc_cO2, "@CHAVE@", EscaparSQL(fUniqueIds())) + ;
                                       " FROM SigPrCpo WHERE cidchaves = " + EscaparSQL(cursor_4c_LprCpo.cidchaves)
                            loc_lOk = THIS.ExecutarPasso(loc_cSQL, "SigPrCp2")
                            SELECT cursor_4c_LprCpo
                        ENDSCAN
                        USE IN cursor_4c_LprCpo
                    ELSE
                        MsgErro("Erro ao ler composi" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                    ENDIF
                ENDIF

                *-- Novo preco
                IF loc_lOk
                    IF THIS.this_cCompVenda = "C"
                        loc_cSQL = "UPDATE SigCdPro SET Pcuss = " + FormatarNumeroSQL(cursor_4c_LprAtu.pcuss, 3) + ;
                                   ", CustoFs = " + FormatarNumeroSQL(cursor_4c_LprAtu.pcuss, 3) + ;
                                   " WHERE Cpros = " + EscaparSQL(loc_cCpros)
                    ELSE
                        loc_cSQL = "UPDATE SigCdPro SET PVens = " + FormatarNumeroSQL(cursor_4c_LprAtu.pvens, 3) + ;
                                   ", PrecoDe = " + FormatarNumeroSQL(cursor_4c_LprAtu.precode, 3) + ;
                                   " WHERE Cpros = " + EscaparSQL(loc_cCpros)
                    ENDIF
                    loc_lOk = THIS.ExecutarPasso(loc_cSQL, "SigCdPro")
                ENDIF
                IF loc_lOk
                    loc_lOk = THIS.ExecutarPasso("DELETE FROM SigPrPrt WHERE Cpros = " + EscaparSQL(loc_cCpros), "SigPrPrt")
                ENDIF
                IF loc_lOk
                    loc_lOk = THIS.AtualizaMarkup(loc_cCpros)
                ENDIF
                SELECT cursor_4c_LprAtu
            ENDSCAN

            IF loc_lOk
                loc_lOk = THIS.ExecutarPasso("UPDATE SigCdLpc SET Flags = 1 WHERE Lprecos = " + EscaparSQL(par_cLprecos), "SigCdLpc")
            ENDIF
        CATCH TO loc_oErro
            loc_lOk = .F.
            MsgErro("Erro ao atualizar pre" + CHR(231) + "os:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        IF loc_lOk
            loc_lOk = THIS.ConfirmarTransacao()
        ELSE
            THIS.DesfazerTransacao()
        ENDIF
        IF USED("cursor_4c_LprAtu")
            USE IN cursor_4c_LprAtu
        ENDIF
        IF loc_lOk
            THIS.this_lFlags = .T.
        ENDIF
        RETURN loc_lOk
    ENDPROC

    PROTECTED PROCEDURE ExecutarPasso(par_cSQL, par_cTabela)
        IF SQLEXEC(gnConnHandle, par_cSQL) < 1
            MsgErro("Favor reinicializar o processo. (" + par_cTabela + ")" + CHR(13) + CapturarErroSQL(), ;
                    "Falha na Conex" + CHR(227) + "o")
            RETURN .F.
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * LerItensDaLista - cursor com SigCdLpi de uma lista (Atualizar/Imprimir)
    *--------------------------------------------------------------------------
    PROCEDURE LerItensDaLista(par_cLprecos, par_cAlias)
        IF SQLEXEC(gnConnHandle, "SELECT * FROM SigCdLpi WHERE lPrecos = " + EscaparSQL(par_cLprecos) + ;
                   " ORDER BY Cpros", par_cAlias) < 1
            MsgErro("Favor reinicializar o processo." + CHR(13) + CapturarErroSQL(), "Falha na Conex" + CHR(227) + "o")
            RETURN .F.
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ChecaGrpVenda - Verifica se produto pertence a grupo permitido para venda
    * Consulta SigCdPam.GrPadFors para obter grupo padrao e valida no produto
    * Retorna .T. se pode alterar preco, .F. se grupo bloqueado
    *--------------------------------------------------------------------------
    PROCEDURE ChecaGrpVenda(par_cCpros)
        LOCAL loc_cSQL, loc_lPode, loc_cMsg, loc_oErro
        loc_lPode = .T.

        IF THIS.this_cCompVenda <> "C"
            TRY
                loc_cSQL = "SELECT a.Colecoes, b.AltProds FROM SigCdPro a, SigCdCol b" + ;
                           " WHERE a.CPros = " + EscaparSQL(PADR(par_cCpros, 14)) + ;
                           " AND a.Colecoes = b.Colecoes"
                IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LprCol2") < 1
                    MsgErro("Favor Reinicializar o Processo!!!" + CHR(13) + CapturarErroSQL(), ;
                            "Falha na Conex" + CHR(227) + "o (crBusCol)")
                    loc_lPode = .F.
                ELSE
                    GO TOP IN cursor_4c_LprCol2
                    IF !EOF("cursor_4c_LprCol2") AND !EMPTY(cursor_4c_LprCol2.Colecoes) AND ;
                       NVL(cursor_4c_LprCol2.AltProds, 0) = 1
                        loc_cMsg = "Produto " + CHR(34) + ALLTRIM(par_cCpros) + CHR(34) + " no Grupo de Venda " + ;
                                   CHR(34) + ALLTRIM(cursor_4c_LprCol2.Colecoes) + CHR(34) + ". Deseja Prosseguir?"
                        IF MsgConfirma(loc_cMsg, "Aten" + CHR(231) + CHR(227) + "o!!!")
                            =fGravarLog("T", "SigCdLpc", gc_4c_UsuarioLogado, "O Produto [" + ALLTRIM(par_cCpros) + ;
                                "] do Grupo de Venda [" + ALLTRIM(cursor_4c_LprCol2.Colecoes) + ;
                                "] Teve Libera" + CHR(231) + CHR(227) + "o Para Altera" + CHR(231) + CHR(227) + "o.")
                        ELSE
                            loc_lPode = .F.
                        ENDIF
                    ENDIF
                ENDIF
                IF USED("cursor_4c_LprCol2")
                    USE IN cursor_4c_LprCol2
                ENDIF
            CATCH TO loc_oErro
                loc_lPode = .F.
                MsgErro("Erro ao verificar grupo:" + CHR(13) + loc_oErro.Message, "Erro")
            ENDTRY
        ENDIF

        RETURN loc_lPode
    ENDPROC

    *--------------------------------------------------------------------------
    * AlterarVencimentos - Altera vencfs de todos os itens de uma lista
    * Equivalente ao cmdSalva do cntVencimentos no legado
    *--------------------------------------------------------------------------
    PROCEDURE AlterarVencimentos(par_cLprecos, par_dVencfs)
        LOCAL loc_cSQL, loc_nResult, loc_lSucesso
        loc_lSucesso = .F.

        IF EMPTY(par_dVencfs)
            MsgErro("Data de vencimento inv" + CHR(225) + "lida!", "Aviso")
            RETURN .F.
        ENDIF

        TRY
            loc_cSQL = "UPDATE SigCdLpi SET vencfs = " + FormatarDataSQL(par_dVencfs) + ;
                       " WHERE lprecos = " + EscaparSQL(par_cLprecos)
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nResult >= 0
                loc_lSucesso = .T.
                MsgInfo("Vencimentos alterados para " + DTOC(par_dVencfs) + "!", "")
            ELSE
                MsgErro("Erro ao alterar vencimentos:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao alterar vencimentos:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
