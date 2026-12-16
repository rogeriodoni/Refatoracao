*====================================================================
* sigopfisBO.prg
*
* Business Object para SIGOPFIS (Dados Fiscais do movimento)
* Form OPERACIONAL: edita os dados fiscais da nota do movimento
* (SigMvNfi) a partir do movimento corrente (SigMvCab/TprMvCab).
*
* Tabelas envolvidas: SigMvNfi, SigMvCab, SigCdOpe, SigOpCdc, SigOpCdd,
*                      SigCdCfo, SigCdOop, SigCnFNf, SigCdSer, SigCdUfs,
*                      SigCdMun, SigCdEsp, SigPrTrp, SigCdEmp, SigPrNfe
*====================================================================

DEFINE CLASS sigopfisBO AS BusinessBase

	*-- Colunas de SigMvNfi (cursor crSigMvNfi do legado) - nomes do banco preservados
	this_nBasecicms = 0 && SigMvNfi.basecicms numeric(14,2)
	this_nBasecipis = 0 && SigMvNfi.basecipis numeric(14,2)
	this_lCancelas = .F. && SigMvNfi.cancelas bit
	this_cCfis = "" && SigMvNfi.cfis char(10)
	this_cClfis = "" && SigMvNfi.clfis char(12)
	this_cClifors = "" && SigMvNfi.clifors char(20)
	this_cCodcons = "" && SigMvNfi.codcons char(9)
	this_cCodtrans = "" && SigMvNfi.codtrans char(10)
	this_cConds = "" && SigMvNfi.conds char(12)
	this_dDatans = {} && SigMvNfi.datans datetime
	this_dDatatrans = {} && SigMvNfi.datatrans datetime
	this_cDescsers = "" && SigMvNfi.descsers text
	this_nDespaces = 0 && SigMvNfi.despaces numeric(14,2)
	this_cDopes = "" && SigMvNfi.dopes char(20)
	this_dEmis = {} && SigMvNfi.emis datetime
	this_cEmps = "" && SigMvNfi.emps char(3)
	this_cEspes = "" && SigMvNfi.espes char(10)
	this_nFretes = 0 && SigMvNfi.fretes numeric(1,0)
	this_nIcms = 0 && SigMvNfi.icms numeric(4,2)
	this_nImpress = 0 && SigMvNfi.impress numeric(6,0)
	this_nIpincreds = 0 && SigMvNfi.ipincreds numeric(14,2)
	this_nIpis = 0 && SigMvNfi.ipis numeric(4,2)
	this_cMarcas = "" && SigMvNfi.marcas char(10)
	this_cNfis = "" && SigMvNfi.nfis char(6)
	this_cNumeros = "" && SigMvNfi.numeros char(10)
	this_nNumes = 0 && SigMvNfi.numes numeric(6,0)
	this_cObs2s = "" && SigMvNfi.obs2s char(40)
	this_cObss = "" && SigMvNfi.obss char(40)
	this_cOperas = "" && SigMvNfi.operas char(1)
	this_nPbrus = 0 && SigMvNfi.pbrus numeric(9,2)
	this_nPerciss = 0 && SigMvNfi.perciss numeric(5,2)
	this_nPesos = 0 && SigMvNfi.pesos numeric(7,2)
	this_cPlacas = "" && SigMvNfi.placas char(8)
	this_nPliqs = 0 && SigMvNfi.pliqs numeric(9,2)
	this_nQtdes = 0 && SigMvNfi.qtdes numeric(6,0)
	this_lRegs = .F. && SigMvNfi.regs bit
	this_cSeries = "" && SigMvNfi.series char(8)
	this_nTotnotas = 0 && SigMvNfi.totnotas numeric(14,2)
	this_nTotprods = 0 && SigMvNfi.totprods numeric(14,2)
	this_cUfplacas = "" && SigMvNfi.ufplacas char(2)
	this_nValicms = 0 && SigMvNfi.valicms numeric(14,2)
	this_nValipis = 0 && SigMvNfi.valipis numeric(14,2)
	this_nVals = 0 && SigMvNfi.vals numeric(14,2)
	this_nVlfretes = 0 && SigMvNfi.vlfretes numeric(14,2)
	this_nVlseguros = 0 && SigMvNfi.vlseguros numeric(14,2)
	this_nVtotiss = 0 && SigMvNfi.vtotiss numeric(14,2)
	this_nVtotsers = 0 && SigMvNfi.vtotsers numeric(14,2)
	this_dDtsaidas = {} && SigMvNfi.dtsaidas datetime
	this_cEspecienfs = "" && SigMvNfi.especienfs char(6)
	this_nBasecic2s = 0 && SigMvNfi.basecic2s numeric(14,2)
	this_nBasecic3s = 0 && SigMvNfi.basecic3s numeric(14,2)
	this_nBasecip2s = 0 && SigMvNfi.basecip2s numeric(14,2)
	this_nBasecip3s = 0 && SigMvNfi.basecip3s numeric(14,2)
	this_cCgcs = "" && SigMvNfi.cgcs char(21)
	this_dImportas = {} && SigMvNfi.importas datetime
	this_lCorrecs = .F. && SigMvNfi.correcs bit
	this_cLocals = "" && SigMvNfi.locals char(10)
	this_nNtrans = 0 && SigMvNfi.ntrans numeric(6,0)
	this_nSelos = 0 && SigMvNfi.selos numeric(10,0)
	this_cCidchaves = "" && SigMvNfi.cidchaves char(20)
	this_dInvcbds = {} && SigMvNfi.invcbds datetime
	this_cEmpdopnums = "" && SigMvNfi.empdopnums char(29)
	this_cObsfretes = "" && SigMvNfi.obsfretes char(10)
	this_cObspbrus = "" && SigMvNfi.obspbrus char(10)
	this_cObspliqs = "" && SigMvNfi.obspliqs char(10)
	this_nBcicmss = 0 && SigMvNfi.bcicmss numeric(15,2)
	this_cCfosubs = "" && SigMvNfi.cfosubs char(10)
	this_nDesicms = 0 && SigMvNfi.desicms numeric(15,2)
	this_nDesipis = 0 && SigMvNfi.desipis numeric(15,2)
	this_nFrticms = 0 && SigMvNfi.frticms numeric(15,2)
	this_nFrtipis = 0 && SigMvNfi.frtipis numeric(15,2)
	this_nIcmss = 0 && SigMvNfi.icmss numeric(15,2)
	this_nSegicms = 0 && SigMvNfi.segicms numeric(15,2)
	this_nSegipis = 0 && SigMvNfi.segipis numeric(15,2)
	this_cCodservs = "" && SigMvNfi.codservs char(10)
	this_cDescservs = "" && SigMvNfi.descservs char(40)
	this_nChkenvias = 0 && SigMvNfi.chkenvias numeric(1,0)
	this_nLoterps = 0 && SigMvNfi.loterps numeric(6,0)
	this_nNumrps = 0 && SigMvNfi.numrps numeric(12,0)
	this_nPcofins = 0 && SigMvNfi.pcofins numeric(5,2)
	this_nPcsll = 0 && SigMvNfi.pcsll numeric(5,2)
	this_nPinss = 0 && SigMvNfi.pinss numeric(5,2)
	this_nPirf = 0 && SigMvNfi.pirf numeric(5,2)
	this_nPpis = 0 && SigMvNfi.ppis numeric(5,2)
	this_cSerierps = "" && SigMvNfi.serierps char(5)
	this_cTiporps = "" && SigMvNfi.tiporps char(5)
	this_nVcofins = 0 && SigMvNfi.vcofins numeric(14,2)
	this_nVcsll = 0 && SigMvNfi.vcsll numeric(14,2)
	this_nVinss = 0 && SigMvNfi.vinss numeric(14,2)
	this_nVirf = 0 && SigMvNfi.virf numeric(14,2)
	this_nVpis = 0 && SigMvNfi.vpis numeric(14,2)
	this_nValiis = 0 && SigMvNfi.valiis numeric(14,2)
	this_cNfechv = "" && SigMvNfi.nfechv char(44)
	this_cNfepdf = "" && SigMvNfi.nfepdf text
	this_cNfeprt = "" && SigMvNfi.nfeprt char(15)
	this_cNfetxt = "" && SigMvNfi.nfetxt text
	this_cNfexml = "" && SigMvNfi.nfexml text
	this_cCanxml = "" && SigMvNfi.canxml text
	this_dDdesembs = {} && SigMvNfi.ddesembs datetime
	this_dDregdis = {} && SigMvNfi.dregdis datetime
	this_cNdis = "" && SigMvNfi.ndis char(10)
	this_cNfechvc = "" && SigMvNfi.nfechvc char(44)
	this_cChnfes = "" && SigMvNfi.chnfes char(44)
	this_cCodbenefs = "" && SigMvNfi.codbenefs char(3)
	this_cCodsrvfis = "" && SigMvNfi.codsrvfis char(6)
	this_nIssretidos = 0 && SigMvNfi.issretidos numeric(1,0)
	this_nOutretens = 0 && SigMvNfi.outretens numeric(15,2)
	this_cPrestservs = "" && SigMvNfi.prestservs char(7)
	this_cTiponfs = "" && SigMvNfi.tiponfs char(2)
	this_nTptribsers = 0 && SigMvNfi.tptribsers numeric(2,0)
	this_nVdeducoes = 0 && SigMvNfi.vdeducoes numeric(15,2)
	this_nVdscconds = 0 && SigMvNfi.vdscconds numeric(15,2)
	this_nVdsciconds = 0 && SigMvNfi.vdsciconds numeric(15,2)
	this_nChkrastreio = 0 && SigMvNfi.chkrastreio numeric(1,0)
	this_nVfcpst = 0 && SigMvNfi.vfcpst numeric(14,2)
	this_cChaveexterna = "" && SigMvNfi.chaveexterna char(33)
	this_cNumeronota = "" && SigMvNfi.NumeroNota char(10)
	this_cPkchave = "" && SigMvNfi.pkchave char(20)
	this_cNomesku = "" && SigMvNfi.nomesku char(100)
	this_cRefsku = "" && SigMvNfi.refsku char(40)
	this_cSkuativo = "" && SigMvNfi.skuativo char(3)
	this_cSkuid = "" && SigMvNfi.skuid char(10)

	*-- Campos do movimento corrente (TprMvCab do legado) usados pelo form
	this_cMovEmps = ""             && TprMvCab.Emps
	this_cMovDopes = ""            && TprMvCab.Dopes
	this_nMovNumes = 0             && TprMvCab.Numes
	this_cMovContaEs = ""          && TprMvCab.ContaEs (conta do movimento)
	this_cMovLocalEnts = ""        && TprMvCab.LocalEnts (local de entrega)
	this_cMovIDEntrega = ""        && TprMvCab.IDEntrega
	this_nMovValVars = 0           && TprMvCab.ValVars (valor exibido em Get_Desconto)
	this_cMovCodObs = ""           && TprMvCab.CodObs
	this_cMovObsEs = ""            && TprMvCab.ObsEs

	*-- Estado do form (ThisForm.* do legado)
	this_cOpEscolha = ""           && Op_Escolha: INSERIR/ALTERAR/PROCURAR
	this_nNfServicos = 0           && NfServicos
	this_lEditaFrete = .T.         && Editafrete
	this_lIpiBaseIcm = .F.         && IpiBaseIcm
	this_lFiltraCfo = .F.          && llFiltraCfo
	this_lIcmsTtNf = .F.           && icmsttnf
	this_lAltImpostos = .F.        && AltImpostos
	this_nTotalNota = 0            && Totalnota
	this_nAntValor = 0             && Antvalu (valor anterior do campo ao receber foco)
	this_lMemoEstourado = .F.      && MemoEstourado

	*-- Descricoes de lookup (nao persistidas)
	this_cDescCfop = ""            && Get_DClFiscal (SigCdCfo.Descrs)
	this_cDescCfopSub = ""         && Get_DCfoSub
	this_cNomeTransp = ""          && Get_Nome (SigPrTrp.Razaos)
	this_cEnderecoTransp = ""      && Get_Endereco
	this_cCidadeTransp = ""        && Get_Cidade
	this_cEstadoTransp = ""        && Get_Estado
	this_cDescBeneficio = ""       && Get_dbene (crBeneficioRJ.descrs)
	this_cDescServicoFis = ""      && get_dsrvfis (crSrvMuns.descrs)
	this_cUfServico = ""           && Get_Uf (aba Servicos)
	this_cMunServico = ""          && Get_Mun (aba Servicos)
	this_nTotalImpostosServ = 0    && set_total (soma dos impostos de servico)

	*-- Nomes dos cursores usados pelo BO e pelo Form
	this_cCursorNfi = "cursor_4c_Nfi"            && crSigMvNfi
	this_cCursorMov = "cursor_4c_MovCab"         && TprMvCab
	this_cCursorOperacao = "cursor_4c_Operacao"  && crSigCdOpe
	this_cCursorCfo = "cursor_4c_Cfo"            && TmpSigCdCfo / LocalCfo

	*-- Estado adicional (fase 2)
	this_nObrDtSai = 0               && SigOpCdi.obrdtsai (data de saida obrigatoria)
	this_lTemRegistro = .F.          && .T. quando SigMvNfi ja tem linha do movimento (UPDATE)
	this_cCampoFoco = ""             && campo que o form foca quando ValidarDados recusa

	*====================================================================
	* Init - Inicializa Business Object
	*====================================================================
	PROCEDURE Init()
		DODEFAULT()

		*-- CRITICO: Usar nomes CORRETOS das propriedades herdadas
		THIS.this_cTabela = "SigMvNfi"
		THIS.this_cCampoChave = "EmpDopNums"

		RETURN .T.
	ENDPROC

	*====================================================================
	* MontarChaveMovimento - Chave posicional Emps + Dopes + Numes
	* Legado: TprMvCab.Emps + TprMvCab.dopes + Str(TprMvCab.numes, 6)
	* SigMvNfi.empdopnums char(29) = 3 + 20 + 6. SEM ALLTRIM: o padding faz
	* parte da chave (regra 42) - PADR com a largura da coluna no schema.
	*====================================================================
	PROCEDURE MontarChaveMovimento(par_cEmps, par_cDopes, par_nNumes)
		LOCAL loc_cEmps, loc_cDopes, loc_nNumes

		loc_cEmps  = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, "")
		loc_cDopes = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, "")
		loc_nNumes = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, 0)

		RETURN PADR(loc_cEmps, 3) + PADR(loc_cDopes, 20) + STR(loc_nNumes, 6)
	ENDPROC

	*====================================================================
	* CarregarPorCodigo - Carrega o registro fiscal do movimento (crSigMvNfi)
	* Retorno .T. se a consulta executou (mesmo sem registro); quem diz se o
	* registro existe eh this_lTemRegistro (sem registro o legado faz INSERT).
	*====================================================================
	PROCEDURE CarregarPorCodigo(par_cEmps, par_cDopes, par_nNumes)
		LOCAL loc_cChave, loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cChave = THIS.MontarChaveMovimento(par_cEmps, par_cDopes, par_nNumes)

			IF USED(THIS.this_cCursorNfi)
				USE IN (THIS.this_cCursorNfi)
			ENDIF

			loc_cSQL = "SELECT * FROM SigMvNfi WHERE empdopnums = " + EscaparSQL(loc_cChave)
			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorNfi)

			IF loc_nResultado >= 0
				THIS.LimparDados()
				IF RECCOUNT(THIS.this_cCursorNfi) > 0
					SELECT (THIS.this_cCursorNfi)
					GO TOP
					THIS.CarregarDoCursor(THIS.this_cCursorNfi)
				ELSE
					*-- Sem registro: o form inclui (Init legado: Insert Into crSigMvNfi)
					THIS.this_cEmps = par_cEmps
					THIS.this_cDopes = par_cDopes
					THIS.this_nNumes = par_nNumes
					THIS.this_cEmpdopnums = loc_cChave
				ENDIF
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao buscar dados fiscais:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao buscar dados fiscais:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarConfigOperacao - Le SigOpCdi.obrdtsai da operacao do movimento
	* Legado: Type([crSigOpCdi.ObrDtSai]) = [N] And crSigOpCdi.ObrDtSai = 1
	*====================================================================
	PROCEDURE CarregarConfigOperacao(par_cDopes)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.
		THIS.this_nObrDtSai = 0

		TRY
			loc_cSQL = "SELECT obrdtsai FROM SigOpCdi WHERE dopes = " + EscaparSQL(PADR(par_cDopes, 20))
			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpCdiTmp")

			IF loc_nResultado >= 0
				IF RECCOUNT("cursor_4c_OpCdiTmp") > 0 AND VARTYPE(cursor_4c_OpCdiTmp.obrdtsai) = "N"
					THIS.this_nObrDtSai = cursor_4c_OpCdiTmp.obrdtsai
				ENDIF
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao ler configura" + CHR(231) + CHR(227) + "o da opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF

			IF USED("cursor_4c_OpCdiTmp")
				USE IN cursor_4c_OpCdiTmp
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao ler configura" + CHR(231) + CHR(227) + "o da opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* InicializarValoresPadrao - Defaults do INSERT do Init legado
	* Insert Into crSigMvNfi (..., Qtdes, ..., Fretes) Values (..., 1, ..., 2)
	*====================================================================
	PROTECTED PROCEDURE InicializarValoresPadrao()
		THIS.this_nQtdes = 1
		THIS.this_nFretes = 2
		THIS.this_cCidchaves = fUniqueIds()
	ENDPROC

	*====================================================================
	* ValidarDados - Regras do ok.Click legado (modo INSERIR/ALTERAR)
	* this_cCampoFoco guarda o campo que o form deve focar quando recusar.
	*====================================================================
	PROCEDURE ValidarDados()
		LOCAL loc_lValido, loc_lEdita
		loc_lValido = .T.
		THIS.this_cMensagemErro = ""
		THIS.this_cCampoFoco = ""

		loc_lEdita = INLIST(THIS.this_cOpEscolha, "INSERIR", "ALTERAR")

		*-- C.F.O.P. obrigatorio
		IF loc_lValido AND loc_lEdita AND EMPTY(ALLTRIM(NVL(THIS.this_cCfis, "")))
			THIS.this_cMensagemErro = "Obrigat" + CHR(243) + "rio Informar C.F.O.P."
			THIS.this_cCampoFoco = "Get_ClFiscal"
			loc_lValido = .F.
		ENDIF

		*-- Tipo de tributacao de servico 3 ou 4 exige codigo do beneficio (Mena 10/06/2014)
		IF loc_lValido AND loc_lEdita AND INLIST(THIS.this_nTptribsers, 3, 4) AND EMPTY(ALLTRIM(NVL(THIS.this_cCodbenefs, "")))
			THIS.this_cMensagemErro = "Obrigat" + CHR(243) + "rio C" + CHR(243) + "digo do benef" + CHR(237) + "cio no servi" + CHR(231) + "o"
			THIS.this_cCampoFoco = "Get_cbene"
			loc_lValido = .F.
		ENDIF

		*-- Chave de acesso NFe: vazia ou com exatamente 44 caracteres
		IF loc_lValido AND !EMPTY(ALLTRIM(NVL(THIS.this_cNfechv, ""))) AND LEN(ALLTRIM(THIS.this_cNfechv)) <> 44
			THIS.this_cMensagemErro = "Obrigat" + CHR(243) + "rio Informar 44 Caracteres no Campo Chave de Acesso NFe"
			THIS.this_cCampoFoco = "GetChave"
			loc_lValido = .F.
		ENDIF

		*-- Data de saida obrigatoria quando SigOpCdi.obrdtsai = 1
		IF loc_lValido AND loc_lEdita AND THIS.this_nObrDtSai = 1 AND EMPTY(THIS.this_dDtsaidas)
			THIS.this_cMensagemErro = "Obrigat" + CHR(243) + "rio Informar Data de Sa" + CHR(237) + "da"
			THIS.this_cCampoFoco = "Get_Saidas"
			loc_lValido = .F.
		ENDIF

		RETURN loc_lValido
	ENDPROC

	*====================================================================
	* SerieCadastrada - Existe SigCdSer para a serie (empresa, depois Space(3))?
	* Legado: CursorQuery('SigCdSer','crTmpSerie','EmpCods', Emps + Serie) e,
	* se EOF, repete com Space(3) + Serie. SigCdSer.empcods = emps(3) + cods(3).
	*====================================================================
	PROCEDURE SerieCadastrada(par_cEmps, par_cSerie)
		LOCAL loc_lAchou, loc_nResultado, loc_nTentativa, loc_cChave
		loc_lAchou = .F.

		TRY
			FOR loc_nTentativa = 1 TO 2
				IF !loc_lAchou
					loc_cChave = IIF(loc_nTentativa = 1, PADR(par_cEmps, 3), SPACE(3)) + PADR(par_cSerie, 3)
					loc_nResultado = SQLEXEC(gnConnHandle, ;
						"SELECT cods FROM SigCdSer WHERE empcods = " + EscaparSQL(loc_cChave), "cursor_4c_SerTmp")
					IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_SerTmp") > 0
						loc_lAchou = .T.
					ENDIF
					IF USED("cursor_4c_SerTmp")
						USE IN cursor_4c_SerTmp
					ENDIF
				ENDIF
			ENDFOR
		CATCH TO loc_oErro
			MsgErro("Erro ao consultar s" + CHR(233) + "rie:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lAchou
	ENDPROC

	*====================================================================
	* AntesDeGravar - Aviso (nao bloqueante) de serie sem cadastro, como o legado
	*====================================================================
	PROTECTED PROCEDURE AntesDeGravar()
		IF INLIST(THIS.this_cOpEscolha, "INSERIR", "ALTERAR")
			IF !THIS.SerieCadastrada(THIS.this_cMovEmps, THIS.this_cSeries)
				MsgAviso("Aten" + CHR(231) + CHR(227) + "o! N" + CHR(227) + "o existe Cadastro da S" + CHR(233) + "rie " + ;
					ALLTRIM(THIS.this_cSeries) + " para a Empresa " + ALLTRIM(THIS.this_cMovEmps), ;
					"Cadastro de S" + CHR(233) + "rie")
			ENDIF
		ENDIF

		RETURN .T.
	ENDPROC

	*====================================================================
	* ObterChavePrimaria - PK real eh cidchaves; sem ela, a chave do movimento
	*====================================================================
	PROTECTED PROCEDURE ObterChavePrimaria()
		IF !EMPTY(THIS.this_cCidchaves)
			RETURN ALLTRIM(THIS.this_cCidchaves)
		ENDIF

		RETURN ALLTRIM(THIS.this_cEmpdopnums)
	ENDPROC

	*====================================================================
	* LimparDados - Zera todas as propriedades (registro em branco)
	*====================================================================
	PROCEDURE LimparDados()
		DODEFAULT()

		THIS.this_nBasecicms         = 0
		THIS.this_nBasecipis         = 0
		THIS.this_lCancelas          = .F.
		THIS.this_cCfis              = ""
		THIS.this_cClfis             = ""
		THIS.this_cClifors           = ""
		THIS.this_cCodcons           = ""
		THIS.this_cCodtrans          = ""
		THIS.this_cConds             = ""
		THIS.this_dDatans            = {}
		THIS.this_dDatatrans         = {}
		THIS.this_cDescsers          = ""
		THIS.this_nDespaces          = 0
		THIS.this_cDopes             = ""
		THIS.this_dEmis              = {}
		THIS.this_cEmps              = ""
		THIS.this_cEspes             = ""
		THIS.this_nFretes            = 0
		THIS.this_nIcms              = 0
		THIS.this_nImpress           = 0
		THIS.this_nIpincreds         = 0
		THIS.this_nIpis              = 0
		THIS.this_cMarcas            = ""
		THIS.this_cNfis              = ""
		THIS.this_cNumeros           = ""
		THIS.this_nNumes             = 0
		THIS.this_cObs2s             = ""
		THIS.this_cObss              = ""
		THIS.this_cOperas            = ""
		THIS.this_nPbrus             = 0
		THIS.this_nPerciss           = 0
		THIS.this_nPesos             = 0
		THIS.this_cPlacas            = ""
		THIS.this_nPliqs             = 0
		THIS.this_nQtdes             = 0
		THIS.this_lRegs              = .F.
		THIS.this_cSeries            = ""
		THIS.this_nTotnotas          = 0
		THIS.this_nTotprods          = 0
		THIS.this_cUfplacas          = ""
		THIS.this_nValicms           = 0
		THIS.this_nValipis           = 0
		THIS.this_nVals              = 0
		THIS.this_nVlfretes          = 0
		THIS.this_nVlseguros         = 0
		THIS.this_nVtotiss           = 0
		THIS.this_nVtotsers          = 0
		THIS.this_dDtsaidas          = {}
		THIS.this_cEspecienfs        = ""
		THIS.this_nBasecic2s         = 0
		THIS.this_nBasecic3s         = 0
		THIS.this_nBasecip2s         = 0
		THIS.this_nBasecip3s         = 0
		THIS.this_cCgcs              = ""
		THIS.this_dImportas          = {}
		THIS.this_lCorrecs           = .F.
		THIS.this_cLocals            = ""
		THIS.this_nNtrans            = 0
		THIS.this_nSelos             = 0
		THIS.this_cCidchaves         = ""
		THIS.this_dInvcbds           = {}
		THIS.this_cEmpdopnums        = ""
		THIS.this_cObsfretes         = ""
		THIS.this_cObspbrus          = ""
		THIS.this_cObspliqs          = ""
		THIS.this_nBcicmss           = 0
		THIS.this_cCfosubs           = ""
		THIS.this_nDesicms           = 0
		THIS.this_nDesipis           = 0
		THIS.this_nFrticms           = 0
		THIS.this_nFrtipis           = 0
		THIS.this_nIcmss             = 0
		THIS.this_nSegicms           = 0
		THIS.this_nSegipis           = 0
		THIS.this_cCodservs          = ""
		THIS.this_cDescservs         = ""
		THIS.this_nChkenvias         = 0
		THIS.this_nLoterps           = 0
		THIS.this_nNumrps            = 0
		THIS.this_nPcofins           = 0
		THIS.this_nPcsll             = 0
		THIS.this_nPinss             = 0
		THIS.this_nPirf              = 0
		THIS.this_nPpis              = 0
		THIS.this_cSerierps          = ""
		THIS.this_cTiporps           = ""
		THIS.this_nVcofins           = 0
		THIS.this_nVcsll             = 0
		THIS.this_nVinss             = 0
		THIS.this_nVirf              = 0
		THIS.this_nVpis              = 0
		THIS.this_nValiis            = 0
		THIS.this_cNfechv            = ""
		THIS.this_cNfepdf            = ""
		THIS.this_cNfeprt            = ""
		THIS.this_cNfetxt            = ""
		THIS.this_cNfexml            = ""
		THIS.this_cCanxml            = ""
		THIS.this_dDdesembs          = {}
		THIS.this_dDregdis           = {}
		THIS.this_cNdis              = ""
		THIS.this_cNfechvc           = ""
		THIS.this_cChnfes            = ""
		THIS.this_cCodbenefs         = ""
		THIS.this_cCodsrvfis         = ""
		THIS.this_nIssretidos        = 0
		THIS.this_nOutretens         = 0
		THIS.this_cPrestservs        = ""
		THIS.this_cTiponfs           = ""
		THIS.this_nTptribsers        = 0
		THIS.this_nVdeducoes         = 0
		THIS.this_nVdscconds         = 0
		THIS.this_nVdsciconds        = 0
		THIS.this_nChkrastreio       = 0
		THIS.this_nVfcpst            = 0
		THIS.this_cChaveexterna      = ""
		THIS.this_cNumeronota        = ""

		*-- Movimento corrente e estado do form voltam ao inicio
		THIS.this_cMovEmps = ""
		THIS.this_cMovDopes = ""
		THIS.this_nMovNumes = 0
		THIS.this_cMovContaEs = ""
		THIS.this_cMovLocalEnts = ""
		THIS.this_cMovIDEntrega = ""
		THIS.this_nMovValVars = 0
		THIS.this_cMovCodObs = ""
		THIS.this_cMovObsEs = ""
		THIS.this_nNfServicos = 0
		THIS.this_lEditaFrete = .T.
		THIS.this_lIpiBaseIcm = .F.
		THIS.this_lFiltraCfo = .F.
		THIS.this_lIcmsTtNf = .F.
		THIS.this_lAltImpostos = .F.
		THIS.this_nTotalNota = 0
		THIS.this_nAntValor = 0
		THIS.this_lMemoEstourado = .F.
		THIS.this_cDescCfop = ""
		THIS.this_cDescCfopSub = ""
		THIS.this_cNomeTransp = ""
		THIS.this_cEnderecoTransp = ""
		THIS.this_cCidadeTransp = ""
		THIS.this_cEstadoTransp = ""
		THIS.this_cDescBeneficio = ""
		THIS.this_cDescServicoFis = ""
		THIS.this_cUfServico = ""
		THIS.this_cMunServico = ""
		THIS.this_nTotalImpostosServ = 0
		THIS.this_nObrDtSai = 0
		THIS.this_lTemRegistro = .F.
		THIS.this_cCampoFoco = ""

		RETURN .T.
	ENDPROC

	*====================================================================
	* CarregarDoCursor - Mapeia o cursor (SELECT * FROM SigMvNfi) para as propriedades
	* Campos lidos por nome (EVALUATE) e SEM ALLTRIM: chaves concatenadas sao posicionais (regra 42).
	*====================================================================
	PROCEDURE CarregarDoCursor(par_cAliasCursor)
		LOCAL loc_lSucesso, loc_cA
		loc_lSucesso = .F.

		IF VARTYPE(par_cAliasCursor) = "C" AND USED(par_cAliasCursor) AND !EOF(par_cAliasCursor)
			loc_cA = par_cAliasCursor + "."
			THIS.this_nBasecicms         = TratarNulo(EVALUATE(loc_cA + "basecicms"), 0)
			THIS.this_nBasecipis         = TratarNulo(EVALUATE(loc_cA + "basecipis"), 0)
			THIS.this_lCancelas          = ConverterParaLogico(EVALUATE(loc_cA + "cancelas"))
			THIS.this_cCfis              = TratarNulo(EVALUATE(loc_cA + "cfis"), "")
			THIS.this_cClfis             = TratarNulo(EVALUATE(loc_cA + "clfis"), "")
			THIS.this_cClifors           = TratarNulo(EVALUATE(loc_cA + "clifors"), "")
			THIS.this_cCodcons           = TratarNulo(EVALUATE(loc_cA + "codcons"), "")
			THIS.this_cCodtrans          = TratarNulo(EVALUATE(loc_cA + "codtrans"), "")
			THIS.this_cConds             = TratarNulo(EVALUATE(loc_cA + "conds"), "")
			THIS.this_dDatans            = TratarNulo(EVALUATE(loc_cA + "datans"), {})
			THIS.this_dDatatrans         = TratarNulo(EVALUATE(loc_cA + "datatrans"), {})
			THIS.this_cDescsers          = TratarNulo(EVALUATE(loc_cA + "descsers"), "")
			THIS.this_nDespaces          = TratarNulo(EVALUATE(loc_cA + "despaces"), 0)
			THIS.this_cDopes             = TratarNulo(EVALUATE(loc_cA + "dopes"), "")
			THIS.this_dEmis              = TratarNulo(EVALUATE(loc_cA + "emis"), {})
			THIS.this_cEmps              = TratarNulo(EVALUATE(loc_cA + "emps"), "")
			THIS.this_cEspes             = TratarNulo(EVALUATE(loc_cA + "espes"), "")
			THIS.this_nFretes            = TratarNulo(EVALUATE(loc_cA + "fretes"), 0)
			THIS.this_nIcms              = TratarNulo(EVALUATE(loc_cA + "icms"), 0)
			THIS.this_nImpress           = TratarNulo(EVALUATE(loc_cA + "impress"), 0)
			THIS.this_nIpincreds         = TratarNulo(EVALUATE(loc_cA + "ipincreds"), 0)
			THIS.this_nIpis              = TratarNulo(EVALUATE(loc_cA + "ipis"), 0)
			THIS.this_cMarcas            = TratarNulo(EVALUATE(loc_cA + "marcas"), "")
			THIS.this_cNfis              = TratarNulo(EVALUATE(loc_cA + "nfis"), "")
			THIS.this_cNumeros           = TratarNulo(EVALUATE(loc_cA + "numeros"), "")
			THIS.this_nNumes             = TratarNulo(EVALUATE(loc_cA + "numes"), 0)
			THIS.this_cObs2s             = TratarNulo(EVALUATE(loc_cA + "obs2s"), "")
			THIS.this_cObss              = TratarNulo(EVALUATE(loc_cA + "obss"), "")
			THIS.this_cOperas            = TratarNulo(EVALUATE(loc_cA + "operas"), "")
			THIS.this_nPbrus             = TratarNulo(EVALUATE(loc_cA + "pbrus"), 0)
			THIS.this_nPerciss           = TratarNulo(EVALUATE(loc_cA + "perciss"), 0)
			THIS.this_nPesos             = TratarNulo(EVALUATE(loc_cA + "pesos"), 0)
			THIS.this_cPlacas            = TratarNulo(EVALUATE(loc_cA + "placas"), "")
			THIS.this_nPliqs             = TratarNulo(EVALUATE(loc_cA + "pliqs"), 0)
			THIS.this_nQtdes             = TratarNulo(EVALUATE(loc_cA + "qtdes"), 0)
			THIS.this_lRegs              = ConverterParaLogico(EVALUATE(loc_cA + "regs"))
			THIS.this_cSeries            = TratarNulo(EVALUATE(loc_cA + "series"), "")
			THIS.this_nTotnotas          = TratarNulo(EVALUATE(loc_cA + "totnotas"), 0)
			THIS.this_nTotprods          = TratarNulo(EVALUATE(loc_cA + "totprods"), 0)
			THIS.this_cUfplacas          = TratarNulo(EVALUATE(loc_cA + "ufplacas"), "")
			THIS.this_nValicms           = TratarNulo(EVALUATE(loc_cA + "valicms"), 0)
			THIS.this_nValipis           = TratarNulo(EVALUATE(loc_cA + "valipis"), 0)
			THIS.this_nVals              = TratarNulo(EVALUATE(loc_cA + "vals"), 0)
			THIS.this_nVlfretes          = TratarNulo(EVALUATE(loc_cA + "vlfretes"), 0)
			THIS.this_nVlseguros         = TratarNulo(EVALUATE(loc_cA + "vlseguros"), 0)
			THIS.this_nVtotiss           = TratarNulo(EVALUATE(loc_cA + "vtotiss"), 0)
			THIS.this_nVtotsers          = TratarNulo(EVALUATE(loc_cA + "vtotsers"), 0)
			THIS.this_dDtsaidas          = TratarNulo(EVALUATE(loc_cA + "dtsaidas"), {})
			THIS.this_cEspecienfs        = TratarNulo(EVALUATE(loc_cA + "especienfs"), "")
			THIS.this_nBasecic2s         = TratarNulo(EVALUATE(loc_cA + "basecic2s"), 0)
			THIS.this_nBasecic3s         = TratarNulo(EVALUATE(loc_cA + "basecic3s"), 0)
			THIS.this_nBasecip2s         = TratarNulo(EVALUATE(loc_cA + "basecip2s"), 0)
			THIS.this_nBasecip3s         = TratarNulo(EVALUATE(loc_cA + "basecip3s"), 0)
			THIS.this_cCgcs              = TratarNulo(EVALUATE(loc_cA + "cgcs"), "")
			THIS.this_dImportas          = TratarNulo(EVALUATE(loc_cA + "importas"), {})
			THIS.this_lCorrecs           = ConverterParaLogico(EVALUATE(loc_cA + "correcs"))
			THIS.this_cLocals            = TratarNulo(EVALUATE(loc_cA + "locals"), "")
			THIS.this_nNtrans            = TratarNulo(EVALUATE(loc_cA + "ntrans"), 0)
			THIS.this_nSelos             = TratarNulo(EVALUATE(loc_cA + "selos"), 0)
			THIS.this_cCidchaves         = TratarNulo(EVALUATE(loc_cA + "cidchaves"), "")
			THIS.this_dInvcbds           = TratarNulo(EVALUATE(loc_cA + "invcbds"), {})
			THIS.this_cEmpdopnums        = TratarNulo(EVALUATE(loc_cA + "empdopnums"), "")
			THIS.this_cObsfretes         = TratarNulo(EVALUATE(loc_cA + "obsfretes"), "")
			THIS.this_cObspbrus          = TratarNulo(EVALUATE(loc_cA + "obspbrus"), "")
			THIS.this_cObspliqs          = TratarNulo(EVALUATE(loc_cA + "obspliqs"), "")
			THIS.this_nBcicmss           = TratarNulo(EVALUATE(loc_cA + "bcicmss"), 0)
			THIS.this_cCfosubs           = TratarNulo(EVALUATE(loc_cA + "cfosubs"), "")
			THIS.this_nDesicms           = TratarNulo(EVALUATE(loc_cA + "desicms"), 0)
			THIS.this_nDesipis           = TratarNulo(EVALUATE(loc_cA + "desipis"), 0)
			THIS.this_nFrticms           = TratarNulo(EVALUATE(loc_cA + "frticms"), 0)
			THIS.this_nFrtipis           = TratarNulo(EVALUATE(loc_cA + "frtipis"), 0)
			THIS.this_nIcmss             = TratarNulo(EVALUATE(loc_cA + "icmss"), 0)
			THIS.this_nSegicms           = TratarNulo(EVALUATE(loc_cA + "segicms"), 0)
			THIS.this_nSegipis           = TratarNulo(EVALUATE(loc_cA + "segipis"), 0)
			THIS.this_cCodservs          = TratarNulo(EVALUATE(loc_cA + "codservs"), "")
			THIS.this_cDescservs         = TratarNulo(EVALUATE(loc_cA + "descservs"), "")
			THIS.this_nChkenvias         = TratarNulo(EVALUATE(loc_cA + "chkenvias"), 0)
			THIS.this_nLoterps           = TratarNulo(EVALUATE(loc_cA + "loterps"), 0)
			THIS.this_nNumrps            = TratarNulo(EVALUATE(loc_cA + "numrps"), 0)
			THIS.this_nPcofins           = TratarNulo(EVALUATE(loc_cA + "pcofins"), 0)
			THIS.this_nPcsll             = TratarNulo(EVALUATE(loc_cA + "pcsll"), 0)
			THIS.this_nPinss             = TratarNulo(EVALUATE(loc_cA + "pinss"), 0)
			THIS.this_nPirf              = TratarNulo(EVALUATE(loc_cA + "pirf"), 0)
			THIS.this_nPpis              = TratarNulo(EVALUATE(loc_cA + "ppis"), 0)
			THIS.this_cSerierps          = TratarNulo(EVALUATE(loc_cA + "serierps"), "")
			THIS.this_cTiporps           = TratarNulo(EVALUATE(loc_cA + "tiporps"), "")
			THIS.this_nVcofins           = TratarNulo(EVALUATE(loc_cA + "vcofins"), 0)
			THIS.this_nVcsll             = TratarNulo(EVALUATE(loc_cA + "vcsll"), 0)
			THIS.this_nVinss             = TratarNulo(EVALUATE(loc_cA + "vinss"), 0)
			THIS.this_nVirf              = TratarNulo(EVALUATE(loc_cA + "virf"), 0)
			THIS.this_nVpis              = TratarNulo(EVALUATE(loc_cA + "vpis"), 0)
			THIS.this_nValiis            = TratarNulo(EVALUATE(loc_cA + "valiis"), 0)
			THIS.this_cNfechv            = TratarNulo(EVALUATE(loc_cA + "nfechv"), "")
			THIS.this_cNfepdf            = TratarNulo(EVALUATE(loc_cA + "nfepdf"), "")
			THIS.this_cNfeprt            = TratarNulo(EVALUATE(loc_cA + "nfeprt"), "")
			THIS.this_cNfetxt            = TratarNulo(EVALUATE(loc_cA + "nfetxt"), "")
			THIS.this_cNfexml            = TratarNulo(EVALUATE(loc_cA + "nfexml"), "")
			THIS.this_cCanxml            = TratarNulo(EVALUATE(loc_cA + "canxml"), "")
			THIS.this_dDdesembs          = TratarNulo(EVALUATE(loc_cA + "ddesembs"), {})
			THIS.this_dDregdis           = TratarNulo(EVALUATE(loc_cA + "dregdis"), {})
			THIS.this_cNdis              = TratarNulo(EVALUATE(loc_cA + "ndis"), "")
			THIS.this_cNfechvc           = TratarNulo(EVALUATE(loc_cA + "nfechvc"), "")
			THIS.this_cChnfes            = TratarNulo(EVALUATE(loc_cA + "chnfes"), "")
			THIS.this_cCodbenefs         = TratarNulo(EVALUATE(loc_cA + "codbenefs"), "")
			THIS.this_cCodsrvfis         = TratarNulo(EVALUATE(loc_cA + "codsrvfis"), "")
			THIS.this_nIssretidos        = TratarNulo(EVALUATE(loc_cA + "issretidos"), 0)
			THIS.this_nOutretens         = TratarNulo(EVALUATE(loc_cA + "outretens"), 0)
			THIS.this_cPrestservs        = TratarNulo(EVALUATE(loc_cA + "prestservs"), "")
			THIS.this_cTiponfs           = TratarNulo(EVALUATE(loc_cA + "tiponfs"), "")
			THIS.this_nTptribsers        = TratarNulo(EVALUATE(loc_cA + "tptribsers"), 0)
			THIS.this_nVdeducoes         = TratarNulo(EVALUATE(loc_cA + "vdeducoes"), 0)
			THIS.this_nVdscconds         = TratarNulo(EVALUATE(loc_cA + "vdscconds"), 0)
			THIS.this_nVdsciconds        = TratarNulo(EVALUATE(loc_cA + "vdsciconds"), 0)
			THIS.this_nChkrastreio       = TratarNulo(EVALUATE(loc_cA + "chkrastreio"), 0)
			THIS.this_nVfcpst            = TratarNulo(EVALUATE(loc_cA + "vfcpst"), 0)
			THIS.this_cChaveexterna      = TratarNulo(EVALUATE(loc_cA + "chaveexterna"), "")
			THIS.this_cNumeronota        = TratarNulo(EVALUATE(loc_cA + "numeronota"), "")
			THIS.this_lTemRegistro = .T.
			loc_lSucesso = .T.
		ENDIF

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Inserir - INSERT de TODAS as colunas de SigMvNfi (nenhuma NOT NULL fica de fora - regra 22)
	*====================================================================
	PROCEDURE Inserir()
		LOCAL loc_cCols, loc_cVals, loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			*-- Chave unica (cidchaves char(20)) e chave do movimento (Emps+Dopes+Numes, posicional)
			IF EMPTY(THIS.this_cCidchaves)
				THIS.this_cCidchaves = fUniqueIds()
			ENDIF
			THIS.this_cEmpdopnums = THIS.MontarChaveMovimento(THIS.this_cEmps, THIS.this_cDopes, THIS.this_nNumes)

			loc_cCols = "basecicms, basecipis, cancelas, cfis"
			loc_cVals = FormatarNumeroSQL(THIS.this_nBasecicms, 2) + ", " + FormatarNumeroSQL(THIS.this_nBasecipis, 2) + ", " + IIF(THIS.this_lCancelas, "1", "0") + ", " + EscaparSQL(LEFT(THIS.this_cCfis, 10))
			loc_cCols = loc_cCols + ", clfis, clifors, codcons, codtrans"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cClfis, 12)) + ", " + EscaparSQL(LEFT(THIS.this_cClifors, 20)) + ", " + EscaparSQL(LEFT(THIS.this_cCodcons, 9)) + ", " + EscaparSQL(LEFT(THIS.this_cCodtrans, 10))
			loc_cCols = loc_cCols + ", conds, datans, datatrans, descsers"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cConds, 12)) + ", " + FormatarDataSQL(THIS.this_dDatans) + ", " + FormatarDataSQL(THIS.this_dDatatrans) + ", " + EscaparSQL(THIS.this_cDescsers)
			loc_cCols = loc_cCols + ", despaces, dopes, emis, emps"
			loc_cVals = loc_cVals + ", " + FormatarNumeroSQL(THIS.this_nDespaces, 2) + ", " + EscaparSQL(LEFT(THIS.this_cDopes, 20)) + ", " + FormatarDataSQL(THIS.this_dEmis) + ", " + EscaparSQL(LEFT(THIS.this_cEmps, 3))
			loc_cCols = loc_cCols + ", espes, fretes, icms, impress"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cEspes, 10)) + ", " + FormatarNumeroSQL(THIS.this_nFretes, 0) + ", " + FormatarNumeroSQL(THIS.this_nIcms, 2) + ", " + FormatarNumeroSQL(THIS.this_nImpress, 0)
			loc_cCols = loc_cCols + ", ipincreds, ipis, marcas, nfis"
			loc_cVals = loc_cVals + ", " + FormatarNumeroSQL(THIS.this_nIpincreds, 2) + ", " + FormatarNumeroSQL(THIS.this_nIpis, 2) + ", " + EscaparSQL(LEFT(THIS.this_cMarcas, 10)) + ", " + EscaparSQL(LEFT(THIS.this_cNfis, 6))
			loc_cCols = loc_cCols + ", numeros, numes, obs2s, obss"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cNumeros, 10)) + ", " + FormatarNumeroSQL(THIS.this_nNumes, 0) + ", " + EscaparSQL(LEFT(THIS.this_cObs2s, 40)) + ", " + EscaparSQL(LEFT(THIS.this_cObss, 40))
			loc_cCols = loc_cCols + ", operas, pbrus, perciss, pesos"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cOperas, 1)) + ", " + FormatarNumeroSQL(THIS.this_nPbrus, 2) + ", " + FormatarNumeroSQL(THIS.this_nPerciss, 2) + ", " + FormatarNumeroSQL(THIS.this_nPesos, 2)
			loc_cCols = loc_cCols + ", placas, pliqs, qtdes, regs"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cPlacas, 8)) + ", " + FormatarNumeroSQL(THIS.this_nPliqs, 2) + ", " + FormatarNumeroSQL(THIS.this_nQtdes, 0) + ", " + IIF(THIS.this_lRegs, "1", "0")
			loc_cCols = loc_cCols + ", series, totnotas, totprods, ufplacas"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cSeries, 8)) + ", " + FormatarNumeroSQL(THIS.this_nTotnotas, 2) + ", " + FormatarNumeroSQL(THIS.this_nTotprods, 2) + ", " + EscaparSQL(LEFT(THIS.this_cUfplacas, 2))
			loc_cCols = loc_cCols + ", valicms, valipis, vals, vlfretes"
			loc_cVals = loc_cVals + ", " + FormatarNumeroSQL(THIS.this_nValicms, 2) + ", " + FormatarNumeroSQL(THIS.this_nValipis, 2) + ", " + FormatarNumeroSQL(THIS.this_nVals, 2) + ", " + FormatarNumeroSQL(THIS.this_nVlfretes, 2)
			loc_cCols = loc_cCols + ", vlseguros, vtotiss, vtotsers, dtsaidas"
			loc_cVals = loc_cVals + ", " + FormatarNumeroSQL(THIS.this_nVlseguros, 2) + ", " + FormatarNumeroSQL(THIS.this_nVtotiss, 2) + ", " + FormatarNumeroSQL(THIS.this_nVtotsers, 2) + ", " + FormatarDataSQL(THIS.this_dDtsaidas)
			loc_cCols = loc_cCols + ", especienfs, basecic2s, basecic3s, basecip2s"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cEspecienfs, 6)) + ", " + FormatarNumeroSQL(THIS.this_nBasecic2s, 2) + ", " + FormatarNumeroSQL(THIS.this_nBasecic3s, 2) + ", " + FormatarNumeroSQL(THIS.this_nBasecip2s, 2)
			loc_cCols = loc_cCols + ", basecip3s, cgcs, importas, correcs"
			loc_cVals = loc_cVals + ", " + FormatarNumeroSQL(THIS.this_nBasecip3s, 2) + ", " + EscaparSQL(LEFT(THIS.this_cCgcs, 21)) + ", " + FormatarDataSQL(THIS.this_dImportas) + ", " + IIF(THIS.this_lCorrecs, "1", "0")
			loc_cCols = loc_cCols + ", locals, ntrans, selos, cidchaves"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ", " + FormatarNumeroSQL(THIS.this_nNtrans, 0) + ", " + FormatarNumeroSQL(THIS.this_nSelos, 0) + ", " + EscaparSQL(LEFT(THIS.this_cCidchaves, 20))
			loc_cCols = loc_cCols + ", invcbds, empdopnums, obsfretes, obspbrus"
			loc_cVals = loc_cVals + ", " + FormatarDataSQL(THIS.this_dInvcbds) + ", " + EscaparSQL(LEFT(THIS.this_cEmpdopnums, 29)) + ", " + EscaparSQL(LEFT(THIS.this_cObsfretes, 10)) + ", " + EscaparSQL(LEFT(THIS.this_cObspbrus, 10))
			loc_cCols = loc_cCols + ", obspliqs, bcicmss, cfosubs, desicms"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cObspliqs, 10)) + ", " + FormatarNumeroSQL(THIS.this_nBcicmss, 2) + ", " + EscaparSQL(LEFT(THIS.this_cCfosubs, 10)) + ", " + FormatarNumeroSQL(THIS.this_nDesicms, 2)
			loc_cCols = loc_cCols + ", desipis, frticms, frtipis, icmss"
			loc_cVals = loc_cVals + ", " + FormatarNumeroSQL(THIS.this_nDesipis, 2) + ", " + FormatarNumeroSQL(THIS.this_nFrticms, 2) + ", " + FormatarNumeroSQL(THIS.this_nFrtipis, 2) + ", " + FormatarNumeroSQL(THIS.this_nIcmss, 2)
			loc_cCols = loc_cCols + ", segicms, segipis, codservs, descservs"
			loc_cVals = loc_cVals + ", " + FormatarNumeroSQL(THIS.this_nSegicms, 2) + ", " + FormatarNumeroSQL(THIS.this_nSegipis, 2) + ", " + EscaparSQL(LEFT(THIS.this_cCodservs, 10)) + ", " + EscaparSQL(LEFT(THIS.this_cDescservs, 40))
			loc_cCols = loc_cCols + ", chkenvias, loterps, numrps, pcofins"
			loc_cVals = loc_cVals + ", " + FormatarNumeroSQL(THIS.this_nChkenvias, 0) + ", " + FormatarNumeroSQL(THIS.this_nLoterps, 0) + ", " + FormatarNumeroSQL(THIS.this_nNumrps, 0) + ", " + FormatarNumeroSQL(THIS.this_nPcofins, 2)
			loc_cCols = loc_cCols + ", pcsll, pinss, pirf, ppis"
			loc_cVals = loc_cVals + ", " + FormatarNumeroSQL(THIS.this_nPcsll, 2) + ", " + FormatarNumeroSQL(THIS.this_nPinss, 2) + ", " + FormatarNumeroSQL(THIS.this_nPirf, 2) + ", " + FormatarNumeroSQL(THIS.this_nPpis, 2)
			loc_cCols = loc_cCols + ", serierps, tiporps, vcofins, vcsll"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cSerierps, 5)) + ", " + EscaparSQL(LEFT(THIS.this_cTiporps, 5)) + ", " + FormatarNumeroSQL(THIS.this_nVcofins, 2) + ", " + FormatarNumeroSQL(THIS.this_nVcsll, 2)
			loc_cCols = loc_cCols + ", vinss, virf, vpis, valiis"
			loc_cVals = loc_cVals + ", " + FormatarNumeroSQL(THIS.this_nVinss, 2) + ", " + FormatarNumeroSQL(THIS.this_nVirf, 2) + ", " + FormatarNumeroSQL(THIS.this_nVpis, 2) + ", " + FormatarNumeroSQL(THIS.this_nValiis, 2)
			loc_cCols = loc_cCols + ", nfechv, nfepdf, nfeprt, nfetxt"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cNfechv, 44)) + ", " + EscaparSQL(THIS.this_cNfepdf) + ", " + EscaparSQL(LEFT(THIS.this_cNfeprt, 15)) + ", " + EscaparSQL(THIS.this_cNfetxt)
			loc_cCols = loc_cCols + ", nfexml, canxml, ddesembs, dregdis"
			loc_cVals = loc_cVals + ", " + EscaparSQL(THIS.this_cNfexml) + ", " + EscaparSQL(THIS.this_cCanxml) + ", " + FormatarDataSQL(THIS.this_dDdesembs) + ", " + FormatarDataSQL(THIS.this_dDregdis)
			loc_cCols = loc_cCols + ", ndis, nfechvc, chnfes, codbenefs"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cNdis, 10)) + ", " + EscaparSQL(LEFT(THIS.this_cNfechvc, 44)) + ", " + EscaparSQL(LEFT(THIS.this_cChnfes, 44)) + ", " + EscaparSQL(LEFT(THIS.this_cCodbenefs, 3))
			loc_cCols = loc_cCols + ", codsrvfis, issretidos, outretens, prestservs"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cCodsrvfis, 6)) + ", " + FormatarNumeroSQL(THIS.this_nIssretidos, 0) + ", " + FormatarNumeroSQL(THIS.this_nOutretens, 2) + ", " + EscaparSQL(LEFT(THIS.this_cPrestservs, 7))
			loc_cCols = loc_cCols + ", tiponfs, tptribsers, vdeducoes, vdscconds"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cTiponfs, 2)) + ", " + FormatarNumeroSQL(THIS.this_nTptribsers, 0) + ", " + FormatarNumeroSQL(THIS.this_nVdeducoes, 2) + ", " + FormatarNumeroSQL(THIS.this_nVdscconds, 2)
			loc_cCols = loc_cCols + ", vdsciconds, chkrastreio, vfcpst, chaveexterna"
			loc_cVals = loc_cVals + ", " + FormatarNumeroSQL(THIS.this_nVdsciconds, 2) + ", " + FormatarNumeroSQL(THIS.this_nChkrastreio, 0) + ", " + FormatarNumeroSQL(THIS.this_nVfcpst, 2) + ", " + EscaparSQL(LEFT(THIS.this_cChaveexterna, 33))
			loc_cCols = loc_cCols + ", numeronota"
			loc_cVals = loc_cVals + ", " + EscaparSQL(LEFT(THIS.this_cNumeronota, 10))

			loc_cSQL = "INSERT INTO SigMvNfi (" + loc_cCols + ") VALUES (" + loc_cVals + ")"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("INSERT")
				THIS.this_lTemRegistro = .T.
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao inserir dados fiscais:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao inserir dados fiscais:" + CHR(13) + loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Atualizar - UPDATE de todas as colunas (exceto chaves) de SigMvNfi pela cidchaves
	*====================================================================
	PROCEDURE Atualizar()
		LOCAL loc_cSet, loc_cSQL, loc_cWhere, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF EMPTY(THIS.this_cCidchaves)
				loc_cWhere = " WHERE empdopnums = " + EscaparSQL(THIS.MontarChaveMovimento(THIS.this_cEmps, THIS.this_cDopes, THIS.this_nNumes))
			ELSE
				loc_cWhere = " WHERE cidchaves = " + EscaparSQL(THIS.this_cCidchaves)
			ENDIF

			loc_cSet = ""
			loc_cSet = loc_cSet + "basecicms = " + FormatarNumeroSQL(THIS.this_nBasecicms, 2) + ", " + "basecipis = " + FormatarNumeroSQL(THIS.this_nBasecipis, 2) + ", " + "cancelas = " + IIF(THIS.this_lCancelas, "1", "0") + ", "
			loc_cSet = loc_cSet + "cfis = " + EscaparSQL(LEFT(THIS.this_cCfis, 10)) + ", " + "clfis = " + EscaparSQL(LEFT(THIS.this_cClfis, 12)) + ", " + "clifors = " + EscaparSQL(LEFT(THIS.this_cClifors, 20)) + ", "
			loc_cSet = loc_cSet + "codcons = " + EscaparSQL(LEFT(THIS.this_cCodcons, 9)) + ", " + "codtrans = " + EscaparSQL(LEFT(THIS.this_cCodtrans, 10)) + ", " + "conds = " + EscaparSQL(LEFT(THIS.this_cConds, 12)) + ", "
			loc_cSet = loc_cSet + "datans = " + FormatarDataSQL(THIS.this_dDatans) + ", " + "datatrans = " + FormatarDataSQL(THIS.this_dDatatrans) + ", " + "descsers = " + EscaparSQL(THIS.this_cDescsers) + ", "
			loc_cSet = loc_cSet + "despaces = " + FormatarNumeroSQL(THIS.this_nDespaces, 2) + ", " + "dopes = " + EscaparSQL(LEFT(THIS.this_cDopes, 20)) + ", " + "emis = " + FormatarDataSQL(THIS.this_dEmis) + ", "
			loc_cSet = loc_cSet + "emps = " + EscaparSQL(LEFT(THIS.this_cEmps, 3)) + ", " + "espes = " + EscaparSQL(LEFT(THIS.this_cEspes, 10)) + ", " + "fretes = " + FormatarNumeroSQL(THIS.this_nFretes, 0) + ", "
			loc_cSet = loc_cSet + "icms = " + FormatarNumeroSQL(THIS.this_nIcms, 2) + ", " + "impress = " + FormatarNumeroSQL(THIS.this_nImpress, 0) + ", " + "ipincreds = " + FormatarNumeroSQL(THIS.this_nIpincreds, 2) + ", "
			loc_cSet = loc_cSet + "ipis = " + FormatarNumeroSQL(THIS.this_nIpis, 2) + ", " + "marcas = " + EscaparSQL(LEFT(THIS.this_cMarcas, 10)) + ", " + "nfis = " + EscaparSQL(LEFT(THIS.this_cNfis, 6)) + ", "
			loc_cSet = loc_cSet + "numeros = " + EscaparSQL(LEFT(THIS.this_cNumeros, 10)) + ", " + "numes = " + FormatarNumeroSQL(THIS.this_nNumes, 0) + ", " + "obs2s = " + EscaparSQL(LEFT(THIS.this_cObs2s, 40)) + ", "
			loc_cSet = loc_cSet + "obss = " + EscaparSQL(LEFT(THIS.this_cObss, 40)) + ", " + "operas = " + EscaparSQL(LEFT(THIS.this_cOperas, 1)) + ", " + "pbrus = " + FormatarNumeroSQL(THIS.this_nPbrus, 2) + ", "
			loc_cSet = loc_cSet + "perciss = " + FormatarNumeroSQL(THIS.this_nPerciss, 2) + ", " + "pesos = " + FormatarNumeroSQL(THIS.this_nPesos, 2) + ", " + "placas = " + EscaparSQL(LEFT(THIS.this_cPlacas, 8)) + ", "
			loc_cSet = loc_cSet + "pliqs = " + FormatarNumeroSQL(THIS.this_nPliqs, 2) + ", " + "qtdes = " + FormatarNumeroSQL(THIS.this_nQtdes, 0) + ", " + "regs = " + IIF(THIS.this_lRegs, "1", "0") + ", "
			loc_cSet = loc_cSet + "series = " + EscaparSQL(LEFT(THIS.this_cSeries, 8)) + ", " + "totnotas = " + FormatarNumeroSQL(THIS.this_nTotnotas, 2) + ", " + "totprods = " + FormatarNumeroSQL(THIS.this_nTotprods, 2) + ", "
			loc_cSet = loc_cSet + "ufplacas = " + EscaparSQL(LEFT(THIS.this_cUfplacas, 2)) + ", " + "valicms = " + FormatarNumeroSQL(THIS.this_nValicms, 2) + ", " + "valipis = " + FormatarNumeroSQL(THIS.this_nValipis, 2) + ", "
			loc_cSet = loc_cSet + "vals = " + FormatarNumeroSQL(THIS.this_nVals, 2) + ", " + "vlfretes = " + FormatarNumeroSQL(THIS.this_nVlfretes, 2) + ", " + "vlseguros = " + FormatarNumeroSQL(THIS.this_nVlseguros, 2) + ", "
			loc_cSet = loc_cSet + "vtotiss = " + FormatarNumeroSQL(THIS.this_nVtotiss, 2) + ", " + "vtotsers = " + FormatarNumeroSQL(THIS.this_nVtotsers, 2) + ", " + "dtsaidas = " + FormatarDataSQL(THIS.this_dDtsaidas) + ", "
			loc_cSet = loc_cSet + "especienfs = " + EscaparSQL(LEFT(THIS.this_cEspecienfs, 6)) + ", " + "basecic2s = " + FormatarNumeroSQL(THIS.this_nBasecic2s, 2) + ", " + "basecic3s = " + FormatarNumeroSQL(THIS.this_nBasecic3s, 2) + ", "
			loc_cSet = loc_cSet + "basecip2s = " + FormatarNumeroSQL(THIS.this_nBasecip2s, 2) + ", " + "basecip3s = " + FormatarNumeroSQL(THIS.this_nBasecip3s, 2) + ", " + "cgcs = " + EscaparSQL(LEFT(THIS.this_cCgcs, 21)) + ", "
			loc_cSet = loc_cSet + "importas = " + FormatarDataSQL(THIS.this_dImportas) + ", " + "correcs = " + IIF(THIS.this_lCorrecs, "1", "0") + ", " + "locals = " + EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ", "
			loc_cSet = loc_cSet + "ntrans = " + FormatarNumeroSQL(THIS.this_nNtrans, 0) + ", " + "selos = " + FormatarNumeroSQL(THIS.this_nSelos, 0) + ", " + "invcbds = " + FormatarDataSQL(THIS.this_dInvcbds) + ", "
			loc_cSet = loc_cSet + "obsfretes = " + EscaparSQL(LEFT(THIS.this_cObsfretes, 10)) + ", " + "obspbrus = " + EscaparSQL(LEFT(THIS.this_cObspbrus, 10)) + ", " + "obspliqs = " + EscaparSQL(LEFT(THIS.this_cObspliqs, 10)) + ", "
			loc_cSet = loc_cSet + "bcicmss = " + FormatarNumeroSQL(THIS.this_nBcicmss, 2) + ", " + "cfosubs = " + EscaparSQL(LEFT(THIS.this_cCfosubs, 10)) + ", " + "desicms = " + FormatarNumeroSQL(THIS.this_nDesicms, 2) + ", "
			loc_cSet = loc_cSet + "desipis = " + FormatarNumeroSQL(THIS.this_nDesipis, 2) + ", " + "frticms = " + FormatarNumeroSQL(THIS.this_nFrticms, 2) + ", " + "frtipis = " + FormatarNumeroSQL(THIS.this_nFrtipis, 2) + ", "
			loc_cSet = loc_cSet + "icmss = " + FormatarNumeroSQL(THIS.this_nIcmss, 2) + ", " + "segicms = " + FormatarNumeroSQL(THIS.this_nSegicms, 2) + ", " + "segipis = " + FormatarNumeroSQL(THIS.this_nSegipis, 2) + ", "
			loc_cSet = loc_cSet + "codservs = " + EscaparSQL(LEFT(THIS.this_cCodservs, 10)) + ", " + "descservs = " + EscaparSQL(LEFT(THIS.this_cDescservs, 40)) + ", " + "chkenvias = " + FormatarNumeroSQL(THIS.this_nChkenvias, 0) + ", "
			loc_cSet = loc_cSet + "loterps = " + FormatarNumeroSQL(THIS.this_nLoterps, 0) + ", " + "numrps = " + FormatarNumeroSQL(THIS.this_nNumrps, 0) + ", " + "pcofins = " + FormatarNumeroSQL(THIS.this_nPcofins, 2) + ", "
			loc_cSet = loc_cSet + "pcsll = " + FormatarNumeroSQL(THIS.this_nPcsll, 2) + ", " + "pinss = " + FormatarNumeroSQL(THIS.this_nPinss, 2) + ", " + "pirf = " + FormatarNumeroSQL(THIS.this_nPirf, 2) + ", "
			loc_cSet = loc_cSet + "ppis = " + FormatarNumeroSQL(THIS.this_nPpis, 2) + ", " + "serierps = " + EscaparSQL(LEFT(THIS.this_cSerierps, 5)) + ", " + "tiporps = " + EscaparSQL(LEFT(THIS.this_cTiporps, 5)) + ", "
			loc_cSet = loc_cSet + "vcofins = " + FormatarNumeroSQL(THIS.this_nVcofins, 2) + ", " + "vcsll = " + FormatarNumeroSQL(THIS.this_nVcsll, 2) + ", " + "vinss = " + FormatarNumeroSQL(THIS.this_nVinss, 2) + ", "
			loc_cSet = loc_cSet + "virf = " + FormatarNumeroSQL(THIS.this_nVirf, 2) + ", " + "vpis = " + FormatarNumeroSQL(THIS.this_nVpis, 2) + ", " + "valiis = " + FormatarNumeroSQL(THIS.this_nValiis, 2) + ", "
			loc_cSet = loc_cSet + "nfechv = " + EscaparSQL(LEFT(THIS.this_cNfechv, 44)) + ", " + "nfepdf = " + EscaparSQL(THIS.this_cNfepdf) + ", " + "nfeprt = " + EscaparSQL(LEFT(THIS.this_cNfeprt, 15)) + ", "
			loc_cSet = loc_cSet + "nfetxt = " + EscaparSQL(THIS.this_cNfetxt) + ", " + "nfexml = " + EscaparSQL(THIS.this_cNfexml) + ", " + "canxml = " + EscaparSQL(THIS.this_cCanxml) + ", "
			loc_cSet = loc_cSet + "ddesembs = " + FormatarDataSQL(THIS.this_dDdesembs) + ", " + "dregdis = " + FormatarDataSQL(THIS.this_dDregdis) + ", " + "ndis = " + EscaparSQL(LEFT(THIS.this_cNdis, 10)) + ", "
			loc_cSet = loc_cSet + "nfechvc = " + EscaparSQL(LEFT(THIS.this_cNfechvc, 44)) + ", " + "chnfes = " + EscaparSQL(LEFT(THIS.this_cChnfes, 44)) + ", " + "codbenefs = " + EscaparSQL(LEFT(THIS.this_cCodbenefs, 3)) + ", "
			loc_cSet = loc_cSet + "codsrvfis = " + EscaparSQL(LEFT(THIS.this_cCodsrvfis, 6)) + ", " + "issretidos = " + FormatarNumeroSQL(THIS.this_nIssretidos, 0) + ", " + "outretens = " + FormatarNumeroSQL(THIS.this_nOutretens, 2) + ", "
			loc_cSet = loc_cSet + "prestservs = " + EscaparSQL(LEFT(THIS.this_cPrestservs, 7)) + ", " + "tiponfs = " + EscaparSQL(LEFT(THIS.this_cTiponfs, 2)) + ", " + "tptribsers = " + FormatarNumeroSQL(THIS.this_nTptribsers, 0) + ", "
			loc_cSet = loc_cSet + "vdeducoes = " + FormatarNumeroSQL(THIS.this_nVdeducoes, 2) + ", " + "vdscconds = " + FormatarNumeroSQL(THIS.this_nVdscconds, 2) + ", " + "vdsciconds = " + FormatarNumeroSQL(THIS.this_nVdsciconds, 2) + ", "
			loc_cSet = loc_cSet + "chkrastreio = " + FormatarNumeroSQL(THIS.this_nChkrastreio, 0) + ", " + "vfcpst = " + FormatarNumeroSQL(THIS.this_nVfcpst, 2) + ", " + "chaveexterna = " + EscaparSQL(LEFT(THIS.this_cChaveexterna, 33)) + ", "
			loc_cSet = loc_cSet + "numeronota = " + EscaparSQL(LEFT(THIS.this_cNumeronota, 10)) + ", "

			loc_cSet = LEFT(loc_cSet, LEN(loc_cSet) - 2)
			loc_cSQL = "UPDATE SigMvNfi SET " + loc_cSet + loc_cWhere

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("UPDATE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao atualizar dados fiscais:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao atualizar dados fiscais:" + CHR(13) + loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

ENDDEFINE
