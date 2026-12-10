*====================================================================
* SigMlMlmBO.prg
*
* Business Object para SigMlMlm (Selecao de Filtro de Mailing)
* Tabela: SigMlItn (filtro de mailing - a tela "Pagina.Dados" do
*         legado grava neste cursor, crSigMlItn, conforme todos os
*         ControlSource do SIGMLMLM_form_codigo_fonte.txt)
* Chave:  codigos char(10)
*
* OBS: SigMlCab (PK cidchaves) e um cursor SECUNDARIO usado pelo
* legado apenas para gerar a lista de clientes resultante do filtro
* (Insert Into crSigMlCab From Memvar dentro do loop de processamento).
* Nao faz parte do CRUD principal deste formulario - sera tratado em
* metodo proprio nas fases seguintes, fora das propriedades this_*.
*
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigMlMlmBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigMlItn)
    this_cAnivfs        = ""    && anivfs      char(5)  NOT NULL
    this_cAnivis        = ""    && anivis      char(5)  NOT NULL
    this_lAtivos        = .F.   && ativos      bit      NOT NULL
    this_cCadas         = ""    && cadas       char(10) NOT NULL
    this_cCemps         = ""    && cemps       char(3)  NOT NULL
    this_cCepfs         = ""    && cepfs       char(5)  NOT NULL
    this_cCepis         = ""    && cepis       char(5)  NOT NULL
    this_cCidades       = ""    && cidades     char(30) NOT NULL
    this_lCkanis        = .F.   && ckanis      bit      NOT NULL
    this_lCkcads        = .F.   && ckcads      bit      NOT NULL
    this_lCkceps        = .F.   && ckceps      bit      NOT NULL
    this_lCkcids        = .F.   && ckcids      bit      NOT NULL
    this_lCkemps        = .F.   && ckemps      bit      NOT NULL
    this_lCkests        = .F.   && ckests      bit      NOT NULL
    this_lCkfnoms       = .F.   && ckfnoms     bit      NOT NULL
    this_lCknomes       = .F.   && cknomes     bit      NOT NULL
    this_lCkprofs       = .F.   && ckprofs     bit      NOT NULL
    this_lCkrsocs       = .F.   && ckrsocs     bit      NOT NULL
    this_lCksexs        = .F.   && cksexs      bit      NOT NULL
    this_lCkults        = .F.   && ckults      bit      NOT NULL
    this_cCodigos       = ""    && codigos     char(10) NOT NULL - PK
    this_dDatalts       = {}    && datalts     datetime NULL
    this_dDatins        = {}    && datins      datetime NULL
    this_cDemps         = ""    && demps       char(40) NOT NULL
    this_cDescs         = ""    && descs       char(30) NOT NULL
    this_nDestis        = 0     && destis      numeric(1,0) NOT NULL
    this_cEspelhos      = ""    && espelhos    char(8)  NOT NULL
    this_cEsts          = ""    && ests        char(2)  NOT NULL
    this_cFaixafs       = ""    && faixafs     char(20) NOT NULL
    this_cFaixais       = ""    && faixais     char(20) NOT NULL
    this_cNomes         = ""    && nomes       char(30) NOT NULL
    this_nNregis        = 0     && nregis      numeric(8,0) NOT NULL
    this_nOpsexs        = 0     && opsexs      numeric(1,0) NOT NULL
    this_nOptceps       = 0     && optceps     numeric(1,0) NOT NULL
    this_nOptnrs        = 0     && optnrs      numeric(1,0) NOT NULL
    this_nOptults       = 0     && optults     numeric(1,0) NOT NULL
    this_cProfs         = ""    && profs       char(30) NOT NULL
    this_cRsocs         = ""    && rsocs       char(30) NOT NULL
    this_dUlts          = {}    && ults        datetime NULL
    this_cUsualts       = ""    && usualts     char(10) NOT NULL
    this_cUsuins        = ""    && usuins      char(10) NOT NULL
    this_lCkclass       = .F.   && ckclass     bit      NOT NULL
    this_lCksituas      = .F.   && cksituas    bit      NOT NULL
    this_cClassifis     = ""    && classifis   char(10) NOT NULL
    this_cClassifss     = ""    && classifss   char(10) NOT NULL
    this_nSituas        = 0     && situas      numeric(1,0) NOT NULL
    this_lCkregis       = .F.   && ckregis     bit      NOT NULL
    this_lCksitua       = .F.   && cksitua     bit      NOT NULL
    this_nOpsitua       = 0     && opsitua     numeric(1,0) NOT NULL
    this_cRegifs        = ""    && regifs      char(10) NOT NULL
    this_cRegiis        = ""    && regiis      char(10) NOT NULL
    this_cSitua         = ""    && situa       char(3)  NOT NULL
    this_cLinhas        = ""    && linhas      char(10) NOT NULL
    this_lCkcivils      = .F.   && ckcivils    bit      NOT NULL
    this_nOpanis        = 0     && opanis      numeric(1,0) NOT NULL
    this_lCkdtents      = .F.   && ckdtents    bit      NOT NULL
    this_dDtents        = {}    && dtents      datetime NULL
    this_lCklinhas      = .F.   && cklinhas    bit      NOT NULL
    this_cTabufs        = ""    && tabufs      char(8)  NOT NULL
    this_nOpcivis       = 0     && opcivis     numeric(1,0) NOT NULL
    this_cBairs         = ""    && bairs       char(40) NOT NULL
    this_lCkbairs       = .F.   && ckbairs     bit      NOT NULL
    this_cEstados       = ""    && estados     char(60) NOT NULL
    this_cUnificas      = ""    && unificas    text     NULL
    this_lCkvends       = .F.   && ckvends     bit      NOT NULL
    this_cVends         = ""    && vends       char(10) NOT NULL
    this_cCclaemp1s     = ""    && cclaemp1s   char(15) NULL
    this_cCclaemp2s     = ""    && cclaemp2s   char(15) NULL
    this_cCgrpemp1s     = ""    && cgrpemp1s   char(15) NULL
    this_cCgrpemp2s     = ""    && cgrpemp2s   char(15) NULL
    this_cCidchaves     = ""    && cidchaves   char(20) NOT NULL - PK Fortyus
    this_lCkclagemps    = .F.   && ckclagemps  bit      NULL
    this_lCkidade       = .F.   && ckidade     bit      NOT NULL
    this_nIdadefs       = 0     && idadefs     numeric(3,0) NOT NULL
    this_nIdadeis       = 0     && idadeis     numeric(3,0) NOT NULL
    this_nOpidade       = 0     && opidade     numeric(1,0) NOT NULL
    this_cCparents      = ""    && cparents    char(10) NOT NULL
    this_lCkdtatus      = .F.   && ckdtatus    bit      NOT NULL
    this_dDtatus        = {}    && dtatus      datetime NULL
    this_nOpendes       = 0     && opendes     numeric(1,0) NOT NULL
    this_lCktlmk        = .F.   && cktlmk      bit      NOT NULL
    this_nOptlmk        = 0     && optlmk      numeric(1,0) NOT NULL
    this_lCkncomp       = .F.   && ckncomp     bit      NOT NULL
    this_lCkultcom      = .F.   && ckultcom    bit      NOT NULL
    this_dDtultcom      = {}    && dtultcom    datetime NULL
    this_lCkpais        = .F.   && ckpais      bit      NOT NULL
    this_cPaises        = ""    && paises      char(30) NOT NULL
    this_lCkmov         = .F.   && ckmov       bit      NOT NULL
    this_dDatasf        = {}    && datasf      datetime NULL
    this_dDatasi        = {}    && datasi      datetime NULL
    this_cDopes         = ""    && dopes       char(20) NOT NULL
    this_nEndigual      = 0     && endigual    numeric(1,0) NOT NULL
    this_cMtipomovs     = ""    && mtipomovs   text     NULL
    this_nValosf        = 0     && valosf      numeric(11,2) NOT NULL
    this_nValosi        = 0     && valosi      numeric(11,2) NOT NULL
    this_lCkconjuge     = .F.   && ckconjuge   bit      NOT NULL
    this_cConjuge       = ""    && conjuge     char(60) NOT NULL
    this_lCkpubls       = .F.   && ckpubls     bit      NOT NULL
    this_lCksegs        = .F.   && cksegs      bit      NOT NULL
    this_cFpubls        = ""    && fpubls      char(3)  NOT NULL
    this_cCodsegs       = ""    && codsegs     char(10) NOT NULL

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMlItn"
            THIS.this_cCampoChave = "codigos"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigMlMlmBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCodigos)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                THIS.this_cAnivfs       = TratarNulo(anivfs,    "")
                THIS.this_cAnivis       = TratarNulo(anivis,    "")
                THIS.this_lAtivos       = ConverterParaLogico(ativos)
                THIS.this_cCadas        = TratarNulo(cadas,     "")
                THIS.this_cCemps        = TratarNulo(cemps,     "")
                THIS.this_cCepfs        = TratarNulo(cepfs,     "")
                THIS.this_cCepis        = TratarNulo(cepis,     "")
                THIS.this_cCidades      = TratarNulo(cidades,   "")
                THIS.this_lCkanis       = ConverterParaLogico(ckanis)
                THIS.this_lCkcads       = ConverterParaLogico(ckcads)
                THIS.this_lCkceps       = ConverterParaLogico(ckceps)
                THIS.this_lCkcids       = ConverterParaLogico(ckcids)
                THIS.this_lCkemps       = ConverterParaLogico(ckemps)
                THIS.this_lCkests       = ConverterParaLogico(ckests)
                THIS.this_lCkfnoms      = ConverterParaLogico(ckfnoms)
                THIS.this_lCknomes      = ConverterParaLogico(cknomes)
                THIS.this_lCkprofs      = ConverterParaLogico(ckprofs)
                THIS.this_lCkrsocs      = ConverterParaLogico(ckrsocs)
                THIS.this_lCksexs       = ConverterParaLogico(cksexs)
                THIS.this_lCkults       = ConverterParaLogico(ckults)
                THIS.this_cCodigos      = TratarNulo(codigos,   "")
                THIS.this_dDatalts      = ConverterParaData(datalts)
                THIS.this_dDatins       = ConverterParaData(datins)
                THIS.this_cDemps        = TratarNulo(demps,     "")
                THIS.this_cDescs        = TratarNulo(descs,     "")
                THIS.this_nDestis       = TratarNulo(destis,    0)
                THIS.this_cEspelhos     = TratarNulo(espelhos,  "")
                THIS.this_cEsts         = TratarNulo(ests,      "")
                THIS.this_cFaixafs      = TratarNulo(faixafs,   "")
                THIS.this_cFaixais      = TratarNulo(faixais,   "")
                THIS.this_cNomes        = TratarNulo(nomes,     "")
                THIS.this_nNregis       = TratarNulo(nregis,    0)
                THIS.this_nOpsexs       = TratarNulo(opsexs,    0)
                THIS.this_nOptceps      = TratarNulo(optceps,   0)
                THIS.this_nOptnrs       = TratarNulo(optnrs,    0)
                THIS.this_nOptults      = TratarNulo(optults,   0)
                THIS.this_cProfs        = TratarNulo(profs,     "")
                THIS.this_cRsocs        = TratarNulo(rsocs,     "")
                THIS.this_dUlts         = ConverterParaData(ults)
                THIS.this_cUsualts      = TratarNulo(usualts,   "")
                THIS.this_cUsuins       = TratarNulo(usuins,    "")
                THIS.this_lCkclass      = ConverterParaLogico(ckclass)
                THIS.this_lCksituas     = ConverterParaLogico(cksituas)
                THIS.this_cClassifis    = TratarNulo(classifis, "")
                THIS.this_cClassifss    = TratarNulo(classifss, "")
                THIS.this_nSituas       = TratarNulo(situas,    0)
                THIS.this_lCkregis      = ConverterParaLogico(ckregis)
                THIS.this_lCksitua      = ConverterParaLogico(cksitua)
                THIS.this_nOpsitua      = TratarNulo(opsitua,   0)
                THIS.this_cRegifs       = TratarNulo(regifs,    "")
                THIS.this_cRegiis       = TratarNulo(regiis,    "")
                THIS.this_cSitua        = TratarNulo(situa,     "")
                THIS.this_cLinhas       = TratarNulo(linhas,    "")
                THIS.this_lCkcivils     = ConverterParaLogico(ckcivils)
                THIS.this_nOpanis       = TratarNulo(opanis,    0)
                THIS.this_lCkdtents     = ConverterParaLogico(ckdtents)
                THIS.this_dDtents       = ConverterParaData(dtents)
                THIS.this_lCklinhas     = ConverterParaLogico(cklinhas)
                THIS.this_cTabufs       = TratarNulo(tabufs,    "")
                THIS.this_nOpcivis      = TratarNulo(opcivis,   0)
                THIS.this_cBairs        = TratarNulo(bairs,     "")
                THIS.this_lCkbairs      = ConverterParaLogico(ckbairs)
                THIS.this_cEstados      = TratarNulo(estados,   "")
                THIS.this_cUnificas     = TratarNulo(unificas,  "")
                THIS.this_lCkvends      = ConverterParaLogico(ckvends)
                THIS.this_cVends        = TratarNulo(vends,     "")
                THIS.this_cCclaemp1s    = TratarNulo(cclaemp1s, "")
                THIS.this_cCclaemp2s    = TratarNulo(cclaemp2s, "")
                THIS.this_cCgrpemp1s    = TratarNulo(cgrpemp1s, "")
                THIS.this_cCgrpemp2s    = TratarNulo(cgrpemp2s, "")
                THIS.this_cCidchaves    = TratarNulo(cidchaves, "")
                THIS.this_lCkclagemps   = ConverterParaLogico(ckclagemps)
                THIS.this_lCkidade      = ConverterParaLogico(ckidade)
                THIS.this_nIdadefs      = TratarNulo(idadefs,   0)
                THIS.this_nIdadeis      = TratarNulo(idadeis,   0)
                THIS.this_nOpidade      = TratarNulo(opidade,   0)
                THIS.this_cCparents     = TratarNulo(cparents,  "")
                THIS.this_lCkdtatus     = ConverterParaLogico(ckdtatus)
                THIS.this_dDtatus       = ConverterParaData(dtatus)
                THIS.this_nOpendes      = TratarNulo(opendes,   0)
                THIS.this_lCktlmk       = ConverterParaLogico(cktlmk)
                THIS.this_nOptlmk       = TratarNulo(optlmk,    0)
                THIS.this_lCkncomp      = ConverterParaLogico(ckncomp)
                THIS.this_lCkultcom     = ConverterParaLogico(ckultcom)
                THIS.this_dDtultcom     = ConverterParaData(dtultcom)
                THIS.this_lCkpais       = ConverterParaLogico(ckpais)
                THIS.this_cPaises       = TratarNulo(paises,    "")
                THIS.this_lCkmov        = ConverterParaLogico(ckmov)
                THIS.this_dDatasf       = ConverterParaData(datasf)
                THIS.this_dDatasi       = ConverterParaData(datasi)
                THIS.this_cDopes        = TratarNulo(dopes,     "")
                THIS.this_nEndigual     = TratarNulo(endigual,  0)
                THIS.this_cMtipomovs    = TratarNulo(mtipomovs, "")
                THIS.this_nValosf       = TratarNulo(valosf,    0)
                THIS.this_nValosi       = TratarNulo(valosi,    0)
                THIS.this_lCkconjuge    = ConverterParaLogico(ckconjuge)
                THIS.this_cConjuge      = TratarNulo(conjuge,   "")
                THIS.this_lCkpubls      = ConverterParaLogico(ckpubls)
                THIS.this_lCksegs       = ConverterParaLogico(cksegs)
                THIS.this_cFpubls       = TratarNulo(fpubls,    "")
                THIS.this_cCodsegs      = TratarNulo(codsegs,   "")

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigMlMlmBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigMlItn
    * Codigos (PK) e Cidchaves (PK Fortyus) sao gerados aqui, nunca pelo
    * Form - getCodigos tem When=.F. no legado (campo sempre read-only).
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            *-- Transcrito do legado (Grupo_op.Click, Case 'INSERIR'):
            *-- pCod = Substr(Sys(2015),3,10) / Ativos With .T. / UsuIns + DatIns
            THIS.this_cCodigos   = SUBSTR(SYS(2015), 3, 10)
            THIS.this_cCidchaves = fUniqueIds()
            THIS.this_lAtivos    = .T.
            THIS.this_cUsuins    = ALLTRIM(gc_4c_UsuarioLogado)
            THIS.this_dDatins    = DATETIME()

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigMlItn (
                    anivfs, anivis, ativos, cadas, cemps, cepfs, cepis, cidades,
                    ckanis, ckcads, ckceps, ckcids, ckemps, ckests, ckfnoms, cknomes,
                    ckprofs, ckrsocs, cksexs, ckults, codigos, datalts, datins, demps,
                    descs, destis, espelhos, ests, faixafs, faixais, nomes, nregis,
                    opsexs, optceps, optnrs, optults, profs, rsocs, ults, usualts,
                    usuins, ckclass, cksituas, classifis, classifss, situas, ckregis,
                    cksitua, opsitua, regifs, regiis, situa, linhas, ckcivils, opanis,
                    ckdtents, dtents, cklinhas, tabufs, opcivis, bairs, ckbairs,
                    estados, unificas, ckvends, vends, cclaemp1s, cclaemp2s,
                    cgrpemp1s, cgrpemp2s, cidchaves, ckclagemps, ckidade, idadefs,
                    idadeis, opidade, cparents, ckdtatus, dtatus, opendes, cktlmk,
                    optlmk, ckncomp, ckultcom, dtultcom, ckpais, paises, ckmov,
                    datasf, datasi, dopes, endigual, mtipomovs, valosf, valosi,
                    ckconjuge, conjuge, ckpubls, cksegs, fpubls, codsegs
                )
                VALUES (
                    <<EscaparSQL(THIS.this_cAnivfs)>>, <<EscaparSQL(THIS.this_cAnivis)>>,
                    <<IIF(THIS.this_lAtivos, 1, 0)>>, <<EscaparSQL(THIS.this_cCadas)>>,
                    <<EscaparSQL(THIS.this_cCemps)>>, <<EscaparSQL(THIS.this_cCepfs)>>,
                    <<EscaparSQL(THIS.this_cCepis)>>, <<EscaparSQL(THIS.this_cCidades)>>,
                    <<IIF(THIS.this_lCkanis, 1, 0)>>, <<IIF(THIS.this_lCkcads, 1, 0)>>,
                    <<IIF(THIS.this_lCkceps, 1, 0)>>, <<IIF(THIS.this_lCkcids, 1, 0)>>,
                    <<IIF(THIS.this_lCkemps, 1, 0)>>, <<IIF(THIS.this_lCkests, 1, 0)>>,
                    <<IIF(THIS.this_lCkfnoms, 1, 0)>>, <<IIF(THIS.this_lCknomes, 1, 0)>>,
                    <<IIF(THIS.this_lCkprofs, 1, 0)>>, <<IIF(THIS.this_lCkrsocs, 1, 0)>>,
                    <<IIF(THIS.this_lCksexs, 1, 0)>>, <<IIF(THIS.this_lCkults, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cCodigos)>>, <<FormatarDataSQL(THIS.this_dDatalts)>>,
                    <<FormatarDataSQL(THIS.this_dDatins)>>, <<EscaparSQL(THIS.this_cDemps)>>,
                    <<EscaparSQL(THIS.this_cDescs)>>, <<FormatarNumeroSQL(THIS.this_nDestis, 0)>>,
                    <<EscaparSQL(THIS.this_cEspelhos)>>, <<EscaparSQL(THIS.this_cEsts)>>,
                    <<EscaparSQL(THIS.this_cFaixafs)>>, <<EscaparSQL(THIS.this_cFaixais)>>,
                    <<EscaparSQL(THIS.this_cNomes)>>, <<FormatarNumeroSQL(THIS.this_nNregis, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOpsexs, 0)>>, <<FormatarNumeroSQL(THIS.this_nOptceps, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOptnrs, 0)>>, <<FormatarNumeroSQL(THIS.this_nOptults, 0)>>,
                    <<EscaparSQL(THIS.this_cProfs)>>, <<EscaparSQL(THIS.this_cRsocs)>>,
                    <<FormatarDataSQL(THIS.this_dUlts)>>, <<EscaparSQL(THIS.this_cUsualts)>>,
                    <<EscaparSQL(THIS.this_cUsuins)>>, <<IIF(THIS.this_lCkclass, 1, 0)>>,
                    <<IIF(THIS.this_lCksituas, 1, 0)>>, <<EscaparSQL(THIS.this_cClassifis)>>,
                    <<EscaparSQL(THIS.this_cClassifss)>>, <<FormatarNumeroSQL(THIS.this_nSituas, 0)>>,
                    <<IIF(THIS.this_lCkregis, 1, 0)>>, <<IIF(THIS.this_lCksitua, 1, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOpsitua, 0)>>, <<EscaparSQL(THIS.this_cRegifs)>>,
                    <<EscaparSQL(THIS.this_cRegiis)>>, <<EscaparSQL(THIS.this_cSitua)>>,
                    <<EscaparSQL(THIS.this_cLinhas)>>, <<IIF(THIS.this_lCkcivils, 1, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOpanis, 0)>>, <<IIF(THIS.this_lCkdtents, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDtents)>>, <<IIF(THIS.this_lCklinhas, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cTabufs)>>, <<FormatarNumeroSQL(THIS.this_nOpcivis, 0)>>,
                    <<EscaparSQL(THIS.this_cBairs)>>, <<IIF(THIS.this_lCkbairs, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cEstados)>>,
                    <<IIF(EMPTY(THIS.this_cUnificas), "NULL", EscaparSQL(THIS.this_cUnificas))>>,
                    <<IIF(THIS.this_lCkvends, 1, 0)>>, <<EscaparSQL(THIS.this_cVends)>>,
                    <<IIF(EMPTY(THIS.this_cCclaemp1s), "NULL", EscaparSQL(THIS.this_cCclaemp1s))>>,
                    <<IIF(EMPTY(THIS.this_cCclaemp2s), "NULL", EscaparSQL(THIS.this_cCclaemp2s))>>,
                    <<IIF(EMPTY(THIS.this_cCgrpemp1s), "NULL", EscaparSQL(THIS.this_cCgrpemp1s))>>,
                    <<IIF(EMPTY(THIS.this_cCgrpemp2s), "NULL", EscaparSQL(THIS.this_cCgrpemp2s))>>,
                    <<EscaparSQL(THIS.this_cCidchaves)>>, <<IIF(THIS.this_lCkclagemps, 1, 0)>>,
                    <<IIF(THIS.this_lCkidade, 1, 0)>>, <<FormatarNumeroSQL(THIS.this_nIdadefs, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nIdadeis, 0)>>, <<FormatarNumeroSQL(THIS.this_nOpidade, 0)>>,
                    <<EscaparSQL(THIS.this_cCparents)>>, <<IIF(THIS.this_lCkdtatus, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDtatus)>>, <<FormatarNumeroSQL(THIS.this_nOpendes, 0)>>,
                    <<IIF(THIS.this_lCktlmk, 1, 0)>>, <<FormatarNumeroSQL(THIS.this_nOptlmk, 0)>>,
                    <<IIF(THIS.this_lCkncomp, 1, 0)>>, <<IIF(THIS.this_lCkultcom, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDtultcom)>>, <<IIF(THIS.this_lCkpais, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cPaises)>>, <<IIF(THIS.this_lCkmov, 1, 0)>>,
                    <<FormatarDataSQL(THIS.this_dDatasf)>>, <<FormatarDataSQL(THIS.this_dDatasi)>>,
                    <<EscaparSQL(THIS.this_cDopes)>>, <<FormatarNumeroSQL(THIS.this_nEndigual, 0)>>,
                    <<IIF(EMPTY(THIS.this_cMtipomovs), "NULL", EscaparSQL(THIS.this_cMtipomovs))>>,
                    <<FormatarNumeroSQL(THIS.this_nValosf, 2)>>, <<FormatarNumeroSQL(THIS.this_nValosi, 2)>>,
                    <<IIF(THIS.this_lCkconjuge, 1, 0)>>, <<EscaparSQL(THIS.this_cConjuge)>>,
                    <<IIF(THIS.this_lCkpubls, 1, 0)>>, <<IIF(THIS.this_lCksegs, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cFpubls)>>, <<EscaparSQL(THIS.this_cCodsegs)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigMlMlmBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigMlItn
    * cidchaves (PK Fortyus) NUNCA eh alterado apos o Inserir.
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cUsualts = ALLTRIM(gc_4c_UsuarioLogado)
            THIS.this_dDatalts = DATETIME()

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigMlItn
                SET anivfs     = <<EscaparSQL(THIS.this_cAnivfs)>>,
                    anivis      = <<EscaparSQL(THIS.this_cAnivis)>>,
                    ativos      = <<IIF(THIS.this_lAtivos, 1, 0)>>,
                    cadas       = <<EscaparSQL(THIS.this_cCadas)>>,
                    cemps       = <<EscaparSQL(THIS.this_cCemps)>>,
                    cepfs       = <<EscaparSQL(THIS.this_cCepfs)>>,
                    cepis       = <<EscaparSQL(THIS.this_cCepis)>>,
                    cidades     = <<EscaparSQL(THIS.this_cCidades)>>,
                    ckanis      = <<IIF(THIS.this_lCkanis, 1, 0)>>,
                    ckcads      = <<IIF(THIS.this_lCkcads, 1, 0)>>,
                    ckceps      = <<IIF(THIS.this_lCkceps, 1, 0)>>,
                    ckcids      = <<IIF(THIS.this_lCkcids, 1, 0)>>,
                    ckemps      = <<IIF(THIS.this_lCkemps, 1, 0)>>,
                    ckests      = <<IIF(THIS.this_lCkests, 1, 0)>>,
                    ckfnoms     = <<IIF(THIS.this_lCkfnoms, 1, 0)>>,
                    cknomes     = <<IIF(THIS.this_lCknomes, 1, 0)>>,
                    ckprofs     = <<IIF(THIS.this_lCkprofs, 1, 0)>>,
                    ckrsocs     = <<IIF(THIS.this_lCkrsocs, 1, 0)>>,
                    cksexs      = <<IIF(THIS.this_lCksexs, 1, 0)>>,
                    ckults      = <<IIF(THIS.this_lCkults, 1, 0)>>,
                    datalts     = <<FormatarDataSQL(THIS.this_dDatalts)>>,
                    datins      = <<FormatarDataSQL(THIS.this_dDatins)>>,
                    demps       = <<EscaparSQL(THIS.this_cDemps)>>,
                    descs       = <<EscaparSQL(THIS.this_cDescs)>>,
                    destis      = <<FormatarNumeroSQL(THIS.this_nDestis, 0)>>,
                    espelhos    = <<EscaparSQL(THIS.this_cEspelhos)>>,
                    ests        = <<EscaparSQL(THIS.this_cEsts)>>,
                    faixafs     = <<EscaparSQL(THIS.this_cFaixafs)>>,
                    faixais     = <<EscaparSQL(THIS.this_cFaixais)>>,
                    nomes       = <<EscaparSQL(THIS.this_cNomes)>>,
                    nregis      = <<FormatarNumeroSQL(THIS.this_nNregis, 0)>>,
                    opsexs      = <<FormatarNumeroSQL(THIS.this_nOpsexs, 0)>>,
                    optceps     = <<FormatarNumeroSQL(THIS.this_nOptceps, 0)>>,
                    optnrs      = <<FormatarNumeroSQL(THIS.this_nOptnrs, 0)>>,
                    optults     = <<FormatarNumeroSQL(THIS.this_nOptults, 0)>>,
                    profs       = <<EscaparSQL(THIS.this_cProfs)>>,
                    rsocs       = <<EscaparSQL(THIS.this_cRsocs)>>,
                    ults        = <<FormatarDataSQL(THIS.this_dUlts)>>,
                    usualts     = <<EscaparSQL(THIS.this_cUsualts)>>,
                    usuins      = <<EscaparSQL(THIS.this_cUsuins)>>,
                    ckclass     = <<IIF(THIS.this_lCkclass, 1, 0)>>,
                    cksituas    = <<IIF(THIS.this_lCksituas, 1, 0)>>,
                    classifis   = <<EscaparSQL(THIS.this_cClassifis)>>,
                    classifss   = <<EscaparSQL(THIS.this_cClassifss)>>,
                    situas      = <<FormatarNumeroSQL(THIS.this_nSituas, 0)>>,
                    ckregis     = <<IIF(THIS.this_lCkregis, 1, 0)>>,
                    cksitua     = <<IIF(THIS.this_lCksitua, 1, 0)>>,
                    opsitua     = <<FormatarNumeroSQL(THIS.this_nOpsitua, 0)>>,
                    regifs      = <<EscaparSQL(THIS.this_cRegifs)>>,
                    regiis      = <<EscaparSQL(THIS.this_cRegiis)>>,
                    situa       = <<EscaparSQL(THIS.this_cSitua)>>,
                    linhas      = <<EscaparSQL(THIS.this_cLinhas)>>,
                    ckcivils    = <<IIF(THIS.this_lCkcivils, 1, 0)>>,
                    opanis      = <<FormatarNumeroSQL(THIS.this_nOpanis, 0)>>,
                    ckdtents    = <<IIF(THIS.this_lCkdtents, 1, 0)>>,
                    dtents      = <<FormatarDataSQL(THIS.this_dDtents)>>,
                    cklinhas    = <<IIF(THIS.this_lCklinhas, 1, 0)>>,
                    tabufs      = <<EscaparSQL(THIS.this_cTabufs)>>,
                    opcivis     = <<FormatarNumeroSQL(THIS.this_nOpcivis, 0)>>,
                    bairs       = <<EscaparSQL(THIS.this_cBairs)>>,
                    ckbairs     = <<IIF(THIS.this_lCkbairs, 1, 0)>>,
                    estados     = <<EscaparSQL(THIS.this_cEstados)>>,
                    unificas    = <<IIF(EMPTY(THIS.this_cUnificas), "NULL", EscaparSQL(THIS.this_cUnificas))>>,
                    ckvends     = <<IIF(THIS.this_lCkvends, 1, 0)>>,
                    vends       = <<EscaparSQL(THIS.this_cVends)>>,
                    cclaemp1s   = <<IIF(EMPTY(THIS.this_cCclaemp1s), "NULL", EscaparSQL(THIS.this_cCclaemp1s))>>,
                    cclaemp2s   = <<IIF(EMPTY(THIS.this_cCclaemp2s), "NULL", EscaparSQL(THIS.this_cCclaemp2s))>>,
                    cgrpemp1s   = <<IIF(EMPTY(THIS.this_cCgrpemp1s), "NULL", EscaparSQL(THIS.this_cCgrpemp1s))>>,
                    cgrpemp2s   = <<IIF(EMPTY(THIS.this_cCgrpemp2s), "NULL", EscaparSQL(THIS.this_cCgrpemp2s))>>,
                    ckclagemps  = <<IIF(THIS.this_lCkclagemps, 1, 0)>>,
                    ckidade     = <<IIF(THIS.this_lCkidade, 1, 0)>>,
                    idadefs     = <<FormatarNumeroSQL(THIS.this_nIdadefs, 0)>>,
                    idadeis     = <<FormatarNumeroSQL(THIS.this_nIdadeis, 0)>>,
                    opidade     = <<FormatarNumeroSQL(THIS.this_nOpidade, 0)>>,
                    cparents    = <<EscaparSQL(THIS.this_cCparents)>>,
                    ckdtatus    = <<IIF(THIS.this_lCkdtatus, 1, 0)>>,
                    dtatus      = <<FormatarDataSQL(THIS.this_dDtatus)>>,
                    opendes     = <<FormatarNumeroSQL(THIS.this_nOpendes, 0)>>,
                    cktlmk      = <<IIF(THIS.this_lCktlmk, 1, 0)>>,
                    optlmk      = <<FormatarNumeroSQL(THIS.this_nOptlmk, 0)>>,
                    ckncomp     = <<IIF(THIS.this_lCkncomp, 1, 0)>>,
                    ckultcom    = <<IIF(THIS.this_lCkultcom, 1, 0)>>,
                    dtultcom    = <<FormatarDataSQL(THIS.this_dDtultcom)>>,
                    ckpais      = <<IIF(THIS.this_lCkpais, 1, 0)>>,
                    paises      = <<EscaparSQL(THIS.this_cPaises)>>,
                    ckmov       = <<IIF(THIS.this_lCkmov, 1, 0)>>,
                    datasf      = <<FormatarDataSQL(THIS.this_dDatasf)>>,
                    datasi      = <<FormatarDataSQL(THIS.this_dDatasi)>>,
                    dopes       = <<EscaparSQL(THIS.this_cDopes)>>,
                    endigual    = <<FormatarNumeroSQL(THIS.this_nEndigual, 0)>>,
                    mtipomovs   = <<IIF(EMPTY(THIS.this_cMtipomovs), "NULL", EscaparSQL(THIS.this_cMtipomovs))>>,
                    valosf      = <<FormatarNumeroSQL(THIS.this_nValosf, 2)>>,
                    valosi      = <<FormatarNumeroSQL(THIS.this_nValosi, 2)>>,
                    ckconjuge   = <<IIF(THIS.this_lCkconjuge, 1, 0)>>,
                    conjuge     = <<EscaparSQL(THIS.this_cConjuge)>>,
                    ckpubls     = <<IIF(THIS.this_lCkpubls, 1, 0)>>,
                    cksegs      = <<IIF(THIS.this_lCksegs, 1, 0)>>,
                    fpubls      = <<EscaparSQL(THIS.this_cFpubls)>>,
                    codsegs     = <<EscaparSQL(THIS.this_cCodsegs)>>
                WHERE codigos = <<EscaparSQL(THIS.this_cCodigos)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigMlMlmBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui registro de SigMlItn (e SigMlCab, se houver
    * lista resultante gerada - transcrito do legado, que exclui as duas
    * tabelas pelo mesmo Codigos dentro do mesmo metodo de exclusao)
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigMlItn WHERE codigos = " + EscaparSQL(THIS.this_cCodigos)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado < 0
                MostrarErro("Erro ao excluir filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                *-- Transcrito do legado (Delete From SigMlCab Where Codigos = ?pCod)
                loc_cSQL = "DELETE FROM SigMlCab WHERE codigos = " + EscaparSQL(THIS.this_cCodigos)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("DELETE")
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao excluir lista resultante do filtro:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "SigMlMlmBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Busca registros com filtro opcional
    * Retorna cursor_4c_Dados com codigos, descs, usuins, datins, nregis
    * (colunas exigidas pelo Grid da Lista - .pfSqlTabela(1).pColuna do legado)
    * Ordem igual ao legado (.AddCursor('SigMlItn', ..., 'DatIns, Codigos'))
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados (codigos C(10), descs C(30), usuins C(10), datins T, nregis N(8,0))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                loc_cSQL = "SELECT codigos, descs, usuins, datins, nregis FROM SigMlItn"

                IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
                    loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
                ENDIF

                loc_cSQL = loc_cSQL + " ORDER BY datins, codigos"

                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao buscar filtros de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, "SigMlMlmBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega registro pela chave primaria (codigos)
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT anivfs, anivis, ativos, cadas, cemps, cepfs, cepis, cidades,
                    ckanis, ckcads, ckceps, ckcids, ckemps, ckests, ckfnoms, cknomes,
                    ckprofs, ckrsocs, cksexs, ckults, codigos, datalts, datins, demps,
                    descs, destis, espelhos, ests, faixafs, faixais, nomes, nregis,
                    opsexs, optceps, optnrs, optults, profs, rsocs, ults, usualts,
                    usuins, ckclass, cksituas, classifis, classifss, situas, ckregis,
                    cksitua, opsitua, regifs, regiis, situa, linhas, ckcivils, opanis,
                    ckdtents, dtents, cklinhas, tabufs, opcivis, bairs, ckbairs,
                    estados, unificas, ckvends, vends, cclaemp1s, cclaemp2s,
                    cgrpemp1s, cgrpemp2s, cidchaves, ckclagemps, ckidade, idadefs,
                    idadeis, opidade, cparents, ckdtatus, dtatus, opendes, cktlmk,
                    optlmk, ckncomp, ckultcom, dtultcom, ckpais, paises, ckmov,
                    datasf, datasi, dopes, endigual, mtipomovs, valosf, valosi,
                    ckconjuge, conjuge, ckpubls, cksegs, fpubls, codsegs
                FROM SigMlItn
                WHERE codigos = <<EscaparSQL(par_cCodigo)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Carrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                    THIS.this_lNovoRegistro = .F.
                ELSE
                    MsgAviso("Filtro de mailing n" + CHR(227) + "o encontrado!")
                ENDIF

                IF USED("cursor_4c_Carrega")
                    USE IN cursor_4c_Carrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar filtro de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar:" + CHR(13) + loException.Message, "SigMlMlmBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
