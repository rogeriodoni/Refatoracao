*==============================================================================
* sigoppagBO.prg - Business Object: Recebimento / Condicoes de Pagamento (SIGOPPAG)
* Tabela de apoio: SigOpFp (condicoes de pagamento)
* PK: fpags char(12)
* Herda de: BusinessBase
*
* Origem legado: SIGOPPAG.SCX (form OPERACIONAL modal, WindowType = 1, DataSession = 2)
*   - Init recebe pForm (form pai), datses, plAltDireta, plAutomatico
*   - Trabalha sobre cursores do form pai (TprMvCab, crSigMvNfi, crSigCdOpe,
*     crSigOpCdc, crSigOpCdd, crSigOpCdi) e sobre o cursor local xPar, que
*     guarda as parcelas (uma linha por parcela) exibidas na grade
*   - Consulta SigOpFp, SigOpFpP, SigOpFpD, SigCdEmp, SigCdMoe, SigCdUsu,
*     SigCdCrg, SigCdLpc, SigFiCt, SigSyCom (leitora de cheques)
*
* O legado NAO grava a tabela SigOpFp: as parcelas ficam no cursor xPar e sao
* devolvidas ao form pai. O comportamento padrao herdado de BusinessBase para
* Inserir/Atualizar/ExecutarExclusao ja eh o correto.
*==============================================================================
DEFINE CLASS sigoppagBO AS BusinessBase

    *--------------------------------------------------------------------------
    * Propriedades - Propriedades declaradas no SCX (ThisForm.<prop>)
    *--------------------------------------------------------------------------
    this_lAplicaVariacao  = .F.   && aplicavariacao - CrSigCdOpe.Vars = 3
    this_lAplicouTabd     = .F.   && aplicoutabd - tabela de desconto aplicada em produto
    this_nBcds            = 0     && bcds - base de calculo do desconto por parcela
    this_cBinCartao       = ""    && bincartao - BIN do cartao liberado
    this_lDescnPar        = .F.   && descnpar - CrSigOpCdd.VarPs = 1
    this_lEntraCheque     = .F.   && entracheque - forma exige digitacao de cheque
    this_nItSemBonus      = 0     && itsembonus - total dos itens sem bonus
    this_cNewChq          = ""    && newchq - chave gerada para novo cheque
    this_nParcDesconto    = 0     && parcdesconto - desconto rateado por parcela
    this_lSairAuto        = .F.   && sairauto - fechamento automatico (plAutomatico)
    this_lBlqPossuiBonus  = .F.   && blqpossuibonus - item com 40CASHBACK bloqueia desconto

    *--------------------------------------------------------------------------
    * Propriedades - Parametros do Init legado
    *--------------------------------------------------------------------------
    this_lAltDireta       = .F.   && plAltDireta - altera direto, sem tela de confirmacao
    this_cOpEscolha       = ""    && Op_Escolha (pForm.pcEscolha): INSERIR/ALTERAR/CONSULTAR/...
    this_nDataSession     = 0     && datses recebido do form pai

    *--------------------------------------------------------------------------
    * Propriedades - Estado de tela criado fora do SCX (atribuidos em runtime)
    *--------------------------------------------------------------------------
    this_lAlterouGrade    = .F.   && AlterouGrade - grade de parcelas foi editada
    this_nAltVariacao     = 0     && AltVariacao - TprMvCab.ValVars inicial
    this_nTpFPags         = 0     && nTpFPags - tipo da forma de pagamento em digitacao
    this_lDigPar          = .F.   && DigPar - parcelas digitadas manualmente
    this_nTotal           = 0     && Total - valor total da operacao (getvaltos do form pai)
    this_cCotUsu          = ""    && CotUsu - usuario que alterou a cotacao
    this_cUsuLibs         = ""    && UsuLibs - usuario que liberou variacao/limite
    this_cFoco            = ""    && cFoco - nome do controle que deve receber o foco
    this_lGetProts        = .F.   && GetProts - protocolo de cheque informado
    this_lPlFPagObrigs    = .F.   && plFPagObrigs - existe forma de pagamento obrigatoria
    this_lNOkLostChe      = .F.   && NOkLostChe - bloqueia o LostFocus do container de cheque
    this_nAntValue        = 0     && Antvalue - valor da parcela antes da edicao

    *--------------------------------------------------------------------------
    * Propriedades - Leitora de cheques (SigSyCom, Tipos = 'Leitora Cheques')
    *--------------------------------------------------------------------------
    this_lLeitor          = .F.   && Leitor - leitura de cheque concluida
    this_cLeituraSerial   = ""    && LeituraSerial - ultima leitura da porta serial
    this_cTipoLeitora     = "T"   && TipoLeitora - T/C/M/S/K (vazio no cadastro vira T)
    this_cPcCMC7          = ""    && pcCMC7 - linha CMC7 lida do cheque

    *--------------------------------------------------------------------------
    * Propriedades - Totais e valores da tela
    *--------------------------------------------------------------------------
    this_nValorTotal      = 0     && Get_ValTot - valor a receber (CalculaSaldo)
    this_nTotForma        = 0     && Get_TotForma - soma das parcelas informadas
    this_nSaldo           = 0     && Get_Saldo - ValTot - TotForma
    this_nTotImposto      = 0     && Container1.Get_TotImp - impostos de servico (lnVImpSer)
    this_nPorcDesconto    = 0     && Desconto.Get_PorcVariacao
    this_nValDesconto     = 0     && Desconto.Get_TotVariacao
    this_nPorcAcrescimo   = 0     && Acrescimo.Get_PorcVariacao
    this_nValAcrescimo    = 0     && Acrescimo.Get_TotVariacao
    this_nValDescParcelas = 0     && Get_VDescP - desconto por parcela ($)
    this_nPorcDescParc    = 0     && Get_pDescP - desconto por parcela (%)
    this_nValUtilizaBonus = 0     && getValUtiCsh - bonus utilizado (cashback)
    this_nCotacao         = 0     && Get_Cotacao - cambio da forma de pagamento
    this_cMoedaOperacao   = ""    && Get_MoeOper - moeda da operacao

    *--------------------------------------------------------------------------
    * Propriedades - Linha de digitacao da parcela (campos acima da grade)
    *--------------------------------------------------------------------------
    this_cModPagto        = ""    && Get_ModFpg - moeda selecionada (CMoes)
    this_cFpagDigitada    = ""    && Get_Fpg - condicao de pagamento (SigOpFp.fpags)
    this_nParcelas        = 0     && Get_NPar - numero de parcelas
    this_nValorParcela    = 0     && Get_VPar - valor da parcela
    this_dVencimento      = {}    && Dataget_venc - vencimento
    this_nDias            = 0     && Get_Dias - dias para o vencimento
    this_nPorcParcela     = 0     && GetPorc - percentual do total
    this_nPorcVariaParc   = 0     && Get_pVaria - variacao (%)
    this_nValVariaParc    = 0     && Get_tVaria - variacao ($)

    *--------------------------------------------------------------------------
    * Propriedades - Campos do cursor xPar (uma linha por parcela)
    * Nomes conforme o legado (PILAR 2): usados em CREATE CURSOR e na grade
    *--------------------------------------------------------------------------
    this_cColunasXPar = "Fpags,Valos,Vencs,MoeFPgs,CotFPgs,ValDescs,InsChs,NumChqs,nIdCheps,Trocos,Bancos,Agencias,Contas,Numeros,Adquirente,Autoriza,Nsu,Formas,Parcs,TParcs,nParcs,nCarnes,NoCreditos,NumOlds,cnidtefs,EmpOs,NCarts,Dopes"

    *--------------------------------------------------------------------------
    * Propriedades - Mascara de pagamento (cntMascPgto)
    *--------------------------------------------------------------------------
    this_cMascGrupo       = ""    && getGrupo - grupo empresarial (SigCdCad ADQUIRENTE)
    this_cMascModalidade  = ""    && getModalidade - SigOpFp.modpagto
    this_cMascFormas      = ""    && getFormas - SigOpFp.formas
    this_cMascAdquirente  = ""    && getAdquirente - SigOpFp.adquirente
    this_cMascBandeira    = ""    && getbandeira - SigOpFp.bandeira
    this_nMascParcela     = 0     && getParcela - numero de parcelas

    *--------------------------------------------------------------------------
    * Propriedades - Containers de cheque / cartao / carne / NSU
    *--------------------------------------------------------------------------
    this_cChqBanco        = ""    && Get_Bco - SigOpFp/xPar.bancos char(3)
    this_cChqAgencia      = ""    && Get_Age - agencias char(4)
    this_cChqConta        = ""    && Get_Conta - contas char(10)
    this_cChqNumero       = ""    && Get_Num - numeros char(6)
    this_cChqProtocolo    = ""    && Get_ProtChq / Get_Protocs - protocolo (8 posicoes)
    this_cChqAprovacao    = ""    && Get_Aprovacao - aprovacao de credito
    this_cObservacao      = ""    && Get_OBS - observacao da parcela
    this_cCartao          = ""    && Get_cartao - numero do cartao
    this_nCredito         = 0     && Get_cred - credito do cartao
    this_cCarne           = ""    && Get_carne - numero do carne
    this_cNsu             = ""    && Get_Nsu - NSU do TEF (char 15)
    this_cAutorizacao     = ""    && Get_Autoriza - autorizacao do TEF (char 6)
    this_cAdquirente      = ""    && get_adquire - adquirente do TEF (char 15)

    *--------------------------------------------------------------------------
    * Propriedades - Nomes dos cursores (alias do legado -> alias do projeto)
    *--------------------------------------------------------------------------
    this_cCursorParcelas  = ""    && xPar
    this_cCursorFormas    = ""    && csSigOpFp / crSigOpFp
    this_cCursorFormasP   = ""    && FpagFpagP (SigOpFpP)
    this_cCursorFormasD   = ""    && fPagFpagD (SigOpFpD)
    this_cCursorEmpresa   = ""    && crSigCdEmp
    this_cCursorMoedas    = ""    && LocalMoe / crSigCdMoe
    this_cCursorContasFin = ""    && crSigFiCT
    this_cCursorLeitora   = ""    && CrCfCom
    this_cCursorTotMoeda  = ""    && xValPar - total por moeda
    this_cCursorTotItem   = ""    && xValIte - total dos itens por moeda
    this_cCursorCotacoes  = ""    && TmpCot - cotacoes da operacao
    this_cCursorBonus     = ""    && BarBonus (Codigos n(10), Valors n(12,2), Seqs n(3))

    *--------------------------------------------------------------------------
    * Propriedades - Campos da tabela SigOpFp (condicao de pagamento corrente)
    * Nomes das colunas conforme docs/schema.sql (PILAR 2 - schema identico)
    *--------------------------------------------------------------------------
    this_cFpags       = ""    && fpags     char(12) NOT NULL - PK
    this_cDescrs      = ""    && descrs    char(30) NOT NULL
    this_cMoeFpgs     = ""    && moefpgs   char(3)  NOT NULL
    this_cInfos       = ""    && infos     char(1)  NOT NULL - B carne / C cheque / M ...
    this_nTrocos      = 0     && trocos    numeric(1,0) NOT NULL - 1 = troco
    this_nEntradas    = 0     && entradas  numeric(3,0) NOT NULL
    this_nIndices     = 0     && indices   numeric(6,3) NOT NULL
    this_nPVarias     = 0     && pvarias   numeric(5,2) NOT NULL - variacao maxima
    this_nTpVencs     = 0     && tpvencs   numeric(1,0) NOT NULL
    this_nTpCheques   = 0     && tpcheques numeric(1,0) NOT NULL
    this_nVlrMinPar   = 0     && vlrminpar numeric(11,2) NOT NULL
    this_nBlqVctoPar  = 0     && blqvctopar numeric(1,0) NOT NULL
    this_nVlrFpgs     = 0     && vlrfpgs   numeric(11,2) NOT NULL
    this_nChkCpf      = 0     && chkcpf    numeric(1,0) NOT NULL
    this_nChkBlqBon   = 0     && chkblqbon numeric(1,0) NOT NULL
    this_nAutoriza    = 0     && autoriza  numeric(1,0) NOT NULL
    this_nNsuExigido  = 0     && nsu       numeric(1,0) NOT NULL
    this_cCCupomNvs   = ""    && ccupomnvs char(20) NOT NULL - 'TEF' dispara envio de TEF
    this_cModPagtoFp  = ""    && modpagto  char(10) NOT NULL
    this_cEmps        = ""    && emps      char(3)  NOT NULL - empresa (SigOpFp usa emps)
    this_nAprovas     = 0     && aprovas   numeric(1,0) NOT NULL - exige aprovacao
    this_nObs         = 0     && obs       numeric(1,0) NOT NULL - 1/3 habilita observacao
    this_nEmiChqs     = 0     && emichqs   numeric(1,0) NOT NULL - emite cheque
    this_nImpBols     = 0     && impbols   numeric(1,0) NOT NULL - imprime boleto
    this_cBancos      = ""    && bancos    char(3)  NOT NULL
    this_cAgencias    = ""    && agencias  char(4)  NOT NULL
    this_cNContas     = ""    && ncontas   char(10) NOT NULL
    this_nFParcs      = 0     && fparcs    numeric(2,0) NOT NULL
    this_nOpcSnas     = 0     && opcsnas   numeric(1,0) NOT NULL
    this_cFormas      = ""    && formas    char(12) NOT NULL
    this_cBandeira    = ""    && bandeira  char(20) NOT NULL
    this_cSituas      = ""    && situas    char(1)  NOT NULL
    this_cAdquirenteFp = ""   && adquirente char(15) NOT NULL

    *--------------------------------------------------------------------------
    * Propriedades - Resultados de calculo (saldo, variacao do movimento)
    *--------------------------------------------------------------------------
    this_nVariacao    = 0     && Get_Variacao - (acrescimo - desconto - vdescp) * -1
    this_nValVars     = 0     && TprMvCab.ValVars - variacao total do movimento
    this_nVars        = 0     && TprMvCab.Vars - variacao percentual do movimento
    this_nValVarPs    = 0     && TprMvCab.ValVarPs - desconto por parcela (sinal invertido)

    *--------------------------------------------------------------------------
    * Init - Inicializa o Business Object
    * par_cOpEscolha: modo do form pai (pForm.pcEscolha) - opcional
    * par_lAltDireta: plAltDireta do Init legado - opcional
    * par_lAutomatico: plAutomatico do Init legado - opcional
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_cOpEscolha, par_lAltDireta, par_lAutomatico)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            DODEFAULT()

            *-- Tabela e chave primaria (nomes EXATOS do schema)
            THIS.this_cTabela     = "SigOpFp"
            THIS.this_cCampoChave = "fpags"

            *-- Alias dos cursores (legado -> projeto)
            THIS.this_cCursorParcelas  = "xPar"           && cursor do form pai (SIGMVCAB), mesma DataSession
            THIS.this_cCursorFormas    = "cursor_4c_Formas"
            THIS.this_cCursorFormasP   = "cursor_4c_FormasP"
            THIS.this_cCursorFormasD   = "cursor_4c_FormasD"
            THIS.this_cCursorEmpresa   = "cursor_4c_Empresa"
            THIS.this_cCursorMoedas    = "cursor_4c_Moedas"
            THIS.this_cCursorContasFin = "cursor_4c_ContasFin"
            THIS.this_cCursorLeitora   = "cursor_4c_Leitora"
            THIS.this_cCursorTotMoeda  = "cursor_4c_TotMoeda"
            THIS.this_cCursorTotItem   = "cursor_4c_TotItem"
            THIS.this_cCursorCotacoes  = "cursor_4c_Cotacoes"
            THIS.this_cCursorBonus     = "cursor_4c_Bonus"

            *-- Parametros do Init legado (op_escolha, AltDireta, SairAuto)
            IF VARTYPE(par_cOpEscolha) = "C"
                THIS.this_cOpEscolha = ALLTRIM(UPPER(par_cOpEscolha))
            ELSE
                THIS.this_cOpEscolha = ""
            ENDIF

            IF VARTYPE(par_lAltDireta) = "L"
                THIS.this_lAltDireta = par_lAltDireta
            ELSE
                THIS.this_lAltDireta = .F.
            ENDIF

            IF VARTYPE(par_lAutomatico) = "L"
                THIS.this_lSairAuto = par_lAutomatico
            ELSE
                THIS.this_lSairAuto = .F.
            ENDIF

            *-- Estado inicial identico ao With Thisform do Init legado
            THIS.this_lAlterouGrade   = .F.
            THIS.this_nTpFPags        = 0
            THIS.this_nParcDesconto   = 0
            THIS.this_nBcds           = 0
            THIS.this_cBinCartao      = ""
            THIS.this_lAplicouTabd    = .F.
            THIS.this_lEntraCheque    = .F.
            THIS.this_lBlqPossuiBonus = .F.
            THIS.this_lDigPar         = .F.
            THIS.this_cCotUsu         = ""
            THIS.this_cLeituraSerial  = ""
            THIS.this_cTipoLeitora    = "T"

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.Init")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Retorna a chave primaria para a auditoria
    *--------------------------------------------------------------------------
    FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cFpags)
    ENDFUNC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Carrega as propriedades a partir de um cursor de SigOpFp
    * PUBLIC: o form chama direto (regra #51)
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF VARTYPE(par_cAliasCursor) = "C" AND USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cFpags      = TratarNulo(fpags, "")
                THIS.this_cDescrs     = TratarNulo(descrs, "")
                THIS.this_cMoeFpgs    = TratarNulo(moefpgs, "")
                THIS.this_cInfos      = TratarNulo(infos, "")
                THIS.this_nTrocos     = TratarNulo(trocos, 0)
                THIS.this_nEntradas   = TratarNulo(entradas, 0)
                THIS.this_nIndices    = TratarNulo(indices, 0)
                THIS.this_nPVarias    = TratarNulo(pvarias, 0)
                THIS.this_nTpVencs    = TratarNulo(tpvencs, 0)
                THIS.this_nTpCheques  = TratarNulo(tpcheques, 0)
                THIS.this_nVlrMinPar  = TratarNulo(vlrminpar, 0)
                THIS.this_nBlqVctoPar = TratarNulo(blqvctopar, 0)
                THIS.this_nVlrFpgs    = TratarNulo(vlrfpgs, 0)
                THIS.this_nChkCpf     = TratarNulo(chkcpf, 0)
                THIS.this_nChkBlqBon  = TratarNulo(chkblqbon, 0)
                THIS.this_nAutoriza   = TratarNulo(autoriza, 0)
                THIS.this_nNsuExigido = TratarNulo(nsu, 0)
                THIS.this_cCCupomNvs  = TratarNulo(ccupomnvs, "")
                THIS.this_cModPagtoFp = TratarNulo(modpagto, "")
                THIS.this_cEmps       = TratarNulo(emps, "")
                THIS.this_nAprovas    = TratarNulo(aprovas, 0)
                THIS.this_nObs        = TratarNulo(obs, 0)
                THIS.this_nEmiChqs    = TratarNulo(emichqs, 0)
                THIS.this_nImpBols    = TratarNulo(impbols, 0)
                THIS.this_cBancos     = TratarNulo(bancos, "")
                THIS.this_cAgencias   = TratarNulo(agencias, "")
                THIS.this_cNContas    = TratarNulo(ncontas, "")
                THIS.this_nFParcs     = TratarNulo(fparcs, 0)
                THIS.this_nOpcSnas    = TratarNulo(opcsnas, 0)
                THIS.this_cFormas     = TratarNulo(formas, "")
                THIS.this_cBandeira   = TratarNulo(bandeira, "")
                THIS.this_cSituas     = TratarNulo(situas, "")
                THIS.this_cAdquirenteFp = TratarNulo(adquirente, "")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.CarregarDoCursor")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarPorCodigo - Equivalente ao CursorQuery('SigOpFp','CrSigOpFp','Fpags',x)
    * Preenche cursor_4c_Formas com a linha da condicao e carrega as propriedades
    *--------------------------------------------------------------------------
    PROCEDURE CarregarPorCodigo(par_cFpags)
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF VARTYPE(par_cFpags) = "C" AND !EMPTY(par_cFpags)
                loc_cSQL = "SELECT * FROM SigOpFp WHERE RTRIM(fpags) = " + ;
                    EscaparSQL(ALLTRIM(par_cFpags))

                IF USED("cursor_4c_FormaAtual")
                    USE IN ("cursor_4c_FormaAtual")
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_FormaAtual")

                IF loc_nResultado >= 0 AND USED("cursor_4c_FormaAtual") AND ;
                        RECCOUNT("cursor_4c_FormaAtual") > 0
                    SELECT ("cursor_4c_FormaAtual")
                    GO TOP
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_FormaAtual")
                ELSE
                    IF loc_nResultado < 0
                        THIS.this_cMensagemErro = CapturarErroSQL()
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.CarregarPorCodigo")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConstruirFiltroMascara - Filtro da mascara de pagamento (cntMascPgto)
    * par_cAlias: "a." para a consulta com alias, "" para a consulta sem alias
    *--------------------------------------------------------------------------
    PROCEDURE ConstruirFiltroMascara(par_cAlias)
        LOCAL loc_cFiltro

        loc_cFiltro = " AND " + par_cAlias + "modpagto = " + ;
            EscaparSQL(ALLTRIM(UPPER(THIS.this_cMascModalidade))) + " "

        IF !EMPTY(THIS.this_cMascFormas)
            loc_cFiltro = loc_cFiltro + " AND " + par_cAlias + "formas = " + ;
                EscaparSQL(THIS.this_cMascFormas) + " "
        ENDIF

        IF !EMPTY(THIS.this_cMascAdquirente)
            loc_cFiltro = loc_cFiltro + " AND " + par_cAlias + "adquirente = " + ;
                EscaparSQL(THIS.this_cMascAdquirente) + " "
        ENDIF

        IF !EMPTY(THIS.this_cMascBandeira)
            loc_cFiltro = loc_cFiltro + " AND " + par_cAlias + "bandeira = " + ;
                EscaparSQL(THIS.this_cMascBandeira) + " "
        ENDIF

        IF !EMPTY(THIS.this_nMascParcela)
            IF THIS.this_nMascParcela = 1
                loc_cFiltro = loc_cFiltro + " AND " + par_cAlias + "fparcs = 1 "
            ELSE
                loc_cFiltro = loc_cFiltro + " AND " + ;
                    ALLTRIM(STR(THIS.this_nMascParcela)) + " BETWEEN " + ;
                    par_cAlias + "parcini AND " + par_cAlias + "parcfin "
            ENDIF
        ENDIF

        RETURN loc_cFiltro
    ENDPROC

    *--------------------------------------------------------------------------
    * ConstruirCondicaoSituacao - Transcreve o vCond do legado (mgetcssigfpag)
    * Legado: Inlist(Situas,"A"," ","R"+Iif(Copers=1 And Caixas=1,",S"," "))
    * O ",S" fica DENTRO do mesmo literal ("R,S"), logo nunca casa com "S" - o
    * comportamento do legado eh preservado: so A, branco e R (ou P).
    *--------------------------------------------------------------------------
    PROCEDURE ConstruirCondicaoSituacao(par_nCopers, par_lPermiteInativa, par_cAlias)
        LOCAL loc_cCond

        IF INLIST(par_nCopers, 1, 2)
            loc_cCond = " AND RTRIM(" + par_cAlias + "situas) IN ('A', '', '" + ;
                IIF(par_nCopers = 1, "R", "P") + "') "
        ELSE
            IF par_lPermiteInativa
                loc_cCond = " "
            ELSE
                loc_cCond = " AND " + par_cAlias + "situas <> 'I' "
            ENDIF
        ENDIF

        RETURN loc_cCond
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarFormasPagamento - Equivalente ao mGetcsSigFpag do legado
    * Popula cursor_4c_Formas (READWRITE, indexado por Fpags) e define
    * this_lPlFPagObrigs (existe forma obrigatoria).
    *
    * par_lMascara        - .T. aplica o filtro da mascara de pagamento
    * par_cEmps           - TprMvCab.Emps
    * par_cGrupoEmp       - crSigCdEmp.grupo
    * par_cDopes          - TprMvCab.Dopes
    * par_cTabDs          - TprMvCab.TabDs
    * par_cFpagOpCrs      - crSigCdOpe.FpagOpCrs (forma excluida da lista)
    * par_nCopers         - crSigCdOpe.Copers
    * par_nCaixas         - crSigCdOpe.Caixas (reservado pelo legado, sem efeito)
    * par_nOpcSnas        - crSigOpCdd.OpcSnas
    * par_nPgtoInativ     - crSigOpCdi.PgtoInativ (-1 quando a coluna nao existe)
    * par_cCursorItensDesc- alias do cursor de descontos dos itens (crSigMvItd) ou ""
    *--------------------------------------------------------------------------
    PROCEDURE BuscarFormasPagamento(par_lMascara, par_cEmps, par_cGrupoEmp, par_cDopes, ;
            par_cTabDs, par_cFpagOpCrs, par_nCopers, par_nCaixas, par_nOpcSnas, ;
            par_nPgtoInativ, par_cCursorItensDesc)
        LOCAL loc_lSucesso, loc_lPermiteInativ, loc_lEdicao, loc_cFiltro1, loc_cFiltro2
        LOCAL loc_cMoeda, loc_cWhereEmp, loc_cSQL, loc_nResultado, loc_nObrig, loc_oErro
        LOCAL loc_nOpcSnas, loc_cAliasFinal, loc_lRestringeFpagD
        loc_lSucesso = .F.

        TRY
            loc_cAliasFinal = THIS.this_cCursorFormas
            loc_lPermiteInativ = .T.
            IF VARTYPE(par_nPgtoInativ) = "N" AND par_nPgtoInativ >= 0 AND par_nPgtoInativ <> 1
                loc_lPermiteInativ = .F.
            ENDIF

            loc_cFiltro1 = ""
            loc_cFiltro2 = ""
            IF par_lMascara
                loc_cFiltro1 = THIS.ConstruirFiltroMascara("a.")
                loc_cFiltro2 = THIS.ConstruirFiltroMascara("")
            ENDIF

            loc_cMoeda = ALLTRIM(THIS.this_cModPagto)
            loc_nOpcSnas = IIF(VARTYPE(par_nOpcSnas) = "N", par_nOpcSnas, 0)
            loc_lEdicao = INLIST(THIS.this_cOpEscolha, "INSERIR", "ALTERAR") OR THIS.this_lAltDireta

            *-- Empresa e grupo empresarial (checa grupo empresarial - mena 18/03/2017)
            loc_cWhereEmp = " RTRIM(%a%emps) IN (" + EscaparSQL(ALLTRIM(par_cEmps)) + ", '') " + ;
                " AND RTRIM(%a%grupoemp) IN (" + EscaparSQL(ALLTRIM(par_cGrupoEmp)) + ", '') "

            IF USED("cursor_4c_FormasTmp")
                USE IN cursor_4c_FormasTmp
            ENDIF

            IF loc_lEdicao
                loc_cSQL = "SELECT a.fpags, a.descrs, a.moefpgs, a.fparcs, o.obrigs, o.dopes, " + ;
                    "a.ccupomnvs, a.grupods, a.contads, a.valpends, a.agcobs, a.orides, " + ;
                    "a.blqtabds, a.opcsnas, a.bandeira, a.chkblqbon " + ;
                    "FROM SigOpFp a, SigOpFpo o " + ;
                    "WHERE a.fpags = o.fpags AND RTRIM(o.fpagss) = '' AND " + ;
                    STRTRAN(loc_cWhereEmp, "%a%", "a.") + ;
                    IIF(!EMPTY(loc_cMoeda), " AND a.moefpgs = " + EscaparSQL(loc_cMoeda) + " ", " ") + ;
                    IIF(!loc_lPermiteInativ, " AND a.situas <> 'I' ", " ") + ;
                    loc_cFiltro1 + ;
                    " AND RTRIM(o.dopes) = " + EscaparSQL(ALLTRIM(par_cDopes)) + ;
                    " AND RTRIM(a.fpags) <> " + EscaparSQL(ALLTRIM(par_cFpagOpCrs))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_FormasTmp")

                IF loc_nResultado >= 0 AND (!USED("cursor_4c_FormasTmp") OR ;
                        RECCOUNT("cursor_4c_FormasTmp") = 0)
                    *-- Legado: sem forma vinculada a operacao, lista a tabela inteira
                    IF USED("cursor_4c_FormasTmp")
                        USE IN cursor_4c_FormasTmp
                    ENDIF

                    loc_cSQL = "SELECT fpags, descrs, moefpgs, fparcs, 0 AS obrigs, ccupomnvs, situas, " + ;
                        "grupods, contads, valpends, agcobs, orides, blqtabds, opcsnas, " + ;
                        "bandeira, chkblqbon " + ;
                        "FROM SigOpFp WHERE " + STRTRAN(loc_cWhereEmp, "%a%", "") + ;
                        IIF(EMPTY(loc_cMoeda), "", " AND moefpgs = " + EscaparSQL(loc_cMoeda)) + ;
                        loc_cFiltro2 + ;
                        THIS.ConstruirCondicaoSituacao(par_nCopers, loc_lPermiteInativ, "") + ;
                        " AND RTRIM(fpags) <> " + EscaparSQL(ALLTRIM(par_cFpagOpCrs))

                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_FormasTmp")
                ENDIF
            ELSE
                loc_cSQL = "SELECT fpags, descrs, moefpgs, fparcs, 0 AS obrigs, blqtabds, " + ;
                    "bandeira, chkblqbon FROM SigOpFp WHERE " + ;
                    STRTRAN(loc_cWhereEmp, "%a%", "") + ;
                    IIF(EMPTY(loc_cMoeda), "", " AND moefpgs = " + EscaparSQL(loc_cMoeda))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_FormasTmp")
            ENDIF

            IF loc_nResultado < 0 OR !USED("cursor_4c_FormasTmp")
                THIS.this_cMensagemErro = "Favor reinicializar o processo. " + CapturarErroSQL()
                MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o")
            ELSE
                IF loc_lEdicao
                    *-- Restringe as formas pelo SigOpFpD (tabela de desconto) e por OpcSnas
                    IF USED("cursor_4c_FormasD")
                        USE IN cursor_4c_FormasD
                    ENDIF
                    loc_nResultado = SQLEXEC(gnConnHandle, ;
                        "SELECT DISTINCT fpags FROM SigOpFpD WHERE RTRIM(tabds) = " + ;
                        EscaparSQL(ALLTRIM(par_cTabDs)), "cursor_4c_FormasD")
                    IF loc_nResultado < 0
                        THIS.this_cMensagemErro = "Favor reinicializar o processo. " + CapturarErroSQL()
                        MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o")
                    ELSE
                        THIS.AplicarRestricoesFormas(loc_nOpcSnas, ;
                            (RECCOUNT("cursor_4c_FormasD") > 0), par_cCursorItensDesc)
                        loc_lSucesso = .T.
                    ENDIF
                ELSE
                    SELECT * FROM cursor_4c_FormasTmp INTO CURSOR cursor_4c_FormasRes READWRITE
                    loc_lSucesso = .T.
                ENDIF

                IF loc_lSucesso
                    IF USED(loc_cAliasFinal)
                        USE IN (loc_cAliasFinal)
                    ENDIF
                    SELECT * FROM cursor_4c_FormasRes INTO CURSOR (loc_cAliasFinal) READWRITE
                    SELECT (loc_cAliasFinal)
                    INDEX ON fpags TAG fpags
                    GO TOP
                    COUNT TO loc_nObrig FOR obrigs = 1
                    THIS.this_lPlFPagObrigs = (loc_nObrig <> 0)
                ENDIF
            ENDIF

            IF USED("cursor_4c_FormasTmp")
                USE IN cursor_4c_FormasTmp
            ENDIF
            IF USED("cursor_4c_FormasRes")
                USE IN cursor_4c_FormasRes
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.BuscarFormasPagamento")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarRestricoesFormas - Filtros VFP aplicados sobre cursor_4c_FormasTmp
    * Gera cursor_4c_FormasRes. Transcreve do legado:
    *   - OpcSnas da operacao (1/2 igual; 4 = 1 ou 2; demais sem filtro)
    *   - SigOpFpD: havendo linhas para a TabDs, so as formas listadas
    *   - Desconto financeiro (tpdesc = 2) sem desconto cadastrado em SigOpTdt:
    *     so a vista (fparcs = 1) - mena 27/06/2017
    *--------------------------------------------------------------------------
    PROCEDURE AplicarRestricoesFormas(par_nOpcSnas, par_lRestringeFpagD, par_cCursorItensDesc)
        LOCAL loc_nOpc, loc_nResultado, loc_nTdt

        loc_nOpc = par_nOpcSnas

        DO CASE
            CASE INLIST(loc_nOpc, 1, 2)
                SELECT * FROM cursor_4c_FormasTmp WHERE opcsnas = m.loc_nOpc ;
                    INTO CURSOR cursor_4c_FormasOpc READWRITE
            CASE loc_nOpc = 4
                SELECT * FROM cursor_4c_FormasTmp WHERE INLIST(opcsnas, 1, 2) ;
                    INTO CURSOR cursor_4c_FormasOpc READWRITE
            OTHERWISE
                SELECT * FROM cursor_4c_FormasTmp INTO CURSOR cursor_4c_FormasOpc READWRITE
        ENDCASE

        IF par_lRestringeFpagD
            SELECT a.* FROM cursor_4c_FormasOpc a, cursor_4c_FormasD b ;
                WHERE a.fpags = b.fpags ;
                INTO CURSOR cursor_4c_FormasRes READWRITE
        ELSE
            SELECT * FROM cursor_4c_FormasOpc INTO CURSOR cursor_4c_FormasRes READWRITE
        ENDIF

        IF USED("cursor_4c_FormasOpc")
            USE IN cursor_4c_FormasOpc
        ENDIF

        *-- Modulo desconto: desconto financeiro (tpdesc = 2) sem desconto cadastrado
        *-- em SigOpTdt restringe as formas a vista (fparcs = 1)
        IF VARTYPE(par_cCursorItensDesc) = "C" AND !EMPTY(par_cCursorItensDesc) AND ;
                USED(par_cCursorItensDesc)
            SELECT * FROM (par_cCursorItensDesc) WHERE tpdesc = 2 ;
                INTO CURSOR cursor_4c_DescFin READWRITE

            IF RECCOUNT("cursor_4c_DescFin") > 0
                IF USED("cursor_4c_Tdt")
                    USE IN cursor_4c_Tdt
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, "SELECT codigos FROM SigOpTdt", "cursor_4c_Tdt")
                IF loc_nResultado >= 0
                    SELECT * FROM cursor_4c_DescFin ;
                        WHERE cdesc IN (SELECT codigos FROM cursor_4c_Tdt) ;
                        INTO CURSOR cursor_4c_DescFin2 READWRITE
                    loc_nTdt = RECCOUNT("cursor_4c_DescFin2")
                    IF loc_nTdt = 0
                        SELECT cursor_4c_FormasRes
                        DELETE FOR fparcs <> 1
                    ENDIF
                ENDIF
            ENDIF

            IF USED("cursor_4c_DescFin")
                USE IN cursor_4c_DescFin
            ENDIF
            IF USED("cursor_4c_DescFin2")
                USE IN cursor_4c_DescFin2
            ENDIF
            IF USED("cursor_4c_Tdt")
                USE IN cursor_4c_Tdt
            ENDIF
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterFormaPadraoConta - Equivalente ao inicio do FpagsAuto do legado
    * Devolve a forma de pagamento padrao da conta (SigCdCli.fpags) quando ela
    * esta entre as formas permitidas para a operacao; "" caso contrario.
    * par_cConta     - TprMvCab.ContaDs (Copers = 1) ou TprMvCab.ContaOs
    * par_cDopes      - TprMvCab.Dopes
    * par_cFpagOpCrs  - crSigCdOpe.FpagOpCrs
    * par_nCopers     - crSigCdOpe.Copers
    *--------------------------------------------------------------------------
    PROCEDURE ObterFormaPadraoConta(par_cConta, par_cDopes, par_cFpagOpCrs, par_nCopers)
        LOCAL loc_cFpags, loc_cSQL, loc_nResultado, loc_lAchou, loc_oErro
        loc_cFpags = ""
        loc_lAchou = .F.

        TRY
            IF INLIST(THIS.this_cOpEscolha, "INSERIR", "ALTERAR") AND !EMPTY(par_cConta)
                IF USED("cursor_4c_FpagConta")
                    USE IN cursor_4c_FpagConta
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, ;
                    "SELECT RTRIM(fpags) AS fpags FROM SigCdCli WHERE RTRIM(iclis) = " + ;
                    EscaparSQL(ALLTRIM(par_cConta)), "cursor_4c_FpagConta")

                IF loc_nResultado >= 0 AND USED("cursor_4c_FpagConta") AND ;
                        RECCOUNT("cursor_4c_FpagConta") > 0
                    SELECT cursor_4c_FpagConta
                    GO TOP
                    loc_cFpags = ALLTRIM(TratarNulo(cursor_4c_FpagConta.fpags, ""))
                ENDIF

                IF !EMPTY(loc_cFpags)
                    *-- 1) formas vinculadas a operacao (SigOpFpo)
                    IF USED("cursor_4c_FpagConta")
                        USE IN cursor_4c_FpagConta
                    ENDIF
                    loc_cSQL = "SELECT a.fpags FROM SigOpFp a, SigOpFpo o " + ;
                        "WHERE a.fpags = o.fpags AND RTRIM(o.dopes) = " + EscaparSQL(ALLTRIM(par_cDopes)) + ;
                        " AND RTRIM(a.fpags) <> " + EscaparSQL(ALLTRIM(par_cFpagOpCrs)) + ;
                        " AND RTRIM(a.fpags) = " + EscaparSQL(loc_cFpags)
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_FpagConta")
                    IF loc_nResultado >= 0 AND USED("cursor_4c_FpagConta")
                        loc_lAchou = (RECCOUNT("cursor_4c_FpagConta") > 0)
                    ENDIF

                    *-- 2) sem vinculo: tabela inteira filtrada pela situacao
                    IF !loc_lAchou
                        IF USED("cursor_4c_FpagConta")
                            USE IN cursor_4c_FpagConta
                        ENDIF
                        loc_cSQL = "SELECT fpags FROM SigOpFp WHERE RTRIM(fpags) = " + ;
                            EscaparSQL(loc_cFpags) + ;
                            " AND RTRIM(fpags) <> " + EscaparSQL(ALLTRIM(par_cFpagOpCrs)) + ;
                            THIS.ConstruirCondicaoSituacao(par_nCopers, .T., "")
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_FpagConta")
                        IF loc_nResultado >= 0 AND USED("cursor_4c_FpagConta")
                            loc_lAchou = (RECCOUNT("cursor_4c_FpagConta") > 0)
                        ENDIF
                    ENDIF

                    IF !loc_lAchou
                        loc_cFpags = ""
                    ENDIF
                ENDIF

                IF USED("cursor_4c_FpagConta")
                    USE IN cursor_4c_FpagConta
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.ObterFormaPadraoConta")
            loc_cFpags = ""
        ENDTRY

        RETURN loc_cFpags
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterIncluiIcmsCfop - SigCdCfo.IncIcmNfs = 1 (usado no calculo do saldo)
    *--------------------------------------------------------------------------
    PROCEDURE ObterIncluiIcmsCfop(par_cCfop)
        LOCAL loc_lInclui, loc_nResultado, loc_oErro
        loc_lInclui = .F.

        TRY
            IF VARTYPE(par_cCfop) = "C" AND !EMPTY(par_cCfop)
                IF USED("cursor_4c_Cfo")
                    USE IN cursor_4c_Cfo
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, ;
                    "SELECT incicmnfs FROM SigCdCfo WHERE RTRIM(codigos) = " + ;
                    EscaparSQL(ALLTRIM(par_cCfop)), "cursor_4c_Cfo")
                IF loc_nResultado >= 0 AND USED("cursor_4c_Cfo") AND RECCOUNT("cursor_4c_Cfo") > 0
                    SELECT cursor_4c_Cfo
                    GO TOP
                    loc_lInclui = (TratarNulo(cursor_4c_Cfo.incicmnfs, 0) = 1)
                ENDIF
                IF USED("cursor_4c_Cfo")
                    USE IN cursor_4c_Cfo
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.ObterIncluiIcmsCfop")
            loc_lInclui = .F.
        ENDTRY

        RETURN loc_lInclui
    ENDPROC

    *--------------------------------------------------------------------------
    * CalcularSaldo - Equivalente ao CalculaSaldo do legado (so a aritmetica)
    * Os valores de tela e do movimento chegam por parametro; IPI/ICMS ja vem
    * resolvidos (IPI so se a nota nao esta cancelada; ICMS so se
    * ObterIncluiIcmsCfop). Devolve o saldo ANTES de abater o total das formas
    * e atualiza this_nSaldo, this_nPorcDescParc e this_nVariacao.
    *--------------------------------------------------------------------------
    PROCEDURE CalcularSaldo(par_nValInic, par_nAcrescimo, par_nDesconto, par_nVDescP, ;
            par_nTotForma, par_nValEncs, par_nValServs, par_nIpi, par_nIcm, ;
            par_nFrete, par_nSeguro, par_nDespAces, par_nIcmss, par_nTransporte, par_nValTot)
        LOCAL loc_nSaldo, loc_nTVar, loc_nTC, loc_nPVar, loc_oErro
        loc_nSaldo = 0

        TRY
            loc_nTVar = (par_nAcrescimo - par_nDesconto - par_nVDescP) * -1

            loc_nSaldo = (par_nValInic + par_nAcrescimo - par_nDesconto + ;
                par_nValEncs + par_nValServs + par_nIpi + par_nIcm - par_nVDescP + ;
                par_nFrete + par_nSeguro + par_nDespAces + par_nIcmss + par_nTransporte)

            loc_nTC = par_nValTot + par_nVDescP
            IF par_nValTot = 0 OR loc_nTC = 0
                loc_nPVar = 0
            ELSE
                loc_nPVar = ROUND(par_nVDescP / loc_nTC * 100, 4)
            ENDIF

            THIS.this_nPorcDescParc = loc_nPVar
            THIS.this_nSaldo        = loc_nSaldo - par_nTotForma
            THIS.this_nVariacao     = loc_nTVar
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.CalcularSaldo")
            loc_nSaldo = 0
        ENDTRY

        RETURN loc_nSaldo
    ENDPROC

    *--------------------------------------------------------------------------
    * CalcularVariacaoMovimento - Segunda metade do CalculaSaldo do legado
    * Atualiza this_nValVars/this_nVars (TprMvCab.ValVars/Vars) quando a
    * operacao nao eh Vars = 5. Devolve .T. quando a variacao foi recalculada.
    *   par_nVarsOpe  - crSigCdOpe.Vars          par_nVarPads - crSigOpCdc.VarPads
    *   par_nVTotSers - crSigMvNfi.vTotSers      par_nValServs - TprMvCab.ValServs
    *   par_nValDevs  - TprMvCab.ValDevs         par_nValInis  - TprMvCab.ValInis
    *--------------------------------------------------------------------------
    PROCEDURE CalcularVariacaoMovimento(par_nVarsOpe, par_nDesconto, par_nAcrescimo, ;
            par_nVDescP, par_nVTotSers, par_nValServs, par_nValDevs, par_nValInis, par_nVarPads)
        LOCAL loc_lAplicou, loc_nVVar, loc_nServ, loc_nTotal, loc_nVaria, loc_oErro
        loc_lAplicou = .F.

        TRY
            IF par_nVarsOpe <> 5
                loc_nVVar  = par_nDesconto - par_nAcrescimo + par_nVDescP
                loc_nServ  = IIF(par_nVTotSers <> 0, par_nVTotSers, par_nValServs)
                loc_nTotal = IIF(par_nVarsOpe = 4, THIS.this_nItSemBonus - par_nValDevs, par_nValInis) + loc_nServ

                IF loc_nTotal = 0
                    loc_nVaria = 0
                ELSE
                    loc_nVaria = ROUND(loc_nVVar / loc_nTotal * 100, 4)
                ENDIF

                *-- Tiago 11/05/2011: variacao = 1 e valor de variacao padrao preenchido
                IF loc_nVaria = 0 AND (par_nVarsOpe = 1 AND par_nVarPads <> 0)
                    loc_nVaria = par_nVarPads * -1
                ENDIF

                THIS.this_nValVars = -loc_nVVar
                THIS.this_nVars    = -loc_nVaria
                loc_lAplicou = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.CalcularVariacaoMovimento")
            loc_lAplicou = .F.
        ENDTRY

        RETURN loc_lAplicou
    ENDPROC

    *--------------------------------------------------------------------------
    * CalcularDesconto - Equivalente ao CalculaDesconto do legado
    * Soma ValDescs do cursor de parcelas e devolve o resultado em propriedades;
    * a atualizacao dos TextBox (InteractiveChange) fica no form.
    *   par_nValor      - valor ja digitado a somar ao desconto das parcelas
    *   par_lDescNP     - .T. desconto por parcela (Get_VDescP)
    *   par_lAcrescimo  - .T. grava em acrescimo, .F. em desconto
    *--------------------------------------------------------------------------
    PROCEDURE CalcularDesconto(par_nValor, par_lDescNP, par_lAcrescimo)
        LOCAL loc_lSucesso, loc_nValDsc, loc_nValBcd, loc_nReg, loc_cAlias, loc_oErro
        loc_lSucesso = .F.
        loc_nValDsc = 0
        loc_nValBcd = 0

        TRY
            loc_cAlias = THIS.this_cCursorParcelas
            IF USED(loc_cAlias)
                SELECT (loc_cAlias)
                loc_nReg = IIF(EOF() OR BOF(), 0, RECNO())

                SUM valdescs TO loc_nValDsc
                SUM valos + valdescs TO loc_nValBcd FOR valdescs <> 0

                IF loc_nReg > 0
                    GO loc_nReg
                ELSE
                    GO BOTTOM
                ENDIF

                IF par_lDescNP
                    IF THIS.this_lDescnPar
                        THIS.this_nValDescParcelas = loc_nValDsc
                        THIS.this_nValVarPs        = loc_nValDsc * -1
                        THIS.this_nBcds            = loc_nValBcd
                    ENDIF
                ELSE
                    IF par_lAcrescimo
                        THIS.this_nValAcrescimo = loc_nValDsc + par_nValor
                    ELSE
                        THIS.this_nValDesconto = loc_nValDsc + par_nValor
                    ENDIF
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.CalcularDesconto")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CalcularTotalForma - Equivalente ao mTotalForma do legado
    * Soma as parcelas convertidas para a moeda da operacao (troco subtrai) e
    * soma os impostos de servico que o recebimento considera.
    *   par_nCotacaoOper - cotacao da moeda da operacao (ParentForm.Cotacao)
    *   par_nImpostos    - impostos de servico considerados no recebimento
    *                      (o calculo dos incidentes depende de funcao do legado
    *                      que nao veio no acervo; o form soma e informa aqui)
    *   par_nValorTotal  - Get_ValTot
    *--------------------------------------------------------------------------
    PROCEDURE CalcularTotalForma(par_nCotacaoOper, par_nImpostos, par_nValorTotal)
        LOCAL loc_nTroco, loc_nTotal, loc_nReg, loc_nInd, loc_nCotOper, loc_cAlias, loc_nResultado, loc_oErro
        loc_nTotal = 0

        TRY
            loc_cAlias = THIS.this_cCursorParcelas
            loc_nCotOper = IIF(par_nCotacaoOper = 0, 1, par_nCotacaoOper)

            IF USED(loc_cAlias)
                SELECT (loc_cAlias)
                loc_nReg = IIF(EOF() OR BOF(), 0, RECNO())

                SCAN
                    loc_nInd = 1
                    loc_nTroco = 0

                    IF USED("cursor_4c_FormaParc")
                        USE IN cursor_4c_FormaParc
                    ENDIF
                    loc_nResultado = SQLEXEC(gnConnHandle, ;
                        "SELECT trocos, indices FROM SigOpFp WHERE RTRIM(fpags) = " + ;
                        EscaparSQL(ALLTRIM(EVALUATE(loc_cAlias + ".fpags"))), "cursor_4c_FormaParc")

                    IF loc_nResultado >= 0 AND USED("cursor_4c_FormaParc") AND ;
                            RECCOUNT("cursor_4c_FormaParc") > 0
                        loc_nInd = IIF(TratarNulo(cursor_4c_FormaParc.indices, 0) = 0, 1, ;
                            cursor_4c_FormaParc.indices)
                        loc_nTroco = TratarNulo(cursor_4c_FormaParc.trocos, 0)
                    ENDIF

                    SELECT (loc_cAlias)
                    IF loc_nTroco = 1
                        loc_nTotal = ROUND(loc_nTotal - (valos * (cotfpgs * loc_nInd) / loc_nCotOper), 2)
                    ELSE
                        loc_nTotal = ROUND(loc_nTotal + (valos * (cotfpgs * loc_nInd) / loc_nCotOper), 2)
                    ENDIF
                ENDSCAN

                IF USED("cursor_4c_FormaParc")
                    USE IN cursor_4c_FormaParc
                ENDIF

                SELECT (loc_cAlias)
                IF loc_nReg > 0
                    GO loc_nReg
                ENDIF
            ENDIF

            loc_nTotal = loc_nTotal + par_nImpostos
            THIS.this_nTotForma   = loc_nTotal
            THIS.this_nValorTotal = par_nValorTotal
            THIS.this_nSaldo      = par_nValorTotal - loc_nTotal
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.CalcularTotalForma")
            loc_nTotal = 0
        ENDTRY

        RETURN loc_nTotal
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDadosCheque - Equivalente ao Limpa_Che do legado (parte de dados)
    * Zera banco/agencia/conta/numero e os dados de TEF da parcela corrente;
    * parcela de cheque digitado volta a valor 0 e ao vencimento-base.
    * A atualizacao dos TextBox (Refresh) fica no form.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDadosCheque(par_dVencBase)
        LOCAL loc_lSucesso, loc_cAlias, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_lGetProts = .F.
            loc_cAlias = THIS.this_cCursorParcelas

            IF USED(loc_cAlias)
                SELECT (loc_cAlias)
                IF !EOF() AND !BOF()
                    REPLACE bancos WITH SPACE(3), agencias WITH SPACE(4), ;
                        contas WITH SPACE(10), numeros WITH SPACE(6) IN (loc_cAlias)

                    REPLACE adquirente WITH SPACE(15), autoriza WITH SPACE(6), ;
                        nsu WITH SPACE(15) IN (loc_cAlias)

                    IF EVALUATE(loc_cAlias + ".inschs")
                        REPLACE valos WITH 0, vencs WITH par_dVencBase, inschs WITH .F. IN (loc_cAlias)
                    ENDIF
                ENDIF
            ENDIF

            THIS.this_cChqBanco     = ""
            THIS.this_cChqAgencia   = ""
            THIS.this_cChqConta     = ""
            THIS.this_cChqNumero    = ""
            THIS.this_cChqProtocolo = ""
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.LimparDadosCheque")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * RemoverParcela - Equivalente ao PagtoInv do legado (parte de dados)
    * Abate a parcela corrente do total das formas, limpa a linha de digitacao,
    * apaga a parcela do cursor e volta ao topo. O form refaz Refresh/foco.
    *--------------------------------------------------------------------------
    PROCEDURE RemoverParcela(par_dVencBase)
        LOCAL loc_lSucesso, loc_cAlias, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cAlias = THIS.this_cCursorParcelas

            IF USED(loc_cAlias)
                SELECT (loc_cAlias)
                IF !EOF() AND !BOF()
                    THIS.this_nTotForma = THIS.this_nTotForma - EVALUATE(loc_cAlias + ".valos")
                    THIS.this_nSaldo    = THIS.this_nValorTotal - THIS.this_nTotForma

                    THIS.this_cFpagDigitada = ""
                    THIS.this_nParcelas     = 0
                    THIS.this_nValorParcela = 0
                    THIS.this_dVencimento   = {}
                    THIS.this_nCotacao      = 0
                    THIS.this_nPorcParcela  = 0
                    THIS.this_nPorcVariaParc = 0
                    THIS.this_nValVariaParc = 0

                    THIS.LimparDadosCheque(par_dVencBase)

                    SELECT (loc_cAlias)
                    DELETE
                    GO TOP
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.RemoverParcela")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarTotaisMoeda - Bloco "ValPres" do Ok.Click legado: refaz em
    * TmpTotal o valor dos itens por moeda (peso e total) e a diferenca contra o
    * valor das formas (ValDifs / PorcDifs / Tipos A-D). Cursores do pai.
    * par_nOpers = crSigCdOpe.Opers, par_nPesoVts = crSigCdOpe.PesoVts
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarTotaisMoeda(par_nOpers, par_nPesoVts)
        LOCAL loc_lSucesso, loc_nTotPeso, loc_nTotItem, loc_nSinal, loc_nDifer, ;
            loc_nPorc, loc_cTipo, loc_nValItens, loc_nValTots, loc_nSinais, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF USED("TmpTotal") AND USED("crTpmMvItn")
                SELECT TmpTotal
                SET ORDER TO moeds
                SCAN
                    IF EMPTY(NVL(moeds, ""))
                        DELETE
                        LOOP
                    ENDIF
                    REPLACE ValItens WITH 0, nSinals WITH 0 IN TmpTotal
                ENDSCAN

                SELECT crTpmMvItn
                SCAN
                    loc_nTotPeso = NVL(crTpmMvItn.fators, 0) * NVL(crTpmMvItn.pesos, 0) * NVL(crTpmMvItn.qtds, 0)
                    loc_nTotItem = NVL(crTpmMvItn.totas, 0)
                    loc_nSinal   = IIF(NVL(crTpmMvItn.Opers, "") = "S", 1, -1)

                    IF loc_nTotPeso <> 0 AND par_nPesoVts = 1
                        IF !SEEK(crTpmMvItn.MoeFats, "TmpTotal", "moeds")
                            INSERT INTO TmpTotal (moeds) VALUES (crTpmMvItn.MoeFats)
                        ENDIF
                        REPLACE ValItens WITH ValItens + loc_nSinal * loc_nTotPeso IN TmpTotal
                    ENDIF

                    IF loc_nTotItem <> 0
                        IF !SEEK(crTpmMvItn.Moedas, "TmpTotal", "moeds")
                            INSERT INTO TmpTotal (moeds) VALUES (crTpmMvItn.Moedas)
                        ENDIF
                        REPLACE ValItens WITH ValItens + loc_nSinal * loc_nTotItem IN TmpTotal
                    ENDIF
                ENDSCAN

                SELECT TmpTotal
                SCAN
                    loc_nSinais = IIF(par_nOpers <> 3, 1, IIF(NVL(TmpTotal.ValItens, 0) < 0, -1, 1))
                    REPLACE ValItens WITH ABS(ValItens), nSinals WITH loc_nSinais IN TmpTotal
                ENDSCAN

                SELECT TmpTotal
                SCAN
                    loc_nValItens = NVL(TmpTotal.ValItens, 0)
                    loc_nValTots  = NVL(TmpTotal.ValTots, 0)
                    IF loc_nValItens <> loc_nValTots AND loc_nValItens > 0
                        IF loc_nValItens > loc_nValTots
                            loc_nDifer = loc_nValItens - loc_nValTots
                            loc_nPorc  = ROUND((loc_nDifer / loc_nValItens) * 100, 2)
                            loc_cTipo  = IIF(TmpTotal.nSinals < 0, "A", "D")
                        ELSE
                            loc_nDifer = loc_nValTots - loc_nValItens
                            loc_nPorc  = ROUND((loc_nDifer / loc_nValItens) * 100, 2)
                            loc_cTipo  = IIF(TmpTotal.nSinals < 0, "D", "A")
                        ENDIF
                        REPLACE ValDifs WITH loc_nDifer, PorcDifs WITH loc_nPorc, Tipos WITH loc_cTipo IN TmpTotal
                    ELSE
                        IF loc_nValItens = 0
                            REPLACE ValDifs WITH loc_nValTots, PorcDifs WITH 0, Tipos WITH "A" IN TmpTotal
                        ELSE
                            REPLACE ValDifs WITH 0, PorcDifs WITH 0, Tipos WITH " " IN TmpTotal
                        ENDIF
                    ENDIF
                ENDSCAN
            ENDIF
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "sigoppagBO.AtualizarTotaisMoeda")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
