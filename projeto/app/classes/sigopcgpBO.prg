*============================================================================
* sigopcgpBO.prg - Business Object da Consulta Global de Produtos (SIGOPCGP)
*
* Form OPERACIONAL (SIGOPCGP / Formsigopcgp): consulta de produtos com filtro
* (Pag_Consulta.Filtro.Principal) e resultado em varias abas (Pag_Resultado.Result:
* Selecao, Custo, Estoque, Fase, Etiqueta, Composicao e Cod. Pai).
*
* Tabela de referencia do AddCursor do Init legado: SigCdPrf (fase/processo do
* produto), PK cidchaves. As demais tabelas (SigCdPro, SigMvEst, SigCdMoe,
* SigCdCot, SigCdPam, SigCdPac, SigCdEmp, SigCdOpe, SigCdLpc, SigCdCrg, SigCdCol)
* sao consultadas por metodos de carga, sem property de registro.
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*============================================================================

DEFINE CLASS sigopcgpBO AS BusinessBase

    *==========================================================================
    * Filtro - identificacao do produto (Filtro.Principal)
    *==========================================================================
    this_cProdutoInicial   = SPACE(14)   && get_produto_inicial - SigCdPro.CPros
    this_cProdutoFinal     = SPACE(14)   && get_produto_final   - SigCdPro.CPros
    this_cEquivalente      = SPACE(14)   && getEquivalente      - SigCdPro.CProEqs
    this_nChkEquivalentes  = 0           && chkEquivalentes     - inclui pais/filhos equivalentes
    this_cDescricao        = SPACE(65)   && get_descricao       - SigCdPro.DPros
    this_cDescritivo       = SPACE(65)   && Get_Descritivo
    this_cDescCompleta     = SPACE(65)   && Get_DCompl          - descricao completa
    this_nCodBarras        = 0           && Get_Barra           - codigo de barras (numerico)
    this_cConjunto         = SPACE(14)   && getConjunto         - Cod. Pai
    this_cCodMacro         = SPACE(10)   && getCodMacro         - Cod. Macro
    this_cPedraPrincipal   = SPACE(20)   && getPedPrincs        - Pedra Principal (SigCdGrp)
    this_cLocalizacao      = SPACE(10)   && getLocals           - localizacao
    this_nProdutoWeb       = 5           && optWebs             - Produto Web (1..5)
    this_nDePor            = 2           && optDePor            - De/Por (1..3)
    this_nOff              = 0           && chkOff              - produto Off
    this_nSituacao         = 3           && cmbSituas           - indice da situacao
    this_nImagem           = 3           && cmbImagem           - indice do filtro de imagem
    this_cClassificacao    = SPACE(3)    && get_cClass          - SigCdCls.Cods

    *==========================================================================
    * Filtro - grupos, linha, colecao, cor, tamanho (Filtro.Principal)
    *==========================================================================
    this_cGrandeGrupo      = SPACE(3)    && Get_gde             - SigCdGpr.Codigos
    this_cCodGrupo         = SPACE(3)    && get_cd_grupo        - SigCdGrp.CGrus
    this_cDscGrupo         = SPACE(20)   && get_ds_grupo        - SigCdGrp.DGrus
    this_cCodSubGrupo      = SPACE(6)    && get_cd_sgrupo       - SigCdPsg.Codigos
    this_cDscSubGrupo      = SPACE(20)   && get_ds_sgrupo       - SigCdPsg.Descricaos
    this_cLinhaInicial     = SPACE(10)   && GetLin              - SigCdLin.Linhas
    this_cLinhaFinal       = SPACE(10)   && GetLin2             - SigCdLin.Linhas
    this_cColecaoInicial   = SPACE(10)   && GetCol              - SigCdCol.Colecoes
    this_cColecaoFinal     = SPACE(10)   && GetCol1             - SigCdCol.Colecoes
    this_cCategoria        = SPACE(6)    && getCategoria        - SigCdCtg.Cods
    this_cDscCategoria     = SPACE(40)   && getDCategoria       - SigCdCtg.Descs
    this_cCor              = SPACE(4)    && getCor              - SigCdCor.Cods
    this_cDscCor           = SPACE(40)   && Get_dCor            - SigCdCor.Descs
    this_cTamanho          = SPACE(4)    && getTam              - SigCdTam.Cods
    this_cDscTamanho       = SPACE(40)   && get_dTam            - SigCdTam.Descs
    this_cModeloInicial    = SPACE(10)   && getCodFinP          - SigCdFip.Cods
    this_cModeloFinal      = SPACE(10)   && getCodFinPF         - SigCdFip.Cods
    this_cFaixaPreco       = SPACE(10)   && getFxPreco          - faixa de valor do grupo

    *==========================================================================
    * Filtro - faixas numericas (peso, dimensoes, custo, estimado, venda)
    *==========================================================================
    this_nPesoInicial      = 0           && get_peso_inicial
    this_nPesoFinal        = 0           && get_peso_final
    this_nDimProfundidade  = 0           && get_tamps
    this_nDimAltura        = 0           && get_tamas
    this_nDimComprimento   = 0           && get_tamcs
    this_nCustoInicial     = 0           && get_custo_inicial
    this_nCustoFinal       = 0           && get_custo_final
    this_cMoedaCusto       = SPACE(3)    && get_moe_custo     - SigCdMoe.CMoes
    this_nEstimadoInicial  = 0           && get_estimado_inicial
    this_nEstimadoFinal    = 0           && get_estimado_final
    this_cMoedaEstimado    = SPACE(3)    && get_moe_estimado  - SigCdMoe.CMoes
    this_nVendaInicial     = 0           && get_venda_inicial
    this_nVendaFinal       = 0           && get_venda_final
    this_cMoedaVenda       = SPACE(3)    && get_moe_venda     - SigCdMoe.CMoes

    *==========================================================================
    * Filtro - fornecedor, lista de precos, promocao
    *==========================================================================
    this_cCodFornecedor    = SPACE(10)   && get_cd_fornecedor - SigCdCli.IClis
    this_cDscFornecedor    = SPACE(50)   && get_ds_fornecedor - SigCdCli.RClis
    this_cRefFornecedor    = SPACE(20)   && get_ref_fornecedor
    this_cRefFornecedorFim = SPACE(20)   && Get_ReffsF
    this_nTipoRefFornec    = 3           && Opt_TpReffs (1..3)
    this_cListaPrecos      = SPACE(10)   && Get_Lista - SigCdLpc.LPrecos
    this_cPromocao         = SPACE(10)   && get_promo - SigPrPmc.Promos

    *==========================================================================
    * Filtro - empresa, conta, operacao e periodo (movimentacao)
    *==========================================================================
    this_cEmpresa          = SPACE(3)    && getEmps     - SigCdEmp.Cemps
    this_cDscEmpresa       = SPACE(40)   && getDEmps    - SigCdEmp.Razas
    this_cGrupoConta       = SPACE(10)   && get_Grupo   - grupo de contas
    this_cDscGrupoConta    = SPACE(40)   && get_NGrupo
    this_cConta            = SPACE(10)   && Get_Conta   - conta
    this_cDscConta         = SPACE(50)   && Get_NConta
    this_cEmpresaOperacao  = SPACE(3)    && getEmpsO    - empresa da operacao
    this_cOperacao         = SPACE(20)   && Get_Operacao - SigCdOpe.Dopes
    this_nOperacaoItens    = 0           && Get_Operacaoi - itens da operacao
    this_cContaOperacao    = SPACE(10)   && get_ContaO  - conta da operacao
    this_cDscContaOperacao = SPACE(50)   && get_NContaO
    this_cCpfCnpj          = SPACE(18)   && Get_CPF
    this_dDataInicial      = {}          && get_dt_inicial
    this_dDataFinal        = {}          && get_dt_final
    this_dAlteracaoInicial = {}          && getDtAltI
    this_dAlteracaoFinal   = {}          && getDtAltF
    this_nTipoData         = 1           && OptTpData (1..2)
    this_nTipoDataCadastro = 0           && OptTpDtCad (1..2)
    this_nOpcaoOperacao    = 1           && OptOperacao (1..3)
    this_nOpcaoPagamento   = 3           && OptPagamento (1..3)

    *==========================================================================
    * Estado da consulta (propriedades de Form do legado)
    *==========================================================================
    this_lConsultaExecutada = .F.        && ConsultaExecutada
    this_lPrimeira          = .T.        && lPrimeira
    this_lUsuario           = .F.        && llUser
    this_lAlteraPreco       = .F.        && AlteraPreco
    this_lHabilitaPeso      = .F.        && Habilitapeso
    this_lHabilitaValor     = .F.        && Habvalor
    this_lProdutoEco        = .F.        && prEca - chamada pelo e-commerce
    this_nTpCalcPeso        = 0          && Tpcalcp
    this_cComposiciona      = ""         && Composiciona
    this_cChamadaExterna    = ""         && ChamadaExt - form chamador
    this_cEmpresaOperas     = ""         && EmpOperas
    this_cProdutoSelecionado = SPACE(14) && CrTSigPro.CPros do produto corrente
    this_cMoedaPadraoVenda  = SPACE(3)   && SigCdPam.MoePadVens
    this_cMoeCentral        = SPACE(3)   && moeda central para conversao de cambio
    this_nTpCodBarras       = 0          && SigCdPam.TpCbars
    this_nTpInstalacao      = 0          && SigCdPam.TpInstalas
    this_nSegundosInicio    = 0          && lnSegIni - inicio da consulta (segundos)
    this_cCampoFoco         = ""         && controle do filtro que recebe foco apos validacao
    this_cTituloAviso       = ""         && titulo do aviso da ultima validacao
    this_cCabPrazo          = ""         && legenda da coluna de prazo (picker de operacoes)
    this_cDscModelo         = ""         && descricao do modelo (SigCdFip.Descs) do produto corrente

    *==========================================================================
    * Fragmentos do SQL de produtos (montados por ConstruirSQLProdutos)
    *==========================================================================
    this_lPromo            = .F.         && filtro de promocao informado
    this_cSqlFrom          = ""          && FROM principal
    this_cSqlCond          = ""          && condicoes do WHERE principal (sem a palavra WHERE)
    this_cSqlFpro1         = ""          && filtro de fornecedor (produtos fora de SigPrFnc)
    this_cSqlFpro2         = ""          && filtro de referencia (produtos fora de SigPrFnc)
    this_cSqlFproTB1       = ""          && idem, ramo UNION em SigPrFnc (fornecedor)
    this_cSqlFproTB2       = ""          && idem, ramo UNION em SigPrFnc (referencia)
    this_cSqlEst           = ""          && filtro da aba estoque (SigMvEst)
    this_cSqlBase          = ""          && condicoes comuns de SigCdPro (lcWhere1 do legado)

    *==========================================================================
    * Propriedades de registro - fase do produto (SigCdPrf, this_cTabela)
    *==========================================================================
    this_cIdChaves   = SPACE(20)   && SigCdPrf.cidchaves (PK)
    this_cProdutos   = SPACE(14)   && SigCdPrf.produtos  - produto
    this_cGrupos     = SPACE(10)   && SigCdPrf.grupos    - grupo/processo (SigCdGcr.codigos)
    this_nOrdems     = 0           && SigCdPrf.ordems    - ordem da fase
    this_nEtiquetas  = 0           && SigCdPrf.etiquetas - fase gera etiqueta
    this_cObs        = ""          && SigCdPrf.obs       - observacao da fase
    this_cFigProcs   = ""          && SigCdPrf.figprocs  - imagem do processo (memo)
    this_nOrdem2     = 0           && SigCdPrf.ordem2    - NOT NULL, nao aparece na tela
    this_nMinutos    = 0           && SigCdPrf.minutos   - NOT NULL, nao aparece na tela
    this_cUniPrdts   = SPACE(10)   && SigCdPrf.uniprdts  - NOT NULL, nao aparece na tela
    this_cMatPrdts   = SPACE(15)   && SigCdPrf.matprdts  - NOT NULL, nao aparece na tela

    *==========================================================================
    * Init - configura tabela e chave primaria de referencia (SigCdPrf/cidchaves)
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado, loc_oErro
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdPrf"
            THIS.this_cCampoChave = "cidchaves"
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - le a linha corrente do cursor de fase (CsFase/SigCdPrf)
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cCursor)
        LOCAL loc_lResultado, loc_oErro
        loc_lResultado = .F.

        TRY
            IF VARTYPE(par_cCursor) = "C" AND USED(par_cCursor)
                SELECT (par_cCursor)
                IF !EOF()
                    THIS.this_cProdutos  = TratarNulo(produtos, "")
                    THIS.this_cGrupos    = TratarNulo(grupos, "")
                    THIS.this_nOrdems    = TratarNulo(ordems, 0)
                    IF VARTYPE(etiquetas) = "N"
                        THIS.this_nEtiquetas = NVL(etiquetas, 0)
                    ELSE
                        THIS.this_nEtiquetas = IIF(NVL(etiquetas, .F.), 1, 0)
                    ENDIF
                    THIS.this_cObs       = TratarNulo(obs, "")
                    THIS.this_cFigProcs  = TratarNulo(figprocs, "")
                    IF TYPE(par_cCursor + ".cidchaves") != "U"
                        THIS.this_cIdChaves = TratarNulo(cidchaves, "")
                    ENDIF
                    IF TYPE(par_cCursor + ".ordem2") != "U"
                        THIS.this_nOrdem2 = TratarNulo(ordem2, 0)
                    ENDIF
                    IF TYPE(par_cCursor + ".minutos") != "U"
                        THIS.this_nMinutos = TratarNulo(minutos, 0)
                    ENDIF
                    IF TYPE(par_cCursor + ".uniprdts") != "U"
                        THIS.this_cUniPrdts = TratarNulo(uniprdts, "")
                    ENDIF
                    IF TYPE(par_cCursor + ".matprdts") != "U"
                        THIS.this_cMatPrdts = TratarNulo(matprdts, "")
                    ENDIF
                    loc_lResultado = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * LimparDados - zera as propriedades de registro da fase
    *==========================================================================
    PROCEDURE LimparDados()
        THIS.this_cIdChaves  = SPACE(20)
        THIS.this_cProdutos  = SPACE(14)
        THIS.this_cGrupos    = SPACE(10)
        THIS.this_nOrdems    = 0
        THIS.this_nEtiquetas = 0
        THIS.this_cObs       = ""
        THIS.this_cFigProcs  = ""
        THIS.this_nOrdem2    = 0
        THIS.this_nMinutos   = 0
        THIS.this_cUniPrdts  = SPACE(10)
        THIS.this_cMatPrdts  = SPACE(15)
        RETURN .T.
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria - SigCdPrf.cidchaves
    *==========================================================================
    PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cIdChaves)
    ENDPROC

    *==========================================================================
    * ValidarDados - produto, grupo e ordem sao obrigatorios (chave da fase)
    *==========================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lOk
        loc_lOk = .T.

        IF EMPTY(THIS.this_cProdutos)
            THIS.this_cMensagemErro = "Produto n" + CHR(227) + "o informado."
            loc_lOk = .F.
        ENDIF
        IF loc_lOk AND EMPTY(THIS.this_cGrupos)
            THIS.this_cMensagemErro = "Processo (grupo) n" + CHR(227) + "o informado."
            loc_lOk = .F.
        ENDIF
        IF loc_lOk AND (THIS.this_nOrdems < 0 OR THIS.this_nOrdems > 99)
            THIS.this_cMensagemErro = "Ordem da fase inv" + CHR(225) + "lida."
            loc_lOk = .F.
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * Inserir - INSERT de SigCdPrf cobrindo TODAS as colunas NOT NULL
    *==========================================================================
    PROCEDURE Inserir()
        LOCAL loc_lResultado, loc_cSQL, loc_nRet, loc_oErro
        loc_lResultado = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Sem conex" + CHR(227) + "o com o banco de dados."
                MsgErro(THIS.this_cMensagemErro, "Erro")
            ELSE
                IF EMPTY(THIS.this_cIdChaves)
                    THIS.this_cIdChaves = fUniqueIds()
                ENDIF

                loc_cSQL = "INSERT INTO SigCdPrf (produtos, ordems, grupos, etiquetas, figprocs, obs, " + ;
                    "ordem2, cidchaves, minutos, uniprdts, matprdts) VALUES (" + ;
                    EscaparSQL(LEFT(THIS.this_cProdutos, 14)) + ", " + ;
                    FormatarNumeroSQL(THIS.this_nOrdems, 0) + ", " + ;
                    EscaparSQL(LEFT(THIS.this_cGrupos, 10)) + ", " + ;
                    IIF(THIS.this_nEtiquetas = 1, "1", "0") + ", "
                loc_cSQL = loc_cSQL + ;
                    IIF(EMPTY(THIS.this_cFigProcs), "NULL", EscaparSQL(THIS.this_cFigProcs)) + ", " + ;
                    IIF(EMPTY(THIS.this_cObs), "NULL", EscaparSQL(THIS.this_cObs)) + ", " + ;
                    FormatarNumeroSQL(THIS.this_nOrdem2, 0) + ", " + ;
                    EscaparSQL(LEFT(THIS.this_cIdChaves, 20)) + ", " + ;
                    FormatarNumeroSQL(THIS.this_nMinutos, 1) + ", " + ;
                    EscaparSQL(LEFT(THIS.this_cUniPrdts, 10)) + ", " + ;
                    EscaparSQL(LEFT(THIS.this_cMatPrdts, 15)) + ")"

                loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL)
                IF loc_nRet > 0
                    THIS.RegistrarAuditoria("INSERT")
                    loc_lResultado = .T.
                ELSE
                    THIS.this_cMensagemErro = CapturarErroSQL()
                    MsgErro("Erro ao incluir fase do produto:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * Atualizar - UPDATE da fase (legado: Get_Obs.LostFocus e cmdgFigura.Click,
    * ambos por Produtos + Ordems). Apos gravar, o legado limpa SigPrPrt do produto.
    *==========================================================================
    PROCEDURE Atualizar()
        LOCAL loc_lResultado, loc_cSQL, loc_nRet, loc_oErro, loc_cEtiq, loc_cObsSQL, loc_cFigSQL
        loc_lResultado = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Sem conex" + CHR(227) + "o com o banco de dados."
                MsgErro(THIS.this_cMensagemErro, "Erro")
            ELSE
                loc_cEtiq = IIF(THIS.this_nEtiquetas = 1, "1", "0")
                loc_cObsSQL = IIF(EMPTY(THIS.this_cObs), "NULL", EscaparSQL(THIS.this_cObs))
                loc_cFigSQL = IIF(EMPTY(THIS.this_cFigProcs), "NULL", EscaparSQL(THIS.this_cFigProcs))
                loc_cSQL = "UPDATE SigCdPrf SET " + ;
                    "etiquetas = " + loc_cEtiq + ", " + ;
                    "obs = " + loc_cObsSQL + ", " + ;
                    "figprocs = " + loc_cFigSQL + ;
                    " WHERE produtos = " + EscaparSQL(LEFT(THIS.this_cProdutos, 14)) + ;
                    " AND ordems = " + FormatarNumeroSQL(THIS.this_nOrdems, 0)

                loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL)
                IF loc_nRet > 0
                    IF THIS.LimparPreCalculoProduto(THIS.this_cProdutos)
                        THIS.RegistrarAuditoria("UPDATE")
                        loc_lResultado = .T.
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = CapturarErroSQL()
                    MsgErro("Erro ao atualizar fase do produto:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * LimparPreCalculoProduto - legado: Delete from SigPrPrt Where Cpros = produto
    *==========================================================================
    PROCEDURE LimparPreCalculoProduto(par_cProduto)
        LOCAL loc_lResultado, loc_nRet
        loc_lResultado = .F.

        loc_nRet = SQLEXEC(gnConnHandle, "DELETE FROM SigPrPrt WHERE Cpros = " + EscaparSQL(par_cProduto))
        IF loc_nRet > 0
            loc_lResultado = .T.
        ELSE
            THIS.this_cMensagemErro = CapturarErroSQL()
            MsgErro("Erro ao limpar pr" + CHR(233) + "-c" + CHR(225) + "lculo do produto:" + CHR(13) + ;
                THIS.this_cMensagemErro, "Erro SQL")
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ExecutarExclusao - exclui a fase do produto (chave cidchaves)
    *==========================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_lResultado, loc_nRet, loc_oErro
        loc_lResultado = .F.

        TRY
            IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0 AND !EMPTY(THIS.this_cIdChaves)
                loc_nRet = SQLEXEC(gnConnHandle, "DELETE FROM SigCdPrf WHERE cidchaves = " + ;
                    EscaparSQL(LEFT(THIS.this_cIdChaves, 20)))
                IF loc_nRet > 0
                    THIS.RegistrarAuditoria("DELETE")
                    loc_lResultado = .T.
                ELSE
                    THIS.this_cMensagemErro = CapturarErroSQL()
                    MsgErro("Erro ao excluir fase do produto:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CarregarFases - legado Pag_Resultado.Result.Fase.Activate (cursor CsFase)
    * SQLEXEC em cursor temporario + ZAP + APPEND FROM DBF() no cursor da grade
    *==========================================================================
    PROCEDURE CarregarFases(par_cProduto)
        LOCAL loc_lResultado, loc_cSQL, loc_nRet, loc_oErro
        loc_lResultado = .F.

        TRY
            IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                loc_cSQL = "SELECT a.produtos, a.grupos, a.ordems, " + ;
                    "CAST(a.etiquetas AS int) AS etiquetas, a.figprocs, a.obs, b.descrs " + ;
                    "FROM SigCdPrf a, SigCdGcr b " + ;
                    "WHERE a.produtos = " + EscaparSQL(par_cProduto) + ;
                    " AND a.grupos = b.codigos ORDER BY a.ordems"

                IF USED("cursor_4c_FaseTemp")
                    USE IN cursor_4c_FaseTemp
                ENDIF
                loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_FaseTemp")

                IF loc_nRet > 0
                    IF !USED("cursor_4c_Fase")
                        SET NULL ON
                        CREATE CURSOR cursor_4c_Fase (produtos C(14) NULL, grupos C(10) NULL, ordems N(2,0) NULL, ;
                            etiquetas L NULL, figprocs M NULL, obs M NULL, descrs C(40) NULL)
                        SET NULL OFF
                    ENDIF
                    SELECT cursor_4c_Fase
                    ZAP
                    APPEND FROM DBF("cursor_4c_FaseTemp")
                    GO TOP IN cursor_4c_Fase
                    loc_lResultado = .T.
                ELSE
                    THIS.this_cMensagemErro = CapturarErroSQL()
                    MsgErro("Erro ao consultar fases do produto:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
                ENDIF

                IF USED("cursor_4c_FaseTemp")
                    USE IN cursor_4c_FaseTemp
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CarregarCotacoes - legado Procedure atualizacot: ultima cotacao de cada
    * moeda ate a data informada (SigCdCot: cmoes, datas, valos)
    *==========================================================================
    PROCEDURE CarregarCotacoes(par_dData)
        LOCAL loc_lResultado, loc_cSQL, loc_nRet, loc_dData, loc_oErro
        loc_lResultado = .F.

        TRY
            IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                loc_dData = ConverterParaData(par_dData)
                IF EMPTY(loc_dData)
                    loc_dData = DATE()
                ENDIF

                loc_cSQL = "SELECT a.cmoes, a.valos FROM SigCdCot a " + ;
                    "WHERE a.datas = (SELECT MAX(b.datas) FROM SigCdCot b " + ;
                    "WHERE b.cmoes = a.cmoes AND b.datas <= " + FormatarDataSQL(loc_dData) + ") " + ;
                    "ORDER BY a.cmoes"

                IF USED("cursor_4c_CotTemp")
                    USE IN cursor_4c_CotTemp
                ENDIF
                loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CotTemp")

                IF loc_nRet > 0
                    IF !USED("cursor_4c_Cotacoes")
                        SET NULL ON
                        CREATE CURSOR cursor_4c_Cotacoes (cmoes C(3) NULL, valos N(11,6) NULL)
                        SET NULL OFF
                    ENDIF
                    SELECT cursor_4c_Cotacoes
                    ZAP
                    APPEND FROM DBF("cursor_4c_CotTemp")
                    GO TOP IN cursor_4c_Cotacoes
                    loc_lResultado = .T.
                ELSE
                    THIS.this_cMensagemErro = CapturarErroSQL()
                    MsgErro("Erro ao consultar cota" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
                        THIS.this_cMensagemErro, "Erro SQL")
                ENDIF

                IF USED("cursor_4c_CotTemp")
                    USE IN cursor_4c_CotTemp
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * LiteralDataSQL - data/hora como literal SQL Server ('yyyymmdd hh:mm:ss')
    * (equivale ao fDtoSQL do legado; data vazia vira 01/01/1900)
    *==========================================================================
    PROCEDURE LiteralDataSQL(par_dData, par_cHora)
        LOCAL loc_dData, loc_cHora

        loc_dData = ConverterParaData(par_dData)
        IF EMPTY(loc_dData)
            loc_dData = {^1900-01-01}
        ENDIF
        loc_dData = MAX(loc_dData, {^1900-01-01})
        loc_cHora = "00:00:00"
        IF VARTYPE(par_cHora) = "C" AND !EMPTY(par_cHora)
            loc_cHora = ALLTRIM(par_cHora)
        ENDIF

        RETURN "'" + DTOS(loc_dData) + " " + loc_cHora + "'"
    ENDPROC

    *==========================================================================
    * MontaStrTpOpe - legado MontaStrTpOpe: lista ('1','2') dos tipos de operacao
    * marcados em crSigCdTom (vazia quando nenhum esta marcado)
    *==========================================================================
    PROCEDURE MontaStrTpOpe()
        LOCAL loc_cLista, loc_cCod

        loc_cLista = ""
        IF USED("crSigCdTom")
            SELECT crSigCdTom
            SCAN FOR Selec = 1
                IF VARTYPE(crSigCdTom.Codigos) = "N"
                    loc_cCod = crSigCdTom.Codigos
                ELSE
                    loc_cCod = TRANSFORM(crSigCdTom.Codigos)
                ENDIF
                loc_cLista = loc_cLista + IIF(EMPTY(loc_cLista), "(", ",") + CHR(39) + loc_cCod + CHR(39)
            ENDSCAN
            GO TOP IN crSigCdTom
        ENDIF
        IF !EMPTY(loc_cLista)
            loc_cLista = loc_cLista + ")"
        ENDIF

        RETURN loc_cLista
    ENDPROC

    *==========================================================================
    * CarregarParametrosGerais - cursor crSigCdPam (parametros do sistema, uma
    * linha): moeda de etiqueta, tipo de codigo de barras etc.
    *==========================================================================
    PROCEDURE CarregarParametrosGerais()
        LOCAL loc_lOk, loc_nRet

        loc_lOk = USED("crSigCdPam")
        IF !loc_lOk AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
            IF USED("cursor_4c_PamTmp")
                USE IN cursor_4c_PamTmp
            ENDIF
            loc_nRet = SQLEXEC(gnConnHandle, "SELECT * FROM SigCdPam", "cursor_4c_PamTmp")
            IF loc_nRet > 0 AND USED("cursor_4c_PamTmp")
                SELECT * FROM cursor_4c_PamTmp INTO CURSOR crSigCdPam READWRITE
                USE IN cursor_4c_PamTmp
                loc_lOk = USED("crSigCdPam")
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao consultar par" + CHR(226) + "metros do sistema:" + CHR(13) + ;
                    THIS.this_cMensagemErro, "Erro SQL")
            ENDIF
        ENDIF
        IF loc_lOk AND RECCOUNT("crSigCdPam") > 0
            SELECT crSigCdPam
            GO TOP
            IF TYPE("crSigCdPam.TpCbars") != "U"
                THIS.this_nTpCodBarras = TratarNulo(crSigCdPam.TpCbars, 0)
            ENDIF
            IF TYPE("crSigCdPam.MoePadVens") != "U"
                THIS.this_cMoedaPadraoVenda = TratarNulo(crSigCdPam.MoePadVens, "")
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * CarregarCursoresApoio - cursores de apoio da consulta (legado: crSigCdMoe,
    * crSigCdCot, crSigCdCol). So carrega o que ainda nao esta aberto.
    *==========================================================================
    PROCEDURE CarregarCursoresApoio()
        LOCAL loc_lOk, loc_nRet

        loc_lOk = THIS.CarregarParametrosGerais()

        IF loc_lOk AND !USED("crSigCdMoe")
            IF USED("cursor_4c_ApoioTmp")
                USE IN cursor_4c_ApoioTmp
            ENDIF
            loc_nRet = SQLEXEC(gnConnHandle, "SELECT * FROM SigCdMoe", "cursor_4c_ApoioTmp")
            IF loc_nRet > 0 AND USED("cursor_4c_ApoioTmp")
                SELECT * FROM cursor_4c_ApoioTmp INTO CURSOR crSigCdMoe READWRITE
                USE IN cursor_4c_ApoioTmp
                SELECT crSigCdMoe
                INDEX ON cmoes TAG cmoes
                SET ORDER TO
            ELSE
                loc_lOk = .F.
            ENDIF
        ENDIF

        IF loc_lOk AND !USED("crSigCdCot")
            IF USED("cursor_4c_ApoioTmp")
                USE IN cursor_4c_ApoioTmp
            ENDIF
            loc_nRet = SQLEXEC(gnConnHandle, ;
                "SELECT a.cmoes, a.datas, a.horas, a.valos FROM SigCdCot a " + ;
                "INNER JOIN SigCdMoe b ON b.cmoes = a.cmoes ORDER BY 1, 2 DESC, 3 DESC", ;
                "cursor_4c_ApoioTmp")
            IF loc_nRet > 0 AND USED("cursor_4c_ApoioTmp")
                SELECT * FROM cursor_4c_ApoioTmp INTO CURSOR crSigCdCot READWRITE
                USE IN cursor_4c_ApoioTmp
                SELECT crSigCdCot
                INDEX ON cmoes + DTOS(datas) + horas DESCENDING TAG cmoedata
                SET ORDER TO
            ELSE
                MsgErro("Erro ao Criar o Cursor de Cota" + CHR(231) + CHR(245) + "es!!!", ;
                    "Aten" + CHR(231) + CHR(227) + "o!!! Contate o Suporte T" + CHR(233) + "cnico")
                loc_lOk = .F.
            ENDIF
        ENDIF

        IF loc_lOk AND !USED("crSigCdCol")
            IF USED("cursor_4c_ApoioTmp")
                USE IN cursor_4c_ApoioTmp
            ENDIF
            loc_nRet = SQLEXEC(gnConnHandle, "SELECT colecoes, descs FROM SigCdCol", "cursor_4c_ApoioTmp")
            IF loc_nRet > 0 AND USED("cursor_4c_ApoioTmp")
                SELECT * FROM cursor_4c_ApoioTmp INTO CURSOR crSigCdCol READWRITE
                USE IN cursor_4c_ApoioTmp
            ELSE
                loc_lOk = .F.
            ENDIF
        ENDIF

        IF !loc_lOk AND EMPTY(THIS.this_cMensagemErro)
            THIS.this_cMensagemErro = CapturarErroSQL()
            MsgErro("Falha ao carregar os dados de apoio da consulta:" + CHR(13) + ;
                THIS.this_cMensagemErro, "Erro SQL")
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * Consultar - legado Pag_Consulta.grp_operacao.cmd_consulta.Click.
    * Monta o filtro de SigCdPro e popula o cursor CrProdutos (lista da aba
    * Selecao). Retorna .T. so se achou produtos; as mensagens de validacao ja
    * sao exibidas aqui e this_cCampoFoco diz que controle do filtro recebe foco.
    * Com a consulta ja executada e o filtro intacto, apenas reaproveita o
    * resultado (igual ao legado: If !ThisForm.ConsultaExecutada).
    *==========================================================================
    PROCEDURE Consultar()
        LOCAL loc_lResultado, loc_oErro

        loc_lResultado = .F.
        THIS.this_cCampoFoco = ""
        THIS.this_lPrimeira  = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Sem conex" + CHR(227) + "o com o banco de dados."
                MsgErro(THIS.this_cMensagemErro, "Erro")
            ELSE
                IF THIS.this_lConsultaExecutada AND USED("CrProdutos")
                    loc_lResultado = .T.
                ELSE
                    loc_lResultado = THIS.ExecutarConsulta()
                    THIS.GarantirLinhaComposicao()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Consultar")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * GarantirLinhaComposicao - a grade de composicao do filtro sempre termina
    * com uma linha vazia (legado: Select csMatPrima / Append Blank)
    *==========================================================================
    PROCEDURE GarantirLinhaComposicao()
        IF USED("CsMatPrima")
            SELECT CsMatPrima
            LOCATE FOR !DELETED() AND EMPTY(NVL(mats, "")) AND EMPTY(NVL(Cgrus, "")) AND EMPTY(NVL(Tipos, ""))
            IF EOF("CsMatPrima")
                APPEND BLANK
                REPLACE mats WITH "", dcompos WITH "", qtd_inicial WITH 0, qtd_final WITH 0, ;
                    apenas WITH .F., Cgrus WITH "", Tipos WITH "" IN CsMatPrima
            ENDIF
            GO TOP IN CsMatPrima
        ENDIF
        RETURN .T.
    ENDPROC

    *==========================================================================
    * ExecutarConsulta - corpo do cmd_consulta.Click (sem TRY: o chamador trata)
    *==========================================================================
    PROTECTED PROCEDURE ExecutarConsulta()
        LOCAL loc_nPre, loc_lComposicao, loc_lApenas, loc_cCodMats, loc_cCodTips, loc_nQtdIni, loc_nQtdFim
        LOCAL loc_lOk, loc_cCriterio

        *-- cursores de apoio (moedas, cotacoes, colecoes, parametros)
        IF !THIS.CarregarCursoresApoio()
            RETURN .F.
        ENDIF

        *-- operacoes pre-selecionadas -> crFilOper
        loc_nPre = THIS.PreSelecionarOperacoes()
        IF loc_nPre <> 1
            RETURN .F.
        ENDIF

        *-- linhas vazias da grade de composicao saem do filtro
        IF USED("CsMatPrima")
            DELETE FROM CsMatPrima WHERE EMPTY(NVL(mats, "")) AND EMPTY(NVL(Cgrus, "")) AND EMPTY(NVL(Tipos, ""))
        ENDIF

        *-- faixa de venda mais ampla do grupo (SigCdPpc/SigCdPpi)
        IF !THIS.AjustarFaixaVenda()
            RETURN .F.
        ENDIF

        IF !THIS.ValidarFiltroConsulta()
            RETURN .F.
        ENDIF

        *-- existe filtro por composicao?
        loc_lComposicao = .F.
        loc_lApenas     = .F.
        loc_cCodMats    = ""
        loc_cCodTips    = ""
        loc_nQtdIni     = 0
        loc_nQtdFim     = 9999999.99
        IF USED("CsMatPrima")
            SELECT CsMatPrima
            SCAN FOR !DELETED()
                IF !EMPTY(NVL(mats, "")) OR !EMPTY(NVL(Cgrus, "")) OR !EMPTY(NVL(Tipos, ""))
                    loc_lComposicao = .T.
                ENDIF
                loc_lApenas  = NVL(CsMatPrima.apenas, .F.)
                loc_cCodMats = ALLTRIM(NVL(CsMatPrima.mats, ""))
                loc_cCodTips = ALLTRIM(NVL(CsMatPrima.Tipos, ""))
                loc_nQtdIni  = IIF(EMPTY(NVL(CsMatPrima.qtd_inicial, 0)), 0, CsMatPrima.qtd_inicial)
                loc_nQtdFim  = IIF(EMPTY(NVL(CsMatPrima.qtd_final, 0)), 9999999.99, CsMatPrima.qtd_final)
            ENDSCAN
            GO TOP IN CsMatPrima
        ENDIF

        *-- nenhum criterio informado
        IF !THIS.TemCriterioConsulta(loc_lComposicao)
            MsgAviso("Nenhum crit" + CHR(233) + "rio de pesquisa informado !!!", ;
                "Par" + CHR(226) + "metros Inv" + CHR(225) + "lidos")
            THIS.this_cCampoFoco = "txt_4c__produto_inicial"
            RETURN .F.
        ENDIF

        THIS.ConstruirSQLProdutos()

        *-- busca dos produtos (cursor cursor_4c_Pros) e, se houver, da composicao
        THIS.LimparCursoresConsulta()

        IF !loc_lComposicao
            loc_lOk = THIS.BuscarProdutosSimples()
        ELSE
            IF loc_lApenas AND (!EMPTY(loc_cCodMats) OR !EMPTY(loc_cCodTips))
                loc_lOk = THIS.BuscarComposicaoApenas(loc_cCodMats, loc_cCodTips, loc_nQtdIni, loc_nQtdFim)
            ELSE
                loc_lOk = THIS.BuscarComposicaoPorLinhas()
            ENDIF
            IF loc_lOk
                loc_lOk = THIS.BuscarProdutosDaComposicao()
            ENDIF
        ENDIF
        IF !loc_lOk
            RETURN .F.
        ENDIF

        *-- saldos e cursor final (produtos + saldo + indicador de estoque)
        IF !THIS.MontarCursorProdutos(loc_lComposicao)
            RETURN .F.
        ENDIF

        *-- filtro por caracteristicas marcadas (SigPrCar)
        IF !THIS.FiltrarPorCaracteristicas()
            RETURN .F.
        ENDIF

        IF !USED("cursor_4c_Produtos") OR RECCOUNT("cursor_4c_Produtos") = 0
            MsgInfo("Nenhum produto foi encontrado com as caracter" + CHR(237) + "sticas digitadas !", "")
            THIS.this_cCampoFoco = "txt_4c__produto_inicial"
            THIS.LimparCursoresConsulta()
            RETURN .F.
        ENDIF

        *-- cursor CrProdutos (lista da aba Selecao)
        IF USED("CrProdutos")
            USE IN CrProdutos
        ENDIF
        SELECT * FROM cursor_4c_Produtos INTO CURSOR CrProdutos READWRITE
        SELECT CrProdutos
        IF THIS.this_lPromo
            INDEX ON pecas + cpros TAG cpros
        ELSE
            INDEX ON cpros TAG cpros
        ENDIF
        SET ORDER TO cpros
        GO TOP

        THIS.LimparCursoresConsulta()
        IF USED("crFilOper")
            ZAP IN crFilOper
        ENDIF

        THIS.this_lConsultaExecutada = .T.
        RETURN .T.
    ENDPROC

    *==========================================================================
    * LimparCursoresConsulta - fecha os cursores temporarios da consulta
    *==========================================================================
    PROTECTED PROCEDURE LimparCursoresConsulta()
        LOCAL loc_nI, loc_aTmp[12]

        loc_aTmp[1]  = "cursor_4c_Pros"
        loc_aTmp[2]  = "cursor_4c_Pros1"
        loc_aTmp[3]  = "cursor_4c_Pros2"
        loc_aTmp[4]  = "cursor_4c_Compos"
        loc_aTmp[5]  = "cursor_4c_CompoQ"
        loc_aTmp[6]  = "cursor_4c_LinhasComp"
        loc_aTmp[7]  = "cursor_4c_EstSaldo"
        loc_aTmp[8]  = "cursor_4c_ListaPros"
        loc_aTmp[9]  = "cursor_4c_Produtos"
        loc_aTmp[10] = "cursor_4c_ProdTmp"
        loc_aTmp[11] = "cursor_4c_Carac"
        loc_aTmp[12] = "cursor_4c_EstTmp"
        FOR loc_nI = 1 TO 12
            IF USED(loc_aTmp[loc_nI])
                USE IN (loc_aTmp[loc_nI])
            ENDIF
        ENDFOR
        RETURN .T.
    ENDPROC

    *==========================================================================
    * PreSelecionarOperacoes - legado: "Operacoes Pre-Selecionadas". Quando ha
    * tipo/operacao + periodo (ou conta), busca as movimentacoes (SigMvCab) e
    * guarda as chaves EmpDopNums em crFilOper. Retorna 1 = segue, 0 = nada
    * encontrado (aviso ja exibido), -1 = erro.
    *==========================================================================
    PROTECTED PROCEDURE PreSelecionarOperacoes()
        LOCAL loc_nRet, loc_lSelTpOpe, loc_cTpOpe, loc_cSQL, loc_cCampoData, loc_cCaixa, loc_nRes

        loc_nRet = 1
        IF !USED("crFilOper")
            CREATE CURSOR crFilOper (EmpDopNums C(29))
        ENDIF

        loc_lSelTpOpe = .F.
        IF USED("crSigCdTom")
            SELECT crSigCdTom
            LOCATE FOR Selec = 1
            loc_lSelTpOpe = !EOF("crSigCdTom")
            GO TOP IN crSigCdTom
        ENDIF

        IF THIS.this_nOperacaoItens = 0 AND RECCOUNT("crFilOper") <= 0 AND ;
           (loc_lSelTpOpe OR !EMPTY(THIS.this_cOperacao)) AND ;
           (!EMPTY(THIS.this_dDataInicial) OR !EMPTY(THIS.this_cContaOperacao))

            loc_cTpOpe = THIS.MontaStrTpOpe()
            loc_cCaixa = "CASE WHEN b.Opers = 1 THEN a.ContaOs ELSE a.ContaDs END"

            loc_cSQL = "SELECT DISTINCT a.empdopnums AS empdopnums " + ;
                "FROM SigMvCab a, SigCdCli c, SigCdOpe b WHERE 0 = 0"
            IF !EMPTY(THIS.this_cOperacao)
                loc_cSQL = loc_cSQL + " AND a.Dopes = " + EscaparSQL(ALLTRIM(THIS.this_cOperacao))
            ENDIF
            IF !EMPTY(THIS.this_dDataInicial)
                loc_cCampoData = IIF(THIS.this_nTipoData = 2, "a.PrazoEnts", "a.Datas")
                loc_cSQL = loc_cSQL + " AND " + loc_cCampoData + " BETWEEN " + ;
                    THIS.LiteralDataSQL(THIS.this_dDataInicial, "") + " AND " + ;
                    THIS.LiteralDataSQL(THIS.this_dDataFinal, "23:59:59")
            ENDIF
            IF !EMPTY(THIS.this_cEmpresaOperas)
                loc_cSQL = loc_cSQL + " AND a.Emps = " + EscaparSQL(ALLTRIM(THIS.this_cEmpresaOperas))
            ENDIF
            loc_cSQL = loc_cSQL + " AND b.Dopes = a.Dopes"
            IF !EMPTY(loc_cTpOpe)
                loc_cSQL = loc_cSQL + " AND b.TipoOps IN " + loc_cTpOpe
            ENDIF
            loc_cSQL = loc_cSQL + " AND " + loc_cCaixa + " = c.Iclis"
            IF !EMPTY(THIS.this_cContaOperacao)
                loc_cSQL = loc_cSQL + " AND " + loc_cCaixa + " = " + EscaparSQL(ALLTRIM(THIS.this_cContaOperacao))
            ENDIF

            IF USED("cursor_4c_TprMvCab")
                USE IN cursor_4c_TprMvCab
            ENDIF
            loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TprMvCab")
            IF loc_nRes < 1
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao consultar as opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
                    THIS.this_cMensagemErro, "Erro SQL")
                loc_nRet = -1
            ELSE
                SELECT cursor_4c_TprMvCab
                SCAN
                    INSERT INTO crFilOper (EmpDopNums) VALUES (cursor_4c_TprMvCab.empdopnums)
                ENDSCAN
                USE IN cursor_4c_TprMvCab
                IF RECCOUNT("crFilOper") <= 0
                    MsgInfo("Nenhum produto foi encontrado com as caracter" + CHR(237) + "sticas digitadas !", "")
                    THIS.this_cCampoFoco = "txt_4c__produto_inicial"
                    loc_nRet = 0
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_nRet
    ENDPROC

    *==========================================================================
    * AjustarFaixaVenda - legado: faixa de valor do grupo (getFxPreco) amplia a
    * faixa de venda informada quando for mais larga
    *==========================================================================
    PROTECTED PROCEDURE AjustarFaixaVenda()
        LOCAL loc_lOk, loc_cSQL, loc_nRes

        loc_lOk = .T.
        IF !EMPTY(THIS.this_cFaixaPreco)
            loc_cSQL = "SELECT b.Descrs, b.FaixaIs, b.FaixaFs FROM SigCdPpc a, SigCdPpi b " + ;
                "WHERE a.Codigos = " + EscaparSQL(ALLTRIM(THIS.this_cCodGrupo)) + ;
                " AND a.cIdChaves = b.FkChaves AND b.Descrs = " + EscaparSQL(ALLTRIM(THIS.this_cFaixaPreco))
            IF USED("cursor_4c_FaixaTmp")
                USE IN cursor_4c_FaixaTmp
            ENDIF
            loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_FaixaTmp")
            IF loc_nRes < 1
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao consultar a faixa de valor:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
                loc_lOk = .F.
            ELSE
                SELECT cursor_4c_FaixaTmp
                GO TOP
                IF !EOF()
                    IF cursor_4c_FaixaTmp.FaixaIs < THIS.this_nVendaInicial OR EMPTY(THIS.this_nVendaInicial)
                        THIS.this_nVendaInicial = cursor_4c_FaixaTmp.FaixaIs
                    ENDIF
                    IF cursor_4c_FaixaTmp.FaixaFs > THIS.this_nVendaFinal OR EMPTY(THIS.this_nVendaFinal)
                        THIS.this_nVendaFinal = cursor_4c_FaixaTmp.FaixaFs
                    ENDIF
                ENDIF
                USE IN cursor_4c_FaixaTmp
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * ValidarFiltroConsulta - consistencias do cmd_consulta.Click (mesma ordem e
    * mesmas mensagens do legado). this_cCampoFoco recebe o controle a focar.
    *==========================================================================
    PROTECTED PROCEDURE ValidarFiltroConsulta()
        LOCAL loc_cProI, loc_cProF, loc_cMsg, loc_cFoco, loc_cFinI, loc_cFinF

        loc_cMsg  = ""
        loc_cFoco = ""
        loc_cProI = ALLTRIM(THIS.this_cProdutoInicial)
        loc_cProF = ALLTRIM(THIS.this_cProdutoFinal)
        loc_cFinI = PADR(ALLTRIM(THIS.this_cModeloInicial), 3)
        loc_cFinF = PADR(ALLTRIM(THIS.this_cModeloFinal), 3)

        DO CASE
            CASE !EMPTY(loc_cProI) AND EMPTY(loc_cProF)
                loc_cMsg  = "Refer" + CHR(234) + "ncia Final do Produto Inv" + CHR(225) + "lida!!!"
                loc_cFoco = "txt_4c__produto_final"
            CASE !EMPTY(loc_cProF) AND EMPTY(loc_cProI)
                loc_cMsg  = "Refer" + CHR(234) + "ncia Inicial do Produto Inv" + CHR(225) + "lida!!!"
                loc_cFoco = "txt_4c__produto_inicial"
            CASE !EMPTY(loc_cProI) AND !EMPTY(loc_cProF) AND loc_cProI > loc_cProF
                loc_cMsg  = "Refer" + CHR(234) + "ncia Inicial do Produto Maior Que a Final!!!"
                loc_cFoco = "txt_4c__produto_inicial"
            CASE (!EMPTY(THIS.this_nVendaInicial) OR !EMPTY(THIS.this_nVendaFinal)) AND ;
                 THIS.this_nVendaFinal < THIS.this_nVendaInicial
                loc_cMsg  = "Pre" + CHR(231) + "o de venda inv" + CHR(225) + "lido !"
                loc_cFoco = "txt_4c__venda_inicial"
            CASE (!EMPTY(THIS.this_nCustoInicial) OR !EMPTY(THIS.this_nCustoFinal)) AND ;
                 THIS.this_nCustoFinal < THIS.this_nCustoInicial
                loc_cMsg  = "Pre" + CHR(231) + "o de custo inv" + CHR(225) + "lido !"
                loc_cFoco = "txt_4c__custo_inicial"
            CASE (!EMPTY(THIS.this_nEstimadoInicial) OR !EMPTY(THIS.this_nEstimadoFinal)) AND ;
                 THIS.this_nEstimadoFinal < THIS.this_nEstimadoInicial
                loc_cMsg  = "Valor estimado inv" + CHR(225) + "lido !"
                loc_cFoco = "txt_4c__estimado_inicial"
            CASE (!EMPTY(THIS.this_nPesoInicial) OR !EMPTY(THIS.this_nPesoFinal)) AND ;
                 THIS.this_nPesoFinal < THIS.this_nPesoInicial
                loc_cMsg  = "Peso inv" + CHR(225) + "lido !"
                loc_cFoco = "txt_4c__peso_inicial"
            CASE (!EMPTY(THIS.this_cLinhaInicial) OR !EMPTY(THIS.this_cLinhaFinal)) AND ;
                 ALLTRIM(THIS.this_cLinhaFinal) < ALLTRIM(THIS.this_cLinhaInicial)
                loc_cMsg  = "Linha de produto inv" + CHR(225) + "lida !"
                loc_cFoco = "txt_4c_Lin"
            CASE (!EMPTY(loc_cFinI) OR !EMPTY(loc_cFinF)) AND loc_cFinF < loc_cFinI
                loc_cMsg  = "Modelo de Produto Inv" + CHR(225) + "lido!!!"
                loc_cFoco = "txt_4c_CodFinP"
            CASE !EMPTY(THIS.this_dAlteracaoInicial) AND !EMPTY(THIS.this_dAlteracaoFinal) AND ;
                 THIS.this_dAlteracaoInicial > THIS.this_dAlteracaoFinal
                *-- (o legado comparava tambem com a data final VAZIA, o que tornava
                *-- inalcancavel o ramo "final vazia = inicial" logo abaixo; aqui a
                *-- comparacao so vale com as duas datas preenchidas)
                loc_cMsg  = "A Data de Altera" + CHR(231) + CHR(227) + "o Inicial N" + CHR(227) + ;
                    "o Pode Ser Maior Que a Final!!!"
                loc_cFoco = "txt_4c_DtAltI"
        ENDCASE

        IF EMPTY(loc_cMsg)
            IF EMPTY(THIS.this_dAlteracaoFinal) AND !EMPTY(THIS.this_dAlteracaoInicial)
                THIS.this_dAlteracaoFinal = THIS.this_dAlteracaoInicial
            ENDIF
            IF !EMPTY(THIS.this_dAlteracaoFinal) AND EMPTY(THIS.this_dAlteracaoInicial)
                THIS.this_dAlteracaoInicial = THIS.this_dAlteracaoFinal
            ENDIF
        ELSE
            THIS.this_cMensagemErro = loc_cMsg
            THIS.this_cCampoFoco    = loc_cFoco
            MsgAviso(loc_cMsg, "Aten" + CHR(231) + CHR(227) + "o!!!")
        ENDIF

        RETURN EMPTY(loc_cMsg)
    ENDPROC

    *==========================================================================
    * TemCriterioConsulta - .F. quando NENHUM criterio do filtro foi informado
    * (a mesma lista do IF de "Nenhum criterio de pesquisa informado")
    *==========================================================================
    PROTECTED PROCEDURE TemCriterioConsulta(par_lComposicao)
        LOCAL loc_lVazio

        *-- (varios blocos curtos: um unico comando gigante gera .fxp invalido)
        loc_lVazio = (EMPTY(ALLTRIM(THIS.this_cDescricao)) AND EMPTY(THIS.this_cProdutoInicial) AND ;
            EMPTY(THIS.this_cProdutoFinal) AND EMPTY(THIS.this_cCodGrupo) AND EMPTY(THIS.this_cDscGrupo) AND ;
            EMPTY(THIS.this_cCodSubGrupo) AND EMPTY(THIS.this_cCodFornecedor))
        loc_lVazio = (loc_lVazio AND EMPTY(THIS.this_cRefFornecedor) AND EMPTY(THIS.this_cRefFornecedorFim) AND ;
            THIS.this_nCustoInicial = 0 AND THIS.this_nCustoFinal = 0 AND EMPTY(THIS.this_cMoedaCusto) AND ;
            THIS.this_nVendaInicial = 0 AND THIS.this_nVendaFinal = 0 AND EMPTY(THIS.this_cMoedaVenda))
        loc_lVazio = (loc_lVazio AND THIS.this_nEstimadoInicial = 0 AND THIS.this_nEstimadoFinal = 0 AND ;
            EMPTY(THIS.this_cMoedaEstimado) AND THIS.this_nPesoInicial = 0 AND THIS.this_nPesoFinal = 0 AND ;
            EMPTY(THIS.this_cLinhaInicial) AND EMPTY(THIS.this_cLinhaFinal) AND EMPTY(THIS.this_cColecaoInicial) AND ;
            EMPTY(THIS.this_cColecaoFinal))
        loc_lVazio = (loc_lVazio AND EMPTY(THIS.this_dAlteracaoInicial) AND EMPTY(THIS.this_dAlteracaoFinal) AND ;
            EMPTY(THIS.this_cPromocao) AND EMPTY(THIS.this_cOperacao) AND THIS.this_nOperacaoItens = 0 AND ;
            EMPTY(THIS.this_cGrandeGrupo) AND !par_lComposicao AND EMPTY(THIS.this_cCor) AND ;
            EMPTY(THIS.this_cTamanho) AND EMPTY(THIS.this_cListaPrecos) AND EMPTY(THIS.this_cEquivalente))
        loc_lVazio = (loc_lVazio AND EMPTY(THIS.this_cDescritivo) AND EMPTY(THIS.this_cCategoria) AND ;
            EMPTY(THIS.this_cModeloInicial) AND EMPTY(THIS.this_cModeloFinal) AND ;
            EMPTY(THIS.this_cClassificacao) AND EMPTY(THIS.this_cEmpresa) AND EMPTY(THIS.this_cGrupoConta) AND ;
            EMPTY(THIS.this_cConta) AND EMPTY(THIS.this_cDescCompleta))
        loc_lVazio = (loc_lVazio AND EMPTY(THIS.this_nDimProfundidade) AND EMPTY(THIS.this_nDimAltura) AND ;
            EMPTY(THIS.this_nDimComprimento) AND EMPTY(THIS.this_cLocalizacao) AND THIS.this_nProdutoWeb = 5 AND ;
            THIS.this_nDePor = 2 AND EMPTY(THIS.this_cPedraPrincipal) AND EMPTY(THIS.this_cConjunto) AND ;
            EMPTY(THIS.this_cCodMacro) AND THIS.this_nOff = 0)
        IF loc_lVazio AND USED("crFilOper")
            loc_lVazio = (RECCOUNT("crFilOper") = 0)
        ENDIF

        RETURN !loc_lVazio
    ENDPROC

    *==========================================================================
    * ConstruirSQLProdutos - monta os fragmentos do SQL de SigCdPro a partir do
    * filtro (lcWhere1/lcWhereFpro*/WhereEst do legado). Valores vao inline.
    *==========================================================================
    PROTECTED PROCEDURE ConstruirSQLProdutos()
        LOCAL loc_cProI, loc_cProF, loc_cWhere, loc_cFor, loc_cGrp, loc_cRefI, loc_cRefF, loc_nTpRef
        LOCAL loc_cFinI, loc_cFinF, loc_cSubQ, loc_cOpe, loc_cOpeItem, loc_cEdns, loc_lOperacao
        LOCAL loc_cQtd, loc_cPag, loc_cCampoData

        loc_cProI = ALLTRIM(THIS.this_cProdutoInicial)
        loc_cProF = ALLTRIM(THIS.this_cProdutoFinal)
        IF EMPTY(loc_cProF)
            loc_cProF = REPLICATE(CHR(254), 10)
        ENDIF
        loc_cFor   = ALLTRIM(THIS.this_cCodFornecedor)
        loc_cGrp   = ALLTRIM(THIS.this_cCodGrupo)
        loc_nTpRef = THIS.this_nTipoRefFornec
        loc_cRefI  = ALLTRIM(THIS.this_cRefFornecedor)
        IF loc_nTpRef = 1
            loc_cRefI = UPPER(loc_cRefI)
        ENDIF
        loc_cRefF = IIF(loc_nTpRef = 3, loc_cRefI, ALLTRIM(THIS.this_cRefFornecedorFim))
        loc_cFinI = PADR(ALLTRIM(THIS.this_cModeloInicial), 3)
        loc_cFinF = PADR(ALLTRIM(THIS.this_cModeloFinal), 3)

        THIS.this_lPromo      = !EMPTY(THIS.this_cPromocao)
        THIS.this_cSqlFpro1   = ""
        THIS.this_cSqlFpro2   = ""
        THIS.this_cSqlFproTB1 = ""
        THIS.this_cSqlFproTB2 = ""
        THIS.this_cSqlEst     = ""

        *-- condicoes comuns de SigCdPro
        loc_cWhere = "a.cpros BETWEEN " + EscaparSQL(loc_cProI) + " AND " + EscaparSQL(loc_cProF) + " "
        DO CASE
            CASE THIS.this_nImagem = 1
                loc_cWhere = loc_cWhere + " AND NOT a.FigJpgs IS NULL "
            CASE THIS.this_nImagem = 2
                loc_cWhere = loc_cWhere + " AND a.FigJpgs IS NULL "
        ENDCASE
        IF !EMPTY(THIS.this_cDescricao)
            loc_cWhere = loc_cWhere + " AND a.dpros LIKE " + EscaparSQL("%" + ALLTRIM(THIS.this_cDescricao) + "%") + " "
        ENDIF
        IF !EMPTY(THIS.this_cDescritivo)
            loc_cWhere = loc_cWhere + " AND a.dpro2s LIKE " + EscaparSQL("%" + ALLTRIM(THIS.this_cDescritivo) + "%") + " "
        ENDIF

        *-- fornecedor / referencia: produtos FORA de SigPrFnc (a.ifors/a.reffs) e,
        *-- em ramos UNION, os que estao em SigPrFnc (fornecedores adicionais)
        IF !EMPTY(loc_cFor) AND !EMPTY(loc_cGrp) AND loc_nTpRef = 2 AND ;
           !EMPTY(loc_cRefI) AND !EMPTY(loc_cRefF) AND loc_cRefI == loc_cRefF
            THIS.this_cSqlFpro1 = " AND a.ifors = " + EscaparSQL(loc_cFor) + ;
                " AND a.reffs = " + EscaparSQL(loc_cRefI) + " AND a.cgrus = " + EscaparSQL(loc_cGrp) + ;
                " AND a.cpros NOT IN (SELECT xa.Cpros FROM SigPrFnc xa WHERE xa.Ifors = " + EscaparSQL(loc_cFor) + ;
                " AND xa.Reffs = " + EscaparSQL(loc_cRefI) + ") "
            THIS.this_cSqlFproTB1 = " AND a.cpros IN (SELECT xa.Cpros FROM SigPrFnc xa WHERE xa.Ifors = " + ;
                EscaparSQL(loc_cFor) + " AND xa.Reffs = " + EscaparSQL(loc_cRefI) + ") "
        ELSE
            IF !EMPTY(loc_cFor)
                THIS.this_cSqlFpro1 = " AND a.ifors = " + EscaparSQL(loc_cFor) + ;
                    " AND a.cpros NOT IN (SELECT xa.Cpros FROM SigPrFnc xa WHERE xa.Ifors = " + EscaparSQL(loc_cFor) + ") "
                THIS.this_cSqlFproTB1 = " AND a.cpros IN (SELECT xa.Cpros FROM SigPrFnc xa WHERE xa.Ifors = " + ;
                    EscaparSQL(loc_cFor) + ") "
            ENDIF

            IF loc_nTpRef = 1
                IF !EMPTY(loc_cRefI)
                    loc_cSubQ = "UPPER(reffs) LIKE " + EscaparSQL("%" + loc_cRefI + "%")
                    THIS.this_cSqlFpro2 = " AND UPPER(a.reffs) LIKE " + EscaparSQL("%" + loc_cRefI + "%") + ;
                        " AND a.Cpros NOT IN (SELECT Cpros FROM SigPrFnc WHERE " + loc_cSubQ + ") "
                    THIS.this_cSqlFproTB2 = " AND a.Cpros IN (SELECT Cpros FROM SigPrFnc WHERE " + loc_cSubQ + ") "
                ENDIF
            ELSE
                DO CASE
                    CASE !EMPTY(loc_cRefI) AND !EMPTY(loc_cRefF) AND loc_cRefI == loc_cRefF
                        loc_cSubQ = "Reffs = " + EscaparSQL(loc_cRefI)
                        THIS.this_cSqlFpro2 = " AND a.Reffs = " + EscaparSQL(loc_cRefI) + ;
                            " AND a.cpros NOT IN (SELECT Cpros FROM SigPrFnc WHERE " + loc_cSubQ + ") "
                        THIS.this_cSqlFproTB2 = " AND a.cpros IN (SELECT Cpros FROM SigPrFnc WHERE " + loc_cSubQ + ") "
                    CASE !EMPTY(loc_cRefI) AND !EMPTY(loc_cRefF)
                        loc_cSubQ = "Reffs BETWEEN " + EscaparSQL(loc_cRefI) + " AND " + EscaparSQL(loc_cRefF)
                        THIS.this_cSqlFpro2 = " AND a.Reffs BETWEEN " + EscaparSQL(loc_cRefI) + " AND " + EscaparSQL(loc_cRefF) + ;
                            " AND a.cpros NOT IN (SELECT Cpros FROM SigPrFnc WHERE " + loc_cSubQ + ") "
                        THIS.this_cSqlFproTB2 = " AND a.cpros IN (SELECT Cpros FROM SigPrFnc WHERE " + loc_cSubQ + ") "
                    CASE EMPTY(loc_cRefI) AND !EMPTY(loc_cRefF)
                        loc_cSubQ = "Reffs <= " + EscaparSQL(loc_cRefF)
                        THIS.this_cSqlFpro2 = " AND a.Reffs <= " + EscaparSQL(loc_cRefF) + ;
                            " AND a.cpros NOT IN (SELECT Cpros FROM SigPrFnc WHERE " + loc_cSubQ + ") "
                        THIS.this_cSqlFproTB2 = " AND a.cpros IN (SELECT Cpros FROM SigPrFnc WHERE " + loc_cSubQ + ") "
                    CASE !EMPTY(loc_cRefI) AND EMPTY(loc_cRefF)
                        loc_cSubQ = "Reffs >= " + EscaparSQL(loc_cRefI)
                        THIS.this_cSqlFpro2 = " AND a.Reffs >= " + EscaparSQL(loc_cRefI) + ;
                            " AND a.cpros NOT IN (SELECT Cpros FROM SigPrFnc WHERE " + loc_cSubQ + ") "
                        THIS.this_cSqlFproTB2 = " AND a.cpros IN (SELECT Cpros FROM SigPrFnc WHERE " + loc_cSubQ + ") "
                ENDCASE
            ENDIF
            IF !EMPTY(loc_cGrp)
                loc_cWhere = loc_cWhere + " AND a.cgrus = " + EscaparSQL(loc_cGrp) + " "
            ENDIF
        ENDIF

        IF !EMPTY(THIS.this_cCodSubGrupo)
            loc_cWhere = loc_cWhere + " AND a.sgrus = " + EscaparSQL(ALLTRIM(THIS.this_cCodSubGrupo)) + " "
        ENDIF
        IF !EMPTY(THIS.this_cGrandeGrupo)
            loc_cWhere = loc_cWhere + " AND a.mercs = " + EscaparSQL(ALLTRIM(THIS.this_cGrandeGrupo)) + " "
        ENDIF
        IF !EMPTY(THIS.this_cMoedaCusto)
            loc_cWhere = loc_cWhere + " AND a.moecusfs = " + EscaparSQL(ALLTRIM(THIS.this_cMoedaCusto)) + " "
        ENDIF
        IF !EMPTY(THIS.this_cMoedaVenda)
            loc_cWhere = loc_cWhere + " AND a.moevs = " + EscaparSQL(ALLTRIM(THIS.this_cMoedaVenda)) + " "
        ENDIF
        IF !EMPTY(THIS.this_cMoedaEstimado)
            loc_cWhere = loc_cWhere + " AND a.moedas = " + EscaparSQL(ALLTRIM(THIS.this_cMoedaEstimado)) + " "
        ENDIF
        IF !EMPTY(THIS.this_cPedraPrincipal)
            loc_cWhere = loc_cWhere + " AND a.Cpros IN (SELECT Cpros FROM SigPrCpo WHERE CGrus IN " + ;
                "(SELECT CGrus FROM SigCdGrp WHERE DGrus = " + EscaparSQL(ALLTRIM(THIS.this_cPedraPrincipal)) + ;
                ") AND CompoPrinc = 'S') "
        ENDIF
        IF !EMPTY(THIS.this_cLinhaFinal)
            loc_cWhere = loc_cWhere + " AND a.linhas BETWEEN " + EscaparSQL(ALLTRIM(THIS.this_cLinhaInicial)) + ;
                " AND " + EscaparSQL(ALLTRIM(THIS.this_cLinhaFinal)) + " "
        ENDIF
        IF !EMPTY(THIS.this_cColecaoFinal)
            loc_cWhere = loc_cWhere + " AND a.colecoes BETWEEN " + EscaparSQL(ALLTRIM(THIS.this_cColecaoInicial)) + ;
                " AND " + EscaparSQL(ALLTRIM(THIS.this_cColecaoFinal)) + " "
        ENDIF
        IF !EMPTY(THIS.this_nCustoFinal)
            loc_cWhere = loc_cWhere + " AND a.custofs BETWEEN " + FormatarNumeroSQL(THIS.this_nCustoInicial, 2) + ;
                " AND " + FormatarNumeroSQL(THIS.this_nCustoFinal, 2) + " "
        ENDIF
        IF !EMPTY(THIS.this_nVendaFinal)
            loc_cWhere = loc_cWhere + " AND a.pvens BETWEEN " + FormatarNumeroSQL(THIS.this_nVendaInicial, 2) + ;
                " AND " + FormatarNumeroSQL(THIS.this_nVendaFinal, 2) + " "
        ENDIF
        IF !EMPTY(THIS.this_nEstimadoFinal)
            loc_cWhere = loc_cWhere + " AND a.valors BETWEEN " + FormatarNumeroSQL(THIS.this_nEstimadoInicial, 2) + ;
                " AND " + FormatarNumeroSQL(THIS.this_nEstimadoFinal, 2) + " "
        ENDIF
        IF !EMPTY(THIS.this_nPesoFinal)
            loc_cWhere = loc_cWhere + " AND a.pesoms BETWEEN " + FormatarNumeroSQL(THIS.this_nPesoInicial, 2) + ;
                " AND " + FormatarNumeroSQL(THIS.this_nPesoFinal, 2) + " "
        ENDIF
        DO CASE
            CASE THIS.this_nSituacao = 2
                loc_cWhere = loc_cWhere + " AND a.situas = 2 "
            CASE THIS.this_nSituacao = 3
                *-- Ambos: sem filtro
            OTHERWISE
                loc_cWhere = loc_cWhere + " AND (a.situas = 1 OR a.situas = 0) "
        ENDCASE
        IF !EMPTY(THIS.this_cCor)
            loc_cWhere = loc_cWhere + " AND a.CodCors = " + EscaparSQL(ALLTRIM(THIS.this_cCor)) + " "
        ENDIF
        IF !EMPTY(THIS.this_cCategoria)
            loc_cWhere = loc_cWhere + " AND a.Categoria = " + EscaparSQL(ALLTRIM(THIS.this_cCategoria)) + " "
        ENDIF
        IF !EMPTY(THIS.this_cLocalizacao)
            loc_cWhere = loc_cWhere + " AND a.Locals = " + EscaparSQL(ALLTRIM(THIS.this_cLocalizacao)) + " "
        ENDIF
        IF !EMPTY(THIS.this_cEquivalente)
            loc_cWhere = loc_cWhere + " AND (a.cproeqs = " + EscaparSQL(ALLTRIM(THIS.this_cEquivalente)) + ;
                " OR a.Cpros = " + EscaparSQL(ALLTRIM(THIS.this_cEquivalente)) + ") "
        ENDIF
        IF !EMPTY(THIS.this_cClassificacao)
            loc_cWhere = loc_cWhere + " AND a.cClass = " + EscaparSQL(ALLTRIM(THIS.this_cClassificacao)) + " "
        ENDIF
        IF THIS.this_nProdutoWeb <> 5
            loc_cWhere = loc_cWhere + " AND a.ProdWebs = " + FormatarNumeroSQL(THIS.this_nProdutoWeb, 0) + " "
        ENDIF
        DO CASE
            CASE THIS.this_nDePor = 1
                loc_cWhere = loc_cWhere + " AND a.PrecoDe <> 0 "
            CASE THIS.this_nDePor = 3
                loc_cWhere = loc_cWhere + " AND a.PrecoDe = 0 "
        ENDCASE
        IF !EMPTY(loc_cFinI)
            loc_cWhere = loc_cWhere + " AND a.CodFinP BETWEEN " + EscaparSQL(loc_cFinI) + " AND " + EscaparSQL(loc_cFinF) + " "
        ENDIF
        IF !EMPTY(THIS.this_cDescCompleta)
            loc_cWhere = loc_cWhere + " AND a.dpro3s LIKE " + EscaparSQL("%" + ALLTRIM(THIS.this_cDescCompleta) + "%") + " "
        ENDIF
        IF !EMPTY(THIS.this_nDimProfundidade)
            loc_cWhere = loc_cWhere + " AND a.TamPs = " + FormatarNumeroSQL(THIS.this_nDimProfundidade, 2) + " "
        ENDIF
        IF !EMPTY(THIS.this_nDimAltura)
            loc_cWhere = loc_cWhere + " AND a.TamHs = " + FormatarNumeroSQL(THIS.this_nDimAltura, 2) + " "
        ENDIF
        IF !EMPTY(THIS.this_nDimComprimento)
            loc_cWhere = loc_cWhere + " AND a.TamLs = " + FormatarNumeroSQL(THIS.this_nDimComprimento, 2) + " "
        ENDIF
        IF !EMPTY(THIS.this_cConjunto)
            loc_cWhere = loc_cWhere + " AND a.Conjunts = " + EscaparSQL(ALLTRIM(THIS.this_cConjunto)) + " "
        ENDIF
        IF !EMPTY(THIS.this_cCodMacro)
            loc_cWhere = loc_cWhere + " AND a.CodMacro = " + EscaparSQL(ALLTRIM(THIS.this_cCodMacro)) + " "
        ENDIF
        IF !EMPTY(THIS.this_nOff)
            loc_cWhere = loc_cWhere + " AND a.ProdOff = 1 "
        ENDIF
        IF !fChecaAcesso("SIGOPCGP", "SEMCONSUL")
            loc_cWhere = loc_cWhere + " AND NOT a.SemConsulta = 1 "
        ENDIF
        IF !EMPTY(THIS.this_dAlteracaoInicial) AND !EMPTY(THIS.this_dAlteracaoFinal)
            loc_cCampoData = IIF(THIS.this_nTipoDataCadastro = 1, "a.Datas", "a.Dtincs")
            loc_cWhere = loc_cWhere + " AND " + loc_cCampoData + " BETWEEN " + ;
                THIS.LiteralDataSQL(THIS.this_dAlteracaoInicial, "") + " AND " + ;
                THIS.LiteralDataSQL(THIS.this_dAlteracaoFinal, "23:59:59") + " "
        ENDIF
        THIS.this_cSqlBase = loc_cWhere

        *-- FROM e condicoes principais (promocao / operacao / grande grupo)
        THIS.this_cSqlFrom = "FROM SigCdPro a "
        THIS.this_cSqlCond = loc_cWhere
        loc_lOperacao = ((!EMPTY(THIS.this_cOperacao) AND !EMPTY(THIS.this_nOperacaoItens)) OR ;
            (USED("crFilOper") AND RECCOUNT("crFilOper") > 0))

        IF THIS.this_lPromo
            *-- (o legado zerava o WHERE quando havia lista de precos junto com a
            *-- promocao, deixando o SQL invalido; a lista de precos nao filtra produtos)
            THIS.this_cSqlFrom = "FROM SigCdPro a INNER JOIN SigPrPmi p ON p.cpros = a.cpros "
            IF !EMPTY(THIS.this_cGrandeGrupo)
                THIS.this_cSqlFrom = THIS.this_cSqlFrom + " RIGHT JOIN SigCdGrp g ON a.cgrus = g.cgrus "
            ENDIF
            THIS.this_cSqlCond = "p.promos = " + EscaparSQL(ALLTRIM(THIS.this_cPromocao)) + " AND " + loc_cWhere
        ELSE
            IF loc_lOperacao
                THIS.this_cSqlFrom = "FROM SigCdPro a INNER JOIN SigMvItn e ON a.cpros = e.cpros " + ;
                    "INNER JOIN SigMvCab x ON x.EmpDopNums = e.EmpDopNums "
                loc_cQtd = ""
                DO CASE
                    CASE THIS.this_nOpcaoOperacao = 1
                        loc_cQtd = " AND ((e.Qtds - e.QtBaixas) <> 0) "
                    CASE THIS.this_nOpcaoOperacao = 2
                        loc_cQtd = " AND ((e.Qtds - e.QtBaixas) = 0) "
                ENDCASE
                loc_cPag = ""
                DO CASE
                    CASE THIS.this_nOpcaoPagamento = 1
                        loc_cPag = " AND x.ChkPagos = 1 "
                    CASE THIS.this_nOpcaoPagamento = 2
                        loc_cPag = " AND x.ChkPagos = 0 "
                ENDCASE
                IF !USED("crFilOper") OR RECCOUNT("crFilOper") <= 0
                    loc_cOpe     = PADR(ALLTRIM(THIS.this_cOperacao), 20)
                    loc_cOpeItem = STR(THIS.this_nOperacaoItens, 6)
                    IF EMPTY(THIS.this_cEmpresaOperas)
                        THIS.this_cSqlCond = "e.Dopes = " + EscaparSQL(loc_cOpe) + " AND e.Numes = " + ;
                            FormatarNumeroSQL(THIS.this_nOperacaoItens, 0) + " " + loc_cQtd + loc_cPag + " AND " + loc_cWhere
                    ELSE
                        *-- chave POSICIONAL: Emps(3) + Dopes(20) + Numes(6)
                        THIS.this_cSqlCond = "e.EmpDopNums = " + ;
                            EscaparSQL(PADR(ALLTRIM(THIS.this_cEmpresaOperas), 3) + loc_cOpe + loc_cOpeItem) + ;
                            " " + loc_cQtd + loc_cPag + " AND " + loc_cWhere
                    ENDIF
                ELSE
                    loc_cEdns = "("
                    SELECT crFilOper
                    SCAN
                        loc_cEdns = loc_cEdns + IIF(LEN(loc_cEdns) > 1, ",", "") + CHR(39) + crFilOper.EmpDopNums + CHR(39)
                    ENDSCAN
                    GO TOP IN crFilOper
                    loc_cEdns = loc_cEdns + ")"
                    THIS.this_cSqlCond = "e.EmpDopNums IN " + loc_cEdns + " " + loc_cQtd + loc_cPag + " AND " + loc_cWhere
                ENDIF
            ELSE
                IF !EMPTY(THIS.this_cGrandeGrupo)
                    THIS.this_cSqlFrom = "FROM SigCdPro a RIGHT JOIN SigCdGrp g ON a.cgrus = g.cgrus "
                ENDIF
            ENDIF
        ENDIF

        *-- filtro da aba Estoque (empresa / grupo / conta / tamanho)
        IF !EMPTY(THIS.this_cEmpresa) OR !EMPTY(THIS.this_cGrupoConta) OR !EMPTY(THIS.this_cConta) OR !EMPTY(THIS.this_cTamanho)
            THIS.this_cSqlFrom = THIS.this_cSqlFrom + "INNER JOIN SigMvEst t ON t.cPros = a.cPros "
            THIS.this_cSqlEst = " AND t.Sqtds > 0 "
            IF !EMPTY(THIS.this_cEmpresa)
                THIS.this_cSqlEst = THIS.this_cSqlEst + " AND t.Emps = " + EscaparSQL(ALLTRIM(THIS.this_cEmpresa)) + " "
            ENDIF
            IF !EMPTY(THIS.this_cGrupoConta)
                THIS.this_cSqlEst = THIS.this_cSqlEst + " AND t.Grupos = " + EscaparSQL(ALLTRIM(THIS.this_cGrupoConta)) + " "
            ENDIF
            IF !EMPTY(THIS.this_cConta)
                THIS.this_cSqlEst = THIS.this_cSqlEst + " AND t.Estos = " + EscaparSQL(ALLTRIM(THIS.this_cConta)) + " "
            ENDIF
            IF !EMPTY(THIS.this_cTamanho)
                THIS.this_cSqlEst = THIS.this_cSqlEst + " AND t.CodTams = " + EscaparSQL(ALLTRIM(THIS.this_cTamanho)) + " "
            ENDIF
        ENDIF

        RETURN .T.
    ENDPROC

    *==========================================================================
    * ExecutarSQLProdutos - executa o SELECT de produtos num cursor TEMPORARIO.
    *  par_cLista     : lista 'A','B' de cpros a restringir ("" = sem restricao)
    *  par_cAlias     : alias do resultado
    *  par_lPorColecao: .T. = variante da promocao por colecao (SigPrPmv)
    *==========================================================================
    PROTECTED PROCEDURE ExecutarSQLProdutos(par_cLista, par_cAlias, par_lPorColecao)
        LOCAL loc_cSel, loc_cFrom, loc_cCond, loc_cIn, loc_cSQL, loc_cPecas, loc_nRes, loc_cTail

        loc_cSel = "SELECT a.cpros,a.dpros,a.situas,a.linhas,a.cunis,a.pesoms,a.reffs,a.obspeds," + ;
            "a.cftios,a.moevs,a.moecs,a.moepcs,a.moecusfs,a.moedas,a.cproeqs,"
        IF THIS.this_lPromo AND !par_lPorColecao
            loc_cPecas = "CAST(p.pecas AS char(10)) AS pecas"
        ELSE
            loc_cPecas = "CAST('' AS char(10)) AS pecas"
        ENDIF
        loc_cSel = loc_cSel + "a.colecoes,a.Sgrus,a.foralinha," + ;
            "CASE WHEN a.prodoff = 1 THEN 'S' ELSE 'N' END AS offs," + loc_cPecas + " "

        IF par_lPorColecao
            loc_cFrom = "FROM SigCdPro a INNER JOIN SigPrPmv p ON p.Colecoes = a.Colecoes "
            IF !EMPTY(THIS.this_cGrandeGrupo)
                loc_cFrom = loc_cFrom + " RIGHT JOIN SigCdGrp g ON a.cgrus = g.cgrus "
            ENDIF
            loc_cCond = "p.Promos = " + EscaparSQL(ALLTRIM(THIS.this_cPromocao)) + " AND " + THIS.this_cSqlBase
            loc_cTail = ""
        ELSE
            loc_cFrom = THIS.this_cSqlFrom
            loc_cCond = THIS.this_cSqlCond
            loc_cTail = THIS.this_cSqlEst
        ENDIF
        loc_cIn = IIF(EMPTY(par_cLista), "", "a.cpros IN (" + par_cLista + ") AND ")

        loc_cSQL = loc_cSel + loc_cFrom + "WHERE " + loc_cIn + loc_cCond
        loc_cSQL = loc_cSQL + THIS.this_cSqlFpro1 + THIS.this_cSqlFpro2 + loc_cTail + " "
        IF !EMPTY(THIS.this_cSqlFproTB1)
            loc_cSQL = loc_cSQL + " UNION ALL " + loc_cSel + loc_cFrom + "WHERE " + loc_cIn + loc_cCond + ;
                THIS.this_cSqlFproTB1 + " "
        ENDIF
        IF !EMPTY(THIS.this_cSqlFproTB2)
            loc_cSQL = loc_cSQL + " UNION ALL " + loc_cSel + loc_cFrom + "WHERE " + loc_cIn + loc_cCond + ;
                THIS.this_cSqlFproTB2 + " "
        ENDIF

        IF USED(par_cAlias)
            USE IN (par_cAlias)
        ENDIF
        loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, par_cAlias)
        IF loc_nRes < 1
            THIS.this_cMensagemErro = CapturarErroSQL()
            MsgErro("Erro ao consultar os produtos:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
        ENDIF

        RETURN (loc_nRes > 0 AND USED(par_cAlias))
    ENDPROC

    *==========================================================================
    * BuscarProdutosSimples - consulta sem filtro de composicao (legado: ramo
    * !llcusto). Produtos restritos as colecoes de crSigCdCol -> cursor_4c_Pros.
    *==========================================================================
    PROTECTED PROCEDURE BuscarProdutosSimples()
        LOCAL loc_lOk

        loc_lOk = THIS.ExecutarSQLProdutos("", "cursor_4c_Pros1", .F.)
        IF loc_lOk
            IF !THIS.this_lPromo
                SELECT a.* FROM cursor_4c_Pros1 a, crSigCdCol b ;
                    WHERE a.Colecoes = b.Colecoes INTO CURSOR cursor_4c_Pros READWRITE
            ELSE
                loc_lOk = THIS.ExecutarSQLProdutos("", "cursor_4c_Pros2", .T.)
                IF loc_lOk
                    SELECT a.* FROM cursor_4c_Pros1 a, crSigCdCol b WHERE a.Colecoes = b.Colecoes ;
                        UNION ALL ;
                        SELECT c.* FROM cursor_4c_Pros2 c, crSigCdCol d WHERE c.Colecoes = d.Colecoes ;
                        INTO CURSOR cursor_4c_ProdTmp READWRITE
                    SELECT DISTINCT * FROM cursor_4c_ProdTmp INTO CURSOR cursor_4c_Pros READWRITE
                ENDIF
            ENDIF
        ENDIF

        RETURN (loc_lOk AND USED("cursor_4c_Pros"))
    ENDPROC

    *==========================================================================
    * BuscarComposicaoApenas - legado: opcao "Apenas" da grade de composicao:
    * produtos cuja composicao tem SOMENTE a materia-prima/tipo informados, com
    * quantidade entre o minimo e o maximo -> cursor_4c_Compos
    *==========================================================================
    PROTECTED PROCEDURE BuscarComposicaoApenas(par_cMat, par_cTipo, par_nQtdIni, par_nQtdFim)
        LOCAL loc_cW1, loc_cW2, loc_cSQL, loc_nRes

        DO CASE
            CASE !EMPTY(par_cMat) AND !EMPTY(par_cTipo)
                loc_cW1 = "m.mats = " + EscaparSQL(par_cMat) + " AND m.Tipos = " + EscaparSQL(par_cTipo)
                loc_cW2 = "n.mats <> " + EscaparSQL(par_cMat) + " AND n.Tipos <> " + EscaparSQL(par_cTipo)
            CASE !EMPTY(par_cMat)
                loc_cW1 = "m.mats = " + EscaparSQL(par_cMat)
                loc_cW2 = "n.mats <> " + EscaparSQL(par_cMat)
            OTHERWISE
                loc_cW1 = "m.Tipos = " + EscaparSQL(par_cTipo)
                loc_cW2 = "n.Tipos <> " + EscaparSQL(par_cTipo)
        ENDCASE

        loc_cSQL = "SELECT m.cpros, m.mats, m.tipos, SUM(m.qtds) AS qtds FROM SigPrCpo m WHERE " + loc_cW1
        loc_cSQL = loc_cSQL + " AND m.qtds BETWEEN " + ALLTRIM(STR(par_nQtdIni, 10)) + " AND " + ALLTRIM(STR(par_nQtdFim, 10))
        loc_cSQL = loc_cSQL + " AND NOT EXISTS (SELECT n.cpros FROM SigPrCpo n WHERE m.cpros = n.cpros AND " + loc_cW2 + ")"
        loc_cSQL = loc_cSQL + " GROUP BY m.cpros, m.mats, m.tipos ORDER BY m.cpros"

        IF USED("cursor_4c_CompoQ")
            USE IN cursor_4c_CompoQ
        ENDIF
        loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CompoQ")
        IF loc_nRes < 1
            THIS.this_cMensagemErro = CapturarErroSQL()
            MsgErro("Erro ao consultar a composi" + CHR(231) + CHR(227) + "o:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
        ELSE
            SELECT * FROM cursor_4c_CompoQ INTO CURSOR cursor_4c_Compos READWRITE
            USE IN cursor_4c_CompoQ
        ENDIF

        RETURN (loc_nRes > 0 AND USED("cursor_4c_Compos"))
    ENDPROC

    *==========================================================================
    * BuscarComposicaoPorLinhas - legado: cada linha da grade de composicao
    * (materia-prima / grupo / tipo + faixa de quantidade) restringe o conjunto
    * de produtos; as linhas se INTERSECTAM -> cursor_4c_Compos.
    * Tipo isolado filtra por Tipos (o legado casava por um campo de grupo vazio,
    * efeito colateral que fazia o tipo isolado nao filtrar nada).
    *==========================================================================
    PROTECTED PROCEDURE BuscarComposicaoPorLinhas()
        LOCAL loc_lOk, loc_lPrimeira, loc_cMat, loc_cTipo, loc_cGrupo, loc_nIni, loc_nFim
        LOCAL loc_cJoin, loc_cW, loc_cMatExpr, loc_cSQL, loc_nRes

        loc_lOk       = .T.
        loc_lPrimeira = .T.
        loc_cMatExpr  = "CASE WHEN RTRIM(ISNULL(a.compos, '')) = '' THEN a.mats ELSE a.compos END"

        IF USED("cursor_4c_LinhasComp")
            USE IN cursor_4c_LinhasComp
        ENDIF
        SELECT mats, Cgrus, Tipos, qtd_inicial, qtd_final FROM CsMatPrima ;
            WHERE !DELETED() INTO CURSOR cursor_4c_LinhasComp

        SELECT cursor_4c_LinhasComp
        SCAN FOR loc_lOk
            loc_cMat   = ALLTRIM(NVL(cursor_4c_LinhasComp.mats, ""))
            loc_cTipo  = ALLTRIM(NVL(cursor_4c_LinhasComp.Tipos, ""))
            loc_cGrupo = ALLTRIM(NVL(cursor_4c_LinhasComp.Cgrus, ""))
            loc_nIni   = NVL(cursor_4c_LinhasComp.qtd_inicial, 0)
            loc_nFim   = NVL(cursor_4c_LinhasComp.qtd_final, 0)

            IF !EMPTY(loc_cMat) OR !EMPTY(loc_cTipo) OR !EMPTY(loc_cGrupo)
                loc_cJoin = ""
                DO CASE
                    CASE !EMPTY(loc_cMat) AND !EMPTY(loc_cTipo)
                        loc_cW = "a.mats = " + EscaparSQL(loc_cMat) + " AND a.tipos = " + EscaparSQL(loc_cTipo)
                    CASE !EMPTY(loc_cGrupo) AND !EMPTY(loc_cTipo)
                        loc_cJoin = " INNER JOIN SigCdPro b ON a.mats = b.Cpros"
                        loc_cW = "b.Cgrus = " + EscaparSQL(loc_cGrupo) + " AND a.tipos = " + EscaparSQL(loc_cTipo)
                    CASE !EMPTY(loc_cMat)
                        loc_cW = "a.mats = " + EscaparSQL(loc_cMat)
                    CASE !EMPTY(loc_cGrupo)
                        loc_cJoin = " INNER JOIN SigCdPro b ON a.mats = b.Cpros"
                        loc_cW = "b.Cgrus = " + EscaparSQL(loc_cGrupo)
                    OTHERWISE
                        loc_cW = "a.tipos = " + EscaparSQL(loc_cTipo)
                ENDCASE
                IF !EMPTY(loc_nFim)
                    loc_cW = loc_cW + " AND a.qtds BETWEEN " + FormatarNumeroSQL(loc_nIni, 3) + " AND " + FormatarNumeroSQL(loc_nFim, 3)
                ENDIF

                loc_cSQL = "SELECT a.cpros, a.tipos, " + loc_cMatExpr + " AS mats, SUM(a.qtds) AS qtds " + ;
                    "FROM SigPrCpo a" + loc_cJoin + " WHERE " + loc_cW
                loc_cSQL = loc_cSQL + " GROUP BY a.cpros, a.tipos, " + loc_cMatExpr + " ORDER BY a.cpros"

                IF USED("cursor_4c_CompoQ")
                    USE IN cursor_4c_CompoQ
                ENDIF
                loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CompoQ")
                IF loc_nRes < 1
                    THIS.this_cMensagemErro = CapturarErroSQL()
                    MsgErro("Erro ao consultar a composi" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
                        THIS.this_cMensagemErro, "Erro SQL")
                    loc_lOk = .F.
                ELSE
                    IF loc_lPrimeira
                        SELECT * FROM cursor_4c_CompoQ INTO CURSOR cursor_4c_Compos READWRITE
                        loc_lPrimeira = .F.
                    ELSE
                        SELECT * FROM cursor_4c_CompoQ WHERE cpros IN (SELECT cpros FROM cursor_4c_Compos) ;
                            INTO CURSOR cursor_4c_ProdTmp READWRITE
                        USE IN cursor_4c_Compos
                        SELECT * FROM cursor_4c_ProdTmp INTO CURSOR cursor_4c_Compos READWRITE
                        USE IN cursor_4c_ProdTmp
                    ENDIF
                    USE IN cursor_4c_CompoQ
                ENDIF
            ENDIF
            SELECT cursor_4c_LinhasComp
        ENDSCAN
        IF USED("cursor_4c_LinhasComp")
            USE IN cursor_4c_LinhasComp
        ENDIF

        RETURN (loc_lOk AND USED("cursor_4c_Compos"))
    ENDPROC

    *==========================================================================
    * BuscarProdutosDaComposicao - busca os dados dos produtos listados em
    * cursor_4c_Compos, em blocos de 100 codigos -> cursor_4c_Pros
    *==========================================================================
    PROTECTED PROCEDURE BuscarProdutosDaComposicao()
        LOCAL loc_lOk, loc_cLista, loc_nQtd

        *-- cursor de estrutura (nenhum produto) e depois os blocos
        loc_lOk = THIS.ExecutarSQLProdutos("''", "cursor_4c_Pros1", .F.)
        IF loc_lOk
            SELECT * FROM cursor_4c_Pros1 INTO CURSOR cursor_4c_Pros READWRITE
            IF USED("cursor_4c_ListaPros")
                USE IN cursor_4c_ListaPros
            ENDIF
            SELECT DISTINCT cpros FROM cursor_4c_Compos INTO CURSOR cursor_4c_ListaPros

            loc_cLista = ""
            loc_nQtd   = 0
            SELECT cursor_4c_ListaPros
            SCAN FOR loc_lOk
                IF !EMPTY(cursor_4c_ListaPros.cpros)
                    loc_cLista = loc_cLista + CHR(39) + ALLTRIM(cursor_4c_ListaPros.cpros) + CHR(39) + ","
                    loc_nQtd   = loc_nQtd + 1
                ENDIF
                IF loc_nQtd >= 100 OR (EOF("cursor_4c_ListaPros") OR RECNO("cursor_4c_ListaPros") = RECCOUNT("cursor_4c_ListaPros"))
                    IF !EMPTY(loc_cLista)
                        loc_lOk = THIS.ExecutarSQLProdutos(LEFT(loc_cLista, LEN(loc_cLista) - 1), "cursor_4c_Pros2", .F.)
                        IF loc_lOk
                            SELECT cursor_4c_Pros
                            APPEND FROM DBF("cursor_4c_Pros2")
                        ENDIF
                    ENDIF
                    loc_cLista = ""
                    loc_nQtd   = 0
                ENDIF
                SELECT cursor_4c_ListaPros
            ENDSCAN
            IF USED("cursor_4c_Pros2")
                USE IN cursor_4c_Pros2
            ENDIF
        ENDIF

        RETURN (loc_lOk AND USED("cursor_4c_Pros"))
    ENDPROC

    *==========================================================================
    * MontarCursorProdutos - calcula saldo/indicador de estoque por produto em
    * SigMvEst e monta cursor_4c_Produtos (produtos + nTemSaldos + saldo +
    * SaldoEstR). Com composicao, so os produtos de cursor_4c_Compos.
    *==========================================================================
    PROTECTED PROCEDURE MontarCursorProdutos(par_lComposicao)
        LOCAL loc_lOk, loc_cLista, loc_nQtd, loc_cSQL, loc_nRes

        loc_lOk = .T.
        IF USED("cursor_4c_EstSaldo")
            USE IN cursor_4c_EstSaldo
        ENDIF
        CREATE CURSOR cursor_4c_EstSaldo (cpros C(14), saldo N(16,4), ntemsaldos N(10,0))

        IF USED("cursor_4c_ListaPros")
            USE IN cursor_4c_ListaPros
        ENDIF
        SELECT DISTINCT cpros FROM cursor_4c_Pros INTO CURSOR cursor_4c_ListaPros
        loc_cLista = ""
        loc_nQtd   = 0
        SELECT cursor_4c_ListaPros
        SCAN FOR loc_lOk
            IF !EMPTY(cursor_4c_ListaPros.cpros)
                loc_cLista = loc_cLista + CHR(39) + ALLTRIM(cursor_4c_ListaPros.cpros) + CHR(39) + ","
                loc_nQtd   = loc_nQtd + 1
            ENDIF
            IF loc_nQtd >= 100 OR RECNO("cursor_4c_ListaPros") = RECCOUNT("cursor_4c_ListaPros")
                IF !EMPTY(loc_cLista)
                    loc_cSQL = "SELECT a.cpros, SUM(a.Sqtds) AS saldo, " + ;
                        "SUM(CASE WHEN a.Sqtds <> 0 THEN 1 ELSE 0 END) AS ntemsaldos " + ;
                        "FROM SigMvEst a WHERE a.cPros IN (" + LEFT(loc_cLista, LEN(loc_cLista) - 1) + ") " + ;
                        "GROUP BY a.cPros"
                    IF USED("cursor_4c_EstTmp")
                        USE IN cursor_4c_EstTmp
                    ENDIF
                    loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EstTmp")
                    IF loc_nRes < 1
                        THIS.this_cMensagemErro = CapturarErroSQL()
                        MsgErro("Erro ao consultar os saldos:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
                        loc_lOk = .F.
                    ELSE
                        INSERT INTO cursor_4c_EstSaldo (cpros, saldo, ntemsaldos) ;
                            SELECT cpros, NVL(saldo, 0), NVL(ntemsaldos, 0) FROM cursor_4c_EstTmp
                        USE IN cursor_4c_EstTmp
                    ENDIF
                ENDIF
                loc_cLista = ""
                loc_nQtd   = 0
            ENDIF
            SELECT cursor_4c_ListaPros
        ENDSCAN

        IF loc_lOk
            IF USED("cursor_4c_Produtos")
                USE IN cursor_4c_Produtos
            ENDIF
            IF par_lComposicao
                SELECT DISTINCT a.*, ;
                    VAL(STR(NVL(b.ntemsaldos, 0), 10, 0)) AS ntemsaldos, ;
                    VAL(STR(NVL(b.saldo, 0), 16, 4)) AS saldo, VAL(STR(0, 16, 4)) AS saldoestr ;
                    FROM cursor_4c_Pros a LEFT JOIN cursor_4c_EstSaldo b ON a.cpros = b.cpros ;
                    WHERE a.cpros IN (SELECT cpros FROM cursor_4c_Compos) ;
                    ORDER BY a.cpros INTO CURSOR cursor_4c_Produtos READWRITE
            ELSE
                SELECT DISTINCT a.*, ;
                    VAL(STR(NVL(b.ntemsaldos, 0), 10, 0)) AS ntemsaldos, ;
                    VAL(STR(NVL(b.saldo, 0), 16, 4)) AS saldo, VAL(STR(0, 16, 4)) AS saldoestr ;
                    FROM cursor_4c_Pros a LEFT JOIN cursor_4c_EstSaldo b ON a.cpros = b.cpros ;
                    ORDER BY a.cpros INTO CURSOR cursor_4c_Produtos READWRITE
            ENDIF
        ENDIF

        RETURN (loc_lOk AND USED("cursor_4c_Produtos"))
    ENDPROC

    *==========================================================================
    * FiltrarPorCaracteristicas - legado: "Checando Filtros de Caracteristicas".
    * Mantem so os produtos que tem ao menos uma das caracteristicas marcadas
    * em crSigCrRap (SigPrCar.Codigos).
    *==========================================================================
    PROTECTED PROCEDURE FiltrarPorCaracteristicas()
        LOCAL loc_lOk, loc_cLista, loc_nRes

        loc_lOk = .T.
        IF USED("crSigCrRap") AND USED("cursor_4c_Produtos")
            loc_cLista = ""
            SELECT crSigCrRap
            SCAN FOR Selec = 1
                loc_cLista = loc_cLista + CHR(39) + ALLTRIM(crSigCrRap.Codigos) + CHR(39) + ","
            ENDSCAN
            GO TOP IN crSigCrRap

            IF !EMPTY(loc_cLista)
                IF USED("cursor_4c_Carac")
                    USE IN cursor_4c_Carac
                ENDIF
                loc_nRes = SQLEXEC(gnConnHandle, "SELECT DISTINCT CPros FROM SigPrCar WHERE Codigos IN (" + ;
                    LEFT(loc_cLista, LEN(loc_cLista) - 1) + ")", "cursor_4c_Carac")
                IF loc_nRes < 1
                    THIS.this_cMensagemErro = CapturarErroSQL()
                    MsgErro("Erro ao consultar as caracter" + CHR(237) + "sticas:" + CHR(13) + ;
                        THIS.this_cMensagemErro, "Erro SQL")
                    loc_lOk = .F.
                ELSE
                    SELECT * FROM cursor_4c_Produtos WHERE cpros IN (SELECT cpros FROM cursor_4c_Carac) ;
                        INTO CURSOR cursor_4c_ProdTmp READWRITE
                    USE IN cursor_4c_Produtos
                    SELECT * FROM cursor_4c_ProdTmp INTO CURSOR cursor_4c_Produtos READWRITE
                    USE IN cursor_4c_ProdTmp
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * CarregarProdutoSelecionado - legado grd_produtos.AfterRowColChange: dados
    * completos do produto corrente em CrTSigPro (+ descricao do subgrupo em
    * cursor_4c_SgruTmp e da cor em cursor_4c_CorTmp).
    *==========================================================================
    PROCEDURE CarregarProdutoSelecionado(par_cProduto)
        LOCAL loc_lOk, loc_cSQL, loc_cLista, loc_nRes, loc_cGrupo, loc_cSub, loc_cCor, loc_oErro

        loc_lOk = .F.
        loc_cLista = ALLTRIM(THIS.this_cListaPrecos)
        TRY
            loc_cSQL = "SELECT a.cpros,a.cgrus,a.dpros,a.sgrus,a.cunis,a.cunips,a.ifors,a.reffs,a.qmins,a.valors,"
            loc_cSQL = loc_cSQL + "a.moedas,a.icms,a.custofs,a.moecusfs,a.margems,a.markupa,a.moevs,a.dtincs,a.datas,"
            loc_cSQL = loc_cSQL + "a.pesoms,a.fcustos,a.moepcs,a.fvendas,a.moepvs,a.obspeds,a.obspes,a.DPro2s,a.linhas,"
            loc_cSQL = loc_cSQL + "a.situas,a.colecoes,a.cftios,a.pftios,a.mftios,a.pcuss,a.moecs,a.pvideals,a.CodCors,"
            loc_cSQL = loc_cSQL + "c.rclis,g.dgrus,g.arreds,g.tipoestos,g.Caracteris,u.dunis,u.cEstos,"
            loc_cSQL = loc_cSQL + "b.descs AS desccol,l.descs AS desclin,f.descs AS descftio,a.Volumes,a.FigTecs,"
            loc_cSQL = loc_cSQL + "a.cproeqs,a.obsetqs,a.UltComps,a.vultcomps,a.multcomps,a.cClass,a.UsuIncs,"
            loc_cSQL = loc_cSQL + "a.categoria,j.descs AS descCtg,a.Locals,a.Mercs,a.cbars,h.descs AS descgru,"
            loc_cSQL = loc_cSQL + "a.pesobs,a.tamps,a.tamhs,a.ltminsv,a.DPro3s,a.tamls,a.CodFinP,a.ProdWebs,"
            loc_cSQL = loc_cSQL + "a.Conjunts,a.CodMacro,a.Obscompras,a.foralinha,"
            loc_cSQL = loc_cSQL + "CASE WHEN a.prodoff = 1 THEN 'S' ELSE 'N' END AS offs"
            IF !EMPTY(loc_cLista)
                loc_cSQL = loc_cSQL + ",CASE WHEN ISNULL(i.pvens, 0) = 0 THEN a.pvens ELSE i.pvens END AS pvens"
                loc_cSQL = loc_cSQL + ",CASE WHEN ISNULL(i.PrecoDe, 0) = 0 THEN a.PrecoDe ELSE i.PrecoDe END AS PrecoDe"
            ELSE
                loc_cSQL = loc_cSQL + ",a.pvens,a.PrecoDe"
            ENDIF
            IF THIS.this_lUsuario
                loc_cSQL = loc_cSQL + ",a.FigJpgs"
            ENDIF
            loc_cSQL = loc_cSQL + " FROM SigCdPro a"
            loc_cSQL = loc_cSQL + " LEFT JOIN SigCdGrp g ON a.cgrus = g.cgrus"
            loc_cSQL = loc_cSQL + " LEFT JOIN SigCdUni u ON a.cunis = u.cunis"
            loc_cSQL = loc_cSQL + " LEFT JOIN SigCdCol b ON a.colecoes = b.colecoes"
            loc_cSQL = loc_cSQL + " LEFT JOIN SigCdLin l ON a.linhas = l.linhas"
            loc_cSQL = loc_cSQL + " LEFT JOIN SigCdCtg j ON a.Categoria = j.Cods"
            loc_cSQL = loc_cSQL + " LEFT JOIN SigPrFti f ON a.cftios = f.cods"
            loc_cSQL = loc_cSQL + " LEFT JOIN SigCdCli c ON a.ifors = c.iclis"
            loc_cSQL = loc_cSQL + " LEFT JOIN SigCdGpr h ON a.Mercs = h.codigos"
            IF !EMPTY(loc_cLista)
                loc_cSQL = loc_cSQL + " LEFT JOIN SigCdLpi i ON a.cpros = i.cpros AND i.lprecos = " + EscaparSQL(loc_cLista)
            ENDIF
            loc_cSQL = loc_cSQL + " WHERE a.cpros = " + EscaparSQL(ALLTRIM(par_cProduto))

            IF USED("CrTSigPro")
                USE IN CrTSigPro
            ENDIF
            loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, "CrTSigPro")
            IF loc_nRes < 1
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao consultar o produto:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ELSE
                SELECT CrTSigPro
                GO TOP
                loc_cGrupo = TratarNulo(CrTSigPro.cgrus, "")
                loc_cSub   = TratarNulo(CrTSigPro.sgrus, "")
                loc_cCor   = TratarNulo(CrTSigPro.CodCors, "")
                THIS.this_cProdutoSelecionado = TratarNulo(CrTSigPro.cpros, "")

                IF USED("cursor_4c_SgruTmp")
                    USE IN cursor_4c_SgruTmp
                ENDIF
                loc_nRes = SQLEXEC(gnConnHandle, "SELECT s.codigos, s.descricaos FROM SigCdPsg s " + ;
                    "WHERE s.cgrus = " + EscaparSQL(ALLTRIM(loc_cGrupo)) + ;
                    " AND s.codigos = " + EscaparSQL(ALLTRIM(loc_cSub)), "cursor_4c_SgruTmp")
                IF loc_nRes > 0
                    IF USED("cursor_4c_CorTmp")
                        USE IN cursor_4c_CorTmp
                    ENDIF
                    loc_nRes = SQLEXEC(gnConnHandle, "SELECT descs FROM SigCdCor WHERE Cods = " + ;
                        EscaparSQL(ALLTRIM(loc_cCor)), "cursor_4c_CorTmp")
                ENDIF
                *-- descricao do modelo (SigCdFip.Cods -> Descs), so quando informado
                THIS.this_cDscModelo = ""
                IF loc_nRes > 0 AND !EMPTY(TratarNulo(CrTSigPro.CodFinP, ""))
                    IF USED("cursor_4c_ModTmp")
                        USE IN cursor_4c_ModTmp
                    ENDIF
                    loc_nRes = SQLEXEC(gnConnHandle, "SELECT Descs FROM SigCdFip WHERE Cods = " + ;
                        EscaparSQL(ALLTRIM(CrTSigPro.CodFinP)), "cursor_4c_ModTmp")
                    IF loc_nRes > 0 AND USED("cursor_4c_ModTmp") AND RECCOUNT("cursor_4c_ModTmp") > 0
                        SELECT cursor_4c_ModTmp
                        GO TOP
                        THIS.this_cDscModelo = TratarNulo(cursor_4c_ModTmp.Descs, "")
                    ENDIF
                    IF USED("cursor_4c_ModTmp")
                        USE IN cursor_4c_ModTmp
                    ENDIF
                ENDIF
                IF loc_nRes < 1
                    THIS.this_cMensagemErro = CapturarErroSQL()
                    MsgErro("Erro ao consultar o produto:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
                ELSE
                    loc_lOk = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em CarregarProdutoSelecionado")
        ENDTRY

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * ListarMovimentacoes - legado Filtro.Principal.Commandgroup1.Command1.Click:
    * movimentacoes (SigMvCab) que casam com tipo/operacao/periodo/conta do
    * filtro, no cursor par_cCursor (equivalente a CrTprMvCab), para o picker
    * FormSigPrEop. this_cCabPrazo recebe a legenda da coluna de prazo.
    *==========================================================================
    PROCEDURE ListarMovimentacoes(par_cCursor)
        LOCAL loc_lOk, loc_cTpOpe, loc_cSQL, loc_nRes, loc_nTipo, loc_cCaixa, loc_cCampoData, loc_cOrdem2, loc_oErro

        loc_lOk = .F.
        IF USED("cursor_4c_MovPick")
            USE IN cursor_4c_MovPick
        ENDIF
        TRY
            loc_cTpOpe = THIS.MontaStrTpOpe()
            loc_cCaixa = "CASE WHEN b.Opers = 1 THEN a.ContaOs ELSE a.ContaDs END"

            *-- lado da conta conforme a operacao (legado: lnTipo)
            loc_nTipo = 2
            IF !EMPTY(THIS.this_cOperacao)
                IF USED("cursor_4c_OpeTmp")
                    USE IN cursor_4c_OpeTmp
                ENDIF
                loc_nRes = SQLEXEC(gnConnHandle, "SELECT Caixas, copers, opers FROM SigCdOpe WHERE Dopes = " + ;
                    EscaparSQL(ALLTRIM(THIS.this_cOperacao)), "cursor_4c_OpeTmp")
                IF loc_nRes > 0 AND USED("cursor_4c_OpeTmp") AND RECCOUNT("cursor_4c_OpeTmp") > 0
                    SELECT cursor_4c_OpeTmp
                    GO TOP
                    IF cursor_4c_OpeTmp.Caixas = 1
                        loc_nTipo = IIF(cursor_4c_OpeTmp.COpers = 1, 2, 1)
                    ELSE
                        loc_nTipo = IIF(cursor_4c_OpeTmp.Opers = 1, 1, 2)
                    ENDIF
                ENDIF
                IF USED("cursor_4c_OpeTmp")
                    USE IN cursor_4c_OpeTmp
                ENDIF
            ENDIF

            loc_cSQL = "SELECT a.Datas, a.Emps, a.Dopes, a.Numes, a.PrazoEnts, c.Rclis, c.conjuges, " + ;
                IIF(loc_nTipo = 1, "a.ContaOs", "a.ContaDs") + " AS Contas " + ;
                "FROM SigMvCab a, SigCdCli c, SigCdOpe b WHERE 0 = 0"
            IF !EMPTY(THIS.this_cOperacao)
                loc_cSQL = loc_cSQL + " AND a.Dopes = " + EscaparSQL(ALLTRIM(THIS.this_cOperacao))
            ENDIF
            IF !EMPTY(THIS.this_dDataInicial)
                loc_cCampoData = IIF(THIS.this_nTipoData = 2, "a.PrazoEnts", "a.Datas")
                loc_cSQL = loc_cSQL + " AND " + loc_cCampoData + " BETWEEN " + ;
                    THIS.LiteralDataSQL(THIS.this_dDataInicial, "") + " AND " + ;
                    THIS.LiteralDataSQL(THIS.this_dDataFinal, "23:59:59")
            ENDIF
            IF !EMPTY(THIS.this_cEmpresaOperas)
                loc_cSQL = loc_cSQL + " AND a.Emps = " + EscaparSQL(ALLTRIM(THIS.this_cEmpresaOperas))
            ENDIF
            loc_cSQL = loc_cSQL + " AND b.Dopes = a.Dopes"
            IF !EMPTY(loc_cTpOpe)
                loc_cSQL = loc_cSQL + " AND b.TipoOps IN " + loc_cTpOpe
            ENDIF
            loc_cSQL = loc_cSQL + " AND " + loc_cCaixa + " = c.Iclis"
            IF !EMPTY(THIS.this_cContaOperacao)
                loc_cSQL = loc_cSQL + " AND " + loc_cCaixa + " = " + EscaparSQL(ALLTRIM(THIS.this_cContaOperacao))
            ENDIF
            loc_cSQL = loc_cSQL + " ORDER BY a.Emps, a.Dopes, a.Numes"

            IF USED("cursor_4c_TprMvCab")
                USE IN cursor_4c_TprMvCab
            ENDIF
            loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TprMvCab")
            IF loc_nRes < 1
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao consultar as movimenta" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
                    THIS.this_cMensagemErro, "Erro SQL")
            ELSE
                *-- legenda da coluna de prazo (SigOpCdc.DocPrzE quando DckPrzE = 1)
                THIS.this_cCabPrazo = "Prev.Entrega"
                IF !EMPTY(THIS.this_cOperacao)
                    IF USED("cursor_4c_DcOpe")
                        USE IN cursor_4c_DcOpe
                    ENDIF
                    loc_nRes = SQLEXEC(gnConnHandle, "SELECT DckPrzE, DocPrzE FROM SigOpCdc WHERE Dopes = " + ;
                        EscaparSQL(PADR(ALLTRIM(THIS.this_cOperacao), 20)), "cursor_4c_DcOpe")
                    IF loc_nRes > 0 AND USED("cursor_4c_DcOpe") AND RECCOUNT("cursor_4c_DcOpe") > 0
                        SELECT cursor_4c_DcOpe
                        GO TOP
                        IF TratarNulo(cursor_4c_DcOpe.DckPrzE, 0) = 1 AND !EMPTY(TratarNulo(cursor_4c_DcOpe.DocPrzE, ""))
                            THIS.this_cCabPrazo = ALLTRIM(cursor_4c_DcOpe.DocPrzE)
                        ENDIF
                    ENDIF
                    IF USED("cursor_4c_DcOpe")
                        USE IN cursor_4c_DcOpe
                    ENDIF
                ENDIF

                loc_cOrdem2 = IIF(THIS.this_nTipoData = 2, "5", "2")
                *-- (o nome do cursor de saida eh fixo: cursor_4c_MovPick)
                SELECT DISTINCT Emps, Datas, Dopes, Numes, NVL(PrazoEnts, {}) AS PrazoEnts, ;
                    Contas, RClis, Conjuges ;
                    FROM cursor_4c_TprMvCab ;
                    ORDER BY 1, &loc_cOrdem2., 3, 4 ;
                    INTO CURSOR cursor_4c_MovPick READWRITE
                USE IN cursor_4c_TprMvCab
                loc_lOk = USED("cursor_4c_MovPick")
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ListarMovimentacoes")
        ENDTRY

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * LocalizarPorCodigoBarras - legado Get_Barra.Valid. Valida o tamanho do
    * codigo conforme SigCdPam.TpCbars e resolve o produto (etiqueta SigOpEtq,
    * EAN13 ou SigCdPro.CBars). Sucesso: this_cProdutoInicial/Final e
    * this_nCodBarras preenchidos. Falha: this_cMensagemErro/this_cTituloAviso
    * e this_nCodBarras = 0 (retorna .F.).
    *==========================================================================
    PROCEDURE LocalizarPorCodigoBarras(par_nBarras)
        LOCAL loc_lOk, loc_cBarras, loc_lDigito, loc_nI, loc_nDig, loc_lTam, loc_cSQL, loc_nRes
        LOCAL loc_cAlias, loc_cColBarra, loc_cProduto, loc_nAchou

        loc_lOk = .T.
        IF EMPTY(par_nBarras)
            RETURN .T.
        ENDIF

        THIS.CarregarParametrosGerais()
        loc_nDig    = THIS.this_nTpCodBarras
        loc_cBarras = ALLTRIM(STR(par_nBarras, 14))
        loc_lDigito = .T.
        FOR loc_nI = 1 TO LEN(loc_cBarras)
            IF !ISDIGIT(SUBSTR(loc_cBarras, loc_nI, 1))
                loc_lDigito = .F.
                EXIT
            ENDIF
        ENDFOR

        THIS.this_cMensagemErro = ""
        THIS.this_cTituloAviso  = ""
        IF !loc_lDigito
            THIS.this_cMensagemErro = "C" + CHR(243) + "digo de Barra Inv" + CHR(225) + "lido e/ou N" + CHR(227) + ;
                "o Num" + CHR(233) + "rico!!!"
            THIS.this_cTituloAviso  = "Barra Contendo Caracteres Estranhos"
            loc_lOk = .F.
        ELSE
            loc_lTam = .T.
            DO CASE
                CASE loc_nDig = 1
                    loc_lTam = (LEN(loc_cBarras) = 8)
                CASE loc_nDig = 2
                    loc_lTam = INLIST(LEN(loc_cBarras), 6, 8)
                CASE loc_nDig = 3
                    loc_lTam = INLIST(LEN(loc_cBarras), 6, 7, 8)
                CASE loc_nDig = 4 AND INLIST(LEN(loc_cBarras), 8, 9, 10)
                    loc_lTam = .T.
                CASE loc_nDig = 4
                    loc_lTam = (LEN(loc_cBarras) = 14)
                CASE loc_nDig = 5
                    loc_lTam = INLIST(LEN(loc_cBarras), 4, 5, 6, 7, 8)
            ENDCASE

            loc_cAlias   = "cursor_4c_BarraTmp"
            loc_cColBarra = "CBars"
            IF loc_lTam
                loc_cSQL = "SELECT a.CPros, a.CBars FROM SigOpEtq a " + ;
                    "LEFT JOIN sigopeta b ON a.cpros = b.cpros AND a.cbars = b.cbars_new " + ;
                    "WHERE (a.CBars = " + loc_cBarras + " OR b.cbars_old = " + loc_cBarras + ")"
                THIS.this_cMensagemErro = "A Etiqueta de Produto N" + CHR(227) + "o Foi Encontrada!!!"
                THIS.this_cTituloAviso  = "Etiqueta de " + ALLTRIM(STR(loc_nDig, 10)) + " d" + CHR(237) + "gitos!"
            ELSE
                IF LEN(loc_cBarras) = 13
                    loc_cSQL = "SELECT p.CPros, p.EAN13 AS CBars FROM SigCdPro p WHERE p.EAN13 = " + loc_cBarras
                    THIS.this_cMensagemErro = "O C" + CHR(243) + "digo EAN13 de Produto N" + CHR(227) + "o Foi Encontrado!!!"
                    THIS.this_cTituloAviso  = "C" + CHR(243) + "digo EAN13"
                ELSE
                    IF LEN(loc_cBarras) <= 14
                        loc_cSQL = "SELECT a.CPros, a.CBars FROM SigCdPro a WHERE a.CBars = " + loc_cBarras
                        THIS.this_cMensagemErro = "O C" + CHR(243) + "digo de Barras do Produto N" + CHR(227) + "o Foi Encontrado!!!"
                        THIS.this_cTituloAviso  = "C" + CHR(243) + "digo de Produto"
                    ELSE
                        loc_cSQL = ""
                        THIS.this_cMensagemErro = "O C" + CHR(243) + "digo de Barras Est" + CHR(225) + " Fora do Padr" + CHR(227) + "o!!!"
                        THIS.this_cTituloAviso  = "Configura" + CHR(231) + CHR(227) + "o com 13 ou " + ;
                            ALLTRIM(STR(loc_nDig, 10)) + " d" + CHR(237) + "gitos!"
                        loc_lOk = .F.
                    ENDIF
                ENDIF
            ENDIF

            IF loc_lOk AND !EMPTY(loc_cSQL)
                IF USED(loc_cAlias)
                    USE IN (loc_cAlias)
                ENDIF
                loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, loc_cAlias)
                IF loc_nRes < 1
                    *-- falha de conexao: o legado devolvia .T. (deixa sair do campo)
                    THIS.this_cMensagemErro = CapturarErroSQL()
                    MsgErro("Erro ao consultar o c" + CHR(243) + "digo de barras:" + CHR(13) + ;
                        THIS.this_cMensagemErro, "Erro SQL")
                    THIS.this_cTituloAviso = ""
                    RETURN .T.
                ENDIF
                SELECT (loc_cAlias)
                GO TOP
                IF EOF()
                    loc_lOk = .F.
                ELSE
                    loc_cProduto = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".CPros"), ""))
                    IF LASTKEY() <> 27
                        THIS.this_nCodBarras      = EVALUATE(loc_cAlias + ".CBars")
                        THIS.this_cProdutoInicial = loc_cProduto
                        THIS.this_cProdutoFinal   = loc_cProduto
                    ELSE
                        THIS.this_nCodBarras = 0
                    ENDIF
                    THIS.this_cMensagemErro = ""
                    THIS.this_cTituloAviso  = ""
                ENDIF
                USE IN (loc_cAlias)
            ENDIF
        ENDIF

        IF !loc_lOk
            THIS.this_nCodBarras = 0
        ENDIF

        RETURN loc_lOk
    ENDPROC

ENDDEFINE
