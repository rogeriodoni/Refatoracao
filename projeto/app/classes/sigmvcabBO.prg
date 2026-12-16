*====================================================================
* sigmvcabBO.prg
*
* Business Object da Movimentacao (SigMvCab)
* Tabela: SigMvCab - PK: cidchaves
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS sigmvcabBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento 1:1 das colunas de SigMvCab)
    *-- Consulta externa (SIGOPIND): legado troca a lista por "Where EmpDopNums = ?lcEDNss"
    this_cFiltroChaveExterna      = ""
    this_nNpedclis                = 0     && npedclis numeric(15,0)
    this_nAcres                   = 0     && acres numeric(8,4)
    this_cAntecs                  = ""    && antecs char(6)
    this_lChksubn                 = .F.   && chksubn bit
    this_nCodpeds                 = 0     && codpeds numeric(8,0)
    this_cContads                 = ""    && contads char(10)
    this_cContaos                 = ""    && contaos char(10)
    this_dDatars                  = {}    && datars datetime
    this_dDatas                   = {}    && datas datetime
    this_dDatatrans               = {}    && datatrans datetime
    this_nDesc2s                  = 0     && desc2s numeric(5,2)
    this_nDescs                   = 0     && descs numeric(8,4)
    this_nDevols                  = 0     && devols numeric(8,0)
    this_cDopes                   = ""    && dopes char(20)
    this_cEmpds                   = ""    && empds char(3)
    this_cEmps                    = ""    && emps char(3)
    this_cGrresps                 = ""    && grresps char(10)
    this_cGrupods                 = ""    && grupods char(10)
    this_cGrupoos                 = ""    && grupoos char(10)
    this_cGrupos                  = ""    && grupos char(10)
    this_cGrvends                 = ""    && grvends char(10)
    this_cIclis                   = ""    && iclis char(10)
    this_cIfors                   = ""    && ifors char(10)
    this_cLocals                  = ""    && locals char(10)
    this_nLotechqs                = 0     && lotechqs numeric(8,0)
    this_cLprecos                 = ""    && lprecos char(30)
    this_cMascnum                 = ""    && mascnum char(10)
    this_cNcarnecs                = ""    && ncarnecs char(11)
    this_cNemps                   = ""    && nemps char(40)
    this_nNops                    = 0     && nops numeric(10,0)
    this_cNotas                   = ""    && notas char(6)
    this_cNrcons                  = ""    && nrcons char(10)
    this_nNtrans                  = 0     && ntrans numeric(6,0)
    this_nNumes                   = 0     && numes numeric(6,0)
    this_nNumolds                 = 0     && numolds numeric(6,0)
    this_cObses                   = ""    && obses text
    this_cOpers                   = ""    && opers char(1)
    this_dPrazoents               = {}    && prazoents datetime
    this_cResps                   = ""    && resps char(10)
    this_cTabds                   = ""    && tabds char(10)
    this_cTpfats                  = ""    && tpfats char(3)
    this_lTransps                 = .F.   && transps bit
    this_cUsuals                  = ""    && usuals char(10)
    this_cUsuars                  = ""    && usuars char(10)
    this_cUsulibs                 = ""    && usulibs char(10)
    this_nValacres                = 0     && valacres numeric(11,2)
    this_nValdes2s                = 0     && valdes2s numeric(11,2)
    this_nValdescs                = 0     && valdescs numeric(11,2)
    this_nValdevs                 = 0     && valdevs numeric(11,2)
    this_nValencs                 = 0     && valencs numeric(11,2)
    this_nValinis                 = 0     && valinis numeric(11,2)
    this_nValos                   = 0     && valos numeric(11,2)
    this_nValservs                = 0     && valservs numeric(11,2)
    this_nValvars                 = 0     && valvars numeric(11,2)
    this_nVars                    = 0     && vars numeric(9,4)
    this_cVends                   = ""    && vends char(10)
    this_cCotusus                 = ""    && cotusus char(10)
    this_dDtemis                  = {}    && dtemis datetime
    this_cEspes                   = ""    && espes char(10)
    this_nPbrus                   = 0     && pbrus numeric(7,2)
    this_nPliqs                   = 0     && pliqs numeric(7,2)
    this_nQtdes                   = 0     && qtdes numeric(6,0)
    this_lLcancelas               = .F.   && lcancelas bit
    this_lCofs                    = .F.   && cofs bit
    this_lLivros                  = .F.   && livros bit
    this_dDttransms               = {}    && dttransms datetime
    this_lChkbxparcs              = .F.   && chkbxparcs bit
    this_cEcfs                    = ""    && ecfs char(7)
    this_nCodobs                  = 0     && codobs numeric(3,0)
    this_cDgopes                  = ""    && dgopes char(20)
    this_dDtfechas                = {}    && dtfechas datetime
    this_nTrfisicos               = 0     && trfisicos numeric(2,0)
    this_nUtilizados              = 0     && utilizados numeric(1,0)
    this_nValndevs                = 0     && valndevs numeric(11,2)
    this_nValobxs                 = 0     && valobxs numeric(11,2)
    this_cNoforms                 = ""    && noforms char(10)
    this_cAuditors                = ""    && auditors char(10)
    this_dDtaudits                = {}    && dtaudits datetime
    this_cCidchaves               = ""    && cidchaves char(20) - PK
    this_dDtalts                  = {}    && dtalts datetime
    this_cEmpdopnums              = ""    && empdopnums char(29)
    this_dDtbaixas                = {}    && dtbaixas datetime
    this_dDtrecs                  = {}    && dtrecs datetime
    this_cEmpgopnums              = ""    && empgopnums char(29)
    this_cContaes                 = ""    && contaes char(10)
    this_dDtagends                = {}    && dtagends datetime
    this_nLocalents               = 0     && localents numeric(10,0)
    this_cLocalizas               = ""    && localizas char(6)
    this_lChkpagos                = .F.   && chkpagos bit
    this_lChkpgs                  = .F.   && chkpgs bit
    this_cCodtrans                = ""    && codtrans char(10)
    this_dDtbxestqs               = {}    && dtbxestqs datetime
    this_cEmpdnbxs                = ""    && empdnbxs char(29)
    this_cEmpdncrds               = ""    && empdncrds char(29)
    this_cObsagends               = ""    && obsagends char(15)
    this_cOperadors               = ""    && operadors char(10)
    this_nVcompensas              = 0     && vcompensas numeric(5,2)
    this_dDtrtrans                = {}    && dtrtrans datetime
    this_cMotdscs                 = ""    && motdscs char(10)
    this_nNdeclaras               = 0     && ndeclaras numeric(10,0)
    this_nNumbalds                = 0     && numbalds numeric(6,0)
    this_nNumbals                 = 0     && numbals numeric(6,0)
    this_nPriors                  = 0     && priors numeric(2,0)
    this_lProcbals                = .F.   && procbals bit
    this_lProcdbal                = .F.   && procdbal bit
    this_nProtats                 = 0     && protats numeric(6,0)
    this_cUsupagos                = ""    && usupagos char(10)
    this_cUltgrvs                 = ""    && ultgrvs char(40)
    this_cMoeits                  = ""    && moeits char(3)
    this_dDtagendfs               = {}    && dtagendfs datetime
    this_nRnops                   = 0     && rnops numeric(10,0)
    this_nImpress                 = 0     && impress numeric(1,0)
    this_dPrzclis                 = {}    && przclis datetime
    this_cPstatus                 = ""    && pstatus char(1)
    this_nValvarps                = 0     && valvarps numeric(11,2)
    this_cCifccfs                 = ""    && cifccfs char(6)
    this_nCupfis                  = 0     && cupfis numeric(1,0)
    this_nIdconta                 = 0     && idconta numeric(10,0)
    this_cNcupoms                 = ""    && ncupoms char(6)
    this_cStatus                  = ""    && status char(3)
    this_nValtrans                = 0     && valtrans numeric(8,2)
    this_nImpcpfs                 = 0     && impcpfs numeric(1,0)
    this_cCcfgnfs                 = ""    && ccfgnfs char(6)
    this_cFpubls                  = ""    && fpubls char(3)
    this_cJobs                    = ""    && jobs char(10)
    this_nPtax1s                  = 0     && ptax1s numeric(4,2)
    this_nPtax2s                  = 0     && ptax2s numeric(4,2)
    this_nPtax3s                  = 0     && ptax3s numeric(4,2)
    this_cObscabmovs              = ""    && obscabmovs char(40)
    this_cCodobs2                 = ""    && codobs2 char(60)
    this_cPedidoweb               = ""    && pedidoweb char(50)
    this_cCdrastreio              = ""    && cdrastreio char(20)
    this_nNatend                  = 0     && natend numeric(6,0)
    this_cGrupoccs                = ""    && grupoccs char(10)
    this_cContaccs                = ""    && contaccs char(10)
    this_cIdentrega               = ""    && identrega char(50)
    this_nNlivdg                  = 0     && nlivdg numeric(15,0)
    this_cChavenota               = ""    && chavenota char(44)
    this_cIdtransp                = ""    && idtransp char(15)
    this_nPresente                = 0     && presente numeric(1,0)
    this_cMsgpresnte              = ""    && msgpresnte char(150)
    this_nValserfix               = 0     && valserfix numeric(12,2)
    this_nPerserfix               = 0     && perserfix numeric(5,2)
    this_nValosfix                = 0     && valosfix numeric(12,2)
    this_nChkencerra              = 0     && chkencerra numeric(1,0)
    this_nPerdesc                 = 0     && perdesc numeric(4,2)
    this_cCompet                  = ""    && compet char(10)
    this_nPeracresc               = 0     && peracresc numeric(4,2)
    this_cChaveexterna            = ""    && chaveexterna char(33)
    this_nCkpresente              = 0     && ckpresente numeric(1,0)
    this_cEmpfats                 = ""    && empfats char(3)
    this_cTpmovs                  = ""    && tpmovs char(2)
    this_cNumeronota              = ""    && numeronota char(10)
    this_dDtocasiao               = {}    && dtocasiao datetime
    this_dDtcomppara              = {}    && dtcomppara datetime
    this_cObsocas                 = ""    && obsocas text
    this_cOcasiao                 = ""    && ocasiao char(40)
    this_nCkoperpend              = 0     && ckoperpend numeric(1,0)
    this_cEmpret                  = ""    && empret char(3)
    this_cComppara                = ""    && comppara char(40)
    this_nVlrdesnf                = 0     && vlrdesnf numeric(12,2)
    this_nValuticsh               = 0     && valuticsh numeric(12,2)
    this_nCodretint               = 0     && codretint numeric(3,0)
    this_cEmpsdev                 = ""    && empsdev char(3)

    *-- Acumuladores usados para montar INSERT/UPDATE em blocos curtos
    this_cListaCampos  = ""
    this_cListaValores = ""
    this_cListaSet     = ""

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
            MsgErro(loc_oErro.Message, "sigmvcabBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Auxiliares de montagem de SQL (valores sempre com aspas via helpers)
    *====================================================================
    PROTECTED PROCEDURE AdicionarPar(par_cCampo, par_cValor)
        IF !EMPTY(THIS.this_cListaCampos)
            THIS.this_cListaCampos  = THIS.this_cListaCampos + ", "
            THIS.this_cListaValores = THIS.this_cListaValores + ", "
            THIS.this_cListaSet     = THIS.this_cListaSet + ", "
        ENDIF
        THIS.this_cListaCampos  = THIS.this_cListaCampos + par_cCampo
        THIS.this_cListaValores = THIS.this_cListaValores + par_cValor
        THIS.this_cListaSet     = THIS.this_cListaSet + par_cCampo + " = " + par_cValor
    ENDPROC

    *-- Texto: o LEFT usa a largura da COLUNA no schema (nunca pixels)
    PROTECTED PROCEDURE ValTxt(par_cValor, par_nLargura)
        LOCAL loc_cTexto
        loc_cTexto = IIF(VARTYPE(par_cValor) = "C", par_cValor, "")
        RETURN EscaparSQL(LEFT(loc_cTexto, par_nLargura))
    ENDPROC

    PROTECTED PROCEDURE ValMemo(par_cValor)
        RETURN EscaparSQL(IIF(VARTYPE(par_cValor) = "C", par_cValor, ""))
    ENDPROC

    PROTECTED PROCEDURE ValNum(par_nValor, par_nDecimais)
        RETURN FormatarNumeroSQL(par_nValor, par_nDecimais)
    ENDPROC

    PROTECTED PROCEDURE ValLog(par_lValor)
        RETURN IIF(ConverterParaLogico(par_lValor), "1", "0")
    ENDPROC

    PROTECTED PROCEDURE ValDat(par_dValor)
        RETURN FormatarDataSQL(par_dValor)
    ENDPROC

    PROTECTED PROCEDURE PrepararPares()
        THIS.this_cListaCampos  = ""
        THIS.this_cListaValores = ""
        THIS.this_cListaSet     = ""
        THIS.MontarPares1()
        THIS.MontarPares2()
        THIS.MontarPares3()
        THIS.MontarPares4()
    ENDPROC

    PROTECTED PROCEDURE MontarPares1()
        THIS.AdicionarPar("npedclis", THIS.ValNum(THIS.this_nNpedclis, 0))
        THIS.AdicionarPar("acres", THIS.ValNum(THIS.this_nAcres, 4))
        THIS.AdicionarPar("antecs", THIS.ValTxt(THIS.this_cAntecs, 6))
        THIS.AdicionarPar("chksubn", THIS.ValLog(THIS.this_lChksubn))
        THIS.AdicionarPar("codpeds", THIS.ValNum(THIS.this_nCodpeds, 0))
        THIS.AdicionarPar("contads", THIS.ValTxt(THIS.this_cContads, 10))
        THIS.AdicionarPar("contaos", THIS.ValTxt(THIS.this_cContaos, 10))
        THIS.AdicionarPar("datars", THIS.ValDat(THIS.this_dDatars))
        THIS.AdicionarPar("datas", THIS.ValDat(THIS.this_dDatas))
        THIS.AdicionarPar("datatrans", THIS.ValDat(THIS.this_dDatatrans))
        THIS.AdicionarPar("desc2s", THIS.ValNum(THIS.this_nDesc2s, 2))
        THIS.AdicionarPar("descs", THIS.ValNum(THIS.this_nDescs, 4))
        THIS.AdicionarPar("devols", THIS.ValNum(THIS.this_nDevols, 0))
        THIS.AdicionarPar("dopes", THIS.ValTxt(THIS.this_cDopes, 20))
        THIS.AdicionarPar("empds", THIS.ValTxt(THIS.this_cEmpds, 3))
        THIS.AdicionarPar("emps", THIS.ValTxt(THIS.this_cEmps, 3))
        THIS.AdicionarPar("grresps", THIS.ValTxt(THIS.this_cGrresps, 10))
        THIS.AdicionarPar("grupods", THIS.ValTxt(THIS.this_cGrupods, 10))
        THIS.AdicionarPar("grupoos", THIS.ValTxt(THIS.this_cGrupoos, 10))
        THIS.AdicionarPar("grupos", THIS.ValTxt(THIS.this_cGrupos, 10))
        THIS.AdicionarPar("grvends", THIS.ValTxt(THIS.this_cGrvends, 10))
        THIS.AdicionarPar("iclis", THIS.ValTxt(THIS.this_cIclis, 10))
        THIS.AdicionarPar("ifors", THIS.ValTxt(THIS.this_cIfors, 10))
        THIS.AdicionarPar("locals", THIS.ValTxt(THIS.this_cLocals, 10))
        THIS.AdicionarPar("lotechqs", THIS.ValNum(THIS.this_nLotechqs, 0))
        THIS.AdicionarPar("lprecos", THIS.ValTxt(THIS.this_cLprecos, 30))
        THIS.AdicionarPar("mascnum", THIS.ValTxt(THIS.this_cMascnum, 10))
        THIS.AdicionarPar("ncarnecs", THIS.ValTxt(THIS.this_cNcarnecs, 11))
        THIS.AdicionarPar("nemps", THIS.ValTxt(THIS.this_cNemps, 40))
        THIS.AdicionarPar("nops", THIS.ValNum(THIS.this_nNops, 0))
        THIS.AdicionarPar("notas", THIS.ValTxt(THIS.this_cNotas, 6))
        THIS.AdicionarPar("nrcons", THIS.ValTxt(THIS.this_cNrcons, 10))
        THIS.AdicionarPar("ntrans", THIS.ValNum(THIS.this_nNtrans, 0))
        THIS.AdicionarPar("numes", THIS.ValNum(THIS.this_nNumes, 0))
        THIS.AdicionarPar("numolds", THIS.ValNum(THIS.this_nNumolds, 0))
        THIS.AdicionarPar("obses", THIS.ValMemo(THIS.this_cObses))
        THIS.AdicionarPar("opers", THIS.ValTxt(THIS.this_cOpers, 1))
        THIS.AdicionarPar("prazoents", THIS.ValDat(THIS.this_dPrazoents))
        THIS.AdicionarPar("resps", THIS.ValTxt(THIS.this_cResps, 10))
        THIS.AdicionarPar("tabds", THIS.ValTxt(THIS.this_cTabds, 10))
        THIS.AdicionarPar("tpfats", THIS.ValTxt(THIS.this_cTpfats, 3))
        THIS.AdicionarPar("transps", THIS.ValLog(THIS.this_lTransps))
        THIS.AdicionarPar("usuals", THIS.ValTxt(THIS.this_cUsuals, 10))
        THIS.AdicionarPar("usuars", THIS.ValTxt(THIS.this_cUsuars, 10))
        THIS.AdicionarPar("usulibs", THIS.ValTxt(THIS.this_cUsulibs, 10))
    ENDPROC

    PROTECTED PROCEDURE MontarPares2()
        THIS.AdicionarPar("valacres", THIS.ValNum(THIS.this_nValacres, 2))
        THIS.AdicionarPar("valdes2s", THIS.ValNum(THIS.this_nValdes2s, 2))
        THIS.AdicionarPar("valdescs", THIS.ValNum(THIS.this_nValdescs, 2))
        THIS.AdicionarPar("valdevs", THIS.ValNum(THIS.this_nValdevs, 2))
        THIS.AdicionarPar("valencs", THIS.ValNum(THIS.this_nValencs, 2))
        THIS.AdicionarPar("valinis", THIS.ValNum(THIS.this_nValinis, 2))
        THIS.AdicionarPar("valos", THIS.ValNum(THIS.this_nValos, 2))
        THIS.AdicionarPar("valservs", THIS.ValNum(THIS.this_nValservs, 2))
        THIS.AdicionarPar("valvars", THIS.ValNum(THIS.this_nValvars, 2))
        THIS.AdicionarPar("vars", THIS.ValNum(THIS.this_nVars, 4))
        THIS.AdicionarPar("vends", THIS.ValTxt(THIS.this_cVends, 10))
        THIS.AdicionarPar("cotusus", THIS.ValTxt(THIS.this_cCotusus, 10))
        THIS.AdicionarPar("dtemis", THIS.ValDat(THIS.this_dDtemis))
        THIS.AdicionarPar("espes", THIS.ValTxt(THIS.this_cEspes, 10))
        THIS.AdicionarPar("pbrus", THIS.ValNum(THIS.this_nPbrus, 2))
        THIS.AdicionarPar("pliqs", THIS.ValNum(THIS.this_nPliqs, 2))
        THIS.AdicionarPar("qtdes", THIS.ValNum(THIS.this_nQtdes, 0))
        THIS.AdicionarPar("lcancelas", THIS.ValLog(THIS.this_lLcancelas))
        THIS.AdicionarPar("cofs", THIS.ValLog(THIS.this_lCofs))
        THIS.AdicionarPar("livros", THIS.ValLog(THIS.this_lLivros))
        THIS.AdicionarPar("dttransms", THIS.ValDat(THIS.this_dDttransms))
        THIS.AdicionarPar("chkbxparcs", THIS.ValLog(THIS.this_lChkbxparcs))
        THIS.AdicionarPar("ecfs", THIS.ValTxt(THIS.this_cEcfs, 7))
        THIS.AdicionarPar("codobs", THIS.ValNum(THIS.this_nCodobs, 0))
        THIS.AdicionarPar("dgopes", THIS.ValTxt(THIS.this_cDgopes, 20))
        THIS.AdicionarPar("dtfechas", THIS.ValDat(THIS.this_dDtfechas))
        THIS.AdicionarPar("trfisicos", THIS.ValNum(THIS.this_nTrfisicos, 0))
        THIS.AdicionarPar("utilizados", THIS.ValNum(THIS.this_nUtilizados, 0))
        THIS.AdicionarPar("valndevs", THIS.ValNum(THIS.this_nValndevs, 2))
        THIS.AdicionarPar("valobxs", THIS.ValNum(THIS.this_nValobxs, 2))
        THIS.AdicionarPar("noforms", THIS.ValTxt(THIS.this_cNoforms, 10))
        THIS.AdicionarPar("auditors", THIS.ValTxt(THIS.this_cAuditors, 10))
        THIS.AdicionarPar("dtaudits", THIS.ValDat(THIS.this_dDtaudits))
        THIS.AdicionarPar("dtalts", THIS.ValDat(THIS.this_dDtalts))
        THIS.AdicionarPar("empdopnums", THIS.ValTxt(THIS.this_cEmpdopnums, 29))
        THIS.AdicionarPar("dtbaixas", THIS.ValDat(THIS.this_dDtbaixas))
        THIS.AdicionarPar("dtrecs", THIS.ValDat(THIS.this_dDtrecs))
        THIS.AdicionarPar("empgopnums", THIS.ValTxt(THIS.this_cEmpgopnums, 29))
        THIS.AdicionarPar("contaes", THIS.ValTxt(THIS.this_cContaes, 10))
        THIS.AdicionarPar("dtagends", THIS.ValDat(THIS.this_dDtagends))
        THIS.AdicionarPar("localents", THIS.ValNum(THIS.this_nLocalents, 0))
        THIS.AdicionarPar("localizas", THIS.ValTxt(THIS.this_cLocalizas, 6))
        THIS.AdicionarPar("chkpagos", THIS.ValLog(THIS.this_lChkpagos))
        THIS.AdicionarPar("chkpgs", THIS.ValLog(THIS.this_lChkpgs))
        THIS.AdicionarPar("codtrans", THIS.ValTxt(THIS.this_cCodtrans, 10))
    ENDPROC

    PROTECTED PROCEDURE MontarPares3()
        THIS.AdicionarPar("dtbxestqs", THIS.ValDat(THIS.this_dDtbxestqs))
        THIS.AdicionarPar("empdnbxs", THIS.ValTxt(THIS.this_cEmpdnbxs, 29))
        THIS.AdicionarPar("empdncrds", THIS.ValTxt(THIS.this_cEmpdncrds, 29))
        THIS.AdicionarPar("obsagends", THIS.ValTxt(THIS.this_cObsagends, 15))
        THIS.AdicionarPar("operadors", THIS.ValTxt(THIS.this_cOperadors, 10))
        THIS.AdicionarPar("vcompensas", THIS.ValNum(THIS.this_nVcompensas, 2))
        THIS.AdicionarPar("dtrtrans", THIS.ValDat(THIS.this_dDtrtrans))
        THIS.AdicionarPar("motdscs", THIS.ValTxt(THIS.this_cMotdscs, 10))
        THIS.AdicionarPar("ndeclaras", THIS.ValNum(THIS.this_nNdeclaras, 0))
        THIS.AdicionarPar("numbalds", THIS.ValNum(THIS.this_nNumbalds, 0))
        THIS.AdicionarPar("numbals", THIS.ValNum(THIS.this_nNumbals, 0))
        THIS.AdicionarPar("priors", THIS.ValNum(THIS.this_nPriors, 0))
        THIS.AdicionarPar("procbals", THIS.ValLog(THIS.this_lProcbals))
        THIS.AdicionarPar("procdbal", THIS.ValLog(THIS.this_lProcdbal))
        THIS.AdicionarPar("protats", THIS.ValNum(THIS.this_nProtats, 0))
        THIS.AdicionarPar("usupagos", THIS.ValTxt(THIS.this_cUsupagos, 10))
        THIS.AdicionarPar("ultgrvs", THIS.ValTxt(THIS.this_cUltgrvs, 40))
        THIS.AdicionarPar("moeits", THIS.ValTxt(THIS.this_cMoeits, 3))
        THIS.AdicionarPar("dtagendfs", THIS.ValDat(THIS.this_dDtagendfs))
        THIS.AdicionarPar("rnops", THIS.ValNum(THIS.this_nRnops, 0))
        THIS.AdicionarPar("impress", THIS.ValNum(THIS.this_nImpress, 0))
        THIS.AdicionarPar("przclis", THIS.ValDat(THIS.this_dPrzclis))
        THIS.AdicionarPar("pstatus", THIS.ValTxt(THIS.this_cPstatus, 1))
        THIS.AdicionarPar("valvarps", THIS.ValNum(THIS.this_nValvarps, 2))
        THIS.AdicionarPar("cifccfs", THIS.ValTxt(THIS.this_cCifccfs, 6))
        THIS.AdicionarPar("cupfis", THIS.ValNum(THIS.this_nCupfis, 0))
        THIS.AdicionarPar("idconta", THIS.ValNum(THIS.this_nIdconta, 0))
        THIS.AdicionarPar("ncupoms", THIS.ValTxt(THIS.this_cNcupoms, 6))
        THIS.AdicionarPar("status", THIS.ValTxt(THIS.this_cStatus, 3))
        THIS.AdicionarPar("valtrans", THIS.ValNum(THIS.this_nValtrans, 2))
        THIS.AdicionarPar("impcpfs", THIS.ValNum(THIS.this_nImpcpfs, 0))
        THIS.AdicionarPar("ccfgnfs", THIS.ValTxt(THIS.this_cCcfgnfs, 6))
        THIS.AdicionarPar("fpubls", THIS.ValTxt(THIS.this_cFpubls, 3))
        THIS.AdicionarPar("jobs", THIS.ValTxt(THIS.this_cJobs, 10))
        THIS.AdicionarPar("ptax1s", THIS.ValNum(THIS.this_nPtax1s, 2))
        THIS.AdicionarPar("ptax2s", THIS.ValNum(THIS.this_nPtax2s, 2))
        THIS.AdicionarPar("ptax3s", THIS.ValNum(THIS.this_nPtax3s, 2))
        THIS.AdicionarPar("obscabmovs", THIS.ValTxt(THIS.this_cObscabmovs, 40))
        THIS.AdicionarPar("codobs2", THIS.ValTxt(THIS.this_cCodobs2, 60))
        THIS.AdicionarPar("pedidoweb", THIS.ValTxt(THIS.this_cPedidoweb, 50))
        THIS.AdicionarPar("cdrastreio", THIS.ValTxt(THIS.this_cCdrastreio, 20))
        THIS.AdicionarPar("natend", THIS.ValNum(THIS.this_nNatend, 0))
        THIS.AdicionarPar("grupoccs", THIS.ValTxt(THIS.this_cGrupoccs, 10))
        THIS.AdicionarPar("contaccs", THIS.ValTxt(THIS.this_cContaccs, 10))
        THIS.AdicionarPar("identrega", THIS.ValTxt(THIS.this_cIdentrega, 50))
    ENDPROC

    PROTECTED PROCEDURE MontarPares4()
        THIS.AdicionarPar("nlivdg", THIS.ValNum(THIS.this_nNlivdg, 0))
        THIS.AdicionarPar("chavenota", THIS.ValTxt(THIS.this_cChavenota, 44))
        THIS.AdicionarPar("idtransp", THIS.ValTxt(THIS.this_cIdtransp, 15))
        THIS.AdicionarPar("presente", THIS.ValNum(THIS.this_nPresente, 0))
        THIS.AdicionarPar("msgpresnte", THIS.ValTxt(THIS.this_cMsgpresnte, 150))
        THIS.AdicionarPar("valserfix", THIS.ValNum(THIS.this_nValserfix, 2))
        THIS.AdicionarPar("perserfix", THIS.ValNum(THIS.this_nPerserfix, 2))
        THIS.AdicionarPar("valosfix", THIS.ValNum(THIS.this_nValosfix, 2))
        THIS.AdicionarPar("chkencerra", THIS.ValNum(THIS.this_nChkencerra, 0))
        THIS.AdicionarPar("perdesc", THIS.ValNum(THIS.this_nPerdesc, 2))
        THIS.AdicionarPar("compet", THIS.ValTxt(THIS.this_cCompet, 10))
        THIS.AdicionarPar("peracresc", THIS.ValNum(THIS.this_nPeracresc, 2))
        THIS.AdicionarPar("chaveexterna", THIS.ValTxt(THIS.this_cChaveexterna, 33))
        THIS.AdicionarPar("ckpresente", THIS.ValNum(THIS.this_nCkpresente, 0))
        THIS.AdicionarPar("empfats", THIS.ValTxt(THIS.this_cEmpfats, 3))
        THIS.AdicionarPar("tpmovs", THIS.ValTxt(THIS.this_cTpmovs, 2))
        THIS.AdicionarPar("numeronota", THIS.ValTxt(THIS.this_cNumeronota, 10))
        THIS.AdicionarPar("dtocasiao", THIS.ValDat(THIS.this_dDtocasiao))
        THIS.AdicionarPar("dtcomppara", THIS.ValDat(THIS.this_dDtcomppara))
        THIS.AdicionarPar("obsocas", THIS.ValMemo(THIS.this_cObsocas))
        THIS.AdicionarPar("ocasiao", THIS.ValTxt(THIS.this_cOcasiao, 40))
        THIS.AdicionarPar("ckoperpend", THIS.ValNum(THIS.this_nCkoperpend, 0))
        THIS.AdicionarPar("empret", THIS.ValTxt(THIS.this_cEmpret, 3))
        THIS.AdicionarPar("comppara", THIS.ValTxt(THIS.this_cComppara, 40))
        THIS.AdicionarPar("vlrdesnf", THIS.ValNum(THIS.this_nVlrdesnf, 2))
        THIS.AdicionarPar("valuticsh", THIS.ValNum(THIS.this_nValuticsh, 2))
        THIS.AdicionarPar("codretint", THIS.ValNum(THIS.this_nCodretint, 0))
        THIS.AdicionarPar("empsdev", THIS.ValTxt(THIS.this_cEmpsdev, 3))
    ENDPROC

    *====================================================================
    * MontarChaveEmpDopNums - Chave POSICIONAL (3 + 20 + 6 = 29 = empdopnums)
    * O padding faz parte da chave: PADR explicito, nunca ALLTRIM nas partes
    *====================================================================
    PROCEDURE MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        RETURN PADR(par_cEmps, 3) + PADR(par_cDopes, 20) + STR(par_nNumes, 6)
    ENDPROC

    *====================================================================
    * LimparDados - Volta todas as propriedades ao valor inicial
    *====================================================================
    PROCEDURE LimparDados()
        DODEFAULT()
        THIS.this_nNpedclis = 0
        THIS.this_nAcres = 0
        THIS.this_cAntecs = ""
        THIS.this_lChksubn = .F.
        THIS.this_nCodpeds = 0
        THIS.this_cContads = ""
        THIS.this_cContaos = ""
        THIS.this_dDatars = {}
        THIS.this_dDatas = {}
        THIS.this_dDatatrans = {}
        THIS.this_nDesc2s = 0
        THIS.this_nDescs = 0
        THIS.this_nDevols = 0
        THIS.this_cDopes = ""
        THIS.this_cEmpds = ""
        THIS.this_cEmps = ""
        THIS.this_cGrresps = ""
        THIS.this_cGrupods = ""
        THIS.this_cGrupoos = ""
        THIS.this_cGrupos = ""
        THIS.this_cGrvends = ""
        THIS.this_cIclis = ""
        THIS.this_cIfors = ""
        THIS.this_cLocals = ""
        THIS.this_nLotechqs = 0
        THIS.this_cLprecos = ""
        THIS.this_cMascnum = ""
        THIS.this_cNcarnecs = ""
        THIS.this_cNemps = ""
        THIS.this_nNops = 0
        THIS.this_cNotas = ""
        THIS.this_cNrcons = ""
        THIS.this_nNtrans = 0
        THIS.this_nNumes = 0
        THIS.this_nNumolds = 0
        THIS.this_cObses = ""
        THIS.this_cOpers = ""
        THIS.this_dPrazoents = {}
        THIS.this_cResps = ""
        THIS.this_cTabds = ""
        THIS.this_cTpfats = ""
        THIS.this_lTransps = .F.
        THIS.this_cUsuals = ""
        THIS.this_cUsuars = ""
        THIS.this_cUsulibs = ""
        THIS.this_nValacres = 0
        THIS.this_nValdes2s = 0
        THIS.this_nValdescs = 0
        THIS.this_nValdevs = 0
        THIS.this_nValencs = 0
        THIS.this_nValinis = 0
        THIS.this_nValos = 0
        THIS.this_nValservs = 0
        THIS.this_nValvars = 0
        THIS.this_nVars = 0
        THIS.this_cVends = ""
        THIS.this_cCotusus = ""
        THIS.this_dDtemis = {}
        THIS.this_cEspes = ""
        THIS.this_nPbrus = 0
        THIS.this_nPliqs = 0
        THIS.this_nQtdes = 0
        THIS.this_lLcancelas = .F.
        THIS.this_lCofs = .F.
        THIS.this_lLivros = .F.
        THIS.this_dDttransms = {}
        THIS.this_lChkbxparcs = .F.
        THIS.this_cEcfs = ""
        THIS.this_nCodobs = 0
        THIS.this_cDgopes = ""
        THIS.this_dDtfechas = {}
        THIS.this_nTrfisicos = 0
        THIS.this_nUtilizados = 0
        THIS.this_nValndevs = 0
        THIS.this_nValobxs = 0
        THIS.this_cNoforms = ""
        THIS.this_cAuditors = ""
        THIS.this_dDtaudits = {}
        THIS.this_cCidchaves = ""
        THIS.this_dDtalts = {}
        THIS.this_cEmpdopnums = ""
        THIS.this_dDtbaixas = {}
        THIS.this_dDtrecs = {}
        THIS.this_cEmpgopnums = ""
        THIS.this_cContaes = ""
        THIS.this_dDtagends = {}
        THIS.this_nLocalents = 0
        THIS.this_cLocalizas = ""
        THIS.this_lChkpagos = .F.
        THIS.this_lChkpgs = .F.
        THIS.this_cCodtrans = ""
        THIS.this_dDtbxestqs = {}
        THIS.this_cEmpdnbxs = ""
        THIS.this_cEmpdncrds = ""
        THIS.this_cObsagends = ""
        THIS.this_cOperadors = ""
        THIS.this_nVcompensas = 0
        THIS.this_dDtrtrans = {}
        THIS.this_cMotdscs = ""
        THIS.this_nNdeclaras = 0
        THIS.this_nNumbalds = 0
        THIS.this_nNumbals = 0
        THIS.this_nPriors = 0
        THIS.this_lProcbals = .F.
        THIS.this_lProcdbal = .F.
        THIS.this_nProtats = 0
        THIS.this_cUsupagos = ""
        THIS.this_cUltgrvs = ""
        THIS.this_cMoeits = ""
        THIS.this_dDtagendfs = {}
        THIS.this_nRnops = 0
        THIS.this_nImpress = 0
        THIS.this_dPrzclis = {}
        THIS.this_cPstatus = ""
        THIS.this_nValvarps = 0
        THIS.this_cCifccfs = ""
        THIS.this_nCupfis = 0
        THIS.this_nIdconta = 0
        THIS.this_cNcupoms = ""
        THIS.this_cStatus = ""
        THIS.this_nValtrans = 0
        THIS.this_nImpcpfs = 0
        THIS.this_cCcfgnfs = ""
        THIS.this_cFpubls = ""
        THIS.this_cJobs = ""
        THIS.this_nPtax1s = 0
        THIS.this_nPtax2s = 0
        THIS.this_nPtax3s = 0
        THIS.this_cObscabmovs = ""
        THIS.this_cCodobs2 = ""
        THIS.this_cPedidoweb = ""
        THIS.this_cCdrastreio = ""
        THIS.this_nNatend = 0
        THIS.this_cGrupoccs = ""
        THIS.this_cContaccs = ""
        THIS.this_cIdentrega = ""
        THIS.this_nNlivdg = 0
        THIS.this_cChavenota = ""
        THIS.this_cIdtransp = ""
        THIS.this_nPresente = 0
        THIS.this_cMsgpresnte = ""
        THIS.this_nValserfix = 0
        THIS.this_nPerserfix = 0
        THIS.this_nValosfix = 0
        THIS.this_nChkencerra = 0
        THIS.this_nPerdesc = 0
        THIS.this_cCompet = ""
        THIS.this_nPeracresc = 0
        THIS.this_cChaveexterna = ""
        THIS.this_nCkpresente = 0
        THIS.this_cEmpfats = ""
        THIS.this_cTpmovs = ""
        THIS.this_cNumeronota = ""
        THIS.this_dDtocasiao = {}
        THIS.this_dDtcomppara = {}
        THIS.this_cObsocas = ""
        THIS.this_cOcasiao = ""
        THIS.this_nCkoperpend = 0
        THIS.this_cEmpret = ""
        THIS.this_cComppara = ""
        THIS.this_nVlrdesnf = 0
        THIS.this_nValuticsh = 0
        THIS.this_nCodretint = 0
        THIS.this_cEmpsdev = ""
    ENDPROC

    *====================================================================
    * ValidarDados - Campos que a gravacao exige
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lOk
        loc_lOk = .T.
        THIS.this_cMensagemErro = ""

        DO CASE
        CASE EMPTY(THIS.this_cEmps)
            THIS.this_cMensagemErro = "Empresa da movimenta" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o informada."
            loc_lOk = .F.
        CASE EMPTY(THIS.this_cDopes)
            THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o da movimenta" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o informada."
            loc_lOk = .F.
        CASE THIS.this_nNumes < 0 OR THIS.this_nNumes > 999999
            THIS.this_cMensagemErro = "N" + CHR(250) + "mero da movimenta" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lido (m" + CHR(225) + "ximo 999999)."
            loc_lOk = .F.
        ENDCASE

        RETURN loc_lOk
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - cidchaves (usada na auditoria)
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidchaves)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Cursor (SELECT *) -> propriedades
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_nNpedclis = TratarNulo(npedclis, 0)
            THIS.this_nAcres = TratarNulo(acres, 0)
            THIS.this_cAntecs = TratarNulo(antecs, "")
            THIS.this_lChksubn = ConverterParaLogico(chksubn)
            THIS.this_nCodpeds = TratarNulo(codpeds, 0)
            THIS.this_cContads = TratarNulo(contads, "")
            THIS.this_cContaos = TratarNulo(contaos, "")
            THIS.this_dDatars = TratarNulo(datars, {})
            THIS.this_dDatas = TratarNulo(datas, {})
            THIS.this_dDatatrans = TratarNulo(datatrans, {})
            THIS.this_nDesc2s = TratarNulo(desc2s, 0)
            THIS.this_nDescs = TratarNulo(descs, 0)
            THIS.this_nDevols = TratarNulo(devols, 0)
            THIS.this_cDopes = TratarNulo(dopes, "")
            THIS.this_cEmpds = TratarNulo(empds, "")
            THIS.this_cEmps = TratarNulo(emps, "")
            THIS.this_cGrresps = TratarNulo(grresps, "")
            THIS.this_cGrupods = TratarNulo(grupods, "")
            THIS.this_cGrupoos = TratarNulo(grupoos, "")
            THIS.this_cGrupos = TratarNulo(grupos, "")
            THIS.this_cGrvends = TratarNulo(grvends, "")
            THIS.this_cIclis = TratarNulo(iclis, "")
            THIS.this_cIfors = TratarNulo(ifors, "")
            THIS.this_cLocals = TratarNulo(locals, "")
            THIS.this_nLotechqs = TratarNulo(lotechqs, 0)
            THIS.this_cLprecos = TratarNulo(lprecos, "")
            THIS.this_cMascnum = TratarNulo(mascnum, "")
            THIS.this_cNcarnecs = TratarNulo(ncarnecs, "")
            THIS.this_cNemps = TratarNulo(nemps, "")
            THIS.this_nNops = TratarNulo(nops, 0)
            THIS.this_cNotas = TratarNulo(notas, "")
            THIS.this_cNrcons = TratarNulo(nrcons, "")
            THIS.this_nNtrans = TratarNulo(ntrans, 0)
            THIS.this_nNumes = TratarNulo(numes, 0)
            THIS.this_nNumolds = TratarNulo(numolds, 0)
            THIS.this_cObses = TratarNulo(obses, "")
            THIS.this_cOpers = TratarNulo(opers, "")
            THIS.this_dPrazoents = TratarNulo(prazoents, {})
            THIS.this_cResps = TratarNulo(resps, "")
            THIS.this_cTabds = TratarNulo(tabds, "")
            THIS.this_cTpfats = TratarNulo(tpfats, "")
            THIS.this_lTransps = ConverterParaLogico(transps)
            THIS.this_cUsuals = TratarNulo(usuals, "")
            THIS.this_cUsuars = TratarNulo(usuars, "")
            THIS.this_cUsulibs = TratarNulo(usulibs, "")
            THIS.this_nValacres = TratarNulo(valacres, 0)
            THIS.this_nValdes2s = TratarNulo(valdes2s, 0)
            THIS.this_nValdescs = TratarNulo(valdescs, 0)
            THIS.this_nValdevs = TratarNulo(valdevs, 0)
            THIS.this_nValencs = TratarNulo(valencs, 0)
            THIS.this_nValinis = TratarNulo(valinis, 0)
            THIS.this_nValos = TratarNulo(valos, 0)
            THIS.this_nValservs = TratarNulo(valservs, 0)
            THIS.this_nValvars = TratarNulo(valvars, 0)
            THIS.this_nVars = TratarNulo(vars, 0)
            THIS.this_cVends = TratarNulo(vends, "")
            THIS.this_cCotusus = TratarNulo(cotusus, "")
            THIS.this_dDtemis = TratarNulo(dtemis, {})
            THIS.this_cEspes = TratarNulo(espes, "")
            THIS.this_nPbrus = TratarNulo(pbrus, 0)
            THIS.this_nPliqs = TratarNulo(pliqs, 0)
            THIS.this_nQtdes = TratarNulo(qtdes, 0)
            THIS.this_lLcancelas = ConverterParaLogico(lcancelas)
            THIS.this_lCofs = ConverterParaLogico(cofs)
            THIS.this_lLivros = ConverterParaLogico(livros)
            THIS.this_dDttransms = TratarNulo(dttransms, {})
            THIS.this_lChkbxparcs = ConverterParaLogico(chkbxparcs)
            THIS.this_cEcfs = TratarNulo(ecfs, "")
            THIS.this_nCodobs = TratarNulo(codobs, 0)
            THIS.this_cDgopes = TratarNulo(dgopes, "")
            THIS.this_dDtfechas = TratarNulo(dtfechas, {})
            THIS.this_nTrfisicos = TratarNulo(trfisicos, 0)
            THIS.this_nUtilizados = TratarNulo(utilizados, 0)
            THIS.this_nValndevs = TratarNulo(valndevs, 0)
            THIS.this_nValobxs = TratarNulo(valobxs, 0)
            THIS.this_cNoforms = TratarNulo(noforms, "")
            THIS.this_cAuditors = TratarNulo(auditors, "")
            THIS.this_dDtaudits = TratarNulo(dtaudits, {})
            THIS.this_cCidchaves = TratarNulo(cidchaves, "")
            THIS.this_dDtalts = TratarNulo(dtalts, {})
            THIS.this_cEmpdopnums = TratarNulo(empdopnums, "")
            THIS.this_dDtbaixas = TratarNulo(dtbaixas, {})
            THIS.this_dDtrecs = TratarNulo(dtrecs, {})
            THIS.this_cEmpgopnums = TratarNulo(empgopnums, "")
            THIS.this_cContaes = TratarNulo(contaes, "")
            THIS.this_dDtagends = TratarNulo(dtagends, {})
            THIS.this_nLocalents = TratarNulo(localents, 0)
            THIS.this_cLocalizas = TratarNulo(localizas, "")
            THIS.this_lChkpagos = ConverterParaLogico(chkpagos)
            THIS.this_lChkpgs = ConverterParaLogico(chkpgs)
            THIS.this_cCodtrans = TratarNulo(codtrans, "")
            THIS.this_dDtbxestqs = TratarNulo(dtbxestqs, {})
            THIS.this_cEmpdnbxs = TratarNulo(empdnbxs, "")
            THIS.this_cEmpdncrds = TratarNulo(empdncrds, "")
            THIS.this_cObsagends = TratarNulo(obsagends, "")
            THIS.this_cOperadors = TratarNulo(operadors, "")
            THIS.this_nVcompensas = TratarNulo(vcompensas, 0)
            THIS.this_dDtrtrans = TratarNulo(dtrtrans, {})
            THIS.this_cMotdscs = TratarNulo(motdscs, "")
            THIS.this_nNdeclaras = TratarNulo(ndeclaras, 0)
            THIS.this_nNumbalds = TratarNulo(numbalds, 0)
            THIS.this_nNumbals = TratarNulo(numbals, 0)
            THIS.this_nPriors = TratarNulo(priors, 0)
            THIS.this_lProcbals = ConverterParaLogico(procbals)
            THIS.this_lProcdbal = ConverterParaLogico(procdbal)
            THIS.this_nProtats = TratarNulo(protats, 0)
            THIS.this_cUsupagos = TratarNulo(usupagos, "")
            THIS.this_cUltgrvs = TratarNulo(ultgrvs, "")
            THIS.this_cMoeits = TratarNulo(moeits, "")
            THIS.this_dDtagendfs = TratarNulo(dtagendfs, {})
            THIS.this_nRnops = TratarNulo(rnops, 0)
            THIS.this_nImpress = TratarNulo(impress, 0)
            THIS.this_dPrzclis = TratarNulo(przclis, {})
            THIS.this_cPstatus = TratarNulo(pstatus, "")
            THIS.this_nValvarps = TratarNulo(valvarps, 0)
            THIS.this_cCifccfs = TratarNulo(cifccfs, "")
            THIS.this_nCupfis = TratarNulo(cupfis, 0)
            THIS.this_nIdconta = TratarNulo(idconta, 0)
            THIS.this_cNcupoms = TratarNulo(ncupoms, "")
            THIS.this_cStatus = TratarNulo(status, "")
            THIS.this_nValtrans = TratarNulo(valtrans, 0)
            THIS.this_nImpcpfs = TratarNulo(impcpfs, 0)
            THIS.this_cCcfgnfs = TratarNulo(ccfgnfs, "")
            THIS.this_cFpubls = TratarNulo(fpubls, "")
            THIS.this_cJobs = TratarNulo(jobs, "")
            THIS.this_nPtax1s = TratarNulo(ptax1s, 0)
            THIS.this_nPtax2s = TratarNulo(ptax2s, 0)
            THIS.this_nPtax3s = TratarNulo(ptax3s, 0)
            THIS.this_cObscabmovs = TratarNulo(obscabmovs, "")
            THIS.this_cCodobs2 = TratarNulo(codobs2, "")
            THIS.this_cPedidoweb = TratarNulo(pedidoweb, "")
            THIS.this_cCdrastreio = TratarNulo(cdrastreio, "")
            THIS.this_nNatend = TratarNulo(natend, 0)
            THIS.this_cGrupoccs = TratarNulo(grupoccs, "")
            THIS.this_cContaccs = TratarNulo(contaccs, "")
            THIS.this_cIdentrega = TratarNulo(identrega, "")
            THIS.this_nNlivdg = TratarNulo(nlivdg, 0)
            THIS.this_cChavenota = TratarNulo(chavenota, "")
            THIS.this_cIdtransp = TratarNulo(idtransp, "")
            THIS.this_nPresente = TratarNulo(presente, 0)
            THIS.this_cMsgpresnte = TratarNulo(msgpresnte, "")
            THIS.this_nValserfix = TratarNulo(valserfix, 0)
            THIS.this_nPerserfix = TratarNulo(perserfix, 0)
            THIS.this_nValosfix = TratarNulo(valosfix, 0)
            THIS.this_nChkencerra = TratarNulo(chkencerra, 0)
            THIS.this_nPerdesc = TratarNulo(perdesc, 0)
            THIS.this_cCompet = TratarNulo(compet, "")
            THIS.this_nPeracresc = TratarNulo(peracresc, 0)
            THIS.this_cChaveexterna = TratarNulo(chaveexterna, "")
            THIS.this_nCkpresente = TratarNulo(ckpresente, 0)
            THIS.this_cEmpfats = TratarNulo(empfats, "")
            THIS.this_cTpmovs = TratarNulo(tpmovs, "")
            THIS.this_cNumeronota = TratarNulo(numeronota, "")
            THIS.this_dDtocasiao = TratarNulo(dtocasiao, {})
            THIS.this_dDtcomppara = TratarNulo(dtcomppara, {})
            THIS.this_cObsocas = TratarNulo(obsocas, "")
            THIS.this_cOcasiao = TratarNulo(ocasiao, "")
            THIS.this_nCkoperpend = TratarNulo(ckoperpend, 0)
            THIS.this_cEmpret = TratarNulo(empret, "")
            THIS.this_cComppara = TratarNulo(comppara, "")
            THIS.this_nVlrdesnf = TratarNulo(vlrdesnf, 0)
            THIS.this_nValuticsh = TratarNulo(valuticsh, 0)
            THIS.this_nCodretint = TratarNulo(codretint, 0)
            THIS.this_cEmpsdev = TratarNulo(empsdev, "")
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega pela PK (cidchaves)
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT * FROM SigMvCab WHERE cidchaves = " + EscaparSQL(par_cCodigo)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_MvcCarrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_MvcCarrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_MvcCarrega")
                    THIS.this_lNovoRegistro = .F.
                ELSE
                    MsgAviso("Movimenta" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o encontrada!")
                ENDIF
                IF USED("cursor_4c_MvcCarrega")
                    USE IN cursor_4c_MvcCarrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar movimenta" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigmvcabBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorEmpDopNums - Carrega pela chave posicional emps+dopes+numes
    *====================================================================
    PROCEDURE CarregarPorEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT * FROM SigMvCab WHERE empdopnums = " + ;
                EscaparSQL(THIS.MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_MvcCarrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_MvcCarrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_MvcCarrega")
                    THIS.this_lNovoRegistro = .F.
                ENDIF
                IF USED("cursor_4c_MvcCarrega")
                    USE IN cursor_4c_MvcCarrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar movimenta" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigmvcabBO.CarregarPorEmpDopNums")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * BuscarLista - Lista da pagina Lista (cursor_4c_MvcDados)
    * Reproduz a query de lista do legado: filtro por empresa, operacao e
    * periodo; par_nOrdem (1=todos, 2=so normais, 3=so subnivel) ->
    * ChkSubn IN (...); par_nPago (1=todos, 2=so nao pagos, 3=so pagos) ->
    * ChkPagos IN (...); filtros opcionais de usuario e vendedor.
    *====================================================================
    PROCEDURE BuscarLista(par_cEmps, par_cDopes, par_dDataIni, par_dDataFim, par_nOrdem, par_nPago, par_cUsuario, par_cVendedor)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        LOCAL loc_cSub, loc_cPago, loc_cDataIni, loc_cDataFim
        loc_lSucesso = .F.

        TRY
            DO CASE
            CASE par_nOrdem = 1
                loc_cSub = "1, 0"
            CASE par_nOrdem = 2
                loc_cSub = "0, 0"
            OTHERWISE
                loc_cSub = "1, 1"
            ENDCASE

            DO CASE
            CASE par_nPago = 1
                loc_cPago = "1, 0"
            CASE par_nPago = 2
                loc_cPago = "0, 0"
            OTHERWISE
                loc_cPago = "1, 1"
            ENDCASE

            loc_cDataIni = FormatarDataSQL(DTOT(ConverterParaData(par_dDataIni)))
            loc_cDataFim = FormatarDataSQL(DTOT(ConverterParaData(par_dDataFim)) + 86399)

            loc_cSQL = "SELECT MAX(p.Codigos) AS SubNiveis, a.Emps, a.Dopes, a.Datas, a.Chksubn, a.ChkPagos," + ;
                " a.Numes, a.EmpDopNums, a.Valos, a.Notas, a.Usuars, a.GrupoOs, a.Contaos, a.GrupoDs, a.Contads," + ;
                " a.CidChaves, a.lCancelas, a.Nops, a.ChkBxParcs, a.Usuals, a.ProcBals, a.ProcDbal, a.MascNum," + ;
                " a.Vends, a.Resps, a.ContaEs, a.pStatus, a.nPedClis, a.DtFechas, a.PrazoEnts, a.DtRecs, a.EmpDs," + ;
                " n.Emis, a.Jobs, a.ObsCabMovs, 0 AS Apagar, a.PedidoWeb, a.CDRastreio, a.GrupoCCs, a.ContaCCs," + ;
                " a.IdEntrega, a.nlivdg, a.ChaveNota, a.IdTransp, a.ckPresente, f.rclis AS dVends, a.NumeroNota," + ;
                " CONVERT(char(250), a.Obses) AS Obses, a.Ocasiao, CONVERT(char(250), a.Obsocas) AS Obsocas," + ;
                " a.Dtcomppara, a.Dtocasiao, a.ckOperPend, a.EmpRet, a.CompPara, a.VlrDesNf, a.CodRetInt, a.EmpsDev," + ;
                " b.Rclis AS RcliOs, c.Rclis AS RcliDs, d.Rclis AS dResps, e.Rclis AS DJobs" + ;
                " FROM SigMvCab a" + ;
                " LEFT JOIN SigCdCli b ON a.ContaOs = b.Iclis" + ;
                " LEFT JOIN SigCdCli c ON a.ContaDs = c.Iclis" + ;
                " LEFT JOIN SigCdCli d ON a.Resps = d.Iclis" + ;
                " LEFT JOIN SigCdCli e ON a.Jobs = e.Iclis" + ;
                " LEFT JOIN SigCdCli f ON a.vends = f.Iclis" + ;
                " LEFT JOIN SigMvNfi n ON a.EmpDopNums = n.EmpDopNums" + ;
                " LEFT JOIN SigMvPec p ON a.EmpDopNums = p.EmpDopNums" + ;
                IIF(!EMPTY(THIS.this_cFiltroChaveExterna), ;
                " WHERE a.EmpDopNums = " + EscaparSQL(THIS.this_cFiltroChaveExterna), ;
                " WHERE a.Emps = " + EscaparSQL(par_cEmps) + ;
                " AND a.Dopes = " + EscaparSQL(par_cDopes) + ;
                " AND a.Datas BETWEEN " + loc_cDataIni + " AND " + loc_cDataFim + ;
                " AND a.ChkSubn IN (" + loc_cSub + ")" + ;
                " AND a.Chkpagos IN (" + loc_cPago + ")")

            IF VARTYPE(par_cUsuario) = "C" AND !EMPTY(par_cUsuario) AND EMPTY(THIS.this_cFiltroChaveExterna)
                loc_cSQL = loc_cSQL + " AND a.Usuars = " + EscaparSQL(par_cUsuario)
            ENDIF
            IF VARTYPE(par_cVendedor) = "C" AND !EMPTY(par_cVendedor)
                loc_cSQL = loc_cSQL + " AND a.Vends = " + EscaparSQL(par_cVendedor)
            ENDIF

            loc_cSQL = loc_cSQL + ;
                " GROUP BY a.Emps, a.Dopes, a.Datas, a.Chksubn, a.ChkPagos, a.Numes, a.EmpDopNums, a.Valos, a.Notas," + ;
                " a.Usuars, a.GrupoOs, a.Contaos, a.GrupoDs, a.Contads, a.CidChaves, a.lCancelas, a.Nops," + ;
                " a.ChkBxParcs, a.Usuals, a.ProcBals, a.ProcDbal, a.MascNum, a.Vends, a.Resps, a.ContaEs," + ;
                " a.pStatus, a.nPedClis, a.DtFechas, a.PrazoEnts, a.DtRecs, a.EmpDs, n.Emis, a.Jobs," + ;
                " a.ObsCabMovs, a.PedidoWeb, a.CDRastreio, a.GrupoCCs, a.ContaCCs, a.IdEntrega, a.nlivdg," + ;
                " a.ChaveNota, a.IdTransp, a.ckPresente, f.rclis, a.NumeroNota, CONVERT(char(250), a.Obses)," + ;
                " a.Ocasiao, CONVERT(char(250), a.Obsocas), a.Dtcomppara, a.Dtocasiao, a.ckOperPend, a.EmpRet," + ;
                " a.CompPara, a.VlrDesNf, a.CodRetInt, a.EmpsDev, b.Rclis, c.Rclis, d.Rclis, e.Rclis" + ;
                " ORDER BY 2, 3, 6"

            loc_lSucesso = THIS.ExecutarListaEmCursor(loc_cSQL)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigmvcabBO.BuscarLista")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * BuscarPorEmpDopNums - Lista de 1 registro (modo consulta/alteracao)
    *====================================================================
    PROCEDURE BuscarPorEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cSQL, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT EmpDopNums, Emps, Dopes, Numes, Datas, Valos, Notas, Usuars, GrupoOs, Contaos," + ;
                " GrupoDs, Contads, CidChaves, chkSubn, lCancelas, Nops, ChkBxParcs, ChkPagos, Usuals," + ;
                " ProcBals, ProcDbal, MascNum, pStatus, Empds, DtRecs, Jobs, ObsCabMovs, 0 AS Apagar, Obses" + ;
                " FROM SigMvCab WHERE EmpDopNums = " + ;
                EscaparSQL(THIS.MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)) + ;
                " ORDER BY 1"
            loc_lSucesso = THIS.ExecutarListaEmCursor(loc_cSQL)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigmvcabBO.BuscarPorEmpDopNums")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarItens - Itens da movimentacao (SigMvItn) no cursor_4c_MvcItens
    * do form (cursor da grade nunca eh recriado: ZAP + APPEND)
    *====================================================================
    PROCEDURE CarregarItens(par_cEmpDopNums)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT Cpros, Dpros, CONVERT(char(60), Obs) AS Obs, Qtds, Pesos, Units," + ;
                " Moedas, Totas, Iconfs, Citens" + ;
                " FROM SigMvItn WHERE EmpDopNums = " + EscaparSQL(par_cEmpDopNums) + ;
                " ORDER BY Citens"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ItensTemp")

            IF loc_nResultado >= 0
                IF USED("cursor_4c_MvcItens")
                    SELECT cursor_4c_MvcItens
                    ZAP IN cursor_4c_MvcItens
                    SELECT cursor_4c_ItensTemp
                    SCAN
                        INSERT INTO cursor_4c_MvcItens (Cpros, Dpros, Obs, Qtds, Pesos, Units, Moedas, Totas, Iconfs) ;
                            VALUES (TratarNulo(cursor_4c_ItensTemp.Cpros, "C"), ;
                                TratarNulo(cursor_4c_ItensTemp.Dpros, "C"), ;
                                TratarNulo(cursor_4c_ItensTemp.Obs, "C"), ;
                                TratarNulo(cursor_4c_ItensTemp.Qtds, "N"), ;
                                TratarNulo(cursor_4c_ItensTemp.Pesos, "N"), ;
                                TratarNulo(cursor_4c_ItensTemp.Units, "N"), ;
                                TratarNulo(cursor_4c_ItensTemp.Moedas, "C"), ;
                                TratarNulo(cursor_4c_ItensTemp.Totas, "N"), ;
                                ConverterParaLogico(cursor_4c_ItensTemp.Iconfs))
                    ENDSCAN
                    GO TOP IN cursor_4c_MvcItens
                ENDIF
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao carregar itens da movimenta" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

            IF USED("cursor_4c_ItensTemp")
                USE IN cursor_4c_ItensTemp
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigmvcabBO.CarregarItens")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *-- Executa o SELECT em cursor temporario e copia para cursor_4c_MvcDados
    *-- (cursor do grid nunca eh recriado: preserva colunas - ZAP + APPEND)
    PROTECTED PROCEDURE ExecutarListaEmCursor(par_cSQL)
        LOCAL loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        loc_nResultado = SQLEXEC(gnConnHandle, par_cSQL, "cursor_4c_DadosTemp")
        IF loc_nResultado >= 0
            IF USED("cursor_4c_MvcDados")
                SELECT cursor_4c_MvcDados
                SELECT cursor_4c_MvcDados
                ZAP
                APPEND FROM DBF("cursor_4c_DadosTemp")
                GO TOP IN cursor_4c_MvcDados
            ELSE
                SELECT * FROM cursor_4c_DadosTemp INTO CURSOR cursor_4c_MvcDados READWRITE
            ENDIF
            IF USED("cursor_4c_DadosTemp")
                USE IN cursor_4c_DadosTemp
            ENDIF
            loc_lSucesso = .T.
        ELSE
            THIS.this_cMensagemErro = CapturarErroSQL()
            MostrarErro("Erro ao consultar movimenta" + CHR(231) + CHR(245) + "es:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - INSERT completo (TODA coluna NOT NULL de SigMvCab)
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidchaves)
                THIS.this_cCidchaves = LEFT(fUniqueIds(), 20)
            ENDIF
            IF EMPTY(THIS.this_cEmpdopnums)
                THIS.this_cEmpdopnums = THIS.MontarChaveEmpDopNums(THIS.this_cEmps, THIS.this_cDopes, THIS.this_nNumes)
            ENDIF
            IF EMPTY(THIS.this_cUsuars) AND TYPE("gc_4c_UsuarioLogado") = "C"
                THIS.this_cUsuars = LEFT(gc_4c_UsuarioLogado, 10)
            ENDIF
            IF EMPTY(THIS.this_dDtalts)
                THIS.this_dDtalts = DATETIME()
            ENDIF

            THIS.PrepararPares()

            loc_cSQL = "INSERT INTO SigMvCab (cidchaves, " + THIS.this_cListaCampos + ")" + ;
                " VALUES (" + THIS.ValTxt(THIS.this_cCidchaves, 20) + ", " + THIS.this_cListaValores + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir movimenta" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir:" + CHR(13) + loc_oErro.Message, "sigmvcabBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE completo pela PK (cidchaves)
    * Como no legado: Usuals = usuario logado, DtAlts = agora
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF TYPE("gc_4c_UsuarioLogado") = "C"
                THIS.this_cUsuals = LEFT(gc_4c_UsuarioLogado, 10)
            ENDIF
            THIS.this_dDtalts = DATETIME()

            THIS.PrepararPares()

            loc_cSQL = "UPDATE SigMvCab SET " + THIS.this_cListaSet + ;
                " WHERE cidchaves = " + THIS.ValTxt(THIS.this_cCidchaves, 20)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar movimenta" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar:" + CHR(13) + loc_oErro.Message, "sigmvcabBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Apaga a movimentacao e as tabelas filhas, na ordem
    * do legado, numa unica transacao. Chamada de fora SEMPRE via Excluir().
    * Saldos de conta corrente afetados (SigMvCcr) sao REGISTRADOS em
    * fRecalculaS (modo registro); o processamento final do recalculo fica
    * a cargo do form, depois do COMMIT. Cheques em custodia (SigCqChm /
    * SigChe) ficam de fora e sao tratados pelo fluxo de cheques do form.
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_lSucesso, loc_lContinua, loc_oErro, loc_cChave, loc_nI, loc_nResultado, loc_cSQL, loc_lEmitido
        LOCAL ARRAY loc_aSQL(1)
        loc_lSucesso  = .F.
        loc_lContinua = .T.

        loc_cChave = EscaparSQL(THIS.this_cEmpdopnums)
        IF EMPTY(THIS.this_cEmpdopnums) OR EMPTY(THIS.this_cCidchaves)
            THIS.this_cMensagemErro = "Movimenta" + CHR(231) + CHR(227) + "o sem chave para exclus" + CHR(227) + "o."
            loc_lContinua = .F.
        ENDIF

        IF loc_lContinua
            TRY
                IF SQLEXEC(gnConnHandle, "BEGIN TRANSACTION") < 0
                    MostrarErro("Erro ao iniciar transa" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                    loc_lContinua = .F.
                ENDIF

                *-- Saldos de conta corrente que serao desfeitos (recalculo registrado)
                IF loc_lContinua
                    loc_cSQL = "SELECT Grupos, Contas, Datas, Moedas FROM SigMvCcr WHERE EmpDopNums = " + loc_cChave + ;
                        " AND (Borderos = 0 OR UsuConfs = SPACE(10))"
                    IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ExcCcr") >= 0
                        SELECT cursor_4c_ExcCcr
                        SCAN
                            fRecalculaS(cursor_4c_ExcCcr.Grupos, cursor_4c_ExcCcr.Contas, cursor_4c_ExcCcr.Datas, cursor_4c_ExcCcr.Moedas, gnConnHandle)
                        ENDSCAN
                        USE IN cursor_4c_ExcCcr
                    ELSE
                        MostrarErro("Erro ao ler lan" + CHR(231) + "amentos:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                        loc_lContinua = .F.
                    ENDIF
                ENDIF

                *-- Lotes de cheques de caixa ligados a movimentacao (SigCheH)
                IF loc_lContinua
                    loc_cSQL = "DELETE FROM SigCheH WHERE NumLotes IN" + ;
                        " (SELECT NumLotes FROM SigChLcq WHERE EmpDopNums = " + loc_cChave + " AND NumLotes > 0)"
                    IF SQLEXEC(gnConnHandle, loc_cSQL) < 0
                        MostrarErro("Erro ao excluir SigCheH:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                        loc_lContinua = .F.
                    ENDIF
                ENDIF

                *-- Cheques emitidos: cancela; os demais apaga (SigCqChi)
                *-- Legado: CursorQuery por EmpDopNums + SCAN decidindo por linha (Emitidos)
                IF loc_lContinua
                    loc_cSQL = "SELECT CidChaves, Emitidos FROM SigCqChi WHERE EmpDopNums = " + loc_cChave
                    IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ChiExc") < 0
                        MostrarErro("Erro ao ler cheques:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                        loc_lContinua = .F.
                    ELSE
                        SELECT cursor_4c_ChiExc
                        SCAN
                            *-- bit chega como Logico ou Numerico conforme o driver
                            IF VARTYPE(cursor_4c_ChiExc.Emitidos) = "L"
                                loc_lEmitido = cursor_4c_ChiExc.Emitidos
                            ELSE
                                loc_lEmitido = (NVL(cursor_4c_ChiExc.Emitidos, 0) = 1)
                            ENDIF

                            IF loc_lEmitido
                                loc_cSQL = "UPDATE SigCqChi SET Cancelas = 1 WHERE CidChaves = " + ;
                                    EscaparSQL(cursor_4c_ChiExc.CidChaves)
                            ELSE
                                loc_cSQL = "DELETE FROM SigCqChi WHERE CidChaves = " + ;
                                    EscaparSQL(cursor_4c_ChiExc.CidChaves)
                            ENDIF

                            IF SQLEXEC(gnConnHandle, loc_cSQL) < 0
                                MostrarErro("Erro ao excluir cheques:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                                loc_lContinua = .F.
                                EXIT
                            ENDIF
                        ENDSCAN
                        USE IN cursor_4c_ChiExc
                    ENDIF
                ENDIF

                *-- Tabelas filhas, na ordem do legado (cabecalho por ultimo)
                IF loc_lContinua
                    DIMENSION loc_aSQL(19)
                    loc_aSQL(1)  = "DELETE FROM SigMvHst WHERE OriDopNums = " + loc_cChave
                    loc_aSQL(2)  = "DELETE FROM SigMvItn WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(3)  = "DELETE FROM SigMvIts WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(4)  = "DELETE FROM SigOpEtq WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(5)  = "DELETE FROM SigMvCpv WHERE EmpDopNums = " + loc_cChave + " AND (Borderos = 0 OR UsuConfs = SPACE(10))"
                    loc_aSQL(6)  = "DELETE FROM SigMvCcr WHERE EmpDopNums = " + loc_cChave + " AND (Borderos = 0 OR UsuConfs = SPACE(10))"
                    loc_aSQL(7)  = "DELETE FROM SigMvCpv WHERE OriDopNums = " + loc_cChave + " AND (Borderos = 0 OR UsuConfs = SPACE(10))"
                    loc_aSQL(8)  = "DELETE FROM SigMvCcr WHERE OriDopNums = " + loc_cChave + " AND (Borderos = 0 OR UsuConfs = SPACE(10))"
                    loc_aSQL(9)  = "DELETE FROM SigMvPar WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(10) = "DELETE FROM SigTtCcd WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(11) = "DELETE FROM SigCdCmm WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(12) = "DELETE FROM SigChLcq WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(13) = "DELETE FROM SigCdCar WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(14) = "DELETE FROM SigCdCtt WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(15) = "DELETE FROM SigCdCrd WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(16) = "DELETE FROM SigOpDev WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(17) = "DELETE FROM SigMvPec WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(18) = "DELETE FROM SigMvMov WHERE EmpDopNums = " + loc_cChave
                    loc_aSQL(19) = "DELETE FROM SigMvEtv WHERE EmpDopNums = " + loc_cChave

                    FOR loc_nI = 1 TO ALEN(loc_aSQL)
                        IF loc_lContinua
                            loc_nResultado = SQLEXEC(gnConnHandle, loc_aSQL(loc_nI))
                            IF loc_nResultado < 0
                                MostrarErro("Erro ao excluir tabelas filhas da movimenta" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
                                    CapturarErroSQL(), "Erro SQL")
                                loc_lContinua = .F.
                            ENDIF
                        ENDIF
                    ENDFOR
                ENDIF

                IF loc_lContinua
                    loc_cSQL = "DELETE FROM SigMvNfi WHERE EmpDopNums = " + loc_cChave
                    IF SQLEXEC(gnConnHandle, loc_cSQL) < 0
                        MostrarErro("Erro ao excluir SigMvNfi:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                        loc_lContinua = .F.
                    ENDIF
                ENDIF

                IF loc_lContinua
                    loc_cSQL = "DELETE FROM SigMvCab WHERE cidchaves = " + THIS.ValTxt(THIS.this_cCidchaves, 20)
                    IF SQLEXEC(gnConnHandle, loc_cSQL) < 0
                        MostrarErro("Erro ao excluir movimenta" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                        loc_lContinua = .F.
                    ENDIF
                ENDIF

                IF loc_lContinua
                    IF SQLEXEC(gnConnHandle, "COMMIT TRANSACTION") >= 0
                        THIS.RegistrarAuditoria("DELETE")
                        loc_lSucesso = .T.
                    ELSE
                        MostrarErro("Erro ao confirmar exclus" + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                        SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
                    ENDIF
                ELSE
                    SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
                ENDIF
            CATCH TO loc_oErro
                MsgErro("Erro ao excluir movimenta" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "sigmvcabBO.ExecutarExclusao")
                SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
            ENDTRY
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

