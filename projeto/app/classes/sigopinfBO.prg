*====================================================================
* sigopinfBO.prg
*
* Business Object do formulario operacional "Informacoes Gerais"
* (complemento do cabecalho do movimento: volumes, observacao,
* entrega, dados fiscais, datas e prazos)
* Tabela: SigMvCab
* Herda de: BusinessBase
*
* FASE 1: declaracao de propriedades e Init.
*====================================================================

DEFINE CLASS sigopinfBO AS BusinessBase

    *-- Chave do movimento (SigMvCab)
    this_cCidChaves     = ""    && cidchaves char(20) - PK
    this_cEmpDopNums    = ""    && empdopnums char(29) - Emps(3)+Dopes(20)+STR(Numes,6)
    this_cEmpresa       = ""    && emps char(3)
    this_cOperacao      = ""    && dopes char(20)
    this_nNumero        = 0     && numes numeric(6,0)

    *-- Volumes / transporte (cntVolumes)
    this_nQtdes         = 0     && qtdes numeric(6,0)
    this_cEspes         = ""    && espes char(10)
    this_nPLiqs         = 0     && pliqs numeric(7,2)
    this_nPBrus         = 0     && pbrus numeric(7,2)
    this_nValTrans      = 0     && valtrans numeric(8,2)

    *-- Observacao (cntObservacao / CntObs2)
    this_nCodObs        = 0     && codobs numeric(3,0)
    this_cObses         = ""    && obses text
    this_cCodObs2       = ""    && codobs2 char(60)

    *-- Protocolo, pedido e lacre
    this_nProtats       = 0     && protats numeric(6,0)
    this_nPedClis       = 0     && npedclis numeric(15,0)
    this_nLivDg         = 0     && nlivdg numeric(15,0)

    *-- Conta de entrega (cntEntrega)
    this_cContaEs       = ""    && contaes char(10)
    this_cDescContaEs   = ""    && SigCdCli.rclis - descricao da conta (nao persistido)
    this_cCpfContaEs    = ""    && SigCdCli.cpfs - CPF/CNPJ da conta (nao persistido)
    this_cGrupoContaEs  = ""    && SigCdCli.grupos - grupo da conta (nao persistido)
    this_nLocalEnts     = 0     && localents numeric(10,0)
    this_cMascNum       = ""    && mascnum char(10)

    *-- Documento e dados fiscais
    this_cNotas         = ""    && notas char(6)
    this_cNumeroNota    = ""    && numeronota char(10)
    this_cEcfs          = ""    && ecfs char(7)
    this_cNemps         = ""    && nemps char(40) - numero de serie da impressora fiscal

    *-- Datas e prazos
    this_dDtEmis        = {}    && dtemis datetime
    this_dDatas         = {}    && datas datetime
    this_dPrazoEnts     = {}    && prazoents datetime
    this_dDtRecs        = {}    && dtrecs datetime
    this_dPrzClis       = {}    && przclis datetime

    *-- Valores do movimento usados na tela
    this_nValVars       = 0     && valvars numeric(11,2)

    *-- Contexto da operacao informado pelo formulario chamador
    this_cModoEscolha   = ""    && INSERIR / ALTERAR / CONSULTAR / EXCLUIR
    this_lAlteracaoDireta = .F. && plAltDireta do legado
    this_lAutomatico    = .F.   && plAutomatico do legado
    this_dDataBase      = {}    && pData do legado - data de referencia

    *-- Contas do movimento usadas no prazo padrao de entrega (CarregaPrzEnt)
    this_cContaDs       = ""    && contads char(10)
    this_cContaOs       = ""    && contaos char(10)

    *-- Configuracao da operacao (SigCdOpe / SigOpCdc) - lida em CarregarConfigOperacao
    this_nCOpers        = 0     && SigCdOpe.copers
    this_nDigObs        = 0     && SigCdOpe.digobs
    this_nDtEmis        = 0     && SigCdOpe.dtemis
    this_nDtEntrs       = 0     && SigCdOpe.dtentrs
    this_nDigRecs       = 0     && SigCdOpe.digrecs
    this_nCupFis        = 0     && SigCdOpe.cupfis
    this_nEditDocs      = 0     && SigCdOpe.editdocs
    this_nMinEnts       = 0     && SigOpCdc.nminents
    this_nMaxEnts       = 0     && SigOpCdc.nmaxents
    this_nOpers         = 0     && SigCdOpe.opers (2 = saida)
    this_nDigDoc        = 0     && SigCdOpe.digdoc
    this_nNFiscals      = 0     && SigCdOpe.nfiscals
    this_nDadosNotas    = 0     && SigCdOpe.dadosnotas
    this_nPedClisCfg    = 0     && SigCdOpe.pedclis
    this_nExibSits      = 0     && SigCdOpe.exibsits
    this_cObsPads       = ""    && SigCdOpe.obspads - codigo da observacao padrao
    this_nEditProts     = 0     && SigOpCdc.editprots
    this_nChCtEntrs     = 0     && SigOpCdc.chctentrs
    this_nDckPrze       = 0     && SigOpCdc.dckprze
    this_nChkPrzEnts    = 0     && SigOpCdc.chkprzents
    this_cDocPrzE       = ""    && SigOpCdc.docprze - titulo do prazo de entrega
    this_nPrzLjs        = 0     && SigOpCdd.przljs - Dt. Prometida
    this_nFinalidade    = 0     && SigOpCdd.configgers posicao 209 - Finalidade (cntObs2)
    this_lObsEmEs       = .F.   && observacao padrao com "!" vai para SigMvCab.obses (ObsEs no legado), nao para a caixa
    this_cCnpjEmpresa   = ""    && SigCdEmp.cgcs da empresa do movimento
    this_cContaLocalizada = ""  && primeira conta achada por LocalizarContaPorCpf
    this_cSitMensagem   = ""    && situacao da conta de entrega (ExibSits = 4)
    this_lSitBloqueiaMov  = .F. && SigCdCst.blqmovs = 1
    this_lSitBloqueiaDesc = .F. && SigCdCst.blqdescs = 1 com desconto no movimento
    this_cDocPrzLjs     = ""    && SigOpCdd.docprzljs
    this_nChkCfop       = 0     && SigOpCdd.chkcfop
    this_cDocTransp     = ""    && SigOpCdi.doctransp - titulo do bloco de transporte

    *-- Estado de validacao compartilhado com o formulario
    this_lPrazoLiberado = .F.   && thisform.validok - prazo fora da faixa ja liberado
    this_lPermiteAltInfo = .F.  && resultado de ChecaAcesso("ALTINFO") feito pelo form
    this_cCampoFoco     = ""    && campo do form que deve receber foco quando a validacao falha
    this_cMotivoLiberacao = ""  && MINIMO / MAXIMO - o form deve pedir liberacao (SigOpSen LIBPRZENT)
    this_dPrazoLimite   = {}    && limite de prazo violado (para a mensagem e o log de liberacao)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMvCab"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro("Erro ao inicializar sigopinfBO:" + CHR(13) + loc_oErro.Message, "sigopinfBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Chave do movimento para auditoria
    * Chave POSICIONAL: PADR pela largura das colunas (3 + 20 + 6 = 29)
    *====================================================================
    FUNCTION ObterChavePrimaria()
        RETURN PADR(THIS.this_cEmpresa, 3) + PADR(THIS.this_cOperacao, 20) + STR(THIS.this_nNumero, 6)
    ENDFUNC

    *====================================================================
    * LerNumeroCursor - Le coluna numerica de cursor de configuracao.
    * Cursor ausente, EOF, coluna inexistente ou NULL devolvem 0.
    *====================================================================
    FUNCTION LerNumeroCursor(par_cAlias, par_cCampo)
        LOCAL loc_nValor, loc_uValor
        loc_nValor = 0
        IF USED(par_cAlias) AND !EOF(par_cAlias) AND TYPE(par_cAlias + "." + par_cCampo) != "U"
            loc_uValor = EVALUATE(par_cAlias + "." + par_cCampo)
            DO CASE
                CASE ISNULL(loc_uValor)
                    loc_nValor = 0
                CASE VARTYPE(loc_uValor) = "N"
                    loc_nValor = loc_uValor
                CASE VARTYPE(loc_uValor) = "L"
                    loc_nValor = IIF(loc_uValor, 1, 0)
            ENDCASE
        ENDIF
        RETURN loc_nValor
    ENDFUNC

    *====================================================================
    * LerTextoCursor - Le coluna caractere de cursor de configuracao.
    * Cursor ausente, EOF, coluna inexistente ou NULL devolvem "".
    *====================================================================
    FUNCTION LerTextoCursor(par_cAlias, par_cCampo)
        LOCAL loc_cValor, loc_uValor
        loc_cValor = ""
        IF USED(par_cAlias) AND !EOF(par_cAlias) AND TYPE(par_cAlias + "." + par_cCampo) != "U"
            loc_uValor = EVALUATE(par_cAlias + "." + par_cCampo)
            IF !ISNULL(loc_uValor) AND VARTYPE(loc_uValor) = "C"
                loc_cValor = loc_uValor
            ENDIF
        ENDIF
        RETURN loc_cValor
    ENDFUNC

    *====================================================================
    * CarregarConfigOperacao - Equivale aos CursorQuery do Init legado
    * (SigCdOpe e SigOpCdc filtrados pela operacao do movimento).
    *====================================================================
    FUNCTION CarregarConfigOperacao()
        LOCAL loc_lSucesso, loc_cSQL, loc_nRet, loc_oErro
        loc_lSucesso = .F.
        TRY
            THIS.this_cMensagemErro = ""
            IF EMPTY(THIS.this_cOperacao)
                THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o do movimento n" + CHR(227) + "o informada"
            ELSE
                loc_cSQL = "SELECT * FROM SigCdOpe WHERE dopes = " + EscaparSQL(THIS.this_cOperacao)
                loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CfgOpe")
                IF loc_nRet > 0
                    loc_cSQL = "SELECT * FROM SigOpCdc WHERE dopes = " + EscaparSQL(THIS.this_cOperacao)
                    loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CfgCdc")
                ENDIF
                IF loc_nRet > 0
                    loc_cSQL = "SELECT * FROM SigOpCdd WHERE dopes = " + EscaparSQL(THIS.this_cOperacao)
                    loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CfgCdd")
                ENDIF
                IF loc_nRet > 0
                    loc_cSQL = "SELECT * FROM SigOpCdi WHERE dopes = " + EscaparSQL(THIS.this_cOperacao)
                    loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CfgCdi")
                ENDIF
                IF loc_nRet > 0
                    THIS.this_nCOpers   = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "copers")
                    THIS.this_nDigObs   = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "digobs")
                    THIS.this_nDtEmis   = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "dtemis")
                    THIS.this_nDtEntrs  = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "dtentrs")
                    THIS.this_nDigRecs  = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "digrecs")
                    THIS.this_nCupFis   = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "cupfis")
                    THIS.this_nEditDocs = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "editdocs")
                    THIS.this_nMinEnts  = THIS.LerNumeroCursor("cursor_4c_CfgCdc", "nminents")
                    THIS.this_nMaxEnts  = THIS.LerNumeroCursor("cursor_4c_CfgCdc", "nmaxents")
                    THIS.this_nOpers      = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "opers")
                    THIS.this_nDigDoc     = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "digdoc")
                    THIS.this_nNFiscals   = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "nfiscals")
                    THIS.this_nDadosNotas = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "dadosnotas")
                    THIS.this_nPedClisCfg = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "pedclis")
                    THIS.this_nExibSits   = THIS.LerNumeroCursor("cursor_4c_CfgOpe", "exibsits")
                    THIS.this_cObsPads    = THIS.LerTextoCursor("cursor_4c_CfgOpe", "obspads")
                    THIS.this_nEditProts  = THIS.LerNumeroCursor("cursor_4c_CfgCdc", "editprots")
                    THIS.this_nChCtEntrs  = THIS.LerNumeroCursor("cursor_4c_CfgCdc", "chctentrs")
                    THIS.this_nDckPrze    = THIS.LerNumeroCursor("cursor_4c_CfgCdc", "dckprze")
                    THIS.this_nChkPrzEnts = THIS.LerNumeroCursor("cursor_4c_CfgCdc", "chkprzents")
                    THIS.this_cDocPrzE    = THIS.LerTextoCursor("cursor_4c_CfgCdc", "docprze")
                    THIS.this_nPrzLjs     = THIS.LerNumeroCursor("cursor_4c_CfgCdd", "przljs")
                    THIS.this_nFinalidade = IIF(INT(VAL(SUBSTR(THIS.LerTextoCursor("cursor_4c_CfgCdd", "configgers"), 209, 1))) = 1, 1, 0)
                    THIS.this_cDocPrzLjs  = THIS.LerTextoCursor("cursor_4c_CfgCdd", "docprzljs")
                    THIS.this_nChkCfop    = THIS.LerNumeroCursor("cursor_4c_CfgCdd", "chkcfop")
                    THIS.this_cDocTransp  = THIS.LerTextoCursor("cursor_4c_CfgCdi", "doctransp")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Falha ao consultar a configura" + CHR(231) + CHR(227) + "o da opera" + CHR(231) + CHR(227) + "o" + CHR(13) + CapturarErroSQL()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro em CarregarConfigOperacao: " + loc_oErro.Message
            MsgErro(THIS.this_cMensagemErro, "sigopinfBO.CarregarConfigOperacao")
            loc_lSucesso = .F.
        ENDTRY
        IF USED("cursor_4c_CfgOpe")
            USE IN cursor_4c_CfgOpe
        ENDIF
        IF USED("cursor_4c_CfgCdc")
            USE IN cursor_4c_CfgCdc
        ENDIF
        IF USED("cursor_4c_CfgCdd")
            USE IN cursor_4c_CfgCdd
        ENDIF
        IF USED("cursor_4c_CfgCdi")
            USE IN cursor_4c_CfgCdi
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Mapeia TODAS as colunas da tela para as properties
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAlias)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF VARTYPE(par_cAlias) = "C" AND USED(par_cAlias)
                SELECT (par_cAlias)
                THIS.this_cCidChaves   = TratarNulo(cidchaves, "")
                THIS.this_cEmpDopNums  = TratarNulo(empdopnums, "")
                THIS.this_cEmpresa     = TratarNulo(emps, "")
                THIS.this_cOperacao    = TratarNulo(dopes, "")
                THIS.this_nNumero      = TratarNulo(numes, 0)
                THIS.this_nQtdes       = TratarNulo(qtdes, 0)
                THIS.this_cEspes       = TratarNulo(espes, "")
                THIS.this_nPLiqs       = TratarNulo(pliqs, 0)
                THIS.this_nPBrus       = TratarNulo(pbrus, 0)
                THIS.this_nValTrans    = TratarNulo(valtrans, 0)
                THIS.this_nCodObs      = TratarNulo(codobs, 0)
                THIS.this_cObses       = TratarNulo(obses, "")
                THIS.this_cCodObs2     = TratarNulo(codobs2, "")
                THIS.this_nProtats     = TratarNulo(protats, 0)
                THIS.this_nPedClis     = TratarNulo(npedclis, 0)
                THIS.this_nLivDg       = TratarNulo(nlivdg, 0)
                THIS.this_cContaEs     = TratarNulo(contaes, "")
                THIS.this_nLocalEnts   = TratarNulo(localents, 0)
                THIS.this_cMascNum     = TratarNulo(mascnum, "")
                THIS.this_cNotas       = TratarNulo(notas, "")
                THIS.this_cNumeroNota  = TratarNulo(numeronota, "")
                THIS.this_cEcfs        = TratarNulo(ecfs, "")
                THIS.this_cNemps       = TratarNulo(nemps, "")
                THIS.this_dDtEmis      = TratarNulo(dtemis, {})
                THIS.this_dDatas       = TratarNulo(datas, {})
                THIS.this_dPrazoEnts   = TratarNulo(prazoents, {})
                THIS.this_dDtRecs      = TratarNulo(dtrecs, {})
                THIS.this_dPrzClis     = TratarNulo(przclis, {})
                THIS.this_nValVars     = TratarNulo(valvars, 0)
                THIS.this_cContaDs     = TratarNulo(contads, "")
                THIS.this_cContaOs     = TratarNulo(contaos, "")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Cursor de origem n" + CHR(227) + "o dispon" + CHR(237) + "vel"
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro em CarregarDoCursor: " + loc_oErro.Message
            MsgErro(THIS.this_cMensagemErro, "sigopinfBO.CarregarDoCursor")
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorChave - Le o movimento pela PK (cidchaves) e carrega
    *====================================================================
    FUNCTION CarregarPorChave(par_cCidChaves)
        LOCAL loc_lSucesso, loc_nRet, loc_oErro
        loc_lSucesso = .F.
        TRY
            THIS.this_cMensagemErro = ""
            IF EMPTY(par_cCidChaves)
                THIS.this_cMensagemErro = "Chave do movimento n" + CHR(227) + "o informada"
            ELSE
                IF USED("cursor_4c_InfMov")
                    USE IN cursor_4c_InfMov
                ENDIF
                loc_nRet = SQLEXEC(gnConnHandle, ;
                    "SELECT * FROM SigMvCab WHERE cidchaves = " + EscaparSQL(par_cCidChaves), ;
                    "cursor_4c_InfMov")
                IF loc_nRet > 0 AND USED("cursor_4c_InfMov") AND RECCOUNT("cursor_4c_InfMov") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_InfMov")
                ELSE
                    IF loc_nRet > 0
                        THIS.this_cMensagemErro = "Movimento n" + CHR(227) + "o encontrado"
                    ELSE
                        THIS.this_cMensagemErro = "Falha ao consultar o movimento" + CHR(13) + CapturarErroSQL()
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro em CarregarPorChave: " + loc_oErro.Message
            MsgErro(THIS.this_cMensagemErro, "sigopinfBO.CarregarPorChave")
            loc_lSucesso = .F.
        ENDTRY
        IF USED("cursor_4c_InfMov")
            USE IN cursor_4c_InfMov
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * CarregarDadosConta - Descricao e CPF/CNPJ da conta de entrega
    * (Valid do getContas / Init legado: Cursorquery SigCdCli por Iclis)
    *====================================================================
    FUNCTION CarregarDadosConta(par_cConta)
        LOCAL loc_lAchou, loc_nRet, loc_oErro
        loc_lAchou = .F.
        THIS.this_cDescContaEs = ""
        THIS.this_cCpfContaEs  = ""
        THIS.this_cGrupoContaEs = ""
        TRY
            IF !EMPTY(par_cConta)
                IF USED("cursor_4c_InfCli")
                    USE IN cursor_4c_InfCli
                ENDIF
                loc_nRet = SQLEXEC(gnConnHandle, ;
                    "SELECT iclis, rclis, cpfs, grupos FROM SigCdCli WHERE iclis = " + EscaparSQL(par_cConta), ;
                    "cursor_4c_InfCli")
                IF loc_nRet > 0 AND USED("cursor_4c_InfCli") AND RECCOUNT("cursor_4c_InfCli") > 0
                    SELECT cursor_4c_InfCli
                    GO TOP
                    THIS.this_cDescContaEs = TratarNulo(rclis, "")
                    THIS.this_cCpfContaEs  = TratarNulo(cpfs, "")
                    THIS.this_cGrupoContaEs = TratarNulo(grupos, "")
                    loc_lAchou = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao consultar a conta: " + loc_oErro.Message, "sigopinfBO.CarregarDadosConta")
            loc_lAchou = .F.
        ENDTRY
        IF USED("cursor_4c_InfCli")
            USE IN cursor_4c_InfCli
        ENDIF
        RETURN loc_lAchou
    ENDFUNC

    *====================================================================
    * AplicarPadroes - Padroes do Init legado: DtEmis herda Datas quando
    * vazia e o prazo de entrega nasce do cadastro da conta (CarregaPrzEnt)
    *====================================================================
    FUNCTION AplicarPadroes()
        IF EMPTY(THIS.this_dDtEmis)
            THIS.this_dDtEmis = THIS.this_dDatas
        ENDIF
        THIS.CalcularPrazoEntregaPadrao()
        RETURN .T.
    ENDFUNC

    *====================================================================
    * CalcularPrazoEntregaPadrao - Transcricao do metodo carregaprzent
    *====================================================================
    FUNCTION CalcularPrazoEntregaPadrao()
        LOCAL loc_cConta, loc_dPrazo, loc_nRet, loc_lAplica, loc_oErro
        loc_dPrazo = {}
        loc_lAplica = INLIST(THIS.this_nDtEntrs, 1, 4, 6) AND ;
            INLIST(THIS.this_cModoEscolha, "INSERIR", "ALTERAR")
        IF loc_lAplica
            IF !EMPTY(THIS.this_dPrazoEnts)
                loc_lAplica = (DTOS(ConverterParaData(THIS.this_dPrazoEnts)) == DTOS(DATE()))
            ENDIF
        ENDIF
        IF loc_lAplica
            TRY
                loc_cConta = IIF(THIS.this_nCOpers = 1, THIS.this_cContaDs, THIS.this_cContaOs)
                IF EMPTY(THIS.this_dPrazoEnts)
                    loc_dPrazo = DATE()
                    IF THIS.this_nMinEnts = THIS.this_nMaxEnts
                        loc_dPrazo = DATE() + THIS.this_nMinEnts
                        THIS.this_dPrazoEnts = loc_dPrazo
                    ENDIF
                ELSE
                    loc_dPrazo = ConverterParaData(THIS.this_dPrazoEnts)
                ENDIF
                IF USED("cursor_4c_InfPrz")
                    USE IN cursor_4c_InfPrz
                ENDIF
                loc_nRet = SQLEXEC(gnConnHandle, ;
                    "SELECT prazoents FROM SigCdCli WHERE iclis = " + EscaparSQL(loc_cConta), ;
                    "cursor_4c_InfPrz")
                IF loc_nRet > 0 AND USED("cursor_4c_InfPrz") AND RECCOUNT("cursor_4c_InfPrz") > 0
                    SELECT cursor_4c_InfPrz
                    GO TOP
                    IF TratarNulo(prazoents, "N") > 0
                        loc_dPrazo = loc_dPrazo + prazoents
                        THIS.this_dPrazoEnts = loc_dPrazo
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                MsgErro("Erro ao calcular prazo de entrega: " + loc_oErro.Message, "sigopinfBO.CalcularPrazoEntregaPadrao")
            ENDTRY
            IF USED("cursor_4c_InfPrz")
                USE IN cursor_4c_InfPrz
            ENDIF
        ENDIF
        RETURN .T.
    ENDFUNC

    *====================================================================
    * ObterObservacaoPadrao - Texto da observacao padrao (SigCdObs) com os
    * marcadores do legado. par_cCursorSub eh o cursor dos subniveis
    * (TmpOperacao) com Codigos, Ecfs, Notas, Series, Nemps; par_cCnpjEmp
    * eh o CNPJ da empresa (CrEmp.Cgcs). Marcadores: # nota/CNPJ, $ serie/nota,
    * % numero de serie, ! relacao de subniveis (este grava em ObsEs no
    * legado e aqui devolve o texto ao chamador).
    *====================================================================
    FUNCTION ObterObservacaoPadrao(par_nCodObs, par_cCursorSub, par_cCnpjEmp)
        LOCAL loc_cTexto, loc_cObsBase, loc_cMarca, loc_nPos, loc_nVez, loc_nRet, loc_lSub, loc_oErro
        loc_cTexto = ""
        THIS.this_lObsEmEs = .F.
        loc_lSub = (VARTYPE(par_cCursorSub) = "C" AND !EMPTY(par_cCursorSub) AND USED(par_cCursorSub))
        TRY
            IF USED("cursor_4c_InfObs")
                USE IN cursor_4c_InfObs
            ENDIF
            loc_nRet = SQLEXEC(gnConnHandle, ;
                "SELECT codigos, observas FROM SigCdObs WHERE codigos = " + FormatarNumeroSQL(par_nCodObs, 0), ;
                "cursor_4c_InfObs")
            IF loc_nRet > 0 AND USED("cursor_4c_InfObs") AND RECCOUNT("cursor_4c_InfObs") > 0
                SELECT cursor_4c_InfObs
                GO TOP
                loc_cObsBase = TratarNulo(observas, "C")
                DO CASE
                    CASE "#" $ loc_cObsBase
                        loc_nPos = AT("#", loc_cObsBase)
                        loc_cTexto = SUBSTR(loc_cObsBase, 1, loc_nPos - 1)
                        IF loc_lSub
                            SELECT (par_cCursorSub)
                            SCAN
                                IF codigos = 0
                                    LOOP
                                ENDIF
                                loc_cTexto = loc_cTexto + " " + ;
                                    IIF(!EMPTY(LEFT(ecfs, 3)), LEFT(ecfs, 3) + "/", "") + ;
                                    notas + " / " + TRANSFORM(par_cCnpjEmp)
                            ENDSCAN
                        ENDIF
                        loc_cTexto = loc_cTexto + SUBSTR(loc_cObsBase, loc_nPos + 1)
                    CASE "$" $ loc_cObsBase
                        loc_nPos = AT("$", loc_cObsBase)
                        loc_cTexto = SUBSTR(loc_cObsBase, 1, loc_nPos - 1)
                        loc_nVez = 1
                        IF loc_lSub
                            SELECT (par_cCursorSub)
                            SCAN
                                IF codigos = 0
                                    LOOP
                                ENDIF
                                loc_cTexto = loc_cTexto + IIF(loc_nVez = 1, " ", ",") + series + " / " + notas
                                loc_nVez = 2
                            ENDSCAN
                        ENDIF
                        loc_cTexto = loc_cTexto + SUBSTR(loc_cObsBase, loc_nPos + 1)
                    CASE "%" $ loc_cObsBase
                        loc_nPos = AT("%", loc_cObsBase)
                        loc_cTexto = SUBSTR(loc_cObsBase, 1, loc_nPos - 1)
                        IF loc_lSub
                            SELECT (par_cCursorSub)
                            SCAN
                                IF codigos = 0
                                    LOOP
                                ENDIF
                                loc_cTexto = loc_cTexto + " " + ALLTRIM(nemps)
                            ENDSCAN
                        ENDIF
                        loc_cTexto = loc_cTexto + SUBSTR(loc_cObsBase, loc_nPos + 1)
                    CASE "!" $ loc_cObsBase
                        THIS.this_lObsEmEs = .T.
                        loc_nPos = AT("!", loc_cObsBase)
                        loc_cTexto = SUBSTR(loc_cObsBase, 1, loc_nPos - 1)
                        IF loc_lSub
                            SELECT (par_cCursorSub)
                            SCAN
                                IF codigos = 0
                                    LOOP
                                ENDIF
                                loc_cTexto = loc_cTexto + "/" + STR(codigos)
                            ENDSCAN
                        ENDIF
                        loc_cTexto = loc_cTexto + SUBSTR(loc_cObsBase, loc_nPos + 1)
                    OTHERWISE
                        loc_cTexto = loc_cObsBase
                ENDCASE
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao montar observa" + CHR(231) + CHR(227) + "o padr" + CHR(227) + "o: " + loc_oErro.Message, "sigopinfBO.ObterObservacaoPadrao")
            loc_cTexto = ""
        ENDTRY
        IF USED("cursor_4c_InfObs")
            USE IN cursor_4c_InfObs
        ENDIF
        RETURN loc_cTexto
    ENDFUNC

    *====================================================================
    * ObterCnpjEmpresa - CrEmp.Cgcs do Init legado (SigCdEmp por Cemps)
    *====================================================================
    FUNCTION ObterCnpjEmpresa()
        LOCAL loc_nRet, loc_oErro
        THIS.this_cCnpjEmpresa = ""
        TRY
            IF !EMPTY(THIS.this_cEmpresa)
                IF USED("cursor_4c_EmpCgc")
                    USE IN cursor_4c_EmpCgc
                ENDIF
                loc_nRet = SQLEXEC(gnConnHandle, ;
                    "SELECT cgcs FROM SigCdEmp WHERE cemps = " + EscaparSQL(THIS.this_cEmpresa), "cursor_4c_EmpCgc")
                IF loc_nRet > 0 AND USED("cursor_4c_EmpCgc")
                    THIS.this_cCnpjEmpresa = THIS.LerTextoCursor("cursor_4c_EmpCgc", "cgcs")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao consultar a empresa: " + loc_oErro.Message, "sigopinfBO.ObterCnpjEmpresa")
        ENDTRY
        IF USED("cursor_4c_EmpCgc")
            USE IN cursor_4c_EmpCgc
        ENDIF
        RETURN THIS.this_cCnpjEmpresa
    ENDFUNC

    *====================================================================
    * ConsultarSituacaoConta - Bloco ExibSits = 4 dos Valid de conta do legado.
    * Preenche this_cSitMensagem (exibir quando DispMovs = 1),
    * this_lSitBloqueiaMov e this_lSitBloqueiaDesc. Devolve .T. se houve
    * situacao a exibir.
    *====================================================================
    FUNCTION ConsultarSituacaoConta(par_cConta)
        LOCAL loc_lExibir, loc_nRet, loc_cSit, loc_cDesc, loc_oErro
        loc_lExibir = .F.
        THIS.this_cSitMensagem = ""
        THIS.this_lSitBloqueiaMov = .F.
        THIS.this_lSitBloqueiaDesc = .F.
        IF THIS.this_nExibSits = 4 AND !EMPTY(par_cConta)
            TRY
                IF USED("cursor_4c_SitCli")
                    USE IN cursor_4c_SitCli
                ENDIF
                IF USED("cursor_4c_SitCst")
                    USE IN cursor_4c_SitCst
                ENDIF
                loc_nRet = SQLEXEC(gnConnHandle, ;
                    "SELECT * FROM SigCdCli WHERE iclis = " + EscaparSQL(par_cConta), "cursor_4c_SitCli")
                IF loc_nRet > 0 AND USED("cursor_4c_SitCli") AND RECCOUNT("cursor_4c_SitCli") > 0
                    loc_cSit = THIS.LerTextoCursor("cursor_4c_SitCli", "situas")
                    loc_nRet = SQLEXEC(gnConnHandle, ;
                        "SELECT * FROM SigCdCst WHERE codigos = " + EscaparSQL(loc_cSit), "cursor_4c_SitCst")
                    IF loc_nRet > 0 AND USED("cursor_4c_SitCst") AND RECCOUNT("cursor_4c_SitCst") > 0
                        loc_cDesc = IIF(EMPTY(THIS.LerTextoCursor("cursor_4c_SitCst", "descr2s")), ;
                            THIS.LerTextoCursor("cursor_4c_SitCst", "descrs"), ;
                            THIS.LerTextoCursor("cursor_4c_SitCst", "descr2s"))
                        IF THIS.LerNumeroCursor("cursor_4c_SitCst", "dispmovs") = 1
                            THIS.this_cSitMensagem = ALLTRIM(loc_cSit) + " - " + ALLTRIM(loc_cDesc) + CHR(13) + ;
                                TRANSFORM(THIS.LerNumeroCursor("cursor_4c_SitCli", "vultcomps"), "@Z 999,999,999.99") + ;
                                CHR(13) + THIS.LerTextoCursor("cursor_4c_SitCli", "codigos")
                            loc_lExibir = .T.
                            THIS.this_lSitBloqueiaMov = (THIS.LerNumeroCursor("cursor_4c_SitCst", "blqmovs") = 1)
                        ENDIF
                        IF THIS.this_nValVars < 0 AND THIS.LerNumeroCursor("cursor_4c_SitCst", "blqdescs") = 1
                            THIS.this_lSitBloqueiaDesc = .T.
                            THIS.this_cSitMensagem = THIS.this_cSitMensagem + IIF(loc_lExibir, CHR(13) + CHR(13), "") + ;
                                ALLTRIM(loc_cSit) + " - " + ALLTRIM(loc_cDesc) + CHR(13) + ;
                                " Desconto Bloqueado Pela Situa" + CHR(231) + CHR(227) + "o da Conta "
                            loc_lExibir = .T.
                        ENDIF
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                MsgErro("Erro ao consultar a situa" + CHR(231) + CHR(227) + "o da conta: " + loc_oErro.Message, "sigopinfBO.ConsultarSituacaoConta")
                loc_lExibir = .F.
            ENDTRY
            IF USED("cursor_4c_SitCli")
                USE IN cursor_4c_SitCli
            ENDIF
            IF USED("cursor_4c_SitCst")
                USE IN cursor_4c_SitCst
            ENDIF
        ENDIF
        RETURN loc_lExibir
    ENDFUNC

    *====================================================================
    * LocalizarContaPorCpf - SigCdCli por cpfs (LostFocus do getCpfs legado).
    * Devolve a quantidade de contas e deixa a primeira em this_cContaLocalizada.
    *====================================================================
    FUNCTION LocalizarContaPorCpf(par_cCpf)
        LOCAL loc_nQtd, loc_nRet, loc_oErro
        loc_nQtd = 0
        THIS.this_cContaLocalizada = ""
        TRY
            IF !EMPTY(par_cCpf)
                IF USED("cursor_4c_CpfCli")
                    USE IN cursor_4c_CpfCli
                ENDIF
                loc_nRet = SQLEXEC(gnConnHandle, ;
                    "SELECT iclis FROM SigCdCli WHERE cpfs = " + EscaparSQL(par_cCpf), "cursor_4c_CpfCli")
                IF loc_nRet > 0 AND USED("cursor_4c_CpfCli")
                    loc_nQtd = RECCOUNT("cursor_4c_CpfCli")
                    IF loc_nQtd > 0
                        SELECT cursor_4c_CpfCli
                        GO TOP
                        THIS.this_cContaLocalizada = ALLTRIM(TratarNulo(iclis, ""))
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao consultar CPF/CNPJ: " + loc_oErro.Message, "sigopinfBO.LocalizarContaPorCpf")
            loc_nQtd = 0
        ENDTRY
        IF USED("cursor_4c_CpfCli")
            USE IN cursor_4c_CpfCli
        ENDIF
        RETURN loc_nQtd
    ENDFUNC

    *====================================================================
    * ObterGrupoPadraoCliente - SigCdPam.grpadclis (grupo do cadastro de conta)
    *====================================================================
    FUNCTION ObterGrupoPadraoCliente()
        LOCAL loc_cGrupo, loc_nRet, loc_oErro
        loc_cGrupo = ""
        TRY
            IF USED("cursor_4c_PamGrp")
                USE IN cursor_4c_PamGrp
            ENDIF
            loc_nRet = SQLEXEC(gnConnHandle, "SELECT grpadclis FROM SigCdPam", "cursor_4c_PamGrp")
            IF loc_nRet > 0 AND USED("cursor_4c_PamGrp")
                loc_cGrupo = THIS.LerTextoCursor("cursor_4c_PamGrp", "grpadclis")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao consultar o grupo padr" + CHR(227) + "o: " + loc_oErro.Message, "sigopinfBO.ObterGrupoPadraoCliente")
        ENDTRY
        IF USED("cursor_4c_PamGrp")
            USE IN cursor_4c_PamGrp
        ENDIF
        RETURN ALLTRIM(loc_cGrupo)
    ENDFUNC

    *====================================================================
    * ImpressoraFiscalCadastrada - Valid do getNemps: SIGFIMPF por cimpfabs,
    * com o numero de serie codificado por fDecriptografar (como o legado).
    * Devolve -1 em falha de conexao, 0 nao cadastrada, 1 cadastrada.
    *====================================================================
    FUNCTION ImpressoraFiscalCadastrada(par_cNumSerie)
        LOCAL loc_nResultado, loc_nRet, loc_oErro
        loc_nResultado = 0
        TRY
            IF USED("cursor_4c_ImpFis")
                USE IN cursor_4c_ImpFis
            ENDIF
            loc_nRet = SQLEXEC(gnConnHandle, ;
                "SELECT cimpfabs FROM SIGFIMPF WHERE cimpfabs = " + EscaparSQL(fDecriptografar(ALLTRIM(par_cNumSerie))), ;
                "cursor_4c_ImpFis")
            IF loc_nRet < 1
                loc_nResultado = -1
            ELSE
                loc_nResultado = IIF(RECCOUNT("cursor_4c_ImpFis") > 0, 1, 0)
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao consultar a impressora fiscal: " + loc_oErro.Message, "sigopinfBO.ImpressoraFiscalCadastrada")
            loc_nResultado = -1
        ENDTRY
        IF USED("cursor_4c_ImpFis")
            USE IN cursor_4c_ImpFis
        ENDIF
        RETURN loc_nResultado
    ENDFUNC

    *====================================================================
    * ObterContaEntregaSubNivel - DtEntrs = 5: conta de entrega do subnivel.
    * Usa a primeira linha de TmpOperacao (cursor do movimento pai):
    * dope = Val(Left(Str(codigos,10),4)) em SigCdOpe.ndopes e
    * nume = Val(Right(Str(codigos,10),6)). Devolve a conta ou "".
    *====================================================================
    FUNCTION ObterContaEntregaSubNivel()
        LOCAL loc_cConta, loc_nCodigo, loc_cEmpSub, loc_cDope, loc_nNume, loc_nRet, loc_oErro
        loc_cConta = ""
        TRY
            IF USED("TmpOperacao") AND RECCOUNT("TmpOperacao") > 0
                SELECT TmpOperacao
                GO TOP
                loc_nCodigo = TratarNulo(codigos, "N")
                loc_cEmpSub = TratarNulo(empsubns, "C")
                loc_cDope = ""
                IF USED("cursor_4c_SubOpe")
                    USE IN cursor_4c_SubOpe
                ENDIF
                loc_nRet = SQLEXEC(gnConnHandle, ;
                    "SELECT dopes FROM SigCdOpe WHERE ndopes = " + ;
                    FormatarNumeroSQL(VAL(LEFT(STR(loc_nCodigo, 10), 4)), 0), "cursor_4c_SubOpe")
                IF loc_nRet > 0
                    loc_cDope = THIS.LerTextoCursor("cursor_4c_SubOpe", "dopes")
                ENDIF
                IF !EMPTY(loc_cDope)
                    loc_nNume = VAL(RIGHT(STR(loc_nCodigo, 10), 6))
                    IF USED("cursor_4c_SubMov")
                        USE IN cursor_4c_SubMov
                    ENDIF
                    loc_nRet = SQLEXEC(gnConnHandle, ;
                        "SELECT contaes FROM SigMvCab WHERE empdopnums = " + ;
                        EscaparSQL(PADR(loc_cEmpSub, 3) + PADR(loc_cDope, 20) + STR(loc_nNume, 6)), "cursor_4c_SubMov")
                    IF loc_nRet > 0
                        loc_cConta = ALLTRIM(THIS.LerTextoCursor("cursor_4c_SubMov", "contaes"))
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao obter a conta do subn" + CHR(237) + "vel: " + loc_oErro.Message, "sigopinfBO.ObterContaEntregaSubNivel")
            loc_cConta = ""
        ENDTRY
        IF USED("cursor_4c_SubOpe")
            USE IN cursor_4c_SubOpe
        ENDIF
        IF USED("cursor_4c_SubMov")
            USE IN cursor_4c_SubMov
        ENDIF
        RETURN loc_cConta
    ENDFUNC

    *====================================================================
    * ObterFaixaObservacao - Faixa de codigos de observacao permitida:
    * SigCdOpe.obsinis/obsfins, refinada por SigCdOop (operacao + CFOP) quando
    * ChkCFOP <> 2. Devolve por referencia o inicio e o fim da faixa.
    *====================================================================
    FUNCTION ObterFaixaObservacao(par_cCfop, par_nIni, par_nFim)
        LOCAL loc_lOk, loc_nRet, loc_oErro
        loc_lOk = .F.
        par_nIni = 0
        par_nFim = 999
        TRY
            IF USED("cursor_4c_FxOpe")
                USE IN cursor_4c_FxOpe
            ENDIF
            loc_nRet = SQLEXEC(gnConnHandle, ;
                "SELECT obsinis, obsfins FROM SigCdOpe WHERE dopes = " + EscaparSQL(THIS.this_cOperacao), ;
                "cursor_4c_FxOpe")
            IF loc_nRet > 0 AND USED("cursor_4c_FxOpe") AND RECCOUNT("cursor_4c_FxOpe") > 0
                IF THIS.LerNumeroCursor("cursor_4c_FxOpe", "obsinis") > 0
                    par_nIni = THIS.LerNumeroCursor("cursor_4c_FxOpe", "obsinis")
                ENDIF
                IF THIS.LerNumeroCursor("cursor_4c_FxOpe", "obsfins") > 0
                    par_nFim = THIS.LerNumeroCursor("cursor_4c_FxOpe", "obsfins")
                ENDIF
                loc_lOk = .T.
            ENDIF
            IF loc_lOk AND !EMPTY(par_cCfop) AND THIS.this_nChkCfop <> 2
                IF USED("cursor_4c_FxCfo")
                    USE IN cursor_4c_FxCfo
                ENDIF
                loc_nRet = SQLEXEC(gnConnHandle, ;
                    "SELECT obsinis, obsfins FROM SigCdOop WHERE dopes = " + EscaparSQL(THIS.this_cOperacao) + ;
                    " AND cfops = " + EscaparSQL(par_cCfop), "cursor_4c_FxCfo")
                IF loc_nRet > 0 AND USED("cursor_4c_FxCfo") AND RECCOUNT("cursor_4c_FxCfo") > 0
                    IF THIS.LerNumeroCursor("cursor_4c_FxCfo", "obsinis") > 0
                        par_nIni = THIS.LerNumeroCursor("cursor_4c_FxCfo", "obsinis")
                    ENDIF
                    IF THIS.LerNumeroCursor("cursor_4c_FxCfo", "obsfins") > 0
                        par_nFim = THIS.LerNumeroCursor("cursor_4c_FxCfo", "obsfins")
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao obter faixa de observa" + CHR(231) + CHR(227) + "o: " + loc_oErro.Message, "sigopinfBO.ObterFaixaObservacao")
            loc_lOk = .F.
        ENDTRY
        IF USED("cursor_4c_FxOpe")
            USE IN cursor_4c_FxOpe
        ENDIF
        IF USED("cursor_4c_FxCfo")
            USE IN cursor_4c_FxCfo
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *====================================================================
    * ObterCodigoObsPadrao - Observacao padrao da operacao (SigCdOpe.obspads),
    * trocada pela de SigCdOop (operacao + CFOP) quando ChkCFOP <> 2.
    *====================================================================
    FUNCTION ObterCodigoObsPadrao(par_cCfop)
        LOCAL loc_nCodigo, loc_nRet, loc_oErro
        loc_nCodigo = VAL(ALLTRIM(THIS.this_cObsPads))
        TRY
            IF THIS.this_nChkCfop <> 2 AND !EMPTY(par_cCfop)
                IF USED("cursor_4c_OopPad")
                    USE IN cursor_4c_OopPad
                ENDIF
                loc_nRet = SQLEXEC(gnConnHandle, ;
                    "SELECT obspads FROM SigCdOop WHERE dopes = " + EscaparSQL(THIS.this_cOperacao) + ;
                    " AND cfops = " + EscaparSQL(par_cCfop), "cursor_4c_OopPad")
                IF loc_nRet > 0 AND USED("cursor_4c_OopPad") AND RECCOUNT("cursor_4c_OopPad") > 0
                    IF THIS.LerNumeroCursor("cursor_4c_OopPad", "obspads") > 0
                        loc_nCodigo = THIS.LerNumeroCursor("cursor_4c_OopPad", "obspads")
                    ELSE
                        IF VAL(THIS.LerTextoCursor("cursor_4c_OopPad", "obspads")) > 0
                            loc_nCodigo = VAL(THIS.LerTextoCursor("cursor_4c_OopPad", "obspads"))
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao obter observa" + CHR(231) + CHR(227) + "o padr" + CHR(227) + "o: " + loc_oErro.Message, "sigopinfBO.ObterCodigoObsPadrao")
        ENDTRY
        IF USED("cursor_4c_OopPad")
            USE IN cursor_4c_OopPad
        ENDIF
        RETURN loc_nCodigo
    ENDFUNC

    *====================================================================
    * ValidarDados - Regras do cntBotoes.btnSelItens.Click legado
    * (INSERIR / ALTERAR). Preenche this_cMensagemErro e this_cCampoFoco.
    * Prazo fora da faixa NAO falha direto: devolve .F. com
    * this_cMotivoLiberacao para o form pedir liberacao (SigOpSen).
    *====================================================================
    FUNCTION ValidarDados()
        LOCAL loc_lValido, loc_dMinimo, loc_dMaximo, loc_dPrazo, loc_dBase
        loc_lValido = .T.
        THIS.this_cCampoFoco = ""
        THIS.this_cMotivoLiberacao = ""
        THIS.this_cMensagemErro = ""

        IF !INLIST(THIS.this_cModoEscolha, "INSERIR", "ALTERAR")
            RETURN .T.
        ENDIF

        *-- Observacao obrigatoria (DigObs = 3)
        IF loc_lValido AND THIS.this_nDigObs = 3 AND (EMPTY(THIS.this_nCodObs) OR EMPTY(THIS.this_cObses))
            THIS.this_cMensagemErro = "Obrigat" + CHR(243) + "rio Informar " + ;
                IIF(EMPTY(THIS.this_nCodObs), "C" + CHR(243) + "digo da ", "") + ;
                "Observa" + CHR(231) + CHR(227) + "o para essa Opera" + CHR(231) + CHR(227) + "o ..."
            THIS.this_cCampoFoco = IIF(EMPTY(THIS.this_nCodObs), "CODOBS", "DESOBS")
            loc_lValido = .F.
        ENDIF

        *-- Data de emissao obrigatoria (DtEmis = 3)
        IF loc_lValido AND EMPTY(THIS.this_dDtEmis) AND THIS.this_nDtEmis = 3
            THIS.this_cMensagemErro = "Data de Emiss" + CHR(227) + "o do Documento precisa ser informada ..."
            THIS.this_cCampoFoco = "EMISS"
            loc_lValido = .F.
        ENDIF

        *-- Prazo de entrega (DtEntrs = 1, 4 ou 6)
        IF loc_lValido AND INLIST(THIS.this_nDtEntrs, 1, 4, 6)
            IF EMPTY(THIS.this_dPrazoEnts)
                THIS.this_cMensagemErro = "Prazo de Entrega deve ser informado..."
                THIS.this_cCampoFoco = "ENTREGAS"
                loc_lValido = .F.
            ELSE
                loc_dPrazo = ConverterParaData(THIS.this_dPrazoEnts)
                loc_dBase  = ConverterParaData(THIS.this_dDatas)
                IF loc_dPrazo < loc_dBase
                    THIS.this_cMensagemErro = "Prazo de Entrega deve ser maior que a Data da Movimenta" + CHR(231) + CHR(227) + "o..."
                    THIS.this_cCampoFoco = "ENTREGAS"
                    loc_lValido = .F.
                ENDIF
            ENDIF
            IF loc_lValido AND THIS.this_nMinEnts > 0 AND !THIS.this_lPrazoLiberado
                loc_dMinimo = loc_dBase + THIS.this_nMinEnts
                IF loc_dPrazo < loc_dMinimo
                    THIS.this_cMensagemErro = "Prazo de Entrega M" + CHR(237) + "nimo " + CHR(233) + " " + DTOC(loc_dMinimo) + "..."
                    THIS.this_cCampoFoco = "ENTREGAS"
                    THIS.this_cMotivoLiberacao = "MINIMO"
                    THIS.this_dPrazoLimite = loc_dMinimo
                    loc_lValido = .F.
                ENDIF
            ENDIF
            IF loc_lValido AND THIS.this_nMaxEnts > 0 AND !THIS.this_lPrazoLiberado
                loc_dMaximo = loc_dBase + THIS.this_nMaxEnts
                IF loc_dPrazo > loc_dMaximo
                    THIS.this_cMensagemErro = "Prazo de Entrega M" + CHR(225) + "ximo " + CHR(233) + " " + DTOC(loc_dMaximo) + "..."
                    THIS.this_cCampoFoco = "ENTREGAS"
                    THIS.this_cMotivoLiberacao = "MAXIMO"
                    THIS.this_dPrazoLimite = loc_dMaximo
                    loc_lValido = .F.
                ENDIF
            ENDIF
        ENDIF

        *-- Data de recepcao (DigRecs = 1)
        IF loc_lValido AND THIS.this_nDigRecs = 1 AND EMPTY(THIS.this_dDtRecs)
            THIS.this_cMensagemErro = "Data de Recep" + CHR(231) + CHR(227) + "o deve ser informada ..."
            THIS.this_cCampoFoco = "RECEPCAOS"
            loc_lValido = .F.
        ENDIF

        *-- Dados do ECF (CupFis = 4)
        IF loc_lValido AND THIS.this_nCupFis = 4
            IF EMPTY(THIS.this_cEcfs)
                THIS.this_cMensagemErro = "N" + CHR(250) + "mero do ECF Precisa Ser Informado..."
                THIS.this_cCampoFoco = "ECFS"
                loc_lValido = .F.
            ELSE
                IF EMPTY(THIS.this_cNemps)
                    THIS.this_cMensagemErro = "N" + CHR(250) + "mero de S" + CHR(233) + "rie da Impressora Precisa Ser Informado..."
                    THIS.this_cCampoFoco = "NEMPS"
                    loc_lValido = .F.
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lValido
    ENDFUNC

    *====================================================================
    * AntesDeGravar - Normaliza o numero da nota quando EditDocs = 4
    * (legado: Transform(Val(Notas),'@l 999999') nos itens do movimento)
    *====================================================================
    FUNCTION AntesDeGravar()
        IF THIS.this_nEditDocs = 4
            THIS.this_cNotas = TRANSFORM(VAL(THIS.this_cNotas), "@L 999999")
        ENDIF
        RETURN .T.
    ENDFUNC

    *====================================================================
    * Inserir - O formulario so complementa um movimento que ja existe
    * (o INSERT do SigMvCab pertence ao formulario de movimento chamador),
    * entao a inclusao direta aqui eh recusada de forma explicita.
    *====================================================================
    FUNCTION Inserir()
        THIS.this_cMensagemErro = "Este formul" + CHR(225) + "rio apenas complementa um movimento existente; " + ;
            "a inclus" + CHR(227) + "o " + CHR(233) + " feita pelo movimento."
        RETURN .F.
    ENDFUNC

    *====================================================================
    * Atualizar - Grava os campos de Informacoes Gerais no SigMvCab
    * (modo Direta do legado: UPDATE do registro + vencimentos das parcelas)
    *====================================================================
    FUNCTION Atualizar()
        LOCAL loc_lSucesso, loc_cSQL, loc_nRet, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cMensagemErro = "Chave do movimento n" + CHR(227) + "o informada"
                loc_lSucesso = .F.
            ELSE
                loc_cSQL = "UPDATE SigMvCab SET " + ;
                    "qtdes = " + FormatarNumeroSQL(THIS.this_nQtdes, 0) + ", " + ;
                    "espes = " + EscaparSQL(LEFT(THIS.this_cEspes, 10)) + ", " + ;
                    "pliqs = " + FormatarNumeroSQL(THIS.this_nPLiqs, 2) + ", " + ;
                    "pbrus = " + FormatarNumeroSQL(THIS.this_nPBrus, 2) + ", " + ;
                    "valtrans = " + FormatarNumeroSQL(THIS.this_nValTrans, 2) + ", "
                loc_cSQL = loc_cSQL + ;
                    "codobs = " + FormatarNumeroSQL(THIS.this_nCodObs, 0) + ", " + ;
                    "obses = " + EscaparSQL(ALLTRIM(THIS.this_cObses)) + ", " + ;
                    "codobs2 = " + EscaparSQL(LEFT(THIS.this_cCodObs2, 60)) + ", " + ;
                    "protats = " + FormatarNumeroSQL(THIS.this_nProtats, 0) + ", " + ;
                    "npedclis = " + FormatarNumeroSQL(THIS.this_nPedClis, 0) + ", " + ;
                    "nlivdg = " + FormatarNumeroSQL(THIS.this_nLivDg, 0) + ", "
                loc_cSQL = loc_cSQL + ;
                    "contaes = " + EscaparSQL(LEFT(THIS.this_cContaEs, 10)) + ", " + ;
                    "localents = " + FormatarNumeroSQL(THIS.this_nLocalEnts, 0) + ", " + ;
                    "mascnum = " + EscaparSQL(LEFT(THIS.this_cMascNum, 10)) + ", " + ;
                    "notas = " + EscaparSQL(LEFT(THIS.this_cNotas, 6)) + ", " + ;
                    "numeronota = " + EscaparSQL(LEFT(THIS.this_cNumeroNota, 10)) + ", " + ;
                    "ecfs = " + EscaparSQL(LEFT(THIS.this_cEcfs, 7)) + ", " + ;
                    "nemps = " + EscaparSQL(LEFT(THIS.this_cNemps, 40)) + ", "
                loc_cSQL = loc_cSQL + ;
                    "dtemis = " + FormatarDataSQL(THIS.this_dDtEmis) + ", " + ;
                    "prazoents = " + FormatarDataSQL(THIS.this_dPrazoEnts) + ", " + ;
                    "dtrecs = " + FormatarDataSQL(THIS.this_dDtRecs) + ", " + ;
                    "przclis = " + FormatarDataSQL(THIS.this_dPrzClis) + ", " + ;
                    "dtalts = GETDATE() " + ;
                    "WHERE cidchaves = " + EscaparSQL(THIS.this_cCidChaves)

                loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL)
                IF loc_nRet > 0
                    loc_lSucesso = .T.
                    IF THIS.this_lAlteracaoDireta
                        loc_lSucesso = THIS.RecalcularVencimentosParcelas()
                    ENDIF
                    IF loc_lSucesso
                        THIS.RegistrarAuditoria("ALTERAR")
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Falha ao gravar Informa" + CHR(231) + CHR(245) + "es Gerais" + CHR(13) + CapturarErroSQL()
                    MsgErro(THIS.this_cMensagemErro, "sigopinfBO.Atualizar")
                    loc_lSucesso = .F.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro ao atualizar: " + loc_oErro.Message
            MsgErro(THIS.this_cMensagemErro + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigopinfBO.Atualizar")
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * AtualizarObservacao - Caminho CONSULTAR do legado: com acesso ALTINFO
    * so a observacao (obses) eh gravada.
    *====================================================================
    FUNCTION AtualizarObservacao()
        LOCAL loc_lSucesso, loc_nRet, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF !THIS.this_lPermiteAltInfo OR THIS.this_cModoEscolha != "CONSULTAR"
                loc_lSucesso = .T.
            ELSE
                IF EMPTY(THIS.this_cCidChaves)
                    THIS.this_cMensagemErro = "Chave do movimento n" + CHR(227) + "o informada"
                    MsgErro(THIS.this_cMensagemErro, "sigopinfBO.AtualizarObservacao")
                ELSE
                    loc_nRet = SQLEXEC(gnConnHandle, ;
                        "UPDATE SigMvCab SET obses = " + EscaparSQL(ALLTRIM(THIS.this_cObses)) + ;
                        " WHERE cidchaves = " + EscaparSQL(THIS.this_cCidChaves))
                    IF loc_nRet > 0
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "Falha ao gravar a observa" + CHR(231) + CHR(227) + "o" + CHR(13) + CapturarErroSQL()
                        MsgErro(THIS.this_cMensagemErro, "sigopinfBO.AtualizarObservacao")
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro em AtualizarObservacao: " + loc_oErro.Message
            MsgErro(THIS.this_cMensagemErro, "sigopinfBO.AtualizarObservacao")
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * RecalcularVencimentosParcelas - Vencimentos das parcelas (SigMvPar)
    * com tipo de vencimento 2, a partir do prazo de entrega, pulando
    * feriados/fins de semana (SigCdFer). Transcricao do metodo "return"
    * do legado: dentro de cada grupo Fpags+CnIdTefs o vencimento avanca um
    * mes (tVens = F) ou Dias dias a cada parcela. Feriados vem de
    * SigCdFer, com a contagem do legado (conta ao menos 1 dia).
    *====================================================================
    FUNCTION RecalcularVencimentosParcelas()
        LOCAL loc_lSucesso, loc_nRet, loc_cSQL, loc_dVenc, loc_nDias, loc_cTven
        LOCAL loc_cGrupoFpg, loc_cGrupoTef, loc_nFer, loc_lVerd, loc_oErro, loc_lFalha
        loc_lSucesso = .F.
        loc_lFalha = .F.
        TRY
            loc_cSQL = "SELECT a.cidchaves, a.fpags, a.cnidtefs, a.parcs, a.vencs, " + ;
                "b.tpvencs, b.entradas, b.dias, b.tvens " + ;
                "FROM SigMvPar a, SigOpFp b " + ;
                "WHERE a.empdopnums = " + EscaparSQL(THIS.this_cEmpDopNums) + " " + ;
                "AND a.fpags = b.fpags"
            IF USED("cursor_4c_ParTmp")
                USE IN cursor_4c_ParTmp
            ENDIF
            loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ParTmp")
            IF loc_nRet > 0
                loc_nRet = SQLEXEC(gnConnHandle, "SELECT datas FROM SigCdFer", "cursor_4c_FerTmp")
            ENDIF
            IF loc_nRet > 0
                *-- Parcelas ordenadas como o INDEX ON Fpags + cnidTefs + Str(Parcs,2) do legado
                SELECT cidchaves, fpags, cnidtefs, parcs, tpvencs, entradas, dias, tvens ;
                    FROM cursor_4c_ParTmp ;
                    ORDER BY fpags, cnidtefs, parcs ;
                    INTO CURSOR cursor_4c_ParOrd READWRITE
                *-- Feriados indexados por data (DTOS) para o SEEK
                SELECT cursor_4c_FerTmp
                INDEX ON DTOS(ConverterParaData(datas)) TAG datas

                SELECT cursor_4c_ParOrd
                GO TOP
                DO WHILE !EOF("cursor_4c_ParOrd") AND !loc_lFalha
                    IF cursor_4c_ParOrd.tpvencs = 2
                        loc_dVenc     = ConverterParaData(THIS.this_dPrazoEnts) + cursor_4c_ParOrd.entradas
                        loc_nDias     = cursor_4c_ParOrd.dias
                        loc_cTven     = cursor_4c_ParOrd.tvens
                        loc_cGrupoFpg = cursor_4c_ParOrd.fpags
                        loc_cGrupoTef = cursor_4c_ParOrd.cnidtefs
                        DO WHILE !EOF("cursor_4c_ParOrd") AND !loc_lFalha AND ;
                                cursor_4c_ParOrd.fpags == loc_cGrupoFpg AND cursor_4c_ParOrd.cnidtefs == loc_cGrupoTef
                            loc_nFer = 0
                            loc_lVerd = .T.
                            SELECT cursor_4c_FerTmp
                            SEEK DTOS(loc_dVenc) ORDER TAG datas
                            DO WHILE loc_lVerd AND !EOF("cursor_4c_FerTmp")
                                loc_nFer = loc_nFer + 1
                                SKIP IN cursor_4c_FerTmp
                                IF EOF("cursor_4c_FerTmp") OR ;
                                   (loc_dVenc + loc_nFer) != ConverterParaData(cursor_4c_FerTmp.datas) OR ;
                                   DOW(loc_dVenc + loc_nFer) = 1 OR DOW(loc_dVenc + loc_nFer) = 7
                                    loc_lVerd = .F.
                                ENDIF
                            ENDDO
                            loc_dVenc = loc_dVenc + loc_nFer
                            loc_nRet = SQLEXEC(gnConnHandle, ;
                                "UPDATE SigMvPar SET vencs = " + FormatarDataSQL(loc_dVenc) + ;
                                " WHERE cidchaves = " + EscaparSQL(cursor_4c_ParOrd.cidchaves))
                            IF loc_nRet < 0
                                loc_lFalha = .T.
                            ENDIF
                            IF loc_cTven == "F"
                                loc_dVenc = GOMONTH(loc_dVenc, 1)
                            ELSE
                                loc_dVenc = loc_dVenc + loc_nDias
                            ENDIF
                            SELECT cursor_4c_ParOrd
                            SKIP
                        ENDDO
                    ELSE
                        SELECT cursor_4c_ParOrd
                        SKIP
                    ENDIF
                ENDDO
                IF loc_lFalha
                    THIS.this_cMensagemErro = "Falha ao atualizar os vencimentos das parcelas" + CHR(13) + CapturarErroSQL()
                    MsgErro(THIS.this_cMensagemErro, "sigopinfBO.RecalcularVencimentosParcelas")
                ELSE
                    loc_lSucesso = .T.
                ENDIF
            ELSE
                THIS.this_cMensagemErro = "Falha ao consultar as parcelas do movimento" + CHR(13) + CapturarErroSQL()
                MsgErro(THIS.this_cMensagemErro, "sigopinfBO.RecalcularVencimentosParcelas")
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro em RecalcularVencimentosParcelas: " + loc_oErro.Message
            MsgErro(THIS.this_cMensagemErro + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigopinfBO.RecalcularVencimentosParcelas")
            loc_lSucesso = .F.
        ENDTRY
        IF USED("cursor_4c_ParTmp")
            USE IN cursor_4c_ParTmp
        ENDIF
        IF USED("cursor_4c_ParOrd")
            USE IN cursor_4c_ParOrd
        ENDIF
        IF USED("cursor_4c_FerTmp")
            USE IN cursor_4c_FerTmp
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * LimparDados - Zera as properties da tela
    *====================================================================
    PROCEDURE LimparDados()
        THIS.this_cCidChaves = ""
        THIS.this_cEmpDopNums = ""
        THIS.this_cEmpresa = ""
        THIS.this_cOperacao = ""
        THIS.this_nNumero = 0
        THIS.this_nQtdes = 0
        THIS.this_cEspes = ""
        THIS.this_nPLiqs = 0
        THIS.this_nPBrus = 0
        THIS.this_nValTrans = 0
        THIS.this_nCodObs = 0
        THIS.this_cObses = ""
        THIS.this_cCodObs2 = ""
        THIS.this_nProtats = 0
        THIS.this_nPedClis = 0
        THIS.this_nLivDg = 0
        THIS.this_cContaEs = ""
        THIS.this_cDescContaEs = ""
        THIS.this_cCpfContaEs = ""
        THIS.this_nLocalEnts = 0
        THIS.this_cMascNum = ""
        THIS.this_cNotas = ""
        THIS.this_cNumeroNota = ""
        THIS.this_cEcfs = ""
        THIS.this_cNemps = ""
        THIS.this_dDtEmis = {}
        THIS.this_dDatas = {}
        THIS.this_dPrazoEnts = {}
        THIS.this_dDtRecs = {}
        THIS.this_dPrzClis = {}
        THIS.this_nValVars = 0
        THIS.this_lPrazoLiberado = .F.
        THIS.this_cCampoFoco = ""
        THIS.this_cMotivoLiberacao = ""
    ENDPROC

ENDDEFINE
