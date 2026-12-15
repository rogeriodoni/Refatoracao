*==============================================================================
* SIGIDISVBO.PRG
* Business Object para Gerar Industrializacao de Servico (SigIdIsv)
* Herda de: BusinessBase
* Tabela base das Ordens de Servico geradas: SigMvItn
*==============================================================================

DEFINE CLASS SigIdIsvBO AS BusinessBase

    *-- Parametros recebidos do form chamador (LParameters _PedEnCom, lcNomeFrm1, pGerTipo)
    this_lEncomenda       = .F.      && _PedEnCom - .T. = Encomenda, .F. = Pronta Entrega
    this_lGerarPorTipo    = .F.      && pGerTipo - .T. = Gerar Industrializacao por Tipo

    *-- Filtro periodo de emissao (SigMvCab.Datas)
    this_dDataEmissaoIni  = {}       && GetDataei
    this_dDataEmissaoFim  = {}       && GetDataef

    *-- Filtro periodo de previsao de entrega (SigMvCab.PrazoEnts)
    this_dPrazoEntregaIni = {}       && GetDatapi
    this_dPrazoEntregaFim = {}       && GetDatapf

    *-- Movimentacao / Operacao (SigCdOpe.Dopes + faixa de SigMvCab.Numes)
    this_cOperacao        = ""       && Get_Operacao (Dopes)
    this_nOperacaoIni     = 0        && Get_Operacaoi (Numes de)
    this_nOperacaoFim     = 0        && Get_Operacaof (Numes ate)

    *-- Conta (Grupo/Conta "Conta :" - GrupoOs/ContaOs ou GrupoDs/ContaDs conforme Servicos)
    this_cGrupoConta      = ""       && Conta.Get_Grupo
    this_cConta           = ""       && Conta.Get_Conta
    this_cDescricaoConta  = ""       && Conta.Get_dConta (somente exibicao)

    *-- Responsavel/Vendedor (Grupo/Conta "Vendedor :" - SigMvCab.GrVends/Vends)
    this_cGrupoVendedor   = ""       && Responsavel.Get_Grupo
    this_cVendedor        = ""       && Responsavel.Get_Conta
    this_cDescricaoVend   = ""       && Responsavel.Get_dConta (somente exibicao)

    *-- Usuario que gerou a OS original (SigMvCab.Usuars)
    this_cUsuario         = ""       && Usuario.Get_Usuario

    *-- Tipo de geracao da OS (SigInTgo.Codigos) - so habilitado quando this_lGerarPorTipo = .T.
    this_cTipoGeracaoOS   = ""       && Container1.Get_TpGOp

    *-- Numero manual da OS (SigOpPic.Numps) - so exigido quando SigCdPam.GlobAutos = 2
    this_nNumeroOS        = 0        && Cnt_Op.GetNop

    *-- Previsao de entrega da nova OS (default = Date() + SigCdPam.PrevProds)
    this_dPrevisaoEntrega = {}       && GetPrevisao

    *-- Parametros do Sistema (SigCdPam - crSigCdPam no legado, Init:1051)
    this_cGrupoPadraoCliente         = ""   && GrPadClis  char(10)
    this_cGrupoPadraoVendedor        = ""   && GrPadVens  char(10)
    this_nDiasPrevisaoProducao       = 0    && PrevProds  numeric(4,0)
    this_cOperacaoEnvelope           = ""   && DopEnvels  char(20)
    this_cOperacaoEntradaAusente     = ""   && DopEntAus  char(20)
    this_cTipoOpEntradaAusente       = ""   && TpOpEntAus char(15)
    this_nMascaraNumeroOS            = 0    && MascNums   numeric(1,0)
    this_cOperacaoPadraoPads         = ""   && DoppPads   char(20)
    this_cOperacaoPadraoServicos     = ""   && DoppServs  char(20)
    this_cOuroPadrao                 = ""   && Ouros      char(14)
    this_nGeracaoAutomaticaOS        = 0    && GlobAutos  numeric(1,0) - 2 = numero manual (Cnt_Op)
    this_cOperacaoEmpacotamentoHs    = ""   && DopEmpHs   char(20)
    this_cOperacaoRequisicaoCs       = ""   && DopReqCs   char(20)
    this_cOperacaoPedidoCs           = ""   && DopPedcs   char(20)
    this_cOperacaoCompraCs           = ""   && DopComps   char(20)
    this_cOperacaoTransferenciaCps   = ""   && DopTrfCps  char(20)

    *-- Parametros Complementares (SigCdPac - crSigCdPac no legado, Init:1053)
    this_nPesoMedioMaterialPrincipal = 0    && PesMedMtPr numeric(1,0)

    *--------------------------------------------------------------------------
    * Init - Inicializa Business Object
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cTabela     = "SigMvItn"
        THIS.this_cCampoChave = "cidchaves"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Mapeia as propriedades de parametros do sistema a
    * partir de um cursor ja populado (crSigCdPam OU crSigCdPac no legado).
    * SigCdPam e SigCdPac tem colunas DISJUNTAS: cada bloco TYPE() so entra
    * quando a coluna existe no cursor recebido, entao o MESMO metodo serve
    * para os dois SELECTs feitos por CarregarParametrosSistema().
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF VARTYPE(par_cAliasCursor) = "C" AND USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)

            *-- SigCdPam
            IF TYPE(par_cAliasCursor + ".GrPadClis") = "C"
                THIS.this_cGrupoPadraoCliente = NVL(GrPadClis, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".GrPadVens") = "C"
                THIS.this_cGrupoPadraoVendedor = NVL(GrPadVens, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".PrevProds") = "N"
                THIS.this_nDiasPrevisaoProducao = NVL(PrevProds, 0)
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopEnvels") = "C"
                THIS.this_cOperacaoEnvelope = NVL(DopEnvels, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopEntAus") = "C"
                THIS.this_cOperacaoEntradaAusente = NVL(DopEntAus, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".TpOpEntAus") = "C"
                THIS.this_cTipoOpEntradaAusente = NVL(TpOpEntAus, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".MascNums") = "N"
                THIS.this_nMascaraNumeroOS = NVL(MascNums, 0)
            ENDIF
            IF TYPE(par_cAliasCursor + ".DoppPads") = "C"
                THIS.this_cOperacaoPadraoPads = NVL(DoppPads, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DoppServs") = "C"
                THIS.this_cOperacaoPadraoServicos = NVL(DoppServs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".Ouros") = "C"
                THIS.this_cOuroPadrao = NVL(Ouros, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".GlobAutos") = "N"
                THIS.this_nGeracaoAutomaticaOS = NVL(GlobAutos, 0)
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopEmpHs") = "C"
                THIS.this_cOperacaoEmpacotamentoHs = NVL(DopEmpHs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopReqCs") = "C"
                THIS.this_cOperacaoRequisicaoCs = NVL(DopReqCs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopPedcs") = "C"
                THIS.this_cOperacaoPedidoCs = NVL(DopPedcs, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopComps") = "C"
                THIS.this_cOperacaoCompraCs = NVL(DopComps, "")
            ENDIF
            IF TYPE(par_cAliasCursor + ".DopTrfCps") = "C"
                THIS.this_cOperacaoTransferenciaCps = NVL(DopTrfCps, "")
            ENDIF

            *-- SigCdPac
            IF TYPE(par_cAliasCursor + ".PesMedMtPr") = "N"
                THIS.this_nPesoMedioMaterialPrincipal = NVL(PesMedMtPr, 0)
            ENDIF

            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarParametrosSistema - Replica Init:1051/1053 do legado
    * (CursorQuery('SigCdPam', 'crSigCdPam', ...) + CursorQuery('SigCdPac',
    * 'crSigCdPac')). Popula this_cGrupoPadraoCliente/this_nDiasPrevisaoProducao/
    * etc, usados pelo form para os defaults de Conta.Get_Grupo, GetPrevisao e
    * visibilidade de Cnt_Op (GlobAutos = 2).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarParametrosSistema()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF

            loc_cSQL = "SELECT GrPadClis, GrPadVens, PrevProds, DopEnvels, DopEntAus," + ;
                " TpOpEntAus, MascNums, DoppPads, DoppServs, Ouros, GlobAutos," + ;
                " DopEmpHs, DopReqCs, DopPedcs, DopComps, DopTrfCps FROM SigCdPam"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Pam")

            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Pam") > 0
                THIS.CarregarDoCursor("cursor_4c_Pam")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao carregar par" + CHR(226) + "metros do sistema (SigCdPam):" + CHR(13) + CapturarErroSQL()
            ENDIF

            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF

            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigCdPac", "cursor_4c_Pac")

            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Pac") > 0
                THIS.CarregarDoCursor("cursor_4c_Pac")
            ENDIF

            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarOperacoes - Replica Init:1001-1020 (TmpOper) do legado: universo
    * de operacoes de Servicos (SigCdOpe.Servicos In (1,2)), com os dados de
    * SigOpCdd usados pelo Processar (OpeGops/CodTgOps).
    *
    * O legado tambem calcula uma coluna Acesso via fAcessoMovmto() - funcao
    * global do Fortyus NAO portada (mesma familia de FormSigIdIsr/FormCLC/
    * SigPrEtqBO/SigOpPckBO) - mas essa coluna nunca filtra o cursor final
    * (TmpOper recebe TODAS as linhas de TmpOper2, independente de Acesso);
    * por isso a omissao aqui nao muda o universo de operacoes exibido.
    *
    * par_lEncomenda: THIS.this_lEncomenda (filtro por Pesos ja documentado
    * no legado, tambem dependente de fAcessoMovmto - nao reproduzido aqui
    * pelo mesmo motivo acima).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarOperacoes()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_Operacoes")
                USE IN cursor_4c_Operacoes
            ENDIF

            loc_cSQL = "SELECT b.OpeGops, a.Dopes, a.NDopes, a.Servicos, a.CarcBars," + ;
                " a.DigEnves, a.Pesos, a.Opers, b.CodTgOps" + ;
                " FROM SigCdOpe a LEFT JOIN SigOpCdd b ON b.Dopes = a.Dopes" + ;
                " WHERE a.Servicos IN (1, 2)"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Operacoes")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Operacoes") > 0
                    SELECT cursor_4c_Operacoes
                    INDEX ON Dopes TAG Dopes
                    GO TOP
                ENDIF
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao buscar opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + CapturarErroSQL()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarTiposGeracao - Replica Init:1027-1042 (CrTmpTpGop) do legado:
    * universo de Tipos de Geracao de OS (SigInTgo), usado pelo Container1
    * quando this_lGerarPorTipo = .T.
    *
    * O legado filtra Where Acesso = 1, com Acesso calculado por
    * fChecaAcesso('SIGPRGLOT', Codigos) - essa funcao ja existe no projeto
    * como stub de compatibilidade (utils\functions.prg) e SEMPRE retorna
    * .T., entao o filtro equivale a trazer TODAS as linhas de SigInTgo.
    *--------------------------------------------------------------------------
    PROCEDURE BuscarTiposGeracao()
        LOCAL loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_TiposGeracao")
                USE IN cursor_4c_TiposGeracao
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT Codigos, Descs, Entpes, Opzers, Dopps FROM SigInTgo", ;
                "cursor_4c_TiposGeracao")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_TiposGeracao") > 0
                    SELECT cursor_4c_TiposGeracao
                    INDEX ON Codigos TAG Codigos
                    GO TOP
                ENDIF
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao buscar tipos de gera" + CHR(231) + CHR(227) + "o de OS:" + CHR(13) + CapturarErroSQL()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ExisteNumeroOS - Replica Cnt_Op.GetNop.Valid do legado: confere se o
    * numero manual de OS (SigOpPic.Numps) ja existe, quando GlobAutos = 2.
    *--------------------------------------------------------------------------
    PROCEDURE ExisteNumeroOS(par_nNumeroOS)
        LOCAL loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        IF VARTYPE(par_nNumeroOS) != "N" OR par_nNumeroOS <= 0
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_NumeroOS")
                USE IN cursor_4c_NumeroOS
            ENDIF

            loc_cSQL = "SELECT Numps FROM SigOpPic WHERE Numps = " + FormatarNumeroSQL(par_nNumeroOS, 0)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_NumeroOS")

            loc_lExiste = (loc_nResultado >= 0 AND RECCOUNT("cursor_4c_NumeroOS") > 0)

            IF USED("cursor_4c_NumeroOS")
                USE IN cursor_4c_NumeroOS
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lExiste = .F.
        ENDTRY

        RETURN loc_lExiste
    ENDPROC

    *--------------------------------------------------------------------------
    * ExisteUsuarioAtivo - Confere se o usuario (SigCdUsu.usuarios) existe e
    * esta ativo. Espelha o filtro do fwbuscaext do legado (Usuario.Get_Usuario
    * .Valid: CreateObject('fwbuscaext', ..., [Not cAtivos='N'])).
    *--------------------------------------------------------------------------
    PROCEDURE ExisteUsuarioAtivo(par_cUsuario)
        LOCAL loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        IF VARTYPE(par_cUsuario) != "C" OR EMPTY(par_cUsuario)
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        TRY
            IF USED("cursor_4c_ExisteUsu")
                USE IN cursor_4c_ExisteUsu
            ENDIF

            loc_cSQL = "SELECT usuarios FROM SigCdUsu WHERE usuarios = " + EscaparSQL(par_cUsuario) + ;
                " AND NOT cAtivos = 'N'"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ExisteUsu")

            loc_lExiste = (loc_nResultado >= 0 AND RECCOUNT("cursor_4c_ExisteUsu") > 0)

            IF USED("cursor_4c_ExisteUsu")
                USE IN cursor_4c_ExisteUsu
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lExiste = .F.
        ENDTRY

        RETURN loc_lExiste
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Este BO nao sobrescreve Inserir()/Atualizar() (ver
    * decisao abaixo), entao RegistrarAuditoria() nunca chega a chamar este
    * metodo em runtime. Mantido por simetria com o padrao BusinessBase.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ""
    ENDPROC

    *==========================================================================
    * DECISAO DE PROJETO - Inserir() e Atualizar() permanecem com o
    * comportamento herdado de BusinessBase (nao sobrescritos nesta classe)
    *
    * SigIdIsv ("Gerar Industrializacao de Servico") e um form OPERACIONAL de
    * geracao em lote de Ordens de Servico, nao um cadastro de registro unico
    * - nao ha "this_cCodigo" de uma linha para Inserir()/Atualizar() gravar.
    *
    * Conferido no dump (tasks\task848\SigIdIsv_form_codigo_fonte.txt),
    * Processar.Click:
    *   - Create Cursor TmpCabec / TmpItens (linhas 1408/1414) sao CURSORES
    *     LOCAIS - os tres Insert Into do metodo (linhas 1574, 1592, 1615)
    *     gravam nesses cursores locais, nunca em tabela do SQL Server.
    *   - O Init (linhas 992-998) faz .AddCursor('SigMvCab'/'SigMvItn'/...)
    *     no poDataMgr, mas esse objeto e passado ADIANTE: "Do Form SigIdIse
    *     With ThisForm, ThisForm.DataSessionId, ThisForm.poDataMgr, ..."
    *     (linha 1642) - e o form FILHO SigIdIse quem efetivamente grava
    *     SigMvCab/SigMvItn (TableUpdate), fora do escopo desta classe/task.
    *
    * CarregarDoCursor() foi implementado acima (parametros de SigCdPam/
    * SigCdPac). ObterChavePrimaria() tambem foi implementado acima, por
    * simetria, mas nunca e chamado em runtime porque Inserir()/Atualizar()
    * nao gravam aqui.
    *==========================================================================

ENDDEFINE
