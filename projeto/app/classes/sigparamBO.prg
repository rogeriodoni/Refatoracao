*====================================================================
* sigparamBO.prg
*
* Business Object do formulario Parametros do Sistema (SIGPARAM)
* Tabelas: SigCdPam (parametros gerais) e SigCdPaC (parametros complementares)
* Herda de: BusinessBase
*
* Convencao de nomes das propriedades (espelham a coluna do banco):
*   SigCdPam -> this_<tipo><Coluna>      ex: this_cGrupos      (coluna grupos)
*   SigCdPaC -> this_<tipo>Pc<Coluna>    ex: this_nPcCasas     (coluna casas)
*   tipo: c = char/text, n = numeric/int, l = bit, d = datetime
* O prefixo Pc existe porque calccusts e tpcbars aparecem nas duas tabelas.
* Ambas as tabelas tem um unico registro de parametros, chave cidchaves.
*====================================================================

DEFINE CLASS sigparamBO AS BusinessBase

    *-- Controle das tabelas e cursores usados pelo formulario
    this_cTabelaComplemento = "SigCdPaC"
    this_cCursorPam         = "cursor_4c_SigCdPam"
    this_cCursorPac         = "cursor_4c_SigCdPaC"
    this_cMensagemErro      = ""

    *-- Controle da carga/gravacao (tres tabelas de registro unico)
    this_lExistePam   = .F.
    this_lExistePac   = .F.
    this_lExistePafP  = .F.
    this_cCidPafP     = ""
    this_cColsSQL     = ""
    this_cValsSQL     = ""
    this_cSetSQL      = ""

    *-- Campos compostos / apoio do form
    this_lApresentaMatriz = .F.               && 1o caractere de ctpadccs ("X")
    this_cGdcon = ""                          && grdrcons (esq 10) Grupo Despesa Conserto
    this_cGrcon = ""                          && grdrcons (dir 10) Grupo Receita Conserto
    this_cCdcon = ""                          && ctdrcons (esq 10) Conta Despesa Conserto
    this_cCrcon = ""                          && ctdrcons (dir 10) Conta Receita Conserto
    this_lValidarPrefixo = .T.                && .F. quando o usuario nao tem a aba de produtos (ADMIN)
    this_nPaginaFoco = 0                      && aba onde a validacao falhou
    this_cCampoFoco  = ""                     && controle LEGADO que recebe o foco

    *-- Copia dos valores carregados das colunas text (so regrava se mudou)
    this_cOrigPamLogos   = ""
    this_cOrigPamCabrel  = ""
    this_cOrigPamImgrels = ""
    this_cOrigPacLogos   = ""
    this_cOrigPacGne     = ""
    this_cOrigPacDaruma  = ""

    *-- ================= SigCdPam =================
    this_cVendnts = ""                        && vendnts char(10)
    this_nDifpesags = 0                       && difpesags numeric(4,2)
    this_cGrpsedexs = ""                      && grpsedexs char(3)
    this_nAjhorzs = 0                         && ajhorzs numeric(3,0)
    this_nAjverts = 0                         && ajverts numeric(2,0)
    this_nAltpesas = 0                        && altpesas numeric(1,0)
    this_nAutcomps = 0                        && autcomps numeric(1,0)
    this_nBaixas = 0                          && baixas numeric(1,0)
    this_lBloqcheqs = .F.                     && bloqcheqs bit
    this_nCanccreds = 0                       && canccreds numeric(11,2)
    this_nCodprods = 0                        && codprods numeric(2,0)
    this_nColetors = 0                        && coletors numeric(1,0)
    this_nComcargos = 0                       && comcargos numeric(1,0)
    this_cComcontas = ""                      && comcontas char(10)
    this_cComgrupos = ""                      && comgrupos char(10)
    this_nComlancas = 0                       && comlancas numeric(1,0)
    this_nCommetods = 0                       && commetods numeric(1,0)
    this_cCommoedas = ""                      && commoedas char(3)
    this_cConacertos = ""                     && conacertos char(10)
    this_cConconfs = ""                       && conconfs char(10)
    this_nConjconvs = 0                       && conjconvs numeric(1,0)
    this_cConreservs = ""                     && conreservs char(10)
    this_cContaests = ""                      && contaests char(10)
    this_cContajuros = ""                     && contajuros char(10)
    this_cContapags = ""                      && contapags char(10)
    this_cContarecs = ""                      && contarecs char(10)
    this_cContas = ""                         && contas char(10)
    this_cCunippads = ""                      && cunippads char(3)
    this_cCunis = ""                          && cunis char(3)
    this_dDatalts = {}                        && datalts datetime
    this_nDiaprors = 0                        && diaprors numeric(3,0)
    this_cDigprods = ""                       && digprods char(1)
    this_cDopes = ""                          && dopes char(20)
    this_cDopppads = ""                       && dopppads char(20)
    this_cDrivets = ""                        && drivets char(30)
    this_nGesind = 0                          && gesind numeric(1,0)
    this_cGrpadclis = ""                      && grpadclis char(10)
    this_cGrpadfors = ""                      && grpadfors char(10)
    this_cGrpadmsts = ""                      && grpadmsts char(10)
    this_cGrpadvens = ""                      && grpadvens char(10)
    this_cGruacertos = ""                     && gruacertos char(10)
    this_cGruconfs = ""                       && gruconfs char(10)
    this_cGrupoests = ""                      && grupoests char(10)
    this_cGrupojuros = ""                     && grupojuros char(10)
    this_cGrupopags = ""                      && grupopags char(10)
    this_cGruporecs = ""                      && gruporecs char(10)
    this_cGrupos = ""                         && grupos char(10)
    this_cGrureservs = ""                     && grureservs char(10)
    this_nHabcors = 0                         && habcors numeric(1,0)
    this_nHabembs = 0                         && habembs numeric(1,0)
    this_nHabtams = 0                         && habtams numeric(1,0)
    this_nHabtifs = 0                         && habtifs numeric(1,0)
    this_nHabtras = 0                         && habtras numeric(1,0)
    this_nImpetis = 0                         && impetis numeric(1,0)
    this_nMatpetqs = 0                        && matpetqs numeric(1,0)
    this_cTplechqs = ""                       && tplechqs char(1)
    this_cMoedacheqs = ""                     && moedacheqs char(3)
    this_cMoedaps = ""                        && moedaps char(3)
    this_cMoedetqs = ""                       && moedetqs char(3)
    this_cMoepadvens = ""                     && moepadvens char(3)
    this_nMudahists = 0                       && mudahists numeric(1,0)
    this_cOpconfors = ""                      && opconfors char(20)
    this_cOpconrclis = ""                     && opconrclis char(20)
    this_cOpconrfors = ""                     && opconrfors char(20)
    this_cOpconsers = ""                      && opconsers char(20)
    this_cOpconsljs = ""                      && opconsljs char(20)
    this_cOpdevols = ""                       && opdevols char(20)
    this_cOpvendas = ""                       && opvendas char(20)
    this_nPesoetqs = 0                        && pesoetqs numeric(1,0)
    this_nPrevprods = 0                       && prevprods numeric(4,0)
    this_nProdfis = 0                         && prodfis numeric(1,0)
    this_cPrvendas = ""                       && prvendas char(1)
    this_nReffetqs = 0                        && reffetqs numeric(1,0)
    this_nRescartao = 0                       && rescartao numeric(1,0)
    this_nRescheque = 0                       && rescheque numeric(1,0)
    this_nResconta = 0                        && resconta numeric(1,0)
    this_nResforma = 0                        && resforma numeric(1,0)
    this_nReslanca = 0                        && reslanca numeric(1,0)
    this_nReslanfor = 0                       && reslanfor numeric(1,0)
    this_nResvende = 0                        && resvende numeric(1,0)
    this_nTipoestos = 0                       && tipoestos numeric(1,0)
    this_nTipoetqs = 0                        && tipoetqs numeric(1,0)
    this_nTpcbars = 0                         && tpcbars numeric(1,0)
    this_nTppesas = 0                         && tppesas numeric(1,0)
    this_cTransfres = ""                      && transfres char(20)
    this_nUnidetqs = 0                        && unidetqs numeric(1,0)
    this_cUsuars = ""                         && usuars char(10)
    this_nValdevs = 0                         && valdevs numeric(5,0)
    this_nAcertbals = 0                       && acertbals numeric(1,0)
    this_nBalbits = 0                         && balbits numeric(2,0)
    this_nBalparids = 0                       && balparids numeric(2,0)
    this_nBalportas = 0                       && balportas numeric(1,0)
    this_cBaltppars = ""                      && baltppars char(1)
    this_nBalvelocs = 0                       && balvelocs numeric(5,0)
    this_cDopebals = ""                       && dopebals char(20)
    this_cTransfencs = ""                     && transfencs char(20)
    this_nMascnums = 0                        && mascnums numeric(1,0)
    this_cDirlivrosv = ""                     && dirlivrosv char(80)
    this_nViacarta = 0                        && viacarta numeric(3,0)
    this_cDesmontas = ""                      && desmontas char(20)
    this_cDircontabv = ""                     && dircontabv char(80)
    this_cMoecentral = ""                     && moecentral char(3)
    this_cMoecents = ""                       && moecents char(3)
    this_cOuros = ""                          && ouros char(14)
    this_lAgcod = .F.                         && agcod bit
    this_lAgcor = .F.                         && agcor bit
    this_lAgemb = .F.                         && agemb bit
    this_lAgtam = .F.                         && agtam bit
    this_cContapart = ""                      && contapart char(10)
    this_cDoppservs = ""                      && doppservs char(20)
    this_cGrupopart = ""                      && grupopart char(20)
    this_cHists = ""                          && hists char(30)
    this_nTphists = 0                         && tphists numeric(1,0)
    this_nMaxitems = 0                        && maxitems numeric(5,0)
    this_cCfis_int = ""                       && cfis_int char(10)
    this_cConcarts = ""                       && concarts char(10)
    this_cDope_int = ""                       && dope_int char(20)
    this_cGrucarts = ""                       && grucarts char(10)
    this_nJurocarts = 0                       && jurocarts numeric(1,0)
    this_nNcasas = 0                          && ncasas numeric(1,0)
    this_nOppends = 0                         && oppends numeric(2,0)
    this_cSerie_int = ""                      && serie_int char(3)
    this_nEnvelopes = 0                       && envelopes numeric(1,0)
    this_nLibobss = 0                         && libobss numeric(1,0)
    this_nSaldconcs = 0                       && saldconcs numeric(1,0)
    this_nSistef = 0                          && sistef numeric(1,0)
    this_nAgrupemph = 0                       && agrupemph numeric(1,0)
    this_cArqcnabs = ""                       && arqcnabs char(3)
    this_lChqlcreds = .F.                     && chqlcreds bit
    this_nComiscvars = 0                      && comiscvars numeric(1,0)
    this_nComisdvars = 0                      && comisdvars numeric(1,0)
    this_cConcheques = ""                     && concheques char(10)
    this_cCtomos = ""                         && ctomos char(10)
    this_cCtpurifics = ""                     && ctpurifics char(10)
    this_cCversaos = ""                       && cversaos char(10)
    this_cDircnabs = ""                       && dircnabs char(80)
    this_cDivops = ""                         && divops char(20)
    this_cEmpmasters = ""                     && empmasters char(3)
    this_cGrpadpes = ""                       && grpadpes char(10)
    this_cGrpmos = ""                         && grpmos char(10)
    this_cGrpurifics = ""                     && grpurifics char(10)
    this_cGrucheques = ""                     && grucheques char(10)
    this_lLiblcreds = .F.                     && liblcreds bit
    this_cMoemos = ""                         && moemos char(3)
    this_cMopurifics = ""                     && mopurifics char(3)
    this_lBalctrats = .F.                     && balctrats bit
    this_cCdchepents = ""                     && cdchepents char(200)
    this_cCdchepsais = ""                     && cdchepsais char(200)
    this_cDirimports = ""                     && dirimports char(254)
    this_cDirremots = ""                      && dirremots char(30)
    this_nLogtrans = 0                        && logtrans numeric(1,0)
    this_nNcchequeps = 0                      && ncchequeps numeric(1,0)
    this_nNtmpapps = 0                        && ntmpapps numeric(2,0)
    this_nNtmpchks = 0                        && ntmpchks numeric(2,0)
    this_nResimps = 0                         && resimps numeric(1,0)
    this_cTpinstalas = ""                     && tpinstalas char(1)
    this_cTptrans = ""                        && tptrans char(6)
    this_lPerlocals = .F.                     && perlocals bit
    this_nNviaprots = 0                       && nviaprots numeric(2,0)
    this_cMoeccbs = ""                        && moeccbs char(3)
    this_cGrupoccbs = ""                      && grupoccbs char(10)
    this_nResqtdes = 0                        && resqtdes numeric(1,0)
    this_nDiasproces = 0                      && diasproces numeric(4,0)
    this_nSerasas = 0                         && serasas numeric(1,0)
    this_nTpcongs = 0                         && tpcongs numeric(1,0)
    this_nArreds = 0                          && arreds numeric(4,2)
    this_cGrpadats = ""                       && grpadats char(10)
    this_nNdocks = 0                          && ndocks numeric(1,0)
    this_nPmetals = 0                         && pmetals numeric(5,3)
    this_nTeors = 0                           && teors numeric(3,2)
    this_nTcheps = 0                          && tcheps numeric(2,0)
    this_nTpetipads = 0                       && tpetipads numeric(3,0)
    this_cDopentaus = ""                      && dopentaus char(20)
    this_cDopentauts = ""                     && dopentauts char(20)
    this_cDopenvels = ""                      && dopenvels char(20)
    this_cMoelimes = ""                       && moelimes char(3)
    this_cTpopentaus = ""                     && tpopentaus char(15)
    this_nTpprecos = 0                        && tpprecos numeric(1,0)
    this_cCgruestps = ""                      && cgruestps char(3)
    this_cConestps = ""                       && conestps char(10)
    this_cDopcomps = ""                       && dopcomps char(20)
    this_cDopecitens = ""                     && dopecitens char(20)
    this_cDopemphs = ""                       && dopemphs char(20)
    this_cDoppedcs = ""                       && doppedcs char(20)
    this_cDopreqcs = ""                       && dopreqcs char(20)
    this_cDoptrfcps = ""                      && doptrfcps char(20)
    this_cGrtrans = ""                        && grtrans char(10)
    this_cGruestps = ""                       && gruestps char(10)
    this_nNmaximpeti = 0                      && nmaximpeti numeric(1,0)
    this_nNmaxtpetis = 0                      && nmaxtpetis numeric(1,0)
    this_cConmccrs = ""                       && conmccrs char(10)
    this_cGrumccrs = ""                       && grumccrs char(10)
    this_nMarkupcvs = 0                       && markupcvs numeric(9,6)
    this_cMoemetals = ""                      && moemetals char(3)
    this_nNnfftcls = 0                        && nnfftcls numeric(9,4)
    this_nNnfftlns = 0                        && nnfftlns numeric(9,4)
    this_nOcoetiqs = 0                        && ocoetiqs numeric(1,0)
    this_nAzulfs = 0                          && azulfs numeric(7,4)
    this_nAzulis = 0                          && azulis numeric(7,4)
    this_lChkmins = .F.                       && chkmins bit
    this_nDiafs = 0                           && diafs numeric(2,0)
    this_nDiais = 0                           && diais numeric(2,0)
    this_cEspecie_i2 = ""                     && especie_i2 char(5)
    this_cEspecie_in = ""                     && especie_in char(5)
    this_nVerdefs = 0                         && verdefs numeric(7,4)
    this_nVerdeis = 0                         && verdeis numeric(7,4)
    this_nVermefs = 0                         && vermefs numeric(7,4)
    this_nVermeis = 0                         && vermeis numeric(7,4)
    this_cGrretcols = ""                      && grretcols char(10)
    this_cGrretmosts = ""                     && grretmosts char(10)
    this_lChkdtbars = .F.                     && chkdtbars bit
    this_cCtpadccs = ""                       && ctpadccs char(10)
    this_cDirfolha = ""                       && dirfolha char(80)
    this_cGrrateios = ""                      && grrateios char(10)
    this_nAltqtdes = 0                        && altqtdes numeric(1,0)
    this_lCongvaces = .F.                     && congvaces bit
    this_cDirponto = ""                       && dirponto char(80)
    this_nNminpont = 0                        && nminpont int
    this_cNumips = ""                         && numips char(15)
    this_cTpourexps = ""                      && tpourexps char(15)
    this_lBlqmemps = .F.                      && blqmemps bit
    this_cCidchaves = ""                      && cidchaves char(20)
    this_cDircard = ""                        && dircard char(80)
    this_cDirsitef = ""                       && dirsitef char(80)
    this_cDirvisa = ""                        && dirvisa char(80)
    this_cDopservs = ""                       && dopservs char(20)
    this_cEspecie_i3 = ""                     && especie_i3 char(5)
    this_nImpcheqs = 0                        && impcheqs numeric(1,0)
    this_nNdeslv = 0                          && ndeslv numeric(4,2)
    this_nOprepos = 0                         && oprepos numeric(2,0)
    this_nTopes = 0                           && topes numeric(2,0)
    this_cDiramex = ""                        && diramex char(80)
    this_cCtdrcons = ""                       && ctdrcons char(20)
    this_nDiflancs = 0                        && diflancs numeric(4,2)
    this_cSituas = ""                         && situas char(3)
    this_nCalccusts = 0                       && calccusts numeric(1,0)
    this_nCodopers = 0                        && codopers numeric(1,0)
    this_cDopbxests = ""                      && dopbxests char(20)
    this_cDoppecf2s = ""                      && doppecf2s char(20)
    this_cDoppecfs = ""                       && doppecfs char(20)
    this_cGrpadresps = ""                     && grpadresps char(10)
    this_nPdvcchqs = 0                        && pdvcchqs numeric(1,0)
    this_nRepos = 0                           && repos numeric(1,0)
    this_nSinals = 0                          && sinals numeric(1,0)
    this_nGlobautos = 0                       && globautos numeric(1,0)
    this_cGrdrcons = ""                       && grdrcons char(20)
    this_nLimvalits = 0                       && limvalits numeric(11,2)
    this_cLogos = ""                          && logos text
    this_cCnumlics = ""                       && cnumlics char(16)
    this_nPrazoents = 0                       && prazoents numeric(2,0)
    this_cCabrel = ""                         && cabrel text
    this_cImgrels = ""                        && imgrels text
    this_nEmltptable = 0                      && emltptable numeric(1,0)

    *-- ================= SigCdPaC =================
    this_nPcAjdens = 0                        && ajdens numeric(2,0)
    this_nPcCalccustos = 0                    && calccustos numeric(1,0)
    this_nPcCalccusts = 0                     && calccusts numeric(1,0)
    this_nPcCasas = 0                         && casas numeric(1,0)
    this_cPcCidchaves = ""                    && cidchaves char(20)
    this_cPcClocpscrs = ""                    && clocpscrs char(1)
    this_cPcContars = ""                      && contars char(10)
    this_nPcDdcongps = 0                      && ddcongps numeric(4,0)
    this_nPcEnvparcs = 0                      && envparcs numeric(1,0)
    this_nPcEtqseps = 0                       && etqseps numeric(1,0)
    this_cPcFtabelas = ""                     && ftabelas char(10)
    this_nPcPseriados = 0                     && pseriados numeric(1,0)
    this_nPcSacgdus = 0                       && sacgdus numeric(1,0)
    this_cPcSgrus = ""                        && sgrus char(6)
    this_nPcAjvelos = 0                       && ajvelos numeric(1,0)
    this_nPcAmpmsts = 0                       && ampmsts numeric(6,0)
    this_nPcBonifics = 0                      && bonifics numeric(5,2)
    this_cPcBrilhantes = ""                   && brilhantes char(14)
    this_cPcDirexports = ""                   && direxports char(60)
    this_dPcDtgerfs = {}                      && dtgerfs datetime
    this_dPcDtgeris = {}                      && dtgeris datetime
    this_nPcFatmasters = 0                    && fatmasters numeric(11,2)
    this_nPcInibescs = 0                      && inibescs numeric(1,0)
    this_cPcMoemasters = ""                   && moemasters char(3)
    this_nPcPercomis = 0                      && percomis numeric(5,2)
    this_nPcQtdgers = 0                       && qtdgers numeric(2,0)
    this_nPcTpopdevs = 0                      && tpopdevs numeric(2,0)
    this_nPcTpopfats = 0                      && tpopfats numeric(2,0)
    this_lPcAcroppds = .F.                    && acroppds bit
    this_nPcBarindivs = 0                     && barindivs numeric(1,0)
    this_nPcMespends = 0                      && mespends numeric(3,0)
    this_nPcMesvencs = 0                      && mesvencs numeric(2,0)
    this_cPcSigkeys = ""                      && sigkeys char(3)
    this_nPcObsaudts = 0                      && obsaudts numeric(1,0)
    this_nPcEstmins = 0                       && estmins numeric(1,0)
    this_nPcLibtremps = 0                     && libtremps numeric(1,0)
    this_cPcOppdcompra = ""                   && oppdcompra char(20)
    this_nPcOpzers = 0                        && opzers numeric(1,0)
    this_nPcClockecfs = 0                     && clockecfs numeric(4,0)
    this_nPcObsemail = 0                      && obsemail numeric(3,0)
    this_nPcNtmpcis = 0                       && ntmpcis int
    this_nPcMmvencs = 0                       && mmvencs numeric(2,0)
    this_nPcNufexs = 0                        && nufexs int
    this_cPcCgrucfxs = ""                     && cgrucfxs char(3)
    this_nPcQtprdts = 0                       && qtprdts numeric(5,0)
    this_nPcExiblogos = 0                     && exiblogos numeric(1,0)
    this_cPcDiasents = ""                     && diasents char(10)
    this_nPcResvdets = 0                      && resvdets numeric(1,0)
    this_cPcCdirhcards = ""                   && cdirhcards char(128)
    this_nPcNchksubgrs = 0                    && nchksubgrs numeric(1,0)
    this_nPcMaximagens = 0                    && maximagens numeric(6,0)
    this_cPcCversis = ""                      && cversis char(14)
    this_nPcNblosenhas = 0                    && nblosenhas numeric(2,0)
    this_nPcNchkfols = 0                      && nchkfols numeric(1,0)
    this_nPcNdiasenhas = 0                    && ndiasenhas numeric(3,0)
    this_nPcNtensenhas = 0                    && ntensenhas numeric(2,0)
    this_nPcNtpdecs = 0                       && ntpdecs numeric(1,0)
    this_cPcVersitefs = ""                    && versitefs char(10)
    this_cPcDirrecams = ""                    && dirrecams char(200)
    this_cPcDirrecsp = ""                     && dirrecsp char(200)
    this_nPcCalcbipis = 0                     && calcbipis numeric(1,0)
    this_nPcChkmarkups = 0                    && chkmarkups numeric(1,0)
    this_nPcDdprods = 0                       && ddprods numeric(1,0)
    this_nPcNestmins = 0                      && nestmins numeric(1,0)
    this_nPcRinvcus = 0                       && rinvcus numeric(1,0)
    this_cPcRinvemp = ""                      && rinvemp char(3)
    this_nPcRinvicm = 0                       && rinvicm numeric(1,0)
    this_nPcRinvmed = 0                       && rinvmed numeric(1,0)
    this_nPcRinvneg = 0                       && rinvneg numeric(1,0)
    this_nPcRinvp3p = 0                       && rinvp3p numeric(1,0)
    this_nPcRinvpep = 0                       && rinvpep numeric(1,0)
    this_nPcRinvpos = 0                       && rinvpos numeric(1,0)
    this_nPcRinvpp3 = 0                       && rinvpp3 numeric(1,0)
    this_nPcRinvpro = 0                       && rinvpro numeric(1,0)
    this_nPcRinvpsi = 0                       && rinvpsi numeric(1,0)
    this_nPcRinvuep = 0                       && rinvuep numeric(1,0)
    this_nPcRinvven = 0                       && rinvven numeric(1,0)
    this_lPcSenhdemps = .F.                   && senhdemps bit
    this_nPcBlqtits = 0                       && blqtits numeric(1,0)
    this_nPcCanaudits = 0                     && canaudits numeric(1,0)
    this_cPcDirintbis = ""                    && dirintbis char(200)
    this_cPcDopests = ""                      && dopests char(20)
    this_cPcDopzers = ""                      && dopzers char(20)
    this_nPcGerpcps = 0                       && gerpcps numeric(1,0)
    this_nPcNmeses = 0                        && nmeses numeric(2,0)
    this_cPcTpfatps = ""                      && tpfatps char(3)
    this_nPcAcebals = 0                       && acebals numeric(1,0)
    this_nPcGdmimvs = 0                       && gdmimvs numeric(1,0)
    this_nPcTpcbars = 0                       && tpcbars numeric(1,0)
    this_cPcDirexpsdfs = ""                   && direxpsdfs char(200)
    this_nPcLensenha = 0                      && lensenha numeric(2,0)
    this_nPcNjpgpdfs = 0                      && njpgpdfs int
    this_nPcNufobrigs = 0                     && nufobrigs int
    this_nPcTpcalces = 0                      && tpcalces numeric(1,0)
    this_nPcLogetiqs = 0                      && logetiqs numeric(1,0)
    this_nPcMrcfs = 0                         && mrcfs numeric(1,0)
    this_nPcQtdias = 0                        && qtdias numeric(2,0)
    this_nPcCfghisics = 0                     && cfghisics numeric(1,0)
    this_nPcBxods = 0                         && bxods numeric(1,0)
    this_cPcCdirctp1s = ""                    && cdirctp1s char(64)
    this_cPcCdirctp2s = ""                    && cdirctp2s char(64)
    this_cPcCdirexpi = ""                     && cdirexpi char(100)
    this_cPcCifcnpjs = ""                     && cifcnpjs char(14)
    this_cPcCifies = ""                       && cifies char(14)
    this_cPcCifims = ""                       && cifims char(14)
    this_cPcCiflinha1s = ""                   && ciflinha1s char(42)
    this_cPcCiflinha2s = ""                   && ciflinha2s char(42)
    this_cPcCifnmapls = ""                    && cifnmapls char(40)
    this_cPcCifnmsofts = ""                   && cifnmsofts char(40)
    this_cPcCifnumapls = ""                   && cifnumapls char(2)
    this_cPcCifvrsofts = ""                   && cifvrsofts char(10)
    this_nPcCproeqs = 0                       && cproeqs numeric(1,0)
    this_cPcCprxcpts = ""                     && cprxcpts char(30)
    this_cPcCsencpts = ""                     && csencpts char(15)
    this_cPcCsenprxs = ""                     && csenprxs char(20)
    this_cPcCusucpts = ""                     && cusucpts char(15)
    this_cPcCusuprxs = ""                     && cusuprxs char(20)
    this_cPcCverblibs = ""                    && cverblibs char(8)
    this_cPcCvercoteps = ""                   && cvercoteps char(15)
    this_cPcDircat44 = ""                     && dircat44 char(100)
    this_cPcDirempcp = ""                     && dirempcp char(3)
    this_cPcDirempms = ""                     && dirempms char(10)
    this_cPcDirexpms = ""                     && direxpms char(100)
    this_cPcDirnfp = ""                       && dirnfp char(100)
    this_cPcDirresta = ""                     && dirresta char(80)
    this_cPcDirrps = ""                       && dirrps char(80)
    this_cPcDopetiqs = ""                     && dopetiqs char(20)
    this_cPcDspdirarqs = ""                   && dspdirarqs char(100)
    this_cPcDspdirftp = ""                    && dspdirftp char(100)
    this_cPcDspftp = ""                       && dspftp char(100)
    this_cPcDspsenftp = ""                    && dspsenftp char(30)
    this_cPcDspusuftp = ""                    && dspusuftp char(30)
    this_nPcEtiqzeros = 0                     && etiqzeros numeric(1,0)
    this_nPcIapgrcs = 0                       && iapgrcs numeric(1,0)
    this_nPcItiras = 0                        && itiras numeric(1,0)
    this_nPcLstprors = 0                      && lstprors numeric(1,0)
    this_nPcMovopevs = 0                      && movopevs numeric(1,0)
    this_nPcNcustmzers = 0                    && ncustmzers numeric(10,0)
    this_nPcNdfechas = 0                      && ndfechas numeric(1,0)
    this_nPcNifdecvals = 0                    && nifdecvals int
    this_nPcNlargimgs = 0                     && nlargimgs numeric(6,0)
    this_nPcOrdcongps = 0                     && ordcongps numeric(1,0)
    this_nPcSemeqs = 0                        && semeqs numeric(1,0)
    this_cPcTitopca = ""                      && titopca char(6)
    this_cPcTitopcn = ""                      && titopcn char(6)
    this_cPcTitopcs = ""                      && titopcs char(6)
    this_nPcUnidims = 0                       && unidims numeric(1,0)
    this_nPcValmininvs = 0                    && valmininvs numeric(6,2)
    this_nPcAgregaods = 0                     && agregaods numeric(1,0)
    this_cPcCtvendacs = ""                    && ctvendacs char(10)
    this_nPcIportaprxs = 0                    && iportaprxs numeric(6,0)
    this_nPcNrlocsorts = 0                    && nrlocsorts numeric(1,0)
    this_nPcConsscpf = 0                      && consscpf numeric(1,0)
    this_cPcCifcoos = ""                      && cifcoos char(6)
    this_cPcLogos = ""                        && logos text
    this_cPcCiftels = ""                      && ciftels char(20)
    this_cPcCifendes = ""                     && cifendes char(60)
    this_cPcCifconts = ""                     && cifconts char(30)
    this_cPcCifexes = ""                      && cifexes char(20)
    this_cPcCifnlaudos = ""                   && cifnlaudos char(20)
    this_cPcCvererpafs = ""                   && cvererpafs char(4)
    this_nPcPafecfs = 0                       && pafecfs numeric(1,0)
    this_cPcCmd5apls = ""                     && cmd5apls char(32)
    this_nPcMovautos = 0                      && movautos numeric(1,0)
    this_nPcPerfiltros = 0                    && perfiltros numeric(3,0)
    this_cPcConcmvs = ""                      && concmvs char(10)
    this_cPcGrucmvs = ""                      && grucmvs char(10)
    this_cPcMatprincs = ""                    && matprincs char(14)
    this_cPcOpecmvs = ""                      && opecmvs char(20)
    this_nPcAgrupreqs = 0                     && agrupreqs numeric(1,0)
    this_nPcCifpremia = 0                     && cifpremia numeric(1,0)
    this_nPcAlertas = 0                       && alertas numeric(1,0)
    this_nPcFatorbarra = 0                    && fatorbarra numeric(1,0)
    this_cPcMatsec = ""                       && matsec char(14)
    this_nPcUnihists = 0                      && unihists numeric(1,0)
    this_nPcChkfp = 0                         && chkfp numeric(1,0)
    this_nPcPjuros = 0                        && pjuros numeric(4,2)
    this_nPcPmulta = 0                        && pmulta numeric(4,2)
    this_nPcReccart = 0                       && reccart numeric(1,0)
    this_nPcQdiascar = 0                      && qdiascar numeric(2,0)
    this_cPcDopimpplan = ""                   && dopimpplan char(20)
    this_nPcListacli = 0                      && listacli numeric(1,0)
    this_cPcDopcortam = ""                    && dopcortam char(20)
    this_cPcDopecomm = ""                     && dopecomm char(20)
    this_cPcEmpecomm = ""                     && empecomm char(3)
    this_cPcLprecos = ""                      && lprecos char(30)
    this_cPcSolecomm = ""                     && solecomm char(20)
    this_nPcDiaslogist = 0                    && diaslogist numeric(2,0)
    this_cPcDoptrfped = ""                    && doptrfped char(20)
    this_cPcDoppedcon = ""                    && doppedcon char(20)
    this_nPcNfambiente = 0                    && nfambiente numeric(1,0)
    this_nPcNfhverao = 0                      && nfhverao numeric(1,0)
    this_cPcSolpenecom = ""                   && solpenecom char(20)
    this_cPcDoppenecom = ""                   && doppenecom char(20)
    this_nPcQtdmarpar = 0                     && qtdmarpar numeric(2,0)
    this_nPcVlrminpar = 0                     && vlrminpar numeric(11,2)
    this_nPcFixaemp = 0                       && fixaemp numeric(1,0)
    this_cPcDopvdaveco = ""                   && dopvdaveco char(20)
    this_nPcAgrpreffs = 0                     && agrpreffs numeric(1,0)
    this_nPcAltvalpes = 0                     && altvalpes numeric(1,0)
    this_cPcContran = ""                      && contran char(10)
    this_cPcGrutran = ""                      && grutran char(10)
    this_nPcPesMedMtPr = 0                    && PesMedMtPr numeric(1,0)
    this_cPcMovempeco = ""                    && movempeco char(20)
    this_cPcDirgne = ""                       && dirgne char(100)
    this_cPcConteudogne = ""                  && conteudogne text
    this_cPcDirdaruma = ""                    && dirdaruma char(100)
    this_cPcConteudodaruma = ""               && conteudodaruma text
    this_cPcDoprbt = ""                       && doprbt char(20)
    this_nPcAudmov = 0                        && audmov numeric(1,0)
    this_cPcMovvndeco = ""                    && movvndeco char(20)
    this_nPcLeiitmbals = 0                    && leiitmbals numeric(1,0)
    this_cPcTpmovchq = ""                     && tpmovchq char(1)
    this_nPcTpconglop = 0                     && tpconglop numeric(1,0)
    this_nPcBuscanome = 0                     && buscanome numeric(1,0)
    this_nPcDesreqop = 0                      && desreqop numeric(1,0)
    this_nPcCpofasant = 0                     && cpofasant numeric(1,0)
    this_nPcBuscaconj = 0                     && buscaconj numeric(1,0)
    this_nPcPercacert = 0                     && percacert numeric(1,0)
    this_nPcBlqmovzero = 0                    && blqmovzero numeric(1,0)
    this_nPcEtgarantia = 0                    && etgarantia numeric(1,0)
    this_nPcBasefalha = 0                     && basefalha numeric(1,0)
    this_nPcExibperc = 0                      && exibperc numeric(1,0)
    this_nPcJurdia = 0                        && jurdia numeric(4,3)
    this_cPcDopenvops = ""                    && dopenvops char(20)
    this_cPcOpbaixatqe = ""                   && opbaixatqe char(20)
    this_nPcAgrupaop = 0                      && agrupaop numeric(1,0)
    this_nPcChkctache = 0                     && chkctache numeric(1,0)
    this_nPcImpfigc = 0                       && impfigc numeric(1,0)
    this_nPcOrdemseqs = 0                     && ordemseqs numeric(1,0)
    this_nPcPesoultmov = 0                    && pesoultmov numeric(1,0)
    this_nPcCpfgrpdpl = 0                     && cpfgrpdpl numeric(1,0)
    this_cPcDopaceped = ""                    && dopaceped char(20)
    this_nPcEtqendfix = 0                     && etqendfix numeric(1,0)
    this_nPcChkopncsh = 0                     && chkopncsh numeric(1,0)
    this_nPcLogopncsh = 0                     && logopncsh numeric(1,0)
    this_cPcDoptrfprg = ""                    && doptrfprg char(20)
    this_nPcQtddtrfprg = 0                    && qtddtrfprg numeric(3,0)
    this_cPcGrptrfprg = ""                    && grptrfprg char(10)
    this_cPcCtatrfprg = ""                    && ctatrfprg char(10)
    this_cPcContaopen = ""                    && contaopen char(100)
    this_cPcSenhaopen = ""                    && senhaopen char(50)
    this_cPcUrlopen = ""                      && urlopen char(150)

    *====================================================================
    * Init - Configura tabela principal e campo chave
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela            = "SigCdPam"
            THIS.this_cCampoChave        = "cidchaves"
            THIS.this_cTabelaComplemento = "SigCdPaC"
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigparamBO.Init")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CARGA DOS PARAMETROS
    * Pam, PaC e PafP guardam um unico registro cada. Se a tabela estiver
    * vazia o registro nasce em branco, com cidchaves gerada por fUniqueIds()
    * (igual ao Init legado: Insert Into ... (cIdChaves) Values (fUniqueIds())).
    *====================================================================
    PROCEDURE CarregarParametros()
        LOCAL loc_lSucesso, loc_nRes, loc_oErro, loc_lPronto
        loc_lSucesso = .F.
        loc_lPronto  = .T.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                MsgErro("Sem conex" + CHR(227) + "o com o banco de dados.", "sigparamBO.CarregarParametros")
                loc_lPronto = .F.
            ENDIF

            IF loc_lPronto
                IF USED(THIS.this_cCursorPam)
                    USE IN (THIS.this_cCursorPam)
                ENDIF
                loc_nRes = SQLEXEC(gnConnHandle, "SELECT TOP 1 * FROM SigCdPam", THIS.this_cCursorPam)
                IF loc_nRes < 0
                    MsgErro("Erro ao carregar par" + CHR(226) + "metros:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                    loc_lPronto = .F.
                ENDIF
            ENDIF

            IF loc_lPronto
                IF USED(THIS.this_cCursorPac)
                    USE IN (THIS.this_cCursorPac)
                ENDIF
                loc_nRes = SQLEXEC(gnConnHandle, "SELECT TOP 1 * FROM SigCdPaC", THIS.this_cCursorPac)
                IF loc_nRes < 0
                    MsgErro("Erro ao carregar par" + CHR(226) + "metros complementares:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                    loc_lPronto = .F.
                ENDIF
            ENDIF

            IF loc_lPronto
                loc_nRes = SQLEXEC(gnConnHandle, "SELECT TOP 1 cidchaves FROM SigPafP", "cursor_4c_SigPafPTmp")
                IF loc_nRes < 0
                    MsgErro("Erro ao carregar PAF-ECF:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                    loc_lPronto = .F.
                ENDIF
            ENDIF

            IF loc_lPronto
                THIS.this_lExistePam = .F.
                THIS.this_lExistePac = .F.
                THIS.this_lExistePafP = .F.

                SELECT (THIS.this_cCursorPam)
                IF RECCOUNT() > 0
                    THIS.this_lExistePam = THIS.CarregarDoCursor(THIS.this_cCursorPam)
                ENDIF
                IF !THIS.this_lExistePam
                    THIS.this_cCidchaves = LEFT(fUniqueIds(), 20)
                ENDIF

                SELECT (THIS.this_cCursorPac)
                IF RECCOUNT() > 0
                    THIS.this_lExistePac = THIS.CarregarDoCursor(THIS.this_cCursorPac)
                ENDIF
                IF !THIS.this_lExistePac
                    THIS.this_cPcCidchaves = LEFT(fUniqueIds(), 20)
                ENDIF

                SELECT cursor_4c_SigPafPTmp
                IF RECCOUNT() > 0
                    GO TOP
                    THIS.this_cCidPafP = TratarNulo(cursor_4c_SigPafPTmp.cidchaves, "")
                    THIS.this_lExistePafP = !EMPTY(THIS.this_cCidPafP)
                ENDIF
                IF !THIS.this_lExistePafP
                    THIS.this_cCidPafP = LEFT(fUniqueIds(), 20)
                ENDIF
                IF USED("cursor_4c_SigPafPTmp")
                    USE IN cursor_4c_SigPafPTmp
                ENDIF

                *-- Titulos das opcoes (Init legado: so preenche se vazio)
                THIS.InicializarValoresPadrao()

                THIS.this_lNovoRegistro = .F.
                THIS.this_lEmEdicao = .F.
                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + "Procedure: " + loc_oErro.Procedure, "sigparamBO.CarregarParametros")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------
    * PrepararEdicao - Entra em edicao: registro existente -> EditarRegistro,
    * tabelas vazias -> NovoRegistro (grava com INSERT)
    *--------------------------------------------------------------------
    PROCEDURE PrepararEdicao()
        IF THIS.this_lExistePam OR THIS.this_lExistePac
            THIS.EditarRegistro()
        ELSE
            THIS.NovoRegistro()
        ENDIF
        RETURN THIS.this_lEmEdicao
    ENDPROC

    *--------------------------------------------------------------------
    * InicializarValoresPadrao - Titulos Sim/Nao/Ambos quando vazios
    *--------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarValoresPadrao()
        IF EMPTY(THIS.this_cPcTitopcs)
            THIS.this_cPcTitopcs = "Sim"
        ENDIF
        IF EMPTY(THIS.this_cPcTitopcn)
            THIS.this_cPcTitopcn = "N" + CHR(227) + "o"
        ENDIF
        IF EMPTY(THIS.this_cPcTitopca)
            THIS.this_cPcTitopca = "Ambos"
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------
    * ObterChavePrimaria - chave usada na auditoria
    *--------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidchaves)
    ENDPROC

    *====================================================================
    * VALIDACAO (cmd_ok.Click legado)
    * this_nPaginaFoco / this_cCampoFoco dizem ao form QUAL aba abrir e
    * QUAL controle legado recebe o foco (nomes do SCX: Page2.Get_Grupo ...)
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido
        loc_lValido = .T.
        THIS.this_nPaginaFoco = 0
        THIS.this_cCampoFoco  = ""

        IF THIS.this_lValidarPrefixo AND THIS.this_nCodprods <> 1 AND EMPTY(THIS.this_cDigprods)
            THIS.this_cMensagemErro = "Prefixo do Produto Inv" + CHR(225) + "lido !!"
            THIS.this_nPaginaFoco = 1
            THIS.this_cCampoFoco  = "Get_Digito"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND !THIS.ExisteGrupoConta(THIS.this_cGrupos)
            THIS.this_cMensagemErro = "Grupo Inv" + CHR(225) + "lido.."
            THIS.this_nPaginaFoco = 2
            THIS.this_cCampoFoco  = "Get_Grupo"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND !THIS.ExisteGrupoConta(THIS.this_cGrupopags)
            THIS.this_cMensagemErro = "Grupo Inv" + CHR(225) + "lido.."
            THIS.this_nPaginaFoco = 5
            THIS.this_cCampoFoco  = "Get_Grupop"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND !THIS.ExisteGrupoConta(THIS.this_cGruporecs)
            THIS.this_cMensagemErro = "Grupo Inv" + CHR(225) + "lido..."
            THIS.this_nPaginaFoco = 5
            THIS.this_cCampoFoco  = "Get_Grupor"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND !THIS.ExisteGrupoConta(THIS.this_cGrupojuros)
            THIS.this_cMensagemErro = "Grupo Inv" + CHR(225) + "lido..."
            THIS.this_nPaginaFoco = 5
            THIS.this_cCampoFoco  = "Get_GrupoJur"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND !THIS.ExisteGrupoConta(THIS.this_cGrupoests)
            THIS.this_cMensagemErro = "Grupo Inv" + CHR(225) + "lido..."
            THIS.this_nPaginaFoco = 6
            THIS.this_cCampoFoco  = "Get_Grupo"
            loc_lValido = .F.
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------
    * ExisteGrupoConta - Seek(<grupo>, 'SigCdGcr', 'codigos') do legado
    *--------------------------------------------------------------------
    PROCEDURE ExisteGrupoConta(par_cGrupo)
        LOCAL loc_lExiste, loc_nRes, loc_oErro
        loc_lExiste = .F.

        TRY
            IF !EMPTY(par_cGrupo) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                loc_nRes = SQLEXEC(gnConnHandle, ;
                    "SELECT COUNT(*) AS nQtd FROM SigCdGcr WHERE codigos = " + EscaparSQL(par_cGrupo), ;
                    "cursor_4c_GcrTmp")
                IF loc_nRes >= 0 AND USED("cursor_4c_GcrTmp")
                    loc_lExiste = (TratarNulo(cursor_4c_GcrTmp.nQtd, 0) > 0)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigparamBO.ExisteGrupoConta")
        ENDTRY

        IF USED("cursor_4c_GcrTmp")
            USE IN cursor_4c_GcrTmp
        ENDIF

        RETURN loc_lExiste
    ENDPROC

    *====================================================================
    * REGRAS ANTES/DEPOIS DE GRAVAR (Replace's do cmd_ok.Click legado)
    *====================================================================
    PROTECTED PROCEDURE AntesDeGravar()
        LOCAL loc_cMd5

        *-- Matriz/Filial: 1o caractere de ctpadccs
        THIS.this_cCtpadccs = IIF(THIS.this_lApresentaMatriz, "X", " ") + SUBSTR(PADR(THIS.this_cCtpadccs, 10), 2, 9)

        THIS.this_dDatalts = DATETIME()
        THIS.this_cUsuars  = IIF(TYPE("gc_4c_UsuarioLogado") = "C", LEFT(gc_4c_UsuarioLogado, 10), "")

        IF !INLIST(THIS.this_nTipoestos, 2, 3, 4)
            THIS.this_lAgcod = .F.
            THIS.this_lAgcor = .F.
            THIS.this_lAgtam = .F.
            THIS.this_lAgemb = .F.
        ENDIF

        IF EMPTY(THIS.this_nNmaxtpetis)
            THIS.this_nNmaxtpetis = 1
        ENDIF
        IF EMPTY(THIS.this_nNmaximpeti)
            THIS.this_nNmaximpeti = 1
        ENDIF

        *-- Grupo/Conta de Despesa e Receita de Conserto: 10 + 10 caracteres
        THIS.this_cGrdrcons = PADR(THIS.this_cGdcon, 10) + PADR(THIS.this_cGrcon, 10)
        THIS.this_cCtdrcons = PADR(THIS.this_cCdcon, 10) + PADR(THIS.this_cCrcon, 10)

        *-- MD5 do executavel (PAF-ECF)
        loc_cMd5 = THIS.ObterMD5Executavel()
        IF !EMPTY(loc_cMd5)
            THIS.this_cPcCmd5apls = loc_cMd5
        ENDIF

        RETURN .T.
    ENDPROC

    PROTECTED PROCEDURE DepoisDeGravar()
        LOCAL loc_cArqLogo

        IF TYPE("go_4c_Sistema") = "O" AND PEMSTATUS(go_4c_Sistema, "Matrizes", 5)
            go_4c_Sistema.Matrizes = THIS.this_lApresentaMatriz
        ENDIF

        IF TYPE("gcCabRel") = "U"
            PUBLIC gcCabRel
        ENDIF
        gcCabRel = THIS.this_cCabrel

        *-- Logotipo de relatorio: regrava o arquivo temporario usado pelo Picture do imgRel
        IF !EMPTY(THIS.this_cImgrels)
            loc_cArqLogo = ADDBS(SYS(2023)) + "logorel_4c.bmp"
            STRTOFILE(THIS.this_cImgrels, loc_cArqLogo, 0)
            IF TYPE("gcLogoRel") = "U"
                PUBLIC gcLogoRel
            ENDIF
            gcLogoRel = loc_cArqLogo
        ENDIF

        RETURN .T.
    ENDPROC

    *====================================================================
    * GRAVACAO - SigCdPam, SigCdPaC e SigPafP na MESMA transacao
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_lSucesso
        loc_lSucesso = THIS.GravarParametros()
        IF loc_lSucesso
            THIS.RegistrarAuditoria("INSERT")
        ENDIF
        RETURN loc_lSucesso
    ENDPROC

    PROCEDURE Atualizar()
        LOCAL loc_lSucesso
        loc_lSucesso = THIS.GravarParametros()
        IF loc_lSucesso
            THIS.RegistrarAuditoria("UPDATE")
        ENDIF
        RETURN loc_lSucesso
    ENDPROC

    PROCEDURE GravarParametros()
        LOCAL loc_lSucesso, loc_lTransacao, loc_nRes, loc_oErro
        loc_lSucesso   = .F.
        loc_lTransacao = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                MsgErro("Sem conex" + CHR(227) + "o com o banco de dados.", "sigparamBO.GravarParametros")
            ELSE
                loc_nRes = SQLEXEC(gnConnHandle, "BEGIN TRANSACTION")
                IF loc_nRes < 0
                    MsgErro("Erro ao iniciar transa" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ELSE
                    loc_lTransacao = .T.
                    loc_lSucesso = THIS.GravarPam()
                    IF loc_lSucesso
                        loc_lSucesso = THIS.GravarPac()
                    ENDIF
                    IF loc_lSucesso
                        loc_lSucesso = THIS.GravarPafP()
                    ENDIF
                    IF loc_lSucesso
                        loc_nRes = SQLEXEC(gnConnHandle, "COMMIT TRANSACTION")
                        IF loc_nRes < 0
                            MsgErro("Erro ao confirmar transa" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                            loc_lSucesso = .F.
                        ELSE
                            loc_lTransacao = .F.
                        ENDIF
                    ENDIF
                    IF !loc_lSucesso AND loc_lTransacao
                        SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
                        loc_lTransacao = .F.
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            IF loc_lTransacao
                SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
            ENDIF
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + "Procedure: " + loc_oErro.Procedure, "sigparamBO.GravarParametros")
            loc_lSucesso = .F.
        ENDTRY

        IF loc_lSucesso
            THIS.this_lExistePam  = .T.
            THIS.this_lExistePac  = .T.
            THIS.this_lExistePafP = .T.
            THIS.this_cOrigPamLogos   = THIS.this_cLogos
            THIS.this_cOrigPamCabrel  = THIS.this_cCabrel
            THIS.this_cOrigPamImgrels = THIS.this_cImgrels
            THIS.this_cOrigPacLogos   = THIS.this_cPcLogos
            THIS.this_cOrigPacGne     = THIS.this_cPcConteudogne
            THIS.this_cOrigPacDaruma  = THIS.this_cPcConteudodaruma
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    PROTECTED PROCEDURE GravarPam()
        LOCAL loc_lOk, loc_nRes, loc_xLogos, loc_xCabrel, loc_xImgrels, loc_lAlterou
        loc_lOk = .F.

        IF EMPTY(THIS.this_cCidchaves)
            THIS.this_cCidchaves = LEFT(fUniqueIds(), 20)
        ENDIF

        THIS.ReunirCamposPam()
        loc_lOk = THIS.GravarTabelaParametros("SigCdPam", THIS.this_lExistePam, THIS.this_cCidchaves)

        *-- Colunas text (logo/imagem/cabecalho) vao por parametro e so quando mudaram
        IF loc_lOk
            loc_lAlterou = !(THIS.this_cLogos == THIS.this_cOrigPamLogos) OR ;
                           !(THIS.this_cCabrel == THIS.this_cOrigPamCabrel) OR ;
                           !(THIS.this_cImgrels == THIS.this_cOrigPamImgrels)
            IF loc_lAlterou
                loc_xLogos   = IIF(EMPTY(THIS.this_cLogos), .NULL., THIS.this_cLogos)
                loc_xCabrel  = IIF(EMPTY(THIS.this_cCabrel), .NULL., THIS.this_cCabrel)
                loc_xImgrels = IIF(EMPTY(THIS.this_cImgrels), .NULL., THIS.this_cImgrels)
                loc_nRes = SQLEXEC(gnConnHandle, ;
                    "UPDATE SigCdPam SET logos = ?loc_xLogos, cabrel = ?loc_xCabrel, imgrels = ?loc_xImgrels " + ;
                    "WHERE cidchaves = " + EscaparSQL(THIS.this_cCidchaves))
                IF loc_nRes < 0
                    MsgErro("Erro ao gravar imagens dos par" + CHR(226) + "metros:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                    loc_lOk = .F.
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDPROC

    PROTECTED PROCEDURE GravarPac()
        LOCAL loc_lOk, loc_nRes, loc_xLogos, loc_xGne, loc_xDaruma, loc_lAlterou
        loc_lOk = .F.

        IF EMPTY(THIS.this_cPcCidchaves)
            THIS.this_cPcCidchaves = LEFT(fUniqueIds(), 20)
        ENDIF

        THIS.ReunirCamposPac()
        loc_lOk = THIS.GravarTabelaParametros("SigCdPaC", THIS.this_lExistePac, THIS.this_cPcCidchaves)

        IF loc_lOk
            loc_lAlterou = !(THIS.this_cPcLogos == THIS.this_cOrigPacLogos) OR ;
                           !(THIS.this_cPcConteudogne == THIS.this_cOrigPacGne) OR ;
                           !(THIS.this_cPcConteudodaruma == THIS.this_cOrigPacDaruma)
            IF loc_lAlterou
                loc_xLogos  = IIF(EMPTY(THIS.this_cPcLogos), .NULL., THIS.this_cPcLogos)
                loc_xGne    = IIF(EMPTY(THIS.this_cPcConteudogne), .NULL., THIS.this_cPcConteudogne)
                loc_xDaruma = IIF(EMPTY(THIS.this_cPcConteudodaruma), .NULL., THIS.this_cPcConteudodaruma)
                loc_nRes = SQLEXEC(gnConnHandle, ;
                    "UPDATE SigCdPaC SET logos = ?loc_xLogos, conteudogne = ?loc_xGne, conteudodaruma = ?loc_xDaruma " + ;
                    "WHERE cidchaves = " + EscaparSQL(THIS.this_cPcCidchaves))
                IF loc_nRes < 0
                    MsgErro("Erro ao gravar conte" + CHR(250) + "dos dos par" + CHR(226) + "metros complementares:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                    loc_lOk = .F.
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------
    * GravarPafP - copia os dados fiscais (codificados por fDecriptografar,
    * como no legado) de SigCdPaC/SigCdPam para SigPafP
    *--------------------------------------------------------------------
    PROTECTED PROCEDURE GravarPafP()
        THIS.LimparListasSQL()
        THIS.AdicionarCampo("cifnmsofts", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCifnmsofts), 40)))
        THIS.AdicionarCampo("cifcnpjs", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCifcnpjs), 14)))
        THIS.AdicionarCampo("cifies", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCifies), 14)))
        THIS.AdicionarCampo("cifims", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCifims), 14)))
        THIS.AdicionarCampo("ciftels", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCiftels), 20)))
        THIS.AdicionarCampo("cifendes", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCifendes), 60)))
        THIS.AdicionarCampo("cifconts", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCifconts), 30)))
        THIS.AdicionarCampo("cifnmapls", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCifnmapls), 40)))
        THIS.AdicionarCampo("cifnumapls", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCifnumapls), 2)))
        THIS.AdicionarCampo("cifvrsofts", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCifvrsofts), 10)))
        THIS.AdicionarCampo("ciflinha1s", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCiflinha1s), 42)))
        THIS.AdicionarCampo("ciflinha2s", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCiflinha2s), 42)))
        THIS.AdicionarCampo("cifexes", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCifexes), 20)))
        THIS.AdicionarCampo("cifnlaudos", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCifnlaudos), 20)))
        THIS.AdicionarCampo("movautos", FormatarNumeroSQL(THIS.this_nPcMovautos, 0))
        THIS.AdicionarCampo("cvererpafs", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCvererpafs), 4)))
        THIS.AdicionarCampo("cdirctp1s", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCdirctp1s), 64)))
        THIS.AdicionarCampo("cdirctp2s", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCdirctp2s), 64)))
        THIS.AdicionarCampo("cmd5apls", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCmd5apls), 32)))
        THIS.AdicionarCampo("cvercoteps", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCvercoteps), 15)))
        THIS.AdicionarCampo("cverblibs", EscaparSQL(LEFT(fDecriptografar(THIS.this_cPcCverblibs), 8)))
        THIS.AdicionarCampo("numips", EscaparSQL(LEFT(fDecriptografar(THIS.this_cNumips), 15)))
        THIS.AdicionarCampo("sistef", FormatarNumeroSQL(THIS.this_nSistef, 0))

        *-- Colunas NOT NULL que o legado nao copia: so entram quando o registro nasce
        IF !THIS.this_lExistePafP
            THIS.AdicionarCampo("casas", "0")
            THIS.AdicionarCampo("nifdecvals", "0")
        ENDIF

        RETURN THIS.GravarTabelaParametros("SigPafP", THIS.this_lExistePafP, THIS.this_cCidPafP)
    ENDPROC

    *--------------------------------------------------------------------
    * Helpers de montagem do SQL (listas acumuladas em properties)
    *--------------------------------------------------------------------
    PROTECTED PROCEDURE LimparListasSQL()
        THIS.this_cColsSQL = ""
        THIS.this_cValsSQL = ""
        THIS.this_cSetSQL  = ""
        RETURN .T.
    ENDPROC

    PROTECTED PROCEDURE AdicionarCampo(par_cColuna, par_cValorSQL)
        IF !EMPTY(THIS.this_cColsSQL)
            THIS.this_cColsSQL = THIS.this_cColsSQL + ", "
            THIS.this_cValsSQL = THIS.this_cValsSQL + ", "
            THIS.this_cSetSQL  = THIS.this_cSetSQL + ", "
        ENDIF
        THIS.this_cColsSQL = THIS.this_cColsSQL + par_cColuna
        THIS.this_cValsSQL = THIS.this_cValsSQL + par_cValorSQL
        THIS.this_cSetSQL  = THIS.this_cSetSQL + par_cColuna + " = " + par_cValorSQL
        RETURN .T.
    ENDPROC

    PROTECTED PROCEDURE GravarTabelaParametros(par_cTabela, par_lExiste, par_cChave)
        LOCAL loc_cSQL, loc_nRes
        IF par_lExiste
            loc_cSQL = "UPDATE " + par_cTabela + " SET " + THIS.this_cSetSQL
            loc_cSQL = loc_cSQL + " WHERE cidchaves = " + EscaparSQL(par_cChave)
        ELSE
            loc_cSQL = "INSERT INTO " + par_cTabela + " (cidchaves, " + THIS.this_cColsSQL + ")"
            loc_cSQL = loc_cSQL + " VALUES (" + EscaparSQL(par_cChave) + ", " + THIS.this_cValsSQL + ")"
        ENDIF

        loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL)
        IF loc_nRes < 0
            MsgErro("Erro ao gravar " + par_cTabela + ":" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            RETURN .F.
        ENDIF

        RETURN .T.
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Le o primeiro registro do cursor informado e
    * distribui nas properties (SigCdPam ou SigCdPaC, conforme o cursor)
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cCursor)
        LOCAL loc_lSucesso, loc_oReg, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF VARTYPE(par_cCursor) = "C" AND USED(par_cCursor)
                SELECT (par_cCursor)
                IF RECCOUNT() > 0
                    GO TOP
                    SCATTER NAME loc_oReg MEMO
                    IF UPPER(ALLTRIM(par_cCursor)) == UPPER(THIS.this_cCursorPac)
                        THIS.LerCamposPac(loc_oReg)
                    ELSE
                        THIS.LerCamposPam(loc_oReg)
                    ENDIF
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + "Procedure: " + loc_oErro.Procedure, "sigparamBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    PROCEDURE LerCamposPam(par_oReg)
        THIS.this_cVendnts = TratarNulo(par_oReg.vendnts, "")
        THIS.this_nDifpesags = TratarNulo(par_oReg.difpesags, 0)
        THIS.this_cGrpsedexs = TratarNulo(par_oReg.grpsedexs, "")
        THIS.this_nAjhorzs = TratarNulo(par_oReg.ajhorzs, 0)
        THIS.this_nAjverts = TratarNulo(par_oReg.ajverts, 0)
        THIS.this_nAltpesas = TratarNulo(par_oReg.altpesas, 0)
        THIS.this_nAutcomps = TratarNulo(par_oReg.autcomps, 0)
        THIS.this_nBaixas = TratarNulo(par_oReg.baixas, 0)
        THIS.this_lBloqcheqs = ConverterParaLogico(par_oReg.bloqcheqs)
        THIS.this_nCanccreds = TratarNulo(par_oReg.canccreds, 0)
        THIS.this_nCodprods = TratarNulo(par_oReg.codprods, 0)
        THIS.this_nColetors = TratarNulo(par_oReg.coletors, 0)
        THIS.this_nComcargos = TratarNulo(par_oReg.comcargos, 0)
        THIS.this_cComcontas = TratarNulo(par_oReg.comcontas, "")
        THIS.this_cComgrupos = TratarNulo(par_oReg.comgrupos, "")
        THIS.this_nComlancas = TratarNulo(par_oReg.comlancas, 0)
        THIS.this_nCommetods = TratarNulo(par_oReg.commetods, 0)
        THIS.this_cCommoedas = TratarNulo(par_oReg.commoedas, "")
        THIS.this_cConacertos = TratarNulo(par_oReg.conacertos, "")
        THIS.this_cConconfs = TratarNulo(par_oReg.conconfs, "")
        THIS.this_nConjconvs = TratarNulo(par_oReg.conjconvs, 0)
        THIS.this_cConreservs = TratarNulo(par_oReg.conreservs, "")
        THIS.this_cContaests = TratarNulo(par_oReg.contaests, "")
        THIS.this_cContajuros = TratarNulo(par_oReg.contajuros, "")
        THIS.this_cContapags = TratarNulo(par_oReg.contapags, "")
        THIS.this_cContarecs = TratarNulo(par_oReg.contarecs, "")
        THIS.this_cContas = TratarNulo(par_oReg.contas, "")
        THIS.this_cCunippads = TratarNulo(par_oReg.cunippads, "")
        THIS.this_cCunis = TratarNulo(par_oReg.cunis, "")
        THIS.this_dDatalts = TratarNulo(par_oReg.datalts, {})
        THIS.this_nDiaprors = TratarNulo(par_oReg.diaprors, 0)
        THIS.this_cDigprods = TratarNulo(par_oReg.digprods, "")
        THIS.this_cDopes = TratarNulo(par_oReg.dopes, "")
        THIS.this_cDopppads = TratarNulo(par_oReg.dopppads, "")
        THIS.this_cDrivets = TratarNulo(par_oReg.drivets, "")
        THIS.this_nGesind = TratarNulo(par_oReg.gesind, 0)
        THIS.this_cGrpadclis = TratarNulo(par_oReg.grpadclis, "")
        THIS.this_cGrpadfors = TratarNulo(par_oReg.grpadfors, "")
        THIS.this_cGrpadmsts = TratarNulo(par_oReg.grpadmsts, "")
        THIS.this_cGrpadvens = TratarNulo(par_oReg.grpadvens, "")
        THIS.this_cGruacertos = TratarNulo(par_oReg.gruacertos, "")
        THIS.this_cGruconfs = TratarNulo(par_oReg.gruconfs, "")
        THIS.this_cGrupoests = TratarNulo(par_oReg.grupoests, "")
        THIS.this_cGrupojuros = TratarNulo(par_oReg.grupojuros, "")
        THIS.this_cGrupopags = TratarNulo(par_oReg.grupopags, "")
        THIS.this_cGruporecs = TratarNulo(par_oReg.gruporecs, "")
        THIS.this_cGrupos = TratarNulo(par_oReg.grupos, "")
        THIS.this_cGrureservs = TratarNulo(par_oReg.grureservs, "")
        THIS.this_nHabcors = TratarNulo(par_oReg.habcors, 0)
        THIS.this_nHabembs = TratarNulo(par_oReg.habembs, 0)
        THIS.this_nHabtams = TratarNulo(par_oReg.habtams, 0)
        THIS.this_nHabtifs = TratarNulo(par_oReg.habtifs, 0)
        THIS.this_nHabtras = TratarNulo(par_oReg.habtras, 0)
        THIS.this_nImpetis = TratarNulo(par_oReg.impetis, 0)
        THIS.this_nMatpetqs = TratarNulo(par_oReg.matpetqs, 0)
        THIS.this_cTplechqs = TratarNulo(par_oReg.tplechqs, "")
        THIS.this_cMoedacheqs = TratarNulo(par_oReg.moedacheqs, "")
        THIS.this_cMoedaps = TratarNulo(par_oReg.moedaps, "")
        THIS.this_cMoedetqs = TratarNulo(par_oReg.moedetqs, "")
        THIS.this_cMoepadvens = TratarNulo(par_oReg.moepadvens, "")
        THIS.this_nMudahists = TratarNulo(par_oReg.mudahists, 0)
        THIS.this_cOpconfors = TratarNulo(par_oReg.opconfors, "")
        THIS.this_cOpconrclis = TratarNulo(par_oReg.opconrclis, "")
        THIS.this_cOpconrfors = TratarNulo(par_oReg.opconrfors, "")
        THIS.this_cOpconsers = TratarNulo(par_oReg.opconsers, "")
        THIS.this_cOpconsljs = TratarNulo(par_oReg.opconsljs, "")
        THIS.this_cOpdevols = TratarNulo(par_oReg.opdevols, "")
        THIS.this_cOpvendas = TratarNulo(par_oReg.opvendas, "")
        THIS.this_nPesoetqs = TratarNulo(par_oReg.pesoetqs, 0)
        THIS.this_nPrevprods = TratarNulo(par_oReg.prevprods, 0)
        THIS.this_nProdfis = TratarNulo(par_oReg.prodfis, 0)
        THIS.this_cPrvendas = TratarNulo(par_oReg.prvendas, "")
        THIS.this_nReffetqs = TratarNulo(par_oReg.reffetqs, 0)
        THIS.this_nRescartao = TratarNulo(par_oReg.rescartao, 0)
        THIS.this_nRescheque = TratarNulo(par_oReg.rescheque, 0)
        THIS.this_nResconta = TratarNulo(par_oReg.resconta, 0)
        THIS.this_nResforma = TratarNulo(par_oReg.resforma, 0)
        THIS.this_nReslanca = TratarNulo(par_oReg.reslanca, 0)
        THIS.this_nReslanfor = TratarNulo(par_oReg.reslanfor, 0)
        THIS.this_nResvende = TratarNulo(par_oReg.resvende, 0)
        THIS.this_nTipoestos = TratarNulo(par_oReg.tipoestos, 0)
        THIS.this_nTipoetqs = TratarNulo(par_oReg.tipoetqs, 0)
        THIS.this_nTpcbars = TratarNulo(par_oReg.tpcbars, 0)
        THIS.this_nTppesas = TratarNulo(par_oReg.tppesas, 0)
        THIS.this_cTransfres = TratarNulo(par_oReg.transfres, "")
        THIS.this_nUnidetqs = TratarNulo(par_oReg.unidetqs, 0)
        THIS.this_cUsuars = TratarNulo(par_oReg.usuars, "")
        THIS.this_nValdevs = TratarNulo(par_oReg.valdevs, 0)
        THIS.this_nAcertbals = TratarNulo(par_oReg.acertbals, 0)
        THIS.this_nBalbits = TratarNulo(par_oReg.balbits, 0)
        THIS.this_nBalparids = TratarNulo(par_oReg.balparids, 0)
        THIS.this_nBalportas = TratarNulo(par_oReg.balportas, 0)
        THIS.this_cBaltppars = TratarNulo(par_oReg.baltppars, "")
        THIS.this_nBalvelocs = TratarNulo(par_oReg.balvelocs, 0)
        THIS.this_cDopebals = TratarNulo(par_oReg.dopebals, "")
        THIS.this_cTransfencs = TratarNulo(par_oReg.transfencs, "")
        THIS.this_nMascnums = TratarNulo(par_oReg.mascnums, 0)
        THIS.this_cDirlivrosv = TratarNulo(par_oReg.dirlivrosv, "")
        THIS.this_nViacarta = TratarNulo(par_oReg.viacarta, 0)
        THIS.this_cDesmontas = TratarNulo(par_oReg.desmontas, "")
        THIS.this_cDircontabv = TratarNulo(par_oReg.dircontabv, "")
        THIS.this_cMoecentral = TratarNulo(par_oReg.moecentral, "")
        THIS.this_cMoecents = TratarNulo(par_oReg.moecents, "")
        THIS.this_cOuros = TratarNulo(par_oReg.ouros, "")
        THIS.this_lAgcod = ConverterParaLogico(par_oReg.agcod)
        THIS.this_lAgcor = ConverterParaLogico(par_oReg.agcor)
        THIS.this_lAgemb = ConverterParaLogico(par_oReg.agemb)
        THIS.this_lAgtam = ConverterParaLogico(par_oReg.agtam)
        THIS.this_cContapart = TratarNulo(par_oReg.contapart, "")
        THIS.this_cDoppservs = TratarNulo(par_oReg.doppservs, "")
        THIS.this_cGrupopart = TratarNulo(par_oReg.grupopart, "")
        THIS.this_cHists = TratarNulo(par_oReg.hists, "")
        THIS.this_nTphists = TratarNulo(par_oReg.tphists, 0)
        THIS.this_nMaxitems = TratarNulo(par_oReg.maxitems, 0)
        THIS.this_cCfis_int = TratarNulo(par_oReg.cfis_int, "")
        THIS.this_cConcarts = TratarNulo(par_oReg.concarts, "")
        THIS.this_cDope_int = TratarNulo(par_oReg.dope_int, "")
        THIS.this_cGrucarts = TratarNulo(par_oReg.grucarts, "")
        THIS.this_nJurocarts = TratarNulo(par_oReg.jurocarts, 0)
        THIS.this_nNcasas = TratarNulo(par_oReg.ncasas, 0)
        THIS.this_nOppends = TratarNulo(par_oReg.oppends, 0)
        THIS.this_cSerie_int = TratarNulo(par_oReg.serie_int, "")
        THIS.this_nEnvelopes = TratarNulo(par_oReg.envelopes, 0)
        THIS.this_nLibobss = TratarNulo(par_oReg.libobss, 0)
        THIS.this_nSaldconcs = TratarNulo(par_oReg.saldconcs, 0)
        THIS.this_nSistef = TratarNulo(par_oReg.sistef, 0)
        THIS.this_nAgrupemph = TratarNulo(par_oReg.agrupemph, 0)
        THIS.this_cArqcnabs = TratarNulo(par_oReg.arqcnabs, "")
        THIS.this_lChqlcreds = ConverterParaLogico(par_oReg.chqlcreds)
        THIS.this_nComiscvars = TratarNulo(par_oReg.comiscvars, 0)
        THIS.this_nComisdvars = TratarNulo(par_oReg.comisdvars, 0)
        THIS.this_cConcheques = TratarNulo(par_oReg.concheques, "")
        THIS.this_cCtomos = TratarNulo(par_oReg.ctomos, "")
        THIS.this_cCtpurifics = TratarNulo(par_oReg.ctpurifics, "")
        THIS.this_cCversaos = TratarNulo(par_oReg.cversaos, "")
        THIS.this_cDircnabs = TratarNulo(par_oReg.dircnabs, "")
        THIS.this_cDivops = TratarNulo(par_oReg.divops, "")
        THIS.this_cEmpmasters = TratarNulo(par_oReg.empmasters, "")
        THIS.this_cGrpadpes = TratarNulo(par_oReg.grpadpes, "")
        THIS.this_cGrpmos = TratarNulo(par_oReg.grpmos, "")
        THIS.this_cGrpurifics = TratarNulo(par_oReg.grpurifics, "")
        THIS.this_cGrucheques = TratarNulo(par_oReg.grucheques, "")
        THIS.this_lLiblcreds = ConverterParaLogico(par_oReg.liblcreds)
        THIS.this_cMoemos = TratarNulo(par_oReg.moemos, "")
        THIS.this_cMopurifics = TratarNulo(par_oReg.mopurifics, "")
        THIS.this_lBalctrats = ConverterParaLogico(par_oReg.balctrats)
        THIS.this_cCdchepents = TratarNulo(par_oReg.cdchepents, "")
        THIS.this_cCdchepsais = TratarNulo(par_oReg.cdchepsais, "")
        THIS.this_cDirimports = TratarNulo(par_oReg.dirimports, "")
        THIS.this_cDirremots = TratarNulo(par_oReg.dirremots, "")
        THIS.this_nLogtrans = TratarNulo(par_oReg.logtrans, 0)
        THIS.this_nNcchequeps = TratarNulo(par_oReg.ncchequeps, 0)
        THIS.this_nNtmpapps = TratarNulo(par_oReg.ntmpapps, 0)
        THIS.this_nNtmpchks = TratarNulo(par_oReg.ntmpchks, 0)
        THIS.this_nResimps = TratarNulo(par_oReg.resimps, 0)
        THIS.this_cTpinstalas = TratarNulo(par_oReg.tpinstalas, "")
        THIS.this_cTptrans = TratarNulo(par_oReg.tptrans, "")
        THIS.this_lPerlocals = ConverterParaLogico(par_oReg.perlocals)
        THIS.this_nNviaprots = TratarNulo(par_oReg.nviaprots, 0)
        THIS.this_cMoeccbs = TratarNulo(par_oReg.moeccbs, "")
        THIS.this_cGrupoccbs = TratarNulo(par_oReg.grupoccbs, "")
        THIS.this_nResqtdes = TratarNulo(par_oReg.resqtdes, 0)
        THIS.this_nDiasproces = TratarNulo(par_oReg.diasproces, 0)
        THIS.this_nSerasas = TratarNulo(par_oReg.serasas, 0)
        THIS.this_nTpcongs = TratarNulo(par_oReg.tpcongs, 0)
        THIS.this_nArreds = TratarNulo(par_oReg.arreds, 0)
        THIS.this_cGrpadats = TratarNulo(par_oReg.grpadats, "")
        THIS.this_nNdocks = TratarNulo(par_oReg.ndocks, 0)
        THIS.this_nPmetals = TratarNulo(par_oReg.pmetals, 0)
        THIS.this_nTeors = TratarNulo(par_oReg.teors, 0)
        THIS.this_nTcheps = TratarNulo(par_oReg.tcheps, 0)
        THIS.this_nTpetipads = TratarNulo(par_oReg.tpetipads, 0)
        THIS.this_cDopentaus = TratarNulo(par_oReg.dopentaus, "")
        THIS.this_cDopentauts = TratarNulo(par_oReg.dopentauts, "")
        THIS.this_cDopenvels = TratarNulo(par_oReg.dopenvels, "")
        THIS.this_cMoelimes = TratarNulo(par_oReg.moelimes, "")
        THIS.this_cTpopentaus = TratarNulo(par_oReg.tpopentaus, "")
        THIS.this_nTpprecos = TratarNulo(par_oReg.tpprecos, 0)
        THIS.this_cCgruestps = TratarNulo(par_oReg.cgruestps, "")
        THIS.this_cConestps = TratarNulo(par_oReg.conestps, "")
        THIS.this_cDopcomps = TratarNulo(par_oReg.dopcomps, "")
        THIS.this_cDopecitens = TratarNulo(par_oReg.dopecitens, "")
        THIS.this_cDopemphs = TratarNulo(par_oReg.dopemphs, "")
        THIS.this_cDoppedcs = TratarNulo(par_oReg.doppedcs, "")
        THIS.this_cDopreqcs = TratarNulo(par_oReg.dopreqcs, "")
        THIS.this_cDoptrfcps = TratarNulo(par_oReg.doptrfcps, "")
        THIS.this_cGrtrans = TratarNulo(par_oReg.grtrans, "")
        THIS.this_cGruestps = TratarNulo(par_oReg.gruestps, "")
        THIS.this_nNmaximpeti = TratarNulo(par_oReg.nmaximpeti, 0)
        THIS.this_nNmaxtpetis = TratarNulo(par_oReg.nmaxtpetis, 0)
        THIS.this_cConmccrs = TratarNulo(par_oReg.conmccrs, "")
        THIS.this_cGrumccrs = TratarNulo(par_oReg.grumccrs, "")
        THIS.this_nMarkupcvs = TratarNulo(par_oReg.markupcvs, 0)
        THIS.this_cMoemetals = TratarNulo(par_oReg.moemetals, "")
        THIS.this_nNnfftcls = TratarNulo(par_oReg.nnfftcls, 0)
        THIS.this_nNnfftlns = TratarNulo(par_oReg.nnfftlns, 0)
        THIS.this_nOcoetiqs = TratarNulo(par_oReg.ocoetiqs, 0)
        THIS.this_nAzulfs = TratarNulo(par_oReg.azulfs, 0)
        THIS.this_nAzulis = TratarNulo(par_oReg.azulis, 0)
        THIS.this_lChkmins = ConverterParaLogico(par_oReg.chkmins)
        THIS.this_nDiafs = TratarNulo(par_oReg.diafs, 0)
        THIS.this_nDiais = TratarNulo(par_oReg.diais, 0)
        THIS.this_cEspecie_i2 = TratarNulo(par_oReg.especie_i2, "")
        THIS.this_cEspecie_in = TratarNulo(par_oReg.especie_in, "")
        THIS.this_nVerdefs = TratarNulo(par_oReg.verdefs, 0)
        THIS.this_nVerdeis = TratarNulo(par_oReg.verdeis, 0)
        THIS.this_nVermefs = TratarNulo(par_oReg.vermefs, 0)
        THIS.this_nVermeis = TratarNulo(par_oReg.vermeis, 0)
        THIS.this_cGrretcols = TratarNulo(par_oReg.grretcols, "")
        THIS.this_cGrretmosts = TratarNulo(par_oReg.grretmosts, "")
        THIS.this_lChkdtbars = ConverterParaLogico(par_oReg.chkdtbars)
        THIS.this_cCtpadccs = TratarNulo(par_oReg.ctpadccs, "")
        THIS.this_cDirfolha = TratarNulo(par_oReg.dirfolha, "")
        THIS.this_cGrrateios = TratarNulo(par_oReg.grrateios, "")
        THIS.this_nAltqtdes = TratarNulo(par_oReg.altqtdes, 0)
        THIS.this_lCongvaces = ConverterParaLogico(par_oReg.congvaces)
        THIS.this_cDirponto = TratarNulo(par_oReg.dirponto, "")
        THIS.this_nNminpont = TratarNulo(par_oReg.nminpont, 0)
        THIS.this_cNumips = TratarNulo(par_oReg.numips, "")
        THIS.this_cTpourexps = TratarNulo(par_oReg.tpourexps, "")
        THIS.this_lBlqmemps = ConverterParaLogico(par_oReg.blqmemps)
        THIS.this_cCidchaves = TratarNulo(par_oReg.cidchaves, "")
        THIS.this_cDircard = TratarNulo(par_oReg.dircard, "")
        THIS.this_cDirsitef = TratarNulo(par_oReg.dirsitef, "")
        THIS.this_cDirvisa = TratarNulo(par_oReg.dirvisa, "")
        THIS.this_cDopservs = TratarNulo(par_oReg.dopservs, "")
        THIS.this_cEspecie_i3 = TratarNulo(par_oReg.especie_i3, "")
        THIS.this_nImpcheqs = TratarNulo(par_oReg.impcheqs, 0)
        THIS.this_nNdeslv = TratarNulo(par_oReg.ndeslv, 0)
        THIS.this_nOprepos = TratarNulo(par_oReg.oprepos, 0)
        THIS.this_nTopes = TratarNulo(par_oReg.topes, 0)
        THIS.this_cDiramex = TratarNulo(par_oReg.diramex, "")
        THIS.this_cCtdrcons = TratarNulo(par_oReg.ctdrcons, "")
        THIS.this_nDiflancs = TratarNulo(par_oReg.diflancs, 0)
        THIS.this_cSituas = TratarNulo(par_oReg.situas, "")
        THIS.this_nCalccusts = TratarNulo(par_oReg.calccusts, 0)
        THIS.this_nCodopers = TratarNulo(par_oReg.codopers, 0)
        THIS.this_cDopbxests = TratarNulo(par_oReg.dopbxests, "")
        THIS.this_cDoppecf2s = TratarNulo(par_oReg.doppecf2s, "")
        THIS.this_cDoppecfs = TratarNulo(par_oReg.doppecfs, "")
        THIS.this_cGrpadresps = TratarNulo(par_oReg.grpadresps, "")
        THIS.this_nPdvcchqs = TratarNulo(par_oReg.pdvcchqs, 0)
        THIS.this_nRepos = TratarNulo(par_oReg.repos, 0)
        THIS.this_nSinals = TratarNulo(par_oReg.sinals, 0)
        THIS.this_nGlobautos = TratarNulo(par_oReg.globautos, 0)
        THIS.this_cGrdrcons = TratarNulo(par_oReg.grdrcons, "")
        THIS.this_nLimvalits = TratarNulo(par_oReg.limvalits, 0)
        THIS.this_cLogos = TratarNulo(par_oReg.logos, "")
        THIS.this_cCnumlics = TratarNulo(par_oReg.cnumlics, "")
        THIS.this_nPrazoents = TratarNulo(par_oReg.prazoents, 0)
        THIS.this_cCabrel = TratarNulo(par_oReg.cabrel, "")
        THIS.this_cImgrels = TratarNulo(par_oReg.imgrels, "")
        THIS.this_nEmltptable = TratarNulo(par_oReg.emltptable, 0)
        THIS.this_cOrigPamLogos   = THIS.this_cLogos
        THIS.this_cOrigPamCabrel  = THIS.this_cCabrel
        THIS.this_cOrigPamImgrels = THIS.this_cImgrels
        THIS.this_lApresentaMatriz = (SUBSTR(PADR(THIS.this_cCtpadccs, 10), 1, 1) = "X")
        THIS.this_cGdcon = LEFT(PADR(THIS.this_cGrdrcons, 20), 10)
        THIS.this_cGrcon = RIGHT(PADR(THIS.this_cGrdrcons, 20), 10)
        THIS.this_cCdcon = LEFT(PADR(THIS.this_cCtdrcons, 20), 10)
        THIS.this_cCrcon = RIGHT(PADR(THIS.this_cCtdrcons, 20), 10)
        RETURN .T.
    ENDPROC

    PROCEDURE LerCamposPac(par_oReg)
        THIS.this_nPcAjdens = TratarNulo(par_oReg.ajdens, 0)
        THIS.this_nPcCalccustos = TratarNulo(par_oReg.calccustos, 0)
        THIS.this_nPcCalccusts = TratarNulo(par_oReg.calccusts, 0)
        THIS.this_nPcCasas = TratarNulo(par_oReg.casas, 0)
        THIS.this_cPcCidchaves = TratarNulo(par_oReg.cidchaves, "")
        THIS.this_cPcClocpscrs = TratarNulo(par_oReg.clocpscrs, "")
        THIS.this_cPcContars = TratarNulo(par_oReg.contars, "")
        THIS.this_nPcDdcongps = TratarNulo(par_oReg.ddcongps, 0)
        THIS.this_nPcEnvparcs = TratarNulo(par_oReg.envparcs, 0)
        THIS.this_nPcEtqseps = TratarNulo(par_oReg.etqseps, 0)
        THIS.this_cPcFtabelas = TratarNulo(par_oReg.ftabelas, "")
        THIS.this_nPcPseriados = TratarNulo(par_oReg.pseriados, 0)
        THIS.this_nPcSacgdus = TratarNulo(par_oReg.sacgdus, 0)
        THIS.this_cPcSgrus = TratarNulo(par_oReg.sgrus, "")
        THIS.this_nPcAjvelos = TratarNulo(par_oReg.ajvelos, 0)
        THIS.this_nPcAmpmsts = TratarNulo(par_oReg.ampmsts, 0)
        THIS.this_nPcBonifics = TratarNulo(par_oReg.bonifics, 0)
        THIS.this_cPcBrilhantes = TratarNulo(par_oReg.brilhantes, "")
        THIS.this_cPcDirexports = TratarNulo(par_oReg.direxports, "")
        THIS.this_dPcDtgerfs = TratarNulo(par_oReg.dtgerfs, {})
        THIS.this_dPcDtgeris = TratarNulo(par_oReg.dtgeris, {})
        THIS.this_nPcFatmasters = TratarNulo(par_oReg.fatmasters, 0)
        THIS.this_nPcInibescs = TratarNulo(par_oReg.inibescs, 0)
        THIS.this_cPcMoemasters = TratarNulo(par_oReg.moemasters, "")
        THIS.this_nPcPercomis = TratarNulo(par_oReg.percomis, 0)
        THIS.this_nPcQtdgers = TratarNulo(par_oReg.qtdgers, 0)
        THIS.this_nPcTpopdevs = TratarNulo(par_oReg.tpopdevs, 0)
        THIS.this_nPcTpopfats = TratarNulo(par_oReg.tpopfats, 0)
        THIS.this_lPcAcroppds = ConverterParaLogico(par_oReg.acroppds)
        THIS.this_nPcBarindivs = TratarNulo(par_oReg.barindivs, 0)
        THIS.this_nPcMespends = TratarNulo(par_oReg.mespends, 0)
        THIS.this_nPcMesvencs = TratarNulo(par_oReg.mesvencs, 0)
        THIS.this_cPcSigkeys = TratarNulo(par_oReg.sigkeys, "")
        THIS.this_nPcObsaudts = TratarNulo(par_oReg.obsaudts, 0)
        THIS.this_nPcEstmins = TratarNulo(par_oReg.estmins, 0)
        THIS.this_nPcLibtremps = TratarNulo(par_oReg.libtremps, 0)
        THIS.this_cPcOppdcompra = TratarNulo(par_oReg.oppdcompra, "")
        THIS.this_nPcOpzers = TratarNulo(par_oReg.opzers, 0)
        THIS.this_nPcClockecfs = TratarNulo(par_oReg.clockecfs, 0)
        THIS.this_nPcObsemail = TratarNulo(par_oReg.obsemail, 0)
        THIS.this_nPcNtmpcis = TratarNulo(par_oReg.ntmpcis, 0)
        THIS.this_nPcMmvencs = TratarNulo(par_oReg.mmvencs, 0)
        THIS.this_nPcNufexs = TratarNulo(par_oReg.nufexs, 0)
        THIS.this_cPcCgrucfxs = TratarNulo(par_oReg.cgrucfxs, "")
        THIS.this_nPcQtprdts = TratarNulo(par_oReg.qtprdts, 0)
        THIS.this_nPcExiblogos = TratarNulo(par_oReg.exiblogos, 0)
        THIS.this_cPcDiasents = TratarNulo(par_oReg.diasents, "")
        THIS.this_nPcResvdets = TratarNulo(par_oReg.resvdets, 0)
        THIS.this_cPcCdirhcards = TratarNulo(par_oReg.cdirhcards, "")
        THIS.this_nPcNchksubgrs = TratarNulo(par_oReg.nchksubgrs, 0)
        THIS.this_nPcMaximagens = TratarNulo(par_oReg.maximagens, 0)
        THIS.this_cPcCversis = TratarNulo(par_oReg.cversis, "")
        THIS.this_nPcNblosenhas = TratarNulo(par_oReg.nblosenhas, 0)
        THIS.this_nPcNchkfols = TratarNulo(par_oReg.nchkfols, 0)
        THIS.this_nPcNdiasenhas = TratarNulo(par_oReg.ndiasenhas, 0)
        THIS.this_nPcNtensenhas = TratarNulo(par_oReg.ntensenhas, 0)
        THIS.this_nPcNtpdecs = TratarNulo(par_oReg.ntpdecs, 0)
        THIS.this_cPcVersitefs = TratarNulo(par_oReg.versitefs, "")
        THIS.this_cPcDirrecams = TratarNulo(par_oReg.dirrecams, "")
        THIS.this_cPcDirrecsp = TratarNulo(par_oReg.dirrecsp, "")
        THIS.this_nPcCalcbipis = TratarNulo(par_oReg.calcbipis, 0)
        THIS.this_nPcChkmarkups = TratarNulo(par_oReg.chkmarkups, 0)
        THIS.this_nPcDdprods = TratarNulo(par_oReg.ddprods, 0)
        THIS.this_nPcNestmins = TratarNulo(par_oReg.nestmins, 0)
        THIS.this_nPcRinvcus = TratarNulo(par_oReg.rinvcus, 0)
        THIS.this_cPcRinvemp = TratarNulo(par_oReg.rinvemp, "")
        THIS.this_nPcRinvicm = TratarNulo(par_oReg.rinvicm, 0)
        THIS.this_nPcRinvmed = TratarNulo(par_oReg.rinvmed, 0)
        THIS.this_nPcRinvneg = TratarNulo(par_oReg.rinvneg, 0)
        THIS.this_nPcRinvp3p = TratarNulo(par_oReg.rinvp3p, 0)
        THIS.this_nPcRinvpep = TratarNulo(par_oReg.rinvpep, 0)
        THIS.this_nPcRinvpos = TratarNulo(par_oReg.rinvpos, 0)
        THIS.this_nPcRinvpp3 = TratarNulo(par_oReg.rinvpp3, 0)
        THIS.this_nPcRinvpro = TratarNulo(par_oReg.rinvpro, 0)
        THIS.this_nPcRinvpsi = TratarNulo(par_oReg.rinvpsi, 0)
        THIS.this_nPcRinvuep = TratarNulo(par_oReg.rinvuep, 0)
        THIS.this_nPcRinvven = TratarNulo(par_oReg.rinvven, 0)
        THIS.this_lPcSenhdemps = ConverterParaLogico(par_oReg.senhdemps)
        THIS.this_nPcBlqtits = TratarNulo(par_oReg.blqtits, 0)
        THIS.this_nPcCanaudits = TratarNulo(par_oReg.canaudits, 0)
        THIS.this_cPcDirintbis = TratarNulo(par_oReg.dirintbis, "")
        THIS.this_cPcDopests = TratarNulo(par_oReg.dopests, "")
        THIS.this_cPcDopzers = TratarNulo(par_oReg.dopzers, "")
        THIS.this_nPcGerpcps = TratarNulo(par_oReg.gerpcps, 0)
        THIS.this_nPcNmeses = TratarNulo(par_oReg.nmeses, 0)
        THIS.this_cPcTpfatps = TratarNulo(par_oReg.tpfatps, "")
        THIS.this_nPcAcebals = TratarNulo(par_oReg.acebals, 0)
        THIS.this_nPcGdmimvs = TratarNulo(par_oReg.gdmimvs, 0)
        THIS.this_nPcTpcbars = TratarNulo(par_oReg.tpcbars, 0)
        THIS.this_cPcDirexpsdfs = TratarNulo(par_oReg.direxpsdfs, "")
        THIS.this_nPcLensenha = TratarNulo(par_oReg.lensenha, 0)
        THIS.this_nPcNjpgpdfs = TratarNulo(par_oReg.njpgpdfs, 0)
        THIS.this_nPcNufobrigs = TratarNulo(par_oReg.nufobrigs, 0)
        THIS.this_nPcTpcalces = TratarNulo(par_oReg.tpcalces, 0)
        THIS.this_nPcLogetiqs = TratarNulo(par_oReg.logetiqs, 0)
        THIS.this_nPcMrcfs = TratarNulo(par_oReg.mrcfs, 0)
        THIS.this_nPcQtdias = TratarNulo(par_oReg.qtdias, 0)
        THIS.this_nPcCfghisics = TratarNulo(par_oReg.cfghisics, 0)
        THIS.this_nPcBxods = TratarNulo(par_oReg.bxods, 0)
        THIS.this_cPcCdirctp1s = TratarNulo(par_oReg.cdirctp1s, "")
        THIS.this_cPcCdirctp2s = TratarNulo(par_oReg.cdirctp2s, "")
        THIS.this_cPcCdirexpi = TratarNulo(par_oReg.cdirexpi, "")
        THIS.this_cPcCifcnpjs = TratarNulo(par_oReg.cifcnpjs, "")
        THIS.this_cPcCifies = TratarNulo(par_oReg.cifies, "")
        THIS.this_cPcCifims = TratarNulo(par_oReg.cifims, "")
        THIS.this_cPcCiflinha1s = TratarNulo(par_oReg.ciflinha1s, "")
        THIS.this_cPcCiflinha2s = TratarNulo(par_oReg.ciflinha2s, "")
        THIS.this_cPcCifnmapls = TratarNulo(par_oReg.cifnmapls, "")
        THIS.this_cPcCifnmsofts = TratarNulo(par_oReg.cifnmsofts, "")
        THIS.this_cPcCifnumapls = TratarNulo(par_oReg.cifnumapls, "")
        THIS.this_cPcCifvrsofts = TratarNulo(par_oReg.cifvrsofts, "")
        THIS.this_nPcCproeqs = TratarNulo(par_oReg.cproeqs, 0)
        THIS.this_cPcCprxcpts = TratarNulo(par_oReg.cprxcpts, "")
        THIS.this_cPcCsencpts = TratarNulo(par_oReg.csencpts, "")
        THIS.this_cPcCsenprxs = TratarNulo(par_oReg.csenprxs, "")
        THIS.this_cPcCusucpts = TratarNulo(par_oReg.cusucpts, "")
        THIS.this_cPcCusuprxs = TratarNulo(par_oReg.cusuprxs, "")
        THIS.this_cPcCverblibs = TratarNulo(par_oReg.cverblibs, "")
        THIS.this_cPcCvercoteps = TratarNulo(par_oReg.cvercoteps, "")
        THIS.this_cPcDircat44 = TratarNulo(par_oReg.dircat44, "")
        THIS.this_cPcDirempcp = TratarNulo(par_oReg.dirempcp, "")
        THIS.this_cPcDirempms = TratarNulo(par_oReg.dirempms, "")
        THIS.this_cPcDirexpms = TratarNulo(par_oReg.direxpms, "")
        THIS.this_cPcDirnfp = TratarNulo(par_oReg.dirnfp, "")
        THIS.this_cPcDirresta = TratarNulo(par_oReg.dirresta, "")
        THIS.this_cPcDirrps = TratarNulo(par_oReg.dirrps, "")
        THIS.this_cPcDopetiqs = TratarNulo(par_oReg.dopetiqs, "")
        THIS.this_cPcDspdirarqs = TratarNulo(par_oReg.dspdirarqs, "")
        THIS.this_cPcDspdirftp = TratarNulo(par_oReg.dspdirftp, "")
        THIS.this_cPcDspftp = TratarNulo(par_oReg.dspftp, "")
        THIS.this_cPcDspsenftp = TratarNulo(par_oReg.dspsenftp, "")
        THIS.this_cPcDspusuftp = TratarNulo(par_oReg.dspusuftp, "")
        THIS.this_nPcEtiqzeros = TratarNulo(par_oReg.etiqzeros, 0)
        THIS.this_nPcIapgrcs = TratarNulo(par_oReg.iapgrcs, 0)
        THIS.this_nPcItiras = TratarNulo(par_oReg.itiras, 0)
        THIS.this_nPcLstprors = TratarNulo(par_oReg.lstprors, 0)
        THIS.this_nPcMovopevs = TratarNulo(par_oReg.movopevs, 0)
        THIS.this_nPcNcustmzers = TratarNulo(par_oReg.ncustmzers, 0)
        THIS.this_nPcNdfechas = TratarNulo(par_oReg.ndfechas, 0)
        THIS.this_nPcNifdecvals = TratarNulo(par_oReg.nifdecvals, 0)
        THIS.this_nPcNlargimgs = TratarNulo(par_oReg.nlargimgs, 0)
        THIS.this_nPcOrdcongps = TratarNulo(par_oReg.ordcongps, 0)
        THIS.this_nPcSemeqs = TratarNulo(par_oReg.semeqs, 0)
        THIS.this_cPcTitopca = TratarNulo(par_oReg.titopca, "")
        THIS.this_cPcTitopcn = TratarNulo(par_oReg.titopcn, "")
        THIS.this_cPcTitopcs = TratarNulo(par_oReg.titopcs, "")
        THIS.this_nPcUnidims = TratarNulo(par_oReg.unidims, 0)
        THIS.this_nPcValmininvs = TratarNulo(par_oReg.valmininvs, 0)
        THIS.this_nPcAgregaods = TratarNulo(par_oReg.agregaods, 0)
        THIS.this_cPcCtvendacs = TratarNulo(par_oReg.ctvendacs, "")
        THIS.this_nPcIportaprxs = TratarNulo(par_oReg.iportaprxs, 0)
        THIS.this_nPcNrlocsorts = TratarNulo(par_oReg.nrlocsorts, 0)
        THIS.this_nPcConsscpf = TratarNulo(par_oReg.consscpf, 0)
        THIS.this_cPcCifcoos = TratarNulo(par_oReg.cifcoos, "")
        THIS.this_cPcLogos = TratarNulo(par_oReg.logos, "")
        THIS.this_cPcCiftels = TratarNulo(par_oReg.ciftels, "")
        THIS.this_cPcCifendes = TratarNulo(par_oReg.cifendes, "")
        THIS.this_cPcCifconts = TratarNulo(par_oReg.cifconts, "")
        THIS.this_cPcCifexes = TratarNulo(par_oReg.cifexes, "")
        THIS.this_cPcCifnlaudos = TratarNulo(par_oReg.cifnlaudos, "")
        THIS.this_cPcCvererpafs = TratarNulo(par_oReg.cvererpafs, "")
        THIS.this_nPcPafecfs = TratarNulo(par_oReg.pafecfs, 0)
        THIS.this_cPcCmd5apls = TratarNulo(par_oReg.cmd5apls, "")
        THIS.this_nPcMovautos = TratarNulo(par_oReg.movautos, 0)
        THIS.this_nPcPerfiltros = TratarNulo(par_oReg.perfiltros, 0)
        THIS.this_cPcConcmvs = TratarNulo(par_oReg.concmvs, "")
        THIS.this_cPcGrucmvs = TratarNulo(par_oReg.grucmvs, "")
        THIS.this_cPcMatprincs = TratarNulo(par_oReg.matprincs, "")
        THIS.this_cPcOpecmvs = TratarNulo(par_oReg.opecmvs, "")
        THIS.this_nPcAgrupreqs = TratarNulo(par_oReg.agrupreqs, 0)
        THIS.this_nPcCifpremia = TratarNulo(par_oReg.cifpremia, 0)
        THIS.this_nPcAlertas = TratarNulo(par_oReg.alertas, 0)
        THIS.this_nPcFatorbarra = TratarNulo(par_oReg.fatorbarra, 0)
        THIS.this_cPcMatsec = TratarNulo(par_oReg.matsec, "")
        THIS.this_nPcUnihists = TratarNulo(par_oReg.unihists, 0)
        THIS.this_nPcChkfp = TratarNulo(par_oReg.chkfp, 0)
        THIS.this_nPcPjuros = TratarNulo(par_oReg.pjuros, 0)
        THIS.this_nPcPmulta = TratarNulo(par_oReg.pmulta, 0)
        THIS.this_nPcReccart = TratarNulo(par_oReg.reccart, 0)
        THIS.this_nPcQdiascar = TratarNulo(par_oReg.qdiascar, 0)
        THIS.this_cPcDopimpplan = TratarNulo(par_oReg.dopimpplan, "")
        THIS.this_nPcListacli = TratarNulo(par_oReg.listacli, 0)
        THIS.this_cPcDopcortam = TratarNulo(par_oReg.dopcortam, "")
        THIS.this_cPcDopecomm = TratarNulo(par_oReg.dopecomm, "")
        THIS.this_cPcEmpecomm = TratarNulo(par_oReg.empecomm, "")
        THIS.this_cPcLprecos = TratarNulo(par_oReg.lprecos, "")
        THIS.this_cPcSolecomm = TratarNulo(par_oReg.solecomm, "")
        THIS.this_nPcDiaslogist = TratarNulo(par_oReg.diaslogist, 0)
        THIS.this_cPcDoptrfped = TratarNulo(par_oReg.doptrfped, "")
        THIS.this_cPcDoppedcon = TratarNulo(par_oReg.doppedcon, "")
        THIS.this_nPcNfambiente = TratarNulo(par_oReg.nfambiente, 0)
        THIS.this_nPcNfhverao = TratarNulo(par_oReg.nfhverao, 0)
        THIS.this_cPcSolpenecom = TratarNulo(par_oReg.solpenecom, "")
        THIS.this_cPcDoppenecom = TratarNulo(par_oReg.doppenecom, "")
        THIS.this_nPcQtdmarpar = TratarNulo(par_oReg.qtdmarpar, 0)
        THIS.this_nPcVlrminpar = TratarNulo(par_oReg.vlrminpar, 0)
        THIS.this_nPcFixaemp = TratarNulo(par_oReg.fixaemp, 0)
        THIS.this_cPcDopvdaveco = TratarNulo(par_oReg.dopvdaveco, "")
        THIS.this_nPcAgrpreffs = TratarNulo(par_oReg.agrpreffs, 0)
        THIS.this_nPcAltvalpes = TratarNulo(par_oReg.altvalpes, 0)
        THIS.this_cPcContran = TratarNulo(par_oReg.contran, "")
        THIS.this_cPcGrutran = TratarNulo(par_oReg.grutran, "")
        THIS.this_nPcPesMedMtPr = TratarNulo(par_oReg.PesMedMtPr, 0)
        THIS.this_cPcMovempeco = TratarNulo(par_oReg.movempeco, "")
        THIS.this_cPcDirgne = TratarNulo(par_oReg.dirgne, "")
        THIS.this_cPcConteudogne = TratarNulo(par_oReg.conteudogne, "")
        THIS.this_cPcDirdaruma = TratarNulo(par_oReg.dirdaruma, "")
        THIS.this_cPcConteudodaruma = TratarNulo(par_oReg.conteudodaruma, "")
        THIS.this_cPcDoprbt = TratarNulo(par_oReg.doprbt, "")
        THIS.this_nPcAudmov = TratarNulo(par_oReg.audmov, 0)
        THIS.this_cPcMovvndeco = TratarNulo(par_oReg.movvndeco, "")
        THIS.this_nPcLeiitmbals = TratarNulo(par_oReg.leiitmbals, 0)
        THIS.this_cPcTpmovchq = TratarNulo(par_oReg.tpmovchq, "")
        THIS.this_nPcTpconglop = TratarNulo(par_oReg.tpconglop, 0)
        THIS.this_nPcBuscanome = TratarNulo(par_oReg.buscanome, 0)
        THIS.this_nPcDesreqop = TratarNulo(par_oReg.desreqop, 0)
        THIS.this_nPcCpofasant = TratarNulo(par_oReg.cpofasant, 0)
        THIS.this_nPcBuscaconj = TratarNulo(par_oReg.buscaconj, 0)
        THIS.this_nPcPercacert = TratarNulo(par_oReg.percacert, 0)
        THIS.this_nPcBlqmovzero = TratarNulo(par_oReg.blqmovzero, 0)
        THIS.this_nPcEtgarantia = TratarNulo(par_oReg.etgarantia, 0)
        THIS.this_nPcBasefalha = TratarNulo(par_oReg.basefalha, 0)
        THIS.this_nPcExibperc = TratarNulo(par_oReg.exibperc, 0)
        THIS.this_nPcJurdia = TratarNulo(par_oReg.jurdia, 0)
        THIS.this_cPcDopenvops = TratarNulo(par_oReg.dopenvops, "")
        THIS.this_cPcOpbaixatqe = TratarNulo(par_oReg.opbaixatqe, "")
        THIS.this_nPcAgrupaop = TratarNulo(par_oReg.agrupaop, 0)
        THIS.this_nPcChkctache = TratarNulo(par_oReg.chkctache, 0)
        THIS.this_nPcImpfigc = TratarNulo(par_oReg.impfigc, 0)
        THIS.this_nPcOrdemseqs = TratarNulo(par_oReg.ordemseqs, 0)
        THIS.this_nPcPesoultmov = TratarNulo(par_oReg.pesoultmov, 0)
        THIS.this_nPcCpfgrpdpl = TratarNulo(par_oReg.cpfgrpdpl, 0)
        THIS.this_cPcDopaceped = TratarNulo(par_oReg.dopaceped, "")
        THIS.this_nPcEtqendfix = TratarNulo(par_oReg.etqendfix, 0)
        THIS.this_nPcChkopncsh = TratarNulo(par_oReg.chkopncsh, 0)
        THIS.this_nPcLogopncsh = TratarNulo(par_oReg.logopncsh, 0)
        THIS.this_cPcDoptrfprg = TratarNulo(par_oReg.doptrfprg, "")
        THIS.this_nPcQtddtrfprg = TratarNulo(par_oReg.qtddtrfprg, 0)
        THIS.this_cPcGrptrfprg = TratarNulo(par_oReg.grptrfprg, "")
        THIS.this_cPcCtatrfprg = TratarNulo(par_oReg.ctatrfprg, "")
        THIS.this_cPcContaopen = TratarNulo(par_oReg.contaopen, "")
        THIS.this_cPcSenhaopen = TratarNulo(par_oReg.senhaopen, "")
        THIS.this_cPcUrlopen = TratarNulo(par_oReg.urlopen, "")
        THIS.this_cOrigPacLogos   = THIS.this_cPcLogos
        THIS.this_cOrigPacGne     = THIS.this_cPcConteudogne
        THIS.this_cOrigPacDaruma  = THIS.this_cPcConteudodaruma
        RETURN .T.
    ENDPROC

    PROTECTED PROCEDURE ReunirCamposPam()
        THIS.LimparListasSQL()
        THIS.AdicionarCampo("vendnts", EscaparSQL(LEFT(THIS.this_cVendnts, 10)))
        THIS.AdicionarCampo("difpesags", FormatarNumeroSQL(THIS.this_nDifpesags, 2))
        THIS.AdicionarCampo("grpsedexs", EscaparSQL(LEFT(THIS.this_cGrpsedexs, 3)))
        THIS.AdicionarCampo("ajhorzs", FormatarNumeroSQL(THIS.this_nAjhorzs, 0))
        THIS.AdicionarCampo("ajverts", FormatarNumeroSQL(THIS.this_nAjverts, 0))
        THIS.AdicionarCampo("altpesas", FormatarNumeroSQL(THIS.this_nAltpesas, 0))
        THIS.AdicionarCampo("autcomps", FormatarNumeroSQL(THIS.this_nAutcomps, 0))
        THIS.AdicionarCampo("baixas", FormatarNumeroSQL(THIS.this_nBaixas, 0))
        THIS.AdicionarCampo("bloqcheqs", IIF(ConverterParaLogico(THIS.this_lBloqcheqs), "1", "0"))
        THIS.AdicionarCampo("canccreds", FormatarNumeroSQL(THIS.this_nCanccreds, 2))
        THIS.AdicionarCampo("codprods", FormatarNumeroSQL(THIS.this_nCodprods, 0))
        THIS.AdicionarCampo("coletors", FormatarNumeroSQL(THIS.this_nColetors, 0))
        THIS.AdicionarCampo("comcargos", FormatarNumeroSQL(THIS.this_nComcargos, 0))
        THIS.AdicionarCampo("comcontas", EscaparSQL(LEFT(THIS.this_cComcontas, 10)))
        THIS.AdicionarCampo("comgrupos", EscaparSQL(LEFT(THIS.this_cComgrupos, 10)))
        THIS.AdicionarCampo("comlancas", FormatarNumeroSQL(THIS.this_nComlancas, 0))
        THIS.AdicionarCampo("commetods", FormatarNumeroSQL(THIS.this_nCommetods, 0))
        THIS.AdicionarCampo("commoedas", EscaparSQL(LEFT(THIS.this_cCommoedas, 3)))
        THIS.AdicionarCampo("conacertos", EscaparSQL(LEFT(THIS.this_cConacertos, 10)))
        THIS.AdicionarCampo("conconfs", EscaparSQL(LEFT(THIS.this_cConconfs, 10)))
        THIS.AdicionarCampo("conjconvs", FormatarNumeroSQL(THIS.this_nConjconvs, 0))
        THIS.AdicionarCampo("conreservs", EscaparSQL(LEFT(THIS.this_cConreservs, 10)))
        THIS.AdicionarCampo("contaests", EscaparSQL(LEFT(THIS.this_cContaests, 10)))
        THIS.AdicionarCampo("contajuros", EscaparSQL(LEFT(THIS.this_cContajuros, 10)))
        THIS.AdicionarCampo("contapags", EscaparSQL(LEFT(THIS.this_cContapags, 10)))
        THIS.AdicionarCampo("contarecs", EscaparSQL(LEFT(THIS.this_cContarecs, 10)))
        THIS.AdicionarCampo("contas", EscaparSQL(LEFT(THIS.this_cContas, 10)))
        THIS.AdicionarCampo("cunippads", EscaparSQL(LEFT(THIS.this_cCunippads, 3)))
        THIS.AdicionarCampo("cunis", EscaparSQL(LEFT(THIS.this_cCunis, 3)))
        THIS.AdicionarCampo("datalts", FormatarDataSQL(THIS.this_dDatalts))
        THIS.AdicionarCampo("diaprors", FormatarNumeroSQL(THIS.this_nDiaprors, 0))
        THIS.AdicionarCampo("digprods", EscaparSQL(LEFT(THIS.this_cDigprods, 1)))
        THIS.AdicionarCampo("dopes", EscaparSQL(LEFT(THIS.this_cDopes, 20)))
        THIS.AdicionarCampo("dopppads", EscaparSQL(LEFT(THIS.this_cDopppads, 20)))
        THIS.AdicionarCampo("drivets", EscaparSQL(LEFT(THIS.this_cDrivets, 30)))
        THIS.AdicionarCampo("gesind", FormatarNumeroSQL(THIS.this_nGesind, 0))
        THIS.AdicionarCampo("grpadclis", EscaparSQL(LEFT(THIS.this_cGrpadclis, 10)))
        THIS.AdicionarCampo("grpadfors", EscaparSQL(LEFT(THIS.this_cGrpadfors, 10)))
        THIS.AdicionarCampo("grpadmsts", EscaparSQL(LEFT(THIS.this_cGrpadmsts, 10)))
        THIS.AdicionarCampo("grpadvens", EscaparSQL(LEFT(THIS.this_cGrpadvens, 10)))
        THIS.AdicionarCampo("gruacertos", EscaparSQL(LEFT(THIS.this_cGruacertos, 10)))
        THIS.AdicionarCampo("gruconfs", EscaparSQL(LEFT(THIS.this_cGruconfs, 10)))
        THIS.AdicionarCampo("grupoests", EscaparSQL(LEFT(THIS.this_cGrupoests, 10)))
        THIS.AdicionarCampo("grupojuros", EscaparSQL(LEFT(THIS.this_cGrupojuros, 10)))
        THIS.AdicionarCampo("grupopags", EscaparSQL(LEFT(THIS.this_cGrupopags, 10)))
        THIS.AdicionarCampo("gruporecs", EscaparSQL(LEFT(THIS.this_cGruporecs, 10)))
        THIS.AdicionarCampo("grupos", EscaparSQL(LEFT(THIS.this_cGrupos, 10)))
        THIS.AdicionarCampo("grureservs", EscaparSQL(LEFT(THIS.this_cGrureservs, 10)))
        THIS.AdicionarCampo("habcors", FormatarNumeroSQL(THIS.this_nHabcors, 0))
        THIS.AdicionarCampo("habembs", FormatarNumeroSQL(THIS.this_nHabembs, 0))
        THIS.AdicionarCampo("habtams", FormatarNumeroSQL(THIS.this_nHabtams, 0))
        THIS.AdicionarCampo("habtifs", FormatarNumeroSQL(THIS.this_nHabtifs, 0))
        THIS.AdicionarCampo("habtras", FormatarNumeroSQL(THIS.this_nHabtras, 0))
        THIS.AdicionarCampo("impetis", FormatarNumeroSQL(THIS.this_nImpetis, 0))
        THIS.AdicionarCampo("matpetqs", FormatarNumeroSQL(THIS.this_nMatpetqs, 0))
        THIS.AdicionarCampo("tplechqs", EscaparSQL(LEFT(THIS.this_cTplechqs, 1)))
        THIS.AdicionarCampo("moedacheqs", EscaparSQL(LEFT(THIS.this_cMoedacheqs, 3)))
        THIS.AdicionarCampo("moedaps", EscaparSQL(LEFT(THIS.this_cMoedaps, 3)))
        THIS.AdicionarCampo("moedetqs", EscaparSQL(LEFT(THIS.this_cMoedetqs, 3)))
        THIS.AdicionarCampo("moepadvens", EscaparSQL(LEFT(THIS.this_cMoepadvens, 3)))
        THIS.AdicionarCampo("mudahists", FormatarNumeroSQL(THIS.this_nMudahists, 0))
        THIS.AdicionarCampo("opconfors", EscaparSQL(LEFT(THIS.this_cOpconfors, 20)))
        THIS.AdicionarCampo("opconrclis", EscaparSQL(LEFT(THIS.this_cOpconrclis, 20)))
        THIS.AdicionarCampo("opconrfors", EscaparSQL(LEFT(THIS.this_cOpconrfors, 20)))
        THIS.AdicionarCampo("opconsers", EscaparSQL(LEFT(THIS.this_cOpconsers, 20)))
        THIS.AdicionarCampo("opconsljs", EscaparSQL(LEFT(THIS.this_cOpconsljs, 20)))
        THIS.AdicionarCampo("opdevols", EscaparSQL(LEFT(THIS.this_cOpdevols, 20)))
        THIS.AdicionarCampo("opvendas", EscaparSQL(LEFT(THIS.this_cOpvendas, 20)))
        THIS.AdicionarCampo("pesoetqs", FormatarNumeroSQL(THIS.this_nPesoetqs, 0))
        THIS.AdicionarCampo("prevprods", FormatarNumeroSQL(THIS.this_nPrevprods, 0))
        THIS.AdicionarCampo("prodfis", FormatarNumeroSQL(THIS.this_nProdfis, 0))
        THIS.AdicionarCampo("prvendas", EscaparSQL(LEFT(THIS.this_cPrvendas, 1)))
        THIS.AdicionarCampo("reffetqs", FormatarNumeroSQL(THIS.this_nReffetqs, 0))
        THIS.AdicionarCampo("rescartao", FormatarNumeroSQL(THIS.this_nRescartao, 0))
        THIS.AdicionarCampo("rescheque", FormatarNumeroSQL(THIS.this_nRescheque, 0))
        THIS.AdicionarCampo("resconta", FormatarNumeroSQL(THIS.this_nResconta, 0))
        THIS.AdicionarCampo("resforma", FormatarNumeroSQL(THIS.this_nResforma, 0))
        THIS.AdicionarCampo("reslanca", FormatarNumeroSQL(THIS.this_nReslanca, 0))
        THIS.AdicionarCampo("reslanfor", FormatarNumeroSQL(THIS.this_nReslanfor, 0))
        THIS.AdicionarCampo("resvende", FormatarNumeroSQL(THIS.this_nResvende, 0))
        THIS.AdicionarCampo("tipoestos", FormatarNumeroSQL(THIS.this_nTipoestos, 0))
        THIS.AdicionarCampo("tipoetqs", FormatarNumeroSQL(THIS.this_nTipoetqs, 0))
        THIS.AdicionarCampo("tpcbars", FormatarNumeroSQL(THIS.this_nTpcbars, 0))
        THIS.AdicionarCampo("tppesas", FormatarNumeroSQL(THIS.this_nTppesas, 0))
        THIS.AdicionarCampo("transfres", EscaparSQL(LEFT(THIS.this_cTransfres, 20)))
        THIS.AdicionarCampo("unidetqs", FormatarNumeroSQL(THIS.this_nUnidetqs, 0))
        THIS.AdicionarCampo("usuars", EscaparSQL(LEFT(THIS.this_cUsuars, 10)))
        THIS.AdicionarCampo("valdevs", FormatarNumeroSQL(THIS.this_nValdevs, 0))
        THIS.AdicionarCampo("acertbals", FormatarNumeroSQL(THIS.this_nAcertbals, 0))
        THIS.AdicionarCampo("balbits", FormatarNumeroSQL(THIS.this_nBalbits, 0))
        THIS.AdicionarCampo("balparids", FormatarNumeroSQL(THIS.this_nBalparids, 0))
        THIS.AdicionarCampo("balportas", FormatarNumeroSQL(THIS.this_nBalportas, 0))
        THIS.AdicionarCampo("baltppars", EscaparSQL(LEFT(THIS.this_cBaltppars, 1)))
        THIS.AdicionarCampo("balvelocs", FormatarNumeroSQL(THIS.this_nBalvelocs, 0))
        THIS.AdicionarCampo("dopebals", EscaparSQL(LEFT(THIS.this_cDopebals, 20)))
        THIS.AdicionarCampo("transfencs", EscaparSQL(LEFT(THIS.this_cTransfencs, 20)))
        THIS.AdicionarCampo("mascnums", FormatarNumeroSQL(THIS.this_nMascnums, 0))
        THIS.AdicionarCampo("dirlivrosv", EscaparSQL(LEFT(THIS.this_cDirlivrosv, 80)))
        THIS.AdicionarCampo("viacarta", FormatarNumeroSQL(THIS.this_nViacarta, 0))
        THIS.AdicionarCampo("desmontas", EscaparSQL(LEFT(THIS.this_cDesmontas, 20)))
        THIS.AdicionarCampo("dircontabv", EscaparSQL(LEFT(THIS.this_cDircontabv, 80)))
        THIS.AdicionarCampo("moecentral", EscaparSQL(LEFT(THIS.this_cMoecentral, 3)))
        THIS.AdicionarCampo("moecents", EscaparSQL(LEFT(THIS.this_cMoecents, 3)))
        THIS.AdicionarCampo("ouros", EscaparSQL(LEFT(THIS.this_cOuros, 14)))
        THIS.AdicionarCampo("agcod", IIF(ConverterParaLogico(THIS.this_lAgcod), "1", "0"))
        THIS.AdicionarCampo("agcor", IIF(ConverterParaLogico(THIS.this_lAgcor), "1", "0"))
        THIS.AdicionarCampo("agemb", IIF(ConverterParaLogico(THIS.this_lAgemb), "1", "0"))
        THIS.AdicionarCampo("agtam", IIF(ConverterParaLogico(THIS.this_lAgtam), "1", "0"))
        THIS.AdicionarCampo("contapart", EscaparSQL(LEFT(THIS.this_cContapart, 10)))
        THIS.AdicionarCampo("doppservs", EscaparSQL(LEFT(THIS.this_cDoppservs, 20)))
        THIS.AdicionarCampo("grupopart", EscaparSQL(LEFT(THIS.this_cGrupopart, 20)))
        THIS.AdicionarCampo("hists", EscaparSQL(LEFT(THIS.this_cHists, 30)))
        THIS.AdicionarCampo("tphists", FormatarNumeroSQL(THIS.this_nTphists, 0))
        THIS.AdicionarCampo("maxitems", FormatarNumeroSQL(THIS.this_nMaxitems, 0))
        THIS.AdicionarCampo("cfis_int", EscaparSQL(LEFT(THIS.this_cCfis_int, 10)))
        THIS.AdicionarCampo("concarts", EscaparSQL(LEFT(THIS.this_cConcarts, 10)))
        THIS.AdicionarCampo("dope_int", EscaparSQL(LEFT(THIS.this_cDope_int, 20)))
        THIS.AdicionarCampo("grucarts", EscaparSQL(LEFT(THIS.this_cGrucarts, 10)))
        THIS.AdicionarCampo("jurocarts", FormatarNumeroSQL(THIS.this_nJurocarts, 0))
        THIS.AdicionarCampo("ncasas", FormatarNumeroSQL(THIS.this_nNcasas, 0))
        THIS.AdicionarCampo("oppends", FormatarNumeroSQL(THIS.this_nOppends, 0))
        THIS.AdicionarCampo("serie_int", EscaparSQL(LEFT(THIS.this_cSerie_int, 3)))
        THIS.AdicionarCampo("envelopes", FormatarNumeroSQL(THIS.this_nEnvelopes, 0))
        THIS.AdicionarCampo("libobss", FormatarNumeroSQL(THIS.this_nLibobss, 0))
        THIS.AdicionarCampo("saldconcs", FormatarNumeroSQL(THIS.this_nSaldconcs, 0))
        THIS.AdicionarCampo("sistef", FormatarNumeroSQL(THIS.this_nSistef, 0))
        THIS.AdicionarCampo("agrupemph", FormatarNumeroSQL(THIS.this_nAgrupemph, 0))
        THIS.AdicionarCampo("arqcnabs", EscaparSQL(LEFT(THIS.this_cArqcnabs, 3)))
        THIS.AdicionarCampo("chqlcreds", IIF(ConverterParaLogico(THIS.this_lChqlcreds), "1", "0"))
        THIS.AdicionarCampo("comiscvars", FormatarNumeroSQL(THIS.this_nComiscvars, 0))
        THIS.AdicionarCampo("comisdvars", FormatarNumeroSQL(THIS.this_nComisdvars, 0))
        THIS.AdicionarCampo("concheques", EscaparSQL(LEFT(THIS.this_cConcheques, 10)))
        THIS.AdicionarCampo("ctomos", EscaparSQL(LEFT(THIS.this_cCtomos, 10)))
        THIS.AdicionarCampo("ctpurifics", EscaparSQL(LEFT(THIS.this_cCtpurifics, 10)))
        THIS.AdicionarCampo("cversaos", EscaparSQL(LEFT(THIS.this_cCversaos, 10)))
        THIS.AdicionarCampo("dircnabs", EscaparSQL(LEFT(THIS.this_cDircnabs, 80)))
        THIS.AdicionarCampo("divops", EscaparSQL(LEFT(THIS.this_cDivops, 20)))
        THIS.AdicionarCampo("empmasters", EscaparSQL(LEFT(THIS.this_cEmpmasters, 3)))
        THIS.AdicionarCampo("grpadpes", EscaparSQL(LEFT(THIS.this_cGrpadpes, 10)))
        THIS.AdicionarCampo("grpmos", EscaparSQL(LEFT(THIS.this_cGrpmos, 10)))
        THIS.AdicionarCampo("grpurifics", EscaparSQL(LEFT(THIS.this_cGrpurifics, 10)))
        THIS.AdicionarCampo("grucheques", EscaparSQL(LEFT(THIS.this_cGrucheques, 10)))
        THIS.AdicionarCampo("liblcreds", IIF(ConverterParaLogico(THIS.this_lLiblcreds), "1", "0"))
        THIS.AdicionarCampo("moemos", EscaparSQL(LEFT(THIS.this_cMoemos, 3)))
        THIS.AdicionarCampo("mopurifics", EscaparSQL(LEFT(THIS.this_cMopurifics, 3)))
        THIS.AdicionarCampo("balctrats", IIF(ConverterParaLogico(THIS.this_lBalctrats), "1", "0"))
        THIS.AdicionarCampo("cdchepents", EscaparSQL(LEFT(THIS.this_cCdchepents, 200)))
        THIS.AdicionarCampo("cdchepsais", EscaparSQL(LEFT(THIS.this_cCdchepsais, 200)))
        THIS.AdicionarCampo("dirimports", EscaparSQL(LEFT(THIS.this_cDirimports, 254)))
        THIS.AdicionarCampo("dirremots", EscaparSQL(LEFT(THIS.this_cDirremots, 30)))
        THIS.AdicionarCampo("logtrans", FormatarNumeroSQL(THIS.this_nLogtrans, 0))
        THIS.AdicionarCampo("ncchequeps", FormatarNumeroSQL(THIS.this_nNcchequeps, 0))
        THIS.AdicionarCampo("ntmpapps", FormatarNumeroSQL(THIS.this_nNtmpapps, 0))
        THIS.AdicionarCampo("ntmpchks", FormatarNumeroSQL(THIS.this_nNtmpchks, 0))
        THIS.AdicionarCampo("resimps", FormatarNumeroSQL(THIS.this_nResimps, 0))
        THIS.AdicionarCampo("tpinstalas", EscaparSQL(LEFT(THIS.this_cTpinstalas, 1)))
        THIS.AdicionarCampo("tptrans", EscaparSQL(LEFT(THIS.this_cTptrans, 6)))
        THIS.AdicionarCampo("perlocals", IIF(ConverterParaLogico(THIS.this_lPerlocals), "1", "0"))
        THIS.AdicionarCampo("nviaprots", FormatarNumeroSQL(THIS.this_nNviaprots, 0))
        THIS.AdicionarCampo("moeccbs", EscaparSQL(LEFT(THIS.this_cMoeccbs, 3)))
        THIS.AdicionarCampo("grupoccbs", EscaparSQL(LEFT(THIS.this_cGrupoccbs, 10)))
        THIS.AdicionarCampo("resqtdes", FormatarNumeroSQL(THIS.this_nResqtdes, 0))
        THIS.AdicionarCampo("diasproces", FormatarNumeroSQL(THIS.this_nDiasproces, 0))
        THIS.AdicionarCampo("serasas", FormatarNumeroSQL(THIS.this_nSerasas, 0))
        THIS.AdicionarCampo("tpcongs", FormatarNumeroSQL(THIS.this_nTpcongs, 0))
        THIS.AdicionarCampo("arreds", FormatarNumeroSQL(THIS.this_nArreds, 2))
        THIS.AdicionarCampo("grpadats", EscaparSQL(LEFT(THIS.this_cGrpadats, 10)))
        THIS.AdicionarCampo("ndocks", FormatarNumeroSQL(THIS.this_nNdocks, 0))
        THIS.AdicionarCampo("pmetals", FormatarNumeroSQL(THIS.this_nPmetals, 3))
        THIS.AdicionarCampo("teors", FormatarNumeroSQL(THIS.this_nTeors, 2))
        THIS.AdicionarCampo("tcheps", FormatarNumeroSQL(THIS.this_nTcheps, 0))
        THIS.AdicionarCampo("tpetipads", FormatarNumeroSQL(THIS.this_nTpetipads, 0))
        THIS.AdicionarCampo("dopentaus", EscaparSQL(LEFT(THIS.this_cDopentaus, 20)))
        THIS.AdicionarCampo("dopentauts", EscaparSQL(LEFT(THIS.this_cDopentauts, 20)))
        THIS.AdicionarCampo("dopenvels", EscaparSQL(LEFT(THIS.this_cDopenvels, 20)))
        THIS.AdicionarCampo("moelimes", EscaparSQL(LEFT(THIS.this_cMoelimes, 3)))
        THIS.AdicionarCampo("tpopentaus", EscaparSQL(LEFT(THIS.this_cTpopentaus, 15)))
        THIS.AdicionarCampo("tpprecos", FormatarNumeroSQL(THIS.this_nTpprecos, 0))
        THIS.AdicionarCampo("cgruestps", EscaparSQL(LEFT(THIS.this_cCgruestps, 3)))
        THIS.AdicionarCampo("conestps", EscaparSQL(LEFT(THIS.this_cConestps, 10)))
        THIS.AdicionarCampo("dopcomps", EscaparSQL(LEFT(THIS.this_cDopcomps, 20)))
        THIS.AdicionarCampo("dopecitens", EscaparSQL(LEFT(THIS.this_cDopecitens, 20)))
        THIS.AdicionarCampo("dopemphs", EscaparSQL(LEFT(THIS.this_cDopemphs, 20)))
        THIS.AdicionarCampo("doppedcs", EscaparSQL(LEFT(THIS.this_cDoppedcs, 20)))
        THIS.AdicionarCampo("dopreqcs", EscaparSQL(LEFT(THIS.this_cDopreqcs, 20)))
        THIS.AdicionarCampo("doptrfcps", EscaparSQL(LEFT(THIS.this_cDoptrfcps, 20)))
        THIS.AdicionarCampo("grtrans", EscaparSQL(LEFT(THIS.this_cGrtrans, 10)))
        THIS.AdicionarCampo("gruestps", EscaparSQL(LEFT(THIS.this_cGruestps, 10)))
        THIS.AdicionarCampo("nmaximpeti", FormatarNumeroSQL(THIS.this_nNmaximpeti, 0))
        THIS.AdicionarCampo("nmaxtpetis", FormatarNumeroSQL(THIS.this_nNmaxtpetis, 0))
        THIS.AdicionarCampo("conmccrs", EscaparSQL(LEFT(THIS.this_cConmccrs, 10)))
        THIS.AdicionarCampo("grumccrs", EscaparSQL(LEFT(THIS.this_cGrumccrs, 10)))
        THIS.AdicionarCampo("markupcvs", FormatarNumeroSQL(THIS.this_nMarkupcvs, 6))
        THIS.AdicionarCampo("moemetals", EscaparSQL(LEFT(THIS.this_cMoemetals, 3)))
        THIS.AdicionarCampo("nnfftcls", FormatarNumeroSQL(THIS.this_nNnfftcls, 4))
        THIS.AdicionarCampo("nnfftlns", FormatarNumeroSQL(THIS.this_nNnfftlns, 4))
        THIS.AdicionarCampo("ocoetiqs", FormatarNumeroSQL(THIS.this_nOcoetiqs, 0))
        THIS.AdicionarCampo("azulfs", FormatarNumeroSQL(THIS.this_nAzulfs, 4))
        THIS.AdicionarCampo("azulis", FormatarNumeroSQL(THIS.this_nAzulis, 4))
        THIS.AdicionarCampo("chkmins", IIF(ConverterParaLogico(THIS.this_lChkmins), "1", "0"))
        THIS.AdicionarCampo("diafs", FormatarNumeroSQL(THIS.this_nDiafs, 0))
        THIS.AdicionarCampo("diais", FormatarNumeroSQL(THIS.this_nDiais, 0))
        THIS.AdicionarCampo("especie_i2", EscaparSQL(LEFT(THIS.this_cEspecie_i2, 5)))
        THIS.AdicionarCampo("especie_in", EscaparSQL(LEFT(THIS.this_cEspecie_in, 5)))
        THIS.AdicionarCampo("verdefs", FormatarNumeroSQL(THIS.this_nVerdefs, 4))
        THIS.AdicionarCampo("verdeis", FormatarNumeroSQL(THIS.this_nVerdeis, 4))
        THIS.AdicionarCampo("vermefs", FormatarNumeroSQL(THIS.this_nVermefs, 4))
        THIS.AdicionarCampo("vermeis", FormatarNumeroSQL(THIS.this_nVermeis, 4))
        THIS.AdicionarCampo("grretcols", EscaparSQL(LEFT(THIS.this_cGrretcols, 10)))
        THIS.AdicionarCampo("grretmosts", EscaparSQL(LEFT(THIS.this_cGrretmosts, 10)))
        THIS.AdicionarCampo("chkdtbars", IIF(ConverterParaLogico(THIS.this_lChkdtbars), "1", "0"))
        THIS.AdicionarCampo("ctpadccs", EscaparSQL(LEFT(THIS.this_cCtpadccs, 10)))
        THIS.AdicionarCampo("dirfolha", EscaparSQL(LEFT(THIS.this_cDirfolha, 80)))
        THIS.AdicionarCampo("grrateios", EscaparSQL(LEFT(THIS.this_cGrrateios, 10)))
        THIS.AdicionarCampo("altqtdes", FormatarNumeroSQL(THIS.this_nAltqtdes, 0))
        THIS.AdicionarCampo("congvaces", IIF(ConverterParaLogico(THIS.this_lCongvaces), "1", "0"))
        THIS.AdicionarCampo("dirponto", EscaparSQL(LEFT(THIS.this_cDirponto, 80)))
        THIS.AdicionarCampo("nminpont", FormatarNumeroSQL(THIS.this_nNminpont, 0))
        THIS.AdicionarCampo("numips", EscaparSQL(LEFT(THIS.this_cNumips, 15)))
        THIS.AdicionarCampo("tpourexps", EscaparSQL(LEFT(THIS.this_cTpourexps, 15)))
        THIS.AdicionarCampo("blqmemps", IIF(ConverterParaLogico(THIS.this_lBlqmemps), "1", "0"))
        THIS.AdicionarCampo("dircard", EscaparSQL(LEFT(THIS.this_cDircard, 80)))
        THIS.AdicionarCampo("dirsitef", EscaparSQL(LEFT(THIS.this_cDirsitef, 80)))
        THIS.AdicionarCampo("dirvisa", EscaparSQL(LEFT(THIS.this_cDirvisa, 80)))
        THIS.AdicionarCampo("dopservs", EscaparSQL(LEFT(THIS.this_cDopservs, 20)))
        THIS.AdicionarCampo("especie_i3", EscaparSQL(LEFT(THIS.this_cEspecie_i3, 5)))
        THIS.AdicionarCampo("impcheqs", FormatarNumeroSQL(THIS.this_nImpcheqs, 0))
        THIS.AdicionarCampo("ndeslv", FormatarNumeroSQL(THIS.this_nNdeslv, 2))
        THIS.AdicionarCampo("oprepos", FormatarNumeroSQL(THIS.this_nOprepos, 0))
        THIS.AdicionarCampo("topes", FormatarNumeroSQL(THIS.this_nTopes, 0))
        THIS.AdicionarCampo("diramex", EscaparSQL(LEFT(THIS.this_cDiramex, 80)))
        THIS.AdicionarCampo("ctdrcons", EscaparSQL(LEFT(THIS.this_cCtdrcons, 20)))
        THIS.AdicionarCampo("diflancs", FormatarNumeroSQL(THIS.this_nDiflancs, 2))
        THIS.AdicionarCampo("situas", EscaparSQL(LEFT(THIS.this_cSituas, 3)))
        THIS.AdicionarCampo("calccusts", FormatarNumeroSQL(THIS.this_nCalccusts, 0))
        THIS.AdicionarCampo("codopers", FormatarNumeroSQL(THIS.this_nCodopers, 0))
        THIS.AdicionarCampo("dopbxests", EscaparSQL(LEFT(THIS.this_cDopbxests, 20)))
        THIS.AdicionarCampo("doppecf2s", EscaparSQL(LEFT(THIS.this_cDoppecf2s, 20)))
        THIS.AdicionarCampo("doppecfs", EscaparSQL(LEFT(THIS.this_cDoppecfs, 20)))
        THIS.AdicionarCampo("grpadresps", EscaparSQL(LEFT(THIS.this_cGrpadresps, 10)))
        THIS.AdicionarCampo("pdvcchqs", FormatarNumeroSQL(THIS.this_nPdvcchqs, 0))
        THIS.AdicionarCampo("repos", FormatarNumeroSQL(THIS.this_nRepos, 0))
        THIS.AdicionarCampo("sinals", FormatarNumeroSQL(THIS.this_nSinals, 0))
        THIS.AdicionarCampo("globautos", FormatarNumeroSQL(THIS.this_nGlobautos, 0))
        THIS.AdicionarCampo("grdrcons", EscaparSQL(LEFT(THIS.this_cGrdrcons, 20)))
        THIS.AdicionarCampo("limvalits", FormatarNumeroSQL(THIS.this_nLimvalits, 2))
        THIS.AdicionarCampo("cnumlics", EscaparSQL(LEFT(THIS.this_cCnumlics, 16)))
        THIS.AdicionarCampo("prazoents", FormatarNumeroSQL(THIS.this_nPrazoents, 0))
        THIS.AdicionarCampo("emltptable", FormatarNumeroSQL(THIS.this_nEmltptable, 0))
        RETURN .T.
    ENDPROC

    PROTECTED PROCEDURE ReunirCamposPac()
        THIS.LimparListasSQL()
        THIS.AdicionarCampo("ajdens", FormatarNumeroSQL(THIS.this_nPcAjdens, 0))
        THIS.AdicionarCampo("calccustos", FormatarNumeroSQL(THIS.this_nPcCalccustos, 0))
        THIS.AdicionarCampo("calccusts", FormatarNumeroSQL(THIS.this_nPcCalccusts, 0))
        THIS.AdicionarCampo("casas", FormatarNumeroSQL(THIS.this_nPcCasas, 0))
        THIS.AdicionarCampo("clocpscrs", EscaparSQL(LEFT(THIS.this_cPcClocpscrs, 1)))
        THIS.AdicionarCampo("contars", EscaparSQL(LEFT(THIS.this_cPcContars, 10)))
        THIS.AdicionarCampo("ddcongps", FormatarNumeroSQL(THIS.this_nPcDdcongps, 0))
        THIS.AdicionarCampo("envparcs", FormatarNumeroSQL(THIS.this_nPcEnvparcs, 0))
        THIS.AdicionarCampo("etqseps", FormatarNumeroSQL(THIS.this_nPcEtqseps, 0))
        THIS.AdicionarCampo("ftabelas", EscaparSQL(LEFT(THIS.this_cPcFtabelas, 10)))
        THIS.AdicionarCampo("pseriados", FormatarNumeroSQL(THIS.this_nPcPseriados, 0))
        THIS.AdicionarCampo("sacgdus", FormatarNumeroSQL(THIS.this_nPcSacgdus, 0))
        THIS.AdicionarCampo("sgrus", EscaparSQL(LEFT(THIS.this_cPcSgrus, 6)))
        THIS.AdicionarCampo("ajvelos", FormatarNumeroSQL(THIS.this_nPcAjvelos, 0))
        THIS.AdicionarCampo("ampmsts", FormatarNumeroSQL(THIS.this_nPcAmpmsts, 0))
        THIS.AdicionarCampo("bonifics", FormatarNumeroSQL(THIS.this_nPcBonifics, 2))
        THIS.AdicionarCampo("brilhantes", EscaparSQL(LEFT(THIS.this_cPcBrilhantes, 14)))
        THIS.AdicionarCampo("direxports", EscaparSQL(LEFT(THIS.this_cPcDirexports, 60)))
        THIS.AdicionarCampo("dtgerfs", FormatarDataSQL(THIS.this_dPcDtgerfs))
        THIS.AdicionarCampo("dtgeris", FormatarDataSQL(THIS.this_dPcDtgeris))
        THIS.AdicionarCampo("fatmasters", FormatarNumeroSQL(THIS.this_nPcFatmasters, 2))
        THIS.AdicionarCampo("inibescs", FormatarNumeroSQL(THIS.this_nPcInibescs, 0))
        THIS.AdicionarCampo("moemasters", EscaparSQL(LEFT(THIS.this_cPcMoemasters, 3)))
        THIS.AdicionarCampo("percomis", FormatarNumeroSQL(THIS.this_nPcPercomis, 2))
        THIS.AdicionarCampo("qtdgers", FormatarNumeroSQL(THIS.this_nPcQtdgers, 0))
        THIS.AdicionarCampo("tpopdevs", FormatarNumeroSQL(THIS.this_nPcTpopdevs, 0))
        THIS.AdicionarCampo("tpopfats", FormatarNumeroSQL(THIS.this_nPcTpopfats, 0))
        THIS.AdicionarCampo("acroppds", IIF(ConverterParaLogico(THIS.this_lPcAcroppds), "1", "0"))
        THIS.AdicionarCampo("barindivs", FormatarNumeroSQL(THIS.this_nPcBarindivs, 0))
        THIS.AdicionarCampo("mespends", FormatarNumeroSQL(THIS.this_nPcMespends, 0))
        THIS.AdicionarCampo("mesvencs", FormatarNumeroSQL(THIS.this_nPcMesvencs, 0))
        THIS.AdicionarCampo("sigkeys", EscaparSQL(LEFT(THIS.this_cPcSigkeys, 3)))
        THIS.AdicionarCampo("obsaudts", FormatarNumeroSQL(THIS.this_nPcObsaudts, 0))
        THIS.AdicionarCampo("estmins", FormatarNumeroSQL(THIS.this_nPcEstmins, 0))
        THIS.AdicionarCampo("libtremps", FormatarNumeroSQL(THIS.this_nPcLibtremps, 0))
        THIS.AdicionarCampo("oppdcompra", EscaparSQL(LEFT(THIS.this_cPcOppdcompra, 20)))
        THIS.AdicionarCampo("opzers", FormatarNumeroSQL(THIS.this_nPcOpzers, 0))
        THIS.AdicionarCampo("clockecfs", FormatarNumeroSQL(THIS.this_nPcClockecfs, 0))
        THIS.AdicionarCampo("obsemail", FormatarNumeroSQL(THIS.this_nPcObsemail, 0))
        THIS.AdicionarCampo("ntmpcis", FormatarNumeroSQL(THIS.this_nPcNtmpcis, 0))
        THIS.AdicionarCampo("mmvencs", FormatarNumeroSQL(THIS.this_nPcMmvencs, 0))
        THIS.AdicionarCampo("nufexs", FormatarNumeroSQL(THIS.this_nPcNufexs, 0))
        THIS.AdicionarCampo("cgrucfxs", EscaparSQL(LEFT(THIS.this_cPcCgrucfxs, 3)))
        THIS.AdicionarCampo("qtprdts", FormatarNumeroSQL(THIS.this_nPcQtprdts, 0))
        THIS.AdicionarCampo("exiblogos", FormatarNumeroSQL(THIS.this_nPcExiblogos, 0))
        THIS.AdicionarCampo("diasents", EscaparSQL(LEFT(THIS.this_cPcDiasents, 10)))
        THIS.AdicionarCampo("resvdets", FormatarNumeroSQL(THIS.this_nPcResvdets, 0))
        THIS.AdicionarCampo("cdirhcards", EscaparSQL(LEFT(THIS.this_cPcCdirhcards, 128)))
        THIS.AdicionarCampo("nchksubgrs", FormatarNumeroSQL(THIS.this_nPcNchksubgrs, 0))
        THIS.AdicionarCampo("maximagens", FormatarNumeroSQL(THIS.this_nPcMaximagens, 0))
        THIS.AdicionarCampo("cversis", EscaparSQL(LEFT(THIS.this_cPcCversis, 14)))
        THIS.AdicionarCampo("nblosenhas", FormatarNumeroSQL(THIS.this_nPcNblosenhas, 0))
        THIS.AdicionarCampo("nchkfols", FormatarNumeroSQL(THIS.this_nPcNchkfols, 0))
        THIS.AdicionarCampo("ndiasenhas", FormatarNumeroSQL(THIS.this_nPcNdiasenhas, 0))
        THIS.AdicionarCampo("ntensenhas", FormatarNumeroSQL(THIS.this_nPcNtensenhas, 0))
        THIS.AdicionarCampo("ntpdecs", FormatarNumeroSQL(THIS.this_nPcNtpdecs, 0))
        THIS.AdicionarCampo("versitefs", EscaparSQL(LEFT(THIS.this_cPcVersitefs, 10)))
        THIS.AdicionarCampo("dirrecams", EscaparSQL(LEFT(THIS.this_cPcDirrecams, 200)))
        THIS.AdicionarCampo("dirrecsp", EscaparSQL(LEFT(THIS.this_cPcDirrecsp, 200)))
        THIS.AdicionarCampo("calcbipis", FormatarNumeroSQL(THIS.this_nPcCalcbipis, 0))
        THIS.AdicionarCampo("chkmarkups", FormatarNumeroSQL(THIS.this_nPcChkmarkups, 0))
        THIS.AdicionarCampo("ddprods", FormatarNumeroSQL(THIS.this_nPcDdprods, 0))
        THIS.AdicionarCampo("nestmins", FormatarNumeroSQL(THIS.this_nPcNestmins, 0))
        THIS.AdicionarCampo("rinvcus", FormatarNumeroSQL(THIS.this_nPcRinvcus, 0))
        THIS.AdicionarCampo("rinvemp", EscaparSQL(LEFT(THIS.this_cPcRinvemp, 3)))
        THIS.AdicionarCampo("rinvicm", FormatarNumeroSQL(THIS.this_nPcRinvicm, 0))
        THIS.AdicionarCampo("rinvmed", FormatarNumeroSQL(THIS.this_nPcRinvmed, 0))
        THIS.AdicionarCampo("rinvneg", FormatarNumeroSQL(THIS.this_nPcRinvneg, 0))
        THIS.AdicionarCampo("rinvp3p", FormatarNumeroSQL(THIS.this_nPcRinvp3p, 0))
        THIS.AdicionarCampo("rinvpep", FormatarNumeroSQL(THIS.this_nPcRinvpep, 0))
        THIS.AdicionarCampo("rinvpos", FormatarNumeroSQL(THIS.this_nPcRinvpos, 0))
        THIS.AdicionarCampo("rinvpp3", FormatarNumeroSQL(THIS.this_nPcRinvpp3, 0))
        THIS.AdicionarCampo("rinvpro", FormatarNumeroSQL(THIS.this_nPcRinvpro, 0))
        THIS.AdicionarCampo("rinvpsi", FormatarNumeroSQL(THIS.this_nPcRinvpsi, 0))
        THIS.AdicionarCampo("rinvuep", FormatarNumeroSQL(THIS.this_nPcRinvuep, 0))
        THIS.AdicionarCampo("rinvven", FormatarNumeroSQL(THIS.this_nPcRinvven, 0))
        THIS.AdicionarCampo("senhdemps", IIF(ConverterParaLogico(THIS.this_lPcSenhdemps), "1", "0"))
        THIS.AdicionarCampo("blqtits", FormatarNumeroSQL(THIS.this_nPcBlqtits, 0))
        THIS.AdicionarCampo("canaudits", FormatarNumeroSQL(THIS.this_nPcCanaudits, 0))
        THIS.AdicionarCampo("dirintbis", EscaparSQL(LEFT(THIS.this_cPcDirintbis, 200)))
        THIS.AdicionarCampo("dopests", EscaparSQL(LEFT(THIS.this_cPcDopests, 20)))
        THIS.AdicionarCampo("dopzers", EscaparSQL(LEFT(THIS.this_cPcDopzers, 20)))
        THIS.AdicionarCampo("gerpcps", FormatarNumeroSQL(THIS.this_nPcGerpcps, 0))
        THIS.AdicionarCampo("nmeses", FormatarNumeroSQL(THIS.this_nPcNmeses, 0))
        THIS.AdicionarCampo("tpfatps", EscaparSQL(LEFT(THIS.this_cPcTpfatps, 3)))
        THIS.AdicionarCampo("acebals", FormatarNumeroSQL(THIS.this_nPcAcebals, 0))
        THIS.AdicionarCampo("gdmimvs", FormatarNumeroSQL(THIS.this_nPcGdmimvs, 0))
        THIS.AdicionarCampo("tpcbars", FormatarNumeroSQL(THIS.this_nPcTpcbars, 0))
        THIS.AdicionarCampo("direxpsdfs", EscaparSQL(LEFT(THIS.this_cPcDirexpsdfs, 200)))
        THIS.AdicionarCampo("lensenha", FormatarNumeroSQL(THIS.this_nPcLensenha, 0))
        THIS.AdicionarCampo("njpgpdfs", FormatarNumeroSQL(THIS.this_nPcNjpgpdfs, 0))
        THIS.AdicionarCampo("nufobrigs", FormatarNumeroSQL(THIS.this_nPcNufobrigs, 0))
        THIS.AdicionarCampo("tpcalces", FormatarNumeroSQL(THIS.this_nPcTpcalces, 0))
        THIS.AdicionarCampo("logetiqs", FormatarNumeroSQL(THIS.this_nPcLogetiqs, 0))
        THIS.AdicionarCampo("mrcfs", FormatarNumeroSQL(THIS.this_nPcMrcfs, 0))
        THIS.AdicionarCampo("qtdias", FormatarNumeroSQL(THIS.this_nPcQtdias, 0))
        THIS.AdicionarCampo("cfghisics", FormatarNumeroSQL(THIS.this_nPcCfghisics, 0))
        THIS.AdicionarCampo("bxods", FormatarNumeroSQL(THIS.this_nPcBxods, 0))
        THIS.AdicionarCampo("cdirctp1s", EscaparSQL(LEFT(THIS.this_cPcCdirctp1s, 64)))
        THIS.AdicionarCampo("cdirctp2s", EscaparSQL(LEFT(THIS.this_cPcCdirctp2s, 64)))
        THIS.AdicionarCampo("cdirexpi", EscaparSQL(LEFT(THIS.this_cPcCdirexpi, 100)))
        THIS.AdicionarCampo("cifcnpjs", EscaparSQL(LEFT(THIS.this_cPcCifcnpjs, 14)))
        THIS.AdicionarCampo("cifies", EscaparSQL(LEFT(THIS.this_cPcCifies, 14)))
        THIS.AdicionarCampo("cifims", EscaparSQL(LEFT(THIS.this_cPcCifims, 14)))
        THIS.AdicionarCampo("ciflinha1s", EscaparSQL(LEFT(THIS.this_cPcCiflinha1s, 42)))
        THIS.AdicionarCampo("ciflinha2s", EscaparSQL(LEFT(THIS.this_cPcCiflinha2s, 42)))
        THIS.AdicionarCampo("cifnmapls", EscaparSQL(LEFT(THIS.this_cPcCifnmapls, 40)))
        THIS.AdicionarCampo("cifnmsofts", EscaparSQL(LEFT(THIS.this_cPcCifnmsofts, 40)))
        THIS.AdicionarCampo("cifnumapls", EscaparSQL(LEFT(THIS.this_cPcCifnumapls, 2)))
        THIS.AdicionarCampo("cifvrsofts", EscaparSQL(LEFT(THIS.this_cPcCifvrsofts, 10)))
        THIS.AdicionarCampo("cproeqs", FormatarNumeroSQL(THIS.this_nPcCproeqs, 0))
        THIS.AdicionarCampo("cprxcpts", EscaparSQL(LEFT(THIS.this_cPcCprxcpts, 30)))
        THIS.AdicionarCampo("csencpts", EscaparSQL(LEFT(THIS.this_cPcCsencpts, 15)))
        THIS.AdicionarCampo("csenprxs", EscaparSQL(LEFT(THIS.this_cPcCsenprxs, 20)))
        THIS.AdicionarCampo("cusucpts", EscaparSQL(LEFT(THIS.this_cPcCusucpts, 15)))
        THIS.AdicionarCampo("cusuprxs", EscaparSQL(LEFT(THIS.this_cPcCusuprxs, 20)))
        THIS.AdicionarCampo("cverblibs", EscaparSQL(LEFT(THIS.this_cPcCverblibs, 8)))
        THIS.AdicionarCampo("cvercoteps", EscaparSQL(LEFT(THIS.this_cPcCvercoteps, 15)))
        THIS.AdicionarCampo("dircat44", EscaparSQL(LEFT(THIS.this_cPcDircat44, 100)))
        THIS.AdicionarCampo("dirempcp", EscaparSQL(LEFT(THIS.this_cPcDirempcp, 3)))
        THIS.AdicionarCampo("dirempms", EscaparSQL(LEFT(THIS.this_cPcDirempms, 10)))
        THIS.AdicionarCampo("direxpms", EscaparSQL(LEFT(THIS.this_cPcDirexpms, 100)))
        THIS.AdicionarCampo("dirnfp", EscaparSQL(LEFT(THIS.this_cPcDirnfp, 100)))
        THIS.AdicionarCampo("dirresta", EscaparSQL(LEFT(THIS.this_cPcDirresta, 80)))
        THIS.AdicionarCampo("dirrps", EscaparSQL(LEFT(THIS.this_cPcDirrps, 80)))
        THIS.AdicionarCampo("dopetiqs", EscaparSQL(LEFT(THIS.this_cPcDopetiqs, 20)))
        THIS.AdicionarCampo("dspdirarqs", EscaparSQL(LEFT(THIS.this_cPcDspdirarqs, 100)))
        THIS.AdicionarCampo("dspdirftp", EscaparSQL(LEFT(THIS.this_cPcDspdirftp, 100)))
        THIS.AdicionarCampo("dspftp", EscaparSQL(LEFT(THIS.this_cPcDspftp, 100)))
        THIS.AdicionarCampo("dspsenftp", EscaparSQL(LEFT(THIS.this_cPcDspsenftp, 30)))
        THIS.AdicionarCampo("dspusuftp", EscaparSQL(LEFT(THIS.this_cPcDspusuftp, 30)))
        THIS.AdicionarCampo("etiqzeros", FormatarNumeroSQL(THIS.this_nPcEtiqzeros, 0))
        THIS.AdicionarCampo("iapgrcs", FormatarNumeroSQL(THIS.this_nPcIapgrcs, 0))
        THIS.AdicionarCampo("itiras", FormatarNumeroSQL(THIS.this_nPcItiras, 0))
        THIS.AdicionarCampo("lstprors", FormatarNumeroSQL(THIS.this_nPcLstprors, 0))
        THIS.AdicionarCampo("movopevs", FormatarNumeroSQL(THIS.this_nPcMovopevs, 0))
        THIS.AdicionarCampo("ncustmzers", FormatarNumeroSQL(THIS.this_nPcNcustmzers, 0))
        THIS.AdicionarCampo("ndfechas", FormatarNumeroSQL(THIS.this_nPcNdfechas, 0))
        THIS.AdicionarCampo("nifdecvals", FormatarNumeroSQL(THIS.this_nPcNifdecvals, 0))
        THIS.AdicionarCampo("nlargimgs", FormatarNumeroSQL(THIS.this_nPcNlargimgs, 0))
        THIS.AdicionarCampo("ordcongps", FormatarNumeroSQL(THIS.this_nPcOrdcongps, 0))
        THIS.AdicionarCampo("semeqs", FormatarNumeroSQL(THIS.this_nPcSemeqs, 0))
        THIS.AdicionarCampo("titopca", EscaparSQL(LEFT(THIS.this_cPcTitopca, 6)))
        THIS.AdicionarCampo("titopcn", EscaparSQL(LEFT(THIS.this_cPcTitopcn, 6)))
        THIS.AdicionarCampo("titopcs", EscaparSQL(LEFT(THIS.this_cPcTitopcs, 6)))
        THIS.AdicionarCampo("unidims", FormatarNumeroSQL(THIS.this_nPcUnidims, 0))
        THIS.AdicionarCampo("valmininvs", FormatarNumeroSQL(THIS.this_nPcValmininvs, 2))
        THIS.AdicionarCampo("agregaods", FormatarNumeroSQL(THIS.this_nPcAgregaods, 0))
        THIS.AdicionarCampo("ctvendacs", EscaparSQL(LEFT(THIS.this_cPcCtvendacs, 10)))
        THIS.AdicionarCampo("iportaprxs", FormatarNumeroSQL(THIS.this_nPcIportaprxs, 0))
        THIS.AdicionarCampo("nrlocsorts", FormatarNumeroSQL(THIS.this_nPcNrlocsorts, 0))
        THIS.AdicionarCampo("consscpf", FormatarNumeroSQL(THIS.this_nPcConsscpf, 0))
        THIS.AdicionarCampo("cifcoos", EscaparSQL(LEFT(THIS.this_cPcCifcoos, 6)))
        THIS.AdicionarCampo("ciftels", EscaparSQL(LEFT(THIS.this_cPcCiftels, 20)))
        THIS.AdicionarCampo("cifendes", EscaparSQL(LEFT(THIS.this_cPcCifendes, 60)))
        THIS.AdicionarCampo("cifconts", EscaparSQL(LEFT(THIS.this_cPcCifconts, 30)))
        THIS.AdicionarCampo("cifexes", EscaparSQL(LEFT(THIS.this_cPcCifexes, 20)))
        THIS.AdicionarCampo("cifnlaudos", EscaparSQL(LEFT(THIS.this_cPcCifnlaudos, 20)))
        THIS.AdicionarCampo("cvererpafs", EscaparSQL(LEFT(THIS.this_cPcCvererpafs, 4)))
        THIS.AdicionarCampo("pafecfs", FormatarNumeroSQL(THIS.this_nPcPafecfs, 0))
        THIS.AdicionarCampo("cmd5apls", EscaparSQL(LEFT(THIS.this_cPcCmd5apls, 32)))
        THIS.AdicionarCampo("movautos", FormatarNumeroSQL(THIS.this_nPcMovautos, 0))
        THIS.AdicionarCampo("perfiltros", FormatarNumeroSQL(THIS.this_nPcPerfiltros, 0))
        THIS.AdicionarCampo("concmvs", EscaparSQL(LEFT(THIS.this_cPcConcmvs, 10)))
        THIS.AdicionarCampo("grucmvs", EscaparSQL(LEFT(THIS.this_cPcGrucmvs, 10)))
        THIS.AdicionarCampo("matprincs", EscaparSQL(LEFT(THIS.this_cPcMatprincs, 14)))
        THIS.AdicionarCampo("opecmvs", EscaparSQL(LEFT(THIS.this_cPcOpecmvs, 20)))
        THIS.AdicionarCampo("agrupreqs", FormatarNumeroSQL(THIS.this_nPcAgrupreqs, 0))
        THIS.AdicionarCampo("cifpremia", FormatarNumeroSQL(THIS.this_nPcCifpremia, 0))
        THIS.AdicionarCampo("alertas", FormatarNumeroSQL(THIS.this_nPcAlertas, 0))
        THIS.AdicionarCampo("fatorbarra", FormatarNumeroSQL(THIS.this_nPcFatorbarra, 0))
        THIS.AdicionarCampo("matsec", EscaparSQL(LEFT(THIS.this_cPcMatsec, 14)))
        THIS.AdicionarCampo("unihists", FormatarNumeroSQL(THIS.this_nPcUnihists, 0))
        THIS.AdicionarCampo("chkfp", FormatarNumeroSQL(THIS.this_nPcChkfp, 0))
        THIS.AdicionarCampo("pjuros", FormatarNumeroSQL(THIS.this_nPcPjuros, 2))
        THIS.AdicionarCampo("pmulta", FormatarNumeroSQL(THIS.this_nPcPmulta, 2))
        THIS.AdicionarCampo("reccart", FormatarNumeroSQL(THIS.this_nPcReccart, 0))
        THIS.AdicionarCampo("qdiascar", FormatarNumeroSQL(THIS.this_nPcQdiascar, 0))
        THIS.AdicionarCampo("dopimpplan", EscaparSQL(LEFT(THIS.this_cPcDopimpplan, 20)))
        THIS.AdicionarCampo("listacli", FormatarNumeroSQL(THIS.this_nPcListacli, 0))
        THIS.AdicionarCampo("dopcortam", EscaparSQL(LEFT(THIS.this_cPcDopcortam, 20)))
        THIS.AdicionarCampo("dopecomm", EscaparSQL(LEFT(THIS.this_cPcDopecomm, 20)))
        THIS.AdicionarCampo("empecomm", EscaparSQL(LEFT(THIS.this_cPcEmpecomm, 3)))
        THIS.AdicionarCampo("lprecos", EscaparSQL(LEFT(THIS.this_cPcLprecos, 30)))
        THIS.AdicionarCampo("solecomm", EscaparSQL(LEFT(THIS.this_cPcSolecomm, 20)))
        THIS.AdicionarCampo("diaslogist", FormatarNumeroSQL(THIS.this_nPcDiaslogist, 0))
        THIS.AdicionarCampo("doptrfped", EscaparSQL(LEFT(THIS.this_cPcDoptrfped, 20)))
        THIS.AdicionarCampo("doppedcon", EscaparSQL(LEFT(THIS.this_cPcDoppedcon, 20)))
        THIS.AdicionarCampo("nfambiente", FormatarNumeroSQL(THIS.this_nPcNfambiente, 0))
        THIS.AdicionarCampo("nfhverao", FormatarNumeroSQL(THIS.this_nPcNfhverao, 0))
        THIS.AdicionarCampo("solpenecom", EscaparSQL(LEFT(THIS.this_cPcSolpenecom, 20)))
        THIS.AdicionarCampo("doppenecom", EscaparSQL(LEFT(THIS.this_cPcDoppenecom, 20)))
        THIS.AdicionarCampo("qtdmarpar", FormatarNumeroSQL(THIS.this_nPcQtdmarpar, 0))
        THIS.AdicionarCampo("vlrminpar", FormatarNumeroSQL(THIS.this_nPcVlrminpar, 2))
        THIS.AdicionarCampo("fixaemp", FormatarNumeroSQL(THIS.this_nPcFixaemp, 0))
        THIS.AdicionarCampo("dopvdaveco", EscaparSQL(LEFT(THIS.this_cPcDopvdaveco, 20)))
        THIS.AdicionarCampo("agrpreffs", FormatarNumeroSQL(THIS.this_nPcAgrpreffs, 0))
        THIS.AdicionarCampo("altvalpes", FormatarNumeroSQL(THIS.this_nPcAltvalpes, 0))
        THIS.AdicionarCampo("contran", EscaparSQL(LEFT(THIS.this_cPcContran, 10)))
        THIS.AdicionarCampo("grutran", EscaparSQL(LEFT(THIS.this_cPcGrutran, 10)))
        THIS.AdicionarCampo("PesMedMtPr", FormatarNumeroSQL(THIS.this_nPcPesMedMtPr, 0))
        THIS.AdicionarCampo("movempeco", EscaparSQL(LEFT(THIS.this_cPcMovempeco, 20)))
        THIS.AdicionarCampo("dirgne", EscaparSQL(LEFT(THIS.this_cPcDirgne, 100)))
        THIS.AdicionarCampo("dirdaruma", EscaparSQL(LEFT(THIS.this_cPcDirdaruma, 100)))
        THIS.AdicionarCampo("doprbt", EscaparSQL(LEFT(THIS.this_cPcDoprbt, 20)))
        THIS.AdicionarCampo("audmov", FormatarNumeroSQL(THIS.this_nPcAudmov, 0))
        THIS.AdicionarCampo("movvndeco", EscaparSQL(LEFT(THIS.this_cPcMovvndeco, 20)))
        THIS.AdicionarCampo("leiitmbals", FormatarNumeroSQL(THIS.this_nPcLeiitmbals, 0))
        THIS.AdicionarCampo("tpmovchq", EscaparSQL(LEFT(THIS.this_cPcTpmovchq, 1)))
        THIS.AdicionarCampo("tpconglop", FormatarNumeroSQL(THIS.this_nPcTpconglop, 0))
        THIS.AdicionarCampo("buscanome", FormatarNumeroSQL(THIS.this_nPcBuscanome, 0))
        THIS.AdicionarCampo("desreqop", FormatarNumeroSQL(THIS.this_nPcDesreqop, 0))
        THIS.AdicionarCampo("cpofasant", FormatarNumeroSQL(THIS.this_nPcCpofasant, 0))
        THIS.AdicionarCampo("buscaconj", FormatarNumeroSQL(THIS.this_nPcBuscaconj, 0))
        THIS.AdicionarCampo("percacert", FormatarNumeroSQL(THIS.this_nPcPercacert, 0))
        THIS.AdicionarCampo("blqmovzero", FormatarNumeroSQL(THIS.this_nPcBlqmovzero, 0))
        THIS.AdicionarCampo("etgarantia", FormatarNumeroSQL(THIS.this_nPcEtgarantia, 0))
        THIS.AdicionarCampo("basefalha", FormatarNumeroSQL(THIS.this_nPcBasefalha, 0))
        THIS.AdicionarCampo("exibperc", FormatarNumeroSQL(THIS.this_nPcExibperc, 0))
        THIS.AdicionarCampo("jurdia", FormatarNumeroSQL(THIS.this_nPcJurdia, 3))
        THIS.AdicionarCampo("dopenvops", EscaparSQL(LEFT(THIS.this_cPcDopenvops, 20)))
        THIS.AdicionarCampo("opbaixatqe", EscaparSQL(LEFT(THIS.this_cPcOpbaixatqe, 20)))
        THIS.AdicionarCampo("agrupaop", FormatarNumeroSQL(THIS.this_nPcAgrupaop, 0))
        THIS.AdicionarCampo("chkctache", FormatarNumeroSQL(THIS.this_nPcChkctache, 0))
        THIS.AdicionarCampo("impfigc", FormatarNumeroSQL(THIS.this_nPcImpfigc, 0))
        THIS.AdicionarCampo("ordemseqs", FormatarNumeroSQL(THIS.this_nPcOrdemseqs, 0))
        THIS.AdicionarCampo("pesoultmov", FormatarNumeroSQL(THIS.this_nPcPesoultmov, 0))
        THIS.AdicionarCampo("cpfgrpdpl", FormatarNumeroSQL(THIS.this_nPcCpfgrpdpl, 0))
        THIS.AdicionarCampo("dopaceped", EscaparSQL(LEFT(THIS.this_cPcDopaceped, 20)))
        THIS.AdicionarCampo("etqendfix", FormatarNumeroSQL(THIS.this_nPcEtqendfix, 0))
        THIS.AdicionarCampo("chkopncsh", FormatarNumeroSQL(THIS.this_nPcChkopncsh, 0))
        THIS.AdicionarCampo("logopncsh", FormatarNumeroSQL(THIS.this_nPcLogopncsh, 0))
        THIS.AdicionarCampo("doptrfprg", EscaparSQL(LEFT(THIS.this_cPcDoptrfprg, 20)))
        THIS.AdicionarCampo("qtddtrfprg", FormatarNumeroSQL(THIS.this_nPcQtddtrfprg, 0))
        THIS.AdicionarCampo("grptrfprg", EscaparSQL(LEFT(THIS.this_cPcGrptrfprg, 10)))
        THIS.AdicionarCampo("ctatrfprg", EscaparSQL(LEFT(THIS.this_cPcCtatrfprg, 10)))
        THIS.AdicionarCampo("contaopen", EscaparSQL(LEFT(THIS.this_cPcContaopen, 100)))
        THIS.AdicionarCampo("senhaopen", EscaparSQL(LEFT(THIS.this_cPcSenhaopen, 50)))
        THIS.AdicionarCampo("urlopen", EscaparSQL(LEFT(THIS.this_cPcUrlopen, 150)))
        RETURN .T.
    ENDPROC

    *====================================================================
    * APOIO AO FORM
    *====================================================================

    *--------------------------------------------------------------------
    * ObterDescricaoLookup - descricao de um codigo (Seek/CursorQuery do Init)
    * Tabelas aceitas: SigCdUni, SigCdMoe, SigCdCli, SigCdTom, SigCdGcr
    *--------------------------------------------------------------------
    PROCEDURE ObterDescricaoLookup(par_cTabela, par_xCodigo)
        LOCAL loc_cDesc, loc_cCampoCod, loc_cCampoDesc, loc_cValor, loc_nRes, loc_oErro
        loc_cDesc = ""
        loc_cCampoCod = ""
        loc_cCampoDesc = ""

        DO CASE
            CASE UPPER(ALLTRIM(par_cTabela)) == "SIGCDUNI"
                loc_cCampoCod = "cunis"
                loc_cCampoDesc = "dunis"
            CASE UPPER(ALLTRIM(par_cTabela)) == "SIGCDMOE"
                loc_cCampoCod = "cmoes"
                loc_cCampoDesc = "dmoes"
            CASE UPPER(ALLTRIM(par_cTabela)) == "SIGCDCLI"
                loc_cCampoCod = "iclis"
                loc_cCampoDesc = "rclis"
            CASE UPPER(ALLTRIM(par_cTabela)) == "SIGCDTOM"
                loc_cCampoCod = "codigos"
                loc_cCampoDesc = "descrs"
            CASE UPPER(ALLTRIM(par_cTabela)) == "SIGCDGCR"
                loc_cCampoCod = "codigos"
                loc_cCampoDesc = "descrs"
        ENDCASE

        IF EMPTY(par_xCodigo) OR EMPTY(loc_cCampoCod) OR TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN loc_cDesc
        ENDIF

        TRY
            IF VARTYPE(par_xCodigo) = "N"
                loc_cValor = FormatarNumeroSQL(par_xCodigo, 0)
            ELSE
                loc_cValor = EscaparSQL(par_xCodigo)
            ENDIF

            loc_nRes = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 " + loc_cCampoDesc + " AS cDesc FROM " + par_cTabela + ;
                " WHERE " + loc_cCampoCod + " = " + loc_cValor, "cursor_4c_DescTmp")
            IF loc_nRes >= 0 AND USED("cursor_4c_DescTmp")
                SELECT cursor_4c_DescTmp
                IF RECCOUNT() > 0
                    GO TOP
                    loc_cDesc = ALLTRIM(TratarNulo(cursor_4c_DescTmp.cDesc, ""))
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigparamBO.ObterDescricaoLookup")
        ENDTRY

        IF USED("cursor_4c_DescTmp")
            USE IN cursor_4c_DescTmp
        ENDIF

        RETURN loc_cDesc
    ENDPROC

    *--------------------------------------------------------------------
    * CarregarTiposEtiqueta - itens do combo de etiqueta padrao
    * (Scan legado de SigCdTpe ordenado por ntipos, so nsituas = 1)
    * Gera cursor_4c_TiposEtiqueta (ntipos, cetiquetas)
    *--------------------------------------------------------------------
    PROCEDURE CarregarTiposEtiqueta()
        LOCAL loc_lSucesso, loc_nRes, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_TiposEtiqueta")
                USE IN cursor_4c_TiposEtiqueta
            ENDIF
            loc_nRes = SQLEXEC(gnConnHandle, ;
                "SELECT ntipos, cetiquetas FROM SigCdTpe WHERE nsituas = 1 ORDER BY ntipos", ;
                "cursor_4c_TiposEtiqueta")
            IF loc_nRes >= 0
                SELECT cursor_4c_TiposEtiqueta
                GO TOP
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao carregar tipos de etiqueta:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "sigparamBO.CarregarTiposEtiqueta")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------
    * DefinirTipoEtiquetaPadrao - Locate For CEtiquetas = .DisplayValue +
    * Replace TpEtiPads With SigCdTpe.NTipos (tpetipads)
    *--------------------------------------------------------------------
    PROCEDURE DefinirTipoEtiquetaPadrao(par_cEtiqueta)
        LOCAL loc_lAchou
        loc_lAchou = .F.

        IF VARTYPE(par_cEtiqueta) = "C" AND USED("cursor_4c_TiposEtiqueta")
            SELECT cursor_4c_TiposEtiqueta
            LOCATE FOR ALLTRIM(cetiquetas) == ALLTRIM(par_cEtiqueta)
            IF FOUND()
                THIS.this_nTpetipads = cursor_4c_TiposEtiqueta.ntipos
                loc_lAchou = .T.
            ENDIF
            GO TOP
        ENDIF

        RETURN loc_lAchou
    ENDPROC

    *--------------------------------------------------------------------
    * Dias de entrega validos (ChecaDtEnts legado): 8 digitos 0/1 em
    * pcdiasents - 1 Dom, 2 Seg, 3 Ter, 4 Qua, 5 Qui, 6 Sex, 7 Sab, 8 Feriado
    *--------------------------------------------------------------------
    PROCEDURE ObterDiaEntrega(par_nPosicao)
        RETURN VAL(SUBSTR(THIS.this_cPcDiasents, par_nPosicao, 1))
    ENDPROC

    PROCEDURE DefinirDiaEntrega(par_nPosicao, par_nValor)
        LOCAL loc_cDias
        loc_cDias = PADR(THIS.this_cPcDiasents, 8, "0")
        IF EMPTY(SUBSTR(loc_cDias, 1, 8))
            loc_cDias = "00000000"
        ENDIF
        loc_cDias = LEFT(loc_cDias, par_nPosicao - 1) + STR(IIF(par_nValor = 1, 1, 0), 1) + SUBSTR(loc_cDias, par_nPosicao + 1)
        THIS.this_cPcDiasents = loc_cDias
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------
    * ObterMD5Executavel - MD5 hexadecimal do executavel (CryptoAPI).
    * Devolve "" se a API falhar (o campo cmd5apls entao nao eh alterado).
    *--------------------------------------------------------------------
    PROCEDURE ObterMD5Executavel()
        LOCAL loc_cRet, loc_cArq, loc_cDados, loc_nProv, loc_nHash, loc_cBuf, loc_nTam, loc_oErro
        loc_cRet  = ""
        loc_nProv = 0
        loc_nHash = 0

        TRY
            loc_cArq = SYS(16, 0)
            IF "PROGRAM" $ UPPER(loc_cArq)
                loc_cArq = SUBSTR(loc_cArq, RAT(" ", loc_cArq) + 1)
            ENDIF

            IF FILE(loc_cArq)
                loc_cDados = FILETOSTR(loc_cArq)

                DECLARE INTEGER CryptAcquireContext IN advapi32 INTEGER @phProv, STRING pszContainer, STRING pszProvider, INTEGER dwProvType, INTEGER dwFlags
                DECLARE INTEGER CryptCreateHash IN advapi32 INTEGER hProv, INTEGER Algid, INTEGER hKey, INTEGER dwFlags, INTEGER @phHash
                DECLARE INTEGER CryptHashData IN advapi32 INTEGER hHash, STRING @pbData, INTEGER dwDataLen, INTEGER dwFlags
                DECLARE INTEGER CryptGetHashParam IN advapi32 INTEGER hHash, INTEGER dwParam, STRING @pbData, INTEGER @pdwDataLen, INTEGER dwFlags
                DECLARE INTEGER CryptDestroyHash IN advapi32 INTEGER hHash
                DECLARE INTEGER CryptReleaseContext IN advapi32 INTEGER hProv, INTEGER dwFlags

                *-- PROV_RSA_FULL = 1, CRYPT_VERIFYCONTEXT = 0xF0000000, CALG_MD5 = 0x8003, HP_HASHVAL = 2
                IF CryptAcquireContext(@loc_nProv, .NULL., .NULL., 1, -268435456) <> 0
                    IF CryptCreateHash(loc_nProv, 32771, 0, 0, @loc_nHash) <> 0
                        IF CryptHashData(loc_nHash, @loc_cDados, LEN(loc_cDados), 0) <> 0
                            loc_cBuf = REPLICATE(CHR(0), 16)
                            loc_nTam = 16
                            IF CryptGetHashParam(loc_nHash, 2, @loc_cBuf, @loc_nTam, 0) <> 0
                                loc_cRet = UPPER(STRCONV(loc_cBuf, 15))
                            ENDIF
                        ENDIF
                        CryptDestroyHash(loc_nHash)
                    ENDIF
                    CryptReleaseContext(loc_nProv, 0)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cRet = ""
        ENDTRY

        RETURN loc_cRet
    ENDPROC

ENDDEFINE