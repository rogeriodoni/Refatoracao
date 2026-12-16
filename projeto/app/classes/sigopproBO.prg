*====================================================================
* sigopproBO.prg
*
* Business Object do formulario operacional de itens de movimentacao (SIGOPPRO)
* Tabela principal: SigMvItn (itens da movimentacao)
* Tabelas de apoio: SigMvCab, SigCdOpe, SigOpCdc, SigOpCdd, SigOpCdi, SigCdPro,
*                   SigCdGrp, SigCdUni, SigCdCor, SigCdTam, SigCdMoe, SigPrLcl,
*                   SigCdTif, SigOpTdz, SigMvNfi, SigMvItd, SigMvIte, SigMvItp
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS sigopproBO AS BusinessBase

    *-- Colunas de SigMvItn (nomes identicos aos do banco) ----------------
    this_nAqtds                     = 0     && aqtds numeric(9,3)
    this_nCitens                    = 0     && citens numeric(10,0)
    this_nCodbarras                 = 0     && codbarras numeric(14,0)
    this_cCpros                     = ""    && cpros char(14)
    this_cCunis                     = ""    && cunis char(3)
    this_dDatatrans                 = {}    && datatrans datetime
    this_nDescvals                  = 0     && descvals numeric(7,2)
    this_cDopes                     = ""    && dopes char(20)
    this_cDpros                     = ""    && dpros char(40)
    this_cEmps                      = ""    && emps char(3)
    this_lEtiesps                   = .F.   && etiesps bit
    this_nFators                    = 0     && fators numeric(8,3)
    this_nFatvals                   = 0     && fatvals numeric(15,6)
    this_lFvals                     = .F.   && fvals bit
    this_lIconfs                    = .F.   && iconfs bit
    this_cLocals                    = ""    && locals char(10)
    this_cMoedas                    = ""    && moedas char(3)
    this_cMoefats                   = ""    && moefats char(3)
    this_nMoevals                   = 0     && moevals numeric(15,6)
    this_cNotas                     = ""    && notas char(6)
    this_cNrcons                    = ""    && nrcons char(10)
    this_nNtrans                    = 0     && ntrans numeric(6,0)
    this_nNumes                     = 0     && numes numeric(6,0)
    this_nNumolds                   = 0     && numolds numeric(6,0)
    this_cObs                       = ""    && obs text (memo)
    this_cOpers                     = ""    && opers char(1)
    this_nPesos                     = 0     && pesos numeric(8,3)
    this_nQtbaixas                  = 0     && qtbaixas numeric(9,3)
    this_nQtbxprods                 = 0     && qtbxprods numeric(9,3)
    this_nQtds                      = 0     && qtds numeric(9,3)
    this_nQtprods                   = 0     && qtprods numeric(9,3)
    this_nTotas                     = 0     && totas numeric(11,2)
    this_nTpesos                    = 0     && tpesos numeric(11,2)
    this_nUnitembs                  = 0     && unitembs numeric(11,4)
    this_nUnits                     = 0     && units numeric(15,6)
    this_nUnivals                   = 0     && univals numeric(15,6)
    this_nVcoms                     = 0     && vcoms numeric(8,2)
    this_nAliqs                     = 0     && aliqs numeric(4,2)
    this_cSitribs                   = ""    && sitribs char(2)
    this_cTpipis                    = ""    && tpipis char(1)
    this_nValipis                   = 0     && valipis numeric(11,2)
    this_nAliqicms                  = 0     && aliqicms numeric(5,2)
    this_nValdescs                  = 0     && valdescs numeric(9,2)
    this_cEmpos                     = ""    && empos char(3)
    this_cMoevs                     = ""    && moevs char(3)
    this_nUtilizas                  = 0     && utilizas numeric(4,0)
    this_nNcodigos                  = 0     && ncodigos numeric(10,0)
    this_nQtreservas                = 0     && qtreservas numeric(9,3)
    this_cCidchaves                 = ""    && cidchaves char(20)
    this_nNlotes                    = 0     && nlotes numeric(10,0)
    this_dDtalts                    = {}    && dtalts datetime
    this_cEmpdopnums                = ""    && empdopnums char(29)
    this_nBaseicms                  = 0     && baseicms numeric(11,2)
    this_lChksubn                   = .F.   && chksubn bit
    this_nUnit2s                    = 0     && unit2s numeric(15,6)
    this_cUsulibs                   = ""    && usulibs char(10)
    this_nValrats                   = 0     && valrats numeric(14,6)
    this_nCodlprecs                 = 0     && codlprecs numeric(6,0)
    this_cCunips                    = ""    && cunips char(3)
    this_cMotdscs                   = ""    && motdscs char(10)
    this_cTipos                     = ""    && tipos char(1)
    this_nUnitinfs                  = 0     && unitinfs numeric(14,6)
    this_cCpro2s                    = ""    && cpro2s char(14)
    this_cAbrevis                   = ""    && abrevis char(3)
    this_nBcicmss                   = 0     && bcicmss numeric(15,2)
    this_nBcipis                    = 0     && bcipis numeric(15,2)
    this_nIcms                      = 0     && icms numeric(15,2)
    this_nIcmss                     = 0     && icmss numeric(15,2)
    this_nPdescs                    = 0     && pdescs numeric(5,2)
    this_nNchvtbds                  = 0     && nchvtbds numeric(6,0)
    this_nIdpro                     = 0     && idpro numeric(10,0)
    this_nUnitorigs                 = 0     && unitorigs numeric(14,6)
    this_cOrigmercs                 = ""    && origmercs char(1)
    this_nBaseicm2s                 = 0     && baseicm2s numeric(11,2)
    this_nBaseicm3s                 = 0     && baseicm3s numeric(11,2)
    this_nBaseipi2s                 = 0     && baseipi2s numeric(11,2)
    this_nBaseipi3s                 = 0     && baseipi3s numeric(11,2)
    this_cCfops                     = ""    && cfops char(10)
    this_nRatdacs                   = 0     && ratdacs numeric(11,2)
    this_nRatfrts                   = 0     && ratfrts numeric(11,2)
    this_nRaticmds                  = 0     && raticmds numeric(11,2)
    this_nRaticms                   = 0     && raticms numeric(11,2)
    this_nRatsegs                   = 0     && ratsegs numeric(11,2)
    this_cSittricms                 = ""    && sittricms char(3)
    this_nAliqiis                   = 0     && aliqiis numeric(4,2)
    this_nCitem2                    = 0     && citem2 numeric(10,0)
    this_nTaxaiis                   = 0     && taxaiis numeric(11,2)
    this_nVcofins                   = 0     && vcofins numeric(11,2)
    this_nVpis                      = 0     && vpis numeric(11,2)
    this_nAliqorigs                 = 0     && aliqorigs numeric(4,2)
    this_lLcancelas                 = .F.   && lcancelas bit
    this_nCompris                   = 0     && compris numeric(6,2)
    this_cCodfabs                   = ""    && codfabs char(60)
    this_nNadis                     = 0     && nadis numeric(3,0)
    this_nNiadis                    = 0     && niadis numeric(3,0)
    this_nAliqcofs                  = 0     && aliqcofs numeric(4,2)
    this_nAliqpis                   = 0     && aliqpis numeric(4,2)
    this_nCssl                      = 0     && cssl numeric(11,2)
    this_nInss                      = 0     && inss numeric(11,2)
    this_nIrrf                      = 0     && irrf numeric(11,2)
    this_nIss                       = 0     && iss numeric(11,2)
    this_nValbases                  = 0     && valbases numeric(11,2)
    this_cLocalos                   = ""    && localos char(10)
    this_cPedidoweb                 = ""    && pedidoweb char(50)
    this_cDopesorig                 = ""    && dopesorig char(20)
    this_cOb2s                      = ""    && ob2s char(100)
    this_nPfcpst                    = 0     && pfcpst numeric(5,2)
    this_nVfcpst                    = 0     && vfcpst numeric(11,2)
    this_cChaveexterna              = ""    && chaveexterna char(33)
    this_nCkpresente                = 0     && ckpresente numeric(1,0)
    this_cNumeronota                = ""    && numeronota char(10)
    this_nCkservico                 = 0     && ckservico numeric(1,0)
    this_cUltmovprod                = ""    && ultmovprod char(29)
    this_cUltctaprod                = ""    && ultctaprod char(10)
    this_nUltvlrprod                = 0     && ultvlrprod numeric(12,5)

    *-- Estado da tela (propriedades customizadas do form legado) ----------
    this_cOpEscolha                 = ""    && Op_Escolha: INSERIR/ALTERAR/CONSULTAR
    this_nSessaoPai                 = 0     && pnDatSes: DataSession do form pai
    this_nItemAtual                 = 0     && CItem: contador de itens da grade
    this_cAntCpro                   = ""    && AntCPro: produto anterior (14)
    this_nAntQtd                    = 0     && AntQtd: quantidade anterior
    this_nAntQtdBx                  = 0     && AntQtdBX: quantidade de baixa anterior
    this_nAntValu                   = 0     && AntValu: valor unitario anterior
    this_cAntOpers                  = ""    && AntOpers: operacao anterior
    this_nOldPreco                  = 0     && OldPreco: preco antes da edicao
    this_nOldPeso                   = 0     && nOldPeso: peso antes da edicao
    this_nOldCodBarras              = 0     && OldCodBarras: barra antes da edicao
    this_cOldCodCors                = ""    && cOldCodCors: cor anterior
    this_cOldCodTams                = ""    && cOldCodTams: tamanho anterior
    this_nBarra                     = 0     && Barra: codigo de barras lido
    this_nQtdDesmemb                = 0     && QtDesmemb: quantidade desmembrada
    this_nTpCsg                     = 0     && TpCsg: tipo de consignacao
    this_nTpOpers                   = 0     && nTpOpers: tipo da operacao (3 = saida de producao)
    this_nPesoEmb                   = 0     && PesoEmb: peso da embalagem
    this_nRateioItem                = 0     && pnRateioItem: rateio do item
    this_cBuscaProduto              = ""    && BuscaProduto: produto vindo da procura
    this_cMultiDefault              = ""    && Multidefault: tipo padrao da geracao multipla
    this_cFoco                      = ""    && Foco: controle que recebe o foco apos validar
    this_nGradeRecNo                = 0     && nGradeRecNo: registro destacado na grade
    this_cDynBackColor              = ""    && cDynBackColor: expressao de cor de fundo da grade
    this_cUsuLibs                   = ""    && usulibs: usuario que liberou alteracao de preco
    this_lValidOk                   = .F.   && ValidOk: tela confirmada
    this_lDesmembrou                = .F.   && Desmembrou: produto desmembrado
    this_lGeraMultipla              = .F.   && Geramultipla: geracao multipla de itens
    this_lAutPreco                  = .F.   && lAutPreco: usuario autorizado a alterar preco
    this_lNovaLinha                 = .F.   && lNovaLinha: inserir linha apos validar
    this_lEditaCor                  = .F.   && lEditaCor: cor editavel na grade resumida
    this_lEditaTam                  = .F.   && lEditaTam: tamanho editavel na grade resumida
    this_lProdutoPai                = .F.   && ProdutoPai: linha corrente eh produto pai
    this_lCongela                   = .F.   && Congela: congela recalculo
    this_lProcuraCB                 = .F.   && lProcuraCB: busca por codigo de barras ativa
    this_lWhenGetObs                = .F.   && lWhenGetObs: observacao recebeu foco
    this_lInibirPeso                = .F.   && InibirPeso: bloqueia coluna peso
    this_lInibirFator               = .F.   && InibirFator: bloqueia coluna fator
    this_lAbriuItem2                = .F.   && Abriuitem2: sub-item 2 aberto
    this_lAbriuItem3                = .F.   && Abriuitem3: sub-item 3 aberto
    this_lPreencheu1                = .F.   && Preencheu1: primeira linha preenchida
    this_lGarantia                  = .F.   && pGarantia: produto com garantia
    this_lVlrGarantiaZerada         = .F.   && pVlrGarantiaZerada: valor de garantia zerado
    this_lCotacaoAberta             = .F.   && Cotacao: cambio de produtos aplicado

    *-- Titulos configuraveis das colunas (fRetLabels) ----------------------
    this_cTitCor                    = ""    && CfgTitCor
    this_cTitTam                    = ""    && CfgTitTam
    this_cTitQtde                   = ""    && CfgTitQtde
    this_cTitPeso                   = ""    && CfgTitPeso
    this_cTitCompr                  = ""    && CfgTitCompr
    this_cTitFator                  = ""    && CfgTitFator
    this_cTitTPeso                  = ""    && CfgTitTPeso
    this_cTitPed                    = ""    && CfgTitPed
    this_cTitLocal                  = ""    && CfgTitLocal
    this_cTitOrigem                 = ""    && CfgTitOrigem
    this_cTitDestino                = ""    && CfgTitDestino
    this_cTitLocalO                 = ""    && CfgTitLocalO

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMvItn"
            THIS.this_cCampoChave = "cidchaves"
            THIS.this_cOpEscolha  = "CONSULTAR"
            THIS.this_nSessaoPai  = SET("Datasession")
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigopproBO.Init")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterMetadados - Mapa das 115 colunas de SigMvItn (ordem do schema)
    * Formato de cada item: coluna,tipo,tamanho_ou_decimais separados por ;
    *   C = char (tamanho)   M = text    N = numeric (decimais)
    *   L = bit              T = datetime
    * A propriedade do BO eh this_<prefixo><Coluna>: c (C/M), n, l, d (T)
    *====================================================================
    PROTECTED PROCEDURE ObterMetadados()
        LOCAL loc_cMeta
        loc_cMeta = ""
        loc_cMeta = loc_cMeta + "aqtds,N,3;citens,N,0;codbarras,N,0;cpros,C,14;cunis,C,3;"
        loc_cMeta = loc_cMeta + "datatrans,T,0;descvals,N,2;dopes,C,20;dpros,C,40;emps,C,3;"
        loc_cMeta = loc_cMeta + "etiesps,L,0;fators,N,3;fatvals,N,6;fvals,L,0;iconfs,L,0;"
        loc_cMeta = loc_cMeta + "locals,C,10;moedas,C,3;moefats,C,3;moevals,N,6;notas,C,6;"
        loc_cMeta = loc_cMeta + "nrcons,C,10;ntrans,N,0;numes,N,0;numolds,N,0;obs,M,0;"
        loc_cMeta = loc_cMeta + "opers,C,1;pesos,N,3;qtbaixas,N,3;qtbxprods,N,3;qtds,N,3;"
        loc_cMeta = loc_cMeta + "qtprods,N,3;totas,N,2;tpesos,N,2;unitembs,N,4;units,N,6;"
        loc_cMeta = loc_cMeta + "univals,N,6;vcoms,N,2;aliqs,N,2;sitribs,C,2;tpipis,C,1;"
        loc_cMeta = loc_cMeta + "valipis,N,2;aliqicms,N,2;valdescs,N,2;empos,C,3;moevs,C,3;"
        loc_cMeta = loc_cMeta + "utilizas,N,0;ncodigos,N,0;qtreservas,N,3;cidchaves,C,20;nlotes,N,0;"
        loc_cMeta = loc_cMeta + "dtalts,T,0;empdopnums,C,29;baseicms,N,2;chksubn,L,0;unit2s,N,6;"
        loc_cMeta = loc_cMeta + "usulibs,C,10;valrats,N,6;codlprecs,N,0;cunips,C,3;motdscs,C,10;"
        loc_cMeta = loc_cMeta + "tipos,C,1;unitinfs,N,6;cpro2s,C,14;abrevis,C,3;bcicmss,N,2;"
        loc_cMeta = loc_cMeta + "bcipis,N,2;icms,N,2;icmss,N,2;pdescs,N,2;nchvtbds,N,0;"
        loc_cMeta = loc_cMeta + "idpro,N,0;unitorigs,N,6;origmercs,C,1;baseicm2s,N,2;baseicm3s,N,2;"
        loc_cMeta = loc_cMeta + "baseipi2s,N,2;baseipi3s,N,2;cfops,C,10;ratdacs,N,2;ratfrts,N,2;"
        loc_cMeta = loc_cMeta + "raticmds,N,2;raticms,N,2;ratsegs,N,2;sittricms,C,3;aliqiis,N,2;"
        loc_cMeta = loc_cMeta + "citem2,N,0;taxaiis,N,2;vcofins,N,2;vpis,N,2;aliqorigs,N,2;"
        loc_cMeta = loc_cMeta + "lcancelas,L,0;compris,N,2;codfabs,C,60;nadis,N,0;niadis,N,0;"
        loc_cMeta = loc_cMeta + "aliqcofs,N,2;aliqpis,N,2;cssl,N,2;inss,N,2;irrf,N,2;"
        loc_cMeta = loc_cMeta + "iss,N,2;valbases,N,2;localos,C,10;pedidoweb,C,50;dopesorig,C,20;"
        loc_cMeta = loc_cMeta + "ob2s,C,100;pfcpst,N,2;vfcpst,N,2;chaveexterna,C,33;ckpresente,N,0;"
        loc_cMeta = loc_cMeta + "numeronota,C,10;ckservico,N,0;ultmovprod,C,29;ultctaprod,C,10;ultvlrprod,N,5"
        RETURN loc_cMeta
    ENDPROC

    *====================================================================
    * ObterNomePropriedade - Nome da property do BO para uma coluna
    *====================================================================
    PROTECTED PROCEDURE ObterNomePropriedade(par_cColuna, par_cTipo)
        LOCAL loc_cPrefixo
        DO CASE
            CASE INLIST(par_cTipo, "C", "M")
                loc_cPrefixo = "c"
            CASE par_cTipo == "N"
                loc_cPrefixo = "n"
            CASE par_cTipo == "L"
                loc_cPrefixo = "l"
            OTHERWISE
                loc_cPrefixo = "d"
        ENDCASE

        RETURN "this_" + loc_cPrefixo + UPPER(LEFT(par_cColuna, 1)) + SUBSTR(par_cColuna, 2)
    ENDPROC

    *====================================================================
    * LerCampoCursor - Le uma coluna do cursor ja normalizada pelo tipo
    * Coluna ausente no cursor (SELECT parcial) ou NULL devolve o vazio do tipo
    *====================================================================
    PROTECTED PROCEDURE LerCampoCursor(par_cAlias, par_cColuna, par_cTipo)
        LOCAL loc_uValor, loc_uRetorno

        DO CASE
            CASE INLIST(par_cTipo, "C", "M")
                loc_uRetorno = ""
            CASE par_cTipo == "N"
                loc_uRetorno = 0
            CASE par_cTipo == "L"
                loc_uRetorno = .F.
            OTHERWISE
                loc_uRetorno = {}
        ENDCASE

        IF TYPE(par_cAlias + "." + par_cColuna) != "U"
            loc_uValor = EVALUATE(par_cAlias + "." + par_cColuna)

            IF !ISNULL(loc_uValor)
                DO CASE
                    CASE INLIST(par_cTipo, "C", "M")
                        IF VARTYPE(loc_uValor) = "C"
                            loc_uRetorno = loc_uValor
                        ENDIF
                    CASE par_cTipo == "N"
                        DO CASE
                            CASE VARTYPE(loc_uValor) = "N"
                                loc_uRetorno = loc_uValor
                            CASE VARTYPE(loc_uValor) = "Y"
                                loc_uRetorno = MTON(loc_uValor)
                            CASE VARTYPE(loc_uValor) = "C"
                                loc_uRetorno = VAL(loc_uValor)
                            CASE VARTYPE(loc_uValor) = "L"
                                loc_uRetorno = IIF(loc_uValor, 1, 0)
                        ENDCASE
                    CASE par_cTipo == "L"
                        loc_uRetorno = ConverterParaLogico(loc_uValor)
                    OTHERWISE
                        DO CASE
                            CASE VARTYPE(loc_uValor) = "T"
                                loc_uRetorno = loc_uValor
                            CASE VARTYPE(loc_uValor) = "D" AND !EMPTY(loc_uValor)
                                loc_uRetorno = DTOT(loc_uValor)
                        ENDCASE
                ENDCASE
            ENDIF
        ENDIF

        RETURN loc_uRetorno
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Preenche TODAS as properties a partir do registro
    * corrente do cursor (SELECT * FROM SigMvItn ou coluna a coluna)
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso, loc_oBO, loc_cMeta, loc_nTotal, loc_nI
        LOCAL loc_cItem, loc_cColuna, loc_cTipo, loc_cProp, loc_uValor, loc_oErro

        loc_lSucesso = .F.
        loc_oBO      = THIS

        TRY
            IF VARTYPE(par_cAliasCursor) = "C" AND USED(par_cAliasCursor)
                loc_cMeta  = THIS.ObterMetadados()
                loc_nTotal = GETWORDCOUNT(loc_cMeta, ";")

                FOR loc_nI = 1 TO loc_nTotal
                    loc_cItem   = GETWORDNUM(loc_cMeta, loc_nI, ";")
                    loc_cColuna = GETWORDNUM(loc_cItem, 1, ",")
                    loc_cTipo   = GETWORDNUM(loc_cItem, 2, ",")
                    loc_cProp   = THIS.ObterNomePropriedade(loc_cColuna, loc_cTipo)
                    loc_uValor  = THIS.LerCampoCursor(par_cAliasCursor, loc_cColuna, loc_cTipo)
                    STORE loc_uValor TO ("loc_oBO." + loc_cProp)
                ENDFOR

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigopproBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * MontarSQL - Monta as listas de colunas/valores de SigMvItn
    *   par_lInsercao = .T. : par_cLista1 = colunas, par_cLista2 = valores
    *   par_lInsercao = .F. : par_cLista1 = "col = valor, ..." (sem a PK)
    * TODA coluna NOT NULL entra (o legado grava o registro inteiro).
    *====================================================================
    PROTECTED PROCEDURE MontarSQL(par_lInsercao, par_cLista1, par_cLista2)
        LOCAL loc_oBO, loc_cMeta, loc_nTotal, loc_nI, loc_cItem, loc_cColuna
        LOCAL loc_cTipo, loc_nTam, loc_cProp, loc_uValor, loc_cLiteral

        loc_oBO      = THIS
        loc_cMeta    = THIS.ObterMetadados()
        loc_nTotal   = GETWORDCOUNT(loc_cMeta, ";")
        par_cLista1  = ""
        par_cLista2  = ""

        FOR loc_nI = 1 TO loc_nTotal
            loc_cItem   = GETWORDNUM(loc_cMeta, loc_nI, ";")
            loc_cColuna = GETWORDNUM(loc_cItem, 1, ",")
            loc_cTipo   = GETWORDNUM(loc_cItem, 2, ",")
            loc_nTam    = VAL(GETWORDNUM(loc_cItem, 3, ","))
            loc_cProp   = THIS.ObterNomePropriedade(loc_cColuna, loc_cTipo)
            loc_uValor  = EVALUATE("loc_oBO." + loc_cProp)

            DO CASE
                CASE loc_cTipo == "C"
                    IF VARTYPE(loc_uValor) != "C"
                        loc_uValor = ""
                    ENDIF
                    loc_cLiteral = EscaparSQL(LEFT(loc_uValor, loc_nTam))
                CASE loc_cTipo == "M"
                    IF VARTYPE(loc_uValor) != "C"
                        loc_uValor = ""
                    ENDIF
                    loc_cLiteral = EscaparSQL(loc_uValor)
                CASE loc_cTipo == "N"
                    IF VARTYPE(loc_uValor) != "N"
                        loc_uValor = 0
                    ENDIF
                    loc_cLiteral = FormatarNumeroSQL(loc_uValor, loc_nTam)
                CASE loc_cTipo == "L"
                    loc_cLiteral = IIF(ConverterParaLogico(loc_uValor), "1", "0")
                OTHERWISE
                    loc_cLiteral = FormatarDataSQL(loc_uValor)
            ENDCASE

            IF par_lInsercao
                par_cLista1 = par_cLista1 + IIF(EMPTY(par_cLista1), "", ", ") + loc_cColuna
                par_cLista2 = par_cLista2 + IIF(EMPTY(par_cLista2), "", ", ") + loc_cLiteral
            ELSE
                IF !(loc_cColuna == "cidchaves")
                    par_cLista1 = par_cLista1 + IIF(EMPTY(par_cLista1), "", ", ") + ;
                        loc_cColuna + " = " + loc_cLiteral
                ENDIF
            ENDIF
        ENDFOR

        RETURN .T.
    ENDPROC

    *====================================================================
    * MontarChaveEmpDopNums - Chave posicional de 29 posicoes
    * Emps char(3) + Dopes char(20) + Str(Numes,6): o padding FAZ PARTE da
    * chave, por isso PADR explicito (nunca ALLTRIM nas partes).
    *====================================================================
    PROTECTED PROCEDURE MontarChaveEmpDopNums()
        RETURN PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cDopes, 20) + STR(THIS.this_nNumes, 6)
    ENDPROC

    *====================================================================
    * PrepararChaves - Garante cidchaves, emps e empdopnums antes de gravar
    *====================================================================
    PROTECTED PROCEDURE PrepararChaves()
        IF EMPTY(THIS.this_cEmps) AND TYPE("go_4c_Sistema.cCodEmpresa") = "C"
            THIS.this_cEmps = go_4c_Sistema.cCodEmpresa
        ENDIF

        IF EMPTY(THIS.this_cEmpdopnums) AND !EMPTY(THIS.this_cDopes)
            THIS.this_cEmpdopnums = THIS.MontarChaveEmpDopNums()
        ENDIF

        IF THIS.this_lNovoRegistro AND EMPTY(THIS.this_cCidchaves)
            THIS.this_cCidchaves = PADR(fUniqueIds(), 20)
        ENDIF

        RETURN .T.
    ENDPROC

    *====================================================================
    * ValidarDados - Item da movimentacao exige produto e operacao
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido
        loc_lValido = .T.
        THIS.this_cMensagemErro = ""

        DO CASE
            CASE EMPTY(THIS.this_cCpros)
                THIS.this_cMensagemErro = "C" + CHR(243) + "digo do produto " + CHR(233) + " obrigat" + CHR(243) + "rio"
                loc_lValido = .F.
            CASE EMPTY(THIS.this_cDopes)
                THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o da movimenta" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o informada"
                loc_lValido = .F.
            CASE THIS.this_nQtds < 0
                THIS.this_cMensagemErro = "Quantidade do produto n" + CHR(227) + "o pode ser negativa"
                loc_lValido = .F.
            CASE THIS.this_nUnits < 0
                THIS.this_cMensagemErro = "Pre" + CHR(231) + "o inv" + CHR(225) + "lido"
                loc_lValido = .F.
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *====================================================================
    * Inserir - INSERT de SigMvItn com as 115 colunas
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_cColunas, loc_cValores, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        loc_cColunas = ""
        loc_cValores = ""

        TRY
            THIS.PrepararChaves()
            THIS.MontarSQL(.T., @loc_cColunas, @loc_cValores)

            loc_cSQL = "INSERT INTO SigMvItn (" + loc_cColunas + ") " + ;
                       "VALUES (" + loc_cValores + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MostrarErro("Erro ao inserir item:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MostrarErro("Erro ao inserir:" + CHR(13) + loc_oErro.Message, "sigopproBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE de SigMvItn pela PK cidchaves
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_cSet, loc_cNaoUsado, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso  = .F.
        loc_cSet      = ""
        loc_cNaoUsado = ""

        TRY
            IF EMPTY(THIS.this_cCidchaves)
                THIS.this_cMensagemErro = "Item sem chave prim" + CHR(225) + "ria (cidchaves) para atualizar"
                MostrarErro(THIS.this_cMensagemErro, "sigopproBO.Atualizar")
            ELSE
                THIS.PrepararChaves()
                THIS.MontarSQL(.F., @loc_cSet, @loc_cNaoUsado)

                loc_cSQL = "UPDATE SigMvItn SET " + loc_cSet + ;
                           " WHERE cidchaves = " + EscaparSQL(THIS.this_cCidchaves)

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("UPDATE")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = CapturarErroSQL()
                    MostrarErro("Erro ao atualizar item:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MostrarErro("Erro ao atualizar:" + CHR(13) + loc_oErro.Message, "sigopproBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - DELETE de SigMvItn pela PK cidchaves
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidchaves)
                THIS.this_cMensagemErro = "Item sem chave prim" + CHR(225) + "ria (cidchaves) para excluir"
                MostrarErro(THIS.this_cMensagemErro, "sigopproBO.ExecutarExclusao")
            ELSE
                loc_cSQL = "DELETE FROM SigMvItn WHERE cidchaves = " + EscaparSQL(THIS.this_cCidchaves)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("DELETE")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = CapturarErroSQL()
                    MostrarErro("Erro ao excluir item:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MostrarErro("Erro ao excluir:" + CHR(13) + loc_oErro.Message, "sigopproBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - PK de SigMvItn (usada na auditoria)
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidchaves)
    ENDPROC

ENDDEFINE
