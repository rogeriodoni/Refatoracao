SET SAFETY OFF
SET RESOURCE OFF

DEFINE CLASS empBO AS BusinessBase

    *-- Identificacao
    this_cCodigo            = ""
    this_nNumero            = 0

    *-- Razao Social / Fantasia
    this_cRazaoSocial       = ""
    this_cNomeFantasia      = ""
    this_cNomeReduzido      = ""

    *-- Documentos
    this_cCgc               = ""
    this_nTipoCgc           = 0
    this_cIe                = ""
    this_cIm                = ""
    this_cCnae              = ""
    this_cEan13             = ""

    *-- Endereco
    this_cCep               = ""
    this_cPais              = ""
    this_cEndereco          = ""
    this_cNumEndereco       = ""
    this_cComplemento       = ""
    this_cBairro            = ""
    this_cCidade            = ""
    this_cEstado            = ""
    this_nFusoHorario       = 0
    this_cRegiao            = ""

    *-- Contatos
    this_cTelefone1         = ""
    this_cTelefone2         = ""
    this_cFax               = ""
    this_cEmail             = ""

    *-- Responsavel
    this_cResponsavel       = ""
    this_cCargo             = ""
    this_cPostoFiscal       = ""

    *-- Classificacao
    this_nSituacao          = 0
    this_cGrupoEmpresarial  = ""
    this_cClassificacaoEmp  = ""
    this_cGrupoCC           = ""
    this_cContaArls         = ""
    this_cContaC            = ""
    this_cCEstoque          = ""
    this_cCodEmpresa        = ""
    this_cCodRepres         = ""
    this_lEscritorio        = .F.
    this_lAnaVends          = .F.

    *-- Datas e Regime
    this_dDtCadastro        = {}
    this_dDtEncerramento    = {}
    this_dDtInicioOperacao  = {}
    this_cNumProtBx         = ""
    this_dDtProtBx          = {}
    this_nRegimeTrib        = 0

    *-- Aliquotas Page1
    this_nAliqIR            = 0
    this_nServCSLL          = 0
    this_nServPIS           = 0
    this_nServCofins        = 0
    this_nMercIR            = 0
    this_nMercCSLL          = 0
    this_nMercPIS           = 0
    this_nMercCofins        = 0
    this_nAliqCSLL          = 0
    this_nServIR            = 0
    this_nAliqSimples       = 0

    *-- De Olho (opt_mostraImp / opt_mostraPara / AliqImpAprox)
    this_nMostraImp         = 0
    this_nMostraPara        = 0
    this_nAliqImpAprox      = 0

    *-- Email Alerta (cntAlerta - Page1)
    this_cSmtpAlerta        = ""
    this_nPortaAlerta       = 0
    this_cEmailAlerta       = ""
    this_cSenhaAlerta       = ""

    *-- Page2: Impressao e Saida
    this_cImpressora        = ""
    this_cCarrAutomatico    = ""
    this_cEtiqProd          = ""
    this_cMemoBoleto        = ""
    this_cTipoOf            = ""   && coluna tiponfs
    this_nDifPeso           = 0
    this_cEstoqueCtrl       = ""   && coluna verests
    this_cPinPadLinha1      = ""
    this_cPinPadLinha2      = ""
    this_cDopInt            = ""

    *-- Page2: Comissao
    this_nOpcComis          = 0
    this_nPerComis          = 0

    *-- Page2: Invoice CBD
    this_cBanco             = ""
    this_cAgencia           = ""
    this_cConta             = ""
    this_cDac               = ""

    *-- Page2: Sitef / Bonus / Adicional
    this_cEmpSitef          = ""
    this_nPercCreds         = 0
    this_nAdicional         = 0

    *-- Page2: Transporte
    this_nTpTrans           = 0
    this_nAltTrans          = 0

    *-- Page2: Servico Saida
    this_cCodServSaida      = ""
    this_cDescServSaida     = ""

    *-- Page2: Empresa OS / Custo / Mrcf
    this_cEmpBal            = ""
    this_nCalcCustos        = 0
    this_nChkMrcfs          = 0    && coluna nChkMrcfs

    *-- Page2: SEDEX
    this_cContratoDef       = ""
    this_cAgenciaSedex      = ""
    this_cCartaoSedex       = ""

    *-- Page2: Supervisor / Distribuicao / CDL / Briefing
    this_cSupervisor        = ""
    this_cSaiCol            = ""
    this_cCdlSenha          = ""
    this_nBriefing          = 0

    *-- Page2: Email Padrao (cntEmailPad)
    this_cSmtpEmail         = ""
    this_cEmailPad          = ""
    this_cSenhaEmail        = ""
    this_nPortaEmail        = 0

    *-- Page2: E-commerce / Bloqueio / Subtempo / Imagens
    this_nEcommerce         = 0
    this_lBlqDt             = .F.
    this_nBlqDatas          = 0    && blqdatas cru: op_blqdt tem ControlSource direto (0 = nenhum)
    this_nTempoSub          = 0
    this_cImagemFig         = ""
    this_cImagemFigR        = ""

    *-- Page3: CFOP / Moeda / Mrcf
    this_cCfoInt            = ""
    this_cMcTotal           = ""
    this_nMrcf              = 0

    *-- Page3: Grupos e Contas Contabeis (10 pares)
    this_cGrupoIcmsOrig     = ""
    this_cContaIcmsOrig     = ""
    this_cGrupoIcmsDeb      = ""
    this_cContaIcmsDeb      = ""
    this_cGrupoPis          = ""
    this_cContaPis          = ""
    this_cGrupoCofins       = ""
    this_cContaCofins       = ""
    this_cGrupoIpi          = ""
    this_cContaIpi          = ""
    this_cGrupoIcmsDevOrig  = ""
    this_cContaIcmsDevOrig  = ""
    this_cGrupoIcmsDevDeb   = ""
    this_cContaIcmsDevDeb   = ""
    this_cGrupoPisDev       = ""
    this_cContaPisDev       = ""
    this_cGrupoCofDev       = ""
    this_cContaCofDev       = ""
    this_cGrupoIpiDev       = ""
    this_cContaIpiDev       = ""

    *-- Page3: Outras Aliquotas e Configuracoes Fiscais
    this_nPorcCons          = 0
    this_nPorcPis           = 0
    this_nRegTribCat44      = 0
    this_cCcustos           = ""
    this_cPerfil            = ""
    this_nIndica            = 0
    this_cTipoEfd           = ""

    *-- Page3: Email NF-e
    this_cSmtpNfe           = ""
    this_cEmailNfe          = ""
    this_cSenhaNfe          = ""
    this_nPortaNfe          = 0
    this_cPastaEmail        = ""

    *-- Page3: Textos / Logo / Pastas / Regime
    this_cTextoNfe          = ""
    this_cTextoPaf          = ""
    this_cLogo              = ""
    this_cPastaFci          = ""
    this_cRegEsp            = ""
    this_cCodOper           = ""
    this_cCodSMun           = ""

    *-- Page3: Campos Ocultos
    this_cEntCol            = ""
    this_cEmpRel            = ""
    this_nOrdem             = 0

    *-- Page4: NFC-e
    this_cChaveParceiro     = ""
    this_cChaveContrib      = ""
    this_cCsc               = ""

    *-- Imagens (colunas text com o arquivo inteiro, FILETOSTR do legado):
    *-- logos = fundo do sistema, logorels = relatorios, resp_visto = assinatura
    this_cLogos             = ""
    this_cLogoRels          = ""
    this_cRespVisto         = ""
    this_lImagensAlteradas  = .F.

    *-- Proximo Mapa Resumo (GetMrcf): SigSySeq.conteudo + 1, chave cemps+'SIGMRCF'
    this_nProxMrcf          = 1

    PROCEDURE Init
        DODEFAULT()
        THIS.this_cTabela     = "SigCdEmp"
        THIS.this_cCampoChave = "Cemps"
    ENDPROC

    FUNCTION ObterChavePrimaria
        RETURN THIS.this_cCodigo
    ENDFUNC

    *===========================================================================
    * CarregarDoCursor - Mapeia cursor para propriedades do BO
    *===========================================================================
    PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_oErro
        TRY
            SELECT (par_cAliasCursor)

            *-- Identificacao
            THIS.this_cCodigo           = TratarNulo(cemps, "")
            THIS.this_nNumero           = TratarNulo(nemps, 0)

            *-- Razao Social / Fantasia
            THIS.this_cRazaoSocial      = TratarNulo(razsocs, "")
            THIS.this_cNomeFantasia     = TratarNulo(razas, "")
            THIS.this_cNomeReduzido     = TratarNulo(prins, "")

            *-- Documentos
            THIS.this_cCgc              = TratarNulo(cgcs, "")
            THIS.this_nTipoCgc          = TratarNulo(tpemps, 0)
            THIS.this_cIe               = TratarNulo(ies, "")
            THIS.this_cIm               = TratarNulo(ims, "")
            THIS.this_cCnae             = TratarNulo(cnae, "")
            THIS.this_cEan13            = LTRIM(STR(TratarNulo(ean13, 0), 13, 0))

            *-- Endereco
            THIS.this_cCep              = TratarNulo(ceps, "")
            THIS.this_cPais             = TratarNulo(paises, "")
            THIS.this_cEndereco         = TratarNulo(endes, "")
            THIS.this_cNumEndereco      = TratarNulo(numeros, "")
            THIS.this_cComplemento      = TratarNulo(compls, "")
            THIS.this_cBairro           = TratarNulo(bairs, "")
            THIS.this_cCidade           = TratarNulo(cidas, "")
            THIS.this_cEstado           = TratarNulo(estas, "")
            THIS.this_nFusoHorario      = TratarNulo(nfshora1s, 0)
            THIS.this_cRegiao           = TratarNulo(regiaos, "")

            *-- Contatos
            THIS.this_cTelefone1        = TratarNulo(tel1s, "")
            THIS.this_cTelefone2        = TratarNulo(tel2s, "")
            THIS.this_cFax              = TratarNulo(faxs, "")
            THIS.this_cEmail            = TratarNulo(emails, "")

            *-- Responsavel
            THIS.this_cResponsavel      = TratarNulo(resp_nome, "")
            THIS.this_cCargo            = TratarNulo(resp_cargo, "")
            THIS.this_cPostoFiscal      = TratarNulo(pfiscals, "")

            *-- Classificacao
            THIS.this_nSituacao         = TratarNulo(ativas, 0)
            THIS.this_cGrupoEmpresarial = TratarNulo(grupo, "")
            THIS.this_cClassificacaoEmp = TratarNulo(class, "")
            THIS.this_cGrupoCC          = TratarNulo(grufranqs, "")
            THIS.this_cContaArls        = TratarNulo(contarls, "")
            THIS.this_cContaC           = TratarNulo(confranqs, "")
            THIS.this_cCEstoque         = TratarNulo(cestoque, "")
            THIS.this_cCodEmpresa       = LTRIM(STR(TratarNulo(codemps, 0), 4, 0))
            THIS.this_cCodRepres        = TratarNulo(codrepres, "")
            THIS.this_lEscritorio       = (TratarNulo(chkesc, 0) <> 0)
            THIS.this_lAnaVends         = (TratarNulo(oficial1, 0) <> 0)

            *-- Datas e Regime
            THIS.this_dDtCadastro       = TratarNulo(dtcadas, {})
            THIS.this_dDtEncerramento   = TratarNulo(dtencerras, {})
            THIS.this_dDtInicioOperacao = TratarNulo(dtiniops, {})
            THIS.this_cNumProtBx        = LTRIM(STR(TratarNulo(nnumprotbx, 0), 8, 0))
            THIS.this_dDtProtBx         = TratarNulo(dtprotbx, {})
            THIS.this_nRegimeTrib       = TratarNulo(regimes, 0)

            *-- Aliquotas Page1
            THIS.this_nAliqIR           = TratarNulo(airs, 0)
            THIS.this_nServCSLL         = TratarNulo(scslls, 0)
            THIS.this_nServPIS          = TratarNulo(spiss, 0)
            THIS.this_nServCofins       = TratarNulo(scofs, 0)
            THIS.this_nMercIR           = TratarNulo(mirs, 0)
            THIS.this_nMercCSLL         = TratarNulo(mcslls, 0)
            THIS.this_nMercPIS          = TratarNulo(mpiss, 0)
            THIS.this_nMercCofins       = TratarNulo(mcofs, 0)
            THIS.this_nAliqCSLL         = TratarNulo(acslls, 0)
            THIS.this_nServIR           = TratarNulo(sirs, 0)
            THIS.this_nAliqSimples      = TratarNulo(acsn, 0)

            *-- De Olho
            THIS.this_nMostraImp        = TratarNulo(mostraim, 0)
            THIS.this_nMostraPara       = TratarNulo(mostrapara, 0)
            THIS.this_nAliqImpAprox     = TratarNulo(aliqia, 0)

            *-- Email Alerta
            THIS.this_cSmtpAlerta       = TratarNulo(aleservs, "")
            THIS.this_nPortaAlerta      = TratarNulo(aleportas, 0)
            THIS.this_cEmailAlerta      = TratarNulo(aleemails, "")
            THIS.this_cSenhaAlerta      = TratarNulo(alesenhas, "")

            *-- Page2: Impressao e Saida
            THIS.this_cImpressora       = TratarNulo(impcars, "")
            THIS.this_cCarrAutomatico   = TratarNulo(cautos, "")
            THIS.this_cEtiqProd         = TratarNulo(obsetiqs, "")
            THIS.this_cMemoBoleto       = TratarNulo(obs, "")
            THIS.this_cTipoOf           = LTRIM(STR(TratarNulo(tiponfs, 0), 1, 0))
            THIS.this_nDifPeso          = VAL(ALLTRIM(TratarNulo(difpes, "")))
            THIS.this_cEstoqueCtrl      = LTRIM(STR(TratarNulo(verests, 0), 1, 0))
            THIS.this_cPinPadLinha1     = TratarNulo(pplinha1s, "")
            THIS.this_cPinPadLinha2     = TratarNulo(pplinha2s, "")
            THIS.this_cDopInt           = TratarNulo(dope_int, "")

            *-- Page2: Comissao
            THIS.this_nOpcComis         = TratarNulo(comiss, 0)
            THIS.this_nPerComis         = TratarNulo(percomis, 0)

            *-- Page2: Invoice CBD
            THIS.this_cBanco            = TratarNulo(bancs, "")
            THIS.this_cAgencia          = TratarNulo(agencs, "")
            THIS.this_cConta            = TratarNulo(contas, "")
            THIS.this_cDac              = TratarNulo(emprefs, "")

            *-- Page2: Sitef / Bonus / Adicional
            THIS.this_cEmpSitef         = TratarNulo(cempsitefs, "")
            THIS.this_nPercCreds        = TratarNulo(perccrs, 0)
            THIS.this_nAdicional        = TratarNulo(adics, 0)

            *-- Page2: Transporte
            THIS.this_nTpTrans          = VAL(ALLTRIM(TratarNulo(tptrans, "")))
            THIS.this_nAltTrans         = TratarNulo(nchkmrcfs, 0)

            *-- Page2: Servico Saida
            THIS.this_cCodServSaida     = TratarNulo(codservs, "")
            THIS.this_cDescServSaida    = TratarNulo(descservs, "")

            *-- Page2: Empresa OS / Custo / Mrcf
            THIS.this_cEmpBal           = TratarNulo(empbals, "")
            THIS.this_nCalcCustos       = TratarNulo(calccustos, 0)
            THIS.this_nChkMrcfs         = TratarNulo(nchkmrcfs, 0)

            *-- Page2: SEDEX
            THIS.this_cContratoDef      = TratarNulo(nums, "")
            THIS.this_cAgenciaSedex     = TratarNulo(cfilas, "")
            THIS.this_cCartaoSedex      = TratarNulo(supervs, "")

            *-- Page2: Supervisor / Distribuicao / CDL / Briefing
            THIS.this_cSupervisor       = TratarNulo(supervs, "")
            THIS.this_cSaiCol           = TratarNulo(dircolouts, "")
            THIS.this_cCdlSenha         = TratarNulo(cdlsenhas, "")
            THIS.this_nBriefing         = TratarNulo(divnotas, 0)

            *-- Page2: Email Padrao
            THIS.this_cSmtpEmail        = TratarNulo(padservs, "")
            THIS.this_cEmailPad         = TratarNulo(pademails, "")
            THIS.this_cSenhaEmail       = TratarNulo(padsenhas, "")
            THIS.this_nPortaEmail       = TratarNulo(padportas, 0)

            *-- Page2: E-commerce / Bloqueio / Subtempo / Imagens
            THIS.this_nEcommerce        = TratarNulo(nchkecomm, 0)
            *-- Erro180 (sweep): blqdatas eh numeric de DUAS opcoes (op_blqdt:
            *-- ButtonCount = 2, Option1 = "Sim"), logo vale 1 ou 2 - nunca 0.
            *-- Com "<> 0" o valor 2 ("Nao") era lido como .T. ("Sim").
            THIS.this_lBlqDt            = (TratarNulo(blqdatas, 0) = 1)
            THIS.this_nBlqDatas         = TratarNulo(blqdatas, 0)
            THIS.this_nTempoSub         = TratarNulo(nrlocsorts, 0)

            *-- Page3: CFOP / Moeda / Mrcf
            THIS.this_cCfoInt           = TratarNulo(cfis_int, "")
            THIS.this_cMcTotal          = TratarNulo(moedas, "")
            THIS.this_nMrcf             = TratarNulo(nchkmrcfs, 0)

            *-- Page3: Grupos e Contas Contabeis
            THIS.this_cGrupoIcmsOrig    = TratarNulo(gruorigs, "")
            THIS.this_cContaIcmsOrig    = TratarNulo(conorigs, "")
            THIS.this_cGrupoIcmsDeb     = TratarNulo(gruicmos, "")
            THIS.this_cContaIcmsDeb     = TratarNulo(conicmos, "")
            THIS.this_cGrupoPis         = TratarNulo(grupisos, "")
            THIS.this_cContaPis         = TratarNulo(conpisos, "")
            THIS.this_cGrupoCofins      = TratarNulo(gruconos, "")
            THIS.this_cContaCofins      = TratarNulo(conconos, "")
            THIS.this_cGrupoIpi         = TratarNulo(gruipios, "")
            THIS.this_cContaIpi         = TratarNulo(conipios, "")
            THIS.this_cGrupoIcmsDevOrig = TratarNulo(grudests, "")
            THIS.this_cContaIcmsDevOrig = TratarNulo(condests, "")
            THIS.this_cGrupoIcmsDevDeb  = TratarNulo(gruicmds, "")
            THIS.this_cContaIcmsDevDeb  = TratarNulo(conicmds, "")
            THIS.this_cGrupoPisDev      = TratarNulo(grupisds, "")
            THIS.this_cContaPisDev      = TratarNulo(conpisds, "")
            THIS.this_cGrupoCofDev      = TratarNulo(gruconds, "")
            THIS.this_cContaCofDev      = TratarNulo(conconds, "")
            THIS.this_cGrupoIpiDev      = TratarNulo(gruipids, "")
            THIS.this_cContaIpiDev      = TratarNulo(conipids, "")

            *-- Page3: Outras Aliquotas e Config Fiscais
            THIS.this_nPorcCons         = TratarNulo(porccons, 0)
            THIS.this_nPorcPis          = TratarNulo(porcpis, 0)
            THIS.this_nRegTribCat44     = VAL(ALLTRIM(TratarNulo(regtribs, "")))
            THIS.this_cCcustos          = TratarNulo(ccustos, "")
            THIS.this_cPerfil           = TratarNulo(perfils, "")
            THIS.this_nIndica           = VAL(ALLTRIM(TratarNulo(indicas, "")))
            THIS.this_cTipoEfd          = LTRIM(STR(TratarNulo(ntpefds, 0), 1, 0))

            *-- Page3: Email NF-e
            THIS.this_cSmtpNfe          = TratarNulo(servs, "")
            THIS.this_cEmailNfe         = TratarNulo(emailnfe, "")
            THIS.this_cSenhaNfe         = TratarNulo(senhas, "")
            THIS.this_nPortaNfe         = TratarNulo(portas, 0)
            THIS.this_cPastaEmail       = TratarNulo(pastas, "")

            *-- Page3: Textos / Logo / Pastas / Regime
            THIS.this_cTextoNfe         = TratarNulo(textonfe, "")
            THIS.this_cTextoPaf         = TratarNulo(textopaf, "")
            THIS.this_cLogo             = TratarNulo(logonfe, "")
            THIS.this_cPastaFci         = TratarNulo(pastafci, "")
            THIS.this_cRegEsp           = TratarNulo(empofs, "")
            THIS.this_cCodOper          = TratarNulo(codopers, "")
            THIS.this_cCodSMun          = SUBSTR(TratarNulo(dirs, ""), 1, 8)

            *-- Page3: Campos Ocultos
            THIS.this_cEntCol           = TratarNulo(dircolins, "")
            THIS.this_cEmpRel           = TratarNulo(emprels, "")
            THIS.this_nOrdem            = TratarNulo(ordems, 0)

            *-- Page4: NFC-e
            THIS.this_cChaveParceiro    = TratarNulo(chavep, "")
            THIS.this_cChaveContrib     = TratarNulo(chavec, "")
            THIS.this_cCsc              = TratarNulo(csc, "")

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
    ENDPROC

    *===========================================================================
    * Buscar - Lista empresas em cursor_4c_Dados
    *===========================================================================
    FUNCTION Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nRet, loc_lResultado, loc_oErro
        loc_lResultado = .T.
        TRY
            loc_cSQL = "SELECT cemps, nemps, razsocs, razas, cgcs, ativas " + ;
                       "FROM SigCdEmp "
            IF !EMPTY(par_cFiltro)
                loc_cSQL = loc_cSQL + "WHERE " + par_cFiltro + " "
            ENDIF
            loc_cSQL = loc_cSQL + "ORDER BY cemps"
            *-- Fechar cursor anterior se existir (evita "Table buffer contains uncommitted changes")
            IF USED("cursor_4c_Dados")
                TABLEREVERT(.T., "cursor_4c_Dados")
                USE IN cursor_4c_Dados
            ENDIF

            loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nRet < 0
                MsgErro("Erro ao buscar empresas. " + CapturarErroSQL(), "Erro SQL")
                loc_lResultado = .F.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            loc_lResultado = .F.
        ENDTRY
        RETURN loc_lResultado
    ENDFUNC

    *===========================================================================
    * CarregarPorCodigo - Carrega empresa pelo codigo PK
    *===========================================================================
    FUNCTION CarregarPorCodigo(par_cCodigo)
        LOCAL loc_cSQL, loc_nRet, loc_lResultado, loc_oErro
        loc_lResultado = .T.
        TRY
            loc_cSQL = "SELECT * FROM SigCdEmp " + ;
                       "WHERE cemps = " + EscaparSQL(par_cCodigo)
            *-- Fechar cursor anterior se existir (evita "Table buffer contains uncommitted changes")
            IF USED("cursor_4c_Busca")
                TABLEREVERT(.T., "cursor_4c_Busca")
                USE IN cursor_4c_Busca
            ENDIF

            loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Busca")
            IF loc_nRet < 0 OR !USED("cursor_4c_Busca") OR RECCOUNT("cursor_4c_Busca") = 0
                MsgErro("Empresa n" + CHR(227) + "o encontrada.", "Erro")
                loc_lResultado = .F.
            ELSE
                THIS.CarregarDoCursor("cursor_4c_Busca")
                SELECT cursor_4c_Busca
                THIS.this_cLogos            = NVL(logos, "")
                THIS.this_cLogoRels         = NVL(logorels, "")
                THIS.this_cRespVisto        = NVL(resp_visto, "")
                THIS.this_lImagensAlteradas = .F.
                THIS.this_nProxMrcf         = THIS.LerProximoMrcf(par_cCodigo)
                THIS.this_lNovoRegistro = .F.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            loc_lResultado = .F.
        ENDTRY
        IF USED("cursor_4c_Busca")
            USE IN cursor_4c_Busca
        ENDIF
        RETURN loc_lResultado
    ENDFUNC

    *===========================================================================
    * Inserir - INSERT INTO SigCdEmp
    *===========================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_cVals, loc_nRet, loc_lResultado, loc_oErro
        loc_lResultado = .T.
        TRY

            loc_cVals = EscaparSQL(LEFT(THIS.this_cCodigo, 3)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nNumero, 0) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cRazaoSocial, 50)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cNomeFantasia, 40)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cNomeReduzido, 15)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCgc, 20)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nTipoCgc, 0) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cIe, 15)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cIm, 15)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCnae, 15)) + "," + ;
                        FormatarNumeroSQL(VAL(THIS.this_cEan13), 0) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cCep, 9)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cPais, 30)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cEndereco, 60)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cNumEndereco, 21)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cComplemento, 25)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cBairro, 40)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCidade, 30)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cEstado, 2)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nFusoHorario, 0) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cRegiao, 10)) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cTelefone1, 20)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cTelefone2, 20)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cFax, 20)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cEmail, 50)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cResponsavel, 40)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCargo, 40)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cPostoFiscal, 15)) + ","

            loc_cVals = loc_cVals + ;
                        FormatarNumeroSQL(THIS.this_nSituacao, 0) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoEmpresarial, 15)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cClassificacaoEmp, 15)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoCC, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaArls, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaC, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCEstoque, 10)) + "," + ;
                        FormatarNumeroSQL(VAL(THIS.this_cCodEmpresa), 0) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCodRepres, 4)) + "," + ;
                        FormatarNumeroSQL(IIF(THIS.this_lEscritorio, 1, 0), 0) + "," + ;
                        FormatarNumeroSQL(IIF(THIS.this_lAnaVends, 1, 0), 0) + ","

            loc_cVals = loc_cVals + ;
                        IIF(EMPTY(THIS.this_dDtCadastro),       "NULL", FormatarDataSQL(THIS.this_dDtCadastro)) + "," + ;
                        IIF(EMPTY(THIS.this_dDtEncerramento),   "NULL", FormatarDataSQL(THIS.this_dDtEncerramento)) + "," + ;
                        IIF(EMPTY(THIS.this_dDtInicioOperacao), "NULL", FormatarDataSQL(THIS.this_dDtInicioOperacao)) + "," + ;
                        FormatarNumeroSQL(VAL(THIS.this_cNumProtBx), 0) + "," + ;
                        IIF(EMPTY(THIS.this_dDtProtBx),         "NULL", FormatarDataSQL(THIS.this_dDtProtBx)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nRegimeTrib, 0) + ","

            loc_cVals = loc_cVals + ;
                        FormatarNumeroSQL(THIS.this_nAliqIR, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nServCSLL, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nServPIS, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nServCofins, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nMercIR, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nMercCSLL, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nMercPIS, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nMercCofins, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nAliqCSLL, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nServIR, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nAliqSimples, 2) + ","

            loc_cVals = loc_cVals + ;
                        FormatarNumeroSQL(THIS.this_nMostraImp, 0) + "," + ;
                        FormatarNumeroSQL(THIS.this_nMostraPara, 0) + "," + ;
                        FormatarNumeroSQL(THIS.this_nAliqImpAprox, 2) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cSmtpAlerta, 30)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nPortaAlerta, 0) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cEmailAlerta, 50)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cSenhaAlerta, 30)) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cImpressora, 1)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCarrAutomatico, 1)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cEtiqProd, 1)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cMemoBoleto, 150)) + "," + ;
                        FormatarNumeroSQL(VAL(THIS.this_cTipoOf), 0) + "," + ;
                        EscaparSQL(LEFT(LTRIM(STR(THIS.this_nDifPeso, 1, 0)), 1)) + "," + ;
                        FormatarNumeroSQL(VAL(THIS.this_cEstoqueCtrl), 0) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cPinPadLinha1, 16)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cPinPadLinha2, 16)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cDopInt, 20)) + ","

            loc_cVals = loc_cVals + ;
                        FormatarNumeroSQL(THIS.this_nOpcComis, 0) + "," + ;
                        FormatarNumeroSQL(THIS.this_nPerComis, 2) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cBanco, 4)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cAgencia, 5)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cConta, 11)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cDac, 3)) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cEmpSitef, 3)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nPercCreds, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nAdicional, 0) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(LTRIM(STR(THIS.this_nTpTrans, 6, 0)), 6)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nChkMrcfs, 0) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCodServSaida, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cDescServSaida, 40)) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cEmpBal, 3)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nCalcCustos, 0) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContratoDef, 21)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cAgenciaSedex, 8)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cSupervisor, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cSaiCol, 254)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCdlSenha, 10)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nBriefing, 0) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cSmtpEmail, 50)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cEmailPad, 50)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cSenhaEmail, 30)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nPortaEmail, 0) + ","

            loc_cVals = loc_cVals + ;
                        FormatarNumeroSQL(THIS.this_nEcommerce, 0) + "," + ;
                        FormatarNumeroSQL(THIS.this_nBlqDatas, 0) + "," + ;
                        FormatarNumeroSQL(THIS.this_nTempoSub, 0) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cCfoInt, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cMcTotal, 3)) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoIcmsOrig, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaIcmsOrig, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoIcmsDeb, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaIcmsDeb, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoPis, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaPis, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoCofins, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaCofins, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoIpi, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaIpi, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoIcmsDevOrig, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaIcmsDevOrig, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoIcmsDevDeb, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaIcmsDevDeb, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoPisDev, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaPisDev, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoCofDev, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaCofDev, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cGrupoIpiDev, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cContaIpiDev, 10)) + ","

            loc_cVals = loc_cVals + ;
                        FormatarNumeroSQL(THIS.this_nPorcCons, 2) + "," + ;
                        FormatarNumeroSQL(THIS.this_nPorcPis, 2) + "," + ;
                        EscaparSQL(LEFT(LTRIM(STR(THIS.this_nRegTribCat44, 2, 0)), 2)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCcustos, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cPerfil, 1)) + "," + ;
                        EscaparSQL(LEFT(LTRIM(STR(THIS.this_nIndica, 1, 0)), 1)) + "," + ;
                        FormatarNumeroSQL(VAL(THIS.this_cTipoEfd), 0) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cSmtpNfe, 50)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cEmailNfe, 250)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cSenhaNfe, 30)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nPortaNfe, 0) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cPastaEmail, 50)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cTextoNfe, 4000)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cTextoPaf, 4000)) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cLogo, 250)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cPastaFci, 50)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cRegEsp, 3)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCodOper, 10)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCodSMun, 30)) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cEntCol, 254)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cEmpRel, 3)) + "," + ;
                        FormatarNumeroSQL(THIS.this_nOrdem, 0) + ","

            loc_cVals = loc_cVals + ;
                        EscaparSQL(LEFT(THIS.this_cChaveParceiro, 50)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cChaveContrib, 50)) + "," + ;
                        EscaparSQL(LEFT(THIS.this_cCsc, 50)) + ","

            *-- Colunas legado sem propriedade BO (defaults)
            *-- Ordem: drivels,drivers,drivets,etpads,modems,naudits,paths,prget1s,prget2s,
            *--        rectrans,tipos,transps,arqcnabs,clrarqs,colexes,
            *--        dirftpls,dirftpts,contfins,ddd1s,ddd2s,ramal1s,ramal2s,desopers,
            *--        ctacreest,ctadebest,dctacreest,dctadebest,nchkdatas,intconts,
            *--        ftpdel,ftpend,ftpsenha,ftpusuario,lnaotransp,locdel,tpconexao,altmovtrs,codipcs,
            *--        emplivros,empconts,empbxfs,locsorts,anavends,codigoscrm
            loc_cVals = loc_cVals + ;
                        "'','','',0,0,0,'','','',0,'',0,'',0,'','','','','','','','','','','','','',0,0,0,'','','',0,0,'',0,'','','','','',0,''"

            loc_cSQL = "INSERT INTO SigCdEmp (" + ;
                       "cemps,nemps,razsocs,razas,prins,cgcs,tpemps,ies,ims,cnae,ean13," + ;
                       "ceps,paises,endes,numeros,compls,bairs,cidas,estas,nfshora1s,regiaos," + ;
                       "tel1s,tel2s,faxs,emails,resp_nome,resp_cargo,pfiscals," + ;
                       "ativas,grupo,class,grufranqs,contarls,confranqs,cestoque,codemps,codrepres," + ;
                       "chkesc,oficial1,dtcadas,dtencerras,dtiniops,nnumprotbx,dtprotbx,regimes," + ;
                       "airs,scslls,spiss,scofs,mirs,mcslls,mpiss,mcofs,acslls,sirs,acsn," + ;
                       "mostraim,mostrapara,aliqia," + ;
                       "aleservs,aleportas,aleemails,alesenhas," + ;
                       "impcars,cautos,obsetiqs,obs,tiponfs,difpes,verests,pplinha1s,pplinha2s,dope_int," + ;
                       "comiss,percomis,bancs,agencs,contas,emprefs," + ;
                       "cempsitefs,perccrs,adics," + ;
                       "tptrans,nchkmrcfs,codservs,descservs," + ;
                       "empbals,calccustos,nums,cfilas,supervs,dircolouts,cdlsenhas,divnotas," + ;
                       "padservs,pademails,padsenhas,padportas," + ;
                       "nchkecomm,blqdatas,nrlocsorts," + ;
                       "cfis_int,moedas," + ;
                       "gruorigs,conorigs,gruicmos,conicmos,grupisos,conpisos,gruconos,conconos,gruipios,conipios," + ;
                       "grudests,condests,gruicmds,conicmds,grupisds,conpisds,gruconds,conconds,gruipids,conipids," + ;
                       "porccons,porcpis,regtribs,ccustos,perfils,indicas,ntpefds," + ;
                       "servs,emailnfe,senhas,portas,pastas,textonfe,textopaf," + ;
                       "logonfe,pastafci,empofs,codopers,dirs," + ;
                       "dircolins,emprels,ordems," + ;
                       "chavep,chavec,csc," + ;
                       "drivels,drivers,drivets,etpads,modems,naudits,paths,prget1s,prget2s," + ;
                       "rectrans,tipos,transps,arqcnabs,clrarqs,colexes," + ;
                       "dirftpls,dirftpts,contfins,ddd1s,ddd2s,ramal1s,ramal2s,desopers," + ;
                       "ctacreest,ctadebest,dctacreest,dctadebest,nchkdatas,intconts," + ;
                       "ftpdel,ftpend,ftpsenha,ftpusuario,lnaotransp,locdel,tpconexao,altmovtrs,codipcs," + ;
                       "emplivros,empconts,empbxfs,locsorts," + ;
                       "anavends,codigoscrm" + ;
                       ") VALUES (" + loc_cVals + ")"
            loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nRet < 0
                MsgErro("Erro ao incluir empresa. " + CapturarErroSQL(), "Erro SQL")
                loc_lResultado = .F.
            ELSE
                THIS.RegistrarAuditoria("INSERT")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            loc_lResultado = .F.
        ENDTRY
        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * Atualizar - UPDATE SigCdEmp
    *===========================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nRet, loc_lResultado, loc_oErro
        loc_lResultado = .T.
        TRY
            loc_cSQL = "UPDATE SigCdEmp SET " + ;
                       "  nemps="          + FormatarNumeroSQL(THIS.this_nNumero, 0) + "," + ;
                       "  razsocs="        + EscaparSQL(LEFT(THIS.this_cRazaoSocial, 50)) + "," + ;
                       "  razas="          + EscaparSQL(LEFT(THIS.this_cNomeFantasia, 40)) + "," + ;
                       "  prins="          + EscaparSQL(LEFT(THIS.this_cNomeReduzido, 15)) + "," + ;
                       "  cgcs="           + EscaparSQL(LEFT(THIS.this_cCgc, 20)) + "," + ;
                       "  tpemps="         + FormatarNumeroSQL(THIS.this_nTipoCgc, 0) + "," + ;
                       "  ies="            + EscaparSQL(LEFT(THIS.this_cIe, 15)) + "," + ;
                       "  ims="            + EscaparSQL(LEFT(THIS.this_cIm, 15)) + "," + ;
                       "  cnae="           + EscaparSQL(LEFT(THIS.this_cCnae, 15)) + "," + ;
                       "  ean13="          + FormatarNumeroSQL(VAL(THIS.this_cEan13), 0) + ","

            loc_cSQL = loc_cSQL + ;
                       "  ceps="           + EscaparSQL(LEFT(THIS.this_cCep, 9)) + "," + ;
                       "  paises="         + EscaparSQL(LEFT(THIS.this_cPais, 30)) + "," + ;
                       "  endes="          + EscaparSQL(LEFT(THIS.this_cEndereco, 60)) + "," + ;
                       "  numeros="        + EscaparSQL(LEFT(THIS.this_cNumEndereco, 21)) + "," + ;
                       "  compls="         + EscaparSQL(LEFT(THIS.this_cComplemento, 25)) + "," + ;
                       "  bairs="          + EscaparSQL(LEFT(THIS.this_cBairro, 40)) + "," + ;
                       "  cidas="          + EscaparSQL(LEFT(THIS.this_cCidade, 30)) + "," + ;
                       "  estas="          + EscaparSQL(LEFT(THIS.this_cEstado, 2)) + "," + ;
                       "  nfshora1s="      + FormatarNumeroSQL(THIS.this_nFusoHorario, 0) + "," + ;
                       "  regiaos="        + EscaparSQL(LEFT(THIS.this_cRegiao, 10)) + ","

            loc_cSQL = loc_cSQL + ;
                       "  tel1s="          + EscaparSQL(LEFT(THIS.this_cTelefone1, 20)) + "," + ;
                       "  tel2s="          + EscaparSQL(LEFT(THIS.this_cTelefone2, 20)) + "," + ;
                       "  faxs="           + EscaparSQL(LEFT(THIS.this_cFax, 20)) + "," + ;
                       "  emails="         + EscaparSQL(LEFT(THIS.this_cEmail, 50)) + "," + ;
                       "  resp_nome="      + EscaparSQL(LEFT(THIS.this_cResponsavel, 40)) + "," + ;
                       "  resp_cargo="     + EscaparSQL(LEFT(THIS.this_cCargo, 40)) + "," + ;
                       "  pfiscals="       + EscaparSQL(LEFT(THIS.this_cPostoFiscal, 15)) + ","

            loc_cSQL = loc_cSQL + ;
                       "  ativas="         + FormatarNumeroSQL(THIS.this_nSituacao, 0) + "," + ;
                       "  grupo="          + EscaparSQL(LEFT(THIS.this_cGrupoEmpresarial, 15)) + "," + ;
                       "  class="          + EscaparSQL(LEFT(THIS.this_cClassificacaoEmp, 15)) + "," + ;
                       "  grufranqs="      + EscaparSQL(LEFT(THIS.this_cGrupoCC, 10)) + "," + ;
                       "  contarls="       + EscaparSQL(LEFT(THIS.this_cContaArls, 10)) + "," + ;
                       "  confranqs="      + EscaparSQL(LEFT(THIS.this_cContaC, 10)) + "," + ;
                       "  cestoque="       + EscaparSQL(LEFT(THIS.this_cCEstoque, 10)) + "," + ;
                       "  codemps="        + FormatarNumeroSQL(VAL(THIS.this_cCodEmpresa), 0) + "," + ;
                       "  codrepres="      + EscaparSQL(LEFT(THIS.this_cCodRepres, 4)) + "," + ;
                       "  chkesc="         + FormatarNumeroSQL(IIF(THIS.this_lEscritorio, 1, 0), 0) + "," + ;
                       "  oficial1="       + FormatarNumeroSQL(IIF(THIS.this_lAnaVends, 1, 0), 0) + ","

            loc_cSQL = loc_cSQL + ;
                       "  dtcadas="        + IIF(EMPTY(THIS.this_dDtCadastro),       "NULL", FormatarDataSQL(THIS.this_dDtCadastro)) + "," + ;
                       "  dtencerras="     + IIF(EMPTY(THIS.this_dDtEncerramento),   "NULL", FormatarDataSQL(THIS.this_dDtEncerramento)) + "," + ;
                       "  dtiniops="       + IIF(EMPTY(THIS.this_dDtInicioOperacao), "NULL", FormatarDataSQL(THIS.this_dDtInicioOperacao)) + "," + ;
                       "  nnumprotbx="     + FormatarNumeroSQL(VAL(THIS.this_cNumProtBx), 0) + "," + ;
                       "  dtprotbx="       + IIF(EMPTY(THIS.this_dDtProtBx), "NULL", FormatarDataSQL(THIS.this_dDtProtBx)) + "," + ;
                       "  regimes="        + FormatarNumeroSQL(THIS.this_nRegimeTrib, 0) + ","

            loc_cSQL = loc_cSQL + ;
                       "  airs="           + FormatarNumeroSQL(THIS.this_nAliqIR, 2) + "," + ;
                       "  scslls="         + FormatarNumeroSQL(THIS.this_nServCSLL, 2) + "," + ;
                       "  spiss="          + FormatarNumeroSQL(THIS.this_nServPIS, 2) + "," + ;
                       "  scofs="          + FormatarNumeroSQL(THIS.this_nServCofins, 2) + "," + ;
                       "  mirs="           + FormatarNumeroSQL(THIS.this_nMercIR, 2) + "," + ;
                       "  mcslls="         + FormatarNumeroSQL(THIS.this_nMercCSLL, 2) + "," + ;
                       "  mpiss="          + FormatarNumeroSQL(THIS.this_nMercPIS, 2) + "," + ;
                       "  mcofs="          + FormatarNumeroSQL(THIS.this_nMercCofins, 2) + "," + ;
                       "  acslls="         + FormatarNumeroSQL(THIS.this_nAliqCSLL, 2) + "," + ;
                       "  sirs="           + FormatarNumeroSQL(THIS.this_nServIR, 2) + "," + ;
                       "  acsn="           + FormatarNumeroSQL(THIS.this_nAliqSimples, 2) + ","

            loc_cSQL = loc_cSQL + ;
                       "  mostraim="       + FormatarNumeroSQL(THIS.this_nMostraImp, 0) + "," + ;
                       "  mostrapara="     + FormatarNumeroSQL(THIS.this_nMostraPara, 0) + "," + ;
                       "  aliqia="         + FormatarNumeroSQL(THIS.this_nAliqImpAprox, 2) + ","

            loc_cSQL = loc_cSQL + ;
                       "  aleservs="       + EscaparSQL(LEFT(THIS.this_cSmtpAlerta, 30)) + "," + ;
                       "  aleportas="      + FormatarNumeroSQL(THIS.this_nPortaAlerta, 0) + "," + ;
                       "  aleemails="      + EscaparSQL(LEFT(THIS.this_cEmailAlerta, 50)) + "," + ;
                       "  alesenhas="      + EscaparSQL(LEFT(THIS.this_cSenhaAlerta, 30)) + ","

            loc_cSQL = loc_cSQL + ;
                       "  impcars="        + EscaparSQL(LEFT(THIS.this_cImpressora, 1)) + "," + ;
                       "  cautos="         + EscaparSQL(LEFT(THIS.this_cCarrAutomatico, 1)) + "," + ;
                       "  obsetiqs="       + EscaparSQL(LEFT(THIS.this_cEtiqProd, 1)) + "," + ;
                       "  obs="            + EscaparSQL(LEFT(THIS.this_cMemoBoleto, 150)) + "," + ;
                       "  tiponfs="        + FormatarNumeroSQL(VAL(THIS.this_cTipoOf), 0) + "," + ;
                       "  difpes="         + EscaparSQL(LEFT(LTRIM(STR(THIS.this_nDifPeso, 1, 0)), 1)) + "," + ;
                       "  verests="        + FormatarNumeroSQL(VAL(THIS.this_cEstoqueCtrl), 0) + "," + ;
                       "  pplinha1s="      + EscaparSQL(LEFT(THIS.this_cPinPadLinha1, 16)) + "," + ;
                       "  pplinha2s="      + EscaparSQL(LEFT(THIS.this_cPinPadLinha2, 16)) + "," + ;
                       "  dope_int="       + EscaparSQL(LEFT(THIS.this_cDopInt, 20)) + ","

            loc_cSQL = loc_cSQL + ;
                       "  comiss="         + FormatarNumeroSQL(THIS.this_nOpcComis, 0) + "," + ;
                       "  percomis="       + FormatarNumeroSQL(THIS.this_nPerComis, 2) + "," + ;
                       "  bancs="          + EscaparSQL(LEFT(THIS.this_cBanco, 4)) + "," + ;
                       "  agencs="         + EscaparSQL(LEFT(THIS.this_cAgencia, 5)) + "," + ;
                       "  contas="         + EscaparSQL(LEFT(THIS.this_cConta, 11)) + "," + ;
                       "  emprefs="        + EscaparSQL(LEFT(THIS.this_cDac, 3)) + ","

            loc_cSQL = loc_cSQL + ;
                       "  cempsitefs="     + EscaparSQL(LEFT(THIS.this_cEmpSitef, 3)) + "," + ;
                       "  perccrs="        + FormatarNumeroSQL(THIS.this_nPercCreds, 2) + "," + ;
                       "  adics="          + FormatarNumeroSQL(THIS.this_nAdicional, 0) + ","

            loc_cSQL = loc_cSQL + ;
                       "  tptrans="        + EscaparSQL(LEFT(LTRIM(STR(THIS.this_nTpTrans, 6, 0)), 6)) + "," + ;
                       "  nchkmrcfs="      + FormatarNumeroSQL(THIS.this_nChkMrcfs, 0) + "," + ;
                       "  codservs="       + EscaparSQL(LEFT(THIS.this_cCodServSaida, 10)) + "," + ;
                       "  descservs="      + EscaparSQL(LEFT(THIS.this_cDescServSaida, 40)) + ","

            loc_cSQL = loc_cSQL + ;
                       "  empbals="        + EscaparSQL(LEFT(THIS.this_cEmpBal, 3)) + "," + ;
                       "  calccustos="     + FormatarNumeroSQL(THIS.this_nCalcCustos, 0) + "," + ;
                       "  nums="           + EscaparSQL(LEFT(THIS.this_cContratoDef, 21)) + "," + ;
                       "  cfilas="         + EscaparSQL(LEFT(THIS.this_cAgenciaSedex, 8)) + "," + ;
                       "  supervs="        + EscaparSQL(LEFT(THIS.this_cSupervisor, 10)) + "," + ;
                       "  dircolouts="     + EscaparSQL(LEFT(THIS.this_cSaiCol, 254)) + "," + ;
                       "  cdlsenhas="      + EscaparSQL(LEFT(THIS.this_cCdlSenha, 10)) + "," + ;
                       "  divnotas="       + FormatarNumeroSQL(THIS.this_nBriefing, 0) + ","

            loc_cSQL = loc_cSQL + ;
                       "  padservs="       + EscaparSQL(LEFT(THIS.this_cSmtpEmail, 50)) + "," + ;
                       "  pademails="      + EscaparSQL(LEFT(THIS.this_cEmailPad, 50)) + "," + ;
                       "  padsenhas="      + EscaparSQL(LEFT(THIS.this_cSenhaEmail, 30)) + "," + ;
                       "  padportas="      + FormatarNumeroSQL(THIS.this_nPortaEmail, 0) + ","

            loc_cSQL = loc_cSQL + ;
                       "  nchkecomm="      + FormatarNumeroSQL(THIS.this_nEcommerce, 0) + "," + ;
                       "  blqdatas="       + FormatarNumeroSQL(THIS.this_nBlqDatas, 0) + "," + ;
                       "  nrlocsorts="     + FormatarNumeroSQL(THIS.this_nTempoSub, 0) + ","

            loc_cSQL = loc_cSQL + ;
                       "  cfis_int="       + EscaparSQL(LEFT(THIS.this_cCfoInt, 10)) + "," + ;
                       "  moedas="         + EscaparSQL(LEFT(THIS.this_cMcTotal, 3)) + ","

            loc_cSQL = loc_cSQL + ;
                       "  gruorigs="       + EscaparSQL(LEFT(THIS.this_cGrupoIcmsOrig, 10)) + "," + ;
                       "  conorigs="       + EscaparSQL(LEFT(THIS.this_cContaIcmsOrig, 10)) + "," + ;
                       "  gruicmos="       + EscaparSQL(LEFT(THIS.this_cGrupoIcmsDeb, 10)) + "," + ;
                       "  conicmos="       + EscaparSQL(LEFT(THIS.this_cContaIcmsDeb, 10)) + "," + ;
                       "  grupisos="       + EscaparSQL(LEFT(THIS.this_cGrupoPis, 10)) + "," + ;
                       "  conpisos="       + EscaparSQL(LEFT(THIS.this_cContaPis, 10)) + "," + ;
                       "  gruconos="       + EscaparSQL(LEFT(THIS.this_cGrupoCofins, 10)) + "," + ;
                       "  conconos="       + EscaparSQL(LEFT(THIS.this_cContaCofins, 10)) + "," + ;
                       "  gruipios="       + EscaparSQL(LEFT(THIS.this_cGrupoIpi, 10)) + "," + ;
                       "  conipios="       + EscaparSQL(LEFT(THIS.this_cContaIpi, 10)) + ","

            loc_cSQL = loc_cSQL + ;
                       "  grudests="       + EscaparSQL(LEFT(THIS.this_cGrupoIcmsDevOrig, 10)) + "," + ;
                       "  condests="       + EscaparSQL(LEFT(THIS.this_cContaIcmsDevOrig, 10)) + "," + ;
                       "  gruicmds="       + EscaparSQL(LEFT(THIS.this_cGrupoIcmsDevDeb, 10)) + "," + ;
                       "  conicmds="       + EscaparSQL(LEFT(THIS.this_cContaIcmsDevDeb, 10)) + "," + ;
                       "  grupisds="       + EscaparSQL(LEFT(THIS.this_cGrupoPisDev, 10)) + "," + ;
                       "  conpisds="       + EscaparSQL(LEFT(THIS.this_cContaPisDev, 10)) + "," + ;
                       "  gruconds="       + EscaparSQL(LEFT(THIS.this_cGrupoCofDev, 10)) + "," + ;
                       "  conconds="       + EscaparSQL(LEFT(THIS.this_cContaCofDev, 10)) + "," + ;
                       "  gruipids="       + EscaparSQL(LEFT(THIS.this_cGrupoIpiDev, 10)) + "," + ;
                       "  conipids="       + EscaparSQL(LEFT(THIS.this_cContaIpiDev, 10)) + ","

            loc_cSQL = loc_cSQL + ;
                       "  porccons="       + FormatarNumeroSQL(THIS.this_nPorcCons, 2) + "," + ;
                       "  porcpis="        + FormatarNumeroSQL(THIS.this_nPorcPis, 2) + "," + ;
                       "  regtribs="       + EscaparSQL(LEFT(LTRIM(STR(THIS.this_nRegTribCat44, 2, 0)), 2)) + "," + ;
                       "  ccustos="        + EscaparSQL(LEFT(THIS.this_cCcustos, 10)) + "," + ;
                       "  perfils="        + EscaparSQL(LEFT(THIS.this_cPerfil, 1)) + "," + ;
                       "  indicas="        + EscaparSQL(LEFT(LTRIM(STR(THIS.this_nIndica, 1, 0)), 1)) + "," + ;
                       "  ntpefds="        + FormatarNumeroSQL(VAL(THIS.this_cTipoEfd), 0) + ","

            loc_cSQL = loc_cSQL + ;
                       "  servs="          + EscaparSQL(LEFT(THIS.this_cSmtpNfe, 50)) + "," + ;
                       "  emailnfe="       + EscaparSQL(LEFT(THIS.this_cEmailNfe, 250)) + "," + ;
                       "  senhas="         + EscaparSQL(LEFT(THIS.this_cSenhaNfe, 30)) + "," + ;
                       "  portas="         + FormatarNumeroSQL(THIS.this_nPortaNfe, 0) + "," + ;
                       "  pastas="         + EscaparSQL(LEFT(THIS.this_cPastaEmail, 50)) + "," + ;
                       "  textonfe="       + EscaparSQL(LEFT(THIS.this_cTextoNfe, 4000)) + "," + ;
                       "  textopaf="       + EscaparSQL(LEFT(THIS.this_cTextoPaf, 4000)) + ","

            loc_cSQL = loc_cSQL + ;
                       "  logonfe="        + EscaparSQL(LEFT(THIS.this_cLogo, 250)) + "," + ;
                       "  pastafci="       + EscaparSQL(LEFT(THIS.this_cPastaFci, 50)) + "," + ;
                       "  empofs="         + EscaparSQL(LEFT(THIS.this_cRegEsp, 3)) + "," + ;
                       "  codopers="       + EscaparSQL(LEFT(THIS.this_cCodOper, 10)) + "," + ;
                       "  dirs="           + EscaparSQL(LEFT(THIS.this_cCodSMun, 30)) + ","

            loc_cSQL = loc_cSQL + ;
                       "  dircolins="      + EscaparSQL(LEFT(THIS.this_cEntCol, 254)) + "," + ;
                       "  emprels="        + EscaparSQL(LEFT(THIS.this_cEmpRel, 3)) + "," + ;
                       "  ordems="         + FormatarNumeroSQL(THIS.this_nOrdem, 0) + ","

            loc_cSQL = loc_cSQL + ;
                       "  chavep="         + EscaparSQL(LEFT(THIS.this_cChaveParceiro, 50)) + "," + ;
                       "  chavec="         + EscaparSQL(LEFT(THIS.this_cChaveContrib, 50)) + "," + ;
                       "  csc="            + EscaparSQL(LEFT(THIS.this_cCsc, 50))

            loc_cSQL = loc_cSQL + ;
                       " WHERE cemps = " + EscaparSQL(THIS.this_cCodigo)

            loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nRet < 0
                MsgErro("Erro ao atualizar empresa. " + CapturarErroSQL(), "Erro SQL")
                loc_lResultado = .F.
            ELSE
                THIS.RegistrarAuditoria("UPDATE")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            loc_lResultado = .F.
        ENDTRY
        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * ExecutarExclusao - DELETE FROM SigCdEmp
    *===========================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nRet, loc_lResultado, loc_oErro
        loc_lResultado = .T.
        TRY
            loc_cSQL = "DELETE FROM SigCdEmp WHERE cemps = " + EscaparSQL(THIS.this_cCodigo)
            loc_nRet = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nRet < 0
                MsgErro("Erro ao excluir empresa. " + CapturarErroSQL(), "Erro SQL")
                loc_lResultado = .F.
            ELSE
                THIS.RegistrarAuditoria("DELETE")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            loc_lResultado = .F.
        ENDTRY
        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * InicializarValoresPadrao - INCLUIR nao herda imagens nem a sequencia do
    * Mapa Resumo da empresa vista antes (nao vem da tela via FormParaBO)
    *===========================================================================
    PROTECTED PROCEDURE InicializarValoresPadrao()
        THIS.this_cLogos            = ""
        THIS.this_cLogoRels         = ""
        THIS.this_cRespVisto        = ""
        THIS.this_lImagensAlteradas = .F.
        THIS.this_nProxMrcf         = 1
    ENDPROC

    *===========================================================================
    * LerProximoMrcf - legado: GetMrcf = SigSySeq.conteudo + 1 (Valor =
    * cemps + 'SIGMRCF'); sem registro na SigSySeq o proximo eh 1
    *===========================================================================
    FUNCTION LerProximoMrcf(par_cCodigo)
        LOCAL loc_nProximo
        loc_nProximo = 1
        IF USED("cursor_4c_SeqMrcf")
            USE IN cursor_4c_SeqMrcf
        ENDIF
        IF SQLEXEC(gnConnHandle, "SELECT conteudo FROM SigSySeq WHERE valor = " + ;
                EscaparSQL(ALLTRIM(par_cCodigo) + "SIGMRCF"), "cursor_4c_SeqMrcf") > 0
            IF RECCOUNT("cursor_4c_SeqMrcf") > 0
                loc_nProximo = NVL(cursor_4c_SeqMrcf.conteudo, 0) + 1
            ENDIF
        ENDIF
        IF USED("cursor_4c_SeqMrcf")
            USE IN cursor_4c_SeqMrcf
        ENDIF
        RETURN loc_nProximo
    ENDFUNC

    *===========================================================================
    * DepoisDeGravar - complementos que o legado grava junto (Salva.Click):
    * sequencia do Mapa Resumo na SigSySeq (conteudo = GetMrcf - 1) e as
    * imagens (Replace Logos/LogoRels/Resp_Visto With FileToStr) - estas por
    * parametro, porque o conteudo eh o arquivo binario inteiro
    *===========================================================================
    PROTECTED PROCEDURE DepoisDeGravar()
        LOCAL loc_cChave, loc_nConteudo, loc_cSQL, loc_oErro
        LOCAL loc_uLogos, loc_uLogoRels, loc_uRespVisto
        TRY
            loc_cChave    = ALLTRIM(THIS.this_cCodigo) + "SIGMRCF"
            loc_nConteudo = MAX(THIS.this_nProxMrcf - 1, 0)
            IF USED("cursor_4c_SeqMrcf")
                USE IN cursor_4c_SeqMrcf
            ENDIF
            IF SQLEXEC(gnConnHandle, "SELECT valor FROM SigSySeq WHERE valor = " + EscaparSQL(loc_cChave), ;
                    "cursor_4c_SeqMrcf") < 1
                MsgErro("Falha na Conex" + CHR(227) + "o (SigSySeq): " + CapturarErroSQL(), "Erro SQL")
            ELSE
                IF RECCOUNT("cursor_4c_SeqMrcf") = 0
                    loc_cSQL = "INSERT INTO SigSySeq (valor, conteudo, digchecks) VALUES (" + ;
                        EscaparSQL(loc_cChave) + ", " + FormatarNumeroSQL(loc_nConteudo, 0) + ", 0)"
                ELSE
                    loc_cSQL = "UPDATE SigSySeq SET conteudo = " + FormatarNumeroSQL(loc_nConteudo, 0) + ;
                        " WHERE valor = " + EscaparSQL(loc_cChave)
                ENDIF
                IF SQLEXEC(gnConnHandle, loc_cSQL) < 1
                    MsgErro("Falha ao gravar a sequ" + CHR(234) + "ncia do Mapa Resumo: " + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF
            IF USED("cursor_4c_SeqMrcf")
                USE IN cursor_4c_SeqMrcf
            ENDIF

            IF THIS.this_lImagensAlteradas
                *-- vazio volta a NULL, como o "Replace ... With Null" do legado
                loc_uLogos     = IIF(EMPTY(THIS.this_cLogos),     .NULL., THIS.this_cLogos)
                loc_uLogoRels  = IIF(EMPTY(THIS.this_cLogoRels),  .NULL., THIS.this_cLogoRels)
                loc_uRespVisto = IIF(EMPTY(THIS.this_cRespVisto), .NULL., THIS.this_cRespVisto)
                IF SQLEXEC(gnConnHandle, "UPDATE SigCdEmp SET logos = ?loc_uLogos, logorels = ?loc_uLogoRels," + ;
                        " resp_visto = ?loc_uRespVisto WHERE cemps = " + EscaparSQL(THIS.this_cCodigo)) < 1
                    MsgErro("Falha ao gravar as imagens da empresa: " + CapturarErroSQL(), "Erro SQL")
                ELSE
                    THIS.this_lImagensAlteradas = .F.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "empBO.DepoisDeGravar")
        ENDTRY
    ENDPROC

ENDDEFINE
