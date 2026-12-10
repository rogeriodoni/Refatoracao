*====================================================================
* sigparamBO.prg
*
* Business Object para Formsigparam (Cadastro de Parametros do Sistema)
* Form OPERACIONAL - tela unica com 12 paginas que le/grava parametros
* globais do sistema, NAO um CRUD de lista de registros.
*
* Tabelas:
*   SigCdPam (alias legado SigParam) - parametros gerais
*   SigCdPaC (alias legado SigParaC) - parametros complementares
* As duas tabelas compartilham o mesmo valor de cidchaves (registro
* unico de configuracao). As propriedades abaixo foram extraidas de
* TODOS os ControlSource do codigo fonte original
* (tasks\task862\sigparam_form_codigo_fonte.txt), mais os campos
* lidos/gravados fora de ControlSource (Logos, ImgRels, CabRel,
* ConteudoGne, ConteudoDaruma, DiasEnts, etc. - ver Page.cmdGImg,
* mSalvarGne, mRecuperarDaruma e o metodo cmd_grupo.Click).
*
* Herda de: BusinessBase
*
* FASE 1/8: somente DEFINE CLASS + propriedades + Init(). Buscar(),
* CarregarDoCursor(), Inserir(), Atualizar() ficam para a Fase 2.
*====================================================================

DEFINE CLASS sigparamBO AS BusinessBase

    *-- Chave primaria compartilhada por SigCdPam e SigCdPaC (Fortyus cidchaves)
    this_cCidChaves      = "" && cidchaves char(20) - PK de SigCdPam e SigCdPaC (fUniqueIds)

    *-- Propriedades da entidade - tabela SigCdPam (alias legado SigParam)
    this_nAcertbals      = 0   && acertbals numeric(1,0)
    this_lAgcod          = .F. && agcod bit
    this_lAgcor          = .F. && agcor bit
    this_lAgemb          = .F. && agemb bit
    this_nAgrupemph      = 0   && agrupemph numeric(1,0)
    this_lAgtam          = .F. && agtam bit
    this_nAjhorzs        = 0   && ajhorzs numeric(3,0)
    this_nAjverts        = 0   && ajverts numeric(2,0)
    this_nAltpesas       = 0   && altpesas numeric(1,0)
    this_nAltqtdes       = 0   && altqtdes numeric(1,0)
    this_nArreds         = 0   && arreds numeric(4,2)
    this_nAutcomps       = 0   && autcomps numeric(1,0)
    this_nAzulfs         = 0   && azulfs numeric(7,4)
    this_nAzulis         = 0   && azulis numeric(7,4)
    this_nBaixas         = 0   && baixas numeric(1,0)
    this_nBalbits        = 0   && balbits numeric(2,0)
    this_lBalctrats      = .F. && balctrats bit
    this_nBalparids      = 0   && balparids numeric(2,0)
    this_nBalportas      = 0   && balportas numeric(1,0)
    this_cBaltppars      = ""  && baltppars char(1)
    this_nBalvelocs      = 0   && balvelocs numeric(5,0)
    this_lBloqcheqs      = .F. && bloqcheqs bit
    this_lBlqmemps       = .F. && blqmemps bit
    this_cCabrel         = ""  && cabrel text
    this_nCanccreds      = 0   && canccreds numeric(11,2)
    this_cCdchepents     = ""  && cdchepents char(200)
    this_cCdchepsais     = ""  && cdchepsais char(200)
    this_cCfis_int       = ""  && cfis_int char(10)
    this_cCgruestps      = ""  && cgruestps char(3)
    this_lChkdtbars      = .F. && chkdtbars bit
    this_lChkmins        = .F. && chkmins bit
    this_lChqlcreds      = .F. && chqlcreds bit
    this_nCodopers       = 0   && codopers numeric(1,0)
    this_nCodprods       = 0   && codprods numeric(2,0)
    this_nColetors       = 0   && coletors numeric(1,0)
    this_nComcargos      = 0   && comcargos numeric(1,0)
    this_cComcontas      = ""  && comcontas char(10)
    this_cComgrupos      = ""  && comgrupos char(10)
    this_nComiscvars     = 0   && comiscvars numeric(1,0)
    this_nComisdvars     = 0   && comisdvars numeric(1,0)
    this_nComlancas      = 0   && comlancas numeric(1,0)
    this_nCommetods      = 0   && commetods numeric(1,0)
    this_cCommoedas      = ""  && commoedas char(3)
    this_cConacertos     = ""  && conacertos char(10)
    this_cConcarts       = ""  && concarts char(10)
    this_cConconfs       = ""  && conconfs char(10)
    this_lCongvaces      = .F. && congvaces bit
    this_nConjconvs      = 0   && conjconvs numeric(1,0)
    this_cConreservs     = ""  && conreservs char(10)
    this_cContaests      = ""  && contaests char(10)
    this_cContajuros     = ""  && contajuros char(10)
    this_cContapags      = ""  && contapags char(10)
    this_cContapart      = ""  && contapart char(10)
    this_cContarecs      = ""  && contarecs char(10)
    this_cContas         = ""  && contas char(10)
    this_cCtdrcons       = ""  && ctdrcons char(20)
    this_cCtomos         = ""  && ctomos char(10)
    this_cCtpadccs       = ""  && ctpadccs char(10)
    this_cCunippads      = ""  && cunippads char(3)
    this_cCunis          = ""  && cunis char(3)
    this_cDesmontas      = ""  && desmontas char(20)
    this_nDiafs          = 0   && diafs numeric(2,0)
    this_nDiais          = 0   && diais numeric(2,0)
    this_nDiasproces     = 0   && diasproces numeric(4,0)
    this_nDiflancs       = 0   && diflancs numeric(4,2)
    this_nDifpesags      = 0   && difpesags numeric(4,2)
    this_cDigprods       = ""  && digprods char(1)
    this_cDiramex        = ""  && diramex char(80)
    this_cDircard        = ""  && dircard char(80)
    this_cDircontabv     = ""  && dircontabv char(80)
    this_cDirfolha       = ""  && dirfolha char(80)
    this_cDirimports     = ""  && dirimports char(254)
    this_cDirlivrosv     = ""  && dirlivrosv char(80)
    this_cDirponto       = ""  && dirponto char(80)
    this_cDirremots      = ""  && dirremots char(30)
    this_cDirsitef       = ""  && dirsitef char(80)
    this_cDirvisa        = ""  && dirvisa char(80)
    this_cDivops         = ""  && divops char(20)
    this_cDopbxests      = ""  && dopbxests char(20)
    this_cDopcomps       = ""  && dopcomps char(20)
    this_cDopebals       = ""  && dopebals char(20)
    this_cDopecitens     = ""  && dopecitens char(20)
    this_cDopemphs       = ""  && dopemphs char(20)
    this_cDopentaus      = ""  && dopentaus char(20)
    this_cDopentauts     = ""  && dopentauts char(20)
    this_cDopenvels      = ""  && dopenvels char(20)
    this_cDopes          = ""  && dopes char(20)
    this_cDoppecf2s      = ""  && doppecf2s char(20)
    this_cDoppecfs       = ""  && doppecfs char(20)
    this_cDoppedcs       = ""  && doppedcs char(20)
    this_cDopppads       = ""  && dopppads char(20)
    this_cDoppservs      = ""  && doppservs char(20)
    this_cDopreqcs       = ""  && dopreqcs char(20)
    this_cDopservs       = ""  && dopservs char(20)
    this_cDoptrfcps      = ""  && doptrfcps char(20)
    this_cDrivets        = ""  && drivets char(30)
    this_nEmltptable     = 0   && emltptable numeric(1,0)
    this_cEmpmasters     = ""  && empmasters char(3)
    this_cEspecie_in     = ""  && especie_in char(5)
    this_nGesind         = 0   && gesind numeric(1,0)
    this_nGlobautos      = 0   && globautos numeric(1,0)
    this_cGrdrcons       = ""  && grdrcons char(20)
    this_cGrpadats       = ""  && grpadats char(10)
    this_cGrpadclis      = ""  && grpadclis char(10)
    this_cGrpadfors      = ""  && grpadfors char(10)
    this_cGrpadmsts      = ""  && grpadmsts char(10)
    this_cGrpadpes       = ""  && grpadpes char(10)
    this_cGrpadresps     = ""  && grpadresps char(10)
    this_cGrpadvens      = ""  && grpadvens char(10)
    this_cGrpmos         = ""  && grpmos char(10)
    this_cGrpsedexs      = ""  && grpsedexs char(3)
    this_cGrpurifics     = ""  && grpurifics char(10)
    this_cGrrateios      = ""  && grrateios char(10)
    this_cGrtrans        = ""  && grtrans char(10)
    this_cGruacertos     = ""  && gruacertos char(10)
    this_cGrucarts       = ""  && grucarts char(10)
    this_cGruconfs       = ""  && gruconfs char(10)
    this_cGrupoccbs      = ""  && grupoccbs char(10)
    this_cGrupoests      = ""  && grupoests char(10)
    this_cGrupojuros     = ""  && grupojuros char(10)
    this_cGrupopags      = ""  && grupopags char(10)
    this_cGrupopart      = ""  && grupopart char(20)
    this_cGruporecs      = ""  && gruporecs char(10)
    this_cGrupos         = ""  && grupos char(10)
    this_cGrureservs     = ""  && grureservs char(10)
    this_nHabcors        = 0   && habcors numeric(1,0)
    this_nHabembs        = 0   && habembs numeric(1,0)
    this_nHabtams        = 0   && habtams numeric(1,0)
    this_nHabtifs        = 0   && habtifs numeric(1,0)
    this_nHabtras        = 0   && habtras numeric(1,0)
    this_cHists          = ""  && hists char(30)
    this_cImgrels        = ""  && imgrels text
    this_nImpcheqs       = 0   && impcheqs numeric(1,0)
    this_nImpetis        = 0   && impetis numeric(1,0)
    this_nJurocarts      = 0   && jurocarts numeric(1,0)
    this_lLiblcreds      = .F. && liblcreds bit
    this_nLibobss        = 0   && libobss numeric(1,0)
    this_nLimvalits      = 0   && limvalits numeric(11,2)
    this_cLogos          = ""  && logos text
    this_nLogtrans       = 0   && logtrans numeric(1,0)
    this_nMarkupcvs      = 0   && markupcvs numeric(9,6)
    this_nMascnums       = 0   && mascnums numeric(1,0)
    this_nMatpetqs       = 0   && matpetqs numeric(1,0)
    this_cMoeccbs        = ""  && moeccbs char(3)
    this_cMoecentral     = ""  && moecentral char(3)
    this_cMoecents       = ""  && moecents char(3)
    this_cMoedacheqs     = ""  && moedacheqs char(3)
    this_cMoedaps        = ""  && moedaps char(3)
    this_cMoedetqs       = ""  && moedetqs char(3)
    this_cMoelimes       = ""  && moelimes char(3)
    this_cMoemetals      = ""  && moemetals char(3)
    this_cMoemos         = ""  && moemos char(3)
    this_cMoepadvens     = ""  && moepadvens char(3)
    this_nMudahists      = 0   && mudahists numeric(1,0)
    this_nNcasas         = 0   && ncasas numeric(1,0)
    this_nNcchequeps     = 0   && ncchequeps numeric(1,0)
    this_nNdeslv         = 0   && ndeslv numeric(4,2)
    this_nNdocks         = 0   && ndocks numeric(1,0)
    this_nNmaximpeti     = 0   && nmaximpeti numeric(1,0)
    this_nNmaxtpetis     = 0   && nmaxtpetis numeric(1,0)
    this_nNminpont       = 0   && nminpont int
    this_nNnfftcls       = 0   && nnfftcls numeric(9,4)
    this_nNnfftlns       = 0   && nnfftlns numeric(9,4)
    this_nNtmpapps       = 0   && ntmpapps numeric(2,0)
    this_nNtmpchks       = 0   && ntmpchks numeric(2,0)
    this_cNumips         = ""  && numips char(15)
    this_nNviaprots      = 0   && nviaprots numeric(2,0)
    this_nOcoetiqs       = 0   && ocoetiqs numeric(1,0)
    this_cOpconfors      = ""  && opconfors char(20)
    this_cOpconrclis     = ""  && opconrclis char(20)
    this_cOpconrfors     = ""  && opconrfors char(20)
    this_cOpconsers      = ""  && opconsers char(20)
    this_cOpconsljs      = ""  && opconsljs char(20)
    this_cOpdevols       = ""  && opdevols char(20)
    this_nOppends        = 0   && oppends numeric(2,0)
    this_nOprepos        = 0   && oprepos numeric(2,0)
    this_cOpvendas       = ""  && opvendas char(20)
    this_cOuros          = ""  && ouros char(14)
    this_nPdvcchqs       = 0   && pdvcchqs numeric(1,0)
    this_lPerlocals      = .F. && perlocals bit
    this_nPesoetqs       = 0   && pesoetqs numeric(1,0)
    this_nPmetals        = 0   && pmetals numeric(5,3)
    this_nPrevprods      = 0   && prevprods numeric(4,0)
    this_nProdfis        = 0   && prodfis numeric(1,0)
    this_cPrvendas       = ""  && prvendas char(1)
    this_nReffetqs       = 0   && reffetqs numeric(1,0)
    this_nRepos          = 0   && repos numeric(1,0)
    this_nRescartao      = 0   && rescartao numeric(1,0)
    this_nRescheque      = 0   && rescheque numeric(1,0)
    this_nResconta       = 0   && resconta numeric(1,0)
    this_nResforma       = 0   && resforma numeric(1,0)
    this_nResimps        = 0   && resimps numeric(1,0)
    this_nReslanca       = 0   && reslanca numeric(1,0)
    this_nReslanfor      = 0   && reslanfor numeric(1,0)
    this_nResqtdes       = 0   && resqtdes numeric(1,0)
    this_nResvende       = 0   && resvende numeric(1,0)
    this_nSerasas        = 0   && serasas numeric(1,0)
    this_cSerie_int      = ""  && serie_int char(3)
    this_nSinals         = 0   && sinals numeric(1,0)
    this_nSistef         = 0   && sistef numeric(1,0)
    this_cSituas         = ""  && situas char(3)
    this_nTipoestos      = 0   && tipoestos numeric(1,0)
    this_nTipoetqs       = 0   && tipoetqs numeric(1,0)
    this_nTopes          = 0   && topes numeric(2,0)
    this_nTpcbars        = 0   && tpcbars numeric(1,0)
    this_nTpcongs        = 0   && tpcongs numeric(1,0)
    this_nTpetipads      = 0   && tpetipads numeric(3,0)
    this_nTphists        = 0   && tphists numeric(1,0)
    this_cTpinstalas     = ""  && tpinstalas char(1)
    this_cTplechqs       = ""  && tplechqs char(1)
    this_cTpopentaus     = ""  && tpopentaus char(15)
    this_cTpourexps      = ""  && tpourexps char(15)
    this_nTppesas        = 0   && tppesas numeric(1,0)
    this_nTpprecos       = 0   && tpprecos numeric(1,0)
    this_cTptrans        = ""  && tptrans char(6)
    this_cTransfencs     = ""  && transfencs char(20)
    this_cTransfres      = ""  && transfres char(20)
    this_nUnidetqs       = 0   && unidetqs numeric(1,0)
    this_nValdevs        = 0   && valdevs numeric(5,0)
    this_cVendnts        = ""  && vendnts char(10)
    this_nVerdefs        = 0   && verdefs numeric(7,4)
    this_nVerdeis        = 0   && verdeis numeric(7,4)
    this_nVermefs        = 0   && vermefs numeric(7,4)
    this_nVermeis        = 0   && vermeis numeric(7,4)
    this_nViacarta       = 0   && viacarta numeric(3,0)

    *-- Propriedades da entidade - tabela SigCdPaC (alias legado SigParaC)
    this_nAcebals        = 0   && acebals numeric(1,0)
    this_lAcroppds       = .F. && acroppds bit
    this_nAgregaods      = 0   && agregaods numeric(1,0)
    this_nAgrupreqs      = 0   && agrupreqs numeric(1,0)
    this_nAjdens         = 0   && ajdens numeric(2,0)
    this_nAjvelos        = 0   && ajvelos numeric(1,0)
    this_nAudmov         = 0   && audmov numeric(1,0)
    this_nBarindivs      = 0   && barindivs numeric(1,0)
    this_nBlqtits        = 0   && blqtits numeric(1,0)
    this_nBonifics       = 0   && bonifics numeric(5,2)
    this_cBrilhantes     = ""  && brilhantes char(14)
    this_nBxods          = 0   && bxods numeric(1,0)
    this_nCalcbipis      = 0   && calcbipis numeric(1,0)
    this_nCalccustos     = 0   && calccustos numeric(1,0)
    this_nCalccusts      = 0   && calccusts numeric(1,0)
    this_nCanaudits      = 0   && canaudits numeric(1,0)
    this_nCasas          = 0   && casas numeric(1,0)
    this_cCdirctp1s      = ""  && cdirctp1s char(64)
    this_cCdirctp2s      = ""  && cdirctp2s char(64)
    this_cCdirexpi       = ""  && cdirexpi char(100)
    this_cCdirhcards     = ""  && cdirhcards char(128)
    this_nCfghisics      = 0   && cfghisics numeric(1,0)
    this_cCgrucfxs       = ""  && cgrucfxs char(3)
    this_nChkfp          = 0   && chkfp numeric(1,0)
    this_nChkmarkups     = 0   && chkmarkups numeric(1,0)
    this_nChkopncsh      = 0   && chkopncsh numeric(1,0) - AUSENTE de docs\schema.sql, confirmar INFORMATION_SCHEMA antes da Fase 2 (regra #14/#45)
    this_cCifcnpjs       = ""  && cifcnpjs char(14)
    this_cCifconts       = ""  && cifconts char(30)
    this_cCifendes       = ""  && cifendes char(60)
    this_cCifexes        = ""  && cifexes char(20)
    this_cCifies         = ""  && cifies char(14)
    this_cCifims         = ""  && cifims char(14)
    this_cCiflinha1s     = ""  && ciflinha1s char(42)
    this_cCiflinha2s     = ""  && ciflinha2s char(42)
    this_cCifnlaudos     = ""  && cifnlaudos char(20)
    this_cCifnmapls      = ""  && cifnmapls char(40)
    this_cCifnmsofts     = ""  && cifnmsofts char(40)
    this_cCifnumapls     = ""  && cifnumapls char(2)
    this_cCiftels        = ""  && ciftels char(20)
    this_cCifvrsofts     = ""  && cifvrsofts char(10)
    this_nClockecfs      = 0   && clockecfs numeric(4,0)
    this_cConcmvs        = ""  && concmvs char(10)
    this_nConsscpf       = 0   && consscpf numeric(1,0)
    this_cContars        = ""  && contars char(10)
    this_cConteudodaruma = ""  && conteudodaruma text
    this_cConteudogne    = ""  && conteudogne text
    this_cContran        = ""  && contran char(10)
    this_nCpfgrpdpl      = 0   && cpfgrpdpl numeric(1,0) - AUSENTE de docs\schema.sql, confirmar INFORMATION_SCHEMA antes da Fase 2 (regra #14/#45)
    this_nCproeqs        = 0   && cproeqs numeric(1,0)
    this_cCprxcpts       = ""  && cprxcpts char(30)
    this_cCsencpts       = ""  && csencpts char(15)
    this_cCsenprxs       = ""  && csenprxs char(20)
    this_cCtvendacs      = ""  && ctvendacs char(10)
    this_cCusucpts       = ""  && cusucpts char(15)
    this_cCusuprxs       = ""  && cusuprxs char(20)
    this_cCverblibs      = ""  && cverblibs char(8)
    this_cCvercoteps     = ""  && cvercoteps char(15)
    this_cCvererpafs     = ""  && cvererpafs char(4)
    this_nDdcongps       = 0   && ddcongps numeric(4,0)
    this_cDiasents       = ""  && diasents char(10)
    this_cDircat44       = ""  && dircat44 char(100)
    this_cDirdaruma      = ""  && dirdaruma char(100)
    this_cDirempcp       = ""  && dirempcp char(3)
    this_cDirempms       = ""  && dirempms char(10)
    this_cDirexpms       = ""  && direxpms char(100)
    this_cDirexports     = ""  && direxports char(60)
    this_cDirexpsdfs     = ""  && direxpsdfs char(200)
    this_cDirgne         = ""  && dirgne char(100)
    this_cDirintbis      = ""  && dirintbis char(200)
    this_cDirnfp         = ""  && dirnfp char(100)
    this_cDirrecams      = ""  && dirrecams char(200)
    this_cDirrecsp       = ""  && dirrecsp char(200)
    this_cDirresta       = ""  && dirresta char(80)
    this_cDirrps         = ""  && dirrps char(80)
    this_cDopaceped      = ""  && dopaceped char(20) - AUSENTE de docs\schema.sql, confirmar INFORMATION_SCHEMA antes da Fase 2 (regra #14/#45)
    this_cDopcortam      = ""  && dopcortam char(20)
    this_cDopecomm       = ""  && dopecomm char(20)
    this_cDopests        = ""  && dopests char(20)
    this_cDopetiqs       = ""  && dopetiqs char(20)
    this_cDopimpplan     = ""  && dopimpplan char(20)
    this_cDoppedcon      = ""  && doppedcon char(20)
    this_cDoprbt         = ""  && doprbt char(20)
    this_cDoptrfped      = ""  && doptrfped char(20)
    this_cDopzers        = ""  && dopzers char(20)
    this_cDspdirarqs     = ""  && dspdirarqs char(100)
    this_cDspdirftp      = ""  && dspdirftp char(100)
    this_cDspftp         = ""  && dspftp char(100)
    this_cDspsenftp      = ""  && dspsenftp char(30)
    this_cDspusuftp      = ""  && dspusuftp char(30)
    this_nEstmins        = 0   && estmins numeric(1,0)
    this_nEtiqzeros      = 0   && etiqzeros numeric(1,0)
    this_nEtqendfix      = 0   && etqendfix numeric(1,0) - AUSENTE de docs\schema.sql, confirmar INFORMATION_SCHEMA antes da Fase 2 (regra #14/#45)
    this_nEtqseps        = 0   && etqseps numeric(1,0)
    this_nExiblogos      = 0   && exiblogos numeric(1,0)
    this_nFatmasters     = 0   && fatmasters numeric(11,2)
    this_nFatorbarra     = 0   && fatorbarra numeric(1,0)
    this_cFtabelas       = ""  && ftabelas char(10)
    this_nGdmimvs        = 0   && gdmimvs numeric(1,0)
    this_nGerpcps        = 0   && gerpcps numeric(1,0)
    this_cGrucmvs        = ""  && grucmvs char(10)
    this_cGrutran        = ""  && grutran char(10)
    this_nIapgrcs        = 0   && iapgrcs numeric(1,0)
    this_nInibescs       = 0   && inibescs numeric(1,0)
    this_nIportaprxs     = 0   && iportaprxs numeric(6,0)
    this_nItiras         = 0   && itiras numeric(1,0)
    this_nLensenha       = 0   && lensenha numeric(2,0)
    this_nLibtremps      = 0   && libtremps numeric(1,0)
    this_nListacli       = 0   && listacli numeric(1,0)
    this_nLogetiqs       = 0   && logetiqs numeric(1,0)
    this_nLogopncsh      = 0   && logopncsh numeric(1,0) - AUSENTE de docs\schema.sql, confirmar INFORMATION_SCHEMA antes da Fase 2 (regra #14/#45)
    this_nLstprors       = 0   && lstprors numeric(1,0)
    this_cMatprincs      = ""  && matprincs char(14)
    this_cMatsec         = ""  && matsec char(14)
    this_nMaximagens     = 0   && maximagens numeric(6,0)
    this_nMespends       = 0   && mespends numeric(3,0)
    this_nMesvencs       = 0   && mesvencs numeric(2,0)
    this_nMmvencs        = 0   && mmvencs numeric(2,0)
    this_cMoemasters     = ""  && moemasters char(3)
    this_nMovautos       = 0   && movautos numeric(1,0)
    this_nMovopevs       = 0   && movopevs numeric(1,0)
    this_nNblosenhas     = 0   && nblosenhas numeric(2,0)
    this_nNchkfols       = 0   && nchkfols numeric(1,0)
    this_nNchksubgrs     = 0   && nchksubgrs numeric(1,0)
    this_nNcustmzers     = 0   && ncustmzers numeric(10,0)
    this_nNdfechas       = 0   && ndfechas numeric(1,0)
    this_nNdiasenhas     = 0   && ndiasenhas numeric(3,0)
    this_nNestmins       = 0   && nestmins numeric(1,0)
    this_nNfambiente     = 0   && nfambiente numeric(1,0)
    this_nNfhverao       = 0   && nfhverao numeric(1,0)
    this_nNifdecvals     = 0   && nifdecvals int
    this_nNjpgpdfs       = 0   && njpgpdfs int
    this_nNlargimgs      = 0   && nlargimgs numeric(6,0)
    this_nNmeses         = 0   && nmeses numeric(2,0)
    this_nNrlocsorts     = 0   && nrlocsorts numeric(1,0)
    this_nNtensenhas     = 0   && ntensenhas numeric(2,0)
    this_nNtmpcis        = 0   && ntmpcis int
    this_nNtpdecs        = 0   && ntpdecs numeric(1,0)
    this_nNufexs         = 0   && nufexs int
    this_nNufobrigs      = 0   && nufobrigs int
    this_nObsaudts       = 0   && obsaudts numeric(1,0)
    this_nObsemail       = 0   && obsemail numeric(3,0)
    this_cOpecmvs        = ""  && opecmvs char(20)
    this_cOppdcompra     = ""  && oppdcompra char(20)
    this_nOpzers         = 0   && opzers numeric(1,0)
    this_nOrdcongps      = 0   && ordcongps numeric(1,0)
    this_nPafecfs        = 0   && pafecfs numeric(1,0)
    this_nPercomis       = 0   && percomis numeric(5,2)
    this_nPerfiltros     = 0   && perfiltros numeric(3,0)
    this_nPesmedmtpr     = 0   && pesmedmtpr numeric(1,0)
    this_nPjuros         = 0   && pjuros numeric(4,2)
    this_nPmulta         = 0   && pmulta numeric(4,2)
    this_nQdiascar       = 0   && qdiascar numeric(2,0)
    this_nQtdgers        = 0   && qtdgers numeric(2,0)
    this_nQtdias         = 0   && qtdias numeric(2,0)
    this_nQtdmarpar      = 0   && qtdmarpar numeric(2,0)
    this_nQtprdts        = 0   && qtprdts numeric(5,0)
    this_nReccart        = 0   && reccart numeric(1,0)
    this_nResvdets       = 0   && resvdets numeric(1,0)
    this_nRinvcus        = 0   && rinvcus numeric(1,0)
    this_cRinvemp        = ""  && rinvemp char(3)
    this_nRinvicm        = 0   && rinvicm numeric(1,0)
    this_nRinvmed        = 0   && rinvmed numeric(1,0)
    this_nRinvneg        = 0   && rinvneg numeric(1,0)
    this_nRinvp3p        = 0   && rinvp3p numeric(1,0)
    this_nRinvpep        = 0   && rinvpep numeric(1,0)
    this_nRinvpos        = 0   && rinvpos numeric(1,0)
    this_nRinvpp3        = 0   && rinvpp3 numeric(1,0)
    this_nRinvpro        = 0   && rinvpro numeric(1,0)
    this_nRinvpsi        = 0   && rinvpsi numeric(1,0)
    this_nRinvuep        = 0   && rinvuep numeric(1,0)
    this_nRinvven        = 0   && rinvven numeric(1,0)
    this_nSacgdus        = 0   && sacgdus numeric(1,0)
    this_nSemeqs         = 0   && semeqs numeric(1,0)
    this_lSenhdemps      = .F. && senhdemps bit
    this_cSgrus          = ""  && sgrus char(6)
    this_cSigkeys        = ""  && sigkeys char(3)
    this_cTitopca        = ""  && titopca char(6)
    this_cTitopcn        = ""  && titopcn char(6)
    this_cTitopcs        = ""  && titopcs char(6)
    this_cTpfatps        = ""  && tpfatps char(3)
    this_nTpopdevs       = 0   && tpopdevs numeric(2,0)
    this_nTpopfats       = 0   && tpopfats numeric(2,0)
    this_nUnidims        = 0   && unidims numeric(1,0)
    this_nUnihists       = 0   && unihists numeric(1,0)
    this_nValmininvs     = 0   && valmininvs numeric(6,2)
    this_cVersitefs      = ""  && versitefs char(10)
    this_nVlrminpar      = 0   && vlrminpar numeric(11,2)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()

        *-- CRITICO: Usar nomes CORRETOS das propriedades herdadas
        *-- Tabela principal do registro unico de parametros do sistema.
        *-- SigCdPaC (parametros complementares) e carregada/gravada junto
        *-- com SigCdPam pelo mesmo cidchaves - ver CarregarDoCursor/Inserir/
        *-- Atualizar na Fase 2.
        THIS.this_cTabela     = "SigCdPam"
        THIS.this_cCampoChave = "cidchaves"

        RETURN .T.
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - cidchaves eh a PK compartilhada por SigCdPam
    * e SigCdPaC. Usada por RegistrarAuditoria (chamado de dentro de
    * Inserir/Atualizar, nunca de fora do BO).
    *====================================================================
    FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega as propriedades do BO a partir de um
    * cursor unico com as colunas de SigCdPam e SigCdPaC juntas (join
    * pelo cidchaves compartilhado, montado pelo caller em CarregarPorCodigo
    * /Buscar). REGRA CRITICA: SELECT (par_cAliasCursor) antes de acessar
    * os campos. REGRA CRITICA: TratarNulo recebe o VALOR padrao do tipo
    * da coluna (nunca um codigo de tipo "C"/"N"/"L") - "" para char/text,
    * 0 para numeric/int, .F. para bit.
    *
    * As colunas chkopncsh, cpfgrpdpl, dopaceped, etqendfix e logopncsh
    * (controles da tela) NAO existem em SigCdPaC (confirmado contra
    * docs\schema.sql) - as properties correspondentes ficam com o valor
    * default do Init, sem leitura de banco (regra #14).
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                THIS.this_cCidChaves  = TratarNulo(cidchaves, "")

                *-- SigCdPam (alias legado SigParam)
                THIS.this_nAcertbals  = TratarNulo(acertbals, 0)
                THIS.this_lAgcod      = TratarNulo(agcod, .F.)
                THIS.this_lAgcor      = TratarNulo(agcor, .F.)
                THIS.this_lAgemb      = TratarNulo(agemb, .F.)
                THIS.this_nAgrupemph  = TratarNulo(agrupemph, 0)
                THIS.this_lAgtam      = TratarNulo(agtam, .F.)
                THIS.this_nAjhorzs    = TratarNulo(ajhorzs, 0)
                THIS.this_nAjverts    = TratarNulo(ajverts, 0)
                THIS.this_nAltpesas   = TratarNulo(altpesas, 0)
                THIS.this_nAltqtdes   = TratarNulo(altqtdes, 0)
                THIS.this_nArreds     = TratarNulo(arreds, 0)
                THIS.this_nAutcomps   = TratarNulo(autcomps, 0)
                THIS.this_nAzulfs     = TratarNulo(azulfs, 0)
                THIS.this_nAzulis     = TratarNulo(azulis, 0)
                THIS.this_nBaixas     = TratarNulo(baixas, 0)
                THIS.this_nBalbits    = TratarNulo(balbits, 0)
                THIS.this_lBalctrats  = TratarNulo(balctrats, .F.)
                THIS.this_nBalparids  = TratarNulo(balparids, 0)
                THIS.this_nBalportas  = TratarNulo(balportas, 0)
                THIS.this_cBaltppars  = TratarNulo(baltppars, "")
                THIS.this_nBalvelocs  = TratarNulo(balvelocs, 0)
                THIS.this_lBloqcheqs  = TratarNulo(bloqcheqs, .F.)
                THIS.this_lBlqmemps   = TratarNulo(blqmemps, .F.)
                THIS.this_cCabrel     = TratarNulo(cabrel, "")
                THIS.this_nCanccreds  = TratarNulo(canccreds, 0)
                THIS.this_cCdchepents = TratarNulo(cdchepents, "")
                THIS.this_cCdchepsais = TratarNulo(cdchepsais, "")
                THIS.this_cCfis_int   = TratarNulo(cfis_int, "")
                THIS.this_cCgruestps  = TratarNulo(cgruestps, "")
                THIS.this_lChkdtbars  = TratarNulo(chkdtbars, .F.)
                THIS.this_lChkmins    = TratarNulo(chkmins, .F.)
                THIS.this_lChqlcreds  = TratarNulo(chqlcreds, .F.)
                THIS.this_nCodopers   = TratarNulo(codopers, 0)
                THIS.this_nCodprods   = TratarNulo(codprods, 0)
                THIS.this_nColetors   = TratarNulo(coletors, 0)
                THIS.this_nComcargos  = TratarNulo(comcargos, 0)
                THIS.this_cComcontas  = TratarNulo(comcontas, "")
                THIS.this_cComgrupos  = TratarNulo(comgrupos, "")
                THIS.this_nComiscvars = TratarNulo(comiscvars, 0)
                THIS.this_nComisdvars = TratarNulo(comisdvars, 0)
                THIS.this_nComlancas  = TratarNulo(comlancas, 0)
                THIS.this_nCommetods  = TratarNulo(commetods, 0)
                THIS.this_cCommoedas  = TratarNulo(commoedas, "")
                THIS.this_cConacertos = TratarNulo(conacertos, "")
                THIS.this_cConcarts   = TratarNulo(concarts, "")
                THIS.this_cConconfs   = TratarNulo(conconfs, "")
                THIS.this_lCongvaces  = TratarNulo(congvaces, .F.)
                THIS.this_nConjconvs  = TratarNulo(conjconvs, 0)
                THIS.this_cConreservs = TratarNulo(conreservs, "")
                THIS.this_cContaests  = TratarNulo(contaests, "")
                THIS.this_cContajuros = TratarNulo(contajuros, "")
                THIS.this_cContapags  = TratarNulo(contapags, "")
                THIS.this_cContapart  = TratarNulo(contapart, "")
                THIS.this_cContarecs  = TratarNulo(contarecs, "")
                THIS.this_cContas     = TratarNulo(contas, "")
                THIS.this_cCtdrcons   = TratarNulo(ctdrcons, "")
                THIS.this_cCtomos     = TratarNulo(ctomos, "")
                THIS.this_cCtpadccs   = TratarNulo(ctpadccs, "")
                THIS.this_cCunippads  = TratarNulo(cunippads, "")
                THIS.this_cCunis      = TratarNulo(cunis, "")
                THIS.this_cDesmontas  = TratarNulo(desmontas, "")
                THIS.this_nDiafs      = TratarNulo(diafs, 0)
                THIS.this_nDiais      = TratarNulo(diais, 0)
                THIS.this_nDiasproces = TratarNulo(diasproces, 0)
                THIS.this_nDiflancs   = TratarNulo(diflancs, 0)
                THIS.this_nDifpesags  = TratarNulo(difpesags, 0)
                THIS.this_cDigprods   = TratarNulo(digprods, "")
                THIS.this_cDiramex    = TratarNulo(diramex, "")
                THIS.this_cDircard    = TratarNulo(dircard, "")
                THIS.this_cDircontabv = TratarNulo(dircontabv, "")
                THIS.this_cDirfolha   = TratarNulo(dirfolha, "")
                THIS.this_cDirimports = TratarNulo(dirimports, "")
                THIS.this_cDirlivrosv = TratarNulo(dirlivrosv, "")
                THIS.this_cDirponto   = TratarNulo(dirponto, "")
                THIS.this_cDirremots  = TratarNulo(dirremots, "")
                THIS.this_cDirsitef   = TratarNulo(dirsitef, "")
                THIS.this_cDirvisa    = TratarNulo(dirvisa, "")
                THIS.this_cDivops     = TratarNulo(divops, "")
                THIS.this_cDopbxests  = TratarNulo(dopbxests, "")
                THIS.this_cDopcomps   = TratarNulo(dopcomps, "")
                THIS.this_cDopebals   = TratarNulo(dopebals, "")
                THIS.this_cDopecitens = TratarNulo(dopecitens, "")
                THIS.this_cDopemphs   = TratarNulo(dopemphs, "")
                THIS.this_cDopentaus  = TratarNulo(dopentaus, "")
                THIS.this_cDopentauts = TratarNulo(dopentauts, "")
                THIS.this_cDopenvels  = TratarNulo(dopenvels, "")
                THIS.this_cDopes      = TratarNulo(dopes, "")
                THIS.this_cDoppecf2s  = TratarNulo(doppecf2s, "")
                THIS.this_cDoppecfs   = TratarNulo(doppecfs, "")
                THIS.this_cDoppedcs   = TratarNulo(doppedcs, "")
                THIS.this_cDopppads   = TratarNulo(dopppads, "")
                THIS.this_cDoppservs  = TratarNulo(doppservs, "")
                THIS.this_cDopreqcs   = TratarNulo(dopreqcs, "")
                THIS.this_cDopservs   = TratarNulo(dopservs, "")
                THIS.this_cDoptrfcps  = TratarNulo(doptrfcps, "")
                THIS.this_cDrivets    = TratarNulo(drivets, "")
                THIS.this_nEmltptable = TratarNulo(emltptable, 0)
                THIS.this_cEmpmasters = TratarNulo(empmasters, "")
                THIS.this_cEspecie_in = TratarNulo(especie_in, "")
                THIS.this_nGesind     = TratarNulo(gesind, 0)
                THIS.this_nGlobautos  = TratarNulo(globautos, 0)
                THIS.this_cGrdrcons   = TratarNulo(grdrcons, "")
                THIS.this_cGrpadats   = TratarNulo(grpadats, "")
                THIS.this_cGrpadclis  = TratarNulo(grpadclis, "")
                THIS.this_cGrpadfors  = TratarNulo(grpadfors, "")
                THIS.this_cGrpadmsts  = TratarNulo(grpadmsts, "")
                THIS.this_cGrpadpes   = TratarNulo(grpadpes, "")
                THIS.this_cGrpadresps = TratarNulo(grpadresps, "")
                THIS.this_cGrpadvens  = TratarNulo(grpadvens, "")
                THIS.this_cGrpmos     = TratarNulo(grpmos, "")
                THIS.this_cGrpsedexs  = TratarNulo(grpsedexs, "")
                THIS.this_cGrpurifics = TratarNulo(grpurifics, "")
                THIS.this_cGrrateios  = TratarNulo(grrateios, "")
                THIS.this_cGrtrans    = TratarNulo(grtrans, "")
                THIS.this_cGruacertos = TratarNulo(gruacertos, "")
                THIS.this_cGrucarts   = TratarNulo(grucarts, "")
                THIS.this_cGruconfs   = TratarNulo(gruconfs, "")
                THIS.this_cGrupoccbs  = TratarNulo(grupoccbs, "")
                THIS.this_cGrupoests  = TratarNulo(grupoests, "")
                THIS.this_cGrupojuros = TratarNulo(grupojuros, "")
                THIS.this_cGrupopags  = TratarNulo(grupopags, "")
                THIS.this_cGrupopart  = TratarNulo(grupopart, "")
                THIS.this_cGruporecs  = TratarNulo(gruporecs, "")
                THIS.this_cGrupos     = TratarNulo(grupos, "")
                THIS.this_cGrureservs = TratarNulo(grureservs, "")
                THIS.this_nHabcors    = TratarNulo(habcors, 0)
                THIS.this_nHabembs    = TratarNulo(habembs, 0)
                THIS.this_nHabtams    = TratarNulo(habtams, 0)
                THIS.this_nHabtifs    = TratarNulo(habtifs, 0)
                THIS.this_nHabtras    = TratarNulo(habtras, 0)
                THIS.this_cHists      = TratarNulo(hists, "")
                THIS.this_cImgrels    = TratarNulo(imgrels, "")
                THIS.this_nImpcheqs   = TratarNulo(impcheqs, 0)
                THIS.this_nImpetis    = TratarNulo(impetis, 0)
                THIS.this_nJurocarts  = TratarNulo(jurocarts, 0)
                THIS.this_lLiblcreds  = TratarNulo(liblcreds, .F.)
                THIS.this_nLibobss    = TratarNulo(libobss, 0)
                THIS.this_nLimvalits  = TratarNulo(limvalits, 0)
                THIS.this_cLogos      = TratarNulo(logos, "")
                THIS.this_nLogtrans   = TratarNulo(logtrans, 0)
                THIS.this_nMarkupcvs  = TratarNulo(markupcvs, 0)
                THIS.this_nMascnums   = TratarNulo(mascnums, 0)
                THIS.this_nMatpetqs   = TratarNulo(matpetqs, 0)
                THIS.this_cMoeccbs    = TratarNulo(moeccbs, "")
                THIS.this_cMoecentral = TratarNulo(moecentral, "")
                THIS.this_cMoecents   = TratarNulo(moecents, "")
                THIS.this_cMoedacheqs = TratarNulo(moedacheqs, "")
                THIS.this_cMoedaps    = TratarNulo(moedaps, "")
                THIS.this_cMoedetqs   = TratarNulo(moedetqs, "")
                THIS.this_cMoelimes   = TratarNulo(moelimes, "")
                THIS.this_cMoemetals  = TratarNulo(moemetals, "")
                THIS.this_cMoemos     = TratarNulo(moemos, "")
                THIS.this_cMoepadvens = TratarNulo(moepadvens, "")
                THIS.this_nMudahists  = TratarNulo(mudahists, 0)
                THIS.this_nNcasas     = TratarNulo(ncasas, 0)
                THIS.this_nNcchequeps = TratarNulo(ncchequeps, 0)
                THIS.this_nNdeslv     = TratarNulo(ndeslv, 0)
                THIS.this_nNdocks     = TratarNulo(ndocks, 0)
                THIS.this_nNmaximpeti = TratarNulo(nmaximpeti, 0)
                THIS.this_nNmaxtpetis = TratarNulo(nmaxtpetis, 0)
                THIS.this_nNminpont   = TratarNulo(nminpont, 0)
                THIS.this_nNnfftcls   = TratarNulo(nnfftcls, 0)
                THIS.this_nNnfftlns   = TratarNulo(nnfftlns, 0)
                THIS.this_nNtmpapps   = TratarNulo(ntmpapps, 0)
                THIS.this_nNtmpchks   = TratarNulo(ntmpchks, 0)
                THIS.this_cNumips     = TratarNulo(numips, "")
                THIS.this_nNviaprots  = TratarNulo(nviaprots, 0)
                THIS.this_nOcoetiqs   = TratarNulo(ocoetiqs, 0)
                THIS.this_cOpconfors  = TratarNulo(opconfors, "")
                THIS.this_cOpconrclis = TratarNulo(opconrclis, "")
                THIS.this_cOpconrfors = TratarNulo(opconrfors, "")
                THIS.this_cOpconsers  = TratarNulo(opconsers, "")
                THIS.this_cOpconsljs  = TratarNulo(opconsljs, "")
                THIS.this_cOpdevols   = TratarNulo(opdevols, "")
                THIS.this_nOppends    = TratarNulo(oppends, 0)
                THIS.this_nOprepos    = TratarNulo(oprepos, 0)
                THIS.this_cOpvendas   = TratarNulo(opvendas, "")
                THIS.this_cOuros      = TratarNulo(ouros, "")
                THIS.this_nPdvcchqs   = TratarNulo(pdvcchqs, 0)
                THIS.this_lPerlocals  = TratarNulo(perlocals, .F.)
                THIS.this_nPesoetqs   = TratarNulo(pesoetqs, 0)
                THIS.this_nPmetals    = TratarNulo(pmetals, 0)
                THIS.this_nPrevprods  = TratarNulo(prevprods, 0)
                THIS.this_nProdfis    = TratarNulo(prodfis, 0)
                THIS.this_cPrvendas   = TratarNulo(prvendas, "")
                THIS.this_nReffetqs   = TratarNulo(reffetqs, 0)
                THIS.this_nRepos      = TratarNulo(repos, 0)
                THIS.this_nRescartao  = TratarNulo(rescartao, 0)
                THIS.this_nRescheque  = TratarNulo(rescheque, 0)
                THIS.this_nResconta   = TratarNulo(resconta, 0)
                THIS.this_nResforma   = TratarNulo(resforma, 0)
                THIS.this_nResimps    = TratarNulo(resimps, 0)
                THIS.this_nReslanca   = TratarNulo(reslanca, 0)
                THIS.this_nReslanfor  = TratarNulo(reslanfor, 0)
                THIS.this_nResqtdes   = TratarNulo(resqtdes, 0)
                THIS.this_nResvende   = TratarNulo(resvende, 0)
                THIS.this_nSerasas    = TratarNulo(serasas, 0)
                THIS.this_cSerie_int  = TratarNulo(serie_int, "")
                THIS.this_nSinals     = TratarNulo(sinals, 0)
                THIS.this_nSistef     = TratarNulo(sistef, 0)
                THIS.this_cSituas     = TratarNulo(situas, "")
                THIS.this_nTipoestos  = TratarNulo(tipoestos, 0)
                THIS.this_nTipoetqs   = TratarNulo(tipoetqs, 0)
                THIS.this_nTopes      = TratarNulo(topes, 0)
                THIS.this_nTpcbars    = TratarNulo(tpcbars, 0)
                THIS.this_nTpcongs    = TratarNulo(tpcongs, 0)
                THIS.this_nTpetipads  = TratarNulo(tpetipads, 0)
                THIS.this_nTphists    = TratarNulo(tphists, 0)
                THIS.this_cTpinstalas = TratarNulo(tpinstalas, "")
                THIS.this_cTplechqs   = TratarNulo(tplechqs, "")
                THIS.this_cTpopentaus = TratarNulo(tpopentaus, "")
                THIS.this_cTpourexps  = TratarNulo(tpourexps, "")
                THIS.this_nTppesas    = TratarNulo(tppesas, 0)
                THIS.this_nTpprecos   = TratarNulo(tpprecos, 0)
                THIS.this_cTptrans    = TratarNulo(tptrans, "")
                THIS.this_cTransfencs = TratarNulo(transfencs, "")
                THIS.this_cTransfres  = TratarNulo(transfres, "")
                THIS.this_nUnidetqs   = TratarNulo(unidetqs, 0)
                THIS.this_nValdevs    = TratarNulo(valdevs, 0)
                THIS.this_cVendnts    = TratarNulo(vendnts, "")
                THIS.this_nVerdefs    = TratarNulo(verdefs, 0)
                THIS.this_nVerdeis    = TratarNulo(verdeis, 0)
                THIS.this_nVermefs    = TratarNulo(vermefs, 0)
                THIS.this_nVermeis    = TratarNulo(vermeis, 0)
                THIS.this_nViacarta   = TratarNulo(viacarta, 0)

                *-- SigCdPaC (alias legado SigParaC)
                THIS.this_nAcebals        = TratarNulo(acebals, 0)
                THIS.this_lAcroppds       = TratarNulo(acroppds, .F.)
                THIS.this_nAgregaods      = TratarNulo(agregaods, 0)
                THIS.this_nAgrupreqs      = TratarNulo(agrupreqs, 0)
                THIS.this_nAjdens         = TratarNulo(ajdens, 0)
                THIS.this_nAjvelos        = TratarNulo(ajvelos, 0)
                THIS.this_nAudmov         = TratarNulo(audmov, 0)
                THIS.this_nBarindivs      = TratarNulo(barindivs, 0)
                THIS.this_nBlqtits        = TratarNulo(blqtits, 0)
                THIS.this_nBonifics       = TratarNulo(bonifics, 0)
                THIS.this_cBrilhantes     = TratarNulo(brilhantes, "")
                THIS.this_nBxods          = TratarNulo(bxods, 0)
                THIS.this_nCalcbipis      = TratarNulo(calcbipis, 0)
                THIS.this_nCalccustos     = TratarNulo(calccustos, 0)
                THIS.this_nCalccusts      = TratarNulo(calccusts, 0)
                THIS.this_nCanaudits      = TratarNulo(canaudits, 0)
                THIS.this_nCasas          = TratarNulo(casas, 0)
                THIS.this_cCdirctp1s      = TratarNulo(cdirctp1s, "")
                THIS.this_cCdirctp2s      = TratarNulo(cdirctp2s, "")
                THIS.this_cCdirexpi       = TratarNulo(cdirexpi, "")
                THIS.this_cCdirhcards     = TratarNulo(cdirhcards, "")
                THIS.this_nCfghisics      = TratarNulo(cfghisics, 0)
                THIS.this_cCgrucfxs       = TratarNulo(cgrucfxs, "")
                THIS.this_nChkfp          = TratarNulo(chkfp, 0)
                THIS.this_nChkmarkups     = TratarNulo(chkmarkups, 0)
                *-- this_nChkopncsh: coluna chkopncsh AUSENTE de SigCdPaC - nao le do banco
                THIS.this_cCifcnpjs       = TratarNulo(cifcnpjs, "")
                THIS.this_cCifconts       = TratarNulo(cifconts, "")
                THIS.this_cCifendes       = TratarNulo(cifendes, "")
                THIS.this_cCifexes        = TratarNulo(cifexes, "")
                THIS.this_cCifies         = TratarNulo(cifies, "")
                THIS.this_cCifims         = TratarNulo(cifims, "")
                THIS.this_cCiflinha1s     = TratarNulo(ciflinha1s, "")
                THIS.this_cCiflinha2s     = TratarNulo(ciflinha2s, "")
                THIS.this_cCifnlaudos     = TratarNulo(cifnlaudos, "")
                THIS.this_cCifnmapls      = TratarNulo(cifnmapls, "")
                THIS.this_cCifnmsofts     = TratarNulo(cifnmsofts, "")
                THIS.this_cCifnumapls     = TratarNulo(cifnumapls, "")
                THIS.this_cCiftels        = TratarNulo(ciftels, "")
                THIS.this_cCifvrsofts     = TratarNulo(cifvrsofts, "")
                THIS.this_nClockecfs      = TratarNulo(clockecfs, 0)
                THIS.this_cConcmvs        = TratarNulo(concmvs, "")
                THIS.this_nConsscpf       = TratarNulo(consscpf, 0)
                THIS.this_cContars        = TratarNulo(contars, "")
                THIS.this_cConteudodaruma = TratarNulo(conteudodaruma, "")
                THIS.this_cConteudogne    = TratarNulo(conteudogne, "")
                THIS.this_cContran        = TratarNulo(contran, "")
                *-- this_nCpfgrpdpl: coluna cpfgrpdpl AUSENTE de SigCdPaC - nao le do banco
                THIS.this_nCproeqs        = TratarNulo(cproeqs, 0)
                THIS.this_cCprxcpts       = TratarNulo(cprxcpts, "")
                THIS.this_cCsencpts       = TratarNulo(csencpts, "")
                THIS.this_cCsenprxs       = TratarNulo(csenprxs, "")
                THIS.this_cCtvendacs      = TratarNulo(ctvendacs, "")
                THIS.this_cCusucpts       = TratarNulo(cusucpts, "")
                THIS.this_cCusuprxs       = TratarNulo(cusuprxs, "")
                THIS.this_cCverblibs      = TratarNulo(cverblibs, "")
                THIS.this_cCvercoteps     = TratarNulo(cvercoteps, "")
                THIS.this_cCvererpafs     = TratarNulo(cvererpafs, "")
                THIS.this_nDdcongps       = TratarNulo(ddcongps, 0)
                THIS.this_cDiasents       = TratarNulo(diasents, "")
                THIS.this_cDircat44       = TratarNulo(dircat44, "")
                THIS.this_cDirdaruma      = TratarNulo(dirdaruma, "")
                THIS.this_cDirempcp       = TratarNulo(dirempcp, "")
                THIS.this_cDirempms       = TratarNulo(dirempms, "")
                THIS.this_cDirexpms       = TratarNulo(direxpms, "")
                THIS.this_cDirexports     = TratarNulo(direxports, "")
                THIS.this_cDirexpsdfs     = TratarNulo(direxpsdfs, "")
                THIS.this_cDirgne         = TratarNulo(dirgne, "")
                THIS.this_cDirintbis      = TratarNulo(dirintbis, "")
                THIS.this_cDirnfp         = TratarNulo(dirnfp, "")
                THIS.this_cDirrecams      = TratarNulo(dirrecams, "")
                THIS.this_cDirrecsp       = TratarNulo(dirrecsp, "")
                THIS.this_cDirresta       = TratarNulo(dirresta, "")
                THIS.this_cDirrps         = TratarNulo(dirrps, "")
                *-- this_cDopaceped: coluna dopaceped AUSENTE de SigCdPaC - nao le do banco
                THIS.this_cDopcortam      = TratarNulo(dopcortam, "")
                THIS.this_cDopecomm       = TratarNulo(dopecomm, "")
                THIS.this_cDopests        = TratarNulo(dopests, "")
                THIS.this_cDopetiqs       = TratarNulo(dopetiqs, "")
                THIS.this_cDopimpplan     = TratarNulo(dopimpplan, "")
                THIS.this_cDoppedcon      = TratarNulo(doppedcon, "")
                THIS.this_cDoprbt         = TratarNulo(doprbt, "")
                THIS.this_cDoptrfped      = TratarNulo(doptrfped, "")
                THIS.this_cDopzers        = TratarNulo(dopzers, "")
                THIS.this_cDspdirarqs     = TratarNulo(dspdirarqs, "")
                THIS.this_cDspdirftp      = TratarNulo(dspdirftp, "")
                THIS.this_cDspftp         = TratarNulo(dspftp, "")
                THIS.this_cDspsenftp      = TratarNulo(dspsenftp, "")
                THIS.this_cDspusuftp      = TratarNulo(dspusuftp, "")
                THIS.this_nEstmins        = TratarNulo(estmins, 0)
                THIS.this_nEtiqzeros      = TratarNulo(etiqzeros, 0)
                *-- this_nEtqendfix: coluna etqendfix AUSENTE de SigCdPaC - nao le do banco
                THIS.this_nEtqseps        = TratarNulo(etqseps, 0)
                THIS.this_nExiblogos      = TratarNulo(exiblogos, 0)
                THIS.this_nFatmasters     = TratarNulo(fatmasters, 0)
                THIS.this_nFatorbarra     = TratarNulo(fatorbarra, 0)
                THIS.this_cFtabelas       = TratarNulo(ftabelas, "")
                THIS.this_nGdmimvs        = TratarNulo(gdmimvs, 0)
                THIS.this_nGerpcps        = TratarNulo(gerpcps, 0)
                THIS.this_cGrucmvs        = TratarNulo(grucmvs, "")
                THIS.this_cGrutran        = TratarNulo(grutran, "")
                THIS.this_nIapgrcs        = TratarNulo(iapgrcs, 0)
                THIS.this_nInibescs       = TratarNulo(inibescs, 0)
                THIS.this_nIportaprxs     = TratarNulo(iportaprxs, 0)
                THIS.this_nItiras         = TratarNulo(itiras, 0)
                THIS.this_nLensenha       = TratarNulo(lensenha, 0)
                THIS.this_nLibtremps      = TratarNulo(libtremps, 0)
                THIS.this_nListacli       = TratarNulo(listacli, 0)
                THIS.this_nLogetiqs       = TratarNulo(logetiqs, 0)
                *-- this_nLogopncsh: coluna logopncsh AUSENTE de SigCdPaC - nao le do banco
                THIS.this_nLstprors       = TratarNulo(lstprors, 0)
                THIS.this_cMatprincs      = TratarNulo(matprincs, "")
                THIS.this_cMatsec         = TratarNulo(matsec, "")
                THIS.this_nMaximagens     = TratarNulo(maximagens, 0)
                THIS.this_nMespends       = TratarNulo(mespends, 0)
                THIS.this_nMesvencs       = TratarNulo(mesvencs, 0)
                THIS.this_nMmvencs        = TratarNulo(mmvencs, 0)
                THIS.this_cMoemasters     = TratarNulo(moemasters, "")
                THIS.this_nMovautos       = TratarNulo(movautos, 0)
                THIS.this_nMovopevs       = TratarNulo(movopevs, 0)
                THIS.this_nNblosenhas     = TratarNulo(nblosenhas, 0)
                THIS.this_nNchkfols       = TratarNulo(nchkfols, 0)
                THIS.this_nNchksubgrs     = TratarNulo(nchksubgrs, 0)
                THIS.this_nNcustmzers     = TratarNulo(ncustmzers, 0)
                THIS.this_nNdfechas       = TratarNulo(ndfechas, 0)
                THIS.this_nNdiasenhas     = TratarNulo(ndiasenhas, 0)
                THIS.this_nNestmins       = TratarNulo(nestmins, 0)
                THIS.this_nNfambiente     = TratarNulo(nfambiente, 0)
                THIS.this_nNfhverao       = TratarNulo(nfhverao, 0)
                THIS.this_nNifdecvals     = TratarNulo(nifdecvals, 0)
                THIS.this_nNjpgpdfs       = TratarNulo(njpgpdfs, 0)
                THIS.this_nNlargimgs      = TratarNulo(nlargimgs, 0)
                THIS.this_nNmeses         = TratarNulo(nmeses, 0)
                THIS.this_nNrlocsorts     = TratarNulo(nrlocsorts, 0)
                THIS.this_nNtensenhas     = TratarNulo(ntensenhas, 0)
                THIS.this_nNtmpcis        = TratarNulo(ntmpcis, 0)
                THIS.this_nNtpdecs        = TratarNulo(ntpdecs, 0)
                THIS.this_nNufexs         = TratarNulo(nufexs, 0)
                THIS.this_nNufobrigs      = TratarNulo(nufobrigs, 0)
                THIS.this_nObsaudts       = TratarNulo(obsaudts, 0)
                THIS.this_nObsemail       = TratarNulo(obsemail, 0)
                THIS.this_cOpecmvs        = TratarNulo(opecmvs, "")
                THIS.this_cOppdcompra     = TratarNulo(oppdcompra, "")
                THIS.this_nOpzers         = TratarNulo(opzers, 0)
                THIS.this_nOrdcongps      = TratarNulo(ordcongps, 0)
                THIS.this_nPafecfs        = TratarNulo(pafecfs, 0)
                THIS.this_nPercomis       = TratarNulo(percomis, 0)
                THIS.this_nPerfiltros     = TratarNulo(perfiltros, 0)
                THIS.this_nPesmedmtpr     = TratarNulo(pesmedmtpr, 0)
                THIS.this_nPjuros         = TratarNulo(pjuros, 0)
                THIS.this_nPmulta         = TratarNulo(pmulta, 0)
                THIS.this_nQdiascar       = TratarNulo(qdiascar, 0)
                THIS.this_nQtdgers        = TratarNulo(qtdgers, 0)
                THIS.this_nQtdias         = TratarNulo(qtdias, 0)
                THIS.this_nQtdmarpar      = TratarNulo(qtdmarpar, 0)
                THIS.this_nQtprdts        = TratarNulo(qtprdts, 0)
                THIS.this_nReccart        = TratarNulo(reccart, 0)
                THIS.this_nResvdets       = TratarNulo(resvdets, 0)
                THIS.this_nRinvcus        = TratarNulo(rinvcus, 0)
                THIS.this_cRinvemp        = TratarNulo(rinvemp, "")
                THIS.this_nRinvicm        = TratarNulo(rinvicm, 0)
                THIS.this_nRinvmed        = TratarNulo(rinvmed, 0)
                THIS.this_nRinvneg        = TratarNulo(rinvneg, 0)
                THIS.this_nRinvp3p        = TratarNulo(rinvp3p, 0)
                THIS.this_nRinvpep        = TratarNulo(rinvpep, 0)
                THIS.this_nRinvpos        = TratarNulo(rinvpos, 0)
                THIS.this_nRinvpp3        = TratarNulo(rinvpp3, 0)
                THIS.this_nRinvpro        = TratarNulo(rinvpro, 0)
                THIS.this_nRinvpsi        = TratarNulo(rinvpsi, 0)
                THIS.this_nRinvuep        = TratarNulo(rinvuep, 0)
                THIS.this_nRinvven        = TratarNulo(rinvven, 0)
                THIS.this_nSacgdus        = TratarNulo(sacgdus, 0)
                THIS.this_nSemeqs         = TratarNulo(semeqs, 0)
                THIS.this_lSenhdemps      = TratarNulo(senhdemps, .F.)
                THIS.this_cSgrus          = TratarNulo(sgrus, "")
                THIS.this_cSigkeys        = TratarNulo(sigkeys, "")
                THIS.this_cTitopca        = TratarNulo(titopca, "")
                THIS.this_cTitopcn        = TratarNulo(titopcn, "")
                THIS.this_cTitopcs        = TratarNulo(titopcs, "")
                THIS.this_cTpfatps        = TratarNulo(tpfatps, "")
                THIS.this_nTpopdevs       = TratarNulo(tpopdevs, 0)
                THIS.this_nTpopfats       = TratarNulo(tpopfats, 0)
                THIS.this_nUnidims        = TratarNulo(unidims, 0)
                THIS.this_nUnihists       = TratarNulo(unihists, 0)
                THIS.this_nValmininvs     = TratarNulo(valmininvs, 0)
                THIS.this_cVersitefs      = TratarNulo(versitefs, "")
                THIS.this_nVlrminpar      = TratarNulo(vlrminpar, 0)

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar parametros do cursor:" + CHR(13) + loException.Message, "sigparamBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere o registro unico de parametros em SigCdPam e
    * SigCdPaC (compartilham o mesmo cidchaves). Gravacao num SQLEXEC
    * unico com controle de transacao em T-SQL: BEGIN/COMMIT enviados
    * em SQLEXEC separados NAO protegem (a conexao abre com
    * Transactions=2 e @@TRANCOUNT ja vale 1 - o par so aninha e nunca
    * efetiva rollback real).
    *
    * Colunas NOT NULL de SigCdPam/SigCdPaC sem property no BO (nao
    * expostas em nenhum controle da tela, conferidas contra
    * docs\schema.sql) recebem o valor padrao do tipo para nao quebrar
    * o INSERT (regra #22) - NUNCA entram no Atualizar, para nao
    * sobrescrever dado real ja gravado nelas.
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso

        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cCidChaves = fUniqueIds()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
SET NOCOUNT ON;
DECLARE @nivel int = @@TRANCOUNT;
IF @nivel = 0 BEGIN TRANSACTION
ELSE SAVE TRANSACTION Sp4cSigParam;
BEGIN TRY
    INSERT INTO SigCdPam (
        cidchaves, acertbals, agcod, agcor, agemb, agrupemph, agtam,
        ajhorzs, ajverts, altpesas, altqtdes, arreds, autcomps,
        azulfs, azulis, baixas, balbits, balctrats, balparids,
        balportas, baltppars, balvelocs, bloqcheqs, blqmemps,
        cabrel, canccreds, cdchepents, cdchepsais, cfis_int,
        cgruestps, chkdtbars, chkmins, chqlcreds, codopers,
        codprods, coletors, comcargos, comcontas, comgrupos,
        comiscvars, comisdvars, comlancas, commetods, commoedas,
        conacertos, concarts, conconfs, congvaces, conjconvs,
        conreservs, contaests, contajuros, contapags, contapart,
        contarecs, contas, ctdrcons, ctomos, ctpadccs,
        cunippads, cunis, desmontas, diafs, diais,
        diasproces, diflancs, difpesags, digprods, diramex,
        dircard, dircontabv, dirfolha, dirimports, dirlivrosv,
        dirponto, dirremots, dirsitef, dirvisa, divops,
        dopbxests, dopcomps, dopebals, dopecitens, dopemphs,
        dopentaus, dopentauts, dopenvels, dopes, doppecf2s,
        doppecfs, doppedcs, dopppads, doppservs, dopreqcs,
        dopservs, doptrfcps, drivets, emltptable, empmasters,
        especie_in, gesind, globautos, grdrcons, grpadats,
        grpadclis, grpadfors, grpadmsts, grpadpes, grpadresps,
        grpadvens, grpmos, grpsedexs, grpurifics, grrateios,
        grtrans, gruacertos, grucarts, gruconfs, grupoccbs,
        grupoests, grupojuros, grupopags, grupopart, gruporecs,
        grupos, grureservs, habcors, habembs, habtams,
        habtifs, habtras, hists, imgrels, impcheqs,
        impetis, jurocarts, liblcreds, libobss, limvalits,
        logos, logtrans, markupcvs, mascnums, matpetqs,
        moeccbs, moecentral, moecents, moedacheqs, moedaps,
        moedetqs, moelimes, moemetals, moemos, moepadvens,
        mudahists, ncasas, ncchequeps, ndeslv, ndocks,
        nmaximpeti, nmaxtpetis, nminpont, nnfftcls, nnfftlns,
        ntmpapps, ntmpchks, numips, nviaprots, ocoetiqs,
        opconfors, opconrclis, opconrfors, opconsers, opconsljs,
        opdevols, oppends, oprepos, opvendas, ouros,
        pdvcchqs, perlocals, pesoetqs, pmetals, prevprods,
        prodfis, prvendas, reffetqs, repos, rescartao,
        rescheque, resconta, resforma, resimps, reslanca,
        reslanfor, resqtdes, resvende, serasas, serie_int,
        sinals, sistef, situas, tipoestos, tipoetqs,
        topes, tpcbars, tpcongs, tpetipads, tphists,
        tpinstalas, tplechqs, tpopentaus, tpourexps, tppesas,
        tpprecos, tptrans, transfencs, transfres, unidetqs,
        usuars, valdevs, vendnts, verdefs, verdeis,
        vermefs, vermeis, viacarta, calccusts,
        diaprors, dope_int, envelopes, saldconcs, arqcnabs,
        concheques, ctpurifics, cversaos, dircnabs, grucheques,
        mopurifics, teors, tcheps, conmccrs, grumccrs,
        grretcols, grretmosts, maxitems, cnumlics, prazoents,
        especie_i2, especie_i3, conestps, gruestps
    ) VALUES (
        <<EscaparSQL(THIS.this_cCidChaves)>>, <<FormatarNumeroSQL(THIS.this_nAcertbals,0)>>, <<IIF(THIS.this_lAgcod,1,0)>>, <<IIF(THIS.this_lAgcor,1,0)>>, <<IIF(THIS.this_lAgemb,1,0)>>, <<FormatarNumeroSQL(THIS.this_nAgrupemph,0)>>, <<IIF(THIS.this_lAgtam,1,0)>>,
        <<FormatarNumeroSQL(THIS.this_nAjhorzs,0)>>, <<FormatarNumeroSQL(THIS.this_nAjverts,0)>>, <<FormatarNumeroSQL(THIS.this_nAltpesas,0)>>, <<FormatarNumeroSQL(THIS.this_nAltqtdes,0)>>, <<FormatarNumeroSQL(THIS.this_nArreds,2)>>, <<FormatarNumeroSQL(THIS.this_nAutcomps,0)>>,
        <<FormatarNumeroSQL(THIS.this_nAzulfs,4)>>, <<FormatarNumeroSQL(THIS.this_nAzulis,4)>>, <<FormatarNumeroSQL(THIS.this_nBaixas,0)>>, <<FormatarNumeroSQL(THIS.this_nBalbits,0)>>, <<IIF(THIS.this_lBalctrats,1,0)>>, <<FormatarNumeroSQL(THIS.this_nBalparids,0)>>,
        <<FormatarNumeroSQL(THIS.this_nBalportas,0)>>, <<EscaparSQL(THIS.this_cBaltppars)>>, <<FormatarNumeroSQL(THIS.this_nBalvelocs,0)>>, <<IIF(THIS.this_lBloqcheqs,1,0)>>, <<IIF(THIS.this_lBlqmemps,1,0)>>,
        <<EscaparSQL(THIS.this_cCabrel)>>, <<FormatarNumeroSQL(THIS.this_nCanccreds,2)>>, <<EscaparSQL(THIS.this_cCdchepents)>>, <<EscaparSQL(THIS.this_cCdchepsais)>>, <<EscaparSQL(THIS.this_cCfis_int)>>,
        <<EscaparSQL(THIS.this_cCgruestps)>>, <<IIF(THIS.this_lChkdtbars,1,0)>>, <<IIF(THIS.this_lChkmins,1,0)>>, <<IIF(THIS.this_lChqlcreds,1,0)>>, <<FormatarNumeroSQL(THIS.this_nCodopers,0)>>,
        <<FormatarNumeroSQL(THIS.this_nCodprods,0)>>, <<FormatarNumeroSQL(THIS.this_nColetors,0)>>, <<FormatarNumeroSQL(THIS.this_nComcargos,0)>>, <<EscaparSQL(THIS.this_cComcontas)>>, <<EscaparSQL(THIS.this_cComgrupos)>>,
        <<FormatarNumeroSQL(THIS.this_nComiscvars,0)>>, <<FormatarNumeroSQL(THIS.this_nComisdvars,0)>>, <<FormatarNumeroSQL(THIS.this_nComlancas,0)>>, <<FormatarNumeroSQL(THIS.this_nCommetods,0)>>, <<EscaparSQL(THIS.this_cCommoedas)>>,
        <<EscaparSQL(THIS.this_cConacertos)>>, <<EscaparSQL(THIS.this_cConcarts)>>, <<EscaparSQL(THIS.this_cConconfs)>>, <<IIF(THIS.this_lCongvaces,1,0)>>, <<FormatarNumeroSQL(THIS.this_nConjconvs,0)>>,
        <<EscaparSQL(THIS.this_cConreservs)>>, <<EscaparSQL(THIS.this_cContaests)>>, <<EscaparSQL(THIS.this_cContajuros)>>, <<EscaparSQL(THIS.this_cContapags)>>, <<EscaparSQL(THIS.this_cContapart)>>,
        <<EscaparSQL(THIS.this_cContarecs)>>, <<EscaparSQL(THIS.this_cContas)>>, <<EscaparSQL(THIS.this_cCtdrcons)>>, <<EscaparSQL(THIS.this_cCtomos)>>, <<EscaparSQL(THIS.this_cCtpadccs)>>,
        <<EscaparSQL(THIS.this_cCunippads)>>, <<EscaparSQL(THIS.this_cCunis)>>, <<EscaparSQL(THIS.this_cDesmontas)>>, <<FormatarNumeroSQL(THIS.this_nDiafs,0)>>, <<FormatarNumeroSQL(THIS.this_nDiais,0)>>,
        <<FormatarNumeroSQL(THIS.this_nDiasproces,0)>>, <<FormatarNumeroSQL(THIS.this_nDiflancs,2)>>, <<FormatarNumeroSQL(THIS.this_nDifpesags,2)>>, <<EscaparSQL(THIS.this_cDigprods)>>, <<EscaparSQL(THIS.this_cDiramex)>>,
        <<EscaparSQL(THIS.this_cDircard)>>, <<EscaparSQL(THIS.this_cDircontabv)>>, <<EscaparSQL(THIS.this_cDirfolha)>>, <<EscaparSQL(THIS.this_cDirimports)>>, <<EscaparSQL(THIS.this_cDirlivrosv)>>,
        <<EscaparSQL(THIS.this_cDirponto)>>, <<EscaparSQL(THIS.this_cDirremots)>>, <<EscaparSQL(THIS.this_cDirsitef)>>, <<EscaparSQL(THIS.this_cDirvisa)>>, <<EscaparSQL(THIS.this_cDivops)>>,
        <<EscaparSQL(THIS.this_cDopbxests)>>, <<EscaparSQL(THIS.this_cDopcomps)>>, <<EscaparSQL(THIS.this_cDopebals)>>, <<EscaparSQL(THIS.this_cDopecitens)>>, <<EscaparSQL(THIS.this_cDopemphs)>>,
        <<EscaparSQL(THIS.this_cDopentaus)>>, <<EscaparSQL(THIS.this_cDopentauts)>>, <<EscaparSQL(THIS.this_cDopenvels)>>, <<EscaparSQL(THIS.this_cDopes)>>, <<EscaparSQL(THIS.this_cDoppecf2s)>>,
        <<EscaparSQL(THIS.this_cDoppecfs)>>, <<EscaparSQL(THIS.this_cDoppedcs)>>, <<EscaparSQL(THIS.this_cDopppads)>>, <<EscaparSQL(THIS.this_cDoppservs)>>, <<EscaparSQL(THIS.this_cDopreqcs)>>,
        <<EscaparSQL(THIS.this_cDopservs)>>, <<EscaparSQL(THIS.this_cDoptrfcps)>>, <<EscaparSQL(THIS.this_cDrivets)>>, <<FormatarNumeroSQL(THIS.this_nEmltptable,0)>>, <<EscaparSQL(THIS.this_cEmpmasters)>>,
        <<EscaparSQL(THIS.this_cEspecie_in)>>, <<FormatarNumeroSQL(THIS.this_nGesind,0)>>, <<FormatarNumeroSQL(THIS.this_nGlobautos,0)>>, <<EscaparSQL(THIS.this_cGrdrcons)>>, <<EscaparSQL(THIS.this_cGrpadats)>>,
        <<EscaparSQL(THIS.this_cGrpadclis)>>, <<EscaparSQL(THIS.this_cGrpadfors)>>, <<EscaparSQL(THIS.this_cGrpadmsts)>>, <<EscaparSQL(THIS.this_cGrpadpes)>>, <<EscaparSQL(THIS.this_cGrpadresps)>>,
        <<EscaparSQL(THIS.this_cGrpadvens)>>, <<EscaparSQL(THIS.this_cGrpmos)>>, <<EscaparSQL(THIS.this_cGrpsedexs)>>, <<EscaparSQL(THIS.this_cGrpurifics)>>, <<EscaparSQL(THIS.this_cGrrateios)>>,
        <<EscaparSQL(THIS.this_cGrtrans)>>, <<EscaparSQL(THIS.this_cGruacertos)>>, <<EscaparSQL(THIS.this_cGrucarts)>>, <<EscaparSQL(THIS.this_cGruconfs)>>, <<EscaparSQL(THIS.this_cGrupoccbs)>>,
        <<EscaparSQL(THIS.this_cGrupoests)>>, <<EscaparSQL(THIS.this_cGrupojuros)>>, <<EscaparSQL(THIS.this_cGrupopags)>>, <<EscaparSQL(THIS.this_cGrupopart)>>, <<EscaparSQL(THIS.this_cGruporecs)>>,
        <<EscaparSQL(THIS.this_cGrupos)>>, <<EscaparSQL(THIS.this_cGrureservs)>>, <<FormatarNumeroSQL(THIS.this_nHabcors,0)>>, <<FormatarNumeroSQL(THIS.this_nHabembs,0)>>, <<FormatarNumeroSQL(THIS.this_nHabtams,0)>>,
        <<FormatarNumeroSQL(THIS.this_nHabtifs,0)>>, <<FormatarNumeroSQL(THIS.this_nHabtras,0)>>, <<EscaparSQL(THIS.this_cHists)>>, <<EscaparSQL(THIS.this_cImgrels)>>, <<FormatarNumeroSQL(THIS.this_nImpcheqs,0)>>,
        <<FormatarNumeroSQL(THIS.this_nImpetis,0)>>, <<FormatarNumeroSQL(THIS.this_nJurocarts,0)>>, <<IIF(THIS.this_lLiblcreds,1,0)>>, <<FormatarNumeroSQL(THIS.this_nLibobss,0)>>, <<FormatarNumeroSQL(THIS.this_nLimvalits,2)>>,
        <<EscaparSQL(THIS.this_cLogos)>>, <<FormatarNumeroSQL(THIS.this_nLogtrans,0)>>, <<FormatarNumeroSQL(THIS.this_nMarkupcvs,6)>>, <<FormatarNumeroSQL(THIS.this_nMascnums,0)>>, <<FormatarNumeroSQL(THIS.this_nMatpetqs,0)>>,
        <<EscaparSQL(THIS.this_cMoeccbs)>>, <<EscaparSQL(THIS.this_cMoecentral)>>, <<EscaparSQL(THIS.this_cMoecents)>>, <<EscaparSQL(THIS.this_cMoedacheqs)>>, <<EscaparSQL(THIS.this_cMoedaps)>>,
        <<EscaparSQL(THIS.this_cMoedetqs)>>, <<EscaparSQL(THIS.this_cMoelimes)>>, <<EscaparSQL(THIS.this_cMoemetals)>>, <<EscaparSQL(THIS.this_cMoemos)>>, <<EscaparSQL(THIS.this_cMoepadvens)>>,
        <<FormatarNumeroSQL(THIS.this_nMudahists,0)>>, <<FormatarNumeroSQL(THIS.this_nNcasas,0)>>, <<FormatarNumeroSQL(THIS.this_nNcchequeps,0)>>, <<FormatarNumeroSQL(THIS.this_nNdeslv,2)>>, <<FormatarNumeroSQL(THIS.this_nNdocks,0)>>,
        <<FormatarNumeroSQL(THIS.this_nNmaximpeti,0)>>, <<FormatarNumeroSQL(THIS.this_nNmaxtpetis,0)>>, <<FormatarNumeroSQL(THIS.this_nNminpont,0)>>, <<FormatarNumeroSQL(THIS.this_nNnfftcls,4)>>, <<FormatarNumeroSQL(THIS.this_nNnfftlns,4)>>,
        <<FormatarNumeroSQL(THIS.this_nNtmpapps,0)>>, <<FormatarNumeroSQL(THIS.this_nNtmpchks,0)>>, <<EscaparSQL(THIS.this_cNumips)>>, <<FormatarNumeroSQL(THIS.this_nNviaprots,0)>>, <<FormatarNumeroSQL(THIS.this_nOcoetiqs,0)>>,
        <<EscaparSQL(THIS.this_cOpconfors)>>, <<EscaparSQL(THIS.this_cOpconrclis)>>, <<EscaparSQL(THIS.this_cOpconrfors)>>, <<EscaparSQL(THIS.this_cOpconsers)>>, <<EscaparSQL(THIS.this_cOpconsljs)>>,
        <<EscaparSQL(THIS.this_cOpdevols)>>, <<FormatarNumeroSQL(THIS.this_nOppends,0)>>, <<FormatarNumeroSQL(THIS.this_nOprepos,0)>>, <<EscaparSQL(THIS.this_cOpvendas)>>, <<EscaparSQL(THIS.this_cOuros)>>,
        <<FormatarNumeroSQL(THIS.this_nPdvcchqs,0)>>, <<IIF(THIS.this_lPerlocals,1,0)>>, <<FormatarNumeroSQL(THIS.this_nPesoetqs,0)>>, <<FormatarNumeroSQL(THIS.this_nPmetals,3)>>, <<FormatarNumeroSQL(THIS.this_nPrevprods,0)>>,
        <<FormatarNumeroSQL(THIS.this_nProdfis,0)>>, <<EscaparSQL(THIS.this_cPrvendas)>>, <<FormatarNumeroSQL(THIS.this_nReffetqs,0)>>, <<FormatarNumeroSQL(THIS.this_nRepos,0)>>, <<FormatarNumeroSQL(THIS.this_nRescartao,0)>>,
        <<FormatarNumeroSQL(THIS.this_nRescheque,0)>>, <<FormatarNumeroSQL(THIS.this_nResconta,0)>>, <<FormatarNumeroSQL(THIS.this_nResforma,0)>>, <<FormatarNumeroSQL(THIS.this_nResimps,0)>>, <<FormatarNumeroSQL(THIS.this_nReslanca,0)>>,
        <<FormatarNumeroSQL(THIS.this_nReslanfor,0)>>, <<FormatarNumeroSQL(THIS.this_nResqtdes,0)>>, <<FormatarNumeroSQL(THIS.this_nResvende,0)>>, <<FormatarNumeroSQL(THIS.this_nSerasas,0)>>, <<EscaparSQL(THIS.this_cSerie_int)>>,
        <<FormatarNumeroSQL(THIS.this_nSinals,0)>>, <<FormatarNumeroSQL(THIS.this_nSistef,0)>>, <<EscaparSQL(THIS.this_cSituas)>>, <<FormatarNumeroSQL(THIS.this_nTipoestos,0)>>, <<FormatarNumeroSQL(THIS.this_nTipoetqs,0)>>,
        <<FormatarNumeroSQL(THIS.this_nTopes,0)>>, <<FormatarNumeroSQL(THIS.this_nTpcbars,0)>>, <<FormatarNumeroSQL(THIS.this_nTpcongs,0)>>, <<FormatarNumeroSQL(THIS.this_nTpetipads,0)>>, <<FormatarNumeroSQL(THIS.this_nTphists,0)>>,
        <<EscaparSQL(THIS.this_cTpinstalas)>>, <<EscaparSQL(THIS.this_cTplechqs)>>, <<EscaparSQL(THIS.this_cTpopentaus)>>, <<EscaparSQL(THIS.this_cTpourexps)>>, <<FormatarNumeroSQL(THIS.this_nTppesas,0)>>,
        <<FormatarNumeroSQL(THIS.this_nTpprecos,0)>>, <<EscaparSQL(THIS.this_cTptrans)>>, <<EscaparSQL(THIS.this_cTransfencs)>>, <<EscaparSQL(THIS.this_cTransfres)>>, <<FormatarNumeroSQL(THIS.this_nUnidetqs,0)>>,
        <<EscaparSQL(IIF(TYPE("gc_4c_UsuarioLogado")="C", gc_4c_UsuarioLogado, ""))>>, <<FormatarNumeroSQL(THIS.this_nValdevs,0)>>, <<EscaparSQL(THIS.this_cVendnts)>>, <<FormatarNumeroSQL(THIS.this_nVerdefs,4)>>, <<FormatarNumeroSQL(THIS.this_nVerdeis,4)>>,
        <<FormatarNumeroSQL(THIS.this_nVermefs,4)>>, <<FormatarNumeroSQL(THIS.this_nVermeis,4)>>, <<FormatarNumeroSQL(THIS.this_nViacarta,0)>>, <<FormatarNumeroSQL(THIS.this_nCalccusts,0)>>,
        0, '', 0, 0, '',
        '', '', '', '', '',
        '', 0, 0, '', '',
        '', '', 0, '', 0,
        '', '', '', ''
    );

    INSERT INTO SigCdPaC (
        cidchaves, acebals, acroppds, agregaods, agrupreqs, ajdens,
        ajvelos, audmov, barindivs, blqtits, bonifics,
        brilhantes, bxods, calcbipis, calccustos, calccusts,
        canaudits, casas, cdirctp1s, cdirctp2s, cdirexpi,
        cdirhcards, cfghisics, cgrucfxs, chkfp, chkmarkups,
        cifcnpjs, cifconts, cifendes, cifexes, cifies,
        cifims, ciflinha1s, ciflinha2s, cifnlaudos, cifnmapls,
        cifnmsofts, cifnumapls, ciftels, cifvrsofts, clockecfs,
        concmvs, consscpf, contars, conteudodaruma, conteudogne,
        contran, cproeqs, cprxcpts, csencpts, csenprxs,
        ctvendacs, cusucpts, cusuprxs, cverblibs, cvercoteps,
        cvererpafs, ddcongps, diasents, dircat44, dirdaruma,
        dirempcp, dirempms, direxpms, direxports, direxpsdfs,
        dirgne, dirintbis, dirnfp, dirrecams, dirrecsp,
        dirresta, dirrps, dopcortam, dopecomm, dopests,
        dopetiqs, dopimpplan, doppedcon, doprbt, doptrfped,
        dopzers, dspdirarqs, dspdirftp, dspftp, dspsenftp,
        dspusuftp, estmins, etiqzeros, etqseps, exiblogos,
        fatmasters, fatorbarra, ftabelas, gdmimvs, gerpcps,
        grucmvs, grutran, iapgrcs, inibescs, iportaprxs,
        itiras, lensenha, libtremps, listacli, logetiqs,
        lstprors, matprincs, matsec, maximagens, mespends,
        mesvencs, mmvencs, moemasters, movautos, movopevs,
        nblosenhas, nchkfols, nchksubgrs, ncustmzers, ndfechas,
        ndiasenhas, nestmins, nfambiente, nfhverao, nifdecvals,
        njpgpdfs, nlargimgs, nmeses, nrlocsorts, ntensenhas,
        ntmpcis, ntpdecs, nufexs, nufobrigs, obsaudts,
        obsemail, opecmvs, oppdcompra, opzers, ordcongps,
        pafecfs, percomis, perfiltros, pesmedmtpr, pjuros,
        pmulta, qdiascar, qtdgers, qtdias, qtdmarpar,
        qtprdts, reccart, resvdets, rinvcus, rinvemp,
        rinvicm, rinvmed, rinvneg, rinvp3p, rinvpep,
        rinvpos, rinvpp3, rinvpro, rinvpsi, rinvuep,
        rinvven, sacgdus, semeqs, senhdemps, sgrus,
        sigkeys, titopca, titopcn, titopcs, tpfatps,
        tpopdevs, tpopfats, unidims, unihists, valmininvs,
        versitefs, vlrminpar, tpcbars,
        clocpscrs, envparcs, pseriados, ampmsts, ddprods,
        tpcalces, mrcfs, cversis, cifpremia, alertas,
        chkctache, fixaemp, ordemseqs, impfigc, pesoultmov,
        agrupaop, leiitmbals, tpmovchq, tpconglop, buscanome,
        desreqop, cpofasant, buscaconj, percacert, blqmovzero,
        etgarantia, basefalha, exibperc, jurdia, empecomm,
        dopvdaveco, movvndeco, doppenecom, solecomm, solpenecom,
        movempeco, diaslogist, lprecos, dopenvops, opbaixatqe,
        dadoslgpd, grpjurante, ctajurante, acertparf, ckvlaltcot,
        versaoweb, ctafiltros, ctapfiltros, agrpreffs, altvalpes,
        nlingrid, dopbxbrest, aceempusu, previstopg, quebraopnm,
        DscAcab, DscClass, DscModelo, apikey, pfj,
        pathlinkfig, nfceapidll, valfinal, cifcoos, cmd5apls
    ) VALUES (
        <<EscaparSQL(THIS.this_cCidChaves)>>, <<FormatarNumeroSQL(THIS.this_nAcebals,0)>>, <<IIF(THIS.this_lAcroppds,1,0)>>, <<FormatarNumeroSQL(THIS.this_nAgregaods,0)>>, <<FormatarNumeroSQL(THIS.this_nAgrupreqs,0)>>, <<FormatarNumeroSQL(THIS.this_nAjdens,0)>>,
        <<FormatarNumeroSQL(THIS.this_nAjvelos,0)>>, <<FormatarNumeroSQL(THIS.this_nAudmov,0)>>, <<FormatarNumeroSQL(THIS.this_nBarindivs,0)>>, <<FormatarNumeroSQL(THIS.this_nBlqtits,0)>>, <<FormatarNumeroSQL(THIS.this_nBonifics,2)>>,
        <<EscaparSQL(THIS.this_cBrilhantes)>>, <<FormatarNumeroSQL(THIS.this_nBxods,0)>>, <<FormatarNumeroSQL(THIS.this_nCalcbipis,0)>>, <<FormatarNumeroSQL(THIS.this_nCalccustos,0)>>, <<FormatarNumeroSQL(THIS.this_nCalccusts,0)>>,
        <<FormatarNumeroSQL(THIS.this_nCanaudits,0)>>, <<FormatarNumeroSQL(THIS.this_nCasas,0)>>, <<EscaparSQL(THIS.this_cCdirctp1s)>>, <<EscaparSQL(THIS.this_cCdirctp2s)>>, <<EscaparSQL(THIS.this_cCdirexpi)>>,
        <<EscaparSQL(THIS.this_cCdirhcards)>>, <<FormatarNumeroSQL(THIS.this_nCfghisics,0)>>, <<EscaparSQL(THIS.this_cCgrucfxs)>>, <<FormatarNumeroSQL(THIS.this_nChkfp,0)>>, <<FormatarNumeroSQL(THIS.this_nChkmarkups,0)>>,
        <<EscaparSQL(THIS.this_cCifcnpjs)>>, <<EscaparSQL(THIS.this_cCifconts)>>, <<EscaparSQL(THIS.this_cCifendes)>>, <<EscaparSQL(THIS.this_cCifexes)>>, <<EscaparSQL(THIS.this_cCifies)>>,
        <<EscaparSQL(THIS.this_cCifims)>>, <<EscaparSQL(THIS.this_cCiflinha1s)>>, <<EscaparSQL(THIS.this_cCiflinha2s)>>, <<EscaparSQL(THIS.this_cCifnlaudos)>>, <<EscaparSQL(THIS.this_cCifnmapls)>>,
        <<EscaparSQL(THIS.this_cCifnmsofts)>>, <<EscaparSQL(THIS.this_cCifnumapls)>>, <<EscaparSQL(THIS.this_cCiftels)>>, <<EscaparSQL(THIS.this_cCifvrsofts)>>, <<FormatarNumeroSQL(THIS.this_nClockecfs,0)>>,
        <<EscaparSQL(THIS.this_cConcmvs)>>, <<FormatarNumeroSQL(THIS.this_nConsscpf,0)>>, <<EscaparSQL(THIS.this_cContars)>>, <<EscaparSQL(THIS.this_cConteudodaruma)>>, <<EscaparSQL(THIS.this_cConteudogne)>>,
        <<EscaparSQL(THIS.this_cContran)>>, <<FormatarNumeroSQL(THIS.this_nCproeqs,0)>>, <<EscaparSQL(THIS.this_cCprxcpts)>>, <<EscaparSQL(THIS.this_cCsencpts)>>, <<EscaparSQL(THIS.this_cCsenprxs)>>,
        <<EscaparSQL(THIS.this_cCtvendacs)>>, <<EscaparSQL(THIS.this_cCusucpts)>>, <<EscaparSQL(THIS.this_cCusuprxs)>>, <<EscaparSQL(THIS.this_cCverblibs)>>, <<EscaparSQL(THIS.this_cCvercoteps)>>,
        <<EscaparSQL(THIS.this_cCvererpafs)>>, <<FormatarNumeroSQL(THIS.this_nDdcongps,0)>>, <<EscaparSQL(THIS.this_cDiasents)>>, <<EscaparSQL(THIS.this_cDircat44)>>, <<EscaparSQL(THIS.this_cDirdaruma)>>,
        <<EscaparSQL(THIS.this_cDirempcp)>>, <<EscaparSQL(THIS.this_cDirempms)>>, <<EscaparSQL(THIS.this_cDirexpms)>>, <<EscaparSQL(THIS.this_cDirexports)>>, <<EscaparSQL(THIS.this_cDirexpsdfs)>>,
        <<EscaparSQL(THIS.this_cDirgne)>>, <<EscaparSQL(THIS.this_cDirintbis)>>, <<EscaparSQL(THIS.this_cDirnfp)>>, <<EscaparSQL(THIS.this_cDirrecams)>>, <<EscaparSQL(THIS.this_cDirrecsp)>>,
        <<EscaparSQL(THIS.this_cDirresta)>>, <<EscaparSQL(THIS.this_cDirrps)>>, <<EscaparSQL(THIS.this_cDopcortam)>>, <<EscaparSQL(THIS.this_cDopecomm)>>, <<EscaparSQL(THIS.this_cDopests)>>,
        <<EscaparSQL(THIS.this_cDopetiqs)>>, <<EscaparSQL(THIS.this_cDopimpplan)>>, <<EscaparSQL(THIS.this_cDoppedcon)>>, <<EscaparSQL(THIS.this_cDoprbt)>>, <<EscaparSQL(THIS.this_cDoptrfped)>>,
        <<EscaparSQL(THIS.this_cDopzers)>>, <<EscaparSQL(THIS.this_cDspdirarqs)>>, <<EscaparSQL(THIS.this_cDspdirftp)>>, <<EscaparSQL(THIS.this_cDspftp)>>, <<EscaparSQL(THIS.this_cDspsenftp)>>,
        <<EscaparSQL(THIS.this_cDspusuftp)>>, <<FormatarNumeroSQL(THIS.this_nEstmins,0)>>, <<FormatarNumeroSQL(THIS.this_nEtiqzeros,0)>>, <<FormatarNumeroSQL(THIS.this_nEtqseps,0)>>, <<FormatarNumeroSQL(THIS.this_nExiblogos,0)>>,
        <<FormatarNumeroSQL(THIS.this_nFatmasters,2)>>, <<FormatarNumeroSQL(THIS.this_nFatorbarra,0)>>, <<EscaparSQL(THIS.this_cFtabelas)>>, <<FormatarNumeroSQL(THIS.this_nGdmimvs,0)>>, <<FormatarNumeroSQL(THIS.this_nGerpcps,0)>>,
        <<EscaparSQL(THIS.this_cGrucmvs)>>, <<EscaparSQL(THIS.this_cGrutran)>>, <<FormatarNumeroSQL(THIS.this_nIapgrcs,0)>>, <<FormatarNumeroSQL(THIS.this_nInibescs,0)>>, <<FormatarNumeroSQL(THIS.this_nIportaprxs,0)>>,
        <<FormatarNumeroSQL(THIS.this_nItiras,0)>>, <<FormatarNumeroSQL(THIS.this_nLensenha,0)>>, <<FormatarNumeroSQL(THIS.this_nLibtremps,0)>>, <<FormatarNumeroSQL(THIS.this_nListacli,0)>>, <<FormatarNumeroSQL(THIS.this_nLogetiqs,0)>>,
        <<FormatarNumeroSQL(THIS.this_nLstprors,0)>>, <<EscaparSQL(THIS.this_cMatprincs)>>, <<EscaparSQL(THIS.this_cMatsec)>>, <<FormatarNumeroSQL(THIS.this_nMaximagens,0)>>, <<FormatarNumeroSQL(THIS.this_nMespends,0)>>,
        <<FormatarNumeroSQL(THIS.this_nMesvencs,0)>>, <<FormatarNumeroSQL(THIS.this_nMmvencs,0)>>, <<EscaparSQL(THIS.this_cMoemasters)>>, <<FormatarNumeroSQL(THIS.this_nMovautos,0)>>, <<FormatarNumeroSQL(THIS.this_nMovopevs,0)>>,
        <<FormatarNumeroSQL(THIS.this_nNblosenhas,0)>>, <<FormatarNumeroSQL(THIS.this_nNchkfols,0)>>, <<FormatarNumeroSQL(THIS.this_nNchksubgrs,0)>>, <<FormatarNumeroSQL(THIS.this_nNcustmzers,0)>>, <<FormatarNumeroSQL(THIS.this_nNdfechas,0)>>,
        <<FormatarNumeroSQL(THIS.this_nNdiasenhas,0)>>, <<FormatarNumeroSQL(THIS.this_nNestmins,0)>>, <<FormatarNumeroSQL(THIS.this_nNfambiente,0)>>, <<FormatarNumeroSQL(THIS.this_nNfhverao,0)>>, <<FormatarNumeroSQL(THIS.this_nNifdecvals,0)>>,
        <<FormatarNumeroSQL(THIS.this_nNjpgpdfs,0)>>, <<FormatarNumeroSQL(THIS.this_nNlargimgs,0)>>, <<FormatarNumeroSQL(THIS.this_nNmeses,0)>>, <<FormatarNumeroSQL(THIS.this_nNrlocsorts,0)>>, <<FormatarNumeroSQL(THIS.this_nNtensenhas,0)>>,
        <<FormatarNumeroSQL(THIS.this_nNtmpcis,0)>>, <<FormatarNumeroSQL(THIS.this_nNtpdecs,0)>>, <<FormatarNumeroSQL(THIS.this_nNufexs,0)>>, <<FormatarNumeroSQL(THIS.this_nNufobrigs,0)>>, <<FormatarNumeroSQL(THIS.this_nObsaudts,0)>>,
        <<FormatarNumeroSQL(THIS.this_nObsemail,0)>>, <<EscaparSQL(THIS.this_cOpecmvs)>>, <<EscaparSQL(THIS.this_cOppdcompra)>>, <<FormatarNumeroSQL(THIS.this_nOpzers,0)>>, <<FormatarNumeroSQL(THIS.this_nOrdcongps,0)>>,
        <<FormatarNumeroSQL(THIS.this_nPafecfs,0)>>, <<FormatarNumeroSQL(THIS.this_nPercomis,2)>>, <<FormatarNumeroSQL(THIS.this_nPerfiltros,0)>>, <<FormatarNumeroSQL(THIS.this_nPesmedmtpr,0)>>, <<FormatarNumeroSQL(THIS.this_nPjuros,2)>>,
        <<FormatarNumeroSQL(THIS.this_nPmulta,2)>>, <<FormatarNumeroSQL(THIS.this_nQdiascar,0)>>, <<FormatarNumeroSQL(THIS.this_nQtdgers,0)>>, <<FormatarNumeroSQL(THIS.this_nQtdias,0)>>, <<FormatarNumeroSQL(THIS.this_nQtdmarpar,0)>>,
        <<FormatarNumeroSQL(THIS.this_nQtprdts,0)>>, <<FormatarNumeroSQL(THIS.this_nReccart,0)>>, <<FormatarNumeroSQL(THIS.this_nResvdets,0)>>, <<FormatarNumeroSQL(THIS.this_nRinvcus,0)>>, <<EscaparSQL(THIS.this_cRinvemp)>>,
        <<FormatarNumeroSQL(THIS.this_nRinvicm,0)>>, <<FormatarNumeroSQL(THIS.this_nRinvmed,0)>>, <<FormatarNumeroSQL(THIS.this_nRinvneg,0)>>, <<FormatarNumeroSQL(THIS.this_nRinvp3p,0)>>, <<FormatarNumeroSQL(THIS.this_nRinvpep,0)>>,
        <<FormatarNumeroSQL(THIS.this_nRinvpos,0)>>, <<FormatarNumeroSQL(THIS.this_nRinvpp3,0)>>, <<FormatarNumeroSQL(THIS.this_nRinvpro,0)>>, <<FormatarNumeroSQL(THIS.this_nRinvpsi,0)>>, <<FormatarNumeroSQL(THIS.this_nRinvuep,0)>>,
        <<FormatarNumeroSQL(THIS.this_nRinvven,0)>>, <<FormatarNumeroSQL(THIS.this_nSacgdus,0)>>, <<FormatarNumeroSQL(THIS.this_nSemeqs,0)>>, <<IIF(THIS.this_lSenhdemps,1,0)>>, <<EscaparSQL(THIS.this_cSgrus)>>,
        <<EscaparSQL(THIS.this_cSigkeys)>>, <<EscaparSQL(THIS.this_cTitopca)>>, <<EscaparSQL(THIS.this_cTitopcn)>>, <<EscaparSQL(THIS.this_cTitopcs)>>, <<EscaparSQL(THIS.this_cTpfatps)>>,
        <<FormatarNumeroSQL(THIS.this_nTpopdevs,0)>>, <<FormatarNumeroSQL(THIS.this_nTpopfats,0)>>, <<FormatarNumeroSQL(THIS.this_nUnidims,0)>>, <<FormatarNumeroSQL(THIS.this_nUnihists,0)>>, <<FormatarNumeroSQL(THIS.this_nValmininvs,2)>>,
        <<EscaparSQL(THIS.this_cVersitefs)>>, <<FormatarNumeroSQL(THIS.this_nVlrminpar,2)>>, <<FormatarNumeroSQL(THIS.this_nTpcbars,0)>>,
        '', 0, 0, 0, 0,
        0, 0, '', 0, 0,
        0, 0, 0, 0, 0,
        0, 0, '', 0, 0,
        0, 0, 0, 0, 0,
        0, 0, 0, 0, '',
        '', '', '', '', '',
        '', 0, '', '', '',
        0, '', '', 0, 0,
        0, 0, 0, 0, 0,
        0, '', 0, 0, 0,
        '', '', '', '', '',
        '', 0, 0, '', ''
    );

    IF @nivel = 0 COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @nivel = 0
        BEGIN
            IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        END
    ELSE
        BEGIN
            IF XACT_STATE() = 1 ROLLBACK TRANSACTION Sp4cSigParam;
        END;
    THROW;
END CATCH
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir parametros do sistema:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "sigparamBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza o registro unico de parametros em SigCdPam e
    * SigCdPaC. Toca somente as colunas mapeadas em propriedade (as
    * colunas NOT NULL sem property, preenchidas so no Inserir, NAO
    * entram aqui - sobrescreve-las destruiria dado real ja gravado).
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso

        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
SET NOCOUNT ON;
DECLARE @nivel int = @@TRANCOUNT;
IF @nivel = 0 BEGIN TRANSACTION
ELSE SAVE TRANSACTION Sp4cSigParam;
BEGIN TRY
    UPDATE SigCdPam SET
        acertbals  = <<FormatarNumeroSQL(THIS.this_nAcertbals,0)>>, agcod = <<IIF(THIS.this_lAgcod,1,0)>>, agcor = <<IIF(THIS.this_lAgcor,1,0)>>, agemb = <<IIF(THIS.this_lAgemb,1,0)>>,
        agrupemph  = <<FormatarNumeroSQL(THIS.this_nAgrupemph,0)>>, agtam = <<IIF(THIS.this_lAgtam,1,0)>>, ajhorzs = <<FormatarNumeroSQL(THIS.this_nAjhorzs,0)>>, ajverts = <<FormatarNumeroSQL(THIS.this_nAjverts,0)>>,
        altpesas   = <<FormatarNumeroSQL(THIS.this_nAltpesas,0)>>, altqtdes = <<FormatarNumeroSQL(THIS.this_nAltqtdes,0)>>, arreds = <<FormatarNumeroSQL(THIS.this_nArreds,2)>>, autcomps = <<FormatarNumeroSQL(THIS.this_nAutcomps,0)>>,
        azulfs     = <<FormatarNumeroSQL(THIS.this_nAzulfs,4)>>, azulis = <<FormatarNumeroSQL(THIS.this_nAzulis,4)>>, baixas = <<FormatarNumeroSQL(THIS.this_nBaixas,0)>>, balbits = <<FormatarNumeroSQL(THIS.this_nBalbits,0)>>,
        balctrats  = <<IIF(THIS.this_lBalctrats,1,0)>>, balparids = <<FormatarNumeroSQL(THIS.this_nBalparids,0)>>, balportas = <<FormatarNumeroSQL(THIS.this_nBalportas,0)>>, baltppars = <<EscaparSQL(THIS.this_cBaltppars)>>,
        balvelocs  = <<FormatarNumeroSQL(THIS.this_nBalvelocs,0)>>, bloqcheqs = <<IIF(THIS.this_lBloqcheqs,1,0)>>, blqmemps = <<IIF(THIS.this_lBlqmemps,1,0)>>, cabrel = <<EscaparSQL(THIS.this_cCabrel)>>,
        canccreds  = <<FormatarNumeroSQL(THIS.this_nCanccreds,2)>>, cdchepents = <<EscaparSQL(THIS.this_cCdchepents)>>, cdchepsais = <<EscaparSQL(THIS.this_cCdchepsais)>>, cfis_int = <<EscaparSQL(THIS.this_cCfis_int)>>,
        cgruestps  = <<EscaparSQL(THIS.this_cCgruestps)>>, chkdtbars = <<IIF(THIS.this_lChkdtbars,1,0)>>, chkmins = <<IIF(THIS.this_lChkmins,1,0)>>, chqlcreds = <<IIF(THIS.this_lChqlcreds,1,0)>>,
        codopers   = <<FormatarNumeroSQL(THIS.this_nCodopers,0)>>, codprods = <<FormatarNumeroSQL(THIS.this_nCodprods,0)>>, coletors = <<FormatarNumeroSQL(THIS.this_nColetors,0)>>, comcargos = <<FormatarNumeroSQL(THIS.this_nComcargos,0)>>,
        comcontas  = <<EscaparSQL(THIS.this_cComcontas)>>, comgrupos = <<EscaparSQL(THIS.this_cComgrupos)>>, comiscvars = <<FormatarNumeroSQL(THIS.this_nComiscvars,0)>>, comisdvars = <<FormatarNumeroSQL(THIS.this_nComisdvars,0)>>,
        comlancas  = <<FormatarNumeroSQL(THIS.this_nComlancas,0)>>, commetods = <<FormatarNumeroSQL(THIS.this_nCommetods,0)>>, commoedas = <<EscaparSQL(THIS.this_cCommoedas)>>, conacertos = <<EscaparSQL(THIS.this_cConacertos)>>,
        concarts   = <<EscaparSQL(THIS.this_cConcarts)>>, conconfs = <<EscaparSQL(THIS.this_cConconfs)>>, congvaces = <<IIF(THIS.this_lCongvaces,1,0)>>, conjconvs = <<FormatarNumeroSQL(THIS.this_nConjconvs,0)>>,
        conreservs = <<EscaparSQL(THIS.this_cConreservs)>>, contaests = <<EscaparSQL(THIS.this_cContaests)>>, contajuros = <<EscaparSQL(THIS.this_cContajuros)>>, contapags = <<EscaparSQL(THIS.this_cContapags)>>,
        contapart  = <<EscaparSQL(THIS.this_cContapart)>>, contarecs = <<EscaparSQL(THIS.this_cContarecs)>>, contas = <<EscaparSQL(THIS.this_cContas)>>, ctdrcons = <<EscaparSQL(THIS.this_cCtdrcons)>>,
        ctomos     = <<EscaparSQL(THIS.this_cCtomos)>>, ctpadccs = <<EscaparSQL(THIS.this_cCtpadccs)>>, cunippads = <<EscaparSQL(THIS.this_cCunippads)>>, cunis = <<EscaparSQL(THIS.this_cCunis)>>,
        desmontas  = <<EscaparSQL(THIS.this_cDesmontas)>>, diafs = <<FormatarNumeroSQL(THIS.this_nDiafs,0)>>, diais = <<FormatarNumeroSQL(THIS.this_nDiais,0)>>, diasproces = <<FormatarNumeroSQL(THIS.this_nDiasproces,0)>>,
        diflancs   = <<FormatarNumeroSQL(THIS.this_nDiflancs,2)>>, difpesags = <<FormatarNumeroSQL(THIS.this_nDifpesags,2)>>, digprods = <<EscaparSQL(THIS.this_cDigprods)>>, diramex = <<EscaparSQL(THIS.this_cDiramex)>>,
        dircard    = <<EscaparSQL(THIS.this_cDircard)>>, dircontabv = <<EscaparSQL(THIS.this_cDircontabv)>>, dirfolha = <<EscaparSQL(THIS.this_cDirfolha)>>, dirimports = <<EscaparSQL(THIS.this_cDirimports)>>,
        dirlivrosv = <<EscaparSQL(THIS.this_cDirlivrosv)>>, dirponto = <<EscaparSQL(THIS.this_cDirponto)>>, dirremots = <<EscaparSQL(THIS.this_cDirremots)>>, dirsitef = <<EscaparSQL(THIS.this_cDirsitef)>>,
        dirvisa    = <<EscaparSQL(THIS.this_cDirvisa)>>, divops = <<EscaparSQL(THIS.this_cDivops)>>, dopbxests = <<EscaparSQL(THIS.this_cDopbxests)>>, dopcomps = <<EscaparSQL(THIS.this_cDopcomps)>>,
        dopebals   = <<EscaparSQL(THIS.this_cDopebals)>>, dopecitens = <<EscaparSQL(THIS.this_cDopecitens)>>, dopemphs = <<EscaparSQL(THIS.this_cDopemphs)>>, dopentaus = <<EscaparSQL(THIS.this_cDopentaus)>>,
        dopentauts = <<EscaparSQL(THIS.this_cDopentauts)>>, dopenvels = <<EscaparSQL(THIS.this_cDopenvels)>>, dopes = <<EscaparSQL(THIS.this_cDopes)>>, doppecf2s = <<EscaparSQL(THIS.this_cDoppecf2s)>>,
        doppecfs   = <<EscaparSQL(THIS.this_cDoppecfs)>>, doppedcs = <<EscaparSQL(THIS.this_cDoppedcs)>>, dopppads = <<EscaparSQL(THIS.this_cDopppads)>>, doppservs = <<EscaparSQL(THIS.this_cDoppservs)>>,
        dopreqcs   = <<EscaparSQL(THIS.this_cDopreqcs)>>, dopservs = <<EscaparSQL(THIS.this_cDopservs)>>, doptrfcps = <<EscaparSQL(THIS.this_cDoptrfcps)>>, drivets = <<EscaparSQL(THIS.this_cDrivets)>>,
        emltptable = <<FormatarNumeroSQL(THIS.this_nEmltptable,0)>>, empmasters = <<EscaparSQL(THIS.this_cEmpmasters)>>, especie_in = <<EscaparSQL(THIS.this_cEspecie_in)>>, gesind = <<FormatarNumeroSQL(THIS.this_nGesind,0)>>,
        globautos  = <<FormatarNumeroSQL(THIS.this_nGlobautos,0)>>, grdrcons = <<EscaparSQL(THIS.this_cGrdrcons)>>, grpadats = <<EscaparSQL(THIS.this_cGrpadats)>>, grpadclis = <<EscaparSQL(THIS.this_cGrpadclis)>>,
        grpadfors  = <<EscaparSQL(THIS.this_cGrpadfors)>>, grpadmsts = <<EscaparSQL(THIS.this_cGrpadmsts)>>, grpadpes = <<EscaparSQL(THIS.this_cGrpadpes)>>, grpadresps = <<EscaparSQL(THIS.this_cGrpadresps)>>,
        grpadvens  = <<EscaparSQL(THIS.this_cGrpadvens)>>, grpmos = <<EscaparSQL(THIS.this_cGrpmos)>>, grpsedexs = <<EscaparSQL(THIS.this_cGrpsedexs)>>, grpurifics = <<EscaparSQL(THIS.this_cGrpurifics)>>,
        grrateios  = <<EscaparSQL(THIS.this_cGrrateios)>>, grtrans = <<EscaparSQL(THIS.this_cGrtrans)>>, gruacertos = <<EscaparSQL(THIS.this_cGruacertos)>>, grucarts = <<EscaparSQL(THIS.this_cGrucarts)>>,
        gruconfs   = <<EscaparSQL(THIS.this_cGruconfs)>>, grupoccbs = <<EscaparSQL(THIS.this_cGrupoccbs)>>, grupoests = <<EscaparSQL(THIS.this_cGrupoests)>>, grupojuros = <<EscaparSQL(THIS.this_cGrupojuros)>>,
        grupopags  = <<EscaparSQL(THIS.this_cGrupopags)>>, grupopart = <<EscaparSQL(THIS.this_cGrupopart)>>, gruporecs = <<EscaparSQL(THIS.this_cGruporecs)>>, grupos = <<EscaparSQL(THIS.this_cGrupos)>>,
        grureservs = <<EscaparSQL(THIS.this_cGrureservs)>>, habcors = <<FormatarNumeroSQL(THIS.this_nHabcors,0)>>, habembs = <<FormatarNumeroSQL(THIS.this_nHabembs,0)>>, habtams = <<FormatarNumeroSQL(THIS.this_nHabtams,0)>>,
        habtifs    = <<FormatarNumeroSQL(THIS.this_nHabtifs,0)>>, habtras = <<FormatarNumeroSQL(THIS.this_nHabtras,0)>>, hists = <<EscaparSQL(THIS.this_cHists)>>, imgrels = <<EscaparSQL(THIS.this_cImgrels)>>,
        impcheqs   = <<FormatarNumeroSQL(THIS.this_nImpcheqs,0)>>, impetis = <<FormatarNumeroSQL(THIS.this_nImpetis,0)>>, jurocarts = <<FormatarNumeroSQL(THIS.this_nJurocarts,0)>>, liblcreds = <<IIF(THIS.this_lLiblcreds,1,0)>>,
        libobss    = <<FormatarNumeroSQL(THIS.this_nLibobss,0)>>, limvalits = <<FormatarNumeroSQL(THIS.this_nLimvalits,2)>>, logos = <<EscaparSQL(THIS.this_cLogos)>>, logtrans = <<FormatarNumeroSQL(THIS.this_nLogtrans,0)>>,
        markupcvs  = <<FormatarNumeroSQL(THIS.this_nMarkupcvs,6)>>, mascnums = <<FormatarNumeroSQL(THIS.this_nMascnums,0)>>, matpetqs = <<FormatarNumeroSQL(THIS.this_nMatpetqs,0)>>, moeccbs = <<EscaparSQL(THIS.this_cMoeccbs)>>,
        moecentral = <<EscaparSQL(THIS.this_cMoecentral)>>, moecents = <<EscaparSQL(THIS.this_cMoecents)>>, moedacheqs = <<EscaparSQL(THIS.this_cMoedacheqs)>>, moedaps = <<EscaparSQL(THIS.this_cMoedaps)>>,
        moedetqs   = <<EscaparSQL(THIS.this_cMoedetqs)>>, moelimes = <<EscaparSQL(THIS.this_cMoelimes)>>, moemetals = <<EscaparSQL(THIS.this_cMoemetals)>>, moemos = <<EscaparSQL(THIS.this_cMoemos)>>,
        moepadvens = <<EscaparSQL(THIS.this_cMoepadvens)>>, mudahists = <<FormatarNumeroSQL(THIS.this_nMudahists,0)>>, ncasas = <<FormatarNumeroSQL(THIS.this_nNcasas,0)>>, ncchequeps = <<FormatarNumeroSQL(THIS.this_nNcchequeps,0)>>,
        ndeslv     = <<FormatarNumeroSQL(THIS.this_nNdeslv,2)>>, ndocks = <<FormatarNumeroSQL(THIS.this_nNdocks,0)>>, nmaximpeti = <<FormatarNumeroSQL(THIS.this_nNmaximpeti,0)>>, nmaxtpetis = <<FormatarNumeroSQL(THIS.this_nNmaxtpetis,0)>>,
        nminpont   = <<FormatarNumeroSQL(THIS.this_nNminpont,0)>>, nnfftcls = <<FormatarNumeroSQL(THIS.this_nNnfftcls,4)>>, nnfftlns = <<FormatarNumeroSQL(THIS.this_nNnfftlns,4)>>, ntmpapps = <<FormatarNumeroSQL(THIS.this_nNtmpapps,0)>>,
        ntmpchks   = <<FormatarNumeroSQL(THIS.this_nNtmpchks,0)>>, numips = <<EscaparSQL(THIS.this_cNumips)>>, nviaprots = <<FormatarNumeroSQL(THIS.this_nNviaprots,0)>>, ocoetiqs = <<FormatarNumeroSQL(THIS.this_nOcoetiqs,0)>>,
        opconfors  = <<EscaparSQL(THIS.this_cOpconfors)>>, opconrclis = <<EscaparSQL(THIS.this_cOpconrclis)>>, opconrfors = <<EscaparSQL(THIS.this_cOpconrfors)>>, opconsers = <<EscaparSQL(THIS.this_cOpconsers)>>,
        opconsljs  = <<EscaparSQL(THIS.this_cOpconsljs)>>, opdevols = <<EscaparSQL(THIS.this_cOpdevols)>>, oppends = <<FormatarNumeroSQL(THIS.this_nOppends,0)>>, oprepos = <<FormatarNumeroSQL(THIS.this_nOprepos,0)>>,
        opvendas   = <<EscaparSQL(THIS.this_cOpvendas)>>, ouros = <<EscaparSQL(THIS.this_cOuros)>>, pdvcchqs = <<FormatarNumeroSQL(THIS.this_nPdvcchqs,0)>>, perlocals = <<IIF(THIS.this_lPerlocals,1,0)>>,
        pesoetqs   = <<FormatarNumeroSQL(THIS.this_nPesoetqs,0)>>, pmetals = <<FormatarNumeroSQL(THIS.this_nPmetals,3)>>, prevprods = <<FormatarNumeroSQL(THIS.this_nPrevprods,0)>>, prodfis = <<FormatarNumeroSQL(THIS.this_nProdfis,0)>>,
        prvendas   = <<EscaparSQL(THIS.this_cPrvendas)>>, reffetqs = <<FormatarNumeroSQL(THIS.this_nReffetqs,0)>>, repos = <<FormatarNumeroSQL(THIS.this_nRepos,0)>>, rescartao = <<FormatarNumeroSQL(THIS.this_nRescartao,0)>>,
        rescheque  = <<FormatarNumeroSQL(THIS.this_nRescheque,0)>>, resconta = <<FormatarNumeroSQL(THIS.this_nResconta,0)>>, resforma = <<FormatarNumeroSQL(THIS.this_nResforma,0)>>, resimps = <<FormatarNumeroSQL(THIS.this_nResimps,0)>>,
        reslanca   = <<FormatarNumeroSQL(THIS.this_nReslanca,0)>>, reslanfor = <<FormatarNumeroSQL(THIS.this_nReslanfor,0)>>, resqtdes = <<FormatarNumeroSQL(THIS.this_nResqtdes,0)>>, resvende = <<FormatarNumeroSQL(THIS.this_nResvende,0)>>,
        serasas    = <<FormatarNumeroSQL(THIS.this_nSerasas,0)>>, serie_int = <<EscaparSQL(THIS.this_cSerie_int)>>, sinals = <<FormatarNumeroSQL(THIS.this_nSinals,0)>>, sistef = <<FormatarNumeroSQL(THIS.this_nSistef,0)>>,
        situas     = <<EscaparSQL(THIS.this_cSituas)>>, tipoestos = <<FormatarNumeroSQL(THIS.this_nTipoestos,0)>>, tipoetqs = <<FormatarNumeroSQL(THIS.this_nTipoetqs,0)>>, topes = <<FormatarNumeroSQL(THIS.this_nTopes,0)>>,
        tpcbars    = <<FormatarNumeroSQL(THIS.this_nTpcbars,0)>>, tpcongs = <<FormatarNumeroSQL(THIS.this_nTpcongs,0)>>, tpetipads = <<FormatarNumeroSQL(THIS.this_nTpetipads,0)>>, tphists = <<FormatarNumeroSQL(THIS.this_nTphists,0)>>,
        tpinstalas = <<EscaparSQL(THIS.this_cTpinstalas)>>, tplechqs = <<EscaparSQL(THIS.this_cTplechqs)>>, tpopentaus = <<EscaparSQL(THIS.this_cTpopentaus)>>, tpourexps = <<EscaparSQL(THIS.this_cTpourexps)>>,
        tppesas    = <<FormatarNumeroSQL(THIS.this_nTppesas,0)>>, tpprecos = <<FormatarNumeroSQL(THIS.this_nTpprecos,0)>>, tptrans = <<EscaparSQL(THIS.this_cTptrans)>>, transfencs = <<EscaparSQL(THIS.this_cTransfencs)>>,
        transfres  = <<EscaparSQL(THIS.this_cTransfres)>>, unidetqs = <<FormatarNumeroSQL(THIS.this_nUnidetqs,0)>>, valdevs = <<FormatarNumeroSQL(THIS.this_nValdevs,0)>>, vendnts = <<EscaparSQL(THIS.this_cVendnts)>>,
        verdefs    = <<FormatarNumeroSQL(THIS.this_nVerdefs,4)>>, verdeis = <<FormatarNumeroSQL(THIS.this_nVerdeis,4)>>, vermefs = <<FormatarNumeroSQL(THIS.this_nVermefs,4)>>, vermeis = <<FormatarNumeroSQL(THIS.this_nVermeis,4)>>,
        viacarta   = <<FormatarNumeroSQL(THIS.this_nViacarta,0)>>, calccusts = <<FormatarNumeroSQL(THIS.this_nCalccusts,0)>>
    WHERE cidchaves = <<EscaparSQL(THIS.this_cCidChaves)>>;

    UPDATE SigCdPaC SET
        acebals    = <<FormatarNumeroSQL(THIS.this_nAcebals,0)>>, acroppds = <<IIF(THIS.this_lAcroppds,1,0)>>, agregaods = <<FormatarNumeroSQL(THIS.this_nAgregaods,0)>>, agrupreqs = <<FormatarNumeroSQL(THIS.this_nAgrupreqs,0)>>,
        ajdens     = <<FormatarNumeroSQL(THIS.this_nAjdens,0)>>, ajvelos = <<FormatarNumeroSQL(THIS.this_nAjvelos,0)>>, audmov = <<FormatarNumeroSQL(THIS.this_nAudmov,0)>>, barindivs = <<FormatarNumeroSQL(THIS.this_nBarindivs,0)>>,
        blqtits    = <<FormatarNumeroSQL(THIS.this_nBlqtits,0)>>, bonifics = <<FormatarNumeroSQL(THIS.this_nBonifics,2)>>, brilhantes = <<EscaparSQL(THIS.this_cBrilhantes)>>, bxods = <<FormatarNumeroSQL(THIS.this_nBxods,0)>>,
        calcbipis  = <<FormatarNumeroSQL(THIS.this_nCalcbipis,0)>>, calccustos = <<FormatarNumeroSQL(THIS.this_nCalccustos,0)>>, calccusts = <<FormatarNumeroSQL(THIS.this_nCalccusts,0)>>, canaudits = <<FormatarNumeroSQL(THIS.this_nCanaudits,0)>>,
        casas      = <<FormatarNumeroSQL(THIS.this_nCasas,0)>>, cdirctp1s = <<EscaparSQL(THIS.this_cCdirctp1s)>>, cdirctp2s = <<EscaparSQL(THIS.this_cCdirctp2s)>>, cdirexpi = <<EscaparSQL(THIS.this_cCdirexpi)>>,
        cdirhcards = <<EscaparSQL(THIS.this_cCdirhcards)>>, cfghisics = <<FormatarNumeroSQL(THIS.this_nCfghisics,0)>>, cgrucfxs = <<EscaparSQL(THIS.this_cCgrucfxs)>>, chkfp = <<FormatarNumeroSQL(THIS.this_nChkfp,0)>>,
        chkmarkups = <<FormatarNumeroSQL(THIS.this_nChkmarkups,0)>>, cifcnpjs = <<EscaparSQL(THIS.this_cCifcnpjs)>>, cifconts = <<EscaparSQL(THIS.this_cCifconts)>>, cifendes = <<EscaparSQL(THIS.this_cCifendes)>>,
        cifexes    = <<EscaparSQL(THIS.this_cCifexes)>>, cifies = <<EscaparSQL(THIS.this_cCifies)>>, cifims = <<EscaparSQL(THIS.this_cCifims)>>, ciflinha1s = <<EscaparSQL(THIS.this_cCiflinha1s)>>,
        ciflinha2s = <<EscaparSQL(THIS.this_cCiflinha2s)>>, cifnlaudos = <<EscaparSQL(THIS.this_cCifnlaudos)>>, cifnmapls = <<EscaparSQL(THIS.this_cCifnmapls)>>, cifnmsofts = <<EscaparSQL(THIS.this_cCifnmsofts)>>,
        cifnumapls = <<EscaparSQL(THIS.this_cCifnumapls)>>, ciftels = <<EscaparSQL(THIS.this_cCiftels)>>, cifvrsofts = <<EscaparSQL(THIS.this_cCifvrsofts)>>, clockecfs = <<FormatarNumeroSQL(THIS.this_nClockecfs,0)>>,
        concmvs    = <<EscaparSQL(THIS.this_cConcmvs)>>, consscpf = <<FormatarNumeroSQL(THIS.this_nConsscpf,0)>>, contars = <<EscaparSQL(THIS.this_cContars)>>, conteudodaruma = <<EscaparSQL(THIS.this_cConteudodaruma)>>,
        conteudogne = <<EscaparSQL(THIS.this_cConteudogne)>>, contran = <<EscaparSQL(THIS.this_cContran)>>, cproeqs = <<FormatarNumeroSQL(THIS.this_nCproeqs,0)>>, cprxcpts = <<EscaparSQL(THIS.this_cCprxcpts)>>,
        csencpts   = <<EscaparSQL(THIS.this_cCsencpts)>>, csenprxs = <<EscaparSQL(THIS.this_cCsenprxs)>>, ctvendacs = <<EscaparSQL(THIS.this_cCtvendacs)>>, cusucpts = <<EscaparSQL(THIS.this_cCusucpts)>>,
        cusuprxs   = <<EscaparSQL(THIS.this_cCusuprxs)>>, cverblibs = <<EscaparSQL(THIS.this_cCverblibs)>>, cvercoteps = <<EscaparSQL(THIS.this_cCvercoteps)>>, cvererpafs = <<EscaparSQL(THIS.this_cCvererpafs)>>,
        ddcongps   = <<FormatarNumeroSQL(THIS.this_nDdcongps,0)>>, diasents = <<EscaparSQL(THIS.this_cDiasents)>>, dircat44 = <<EscaparSQL(THIS.this_cDircat44)>>, dirdaruma = <<EscaparSQL(THIS.this_cDirdaruma)>>,
        dirempcp   = <<EscaparSQL(THIS.this_cDirempcp)>>, dirempms = <<EscaparSQL(THIS.this_cDirempms)>>, direxpms = <<EscaparSQL(THIS.this_cDirexpms)>>, direxports = <<EscaparSQL(THIS.this_cDirexports)>>,
        direxpsdfs = <<EscaparSQL(THIS.this_cDirexpsdfs)>>, dirgne = <<EscaparSQL(THIS.this_cDirgne)>>, dirintbis = <<EscaparSQL(THIS.this_cDirintbis)>>, dirnfp = <<EscaparSQL(THIS.this_cDirnfp)>>,
        dirrecams  = <<EscaparSQL(THIS.this_cDirrecams)>>, dirrecsp = <<EscaparSQL(THIS.this_cDirrecsp)>>, dirresta = <<EscaparSQL(THIS.this_cDirresta)>>, dirrps = <<EscaparSQL(THIS.this_cDirrps)>>,
        dopcortam  = <<EscaparSQL(THIS.this_cDopcortam)>>, dopecomm = <<EscaparSQL(THIS.this_cDopecomm)>>, dopests = <<EscaparSQL(THIS.this_cDopests)>>, dopetiqs = <<EscaparSQL(THIS.this_cDopetiqs)>>,
        dopimpplan = <<EscaparSQL(THIS.this_cDopimpplan)>>, doppedcon = <<EscaparSQL(THIS.this_cDoppedcon)>>, doprbt = <<EscaparSQL(THIS.this_cDoprbt)>>, doptrfped = <<EscaparSQL(THIS.this_cDoptrfped)>>,
        dopzers    = <<EscaparSQL(THIS.this_cDopzers)>>, dspdirarqs = <<EscaparSQL(THIS.this_cDspdirarqs)>>, dspdirftp = <<EscaparSQL(THIS.this_cDspdirftp)>>, dspftp = <<EscaparSQL(THIS.this_cDspftp)>>,
        dspsenftp  = <<EscaparSQL(THIS.this_cDspsenftp)>>, dspusuftp = <<EscaparSQL(THIS.this_cDspusuftp)>>, estmins = <<FormatarNumeroSQL(THIS.this_nEstmins,0)>>, etiqzeros = <<FormatarNumeroSQL(THIS.this_nEtiqzeros,0)>>,
        etqseps    = <<FormatarNumeroSQL(THIS.this_nEtqseps,0)>>, exiblogos = <<FormatarNumeroSQL(THIS.this_nExiblogos,0)>>, fatmasters = <<FormatarNumeroSQL(THIS.this_nFatmasters,2)>>, fatorbarra = <<FormatarNumeroSQL(THIS.this_nFatorbarra,0)>>,
        ftabelas   = <<EscaparSQL(THIS.this_cFtabelas)>>, gdmimvs = <<FormatarNumeroSQL(THIS.this_nGdmimvs,0)>>, gerpcps = <<FormatarNumeroSQL(THIS.this_nGerpcps,0)>>, grucmvs = <<EscaparSQL(THIS.this_cGrucmvs)>>,
        grutran    = <<EscaparSQL(THIS.this_cGrutran)>>, iapgrcs = <<FormatarNumeroSQL(THIS.this_nIapgrcs,0)>>, inibescs = <<FormatarNumeroSQL(THIS.this_nInibescs,0)>>, iportaprxs = <<FormatarNumeroSQL(THIS.this_nIportaprxs,0)>>,
        itiras     = <<FormatarNumeroSQL(THIS.this_nItiras,0)>>, lensenha = <<FormatarNumeroSQL(THIS.this_nLensenha,0)>>, libtremps = <<FormatarNumeroSQL(THIS.this_nLibtremps,0)>>, listacli = <<FormatarNumeroSQL(THIS.this_nListacli,0)>>,
        logetiqs   = <<FormatarNumeroSQL(THIS.this_nLogetiqs,0)>>, lstprors = <<FormatarNumeroSQL(THIS.this_nLstprors,0)>>, matprincs = <<EscaparSQL(THIS.this_cMatprincs)>>, matsec = <<EscaparSQL(THIS.this_cMatsec)>>,
        maximagens = <<FormatarNumeroSQL(THIS.this_nMaximagens,0)>>, mespends = <<FormatarNumeroSQL(THIS.this_nMespends,0)>>, mesvencs = <<FormatarNumeroSQL(THIS.this_nMesvencs,0)>>, mmvencs = <<FormatarNumeroSQL(THIS.this_nMmvencs,0)>>,
        moemasters = <<EscaparSQL(THIS.this_cMoemasters)>>, movautos = <<FormatarNumeroSQL(THIS.this_nMovautos,0)>>, movopevs = <<FormatarNumeroSQL(THIS.this_nMovopevs,0)>>, nblosenhas = <<FormatarNumeroSQL(THIS.this_nNblosenhas,0)>>,
        nchkfols   = <<FormatarNumeroSQL(THIS.this_nNchkfols,0)>>, nchksubgrs = <<FormatarNumeroSQL(THIS.this_nNchksubgrs,0)>>, ncustmzers = <<FormatarNumeroSQL(THIS.this_nNcustmzers,0)>>, ndfechas = <<FormatarNumeroSQL(THIS.this_nNdfechas,0)>>,
        ndiasenhas = <<FormatarNumeroSQL(THIS.this_nNdiasenhas,0)>>, nestmins = <<FormatarNumeroSQL(THIS.this_nNestmins,0)>>, nfambiente = <<FormatarNumeroSQL(THIS.this_nNfambiente,0)>>, nfhverao = <<FormatarNumeroSQL(THIS.this_nNfhverao,0)>>,
        nifdecvals = <<FormatarNumeroSQL(THIS.this_nNifdecvals,0)>>, njpgpdfs = <<FormatarNumeroSQL(THIS.this_nNjpgpdfs,0)>>, nlargimgs = <<FormatarNumeroSQL(THIS.this_nNlargimgs,0)>>, nmeses = <<FormatarNumeroSQL(THIS.this_nNmeses,0)>>,
        nrlocsorts = <<FormatarNumeroSQL(THIS.this_nNrlocsorts,0)>>, ntensenhas = <<FormatarNumeroSQL(THIS.this_nNtensenhas,0)>>, ntmpcis = <<FormatarNumeroSQL(THIS.this_nNtmpcis,0)>>, ntpdecs = <<FormatarNumeroSQL(THIS.this_nNtpdecs,0)>>,
        nufexs     = <<FormatarNumeroSQL(THIS.this_nNufexs,0)>>, nufobrigs = <<FormatarNumeroSQL(THIS.this_nNufobrigs,0)>>, obsaudts = <<FormatarNumeroSQL(THIS.this_nObsaudts,0)>>, obsemail = <<FormatarNumeroSQL(THIS.this_nObsemail,0)>>,
        opecmvs    = <<EscaparSQL(THIS.this_cOpecmvs)>>, oppdcompra = <<EscaparSQL(THIS.this_cOppdcompra)>>, opzers = <<FormatarNumeroSQL(THIS.this_nOpzers,0)>>, ordcongps = <<FormatarNumeroSQL(THIS.this_nOrdcongps,0)>>,
        pafecfs    = <<FormatarNumeroSQL(THIS.this_nPafecfs,0)>>, percomis = <<FormatarNumeroSQL(THIS.this_nPercomis,2)>>, perfiltros = <<FormatarNumeroSQL(THIS.this_nPerfiltros,0)>>, pesmedmtpr = <<FormatarNumeroSQL(THIS.this_nPesmedmtpr,0)>>,
        pjuros     = <<FormatarNumeroSQL(THIS.this_nPjuros,2)>>, pmulta = <<FormatarNumeroSQL(THIS.this_nPmulta,2)>>, qdiascar = <<FormatarNumeroSQL(THIS.this_nQdiascar,0)>>, qtdgers = <<FormatarNumeroSQL(THIS.this_nQtdgers,0)>>,
        qtdias     = <<FormatarNumeroSQL(THIS.this_nQtdias,0)>>, qtdmarpar = <<FormatarNumeroSQL(THIS.this_nQtdmarpar,0)>>, qtprdts = <<FormatarNumeroSQL(THIS.this_nQtprdts,0)>>, reccart = <<FormatarNumeroSQL(THIS.this_nReccart,0)>>,
        resvdets   = <<FormatarNumeroSQL(THIS.this_nResvdets,0)>>, rinvcus = <<FormatarNumeroSQL(THIS.this_nRinvcus,0)>>, rinvemp = <<EscaparSQL(THIS.this_cRinvemp)>>, rinvicm = <<FormatarNumeroSQL(THIS.this_nRinvicm,0)>>,
        rinvmed    = <<FormatarNumeroSQL(THIS.this_nRinvmed,0)>>, rinvneg = <<FormatarNumeroSQL(THIS.this_nRinvneg,0)>>, rinvp3p = <<FormatarNumeroSQL(THIS.this_nRinvp3p,0)>>, rinvpep = <<FormatarNumeroSQL(THIS.this_nRinvpep,0)>>,
        rinvpos    = <<FormatarNumeroSQL(THIS.this_nRinvpos,0)>>, rinvpp3 = <<FormatarNumeroSQL(THIS.this_nRinvpp3,0)>>, rinvpro = <<FormatarNumeroSQL(THIS.this_nRinvpro,0)>>, rinvpsi = <<FormatarNumeroSQL(THIS.this_nRinvpsi,0)>>,
        rinvuep    = <<FormatarNumeroSQL(THIS.this_nRinvuep,0)>>, rinvven = <<FormatarNumeroSQL(THIS.this_nRinvven,0)>>, sacgdus = <<FormatarNumeroSQL(THIS.this_nSacgdus,0)>>, semeqs = <<FormatarNumeroSQL(THIS.this_nSemeqs,0)>>,
        senhdemps  = <<IIF(THIS.this_lSenhdemps,1,0)>>, sgrus = <<EscaparSQL(THIS.this_cSgrus)>>, sigkeys = <<EscaparSQL(THIS.this_cSigkeys)>>, titopca = <<EscaparSQL(THIS.this_cTitopca)>>,
        titopcn    = <<EscaparSQL(THIS.this_cTitopcn)>>, titopcs = <<EscaparSQL(THIS.this_cTitopcs)>>, tpfatps = <<EscaparSQL(THIS.this_cTpfatps)>>, tpopdevs = <<FormatarNumeroSQL(THIS.this_nTpopdevs,0)>>,
        tpopfats   = <<FormatarNumeroSQL(THIS.this_nTpopfats,0)>>, unidims = <<FormatarNumeroSQL(THIS.this_nUnidims,0)>>, unihists = <<FormatarNumeroSQL(THIS.this_nUnihists,0)>>, valmininvs = <<FormatarNumeroSQL(THIS.this_nValmininvs,2)>>,
        versitefs  = <<EscaparSQL(THIS.this_cVersitefs)>>, vlrminpar = <<FormatarNumeroSQL(THIS.this_nVlrminpar,2)>>, tpcbars = <<FormatarNumeroSQL(THIS.this_nTpcbars,0)>>
    WHERE cidchaves = <<EscaparSQL(THIS.this_cCidChaves)>>;

    IF @nivel = 0 COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @nivel = 0
        BEGIN
            IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        END
    ELSE
        BEGIN
            IF XACT_STATE() = 1 ROLLBACK TRANSACTION Sp4cSigParam;
        END;
    THROW;
END CATCH
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar parametros do sistema:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "sigparamBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE